/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Generators
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Algebra.Monoid

/-!
# The subgroup of infinite-subspace indicators is Borel

The subgroup is a countable union of continuous images of Polish spaces.
Its relative complement in the coset ring is a countable union of its
translates, one for each nonzero finite correction. Analytic separation
therefore gives Borel measurability.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open MeasureTheory

theorem total_continuous (n : ℕ) : Continuous (total n) :=
  continuous_finsetSum _ fun i _ ↦ continuous_subtypeVal.comp (continuous_apply i)

theorem subgroup_analytic : AnalyticSet (subgroup : Set Bits) := by
  have := generators_polish
  rw [subgroup_eq_iUnion]
  refine AnalyticSet.iUnion fun n ↦ ?_
  have : PolishSpace (Fin n → generators) := by constructor
  exact analyticSet_range_of_polishSpace (total_continuous n)

theorem ring_sdiff_subgroup :
    (ring : Set Bits) \ subgroup =
      ⋃ u : ↥(corrections \ {0}), (fun g : Bits ↦ g + u.val) '' (subgroup : Set Bits) := by
  ext f
  constructor
  · rintro ⟨hr, hn⟩
    obtain ⟨g, hg, u, hu, rfl⟩ := ring_decomposition.mp hr
    have hne : u ≠ 0 := fun h ↦ hn (by rw [h, add_zero]; exact hg)
    exact mem_iUnion.mpr ⟨⟨u, hu, hne⟩, g, hg, rfl⟩
  · intro h
    obtain ⟨u, g, hg, rfl⟩ := mem_iUnion.mp h
    refine ⟨ring_decomposition.mpr ⟨g, hg, u.val, u.property.1, rfl⟩, fun h' ↦ ?_⟩
    exact u.property.2 (correction_unique hg h' u.property.1 zero_correction (add_zero _).symm)

theorem ring_sdiff_analytic : AnalyticSet ((ring : Set Bits) \ subgroup) := by
  have : Countable ↥(corrections \ {0}) := (corrections_countable.mono sdiff_subset).to_subtype
  rw [ring_sdiff_subgroup]
  exact AnalyticSet.iUnion fun _ ↦ subgroup_analytic.image_of_continuous
    (continuous_id.add continuous_const)

theorem subgroup_coanalytic : AnalyticSet ((subgroup : Set Bits)ᶜ) := by
  have := bits_polish
  let := borel Bits
  have : BorelSpace Bits := ⟨rfl⟩
  have he : (subgroup : Set Bits)ᶜ = (ring : Set Bits)ᶜ ∪ ((ring : Set Bits) \ subgroup) := by
    ext f
    constructor
    · intro h
      by_cases hr : f ∈ ring
      · exact .inr ⟨hr, h⟩
      · exact .inl hr
    · exact fun h hf ↦ h.elim (fun hr ↦ hr (subgroup_le_ring hf)) (fun h' ↦ h'.2 hf)
  have hr : MeasurableSet (ring : Set Bits) := by
    rw [ring_eq_iUnion]
    exact MeasurableSet.iUnion fun n ↦ (pieces_compact n).measurableSet
  rw [he, Set.union_eq_iUnion]
  apply AnalyticSet.iUnion
  rintro (_ | _)
  · exact ring_sdiff_analytic
  · exact hr.compl.analyticSet

/-- The uncountable subgroup with no nonzero finite supports and no
splitting of all its supports is already Borel in the product topology. -/
theorem subgroup_borel : MeasurableSet[borel Bits] (subgroup : Set Bits) := by
  let := borel Bits
  have : BorelSpace Bits := ⟨rfl⟩
  exact subgroup_analytic.measurableSet_of_compl subgroup_coanalytic

end TopologyByExample.ConnectedCuts.Boolean
