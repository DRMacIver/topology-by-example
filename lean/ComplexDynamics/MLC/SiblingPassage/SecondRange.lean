/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.FirstRange

@[expose] public section

/-! # SiblingPassage, Second Range

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part M10 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

set_option maxHeartbeats 1000000 in
/-- The second range of Lemma 20.6, at one parameter: if `P = z_{(mq+J)n}` lies within `1/200` of `u_J` in the chart
at `J` and `|A_J(P) - τ| < c₂ l/2`, then Proposition 16.9(b) (with `F^{q-J-l}(P) = ζ_l(s)` by (20.1) and
`b_l(ζ_l(s)) = o(l)` by Lemma 20.5) gives `A_J(P) - τ = o(l)`, and then the position is `o(1)`. This is the step
"at such `s` the uniqueness gives `P(s) = Q(s)`" of the paper; the hypotheses `h194`, `hcrit` are those of
`lemma_20_5`. -/
theorem range2_key (H : Fam S r) (hL : Lg S L)
    (h194 : ∀ κ > 0, ∀ᶠ i in L, ∀ v τ : ℂ, Tq (S i).q v τ → ‖τ‖ ≤ ((S i).q : ℝ) ^ (1 / 4 : ℝ) →
      ∀ s ∈ Icc (-4 : ℝ) (ls (S i).q), (S i).G v 0 < (2 : ℝ) ^ (-((S i).n * ((ll (S i).q : ℝ) + s))) ∧
        pos (S i).comp (ll (S i).q) v ((S i).ze v (ll (S i).q) s) ∈ ball (-1 / 2 : ℂ) (1 / 50) ∧
        ‖(S i).comp.b (ll (S i).q) v ((S i).ze v (ll (S i).q) s)‖ ≤ κ * l1 (S i).q)
    (hcrit : ∃ c' > 0, ∃ Cκ : ℝ, ∀ᶠ i in L, ∀ (ρ : ℝ) (v τ : ℂ), On (S i) (1 / 1000) ρ v τ →
      ∀ j : ℕ, 1 ≤ j → (j : ℝ) ≤ c' * ll (S i).q → ∃ κ : ℂ, deriv ((S i).F v)^[ll (S i).q] κ = 0 ∧
        pos (S i).comp (ll (S i).q) v κ ∈ ball (-1 / 2 : ℂ) (1 / 50) ∧
        ‖(S i).comp.b (ll (S i).q) v κ + j‖ ≤ Cκ) :
    ∃ η > 0, η ≤ 1 / 1000 ∧ ∃ c₂ > 0, c₂ ≤ 1 / 400 ∧ ∀ κ > 0, ∀ᶠ i in L, ∀ (m : ℕ) (ρ s : ℝ) (v τ : ℂ), 1 ≤ m →
      ((S i).q : ℝ) ^ (3 / 20 : ℝ) ≤ ρ → ρ ≤ ((S i).q : ℝ) ^ (1 / 4 : ℝ) →
      (S i).OnRay v ((m + 1) * (S i).q + s) → Tq (S i).q v τ → ‖τ‖ ≤ η * ρ → -4 ≤ s → s ≤ (S i).q - ρ →
      ‖pos (S i).comp (JJ (S i).q) v ((S i).z v ((S i).n * (m * (S i).q + JJ (S i).q)))‖ < 1 / 200 →
      ‖(S i).comp.A (JJ (S i).q) v ((S i).z v ((S i).n * (m * (S i).q + JJ (S i).q))) - τ‖
        < c₂ * ll (S i).q / 2 →
      ‖pos (S i).comp (JJ (S i).q) v ((S i).z v ((S i).n * (m * (S i).q + JJ (S i).q)))‖ ≤ 1 / 400 ∧
      ‖(S i).comp.A (JJ (S i).q) v ((S i).z v ((S i).n * (m * (S i).q + JJ (S i).q))) - τ‖
        ≤ κ * ll (S i).q := by
  obtain ⟨η, hη0, -, hη1, h205⟩ := lemma_20_5 H hL h194 hcrit
  obtain ⟨c₂, Cp, l₀, k₀, hc0, hc1, hCp, h169⟩ := Passage.prop_16_9 H.pass
  obtain ⟨k₁, J₁, hJ₁, hest⟩ := Passage.exists_est H.pass (δ := 1 / 400) (by norm_num)
  refine ⟨η, hη0, hη1, c₂, hc0, by linarith, fun κ hκ => ?_⟩
  have hπ := Real.pi_gt_three
  have hcw := Passage.cw_pos
  set κ' := min (κ / 2) (c₂ / 4) with hκ'
  have hκ'0 : 0 < κ' := by positivity
  have hκ'1 : κ' ≤ κ / 2 := min_le_left _ _
  have hκ'2 : κ' ≤ c₂ / 4 := min_le_right _ _
  have hlr : Tendsto (fun i => ((ll (S i).q : ℕ) : ℝ)) L atTop := tendsto_natCast_atTop_atTop.comp hL.l_top
  have hJr : Tendsto (fun i => ((JJ (S i).q : ℕ) : ℝ)) L atTop := tendsto_natCast_atTop_atTop.comp hL.J_top
  filter_upwards [h205 κ' hκ'0, On.basic H hL, (hL.k_top H).eventually_ge_atTop (max k₀ k₁),
    hL.l_top.eventually_ge_atTop (max l₀ 1), hL.J_top.eventually_ge_atTop J₁, hL.l_small, hL.J_ge,
    hL.rpow_small (show (1 / 10 : ℝ) < 2 / 5 by norm_num) (show (0 : ℝ) < 1 / 2000 by norm_num),
    hL.rpow_small (show (1 / 4 : ℝ) < 2 / 5 by norm_num) (show (0 : ℝ) < c₂ / 16 by positivity),
    hL.rpow_small (show (2 / 5 : ℝ) < 1 by norm_num) (show (0 : ℝ) < min c₂ (cw / (4 * π)) by positivity),
    hlr.eventually_ge_atTop (2 * Cp / κ + 1), hL.qr.eventually_ge_atTop 1]
    with i a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 a11 a12 m ρ s v τ hm hρ1 hρ2 hR hT hτ hs1 hs2 hp hA
  simp only [max_le_iff] at a3 a4
  rw [Real.rpow_one] at a10
  set q := (S i).q with hqdef
  set n := (S i).n with hndef
  set J := JJ q with hJdef
  set l := ll q with hldef
  have hq2 := H.q2 i
  have hn1 := H.hn i
  have hρ0 : 0 < ρ := lt_of_lt_of_le (Real.rpow_pos_of_pos (by linarith) _) hρ1
  have hl1 : (1 : ℝ) ≤ l := Nat.one_le_cast.2 a4.2
  have hl0 : (0 : ℝ) < l := by linarith
  have hq4 : (1 : ℝ) ≤ (q : ℝ) ^ (1 / 4 : ℝ) := Real.one_le_rpow a12 (by norm_num)
  have hq10 : (l : ℝ) ≤ (q : ℝ) ^ (1 / 10 : ℝ) := ll_le q
  have hlJ : (l : ℝ) ≤ J := by linarith
  have hlJn : l ≤ J := Nat.cast_le.1 hlJ
  have hJ0 : (0 : ℝ) < J := by linarith
  have hJq : (J : ℝ) ≤ c₂ * q := by
    have := J_le q
    have : min c₂ (cw / (4 * π)) * (q : ℝ) ≤ c₂ * q := by gcongr; exact min_le_left _ _
    linarith
  have hlq : (l : ℝ) < q := by linarith [a6.1, a6.2]
  have hJlq : J + l ≤ q := by
    have h1 : (J : ℝ) + l ≤ q := by
      have : c₂ * (q : ℝ) ≤ q / 400 := by
        have : c₂ ≤ 1 / 400 := by linarith
        nlinarith only [this]
      linarith
    exact Nat.cast_le.1 (by push_cast; exact h1)
  -- the setting at this parameter
  have hdepth : (q : ℝ) - 4 ≤ (m + 1) * q + s := by
    have : (1 : ℝ) ≤ m := by exact_mod_cast hm
    have b1 : (2 : ℝ) * q ≤ (m + 1) * q := by gcongr; linarith
    linarith
  have hG : (S i).G v 0 ≤ (2 : ℝ) ^ (-((n : ℝ) * ((q : ℝ) - 4))) := by
    rw [hR.1]
    exact Real.rpow_le_rpow_of_exponent_le (by norm_num) (by
      have : (0 : ℝ) ≤ n := Nat.cast_nonneg _
      have := mul_le_mul_of_nonneg_left hdepth this
      linarith)
  have hOn : On (S i) η ρ v τ := ⟨hT, hρ1, hρ2, hτ, hG⟩
  obtain ⟨-, b2, b3, -, b5, -, T⟩ := a2 _ _ _ _ (hη1.trans (by norm_num)) hOn
  have hτq : ‖τ‖ ≤ (q : ℝ) ^ (1 / 4 : ℝ) := b3
  -- Lemma 20.5
  obtain ⟨z1, z2⟩ := a1 ρ v τ hOn s ⟨hs1, hs2⟩
  -- (20.1): `F^{q-J-l}(P) = ζ_l(s)`
  have hR' : (S i).OnRay v ((((m : ℕ) : ℝ) + 1) * (S i).q + s) := hR
  have hz := Rec.z_eq_ze T hn1 (m := m) (j := q - l) (by omega) (by omega) hR' hq2
  have e1 : q - (q - l) = l := by omega
  rw [e1] at hz
  set P := (S i).z v (n * (m * q + J)) with hPdef
  have hF : ((S i).F v)^[q - J - l] P = (S i).ze v l s := by
    rw [hPdef, Rec.F_iter_z, ← hz, ← Nat.mul_add]
    congr 2
    have : J + l ≤ q := hJlq
    show q - J - l + (m * q + J) = m * q + (q - l)
    omega
  -- the chart at `J`
  have hJv : ‖(J : ℂ) * v‖ ≤ 2 * cw := by
    rw [norm_mul, Complex.norm_natCast]
    have : (J : ℝ) ≤ min c₂ (cw / (4 * π)) * q := (J_le q).trans a10
    have : (J : ℝ) * ‖v‖ ≤ cw / (4 * π) * q * ‖v‖ := by
      gcongr; exact this.trans (by gcongr; exact min_le_right _ _)
    have : cw / (4 * π) * q * ‖v‖ ≤ cw := by
      calc cw / (4 * π) * q * ‖v‖ = cw / (4 * π) * (q * ‖v‖) := by ring
        _ ≤ cw / (4 * π) * (4 * π) := by gcongr
        _ = cw := by field_simp
    linarith
  obtain ⟨-, EJ⟩ := hest i a3.2 J a5 v hJv
  -- Proposition 16.9(b)
  have hτJ : ‖τ‖ ≤ c₂ * J / 4 := by
    have : (q : ℝ) ^ (1 / 4 : ℝ) ≤ c₂ * J / 4 := by
      have := a7
      have : c₂ / 16 * (q : ℝ) ^ (2 / 5 : ℝ) ≤ c₂ * J / 4 := by nlinarith only [hJ0, hJq, this]
      linarith
    linarith
  obtain ⟨-, hb⟩ := h169 i a3.1 q J l a4.1 hlJn hJq v τ hT (hτJ.trans (by nlinarith only [hJ0, hJq]))
  have hbb : ‖(S i).comp.b l v ((S i).ze v l s)‖ ≤ c₂ * l / 4 := by
    refine z2.trans ?_
    have : κ' * l ≤ c₂ / 4 * l := by gcongr
    linarith
  obtain ⟨-, hbnd⟩ := hb hτJ _ hbb
  set β := (S i).comp.A J v P with hβ
  have hβJ : ‖β‖ < J / 100 := by
    have := norm_le_norm_add_norm_sub' β τ
    have : c₂ * l / 2 ≤ J / 400 := by
      have : c₂ ≤ 1 / 400 := by linarith
      nlinarith only [hlJ, this]
    have : ‖τ‖ ≤ J / 400 := by
      have : c₂ * J / 4 ≤ J / 1600 := by nlinarith only [hc1, a7]
      linarith
    linarith
  obtain ⟨x1, x2⟩ := EJ.xin_spec hJ0 hJv hβJ
  have hpP : pos (S i).comp J v P ∈ ball (0 : ℂ) (1 / 50) := by
    rw [mem_ball, dist_zero_right]; linarith
  have hAx : (S i).comp.Ax J v (pos (S i).comp J v P) = β := by
    rw [Comp.Ax, ch_pos EJ.he]
  have hx : (S i).comp.xin J β v = pos (S i).comp J v P :=
    EJ.Ax_inj hJ0 hJv (ball_subset_ball (by norm_num) x1) hpP (x2.trans hAx.symm)
  have hb2 := hbnd β hA.le (by
    rw [hx, ch_pos EJ.he]; exact congrArg _ hF)
  -- the bound on `A_J(P) - τ`
  have hfin : ‖β - τ‖ ≤ κ * l := by
    have e : β - τ = (β - (τ - (S i).comp.b l v ((S i).ze v l s))) - (S i).comp.b l v ((S i).ze v l s) := by ring
    rw [e]
    refine (norm_sub_le _ _).trans ?_
    have c1 : Cp / l ≤ κ / 2 * l := by
      rw [div_le_iff₀ hl0]
      have : 2 * Cp / κ ≤ l := by linarith
      rw [div_le_iff₀ hκ] at this
      nlinarith only [hCp, hl1, this]
    have : κ' * l ≤ κ / 2 * l := by gcongr
    linarith
  refine ⟨?_, hfin⟩
  -- the position, from the coordinate
  have hβ2 : ‖β‖ ≤ J / 1600 + J / 800 := by
    have h1 := norm_le_norm_add_norm_sub' β τ
    have h2 : c₂ * l / 2 ≤ J / 800 := by
      have : c₂ ≤ 1 / 400 := by linarith
      nlinarith only [hlJ, this]
    have h3 : c₂ * J / 4 ≤ J / 1600 := by nlinarith only [hc1, a7]
    linarith
  have hpos := pos_of_A EJ hJ0 hJv hpP hβ2
  refine hpos.trans ?_
  rw [div_le_iff₀ (by positivity)]
  nlinarith only [hπ]

end

end MLC.SibP
