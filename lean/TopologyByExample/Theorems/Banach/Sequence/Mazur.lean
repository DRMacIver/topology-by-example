/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Convergence
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Mazur homeomorphisms between ℓᵖ sums

Raise each coordinate norm to the power `p/q`, keeping its direction. The sum
of q-th powers in the target equals the sum of p-th powers in the source.
The norm graph criterion gives continuity, even at points with zero coordinates.
There is no separability or completeness assumption on the summands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Filter Topology
open scoped ENNReal

namespace TopologyByExample.Banach

section Radial

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {a b : ℝ}

/-- Raise the norm to a real power, keeping the direction. Fix the origin. -/
def radialPower (a : ℝ) (v : V) : V := ‖v‖ ^ (a - 1) • v

@[simp]
theorem radialPower_zero (a : ℝ) : radialPower a (0 : V) = 0 := smul_zero _

/-- Positive powers send a vector of norm `r` to a vector of norm `r ^ a`. -/
theorem norm_radialPower (ha : 0 < a) (v : V) :
    ‖radialPower a v‖ = ‖v‖ ^ a := by
  by_cases hv : v = 0
  · rw [hv, radialPower_zero, norm_zero, Real.zero_rpow ha.ne']
  have hn := norm_ne_zero_iff.mpr hv
  rw [radialPower, norm_smul, Real.norm_of_nonneg (Real.rpow_nonneg (norm_nonneg _) _),
    Real.rpow_sub_one hn, div_mul_cancel₀ _ hn]

/-- The radial power map is continuous for each positive exponent. -/
theorem continuous_radialPower (ha : 0 < a) : Continuous (radialPower (V := V) a) := by
  refine continuous_iff_continuousAt.mpr fun v ↦ ?_
  by_cases hv : v = 0
  · rw [hv, ContinuousAt, radialPower_zero, tendsto_zero_iff_norm_tendsto_zero]
    simp only [norm_radialPower ha]
    exact (continuous_norm.tendsto' (0 : V) 0 norm_zero).rpow_const_nhds_zero ha
  exact (continuousAt_id.norm.rpow_const (Or.inl (norm_ne_zero_iff.mpr hv))).smul
    continuousAt_id

/-- Composition of radial power maps multiplies their exponents. -/
theorem radialPower_radialPower (ha : 0 < a) (b : ℝ) (v : V) :
    radialPower b (radialPower a v) = radialPower (a * b) v := by
  by_cases hv : v = 0
  · rw [hv, radialPower_zero, radialPower_zero, radialPower_zero]
  rw [radialPower, norm_radialPower ha, radialPower, smul_smul,
    ← Real.rpow_mul (norm_nonneg _), ← Real.rpow_add (norm_pos_iff.mpr hv),
    show a * (b - 1) + (a - 1) = a * b - 1 by ring]
  rfl

@[simp]
theorem radialPower_one (v : V) : radialPower 1 v = v := by
  rw [radialPower, sub_self, Real.rpow_zero, one_smul]

/-- Powers with reciprocal exponents are inverse homeomorphisms. -/
def radialPowerHomeomorph (ha : 0 < a) : V ≃ₜ V where
  toFun := radialPower a
  invFun := radialPower a⁻¹
  left_inv v := by rw [radialPower_radialPower ha, mul_inv_cancel₀ ha.ne', radialPower_one]
  right_inv v := by
    rw [radialPower_radialPower (inv_pos.mpr ha), inv_mul_cancel₀ ha.ne', radialPower_one]
  continuous_toFun := continuous_radialPower ha
  continuous_invFun := continuous_radialPower (inv_pos.mpr ha)

end Radial

variable {ι : Type*} {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]
  [∀ i, NormedSpace ℝ (E i)] {p q r : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)] [Fact (1 ≤ r)]

/-- The Mazur map sends each vector to the one with the same directions and
the same individual contributions to the sum defining the powered norm. -/
def mazurMap (hp : p ≠ ∞) (hq : q ≠ ∞) (x : lp E p) : lp E q :=
  ⟨fun i ↦ radialPower (p.toReal / q.toReal) (x i), by
    have hp' := toReal_pos_of_ne_top hp
    have hq' := toReal_pos_of_ne_top hq
    apply memℓp_gen
    simp only [norm_radialPower (div_pos hp' hq'), ← Real.rpow_mul (norm_nonneg _),
      div_mul_cancel₀ _ hq'.ne']
    exact (lp.memℓp x).summable hp'⟩

/-- The Mazur map raises the full norm to the same power as each coordinate norm. -/
theorem norm_mazurMap (hp : p ≠ ∞) (hq : q ≠ ∞) (x : lp E p) :
    ‖mazurMap hp hq x‖ = ‖x‖ ^ (p.toReal / q.toReal) := by
  have hp' := toReal_pos_of_ne_top hp
  have hq' := toReal_pos_of_ne_top hq
  rw [← Real.rpow_left_inj (norm_nonneg _) (Real.rpow_nonneg (norm_nonneg _) _) hq'.ne',
    ← Real.rpow_mul (norm_nonneg _), div_mul_cancel₀ _ hq'.ne',
    lp.norm_rpow_eq_tsum hq', lp.norm_rpow_eq_tsum hp']
  exact tsum_congr fun i ↦ by
    change ‖radialPower _ _‖ ^ _ = _
    rw [norm_radialPower (div_pos hp' hq'), ← Real.rpow_mul (norm_nonneg _),
      div_mul_cancel₀ _ hq'.ne']

/-- The Mazur map is continuous on the whole ℓᵖ sum. -/
theorem continuous_mazurMap (hp : p ≠ ∞) (hq : q ≠ ∞) :
    Continuous (mazurMap (E := E) hp hq) := by
  have h := div_pos (toReal_pos_of_ne_top hp) (toReal_pos_of_ne_top hq)
  refine (continuous_lp_iff hq).mpr ⟨fun i ↦ (continuous_radialPower h).comp
    (lp.evalCLM ℝ E p i).continuous, ?_⟩
  simp only [norm_mazurMap]
  exact continuous_norm.rpow_const fun _ ↦ Or.inr h.le

/-- Changing the exponent in two steps gives the same map as changing it directly. -/
theorem mazurMap_mazurMap (hp : p ≠ ∞) (hq : q ≠ ∞) (hr : r ≠ ∞) (x : lp E p) :
    mazurMap hq hr (mazurMap hp hq x) = mazurMap hp hr x := by
  have hq' := toReal_pos_of_ne_top hq
  apply lp.ext
  funext i
  change radialPower _ (radialPower _ _) = radialPower _ _
  rw [radialPower_radialPower (div_pos (toReal_pos_of_ne_top hp) hq'),
    div_mul_div_cancel₀ hq'.ne']

@[simp]
theorem mazurMap_self (hp : p ≠ ∞) (x : lp E p) : mazurMap hp hp x = x := by
  apply lp.ext
  funext i
  change radialPower _ _ = _
  rw [div_self (toReal_pos_of_ne_top hp).ne', radialPower_one]

/-- The Mazur homeomorphism between ℓᵖ and ℓᵠ sums of the same family of normed spaces. -/
def mazur (hp : p ≠ ∞) (hq : q ≠ ∞) : lp E p ≃ₜ lp E q where
  toFun := mazurMap hp hq
  invFun := mazurMap hq hp
  left_inv x := by rw [mazurMap_mazurMap, mazurMap_self]
  right_inv y := by rw [mazurMap_mazurMap, mazurMap_self]
  continuous_toFun := continuous_mazurMap hp hq
  continuous_invFun := continuous_mazurMap hq hp

/-- The formula for a coordinate of the Mazur homeomorphism. -/
theorem mazur_apply (hp : p ≠ ∞) (hq : q ≠ ∞) (x : lp E p) (i : ι) :
    mazur hp hq x i = radialPower (p.toReal / q.toReal) (x i) := rfl

/-- Formula for the norm under the Mazur homeomorphism. -/
theorem norm_mazur (hp : p ≠ ∞) (hq : q ≠ ∞) (x : lp E p) :
    ‖mazur hp hq x‖ = ‖x‖ ^ (p.toReal / q.toReal) := norm_mazurMap hp hq x

@[simp]
theorem mazur_symm (hp : p ≠ ∞) (hq : q ≠ ∞) :
    (mazur (E := E) hp hq).symm = mazur hq hp := rfl

end TopologyByExample.Banach
