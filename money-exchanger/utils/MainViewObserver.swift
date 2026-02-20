//
//  MainViewObserver.swift
//  money-exchanger
//
//  Created by Soren Inis Ngo on 10/02/2026.
//

import SwiftUI

class MainViewObserver: NSObject, ObservableObject {
  enum SourceFormat {
    case Json
    case Xml
  }
  
  @Published var currentSourceFormat: SourceFormat = .Json
  
  @Published var availableCountryCodes: [String] = ["AD", "US"]
  
  @Published var inputCountryCode: String = "AD"
  @Published var outputCountryCode: String = "US"
  
  @Published var inputValue: String = ""
  @Published var outputValue: String = ""
  
  @Published var inputCurrencyUnit: String = "EUR"
  @Published var outputCurrencyUnit: String = "USD"
  
  @Published var updateDate: String = "null"
  @Published var updateSource: String = "null"
  
  private var _eurRatesJsonMapper: EurRatesJsonMapper!
  private var _eurRatesXmlMapper: EurRatesXmlMapper!
  
  func update() throws {
    if currentSourceFormat == .Json {
      try self.updateForJson()
    } else {
      try self.updateForXml()
    }
  }
  
  func convertAndUpdateOutputValue() throws {
    if !inputValue.isEmpty {
      if currentSourceFormat == .Json {
        try convertAndUpdateOutputValueForJson()
      } else {
        try convertAndUpdateOutputValueForXml()
      }
    }
  }
  
  private func convertAndUpdateOutputValueForJson() throws {
    let amount = Double(inputValue)!
    let outputDoubleValue = try _eurRatesJsonMapper.convertCurrency(from: inputCurrencyUnit, amount: amount, to: outputCurrencyUnit)
    self.outputValue = String(outputDoubleValue)
  }
  
  private func convertAndUpdateOutputValueForXml() throws {
    let amount = Double(inputValue)!
    let outputDoubleValue = try _eurRatesXmlMapper.convertCurrency(from: inputCurrencyUnit, amount: amount, to: outputCurrencyUnit)
    self.outputValue = String(outputDoubleValue)
  }
  
  private func updateForJson() throws {
    _eurRatesJsonMapper = try Fetcher.fetchEurRatesJson()
    
    self.availableCountryCodes = _eurRatesJsonMapper.availableCountries().map { $0.getCountryCode() }
    
    let inputCountry = CountriesStore.countryHas(countryCode: self.availableCountryCodes[0])!
    let outputCountry = CountriesStore.countryHas(countryCode: self.availableCountryCodes[1])!
    
    self.inputCountryCode = inputCountry.getCountryCode()
    self.outputCountryCode = outputCountry.getCountryCode()
    
    self.inputValue = ""
    self.outputValue = ""
    
    self.inputCurrencyUnit = inputCountry.getCurrencyCode()
    self.outputCurrencyUnit = outputCountry.getCurrencyCode()
    
    self.updateDate = _eurRatesJsonMapper.getUpdateDate()
    
    self.updateSource = "JSON API"
  }
  
  private func updateForXml() throws {
    _eurRatesXmlMapper = try Fetcher.fetchEurRatesXml()
        
    self.availableCountryCodes = _eurRatesXmlMapper.availableCountries().map { $0.getCountryCode() }
    
    let inputCountry = CountriesStore.countryHas(countryCode: self.availableCountryCodes[0])!
    let outputCountry = CountriesStore.countryHas(countryCode: self.availableCountryCodes[1])!
    
    self.inputCountryCode = inputCountry.getCountryCode()
    self.outputCountryCode = outputCountry.getCountryCode()
    
    self.inputValue = ""
    self.outputValue = ""
    
    self.inputCurrencyUnit = inputCountry.getCurrencyCode()
    self.outputCurrencyUnit = outputCountry.getCurrencyCode()
    
    self.updateDate = _eurRatesXmlMapper.getUpdateDate()
    
    self.updateSource = "XML API"
  }
}
