# Getting started

CensusMapper shows Canadian census data on interactive maps. Each map shows one topic, such as the share of renters, median income or the age of the population, for every region from all of Canada down to city blocks. Anyone can make maps, and many are made by CensusMapper users.

## Finding a map

[censusmapper.ca](https://censusmapper.ca) opens on a featured map. To find others, click the search bar at the top:

- **Featured**: maps picked by the CensusMapper team. A good place to start.
- **All Maps**: all published maps.
- **My Maps**: the maps you made, and the ones you've recently opened from search.

Type in the search bar to search map titles. The filter button next to it limits the results to one census year.

## Moving around

Drag to move the map and scroll or pinch to zoom. The buttons at the top left of the map let you:

- search for a place or address (**Search regions in Canada…**),
- zoom, rotate and go to your own location,
- switch to full screen,
- turn background layers such as roads, buildings and place names on or off (**Map layers**).

The map shows larger regions when you're zoomed out and smaller ones as you zoom in: provinces, then census divisions and metropolitan areas, then municipalities, census tracts, and finally dissemination areas, the smallest regions with full census data.

The address in your browser's address bar keeps track of what you're looking at, so you can bookmark it or send it to someone and they'll see the same view.

## Reading a map

The sidebar shows the map's title, the census year, who made it, and a chart of the values for the regions on screen. Below that, the map's author usually explains what the map shows.

- **Hover** over a region to highlight it on the map and in the chart. Hover over a bar in the chart to highlight the matching regions on the map.
- **Click** a region to see its details: its name and type, the map's value, its population, dwellings and households, and the values of the census variables the map uses (**All variables…**). Click the region again to close it.

The **legend** at the bottom of the map shows which colour stands for which values. The ring next to it shows how many regions on screen fall in each colour. If most regions share one or two colours, click the ring (**Rebalance colours**) to spread the colours evenly over the regions you're looking at. Click it again to go back to the map's own colours.

Some maps show several related variables, for example population in different age groups. Buttons in the sidebar switch between them.

Regions without data are shown in **dark grey**. See [Understanding census data](census-data.md) for why data can be missing.

## Sharing and using a map

The sidebar has a **Share** button for sending a link by email or on social media. A private map can't be shared until its owner makes it public.

The **⋮** menu at the top of the sidebar has more options:

- **Clone map**: make your own copy of the map in the [map editor](map-editor.md), for example to change the colours or show a different region.
- **Download data in view**: download the data for all regions on screen as a CSV file (in a ZIP with a description and licence) or as JSON. You need to be logged in, which is free.
- **R code for this view (cancensus)**: R code that downloads the same data with the [cancensus](https://mountainmath.github.io/cancensus/) package and recreates the map. See [API](api.md).
- **Edit map**: for your own maps.

## Language

CensusMapper is available in English and French. To switch to French, add `?lang=fr` to the address, for example [censusmapper.ca/?lang=fr](https://censusmapper.ca/?lang=fr). CensusMapper remembers your choice. Map titles and descriptions are written by their authors, usually in one language only.

## On a phone

On small screens the sidebar becomes a panel at the bottom of the screen. Drag it up to see the chart and description, and down to see more of the map.

## Guided tour

For a short tour of the map view, choose **Tutorial** > **Start Tutorial** at the top of the page.
