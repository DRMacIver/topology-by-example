/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.par_uncountable: the partition number is uncountable

The item states that the partition number `𝔭𝔞𝔯` is uncountable, as a consequence of Halbeisen 4.7 (the
countable-colourings almost homogeneous set proposition, which is a proved item of Chapter 4 and is not restated
here). The statement is the glossary's `partitionNumber`, and "uncountable" is rendered as `Cardinal.aleph0 < κ`,
the convention used throughout Chapter 9. The proof, to be supplied in the proof stage, will apply Halbeisen 4.7 to a
countable family of two-colourings and will need the module of Halbeisen 4.7 at that stage.

The item has no hypotheses and no deferred parts. No degenerate-case hypothesis is added and no Cited, Related
Result or Unproved proposition is used.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 9.S.par_uncountable. The partition number `𝔭𝔞𝔯` is uncountable, that is, strictly greater than
`ℵ₀`. -/
theorem aleph0_lt_partitionNumber : Cardinal.aleph0 < partitionNumber := by
  sorry

end Halbeisen
