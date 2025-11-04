//
//  Contact.swift
//  UserDefaultContactList
//
//  Created by Anton Akhmedzyanov on 04.11.2025.
//

import Foundation

struct Contact: Codable {
    let name: String
    let surname: String
    
    var fullName: String {
        "\(name) \(surname)"
    }
}
