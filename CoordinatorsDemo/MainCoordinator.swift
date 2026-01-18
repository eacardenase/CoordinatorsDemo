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
        let child = BuyCoordinator(navigationController: navigationController)

        childCoordinators.append(child)

        child.parentCoordinator = self
        child.start()
    }

    func createAccount() {
        let vc = CreateAccountViewController()
        vc.coordinator = self

        navigationController.pushViewController(vc, animated: true)
    }

    func childDidFinish(_ child: Coordinator?) {
        for (index, coordinator) in childCoordinators.enumerated() {
            if coordinator === child {
                childCoordinators.remove(at: index)

                break
            }
        }
    }

}
