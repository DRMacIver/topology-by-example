/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.Transport.Steps

@[expose] public section

/-! # Transport, Radial

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate ENNReal

namespace MLC.Transport
open MLC.FinOrb

/-! ## 13. The steps along the radius [Jas26b, 12.2] -/

/-- the radii `r_0 = ρ₃`, `r_{i+1} = min (r_i + ρ₃(1 - r_i)/8) (1 - ϵ/16)` of the centers `μ_i = r_i ζ` -/
noncomputable def rr (ρ₃ ϵ : ℝ) : ℕ → ℝ
  | 0 => ρ₃
  | i + 1 => min (rr ρ₃ ϵ i + ρ₃ * (1 - rr ρ₃ ϵ i) / 8) (1 - ϵ / 16)

lemma rr_bounds {ρ₃ ϵ : ℝ} (hρ0 : 0 < ρ₃) (hρ1 : ρ₃ ≤ 1 - ϵ / 16) (hϵ : 0 < ϵ) (i : ℕ) :
    ρ₃ ≤ rr ρ₃ ϵ i ∧ rr ρ₃ ϵ i ≤ 1 - ϵ / 16 ∧ 1 - rr ρ₃ ϵ i ≤ max ((1 - ρ₃ / 8) ^ i * (1 - ρ₃)) (ϵ / 16) := by
  induction i with
  | zero => simp [rr, hρ1]
  | succ i ih =>
    obtain ⟨h1, h2, h3⟩ := ih
    have h4 : 0 ≤ 1 - rr ρ₃ ϵ i := by linarith
    simp only [rr]
    refine ⟨le_min (by nlinarith) hρ1, min_le_right _ _, ?_⟩
    rcases min_cases (rr ρ₃ ϵ i + ρ₃ * (1 - rr ρ₃ ϵ i) / 8) (1 - ϵ / 16) with ⟨h, -⟩ | ⟨h, -⟩ <;> rw [h]
    · have hq : 0 ≤ 1 - ρ₃ / 8 := by linarith
      have : 1 - (rr ρ₃ ϵ i + ρ₃ * (1 - rr ρ₃ ϵ i) / 8) = (1 - ρ₃ / 8) * (1 - rr ρ₃ ϵ i) := by ring
      rw [this]
      rcases le_max_iff.1 (le_refl (max ((1 - ρ₃ / 8) ^ i * (1 - ρ₃)) (ϵ / 16))) with h5 | h5
      · calc (1 - ρ₃ / 8) * (1 - rr ρ₃ ϵ i) ≤ (1 - ρ₃ / 8) * max ((1 - ρ₃ / 8) ^ i * (1 - ρ₃)) (ϵ / 16) := by gcongr
          _ ≤ max ((1 - ρ₃ / 8) ^ (i + 1) * (1 - ρ₃)) (ϵ / 16) := by
            rw [mul_max_of_nonneg _ _ hq]
            refine max_le_max (le_of_eq (by ring)) ?_
            nlinarith
      · calc (1 - ρ₃ / 8) * (1 - rr ρ₃ ϵ i) ≤ (1 - ρ₃ / 8) * max ((1 - ρ₃ / 8) ^ i * (1 - ρ₃)) (ϵ / 16) := by gcongr
          _ ≤ max ((1 - ρ₃ / 8) ^ (i + 1) * (1 - ρ₃)) (ϵ / 16) := by
            rw [mul_max_of_nonneg _ _ hq]
            refine max_le_max (le_of_eq (by ring)) ?_
            nlinarith
    · simp

lemma rr_succ_le {ρ₃ ϵ : ℝ} (i : ℕ) : rr ρ₃ ϵ (i + 1) ≤ rr ρ₃ ϵ i + ρ₃ * (1 - rr ρ₃ ϵ i) / 8 := min_le_left _ _

lemma rr_le_succ {ρ₃ ϵ : ℝ} (hρ0 : 0 < ρ₃) (hρ1 : ρ₃ ≤ 1 - ϵ / 16) (hϵ : 0 < ϵ) (i : ℕ) : rr ρ₃ ϵ i ≤ rr ρ₃ ϵ (i + 1) := by
  obtain ⟨h1, h2, -⟩ := rr_bounds hρ0 hρ1 hϵ i
  exact le_min (by nlinarith) h2

/-- the interior step at `r ζ`: `φ(s) = r ζ + ρ₃(1 - r)s/2` -/
noncomputable def radStep (ζ : ℂ) (ρ₃ r : ℝ) (s : ℂ) : ℂ := (r : ℂ) * ζ + ((ρ₃ * (1 - r) / 2 : ℝ) : ℂ) * s

/-- the last step `φ_*(s) = μ_* + ϵ s/2` -/
noncomputable def lastStep (ζ : ℂ) (ϵ : ℝ) (s : ℂ) : ℂ := (((1 - ϵ / 16 : ℝ) : ℂ)) * ζ + ((ϵ / 2 : ℝ) : ℂ) * s

/-- the steps: the initial step, `m` interior steps, then the last step -/
noncomputable def steps (ζ : ℂ) (rs ρ₃ ϵ : ℝ) (m : ℕ) (i : ℕ) : ℂ → ℂ :=
  if i = 0 then fun s => (rs : ℂ) * s else if i ≤ m then radStep ζ ρ₃ (rr ρ₃ ϵ (i - 1)) else lastStep ζ ϵ

/-- the points `s_i` where the steps end -/
noncomputable def ends (ζ : ℂ) (rs ρ₃ ϵ : ℝ) (m : ℕ) (i : ℕ) : ℂ :=
  if i = 0 then ((ρ₃ / rs : ℝ) : ℂ) * ζ else if i ≤ m then
    (((rr ρ₃ ϵ i - rr ρ₃ ϵ (i - 1)) / (ρ₃ * (1 - rr ρ₃ ϵ (i - 1)) / 2) : ℝ) : ℂ) * ζ else 0

lemma norm_real_mul {t : ℝ} (ht : 0 ≤ t) {ζ : ℂ} (hζ : ‖ζ‖ = 1) : ‖(t : ℂ) * ζ‖ = t := by
  rw [norm_mul, hζ, Complex.norm_real, Real.norm_of_nonneg ht, mul_one]

/-- **The steps of Section 12.2** form a chain in `Π` from `0` to `μ_* = (1 - ϵ/16)ζ`, followed by the last step; there are
`m + 1 ≤ 2 + (8/ρ₃) max 0 (log(16/ϵ))` steps before the last one. -/
theorem radial_chain {ζ : ℂ} (hζ : ‖ζ‖ = 1) {δ c₈ : ℝ} (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hζδ : δ ≤ ‖1 - ζ‖) {Dm : Set ℂ}
    {ϵ : ℝ} (hϵ : 0 < ϵ) (hϵ1 : ϵ ≤ 1) (hϵc : ϵ ≤ c₈ * δ ^ 2) (hDm : ball (0 : ℂ) 1 ∪ ball ζ ϵ ⊆ Dm) {rs ρ₃ : ℝ}
    (hrs0 : 0 < rs) (hrs : rs ≤ 1 / 2) (hρ0 : 0 < ρ₃) (hρ : ρ₃ ≤ rs / 4) :
    ∃ m : ℕ, (m : ℝ) ≤ 1 + 8 / ρ₃ * max 0 (Real.log (16 / ϵ)) ∧
      Chain Dm (Pi c₈ ζ δ) rs (m + 1) (steps ζ rs ρ₃ ϵ m) (ends ζ rs ρ₃ ϵ m) ∧
      steps ζ rs ρ₃ ϵ m 0 = (fun s => (rs : ℂ) * s) ∧ steps ζ rs ρ₃ ϵ m (m + 1) = lastStep ζ ϵ := by
  have hρ1 : ρ₃ ≤ 1 := by linarith
  have hρ8 : ρ₃ ≤ 1 / 8 := by linarith
  have hρε : ρ₃ ≤ 1 - ϵ / 16 := by linarith
  obtain ⟨m, hm1, hm2⟩ := MLC.LoopLength.radial_steps hρ0 hρ1 hϵ
  have hB := rr_bounds hρ0 hρε hϵ
  have hrrm : rr ρ₃ ϵ m = 1 - ϵ / 16 := by
    refine le_antisymm (hB m).2.1 ?_
    have := (hB m).2.2
    have : max ((1 - ρ₃ / 8) ^ m * (1 - ρ₃)) (ϵ / 16) ≤ ϵ / 16 := max_le hm1 le_rfl
    linarith
  -- the interior steps
  have hrad : ∀ r, ρ₃ ≤ r → r ≤ 1 - ϵ / 16 →
      (∀ s ∈ ball (0 : ℂ) 1, radStep ζ ρ₃ r s ∈ ball (0 : ℂ) 1 ∧ radStep ζ ρ₃ r s ≠ 0) ∧
      ∀ s ∈ ball (0 : ℂ) (1 / 2), radStep ζ ρ₃ r s ∈ Pi c₈ ζ δ := fun r hr1 hr2 => by
    have hr0 : 0 ≤ r := by linarith
    have hr1' : r < 1 := by linarith
    have hw : ∀ s : ℂ, ‖s‖ < 1 → ‖((ρ₃ * (1 - r) / 2 : ℝ) : ℂ) * s‖ ≤ ρ₃ * (1 - r) / 2 * ‖s‖ := fun s hs => by
      rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (by nlinarith)]
    refine ⟨fun s hs => ?_, fun s hs => ?_⟩
    · rw [mem_ball_zero_iff] at hs
      have h1 := hw s hs
      have h2 : ρ₃ * (1 - r) / 2 * ‖s‖ ≤ ρ₃ * (1 - r) / 2 := by
        have : 0 ≤ ρ₃ * (1 - r) / 2 := by nlinarith
        nlinarith [norm_nonneg s]
      have h3 := norm_real_mul hr0 hζ
      constructor
      · rw [mem_ball_zero_iff, radStep]
        calc ‖(r : ℂ) * ζ + ((ρ₃ * (1 - r) / 2 : ℝ) : ℂ) * s‖ ≤ ‖(r : ℂ) * ζ‖ + ‖((ρ₃ * (1 - r) / 2 : ℝ) : ℂ) * s‖ :=
              norm_add_le _ _
          _ < 1 := by rw [h3]; nlinarith
      · intro h0
        rw [radStep] at h0
        have h4 : ‖(r : ℂ) * ζ‖ = ‖((ρ₃ * (1 - r) / 2 : ℝ) : ℂ) * s‖ := by
          rw [eq_neg_of_add_eq_zero_left h0, norm_neg]
        rw [h3] at h4; nlinarith
    · rw [mem_ball_zero_iff] at hs
      have h1 := hw s (by linarith)
      left
      have h1r : 0 ≤ 1 - r := by linarith
      have h2 : ρ₃ * (1 - r) ≤ (1 - r) / 8 := by nlinarith
      have h3 : ρ₃ * (1 - r) / 2 * ‖s‖ ≤ (1 - r) / 8 := by
        have : 0 ≤ ρ₃ * (1 - r) := by positivity
        nlinarith [norm_nonneg s]
      exact MLC.LoopLength.mem_Pi hζ hδ hδ1 hζδ hr0 hr1' (h1.trans h3)
  have hε16 : ∀ s : ℂ, ‖s‖ < 1 → ‖lastStep ζ ϵ s - ζ‖ < ϵ / 16 + ϵ / 2 * ‖s‖ + ϵ / 1000 := fun s hs => by
    have h1 := (MLC.LoopLength.last_step hζ hϵ).1
    have : lastStep ζ ϵ s - ζ = ((((1 - ϵ / 16 : ℝ) : ℂ)) * ζ - ζ) + ((ϵ / 2 : ℝ) : ℂ) * s := by rw [lastStep]; ring
    rw [this]
    calc _ ≤ ‖(((1 - ϵ / 16 : ℝ) : ℂ)) * ζ - ζ‖ + ‖((ϵ / 2 : ℝ) : ℂ) * s‖ := norm_add_le _ _
      _ < _ := by
        rw [h1, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by linarith)]; linarith
  refine ⟨m, hm2, ⟨fun i => ?_, fun i s hs => ?_, fun i s hs => ?_, fun i => ?_, fun i hi => ?_⟩, by simp [steps], ?_⟩
  · -- steps
    unfold IsStep steps
    split_ifs with h1 h2
    · exact Or.inr rfl
    · obtain ⟨h3, h4, -⟩ := hB (i - 1)
      refine Or.inl ⟨by unfold radStep; fun_prop, fun s hs => ⟨hDm (Or.inl ((hrad _ h3 h4).1 s hs).1),
        ((hrad _ h3 h4).1 s hs).2⟩⟩
    · refine Or.inl ⟨by unfold lastStep; fun_prop, fun s hs => ⟨?_, ?_⟩⟩
      · refine hDm (Or.inr ?_)
        rw [mem_ball_iff_norm]
        rw [mem_ball_zero_iff] at hs
        have := hε16 s hs; nlinarith
      · intro h0
        rw [mem_ball_zero_iff] at hs
        have := hε16 s hs
        rw [h0, zero_sub, norm_neg, hζ] at this; nlinarith
  · -- the whole disks lie in `Dm`
    unfold steps
    split_ifs with h1 h2
    · refine hDm (Or.inl ?_)
      rw [mem_ball_zero_iff] at hs ⊢
      rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hrs0.le]; nlinarith
    · obtain ⟨h3, h4, -⟩ := hB (i - 1)
      exact hDm (Or.inl ((hrad _ h3 h4).1 s hs).1)
    · refine hDm (Or.inr ?_)
      rw [mem_ball_iff_norm]
      rw [mem_ball_zero_iff] at hs
      have := hε16 s hs; nlinarith
  · -- the half disks lie in `Π`
    unfold steps
    split_ifs with h1 h2
    · left
      rw [mem_ball_zero_iff] at hs
      have h3 : ‖(rs : ℂ) * s‖ < 1 / 4 := by
        rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hrs0.le]; nlinarith
      refine ⟨by linarith, ?_⟩
      have := norm_sub_norm_le (1 : ℂ) ((rs : ℂ) * s)
      rw [norm_one] at this; linarith
    · obtain ⟨h3, h4, -⟩ := hB (i - 1)
      exact (hrad _ h3 h4).2 s hs
    · right
      rw [mem_ball_iff_norm]
      rw [mem_ball_zero_iff] at hs
      have := hε16 s (by linarith)
      have hc : 0 < c₈ * δ ^ 2 := lt_of_lt_of_le hϵ hϵc
      nlinarith
  · -- the ends
    unfold ends
    split_ifs with h1 h2
    · rw [mem_ball_zero_iff, norm_real_mul (by positivity) hζ, div_lt_iff₀ hrs0]; linarith
    · obtain ⟨h3, h4, -⟩ := hB (i - 1)
      have h5 : rr ρ₃ ϵ (i - 1) ≤ rr ρ₃ ϵ i := by
        have := rr_le_succ hρ0 hρε hϵ (i - 1); rwa [show i - 1 + 1 = i by omega] at this
      have h6 : rr ρ₃ ϵ i ≤ rr ρ₃ ϵ (i - 1) + ρ₃ * (1 - rr ρ₃ ϵ (i - 1)) / 8 := by
        have := rr_succ_le (ρ₃ := ρ₃) (ϵ := ϵ) (i - 1); rwa [show i - 1 + 1 = i by omega] at this
      have h7 : 0 < ρ₃ * (1 - rr ρ₃ ϵ (i - 1)) / 2 := by
        have : 0 < 1 - rr ρ₃ ϵ (i - 1) := by linarith
        positivity
      rw [mem_ball_zero_iff, norm_real_mul (div_nonneg (by linarith) h7.le) hζ, div_lt_iff₀ h7]
      nlinarith
    · simp
  · -- the links
    have hrs' : (rs : ℂ) ≠ 0 := by exact_mod_cast hrs0.ne'
    by_cases h0 : i = 0
    · subst h0
      have hs0 : steps ζ rs ρ₃ ϵ m 0 = fun s => (rs : ℂ) * s := by simp [steps]
      have he0 : ends ζ rs ρ₃ ϵ m 0 = ((ρ₃ / rs : ℝ) : ℂ) * ζ := by simp [ends]
      have h1 : steps ζ rs ρ₃ ϵ m (0 + 1) 0 = (ρ₃ : ℂ) * ζ := by
        by_cases hm : 1 ≤ m
        · simp only [steps, zero_add, one_ne_zero, ite_false, hm, ite_true, radStep, Nat.sub_self]
          simp [rr]
        · have : m = 0 := by omega
          subst this
          have : rr ρ₃ ϵ 0 = ρ₃ := rfl
          simp only [steps, zero_add, one_ne_zero, ite_false, hm, lastStep]
          rw [← hrrm, this]; simp
      rw [hs0, he0, h1]; push_cast; field_simp
    · have hi1 : i ≤ m := by omega
      have hne : i + 1 ≠ 0 := by omega
      simp only [steps, ends, ite_eq_right h0, ite_eq_right hne, ite_eq_left hi1]
      have hr := hB (i - 1)
      have h7 : ρ₃ * (1 - rr ρ₃ ϵ (i - 1)) / 2 ≠ 0 := by
        have : 0 < 1 - rr ρ₃ ϵ (i - 1) := by linarith [hr.2.1]
        positivity
      have e : radStep ζ ρ₃ (rr ρ₃ ϵ (i - 1)) ((((rr ρ₃ ϵ i - rr ρ₃ ϵ (i - 1)) / (ρ₃ * (1 - rr ρ₃ ϵ (i - 1)) / 2) : ℝ) : ℂ) * ζ)
          = (rr ρ₃ ϵ i : ℂ) * ζ := by
        rw [radStep, ← mul_assoc, ← Complex.ofReal_mul, mul_div_cancel₀ _ h7]; push_cast; ring
      rw [e]
      by_cases hm : i + 1 ≤ m
      · simp only [hm, ite_true, radStep, show i + 1 - 1 = i by omega]; simp
      · simp only [hm, ite_false, lastStep]; rw [show i = m by omega, hrrm]; simp
  · simp [steps]

/-! ## 14. Lemma 12.4, large `k` -/

lemma Chain.inter {Dm P : Set ℂ} {rs : ℝ} {K : ℕ} {φ : ℕ → ℂ → ℂ} {sq : ℕ → ℂ} (C : Chain Dm P rs K φ sq) :
    Chain Dm (P ∩ Dm) rs K φ sq :=
  ⟨C.step, C.dom, fun i s hs => ⟨C.half i s hs, C.dom i s (half_sub hs)⟩, C.sq_mem, C.link⟩

lemma lastStep_zero (ζ : ℂ) (ϵ : ℝ) : lastStep ζ ϵ 0 = (((1 - ϵ / 16 : ℝ) : ℂ)) * ζ := by simp [lastStep]

lemma lastStep_ne {ζ : ℂ} (hζ : ‖ζ‖ = 1) {ϵ : ℝ} (_hϵ : 0 < ϵ) (hϵ1 : ϵ ≤ 1) {Dm : Set ℂ} {rs : ℝ}
    (h : IsStep Dm rs (lastStep ζ ϵ)) : ∀ s ∈ ball (0 : ℂ) 1, lastStep ζ ϵ s ≠ 0 := by
  rcases h with h | h
  · exact fun s hs => (h.2 s hs).2
  · exfalso
    have := congrFun h 0
    rw [lastStep_zero, mul_zero] at this
    have h2 := congrArg norm this
    rw [norm_real_mul (by linarith) hζ, norm_zero] at h2; linarith

lemma le_pow_mul {Bδ a : ℝ} (hB : 1 ≤ Bδ) (ha : 1 ≤ a) {CE : ℕ} (hCE : 1 ≤ CE) : a ≤ (Bδ * a) ^ CE ∧ 1 ≤ (Bδ * a) ^ CE := by
  have h1 : 1 ≤ Bδ * a := by nlinarith
  have h2 : Bδ * a ≤ (Bδ * a) ^ CE := le_self_pow₀ h1 (by omega)
  constructor <;> nlinarith

end MLC.Transport
