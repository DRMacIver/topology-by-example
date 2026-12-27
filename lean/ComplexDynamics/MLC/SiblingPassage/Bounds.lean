/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.Derivatives
public import Mathlib.Algebra.Order.Floor.Semifield

@[expose] public section

/-! # SiblingPassage, Bounds

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part K4 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

/-- the turn `m_s` of `s` in Section 20.4, with the `ε` of Lemma 20.3 -/
noncomputable def mt (q : ℕ) (ε s : ℝ) : ℕ := if s ≤ (1 - ε / 2) * q then ⌊s⌋₊ else ⌈q - s⌉₊

lemma f_deriv (c z : ℂ) : HasDerivAt (f c) (2 * z) z := by
  have := ((hasDerivAt_id z).pow 2).add_const c
  have e : f c = fun w => (id w) ^ 2 + c := by funext w; simp [f]
  rw [e]
  convert this using 1
  simp

lemma f_diff (c : ℂ) : Differentiable ℂ (f c) := fun z => (f_deriv c z).differentiableAt

/-- the critical points of an iterate of `f_c` are the points of the backward orbit of `0` -/
lemma crit_pt {c : ℂ} {N : ℕ} {x : ℂ} (h : deriv (f c)^[N] x = 0) : ∃ j < N, (f c)^[j] x = 0 := by
  induction N with
  | zero => simp at h
  | succ N ih =>
    have h1 : HasDerivAt (f c)^[N + 1] (2 * (f c)^[N] x * deriv (f c)^[N] x) x := by
      rw [Function.iterate_succ']
      exact (f_deriv c _).comp x (((f_diff c).iterate N) x).hasDerivAt
    rw [h1.deriv] at h
    rcases mul_eq_zero.1 h with h2 | h2
    · exact ⟨N, by omega, by simpa using h2⟩
    · obtain ⟨j, hj, h3⟩ := ih h2; exact ⟨j, by omega, h3⟩

/-- the critical values of `F^l` are points `z_t`, `1 ≤ t ≤ ln` -/
lemma Rec.crit_val {R : Rec} {v : ℂ} {l : ℕ} {x : ℂ} (h : deriv (R.F v)^[l] x = 0) :
    ∃ t, 1 ≤ t ∧ t ≤ l * R.n ∧ (R.F v)^[l] x = R.z v t := by
  rw [F, ← Function.iterate_mul] at h
  obtain ⟨j, hj, h1⟩ := crit_pt h
  refine ⟨R.n * l - j, by omega, by rw [mul_comm]; omega, ?_⟩
  rw [F, ← Function.iterate_mul, z, ← h1, ← Function.iterate_add_apply]; congr 1; omega

lemma ulim {ι : Type*} (U : Ultrafilter ι) {x : ι → ℂ} {B : ℝ} (h : ∀ᶠ i in U, ‖x i‖ ≤ B) :
    ∃ a : ℂ, ‖a‖ ≤ B ∧ Tendsto x U (𝓝 a) := by
  obtain ⟨a, ha, h1⟩ := (isCompact_closedBall (0 : ℂ) B).ultrafilter_le_nhds (U.map x) (by
    rw [le_principal_iff]
    show ∀ᶠ i in (U : Filter ι), x i ∈ closedBall 0 B
    filter_upwards [h] with i hi using by simpa using hi)
  exact ⟨a, by simpa using ha, h1⟩

lemma div_ratio {ι : Type*} {L : Filter ι} {m : ι → ℕ} (hm : Tendsto m L atTop) {k : ℕ} (hk : 0 < k) :
    Tendsto (fun i => ((m i / k : ℕ) : ℝ) / m i) L (𝓝 (1 / k)) := by
  have hmr : Tendsto (fun i => ((m i : ℕ) : ℝ)) L atTop := tendsto_natCast_atTop_atTop.comp hm
  have h1 := (tendsto_nat_floor_mul_div_atTop (R := ℝ) (a := 1 / k) (by positivity)).comp hmr
  refine h1.congr fun i => ?_
  simp only [Function.comp]
  rw [one_div_mul_eq_div, Nat.floor_div_natCast, Nat.floor_natCast]

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

set_option maxHeartbeats 1000000 in
/-- The critical values in the proof of Lemma 20.4, `s ≤ s_*`. -/
lemma cvA (H : Fam S r) (U : Ultrafilter ι) (hL : Lg S U) {ε : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1) {η ρ s : ι → ℝ}
    {v τ : ι → ℂ} {t : ι → ℕ} (hη : ∀ᶠ i in U, η i ≤ 1) (hOn : ∀ᶠ i in U, On (S i) (η i) (ρ i) (v i) (τ i))
    (hs : ∀ᶠ i in U, (ls (S i).q : ℝ) ≤ s i ∧ s i ≤ (1 - ε / 2) * (S i).q)
    (ht : ∀ᶠ i in U, t i ≤ ll (S i).q * (S i).n)
    (hPQ : Tendsto (fun i => ‖(S i).z (v i) (t i) + (S i).w (v i) (s i)‖ / ‖(S i).comp.e ⌊s i⌋₊ (v i)‖) U (𝓝 0)) :
    False := by
  have hk := hL.k_top H
  have hbas := On.basic H hL
  have hπ := Real.pi_pos
  obtain ⟨hmt, hmv, hw⟩ := pkgA H hL h0 h1 hη hOn hs
  set m : ι → ℕ := fun i => ⌊s i⌋₊ with hm
  have hM : π * (2 - ε / 4) < 2 * π := by nlinarith
  obtain ⟨a, ha1, ha⟩ := ulim U hmv
  have ha2 : ‖a‖ < 2 * π := ha1.trans_lt hM
  have hmr : Tendsto (fun i => ((m i : ℕ) : ℝ)) U atTop := tendsto_natCast_atTop_atTop.comp hmt
  have hfl : ∀ᶠ i in U, (m i : ℝ) ≤ s i ∧ s i < m i + 1 ∧ (4 : ℝ) ≤ m i := by
    filter_upwards [hs, hmr.eventually_ge_atTop 4] with i a1 a2
    exact ⟨Nat.floor_le ((Nat.cast_nonneg _).trans a1.1), Nat.lt_floor_add_one _, a2⟩
  have hdiv : ∀ i, ((m i / 4 : ℕ) : ℝ) ≤ m i / 4 := fun i => by exact_mod_cast Nat.cast_div_le
  -- the points `w(s - ν)`
  have hrange : ∀ᶠ i in U, ∀ ν : ℕ, ν ≤ m i / 4 + 1 → s i / 2 ≤ s i - ν ∧ s i - ν ≤ 2 * s i ∧
      s i - ν ≤ (1 - ε / 4) * (S i).q := by
    filter_upwards [hfl, hs] with i a1 a2 ν hν
    have b1 : (ν : ℝ) ≤ m i / 4 + 1 := by
      have : (ν : ℝ) ≤ ((m i / 4 : ℕ) : ℝ) + 1 := by exact_mod_cast hν
      linarith [hdiv i]
    have b2 : (0 : ℝ) ≤ ν := Nat.cast_nonneg _
    have b3 : (0 : ℝ) ≤ (S i).q := Nat.cast_nonneg _
    refine ⟨by linarith, by linarith, ?_⟩
    nlinarith [a2.2]
  obtain ⟨C, hC, hCb⟩ := pos_bdd (σ₀ := 1 / 2) (σ₁ := 3) (by norm_num) hM
  have hQ' : ∀ᶠ i in U, ∀ ν : ℕ, ν ≤ m i / 4 + 1 → ‖pos (S i).comp (m i) (v i) ((S i).w (v i) (s i - ν))‖ ≤ C + 1 := by
    refine ev_all' fun ν M hM' hν => ?_
    obtain ⟨-, -, hw'⟩ := pkgA H (hL.mono hM') h0 h1 (hη.filter_mono hM') (hOn.filter_mono hM') (hs.filter_mono hM')
    obtain ⟨b1, -, b3⟩ := hw' (fun i => s i - ν i) (by
      filter_upwards [hrange.filter_mono hM', hν] with i a1 a2 using a1 _ a2)
    filter_upwards [b1, Metric.tendsto_nhds.1 b3 1 one_pos] with i a1 a2
    rw [dist_zero_right] at a2
    have := norm_le_norm_add_norm_sub' (pos (S i).comp (m i) (v i) ((S i).w (v i) (s i - ν i)))
      (posW ((s i - ν i) / m i) (m i * v i))
    have b4 := (hCb _ a1).1
    simp only at b4
    linarith
  obtain ⟨-, hGs, -⟩ := hw s (by
    filter_upwards [hrange] with i a1; simpa using a1 0 (by omega))
  have hit : ∀ᶠ i in U, ∀ ν : ℕ, ((S i).F (v i))^[ν] ((S i).w (v i) (s i)) = (S i).w (v i) (s i - ν) := by
    filter_upwards [hGs, hbas, hOn, hη] with i a1 a2 a3 a4 ν
    exact Rec.F_iter_w (a2 _ _ _ _ a4 a3).2.2.2.2.2.2 (H.hn i) a1 ν
  have hΛ : Tendsto (fun i => ((m i / 4 : ℕ) : ℝ) / m i) U (𝓝 (1 / 4)) := by
    simpa using div_ratio hmt (k := 4) (by norm_num)
  have hvr : ∀ᶠ i in U, ‖v i‖ < r := by
    filter_upwards [hbas, hOn, hη] with i a2 a3 a4 using (a2 _ _ _ _ a4 a3).2.2.2.2.2.1
  have T1 := cv_core H U hL (m := m) (Λ := fun i => m i / 4) (t := t) (v := v) (P := fun i => (S i).z (v i) (t i))
    (Q := fun i => (S i).w (v i) (s i)) (a := a) (lam := 1 / 4) (R := C + 1) hmt ha ha2 (by norm_num)
    (by nlinarith [norm_nonneg a]) hΛ hvr (On.lv H hL hη hOn) (ht.mono fun i h => ⟨rfl, h⟩) (by
      filter_upwards [hQ', hit] with i a1 a2 ν hν
      rw [a2]; exact a1 ν hν) hPQ
  -- the direct limit
  obtain ⟨-, -, b3⟩ := hw (fun i => s i - ((m i / 4 + 1 : ℕ) : ℝ)) (by
      filter_upwards [hrange] with i a1 using a1 _ le_rfl)
  have hinv : Tendsto (fun i => 1 / (m i : ℝ)) U (𝓝 0) := hmr.const_div_atTop 1
  have hsm : Tendsto (fun i => s i / m i) U (𝓝 1) := by
    have h2 : Tendsto (fun i => 1 + 1 / (m i : ℝ)) U (𝓝 1) := by simpa using hinv.const_add 1
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds h2 ?_ ?_
    · filter_upwards [hfl] with i a1; rw [le_div_iff₀ (by linarith)]; linarith
    · filter_upwards [hfl] with i a1
      have : (0 : ℝ) < m i := by linarith
      rw [div_le_iff₀ this]; field_simp; linarith
  have hσ : Tendsto (fun i => (s i - ((m i / 4 + 1 : ℕ) : ℝ)) / m i) U (𝓝 (3 / 4)) := by
    have := hsm.sub (hΛ.add hinv)
    rw [show (1 : ℝ) - (1 / 4 + 0) = 3 / 4 by norm_num] at this
    refine this.congr fun i => ?_
    push_cast; ring
  have hσa : (3 / 4 : ℝ) * ‖a‖ < 2 * π := by nlinarith [norm_nonneg a]
  have hW := (posW_cont (t := ((3 / 4 : ℝ), a)) (by norm_num) ha2 hσa).tendsto.comp (hσ.prodMk_nhds ha)
  have hX := b3.add hW
  rw [zero_add] at hX
  have hX' : Tendsto (fun i => pos (S i).comp (m i) (v i) ((S i).w (v i) (s i - ((m i / 4 + 1 : ℕ) : ℝ)))) U
      (𝓝 (posW (3 / 4) a)) := by
    refine hX.congr fun i => ?_
    simp only [Function.comp]
    exact sub_add_cancel _ _
  have hε' : ∀ᶠ i in U, ‖(m i : ℂ) * v i‖ ≤ 2 * π - π * ε / 4 := hmv.mono fun i h => h.trans (by linarith)
  have hsmall : π * ε / 4 < 2 * π := by nlinarith
  have T2 := seq_dF H hk (by positivity) hsmall hmt hε'
    (hQ'.mono fun i h => h _ le_rfl)
  have T3 : Tendsto (fun i => kap (m i * v i) * exp (2 * π * I
      * pos (S i).comp (m i) (v i) ((S i).w (v i) (s i - ((m i / 4 + 1 : ℕ) : ℝ))))) U
      (𝓝 (kap a * exp (2 * π * I * posW (3 / 4) a))) :=
    (kap_tendsto ha2 ha).mul ((Complex.continuous_exp.tendsto _).comp (hX'.const_mul _))
  have T4 := T2.add T3
  rw [zero_add, kap_exp (by norm_num) ha2 hσa] at T4
  refine lim_ne_A ha2 (tendsto_nhds_unique (T4.congr' ?_) T1)
  filter_upwards [hit, seq_e H hk (by positivity) hsmall hmt hε'] with i a1 a2
  rw [a1, ch_pos a2.2, sub_add_cancel]; rfl

set_option maxHeartbeats 1000000 in
/-- The critical values in the proof of Lemma 20.4, `s > s_*`. -/
lemma cvB (H : Fam S r) (U : Ultrafilter ι) (hL : Lg S U) {ε C : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1 / 1000)
    (h203 : ∀ᶠ i in U, C203 (S i) ε C) {η ρ s : ι → ℝ}
    {v τ : ι → ℂ} {t : ι → ℕ} (hη : ∀ᶠ i in U, η i ≤ 1 / 1000) (hη0 : Tendsto η U (𝓝 0))
    (hOn : ∀ᶠ i in U, On (S i) (η i) (ρ i) (v i) (τ i))
    (hs : ∀ᶠ i in U, (1 - ε / 2) * (S i).q < s i ∧ s i ≤ (S i).q - ρ i)
    (ht : ∀ᶠ i in U, t i ≤ ll (S i).q * (S i).n)
    (hPQ : Tendsto (fun i => ‖(S i).z (v i) (t i) + (S i).w (v i) (s i)‖
      / ‖(S i).comp.e ⌈(S i).q - s i⌉₊ (v i)‖) U (𝓝 0)) : False := by
  have hk := hL.k_top H
  have hbas := On.basic H hL
  have hπ := Real.pi_gt_three
  have hη1 : ∀ᶠ i in U, η i ≤ 1 := hη.mono fun i h => h.trans (by norm_num)
  obtain ⟨hmt, hmv, hw⟩ := pkgB H hL h0 h1 h203 hη hOn hs
  set m : ι → ℕ := fun i => ⌈(S i).q - s i⌉₊ with hm
  obtain ⟨a, ha1, ha⟩ := ulim U hmv
  have hmr : Tendsto (fun i => ((m i : ℕ) : ℝ)) U atTop := tendsto_natCast_atTop_atTop.comp hmt
  have hρ0 : ∀ᶠ i in U, 0 < ρ i := by
    filter_upwards [hbas, hOn, hη1] with i a2 a3 a4 using (a2 _ _ _ _ a4 a3).1
  -- `s = q - m + x`, `x ∈ [0,1)`
  have hfl : ∀ᶠ i in U, (S i).q - s i ≤ m i ∧ (m i : ℝ) < (S i).q - s i + 1 ∧ (4 : ℝ) ≤ m i ∧ ρ i ≤ m i := by
    filter_upwards [hs, hmr.eventually_ge_atTop 4, hρ0] with i a1 a2 a3
    have b1 : (S i).q - s i ≤ m i := Nat.le_ceil _
    exact ⟨b1, Nat.ceil_lt_add_one (by linarith [a1.2]), a2, by linarith [a1.2]⟩
  set x : ι → ℝ := fun i => s i - (S i).q + m i with hx
  have hdiv : ∀ i, ((m i / 2 : ℕ) : ℝ) ≤ m i / 2 := fun i => by exact_mod_cast Nat.cast_div_le
  have hrange : ∀ᶠ i in U, ∀ ν : ℕ, ν ≤ m i / 2 + 1 → x i ∈ Icc (0 : ℝ) 1 ∧ ρ i / 2 ≤ ((m i + ν : ℕ) : ℝ) ∧
      ((m i + ν : ℕ) : ℝ) ≤ ε * (S i).q ∧ 1 / 3 * (m i : ℝ) ≤ ((m i + ν : ℕ) : ℝ) ∧
      ((m i + ν : ℕ) : ℝ) ≤ 3 * m i := by
    filter_upwards [hfl, hs, hρ0, (hL.qr.const_mul_atTop h0).eventually_ge_atTop 20] with i a1 a2 a3 a4 ν hν
    have b1 : (ν : ℝ) ≤ m i / 2 + 1 := by
      have : (ν : ℝ) ≤ ((m i / 2 : ℕ) : ℝ) + 1 := by exact_mod_cast hν
      linarith [hdiv i]
    have b2 : (0 : ℝ) ≤ ν := Nat.cast_nonneg _
    push_cast
    refine ⟨⟨by simp only [hx]; linarith, by simp only [hx]; linarith⟩, by linarith, ?_, by linarith, by linarith⟩
    linarith [a2.1]
  have hpt : ∀ i (ν : ℕ), s i - ν = (S i).q - ((m i + ν : ℕ) : ℝ) + x i := fun i ν => by
    simp only [hx]; push_cast; ring
  obtain ⟨C', hC', hCb⟩ := pos_bdd (σ₀ := 1 / 3) (σ₁ := 3) (M := 1) (by norm_num) (by linarith)
  have hQ' : ∀ᶠ i in U, ∀ ν : ℕ, ν ≤ m i / 2 + 1 →
      ‖pos (S i).comp (m i) (v i) ((S i).w (v i) (s i - ν))‖ ≤ C' + 2 := by
    refine ev_all' fun ν M hM' hν => ?_
    obtain ⟨-, -, hw'⟩ := pkgB H (hL.mono hM') h0 h1 (h203.filter_mono hM') (hη.filter_mono hM')
      (hOn.filter_mono hM') (hs.filter_mono hM')
    obtain ⟨-, -, b3, -, b5, b6, b7⟩ := hw' (fun i => m i + ν i) x (by
      filter_upwards [hrange.filter_mono hM', hν] with i a1 a2 using a1 _ a2)
    filter_upwards [b3, b5, Metric.tendsto_nhds.1 b6 1 one_pos, Metric.tendsto_nhds.1 b7 (1 / 2) (by norm_num)]
      with i a1 a2 a3 a4
    rw [dist_zero_right] at a4
    rw [dist_eq_norm] at a3
    rw [hpt]
    have b8 := (hCb _ a1).2
    simp only at b8
    set z := pos (S i).comp (m i + ν i) (v i) ((S i).w (v i) ((S i).q - ((m i + ν i : ℕ) : ℝ) + x i))
    set e := (S i).comp.e (m i + ν i) (v i) / (S i).comp.e (m i) (v i) with he
    have b9 : ‖e‖ ≤ 2 := by
      have := norm_le_norm_add_norm_sub' e 1; rw [norm_one] at this; linarith
    have b10 : ‖e * z‖ ≤ 1 / 2 := by
      rw [norm_mul]; nlinarith [norm_nonneg z, a2.1, norm_nonneg e]
    have e1 : ∀ p u y : ℂ, p = (p - u - y) + u + y := fun p u y => by ring
    rw [e1 (pos (S i).comp (m i) (v i) _) (posU (((m i + ν i : ℕ) : ℝ) / m i) (m i * v i)) (e * z)]
    refine norm_add₃_le.trans ?_
    have a4' := a4.le
    simp only [hm] at a4' b8 ⊢
    linarith
  have hGs : ∀ᶠ i in U, (S i).G (v i) 0 < (2 : ℝ) ^ (-((S i).n * s i)) := by
    obtain ⟨-, -, -, b4, -⟩ := hw m x (by filter_upwards [hrange] with i a1; simpa using a1 0 (by omega))
    refine b4.mono fun i h => ?_
    have := hpt i 0
    simp only [Nat.cast_zero, sub_zero, add_zero] at this
    rwa [this]
  have hit : ∀ᶠ i in U, ∀ ν : ℕ, ((S i).F (v i))^[ν] ((S i).w (v i) (s i)) = (S i).w (v i) (s i - ν) := by
    filter_upwards [hGs, hbas, hOn, hη1] with i a1 a2 a3 a4 ν
    exact Rec.F_iter_w (a2 _ _ _ _ a4 a3).2.2.2.2.2.2 (H.hn i) a1 ν
  have hΛ : Tendsto (fun i => ((m i / 2 : ℕ) : ℝ) / m i) U (𝓝 (1 / 2)) := by
    simpa using div_ratio hmt (k := 2) (by norm_num)
  have hvr : ∀ᶠ i in U, ‖v i‖ < r := by
    filter_upwards [hbas, hOn, hη1] with i a2 a3 a4 using (a2 _ _ _ _ a4 a3).2.2.2.2.2.1
  have T1 := cv_core H U hL (m := m) (Λ := fun i => m i / 2) (t := t) (v := v) (P := fun i => (S i).z (v i) (t i))
    (Q := fun i => (S i).w (v i) (s i)) (a := a) (lam := 1 / 2) (R := C' + 2) hmt ha (by linarith) (by norm_num)
    (by nlinarith [norm_nonneg a]) hΛ hvr (On.lv H hL hη1 hOn) (ht.mono fun i h => ⟨rfl, h⟩) (by
      filter_upwards [hQ', hit] with i a1 a2 ν hν
      rw [a2]; exact a1 ν hν) hPQ
  -- the direct limit, in the chart at the turn `y = m + Λ + 1`
  set y : ι → ℕ := fun i => m i + (m i / 2 + 1) with hy
  obtain ⟨hyt, hyv, -, -, hpy, -, -⟩ := hw y x (by filter_upwards [hrange] with i a1 using a1 _ le_rfl)
  have hinv : Tendsto (fun i => 1 / (m i : ℝ)) U (𝓝 0) := hmr.const_div_atTop 1
  have hym : Tendsto (fun i => (y i : ℝ) / m i) U (𝓝 (3 / 2)) := by
    have := (hΛ.add hinv).const_add 1
    rw [show (1 : ℝ) + (1 / 2 + 0) = 3 / 2 by norm_num] at this
    refine this.congr' ?_
    filter_upwards [hmr.eventually_gt_atTop 0] with i a1
    simp only [hy]; push_cast; field_simp
  have hmne : ∀ᶠ i in U, (m i : ℂ) ≠ 0 := (hmt.eventually_gt_atTop 0).mono fun i h => by exact_mod_cast h.ne'
  have hyva : Tendsto (fun i => (y i : ℂ) * v i) U (𝓝 ((3 / 2 : ℝ) * a)) := by
    have := ((Complex.continuous_ofReal.tendsto (3 / 2)).comp hym).mul ha
    refine this.congr' ?_
    filter_upwards [hmne] with i a1
    change ((((y i : ℝ) / (m i : ℝ) : ℝ)) : ℂ) * ((m i : ℂ) * v i) = _
    push_cast; field_simp
  have hp0 : Tendsto (fun i => pos (S i).comp (y i) (v i) ((S i).w (v i) ((S i).q - y i + x i))) U (𝓝 0) := by
    have h2 : Tendsto (fun i => |η i| + |C| * ((ls (S i).q : ℝ) / ρ i)) U (𝓝 0) := by
      have h3 : Tendsto (fun i => (ls (S i).q : ℝ) / ρ i) U (𝓝 0) := by
        rw [Metric.tendsto_nhds]
        intro δ hδ
        filter_upwards [hL.rpow_small (show (1 / 25 : ℝ) < 3 / 20 by norm_num) (half_pos hδ), hOn, hρ0]
          with i a1 a2 a3
        rw [dist_zero_right, Real.norm_of_nonneg (by positivity), div_lt_iff₀ a3]
        have := ls_le (S i).q
        nlinarith [a2.lo]
      simpa using hη0.abs.add (h3.const_mul |C|)
    refine squeeze_zero_norm' ?_ h2
    filter_upwards [hpy, hfl, hρ0] with i a1 a2 a3
    have b1 : ρ i ≤ y i := a2.2.2.2.trans (by exact_mod_cast Nat.le_add_right _ _)
    refine a1.2.trans ?_
    have b2 : (0 : ℝ) < y i := a3.trans_le b1
    have b3 : η i * ρ i + C * ls (S i).q ≤ (|η i| + |C| * ((ls (S i).q : ℝ) / ρ i)) * ρ i := by
      rw [add_mul, mul_assoc |C|, div_mul_cancel₀ _ a3.ne']
      gcongr <;> exact le_abs_self _
    have b4 : 0 ≤ |η i| + |C| * ((ls (S i).q : ℝ) / ρ i) := by positivity
    rw [div_le_iff₀ (by positivity)]
    refine b3.trans (mul_le_mul_of_nonneg_left ?_ b4)
    nlinarith
  have h32 : ‖((3 / 2 : ℝ) * a : ℂ)‖ < 2 * π := by
    rw [norm_mul, Complex.norm_real]; norm_num; linarith
  have hyv' : ∀ᶠ i in U, ‖(y i : ℂ) * v i‖ ≤ 2 * π - 1 := hyv.mono fun i h => h.trans (by linarith)
  have T2 := seq_dF H hk one_pos (by linarith) hyt hyv' (hpy.mono fun i h => h.1)
  have T3 : Tendsto (fun i => kap (y i * v i) * exp (2 * π * I
      * pos (S i).comp (y i) (v i) ((S i).w (v i) ((S i).q - y i + x i)))) U (𝓝 (kap ((3 / 2 : ℝ) * a))) := by
    have := (kap_tendsto h32 hyva).mul ((Complex.continuous_exp.tendsto _).comp (hp0.const_mul (2 * π * I)))
    simpa [Function.comp] using this
  have T4 := T2.add T3
  rw [zero_add] at T4
  have T5 := ((Complex.continuous_ofReal.tendsto (3 / 2)).comp hym).mul T1
  refine lim_ne_B (ha1.trans (by norm_num)) (tendsto_nhds_unique (T4.congr' ?_) T5)
  filter_upwards [hit, seq_e H hk one_pos (by linarith) hyt hyv', hmne] with i a1 a2 a3
  rw [a1, ch_pos a2.2, sub_add_cancel, hpt]
  simp only [Function.comp, hy]
  change _ = _ * (_ * (deriv ((S i).comp.F (v i)) _ - 1))
  push_cast; field_simp

end

end MLC.SibP
