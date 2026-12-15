/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrderExtra

/-!
# A countable ordinal space of infinite Cantor–Bendixson rank

The first point surviving each finite derivative of the space of
countable ordinals already belongs to a common countable open interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CountableRank

/-- Every finite derivative of the first uncountable ordinal is nonempty. -/
theorem nonempty (n : ℕ) : (cbDerivedSetIter n (univ : Set OmegaOne)).Nonempty :=
  ne_empty_iff_nonempty.mp fun h ↦ OmegaOne.not_finiteRank ⟨n, h⟩

/-- The least countable ordinal surviving the nth derivative. -/
def first (n : ℕ) : OmegaOne :=
  wellFounded_lt.min _ (nonempty n)

/-- The supremum of the countably many chosen ordinals. -/
def bound : OmegaOne := sSup (range first)

/-- The closed initial segment ending at this supremum. -/
abbrev Space := ↥(Iic bound)

private theorem first_le (n : ℕ) : first n ≤ bound :=
  le_csSup (OmegaOne.bddAbove_of_countable (countable_range first)) (mem_range_self _)

/-- A bounded initial segment is countable. -/
theorem countable : Countable Space := (OmegaOne.countable_Iic bound).to_subtype

/-- The inherited topology is the order topology of a well-order. -/
theorem ordinal : OrdinalTopologySpace Space :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- Open subspaces inherit all points of finite derived sets which they contain. -/
theorem finite_derivative {X : Type*} [TopologicalSpace X] {U : Set X}
    (ho : IsOpen U) (n : ℕ) : Subtype.val ⁻¹' cbDerivedSetIter n (univ : Set X) ⊆
    cbDerivedSetIter n (univ : Set U) := by
  induction n with
  | zero => exact subset_univ _
  | succ n ih =>
    intro x hx
    rw [cbDerivedSetIter] at hx ⊢
    refine ⟨ih hx.1, closure_mono ?_
      (ho.isOpenMap_subtypeVal.preimage_closure_subset_closure_preimage hx.2)⟩
    exact fun y hy ↦ ⟨ih hy.1, fun he ↦ hy.2 (congrArg Subtype.val he)⟩

/-- Every finite derivative of the chosen interval remains nonempty. -/
theorem infinite_rank : ¬FiniteCantorBendixsonRankSpace Space := by
  rintro ⟨n, hn⟩
  let x : Space := ⟨first n, first_le n⟩
  have hx : x ∈ cbDerivedSetIter n (univ : Set Space) :=
    finite_derivative (OmegaOne.isOpen_Iic _) n (wellFounded_lt.min_mem _ (nonempty n))
  exact hn.subset hx

/-- A finite T₀ space would have finite rank. -/
theorem infinite : Infinite Space :=
  not_finite_iff_infinite.mp fun _ ↦
    infinite_rank finiteCantorBendixsonRankSpace_of_finite_of_t0Space

/-- The interval has exactly countably many points. -/
theorem size : Cardinal.mk Space = Cardinal.aleph0 := by
  have := countable
  have := infinite
  exact Cardinal.mk_eq_aleph0 _

end TopologyByExample.CountableRank
