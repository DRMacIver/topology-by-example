/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.LocalCountability

/-!
# The weight of locally countable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

/-- The open subsets of one countable neighbourhood per point form
a basis. No separation assumption is needed. -/
theorem weight_of_locallyCountable {X : Type*} [TopologicalSpace X]
    [h : LocallyCountableSpace X] (hc : #X ≤ 𝔠) : WeightAtMostContinuum X := by
  choose N hn he using h.out
  let B := ⋃ x, 𝒫 (N x)
  refine ⟨{b ∈ B | IsOpen b},isTopologicalBasis_of_isOpen_of_nhds
    (fun _ h ↦ h.2) ?_,(mk_le_mk_of_subset (sep_subset B _)).trans ?_⟩
  · intro x U hx hu
    exact ⟨U ∩ interior (N x),⟨mem_iUnion.mpr ⟨x,inter_subset_right.trans interior_subset⟩,
      hu.inter isOpen_interior⟩,⟨hx,mem_interior_iff_mem_nhds.mpr (hn x)⟩,inter_subset_left⟩
  refine (mk_iUnion_le _).trans ((mul_le_mul' hc (ciSup_le' fun x ↦ ?_)).trans_eq
    (mul_eq_self aleph0_le_continuum))
  rw [mk_powerset]
  exact power_le_power_left two_ne_zero (mk_le_aleph0_iff.mpr (he x))

end TopologyByExample.SpreadClosure
