/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeasureInterval.Strategy
public import TopologyByExample.Theorems.MeasureInterval.Diagonal
public import TopologyByExample.Theorems.BooleanSierpinski.Closure
public import TopologyByExample.Theorems.BooleanSierpinski.Category
public import Mathlib.Tactic.TFAE

/-!
# Borel sets of a measure refinement

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.MeasureInterval

open BooleanSierpinski

variable {S : Set ℝ} {A B : Set (Space S)}

/-- Each open set has closure given by a single Borel test. -/
theorem closure_open (hf : volume S ≠ ∞) (ho : IsOpen A) :
    ∃ V : Set ℝ, MeasurableSet V ∧ closure A = (model S).trace V := by
  choose V hv hx hs using fun x : A ↦ (model S).isOpen_iff.mp ho x.val x.property
  have he : (⋃ x : A, (model S).trace (V x)) = A :=
    Subset.antisymm (iUnion_subset hs) fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx _⟩
  obtain ⟨D, hd, heq⟩ := closure_union hf V hv
  rw [he] at heq
  exact ⟨_, MeasurableSet.biUnion hd (fun x _ ↦ (measurable_hull S).inter (hv x)), heq⟩

/-- Two sets equal off a meagre set project to sets equal almost everywhere. -/
theorem project_ae_eq (hf : volume S ≠ ∞) (h : A =ᵇ B) :
    project '' A =ᵐ[volume] project '' B := by
  rw [eventuallyEqSet_iff] at h
  rw [ae_eq_set, ← image_sdiff project_injective, ← image_sdiff project_injective,
    ← meagre_iff hf, ← meagre_iff hf]
  constructor
  · unfold IsMeagre
    filter_upwards [h] with _ hh hm
    exact hm.2 (hh.mp hm.1)
  · unfold IsMeagre
    filter_upwards [h] with _ hh hm
    exact hm.2 (hh.mpr hm.1)

/-- On a measurable underlying set, every subset with the Baire
property projects to a Lebesgue measurable set. -/
theorem measurable_image (hf : volume S ≠ ∞) (hm : NullMeasurableSet S volume)
    (h : BaireMeasurableSet A) : NullMeasurableSet (project '' A) volume := by
  obtain ⟨U, ho, he⟩ := h.residualEq_isOpen
  obtain ⟨V, hv, heq⟩ := closure_open hf ho
  have ha := project_ae_eq hf ((closure_residualEq ho.isLocallyClosed).trans he.symm)
  rw [heq] at ha
  have aux {W : Set ℝ} (hw : MeasurableSet W) :
      NullMeasurableSet {x | W ∈ point x} volume :=
    hw.nullMeasurableSet.congr (ae_accept hw).symm
  have hr : project '' (model S).trace V =
      (S ∩ {x | hull S ∈ point x}) ∩ {x | V ∈ point x} := by
    ext x
    exact ⟨fun ⟨y, hy, he'⟩ ↦ he' ▸ ⟨⟨mem_base y, mem_hull y⟩, hy⟩,
      fun hh ↦ ⟨⟨⟨x, hh.1⟩⟩, hh.2, rfl⟩⟩
  exact (by rw [hr]; exact (hm.inter (aux (measurable_hull _))).inter (aux hv) :
    NullMeasurableSet (project '' (model S).trace V) volume).congr ha

/-- A set with the property of Baire is the union of an open set
and a closed discrete set. -/
theorem open_closed (hf : volume S ≠ ∞) (h : BaireMeasurableSet A) :
    ∃ U F, IsOpen U ∧ IsClosed F ∧ IsDiscrete F ∧ A = U ∪ F := by
  obtain ⟨V, ho, he⟩ := h.residualEq_isOpen
  have hV := project_ae_eq hf he
  rw [ae_eq_set, ← image_sdiff project_injective, ← image_sdiff project_injective] at hV
  have hd := closed_discrete_of_null (.id (X := Space S)) (D := A \ V) hV.1
  exact ⟨V \ (V \ A), A \ V, ho.sdiff (isClosed_of_null hV.2), hd.1, hd.2, by grind⟩

/-- The property of Baire agrees with Borel measurability even if
the underlying subset of the line was not measurable. -/
theorem baire_iff_borel (hf : volume S ≠ ∞) :
    BaireMeasurableSet A ↔ @MeasurableSet _ (borel (Space S)) A := by
  let := borel (Space S)
  have : BorelSpace (Space S) := ⟨rfl⟩
  refine ⟨fun h ↦ ?_, fun h ↦ MeasurableSet.baireMeasurableSet h⟩
  obtain ⟨U, F, hu, hf, _, rfl⟩ := open_closed hf h
  exact hu.measurableSet.union hf.measurableSet

/-- The real projection witnesses the Gδ diagonal of every measure refinement. -/
theorem diagonal_gdelta (S : Set ℝ) : IsGδ (diagonal (Space S)) := by
  have h : diagonal (Space S) = (Prod.map project project) ⁻¹' diagonal ℝ := by
    ext p
    exact project_injective.eq_iff.symm
  rw [h]
  exact isClosed_diagonal.isGδ.preimage (continuous_project.prodMap continuous_project)

/-- On a Lebesgue measurable set of finite measure, Borel subsets
are exactly the strongly Choquet subspaces. Their real projections
are exactly the Lebesgue measurable subsets of the range. -/
theorem measurable_subspaces (hf : volume S ≠ ∞) (hm : NullMeasurableSet S volume)
    (A : Set (Space S)) : List.TFAE [BaireMeasurableSet A,
      @MeasurableSet _ (borel (Space S)) A, NullMeasurableSet (project '' A) volume,
      StronglyChoquetSpace A] := by
  tfae_have 1 ↔ 2 := baire_iff_borel hf
  tfae_have 1 → 3 := measurable_image hf hm
  tfae_have 3 → 4 := by
    intro ha
    apply stronglyChoquet_of_measurable (IsEmbedding.subtypeVal (p := (· ∈ A)))
    rwa [range_comp, Subtype.range_val]
  tfae_have 4 → 1 := by
    intro h
    have := property_of_baire (IsInducing.subtypeVal (t := A)) (diagonal_gdelta S)
    rwa [Subtype.range_val] at this
  tfae_finish

end TopologyByExample.MeasureInterval
