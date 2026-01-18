//
//  ViewController.swift
//  CoordinatorsDemo
//
//  Created by Edwin Cardenas on 11/19/25.
//

import UIKit

class ViewController: UIViewController {

    // MARK: - Properties

    var coordinator: MainCoordinator?

    private lazy var buyButton: UIButton = {
        let button = UIButton(type: .system)

        button.setTitle("Buy", for: .normal)
        button.titleLabel?.font = .preferredFont(forTextStyle: .title1)
        button.addTarget(
            self,
            action: #selector(buyButtonTapped),
            for: .touchUpInside
        )

        return button
    }()

    private lazy var createAccountButton: UIButton = {
        let button = UIButton(type: .system)

        button.setTitle("Create Account", for: .normal)
        button.titleLabel?.font = .preferredFont(forTextStyle: .title1)
        button.addTarget(
            self,
            action: #selector(createAccountButtonTapped),
            for: .touchUpInside
        )

        return button
    }()

    // MARK: - View Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        setupViews()
    }

}

// MARK: - Helpers

extension ViewController {

    private func setupViews() {
        view.backgroundColor = .systemBackground

        let stackView = UIStackView(arrangedSubviews: [
            buyButton, createAccountButton,
        ])

        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 16

        view.addSubview(stackView)

        // stackView
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])
    }

}

// MARK: - Actions

extension ViewController {

    @objc func buyButtonTapped(_ sender: UIButton) {
        coordinator?.buySuscription()
    }

    @objc func createAccountButtonTapped(_ sender: UIButton) {
        coordinator?.createAccount()
    }

}
