/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartShrinking.Fresh
public import TopologyByExample.Theorems.TightnessNetworkBounds

/-!
# Shrinking bounds the size of a set with countable trace intersections

Build an open cover indexed by ω₁ by avoiding one dense set of
parameters at a time. Any subordinated closed set has countable
inverse image, so a shrinking bounds the parameter space by ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open TopologicalSpace Cardinal Ordinal

variable {X : Type*} [TopologicalSpace X] {Y : Type} [TopologicalSpace Y]
  [SecondCountableTopology Y] {p : Y → X}

/-- An open cover of size at most ℵ₁ with each member missing a
dense set of parameters. -/
theorem avoid_dense (hd : ∀ C : Set Y, C.Countable → Dense Cᶜ)
    (hl : ∀ z, ∃ U, IsOpen U ∧ z ∈ U ∧ (p ⁻¹' U).Countable) :
    ∃ U : OmegaOne → Set X, (∀ i, IsOpen (U i)) ∧ ⋃ i, U i = Set.univ ∧
      ∀ i, Dense (p ⁻¹' (U i)ᶜ) := by
  obtain ⟨D, hD, he⟩ := ChartShrinking.disjoint_choices (fun _ A ↦ Dense (A : Set Y))
    (fun _ C hc ↦ by
      obtain ⟨A, ha, hs, h⟩ := exists_countable_dense_subset Cᶜ
      exact ⟨A, ha, disjoint_left.mpr fun _ ha ↦ hs ha,
        fun y ↦ closure_minimal h isClosed_closure (hd C hc y)⟩)
  choose V ho hv hc using hl
  let U (i : OmegaOne) := ⋃ z, ⋃ (_ : Disjoint (p ⁻¹' V z) (D i)), V z
  refine ⟨U, fun _ ↦ isOpen_iUnion fun z ↦ isOpen_iUnion fun _ ↦ ho z,
    eq_univ_of_forall fun z ↦ ?_, fun i ↦ (hD i).mono ?_⟩
  · have hh : (⋃ y ∈ p ⁻¹' V z, {i | y ∈ D i}).Countable :=
      (hc z).biUnion fun y _ ↦ (he y).countable
    obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ y ∈ p ⁻¹' V z, {i | y ∈ D i} := by
      by_contra! h
      exact not_countable_univ (α := OmegaOne) (hh.mono (fun i _ ↦ h i))
    have h : Disjoint (p ⁻¹' V z) (D i) := disjoint_left.mpr fun y hy h' ↦ hi
      (mem_iUnion₂.mpr ⟨y, hy, h'⟩)
    exact mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨z, h, hv z⟩⟩
  intro y hy h
  obtain ⟨z, hv, hm⟩ := mem_iUnion₂.mp h
  exact disjoint_left.mp hv hm hy

/-- A parameter set which is locally countable in the ambient space
and gives countable intersections of traces of disjoint closed sets
cannot exceed ℵ₁ in a shrinking space. -/
theorem small_of_shrinking [ShrinkingSpace X]
    (hd : ∀ C : Set Y, C.Countable → Dense Cᶜ)
    (hl : ∀ z, ∃ U, IsOpen U ∧ z ∈ U ∧ (p ⁻¹' U).Countable)
    (ht : ∀ S T, IsClosed S → IsClosed T → Disjoint S T →
      (closure (p ⁻¹' S) ∩ closure (p ⁻¹' T)).Countable) : #Y ≤ ℵ₁ := by
  obtain ⟨U, ho, hu, he⟩ := avoid_dense hd hl
  obtain ⟨W, hw, hcov⟩ := ShrinkingSpace.shrink (range U)
    (forall_mem_range.mpr ho) (by rwa [sUnion_range])
  let A (i : OmegaOne) := p ⁻¹' W (U i)
  have hA (i) : (A i).Countable := by
    have hh := ht (closure (W (U i))) (U i)ᶜ isClosed_closure (ho i).isClosed_compl
      (disjoint_compl_right.mono_left (hw _ (mem_range_self i)).2)
    apply Set.Countable.mono _ hh
    intro y hy
    exact ⟨subset_closure (show p y ∈ closure (W (U i)) from subset_closure hy), he i y⟩
  have hY : ⋃ i, A i = Set.univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨_, ⟨i, rfl⟩, hh⟩ := hcov (p y)
    exact mem_iUnion.mpr ⟨i, hh⟩
  have hm : #OmegaOne = ℵ₁ := by
    change #(ω₁ : Ordinal.{0}).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  simpa only [hY, mk_univ] using SatN.mk_iUnion_le_aleph_one A hA hm.le

end TopologyByExample.RudinDiagonal
