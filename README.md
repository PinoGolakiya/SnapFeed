# 📸 SnapFeed 

SnapFeed  is a Flutter application built as a practical assignment to demonstrate image handling, layout rendering, Base64 local storage, and responsive feed UI using GetX architecture.

The app allows users to select multiple images, upload them sequentially, store them locally in Base64 format, and display them in two different feed layouts — Fixed Card Feed and Dynamic Card Feed.

Flutter Version : 3.22.2
##  Run App

Connect device or start emulator, then run:

flutter run
# 📱 How To Use App

1. Open app
2. Tap **Select Multiple Images**
3. Choose images from gallery
4. Images upload sequentially
5. Open:
    - Fixed Card Feed
    - Dynamic Card Feed
6. Scroll and view feeds
---

# 🚀 Features Implemented

## ✅ Image Selection
- Select multiple images from device gallery
- Supports various sizes and orientations
    - Portrait
    - Landscape
    - Square
- Original quality preserved (no compression applied)

## ✅ Sequential Upload (One-by-One)
- Images are processed and uploaded one at a time
- Async sequential handling implemented
- Upload progress state handled in UI

## ✅ Base64 Local Storage
- Each image converted to Base64 string
- Stored locally using persistent storage
- Data restored on app restart

## ✅ Fixed Card Layout Feed
- Each card occupies **70% of screen height**
- Image rendered using `BoxFit.contain`
- No stretching or distortion
- Proper handling of portrait/landscape/square images
- Letterbox background used for aspect safety
- Rounded card UI with elevation

## ✅ Dynamic Card Layout Feed (Instagram/Twitter Style)
- Card height automatically adjusts based on image aspect ratio
- Aspect ratio calculated using image codec
- Natural display without cropping or distortion
- Smooth scrolling feed layout
- Shimmer skeleton loader while aspect ratio loads

## ✅ UI Enhancements
- Clean Material UI
- Rounded cards with elevation
- Empty state handling
- Loading indicators
- Shimmer placeholders for dynamic feed
- Responsive spacing and padding
- Bouncing scroll physics

## ✅ Architecture
- GetX state management
- Clean folder structure
- Controller + Service separation
- Reusable widgets

---


