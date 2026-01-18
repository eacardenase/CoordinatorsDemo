//
//  BuyCoordinator.swift
//  CoordinatorsDemo
//
//  Created by Edwin Cardenas on 1/18/26.
//

import UIKit

class BuyCoordinator: Coordinator {

    weak var parentCoordinator: MainCoordinator?
    var childCoordinators = [Coordinator]()
    var navigationController: UINavigationController

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
        let vc = BuyViewController()
        vc.coordinator = self

        navigationController.pushViewController(vc, animated: true)
    }

    func didFinishBuying() {
        parentCoordinator?.childDidFinish(self)
    }

}
