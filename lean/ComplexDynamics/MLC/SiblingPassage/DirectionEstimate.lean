/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.Direction

@[expose] public section

/-! # SiblingPassage, Direction Estimate

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part M5 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

/-- the units at the turns `m_s` do not vanish -/
lemma e_ne (H : Fam S r) (hL : Lg S L) {ε C : ℝ} (h0 : 0 < ε) (h1 : ε ≤ 1 / 1000)
    (h203 : ∀ᶠ i in L, C203 (S i) ε C) : ∀ᶠ i in L, ∀ (ρ a : ℝ) (v τ : ℂ), On (S i) (1 / 1000) ρ v τ →
      (ls (S i).q : ℝ) ≤ a → a ≤ (S i).q - ρ → (S i).comp.e (mt (S i).q ε a) v ≠ 0 := by
  have key : ∀ᶠ i in L, ∀ x : ℝ × ℝ × ℂ × ℂ,
      (On (S i) (1 / 1000) x.1 x.2.2.1 x.2.2.2 ∧ (ls (S i).q : ℝ) ≤ x.2.1 ∧ x.2.1 ≤ (S i).q - x.1) →
      (S i).comp.e (mt (S i).q ε x.2.1) x.2.2.1 ≠ 0 := by
    refine by_ultra fun U hU x hx => ?_
    have hL' := hL.mono hU
    have hπ := Real.pi_gt_three
    obtain ⟨c1, c2, -, -, -⟩ := pair_lim H U hL' h0 h1 (h203.filter_mono hU) (η := fun _ => 1 / 1000)
      (δ := fun _ => 0) (ρ := fun i => (x i).1) (a := fun i => (x i).2.1) (s := fun i => (x i).2.1)
      (v := fun i => (x i).2.2.1) (τ := fun i => (x i).2.2.2) (Eventually.of_forall fun _ => le_rfl)
      (Eventually.of_forall fun _ => ⟨le_rfl, zero_le_one⟩) (hx.mono fun i h => h.1) (by
        filter_upwards [hx] with i a1
        refine ⟨a1.2.1, le_rfl, a1.2.2, ?_⟩
        have : (0 : ℝ) ≤ (S i).q := Nat.cast_nonneg _
        by_cases h : (x i).2.1 ≤ (1 - ε / 2) * (S i).q
        · exact Or.inl ⟨h, by linarith, by nlinarith⟩
        · exact Or.inr ⟨not_le.1 h, by linarith⟩)
    have he := seq_e H (hL'.k_top H) (ε := π * ε / 4) (by positivity) (by nlinarith) c1 c2
    exact he.mono fun i h => h.2
  filter_upwards [key] with i a1 ρ a v τ b1 b2 b3 using a1 (ρ, a, v, τ) ⟨b1, b2, b3⟩

set_option maxHeartbeats 1000000 in
/-- **[Jas26b, Lemma 20.5]** "For large `p`, if `q^{3/20} ≤ ρ ≤ q^{1/4}` and `|τ| ≤ ηρ`, then `ζ_l(s)` lies within
`1/50` of `-1/2` in the chart at `l` and `|b_l(ζ_l(s))| = o(l)` (`-4 ≤ s ≤ q - ρ`), (20.7)."

`η` is the constant of Lemma 20.4 (`lemma_20_4`), and the statement holds for every smaller `η` too.
Hypotheses:
* `h194`: the conclusion of [Jas26b, Lemma 19.4] (NEW), as stated in the paper: at every parameter with
  `|T - q| ≤ q^{1/4}`, for `-4 ≤ s ≤ l_*` the point `ζ_l(s)` is defined (`G_c(0) < 2^{-n(l+s)}`), lies within `1/50` of
  `-1/2` in the chart at `l`, and `b_l(ζ_l(s)) = o(l₁)` uniformly in `s`. It is not proved in this file.
* `hcrit`: the paragraph "Critical points" of the proof of Lemma 20.5 (NEW): there are `c' > 0` and `C` such that for
  `1 ≤ i ≤ c' l` there is a critical point `κ_i` of `F^l` in the outgoing chart at `l` with `b_l(κ_i) = -i + O(1)`. The
  paper derives it from [Jas26b, Lemma 18.5, Proposition 18.4] (the zero `τ_*` of `Ψ`) and Lemma 20.1(b) (holomorphic
  motion of the roots of `f^j = 0`, [Sło91], ACCEPTED), with `c' = c'_2/2`; that derivation is not formalized here. -/
theorem lemma_20_5 (H : Fam S r) (hL : Lg S L)
    (h194 : ∀ κ > 0, ∀ᶠ i in L, ∀ v τ : ℂ, Tq (S i).q v τ → ‖τ‖ ≤ ((S i).q : ℝ) ^ (1 / 4 : ℝ) →
      ∀ s ∈ Icc (-4 : ℝ) (ls (S i).q), (S i).G v 0 < (2 : ℝ) ^ (-((S i).n * ((ll (S i).q : ℝ) + s))) ∧
        pos (S i).comp (ll (S i).q) v ((S i).ze v (ll (S i).q) s) ∈ ball (-1 / 2 : ℂ) (1 / 50) ∧
        ‖(S i).comp.b (ll (S i).q) v ((S i).ze v (ll (S i).q) s)‖ ≤ κ * l1 (S i).q)
    (hcrit : ∃ c' > 0, ∃ Cκ : ℝ, ∀ᶠ i in L, ∀ (ρ : ℝ) (v τ : ℂ), On (S i) (1 / 1000) ρ v τ →
      ∀ j : ℕ, 1 ≤ j → (j : ℝ) ≤ c' * ll (S i).q → ∃ κ : ℂ, deriv ((S i).F v)^[ll (S i).q] κ = 0 ∧
        pos (S i).comp (ll (S i).q) v κ ∈ ball (-1 / 2 : ℂ) (1 / 50) ∧
        ‖(S i).comp.b (ll (S i).q) v κ + j‖ ≤ Cκ) :
    ∃ η > 0, η ≤ cw / 10 ∧ η ≤ 1 / 1000 ∧ ∀ κ > 0, ∀ᶠ i in L, ∀ (ρ : ℝ) (v τ : ℂ), On (S i) η ρ v τ →
      ∀ s ∈ Icc (-4 : ℝ) ((S i).q - ρ),
        pos (S i).comp (ll (S i).q) v ((S i).ze v (ll (S i).q) s) ∈ ball (-1 / 2 : ℂ) (1 / 50) ∧
        ‖(S i).comp.b (ll (S i).q) v ((S i).ze v (ll (S i).q) s)‖ ≤ κ * ll (S i).q := by
  obtain ⟨ε, η, c₃, C₃, h0, h1, hη0, hηcw, hη1, hc₃, hC₃, ⟨C, hC, h203⟩, -, hcov⟩ := lemma_20_4 H hL
  obtain ⟨c', hc', Cκ, hcr⟩ := hcrit
  set A : ℝ := 3 * 32768 with hA
  set δ : ℝ := 1 / (C₃ * A * 100 + 100) with hδ
  have hδ0 : 0 < δ := by positivity
  have hδ1 : δ ≤ 1 / 100 := by
    rw [hδ, div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith [mul_pos hC₃ (show (0 : ℝ) < A by norm_num)]
  have hδC : C₃ * (A * δ) ≤ 1 / 100 := by
    rw [hδ, ← mul_assoc, mul_one_div, div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  obtain ⟨c₄₀, hc₄₀, hdir⟩ := direction H hL h0 h1 h203 hδ0
  set c₄ := min c₄₀ (min c' (1 / (32768 * 100))) with hc₄
  have hc₄0 : 0 < c₄ := by positivity
  have hc₄1 : c₄ ≤ c₄₀ := min_le_left _ _
  have hc₄2 : c₄ ≤ c' := (min_le_right _ _).trans (min_le_left _ _)
  have hc₄3 : c₄ ≤ 1 / (32768 * 100) := (min_le_right _ _).trans (min_le_right _ _)
  refine ⟨η, hη0, hηcw, hη1, fun κ hκ => ?_⟩
  obtain ⟨k₁, J₁, hJ₁, hest⟩ := Passage.exists_est H.pass (δ := 1 / 400) (by norm_num)
  have hπ := Real.pi_gt_three
  have hcw := Passage.cw_pos
  have hk := hL.k_top H
  have hlt := hL.l_top
  -- `l_*` is small compared with `l`
  have hls_l : ∀ᶠ i in L, 32768 * (2 * (ls (S i).q : ℝ)) ≤ 1 / 200 * (π * ll (S i).q) ∧
      (ls (S i).q : ℝ) ≤ ll (S i).q := by
    filter_upwards [hL.rpow_small (show (1 / 25 : ℝ) < 1 / 10 by norm_num)
      (show (0 : ℝ) < 1 / (65536 * 400) by norm_num),
      (hL.rpow_top (a := 1 / 10) (by norm_num)).eventually_ge_atTop 2] with i a1 a2
    have b1 := ls_le (S i).q
    have b2 : ((S i).q : ℝ) ^ (1 / 10 : ℝ) / 2 ≤ ll (S i).q := by
      have := Nat.lt_floor_add_one (((S i).q : ℝ) ^ (1 / 10 : ℝ))
      rw [ll]; linarith
    constructor <;> nlinarith only [hπ, a1, b1, b2]
  -- `l |v|` is small
  have hlv : ∀ᶠ i in L, ∀ (ρ : ℝ) (v τ : ℂ), On (S i) η ρ v τ → ((ll (S i).q : ℝ) : ℝ) * ‖v‖ ≤ cw := by
    filter_upwards [On.basic H hL, hL.rpow_small (show (1 / 10 : ℝ) < 1 by norm_num)
      (show 0 < cw / (4 * π) by positivity)] with i a1 a2 ρ v τ hOn
    obtain ⟨-, -, -, -, b5, -⟩ := a1 _ _ _ _ (hη1.trans (by norm_num)) hOn
    rw [Real.rpow_one] at a2
    have := ll_le (S i).q
    calc (ll (S i).q : ℝ) * ‖v‖ ≤ cw / (4 * π) * (S i).q * ‖v‖ := by gcongr; linarith
      _ = cw / (4 * π) * ((S i).q * ‖v‖) := by ring
      _ ≤ cw / (4 * π) * (4 * π) := by gcongr
      _ = cw := by field_simp
  filter_upwards [h194 κ hκ, h194 1 one_pos, hcr, hdir, hcov, On.basic H hL, hk.eventually_ge_atTop k₁,
    hlt.eventually_ge_atTop (max J₁ 1), hls_l, hlv, growth_small hL (A := C₃ * (2 * A)) (lt_min hκ (half_pos hc₄0)),
    growth_small hL (A := 0) one_pos, hL.l_small, e_ne H hL h0 h1 h203, hL.ls_top.eventually_ge_atTop 1,
    (tendsto_natCast_atTop_atTop.comp hL.ls_top).eventually_ge_atTop (Cκ + 1),
    (tendsto_natCast_atTop_atTop.comp hlt).eventually_ge_atTop (2 / c'), hL.q_top.eventually_ge_atTop 1]
    with i a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 a13 a14 a15 a16 a17 a18 ρ v τ hOn s hs
  set l := ll (S i).q with hl
  set q := (S i).q with hq
  simp only [max_le_iff] at a8
  simp only [Function.comp] at a16 a17
  obtain ⟨b1, b2, b3, -, b5, b6, T⟩ := a6 _ _ _ _ (hη1.trans (by norm_num)) hOn
  have hOn' : On (S i) (1 / 1000) ρ v τ := hOn.mono hη1 b1.le
  have hl0 : (0 : ℝ) < l := by exact_mod_cast a8.2
  have hlv2 : ‖(l : ℂ) * v‖ ≤ 2 * cw := by
    rw [norm_mul, Complex.norm_natCast]; linarith [a10 ρ v τ hOn]
  have E := (hest i a7 l a8.1 v hlv2).2
  have hexp1 : 1 ≤ Real.exp (Real.log (2 * q) / 100) := Real.one_le_exp (by
    have : (0 : ℝ) ≤ Real.log (2 * q) := Real.log_nonneg (by
      have : (1 : ℝ) ≤ q := by exact_mod_cast a18
      linarith)
    positivity)
  have hl1l : (l1 q : ℝ) ≤ l := by
    have := a12; simp only [zero_mul, add_zero, one_mul] at this
    nlinarith only [hexp1, this]
  rcases le_or_gt s (ls q) with hsl | hsl
  · -- `s ≤ l_*`: Lemma 19.4
    obtain ⟨-, c2, c3⟩ := a1 v τ hOn.T b3 s ⟨hs.1, hsl⟩
    exact ⟨c2, c3.trans (by gcongr)⟩
  -- `s ≥ l_*`: the intervals of Lemma 20.4
  obtain ⟨N, hN, x, x0, xN, hx⟩ := a5 ρ v τ hOn
  have hρl : (l : ℝ) + 5 ≤ ρ := a13.1.trans hOn.lo
  have hdomG : ∀ t : ℝ, t ≤ q - ρ → (S i).G v 0 < (2 : ℝ) ^ (-((S i).n * ((l : ℝ) + t))) := fun t ht =>
    hOn.dom (H.hn i) (by linarith)
  have hlq : l < q := by
    have : (l : ℝ) < q := by linarith [a13.2, hOn.lo]
    exact_mod_cast this
  have hF : ∀ t : ℝ, t ≤ q - ρ → ((S i).F v)^[l] ((S i).ze v l t) = (S i).ze v 0 t := by
    intro t ht
    have e : 0 + l = l := by omega
    have := Rec.F_iter_ze (j := 0) (s := t) T (H.hn i) l (by rw [e]; exact hlq)
      (by rw [e]; exact hdomG t ht)
    rw [e] at this; exact this
  have hmono : ∀ j ≤ N, x 0 ≤ x j := by
    intro j hj
    induction j with
    | zero => exact le_rfl
    | succ j ih => exact (ih (by omega)).trans (hx j (by omega)).2.1
  -- the bound along the chain
  set M : ℕ → ℝ := fun j => (1 + A * δ) ^ j * (l1 q + j * (2 * A) * ls q) with hM
  have hM0 : ∀ j, 0 ≤ M j := fun j => by positivity
  have hMmono : ∀ j ≤ N, M j ≤ M N := by
    intro j hj
    have h1 : (1 + A * δ) ^ j ≤ (1 + A * δ) ^ N := pow_le_pow_right₀ (by linarith only [hδ0]) hj
    have h2 : (j : ℝ) ≤ N := by exact_mod_cast hj
    simp only [hM]
    gcongr
  have hMN : M N ≤ min κ (c₄ / 2) * l := by
    refine le_trans ?_ a11
    have h1 : (1 + A * δ) ^ N ≤ Real.exp (Real.log (2 * q) / 100) := by
      calc (1 + A * δ) ^ N ≤ Real.exp (A * δ) ^ N := by
            gcongr; linarith [Real.add_one_le_exp (A * δ)]
        _ = Real.exp (N * (A * δ)) := by rw [← Real.exp_natCast_mul]
        _ ≤ Real.exp (Real.log (2 * q) / 100) := by
            refine Real.exp_le_exp.2 ?_
            have hlog : (0 : ℝ) ≤ Real.log (2 * q) := Real.log_nonneg (by
              have : (1 : ℝ) ≤ q := by exact_mod_cast a18
              linarith)
            calc (N : ℝ) * (A * δ) ≤ C₃ * Real.log (2 * q) * (A * δ) := by gcongr
              _ = Real.log (2 * q) * (C₃ * (A * δ)) := by ring
              _ ≤ Real.log (2 * q) * (1 / 100) := by gcongr
              _ = _ := by ring
    have h2 : (l1 q : ℝ) + N * (2 * A) * ls q ≤ l1 q + C₃ * (2 * A) * Real.log (2 * q) * ls q := by
      have : (N : ℝ) * (2 * A) * ls q ≤ C₃ * Real.log (2 * q) * (2 * A) * ls q := by gcongr
      linarith
    calc M N ≤ Real.exp (Real.log (2 * q) / 100) * (l1 q + N * (2 * A) * ls q) := by
          simp only [hM]; gcongr
      _ ≤ _ := by gcongr
  have claim : ∀ j ≤ N, ∀ t ∈ Icc (x 0) (x j),
      pos (S i).comp l v ((S i).ze v l t) ∈ ball (-1 / 2 : ℂ) (1 / 50) ∧
      ‖(S i).comp.b l v ((S i).ze v l t)‖ ≤ M j := by
    intro j
    induction j with
    | zero =>
      intro _ t ht
      have ht' : t = ls q := by rw [← x0]; exact le_antisymm ht.2 ht.1
      obtain ⟨-, c2, c3⟩ := a2 v τ hOn.T b3 t ⟨by rw [ht']; linarith [Nat.cast_nonneg (α := ℝ) (ls q)], ht'.le⟩
      exact ⟨c2, by simpa [hM] using c3⟩
    | succ j ih =>
      intro hj t ht
      obtain ⟨g1, g2, g3, g4, g5⟩ := hx j (by omega)
      rcases le_or_gt t (x j) with htj | htj
      · obtain ⟨c1, c2⟩ := ih (by omega) t ⟨ht.1, htj⟩
        refine ⟨c1, c2.trans ?_⟩
        simp only [hM]
        have : (1 + A * δ) ^ j ≤ (1 + A * δ) ^ (j + 1) := pow_le_pow_right₀ (by linarith only [hδ0]) (by omega)
        gcongr
        · exact_mod_cast (by omega : j ≤ j + 1)
      · set a := x j with ha
        obtain ⟨p1, p2⟩ := ih (by omega) a ⟨hmono j (by omega), le_rfl⟩
        set B := ‖(S i).comp.b l v ((S i).ze v l a)‖ with hB
        have hBc : B ≤ c₄ / 2 * l := p2.trans ((hMmono j (by omega)).trans (hMN.trans (by gcongr; exact min_le_right _ _)))
        -- the position of `ζ_l(s_I)`
        have p3 : pos (S i).comp l v ((S i).ze v l a) ∈ ball (-1 / 2 : ℂ) (1 / 100) := by
          have := pos_of_b E hl0 hlv2 p1
          rw [mem_ball, dist_eq_norm]
          have h5 : π * l * (1 / 100) > B + l / 200 := by nlinarith only [hc₄3, hπ, hl0, hBc]
          by_contra h6
          push Not at h6
          have : π * l * (1 / 100) ≤ π * l * ‖pos (S i).comp l v ((S i).ze v l a) - -1 / 2‖ := by gcongr
          linarith
        -- a critical point near `ζ_l(s_I)`
        obtain ⟨κ₀, hκ₀, hκp, hKb⟩ : ∃ κ₀ : ℂ, deriv ((S i).F v)^[l] κ₀ = 0 ∧
            pos (S i).comp l v κ₀ ∈ ball (-1 / 2 : ℂ) (1 / 50) ∧
            ‖(S i).comp.b l v ((S i).ze v l a) - (S i).comp.b l v κ₀‖ ≤ δ * B + 2 * ls q := by
          have hBnn : 0 ≤ B := norm_nonneg _
          rcases le_or_gt (ls q : ℝ) B with hB1 | hB1
          · -- the direction
            have hd := a4 ρ a v τ hOn' g1 (g2.trans g3) p1 hB1 (hBc.trans (by gcongr; linarith))
            have hBpos : 0 < B := lt_of_lt_of_le (by exact_mod_cast a15) hB1
            set j₀ := ⌊B⌋₊ with hj₀
            have hj1 : 1 ≤ j₀ := Nat.le_floor (by
              have : (1 : ℝ) ≤ ls q := by exact_mod_cast a15
              push_cast; linarith)
            have hj2 : (j₀ : ℝ) ≤ c' * l := by
              have := Nat.floor_le hBnn
              have : c₄ / 2 * l ≤ c' * l := by gcongr; linarith
              linarith
            obtain ⟨κ₀, k1, k2, k3⟩ := a3 ρ v τ hOn' j₀ hj1 hj2
            refine ⟨κ₀, k1, k2, ?_⟩
            have e1 : ‖(S i).comp.b l v ((S i).ze v l a) + B‖ ≤ δ * B := by
              have e : (S i).comp.b l v ((S i).ze v l a) + B
                  = B * ((S i).comp.b l v ((S i).ze v l a) / B + 1) := by
                have : (B : ℂ) ≠ 0 := by exact_mod_cast hBpos.ne'
                field_simp
              rw [e, norm_mul, Complex.norm_real, Real.norm_of_nonneg hBnn, mul_comm δ]
              gcongr
            have e2 : ‖(B : ℂ) - j₀‖ ≤ 1 := by
              have h1 := Nat.floor_le hBnn
              have h2 := Nat.lt_floor_add_one B
              rw [show (B : ℂ) - j₀ = ((B - j₀ : ℝ) : ℂ) by push_cast; ring, Complex.norm_real,
                Real.norm_of_nonneg (by linarith)]
              linarith
            have e3 : (S i).comp.b l v ((S i).ze v l a) - (S i).comp.b l v κ₀
                = ((S i).comp.b l v ((S i).ze v l a) + B) - ((B : ℂ) - j₀) - ((S i).comp.b l v κ₀ + j₀) := by ring
            rw [e3]
            refine (norm_sub_le _ _).trans ((add_le_add (norm_sub_le _ _) k3).trans ?_)
            have : (1 : ℝ) + Cκ ≤ ls q := by linarith
            linarith
          · obtain ⟨κ₀, k1, k2, k3⟩ := a3 ρ v τ hOn' 1 le_rfl (by
              have : (2 : ℝ) / c' ≤ l := a17
              rw [div_le_iff₀ hc'] at this; push_cast; linarith)
            refine ⟨κ₀, k1, k2, ?_⟩
            have e3 : (S i).comp.b l v ((S i).ze v l a) - (S i).comp.b l v κ₀
                = (S i).comp.b l v ((S i).ze v l a) + 1 - ((S i).comp.b l v κ₀ + ((1 : ℕ) : ℂ)) := by
              push_cast; ring
            rw [e3]
            refine (norm_sub_le _ _).trans ((add_le_add (norm_add_le _ _) k3).trans ?_)
            rw [norm_one]
            have : 0 ≤ δ * B := by positivity
            linarith
        -- the interval
        have hϱ : 0 < c₃ * ‖(S i).comp.e (mt q ε a) v‖ := by
          have := a14 ρ a v τ hOn' g1 (g2.trans g3)
          have := norm_pos_iff.2 this
          positivity
        have hKs : 32768 * (δ * B + 2 * ls q) / (π * l) ≤ 1 / 100 := by
          rw [div_le_iff₀ (by positivity)]
          have h1 : 32768 * (δ * B) ≤ l / 20000 := by
            calc 32768 * (δ * B) ≤ 32768 * (1 / 100 * (1 / (32768 * 100) / 2 * l)) := by
                  gcongr; exact hBc.trans (by gcongr)
              _ = l / 20000 := by ring
          nlinarith only [hπ, a9, h1]
        have hint := one_interval E hl0 hlv2 hϱ g4 g5 ((Rec.ze_cont T l).mono fun t ht => hdomG t (ht.2.trans g3))
          (fun t ht => hF t (ht.2.trans g3)) hκ₀ hκp p3 hKb hKs t ⟨htj.le, ht.2⟩
        refine ⟨hint.1, ?_⟩
        have h1 := norm_le_norm_add_norm_sub' ((S i).comp.b l v ((S i).ze v l t)) ((S i).comp.b l v ((S i).ze v l a))
        have h2 : (1 : ℝ) ≤ (1 + A * δ) ^ (j + 1) := one_le_pow₀ (by linarith only [hδ0])
        have h3 : B ≤ M j := p2
        have hsucc : M (j + 1) = (1 + A * δ) * M j + (1 + A * δ) ^ (j + 1) * (2 * A * ls q) := by
          simp only [hM]; push_cast; ring
        have h4 : 2 * A * (ls q : ℝ) ≤ (1 + A * δ) ^ (j + 1) * (2 * A * ls q) :=
          le_mul_of_one_le_left (by positivity) h2
        have h5 : A * (δ * B) ≤ A * (δ * M j) := by gcongr
        have h6 : ‖(S i).comp.b l v ((S i).ze v l t) - (S i).comp.b l v ((S i).ze v l a)‖ ≤ A * (δ * B + 2 * ls q) :=
          hint.2
        rw [hsucc]
        linarith
  obtain ⟨c1, c2⟩ := claim N le_rfl s ⟨by rw [x0]; exact hsl.le, by rw [xN]; exact hs.2⟩
  exact ⟨c1, c2.trans (hMN.trans (by gcongr; exact min_le_left _ _))⟩

end

end MLC.SibP
