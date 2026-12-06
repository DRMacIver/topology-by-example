/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.de_la_vallee_poussin_covering: de la Vallée Poussin's covering theorem

This item states a covering theorem attributed to de la Vallée Poussin. Let `E` be a subset of the open
unit interval that is closed in `ℝ`, and let `I` be a family of open intervals covering `E`. Then at some
dyadic level `n` every piece of the partition of the unit interval into `2 ^ n` pieces of length `2 ^ (-n)`
that meets `E` lies inside a single member of `I`. The pieces are the half-open intervals
`[k / 2 ^ n, (k + 1) / 2 ^ n)` for `k < 2 ^ n`, indexed by `k : ℕ`; open intervals are the sets `(a, b)` with
`a < b`; "closed in `ℝ`" is Mathlib's `IsClosed`. The book leaves the endpoint convention of the pieces
unspecified, and the half-open convention is chosen here. The statement is universe-free, as it concerns
only real numbers.

The book states this theorem without proof and attributes it to the literature, so it is formalized as a
cited proposition, `Halbeisen.Cited.vallee_poussin_covering`, and is not a theorem of this file. The book's
remark that the theorem is an application of the Unendlichkeitslemma is commentary and is not stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- The piece of the dyadic partition of the unit interval at level `n` with index `k`: the half-open
interval `[k / 2 ^ n, (k + 1) / 2 ^ n)`. -/
noncomputable def dyadicPiece (n k : ℕ) : Set ℝ :=
  Set.Ico ((k : ℝ) / 2 ^ n) (((k : ℝ) + 1) / 2 ^ n)

/-- Halbeisen 1.S.de_la_vallee_poussin_covering (cited, not proved in the book). For a closed subset `E`
of the open unit interval and a cover of `E` by open intervals, some dyadic level `n` has the property
that every dyadic piece of that level meeting `E` lies inside one member of the cover. -/
def Cited.vallee_poussin_covering : Prop :=
  ∀ E : Set ℝ, E ⊆ Set.Ioo 0 1 → IsClosed E →
    ∀ I : Set (Set ℝ), (∀ J ∈ I, ∃ a b : ℝ, a < b ∧ J = Set.Ioo a b) → E ⊆ ⋃₀ I →
      ∃ n : ℕ, ∀ k : ℕ, k < 2 ^ n → (∃ x ∈ E, x ∈ dyadicPiece n k) →
        ∃ J ∈ I, dyadicPiece n k ⊆ J

end Halbeisen
