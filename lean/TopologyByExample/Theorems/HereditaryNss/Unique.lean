/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Tangent
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.Sequences

/-!
# Uniqueness of coset maxima close to the identity

Two distinct maxima in one coset would determine a nonzero limiting
direction of the subgroup. The trace pairing with this direction vanishes
at both points. Taking their difference contradicts positivity.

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

/-- A secant of a pair of distinct maxima in the same coset cannot have
a nonzero limiting direction at the identity. -/
theorem peak_direction_zero {D : Subgroup U} {p q : ℕ → U}
    (hp : ∀ i, Peak D (p i)) (hq : ∀ i, Peak D (q i)) (hr : ∀ i, (p i)⁻¹ * q i ∈ D)
    (hp₁ : Tendsto p atTop (𝓝 1)) (hq₁ : Tendsto q atTop (𝓝 1))
    {s : ℕ → ℝ} (hs : ∀ i, 0 ≤ s i) {v : M}
    (hv : Tendsto (fun i ↦ s i • (((p i)⁻¹ * q i).val - 1)) atTop (𝓝 v)) : v = 0 := by
  have hd : Tendsto (fun i ↦ (p i)⁻¹ * q i) atTop (𝓝 1) := by
    simpa using hp₁.inv.mul hq₁
  have hp' : Tendsto (fun i ↦ (p i).val) atTop (𝓝 (1 : M)) :=
    (continuous_subtypeVal.tendsto (1 : U)).comp hp₁
  have hw : Tendsto (fun i ↦ s i • ((q i).val - (p i).val)) atTop (𝓝 v) := by
    have he (i : ℕ) : (p i).val * (s i • (((p i)⁻¹ * q i).val - (1 : M))) =
        s i • ((q i).val - (p i).val) := by
      rw [mul_smul_comm, mul_sub, mul_one]
      change s i • (((p i) * ((p i)⁻¹ * q i)).val - (p i).val) = _
      rw [mul_inv_cancel_left]
    rw [← funext he]
    simpa only [one_mul] using hp'.mul hv
  have hvv : value (v * v) = 0 := by
    have hl := (continuous_value.tendsto (v * v)).comp
      (hw.mul (tendsto_const_nhds (x := v)))
    have he (i : ℕ) : value ((s i • ((q i).val - (p i).val)) * v) = 0 := by
      rw [smul_mul_assoc, value_smul, sub_mul, value_sub,
        (hq i).stationary hd hr hs hv, (hp i).stationary hd hr hs hv, sub_self, mul_zero]
    exact tendsto_nhds_unique hl (show Tendsto
      (fun i ↦ value ((s i • ((q i).val - (p i).val)) * v)) atTop (𝓝 0) by
        simp_rw [he]
        exact tendsto_const_nhds)
  apply eq_zero_of_trace_nonpos
  rw [skew_direction hd hv, neg_mul, value_neg, hvv, neg_zero]

/-- Coset maxima are locally unique near the identity of a unitary group. -/
theorem unique_near_one (D : Subgroup U) :
    ∃ W ∈ 𝓝 (1 : U), ∀ p ∈ W, ∀ q ∈ W, Peak D p → Peak D q → p⁻¹ * q ∈ D → p = q := by
  let S : Set (U × U) := {z | Peak D z.1 ∧ Peak D z.2 ∧ z.1⁻¹ * z.2 ∈ D ∧ z.1 ≠ z.2}
  have hn : (1, 1) ∉ closure S := by
    intro hh
    obtain ⟨f, hf, h₁⟩ := mem_closure_iff_seq_limit.mp hh
    let A (i : ℕ) := ((f i).1⁻¹ * (f i).2).val - (1 : M)
    let s (i : ℕ) := ‖A i‖⁻¹
    let w (i : ℕ) := s i • A i
    have hw (i : ℕ) : w i ∈ Metric.sphere (0 : M) 1 := by
      rw [Metric.mem_sphere, dist_zero_right]
      have hne : A i ≠ 0 := fun he ↦ (hf i).2.2.2
        (inv_mul_eq_one.mp (Subtype.ext (sub_eq_zero.mp he)))
      simp [w, s, norm_smul, inv_mul_cancel₀ (norm_ne_zero_iff.mpr hne)]
    obtain ⟨v, hv, φ, hφ, hl⟩ := (isCompact_sphere (0 : M) 1).tendsto_subseq hw
    rw [nhds_prod_eq] at h₁
    have hz : v = 0 := peak_direction_zero
      (p := fun i ↦ (f (φ i)).1) (q := fun i ↦ (f (φ i)).2) (s := s ∘ φ)
      (fun i ↦ (hf _).1) (fun i ↦ (hf _).2.1) (fun i ↦ (hf _).2.2.1)
      (h₁.fst.comp hφ.tendsto_atTop) (h₁.snd.comp hφ.tendsto_atTop)
      (fun i ↦ inv_nonneg.mpr (norm_nonneg _)) hl
    simp [hz] at hv
  obtain ⟨P, hp, Q, hq, he⟩ := mem_nhds_prod_iff.mp (isClosed_closure.isOpen_compl.mem_nhds hn)
  exact ⟨P ∩ Q, inter_mem hp hq, fun p h₁ q h₂ h₃ h₄ h₅ ↦ by_contra fun h₆ ↦
    he (show (p, q) ∈ P ×ˢ Q from ⟨h₁.1, h₂.2⟩) (subset_closure ⟨h₃, h₄, h₅, h₆⟩)⟩

end TopologyByExample.HereditaryNss
