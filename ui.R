
library(shiny)

ui <- fluidPage(
  
  titlePanel("Student Performance Analyzer"),
  
  sidebarLayout(
    
    sidebarPanel(
      
      h3("Enter Your Marks"),
      
      helpText("Enter marks between 0 and 100 for each subject."),
      
      numericInput("math", "Mathematics:", 75,
                   min = 0, max = 100),
      
      numericInput("science", "Science:", 80,
                   min = 0, max = 100),
      
      numericInput("english", "English:", 70,
                   min = 0, max = 100),
      
      numericInput("computer", "Computer Science:", 90,
                   min = 0, max = 100),
      
      numericInput("economics", "Economics:", 85,
                   min = 0, max = 100)
      
    ),
    
    mainPanel(
      
      h2("Your Performance Results"),
      
      h4("Total Marks"),
      textOutput("total"),
      
      h4("Average Percentage"),
      textOutput("average"),
      
      h4("Performance Category"),
      textOutput("category"),
      
      h3("Subject-wise Performance"),
      plotOutput("marksPlot"),
      
      hr(),
      
      h3("How to Use This Application"),
      
      p("1. Enter your marks in all five subjects."),
      
      p("2. Marks must be between 0 and 100."),
      
      p("3. Your total and average are calculated automatically."),
      
      p("4. Your performance category is displayed automatically."),
      
      p("5. The bar chart compares your subject-wise marks.")
      
    )
  )
)
