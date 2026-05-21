# Interactive Wright's Neighborhood Size over a Heterogeneous Density Landscape

An interactive R Shiny web application designed to visualize how Wright's Neighborhood Size changes across a landscape when density is heterogeneous.

## Live Demo
You can interact with the live application here: 
[https://ivana-barnes.shinyapps.io/wrights-neighborhood-heterogeneous-density/](https://ivana-barnes.shinyapps.io/wrights-neighborhood-heterogeneous-density/)

## How to Run Locally

1. Clone or download this GitHub repository to your computer.
2. Open the `wrights-neighborhood-heterogeneous-density.Rproj` file in RStudio (this automatically sets your working directory to the correct folder).
3. Open an R console and execute:

```R
install.packages(c("shiny", "rsconnect"))
shiny::runApp()
```

## Description of the Visualization

Note: see **[derivation_of_nbhd_size_and_heterogeneous_expansion.html](derivation_of_nbhd_size_and_heterogeneous_expansion.html)** for a more in-depth description!

A visualization of how Wright's Neighborhood Size changes across a landscape when density is heterogeneous. You can choose between four preset density landscapes with varying levels of spatial autocorrelation, and can control the dispersal width $\sigma$. My idea with the density landscapes is that they represent a scenario where there is a spatially autocorrelated environment, and environment determines density because it affects suitability or number of resources for example. You can see how when the dispersal width is small relative to the autocorrelation, neighborhood size essentially just maps to density across the landscape, but when dispersal distance is larger, it "smooths out" the density landscape and neighborhood size is more homogeneous.

## File Directory

* `wrights-neighborhood-heterogeneous-density.Rproj` -> The Rproject directory for all the files
* `app.R` -> Executes the shiny app
* `wrights-neighborhood-heterogeneous-density.R` -> The source file with the function to create the plot
* `generating_template_landscapes.R` -> The script I used to generate the four landscapes, saved in `all_4_landscapes.csv`
* `all_4_landscapes.csv` -> Saved data that defines all four density landscapes. I generated them once and saved as a file because generating a landscape is a little slow and I didn't want to slow down the shiny app.
* `derivation_of_nbhd_size_and_heterogeneous_expansion.html` -> A write-up of what Wright's Neighborhood size means, exploration of why the math works out the way it does, and then logic, math, and code behind my expansion into heterogeneous landscapes. Check this out if you want more details about what this visualization is showing!
* `derivation_of_nbhd_size_and_heterogeneous_expansion.Rmd` -> The R Markdown file used to generate the above html

