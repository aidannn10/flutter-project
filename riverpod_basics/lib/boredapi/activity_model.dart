class ActivityModel {
  ActivityModel({
      this.activity, 
      this.type, 
      this.participants, 
      this.price, 
      this.link, 
      this.key, 
      this.accessibility,});

  ActivityModel.fromJson(dynamic json) {
    activity = json['activity'];
    type = json['type'];
    participants = json['participants'];
    price = json['price'];
    link = json['link'];
    key = json['key'];
    accessibility = json['accessibility'];
  }
  String? activity;
  String? type;
  num? participants;
  num? price;
  String? link;
  String? key;
  num? accessibility;
ActivityModel copyWith({  String? activity,
  String? type,
  num? participants,
  num? price,
  String? link,
  String? key,
  num? accessibility,
}) => ActivityModel(  activity: activity ?? this.activity,
  type: type ?? this.type,
  participants: participants ?? this.participants,
  price: price ?? this.price,
  link: link ?? this.link,
  key: key ?? this.key,
  accessibility: accessibility ?? this.accessibility,
);
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['activity'] = activity;
    map['type'] = type;
    map['participants'] = participants;
    map['price'] = price;
    map['link'] = link;
    map['key'] = key;
    map['accessibility'] = accessibility;
    return map;
  }

}