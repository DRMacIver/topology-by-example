/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.10: the maximum of the reaping and dominating numbers is at most the independence number

The item states that the larger of the reaping number `𝔯` and the dominating number `𝔡` is at most the
independence number `𝔦`. All three are glossary definitions of type `Cardinal.{0}`: `reapingNumber`,
`dominatingNumber` and `independenceNumber` are the least cardinalities of, respectively, a reaping family of
infinite subsets of the naturals, a dominating family of functions `ℕ → ℕ`, and a maximal independent family of
infinite subsets of the naturals. The main theorem is stated as the single maximum inequality of the book. The
book's proof establishes two separate inequalities, `𝔯 ≤ 𝔦` and `𝔡 ≤ 𝔦`, and these are also stated here as
theorems, since the maximum inequality follows from them.

No hypothesis is added. The existence of a maximal independent family is a theorem of ZFC, and the proof stage
must establish it (the glossary does not supply it); the statement is meaningful and true without assuming it.

The proofs are not formalized here; they are left to the proof stage. No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 9.10. The larger of the reaping number `𝔯` and the dominating number `𝔡` is at most the
independence number `𝔦`. -/
theorem max_reapingNumber_dominatingNumber_le_independenceNumber :
    max reapingNumber dominatingNumber ≤ independenceNumber := by
  sorry

/-- Halbeisen 9.10 (first inequality of the proof). The reaping number `𝔯` is at most the independence number
`𝔦`. -/
theorem reapingNumber_le_independenceNumber : reapingNumber ≤ independenceNumber := by
  sorry

/-- Halbeisen 9.10 (second inequality of the proof). The dominating number `𝔡` is at most the independence
number `𝔦`. -/
theorem dominatingNumber_le_independenceNumber : dominatingNumber ≤ independenceNumber := by
  sorry

end Halbeisen
