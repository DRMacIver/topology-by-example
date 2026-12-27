/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.ParacompactRealcompactness
import all TopologyByExample.Theorems.MetricRealcompactness

/-!
# Hereditary realcompactness from countable pseudocharacter

A continuous map into a countable power of the reals distinguishes
the limit of a real-convergent ultrafilter from all other points.
Reciprocal distance prevents the image limit from escaping the range.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

variable {X : Type*} [TopologicalSpace X]

theorem singleton_fibre [CompletelyRegularSpace X] {x : X} (hx : IsGδ ({x} : Set X)) :
    ∃ f : X → ℕ → ℝ, Continuous f ∧ ∀ y, f y = f x → y = x := by
  obtain ⟨U, hu, he⟩ := hx.eq_iInter_nat
  have hm (i : ℕ) : x ∈ U i := mem_iInter.mp (he ▸ mem_singleton x) i
  choose g hg hz ht using fun i ↦
    CompletelyRegularSpace.completely_regular_isOpen x (U i) (hu i) (hm i)
  refine ⟨fun y i ↦ g i y, continuous_pi fun i ↦ continuous_subtypeVal.comp (hg i),
    fun y hy ↦ ?_⟩
  apply mem_singleton_iff.mp
  rw [he]
  apply mem_iInter.mpr
  intro i
  by_contra hn
  have h : g i y = g i x := Subtype.ext (congrFun hy i)
  exact one_ne_zero ((ht i hn).symm.trans (h.trans (hz i)))

/-- Every subspace of a realcompact space with Gδ points is realcompact. -/
theorem hereditary_realcompact [RealcompactSpace X] (h : ∀ x : X, IsGδ ({x} : Set X)) :
    HereditarilyRealcompactSpace X := by
  constructor
  intro Z
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  obtain ⟨x, hx⟩ := hF.exists_tendsto_of_realcompactSpace continuous_subtypeVal
  obtain ⟨f, hf, hi⟩ := singleton_fibre (h x)
  obtain ⟨z, hz⟩ := hF.mem_range_of_tendsto (hf.comp continuous_subtypeVal)
    ((hf.tendsto _).comp hx)
  have he : z.val = x := hi _ hz
  subst x
  exact ⟨z, IsInducing.subtypeVal.tendsto_nhds_iff.mpr hx⟩

end TopologyByExample.MartinPower
