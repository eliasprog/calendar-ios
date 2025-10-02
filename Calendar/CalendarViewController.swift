//
//  ViewController.swift
//  Calendar
//
//  Created by Elias Ferreira on 05/11/21.
//

import UIKit

class CalendarViewController: UIViewController {

    public var calendar: Calendar = Calendar.autoupdatingCurrent

    open override func loadView() {
        let dayView: DayView = DayView(calendar: calendar)
        view = dayView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .red
        title = "Calendar"
    }

}

