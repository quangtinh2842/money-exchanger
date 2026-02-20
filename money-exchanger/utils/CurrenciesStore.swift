//
//  CurrenciesStore.swift
//  money-exchanger
//
//  Created by Soren Inis Ngo on 12/02/2026.
//

import Foundation

struct CurrenciesStore {
  static var allCurrencies: [Currency] = try! Fetcher.fetchCurrencies()
}
