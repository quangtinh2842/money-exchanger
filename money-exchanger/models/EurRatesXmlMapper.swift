//
//  EurRatesXmlMapper.swift
//  money-exchanger
//
//  Created by Soren Inis Ngo on 12/02/2026.
//

import Foundation
import AEXML

class EurRatesXmlMapper: NSObject {
  private var date: String!
  private var eur: [String: Double]!
  
  init(data: Data) throws {
    let xmlDoc = try AEXMLDocument(xml: data)
    self.date = xmlDoc.root["Cube"]["Cube"].attributes["time"]
    self.eur = [:]
    let rates = xmlDoc.root["Cube"]["Cube"]["Cube"].all!
    for rate in rates {
      eur[rate.attributes["currency"]!] = Double(rate.attributes["rate"]!)
    }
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
    let fromKey = inputCode.uppercased()
    let toKey = outputCode.uppercased()
    
    guard let rateInputVsEur = eur[fromKey],
          let rateOutputVsEur = eur[toKey] else {
      throw NSError(domain: "Lỗi: Không tìm thấy mã tiền tệ.", code: -9)
    }
    
    let result = (amount / rateInputVsEur) * rateOutputVsEur
    
    return result
  }
}
