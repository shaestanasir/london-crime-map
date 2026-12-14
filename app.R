# London Crime Map
# Shows one month of street-level crime in London (Metropolitan Police)
# Data: data.police.uk (Open Government Licence)

library(shiny)
library(leaflet)
library(dplyr)
library(readr)

# 1. Load the data -------------------------------------------------------
file <- list.files("data", pattern = "street\\.csv$",
                   recursive = TRUE, full.names = TRUE)[1]

crimes <- read_csv(file, show_col_types = FALSE) |>
  filter(!is.na(Longitude), !is.na(Latitude)) |>
  rename(Type = `Crime type`, Area = `LSOA name`) |>
  mutate(Borough = sub(" [0-9]{3}[A-Z]$", "", Area))   # "Bromley 001A" -> "Bromley"

month <- crimes$Month[1]

# 2. The page layout -----------------------------------------------------
ui <- fluidPage(
  titlePanel(paste("London Crime Map -", month)),
  sidebarLayout(
    sidebarPanel(
      selectInput("borough", "Borough",
                  choices = c("All", sort(unique(crimes$Borough)))),
      selectInput("type", "Crime type",
                  choices = c("All", sort(unique(crimes$Type)))),
      h4(textOutput("count")),
      plotOutput("bar", height = 300)
    ),
    mainPanel(leafletOutput("map", height = 650))
  )
)

# 3. What happens when you pick things -----------------------------------
server <- function(input, output) {
  
  filtered <- reactive({
    d <- crimes
    if (input$borough != "All") d <- filter(d, Borough == input$borough)
    if (input$type != "All")    d <- filter(d, Type == input$type)
    d
  })
  
  output$count <- renderText(
    paste(format(nrow(filtered()), big.mark = ","), "crimes")
  )
  
  output$bar <- renderPlot({
    top <- filtered() |> count(Type, sort = TRUE) |> head(8)
    par(mar = c(4, 12, 1, 1))
    barplot(rev(top$n), names.arg = rev(top$Type),
            horiz = TRUE, las = 1, col = "steelblue")
  })
  
  output$map <- renderLeaflet({
    leaflet(filtered()) |>
      addTiles() |>
      addCircleMarkers(
        lng = ~Longitude, lat = ~Latitude,
        radius = 5, stroke = FALSE, fillOpacity = 0.7,
        popup = ~paste0("<b>", Type, "</b><br>", Location),
        clusterOptions = markerClusterOptions()
      )
  })
}

shinyApp(ui, server)