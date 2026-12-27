/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductCollins
public import TopologyByExample.Theorems.Refinements
public import Mathlib.SetTheory.Cardinal.Order

/-!
# Point-countable refinements from Collins–Roscoe families

Assign each point to the first member of a well-ordered cover
containing it. A set witnessing that assignment identifies the
index uniquely, even when the witnessing set is not open.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {Y : Type} [TopologicalSpace Y]

/-- Each subspace retains the property by taking traces. -/
theorem CollinsRoscoe.subspace (h : CollinsRoscoe Y) (S : Set Y) : CollinsRoscoe S := by
  obtain ⟨G, hg, hr⟩ := h
  refine ⟨fun x ↦ (Subtype.val ⁻¹' ·) '' G x.val, fun x ↦ (hg _).image _, ?_⟩
  rintro x U ⟨V, hv, rfl⟩ hx
  obtain ⟨W, hw, hxw, he, hm⟩ := hr _ _ hv hx
  refine ⟨_, hw.preimage continuous_subtypeVal, hxw, preimage_mono he, ?_⟩
  intro y hy
  obtain ⟨P, hp, hx', ht⟩ := hm y.val hy
  exact ⟨_, mem_image_of_mem _ hp, hx', preimage_mono ht⟩

/-- Every Collins–Roscoe space is meta-Lindelöf. -/
theorem CollinsRoscoe.metaLindelof (h : CollinsRoscoe Y) : MetaLindelofSpace Y := by
  classical
  obtain ⟨G, hg, hr⟩ := h
  constructor
  intro U ho hc
  let wf : WellFounded (@WellOrderingRel (Set Y)) := WellOrderingRel.isWellOrder.wf
  let C (x : Y) := {u ∈ U | x ∈ u}
  have hn (x : Y) : (C x).Nonempty := mem_sUnion.mp (hc.symm ▸ mem_univ x)
  let u (x : Y) := wf.min (C x) (hn x)
  have hu (x : Y) : u x ∈ U ∧ x ∈ u x := wf.min_mem (C x) (hn x)
  choose V hv hx he ht using fun x ↦ hr x _ (ho _ (hu x).1) (hu x).2
  let W (t : Set Y) := ⋃ x : {x // u x = t}, V x.val
  have hm : OpenRefinement U (range (W ∘ u)) := by
    refine ⟨forall_mem_range.mpr fun _ ↦ isOpen_iUnion fun _ ↦ hv _,
      eq_univ_of_forall fun x ↦ mem_sUnion.mpr
        ⟨_, mem_range_self x, mem_iUnion.mpr ⟨⟨x, rfl⟩, hx x⟩⟩, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact ⟨_, (hu x).1, iUnion_subset fun i ↦ (he i.val).trans_eq i.property⟩
  refine ⟨fun _ ↦ range (W ∘ u), fun _ ↦ hm, fun y ↦ ?_⟩
  let R (P : Set Y) := {w | ∃ x ∈ P, P ⊆ u x ∧ w = W (u x)}
  have hr' (P : Set Y) : (R P).Subsingleton := by
    rintro _ ⟨x, hpx, hs, rfl⟩ _ ⟨z, hpz, hs', rfl⟩
    apply congrArg W
    rcases trichotomous_of WellOrderingRel (u x) (u z) with h|h|h
    · exact (wf.not_lt_min (C z) (show u x ∈ C z from ⟨(hu x).1, hs hpz⟩) h).elim
    · exact h
    · exact (wf.not_lt_min (C x) (show u z ∈ C x from ⟨(hu z).1, hs' hpx⟩) h).elim
  refine ((hg y).biUnion (fun P _ ↦ (hr' P).countable)).mono ?_
  rintro _ ⟨⟨t, rfl⟩, hy⟩
  obtain ⟨⟨x, hxw⟩, hy'⟩ := mem_iUnion.mp hy
  obtain ⟨P, hp, hx', hs⟩ := ht x y hy'
  exact mem_iUnion₂.mpr ⟨P, hp, x, hx', hs, congrArg W hxw.symm⟩

end TopologyByExample.WeakProduct
