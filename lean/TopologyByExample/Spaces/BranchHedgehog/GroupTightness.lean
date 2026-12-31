/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Involutions
public import TopologyByExample.Spaces.BranchHedgehog.MapTightness

/-!
# Tightness continuum in the compact-open homeomorphism group

The identity belongs to the closure of a family of involutions.
Any subfamily retaining it in the closure must pass one compact
test for each binary parameter. Each involution in the family
can pass only finitely many of them.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open Cardinal Cardinals

namespace Binary

/-- The compact-open topology on the homeomorphism group. -/
local instance groupTightnessTopology : TopologicalSpace (Space ≃ₜ Space) :=
  compactOpenHomeoTopology Space

theorem large_witness {B : Set (Space ≃ₜ Space)} (hb : B ⊆ exchanges)
    (hc : Homeomorph.refl Space ∈ closure B) :
    𝔠 ≤ #B := by
  let F (f : B) := {r : Code | MapsTo f.val (markedTest r) window}
  have hfull : ⋃ f, F f = Set.univ := by
    apply eq_univ_of_forall
    intro r
    have ht : Continuous (fun f : Space ≃ₜ Space ↦ f.toContinuousMap) := continuous_induced_dom
    have he := (ht.tendsto (Homeomorph.refl Space)).eventually
      (ContinuousMap.eventually_mapsTo (compact_marked r) open_window
        (fun _ hx ↦ marked_in_window r hx))
    obtain ⟨f, hf, hm⟩ := mem_closure_iff_nhds.mp hc _ he
    exact mem_iUnion.mpr ⟨⟨f, hm⟩, hf⟩
  have hsize : (⨆ f, #(F f)) ≤ ℵ₀ :=
    ciSup_le' fun f ↦ le_aleph0_iff_set_countable.mpr (hb f.property).2.countable
  have hcard : #Code = 𝔠 := by
    rw [show #Code = _ from mk_arrow ℕ Bool, lift_id, lift_id, mk_bool, mk_nat]
    rfl
  by_contra! hlt
  have h := (mk_iUnion_le F).trans_lt
    (mul_lt_of_lt aleph0_le_continuum hlt (hsize.trans_lt aleph0_lt_continuum))
  rw [hfull, mk_univ, hcard] at h
  exact h.false

theorem group_tightness : tightness (Space ≃ₜ Space) = 𝔠 := by
  apply le_antisymm
  · rw [tightness_le_iff aleph0_le_continuum]
    intro A f hf
    have hi : Injective (fun e : Space ≃ₜ Space ↦ e.toContinuousMap) :=
      fun _ _ h ↦ Homeomorph.ext fun x ↦ ContinuousMap.congr_fun h x
    exact ⟨A, Subset.rfl, (mk_set_le A).trans
      ((mk_le_of_injective hi).trans (map_bound size_le)), hf⟩
  obtain ⟨B, hb, hs, hc⟩ :=
    (tightness_le_iff (aleph0_le_tightness _)).mp le_rfl _ _ closure_exchanges
  exact (large_witness hb hc).trans hs

end Binary

end TopologyByExample.BranchHedgehog
