# AnimationsUIKit

**Author**: Hernán Rodríguez  
**Contact**: hernanrg85@gmail.com

## Overview

`AnimationsUIKit` is a Swift library that extends `UIView` with various animation methods, including fade, slide, bounce, shake, rotate, and zoom effects.

## Installation

### Swift Package Manager

To integrate `AnimationsUIKit` into your Xcode project using Swift Package Manager:

1. Open your project in Xcode.
2. Navigate to **File > Add Packages**.
3. Enter the repository URL: `https://github.com/HerniRG/AnimationsUIKit.git`.
4. Choose the version or branch you want to install.
5. Click **Add Package**.

## Usage

Import the library:

```swift
import AnimationsUIKit
```

Then, you can use the provided animation methods on any `UIView` instance:

```swift
let view = UIView()
view.fadeIn()
view.slideInFromLeft()
```

## Animations

### Fade Animations
- `fadeIn` - Fade in from transparent to opaque
- `fadeOut` - Fade out from opaque to transparent
- `fadeInUp` - Fade in while moving up
- `fadeInDown` - Fade in while moving down
- `fadeOutDown` - Fade out while moving down
- `fadeOutUp` - Fade out while moving up
- `fadeInLeft` - Fade in from the left
- `fadeInRight` - Fade in from the right
- `fadeOutLeft` - Fade out to the left
- `fadeOutRight` - Fade out to the right

### Slide Animations
- `slideInFromLeft` - Slide in from the left edge
- `slideInFromRight` - Slide in from the right edge
- `slideInFromTop` - Slide in from the top edge
- `slideInFromBottom` - Slide in from the bottom edge
- `slideOutToRight` - Slide out to the right edge
- `slideOutToLeft` - Slide out to the left edge
- `slideOutToBottom` - Slide out to the bottom edge
- `slideOutToTop` - Slide out to the top edge

### Bounce Animations
- `bounce` - Simple bounce effect
- `bounceIn` - Bounce in with spring effect
- `bounceOut` - Bounce out with spring effect

### Pulse Animations
- `pulse` - Pulsating scale effect
- `pulseBig` - Large pulsating effect
- `pulseSmall` - Small pulsating effect

### Flash Animations
- `flash` - Flash opacity effect
- `flashBorder` - Flash border color effect

### Swing Animations
- `swing` - Swing rotation effect
- `swingLeft` - Swing from left anchor
- `swingRight` - Swing from right anchor

### Shake & Wobble Animations
- `shake` - Horizontal shake effect
- `wobble` - Wobble rotation effect
- `headShake` - Head shake effect
- `jiggle` - Continuous jiggle effect (infinite)
- `stopJiggle` - Stop the jiggle animation

### Jello & Rubber Band
- `jello` - Jello skew effect
- `rubberBand` - Rubber band stretch effect

### Heartbeat Animation
- `heartbeat` - Double heartbeat pulse effect

### Rotate Animations
- `rotate360` - Continuous 360° rotation
- `rotateLeft` - Rotate to the left by degrees
- `rotateRight` - Rotate to the right by degrees
- `flip` - Flip from left
- `flipHorizontal` - Flip from right
- `flipVertical` - Flip from top
- `flipInX` - 3D flip in on X-axis
- `flipInY` - 3D flip in on Y-axis
- `flipOutX` - 3D flip out on X-axis
- `flipOutY` - 3D flip out on Y-axis

### Zoom Animations
- `zoomIn` - Zoom in effect
- `zoomOut` - Zoom out effect
- `zoomInBounce` - Zoom in with bounce effect
- `zoomOutBounce` - Zoom out with bounce effect

### Roll Animations
- `rollIn` - Roll in from left with rotation
- `rollOut` - Roll out to right with rotation

### LightSpeed Animations
- `lightSpeedIn` - Fast entry from right
- `lightSpeedOut` - Fast exit to right

### Special Animations
- `hinge` - Hinge rotation and fall effect
- `jackInTheBox` - Jack in the box pop effect
- `tada` - Attention-grabbing tada effect

### Scale Animations
- `scaleUp` - Scale up to a larger size
- `scaleDown` - Scale down to a smaller size
- `scaleToIdentity` - Reset scale to original size

### Perspective Animations
- `perspectiveDown` - 3D perspective tilt down
- `perspectiveUp` - 3D perspective tilt up
- `perspectiveLeft` - 3D perspective tilt left
- `perspectiveRight` - 3D perspective tilt right
- `resetPerspective` - Reset 3D perspective to identity

Each method comes with customizable parameters for duration, delay, and completion handlers.

## License

`AnimationsUIKit` is available under the MIT license. See the [LICENSE](LICENSE) file for more information.
