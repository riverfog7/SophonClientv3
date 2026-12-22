import HYPAPIClient

func selectMatchingFields(
  categories: [GameBranchCategory], mode: GameBranchCategoryScenario,
  languages: Set<String>, deleted: Set<String>
) throws -> Set<String> {
  let resources = Set(
    categories.filter { $0.type == .resource && $0.scenarios.contains(mode) }.map(\.matchingField)
  ).subtracting(deleted)
  guard !resources.isEmpty else {
    throw SophonClientError.UnknownError(
      "No resource manifests are available for the requested installation mode.")
  }

  let audioCategories = categories.filter { $0.type == .audio }
  var voicePacks: Set<String> = []
  for language in languages {
    let packs = audioCategories.filter { isVoicePack($0.matchingField, language: language) }
    guard AUDIO_LANG_TO_CODE.values.contains(language), !packs.isEmpty else {
      throw SophonClientError.UnknownVoicePackError(language)
    }
    for pack in packs where pack.scenarios.contains(mode) {
      // The game records deleted content by resource ID, without a language.
      let resourceID = String(pack.matchingField.dropFirst(language.count + 1))
      if !deleted.contains(pack.matchingField), !deleted.contains(resourceID) {
        voicePacks.insert(pack.matchingField)
      }
    }
  }

  guard resources.isDisjoint(with: voicePacks) else {
    throw SophonClientError.UnknownError(
      "voice pack matching field overlaps with resource matching fields")
  }
  return resources.union(voicePacks)
}

// A language is either one pack ("en-us") or split by content ("en-us", "en-us-10103", ...).
private func isVoicePack(_ matchingField: String, language: String) -> Bool {
  matchingField == language || matchingField.hasPrefix(language + "-")
}
