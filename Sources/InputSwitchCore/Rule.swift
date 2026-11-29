public struct Rule: Codable, Hashable, Identifiable {
    public var id: String { bundleID }
    public let bundleID: String
    public let appName: String
    public let inputSourceID: String
    public var isEnabled: Bool

    public init(bundleID: String, appName: String, inputSourceID: String, isEnabled: Bool = true) {
        self.bundleID = bundleID
        self.appName = appName
        self.inputSourceID = inputSourceID
        self.isEnabled = isEnabled
    }

    private enum CodingKeys: String, CodingKey {
        case bundleID, appName, inputSourceID, isEnabled
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        bundleID = try container.decode(String.self, forKey: .bundleID)
        appName = try container.decode(String.self, forKey: .appName)
        inputSourceID = try container.decode(String.self, forKey: .inputSourceID)
        isEnabled = try container.decodeIfPresent(Bool.self, forKey: .isEnabled) ?? true
    }
}
