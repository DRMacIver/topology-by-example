/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Parameters
public import TopologyByExample.Theorems.AlphaBranch.Borel
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Uniform selection for measurable memberships

Test all families with measurable membership sets for a given σ-algebra
on the parameter space. Even the weakest α-property forces eventual
bounds on all measurable maps to Baire space. Conversely those bounds
give the strongest α-property for all the families. In a Gδ space
it suffices to test open memberships for the Borel σ-algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Orthogonal

open SelectionPrinciples CardinalCharacteristics
open scoped MeasureTheory

variable {X : Type*}

section Measurable

variable [MeasurableSpace X]

private theorem measurable_max {A : X → Set ℕ}
    (ha : ∀ m, MeasurableSet {x | m ∈ A x}) {s : ℕ → Set ℕ}
    (hs : ∀ n, Avoids (range A) (s n)) :
    Measurable fun x n ↦ sSup (insert 0 (s n ∩ A x)) := by
  refine Measurable.of_eval fun n ↦ measurable_of_Ioi fun m ↦ ?_
  have he : (fun x ↦ sSup (insert 0 (s n ∩ A x))) ⁻¹' Ioi m =
      ⋃ k ∈ s n ∩ Ioi m, {x | k ∈ A x} := by
    ext x
    have hb := ((hs n _ (mem_range_self x)).insert 0).bddAbove
    change m < sSup (insert 0 (s n ∩ A x)) ↔ _
    rw [lt_csSup_iff hb (insert_nonempty _ _)]
    constructor
    · rintro ⟨k, hk, hm⟩
      rcases hk with rfl | hk
      · omega
      exact mem_iUnion₂.mpr ⟨k, ⟨hk.1, hm⟩, hk.2⟩
    intro hx
    obtain ⟨k, hk, hm⟩ := mem_iUnion₂.mp hx
    exact ⟨k, .inr ⟨hk.1, hm⟩, hk.2⟩
  rw [he]
  exact MeasurableSet.biUnion (to_countable _) fun k _ ↦ ha k

/-- A measurable bound on the last hits gives an almost union. -/
theorem one_of_measurable_bounds
    (h : ∀ f : X → ℕ → ℕ, Measurable f → IsEventuallyBounded (range f)) :
    OnFamilies .one (fun U : Set X ↦ MeasurableSet U) := by
  intro A ha
  apply space_iff_zero.mpr
  intro s hs _
  have hf (n) : Avoids (range A) (s n) := (converges_iff _ _).mp (hs n).2.2
  obtain ⟨b, hb⟩ := h _ (measurable_max ha hf)
  let B := ⋃ n, s n \ Iic (b n)
  have hfin (n) : (s n \ B).Finite :=
    (finite_Iic (b n)).subset fun _ h' ↦ by_contra fun hn ↦
      h'.2 (mem_iUnion.mpr ⟨n, h'.1, hn⟩)
  refine ⟨B, iUnion_mono fun _ ↦ sdiff_subset, to_countable _,
    fun h' ↦ (hs 0).2.1 (.of_sdiff (hfin 0) h'), (converges_iff _ _).mpr ?_, hfin⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hb _ (mem_range_self x))
  refine ((finite_Iio N).biUnion fun n _ ↦ hf n _ (mem_range_self x)).subset fun p hp ↦ ?_
  obtain ⟨n, hn, h'⟩ := mem_iUnion.mp hp.1
  have hr := ((hf n _ (mem_range_self x)).insert 0).bddAbove
  exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun hi ↦
    h' ((le_csSup hr (.inr ⟨hn, hp.2⟩)).trans (hN n hi)), hn, hp.2⟩

/-- The α₄ test for all measurable membership sets recovers every
measurable bound. -/
theorem bounds_of_four_measurable
    (h : OnFamilies .four (fun U : Set X ↦ MeasurableSet U)) :
    ∀ f : X → ℕ → ℕ, Measurable f → IsEventuallyBounded (range f) := by
  intro f hf
  obtain ⟨g, hg⟩ := h.diagonal
    (fun _ hu _ ↦ MeasurableSet.biUnion (to_countable _) fun i _ ↦ hu i)
    (fun i k ↦ {x | k < f x i})
    (fun i k ↦ (measurable_pi_iff.mp hf i) measurableSet_Ioi)
    (fun x i ↦ (eventually_ge_atTop (f x i)).mono fun _ hk ↦ hk.not_gt)
  refine ⟨g, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact (hg x).mono fun _ hi ↦ le_of_not_gt hi

/-- Uniform measurable α₁ is equivalent to eventual boundedness of
every measurable map to Baire space. -/
theorem one_measurable_iff :
    OnFamilies .one (fun U : Set X ↦ MeasurableSet U) ↔
      ∀ f : X → ℕ → ℕ, Measurable f → IsEventuallyBounded (range f) := by
  refine ⟨fun h ↦ bounds_of_four_measurable fun A ha ↦ ?_, one_of_measurable_bounds⟩
  let := topology (range A)
  exact three_four (two_three (one_two (h A ha)))

/-- The uniform measurable tests coincide throughout the hierarchy. -/
theorem four_iff_one_measurable :
    OnFamilies .four (fun U : Set X ↦ MeasurableSet U) ↔
      OnFamilies .one (fun U : Set X ↦ MeasurableSet U) := by
  refine ⟨fun h ↦ one_of_measurable_bounds (bounds_of_four_measurable h), fun h A ha ↦ ?_⟩
  let := topology (range A)
  exact three_four (two_three (one_two (h A ha)))

end Measurable

variable [TopologicalSpace X]

/-- Borel membership sets test the Borel Hurewicz property. -/
theorem one_borel_iff :
    OnFamilies .one (fun U : Set X ↦ MeasurableSet[borel X] U) ↔
      ∀ f : X → ℕ → ℕ, Measurable[borel X, borel _] f → IsEventuallyBounded (range f) := by
  let : MeasurableSpace X := borel X
  rw [← BorelSpace.measurable_eq (α := ℕ → ℕ)]
  exact one_measurable_iff

/-- On a Gδ space testing α₄ with open memberships suffices even for
α₁ with all Borel memberships. -/
theorem four_open_iff_one_borel [GDeltaSpace X] :
    OnFamilies .four (fun U : Set X ↦ IsOpen U) ↔
      OnFamilies .one (fun U : Set X ↦ MeasurableSet[borel X] U) := by
  constructor
  · intro h
    refine one_borel_iff.mpr (Branch.bounded_borel_iff.mpr fun f hf ↦ ?_)
    obtain ⟨g, hg⟩ := h.diagonal
      (fun _ hu _ ↦ isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hu i)
      (fun i k ↦ {x | k < f x i})
      (fun i k ↦ (hf i).isOpen_preimage k)
      (fun x i ↦ (eventually_ge_atTop (f x i)).mono fun _ hk ↦ hk.not_gt)
    refine ⟨g, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact (hg x).mono fun _ hi ↦ le_of_not_gt hi
  intro h A ha
  let : MeasurableSpace X := borel X
  have : BorelSpace X := ⟨rfl⟩
  exact four_iff_one_measurable.mpr h A fun m ↦ (ha m).measurableSet

end TopologyByExample.Alpha.Orthogonal
