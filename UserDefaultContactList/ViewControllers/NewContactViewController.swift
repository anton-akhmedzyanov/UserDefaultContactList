//
//  NewContactViewController.swift
//  UserDefaultContactList
//
//  Created by Anton Akhmedzyanov on 30.10.2025.
//

import UIKit

final class NewContactViewController: UIViewController {

    // MARK: - IBOutlets
    @IBOutlet weak var nameTF: UITextField!
    @IBOutlet weak var surnameTF: UITextField!
   
    @IBOutlet weak var doneBar: UIBarButtonItem!
    
    // MARK: - Delagate
    weak var delegate: NewContactViewControllerDelegate?
    
    // MARK: - Private Properties
    private let storedManager = StorageManager.shared
    
    // MARK: - Override functions
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let action = UIAction { [weak self] _ in
            guard let firstName = self?.nameTF.text else { return }
            self?.doneBar.isEnabled = !firstName.isEmpty
        }
        nameTF.addAction(action, for: .editingChanged)
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        view.endEditing(true)
    }
    
    @IBAction func doneButtonPressed(_ sender: UIBarButtonItem) {
      save()
    }
    
    @IBAction func cancellButtonPressed(_ sender: UIBarButtonItem) {
        dismiss(animated: true)
    }
    
    private func save() {
        guard let name = nameTF.text else { return }
        guard let surname = surnameTF.text else { return }
        
        let contact = Contact(name: name, surname: surname)
        storedManager.save(contact: contact)
        
        delegate?.add(contact)
        dismiss(animated: true)
    }
}
