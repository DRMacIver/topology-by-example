/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29
import Halbeisen.Ch29.I29_0
import Halbeisen.Ch29.I29_4

/-!
# Halbeisen 29.S.bk_matrix_iff_k_lusin: BK-matrices and K-Lusin sets of size continuum

The item records that a Banach–Kuratowski matrix exists exactly when there is a K-Lusin set of cardinality
`𝔠`. The proof chains two equivalences established earlier in this chapter: a BK-matrix exists exactly when
`𝔩 = ω₁`, and `𝔩 = ω₁` exactly when a K-Lusin set of size `𝔠` exists. The Lean statement is a single
equivalence, using the glossary notions `IsBKMatrix`, `IsKLusinSet` and `Cardinal.continuum`; the existence
of a matrix is an existential over `ℕ → ℕ → Set ℝ`. The reading taken for "the Banach–Kuratowski Theorem" is
its conclusion, the existence of a BK-matrix, as the item's own proof reference indicates. The item has no
deferred parts, and no Cited or Related Result proposition is needed. The two imported equivalences are
the results of Halbeisen 29.0 and 29.4.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 29.S.bk_matrix_iff_k_lusin. A BK-matrix exists if and only if there is a K-Lusin set
of cardinality the continuum. -/
theorem exists_bkMatrix_iff_exists_kLusinSet_card_continuum :
    (∃ A : ℕ → ℕ → Set ℝ, IsBKMatrix A) ↔
      ∃ X : Set (ℕ → ℕ), IsKLusinSet X ∧ Cardinal.mk ↥X = Cardinal.continuum := by
  exact exists_bkMatrix_iff_lCardinal_eq_aleph_one.trans lCardinal_eq_aleph_one_iff_exists_kLusinSet

end Halbeisen
