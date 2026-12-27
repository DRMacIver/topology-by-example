/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.SiblingPassage.Continuation

@[expose] public section

/-! # SiblingPassage, Positions

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

/-! ### part M12 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

lemma E_half : Passage.E (-1 / 2) = 2 := by
  rw [Passage.E, show -(2 * π * I * (-1 / 2 : ℂ)) = π * I by ring, Complex.exp_pi_mul_I]; norm_num

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

lemma Lg.l1_top (hL : Lg S L) : Tendsto (fun i => l1 (S i).q) L atTop :=
  tendsto_nat_ceil_atTop.comp (hL.rpow_top (by norm_num))

set_option maxHeartbeats 1000000 in
/-- **[Jas26b, Lemma 19.4]**, from the positions: "For large `p` the following holds at every parameter
`ψ_H(e^{2πi/T})` with `|T - q| ≤ q^{1/4}`. For `-4 ≤ s ≤ l_*` the point `ζ_l(s)` is defined, it lies within `1/50`
of `-1/2` in the chart at `l`, and `b_l(ζ_l(s)) = o(l₁)`, uniformly in `s`."

Hypothesis `h193` (NEW; its proof in the paper is the first half of the proof of Lemma 19.4, from Lemma 19.3,
Proposition 16.5(b), Rouché's theorem, (19.6), (16.2) and Proposition 16.5(c), not formalized here): for
`l₁ ≤ j ≤ l` and `-4 ≤ s ≤ l_*` the point `ζ_j(s)` is defined and lies at `-1/2 + o(1)` in the chart at `j`, uniformly.
The second half of the proof is formalized: `b_{l₁}(ζ_{l₁}(s)) = o(l₁)` by Lemma 16.7(a) (`E(-1/2) = 2`), and the
outgoing transitions from `l₁` to `l` change the coordinate by `O(1/l₁)` (`follow_out`, from Lemma 16.6). The
conclusion is the hypothesis `h194` of `lemma_20_5`. -/
theorem lemma_19_4 (H : Fam S r) (hL : Lg S L)
    (h193 : ∀ δ > 0, ∀ᶠ i in L, ∀ v τ : ℂ, Tq (S i).q v τ → ‖τ‖ ≤ ((S i).q : ℝ) ^ (1 / 4 : ℝ) →
      ∀ j : ℕ, l1 (S i).q ≤ j → j ≤ ll (S i).q → ∀ s ∈ Icc (-4 : ℝ) (ls (S i).q),
        (S i).G v 0 < (2 : ℝ) ^ (-((S i).n * ((j : ℝ) + s))) ∧
        ‖pos (S i).comp j v ((S i).ze v j s) + 1 / 2‖ ≤ δ) :
    ∀ κ > 0, ∀ᶠ i in L, ∀ v τ : ℂ, Tq (S i).q v τ → ‖τ‖ ≤ ((S i).q : ℝ) ^ (1 / 4 : ℝ) →
      ∀ s ∈ Icc (-4 : ℝ) (ls (S i).q), (S i).G v 0 < (2 : ℝ) ^ (-((S i).n * ((ll (S i).q : ℝ) + s))) ∧
        pos (S i).comp (ll (S i).q) v ((S i).ze v (ll (S i).q) s) ∈ ball (-1 / 2 : ℂ) (1 / 50) ∧
        ‖(S i).comp.b (ll (S i).q) v ((S i).ze v (ll (S i).q) s)‖ ≤ κ * l1 (S i).q := by
  intro κ hκ
  obtain ⟨C7, hC7, h167⟩ := Passage.lemma_16_7a H.pass
  obtain ⟨C6, hC6, h6⟩ := Passage.lemma_16_6
  have h6' : StepInt C6 := h6
  obtain ⟨k₁, J₁, hJ₁, hest⟩ := Passage.exists_est H.pass (δ := 1 / 400) (by norm_num)
  obtain ⟨k₀, j₀, h7⟩ := h167 (κ / 8) (by positivity)
  have hEc : ContinuousAt Passage.E (-1 / 2) := (Passage.E_deriv _).continuousAt
  obtain ⟨δ₁, hδ₁, hE⟩ := Metric.continuousAt_iff.1 hEc (κ / 8) (by positivity)
  set δ := min (δ₁ / 2) (1 / 400) with hδ
  have hδ0 : 0 < δ := by positivity
  have hδ1 : δ ≤ 1 / 400 := min_le_right _ _
  have hδ2 : δ < δ₁ := lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have hπ := Real.pi_gt_three
  have hcw := Passage.cw_pos
  have hC0 := Passage.C0_pos
  set K := 128 * C6 * C0 ^ 2 with hK
  have hK0 : 0 < K := by positivity
  set δ'' := min (2 * cw) (κ / (4 * C7)) / (4 * π) with hδ''
  have hδ''0 : 0 < δ'' := by positivity
  have hl1r : Tendsto (fun i => ((l1 (S i).q : ℕ) : ℝ)) L atTop := tendsto_natCast_atTop_atTop.comp hL.l1_top
  filter_upwards [h193 δ hδ0, (hL.k_top H).eventually_ge_atTop (max k₀ k₁),
    hL.l1_top.eventually_ge_atTop (max j₀ (max J₁ 2)), hl1r.eventually_ge_atTop (2000 * C0 + 2 * K / κ),
    hL.rpow_small (show (1 / 10 : ℝ) < 1 by norm_num) hδ''0,
    hL.rpow_small (show (3 / 50 : ℝ) < 1 / 10 by norm_num) (show (0 : ℝ) < 1 / 4 by norm_num),
    (hL.rpow_top (a := 1 / 10) (by norm_num)).eventually_ge_atTop 4, hL.l_small,
    hL.rpow_small (show (1 / 4 : ℝ) < 1 by norm_num) (show (0 : ℝ) < 1 / 2 by norm_num),
    hL.q_top.eventually_gt_atTop 0]
    with i a1 a2 a3 a4 a5 a6 a7 a8 a9 a10 v τ hT hτ s hs
  simp only [max_le_iff] at a2 a3
  rw [Real.rpow_one] at a5 a9
  set q := (S i).q with hqdef
  set l := ll q with hldef
  set m := l1 q with hmdef
  have hq0 : (0 : ℝ) < q := by exact_mod_cast a10
  have hvq : (q : ℝ) * ‖v‖ ≤ 4 * π := (hT.bound (by linarith) a10).2.2.1
  have hl : (l : ℝ) ≤ (q : ℝ) ^ (1 / 10 : ℝ) := ll_le q
  have hl2 : ((q : ℝ) ^ (1 / 10 : ℝ)) / 2 ≤ l := by
    have := Nat.lt_floor_add_one ((q : ℝ) ^ (1 / 10 : ℝ))
    rw [hldef, ll]; linarith
  have hml : m ≤ l := by
    have h1 : (m : ℝ) < (q : ℝ) ^ (3 / 50 : ℝ) + 1 := Nat.ceil_lt_add_one (by positivity)
    have h2 : (m : ℝ) ≤ l := by linarith
    exact_mod_cast h2
  have hlq : l + 1 < q := by
    have : (l : ℝ) + 1 < q := by linarith [a8.1, a8.2]
    exact_mod_cast this
  have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast a3.2.2
  -- `j |v|` is small for `j ≤ l`
  have hjv : ∀ j : ℕ, j ≤ l → (j : ℝ) * ‖v‖ ≤ min (2 * cw) (κ / (4 * C7)) := by
    intro j hj
    have hj' : (j : ℝ) ≤ l := by exact_mod_cast hj
    calc (j : ℝ) * ‖v‖ ≤ δ'' * q * ‖v‖ := by gcongr; linarith
      _ = δ'' * (q * ‖v‖) := by ring
      _ ≤ δ'' * (4 * π) := by gcongr
      _ = _ := by rw [hδ'']; field_simp
  have hjv2 : ∀ j : ℕ, j ≤ l → ‖(j : ℂ) * v‖ ≤ 2 * cw := fun j hj => by
    rw [norm_mul, Complex.norm_natCast]; exact (hjv j hj).trans (min_le_left _ _)
  have hEst : ∀ j, m ≤ j → j ≤ l → ‖v‖ < r ∧ Est (S i).comp j v (1 / 400) := fun j h1 h2 =>
    hest i a2.2 j (by have := a3.2.1; omega) v (hjv2 j h2)
  obtain ⟨hvr, -⟩ := hEst m le_rfl hml
  have T := H.bot i v hvr
  -- the positions
  have hpos : ∀ j, m ≤ j → j ≤ l → pos (S i).comp j v ((S i).ze v j s) ∈ ball (-1 / 2 : ℂ) (1 / 200) := by
    intro j h1 h2
    have := (a1 v τ hT hτ j h1 h2 s hs).2
    rw [mem_ball, dist_eq_norm, sub_eq_add_neg, show -(-1 / 2 : ℂ) = 1 / 2 by ring]
    linarith
  -- the coordinate at `l₁`, by Lemma 16.7(a)
  obtain ⟨-, b1⟩ := (a1 v τ hT hτ m le_rfl hml s hs)
  set x := pos (S i).comp m v ((S i).ze v m s) with hx
  have hxN : x ∈ Passage.Nn := Passage.ball_half_sub (by
    rw [mem_ball, dist_eq_norm, sub_eq_add_neg, show -(-1 / 2 : ℂ) = 1 / 2 by ring]; linarith)
  obtain ⟨-, h7x⟩ := h7 i a2.1 m a3.1 v (hjv2 m hml)
  obtain ⟨c1, -, -⟩ := h7x x hxN
  have hEx : ‖Passage.E x - 2‖ < κ / 8 := by
    have := hE (x := x) (by rw [dist_eq_norm, sub_eq_add_neg, show -(-1 / 2 : ℂ) = 1 / 2 by ring]; linarith)
    rwa [dist_eq_norm, E_half] at this
  have hm0 : (0 : ℝ) < m := by linarith
  have hbm : ‖(S i).comp.b m v ((S i).ze v m s)‖ ≤ κ * m / 2 := by
    have e : (S i).comp.b m v ((S i).ze v m s)
        = m * ((-(S i).comp.Ax m v x / m - Passage.E x) + (Passage.E x - 2)) := by
      rw [Comp.b, Comp.Ax, hx, ch_pos (hEst m le_rfl hml).2.he]
      have : (m : ℂ) ≠ 0 := by exact_mod_cast hm0.ne'
      field_simp; ring
    rw [e, norm_mul, Complex.norm_natCast]
    have h1 : C7 * (m * ‖v‖) ≤ κ / 4 := by
      have := (hjv m hml).trans (min_le_right _ _)
      rw [le_div_iff₀ (by positivity)] at this; linarith
    have h2 := norm_add_le (-(S i).comp.Ax m v x / m - Passage.E x) (Passage.E x - 2)
    calc (m : ℝ) * ‖(-(S i).comp.Ax m v x / m - Passage.E x) + (Passage.E x - 2)‖
        ≤ m * ((C7 * (m * ‖v‖) + κ / 8) + κ / 8) := by gcongr; linarith
      _ ≤ m * (κ / 2) := by gcongr; linarith
      _ = κ * m / 2 := by ring
  -- the outgoing transitions from `l₁` to `l`
  have hmC : 2000 * C0 ≤ (m : ℝ) := by
    have : 0 ≤ 2 * K / κ := by positivity
    linarith
  have hfo := follow_out h6' hC6 (c := (S i).comp) (v := v) (a := m) (N := l) (by exact_mod_cast hm2)
    hmC (fun j h1 h2 => (hEst j h1 h2).2) (W := fun j => (S i).ze v j s) hpos (fun j h1 h2 => by
      have hG := (a1 v τ hT hτ (j + 1) (by omega) (by omega) s hs).1
      exact Rec.F_ze T (H.hn i) (by omega) (by push_cast at hG ⊢; exact hG)) l hml le_rfl
  obtain ⟨g1, g2⟩ := a1 v τ hT hτ l hml le_rfl s hs
  refine ⟨g1, ?_, ?_⟩
  · rw [mem_ball, dist_eq_norm, sub_eq_add_neg, show -(-1 / 2 : ℂ) = 1 / 2 by ring]; linarith
  · have h1 : K * (1 / ((m : ℝ) - 1) - 1 / ((l : ℝ) - 1)) ≤ K := by
      have hml' : (m : ℝ) ≤ l := by exact_mod_cast hml
      have hl1 : (2 : ℝ) ≤ l := by linarith
      have e1 : 1 / ((m : ℝ) - 1) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
      have hl0 : (0 : ℝ) < l - 1 := by linarith
      have e2 : 0 ≤ 1 / ((l : ℝ) - 1) := by positivity
      have e3 : 1 / ((m : ℝ) - 1) - 1 / ((l : ℝ) - 1) ≤ 1 := by linarith
      calc K * (1 / ((m : ℝ) - 1) - 1 / ((l : ℝ) - 1)) ≤ K * 1 := by gcongr
        _ = K := mul_one K
    have h2 : K ≤ κ * m / 2 := by
      have : 2 * K / κ ≤ m := by linarith
      rw [div_le_iff₀ hκ] at this; linarith
    have := norm_le_norm_add_norm_sub' ((S i).comp.b l v ((S i).ze v l s)) ((S i).comp.b m v ((S i).ze v m s))
    have h3 : ‖(S i).comp.b l v ((S i).ze v l s) - (S i).comp.b m v ((S i).ze v m s)‖ ≤ K * (1 / ((m : ℝ) - 1) - 1 / ((l : ℝ) - 1)) := hfo
    linarith

end

end MLC.SibP

/-! ### part M13 -/

open Set Filter Topology Metric Complex
open scoped Real

namespace MLC.SibP
open MLC.Passage (Comp PassageHyp Est ell g kap hq cover X tpi_ne C0 cw)
open MLC.Chains (UU ll JJ)

section
variable {ι : Type*} {S : ι → Rec} {r : ℝ} {L : Filter ι}

/-- **The field `Chains.Ray.passage`**: "Proposition 16.9(a) with `j = l`, `β = 0`: `b_l(u_{q-l}) = τ + O(1/l)`".
At every parameter with `T = 2πi/v = q + τ`, `|τ| ≤ c₂ l`, the outgoing coordinate of `z_{(q-l)n} = u_{q-l}` is within
`C/l` of `τ`. On the ray at the depth `nd`, `d = q + s`, (20.1) with `m = 0` identifies this point with `ζ_l(s)`
(`Rec.z_eq_ze`); the bound itself holds at every such parameter. -/
theorem ray_passage (H : Fam S r) (hL : Lg S L) : ∃ c₂ C : ℝ, 0 < c₂ ∧ 0 < C ∧ ∀ᶠ i in L, ∀ v τ : ℂ,
    Tq (S i).q v τ → ‖τ‖ ≤ c₂ * ll (S i).q →
    ‖(S i).comp.b (ll (S i).q) v ((S i).z v ((S i).n * ((S i).q - ll (S i).q))) - τ‖ ≤ C / ll (S i).q := by
  obtain ⟨c₂, C, l₀, k₀, hc0, hc1, hC, h169⟩ := Passage.prop_16_9 H.pass
  obtain ⟨k₁, J₁, hJ₁, hest⟩ := Passage.exists_est H.pass (δ := 1 / 400) (by norm_num)
  have hπ := Real.pi_gt_three
  have hcw := Passage.cw_pos
  refine ⟨c₂, C, hc0, hC, ?_⟩
  filter_upwards [(hL.k_top H).eventually_ge_atTop (max k₀ k₁), hL.l_top.eventually_ge_atTop (max l₀ (max J₁ 1)),
    hL.rpow_small (show (1 / 10 : ℝ) < 1 by norm_num) (show 0 < min c₂ (cw / (4 * π)) by positivity), hL.l_small,
    hL.q_top.eventually_gt_atTop 0]
    with i a1 a2 a3 a4 a5 v τ hT hτ
  simp only [max_le_iff] at a1 a2
  rw [Real.rpow_one] at a3
  set q := (S i).q with hqdef
  set l := ll q with hldef
  have hl : (l : ℝ) ≤ min c₂ (cw / (4 * π)) * q := (ll_le q).trans a3
  have hlq : (l : ℝ) ≤ c₂ * q := hl.trans (by gcongr; exact min_le_left _ _)
  have hl1 : (1 : ℝ) ≤ l := Nat.one_le_cast.2 a2.2.2
  have hτq : ‖τ‖ ≤ q / 2 := by
    have : c₂ * (l : ℝ) ≤ q / 2 := by
      have : (l : ℝ) ≤ q := by linarith [a4.1, a4.2]
      have : c₂ ≤ 1 / 2 := by linarith
      nlinarith
    linarith
  have hqv := (hT.bound hτq a5).2.2.1
  have hlv : ‖(l : ℂ) * v‖ ≤ 2 * cw := by
    rw [norm_mul, Complex.norm_natCast]
    have : (l : ℝ) * ‖v‖ ≤ cw / (4 * π) * q * ‖v‖ := by gcongr; exact hl.trans (by gcongr; exact min_le_right _ _)
    have : cw / (4 * π) * q * ‖v‖ ≤ cw := by
      calc cw / (4 * π) * q * ‖v‖ = cw / (4 * π) * (q * ‖v‖) := by ring
        _ ≤ cw / (4 * π) * (4 * π) := by gcongr
        _ = cw := by field_simp
    linarith
  obtain ⟨-, E⟩ := hest i a1.2 l a2.2.1 v hlv
  have h0 := (h169 i a1.1 q l l a2.1 le_rfl hlq v τ hT hτ).1 0 (by simp; positivity) (by simpa using hτ)
  obtain ⟨x, ⟨⟨hx1, hx2⟩, -, hx3⟩, -⟩ := h0
  have hx0 : x = 0 := by
    have e1 : (S i).comp.Ax l v x = (S i).comp.Ax l v 0 := by
      rw [Passage.Est.Ax_zero]; exact hx2
    exact E.Ax_inj (by linarith) hlv (ball_subset_ball (by norm_num) hx1) (mem_ball_self (by norm_num)) e1
  rw [hx0, sub_zero] at hx3
  have hu : ((S i).comp.F v)^[q - l - l] ((S i).comp.ch l v 0) = (S i).z v ((S i).n * (q - l)) := by
    simp only [Comp.ch, mul_zero, add_zero]
    rw [Comp.u, ← Function.iterate_add_apply, ← Rec.comp_u]
    congr 1
    have : 2 * (l : ℝ) ≤ q := by
      have : c₂ * (q : ℝ) ≤ q / 2 := by
        have : c₂ ≤ 1 / 2 := by linarith
        have : (0 : ℝ) ≤ q := Nat.cast_nonneg _
        nlinarith
      linarith
    have : 2 * l ≤ q := by exact_mod_cast this
    omega
  rw [hu] at hx3
  exact hx3

end

end MLC.SibP
