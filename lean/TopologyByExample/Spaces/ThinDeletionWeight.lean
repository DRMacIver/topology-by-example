/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionGenerators

/-!
# Weight upper bounds from cofinal deletions

Use a base of old opens minus members of a generating family of
deletions, with a single point put back.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal Cardinals IdealRefinement

variable {X : Type} [TopologicalSpace X] [SecondCountableTopology X] {κ : Cardinal.{0}}

theorem weight_upper (h : #X ≤ 𝔠) (hc : Controlled X κ) :
    weight (Space X κ) ≤ 𝔠 := by
  obtain ⟨C, hC, hm, hs⟩ := hc
  obtain ⟨B, hb, hn, hr⟩ := exists_countable_basis X
  let d (z : B × C × X) : Set (Space X κ) :=
    toBase ⁻¹' (z.1.val \ (z.2.1.val \ {z.2.2}))
  refine (weight_le_iff aleph0_le_continuum).mpr ⟨range d, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨z, rfl⟩
      exact isOpen_diff (hr.isOpen z.1.property)
        (mem_mono (hm _ z.2.1.property) sdiff_subset)
    · intro x U hx hU
      obtain ⟨V, hv, hxv, E, he, hxe, ht⟩ :=
        IdealRefinement.mem_nhds_iff.mp (hU.mem_nhds hx)
      obtain ⟨F, hf, hfe⟩ := hs E he
      obtain ⟨W, hw, hxw, hwv⟩ := hr.exists_subset_of_mem_open hxv hv
      let z : B × C × X := (⟨W, hw⟩, ⟨F, hf⟩, toBase x)
      refine ⟨_, mem_range_self z, ⟨hxw, fun h ↦ h.2 rfl⟩, fun y hy ↦
        ht ⟨hwv hy.1, fun hyE ↦ hy.2 ⟨hfe hyE, ?_⟩⟩⟩
      exact fun hyx ↦ hxe ((show toBase y = toBase x from hyx) ▸ hyE)
  · refine mk_range_le.trans ?_
    rw [mk_prod, mk_prod, lift_id, lift_id, lift_id, lift_id]
    exact Cardinal.mul_le_of_le aleph0_le_continuum
      ((le_aleph0_iff_set_countable.mpr hb).trans aleph0_le_continuum)
      (Cardinal.mul_le_of_le aleph0_le_continuum hC h)

end TopologyByExample.ThinDeletion
