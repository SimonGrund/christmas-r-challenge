library(shiny)
library(shinythemes)

# Define the questions and challenges
questions <- list(
  list(
    id = 1,
    title = "🎄 Basic Vector Challenge",
    question = "Create a vector containing the numbers 1 to 25 (representing days until Christmas) and calculate its sum.",
    hint = "Use the seq() or : operator and sum() function",
    answer = "days <- 1:25\nsum(days)",
    points = 10
  ),
  list(
    id = 2,
    title = "🎅 Santa's List Filter",
    question = "Given the vector names <- c('Alice', 'Bob', 'Charlie', 'David', 'Eve'), extract only names that start with a vowel (A or E).",
    hint = "Use grepl() with a regular expression or substr()",
    answer = "names <- c('Alice', 'Bob', 'Charlie', 'David', 'Eve')\nnames[grepl('^[AE]', names)]",
    points = 15
  ),
  list(
    id = 3,
    title = "🎁 Gift Counter",
    question = "Create a function called count_gifts that takes a vector of numbers and returns only the even numbers (representing pairs of gifts).",
    hint = "Use the modulo operator %% to check for even numbers",
    answer = "count_gifts <- function(numbers) {\n  numbers[numbers %% 2 == 0]\n}\ncount_gifts(1:10)",
    points = 20
  ),
  list(
    id = 4,
    title = "⭐ Christmas Tree Pattern",
    question = "Write code to create a simple Christmas tree pattern using rep() and cat(). The tree should have 5 rows with 1, 3, 5, 7, and 9 stars respectively.",
    hint = "Use a for loop or sapply with rep() and cat()",
    answer = "for(i in 1:5) {\n  stars <- rep('*', 2*i-1)\n  spaces <- rep(' ', 5-i)\n  cat(spaces, stars, '\\n', sep='')\n}",
    points = 25
  ),
  list(
    id = 5,
    title = "🔔 Data Frame Magic",
    question = "Create a data frame with columns 'reindeer' (9 reindeer names) and 'speed' (random speeds between 50-100). Then sort it by speed in descending order.",
    hint = "Use data.frame(), runif(), and order() or arrange()",
    answer = "reindeer <- data.frame(\n  reindeer = c('Dasher', 'Dancer', 'Prancer', 'Vixen', 'Comet', 'Cupid', 'Donner', 'Blitzen', 'Rudolph'),\n  speed = runif(9, 50, 100)\n)\nreindeer[order(-reindeer$speed), ]",
    points = 30
  ),
  list(
    id = 6,
    title = "❄️ Temperature Conversion",
    question = "Create a function fahrenheit_to_celsius that converts Fahrenheit to Celsius. Then use it to convert c(32, 50, 72, 98.6) to Celsius.",
    hint = "Formula: C = (F - 32) * 5/9",
    answer = "fahrenheit_to_celsius <- function(f) {\n  (f - 32) * 5/9\n}\nfahrenheit_to_celsius(c(32, 50, 72, 98.6))",
    points = 15
  ),
  list(
    id = 7,
    title = "🎵 The 12 Days of Christmas",
    question = "Create a vector with the numbers 1 to 12. Use cumsum() to calculate the total number of gifts received after each day.",
    hint = "cumsum() calculates cumulative sum",
    answer = "days <- 1:12\ncumsum(days)",
    points = 20
  ),
  list(
    id = 8,
    title = "🍪 Cookie Recipe Scaling",
    question = "You have a recipe: flour=2, sugar=1, butter=0.5 (in cups). Write a function that takes a multiplier and returns a named vector with scaled ingredients.",
    hint = "Create a named vector and multiply by the scaling factor",
    answer = "scale_recipe <- function(multiplier) {\n  recipe <- c(flour=2, sugar=1, butter=0.5)\n  recipe * multiplier\n}\nscale_recipe(3)",
    points = 25
  )
)

# UI
ui <- fluidPage(
  theme = shinytheme("cerulean"),
  
  tags$head(
    tags$style(HTML("
      body {
        background: linear-gradient(135deg, #1e3c72 0%, #2a5298 50%, #7e22ce 100%);
        color: white;
      }
      .main-title {
        text-align: center;
        padding: 30px;
        font-size: 3em;
        font-weight: bold;
        text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
        animation: glow 2s ease-in-out infinite alternate;
      }
      @keyframes glow {
        from { text-shadow: 0 0 5px #fff, 0 0 10px #fff, 0 0 15px #ff0000, 0 0 20px #ff0000; }
        to { text-shadow: 0 0 10px #fff, 0 0 20px #fff, 0 0 30px #ff0000, 0 0 40px #ff0000; }
      }
      .challenge-card {
        background: rgba(255, 255, 255, 0.95);
        border-radius: 15px;
        padding: 25px;
        margin: 20px 0;
        box-shadow: 0 8px 16px rgba(0,0,0,0.3);
        color: #333;
      }
      .question-title {
        font-size: 1.8em;
        color: #c41e3a;
        margin-bottom: 15px;
        font-weight: bold;
      }
      .question-text {
        font-size: 1.2em;
        margin-bottom: 15px;
        line-height: 1.6;
      }
      .hint-box {
        background: #fff3cd;
        border-left: 4px solid #ffc107;
        padding: 10px;
        margin: 10px 0;
        border-radius: 5px;
      }
      .answer-box {
        background: #d4edda;
        border-left: 4px solid #28a745;
        padding: 15px;
        margin: 10px 0;
        border-radius: 5px;
        font-family: 'Courier New', monospace;
        white-space: pre-wrap;
      }
      .points-badge {
        display: inline-block;
        background: #ffd700;
        color: #333;
        padding: 5px 15px;
        border-radius: 20px;
        font-weight: bold;
        font-size: 1.1em;
      }
      .score-display {
        position: fixed;
        top: 20px;
        right: 20px;
        background: rgba(255, 255, 255, 0.95);
        padding: 15px 25px;
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.3);
        font-size: 1.5em;
        font-weight: bold;
        color: #c41e3a;
        z-index: 1000;
      }
      .snow {
        position: fixed;
        top: -10px;
        z-index: 9999;
        pointer-events: none;
      }
      .btn-custom {
        margin: 5px;
        font-size: 1.1em;
      }
      .sidebar {
        background: rgba(255, 255, 255, 0.95);
        border-radius: 10px;
        padding: 20px;
        margin-top: 20px;
      }
    "))
  ),
  
  div(class = "main-title", "🎄 Christmas R Challenge 🎅"),
  
  div(class = "score-display",
      textOutput("scoreDisplay")
  ),
  
  fluidRow(
    column(3,
           div(class = "sidebar",
               h3("🎯 Challenges", style = "color: #c41e3a;"),
               uiOutput("challengeList"),
               hr(),
               h4("📊 Progress", style = "color: #2a5298;"),
               textOutput("progressText"),
               br(),
               actionButton("resetBtn", "🔄 Reset Progress", 
                           class = "btn btn-warning btn-block")
           )
    ),
    column(9,
           uiOutput("questionUI")
    )
  ),
  
  br(), br()
)

# Server
server <- function(input, output, session) {
  
  # Reactive values to store state
  state <- reactiveValues(
    completed = rep(FALSE, length(questions)),
    score = 0,
    currentQuestion = 1
  )
  
  # Score display
  output$scoreDisplay <- renderText({
    paste0("🌟 Score: ", state$score, "/", sum(sapply(questions, function(q) q$points)))
  })
  
  # Challenge list in sidebar
  output$challengeList <- renderUI({
    lapply(seq_along(questions), function(i) {
      q <- questions[[i]]
      status_icon <- if(state$completed[i]) "✅" else "⭐"
      btn_class <- if(state$completed[i]) "btn-success" else "btn-primary"
      
      actionButton(
        paste0("selectQ", i),
        paste(status_icon, q$title),
        class = paste("btn btn-sm btn-block", btn_class),
        style = "margin: 5px 0; text-align: left;"
      )
    })
  })
  
  # Progress text
  output$progressText <- renderText({
    completed_count <- sum(state$completed)
    total_count <- length(questions)
    paste0(completed_count, " / ", total_count, " completed\n",
           "(", round(completed_count/total_count * 100), "%)")
  })
  
  # Question selection observers
  observe({
    lapply(seq_along(questions), function(i) {
      observeEvent(input[[paste0("selectQ", i)]], {
        state$currentQuestion <- i
      })
    })
  })
  
  # Main question UI
  output$questionUI <- renderUI({
    q <- questions[[state$currentQuestion]]
    
    div(class = "challenge-card",
        div(class = "question-title", q$title),
        div(class = "points-badge", paste0("🎁 ", q$points, " points")),
        hr(),
        div(class = "question-text", q$question),
        
        if(!state$completed[state$currentQuestion]) {
          tagList(
            actionButton("showHint", "💡 Show Hint", class = "btn btn-info btn-custom"),
            actionButton("showAnswer", "🎯 Show Answer", class = "btn btn-warning btn-custom"),
            actionButton("markComplete", "✅ Mark as Complete", class = "btn btn-success btn-custom")
          )
        } else {
          div(
            style = "background: #28a745; color: white; padding: 15px; border-radius: 10px; font-size: 1.3em; text-align: center;",
            "✅ Challenge Completed!"
          )
        },
        
        conditionalPanel(
          condition = "input.showHint > 0",
          div(class = "hint-box",
              strong("💡 Hint: "), q$hint
          )
        ),
        
        conditionalPanel(
          condition = "input.showAnswer > 0",
          div(class = "answer-box",
              strong("🎯 Solution:"), br(), br(),
              q$answer
          )
        )
    )
  })
  
  # Mark as complete
  observeEvent(input$markComplete, {
    q <- questions[[state$currentQuestion]]
    if(!state$completed[state$currentQuestion]) {
      state$completed[state$currentQuestion] <- TRUE
      state$score <- state$score + q$points
      
      showNotification(
        paste0("🎉 Congratulations! You earned ", q$points, " points!"),
        type = "message",
        duration = 3
      )
      
      # Move to next incomplete question
      next_incomplete <- which(!state$completed)[1]
      if(!is.na(next_incomplete)) {
        state$currentQuestion <- next_incomplete
      }
    }
  })
  
  # Reset progress
  observeEvent(input$resetBtn, {
    showModal(modalDialog(
      title = "⚠️ Reset Progress",
      "Are you sure you want to reset all progress? This cannot be undone.",
      footer = tagList(
        modalButton("Cancel"),
        actionButton("confirmReset", "Reset", class = "btn-danger")
      )
    ))
  })
  
  observeEvent(input$confirmReset, {
    state$completed <- rep(FALSE, length(questions))
    state$score <- 0
    state$currentQuestion <- 1
    removeModal()
    showNotification("Progress reset! Let's start fresh! 🎄", type = "warning")
  })
  
}

# Run the app
shinyApp(ui = ui, server = server)
