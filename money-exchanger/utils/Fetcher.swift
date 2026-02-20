//
//  Fetcher.swift
//  money-exchanger
//
//  Created by Soren Inis Ngo on 11/02/2026.
//

import Foundation
import ObjectMapper

struct Fetcher {
  private static let countriesJsonURL = "https://gist.githubusercontent.com/tiagodealmeida/0b97ccf117252d742dddf098bc6cc58a/raw/f621703926fc13be4f618fb4a058d0454177cceb/countries.json"
  private static let currenciesJsonURL = "https://cdn.jsdelivr.net/npm/@fawazahmed0/currency-api@latest/v1/currencies.json"
  private static let eurRatesJsonURL = "https://cdn.jsdelivr.net/npm/@fawazahmed0/currency-api@latest/v1/currencies/eur.json"
  private static let eurRatesXmlURL = "https://www.ecb.europa.eu/stats/eurofxref/eurofxref-daily.xml"
  
  static func fetchEurRatesXml() throws -> EurRatesXmlMapper {
    let url = URL(string: eurRatesXmlURL)!
    let data = try Data(contentsOf: url)
    let eurRatesXmlMapper = try! EurRatesXmlMapper(data: data)
    return eurRatesXmlMapper
  }
  
  static func fetchEurRatesJson() throws -> EurRatesJsonMapper {
    let url = URL(string: eurRatesJsonURL)!
    let data = try Data(contentsOf: url)
    let json = String(data: data, encoding: .utf8)!
    return EurRatesJsonMapper(JSONString: json)!
  }
  
  static func fetchCurrencies() throws -> [Currency] {
    let url = URL(string: currenciesJsonURL)!
    let data = try Data(contentsOf: url)
    let dict = try JSONDecoder().decode([String: String].self, from: data)
    
    var currencies = [Currency]()
    
    for (key, value) in dict {
      let currencyDict = [
        "currencyCode": key,
        "currencyName": value
      ]
      let currency = Currency(JSON: currencyDict)!
      currencies.append(currency)
    }
    
    return currencies
  }
  
  static func fetchCountries() throws -> [Country] {
    let url = URL(string: countriesJsonURL)!
    let data = try Data(contentsOf: url)
    let dict = try JSONDecoder().decode([String: [String: [[String: String]]]].self, from: data)
    let countries = Mapper<Country>().mapArray(JSONArray: dict["countries"]!["country"]!)
    return countries
  }
}
