//
//  MainCoordinator.swift
//  CoordinatorsDemo
//
//  Created by Edwin Cardenas on 11/19/25.
//

import UIKit

class MainCoordinator: Coordinator {

    var childCoordinators = [Coordinator]()
    var navigationController: UINavigationController

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
        let vc = ViewController()
        vc.coordinator = self

        navigationController.pushViewController(vc, animated: false)
    }

    func buySuscription() {
        let vc = BuyViewController()
        vc.coordinator = self

        navigationController.pushViewController(vc, animated: true)
    }

    func createAccount() {
        let vc = CreateAccountViewController()
        vc.coordinator = self

        navigationController.pushViewController(vc, animated: true)
    }

}
