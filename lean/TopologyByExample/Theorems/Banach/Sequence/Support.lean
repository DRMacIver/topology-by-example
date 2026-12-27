/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Clarkson
public import TopologyByExample.Theorems.Banach.Sequence.Convergence

/-!
# Disjoint supports in real ℓᵖ sums

The norm detects disjointness for every finite exponent except two.
The argument sums the scalar equality criterion over any index set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach

open scoped lp ENNReal

variable {ι κ : Type*} {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- Equality in the scalar Clarkson bound holds coordinatewise precisely
when the vectors have disjoint supports. -/
theorem lp_clarkson_eq_iff (hp : p ≠ ∞) (h₂ : p ≠ 2) (x y : ℓ^p(ι, ℝ)) :
    ‖x + y‖ ^ p.toReal + ‖x - y‖ ^ p.toReal =
      2 * (‖x‖ ^ p.toReal + ‖y‖ ^ p.toReal) ↔ ∀ i, x i * y i = 0 := by
  have hr := toReal_pos_of_ne_top hp
  have hr₂ : p.toReal ≠ 2 := fun he ↦ h₂ ((ENNReal.toReal_eq_toReal_iff' hp
    (by simp : (2 : ℝ≥0∞) ≠ ∞)).mp (by simpa using he))
  let u (i : ι) := |x i + y i| ^ p.toReal + |x i - y i| ^ p.toReal
  let v (i : ι) := 2 * (|x i| ^ p.toReal + |y i| ^ p.toReal)
  have hu : HasSum u (‖x + y‖ ^ p.toReal + ‖x - y‖ ^ p.toReal) := by
    simpa only [Real.norm_eq_abs, lp.coeFn_add, lp.coeFn_sub, Pi.add_apply, Pi.sub_apply] using
      (lp.hasSum_norm hr (x + y)).add (lp.hasSum_norm hr (x - y))
  have hv : HasSum v (2 * (‖x‖ ^ p.toReal + ‖y‖ ^ p.toReal)) := by
    simpa only [Real.norm_eq_abs] using ((lp.hasSum_norm hr x).add (lp.hasSum_norm hr y)).mul_left 2
  have he (i : ι) (h : x i * y i = 0) : u i = v i := clarkson_eq_of_mul_eq_zero hr h
  constructor
  · intro h i
    by_contra hi
    rcases hr₂.lt_or_gt with hlt | hgt
    · have hle : u ≤ v := fun j ↦ (eq_or_ne (x j * y j) 0).elim
        (fun hj ↦ (he j hj).le) (fun hj ↦ (strict_clarkson_lt hr hlt hj).le)
      exact (hasSum_lt hle (i := i) (strict_clarkson_lt hr hlt hi) hu hv).ne h
    · have hle : v ≤ u := fun j ↦ (eq_or_ne (x j * y j) 0).elim
        (fun hj ↦ (he j hj).ge) (fun hj ↦ (strict_clarkson_gt hgt hj).le)
      exact (hasSum_lt hle (i := i) (strict_clarkson_gt hgt hi) hv hu).ne h.symm
  · intro h
    rw [show u = v from funext fun i ↦ he i (h i)] at hu
    exact hu.unique hv

/-- Real ℓᵖ linear isometric embeddings preserve and reflect disjoint supports. -/
theorem lp_disjoint_iff (hp : p ≠ ∞) (h₂ : p ≠ 2)
    (T : ℓ^p(ι, ℝ) →ₗᵢ[ℝ] ℓ^p(κ, ℝ)) (x y : ℓ^p(ι, ℝ)) :
    (∀ j, T x j * T y j = 0) ↔ ∀ i, x i * y i = 0 := by
  rw [← lp_clarkson_eq_iff hp h₂, ← lp_clarkson_eq_iff hp h₂,
    ← map_add, ← map_sub, T.norm_map, T.norm_map, T.norm_map, T.norm_map]

end TopologyByExample.Banach
