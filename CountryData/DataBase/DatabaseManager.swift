//
//  persistentStorage.swift
//  CountryData
//
//  Created by Manthan on 16/02/26.
//
import Foundation
import CoreData
// MARK: - Core Data stack
final class DatabaseManager {
    
    static let shared = DatabaseManager()
    private init(){}
    
    lazy var persistentContainer: NSPersistentContainer = {
     
        let container = NSPersistentContainer(name: "CountryData")
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        return container
    }()
    
    
    func addCountryInDatabase(_ of: country) throws{
        let country = Country(context: context)
        country.name = of.name
        country.capital = of.capital
        country.region = of.region
        country.flag = of.flag
        country.alpha3Code = of.alpha3Code
        country.isFev = of.isFev
        do {
          try context.save()
        }
        catch {
            print(error.localizedDescription)
        }
    }
    
    
    func deleteFromDatabase(dataBaseEntity: Country? = nil, ApiModel: country? = nil)throws{
        if let dataBaseEntity = dataBaseEntity{
            deleteCountryinDataBase(dataBaseEntity)
        }
        
        if let ApiModel = ApiModel{
            let request: NSFetchRequest<Country> = Country.fetchRequest()
            request.predicate = NSPredicate(format: "alpha3Code == %@", ApiModel.alpha3Code ?? "0")
            if let object =  try context.fetch(request).first{
                deleteCountryinDataBase(object)
            }
        }
    }
    
    
   private func deleteCountryinDataBase(_ of: Country){
        context.delete(of)
        do {
          try context.save()
        }
        catch {
            print(error.localizedDescription)
        }
    }
    
    func fetchCountryInDatabase() throws -> [Country] {
        let request: NSFetchRequest<Country> = Country.fetchRequest()
        let result = try context.fetch(request)
        return result
    }
    // MARK: - Core Data Saving support
    
    lazy var context = persistentContainer.viewContext
    
    func saveContext () {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                let nserror = error as NSError
                fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
            }
        }
    }
}
