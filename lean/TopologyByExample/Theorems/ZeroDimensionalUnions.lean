/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesAtlasBase

/-!
# Zero-dimensional pieces of countable and doubled covers

* `zeroDimensionalSpace_image`: the image of a zero-dimensional subspace under an inducing map is
  zero-dimensional; `zeroDimensionalSpace_preimage`: so is the trace on a subspace of a set lying
  in a zero-dimensional set.
* `countableDimensionalSpace_of_union`: a space covered by one zero-dimensional set and a sequence
  of zero-dimensional sets is countable-dimensional.
* `countableDimensionalSpace_prod_bool`, `zeroDimensionalSpace_fst_preimage`: doubling a space
  (taking its product with `Bool`) preserves countable dimension, and doubles zero-dimensional
  sets to zero-dimensional sets in a second-countable regular space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.PolishSpaces

/-- The trace of a set on a subspace is zero-dimensional if it lies in a zero-dimensional set. -/
theorem zeroDimensionalSpace_preimage {Y : Type*} [TopologicalSpace Y] {X S C : Set Y}
    (hS : ZeroDimensionalSpace S) (h : X ∩ C ⊆ S) :
    ZeroDimensionalSpace ((Subtype.val : X → Y) ⁻¹' C) := by
  let f : ((Subtype.val : X → Y) ⁻¹' C) → S := fun y ↦ ⟨y.val.val, h ⟨y.val.property, y.property⟩⟩
  have h2 : IsInducing ((Subtype.val : S → Y) ∘ f) :=
    (IsInducing.subtypeVal (t := X)).comp IsInducing.subtypeVal
  exact (IsInducing.subtypeVal.of_comp_iff.1 h2).hasSmallInductiveDimensionLT hS

/-- The image of a zero-dimensional set under an inducing map is zero-dimensional. -/
theorem zeroDimensionalSpace_image {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsInducing f) {S : Set X} (hS : ZeroDimensionalSpace S) :
    ZeroDimensionalSpace (f '' S) := by
  let g : f '' S → S := fun y ↦ ⟨y.property.choose, y.property.choose_spec.1⟩
  have hg : (f ∘ Subtype.val) ∘ g = Subtype.val := funext fun y ↦ y.property.choose_spec.2
  have h2 : IsInducing ((f ∘ Subtype.val) ∘ g) := by rw [hg]; exact IsInducing.subtypeVal
  exact ((hf.comp IsInducing.subtypeVal).of_comp_iff.1 h2).hasSmallInductiveDimensionLT hS

/-- A set and a sequence of sets, as a sequence. -/
def consSet {X : Type*} (S : Set X) (A : ℕ → Set X) : ℕ → Set X
  | 0 => S
  | n + 1 => A n

theorem iUnion_consSet {X : Type*} (S : Set X) (A : ℕ → Set X) :
    ⋃ n, consSet S A n = S ∪ ⋃ n, A n := by
  ext x
  simp only [mem_iUnion, mem_union]
  constructor
  · rintro ⟨_ | n, h⟩
    exacts [Or.inl h, Or.inr ⟨n, h⟩]
  · rintro (h | ⟨n, h⟩)
    exacts [⟨0, h⟩, ⟨n + 1, h⟩]

theorem zeroDimensionalSpace_consSet {X : Type*} [TopologicalSpace X] {S : Set X}
    {A : ℕ → Set X} (hS : ZeroDimensionalSpace S) (hA : ∀ n, ZeroDimensionalSpace (A n)) :
    ∀ n, ZeroDimensionalSpace (consSet S A n)
  | 0 => hS
  | n + 1 => hA n

/-- A space covered by a zero-dimensional set and a sequence of zero-dimensional sets is
countable-dimensional. -/
theorem countableDimensionalSpace_of_union {X : Type*} [TopologicalSpace X] (S : Set X)
    (A : ℕ → Set X) (hcov : S ∪ ⋃ n, A n = univ) (hS : ZeroDimensionalSpace S)
    (hA : ∀ n, ZeroDimensionalSpace (A n)) : CountableDimensionalSpace X :=
  ⟨⟨consSet S A, by rw [iUnion_consSet, hcov], zeroDimensionalSpace_consSet hS hA⟩⟩

/-- Doubling preserves countable dimension. -/
theorem countableDimensionalSpace_prod_bool {X : Type*} [TopologicalSpace X]
    [CountableDimensionalSpace X] : CountableDimensionalSpace (X × Bool) := by
  obtain ⟨A, hA, hAz⟩ := CountableDimensionalSpace.out (X := X)
  refine ⟨⟨fun n ↦ (fun x ↦ (x, n.bodd)) '' A n.div2, ?_,
    fun n ↦ zeroDimensionalSpace_image (isInducing_prodMkLeft _) (hAz _)⟩⟩
  refine eq_univ_of_forall fun ⟨x, b⟩ ↦ mem_iUnion.2 ?_
  have hx : x ∈ ⋃ n, A n := by rw [hA]; trivial
  obtain ⟨k, hk⟩ := mem_iUnion.1 hx
  exact ⟨Nat.bit b k, x, by rwa [Nat.div2_bit], by rw [Nat.bodd_bit]⟩

/-- Doubling a zero-dimensional set gives a zero-dimensional set. -/
theorem zeroDimensionalSpace_fst_preimage {X : Type*} [TopologicalSpace X]
    [SecondCountableTopology X] [RegularSpace X] [T1Space X] {S : Set X}
    (hS : ZeroDimensionalSpace S) : ZeroDimensionalSpace ↥(Prod.fst ⁻¹' S : Set (X × Bool)) := by
  refine PolishSpaces.zeroDimensionalSpace_of_countable_isClosed_union
    (fun n ↦ (Subtype.val : (Prod.fst ⁻¹' S : Set (X × Bool)) → X × Bool) ⁻¹'
      {p | p.2 = decide (n = 0)})
    (fun n ↦ (isClosed_eq continuous_snd continuous_const).preimage continuous_subtypeVal) ?_
    fun n ↦ ?_
  · refine eq_univ_of_forall fun p ↦ mem_iUnion.2 ?_
    cases h : p.val.2
    · exact ⟨1, by simp [h]⟩
    · exact ⟨0, by simp [h]⟩
  · exact zeroDimensionalSpace_preimage (S := (fun x ↦ (x, decide (n = 0))) '' S)
      (zeroDimensionalSpace_image (isInducing_prodMkLeft _) hS)
      fun p ⟨hp1, hp2⟩ ↦ ⟨p.1, hp1, Prod.ext rfl (show p.2 = _ from hp2).symm⟩

end TopologyByExample.PolishSpaces
