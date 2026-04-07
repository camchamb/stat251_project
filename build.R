library(knitr)

# 1. Define paths clearly
base_path  <- "g:/My Drive/STAT 251" 
input_file <- "hw8.typ"
base_name  <- tools::file_path_sans_ext(input_file)

# 2. Set up absolute paths for input and output
knit_input  <- file.path(base_path, input_file)
knit_output <- file.path(base_path, paste0(base_name, ".knit.typ"))

# 3. Configure knitr BEFORE knitting
opts_chunk$set(
  dev = "png",
  fig.path = paste0("figure/", base_name, "/"),
  fig.show = "asis",
  comment = "" 
)

# Load custom hooks
source("g:/My Drive/reference/qmdhooks.r")

old_wd <- setwd(base_path)

# 4. Knit
knitr::knit(input_file, output = knit_output)

# 5. Compile to PDF using Typst
system(sprintf('typst compile --root "%s" "%s"', base_path, knit_output))

# Reset working directory
setwd(old_wd)