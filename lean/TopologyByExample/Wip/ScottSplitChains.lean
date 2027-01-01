/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Operators.LeafBundle001
public import Mathlib.Topology.Order.LowerUpperTopology

/-!
# Compact antichains with no countable family of open tests

Put the upper topology on the double arrow order and on its dual.
The diagonal in their product is a continuous image of the ordinary
double arrow and an antichain for specialisation. No countable family
of opens separates all its points.

In the countable power put the diagonal in one coordinate at a time
and use greatest points in the others. Every nonempty open eventually
contains these whole copies. The space is a first-countable compact
C-space and a d-space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Topology.WithUpper

namespace TopologyByExample.OpenProblems.Scott6120.Split

section Upper

variable {D : Type} [LinearOrder D] [TopologicalSpace D]

/-- Upward closures of an ordinary local base give a local base for
the upper topology. -/
private theorem upper_first [OrderTopology D] [FirstCountableTopology D] :
    FirstCountableTopology (WithUpper D) where
  nhds_generated_countable x := by
    obtain ⟨B, hB⟩ := (𝓝 (ofUpper x)).exists_antitone_basis
    let V (n : ℕ) := {y : WithUpper D | ∃ z ∈ B n, toUpper z ≤ y}
    have hv (n : ℕ) : V n ∈ 𝓝 x := by
      by_cases h : ∃ y, y < ofUpper x
      · obtain ⟨a, ha, hs⟩ := exists_Ioc_subset_of_mem_nhds (hB.mem n) h
        refine mem_of_superset (isOpen_Ioi.mem_nhds
          (show x ∈ Ioi (toUpper a) from ha)) fun y hy ↦ ?_
        exact ⟨min (ofUpper x) (ofUpper y), hs ⟨lt_min ha hy, min_le_left _ _⟩,
          min_le_right _ _⟩
      · exact mem_of_superset univ_mem fun y _ ↦
          ⟨ofUpper x, mem_of_mem_nhds (hB.mem n), le_of_not_gt fun h' ↦ h ⟨ofUpper y, h'⟩⟩
    suffices (𝓝 x).HasBasis (fun _ : ℕ ↦ True) V from this.isCountablyGenerated
    refine ⟨fun U ↦ ⟨fun hu ↦ ?_, fun ⟨n, _, hn⟩ ↦ mem_of_superset (hv n) hn⟩⟩
    obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
    have hm : toUpper ⁻¹' W ∈ 𝓝 (ofUpper x) :=
      continuous_toUpper.continuousAt (ho.mem_nhds hx)
    obtain ⟨n, -, hn⟩ := hB.toHasBasis.mem_iff.mp hm
    refine ⟨n, trivial, ?_⟩
    rintro y ⟨z, hz, hzy⟩
    exact hw (IsUpper.isUpperSet_of_isOpen ho hzy (hn hz))

private theorem spec [IsUpper D] {x y : D} : SpecLE x y ↔ x ≤ y := by
  rw [SpecLE, IsUpper.closure_singleton, mem_Iic]

end Upper

section Complete

variable {D : Type} [CompleteLinearOrder D] [TopologicalSpace D] [IsUpper D]

private theorem upper_d : DSpace D where
  t0 := inferInstance
  exists_lub_and_mem_closure S hn _ := by
    refine ⟨sSup S, ⟨fun x hx ↦ spec.mpr (le_sSup hx),
      fun y hy ↦ spec.mpr (sSup_le fun x hx ↦ spec.mp (hy x hx))⟩, ?_⟩
    refine mem_closure_iff.mpr fun U hu hs ↦ ?_
    rcases (IsUpper.isTopologicalSpace_basis U).mp hu with rfl | ⟨a, rfl⟩
    · rwa [univ_inter]
    by_contra h
    exact hs (sSup_le fun x hx ↦ by_contra fun he ↦ h ⟨x, he, hx⟩)

private theorem upper_c : CSpace D where
  exists_mem_interior_saturation U hu x hx := by
    by_cases h : ∃ y ∈ U, y < x
    · obtain ⟨y, hy, hyx⟩ := h
      refine ⟨y, hy, mem_interior_iff_mem_nhds.mpr ?_⟩
      rw [saturation_singleton_eq]
      exact mem_of_superset (isOpen_Ioi.mem_nhds hyx) fun z hz ↦
        spec.mpr (show y < z from hz).le
    refine ⟨x, hx, mem_interior_iff_mem_nhds.mpr ?_⟩
    rw [saturation_singleton_eq]
    exact mem_of_superset (hu.mem_nhds hx) fun y hy ↦
      spec.mpr (le_of_not_gt fun hlt ↦ h ⟨y, hy, hlt⟩)

end Complete

/-- Changing the topology leaves the complete order unchanged. -/
local instance upperComplete {D : Type} [CompleteLinearOrder D] :
    CompleteLinearOrder (WithUpper D) :=
  ‹CompleteLinearOrder D›

/-- Two copies of the same chain with opposite orders. -/
abbrev Pair := WithUpper DoubleArrow × WithUpper DoubleArrowᵒᵈ

/-- The countable power with the product topology. -/
abbrev Space := ℕ → Pair

private theorem pair_spec {p q : Pair} : SpecLE p q ↔ p ≤ q := by
  obtain ⟨a, b⟩ := p
  obtain ⟨c, d⟩ := q
  rw [specLE_iff_specializes, specializes_prod, ← specLE_iff_specializes,
    ← specLE_iff_specializes, spec, spec]
  rfl

private theorem power_spec {p q : Space} : SpecLE p q ↔ p ≤ q := by
  simp only [specLE_iff_specializes, specializes_pi]
  exact forall_congr' fun _ ↦ specLE_iff_specializes.symm.trans pair_spec

private theorem pair_compact : CompactSpace Pair where
  isCompact_univ := by
    have h : saturation ({⊥} : Set Pair) = univ := by
      rw [saturation_singleton_eq]
      exact eq_univ_of_forall fun _ ↦ pair_spec.mpr bot_le
    exact h ▸ isCompact_saturation_singleton _

theorem compact : CompactSpace Space := by
  have := pair_compact
  infer_instance

theorem firstCountable : FirstCountableTopology Space := by
  have : FirstCountableTopology (WithUpper DoubleArrow) := upper_first
  have : FirstCountableTopology (WithUpper DoubleArrowᵒᵈ) := upper_first
  infer_instance

theorem dSpace : DSpace Space :=
  dSpace_countablePower_iff.mpr (dSpace_prod_iff.mpr ⟨upper_d, upper_d⟩)

theorem cSpace : CSpace Space :=
  cSpace_countablePower_iff.mpr ⟨cSpace_prod_iff.mpr ⟨upper_c, upper_c⟩, pair_compact,
    ⟨fun _ _ ↦ ⟨⊥, pair_spec.mpr bot_le, pair_spec.mpr bot_le⟩⟩⟩

/-- The greatest point in all coordinates. -/
def greatest : Space := ⊤

theorem le_greatest (x : Space) : SpecLE x greatest := power_spec.mpr le_top

/-- Use the least point at i and the greatest in every other coordinate. -/
def approx (i : ℕ) : Space := fun j ↦ if j = i then ⊥ else ⊤

theorem tendsto_approx : Tendsto approx atTop (𝓝 greatest) := by
  refine tendsto_pi_nhds.mpr fun j ↦ tendsto_const_nhds.congr' ?_
  exact (eventually_gt_atTop j).mono fun i hi ↦ (ite_eq_right hi.ne).symm

/-- Vary along the diagonal in just the ith coordinate. -/
def copy (i : ℕ) (x : DoubleArrow) : Space := fun j ↦
  if j = i then (toUpper x, toUpper (OrderDual.toDual x)) else ⊤

theorem approx_le (i : ℕ) (x : DoubleArrow) : SpecLE (approx i) (copy i x) := by
  apply power_spec.mpr
  intro j
  by_cases h : j = i <;> simp [copy, approx, h]

theorem copy_anti {i : ℕ} {x y : DoubleArrow} (h : SpecLE (copy i x) (copy i y)) :
    x = y := by
  have hi := power_spec.mp h i
  simp only [copy] at hi
  exact le_antisymm hi.1 hi.2

theorem continuous_copy (i : ℕ) : Continuous (copy i) := by
  apply continuous_pi
  intro j
  by_cases h : j = i
  · simp only [copy, ite_eq_left h]
    exact continuous_toUpper.prodMk (continuous_toUpper.comp continuous_toDual)
  simp only [copy, ite_eq_right h]
  exact continuous_const

/-- A countable family separating points by open sets would yield a
countable family separating them by clopens and hence a countable base. -/
theorem no_tests (U : ℕ → Set DoubleArrow) (hu : ∀ i, IsOpen (U i))
    (hsep : ∀ x y, (∀ i, x ∈ U i → y ∈ U i) → x = y) : False := by
  classical
  choose V hv hm hs using fun (i : ℕ) (x : U i) ↦
    exists_isClopen_mem_of_isOpen (hu i) x.property
  choose R hr he using fun i ↦
    DoubleArrow.exists_countable_biUnion_eq (V i) fun x ↦ (hv i x).isOpen
  have : ∀ i, Countable (R i) := fun i ↦ (hr i).to_subtype
  let J := Σ i, R i
  let f (x : DoubleArrow) (j : J) := decide (x ∈ V j.1 j.2.val)
  have hf : Continuous f := by
    refine continuous_pi fun j ↦ (continuous_bool_rng true).mpr ?_
    rw [show (fun x ↦ f x j) ⁻¹' {true} = V j.1 j.2.val by ext; simp [f]]
    exact hv _ _
  have hi : Function.Injective f := by
    intro x y h
    refine hsep x y fun i hx ↦ ?_
    have ha : x ∈ ⋃ a ∈ R i, V i a := by
      rw [he i]
      exact mem_iUnion.mpr ⟨⟨x, hx⟩, hm i _⟩
    obtain ⟨a, har, hxa⟩ := mem_iUnion₂.mp ha
    have ht := congrFun h ⟨i, a, har⟩
    apply hs i a
    simpa [f, hxa] using ht
  exact DoubleArrow.not_secondCountableTopology
    (hf.isClosedEmbedding hi).isEmbedding.secondCountableTopology

end TopologyByExample.OpenProblems.Scott6120.Split
