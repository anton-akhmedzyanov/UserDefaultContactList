//
//  StorageManager.swift
//  UserDefaultContactList
//
//  Created by Anton Akhmedzyanov on 04.11.2025.
//

import Foundation

final class StorageManager {
    static let shared = StorageManager()
    
    private let userDefault = UserDefaults.standard
    private let key = "contacts"
    
    private init() {}
    
    func save(contact: Contact) {
    var contacts = fetchContacts()
        contacts.append(contact)
        guard let data = try? JSONEncoder().encode(contacts) else { return }
        userDefault.set(data, forKey: key)
    }
    
    func fetchContacts() -> [Contact] {
        guard let data = userDefault.data(forKey: key) else { return [] }
        guard let contacts = try? JSONDecoder().decode([Contact].self, from: data) else { return [] }
        return contacts
    }
    
    func deleteContact(at index: Int) {
        var contacts = fetchContacts()
        contacts.remove(at: index)
        guard let data = try? JSONEncoder().encode(contacts) else { return }
        userDefault.set(data, forKey: key)
    }
}
