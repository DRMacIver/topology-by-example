/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Topology.Instances.ENNReal.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Local accumulation of a null family

For a family of bounded sets with only finitely many large members
at each scale, accumulation at a point is witnessed by arbitrarily
small members whose whole closures lie in the given neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Metric Set Topology

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] {𝒜 : Set (Set X)} {x : X}

/-- At a point approached by infinitely many members of a null family,
infinitely many have their closures inside any given neighbourhood. -/
theorem infinite_closure_subset_of_null_family
    (hb : ∀ A ∈ 𝒜, Bornology.IsBounded A)
    (hf : ∀ ε > 0, {A ∈ 𝒜 | ε ≤ diam A}.Finite)
    (hx : ∀ U ∈ 𝓝 x, {A ∈ 𝒜 | (A ∩ U).Nonempty}.Infinite)
    {V : Set X} (hv : V ∈ 𝓝 x) :
    {A ∈ 𝒜 | closure A ⊆ V}.Infinite := by
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp hv
  have ht := hx (ball x (r / 2)) (ball_mem_nhds _ (half_pos hr))
  apply (ht.sdiff (hf (r / 2) (half_pos hr))).mono
  rintro A ⟨⟨ha, y, hy, hy'⟩, h⟩
  have hd : diam A < r / 2 := lt_of_not_ge fun he ↦ h ⟨ha, he⟩
  refine ⟨ha, fun z hz ↦ hsub (mem_ball.mpr ?_)⟩
  have hzy := dist_le_diam_of_mem (hb A ha).closure hz (subset_closure hy)
  rw [diam_closure] at hzy
  linarith [dist_triangle z y x, mem_ball.mp hy']

end TopologyByExample
