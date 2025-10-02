import UIKit

class DateLabel: UIView, DaySelectorItemProtocol {

    lazy var dayLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.isUserInteractionEnabled = true
        label.clipsToBounds = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    lazy var weekDayLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.isUserInteractionEnabled = true
        label.clipsToBounds = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    public var calendar = Calendar.autoupdatingCurrent {
        didSet {
            updateState()
        }
    }

    public var date = Date() {
        didSet {
            updateState()
        }
    }

    public var selected: Bool = false {
        didSet {
            animate()
        }
    }

    private var style = DaySelectorStyle()

    override public var intrinsicContentSize: CGSize {
        return CGSize(width: 24, height: 64)
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }

    required public init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        configure()
    }

    private func configure() {
        addSubview(dayLabel)
        addSubview(weekDayLabel)
        setupConstraints()
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            weekDayLabel.topAnchor.constraint(equalTo: topAnchor, constant: 5),
            weekDayLabel.centerXAnchor.constraint(equalTo: centerXAnchor),

            dayLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -5),
            dayLabel.centerXAnchor.constraint(equalTo: centerXAnchor)
        ])
    }


    public func updateStyle(_ newStyle: DaySelectorStyle) {
        style = newStyle
        updateState()
    }

    func updateState() {
        dayLabel.text = String(component(component: .day, from: date))
        let weekDay = calendar.component(.weekday, from: date)
        weekDayLabel.text = calendar.veryShortWeekdaySymbols[weekDay - 1]

        if selected {
            dayLabel.font = style.todayFont
            dayLabel.textColor = style.activeTextColor
            weekDayLabel.font = style.todayFont
            weekDayLabel.textColor = style.activeTextColor
            backgroundColor = style.selectedBackgroundColor
        } else {
            dayLabel.font = style.font
            dayLabel.textColor = style.textColor
            weekDayLabel.font = style.font
            weekDayLabel.textColor = style.textColor
            backgroundColor = style.backgroundColor
        }
    }

    private func component(component: Calendar.Component, from date: Date) -> Int {
        return calendar.component(component, from: date)
    }

    private func animate() {
        UIView.transition(with: self,
                          duration: 0.4,
                          options: .transitionCrossDissolve,
                          animations: {
                            self.updateState()
        }, completion: nil)
    }

    override public func layoutSubviews() {
        layer.cornerRadius = 12
    }

    override public func tintColorDidChange() {
        updateState()
    }
}
