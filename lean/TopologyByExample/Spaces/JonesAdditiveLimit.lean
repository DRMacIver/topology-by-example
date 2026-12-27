/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveTails

/-!
# The limit motion preserves all marked fibres

Summing both displacements gives a motion within the allowance
of every stage. The derivative estimates ensure pointwise convergence
of the vertical action too, so every marked fibre keeps its action.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open BernsteinGroup JonesGraph

theorem Step.symm {c : ℝ} {m e : Motion} (h : Step c m e) : Step c e m := by
  constructor
  · simpa using h.axis.scale (-1)
  simpa using h.bias.scale (-1)

namespace Stage

variable {D E : Set Plane} {s : ℕ → Stage D E}

theorem within (h : ∀ n, Next (s n) (s (n + 1))) :
    ∃ e, ∀ n, Step (s n).τ (s n).m e := by
  obtain ⟨u, hu, hu'⟩ := all_tails h (g := fun n ↦ (s n).m.h) (fun n ↦ (h n).step.axis)
  obtain ⟨v, hv, hv'⟩ := all_tails h (g := fun n ↦ (s n).m.b) (fun n ↦ (h n).step.bias)
  obtain ⟨e, -, he, -, hb⟩ := Motion.grow (s 0).estimate
    (by rw [sub_add_cancel]) hu hv
  refine ⟨e, fun n ↦ ⟨?_, ?_⟩⟩
  · simpa only [he] using hu' n
  simpa only [hb] using hv' n

theorem persists (h : ∀ n, Next (s n) (s (n + 1))) {n i : ℕ} (hi : n ≤ i) :
    (s n).K ⊆ (s i).K ∧ Motion.Keeps (Prod.fst '' (s n).K) (s n).m (s i).m := by
  induction hi with
  | refl => exact ⟨Subset.refl _, fun _ _ ↦ rfl⟩
  | @step i _ ih =>
    exact ⟨ih.1.trans (h i).superset,
      fun p hp ↦ ((h i).keeps p (image_mono ih.1 hp)).trans (ih.2 p hp)⟩

theorem converges (h : ∀ n, Next (s n) (s (n + 1))) {e : Motion}
    (he : ∀ n, Step (s n).τ (s n).m e) (p : Plane) :
    Tendsto (fun i ↦ (s i).m.skew p) atTop (𝓝 (e.skew p)) := by
  have hs (n) := (he n).symm
  have ht := vanishes h
  have hp : Tendsto (fun _ : ℕ ↦ p.1) atTop (𝓝 p.1) := tendsto_const_nhds
  exact (Step.axis_limit hs ht hp).prodMk_nhds
    (((Step.slope_limit hs ht hp).mul_const p.2).add (Step.bias_limit hs ht hp))

theorem limit (h : ∀ n, Next (s n) (s (n + 1))) :
    ∃ e, ∀ n, Step (s n).τ (s n).m e ∧ Motion.Keeps (Prod.fst '' (s n).K) (s n).m e := by
  obtain ⟨e, he⟩ := within h
  refine ⟨e, fun n ↦ ⟨he n, fun p hp ↦ ?_⟩⟩
  refine tendsto_nhds_unique_of_eventuallyEq (converges h he p) tendsto_const_nhds ?_
  filter_upwards [eventually_ge_atTop n] with i hi using (persists h hi).2 p hp

end Stage

end TopologyByExample.JonesAdditive
