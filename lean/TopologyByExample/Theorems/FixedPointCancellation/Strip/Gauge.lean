/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.UnitInterval
public import Mathlib.Analysis.Normed.Module.Ball.Pointwise

/-!
# A single increasing bound for all transverse errors

At radius t take the uniform norm over the horizontal interval and the
ball of radius t. Adding t makes the bound strictly increasing and the
error estimate strict at every positive radius.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {ν : ℝ → ℝ}

open scoped Pointwise

/-- A continuous increasing change of radius that never decreases
a positive radius and fixes the nonpositive half-line. -/
structure Gauge (ν : ℝ → ℝ) : Prop where
  /-- Joint continuity will include the axis. -/
  continuous : Continuous ν
  /-- Strict increase makes the radial changes injective. -/
  strict : StrictMono ν
  /-- Continue by the identity on the other half-line. -/
  nonpos : ∀ t ≤ 0, ν t = t
  /-- No contraction. -/
  le : ∀ t, t ≤ ν t

theorem Gauge.zero (h : Gauge ν) : ν 0 = 0 := h.nonpos _ le_rfl

theorem Gauge.nonneg (h : Gauge ν) {t : ℝ} (ht : 0 ≤ t) : 0 ≤ ν t := ht.trans (h.le t)

variable {E F : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  [NormedAddCommGroup F] {f : ℝ × E → F}

/-- Dominate an error vanishing along the horizontal interval. -/
theorem gauge_error (hf : Continuous f) (h₀ : ∀ s : I, f (s, 0) = 0) :
    ∃ ν : ℝ → ℝ, Gauge ν ∧
      ∀ (s : I) (x : E), x ≠ 0 → ‖f (s, x)‖ < ν ‖x‖ := by
  let B := closedBall (0 : E) 1
  have : CompactSpace B := isCompact_iff_compactSpace.mp (isCompact_closedBall _ _)
  let g : C(ℝ × I × B, F) :=
    ⟨fun p ↦ f (p.2.1, max p.1 0 • p.2.2.val), by fun_prop⟩
  have hbound (t : ℝ) (s : I) (x : E) (hx : ‖x‖ ≤ max t 0) :
      ‖f (s, x)‖ ≤ ‖g.curry t‖ := by
    have hm : x ∈ max t 0 • closedBall (0 : E) 1 := by
      rwa [smul_unitClosedBall_of_nonneg (le_max_right t 0), mem_closedBall_zero_iff]
    obtain ⟨y, hy, rfl⟩ := hm
    exact (g.curry t).norm_coe_le_norm (s, ⟨y, hy⟩)
  have hmono : Monotone fun t ↦ ‖g.curry t‖ := by
    intro s t hst
    refine ((g.curry s).norm_le (norm_nonneg _)).mpr fun p ↦ hbound t _ _ ?_
    have hp := mem_closedBall_zero_iff.mp p.2.property
    rw [norm_smul, Real.norm_of_nonneg (le_max_right s 0)]
    exact (mul_le_of_le_one_right (le_max_right s 0) hp).trans (max_le_max_right _ hst)
  refine ⟨fun t ↦ t + ‖g.curry t‖, ⟨continuous_id.add g.curry.continuous.norm,
    fun _ _ h ↦ add_lt_add_of_lt_of_le h (hmono h.le), fun t ht ↦ ?_,
    fun t ↦ le_add_of_nonneg_right (norm_nonneg _)⟩, fun s x hx ↦ ?_⟩
  · have hz : g.curry t = 0 := by
      ext p
      change f (p.1, max t 0 • p.2.val) = 0
      rw [max_eq_right ht, zero_smul, h₀]
    rw [hz, norm_zero, add_zero]
  exact (hbound ‖x‖ s x (le_max_left _ _)).trans_lt
    (lt_add_of_pos_left _ (norm_pos_iff.mpr hx))

end TopologyByExample.FixedPointIndex.Cancellation
