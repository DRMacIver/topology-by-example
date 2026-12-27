/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionTopology

/-!
# Connectedness of the intervals

The usual infimum argument uses a left approach to the first
possible point in the second open set, and a full right interval
if it is still in the first.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

namespace Line

variable {I : Rule}

private theorem overlap {S U V : Set (Line I)} {x y : Line I} (hxy : x.val ≤ y.val)
    (hS : val ⁻¹' Icc x.val y.val ⊆ S) (hu : IsOpen U) (hv : IsOpen V)
    (h : S ⊆ U ∪ V) (hx : x ∈ U) (hy : y ∈ V) : (S ∩ (U ∩ V)).Nonempty := by
  let T := {t ∈ Icc x.val y.val | (⟨t⟩ : Line I) ∈ V}
  have hyt : y.val ∈ T := ⟨right_mem_Icc.mpr hxy, hy⟩
  have ht : T.Nonempty := ⟨_, hyt⟩
  have hb : BddBelow T := ⟨x.val, fun _ ha ↦ ha.1.1⟩
  let z : Line I := ⟨sInf T⟩
  have hl : x.val ≤ z.val := le_csInf ht (fun _ ha ↦ ha.1.1)
  have hr : z.val ≤ y.val := csInf_le hb hyt
  have hz : z ∈ S := hS ⟨hl, hr⟩
  rcases h hz with hz' | hz'
  · obtain ⟨b, hb', hs⟩ := right (hu.mem_nhds hz')
    have hm : ∃ a ∈ T, a < b := by
      by_contra! hn
      exact hb'.not_ge (le_csInf ht hn)
    obtain ⟨a, ha, ha'⟩ := hm
    exact ⟨⟨a⟩, hS ha.1, hs ⟨csInf_le hb ha, ha'⟩, ha.2⟩
  · rcases hl.eq_or_lt with he | he
    · exact ⟨z, hz, Line.ext he ▸ hx, hz'⟩
    obtain ⟨w, hw, ha, hb'⟩ := left (hv.mem_nhds hz') he
    have hm : w.val ∈ T := ⟨⟨ha.le, hb'.le.trans hr⟩, hw⟩
    exact (hb'.not_ge (csInf_le hb hm)).elim

/-- Every convex interval of the ordinary line remains preconnected. -/
theorem interval {S : Set ℝ} (hs : OrdConnected S) :
    IsPreconnected (val ⁻¹' S : Set (Line I)) := by
  intro U V hu hv h hx hy
  obtain ⟨x, hx, hx'⟩ := hx
  obtain ⟨y, hy, hy'⟩ := hy
  rcases le_total x.val y.val with hxy | hxy
  · exact overlap hxy (preimage_mono (hs.out hx hy)) hu hv h hx' hy'
  rw [inter_comm U V]
  exact overlap hxy (preimage_mono (hs.out hy hx)) hv hu (by rwa [union_comm]) hy' hx'

instance : ConnectedSpace (Line I) where
  isPreconnected_univ := interval (I := I) ordConnected_univ
  toNonempty := inferInstance

end Line

end TopologyByExample.LeftDeletion
