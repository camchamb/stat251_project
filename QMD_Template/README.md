Create the rsetup.typ template by putting the included restup folder into your equivalent of the following location:

"C:/Users/sirja/AppData/Local/typst/packages/local/rsetup"

Then in your typst document, import the rsetup.typ template:

#import "@local/rsetup:0.1.0": *;
#show: qmdtemplate.with(
  title: "Title",
  author: "Your Name"
)

Set the paths in build.R to be the coreect paths of where you're working:
base_path is where your typst document is
hooks_path is where your qmdhooks.R document is


To render the R code, run build.R

That will then use qmdhooks.R to accurately run all of the R code within your typst document.
