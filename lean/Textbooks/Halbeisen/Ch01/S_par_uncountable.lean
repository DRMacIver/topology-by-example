/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.par_uncountable: the partition number is uncountable

The item restates, for the partition number `𝔭𝔞𝔯`, that this cardinal is uncountable. The glossary's
`partitionNumber` is used unchanged, and "uncountable" for a cardinal is rendered as `Cardinal.aleph0 < 𝔭𝔞𝔯`,
that is, strictly greater than `ℵ₀` (a convention, the same as in Chapter 9). The claim is stated with no
hypotheses, and no Cited, Related Result or Unproved proposition is used. No degenerate-case hypothesis is added.

Deferred, not formalized: the second clause of the item, an independence claim about the relation between
`𝔭𝔞𝔯` and `𝔠` over ZFC (a meta-level statement about provability and models, class `DEFERRED_META`; the
book points to Chapter 18 for it).

The proof is left to a later stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 1.S.par_uncountable. The partition number `𝔭𝔞𝔯` is uncountable, that is, `ℵ₀` is strictly
smaller than `𝔭𝔞𝔯`. -/
theorem partitionNumber_uncountable : Cardinal.aleph0 < partitionNumber := by
  sorry

end Halbeisen
