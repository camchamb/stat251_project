#import "@local/tempy:0.1.0": *; #show: tempy

= STAT 251 Project Proposal
== James Bruce & Cameron Chamberlain
=== 2/26

*MTG Power Creep*

_Question:_ Has there been literal power creep since the introduction of FIRE design in Magic: the Gathering? OR: Does the average "Power per Mana" ratio of creatures printed during or after the FIRE design era (2019–present) significantly exceed that of creatures printed before 2019?

_Background:_ "Power creep" is the idea that in game design, over time new elements will be stronger than older elements --- this is done, of course, primarily to elicit excitement for these newer elements to retain active players and to generate sales, however a consequence is that it can push older, already beloved elements out of play. In _Magic: the Gathering_ (MTG), a new design philosophy called "FIRE Design" (standing for Fun, Inviting, Reconstructible, Enlightening) began in early 2019, which was the mark of an immediate jump in power level rather than the slow incline that happens naturally. Also in MTG, creatures have two primary combat attributes: power and toughness. This analysis aims to see to what degree the power creep of MTG has applied to the power stat of creatures, divided by their in-game mana cost. Essentially, has the literal "power" of creatures been creeping up?

_Population 1:_ All MTG creatures originally printed before 2019.

_Population 2:_ All MTG creatures originally printed during or after 2019.

_Data Source:_ Scryfall is a publicly available database of all existing MTG cards, with bulk download links available here: #link("https://scryfall.com/docs/api/bulk-data"). \ This will be filtered down to only include cards that are creatures with a power on their front face that are not reprints. For example: #link("https://scryfall.com/card/blb/183/lumra-bellow-of-the-woods")[Lumra, Bellow of the Woods] will be excluded because her power is variable "\*" and #link("https://scryfall.com/card/soi/281/westvale-abbey-ormendahl-profane-prince")[Westvale abbey] will be excluded because it is only a creature on its backside. Reprints will also be excluded because we only want to see each unique card once, and only want to see it in the era in which it was released. 


