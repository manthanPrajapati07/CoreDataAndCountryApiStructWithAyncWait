//
//  country.swift
//  CountryData
//
//  Created by Manthan on 16/02/26.
//
struct country: Decodable {
    let name: String?
    let alpha3Code: String?
    let callingCodes: [String]?
    let capital: String?
    let region: String?
    let population: Int?
    let flag: String?
    let independent: Bool?
    
    var isFev: Bool = false
    
    enum CodingKeys: String, CodingKey {
        case name
        case alpha3Code
        case callingCodes
        case capital
        case region
        case population
        case flag
        case independent
    }
}
