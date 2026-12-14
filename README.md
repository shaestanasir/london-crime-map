# London Crime Map

An interactive map of street-level crime in London, built with **R Shiny** and **Leaflet**.

🔗 **Live demo:** https://dhq0mr-shaesta0nasir0syeda.shinyapps.io/london-crime-map/
![London Crime Map screenshot](screenshot.png)

## What it does
- Shows **88,949 crimes** reported by the Metropolitan Police in **October 2026**
- Filter by **borough** and **crime type**
- Crimes group into clusters when zoomed out and split into single points when zoomed in
- Click a point to see the crime type and street
- A bar chart shows the most common crime types for the current filter

## Built with
- R, Shiny, Leaflet, dplyr, readr
- OpenStreetMap map tiles

## How to run it
1. Install R and RStudio.
2. Install the packages:
   ```r
   install.packages(c("shiny", "leaflet", "dplyr", "readr"))
   ```
3. Download the data from [data.police.uk/data](https://data.police.uk/data/): choose a month, tick **Metropolitan Police Service** and **Include crime data**, and click **Generate file**.
4. Unzip it and put the CSV inside a folder called `data` in this project.
5. Open `app.R` in RStudio and click **Run App**.

## Data
Crime data from [data.police.uk](https://data.police.uk/), available under the
[Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/).
Locations are approximate: police.uk places each crime near the street, not the exact address, to protect privacy.

## Author
Syeda Shaesta Nasir: [GitHub](https://github.com/shaestanasir) · [LinkedIn](https://www.linkedin.com/in/syeda-shaesta-nasir)
