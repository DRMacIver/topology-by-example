/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Interface

/-!
# Closing off, reflection, and oscillation along concatenated lists

This file replaces the countable elementary submodels of Moore's proof of the oscillation
theorem by an abstract closing-off argument. A countable ordinal `δ` is closed under a
countable-valued operation `F : Ω → Set Ω` if `F ν` lies below `δ` for every `ν < δ`. Such `δ`
are unbounded, and can be taken to be limits of closed limits. Given parameters with countably
many values of each rank, a closed `δ` above the rank of a parameter reflects unboundedness of
a set and the existence of a witness.

## Main results

* `exists_closedUnder`: unboundedly many limits closed under `F` that are limits of closed limits.
* `reflect_unbounded`, `reflect_witness`: reflection of unboundedness and of witnesses.
* `countable_range_restr`: for a coherent sequence `e`, only countably many restrictions
  `e β ↾ γ` occur.
* `oscList_append`, `sort_union_of_lt`: oscillation along a concatenation, and sorting a union of
  two separated finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- `δ` is closed under the countable-valued operation `F`. -/
def ClosedUnder (F : Ω → Set Ω) (δ : Ω) : Prop := ∀ ν < δ, ∀ x ∈ F ν, x < δ

/-- Closure under a union of operations. -/
theorem closedUnder_union {F G : Ω → Set Ω} {δ : Ω} :
    ClosedUnder (F ⊔ G) δ ↔ ClosedUnder F δ ∧ ClosedUnder G δ :=
  sorry

/-- Closing off: unboundedly many limits `δ` closed under `F` that are themselves limits of
closed limits. -/
theorem exists_closedUnder (F : Ω → Set Ω) (hF : ∀ ν, (F ν).Countable) (γ : Ω) :
    ∃ δ, γ < δ ∧ IsSuccLimit δ ∧ ClosedUnder F δ ∧
      ∀ β < δ, ∃ δ', β < δ' ∧ δ' < δ ∧ IsSuccLimit δ' ∧ ClosedUnder F δ' :=
  sorry

/-- Reflection of unboundedness: a closed `δ` above the rank of `p` that lies in `D p` forces
`D p` to be unbounded. -/
theorem reflect_unbounded {P : Type*} (rk : P → Ω) (hP : ∀ ν, {p | rk p ≤ ν}.Countable)
    (D : P → Set Ω) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → ∀ p, rk p < δ → δ ∈ D p → ¬BddAbove (D p) :=
  sorry

/-- Reflection of witnesses: a closed `δ` above the rank of `p` sees a witness of rank `< δ`
whenever a witness exists. -/
theorem reflect_witness {P W : Type*} (rk : P → Ω) (hP : ∀ ν, {p | rk p ≤ ν}.Countable)
    (wr : W → Ω) (S : P → Set W) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → ∀ p, rk p < δ → (S p).Nonempty → ∃ w ∈ S p, wr w < δ :=
  sorry

/-- Restriction of `e β` to `Iio γ` (zero elsewhere): the parameters `e β ↾ γ`. -/
noncomputable def restr (e : Ω → Ω → ℕ) (γ β : Ω) : Ω → ℕ := fun α ↦ if α < γ then e β α else 0

/-- Only countably many restrictions `e β ↾ γ` occur. -/
theorem countable_range_restr {e : Ω → Ω → ℕ} (he : CoherentFTO e) (γ : Ω) :
    (range (restr e γ)).Countable :=
  sorry

/-- `oscList` across a concatenation: the counts of the two pieces plus the junction term. -/
theorem oscList_append (s t : Ω → ℕ) (l₁ l₂ : List Ω) (y : Ω) :
    oscList s t (l₁ ++ y :: l₂) = oscList s t l₁ + oscList s t (y :: l₂) +
      (match l₁.getLast? with
        | some x => if s x ≤ t x ∧ t y < s y then 1 else 0
        | none => 0) :=
  sorry

/-- Sorting a union of two separated finite sets. -/
theorem sort_union_of_lt (A B : Finset Ω) (h : ∀ x ∈ A, ∀ y ∈ B, x < y) :
    (A ∪ B).sort (· ≤ ·) = A.sort (· ≤ ·) ++ B.sort (· ≤ ·) :=
  sorry

end TopologyByExample.OpenProblems.Solutions.MooreLSpace
