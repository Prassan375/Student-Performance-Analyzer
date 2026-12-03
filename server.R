
library(shiny)

server <- function(input, output) {
  
  marks <- reactive({
    c(
      Mathematics = input$math,
      Science = input$science,
      English = input$english,
      Computer_Science = input$computer,
      Economics = input$economics
    )
  })
  
  output$total <- renderText({
    sum(marks())
  })
  
  output$average <- renderText({
    paste0(round(mean(marks()), 2), "%")
  })
  
  output$category <- renderText({
    
    avg <- mean(marks())
    
    if (avg >= 90) {
      "Excellent"
    } else if (avg >= 75) {
      "Very Good"
    } else if (avg >= 60) {
      "Good"
    } else if (avg >= 40) {
      "Average"
    } else {
      "Needs Improvement"
    }
  })
  
  output$marksPlot <- renderPlot({
    
    barplot(
      marks(),
      col = "steelblue",
      ylim = c(0, 100),
      main = "Marks in Different Subjects",
      ylab = "Marks",
      las = 2
    )
    
  })
  
}
