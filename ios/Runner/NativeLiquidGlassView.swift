import Flutter
import UIKit

/// A single "pill" of native glass, hosted inside Flutter via `UiKitView`.
/// Flutter owns layout/position (see `CustomNavigationBar`'s `AnimatedPositioned`);
/// this view only renders the glass material itself.
class NativeLiquidGlassView: NSObject, FlutterPlatformView {
  private let containerView: UIView
  private let effectView: UIVisualEffectView
  private var cornerRadius: CGFloat

  init(
    frame: CGRect,
    viewId: Int64,
    args: Any?,
    messenger: FlutterBinaryMessenger?
  ) {
    let params = args as? [String: Any]
    cornerRadius = ((params?["cornerRadius"] as? NSNumber)?.doubleValue).map { CGFloat($0) } ?? 25

    containerView = UIView(frame: frame)
    containerView.backgroundColor = .clear
    containerView.isUserInteractionEnabled = false

    if #available(iOS 26.0, *) {
      let style: UIGlassEffect.Style =
        (params?["style"] as? String) == "clear" ? .clear : .regular
      let glassEffect = UIGlassEffect(style: style)

      if let argb = (params?["tintColor"] as? NSNumber)?.uint32Value {
        // let opacity = (params?["tintOpacity"] as? NSNumber)?.doubleValue ?? 1.0
        let opacity = 0.3
        glassEffect.tintColor = UIColor(argb: argb).withAlphaComponent(opacity)
      }

      effectView = UIVisualEffectView(effect: glassEffect)
    } else {
      effectView = UIVisualEffectView(
        effect: UIBlurEffect(style: .systemUltraThinMaterialDark)
      )
    }

    super.init()

    effectView.frame = containerView.bounds
    effectView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
    effectView.layer.cornerRadius = cornerRadius
    effectView.layer.masksToBounds = true
    containerView.addSubview(effectView)
  }

  func view() -> UIView {
    containerView
  }
}

private extension UIColor {
  /// Builds a color from a packed 0xAARRGGBB value, matching Flutter's
  /// `Color.toARGB32()` encoding.
  convenience init(argb: UInt32) {
    let a = CGFloat((argb >> 24) & 0xFF) / 255
    let r = CGFloat((argb >> 16) & 0xFF) / 255
    let g = CGFloat((argb >> 8) & 0xFF) / 255
    let b = CGFloat(argb & 0xFF) / 255
    self.init(red: r, green: g, blue: b, alpha: a)
  }
}

class NativeLiquidGlassViewFactory: NSObject, FlutterPlatformViewFactory {
  private let messenger: FlutterBinaryMessenger

  init(messenger: FlutterBinaryMessenger) {
    self.messenger = messenger
    super.init()
  }

  func create(
    withFrame frame: CGRect,
    viewIdentifier viewId: Int64,
    arguments args: Any?
  ) -> FlutterPlatformView {
    NativeLiquidGlassView(frame: frame, viewId: viewId, args: args, messenger: messenger)
  }

  func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
    FlutterStandardMessageCodec.sharedInstance()
  }
}
