Flutter Overlay Widget Demo
1. What It Does
Shows Overlays, which float above other content.
Three types:
Info Popup – explains overlays.


Confirmation Dialog – confirm/cancel actions.


Success Notification – shows success messages.


Use in apps: Tooltips, dialogs, notifications.

2. Key Widgets & Code
_OverlayCard – popup card with title, body, and actions.


_OverlayTriggerButton – button that shows the overlay when tapped.


_AnimatedOverlayWrapper – adds fade + scale animation and lets users tap outside to dismiss.


OverlayEntry – inserts overlay above all other widgets.


How it works:
Tap a button → _showOverlay() creates an OverlayEntry → wraps it in _AnimatedOverlayWrapper → inserts it on top of the screen → overlay can be dismissed by tapping buttons or outside.

3. Three Properties to Highlight
_OverlayCard.title → heading text.


_OverlayCard.actions → buttons and styles.


_AnimatedOverlayWrapper.scaleAnimation → popup zoom effect.



4. Notes
Overlays are useful for messages, dialogs, and notifications without leaving the current screen.


Animations make overlays smooth and interactive.


Code is modular and easy to customize.



5. How to Run the Project
Requirements:
Flutter SDK installed


A device or emulator


Steps:
Clone the repository:

 git clone <your-repo-link>


Navigate into the project folder:

 cd overlay_demo


Get dependencies:

 flutter pub get


Run the app:

 flutter run


Make sure a device or emulator is connected before running the project.


