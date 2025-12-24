import 'dart:convert';

/// _id : 4
/// iso2 : "AF"
/// iso3 : "AFG"
/// lat : 33
/// long : 65
/// flag : "https://disease.sh/assets/img/flags/af.png"

CountryInfo countryInfoFromJson(String str) => CountryInfo.fromJson(json.decode(str));
String countryInfoToJson(CountryInfo data) => json.encode(data.toJson());
class CountryInfo {
  CountryInfo({
      num? id, 
      String? iso2, 
      String? iso3, 
      num? lat, 
      num? long, 
      String? flag,}){
    _id = id;
    _iso2 = iso2;
    _iso3 = iso3;
    _lat = lat;
    _long = long;
    _flag = flag;
}

  CountryInfo.fromJson(dynamic json) {
    _id = json['_id'];
    _iso2 = json['iso2'];
    _iso3 = json['iso3'];
    _lat = json['lat'];
    _long = json['long'];
    _flag = json['flag'];
  }
  num? _id;
  String? _iso2;
  String? _iso3;
  num? _lat;
  num? _long;
  String? _flag;
CountryInfo copyWith({  num? id,
  String? iso2,
  String? iso3,
  num? lat,
  num? long,
  String? flag,
}) => CountryInfo(  id: id ?? _id,
  iso2: iso2 ?? _iso2,
  iso3: iso3 ?? _iso3,
  lat: lat ?? _lat,
  long: long ?? _long,
  flag: flag ?? _flag,
);
  num? get id => _id;
  String? get iso2 => _iso2;
  String? get iso3 => _iso3;
  num? get lat => _lat;
  num? get long => _long;
  String? get flag => _flag;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['_id'] = _id;
    map['iso2'] = _iso2;
    map['iso3'] = _iso3;
    map['lat'] = _lat;
    map['long'] = _long;
    map['flag'] = _flag;
    return map;
  }

}