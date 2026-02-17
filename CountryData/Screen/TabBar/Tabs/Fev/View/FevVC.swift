//
//  FevVC.swift
//  CountryData
//
//  Created by Manthan on 16/02/26.
//

import UIKit

class FevVC: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    private var arrDatabaseCountries: [Country] = [] {
        didSet{
            tableView.reloadData()
        }
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        fetchDataFromDatabase()
    }
    private func fetchDataFromDatabase(){
        do{
            let countries = try DatabaseManager.shared.fetchCountryInDatabase()
            self.arrDatabaseCountries = countries
        }
        catch{
            print(error.localizedDescription)
        }
    }
    private func deleteDataFromDataBase(_ of: Country){
        do{
            try DatabaseManager.shared.deleteFromDatabase(dataBaseEntity: of)
        }
        catch{
            print(error.localizedDescription)
        }
    }
}
extension FevVC: UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return arrDatabaseCountries.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier:FevTableViewCell.identifire) as! FevTableViewCell
        let data = arrDatabaseCountries[indexPath.row]
        if let name = data.name, let alphaCode = data.alpha3Code, let capital = data.capital, let region = data.region /*let image = data.flag */{
            cell.lblName.text = "Name: \(name)"
            cell.lblAlpha3Code.text = "Alpha Code: \(alphaCode)"
            cell.lblCapital.text = "Capital: \(capital)"
            cell.lblRegion.text = "Region: \(region)"
        }
        cell.lblPopulationCount.text = "Population: \(data.population)"
        if data.isFev{
            cell.btnFev.setImage(UIImage(systemName: "heart.fill"), for: .normal)
        }else{
            cell.btnFev.setImage(UIImage(systemName: "heart"), for: .normal)
        }
        cell.onSelectFev = { [weak self] in
            guard let self = self else { return }
            self.tableView.reloadRows(at: [indexPath], with: .automatic)
            self.deleteDataFromDataBase(self.arrDatabaseCountries[indexPath.row])
            self.arrDatabaseCountries[indexPath.row].isFev.toggle()
        }
        return cell
    }
}
