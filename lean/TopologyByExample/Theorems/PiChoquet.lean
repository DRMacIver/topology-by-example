/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.NormalParacompactScattered
import all TopologyByExample.Theorems.NormalParacompactScattered
public import TopologyByExample.Theorems.PiCharts

/-!
# Strong Choquet strategies by compactness and scattered ranks

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.StronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X]

/-- In a scattered space, each change of marked point can be made to decrease the rank. -/
theorem scattered [ScatteredSpace X] : StronglyChoquetSpace X := by
  obtain ⟨α, hα⟩ := iteratedDerivedSet_mem_fixedPoints (univ : Set X)
  have hp : Preperfect (iteratedDerivedSet (univ : Set X) α) :=
    preperfect_iff_eq_relDerivedSet.mpr (Function.mem_fixedPoints_iff.mp hα).symm
  have he := ScatteredSpace.eq_empty_of_preperfect _ hp
  choose r _ hmem W hw hx hi using exists_stage_open_isolating he
  refine tactic (fun _ x _ V ↦ V ⊆ W x) (fun n x U hu ↦ ?_) fun x U hu ha hr ↦ ?_
  · exact ⟨U ∩ W x, inter_mem hu ((hw x).mem_nhds (hx x)), inter_subset_left, inter_subset_right⟩
  · obtain ⟨y, ⟨m, rfl⟩, hm⟩ := Ordinal.lt_wf.has_min (range (r ∘ x)) (range_nonempty _)
    obtain ⟨V, -, -, hv, hs⟩ := hr m
    refine ⟨x m, fun n ↦ ?_⟩
    rcases le_or_gt n m with hn | hn
    · exact ha hn (mem_of_mem_nhds (hu m))
    have hnw := hv (hs (ha hn (mem_of_mem_nhds (hu n))))
    have hle : r (x m) ≤ r (x n) := not_lt.mp (hm _ (mem_range_self n))
    have eq : x n = x m := (hi (x m)).subset
      ⟨hnw, iteratedDerivedSet_antitone _ hle (hmem _)⟩
    exact eq ▸ mem_of_mem_nhds (hu n)

/-- Nested compact neighbourhoods have a common point inside the first Hausdorff one. -/
theorem local_hausdorff [LocallyCompactSpace X] [LocallyHausdorffSpace X] :
    StronglyChoquetSpace X := by
  refine tactic (fun _ _ _ V ↦ IsCompact V ∧ T2Space V) (fun n x U hu ↦ ?_)
    fun x U hu _ hr ↦ ?_
  · obtain ⟨s, hs, ht⟩ := LocallyHausdorffSpace.out x
    obtain ⟨K, hk, hks, hc⟩ := local_compact_nhds (inter_mem hu hs)
    exact ⟨K, hk, hks.trans inter_subset_left, hc,
      (IsEmbedding.inclusion (hks.trans inter_subset_right)).t2Space⟩
  · choose V hv hs hc hn using hr
    have ha : Antitone V := antitone_nat_of_succ_le fun n ↦ (hs _).trans (hn n)
    have : T2Space (V 0) := (hc 0).2
    let K (n : ℕ) := (Subtype.val : V 0 → X) ⁻¹' V n
    have hk (n : ℕ) : IsCompact (K n) := by
      apply IsInducing.subtypeVal.isCompact_iff.mpr
      rw [show K n = _ from rfl, image_preimage_eq_of_subset]
      · exact (hc n).1
      · simpa using ha (Nat.zero_le n)
    have he (n : ℕ) : (K n).Nonempty := by
      have hm := mem_of_mem_nhds (hv n)
      exact ⟨⟨_, ha (Nat.zero_le n) hm⟩, hm⟩
    obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
      (fun n ↦ preimage_mono (ha (Nat.le_succ n))) he (hk 0) (fun n ↦ (hk n).isClosed)
    exact ⟨z, fun n ↦ hs n (mem_iInter.mp hz n)⟩

end TopologyByExample.StronglyChoquetSpace
