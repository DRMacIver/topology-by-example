/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.MetricSpace.Pseudo.Constructions
public import Mathlib.Tactic.Linarith

/-!
# Matching images under two nearly open maps

If the closure of one local image meets the other image, successive
approximations on alternating sides allow one to match the images
exactly. The target only needs to be Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach

universe u v w z

/-- Each point maps into the interior of the closure of the image
of any of its neighborhoods. -/
def IsNearlyOpen {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z] (f : X → Z) : Prop :=
  ∀ x, ∀ U ∈ 𝓝 x, closure (f '' U) ∈ 𝓝 (f x)

namespace IsNearlyOpen

open Metric

variable {X : Type u} {Y : Type v} {Z : Type w} [MetricSpace X] [MetricSpace Y]
  [TopologicalSpace Z] {f : X → Z} {g : Y → Z}

theorem swap (hf : IsNearlyOpen f) {x : X} {y : Y} {r s : ℝ} (hs : 0 < s)
    (h : f x ∈ closure (g '' ball y r)) :
    ∃ b ∈ ball y r, g b ∈ closure (f '' ball x s) := by
  obtain ⟨_, hv, b, hb, rfl⟩ :=
    mem_closure_iff_nhds.mp h _ (hf x _ (ball_mem_nhds x hs))
  exact ⟨b, hb, hv⟩

theorem step (hf : IsNearlyOpen f) (hg : IsNearlyOpen g) (p : X × Y)
    {r s : ℝ} (hr : 0 < r) (hs : 0 < s) (h : f p.1 ∈ closure (g '' ball p.2 r)) :
    ∃ q : X × Y, f q.1 ∈ closure (g '' ball q.2 s) ∧ dist p q ≤ r := by
  obtain ⟨b, hb, h'⟩ := hf.swap hr h
  obtain ⟨a, ha, h''⟩ := hg.swap hs h'
  exact ⟨(a, b), h'', max_le (mem_ball'.mp ha).le (mem_ball'.mp hb).le⟩

/-- Approximate matching along a convergent sequence implies exact matching
at the limit. -/
theorem match_limit [T2Space Z] (hf : Continuous f) (hg : Continuous g)
    {p : ℕ → X × Y} {q : X × Y} (hp : Tendsto p atTop (𝓝 q))
    {r : ℕ → ℝ} (hr : Tendsto r atTop (𝓝 0))
    (h : ∀ n, f (p n).1 ∈ closure (g '' ball (p n).2 (r n))) : f q.1 = g q.2 := by
  by_contra hn
  obtain ⟨U, V, hu, hv, h₁, h₂, hd⟩ := t2_separation hn
  obtain ⟨ε, he, hs⟩ := Metric.mem_nhds_iff.mp (hg.continuousAt.preimage_mem_nhds
    (hv.mem_nhds h₂))
  have ha := ((hf.tendsto _).comp hp.fst_nhds).eventually (hu.eventually_mem h₁)
  have hb := Metric.tendsto_nhds.mp hp.snd_nhds (ε / 2) (half_pos he)
  obtain ⟨n, h₃, h₄, h₅⟩ := (ha.and (hb.and (hr.eventually (gt_mem_nhds (half_pos he))))).exists
  obtain ⟨_, hw, b, hb, rfl⟩ := mem_closure_iff_nhds.mp (h n) _ (hu.mem_nhds h₃)
  apply disjoint_left.mp hd hw
  apply hs
  exact (dist_triangle _ (p n).2 _).trans_lt
    ((add_lt_add ((mem_ball.mp hb).trans h₅) h₄).trans_eq (add_halves _))

end IsNearlyOpen

end TopologyByExample.Banach
