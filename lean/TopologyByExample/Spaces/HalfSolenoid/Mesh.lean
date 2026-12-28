/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Separation

/-!
# Circle maps with arbitrarily small fibres

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

/-- A compatible metric for measuring the mesh of the circle maps. -/
local instance : MetricSpace Space := metrizableSpaceMetric Space

theorem small_mesh (ε : ℝ) (hε : 0 < ε) :
    ∃ n : ℕ, ∀ p q, charAt (n + 1) (adjust n p) = charAt (n + 1) (adjust n q) →
      dist (collapse p) (collapse q) < ε := by
  by_contra! h
  choose a b he hd using h
  obtain ⟨⟨p, q⟩, u, hu, ht⟩ := SeqCompactSpace.tendsto_subseq (fun n ↦ (a n, b n))
  have ha : Tendsto (a ∘ u) atTop (𝓝 p) := continuous_fst.continuousAt.tendsto.comp ht
  have hb : Tendsto (b ∘ u) atTop (𝓝 q) := continuous_snd.continuousAt.tendsto.comp ht
  have h' := equal_limit hu.tendsto_atTop ha hb (fun n ↦ he (u n))
  have hlim := (continuous_collapse.continuousAt.tendsto.comp ha).dist
    (continuous_collapse.continuousAt.tendsto.comp hb)
  have hle := le_of_tendsto_of_tendsto tendsto_const_nhds hlim
    (Eventually.of_forall (fun n ↦ hd (u n)))
  rw [h', dist_self] at hle
  exact hε.not_ge hle

theorem circle_like (ε : ℝ) (hε : 0 < ε) :
    ∃ f : Space → Circle, Continuous f ∧ Surjective f ∧
      ∀ z : Circle, ∀ p q, f p = z → f q = z → dist p q < ε := by
  obtain ⟨n, hn⟩ := small_mesh ε hε
  obtain ⟨f, hs, he⟩ := approx_map n
  refine ⟨f, f.continuous, hs, fun z x y ↦ ?_⟩
  obtain ⟨p, rfl⟩ := collapse_onto x
  obtain ⟨q, rfl⟩ := collapse_onto y
  intro hx hy
  exact hn p q (by rw [← he, ← he, hx, hy])

end TopologyByExample.HalfSolenoid
