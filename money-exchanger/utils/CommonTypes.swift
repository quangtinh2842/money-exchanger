//
//  CommonTypes.swift
//  money-exchanger
//
//  Created by Soren Inis Ngo on 09/02/2026.
//

import Foundation

func flag(from countryCode: String) -> String {
  let base : UInt32 = 127397
  var s = ""
  for v in countryCode.uppercased().unicodeScalars {
    s.unicodeScalars.append(UnicodeScalar(base + v.value)!)
  }
  return s
}
