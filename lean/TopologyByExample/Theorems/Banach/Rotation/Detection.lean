/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Join

/-!
# Simultaneous lower bounds for splitting projections

For given z, consider projections for which the image of z has norm at
least one. On a dense open set of x the images of x under all these
projections have norms bounded away from zero. Density requires the
projections to commute.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation.Splits

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {p : ℝ}

/-- A uniform lower bound for the images under the projections detected by z. -/
def detecting (p : ℝ) (z : E) : Set E :=
  {x | ∃ d : ℝ, 0 < d ∧ ∀ P : E →ₗ[ℝ] E, Splits (energy p) P → 1 ≤ ‖P z‖ → d ≤ ‖P x‖}

theorem isOpen_detecting (hp : 0 < p) (z : E) : IsOpen (detecting p z) := by
  refine Metric.isOpen_iff.mpr ?_
  rintro x ⟨d, hd, h⟩
  refine ⟨d / 2, half_pos hd, fun y hy ↦ ⟨d / 2, half_pos hd, fun P hP hz ↦ ?_⟩⟩
  rw [Metric.mem_ball, dist_eq_norm] at hy
  have hs := (hP.contract hp (y - x)).trans hy.le
  rw [map_sub] at hs
  linarith [h P hP hz, norm_sub_norm_le (P x) (P y), norm_sub_rev (P y) (P x)]

private theorem near_sup (hp : 0 < p) (x z : E) {r : ℝ} (hr : 0 < r) :
    ∃ P : E →ₗ[ℝ] E, Splits (energy p) P ∧ ‖P x‖ < r ∧
      ∀ Q : E →ₗ[ℝ] E, Splits (energy p) Q → ‖Q x‖ < r →
        energy p (Q z) < energy p (P z) + (1 / 2 : ℝ) ^ p := by
  let A : Set ℝ := {a | ∃ P : E →ₗ[ℝ] E, Splits (energy p) P ∧ ‖P x‖ < r ∧ energy p (P z) = a}
  have hn : A.Nonempty :=
    ⟨_, 0, Splits.zero (energy_zero hp), by simpa using hr, rfl⟩
  have hb : BddAbove A := by
    refine ⟨energy p z, ?_⟩
    rintro _ ⟨P, hP, -, rfl⟩
    exact Real.rpow_le_rpow (norm_nonneg _) (hP.contract hp z) hp.le
  obtain ⟨_, ⟨P, hP, hPx, rfl⟩, h⟩ := exists_lt_of_lt_csSup hn
    (sub_lt_self (sSup A) (Real.rpow_pos_of_pos (by norm_num : (0 : ℝ) < 1 / 2) p))
  exact ⟨P, hP, hPx, fun Q hQ hQx ↦
    (le_csSup hb (show energy p (Q z) ∈ A from ⟨Q, hQ, hQx, rfl⟩)).trans_lt
      (sub_lt_iff_lt_add.mp h)⟩

private theorem perturb {P Q : E →ₗ[ℝ] E} (hp : 0 < p) (hP : Splits (energy p) P)
    (hc : ∀ z, P (Q z) = Q (P z)) (x z : E) {t : ℝ} (ht : 0 < t) :
    ‖Q (x - P x)‖ ≤ ‖Q (x - P x + t • P z)‖ ∧
    t * ‖Q (P z)‖ ≤ ‖Q (x - P x + t • P z)‖ := by
  have he : P (Q (x - P x + t • P z)) = t • Q (P z) := by
    rw [hc, map_add, map_sub, hP.idem, sub_self, zero_add, map_smul, hP.idem, map_smul]
  have h₁ := hP.residual hp (Q (x - P x + t • P z))
  rw [he, map_add, map_smul, add_sub_cancel_right] at h₁
  have h₂ := hP.contract hp (Q (x - P x + t • P z))
  rw [he, norm_smul, Real.norm_of_nonneg ht.le] at h₂
  exact ⟨by rw [map_add, map_smul]; exact h₁, h₂⟩

theorem dense_detecting (hp : 0 < p)
    (hc : ∀ P Q : E →ₗ[ℝ] E, Splits (energy p) P → Splits (energy p) Q →
      ∀ u, P (Q u) = Q (P u)) (z : E) : Dense (detecting p z) := by
  refine Metric.dense_iff.mpr fun x ε hε ↦ ?_
  obtain ⟨P, hP, hx, hm⟩ := near_sup hp x z (half_pos hε)
  obtain ⟨t, ht, htt⟩ := exists_between
    (div_pos (half_pos hε) (show 0 < ‖P z‖ + 1 by positivity))
  refine ⟨x - P x + t • P z, ?_, ⟨min (ε / 2 - ‖P x‖) (t / 2),
    lt_min (sub_pos.mpr hx) (half_pos ht), fun Q hQ hz ↦ ?_⟩⟩
  swap
  · by_contra! h
    obtain ⟨h₁, h₂⟩ := perturb hp hP (hc P Q hP hQ) x z ht
    have h₃ := lt_min_iff.mp h
    have hs : ‖supMap P Q x‖ < ε / 2 := by
      rw [supMap_apply]
      exact (norm_add_le _ _).trans_lt (by linarith [h₃.1])
    have he := hm _ (hP.join hQ (hc P Q hP hQ)) hs
    rw [hP.join_energy (hc P Q hP hQ)] at he
    have hl : ‖Q (P z)‖ < 1 / 2 :=
      (mul_lt_mul_iff_right₀ ht).mp (by linarith [h₃.2])
    have hl' : 1 / 2 ≤ ‖Q (z - P z)‖ := by
      rw [map_sub]
      linarith [norm_sub_norm_le (Q z) (Q (P z))]
    exact (add_lt_add_iff_left _).mp he |>.not_ge
      (Real.rpow_le_rpow (by norm_num) hl' hp.le)
  · rw [Metric.mem_ball, dist_comm, dist_eq_norm, ← sub_sub, sub_sub_cancel]
    apply (norm_sub_le _ _).trans_lt
    rw [norm_smul, Real.norm_of_nonneg ht.le]
    linarith [(lt_div_iff₀ (show 0 < ‖P z‖ + 1 by positivity)).mp htt]

end TopologyByExample.Banach.Rotation.Splits
