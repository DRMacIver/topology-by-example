/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.RadialMore
import Mathlib.Tactic.TypeStar

/-!
# Weight of well-based spaces

When the neighbourhoods in a local base form a chain, it suffices to
choose one member omitting each point that can be omitted, together with
a least member if one exists.

This file was written by Codex (OpenAI's GPT-6) working under the direction of
Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.RadialMore

variable {X : Type*} [TopologicalSpace X] [WellBased X]

private theorem local_base (x : X) :
    ∃ B : X → Set X, (∀ y, B y ∈ 𝓝 x) ∧ ∀ U ∈ 𝓝 x, ∃ y, B y ⊆ U := by
  obtain ⟨I, hI, _, _, V, hv⟩ := WellBased.out x
  by_cases h : ∃ i, ∀ j, V i ⊆ V j
  · obtain ⟨i, hi⟩ := h
    refine ⟨fun _ ↦ V i, fun _ ↦ hv.mem i, fun U hu ↦ ?_⟩
    obtain ⟨j, hj⟩ := hv.mem_iff.mp hu
    exact ⟨x, (hi j).trans hj⟩
  have avoid (y : X) : ∃ j, (∃ i, y ∉ V i) → y ∉ V j := by
    by_cases hy : ∃ i, y ∉ V i
    · exact ⟨hy.choose, fun _ ↦ hy.choose_spec⟩
    · exact ⟨Classical.choice hI, fun he ↦ (hy he).elim⟩
  choose j hj using avoid
  refine ⟨fun y ↦ V (j y), fun _ ↦ hv.mem _, fun U hu ↦ ?_⟩
  obtain ⟨i, hi⟩ := hv.mem_iff.mp hu
  obtain ⟨k, hk⟩ := not_forall.mp (not_exists.mp h i)
  obtain ⟨y, hy, hyk⟩ := not_subset.mp hk
  have hle : i ≤ j y := le_of_not_ge fun hji ↦ hj y ⟨k, hyk⟩ (hv.antitone hji hy)
  exact ⟨y, (hv.antitone hle).trans hi⟩

/-- A well-based space of size at most the continuum has weight at most the continuum. -/
theorem WellBased.weight (hc : #X ≤ 𝔠) : WeightAtMostContinuum X := by
  choose B hb href using local_base (X := X)
  let W (p : X × X) := interior (B p.1 p.2)
  refine ⟨range W, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact isOpen_interior
  · intro x U hx hu
    obtain ⟨y, hy⟩ := href x U (hu.mem_nhds hx)
    exact ⟨W (x, y), mem_range_self _, mem_interior_iff_mem_nhds.mpr (hb x y),
      interior_subset.trans hy⟩
  · rw [mk_prod, lift_id]
    exact (mul_le_mul' hc hc).trans_eq (mul_eq_self aleph0_le_continuum)

end TopologyByExample.RadialMore
