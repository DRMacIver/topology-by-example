/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.4: the cardinal 𝔩 and K-Lusin sets of size 𝔠

The statement says that the cardinal `𝔩` equals `ω₁` exactly when some K-Lusin set has cardinality `𝔠`.
Here `𝔩` is the glossary's `lCardinal`, the least value of `λ(F)` over families of size `𝔠` in the Baire
space, and a K-Lusin set is `IsKLusinSet`, which requires the set to be uncountable and to meet every
compact set in a countable set. The book's proof uses Lemma 29.1 (the compact sets of the Baire space are
exactly the closed sets bounded pointwise by one function); it is not formalized here, and the statement
is recorded with a `sorry` proof for the statement stage. No hypothesis is added, and no part of the item
is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 29.4. The cardinal `𝔩` takes the value `ω₁` precisely when some K-Lusin subset of the Baire
space has `𝔠` many elements. -/
theorem lCardinal_eq_aleph_one_iff_exists_kLusinSet :
    lCardinal = Cardinal.aleph 1 ↔
      ∃ X : Set (ℕ → ℕ), IsKLusinSet X ∧ Cardinal.mk ↥X = Cardinal.continuum := by
  sorry

end Halbeisen
