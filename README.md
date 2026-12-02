# Campus Companion - MAD2 Laboratory Exercises 3 and 6

UIKit implementation of custom table cells, reusable announcement rows, and row-to-detail navigation.

Exercise 6 adds a Profile button with a photo picker, a locally saved JPEG profile photo, a campus map, and the distance from the user's current location. The campus coordinate can be changed in `ViewController.swift`. Location requires permission and a simulated or physical device location.

## Requirements covered

- Six `CampusAnnouncement` records with title, category, date, priority, and posted-by fields.
- Reusable `AnnouncementCell` rows with a category icon, title, subtitle, and urgent badge.
- Urgent rows are visually distinguished with a red icon and badge.
- Tapping a row opens a detail view that displays every required announcement field.
- The original Explore Campus flow remains available and unaffected.

## Run

1. Open `CampusCompanion.xcodeproj` in Xcode 15 or later on macOS.
2. Select any iOS Simulator and press Run.
3. Select **Campus Announcements**, then tap any row to view its details.

## Verification scenarios

| Scenario | Expected result |
| --- | --- |
| Open Campus Announcements | Six announcement rows render with icons and category/date subtitles. |
| Open Enrollment Period Extended | Detail screen shows category, date, **Urgent** priority, and posted-by office. |
| Use Explore Campus | The original personalized welcome flow still works. |

Capture submission screenshots after running in the iOS Simulator on macOS.
