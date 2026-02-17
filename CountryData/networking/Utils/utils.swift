//
//  Untitled.swift
//  CountryData
//
//  Created by Manthan on 16/02/26.
//
import Foundation

enum ApiEndPoints: String {
    case countries = "countries"
    private var baseUrl: String { return "https://www.apicountries.com/"}
    var url: URL? {
        return URL(string: "\(baseUrl)\(self)")
    }
}
