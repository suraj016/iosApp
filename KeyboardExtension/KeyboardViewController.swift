//
//  KeyboardViewController.swift
//  KeyboardExtension
//
//  Custom Keyboard Extension for iOS
//

import UIKit

class KeyboardViewController: UIInputViewController {
    
    // MARK: - Properties
    
    private var isShifted: Bool = false
    private var letterButtons: [UIButton] = []
    private var shiftButton: UIButton?
    
    // MARK: - View Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupKeyboard()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        updateKeyboardLayout()
    }
    
    // MARK: - Keyboard Setup
    
    private func setupKeyboard() {
        view.backgroundColor = UIColor(white: 0.8, alpha: 1.0)
        
        let mainStackView = UIStackView()
        mainStackView.axis = .vertical
        mainStackView.spacing = 8
        mainStackView.distribution = .fillEqually
        mainStackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(mainStackView)
        
        // Row 1: Q W E R T Y U I O P
        let row1 = createRow(keys: ["Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P"])
        mainStackView.addArrangedSubview(row1)
        
        // Row 2: A S D F G H J K L
        let row2 = createRow(keys: ["A", "S", "D", "F", "G", "H", "J", "K", "L"])
        mainStackView.addArrangedSubview(row2)
        
        // Row 3: Z X C V B N M
        let row3 = createRow(keys: ["Z", "X", "C", "V", "B", "N", "M"])
        mainStackView.addArrangedSubview(row3)
        
        // Row 4: Shift, Space, Delete, Return
        let row4 = createBottomRow()
        mainStackView.addArrangedSubview(row4)
        
        // Constraints
        NSLayoutConstraint.activate([
            mainStackView.topAnchor.constraint(equalTo: view.topAnchor, constant: 8),
            mainStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 4),
            mainStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -4),
            mainStackView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -8)
        ])
    }
    
    private func createRow(keys: [String]) -> UIStackView {
        let rowStackView = UIStackView()
        rowStackView.axis = .horizontal
        rowStackView.spacing = 6
        rowStackView.distribution = .fillEqually
        
        for key in keys {
            let button = createKeyButton(title: key)
            rowStackView.addArrangedSubview(button)
            
            if key.count == 1 && key.uppercased() == key && key.lowercased() != key {
                // It's a letter
                letterButtons.append(button)
            }
        }
        
        return rowStackView
    }
    
    private func createBottomRow() -> UIStackView {
        let rowStackView = UIStackView()
        rowStackView.axis = .horizontal
        rowStackView.spacing = 6
        rowStackView.distribution = .fill
        
        // Shift button
        let shiftButton = createKeyButton(title: "⇧", isSpecial: true)
        shiftButton.addTarget(self, action: #selector(shiftPressed), for: .touchUpInside)
        self.shiftButton = shiftButton
        rowStackView.addArrangedSubview(shiftButton)
        shiftButton.widthAnchor.constraint(equalToConstant: 80).isActive = true
        
        // Space button (flexible)
        let spaceButton = createKeyButton(title: "space", isSpecial: true)
        spaceButton.addTarget(self, action: #selector(spacePressed), for: .touchUpInside)
        rowStackView.addArrangedSubview(spaceButton)
        
        // Delete button
        let deleteButton = createKeyButton(title: "⌫", isSpecial: true)
        deleteButton.addTarget(self, action: #selector(deletePressed), for: .touchUpInside)
        rowStackView.addArrangedSubview(deleteButton)
        deleteButton.widthAnchor.constraint(equalToConstant: 80).isActive = true
        
        // Return button
        let returnButton = createKeyButton(title: "return", isSpecial: true)
        returnButton.addTarget(self, action: #selector(returnPressed), for: .touchUpInside)
        rowStackView.addArrangedSubview(returnButton)
        returnButton.widthAnchor.constraint(equalToConstant: 80).isActive = true
        
        return rowStackView
    }
    
    private func createKeyButton(title: String, isSpecial: Bool = false) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: isSpecial ? 16 : 20, weight: .medium)
        button.backgroundColor = .white
        button.setTitleColor(.black, for: .normal)
        button.layer.cornerRadius = 5
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 1)
        button.layer.shadowOpacity = 0.2
        button.layer.shadowRadius = 1
        
        // Add touch down effect
        button.addTarget(self, action: #selector(keyTouchDown(_:)), for: .touchDown)
        button.addTarget(self, action: #selector(keyTouchUp(_:)), for: [.touchUpInside, .touchUpOutside])
        
        // For letter keys, add the key press action
        if !isSpecial && title.count == 1 {
            button.addTarget(self, action: #selector(letterPressed(_:)), for: .touchUpInside)
        }
        
        return button
    }
    
    // MARK: - Key Actions
    
    @objc private func letterPressed(_ sender: UIButton) {
        guard let title = sender.title(for: .normal),
              let character = title.first else { return }
        
        let textToInsert = isShifted ? String(character).uppercased() : String(character).lowercased()
        textDocumentProxy.insertText(textToInsert)
        
        // Auto-disable shift after one letter (standard iOS behavior)
        if isShifted {
            toggleShift()
        }
    }
    
    @objc private func shiftPressed() {
        toggleShift()
    }
    
    @objc private func spacePressed() {
        textDocumentProxy.insertText(" ")
    }
    
    @objc private func deletePressed() {
        textDocumentProxy.deleteBackward()
    }
    
    @objc private func returnPressed() {
        textDocumentProxy.insertText("\n")
    }
    
    @objc private func keyTouchDown(_ sender: UIButton) {
        UIView.animate(withDuration: 0.1) {
            sender.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            sender.backgroundColor = UIColor(white: 0.9, alpha: 1.0)
        }
    }
    
    @objc private func keyTouchUp(_ sender: UIButton) {
        UIView.animate(withDuration: 0.1) {
            sender.transform = .identity
            sender.backgroundColor = .white
        }
    }
    
    // MARK: - Shift Management
    
    private func toggleShift() {
        isShifted.toggle()
        updateShiftState()
    }
    
    private func updateShiftState() {
        // Update shift button appearance
        shiftButton?.backgroundColor = isShifted ? UIColor.systemBlue : .white
        shiftButton?.setTitleColor(isShifted ? .white : .black, for: .normal)
        
        // Update all letter button titles
        for button in letterButtons {
            guard let title = button.title(for: .normal),
                  let character = title.first else { continue }
            
            let newTitle = isShifted ? String(character).uppercased() : String(character).lowercased()
            button.setTitle(newTitle, for: .normal)
        }
    }
    
    // MARK: - Layout Updates
    
    private func updateKeyboardLayout() {
        // This method is called when the keyboard appears
        // Can be used to adjust layout for different screen sizes or orientations
        view.setNeedsLayout()
        view.layoutIfNeeded()
    }
}

