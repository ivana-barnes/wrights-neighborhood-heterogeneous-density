# Load libraries and source code
library(shiny)
source("wrights-neighborhood-heterogeneous-density.R")

# Define UI for application
ui <- fluidPage(
  
  # Application title
  titlePanel("Wright's Neighborhood Size over a Heterogeneous Density Landscape"),
  
  # Sidebar with a slider input for dispersal width, and buttons to choose a density landscape
  sidebarLayout(
    sidebarPanel(
      sliderInput("sigma",
                  HTML("Dispersal distance (&sigma;):"),
                  min = 0.00001,
                  max = 1/8,
                  value = 0.01),
      radioButtons("landscape_type",
                   "Density Landscape",
                   choiceNames = c("Strongly autocorrelated","Moderately autocorrelated","Weakly autocorrelated","Random"),
                   choiceValues = c("strong","moderate","weak","random")),
      width = 2
      
    ),
    
    # Display the output plot
    mainPanel(
      plotOutput("myPlot")
    )
  )
)

# Define server logic required to create the output plot
server <- function(input, output) {
  
  output$myPlot <- renderPlot({
    # See source code for nbhd_plot function
    nbhd_plot(sigma = as.numeric(input$sigma),
              landscape_type = input$landscape_type)
  })
}

# Run the application 
shinyApp(ui = ui, server = server)
