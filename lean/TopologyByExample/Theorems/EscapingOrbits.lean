/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundedOrbits
public import Mathlib.Analysis.Normed.Field.Basic
public import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Escaping orbits in power coordinates

A map defined outside the unit ball which intertwines a power and a dynamical
system carries every point of that region to an escaping orbit, provided the
map itself tends to infinity at infinity. Injectivity is unnecessary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Bornology

namespace TopologyByExample

variable {X : Type*} [Bornology X] {f : X → X}

/-- An escaping orbit cannot be bounded. -/
theorem notMem_boundedOrbitSet_of_tendsto {x : X}
    (h : Tendsto (fun n : ℕ ↦ f^[n] x) atTop (cobounded X)) :
    x ∉ boundedOrbitSet f := by
  intro hx
  obtain ⟨n, hn⟩ := (h.eventually (isBounded_def.mp hx)).exists
  exact hn ⟨n, rfl⟩

/-- A positive escape rate which grows geometrically along the orbit
forces escape to infinity. Only continuity on compact sets is used. -/
theorem tendsto_iterate_of_escape_rate {Y : Type*} [PseudoMetricSpace Y] [ProperSpace Y]
    {g : Y → Y} {P : Y → ℝ} {y : Y} {D : ℝ} (hp : Continuous P) (hd : 1 < D)
    (he : ∀ n : ℕ, P (g^[n] y) = D ^ n * P y) (hy : 0 < P y) :
    Tendsto (fun n : ℕ ↦ g^[n] y) atTop (cobounded Y) := by
  apply (Metric.tendsto_dist_right_atTop_iff y).mp
  refine tendsto_atTop.2 fun r ↦ ?_
  obtain ⟨M, hM⟩ := (isCompact_closedBall y r).bddAbove_image hp.continuousOn
  have ht := (tendsto_pow_atTop_atTop_of_one_lt hd).const_mul_atTop hy
  filter_upwards [ht.eventually_gt_atTop M] with n hn
  apply le_of_not_gt
  intro h
  have hl := hM (mem_image_of_mem P (Metric.mem_closedBall.mpr h.le))
  rw [he, mul_comm] at hl
  exact hn.not_ge hl

variable {𝕜 : Type*} [NormedField 𝕜] {w : 𝕜} {d : ℕ}

/-- Iterating a power of degree at least two sends points outside the unit
ball to infinity. -/
theorem tendsto_pow_pow_cobounded (hd : 1 < d) (hw : 1 < ‖w‖) :
    Tendsto (fun n : ℕ ↦ w ^ (d ^ n)) atTop (cobounded 𝕜) := by
  rw [← tendsto_norm_atTop_iff_cobounded]
  simp only [norm_pow]
  exact (tendsto_pow_atTop_atTop_of_one_lt hw).comp (tendsto_pow_atTop_atTop_of_one_lt hd)

/-- Escape in a coordinate in which the dynamics becomes a power. -/
theorem tendsto_iterate_of_power_coordinates {φ : 𝕜 → X}
    (hd : 1 < d) (he : ∀ z, 1 < ‖z‖ → f (φ z) = φ (z ^ d))
    (hφ : Tendsto φ (cobounded 𝕜) (cobounded X)) (hw : 1 < ‖w‖) :
    Tendsto (fun n : ℕ ↦ f^[n] (φ w)) atTop (cobounded X) := by
  have hi (n : ℕ) : f^[n] (φ w) = φ (w ^ (d ^ n)) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [iterate_succ_apply', ih, pow_succ, pow_mul, he]
      rw [norm_pow]
      exact one_lt_pow₀ hw (pow_ne_zero _ (zero_lt_one.trans hd).ne')
  simp only [hi]
  exact hφ.comp (tendsto_pow_pow_cobounded hd hw)

/-- Over every normed field, the bounded orbit set of a power of degree at
least two is the closed unit ball. -/
theorem boundedOrbitSet_pow (𝕜 : Type*) [NormedField 𝕜] (hd : 1 < d) :
    boundedOrbitSet (fun z : 𝕜 ↦ z ^ d) = Metric.closedBall 0 1 := by
  apply Subset.antisymm
  · intro z hz
    rw [Metric.mem_closedBall, dist_zero_right]
    exact le_of_not_gt fun h ↦ notMem_boundedOrbitSet_of_tendsto
      (tendsto_iterate_of_power_coordinates (f := fun z : 𝕜 ↦ z ^ d) (φ := id) hd
        (fun _ _ ↦ rfl) tendsto_id h) hz
  · apply subset_boundedOrbitSet Metric.isBounded_closedBall
    intro z hz
    rw [Metric.mem_closedBall, dist_zero_right] at hz ⊢
    rw [norm_pow]
    exact pow_le_one₀ (norm_nonneg _) hz

end TopologyByExample
