//
//  ViewController.swift
//  CountryData
//
//  Created by Manthan on 16/02/26.
//

import UIKit

class CountryListVC: UIViewController {
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var indicator: UIActivityIndicatorView!
    private var vm = countryViewModel.shared
    private var countryArr : [country] = [] {
        didSet{
            tableView.reloadData()
        }
    }
    private var showActivity = false{
        didSet{
            if showActivity{
                indicator.isHidden = false
                indicator.startAnimating()
                tableView.isHidden = true
            }else{
                indicator.stopAnimating()
                indicator.isHidden = true
                tableView.isHidden = false
            }
        }
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        self.tableView.dataSource = self
        self.tableView.delegate = self
        fetchData()
    }
    @MainActor
    private func fetchData(){
        Task{
            showActivity = true
            await vm.fetchCountry()
            showActivity = false
            countryArr = vm.arrCountry
        }
    }
    
    func addOrDeleteCountryInDataBase(_ cntry : country){
        if cntry.isFev{
            Task{
                try DatabaseManager.shared.deleteFromDatabase(ApiModel: cntry)
            }
        }else{
            Task{
                try DatabaseManager.shared.addCountryInDatabase(cntry)
            }
        }
    }
}
extension CountryListVC: UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return countryArr.count
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier:tableViewCell.identifire) as! tableViewCell
        let data = countryArr[indexPath.row]
        if let name = data.name, let alphaCode = data.alpha3Code, let capital = data.capital, let population = data.population, let region = data.region /*let image = data.flag */{
            cell.lblName.text = "Name: \(name)"
            cell.lblAlpha3Code.text = "Alpha Code: \(alphaCode)"
            cell.lblCapital.text = "Capital: \(capital)"
            cell.lblPopulationCount.text = "Population: \(population)"
            cell.lblRegion.text = "Region: \(region)"
        }
        if data.isFev{
            cell.btnFev.setImage(UIImage(systemName: "heart.fill"), for: .normal)
        }else{
            cell.btnFev.setImage(UIImage(systemName: "heart"), for: .normal)
        }
        cell.onSelectFev = { [weak self] in
            guard let self = self else { return }
            self.tableView.reloadRows(at: [indexPath], with: .automatic)
            self.addOrDeleteCountryInDataBase(self.countryArr[indexPath.row])
            self.countryArr[indexPath.row].isFev.toggle()
        }
        return cell
    }
    
}
