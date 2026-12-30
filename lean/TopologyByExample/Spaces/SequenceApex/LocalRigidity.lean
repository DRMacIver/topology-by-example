/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequenceApex.LocalMaps
public import TopologyByExample.Spaces.SequenceApex.Properties

/-!
# Local rigidity for continuous maps with bounded fibres

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

open Cardinal hiding univ

variable {U : Set Space} {f : Space → Space}

/-- A continuous map moving even one point of an open set cannot
have all its fibres there bounded by a single cardinal below the continuum. -/
theorem local_rigidity (ho : IsOpen U) (hc : ContinuousOn f U)
    {κ : Cardinal} (hk : κ < 𝔠) (hf : ∀ y, #({x ∈ U | f x = y} : Set Space) ≤ κ) :
    EqOn f id U := by
  intro x hx
  by_contra hn
  have hu : {z ∈ U | f z ≠ z} ∈ 𝓝 x := inter_mem (ho.mem_nhds hx)
    (((hc.continuousAt (ho.mem_nhds hx)).ne_iff_eventually_ne continuousAt_id).mp hn)
  obtain ⟨A, ha, hcl, hs⟩ := exists_mem_nhds_isClosed_subset hu
  let V := interior A
  have hV : V ⊆ U := fun _ h ↦ (hs (interior_subset h)).1
  have hm : #(f '' V) < 𝔠 := by
    have hl := small_on hcl fun y hy ↦ hc.continuousAt (ho.mem_nhds (hs hy).1)
    exact (mk_le_mk_of_subset (image_mono (show V ⊆ {z ∈ interior A | f z ≠ z} from
      fun _ h ↦ ⟨h, (hs (interior_subset h)).2⟩))).trans_lt hl
  obtain ⟨D, hd, _, _, hd'⟩ := inside isOpen_interior ⟨x, mem_interior_iff_mem_nhds.mpr ha⟩
  let g : V → f '' V := fun z ↦ ⟨f z, mem_image_of_mem _ z.property⟩
  have hbound (y : f '' V) : #(g ⁻¹' {y}) ≤ κ := by
    let u : (g ⁻¹' {y}) → {x ∈ U | f x = y.val} := fun z ↦
      ⟨z.val.val, hV z.val.property, congrArg Subtype.val (show g z.val = y from z.property)⟩
    have hi : Injective u := by
      intro z w he
      have hh := congrArg Subtype.val he
      exact Subtype.ext (Subtype.ext hh)
    exact (mk_le_of_injective hi).trans (hf _)
  exact (mul_lt_of_lt aleph0_le_continuum hm hk).not_ge
    ((hd'.trans (mk_le_mk_of_subset hd)).trans (mk_le_mk_mul_of_mk_preimage_le g hbound))

/-- In particular every continuous injection from an open subspace is
the inclusion, expressed using a function defined arbitrarily off that subspace. -/
theorem injection_on (ho : IsOpen U) (hc : ContinuousOn f U) (hi : InjOn f U) :
    EqOn f id U := by
  refine local_rigidity ho hc aleph0_lt_continuum fun y ↦ ?_
  have hs : ({x ∈ U | f x = y} : Set Space).Subsingleton := fun _ hx _ hy ↦
    hi hx.1 hy.1 (hx.2.trans hy.2.symm)
  exact hs.countable.le_aleph0

end TopologyByExample.SequenceApex
