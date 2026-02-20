//
//  EurRatesJsonMapper.swift
//  money-exchanger
//
//  Created by Soren Inis Ngo on 11/02/2026.
//

import Foundation
import ObjectMapper

class EurRatesJsonMapper: NSObject, Mappable {
  private var date: String!
  private var eur: [String: Double]!
  
  required init?(map: Map) {
    let attrs: [String] = [
      "date", "eur"
    ]
    let validations = attrs.map {
      map[$0].currentValue != nil
    }.reduce(true) { $0 && $1 }
    if !validations { return nil }
  }
  
  func mapping(map: ObjectMapper.Map) {
    date <- map["date"]
    eur <- map["eur"]
  }
  
  func availableCountries() -> [Country] {
    var countries = [Country]()
    
    for (key, _) in eur {
      let currencyCode = key
      if let country = CountriesStore.countryHas(currencyCode: currencyCode) {
        countries.append(country)
      }
    }
    
    return countries
  }
  
  func getUpdateDate() -> String {
    return self.date
  }
  
  func convertCurrency(from inputCode: String, amount: Double, to outputCode: String) throws -> Double {
    let fromKey = inputCode.lowercased()
    let toKey = outputCode.lowercased()
    
    guard let rateInputVsEur = eur[fromKey],
          let rateOutputVsEur = eur[toKey] else {
      throw NSError(domain: "Lỗi: Không tìm thấy mã tiền tệ.", code: -9)
    }
    
    let result = (amount / rateInputVsEur) * rateOutputVsEur
    
    return result
  }
}
