//
//  MainView.swift
//  money-exchanger
//
//  Created by Soren Inis Ngo on 08/02/2026.
//

import SwiftUI
import AlertToast

struct MainView: View {
  @StateObject private var _observer = MainViewObserver()
  @State private var _showToast = false
  @State private var _toast: AlertToast = AlertToast(displayMode: .alert, type: .regular)
  
  @FocusState private var _isInputValueFocused: Bool
  
  var body: some View {
    NavigationStack {
      VStack {
        ZStack {
          Image("img-controls-bg")
            .resizable()
            .scaledToFill()
            .frame(height: 300)
            .clipped()
          
          HStack {
            VStack {
              HStack {
                Menu {
                  ForEach(_observer.availableCountryCodes, id: \.self) { countryCode in
                    Button(action: {
                      _observer.inputCountryCode = countryCode
                      let inputCountry = CountriesStore.countryHas(countryCode: countryCode)!
                      _observer.inputCurrencyUnit = inputCountry.getCurrencyCode()
                      
                      do {
                        try _observer.convertAndUpdateOutputValue()
                      } catch {
                        _toast = AlertToast(displayMode: .banner(.pop), type: .error(.red), title: "Đã xãy ra lỗi!", subTitle: error.localizedDescription)
                        _showToast = true
                      }
                    }, label: {
                      Text(flag(from: countryCode.lowercased()))
                        .font(.custom("Roboto-Medium", size: 72))
                    })
                  }
                } label: {
                  HStack {
                    Text(flag(from: _observer.inputCountryCode.lowercased()))
                      .font(.custom("Roboto-Medium", size: 72))
                  }
                  .padding()
                }
                
                VStack {
                  HStack(alignment: .bottom) {
                    TextField("0", text: $_observer.inputValue)
                      .foregroundColor(.white)
                      .font(.custom("Roboto-Light", size: 26))
                      .multilineTextAlignment(.trailing)
                      .submitLabel(.done)
                      .focused($_isInputValueFocused)
                      .onSubmit {
                        do {
                          try _observer.convertAndUpdateOutputValue()
                        } catch {
                          _toast = AlertToast(displayMode: .banner(.pop), type: .error(.red), title: "Đã xãy ra lỗi!", subTitle: error.localizedDescription)
                          print(error.localizedDescription)
                          _showToast = true
                        }
                        
                        _isInputValueFocused = false
                      }
                    
                    Text(_observer.inputCurrencyUnit)
                      .foregroundColor(.white)
                      .font(.custom("Roboto-Light", size: 17))
                      .padding(.bottom, 3)
                  }
                  Rectangle()
                    .frame(height: 1)
                    .foregroundColor(.white)
                }
              }
              
              HStack {
                Menu {
                  ForEach(_observer.availableCountryCodes, id: \.self) { countryCode in
                    Button(action: {
                      _observer.outputCountryCode = countryCode
                      
                      let outputCountry = CountriesStore.countryHas(countryCode: countryCode)!
                      _observer.outputCurrencyUnit = outputCountry.getCurrencyCode()
                      
                      do {
                        try _observer.convertAndUpdateOutputValue()
                      } catch {
                        _toast = AlertToast(displayMode: .banner(.pop), type: .error(.red), title: "Đã xãy ra lỗi!", subTitle: error.localizedDescription)
                        _showToast = true
                      }
                    }, label: {
                      Text(flag(from: countryCode.lowercased()))
                        .font(.custom("Roboto-Medium", size: 72))
                    })
                  }
                } label: {
                  HStack {
                    Text(flag(from: _observer.outputCountryCode.lowercased()))
                      .font(.custom("Roboto-Medium", size: 72))
                  }
                  .padding()
                }
                
                VStack {
                  HStack(alignment: .bottom) {
                    TextField("0", text: $_observer.outputValue)
                      .foregroundColor(.white)
                      .font(.custom("Roboto-Light", size: 26))
                      .multilineTextAlignment(.trailing)
                      .disabled(true)
                    
                    Text(_observer.outputCurrencyUnit)
                      .foregroundColor(.white)
                      .font(.custom("Roboto-Light", size: 17))
                      .padding(.bottom, 3)
                  }
                  Rectangle()
                    .frame(height: 1)
                    .foregroundColor(.white)
                }
              }
            }
            
            Button(action: {
              let tmpInputCountryCode = _observer.inputCountryCode
              let tmpInputCurrencyUnit = _observer.inputCurrencyUnit
              _observer.inputCountryCode = _observer.outputCountryCode
              _observer.inputCurrencyUnit = _observer.outputCurrencyUnit
              
              _observer.outputCountryCode = tmpInputCountryCode
              _observer.outputCurrencyUnit = tmpInputCurrencyUnit
              
              do {
                try _observer.convertAndUpdateOutputValue()
              } catch {
                _toast = AlertToast(displayMode: .banner(.pop), type: .error(.red), title: "Đã xãy ra lỗi!", subTitle: error.localizedDescription)
                _showToast = true
              }
            }, label: {
              Image("btn-swap")
                .resizable()
                .frame(width: 30, height: 30)
                .scaledToFill()
                .background(.clear)
                .padding(10)
                .background(.white)
                .cornerRadius(25)
            })
            .padding()
          }
        }
        .padding(.bottom, 16)
        
        HStack {
          Text("Định dạng nguồn:")
            .font(.custom("Roboto-Medium", size: 17))
          Menu {
            ForEach(["JSON", "XML"], id: \.self) { format in
              Button(action: {
                if format == "JSON" {
                  _observer.currentSourceFormat = .Json
                } else {
                  _observer.currentSourceFormat = .Xml
                }
              }, label: {
                Text(format)
              })
            }
          } label: {
            if _observer.currentSourceFormat == .Json {
              Text("JSON")
                .foregroundColor(.white)
                .padding(.vertical, 8)
                .padding(.horizontal, 24)
                .background(.tint)
                .cornerRadius(8)
            } else {
              Text("XML")
                .foregroundColor(.white)
                .padding(.vertical, 8)
                .padding(.horizontal, 24)
                .background(.tint)
                .cornerRadius(8)
            }
          }
        }
        .padding(.bottom, 16)
        
        Button(action: {
          do {
            try _observer.update()
            
            _toast = AlertToast(displayMode: .banner(.pop), type: .complete(.green), title: "Thành công!", subTitle: "Đã nhận được dữ liệu.")
            _showToast = true
          } catch {
            _toast = AlertToast(displayMode: .banner(.pop), type: .error(.red), title: "Đã xãy ra lỗi!", subTitle: error.localizedDescription)
            _showToast = true
          }
        }, label: {
          Text("Cập nhật")
            .foregroundColor(.white)
            .padding(.vertical, 8)
            .padding(.horizontal, 24)
            .background(.tint)
            .cornerRadius(8)
        })
        .padding(.bottom, 16)
        
        Text("Lần cuối cập nhật ngày \(_observer.updateDate)")
          .font(.custom("Roboto-Medium", size: 17))
        Text("Nguồn: \(_observer.updateSource)")
          .font(.custom("Roboto-Medium", size: 17))
        Spacer()
      }
      .navigationTitle("MoneyExchanger")
      .navigationBarTitleDisplayMode(.inline)
      .toolbarBackground(.visible, for: .navigationBar)
      .onAppear {
        do {
          try _observer.update()
          
          _toast = AlertToast(displayMode: .banner(.pop), type: .complete(.green), title: "Thành công!", subTitle: "Đã nhận được dữ liệu.")
          _showToast = true
        } catch {
          _toast = AlertToast(displayMode: .banner(.pop), type: .error(.red), title: "Đã xãy ra lỗi!", subTitle: error.localizedDescription)
          _showToast = true
        }
      }
      .toast(isPresenting: $_showToast, alert: {
        return _toast
      })
    }
  }
}

struct MainView_Previews: PreviewProvider {
  static var previews: some View {
    MainView()
  }
}
