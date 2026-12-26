/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.Compact
import Mathlib.Tactic.Linarith

/-!
# Uniform lower bounds just outside a sublevel set

A strict inequality on a frontier persists throughout a thin outer
layer when the defining function has a compact sublevel set. This works
even when the inequality fails at interior points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- A continuous function bounded strictly below on the frontier of
`{x | P x ≤ 0}` has a common lower bound with the same strict inequality
at all sufficiently small positive levels of `P`. -/
theorem exists_lt_lowerBound_of_frontier {X : Type*} [TopologicalSpace X]
    {K : Set X} {P g : X → ℝ} {a r : ℝ} (hP : Continuous P)
    (hz : ∀ x, x ∈ K ↔ P x ≤ 0) (hr : 0 < r) (hk : IsCompact {x | P x ≤ r})
    (hg : Continuous g) (hf : ∀ x ∈ frontier K, a < g x) :
    ∃ b > a, ∃ δ > 0, ∀ x, P x ∈ Ioc 0 δ → b ≤ g x := by
  have hc := hk.inter_right (isOpen_interior (s := K)).isClosed_compl
  have h : ∀ x ∈ {x | P x ≤ r} ∩ (interior K)ᶜ, a < max (g x) (a + P x) := by
    intro x hx
    rcases le_or_gt (P x) 0 with hp | hp
    · exact (hf x ⟨subset_closure ((hz x).mpr hp), hx.2⟩).trans_le (le_max_left _ _)
    · exact (lt_add_of_pos_right _ hp).trans_le (le_max_right _ _)
  obtain ⟨b, hb, h'⟩ := hc.exists_forall_le' (hg.max (continuous_const.add hP)).continuousOn h
  refine ⟨b, hb, min r ((b - a) / 2), lt_min hr (half_pos (sub_pos.mpr hb)), ?_⟩
  intro x hx
  have hnk : x ∉ K := fun h ↦ hx.1.not_ge ((hz x).mp h)
  have hxc : x ∈ {x | P x ≤ r} ∩ (interior K)ᶜ :=
    ⟨hx.2.trans (min_le_left _ _), fun h ↦ hnk (interior_subset h)⟩
  have h₁ : a + P x < b := by linarith [hx.2.trans (min_le_right _ _)]
  exact (le_max_iff.mp (h' x hxc)).resolve_right h₁.not_ge

end TopologyByExample
