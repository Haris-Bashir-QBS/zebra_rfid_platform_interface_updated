/// A class that represents the data of an RFID.
///
/// This class holds the information related to a scanned RFID tag,
/// including its data, type, and signal strength (RSSI).
class RfidData {
  /// Creates a new instance of [RfidData] with the provided [data], [type], and [rssi].
  ///
  /// All fields are required and cannot be null.
  RfidData({required this.data, required this.type, required this.rssi});

  /// The data contained in the RFID tag.
  late final String data;

  /// The type of the RFID tag (e.g., EPC, TID, USER, Reserved, etc.).
  late final String type;

  /// The signal strength of the RFID tag (RSSI value).
  ///
  /// RSSI (Received Signal Strength Indicator) is typically a negative integer.
  /// Higher values (closer to 0) indicate stronger signals.
  late final int rssi;

  /// Creates a new instance of [RfidData] from a JSON object.
  ///
  /// The [json] parameter must include the keys 'data', 'type', and optionally 'rssi'.
  RfidData.fromJson(Map<String, dynamic> json) {
    data = json['data'];
    type = json['type'];
    rssi = json['rssi'] ?? 0; // default to 0 if not provided
  }

  /// Converts the [RfidData] instance to a JSON object.
  ///
  /// Returns a Map with 'data', 'type', and 'rssi' keys.
  Map<String, dynamic> toJson() {
    return {'data': data, 'type': type, 'rssi': rssi};
  }

  /// Compares this [RfidData] instance with another object.
  ///
  /// Returns `true` if the other object is a [RfidData] instance
  /// and all properties are equal.
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RfidData &&
          runtimeType == other.runtimeType &&
          type == other.type &&
          data == other.data &&
          rssi == other.rssi;

  /// Generates a hash code for this [RfidData] instance.
  ///
  /// Based on the [data], [type], and [rssi] properties.
  @override
  int get hashCode => type.hashCode ^ data.hashCode ^ rssi.hashCode;

  /// Returns a string representation of this [RfidData] instance.
  @override
  String toString() {
    return 'RfidData{data: $data, type: $type, rssi: $rssi}';
  }
}
