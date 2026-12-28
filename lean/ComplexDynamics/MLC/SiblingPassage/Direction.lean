/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.DirectionLimit

@[expose] public section

/-! # SiblingPassage, Direction

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part M4 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

lemma Rec.ze_cont {R : Rec} {v : ℂ} (T : Bot (R.c v) (R.Bo v) (R.G v)) (j : ℕ) :
    ContinuousOn (R.ze v j) {s | R.G v 0 < (2 : ℝ) ^ (-(R.n * (j + s)))} := by
  refine T.diff.continuousOn.comp (((dp_cont _).comp (continuous_const.mul
    (continuous_const.add continuous_id))).continuousOn) fun s hs => ?_
  simpa [dp_re] using hs

/-- One interval in the proof of Lemma 20.5: the lift of `ζ₀` over a disk without critical values stays within a
constant times the distance to a critical point, in the chart at `l`. -/
lemma one_interval {R : Rec} {v : ℂ} {l : ℕ} (hE : Est R.comp l v (1 / 400)) (hl : (0 : ℝ) < l)
    (hv : ‖(l : ℂ) * v‖ ≤ 2 * cw) {a b : ℝ} {c₀ : ℂ} {ϱ : ℝ} (hϱ : 0 < ϱ)
    (hcv : ∀ y : ℂ, deriv (R.F v)^[l] y = 0 → (R.F v)^[l] y ∉ ball c₀ ϱ)
    (hz : ∀ s ∈ Icc a b, R.ze v 0 s ∈ closedBall c₀ (ϱ / 2))
    (hc : ContinuousOn (R.ze v l) (Icc a b)) (hF : ∀ s ∈ Icc a b, (R.F v)^[l] (R.ze v l s) = R.ze v 0 s)
    {κ : ℂ} (hκ : deriv (R.F v)^[l] κ = 0) (hκp : pos R.comp l v κ ∈ ball (-1 / 2 : ℂ) (1 / 50))
    (ha : pos R.comp l v (R.ze v l a) ∈ ball (-1 / 2 : ℂ) (1 / 100)) {K : ℝ}
    (hK : ‖R.comp.b l v (R.ze v l a) - R.comp.b l v κ‖ ≤ K) (hKs : 32768 * K / (π * l) ≤ 1 / 100) :
    ∀ s ∈ Icc a b, pos R.comp l v (R.ze v l s) ∈ ball (-1 / 2 : ℂ) (1 / 50) ∧
      ‖R.comp.b l v (R.ze v l s) - R.comp.b l v (R.ze v l a)‖ ≤ 3 * 32768 * K := by
  obtain ⟨P, hP, hP'⟩ := Rec.poly R v l
  have he := hE.he
  have hen : 0 < ‖R.comp.e l v‖ := norm_pos_iff.2 he
  have hπ := Real.pi_pos
  have ha' : pos R.comp l v (R.ze v l a) ∈ ball (-1 / 2 : ℂ) (1 / 50) := ball_subset_ball (by norm_num) ha
  have hbx : ∀ z : ℂ, R.comp.bx l v (pos R.comp l v z) = R.comp.b l v z := fun z => by rw [Comp.bx, ch_pos he]
  -- the distance to the critical point
  have h1 := (hE.bx_lips hl hv ha' hκp).1
  rw [hbx, hbx] at h1
  have hd : ‖κ - R.ze v l a‖ ≤ ‖R.comp.e l v‖ * (K / (π * l)) := by
    have e : κ - R.ze v l a = R.comp.e l v * (pos R.comp l v κ - pos R.comp l v (R.ze v l a)) := by
      rw [pos, pos]; field_simp; ring
    rw [e, norm_mul, norm_sub_rev]
    gcongr
    rw [le_div_iff₀ (by positivity)]; linarith
  have hlift := lift_disk P hϱ (b := c₀) (fun x hx => by
      rw [hP'] at hx; rw [show P.eval x = (R.F v)^[l] x from congrFun hP x]; exact hcv x hx) hc
    (fun s hs => by rw [show P.eval (R.ze v l s) = _ from congrFun hP _, hF s hs]; exact hz s hs) (κ := κ)
    (by rw [hP']; exact hκ)
  intro s hs
  have h2 := hlift s hs
  have h3 : ‖pos R.comp l v (R.ze v l s) - pos R.comp l v (R.ze v l a)‖ ≤ 32768 * K / (π * l) := by
    have e : pos R.comp l v (R.ze v l s) - pos R.comp l v (R.ze v l a) = (R.ze v l s - R.ze v l a) / R.comp.e l v := by
      rw [pos, pos]; field_simp; ring
    rw [e, norm_div, div_le_iff₀ hen]
    calc _ ≤ 32768 * ‖κ - R.ze v l a‖ := h2
      _ ≤ 32768 * (‖R.comp.e l v‖ * (K / (π * l))) := by gcongr
      _ = _ := by ring
  have h4 : pos R.comp l v (R.ze v l s) ∈ ball (-1 / 2 : ℂ) (1 / 50) := by
    rw [mem_ball, dist_eq_norm] at ha ⊢
    have := norm_sub_le_norm_sub_add_norm_sub (pos R.comp l v (R.ze v l s)) (pos R.comp l v (R.ze v l a)) (-1 / 2)
    linarith
  refine ⟨h4, ?_⟩
  have h5 := (hE.bx_lips hl hv h4 ha').2
  rw [hbx, hbx] at h5
  calc _ ≤ _ := h5
    _ ≤ 3 * π * l * (32768 * K / (π * l)) := by gcongr
    _ = _ := by field_simp

/-- the growth along the intervals is `o(l)` -/
lemma growth_small {ι : Type*} {S : ι → Rec} {L : Filter ι} (hL : Lg S L) {A κ : ℝ} (hκ : 0 < κ) :
    ∀ᶠ i in L, Real.exp (Real.log (2 * (S i).q) / 100) * (l1 (S i).q + A * Real.log (2 * (S i).q) * ls (S i).q)
      ≤ κ * ll (S i).q := by
  have hA := abs_nonneg A
  filter_upwards [hL.qr.eventually_ge_atTop 1,
    hL.rpow_small (show (9 / 100 : ℝ) < 1 / 10 by norm_num)
      (show 0 < κ / (4 * (2 + |A| * 200)) by positivity),
    (hL.rpow_top (a := 1 / 10) (by norm_num)).eventually_ge_atTop 2] with i a1 a2 a3
  set q : ℝ := ((S i).q : ℝ) with hq
  have hq0 : 0 < q := by linarith
  have hl : q ^ (1 / 10 : ℝ) / 2 ≤ ll (S i).q := by
    have := Nat.lt_floor_add_one (q ^ (1 / 10 : ℝ))
    rw [ll]; linarith
  have hlog : Real.log (2 * q) ≤ 200 * q ^ (1 / 100 : ℝ) := by
    have h1 := Real.log_le_rpow_div (x := 2 * q) (by positivity) (show (0 : ℝ) < 1 / 100 by norm_num)
    rw [Real.mul_rpow (by norm_num) hq0.le] at h1
    have h2 : (2 : ℝ) ^ (1 / 100 : ℝ) ≤ 2 := by
      calc (2 : ℝ) ^ (1 / 100 : ℝ) ≤ 2 ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le (by norm_num) (by norm_num)
        _ = 2 := Real.rpow_one 2
    have h3 : 0 ≤ q ^ (1 / 100 : ℝ) := by positivity
    nlinarith
  have hexp : Real.exp (Real.log (2 * q) / 100) ≤ 2 * q ^ (1 / 100 : ℝ) := by
    rw [show Real.log (2 * q) / 100 = (1 / 100 : ℝ) * Real.log (2 * q) by ring, ← Real.log_rpow (by positivity),
      Real.exp_log (by positivity), Real.mul_rpow (by norm_num) hq0.le]
    have : (2 : ℝ) ^ (1 / 100 : ℝ) ≤ 2 := by
      calc (2 : ℝ) ^ (1 / 100 : ℝ) ≤ 2 ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le (by norm_num) (by norm_num)
        _ = 2 := Real.rpow_one 2
    gcongr
  have hl1 : (l1 (S i).q : ℝ) ≤ 2 * q ^ (8 / 100 : ℝ) := by
    have h1 := Nat.ceil_lt_add_one (show 0 ≤ q ^ (3 / 50 : ℝ) by positivity)
    have h2 : q ^ (3 / 50 : ℝ) ≤ q ^ (8 / 100 : ℝ) := Real.rpow_le_rpow_of_exponent_le a1 (by norm_num)
    have h3 : (1 : ℝ) ≤ q ^ (8 / 100 : ℝ) := Real.one_le_rpow a1 (by norm_num)
    rw [l1]; linarith
  have hls : (ls (S i).q : ℝ) ≤ q ^ (1 / 25 : ℝ) := ls_le _
  have hlogls : |A| * Real.log (2 * q) * ls (S i).q ≤ |A| * 200 * q ^ (8 / 100 : ℝ) := by
    have h0 : 0 ≤ Real.log (2 * q) := Real.log_nonneg (by linarith)
    calc |A| * Real.log (2 * q) * ls (S i).q ≤ |A| * (200 * q ^ (1 / 100 : ℝ)) * q ^ (1 / 25 : ℝ) := by gcongr
      _ = |A| * 200 * (q ^ (1 / 100 : ℝ) * q ^ (1 / 25 : ℝ)) := by ring
      _ ≤ |A| * 200 * q ^ (8 / 100 : ℝ) := by
          rw [← Real.rpow_add hq0]
          gcongr
          norm_num
  have hAl : A * Real.log (2 * q) * ls (S i).q ≤ |A| * Real.log (2 * q) * ls (S i).q := by
    have h0 : 0 ≤ Real.log (2 * q) := Real.log_nonneg (by linarith)
    gcongr; exact le_abs_self A
  have hsum : (l1 (S i).q : ℝ) + A * Real.log (2 * q) * ls (S i).q ≤ (2 + |A| * 200) * q ^ (8 / 100 : ℝ) := by
    linarith
  have hsum0 : 0 ≤ (l1 (S i).q : ℝ) + A * Real.log (2 * q) * ls (S i).q ∨
      (l1 (S i).q : ℝ) + A * Real.log (2 * q) * ls (S i).q < 0 := le_or_gt _ _
  have hprod : q ^ (1 / 100 : ℝ) * q ^ (8 / 100 : ℝ) = q ^ (9 / 100 : ℝ) := by
    rw [← Real.rpow_add hq0]; norm_num
  rcases hsum0 with h | h
  · calc _ ≤ 2 * q ^ (1 / 100 : ℝ) * ((2 + |A| * 200) * q ^ (8 / 100 : ℝ)) := by gcongr
      _ = 2 * (2 + |A| * 200) * q ^ (9 / 100 : ℝ) := by rw [← hprod]; ring
      _ ≤ 2 * (2 + |A| * 200) * (κ / (4 * (2 + |A| * 200)) * q ^ (1 / 10 : ℝ)) := by gcongr
      _ = κ * (q ^ (1 / 10 : ℝ) / 2) := by field_simp; ring
      _ ≤ _ := by gcongr
  · have : Real.exp (Real.log (2 * q) / 100) * ((l1 (S i).q : ℝ) + A * Real.log (2 * q) * ls (S i).q) < 0 :=
      mul_neg_of_pos_of_neg (Real.exp_pos _) h
    have : 0 ≤ κ * ll (S i).q := by positivity
    linarith

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

/-- The direction step in the proof of Lemma 20.5: "For every `δ > 0` there is `c₄ > 0` such that for large `p`,
`l_* ≤ |b| ≤ c₄ l` implies `|b/|b| + 1| < δ`", while `ζ_l(s)` is in the outgoing chart at `l`. -/
theorem direction (H : Fam S r) (hL : Lg S L) {ε C : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1 / 1000)
    (h203 : ∀ᶠ i in L, C203 (S i) ε C) {δ : ℝ} (hδ : 0 < δ) : ∃ c₄ > 0, ∀ᶠ i in L, ∀ (ρ s : ℝ) (v τ : ℂ),
      On (S i) (1 / 1000) ρ v τ → (ls (S i).q : ℝ) ≤ s → s ≤ (S i).q - ρ →
      pos (S i).comp (ll (S i).q) v ((S i).ze v (ll (S i).q) s) ∈ ball (-1 / 2 : ℂ) (1 / 50) →
      (ls (S i).q : ℝ) ≤ ‖(S i).comp.b (ll (S i).q) v ((S i).ze v (ll (S i).q) s)‖ →
      ‖(S i).comp.b (ll (S i).q) v ((S i).ze v (ll (S i).q) s)‖ ≤ c₄ * ll (S i).q →
      ‖(S i).comp.b (ll (S i).q) v ((S i).ze v (ll (S i).q) s)
        / ‖(S i).comp.b (ll (S i).q) v ((S i).ze v (ll (S i).q) s)‖ + 1‖ < δ := by
  have key : ∃ N : ℕ, ∀ᶠ i in L, ∀ x : ℝ × ℝ × ℂ × ℂ,
      (On (S i) (1 / 1000) x.1 x.2.2.1 x.2.2.2 ∧ (ls (S i).q : ℝ) ≤ x.2.1 ∧ x.2.1 ≤ (S i).q - x.1 ∧
        pos (S i).comp (ll (S i).q) x.2.2.1 ((S i).ze x.2.2.1 (ll (S i).q) x.2.1) ∈ ball (-1 / 2 : ℂ) (1 / 50) ∧
        (ls (S i).q : ℝ) ≤ ‖(S i).comp.b (ll (S i).q) x.2.2.1 ((S i).ze x.2.2.1 (ll (S i).q) x.2.1)‖ ∧
        ‖(S i).comp.b (ll (S i).q) x.2.2.1 ((S i).ze x.2.2.1 (ll (S i).q) x.2.1)‖
          ≤ 1 / ((N : ℝ) + 1) * ll (S i).q) →
      ‖(S i).comp.b (ll (S i).q) x.2.2.1 ((S i).ze x.2.2.1 (ll (S i).q) x.2.1)
        / ‖(S i).comp.b (ll (S i).q) x.2.2.1 ((S i).ze x.2.2.1 (ll (S i).q) x.2.1)‖ + 1‖ < δ := by
    refine by_ultraN fun U hU1 hU2 x hx => ?_
    by_contra hneg
    have hneg' := Ultrafilter.eventually_not.2 hneg
    have hL' : Lg (S ∘ Prod.snd) (U : Filter (ℕ × ι)) := hL.comp' hU2
    refine dir_core (H.comp' Prod.snd) U hL' h0 h1 (hU2.eventually h203) (ρ := fun i => (x i).1)
      (s := fun i => (x i).2.1) (v := fun i => (x i).2.2.1) (τ := fun i => (x i).2.2.2) (hx.mono fun i h => h.1)
      (hx.mono fun i h => ⟨h.2.1, h.2.2.1⟩) (hx.mono fun i h => h.2.2.2.1) (hx.mono fun i h => h.2.2.2.2.1) ?_ hδ
      (hneg'.mono fun i h => not_lt.1 h)
    refine squeeze_zero' (Eventually.of_forall fun i => by positivity) ?_ (inv_top hU1)
    filter_upwards [hx, hL'.l_top.eventually_gt_atTop 0] with i a1 a2
    have a3 : (0 : ℝ) < (ll ((S ∘ Prod.snd) i).q : ℕ) := by exact_mod_cast a2
    rw [div_le_iff₀ a3]; exact a1.2.2.2.2.2
  obtain ⟨N, hN⟩ := key
  refine ⟨1 / ((N : ℝ) + 1), by positivity, ?_⟩
  filter_upwards [hN] with i a1 ρ s v τ b1 b2 b3 b4 b5 b6
  exact a1 (ρ, s, v, τ) ⟨b1, b2, b3, b4, b5, b6⟩

end

end MLC.SibP
