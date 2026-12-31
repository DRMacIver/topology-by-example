/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.PathConnected
import TopologyByExample.Theorems.FixedPointIsotopy
import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Piecewise
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Continuous selections for open relations over an interval

An open relation over the real line with nonempty path-connected
fibres has a continuous selection on any fixed compact interval.
A path in one fibre gives a short transition between two local
selections which may first be made constant on one side.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.ArcAvoidance

variable {Y : Type*} [TopologicalSpace Y] {R : Set (ℝ × Y)} {a x y : ℝ}

private def Reached (R : Set (ℝ × Y)) (a x : ℝ) : Prop :=
  ∃ f : ℝ → Y, Continuous f ∧ ∀ t ∈ Icc a x, (t, f t) ∈ R

private theorem extend (ho : IsOpen R)
    (hp : ∀ u, IsPathConnected {z | (u,z) ∈ R}) (hx : Reached R a x)
    (hxy : x < y) (c : Y) (hc : ∀ t ∈ Icc x y, (t, c) ∈ R) :
    Reached R a y := by
  obtain ⟨f,hf,hfx⟩ := hx
  by_cases ha : a ≤ x
  case neg => exact ⟨fun _ ↦ c, continuous_const, fun t ht ↦
    hc t ⟨(le_of_not_ge ha).trans ht.1,ht.2⟩⟩
  obtain ⟨γ,hγ⟩ := (hp x).joinedIn (x := f x) (y := c) (hfx x ⟨ha, le_rfl⟩)
    (hc x (left_mem_Icc.mpr hxy.le))
  have hsub : {x} ×ˢ range γ ⊆ R := by
    rintro ⟨u,v⟩ ⟨hu,t,ht⟩
    change u = x at hu
    change γ t = v at ht
    subst u v
    exact hγ t
  obtain ⟨U,V,hU,-,hu,hv,hR⟩ :=
    generalized_tube_lemma isCompact_singleton (isCompact_range γ.continuous) ho hsub
  obtain ⟨δ,hδ,hd⟩ := Metric.mem_nhds_iff.mp (hU.mem_nhds (singleton_subset_iff.mp hu))
  let g (t : ℝ) := γ.extend ((t - x) / δ)
  have hg : Continuous g := γ.continuous_extend.comp (by fun_prop : Continuous fun t ↦ (t-x)/δ)
  refine ⟨fun t ↦ if t ≤ x then f t else g t, hf.if ?_ hg, fun t ht ↦ ?_⟩
  · intro u hu
    change u ∈ frontier (Iic x) at hu
    rw [frontier_Iic] at hu
    obtain rfl : u = x := hu
    simp [g]
  dsimp only
  split_ifs with h
  · exact hfx t ⟨ht.1,h⟩
  have hxt := lt_of_not_ge h
  rcases lt_or_ge (t-x) δ with hlt | hge
  · have htu : t ∈ U := hd (by rwa [mem_ball, Real.dist_eq, abs_of_pos (sub_pos.mpr hxt)])
    exact hR ⟨htu,hv (by rw [← γ.extend_range]; exact mem_range_self _)⟩
  · change (t,γ.extend _) ∈ R
    rw [γ.extend_of_one_le ((one_le_div hδ).mpr hge)]
    exact hc t ⟨hxt.le, ht.2⟩

/-- A section on any prescribed closed bounded interval. -/
theorem selection (ho : IsOpen R) (hp : ∀ u, IsPathConnected {z | (u,z) ∈ R})
    (a b : ℝ) : ∃ f : ℝ → Y, Continuous f ∧ ∀ t ∈ Icc a b, (t, f t) ∈ R := by
  have hstart : Reached R a a := by
    obtain ⟨z,hz⟩ := (hp a).nonempty
    exact ⟨fun _ ↦ z, continuous_const, fun t ht ↦ (le_antisymm ht.1 ht.2) ▸ hz⟩
  let P (x y : ℝ) := Reached R a x → Reached R a y
  suffices P a b from this hstart
  refine PreconnectedSpace.induction₂' P (fun u ↦ ?_)
    ⟨fun _ _ _ f g ↦ g ∘ f⟩ a b
  obtain ⟨z,hz⟩ := (hp u).nonempty
  have hv : IsOpen {t | (t,z) ∈ R} := ho.preimage (continuous_id.prodMk continuous_const)
  obtain ⟨r,hr,hs⟩ := Metric.mem_nhds_iff.mp (hv.mem_nhds hz)
  have step (x y : ℝ) (hx : x ∈ ball u r) (hy : y ∈ ball u r) : P x y := by
    intro h
    rcases lt_or_ge x y with hxy | hxy
    · rw [Real.ball_eq_Ioo] at hs hx hy
      exact extend ho hp h hxy z fun _ ht ↦ hs (ordConnected_Ioo.out hx hy ht)
    obtain ⟨f,hf,hx⟩ := h
    exact ⟨f,hf,fun t ht ↦ hx t ⟨ht.1,ht.2.trans hxy⟩⟩
  filter_upwards [ball_mem_nhds u hr] with v hv
  exact ⟨step u v (mem_ball_self hr) hv, step v u hv (mem_ball_self hr)⟩

assert_standard_axioms selection

end TopologyByExample.FixedPointIndex.ArcAvoidance
