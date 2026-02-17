//
//  tableViewCell.swift
//  CountryData
//
//  Created by Manthan on 16/02/26.
//


import UIKit
import Foundation

class FevTableViewCell: UITableViewCell{
    static let identifire = "FevTableViewCell"
    @IBOutlet weak var btnFev: UIButton!
    @IBOutlet weak var imgFlag: UIImageView!
    @IBOutlet weak var lblPopulationCount: UILabel!
    @IBOutlet weak var lblRegion: UILabel!
    @IBOutlet weak var lblCapital: UILabel!
    @IBOutlet weak var lblAlpha3Code: UILabel!
    @IBOutlet weak var lblName: UILabel!
    var onSelectFev: (()->Void)?
    @IBAction func btnFevTapped(_ sender: UIButton) {
        onSelectFev?()
    }
    
}
