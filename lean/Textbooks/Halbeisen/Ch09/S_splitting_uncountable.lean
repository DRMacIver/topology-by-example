/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.splitting_uncountable: the splitting number is uncountable

The item states that the first uncountable cardinal `ω₁` is at most the splitting number `𝔰`, which is the
glossary definition `splittingNumber`, the least cardinality of a splitting family of infinite subsets of `ω`.
The book obtains this from the chain of inequalities `ω₁ ≤ 𝔭 ≤ 𝔥 ≤ 𝔭𝔞𝔯 ≤ 𝔰` established later in the chapter
(Theorems 9.0, 9.12, 9.15 and 9.18); the statement here is the claim itself, and its proof is left to the proof stage.
The book also leaves a direct proof of the uncountability of `𝔰` to the reader as an exercise; that exercise is
not a claim of the item and is not formalized here. No hypothesis is added and no hypothesis about the continuum is
needed. The statement is about `ℕ` and `Cardinal.{0}`, so the universe is the one of the glossary.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 9.S.splitting_uncountable. The first uncountable cardinal is at most the splitting number `𝔰`. -/
theorem aleph_one_le_splittingNumber :
    Cardinal.aleph 1 ≤ splittingNumber := by
  sorry

end Halbeisen
