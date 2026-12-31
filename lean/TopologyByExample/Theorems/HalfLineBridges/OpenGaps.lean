/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Passages
import Mathlib.Tactic.Linarith

/-!
# Closed neighbourhoods outside the numbered intervals

A short segment of either strip between the numbered intervals
does not meet the other circle or any assigned cell. It is therefore
invisible to the centres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X : Type} [TopologicalSpace X] [T1Space X] (T : Layout X) [Countable T.leaf]

theorem regular_first_gap (h : Realizes T) {t : ℝ}
    (ht : ∀ e : T.leaf × Bool, t ∉ Icc (offset e 0) (offset e 4)) :
    RegularPoint (first T t) := by
  let U := {u | ∀ e : T.leaf × Bool, ∀ s ∈ Icc (0 : ℝ) 4, offset e s ≠ u}
  have hm : first T '' U ∈ 𝓝 (first T t) :=
    (open_first T).image_mem_nhds.mpr (gaps 0 4 (by norm_num) ht)
  have hd (u : ℝ) (hu : u ∈ U) (e : T.leaf × Bool) (s : ℝ) (hs : s ∈ Ioo (0 : ℝ) 4) :
      blocks T (block e s) ≠ first T u :=
    fun he ↦ hu e s (Ioo_subset_Icc_self hs) ((open_first T).injective he)
  have ha : first T '' U ⊆ range (blocks T) := by
    rintro _ ⟨u, -, rfl⟩
    exact mem_range_self (strip u)
  have hb : Disjoint (first T '' U) (range (bridges T)) := by
    rw [disjoint_left]
    rintro _ ⟨u, hu, rfl⟩ hv
    obtain ⟨e, j, s, hs, he⟩ := (shared_from_first T).mp hv
    exact hd u hu e s (middle hs) (congrArg (blocks T) he)
  refine regular_of_support T hm ?_ (Or.inl ha) (Or.inr hb)
  intro x hx
  refine touches T h (finite_empty (α := X)) ?_ (show x ∈ embed T ⁻¹' closure
    (first T '' U) from hx)
  rintro _ ⟨u, hu, rfl⟩ z hz
  rcases hz with he | ⟨i, -, b, ⟨s, hs, he⟩ | ⟨-, j, he⟩⟩
  · cases he
  · exact (hd u hu (i, b) s hs he).elim
  exact (disjoint_left.mp hb ⟨u, hu, rfl⟩ ⟨block (i, j) 0, he.symm⟩).elim

theorem regular_second_gap (h : Realizes T) {t : ℝ}
    (ht : ∀ ij : T.leaf × T.leaf, t ∉ Icc (offset ij (-1)) (offset ij 1)) :
    RegularPoint (second T t) := by
  let U := {u | ∀ ij : T.leaf × T.leaf, ∀ s ∈ Icc (-1 : ℝ) 1, offset ij s ≠ u}
  have hm : second T '' U ∈ 𝓝 (second T t) :=
    (open_second T).image_mem_nhds.mpr (gaps (-1) 1 (by norm_num) ht)
  have hd (u : ℝ) (hu : u ∈ U) (ij : T.leaf × T.leaf) (s : ℝ)
      (hs : s ∈ Icc (-1 : ℝ) 1) : block ij s ≠ strip u :=
    fun he ↦ hu ij s hs (strip_embedding.injective he)
  have hb : second T '' U ⊆ range (bridges T) := by
    rintro _ ⟨u, -, rfl⟩
    exact mem_range_self (strip u)
  have ha : Disjoint (second T '' U) (range (blocks T)) := by
    rw [disjoint_left]
    rintro _ ⟨u, hu, rfl⟩ hv
    obtain ⟨⟨ij, b, s⟩, he⟩ := (shared T (strip u)).mp hv
    apply hd u hu ij (orient b s.val) _ he
    have hs := s.property
    cases b
    · change s.val ∈ Icc (-1 : ℝ) 1
      exact ⟨hs.1.le, hs.2.le.trans zero_le_one⟩
    change -s.val ∈ Icc (-1 : ℝ) 1
    constructor <;> linarith [hs.1, hs.2]
  refine regular_of_support T hm ?_ (Or.inr ha) (Or.inl hb)
  intro x hx
  refine touches T h (finite_empty (α := X)) ?_ (show x ∈ embed T ⁻¹' closure
    (second T '' U) from hx)
  rintro _ ⟨u, hu, rfl⟩ z hz
  rcases hz with he | ⟨i, -, b, ⟨s, -, he⟩ | ⟨-, j, he⟩⟩
  · exact ((complement T).ge (Or.inr (mem_range_self (strip u))) ⟨z, Eq.symm he⟩).elim
  · exact (disjoint_left.mp ha ⟨u, hu, rfl⟩ ⟨block (i, b) s, he⟩).elim
  exact (hd u hu (i, j) 0 (by constructor <;> norm_num)
    ((open_bridges T).injective he.symm)).elim

end Bands

end TopologyByExample.HalfLineBridges
