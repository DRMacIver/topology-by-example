/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PPointClosedConstruction

/-!
# The closure of the constructed clopen pieces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns.PPointClosedConstruction

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X]
    (A : ℕ → Clopens X) (C : OmegaOne → Clopens X)
    (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X) {p : X}
    (hp : p ∈ closure (⋃ n, (A n : Set X))) (hpA : ∀ n, p ∉ A n)
    (hC : ∀ a, p ∈ C a)

/-- Every later piece lies in each earlier prescribed neighborhood. -/
theorem pieces_subset_neighborhood {a b : OmegaOne} (hab : a ≤ b) :
    (pieces A C hS hG hp hpA hC b : Set X) ⊆ C a := by
  rcases hab.eq_or_lt with rfl | hab
  · exact (pieces_spec A C hS hG hp hpA hC _).2.2.1
  · exact ((pieces_spec A C hS hG hp hpA hC b).2.2.2 ⟨a, hab⟩).1

/-- Exhaustion of the point's clopen neighborhoods puts it in the closure of the pieces. -/
theorem mem_closure_pieces (hCov : ∀ U : Clopens X, p ∈ U → ∃ a, C a = U) :
    p ∈ closure (⋃ a, (pieces A C hS hG hp hpA hC a : Set X)) := by
  apply mem_closure_iff.mpr
  intro O hO hpO
  obtain ⟨D, hD, hpD, hDO⟩ := exists_isClopen_mem_of_isOpen hO hpO
  obtain ⟨a, ha⟩ := hCov ⟨D, hD⟩ hpD
  obtain ⟨x, hx⟩ := (pieces_spec A C hS hG hp hpA hC a).1
  have hxD : x ∈ D := by
    have := (pieces_spec A C hS hG hp hpA hC a).2.2.1 hx
    simpa only [ha, Clopens.coe_mk] using this
  exact ⟨x, hDO hxD, mem_iUnion.mpr ⟨a, hx⟩⟩

/-- The closure of the pieces meets the fixed open F-sigma closure only at the
chosen point. -/
theorem closure_pieces_intersection [T1Space X]
    (hCov : ∀ U : Clopens X, p ∈ U → ∃ a, C a = U) :
    closure (⋃ a, (pieces A C hS hG hp hpA hC a : Set X)) ∩
      closure (⋃ n, (A n : Set X)) = {p} := by
  ext y
  constructor
  · rintro ⟨hyE, hyA⟩
    by_contra hne
    obtain ⟨D, hD, hpD, hDy⟩ := exists_isClopen_mem_of_isOpen
      (isClosed_singleton (x := y)).isOpen_compl (Ne.symm hne)
    obtain ⟨m, hm⟩ := hCov ⟨D, hD⟩ hpD
    have hyC : y ∉ C m := by
      intro hy
      rw [hm] at hy
      exact hDy hy rfl
    let : Countable (Iio m) := (OmegaOne.countable_Iio m).to_subtype
    let E := pieces A C hS hG hp hpA hC
    let initial := ⋃ b : Iio m, (E b.val : Set X)
    have hiD : Disjoint initial (⋃ n, (A n : Set X)) := by
      apply disjoint_iUnion_left.mpr
      intro b
      exact ((pieces_spec A C hS hG hp hpA hC b.val).2.1).mono_right subset_closure
    have hiCl : Disjoint (closure initial) (closure (⋃ n, (A n : Set X))) :=
      hS.disjoint_clopen_union_closures (fun b : Iio m ↦ E b.val) A hiD
    have hsub : (⋃ a, (E a : Set X)) ⊆ closure initial ∪ (C m : Set X) := by
      intro x hx
      obtain ⟨a, ha⟩ := mem_iUnion.mp hx
      by_cases ham : a < m
      · exact Or.inl (subset_closure (mem_iUnion.mpr ⟨⟨a, ham⟩, ha⟩))
      · exact Or.inr (pieces_subset_neighborhood A C hS hG hp hpA hC (le_of_not_gt ham) ha)
    have hcl := closure_minimal hsub (isClosed_closure.union (C m).isClosed)
    rcases hcl hyE with hy | hy
    · exact disjoint_left.mp hiCl hy hyA
    · exact hyC hy
  · rintro rfl
    exact ⟨mem_closure_pieces A C hS hG hp hpA hC hCov, hp⟩

/-- The chosen point becomes a P-point in the closure of the clopen pieces. -/
theorem isPPoint_in_closure [T2Space X]
    (hCov : ∀ U : Clopens X, p ∈ U → ∃ a, C a = U) :
    SpecialPoints.IsPPoint
      (⟨p, mem_closure_pieces A C hS hG hp hpA hC hCov⟩ :
        closure (⋃ a, (pieces A C hS hG hp hpA hC a : Set X))) :=
  hS.isPPoint_of_intersection A isClosed_closure _ hp
    (closure_pieces_intersection A C hS hG hp hpA hC hCov)

end TopologyByExample.ClopenPatterns.PPointClosedConstruction
