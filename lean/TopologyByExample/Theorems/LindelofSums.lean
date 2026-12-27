/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofProper
import TopologyByExample.Operators.Sum

/-!
# Countable coverings by images and disjoint sums

A mixed product occurs in the criterion for the square of a sum.
Productive Lindelöfness of either factor suffices when both
squares are Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A disjoint sum is Alster exactly when both summands are Alster. -/
theorem Alster.sum_iff : Alster (X ⊕ Y) ↔ Alster X ∧ Alster Y := by
  refine ⟨fun h ↦ ⟨h.preimage IsClosedEmbedding.inl.isProperMap,
    h.preimage IsClosedEmbedding.inr.isProperMap⟩, fun h ↦ ?_⟩
  let S : Bool → Set (X ⊕ Y) := fun b ↦ if b then range Sum.inl else range Sum.inr
  have hs (b) : Alster (S b) := by
    cases b
    · exact h.2.image continuous_inr.rangeFactorization rangeFactorization_surjective
    exact h.1.image continuous_inl.rangeFactorization rangeFactorization_surjective
  refine Alster.of_images (A := fun b ↦ S b) hs (fun _ ↦ Subtype.val)
    (fun _ ↦ continuous_subtypeVal) ?_
  rintro (x | y)
  · exact ⟨true, ⟨_, mem_range_self x⟩, rfl⟩
  exact ⟨false, ⟨_, mem_range_self y⟩, rfl⟩

/-- Countable covers by continuous images preserve productive Lindelöfness. -/
theorem ProductivelyLindelof.of_images {ι : Type*} [Countable ι]
    {A : ι → Type*} [∀ i, TopologicalSpace (A i)] (h : ∀ i, ProductivelyLindelof (A i))
    (f : ∀ i, A i → X) (hf : ∀ i, Continuous (f i)) (hs : ∀ x, ∃ i y, f i y = x) :
    ProductivelyLindelof X := by
  intro Z _ _
  let g (i : ι) : A i × Z → X × Z := Prod.map (f i) id
  have hg (i) : IsLindelof (range (g i)) := by
    have : LindelofSpace (A i × Z) := (h i).prod_lindelof
    exact isLindelof_range ((hf i).prodMap continuous_id)
  have he : ⋃ i, range (g i) = univ := by
    refine eq_univ_of_forall ?_
    rintro ⟨x, z⟩
    obtain ⟨i, y, rfl⟩ := hs x
    exact mem_iUnion.mpr ⟨i, (y, z), rfl⟩
  exact ⟨he ▸ isLindelof_iUnion hg⟩

/-- Productive Lindelöfness is preserved and reflected by sums. -/
theorem ProductivelyLindelof.sum_iff :
    ProductivelyLindelof (X ⊕ Y) ↔ ProductivelyLindelof X ∧ ProductivelyLindelof Y := by
  refine ⟨fun h ↦ ⟨h.preimage IsClosedEmbedding.inl.isProperMap,
    h.preimage IsClosedEmbedding.inr.isProperMap⟩, fun h Z _ _ ↦ ?_⟩
  have : LindelofSpace ((X × Z) ⊕ (Y × Z)) :=
    lindelofSpace_sum_iff.mpr ⟨h.1.prod_lindelof, h.2.prod_lindelof⟩
  let e : (X ⊕ Y) × Z ≃ₜ (X × Z) ⊕ (Y × Z) := Homeomorph.sumProdDistrib
  exact .of_continuous_surjective e.symm.continuous e.symm.surjective

namespace LindelofSquare

/-- Countably many images of a single space with Lindelöf square suffice. -/
theorem of_images {ι : Type*} [Countable ι] (h : LindelofSquare X)
    (f : ι → X → Y) (hf : ∀ i, Continuous (f i)) (hs : ∀ y, ∃ i x, f i x = y) :
    LindelofSquare Y := by
  let g (p : ι × ι) : X × X → Y × Y := Prod.map (f p.1) (f p.2)
  have hg (p) : IsLindelof (range (g p)) := isLindelof_range ((hf _).prodMap (hf _))
  have he : ⋃ p, range (g p) = univ := by
    refine eq_univ_of_forall ?_
    rintro ⟨y, z⟩
    obtain ⟨i, x, rfl⟩ := hs y
    obtain ⟨j, w, rfl⟩ := hs z
    exact mem_iUnion.mpr ⟨(i, j), (x, w), rfl⟩
  exact ⟨he ▸ isLindelof_iUnion hg⟩

/-- The two squares and the mixed product determine the square of a sum. -/
theorem sum_iff : LindelofSquare (X ⊕ Y) ↔ LindelofSquare X ∧ LindelofSquare Y ∧
    LindelofSpace (X × Y) := by
  let e : (X ⊕ Y) × (X ⊕ Y) ≃ₜ ((X × X) ⊕ (X × Y)) ⊕ ((Y × X) ⊕ (Y × Y)) :=
    Homeomorph.sumProdDistrib.trans
      (Homeomorph.prodSumDistrib.sumCongr Homeomorph.prodSumDistrib)
  constructor
  · intro h
    have hm := LindelofSpace.of_continuous_surjective e.continuous e.surjective
    obtain ⟨h₁, h₂⟩ := lindelofSpace_sum_iff.mp hm
    exact ⟨(lindelofSpace_sum_iff.mp h₁).1, (lindelofSpace_sum_iff.mp h₂).2,
      (lindelofSpace_sum_iff.mp h₁).2⟩
  rintro ⟨hx, hy, hp⟩
  let t := Homeomorph.prodComm X Y
  have hq := LindelofSpace.of_continuous_surjective t.continuous t.surjective
  have : LindelofSpace (((X × X) ⊕ (X × Y)) ⊕ ((Y × X) ⊕ (Y × Y))) :=
    lindelofSpace_sum_iff.mpr ⟨lindelofSpace_sum_iff.mpr ⟨hx, hp⟩,
      lindelofSpace_sum_iff.mpr ⟨hq, hy⟩⟩
  exact LindelofSpace.of_continuous_surjective e.symm.continuous e.symm.surjective

/-- In particular a productively Lindelöf summand ensures the mixed condition. -/
theorem sum_productive (h : ProductivelyLindelof X) (k : LindelofSquare Y) :
    LindelofSquare (X ⊕ Y) := by
  have := k.lindelof
  exact sum_iff.mpr ⟨of_omega h.omega, k, h.prod_lindelof⟩

end LindelofSquare

end TopologyByExample
