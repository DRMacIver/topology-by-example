/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Gaps
public import TopologyByExample.Theorems.HalfLineBridges.RegularPoints
public import TopologyByExample.Theorems.HalfLineBridges.Shared
import Mathlib.Tactic.Linarith

/-!
# The overlap seen from a half block

On every half block the common open intervals are given by
the same family of cuts. Every point of the overlap has a
basis of closed neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X : Type} (T : Layout X) [Countable T.leaf]

theorem shared_from_first {v : Loop} : blocks T v ∈ range (bridges T) ↔
    ∃ (e : T.leaf × Bool) (j : T.leaf) (t : ℝ),
      t ∈ Ioo (lower j) (cut j) ∧ block e t = v := by
  constructor
  · rintro ⟨w, hw⟩
    obtain ⟨⟨ij, b, s⟩, rfl⟩ := (shared T w).mp ⟨_, hw.symm⟩
    refine ⟨side ij b, other ij b, _, switch_range _ s.property, ?_⟩
    have hh : bridges T (entry (ij, b, s)) = blocks T (landing (ij, b, s)) :=
      south_entry (X := X) (D := T.leaf) (ij, b, s)
    exact (open_blocks T).injective (hh.symm.trans hw)
  rintro ⟨⟨i, b⟩, j, t, ht, rfl⟩
  let s := (switch j).symm t
  have he : switch j s = t := (switch j).apply_symm_apply t
  have hs : s ∈ Ioo (-1 : ℝ) 0 := by
    constructor
    · rw [← (switch j).lt_iff_lt, switch_neg_one, he]
      exact ht.1
    rw [← (switch j).lt_iff_lt, switch_zero, he]
    exact ht.2
  rw [← he]
  cases b
  · exact ⟨block (j, i) (orient true s), overlap (X := X) (j, i) true hs⟩
  exact ⟨block (i, j) (orient false s), overlap (X := X) (i, j) false hs⟩

theorem middle {D : Type} [Countable D] {j : D} {t : ℝ}
    (ht : t ∈ Ioo (lower j) (cut j)) : t ∈ Ioo (0 : ℝ) 4 :=
  ⟨by linarith [lower_gt j, ht.1], by linarith [cut_le j, ht.2]⟩

theorem in_half (e : T.leaf × Bool) {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 4)
    (hv : blocks T (block e t) ∈ range (bridges T)) :
    ∃ j : T.leaf, t ∈ Ioo (lower j) (cut j) := by
  obtain ⟨e', j, t', ht', he⟩ := (shared_from_first T).mp hv
  have hf : t' = t := (ray_eq (X := X) (middle ht') ht
    (congrArg (north (X := X) (D := T.leaf)) he)).2
  exact ⟨j, hf ▸ ht'⟩

variable [TopologicalSpace X] [T1Space X]

theorem regular_ray (h : Realizes T) (e : T.leaf × Bool) {t : ℝ}
    (ht : t ∈ Ioo (0 : ℝ) 4) (hv : blocks T (block e t) ∈ range (bridges T) ∨
      blocks T (block e t) ∉ closure (range (bridges T))) :
    RegularPoint (blocks T (block e t)) := by
  obtain ⟨a, ha, ha'⟩ := exists_between ht.1
  have hm : ((blocks T ∘ block e) '' Ioo a 4) ∈ 𝓝 (blocks T (block e t)) :=
    ((open_blocks T).comp (block_embedding e)).image_mem_nhds.mpr
      (Ioo_mem_nhds ha' ht.2)
  have hs : ((blocks T ∘ block e) '' Ioo a 4) ⊆ range (blocks T) := by
    rintro _ ⟨u, -, rfl⟩
    exact mem_range_self _
  rcases hv with hv | hv
  · exact regular_of_support T (inter_mem hm ((open_bridges T).isOpen_range.mem_nhds hv))
      (fun x hh ↦ away T h _ _ ha x (closure_mono inter_subset_left hh))
      (Or.inl (inter_subset_left.trans hs)) (Or.inl inter_subset_right)
  exact regular_of_support T (inter_mem hm (isClosed_closure.isOpen_compl.mem_nhds hv))
    (fun x hh ↦ away T h _ _ ha x (closure_mono inter_subset_left hh))
    (Or.inl (inter_subset_left.trans hs))
    (Or.inr (disjoint_left.mpr fun _ hy hb ↦ hy.2 (subset_closure hb)))

theorem regular_shared (h : Realizes T) {y : Space T} (ha : y ∈ range (blocks T))
    (hb : y ∈ range (bridges T)) : RegularPoint y := by
  obtain ⟨v, rfl⟩ := ha
  obtain ⟨e, _, t, ht, rfl⟩ := (shared_from_first T).mp hb
  exact regular_ray T h e (middle ht) (Or.inl hb)

end Bands

end TopologyByExample.HalfLineBridges
