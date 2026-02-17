//
//  countryViewModel.swift
//  CountryData
//
//  Created by Manthan on 16/02/26.
//
import Foundation

final class countryViewModel {
    static let shared = countryViewModel()
    private init(){}
    var arrCountry: [country] = []
    private var networking = ApiManager.shared
    
    func fetchCountry() async{
        do{
            let countryData : [country] = try await networking.fetchData(.countries)
            arrCountry = countryData
        }
        catch{
            print(error.localizedDescription)
        }
    }
}
