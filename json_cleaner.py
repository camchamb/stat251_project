import json

def get_rank(card):
    # Higher score = more "special" version, so we want to keep the lowest score (most basic) version

    score = 0
    if card.get('promo', False): score += 10
    if card.get('frame_effects'): score += 5
    if 'paper' not in card.get('games', []): score += 2
    if card.get('rarity') == 'special': score += 1
    return score

def simplify_card(card, p, t):

    release_str = card.get("released_at", "")
    year = int(release_str[:4]) if release_str else None
    cmc_val = card.get("cmc", 0)

    return {
        "name": card.get("name"),
        "mana_cost": card.get("mana_cost"),
        "cmc": int(cmc_val),
        "power": int(p),
        "toughness": int(t),
        "power-to-cmc": round(int(p) / cmc_val, 2) if cmc_val > 0 else None,
        "released_at": release_str,
        "year": year,
        "set": card.get("set"),
        "fire": year >= 2019 if year else False
    }

def filter_scryfall_data(input_file, output_file):
    best_versions = {}

    try:
        with open(input_file, 'r', encoding='utf-8') as f:
            data = json.load(f)
            
            for card in data:
                # Basic Filters
                if card.get('reprint', False): continue
                if card.get('legalities', {}).get('commander') != 'legal': continue

                # Determine stats based on front face
                if 'card_faces' in card:
                    front = card['card_faces'][0]
                    type_line = front.get('type_line', '')
                    p, t = front.get('power', ''), front.get('toughness', '')
                else:
                    type_line = card.get('type_line', '')
                    p, t = card.get('power', ''), card.get('toughness', '')

                # Creature & Numeric P/T check
                if 'Creature' not in (type_line or ''): continue
                if not (p and t and p.strip().isdigit() and t.strip().isdigit()): continue

                # NEW: Exclude 0-CMC cards to prevent math errors and outliers
                if int(card.get("cmc", 0)) <= 0: continue

                # Oracle ID Logic
                oid = card.get('oracle_id')
                current_rank = get_rank(card)
                
                # If it's a new ID or a 'plainer' version of an existing one
                if oid not in best_versions or current_rank < get_rank(best_versions[oid]["original"]):
                    # Store both the simplified data and the original (for ranking comparisons)
                    best_versions[oid] = {
                        "clean": simplify_card(card, p, t),
                        "original": card
                    }

        # Extract only the 'clean' data for the final output
        final_list = [val["clean"] for val in best_versions.values()]

        with open(output_file, 'w', encoding='utf-8') as f:
            json.dump(final_list, f, indent=4)
        
        print(f"Success! {len(final_list)} lean creature records saved to {output_file}")

    except FileNotFoundError:
        print(f"Error: '{input_file}' not found.")

if __name__ == "__main__":
    input_filename = 'default-cards.json' 
    output_filename = 'clean-data.json'
    
    print("Starting the filter process...")
    filter_scryfall_data(input_filename, output_filename)



    