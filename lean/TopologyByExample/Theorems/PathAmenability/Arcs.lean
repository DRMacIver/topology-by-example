/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.MetricSpace.IsometricSMul
public import Mathlib.Topology.MetricSpace.Lipschitz
public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Tactic.Linarith

/-!
# Small arcs and interpolation along a mesh

Small Lipschitz arcs in a group with a bi-invariant metric can be concatenated by
pointwise multiplication. This gives simultaneous control of the oscillations between
successive prescribed values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology unitInterval
open scoped NNReal

namespace TopologyByExample.PathAmenability

variable {K : Type} [MetricSpace K]

/-- Pairs less than `r` apart admit Lipschitz paths staying within `d` of the first point. -/
def Arcs (K : Type) [MetricSpace K] (d r : ℝ) : Prop :=
  ∀ x y : K, dist x y < r → ∃ p : I → K, ∃ L : ℝ≥0, LipschitzWith L p ∧
    p 0 = x ∧ p 1 = y ∧ ∀ t, dist (p t) x ≤ d

/-- Nearby points can be joined by arbitrarily small Lipschitz paths. -/
def SmallArcs (K : Type) [MetricSpace K] : Prop :=
  ∀ d : ℝ, 0 < d → ∃ r : ℝ, 0 < r ∧ Arcs K d r

/-- A path stays within `d` of the `i`-th letter throughout mesh interval `i`. -/
def Follows (p : C(I, K)) (n : ℕ) (v : ℕ → K) (d : ℝ) : Prop :=
  ∀ i < n, ∀ t : I, (i : ℝ) ≤ n * t.val → n * t.val ≤ i + 1 → dist (p t) (v i) ≤ d

variable [Group K] [IsIsometricSMul K K] [IsIsometricSMul Kᵐᵒᵖ K]

private theorem append_lipschitz {L M : ℝ≥0} {p : ℝ → K} {q : I → K}
    (hp : LipschitzWith L p) (hq : LipschitzWith M q) (x : K) (n : ℕ) :
    LipschitzWith (L + M) (fun t : ℝ ↦ p t * (x⁻¹ * q (projIcc 0 1 zero_le_one (t - n)))) := by
  let a (t : ℝ) : I := projIcc 0 1 zero_le_one (t - n)
  have ha (s t : ℝ) : dist (a s) (a t) ≤ dist s t := by
    refine ((LipschitzWith.projIcc (zero_le_one : (0 : ℝ) ≤ 1)).dist_le_mul
      (s - n) (t - n)).trans ?_
    simp [Real.dist_eq]
  refine LipschitzWith.of_dist_le_mul fun s t ↦ ?_
  refine (dist_triangle _ (p t * (x⁻¹ * q (a s))) _).trans ?_
  rw [dist_mul_right, dist_mul_left, dist_mul_left, NNReal.coe_add, add_mul]
  exact add_le_add (hp.dist_le_mul _ _) ((hq.dist_le_mul _ _).trans
    (mul_le_mul_of_nonneg_left (ha s t) M.coe_nonneg))

private theorem walk {d r : ℝ} (ha : Arcs K d r) (v : ℕ → K) (n : ℕ)
    (hv : ∀ i < n, dist (v i) (v (i + 1)) < r) :
    ∃ p : ℝ → K, ∃ L : ℝ≥0, LipschitzWith L p ∧ (∀ t ≥ (n : ℝ), p t = v n) ∧
      ∀ i < n, ∀ t : ℝ, i ≤ t → t ≤ i + 1 → dist (p t) (v i) ≤ d := by
  induction n with
  | zero => exact ⟨fun _ ↦ v 0, 0, LipschitzWith.const _, fun _ _ ↦ rfl,
      fun _ hi ↦ (Nat.not_lt_zero _ hi).elim⟩
  | succ n ih =>
    obtain ⟨p, L, hp, he, hi⟩ := ih (fun i h ↦ hv i (Nat.lt_succ_of_lt h))
    obtain ⟨q, M, hq, h0, h1, hd⟩ := ha _ _ (hv n (Nat.lt_succ_self n))
    let u (t : ℝ) := p t * ((v n)⁻¹ * q (projIcc 0 1 zero_le_one (t - n)))
    have hu (t : ℝ) (ht : n ≤ t) : u t = q (projIcc 0 1 zero_le_one (t - n)) := by
      simp only [u, he t ht, mul_inv_cancel_left]
    refine ⟨u, L + M, append_lipschitz hp hq _ _, fun t ht ↦ ?_, fun i h t ht ht' ↦ ?_⟩
    · rw [Nat.cast_succ] at ht
      rw [hu t (by linarith), projIcc_of_right_le _ (by linarith)]
      exact h1
    rcases (Nat.le_of_lt_succ h).eq_or_lt with rfl | hlt
    · rw [hu t ht]
      exact hd _
    have hle : t ≤ n := ht'.trans (by exact_mod_cast hlt)
    have hz : q (projIcc 0 1 zero_le_one (t - n)) = v n := by
      rw [projIcc_of_le_left _ (sub_nonpos.mpr hle)]
      exact h0
    simp only [u, hz, inv_mul_cancel, mul_one]
    exact hi i hlt t ht ht'

/-- Interpolate a list of sufficiently small steps at unit speed in the mesh parameter,
then rescale to the unit interval. -/
theorem Arcs.interpolate {d r : ℝ} (ha : Arcs K d r) (v : ℕ → K) (n : ℕ)
    (hv : ∀ i < n, dist (v i) (v (i + 1)) < r) :
    ∃ p : C(I, K), (∃ L : ℝ≥0, LipschitzWith L p) ∧ Follows p n v d := by
  obtain ⟨p, L, hp, -, hi⟩ := walk ha v n hv
  have hs : LipschitzWith (n : ℝ≥0) (fun t : I ↦ (n : ℝ) * t.val) := by
    refine LipschitzWith.of_dist_le_mul fun s t ↦ ?_
    rw [NNReal.coe_natCast, Real.dist_eq, ← mul_sub, abs_mul, Nat.abs_cast]
    exact le_rfl
  exact ⟨⟨_, (hp.comp hs).continuous⟩, ⟨_, hp.comp hs⟩,
    fun i h t ht ht' ↦ hi i h _ ht ht'⟩

end TopologyByExample.PathAmenability
