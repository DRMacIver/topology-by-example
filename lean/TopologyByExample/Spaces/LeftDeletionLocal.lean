/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionOrder
public import TopologyByExample.Theorems.CutPoints
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Cut points and obstructions to local homogeneity

The missing terms of a convergent sequence forbid both a connected
shrinkage and a transitive family of supported homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

namespace Line

variable {I : Rule}

theorem cut (I : Rule) : CutPointSpace (Line I) where
  cut x := by
    intro h
    obtain ⟨a, ha⟩ := exists_lt x.val
    obtain ⟨b, hb⟩ := exists_gt x.val
    have hy : (⟨a⟩ : Line I) ∉ ({x} : Set (Line I)) :=
      fun he ↦ ha.ne (congrArg val (mem_singleton_iff.mp he))
    have hz : (⟨b⟩ : Line I) ∉ ({x} : Set (Line I)) :=
      fun he ↦ hb.ne' (congrArg val (mem_singleton_iff.mp he))
    obtain ⟨y, hy', he⟩ := h.intermediate_value (a := ⟨a⟩) (b := ⟨b⟩) hy hz
      continuous_val.continuousOn (show x.val ∈ Icc a b from ⟨ha.le, hb.le⟩)
    exact hy' (mem_singleton_iff.mpr (Line.ext he))

/-- An open neighbourhood with a missing point between its centre
and every point to the left. -/
theorem barrier (x : Line I) :
    ∃ W : Set (Line I), IsOpen W ∧ x ∈ W ∧
      ∀ y : Line I, y.val < x.val → ∃ z ∉ W, z.val ∈ Ioo y.val x.val := by
  obtain ⟨u, -, hu, ht⟩ := exists_seq_strictMono_tendsto x.val
  have hf := sequence_hole I hu ht
  refine ⟨_, basic isOpen_univ hf, ⟨mem_univ _, hf.avoids⟩, fun y hy ↦ ?_⟩
  obtain ⟨n, hn⟩ := (ht.eventually_mem (lt_mem_nhds hy)).exists
  exact ⟨⟨u n⟩, fun hm ↦ hm.2 (mem_range_self n), hn, hu n⟩

theorem not_locally_connected (I : Rule) : ¬LocallyConnectedSpace (Line I) := by
  intro h
  let x : Line I := ⟨0⟩
  obtain ⟨W, hw, hx, hm⟩ := barrier x
  obtain ⟨U, hs, ho, hu, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h x W
    (hw.mem_nhds hx)
  obtain ⟨a, ha⟩ := exists_lt x.val
  obtain ⟨y, hy, hy'⟩ := left (ho.mem_nhds hu) ha
  obtain ⟨z, hz, hz'⟩ := hm y hy'.2
  obtain ⟨t, ht, he⟩ := hc.isPreconnected.intermediate_value hy hu continuous_val.continuousOn
    (show z.val ∈ Icc y.val x.val from Ioo_subset_Icc_self hz')
  exact hz (Line.ext he ▸ hs ht)

theorem not_strong_local (I : Rule) : ¬StronglyLocallyHomogeneousSpace (Line I) := by
  intro h
  let x : Line I := ⟨0⟩
  obtain ⟨W, hw, hx, hm⟩ := barrier x
  obtain ⟨U, ho, hu, hs, he⟩ := h.out x W hw hx
  obtain ⟨a, ha⟩ := exists_lt x.val
  obtain ⟨y, hy, hy'⟩ := left (ho.mem_nhds hu) ha
  obtain ⟨z, hz, hz'⟩ := hm y hy'.2
  obtain ⟨e, hxy, hfix⟩ := he x hu y hy
  have ht := increasing e hz'.2
  rw [hxy, hfix z (fun h ↦ hz (hs h))] at ht
  exact hz'.1.not_gt ht

end Line

end TopologyByExample.LeftDeletion
