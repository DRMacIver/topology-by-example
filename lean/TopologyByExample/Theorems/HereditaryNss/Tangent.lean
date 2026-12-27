/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Star.Unitary
public import TopologyByExample.Theorems.HereditaryNss.Trace

/-!
# Infinitesimal directions of a unitary subgroup

Rescaled secants at the identity yield a skew-Hermitian limit. Positive
and negative directions impose matching first-order inequalities on each
maximizer of real trace. Their difference forces the real trace pairing
to vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

open Matrix
open scoped ComplexOrder Matrix.Norms.L2Operator

variable {n : Type} [Fintype n] [DecidableEq n]

local notation "M" => Matrix n n ℂ
local notation "U" => unitaryGroup n ℂ

variable {d : ℕ → unitaryGroup n ℂ} {s : ℕ → ℝ} {v : Matrix n n ℂ}

/-- Inverting the group elements negates a limiting direction. -/
theorem inverse_direction (hd : Tendsto d atTop (𝓝 1))
    (hv : Tendsto (fun i ↦ s i • ((d i).val - (1 : M))) atTop (𝓝 v)) :
    Tendsto (fun i ↦ s i • (((d i)⁻¹).val - (1 : M))) atTop (𝓝 (-v)) := by
  have he (i : ℕ) : s i • (((d i)⁻¹).val - (1 : M)) =
      -(((d i)⁻¹).val * (s i • ((d i).val - (1 : M)))) := by
    rw [mul_smul_comm, mul_sub, show ((d i)⁻¹).val * (d i).val = (1 : M) from (d i).property.1,
      mul_one, ← smul_neg, neg_sub]
  rw [funext he]
  have hi : Tendsto (fun i ↦ ((d i)⁻¹).val) atTop (𝓝 (1 : M)) :=
    (continuous_subtypeVal.tendsto (1 : U)).comp (show Tendsto (fun i ↦ (d i)⁻¹) atTop
      (𝓝 1) by simpa using hd.inv)
  simpa only [one_mul] using (hi.mul hv).neg

/-- The same operation is conjugate transpose, so the direction is skew-Hermitian. -/
theorem skew_direction (hd : Tendsto d atTop (𝓝 1))
    (hv : Tendsto (fun i ↦ s i • ((d i).val - (1 : M))) atTop (𝓝 v)) :
    vᴴ = -v := by
  refine tendsto_nhds_unique ?_ (inverse_direction hd hv)
  have hl : Tendsto (fun i ↦ (s i • ((d i).val - (1 : M)))ᴴ) atTop (𝓝 vᴴ) :=
    (show Continuous (fun A : M ↦ Aᴴ) by fun_prop).continuousAt.tendsto.comp hv
  simpa only [conjTranspose_smul, star_trivial, conjTranspose_sub, conjTranspose_one]
    using! hl

variable {D : Subgroup (unitaryGroup n ℂ)} {a : unitaryGroup n ℂ}

private theorem peak_le_zero (ha : Peak D a) (hm : ∀ i, d i ∈ D) (hs : ∀ i, 0 ≤ s i)
    (hv : Tendsto (fun i ↦ s i • ((d i).val - (1 : M))) atTop (𝓝 v)) :
    value (a.val * v) ≤ 0 := by
  have h := (continuous_value.tendsto (a.val * v)).comp
    ((tendsto_const_nhds (x := a.val)).mul hv)
  refine le_of_tendsto h (Eventually.of_forall fun i ↦ ?_)
  change value (a.val * (s i • ((d i).val - (1 : M)))) ≤ 0
  rw [mul_smul_comm, value_smul, mul_sub, mul_one, value_sub]
  exact mul_nonpos_of_nonneg_of_nonpos (hs i) (sub_nonpos.mpr (ha _ (hm i)))

/-- The trace pairing against the limiting direction vanishes at every coset maximum. -/
theorem Peak.stationary (ha : Peak D a) (hd : Tendsto d atTop (𝓝 1))
    (hm : ∀ i, d i ∈ D) (hs : ∀ i, 0 ≤ s i)
    (hv : Tendsto (fun i ↦ s i • ((d i).val - (1 : M))) atTop (𝓝 v)) :
    value (a.val * v) = 0 := by
  have hh := peak_le_zero ha (fun i ↦ D.inv_mem (hm i)) hs (inverse_direction hd hv)
  rw [mul_neg, value_neg] at hh
  exact le_antisymm (peak_le_zero ha hm hs hv) (neg_nonpos.mp hh)

end TopologyByExample.HereditaryNss
