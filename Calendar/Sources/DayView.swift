import UIKit

public class DayView: UIView {

  private static let headerVisibleHeight: CGFloat = 140
  public var headerHeight: CGFloat = headerVisibleHeight


  public let dayHeaderView: DayHeaderView

  public var state: DayViewState? {
    didSet {
      dayHeaderView.state = state
    }
  }

    public var calendar: Calendar = Calendar.autoupdatingCurrent {
        didSet {
            calendar.locale = Locale(identifier: "pt_PT")
        }
    }

  private var style = CalendarStyle()

  public init(calendar: Calendar = Calendar.autoupdatingCurrent) {
    self.calendar = calendar
    self.dayHeaderView = DayHeaderView(calendar: calendar)
    super.init(frame: .zero)
    configure()
  }

  override public init(frame: CGRect) {
    self.dayHeaderView = DayHeaderView(calendar: calendar)
    super.init(frame: frame)
    configure()
  }

  required public init?(coder aDecoder: NSCoder) {
    self.dayHeaderView = DayHeaderView(calendar: calendar)
    super.init(coder: aDecoder)
    configure()
  }

  private func configure() {
    addSubview(dayHeaderView)
    configureLayout()

    if state == nil {
      let newState = DayViewState(date: Date(), calendar: calendar)
      newState.move(to: Date())
      state = newState
    }
  }
  
  private func configureLayout() {
      dayHeaderView.translatesAutoresizingMaskIntoConstraints = false
      
      dayHeaderView.leadingAnchor.constraint(equalTo: safeAreaLayoutGuide.leadingAnchor).isActive = true
      dayHeaderView.trailingAnchor.constraint(equalTo: safeAreaLayoutGuide.trailingAnchor).isActive = true
      dayHeaderView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor).isActive = true
      let heightConstraint = dayHeaderView.heightAnchor.constraint(equalToConstant: headerHeight)
      heightConstraint.priority = .defaultLow
      heightConstraint.isActive = true
  }

}
