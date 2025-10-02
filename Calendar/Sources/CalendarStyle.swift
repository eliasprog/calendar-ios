import Foundation
import UIKit

public struct CalendarStyle {
    public var header = DayHeaderStyle()
    public init() {}
}

public struct DayHeaderStyle {
    public var daySelector = DaySelectorStyle()
    public var swipeLabel = SwipeLabelStyle()
    public var backgroundColor = UIColor.systemBackground
    public init() {}
}

public struct DaySelectorStyle {
    public var activeTextColor = UIColor.systemBackground
    public var selectedBackgroundColor = UIColor.purple
    public var backgroundColor = UIColor.clear
    public var textColor = UIColor.label
    public var font = UIFont.systemFont(ofSize: 14)
    public var todayFont = UIFont.boldSystemFont(ofSize: 14)
    public init() {}
}

public struct SwipeLabelStyle {
    public var textColor = UIColor.label
    public var font = UIFont.systemFont(ofSize: 14)
    public init() {}
}
