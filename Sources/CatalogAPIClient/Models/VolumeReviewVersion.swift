import Foundation

/// Response to `POST /volumes/:id/versions/:version/accept` or `/reject`.
public struct ReviewVersionResult: Codable, Sendable {
  public let version: Int
  public let state: String
  public let conflicts: [String]?
  /// The vetoed removals that were on the published volume and so stayed. Nil for none.
  public let kept: RemovalVetoes?

  public init(
    version: Int, state: String, conflicts: [String]?, kept: RemovalVetoes? = nil
  ) {
    self.version = version
    self.state = state
    self.conflicts = conflicts
    self.kept = kept
  }
}

/// A credit named by person and role, as the review vetoes and `kept` identify one.
public struct RemovedCredit: Codable, Sendable, Equatable {
  public let personId: String
  public let role: String

  public init(personId: String, role: String) {
    self.personId = personId
    self.role = role
  }
}

/// Link changes a reviewer refuses while accepting the rest of a volume submission: removals to
/// keep (`removed*`) and additions to leave off (`added*`). Empty lists are omitted on the wire.
public struct RemovalVetoes: Codable, Sendable, Equatable {
  public var removedPublisherIds: [String]?
  public var removedStudioIds: [String]?
  public var removedLicenseIds: [String]?
  public var removedCredits: [RemovedCredit]?
  public var addedPersonIds: [String]?
  public var addedPublisherIds: [String]?
  public var addedStudioIds: [String]?
  public var addedLicenseIds: [String]?

  public init(
    removedPublisherIds: [String]? = nil, removedStudioIds: [String]? = nil,
    removedLicenseIds: [String]? = nil, removedCredits: [RemovedCredit]? = nil,
    addedPersonIds: [String]? = nil, addedPublisherIds: [String]? = nil,
    addedStudioIds: [String]? = nil, addedLicenseIds: [String]? = nil
  ) {
    self.removedPublisherIds = removedPublisherIds
    self.removedStudioIds = removedStudioIds
    self.removedLicenseIds = removedLicenseIds
    self.removedCredits = removedCredits
    self.addedPersonIds = addedPersonIds
    self.addedPublisherIds = addedPublisherIds
    self.addedStudioIds = addedStudioIds
    self.addedLicenseIds = addedLicenseIds
  }
}

struct AcceptVersionRequestBody: Encodable {
  let fields: [String]?
  var vetoes: RemovalVetoes?
}

struct RejectVersionRequestBody: Encodable {
  let note: String?
}
