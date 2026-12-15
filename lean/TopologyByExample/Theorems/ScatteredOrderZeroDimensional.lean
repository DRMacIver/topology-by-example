/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Order.Basic
public import TopologyByExample.Theorems.GridProperties

/-!
# Scattered linearly ordered spaces are zero-dimensional

In a scattered linearly ordered topological space, every nondegenerate closed interval `[a, b]`
contains a jump `c < d` (no point strictly between them): otherwise every point of `[a, b]` would
be an accumulation point of `[a, b]`, so `[a, b]` would be a nonempty dense-in-itself set. For a
jump `c < d` the ray `(-∞, c] = (-∞, d)` is clopen. Given an open neighbourhood `U` of `x`, choose
`[x, e) ⊆ U` and `(e', x] ⊆ U` when `x` is not extremal, take jumps in `[x, e]` and `[e', x]`,
and intersect the two resulting clopen rays to get a clopen neighbourhood of `x` inside `U`.

Main result: `TopologyByExample.zeroDimensionalSpace_of_scattered`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

/-- Every nondegenerate closed interval of a scattered linearly ordered space contains a jump. -/
theorem exists_jump_of_lt [ScatteredSpace X] {a b : X} (hab : a < b) :
    ∃ c d, a ≤ c ∧ c < d ∧ d ≤ b ∧ ∀ z, ¬ (c < z ∧ z < d) := by
  by_contra h
  push Not at h
  have hpre : Preperfect (Icc a b) := by
    intro y hy
    rw [accPt_iff_frequently, frequently_iff]
    intro N hN
    by_cases hyb : y < b
    · obtain ⟨e, he, hsub⟩ := exists_Ico_subset_of_mem_nhds hN ⟨b, hyb⟩
      obtain ⟨z, hz₁, hz₂⟩ := h y (min e b) hy.1 (lt_min he hyb) (min_le_right _ _)
      exact ⟨z, hsub ⟨hz₁.le, hz₂.trans_le (min_le_left _ _)⟩, hz₁.ne',
        hy.1.trans hz₁.le, hz₂.le.trans (min_le_right _ _)⟩
    · have hay : a < y := hab.trans_le (not_lt.1 hyb)
      obtain ⟨e, he, hsub⟩ := exists_Ioc_subset_of_mem_nhds hN ⟨a, hay⟩
      obtain ⟨z, hz₁, hz₂⟩ := h (max e a) y (le_max_right _ _) (max_lt he hay) hy.2
      exact ⟨z, hsub ⟨(le_max_left _ _).trans_lt hz₁, hz₂.le⟩, hz₂.ne,
        (le_max_right _ _).trans hz₁.le, hz₂.le.trans hy.2⟩
  exact (nonempty_Icc.2 hab.le).ne_empty (ScatteredSpace.eq_empty_of_preperfect _ hpre)

/-- At a jump `c < d`, the ray `(-∞, c]` is clopen. -/
theorem isClopen_Iic_of_jump {c d : X} (h : ∀ z, ¬ (c < z ∧ z < d)) (hcd : c < d) :
    IsClopen (Iic c) := by
  have : Iic c = Iio d := by
    ext z
    simp only [mem_Iic, mem_Iio]
    exact ⟨fun hz ↦ hz.trans_lt hcd, fun hz ↦ not_lt.1 fun hcz ↦ h z ⟨hcz, hz⟩⟩
  exact ⟨isClosed_Iic, this ▸ isOpen_Iio⟩

/-- At a jump `c < d`, the ray `[d, ∞)` is clopen. -/
theorem isClopen_Ici_of_jump {c d : X} (h : ∀ z, ¬ (c < z ∧ z < d)) (hcd : c < d) :
    IsClopen (Ici d) := by
  have : Ici d = Ioi c := by
    ext z
    simp only [mem_Ici, mem_Ioi]
    exact ⟨fun hz ↦ hcd.trans_le hz, fun hz ↦ not_lt.1 fun hzd ↦ h z ⟨hz, hzd⟩⟩
  exact ⟨isClosed_Ici, this ▸ isOpen_Ioi⟩

/-- A scattered linearly ordered space is zero-dimensional. -/
theorem zeroDimensionalSpace_of_scattered [ScatteredSpace X] : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen)
    fun x U hxU hU ↦ ?_
  have hN : U ∈ 𝓝 x := hU.mem_nhds hxU
  have hR : ∃ R : Set X, IsClopen R ∧ x ∈ R ∧ ∀ z ∈ R, x ≤ z → z ∈ U := by
    by_cases hmax : ∃ u, x < u
    · obtain ⟨e, he, hsub⟩ := exists_Ico_subset_of_mem_nhds hN hmax
      obtain ⟨c, d, hxc, hcd, hde, hj⟩ := exists_jump_of_lt he
      exact ⟨Iic c, isClopen_Iic_of_jump hj hcd, hxc, fun z hz hxz ↦
        hsub ⟨hxz, (mem_Iic.1 hz).trans_lt (hcd.trans_le hde)⟩⟩
    · push Not at hmax
      exact ⟨univ, isClopen_univ, mem_univ _, fun z _ hxz ↦
        (le_antisymm (hmax z) hxz).symm ▸ hxU⟩
  have hL : ∃ L : Set X, IsClopen L ∧ x ∈ L ∧ ∀ z ∈ L, z ≤ x → z ∈ U := by
    by_cases hmin : ∃ l, l < x
    · obtain ⟨e, he, hsub⟩ := exists_Ioc_subset_of_mem_nhds hN hmin
      obtain ⟨c, d, hec, hcd, hdx, hj⟩ := exists_jump_of_lt he
      exact ⟨Ici d, isClopen_Ici_of_jump hj hcd, hdx, fun z hz hzx ↦
        hsub ⟨hec.trans_lt (hcd.trans_le hz), hzx⟩⟩
    · push Not at hmin
      exact ⟨univ, isClopen_univ, mem_univ _, fun z _ hzx ↦
        (le_antisymm hzx (hmin z)) ▸ hxU⟩
  obtain ⟨R, hRc, hxR, hRU⟩ := hR
  obtain ⟨L, hLc, hxL, hLU⟩ := hL
  refine ⟨L ∩ R, hLc.inter hRc, ⟨hxL, hxR⟩, fun z hz ↦ ?_⟩
  rcases le_total x z with hxz | hzx
  · exact hRU z hz.2 hxz
  · exact hLU z hz.1 hzx

end TopologyByExample
