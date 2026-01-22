// The Swift Programming Language
// https://docs.swift.org/swift-book

#if canImport(UIKit)
import UIKit

public extension UIView {
    // MARK: - Fade Animations
    
    func fadeIn(duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting fadeIn animation")
        self.alpha = 0
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseOut, animations: {
            self.alpha = 1
        }) { _ in
            print("Completed fadeIn animation")
            completion?()
        }
    }
    
    func fadeOut(duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting fadeOut animation")
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseOut, animations: {
            self.alpha = 0
        }) { _ in
            print("Completed fadeOut animation")
            completion?()
        }
    }
    
    func fadeInUp(yOffset: CGFloat = 20, duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting fadeInUp animation")
        self.alpha = 0
        self.transform = CGAffineTransform(translationX: 0, y: yOffset)
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseOut, animations: {
            self.alpha = 1
            self.transform = .identity
        }) { _ in
            print("Completed fadeInUp animation")
            completion?()
        }
    }
    
    func fadeOutDown(yOffset: CGFloat = 20, duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting fadeOutDown animation")
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseIn, animations: {
            self.alpha = 0
            self.transform = CGAffineTransform(translationX: 0, y: yOffset)
        }) { _ in
            print("Completed fadeOutDown animation")
            completion?()
        }
    }

    func fadeInDown(yOffset: CGFloat = 20, duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting fadeInDown animation")
        self.alpha = 0
        self.transform = CGAffineTransform(translationX: 0, y: -yOffset)
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseOut, animations: {
            self.alpha = 1
            self.transform = .identity
        }) { _ in
            print("Completed fadeInDown animation")
            completion?()
        }
    }

    func fadeOutUp(yOffset: CGFloat = 20, duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting fadeOutUp animation")
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseIn, animations: {
            self.alpha = 0
            self.transform = CGAffineTransform(translationX: 0, y: -yOffset)
        }) { _ in
            print("Completed fadeOutUp animation")
            completion?()
        }
    }

    func fadeInLeft(xOffset: CGFloat = 20, duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting fadeInLeft animation")
        self.alpha = 0
        self.transform = CGAffineTransform(translationX: -xOffset, y: 0)
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseOut, animations: {
            self.alpha = 1
            self.transform = .identity
        }) { _ in
            print("Completed fadeInLeft animation")
            completion?()
        }
    }

    func fadeInRight(xOffset: CGFloat = 20, duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting fadeInRight animation")
        self.alpha = 0
        self.transform = CGAffineTransform(translationX: xOffset, y: 0)
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseOut, animations: {
            self.alpha = 1
            self.transform = .identity
        }) { _ in
            print("Completed fadeInRight animation")
            completion?()
        }
    }

    func fadeOutLeft(xOffset: CGFloat = 20, duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting fadeOutLeft animation")
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseIn, animations: {
            self.alpha = 0
            self.transform = CGAffineTransform(translationX: -xOffset, y: 0)
        }) { _ in
            print("Completed fadeOutLeft animation")
            completion?()
        }
    }

    func fadeOutRight(xOffset: CGFloat = 20, duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting fadeOutRight animation")
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseIn, animations: {
            self.alpha = 0
            self.transform = CGAffineTransform(translationX: xOffset, y: 0)
        }) { _ in
            print("Completed fadeOutRight animation")
            completion?()
        }
    }
    
    // MARK: - Slide Animations
    
    func slideInFromLeft(duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting slideInFromLeft animation")
        let originalFrame = self.frame
        self.frame.origin.x = -self.frame.width
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseOut, animations: {
            self.frame = originalFrame
        }) { _ in
            print("Completed slideInFromLeft animation")
            completion?()
        }
    }
    
    func slideOutToRight(duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting slideOutToRight animation")
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseIn, animations: {
            self.frame.origin.x += UIScreen.main.bounds.width
        }) { _ in
            print("Completed slideOutToRight animation")
            completion?()
        }
    }
    
    func slideInFromTop(duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting slideInFromTop animation")
        let originalFrame = self.frame
        self.frame.origin.y = -self.frame.height
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseOut, animations: {
            self.frame = originalFrame
        }) { _ in
            print("Completed slideInFromTop animation")
            completion?()
        }
    }
    
    func slideOutToBottom(duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting slideOutToBottom animation")
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseIn, animations: {
            self.frame.origin.y += UIScreen.main.bounds.height
        }) { _ in
            print("Completed slideOutToBottom animation")
            completion?()
        }
    }

    func slideInFromRight(duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting slideInFromRight animation")
        let originalFrame = self.frame
        self.frame.origin.x = UIScreen.main.bounds.width
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseOut, animations: {
            self.frame = originalFrame
        }) { _ in
            print("Completed slideInFromRight animation")
            completion?()
        }
    }

    func slideInFromBottom(duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting slideInFromBottom animation")
        let originalFrame = self.frame
        self.frame.origin.y = UIScreen.main.bounds.height
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseOut, animations: {
            self.frame = originalFrame
        }) { _ in
            print("Completed slideInFromBottom animation")
            completion?()
        }
    }

    func slideOutToLeft(duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting slideOutToLeft animation")
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseIn, animations: {
            self.frame.origin.x = -self.frame.width
        }) { _ in
            print("Completed slideOutToLeft animation")
            completion?()
        }
    }

    func slideOutToTop(duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting slideOutToTop animation")
        UIView.animate(withDuration: duration, delay: delay, options: .curveEaseIn, animations: {
            self.frame.origin.y = -self.frame.height
        }) { _ in
            print("Completed slideOutToTop animation")
            completion?()
        }
    }
    
    // MARK: - Bounce Animations
    
    func bounce(duration: TimeInterval = 0.3, scale: CGFloat = 1.2, completion: (() -> Void)? = nil) {
        print("Starting bounce animation")
        UIView.animate(withDuration: duration / 2, animations: {
            self.transform = CGAffineTransform(scaleX: scale, y: scale)
        }) { _ in
            UIView.animate(withDuration: duration / 2, animations: {
                self.transform = .identity
            }) { _ in
                print("Completed bounce animation")
                completion?()
            }
        }
    }
    
    func bounceIn(duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting bounceIn animation")
        self.alpha = 0
        self.transform = CGAffineTransform(scaleX: 0.3, y: 0.3)
        UIView.animate(withDuration: duration, delay: delay, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.8, options: .curveEaseOut, animations: {
            self.alpha = 1
            self.transform = .identity
        }) { _ in
            print("Completed bounceIn animation")
            completion?()
        }
    }
    
    func bounceOut(duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: (() -> Void)? = nil) {
        print("Starting bounceOut animation")
        UIView.animate(withDuration: duration, delay: delay, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.8, options: .curveEaseIn, animations: {
            self.alpha = 0
            self.transform = CGAffineTransform(scaleX: 0.3, y: 0.3)
        }) { _ in
            print("Completed bounceOut animation")
            completion?()
        }
    }
    
    // MARK: - Pulse Animations

    func pulse(duration: TimeInterval = 0.3, scale: CGFloat = 1.1, repeatCount: Float = 1, completion: (() -> Void)? = nil) {
        print("Starting pulse animation")
        UIView.animate(withDuration: duration / 2, animations: {
            self.transform = CGAffineTransform(scaleX: scale, y: scale)
        }) { _ in
            UIView.animate(withDuration: duration / 2, animations: {
                self.transform = .identity
            }) { _ in
                if repeatCount > 1 {
                    self.pulse(duration: duration, scale: scale, repeatCount: repeatCount - 1, completion: completion)
                } else {
                    print("Completed pulse animation")
                    completion?()
                }
            }
        }
    }

    func pulseBig(duration: TimeInterval = 0.5, completion: (() -> Void)? = nil) {
        print("Starting pulseBig animation")
        UIView.animate(withDuration: duration / 2, animations: {
            self.transform = CGAffineTransform(scaleX: 1.3, y: 1.3)
        }) { _ in
            UIView.animate(withDuration: duration / 2, animations: {
                self.transform = .identity
            }) { _ in
                print("Completed pulseBig animation")
                completion?()
            }
        }
    }

    func pulseSmall(duration: TimeInterval = 0.3, completion: (() -> Void)? = nil) {
        print("Starting pulseSmall animation")
        UIView.animate(withDuration: duration / 2, animations: {
            self.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
        }) { _ in
            UIView.animate(withDuration: duration / 2, animations: {
                self.transform = .identity
            }) { _ in
                print("Completed pulseSmall animation")
                completion?()
            }
        }
    }

    // MARK: - Flash Animations

    func flash(duration: TimeInterval = 0.5, repeatCount: Int = 2, completion: (() -> Void)? = nil) {
        print("Starting flash animation")
        let originalAlpha = self.alpha

        func performFlash(remaining: Int) {
            if remaining <= 0 {
                self.alpha = originalAlpha
                print("Completed flash animation")
                completion?()
                return
            }

            UIView.animate(withDuration: duration / 4, animations: {
                self.alpha = 0.0
            }) { _ in
                UIView.animate(withDuration: duration / 4, animations: {
                    self.alpha = originalAlpha
                }) { _ in
                    performFlash(remaining: remaining - 1)
                }
            }
        }

        performFlash(remaining: repeatCount)
    }

    func flashBorder(duration: TimeInterval = 0.5, borderColor: UIColor = .red, borderWidth: CGFloat = 3, repeatCount: Int = 2, completion: (() -> Void)? = nil) {
        print("Starting flashBorder animation")
        let originalBorderColor = self.layer.borderColor
        let originalBorderWidth = self.layer.borderWidth

        func performFlash(remaining: Int) {
            if remaining <= 0 {
                self.layer.borderColor = originalBorderColor
                self.layer.borderWidth = originalBorderWidth
                print("Completed flashBorder animation")
                completion?()
                return
            }

            UIView.animate(withDuration: duration / 4, animations: {
                self.layer.borderColor = borderColor.cgColor
                self.layer.borderWidth = borderWidth
            }) { _ in
                UIView.animate(withDuration: duration / 4, animations: {
                    self.layer.borderColor = UIColor.clear.cgColor
                    self.layer.borderWidth = 0
                }) { _ in
                    performFlash(remaining: remaining - 1)
                }
            }
        }

        performFlash(remaining: repeatCount)
    }

    // MARK: - Swing Animation

    func swing(duration: TimeInterval = 1.0, completion: (() -> Void)? = nil) {
        print("Starting swing animation")
        let animation = CAKeyframeAnimation(keyPath: "transform.rotation")
        animation.values = [0, 0.15, -0.15, 0.10, -0.10, 0.05, 0]
        animation.keyTimes = [0, 0.2, 0.4, 0.6, 0.8, 0.9, 1.0]
        animation.duration = duration
        animation.isAdditive = true

        CATransaction.begin()
        CATransaction.setCompletionBlock {
            print("Completed swing animation")
            completion?()
        }
        self.layer.add(animation, forKey: "swing")
        CATransaction.commit()
    }

    func swingLeft(duration: TimeInterval = 0.6, completion: (() -> Void)? = nil) {
        print("Starting swingLeft animation")
        self.layer.anchorPoint = CGPoint(x: 0.0, y: 0.0)

        let animation = CAKeyframeAnimation(keyPath: "transform.rotation")
        animation.values = [0, -0.3, 0.2, -0.1, 0]
        animation.keyTimes = [0, 0.3, 0.6, 0.8, 1.0]
        animation.duration = duration

        CATransaction.begin()
        CATransaction.setCompletionBlock {
            self.layer.anchorPoint = CGPoint(x: 0.5, y: 0.5)
            print("Completed swingLeft animation")
            completion?()
        }
        self.layer.add(animation, forKey: "swingLeft")
        CATransaction.commit()
    }

    func swingRight(duration: TimeInterval = 0.6, completion: (() -> Void)? = nil) {
        print("Starting swingRight animation")
        self.layer.anchorPoint = CGPoint(x: 1.0, y: 0.0)

        let animation = CAKeyframeAnimation(keyPath: "transform.rotation")
        animation.values = [0, 0.3, -0.2, 0.1, 0]
        animation.keyTimes = [0, 0.3, 0.6, 0.8, 1.0]
        animation.duration = duration

        CATransaction.begin()
        CATransaction.setCompletionBlock {
            self.layer.anchorPoint = CGPoint(x: 0.5, y: 0.5)
            print("Completed swingRight animation")
            completion?()
        }
        self.layer.add(animation, forKey: "swingRight")
        CATransaction.commit()
    }

    // MARK: - Wobble Animation

    func wobble(duration: TimeInterval = 0.8, completion: (() -> Void)? = nil) {
        print("Starting wobble animation")
        let animation = CAKeyframeAnimation()
        animation.keyPath = "transform.rotation"
        animation.values = [0, 0.05, -0.05, 0.03, -0.03, 0.02, -0.02, 0]
        animation.keyTimes = [0, 0.15, 0.30, 0.45, 0.60, 0.75, 0.90, 1.0]
        animation.duration = duration
        animation.isAdditive = true

        CATransaction.begin()
        CATransaction.setCompletionBlock {
            print("Completed wobble animation")
            completion?()
        }
        self.layer.add(animation, forKey: "wobble")
        CATransaction.commit()
    }

    // MARK: - Jello Animation

    func jello(duration: TimeInterval = 0.8, completion: (() -> Void)? = nil) {
        print("Starting jello animation")
        let animation = CAKeyframeAnimation()
        animation.keyPath = "transform"
        animation.values = [
            NSValue(caTransform3D: CATransform3DIdentity),
            NSValue(caTransform3D: CATransform3DMakeSkew(x: -0.125, y: 0.125)),
            NSValue(caTransform3D: CATransform3DMakeSkew(x: 0.125, y: -0.125)),
            NSValue(caTransform3D: CATransform3DMakeSkew(x: -0.075, y: 0.075)),
            NSValue(caTransform3D: CATransform3DMakeSkew(x: 0.075, y: -0.075)),
            NSValue(caTransform3D: CATransform3DMakeSkew(x: -0.05, y: 0.05)),
            NSValue(caTransform3D: CATransform3DIdentity)
        ]
        animation.keyTimes = [0, 0.222, 0.333, 0.444, 0.555, 0.666, 1.0]
        animation.duration = duration

        CATransaction.begin()
        CATransaction.setCompletionBlock {
            print("Completed jello animation")
            completion?()
        }
        self.layer.add(animation, forKey: "jello")
        CATransaction.commit()
    }

    // MARK: - Heartbeat Animation

    func heartbeat(duration: TimeInterval = 1.0, completion: (() -> Void)? = nil) {
        print("Starting heartbeat animation")
        UIView.animate(withDuration: duration * 0.1, animations: {
            self.transform = CGAffineTransform(scaleX: 1.3, y: 1.3)
        }) { _ in
            UIView.animate(withDuration: duration * 0.1, animations: {
                self.transform = .identity
            }) { _ in
                UIView.animate(withDuration: duration * 0.1, delay: duration * 0.05, animations: {
                    self.transform = CGAffineTransform(scaleX: 1.3, y: 1.3)
                }) { _ in
                    UIView.animate(withDuration: duration * 0.1, animations: {
                        self.transform = .identity
                    }) { _ in
                        print("Completed heartbeat animation")
                        completion?()
                    }
                }
            }
        }
    }

    // MARK: - Rubber Band Animation

    func rubberBand(duration: TimeInterval = 0.8, completion: (() -> Void)? = nil) {
        print("Starting rubberBand animation")
        let animation = CAKeyframeAnimation()
        animation.keyPath = "transform"
        animation.values = [
            NSValue(caTransform3D: CATransform3DIdentity),
            NSValue(caTransform3D: CATransform3DMakeScale(1.25, 0.75, 1.0)),
            NSValue(caTransform3D: CATransform3DMakeScale(0.75, 1.25, 1.0)),
            NSValue(caTransform3D: CATransform3DMakeScale(1.15, 0.85, 1.0)),
            NSValue(caTransform3D: CATransform3DMakeScale(0.95, 1.05, 1.0)),
            NSValue(caTransform3D: CATransform3DIdentity)
        ]
        animation.keyTimes = [0, 0.3, 0.4, 0.5, 0.65, 1.0]
        animation.duration = duration

        CATransaction.begin()
        CATransaction.setCompletionBlock {
            print("Completed rubberBand animation")
            completion?()
        }
        self.layer.add(animation, forKey: "rubberBand")
        CATransaction.commit()
    }

    // MARK: - Shake Animations
    
    func shake(repeatCount: Float = 2, duration: TimeInterval = 0.1, offset: CGFloat = 10, completion: (() -> Void)? = nil) {
        print("Starting shake animation")
        let animation = CABasicAnimation(keyPath: "position")
        animation.duration = duration
        animation.repeatCount = repeatCount
        animation.autoreverses = true
        animation.fromValue = CGPoint(x: self.center.x - offset, y: self.center.y)
        animation.toValue = CGPoint(x: self.center.x + offset, y: self.center.y)
        self.layer.add(animation, forKey: "shake")
        print("Completed shake animation")
        completion?()
    }
    
    // MARK: - Rotate Animations
    
    func rotate360(duration: TimeInterval = 1.0, repeatCount: Float = Float.infinity) {
        print("Starting rotate360 animation")
        let rotation = CABasicAnimation(keyPath: "transform.rotation")
        rotation.fromValue = 0
        rotation.toValue = Double.pi * 2
        rotation.duration = duration
        rotation.repeatCount = repeatCount
        self.layer.add(rotation, forKey: "rotate360")
        print("Added rotate360 animation")
    }

    func rotateLeft(duration: TimeInterval = 0.5, degrees: CGFloat = 90, completion: (() -> Void)? = nil) {
        print("Starting rotateLeft animation")
        UIView.animate(withDuration: duration, animations: {
            self.transform = CGAffineTransform(rotationAngle: -degrees * .pi / 180)
        }) { _ in
            print("Completed rotateLeft animation")
            completion?()
        }
    }

    func rotateRight(duration: TimeInterval = 0.5, degrees: CGFloat = 90, completion: (() -> Void)? = nil) {
        print("Starting rotateRight animation")
        UIView.animate(withDuration: duration, animations: {
            self.transform = CGAffineTransform(rotationAngle: degrees * .pi / 180)
        }) { _ in
            print("Completed rotateRight animation")
            completion?()
        }
    }

    func flip(duration: TimeInterval = 0.5, completion: (() -> Void)? = nil) {
        print("Starting flip animation")
        UIView.transition(with: self, duration: duration, options: .transitionFlipFromLeft, animations: nil) { _ in
            print("Completed flip animation")
            completion?()
        }
    }

    func flipHorizontal(duration: TimeInterval = 0.5, completion: (() -> Void)? = nil) {
        print("Starting flipHorizontal animation")
        UIView.transition(with: self, duration: duration, options: .transitionFlipFromRight, animations: nil) { _ in
            print("Completed flipHorizontal animation")
            completion?()
        }
    }

    func flipVertical(duration: TimeInterval = 0.5, completion: (() -> Void)? = nil) {
        print("Starting flipVertical animation")
        UIView.transition(with: self, duration: duration, options: .transitionFlipFromTop, animations: nil) { _ in
            print("Completed flipVertical animation")
            completion?()
        }
    }

    func flipInX(duration: TimeInterval = 0.6, completion: (() -> Void)? = nil) {
        print("Starting flipInX animation")
        self.alpha = 0
        var perspective = CATransform3DIdentity
        perspective.m34 = -1.0 / 500.0
        perspective = CATransform3DRotate(perspective, .pi / 2, 1, 0, 0)
        self.layer.transform = perspective

        UIView.animate(withDuration: duration, delay: 0, options: .curveEaseOut, animations: {
            self.alpha = 1
            self.layer.transform = CATransform3DIdentity
        }) { _ in
            print("Completed flipInX animation")
            completion?()
        }
    }

    func flipInY(duration: TimeInterval = 0.6, completion: (() -> Void)? = nil) {
        print("Starting flipInY animation")
        self.alpha = 0
        var perspective = CATransform3DIdentity
        perspective.m34 = -1.0 / 500.0
        perspective = CATransform3DRotate(perspective, .pi / 2, 0, 1, 0)
        self.layer.transform = perspective

        UIView.animate(withDuration: duration, delay: 0, options: .curveEaseOut, animations: {
            self.alpha = 1
            self.layer.transform = CATransform3DIdentity
        }) { _ in
            print("Completed flipInY animation")
            completion?()
        }
    }

    func flipOutX(duration: TimeInterval = 0.6, completion: (() -> Void)? = nil) {
        print("Starting flipOutX animation")
        var perspective = CATransform3DIdentity
        perspective.m34 = -1.0 / 500.0
        perspective = CATransform3DRotate(perspective, .pi / 2, 1, 0, 0)

        UIView.animate(withDuration: duration, delay: 0, options: .curveEaseIn, animations: {
            self.alpha = 0
            self.layer.transform = perspective
        }) { _ in
            self.layer.transform = CATransform3DIdentity
            print("Completed flipOutX animation")
            completion?()
        }
    }

    func flipOutY(duration: TimeInterval = 0.6, completion: (() -> Void)? = nil) {
        print("Starting flipOutY animation")
        var perspective = CATransform3DIdentity
        perspective.m34 = -1.0 / 500.0
        perspective = CATransform3DRotate(perspective, .pi / 2, 0, 1, 0)

        UIView.animate(withDuration: duration, delay: 0, options: .curveEaseIn, animations: {
            self.alpha = 0
            self.layer.transform = perspective
        }) { _ in
            self.layer.transform = CATransform3DIdentity
            print("Completed flipOutY animation")
            completion?()
        }
    }
    
    // MARK: - Zoom Animations
    
    func zoomIn(duration: TimeInterval = 0.3, scale: CGFloat = 1.2, completion: (() -> Void)? = nil) {
        print("Starting zoomIn animation")
        self.transform = CGAffineTransform(scaleX: 0.1, y: 0.1)
        UIView.animate(withDuration: duration, animations: {
            self.transform = CGAffineTransform(scaleX: scale, y: scale)
        }) { _ in
            UIView.animate(withDuration: duration / 2, animations: {
                self.transform = .identity
            }) { _ in
                print("Completed zoomIn animation")
                completion?()
            }
        }
    }
    
    func zoomOut(duration: TimeInterval = 0.3, completion: (() -> Void)? = nil) {
        print("Starting zoomOut animation")
        UIView.animate(withDuration: duration, animations: {
            self.transform = CGAffineTransform(scaleX: 0.1, y: 0.1)
            self.alpha = 0
        }) { _ in
            self.transform = .identity
            self.alpha = 1
            print("Completed zoomOut animation")
            completion?()
        }
    }

    func zoomInBounce(duration: TimeInterval = 0.6, completion: (() -> Void)? = nil) {
        print("Starting zoomInBounce animation")
        self.alpha = 0
        self.transform = CGAffineTransform(scaleX: 0.3, y: 0.3)
        UIView.animate(withDuration: duration, delay: 0, usingSpringWithDamping: 0.5, initialSpringVelocity: 0.8, options: .curveEaseOut, animations: {
            self.alpha = 1
            self.transform = .identity
        }) { _ in
            print("Completed zoomInBounce animation")
            completion?()
        }
    }

    func zoomOutBounce(duration: TimeInterval = 0.6, completion: (() -> Void)? = nil) {
        print("Starting zoomOutBounce animation")
        UIView.animate(withDuration: duration, delay: 0, usingSpringWithDamping: 0.5, initialSpringVelocity: 0.8, options: .curveEaseIn, animations: {
            self.alpha = 0
            self.transform = CGAffineTransform(scaleX: 0.3, y: 0.3)
        }) { _ in
            self.transform = .identity
            self.alpha = 1
            print("Completed zoomOutBounce animation")
            completion?()
        }
    }

    // MARK: - Roll Animations

    func rollIn(duration: TimeInterval = 0.6, completion: (() -> Void)? = nil) {
        print("Starting rollIn animation")
        self.alpha = 0
        self.transform = CGAffineTransform(translationX: -UIScreen.main.bounds.width, y: 0).rotated(by: -.pi)

        UIView.animate(withDuration: duration, delay: 0, options: .curveEaseOut, animations: {
            self.alpha = 1
            self.transform = .identity
        }) { _ in
            print("Completed rollIn animation")
            completion?()
        }
    }

    func rollOut(duration: TimeInterval = 0.6, completion: (() -> Void)? = nil) {
        print("Starting rollOut animation")
        UIView.animate(withDuration: duration, delay: 0, options: .curveEaseIn, animations: {
            self.alpha = 0
            self.transform = CGAffineTransform(translationX: UIScreen.main.bounds.width, y: 0).rotated(by: .pi)
        }) { _ in
            self.transform = .identity
            self.alpha = 1
            print("Completed rollOut animation")
            completion?()
        }
    }

    // MARK: - LightSpeed Animations

    func lightSpeedIn(duration: TimeInterval = 0.5, completion: (() -> Void)? = nil) {
        print("Starting lightSpeedIn animation")
        self.alpha = 0
        self.transform = CGAffineTransform(translationX: UIScreen.main.bounds.width, y: 0).scaledBy(x: 0.5, y: 0.5)

        UIView.animate(withDuration: duration, delay: 0, options: .curveEaseOut, animations: {
            self.alpha = 1
            self.transform = .identity
        }) { _ in
            print("Completed lightSpeedIn animation")
            completion?()
        }
    }

    func lightSpeedOut(duration: TimeInterval = 0.5, completion: (() -> Void)? = nil) {
        print("Starting lightSpeedOut animation")
        UIView.animate(withDuration: duration, delay: 0, options: .curveEaseIn, animations: {
            self.alpha = 0
            self.transform = CGAffineTransform(translationX: UIScreen.main.bounds.width, y: 0).scaledBy(x: 0.5, y: 0.5)
        }) { _ in
            self.transform = .identity
            self.alpha = 1
            print("Completed lightSpeedOut animation")
            completion?()
        }
    }

    // MARK: - Hinge Animation

    func hinge(duration: TimeInterval = 2.0, completion: (() -> Void)? = nil) {
        print("Starting hinge animation")
        self.layer.anchorPoint = CGPoint(x: 0, y: 0)

        let animation = CAKeyframeAnimation()
        animation.keyPath = "transform.rotation"
        animation.values = [0, 1.3, 1.3, 1.3, 0]
        animation.keyTimes = [0, 0.2, 0.4, 0.6, 0.8]
        animation.duration = duration * 0.8

        let fallAnimation = CABasicAnimation(keyPath: "position.y")
        fallAnimation.fromValue = self.layer.position.y
        fallAnimation.toValue = UIScreen.main.bounds.height
        fallAnimation.beginTime = CACurrentMediaTime() + duration * 0.8
        fallAnimation.duration = duration * 0.2

        let fadeAnimation = CABasicAnimation(keyPath: "opacity")
        fadeAnimation.fromValue = 1.0
        fadeAnimation.toValue = 0.0
        fadeAnimation.beginTime = CACurrentMediaTime() + duration * 0.8
        fadeAnimation.duration = duration * 0.2

        CATransaction.begin()
        CATransaction.setCompletionBlock {
            self.layer.anchorPoint = CGPoint(x: 0.5, y: 0.5)
            self.alpha = 1
            print("Completed hinge animation")
            completion?()
        }

        self.layer.add(animation, forKey: "hingeRotation")
        self.layer.add(fallAnimation, forKey: "hingeFall")
        self.layer.add(fadeAnimation, forKey: "hingeFade")

        CATransaction.commit()
    }

    // MARK: - Jack In The Box Animation

    func jackInTheBox(duration: TimeInterval = 0.7, completion: (() -> Void)? = nil) {
        print("Starting jackInTheBox animation")
        self.alpha = 0
        self.transform = CGAffineTransform(scaleX: 0.1, y: 0.1).rotated(by: .pi / 4)

        UIView.animate(withDuration: duration * 0.5, animations: {
            self.alpha = 1
            self.transform = CGAffineTransform(scaleX: 1.2, y: 1.2).rotated(by: -.pi / 8)
        }) { _ in
            UIView.animate(withDuration: duration * 0.5, delay: 0, usingSpringWithDamping: 0.5, initialSpringVelocity: 0.8, animations: {
                self.transform = .identity
            }) { _ in
                print("Completed jackInTheBox animation")
                completion?()
            }
        }
    }

    // MARK: - Tada Animation

    func tada(duration: TimeInterval = 1.0, completion: (() -> Void)? = nil) {
        print("Starting tada animation")
        let animation = CAKeyframeAnimation()
        animation.keyPath = "transform"
        animation.values = [
            NSValue(caTransform3D: CATransform3DIdentity),
            NSValue(caTransform3D: CATransform3DConcat(CATransform3DMakeScale(0.9, 0.9, 1), CATransform3DMakeRotation(-0.05, 0, 0, 1))),
            NSValue(caTransform3D: CATransform3DConcat(CATransform3DMakeScale(0.9, 0.9, 1), CATransform3DMakeRotation(-0.05, 0, 0, 1))),
            NSValue(caTransform3D: CATransform3DConcat(CATransform3DMakeScale(1.1, 1.1, 1), CATransform3DMakeRotation(0.05, 0, 0, 1))),
            NSValue(caTransform3D: CATransform3DConcat(CATransform3DMakeScale(1.1, 1.1, 1), CATransform3DMakeRotation(-0.05, 0, 0, 1))),
            NSValue(caTransform3D: CATransform3DConcat(CATransform3DMakeScale(1.1, 1.1, 1), CATransform3DMakeRotation(0.05, 0, 0, 1))),
            NSValue(caTransform3D: CATransform3DConcat(CATransform3DMakeScale(1.1, 1.1, 1), CATransform3DMakeRotation(-0.05, 0, 0, 1))),
            NSValue(caTransform3D: CATransform3DConcat(CATransform3DMakeScale(1.1, 1.1, 1), CATransform3DMakeRotation(0.05, 0, 0, 1))),
            NSValue(caTransform3D: CATransform3DConcat(CATransform3DMakeScale(1.1, 1.1, 1), CATransform3DMakeRotation(-0.05, 0, 0, 1))),
            NSValue(caTransform3D: CATransform3DIdentity)
        ]
        animation.keyTimes = [0, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 1.0]
        animation.duration = duration

        CATransaction.begin()
        CATransaction.setCompletionBlock {
            print("Completed tada animation")
            completion?()
        }
        self.layer.add(animation, forKey: "tada")
        CATransaction.commit()
    }

    // MARK: - Attention Seekers

    func headShake(duration: TimeInterval = 0.8, completion: (() -> Void)? = nil) {
        print("Starting headShake animation")
        let animation = CAKeyframeAnimation()
        animation.keyPath = "transform.rotation"
        animation.values = [0, -0.1, 0.1, -0.1, 0.1, -0.05, 0.05, 0]
        animation.keyTimes = [0, 0.065, 0.185, 0.315, 0.435, 0.565, 0.695, 1.0]
        animation.duration = duration

        CATransaction.begin()
        CATransaction.setCompletionBlock {
            print("Completed headShake animation")
            completion?()
        }
        self.layer.add(animation, forKey: "headShake")
        CATransaction.commit()
    }

    func jiggle(duration: TimeInterval = 0.5, completion: (() -> Void)? = nil) {
        print("Starting jiggle animation")
        let animation = CAKeyframeAnimation()
        animation.keyPath = "transform.rotation"
        animation.values = [-0.05, 0.05, -0.05, 0.05, -0.05, 0.05, 0]
        animation.keyTimes = [0, 0.2, 0.4, 0.6, 0.7, 0.85, 1.0]
        animation.duration = duration
        animation.repeatCount = .infinity

        self.layer.add(animation, forKey: "jiggle")
        print("Started jiggle animation (infinite)")
    }

    func stopJiggle() {
        print("Stopping jiggle animation")
        self.layer.removeAnimation(forKey: "jiggle")
    }

    // MARK: - Scale Animations

    func scaleUp(duration: TimeInterval = 0.3, scale: CGFloat = 1.5, completion: (() -> Void)? = nil) {
        print("Starting scaleUp animation")
        UIView.animate(withDuration: duration, animations: {
            self.transform = CGAffineTransform(scaleX: scale, y: scale)
        }) { _ in
            print("Completed scaleUp animation")
            completion?()
        }
    }

    func scaleDown(duration: TimeInterval = 0.3, scale: CGFloat = 0.5, completion: (() -> Void)? = nil) {
        print("Starting scaleDown animation")
        UIView.animate(withDuration: duration, animations: {
            self.transform = CGAffineTransform(scaleX: scale, y: scale)
        }) { _ in
            print("Completed scaleDown animation")
            completion?()
        }
    }

    func scaleToIdentity(duration: TimeInterval = 0.3, completion: (() -> Void)? = nil) {
        print("Starting scaleToIdentity animation")
        UIView.animate(withDuration: duration, animations: {
            self.transform = .identity
        }) { _ in
            print("Completed scaleToIdentity animation")
            completion?()
        }
    }

    // MARK: - Perspective Animations

    func perspectiveDown(duration: TimeInterval = 0.5, completion: (() -> Void)? = nil) {
        print("Starting perspectiveDown animation")
        var perspective = CATransform3DIdentity
        perspective.m34 = -1.0 / 500.0
        perspective = CATransform3DTranslate(perspective, 0, 0, -150)
        perspective = CATransform3DRotate(perspective, .pi / 6, 1, 0, 0)

        UIView.animate(withDuration: duration, animations: {
            self.layer.transform = perspective
        }) { _ in
            print("Completed perspectiveDown animation")
            completion?()
        }
    }

    func perspectiveUp(duration: TimeInterval = 0.5, completion: (() -> Void)? = nil) {
        print("Starting perspectiveUp animation")
        var perspective = CATransform3DIdentity
        perspective.m34 = -1.0 / 500.0
        perspective = CATransform3DTranslate(perspective, 0, 0, -150)
        perspective = CATransform3DRotate(perspective, -.pi / 6, 1, 0, 0)

        UIView.animate(withDuration: duration, animations: {
            self.layer.transform = perspective
        }) { _ in
            print("Completed perspectiveUp animation")
            completion?()
        }
    }

    func perspectiveLeft(duration: TimeInterval = 0.5, completion: (() -> Void)? = nil) {
        print("Starting perspectiveLeft animation")
        var perspective = CATransform3DIdentity
        perspective.m34 = -1.0 / 500.0
        perspective = CATransform3DTranslate(perspective, 0, 0, -150)
        perspective = CATransform3DRotate(perspective, .pi / 6, 0, 1, 0)

        UIView.animate(withDuration: duration, animations: {
            self.layer.transform = perspective
        }) { _ in
            print("Completed perspectiveLeft animation")
            completion?()
        }
    }

    func perspectiveRight(duration: TimeInterval = 0.5, completion: (() -> Void)? = nil) {
        print("Starting perspectiveRight animation")
        var perspective = CATransform3DIdentity
        perspective.m34 = -1.0 / 500.0
        perspective = CATransform3DTranslate(perspective, 0, 0, -150)
        perspective = CATransform3DRotate(perspective, -.pi / 6, 0, 1, 0)

        UIView.animate(withDuration: duration, animations: {
            self.layer.transform = perspective
        }) { _ in
            print("Completed perspectiveRight animation")
            completion?()
        }
    }

    func resetPerspective(duration: TimeInterval = 0.3, completion: (() -> Void)? = nil) {
        print("Starting resetPerspective animation")
        UIView.animate(withDuration: duration, animations: {
            self.layer.transform = CATransform3DIdentity
        }) { _ in
            print("Completed resetPerspective animation")
            completion?()
        }
    }
}

// MARK: - Helper Extension for CATransform3D
private extension CATransform3D {
    static func CATransform3DMakeSkew(x: CGFloat, y: CGFloat) -> CATransform3D {
        var transform = CATransform3DIdentity
        transform.m21 = x
        transform.m12 = y
        return transform
    }
}
#endif
