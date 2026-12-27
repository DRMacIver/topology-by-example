/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.GaugeBody
public import Mathlib.Analysis.Normed.Module.Ball.Pointwise
public import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Tactic.Linarith

/-!
# The stages of Davis–Figiel–Johnson–Pełczyński interpolation

Given a bounded disk W in a real normed space, use the equivalent norms
with unit balls obtained by adding a ball of radius 2⁻ⁿ to 2ⁿ W. The
original disk shrinks geometrically in these norms. Conversely, a point
in all the unit balls lies arbitrarily near suitable multiples of W.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Metric Topology
open scoped Pointwise

namespace TopologyByExample.Banach

/-- A nonempty bounded balanced convex set. -/
structure BoundedDisk (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] where
  /-- The underlying disk. -/
  carrier : Set E
  /-- The origin belongs to the disk. -/
  zero_mem : 0 ∈ carrier
  /-- The set is balanced. -/
  balanced : Balanced ℝ carrier
  /-- The set is convex. -/
  convex : Convex ℝ carrier
  /-- The set is norm bounded. -/
  bounded : Bornology.IsBounded carrier

namespace BoundedDisk

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] (W : BoundedDisk E)

/-- The n-th disk thickening used in interpolation. -/
def body (n : ℕ) : GaugeBody E where
  carrier := (2 : ℝ) ^ n • W.carrier + closedBall 0 ((1 / 2 : ℝ) ^ n)
  balanced := (W.balanced.smul _).add balanced_closedBall_zero
  convex := (W.convex.smul _).add (convex_closedBall ..)
  mem_nhds := by
    refine Filter.mem_of_superset (closedBall_mem_nhds 0
      (show 0 < (1 / 2 : ℝ) ^ n by positivity)) ?_
    intro x hx
    exact ⟨0, ⟨0, W.zero_mem, smul_zero _⟩, x, hx, zero_add _⟩
  bounded := (W.bounded.smul₀ _).add isBounded_closedBall

/-- The n-th renormed copy of the vector space. -/
abbrev Stage (n : ℕ) := (W.body n).Space

/-- The natural identification with the n-th copy. -/
abbrev stage (n : ℕ) : E ≃L[ℝ] W.Stage n := (W.body n).equiv

theorem norm_stage_le {x : E} (hx : x ∈ W.carrier) (n : ℕ) :
    ‖W.stage n x‖ ≤ (1 / 2 : ℝ) ^ n := by
  rw [stage, GaugeBody.norm_equiv]
  apply gauge_le_of_mem (by positivity)
  refine ⟨(2 : ℝ) ^ n • x, ⟨_, ⟨x, hx, rfl⟩, 0, mem_closedBall_self (by positivity), add_zero _⟩,
    ?_⟩
  dsimp only
  rw [smul_smul, ← mul_pow, one_div, inv_mul_cancel₀ (by norm_num : (2 : ℝ) ≠ 0),
    one_pow, one_smul]

/-- Approximation by a dilation of the disk, with geometric error. -/
theorem exists_approx {x : E} {n : ℕ} (h : ‖W.stage n x‖ ≤ 1) :
    ∃ y ∈ W.carrier, ‖x - (2 * (2 : ℝ) ^ n) • y‖ ≤ 2 * (1 / 2 : ℝ) ^ n := by
  have hh : ‖W.stage n ((1 / 2 : ℝ) • x)‖ < 1 := by
    rw [map_smul, norm_smul, Real.norm_of_nonneg (by positivity : (0 : ℝ) ≤ 1 / 2)]
    linarith
  rw [stage, GaugeBody.norm_equiv] at hh
  obtain ⟨_, ⟨y, hy, rfl⟩, z, hz, he⟩ :=
    setOfPred_gauge_lt_one_subset_self (W.body n).convex (mem_of_mem_nhds (W.body n).mem_nhds)
      (W.body n).absorbent hh
  have he' := congrArg ((2 : ℝ) • ·) he
  rw [smul_add, smul_smul, smul_smul, mul_one_div_cancel (by norm_num : (2 : ℝ) ≠ 0),
    one_smul] at he'
  refine ⟨y, hy, ?_⟩
  rw [← he', add_sub_cancel_left, norm_smul, Real.norm_of_nonneg zero_le_two]
  exact mul_le_mul_of_nonneg_left (mem_closedBall_zero_iff.mp hz) zero_le_two

/-- A contraction preserving the disks contracts each stage norm. -/
theorem norm_stage_map_le {W : BoundedDisk E} {D : BoundedDisk F} {L : E →ₗ[ℝ] F}
    (hL : ∀ x, ‖L x‖ ≤ ‖x‖) (h : MapsTo L W.carrier D.carrier) (x : E) (n : ℕ) :
    ‖D.stage n (L x)‖ ≤ ‖W.stage n x‖ := by
  refine GaugeBody.norm_map_le (D := W.body n) (D' := D.body n) (L := L) ?_ x
  rintro _ ⟨_, ⟨y, hy, rfl⟩, z, hz, rfl⟩
  exact ⟨_, ⟨L y, h hy, (map_smul L _ y).symm⟩, L z,
    mem_closedBall_zero_iff.mpr ((hL z).trans (mem_closedBall_zero_iff.mp hz)),
    (map_add L _ z).symm⟩

end BoundedDisk

end TopologyByExample.Banach
