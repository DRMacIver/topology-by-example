/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.BoundedAction
public import Mathlib.Analysis.InnerProductSpace.ProdL2
import Mathlib.Analysis.Normed.Module.RCLike.Real

/-!
# A convex set for smoothing invariant vectors

Let U be an isometric action of an additive space and R an isometric
action of a second group. Given an R-fixed vector v, consider pairs
(z,r) with r nonnegative such that every vector U(t)R(g)z is close
to v up to a specified quadratic error in t and a linear error in r.
This closed convex set is R-invariant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open WithLp Set

namespace TopologyByExample.Banach.OrbitSmoothing

variable {G K V : Type*} [Group G] [TopologicalSpace G]
  [NormedAddCommGroup K] [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- A quadratic bound with a positive constant term controls orbit displacements. -/
theorem exists_quadratic_bound (U : IsometricRepresentation K V) (v : V)
    {ε : ℝ} (hε : 0 < ε) : ∃ C : ℝ, 0 ≤ C ∧ ∀ x, ‖U.act x v - v‖ ≤ ε + C * ‖x‖ ^ 2 := by
  have h := (U.continuous_act v).continuousAt (x := 0)
  obtain ⟨δ, hδ, hd⟩ := Metric.continuousAt_iff.mp h ε hε
  refine ⟨2 * ‖v‖ / δ ^ 2, by positivity, fun x ↦ ?_⟩
  rcases lt_or_ge ‖x‖ δ with hx | hx
  · have he := hd (x := x) (by rwa [dist_zero_right])
    rw [U.zero_act, dist_eq_norm] at he
    exact he.le.trans (le_add_of_nonneg_right (by positivity))
  · apply le_add_of_nonneg_of_le hε.le
    refine (norm_sub_le ..).trans ?_
    rw [U.norm_act, ← two_mul, div_mul_eq_mul_div, le_div_iff₀ (by positivity)]
    gcongr

/-- Quadratic constraints for every translate of an orbit. -/
def admissible (U : IsometricRepresentation K V) (R : StrongLinearAction G V)
    (v : V) (ε C a : ℝ) : Set (WithLp 2 (V × ℝ)) :=
  {z | 0 ≤ z.snd ∧ ∀ g t, ‖U.act t (R.act g z.fst) - v‖ ≤ ε + C * ‖t‖ ^ 2 + a * z.snd}

variable {U : IsometricRepresentation K V} {R : StrongLinearAction G V}
  {v : V} {ε C a : ℝ} {z : WithLp 2 (V × ℝ)}

theorem isClosed_admissible : IsClosed (admissible U R v ε C a) := by
  simp only [admissible, ofPred_and, ofPred_forall]
  exact (isClosed_le continuous_const (WithLp.continuous_snd 2 V ℝ)).inter
    (isClosed_iInter fun g ↦ isClosed_iInter fun t ↦ isClosed_le
      (((U.act t).continuous.comp ((R.act g).continuous.comp
        (WithLp.continuous_fst 2 V ℝ))).sub continuous_const).norm
      (continuous_const.add (continuous_const.mul (WithLp.continuous_snd 2 V ℝ))))

theorem convex_admissible : Convex ℝ (admissible U R v ε C a) := by
  intro x hx y hy c d hc hd h
  refine ⟨?_, fun g t ↦ ?_⟩
  · simp only [add_snd, smul_snd, smul_eq_mul]
    exact add_nonneg (mul_nonneg hc hx.1) (mul_nonneg hd hy.1)
  simp only [add_fst, smul_fst, add_snd, smul_snd, map_add, map_smul, smul_eq_mul]
  have he (u w : V) : c • u + d • w - v = c • (u - v) + d • (w - v) := by
    rw [smul_sub, smul_sub, ← add_sub_add_comm, ← add_smul, h, one_smul]
  rw [he]
  refine (norm_add_le ..).trans ?_
  rw [norm_smul_of_nonneg hc, norm_smul_of_nonneg hd]
  refine (add_le_add (mul_le_mul_of_nonneg_left (hx.2 g t) hc)
    (mul_le_mul_of_nonneg_left (hy.2 g t) hd)).trans_eq ?_
  linear_combination (ε + C * ‖t‖ ^ 2) * h

/-- The admissible set is invariant under the second action. -/
theorem act_mem (hz : z ∈ admissible U R v ε C a) (g : G) :
    toLp 2 (R.act g z.fst, z.snd) ∈ admissible U R v ε C a := by
  refine ⟨hz.1, fun h t ↦ ?_⟩
  simpa only [toLp_fst, toLp_snd, R.mul_act] using hz.2 (h * g) t

end TopologyByExample.Banach.OrbitSmoothing
