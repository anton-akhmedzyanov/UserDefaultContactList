//
//  ViewController.swift
//  UserDefaultContactList
//
//  Created by Anton Akhmedzyanov on 30.10.2025.
//

import UIKit

protocol NewContactViewControllerDelegate: AnyObject {
    func add(_ contact: Contact)
}

final class ViewController: UIViewController {
    
    //MARK: - IBOutlets
    @IBOutlet weak var tableView: UITableView!
    
    // MARK: - Private Properties
    private let storedManager = StorageManager.shared
    private var contacts: [Contact] = []
    
    // MARK: - Life circle
    override func viewDidLoad() {
        super.viewDidLoad()
       contacts = storedManager.fetchContacts()
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard let newContactVC = segue.destination as? NewContactViewController else { return }
        newContactVC.delegate = self
    }
}

extension ViewController: UITableViewDataSource {
    
    // MARK: - Table view data source
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        contacts.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Contact", for: indexPath)
        let contact = contacts[indexPath.row]
        var content = cell.defaultContentConfiguration()
        content.text = contact.fullName
        cell.contentConfiguration = content
        return cell
    }
}
// MARK: - UITableViewDelegate
    extension ViewController: UITableViewDelegate {
        
        func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
            if editingStyle == .delete {
                contacts.remove(at: indexPath.row)
                tableView.deleteRows(at: [indexPath], with: .fade)
                storedManager.deleteContact(at: indexPath.row)
            }
        }
    }

//MARK: - NewContactViewControllerDelegate
extension ViewController: NewContactViewControllerDelegate {
    func add(_ contact: Contact) {
        contacts.append(contact)
        tableView.reloadData()
    }
}

