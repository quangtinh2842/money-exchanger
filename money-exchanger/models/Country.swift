//
//  Country.swift
//  money-exchanger
//
//  Created by Soren Inis Ngo on 11/02/2026.
//

import Foundation
import ObjectMapper

class Country: NSObject, Mappable {
  private var countryCode: String!
  private var countryName: String!
  private var currencyCode: String!
  private var population: String!
  private var capital: String!
  private var continentName: String!
  
  required init?(map: Map) {
    let attrs: [String] = [
      "countryCode", "countryName",
      "currencyCode", "population",
      "capital", "continentName"
    ]
    let validations = attrs.map {
      map[$0].currentValue != nil
    }.reduce(true) { $0 && $1 }
    if !validations { return nil }
  }
  
  func mapping(map: ObjectMapper.Map) {
    countryCode <- map["countryCode"]
    countryName <- map["countryName"]
    currencyCode <- map["currencyCode"]
    population <- map["population"]
    capital <- map["capital"]
    continentName <- map["continentName"]
  }
  
  override var description: String {
    return self.toJSONString(prettyPrint: true) ?? "null"
  }
  
  func getCurrency() -> Currency? {
    for currency in CurrenciesStore.allCurrencies {
      if currency.currencyCode == self.currencyCode.lowercased() {
        return currency
      }
    }
    
    return nil
  }
  
  func getCurrencyCode() -> String {
    return self.currencyCode
  }
  
  func getCountryName() -> String {
    return self.countryName
  }
  
  func getCountryCode() -> String {
    return self.countryCode
  }
}
