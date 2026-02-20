//
//  Currency.swift
//  money-exchanger
//
//  Created by Soren Inis Ngo on 11/02/2026.
//

import Foundation
import ObjectMapper

class Currency: NSObject, Mappable {
  var currencyCode: String!
  var currencyName: String!
  
  required init?(map: Map) {
    let attrs: [String] = [
      "currencyCode",
      "currencyName"
    ]
    let validations = attrs.map {
      map[$0].currentValue != nil
    }.reduce(true) { $0 && $1 }
    if !validations { return nil }
  }
  
  func mapping(map: ObjectMapper.Map) {
    currencyCode <- map["currencyCode"]
    currencyName <- map["currencyName"]
  }
  
  override var description: String {
    return self.toJSONString(prettyPrint: true) ?? "null"
  }
}
