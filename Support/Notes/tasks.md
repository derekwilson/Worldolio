# Steps to get to MVP

The plan

## Foundations

1. Use NLog config from SolarTools
1. MixPanel for analytics
1. MS Dependency injection, see PodcastUtilities
1. Moq for testing

## Data and domain objects - WOData

1. copy cities.csv and countries.csv
1. convert windows TZ ID to IANA
1. update cities.csv to use IANA
1. load csv into sqlite db
1. write DB tester to check IANA ids are OK in NodaTime
1. port domain objects - City and Country
1. write DB repository
1. add in geocalculator

## UI - CLI

1. Implement help and usage text
1. Setup logging and DI
1. Implement find for cities and countries
1. Implement clitylist for current time
1. Allow date and time to be specified for clitylist

## UI - using MAUI

Done

1. Get logging to work using NLog
1. Get Dependency Injection to work
1. Get exception handling and logging to work
1. Deploy sqlite DB and access it
1. different package names for debug and release
1. Navigate to an about screen and back
1. Get tabs to work
1. Display a city grid
1. Implement timer to update times in the grid
1. Implement date and time picker for plan tab
1. Stop leaking NodaTime data types from Worldolio.Data, it should only be used internally
1. persistent settings
1. build a release app for windows
1. build a release app for android
1. display build type debug/release and build time or git id on about form
1. refresh the city list/grid/plan when returning from about/settings
1. Update to .NET 10 / VS 2026
1. use TabbedPage with embedded ContentPage and On<Microsoft.Maui.Controls.PlatformConfiguration.Android>.SetIsSwipePagingEnabled(true)
1. sort out the render colours for the navigation area
1. rework tabbar partial view to be pure code as the XAML does not really do anything
1. only reload UI when the settings change, make swipe smoother on Android
1. debounce the Toolbar buttons that navigate to modal pages - on Android
1. enable FontImageSource to be bound to a global static class
1. select an item in a CollectionView and launch a details view
1. replace Frame with Border
1. fix scrolling on the Plan page
1. get ripple to work on ImageButton on android - actually replace ImageButton with Border/Label as its more flexible
1. create partial control using bindings on the custom button using font icons FontIconButton
1. TimePlanner should use the selected time on the top city on the grid
1. Move image loading to the resource helper
1. stop timer on CityGrid when page is not visible
1. Convert from Position[] to Path directly
1. Render current cities on the map
1. Implement Map page
1. fix the drag and click handler clashing on the map
1. Implement tap handler on map
1. remember the position of the window on Windows
1. pass parameters from one page to another using the navigation helper
1. get crash reporting to work - Sentry?
1. Debounce Done/Close buttons on the About and Settings page as they crash on Android
1. write instructions to update DB
1. Implement add city from tapping the map display nearby cities
1. Add ability to manipulate the the cities (Delete and reorder) to settings page
1. Move Done buttons (About and Settings) to toolbar helper and out of the page XAML
1. get dark theme to work
1. custom selection lists
1. implement mechanism to update the DB - or read from an in memory db
1. implement drag and drop to reorder cities on settings page

Todo

1. align timer on the start of a minute
1. get render to work when switching between dark and light mode
1. get edge to edge to work properly on Android - colour the top status bar text
1. auto size font when window changes size
1. get analytics to work
1. show when an item is in daylight
1. write details page for selected city
1. write add city by country page
1. keyboard support on Windows - select item from grid using enter
1. keyboard support on Android
1. revisit if we can do DI into the ContentPage from TabbedPage in XAML

Optimise

1. resolve optimisation warnings in release builds
1. Investigate using a ObservableRangeCollection rather than ObservableCollection for updating collections
1. In settings page the operations should act on the ObservableCollection and then it be saved to settings, not the other way around
1. stop reloading from the DB when the usersettings need to be refreshed, cache City model objects in usersettings, eliminate _citiesRepo.GetByIdsAsync
1. maybe have a CurrentCitiesProvider which is the global cache of cities held as ObservableCollection<CityViewModel>, then we can manipulate the singleton cache and the app will update without all the reloading


