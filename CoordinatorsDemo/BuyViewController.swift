//
//  BuyViewController.swift
//  CoordinatorsDemo
//
//  Created by Edwin Cardenas on 11/19/25.
//

import UIKit

class BuyViewController: UIViewController {

    // MARK: - Properties

    var coordinator: MainCoordinator?

    // MARK: - View Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground

        title = "Buy"
    }

}
