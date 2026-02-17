//
//  ApiManager.swift
//  CountryData
//
//  Created by Manthan on 16/02/26.
//

import Foundation
import Combine

protocol ApiMethods{
    func fetchData<T: Decodable>(_ from: ApiEndPoints) async throws -> T
}

enum ApiErrors: Error{
    case invalidUrl
    case invalidResponce
    case parseError
    case somthingWrong(Error)
}

final class ApiManager: ApiMethods{
    static let shared = ApiManager()
    private init(){}
    
    func fetchData<T: Decodable>(_ from: ApiEndPoints) async throws -> T {
        guard let url = from.url else{
            throw ApiErrors.invalidUrl
        }
        print(url)
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        do {
            let (data, responce) = try await URLSession.shared.data(for: request)
            guard let httpResponce = responce as? HTTPURLResponse, (200...299).contains(httpResponce.statusCode) else{
                throw ApiErrors.invalidResponce
            }
            do {
                let decodedData = try JSONDecoder().decode(T.self, from: data)
                return decodedData
            }
            catch {
                throw ApiErrors.parseError
            }
        }
        catch{
            throw ApiErrors.somthingWrong(error)
        }
    }
}
