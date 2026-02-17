//
//  Country+CoreDataProperties.swift
//  CountryData
//
//  Created by Manthan on 16/02/26.
//
//

public import Foundation
public import CoreData


public typealias CountryCoreDataPropertiesSet = NSSet

extension Country {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Country> {
        return NSFetchRequest<Country>(entityName: "Country")
    }

    @NSManaged public var name: String?
    @NSManaged public var alpha3Code: String?
    @NSManaged public var capital: String?
    @NSManaged public var region: String?
    @NSManaged public var population: Int64
    @NSManaged public var flag: String?
    @NSManaged public var isFev: Bool

}

extension Country : Identifiable {

}
