//
//  MenuItemCell.swift
//  OrderApp
//
//  Created by user285102 on 9/14/25.
//

import Foundation
import UIKit
class MenuItemCell: UITableViewCell{
    var itemName: String? = nil {
            didSet {
                if oldValue != itemName {
                    setNeedsUpdateConfiguration()
                }
            }
        }
        
        var price: Double? = nil {
            didSet {
                if oldValue != price {
                    setNeedsUpdateConfiguration()
                }
            }
        }
        
        var image: UIImage? = nil {
            didSet {
                if oldValue != image {
                    setNeedsUpdateConfiguration()
                }
            }
        }
    
    
   /* override func updateConfiguration(using state: UICellConfigurationState) {
        var content = defaultContentConfiguration().updated(for: state)
        content.text = itemName
        content.secondaryText = price?.formatted(.currency(code: "usd"))
        content.prefersSideBySideTextAndSecondaryText = true
        if let image = image {
            content.image = image
        } else {
            content.image = UIImage(systemName: "photo.on.rectangle")
        }
        self.contentConfiguration = content
    }*/
    override func updateConfiguration(using state: UICellConfigurationState) {
                var content = defaultContentConfiguration().updated(for: state)
                content.text = itemName
                content.textProperties.font = UIFont.boldSystemFont(ofSize: 17)  // Optional: Bold for name
                content.secondaryText = price?.formatted(.currency(code: "usd"))
                content.secondaryTextProperties.font = UIFont.systemFont(ofSize: 15)  // Optional: Smaller price
                content.secondaryTextProperties.color = .secondaryLabel  // Optional: Subtle color
                content.prefersSideBySideTextAndSecondaryText = false  // Stack vertically (true for side-by-side if preferred)
                
                // Image setup: Use valid properties to size as thumbnail
                if let image = image {
                    content.image = image
                } else {
                    content.image = UIImage(systemName: "photo.on.rectangle.angled")  // Nicer placeholder SF Symbol
                }
                content.imageProperties.tintColor = .systemGray  // Gray tint for placeholders (works for both)
                
                // Valid fix for "too large": Cap the image size (real property!)
                content.imageProperties.maximumSize = CGSize(width: 60, height: 60)  // Compact 60x60 thumbnail
                content.imageProperties.cornerRadius = 8  // Rounded corners (real property)

                
                contentConfiguration = content  // Use the property setter
            }
}
