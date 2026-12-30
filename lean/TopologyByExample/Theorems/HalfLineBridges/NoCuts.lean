/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Density
public import TopologyByExample.Theorems.CutPoints
import all TopologyByExample.Theorems.EuclideanCharts
import Mathlib.Tactic.NormNum

/-!
# No point disconnects the space

Each of the two dense-remainder circles remains connected after one deletion.
Their intersection is open and nonempty and cannot be a singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

open Circles

local instance two_pos : Fact (0 < (2 : ℝ)) := ⟨by norm_num⟩

theorem punctured_circle (y : Loop) : IsPreconnected ({y}ᶜ : Set Loop) := by
  obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective y
  let e := AddCircle.openPartialHomeomorphCoe (2 : ℝ) x
  change IsPreconnected e.target
  rw [← e.image_source_eq_target]
  exact IsPreconnected.image (show IsPreconnected e.source from isPreconnected_Ioo)
    e e.continuousOn

theorem minus_one {Y : Type} [TopologicalSpace Y] (p : Y) {f : Loop → Y}
    (hf : IsOpenEmbedding f) : IsPreconnected ({p}ᶜ ∩ range f) := by
  rw [← image_preimage_eq_inter_range]
  apply IsPreconnected.image _ f hf.continuous.continuousOn
  by_cases hp : p ∈ range f
  · obtain ⟨v, rfl⟩ := hp
    have he : f ⁻¹' {f v} = {v} := by ext; exact hf.injective.eq_iff
    rw [preimage_compl, he]
    exact punctured_circle _
  have he : f ⁻¹' {p}ᶜ = univ :=
    univ_subset_iff.mp (fun x _ h ↦ hp ⟨x, h⟩)
  rw [he]
  exact isPreconnected_univ

variable {X : Type} [TopologicalSpace X] [Nonempty X] (T : Layout X) [Countable T.leaf]

/-- Removing a single point never disconnects the resulting space. -/
theorem no_cut (h : Realizes T) : ¬HasCutPoint (Space T) := by
  have : LocallyMetrizableSpace (Space T) :=
    (LocalModels.real_fixed (line_charts T)).variable.local_metric_space
  have : LocallyHausdorffSpace (Space T) := LocallyMetrizableSpace.locally_hausdorff
  have : T1Space (Space T) := LocallyHausdorffSpace.t1
  intro hc
  obtain ⟨p, hp⟩ := hc.exists_point
  apply hp
  refine IsPreconnected.subset_closure ?_ inter_subset_left
    ((dense_remainder T h).open_subset_closure_inter isOpen_compl_singleton)
  rw [complement, inter_union_distrib_left]
  let D := range (blocks T) ∩ range (bridges T)
  have aux : ∃ y ∈ D, y ≠ p := by
    by_contra! ha
    obtain ⟨y, hy⟩ := circles_meet T
    have he : D = {p} := Subset.antisymm (fun z hz ↦ ha z hz)
      (singleton_subset_iff.mpr (ha y hy ▸ hy))
    exact no_isolates T p (he ▸ (show IsOpen D from (open_blocks T).isOpen_range.inter
      (open_bridges T).isOpen_range))
  obtain ⟨y, hy, hne⟩ := aux
  exact IsPreconnected.union y ⟨hne, hy.1⟩ ⟨hne, hy.2⟩
    (minus_one p (open_blocks T)) (minus_one p (open_bridges T))

end TopologyByExample.HalfLineBridges
