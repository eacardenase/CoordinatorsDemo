//
//  Coordinator.swift
//  CoordinatorsDemo
//
//  Created by Edwin Cardenas on 11/19/25.
//

import UIKit

protocol Coordinator: AnyObject {

    var childCoordinators: [Coordinator] { get set }
    var navigationController: UINavigationController { get set }
    
    func start()

}
