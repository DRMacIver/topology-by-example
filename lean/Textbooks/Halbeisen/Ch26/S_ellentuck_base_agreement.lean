/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch26

/-!
# Halbeisen 26.S.ellentuck_base_agreement: the Mathias basic sets are Ellentuck base sets

This item is a remark. For a Mathias condition `(s, x)` of the poset `M_E`, the set `[s, x]^ω` of Chapter 26 is
a basic set of the Ellentuck topology of Chapter 10. The Lean states three claims for each condition
`p : MathiasPoset E`: the pair `(p.stem, p.reservoir)` is an admissible pair (the side conditions of the
notation `[s, x]^ω`, which the glossary's `basicOpen` does not build in), the set `basicOpen p.stem p.reservoir`
is a member of the basic family `basicFamily` of Chapter 10, and that set is the set of infinite `z` with
`s ⊆ z ⊆ s ∪ x`. The standing hypothesis that `E` is a Ramsey family is restored as `IsRamseyFamily E`
in each claim, as the glossary's dropped-conditions record asks. Nothing in the item is deferred, and no
proposition is cited.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 26.S.ellentuck_base_agreement. For a Mathias condition `(s, x)` over a Ramsey family, the pair
`(s, x)` is admissible in the sense of Chapter 10. Restored side conditions: `IsBasicPair` is asserted of the
exhibited pair. -/
theorem mathiasPoset_isBasicPair_stem_reservoir {E : Set (Set ℕ)} (hE : IsRamseyFamily E)
    (p : MathiasPoset E) :
    IsBasicPair p.stem p.reservoir := by
  exact MathiasPoset.isBasicPair hE.1 p

/-- Halbeisen 26.S.ellentuck_base_agreement. For a Mathias condition `(s, x)` over a Ramsey family, the set
`[s, x]^ω` is a member of the basic family of the Ellentuck topology of Chapter 10. -/
theorem mathiasPoset_basicOpen_mem_basicFamily {E : Set (Set ℕ)} (hE : IsRamseyFamily E)
    (p : MathiasPoset E) :
    basicOpen p.stem p.reservoir ∈ basicFamily := by
  exact ⟨p.stem, p.reservoir, MathiasPoset.isBasicPair hE.1 p, rfl⟩

/-- Halbeisen 26.S.ellentuck_base_agreement. For a Mathias condition `(s, x)` over a Ramsey family, the set
`[s, x]^ω` is the set of infinite `z` with `s ⊆ z ⊆ s ∪ x`, which is the set of Chapter 26 itself. -/
theorem mathiasPoset_basicOpen_eq_infinite_between {E : Set (Set ℕ)} (hE : IsRamseyFamily E)
    (p : MathiasPoset E) :
    basicOpen p.stem p.reservoir =
      {z : Set ℕ | z ∈ infSubsets (univ : Set ℕ) ∧ (p.stem : Set ℕ) ⊆ z ∧
        z ⊆ (p.stem : Set ℕ) ∪ p.reservoir} := by
  -- The equality is a definitional unfolding of `basicOpen` and `mem_basicOpen_iff`, so the
  -- standing hypothesis is not used; it is kept in the statement and marked as used here.
  have _hE := hE
  ext z
  exact p.mem_basicOpen_iff z

end Halbeisen
