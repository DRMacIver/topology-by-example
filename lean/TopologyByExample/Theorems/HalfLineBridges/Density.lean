/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Space
import all TopologyByExample.Theorems.EuclideanCharts
import Mathlib.Tactic.NormNum

/-!
# Connectedness and the dense open circles

Every nonempty relatively open set of centres contains a leaf. Since the
ambient space has no isolated points, every nonempty open set must meet
the complement of the centres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

open Circles

variable {X : Type} (T : Layout X)

theorem exists_leaf (x : X) (k : ℕ) : ∃ y ∈ T.K x k, y ∈ T.leaf := by
  induction x using T.wf.induction generalizing k with
  | h x ih =>
    by_cases h : x ∈ T.leaf
    · exact ⟨x, by rw [T.single x h]; exact rfl, h⟩
    obtain ⟨y, hy, hyl⟩ := ih _ (T.earlier x h k) (T.child x k).2
    exact ⟨y, (T.tail x h k y).mpr (.inr ⟨k, le_rfl, hy⟩), hyl⟩

variable [Countable T.leaf]

theorem no_isolates (x : Space T) : ¬IsOpen ({x} : Set (Space T)) := by
  intro h
  obtain ⟨e, he⟩ := (line_charts T).out x
  have ho := e.isOpen_image_of_subset_source h (singleton_subset_iff.mpr he)
  rw [image_singleton] at ho
  exact not_isOpen_singleton _ ho

theorem circles_meet [Nonempty X] : (range (blocks T) ∩ range (bridges T)).Nonempty := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨i, _, hi⟩ := exists_leaf T x 0
  let g : Glue T.leaf := ((⟨i, hi⟩, ⟨i, hi⟩), false, ⟨-(1 / 2), by norm_num⟩)
  exact ⟨blocks T (landing g), ⟨_, rfl⟩, ⟨entry g, south_entry g⟩⟩

theorem remainder_connected [Nonempty X] : IsPreconnected (range (embed T))ᶜ := by
  rw [complement]
  obtain ⟨y, hy, hv⟩ := circles_meet T
  exact IsPreconnected.union y hy hv (isPreconnected_range (open_blocks T).continuous)
    (isPreconnected_range (open_bridges T).continuous)

variable [TopologicalSpace X]

theorem dense_remainder (h : Realizes T) : Dense (range (embed T))ᶜ := by
  rw [dense_iff_inter_open]
  intro U ho hn
  by_contra he
  have hs : U ⊆ range (embed T) := fun y hy ↦ by_contra fun hw ↦ he ⟨y, hy, hw⟩
  obtain ⟨y, hy⟩ := hn
  obtain ⟨x, rfl⟩ := hs hy
  obtain ⟨k, -, hk⟩ := (h x).mem_iff.mp
    ((embedding T h).continuous.continuousAt.preimage_mem_nhds (ho.mem_nhds hy))
  obtain ⟨i, hi, hil⟩ := exists_leaf T x k
  have hi' : IsOpen ({i} : Set X) := by
    have eq := T.single i hil 0
    have hm := (h i).mem_of_mem (i := 0) trivial
    rw [eq] at hm
    exact isOpen_iff_mem_nhds.mpr (by rintro _ rfl; exact hm)
  obtain ⟨W, hw, heq⟩ := (embedding T h).isInducing.image_eq_isOpen_inter_range hi'
  rw [image_singleton] at heq
  have ht : W ∩ U = {embed T i} := by
    refine Subset.antisymm ((inter_subset_inter_right W hs).trans heq.ge) ?_
    exact singleton_subset_iff.mpr ⟨(heq.subset rfl).1, hk hi⟩
  exact no_isolates T _ (ht ▸ hw.inter ho)

theorem connected [Nonempty X] (h : Realizes T) : PreconnectedSpace (Space T) := by
  have hc := (remainder_connected T).closure
  rw [(dense_remainder T h).closure_eq] at hc
  exact ⟨hc⟩

theorem not_t2 [Nonempty X] (h : Realizes T) : ¬T2Space (Space T) := by
  intro hc
  obtain ⟨x⟩ := ‹Nonempty X›
  have hm := (dense_remainder T h) (embed T x)
  rw [(compact_complement T).isClosed.closure_eq] at hm
  exact hm (mem_range_self _)

end TopologyByExample.HalfLineBridges
