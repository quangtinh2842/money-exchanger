//
//  CountriesStore.swift
//  money-exchanger
//
//  Created by Soren Inis Ngo on 11/02/2026.
//

import Foundation

struct CountriesStore {
  static var allCountries: [Country] = try! Fetcher.fetchCountries()
  
  static func countryHas(currencyCode: String) -> Country? {
    for country in allCountries {
      if country.getCurrencyCode().lowercased() == currencyCode.lowercased() {
        return country
      }
    }
    
    return nil
  }
  
  static func countryHas(countryCode: String) -> Country? {
    for country in allCountries {
      if country.getCountryCode().lowercased() == countryCode.lowercased() {
        return country
      }
    }
    
    return nil
  }
}
