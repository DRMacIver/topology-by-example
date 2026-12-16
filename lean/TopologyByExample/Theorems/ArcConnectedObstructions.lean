/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.LocalProperties

/-!
# Arc connectedness against Rothberger spaces and local countability

An arc connected weak Hausdorff Rothberger space has at most one point: injective paths are closed
embeddings, and a closed copy of the unit interval would be a Rothberger obstruction. An arc
connected space with a point having a countable neighbourhood has at most one point, since an
injective path would send an interval into the neighbourhood.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SatI

variable {X : Type*} [TopologicalSpace X]

/-- A weak Hausdorff Rothberger space contains no injective path. -/
theorem no_injective_path [WeakHausdorffSpace X] {x y : X} (p : Path x y)
    (hp : Function.Injective p) (h : CoverGames.Wins .point .one .sequence X) : False := by
  classical
  have hcl : IsClosedMap p := WeakHausdorffSpace.isClosedMap p.continuous
  let f : X → ℝ := fun z ↦ if hz : z ∈ range p then 5 * ((hz.choose : unitInterval) : ℝ) else 0
  have hf : ∀ t : unitInterval, f (p t) = 5 * (t : ℝ) := by
    intro t
    have hr : p t ∈ range p := mem_range_self t
    have : hr.choose = t := hp hr.choose_spec
    have h2 : f (p t) = 5 * ((hr.choose : unitInterval) : ℝ) := by
      simp only [f]
      split
      · rfl
      · exact absurd hr ‹_›
    rw [h2, this]
  refine CoverGames.not_rothberger_on (s := range p) (f := f) ?_ ?_ h
  · intro a b
    have hc : IsClosed (p '' {t : unitInterval | 5 * (t : ℝ) ∉ Ioo a b}) :=
      hcl _ ((isOpen_Ioo.preimage
        (by fun_prop : Continuous fun t : unitInterval ↦ 5 * (t : ℝ))).isClosed_compl)
    rw [← isClosed_compl_iff]
    convert hc using 1
    ext z
    constructor
    · rintro hz
      simp only [mem_compl_iff, mem_union, mem_preimage, not_or, not_not] at hz
      obtain ⟨hz1, hz2⟩ := hz
      obtain ⟨t, rfl⟩ := hz1
      exact ⟨t, by simpa [hf] using hz2, rfl⟩
    · rintro ⟨t, ht, rfl⟩
      simp only [mem_compl_iff, mem_union, mem_preimage, not_or, not_not]
      exact ⟨mem_range_self t, by simpa [hf] using ht⟩
  · intro z hz
    refine ⟨p ⟨z / 5, div_nonneg hz.1 (by norm_num), by linarith [hz.2]⟩,
      mem_range_self _, ?_⟩
    rw [hf]
    ring

/-- An arc connected weak Hausdorff Rothberger space has at most one point. -/
theorem subsingleton_of_rothberger [InjectivelyPathConnectedSpace X] [WeakHausdorffSpace X]
    (h : CoverGames.Wins .point .one .sequence X) : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  exact no_injective_path p hp h

/-- An arc connected space in which every point has a countable neighbourhood has at most one
point. -/
theorem subsingleton_of_locallyCountable [InjectivelyPathConnectedSpace X]
    [h : LocallyCountableSpace X] :
    Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  obtain ⟨N, hN, hc⟩ := h.out x
  have hn : p ⁻¹' N ∈ 𝓝 (0 : unitInterval) := by
    exact p.continuous.continuousAt.preimage_mem_nhds (by simpa using hN)
  have hcount : (p ⁻¹' N).Countable := hc.preimage hp
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hn
  have hsub : Ioo 0 (min ε 1) ⊆ ((↑) : unitInterval → ℝ) '' (p ⁻¹' N) := by
    intro t ht
    have h1 : t ≤ 1 := (ht.2.trans_le (min_le_right _ _)).le
    refine ⟨⟨t, ht.1.le, h1⟩, hball ?_, rfl⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    simp only [sub_zero, Set.Icc.coe_zero]
    rw [abs_of_pos ht.1]
    exact ht.2.trans_le (min_le_left _ _)
  have := (hcount.image _).mono hsub
  simp only [Cardinal.Real.Ioo_countable_iff] at this
  exact absurd this (not_le.mpr (lt_min hε one_pos))

end TopologyByExample.SatI
