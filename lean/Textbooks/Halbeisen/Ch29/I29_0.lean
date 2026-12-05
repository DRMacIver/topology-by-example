/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.0: BK-matrices and the cardinal 𝔩

The item states that a Banach–Kuratowski matrix exists exactly when the cardinal `𝔩` equals `ω₁`. The
matrix is `IsBKMatrix`, a family of subsets of `[0,1]` indexed by pairs of naturals, and `𝔩` is
`lCardinal`, the least value of `λ(F)` over families of functions in the Baire space of size `𝔠`. The
statement is a single equivalence, with `ω₁` written as `Cardinal.aleph 1`. Its proof is not formalized
here and is left to the proof stage.

No claim of the item is deferred. The item needs no Cited or Related Result proposition beyond the
glossary.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 29.0. A Banach–Kuratowski matrix exists if and only if `𝔩 = ω₁`. -/
theorem exists_bkMatrix_iff_lCardinal_eq_aleph_one :
    (∃ A : ℕ → ℕ → Set ℝ, IsBKMatrix A) ↔ lCardinal = Cardinal.aleph 1 := by
  sorry

end Halbeisen
