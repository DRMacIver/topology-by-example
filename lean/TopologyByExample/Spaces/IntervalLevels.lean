/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Pracompactness
public import Mathlib.Topology.UnitInterval

/-!
# An interval with neighbourhoods reaching all high levels

Over each point of the interval place a copy of the natural numbers. Every
neighbourhood includes all sufficiently high points above a neighbourhood
in the interval. Each level is closed discrete, but the space is connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.IntervalLevels

/-- A point of the interval at a given height. -/
structure Space where
  /-- Horizontal coordinate. -/
  point : unitInterval
  /-- Vertical coordinate. -/
  height : ℕ

instance : Nontrivial Space := ⟨⟨0, 0⟩, ⟨0, 1⟩, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ V : Set unitInterval, IsOpen V ∧ x.point ∈ V ∧
    ∃ k : ℕ, ∀ y ∈ V, ∀ m ≥ k, Space.mk y m ∈ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, 0, fun _ _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨V, hv₁, hx₁, i, hi⟩ := hu x hx.1
    obtain ⟨W, hw, hx₂, j, hj⟩ := hv x hx.2
    exact ⟨V ∩ W, hv₁.inter hw, ⟨hx₁, hx₂⟩, max i j, fun y hy m hm ↦
      ⟨hi y hy.1 m (le_of_max_le_left hm), hj y hy.2 m (le_of_max_le_right hm)⟩⟩
  isOpen_sUnion S h x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨V, hv, hx, i, hi⟩ := h U hu x hx
    exact ⟨V, hv, hx, i, fun y hy m hm ↦ mem_sUnion.mpr ⟨U, hu, hi y hy m hm⟩⟩

private def level (n : ℕ) : Set Space := {x | x.height = n}

private theorem level_closed (n : ℕ) : IsClosed (level n) ∧ IsDiscrete (level n) := by
  have ho (U : Set Space) (h : (level n)ᶜ ⊆ U) : IsOpen U := by
    intro _ _
    exact ⟨univ, isOpen_univ, trivial, n + 1, fun _ _ _ hm ↦ h (Nat.ne_of_gt hm)⟩
  refine ⟨isOpen_compl_iff.mp (ho _ Subset.rfl), ?_⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨insert x (level n)ᶜ, ho _ (subset_insert _ _), ?_⟩
  ext y
  simp only [mem_inter_iff, mem_insert_iff, mem_compl_iff, mem_singleton_iff]
  grind

instance : SigmaClosedDiscreteSpace Space where
  out := ⟨level, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x.height, rfl⟩, level_closed⟩

private theorem saturated {U : Set Space} (hu : IsClopen U) {x y : Space}
    (h : x.point = y.point) (hx : x ∈ U) : y ∈ U := by
  by_contra hy
  obtain ⟨V, -, hx, i, hi⟩ := hu.isOpen x hx
  obtain ⟨W, -, hy, j, hj⟩ := hu.compl.isOpen y hy
  exact hj y.point hy (max i j) (le_max_right _ _)
    (hi y.point (h ▸ hx) _ (le_max_left _ _))

private def sectionPt (x : unitInterval) : Space := ⟨x, 0⟩

private theorem section_open {U : Set Space} (hu : IsClopen U) :
    IsOpen (sectionPt ⁻¹' U) := by
  refine isOpen_iff_forall_mem_open.mpr fun t ht ↦ ?_
  obtain ⟨V, hv, hx, i, hi⟩ := hu.isOpen _ ht
  exact ⟨V, fun y hy ↦ saturated hu (x := ⟨y, i⟩) rfl (hi y hy i le_rfl), hv, hx⟩

theorem preconnectedSpace : PreconnectedSpace Space := by
  refine preconnectedSpace_iff_clopen.mpr fun U hu ↦ ?_
  have hc : IsClopen (sectionPt ⁻¹' U) :=
    ⟨isOpen_compl_iff.mp (section_open hu.compl), section_open hu⟩
  rcases isClopen_iff.mp hc with h | h
  · left
    refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    have h' : x.point ∈ sectionPt ⁻¹' U := saturated hu (x := x) rfl hx
    rw [h] at h'
    exact h'
  · right
    refine eq_univ_of_forall fun x ↦ ?_
    have h' : x.point ∈ sectionPt ⁻¹' U := h.symm ▸ mem_univ _
    exact saturated hu (x := sectionPt x.point) rfl h'

theorem not_stronglyConnected : ¬ StronglyConnectedSpace Space := by
  intro h
  have hc : Continuous Space.point :=
    continuous_def.mpr fun V hv x hx ↦ ⟨V, hv, hx, 0, fun _ hy _ _ ↦ hy⟩
  let f : C(Space, ℝ) := ⟨_, continuous_subtypeVal.comp hc⟩
  have hf : (0 : ℝ) = 1 := h.apply_eq_apply f ⟨0, 0⟩ ⟨1, 0⟩
  exact zero_ne_one hf

theorem selective : SelectivelySequentiallyPseudocompactSpace Space := by
  intro U ho hn
  have h (n : ℕ) : ∃ x ∈ U n, n ≤ x.height := by
    obtain ⟨x, hx⟩ := hn n
    obtain ⟨V, -, hv, k, hk⟩ := ho n x hx
    exact ⟨_, hk _ hv (max n k) (le_max_right _ _), le_max_left _ _⟩
  choose u hu hle using h
  obtain ⟨t, φ, hm, ht⟩ := SeqCompactSpace.tendsto_subseq (Space.point ∘ u)
  refine ⟨u, hu, ⟨t, 0⟩, φ, hm, tendsto_nhds.mpr fun V hv hx ↦ ?_⟩
  obtain ⟨W, hw, hx, k, hk⟩ := hv _ hx
  filter_upwards [eventually_ge_atTop k, ht.eventually (hw.mem_nhds hx)] with n hn hy
  exact hk _ hy _ (hn.trans ((hm.id_le n).trans (hle _)))

end TopologyByExample.IntervalLevels
