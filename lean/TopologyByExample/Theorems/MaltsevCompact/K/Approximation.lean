/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Kernel
import Mathlib.Tactic.Linarith

/-!
# Uniform approximation by circle convolution

A sufficiently high power of the kernel approximates the identity on a
compact family of continuous functions. Outside a fixed neighbourhood
of one the kernel has exponentially smaller mass.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

namespace CircleMean

open MeasureTheory

variable {Y : Type} [TopologicalSpace Y] [CompactSpace Y]
  {V : Type} [NormedAddCommGroup V] {f : Y → Circle → V}

theorem uniform_near (h : Continuous (uncurry f)) {ε : ℝ} (hε : 0 < ε) :
    ∃ r : ℝ, 0 < r ∧ r < 4 ∧ ∀ y w, r ≤ weight w → ‖f y w - f y 1‖ < ε := by
  let J := Ioo (0 : ℝ) 4
  have : Nonempty J := ⟨⟨1, by norm_num [J]⟩⟩
  let U := fun r : J ↦ {p : Y × Circle |
    weight p.2 < r.val ∨ ‖f p.1 p.2 - f p.1 1‖ < ε}
  have ho (r) : IsOpen (U r) :=
    (isOpen_lt (weight_cont.comp continuous_snd) continuous_const).union
      (isOpen_lt (h.sub (h.comp (continuous_fst.prodMk continuous_const))).norm continuous_const)
  have hc : (univ : Set (Y × Circle)) ⊆ ⋃ r, U r := by
    rintro ⟨y,w⟩ -
    apply mem_iUnion.mpr
    by_cases hw : w = 1
    · subst w
      exact ⟨⟨1, by norm_num [J]⟩, .inr (by simp [hε])⟩
    · obtain ⟨r, hr, hr'⟩ := exists_between (weight_lt hw)
      exact ⟨⟨r, (weight_nonneg w).trans_lt hr, hr'⟩, .inl hr⟩
  have hm (a b : J) (e : a.val ≤ b.val) : U a ⊆ U b := fun _ h ↦
    Or.imp_left (fun k ↦ lt_of_lt_of_le k e) h
  have hd : Directed (· ⊆ ·) U := by
    intro a b
    rcases le_total a.val b.val with hab | hba
    · exact ⟨b, hm a b hab, Subset.rfl⟩
    · exact ⟨a, Subset.rfl, hm b a hba⟩
  obtain ⟨r, hr⟩ := isCompact_univ.elim_directed_cover U ho hc hd
  exact ⟨r, r.property.1, r.property.2, fun y w hw ↦
    (hr (mem_univ (y,w))).resolve_left hw.not_gt⟩

variable [NormedSpace ℝ V]

/-- Average a function against a power of the normalized kernel. -/
def mean (n : ℕ) (v : Circle → V) : V :=
  (mass n)⁻¹ • ∫ w, weight w ^ n • v w ∂μ

variable [CompleteSpace V]

theorem mean_sub (n : ℕ) {v : Circle → V} (h : Continuous v) (a : V) :
    mean n v - a = mean n (fun w ↦ v w - a) := by
  simp only [mean, smul_sub]
  have h₁ : Integrable (fun w ↦ weight w ^ n • v w) μ := integrable ((weight_cont.pow n).smul h)
  have h₂ : Integrable (fun w ↦ weight w ^ n • a) μ :=
    integrable ((weight_cont.pow n).smul continuous_const)
  rw [integral_sub h₁ h₂, integral_smul_const, smul_sub,
    show (∫ w, weight w ^ n ∂μ) = mass n from rfl, inv_smul_smul₀ (mass_pos n).ne']

/-- A single exponent approximates all members of a compact family. -/
theorem approximation (h : Continuous (uncurry f)) {ε : ℝ} (hε : 0 < ε) :
    ∃ n : ℕ, ∀ y, ‖mean n (f y) - f y 1‖ < ε := by
  obtain ⟨r, hr, hr', hf⟩ := uniform_near h (half_pos hε)
  obtain ⟨M, hM⟩ := isCompact_univ.exists_bound_of_continuousOn
    (h.sub (h.comp (continuous_fst.prodMk continuous_const))).continuousOn
  let C := max 1 M
  have hC : 0 < C := lt_max_of_lt_left zero_lt_one
  obtain ⟨n, hn⟩ := mass_dominates hr hr' hC (half_pos hε)
  refine ⟨n, fun y ↦ ?_⟩
  have e (w : Circle) :
      ‖weight w ^ n • (f y w - f y 1)‖ ≤ (ε / 2) * weight w ^ n + C * r ^ n := by
    have hp : 0 ≤ weight w ^ n := pow_nonneg (weight_nonneg w) _
    rw [norm_smul, Real.norm_of_nonneg hp, mul_comm]
    rcases le_total r (weight w) with hw | hw
    · exact (mul_le_mul_of_nonneg_right (hf y w hw).le hp).trans
        (le_add_of_nonneg_right (by positivity))
    · have hb : ‖f y w - f y 1‖ ≤ C := (hM (y,w) (mem_univ _)).trans (le_max_right _ _)
      exact (mul_le_mul hb (pow_le_pow_left₀ (weight_nonneg w) hw _) hp hC.le).trans
        (le_add_of_nonneg_left (by positivity))
  have hi : Integrable (fun w ↦ ε / 2 * weight w ^ n) μ :=
    integrable (continuous_const.mul (weight_cont.pow n))
  have hq := norm_integral_le_of_norm_le
    (f := fun w ↦ weight w ^ n • (f y w - f y 1))
    (g := fun w ↦ ε / 2 * weight w ^ n + C * r ^ n)
    (hi.add (integrable_const (C * r ^ n)))
    (Eventually.of_forall e)
  rw [integral_add hi (integrable_const _), integral_const_mul, integral_const] at hq
  have hm := mass_pos n
  rw [mean_sub n (v := f y) (h.comp (continuous_const.prodMk continuous_id)), mean, norm_smul,
    Real.norm_of_nonneg (inv_nonneg.mpr hm.le), inv_mul_lt_iff₀ hm]
  refine hq.trans_lt ?_
  simp only [probReal_univ, one_smul, show (∫ w, weight w ^ n ∂μ) = mass n from rfl]
  linarith

end CircleMean

end TopologyByExample.MaltsevCompact.K
