/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.Polar

@[expose] public section

/-! # PropositionA3, Statistics

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

section stat

/-- **The situation in A.3 after "The return on the whole plane"**, along an ultrafilter: stationary cycles with
multipliers tending to `1` for which the conclusions of the identity lemma hold. The last field is the bound for the
simple coefficients that follows from (A.12). -/
structure Stat (𝒰 : Ultrafilter ℕ) {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] (B : ∀ n, Cycle (c n) (p n)) (j : ℕ → ℕ)
    (S : Set ℂ) (η : ℂ → ℂ) (C₀ : ℝ) : Prop where
  two : ∀ n, 2 ≤ p n
  m0 : ∀ n, (B n).mult ≠ 0
  m1 : ∀ n, (B n).mult ≠ 1
  stat : ∀ n, (B n).dmult = 0
  ell_ne : ∀ n, ell (B n) (j n) ≠ 0
  closest : ∀ n, Closest (B n) (j n)
  lim : Tendsto (fun n => (B n).mult) 𝒰 (𝓝 1)
  good : ∀ L ε : ℝ, 0 < ε → ∀ᶠ n in 𝒰, Good (B n) (j n) L ε
  partC : PartC (𝒰 : Filter ℕ) B j S η
  C_nonneg : 0 ≤ C₀
  coef : ∀ n i, ‖ell (B n) (j n) * (B n).a i‖ ≤ C₀ * (1 + ‖ell (B n) (j n) * (B n).a 0‖)

/-- **Lemma A.4, first part.** If `f^m` maps a point of `Ψ(D(0, r))` into this set, then `|ℓ_m| ≈ |ℓ|` and the mark of
`b_m` lies in a disk of radius about `2 r`. -/
lemma Good.return_index {c : ℂ} {p : ℕ} [NeZero p] {B : Cycle c p} {j : ℕ} {L ε : ℝ} (g : Good B j L ε) (hε : 0 < ε)
    (hcl : Closest B j) (hp : 2 ≤ p) {m : ℕ} (hm : m ≤ p) {r : ℝ} (hr : 0 ≤ r) (hεr : 8 * ε * (r + 1) ≤ 1) (hL : 6 * r + 20 ≤ L)
    {x y : ℂ} (hx : ‖x‖ ≤ r) (hy : ‖y‖ ≤ r) (h : (f c)^[m] (Psi B j 0 x) = Psi B j 0 y) :
    ‖lm B j m‖ ≤ (1 + 4 * ε) * ‖ell B j‖ ∧ ‖PsiI B j 0 (pt B m)‖ ≤ 2 * r + 1 := by
  have hj := g.ell_ne
  have hε8 : ε ≤ 1 / 8 := by nlinarith
  have hl : 0 < ‖ell B j‖ := norm_pos_iff.2 hj
  have hlm : 0 < ‖lm B j m‖ := norm_pos_iff.2 (lm_ne B g.mult_ne hj m)
  have h1 := g.spacing hε hcl hm (by linarith)
  have h2 := hcl.le_sp hp m
  have h3 : ‖ell B j‖ ≤ (1 + 2 * ε) * ‖lm B j m‖ := by
    have := (abs_le.1 h1).2
    have : sp B m / ‖lm B j m‖ ≤ 1 + 2 * ε := by linarith
    exact h2.trans ((div_le_iff₀ hlm).1 this)
  have hT := g.T_near m hm x (by linarith)
  have hT' : ‖TT B j m x‖ ≤ r + ε := by
    have := norm_sub_norm_le (TT B j m x) x; linarith
  have e1 : pt B m + lm B j m * TT B j m x = pt B 0 + ell B j * y := by
    have := Psi_TT B g.mult_ne hj m x
    rw [h, Psi, Psi, lm_zero] at this; exact this
  have e2 : ‖pt B 0 - pt B m‖ ≤ ‖lm B j m‖ * (r + ε) + ‖ell B j‖ * r := by
    have : pt B 0 - pt B m = lm B j m * TT B j m x - ell B j * y := by linear_combination -e1
    rw [this]
    refine (norm_sub_le _ _).trans ?_
    rw [norm_mul, norm_mul]; gcongr
  have e3 : ‖PsiI B j m (pt B 0)‖ ≤ 3 * r + 2 := by
    rw [norm_PsiI, div_le_iff₀ hlm]
    have : ‖ell B j‖ * r ≤ (1 + 2 * ε) * ‖lm B j m‖ * r := by gcongr
    have h4 : 0 ≤ ‖lm B j m‖ * r := by positivity
    nlinarith
  have e4 : ‖PsiI B j m (pt B j) - PsiI B j m (pt B 0)‖ ≤ 2 := by
    rw [PsiI_sub, norm_div, div_le_iff₀ hlm]
    have : pt B j - pt B 0 = ell B j := rfl
    rw [this]; nlinarith
  have e5 : ‖PsiI B j m (pt B j)‖ ≤ 3 * r + 4 := by
    have := norm_sub_norm_le (PsiI B j m (pt B j)) (PsiI B j m (pt B 0)); linarith
  have h5 := g.sep hε hcl hm (pt_mem B 0) (pt_mem B j) (fun h => hj (by rw [ell, h, sub_self])) (by linarith) (by linarith)
  rw [norm_sub_rev, PsiI_sub, norm_div, le_div_iff₀ hlm, show pt B j - pt B 0 = ell B j from rfl] at h5
  have h6 : ‖lm B j m‖ ≤ (1 + 4 * ε) * ‖ell B j‖ := by
    have h7 : ‖lm B j m‖ * 1 ≤ ‖lm B j m‖ * ((1 + 4 * ε) * (1 - 2 * ε)) := by
      gcongr; nlinarith
    have h8 : (1 + 4 * ε) * ((1 - 2 * ε) * ‖lm B j m‖) ≤ (1 + 4 * ε) * ‖ell B j‖ := by gcongr
    linarith
  refine ⟨h6, ?_⟩
  rw [norm_PsiI, lm_zero, div_le_iff₀ hl, norm_sub_rev]
  refine e2.trans ?_
  have h9 : ‖lm B j m‖ * (r + ε) ≤ (1 + 4 * ε) * ‖ell B j‖ * (r + ε) := by gcongr
  refine (add_le_add h9 le_rfl).trans ?_
  have h10 : (1 + 4 * ε) * (r + ε) + r ≤ 2 * r + 1 := by nlinarith
  calc _ = ((1 + 4 * ε) * (r + ε) + r) * ‖ell B j‖ := by ring
    _ ≤ _ := by gcongr

/-- the bound for the overlap in Lemma A.4 -/
noncomputable def cnt (S : Set ℂ) (r : ℝ) : ℕ := (S ∩ closedBall 0 (2 * r + 3)).ncard

variable {𝒰 : Ultrafilter ℕ} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)} {j : ℕ → ℕ}
  {S : Set ℂ} {η : ℂ → ℂ} {C₀ : ℝ}

lemma PartC.fin (h : PartC (𝒰 : Filter ℕ) B j S η) (R : ℝ) : (S ∩ closedBall 0 R).Finite :=
  finite_of_sep (fun a ha b hb hab => h.sep a ha.1 b hb.1 hab) (R := R) fun a ha => by simpa using ha.2

lemma Stat.locConv (H : Stat 𝒰 B j S η C₀) : LocConv (𝒰 : Filter ℕ) (fun n => marks (B n) (j n) 0) S := by
  intro R ε hε
  filter_upwards [H.partC.conv R ε hε] with n hn
  exact hn 0 (by have := H.two n; omega)

/-- **Lemma A.4, second part.** -/
lemma Stat.overlap (H : Stat 𝒰 B j S η C₀) {r : ℝ} (hr : 0 ≤ r) : ∀ᶠ n in 𝒰, ∀ z,
    ∑ k ∈ Finset.Icc 1 (p n), (((f (c n))^[k] ∘ Psi (B n) (j n) 0) '' closedBall 0 r).indicator (fun _ => (1 : ℝ)) z ≤ cnt S r := by
  classical
  set ε := 1 / (16 * (r + 2)) with hε
  have hε0 : 0 < ε := by positivity
  have hε1 : 8 * ε * ((r + 1 / 2) + 1) ≤ 1 := by
    rw [hε, mul_one_div, div_mul_eq_mul_div, div_le_one (by positivity)]; linarith
  have hε2 : ε ≤ 1 / 2 := by
    rw [hε]; exact one_div_le_one_div_of_le two_pos (by linarith)
  filter_upwards [H.good (6 * (r + 1 / 2) + 20) ε hε0, H.locConv (2 * r + 2) (1 / 4) (by norm_num)] with n g hconv z
  have hj := H.ell_ne n
  have hcl := H.closest n
  set F : ℕ → ℂ → ℂ := fun k => (f (c n))^[k] ∘ Psi (B n) (j n) 0
  set I := (Finset.Icc 1 (p n)).filter fun k => z ∈ F k '' closedBall 0 r
  have e1 : ∑ k ∈ Finset.Icc 1 (p n), (F k '' closedBall 0 r).indicator (fun _ => (1 : ℝ)) z = I.card := by
    rw [Finset.card_filter]; push_cast
    exact Finset.sum_congr rfl fun k _ => by simp [indicator]
  rw [e1]
  norm_cast
  rcases I.eq_empty_or_nonempty with h0 | hne
  · rw [h0]; simp
  set k₀ := I.min' hne
  have hk₀ : k₀ ∈ I := I.min'_mem hne
  obtain ⟨hk1, y, hy, hyz⟩ := Finset.mem_filter.1 hk₀
  have hk1 := Finset.mem_Icc.1 hk1
  -- the marks
  have hmark : ∀ k ∈ I, ‖PsiI (B n) (j n) 0 (pt (B n) (k - k₀))‖ ≤ 2 * r + 2 := by
    intro k hk
    obtain ⟨hk2, x, hx, hxz⟩ := Finset.mem_filter.1 hk
    have hk2 := Finset.mem_Icc.1 hk2
    have hle : k₀ ≤ k := I.min'_le k hk
    have hGx := g.G_near x (by have := mem_closedBall_zero_iff.1 hx; linarith)
    have hGy := g.G_near y (by have := mem_closedBall_zero_iff.1 hy; linarith)
    have hx' : ‖GG (B n) (j n) x‖ ≤ r + 1 / 2 := by
      have := norm_sub_norm_le (GG (B n) (j n) x) x; have := mem_closedBall_zero_iff.1 hx; linarith
    have hy' : ‖GG (B n) (j n) y‖ ≤ r + 1 / 2 := by
      have := norm_sub_norm_le (GG (B n) (j n) y) y; have := mem_closedBall_zero_iff.1 hy; linarith
    have e2 : (f (c n))^[k - k₀] (Psi (B n) (j n) 0 (GG (B n) (j n) x)) = Psi (B n) (j n) 0 (GG (B n) (j n) y) := by
      rw [Psi_GG _ g.mult_ne hj, Psi_GG _ g.mult_ne hj, ← Function.iterate_add_apply]
      have h1 : (f (c n))^[p n - k₀] z = (f (c n))^[p n] (Psi (B n) (j n) 0 y) := by
        rw [← hyz]; show (f (c n))^[p n - k₀] ((f (c n))^[k₀] _) = _
        rw [← Function.iterate_add_apply, Nat.sub_add_cancel hk1.2]
      have h2 : (f (c n))^[p n - k₀] z = (f (c n))^[k - k₀ + p n] (Psi (B n) (j n) 0 x) := by
        rw [← hxz]; show (f (c n))^[p n - k₀] ((f (c n))^[k] _) = _
        rw [← Function.iterate_add_apply, show p n - k₀ + k = k - k₀ + p n by omega]
      rw [← h1, h2]
    have := (g.return_index hε0 hcl (H.two n) (m := k - k₀) (by omega) (r := r + 1 / 2) (by linarith) hε1 le_rfl hx' hy' e2).2
    linarith
  -- an injection into `S`
  have hS : ∀ k ∈ I, ∃ a ∈ S, ‖PsiI (B n) (j n) 0 (pt (B n) (k - k₀)) - a‖ ≤ 1 / 4 := fun k hk =>
    hconv.1 _ (pt_mem_marks _ _ _ _) (hmark k hk)
  choose! a ha ha' using hS
  have hsub : (I.image a : Set ℂ) ⊆ S ∩ closedBall 0 (2 * r + 3) := by
    intro b hb
    obtain ⟨k, hk, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hb)
    refine ⟨ha k hk, mem_closedBall_zero_iff.2 ?_⟩
    have h1 := hmark k hk; have h2 := ha' k hk
    have := norm_sub_norm_le (a k) (PsiI (B n) (j n) 0 (pt (B n) (k - k₀)))
    rw [norm_sub_rev] at this; linarith
  have hinj : InjOn a I := by
    intro k hk l hl hkl
    have hk : k ∈ I := hk
    have hl : l ∈ I := hl
    have h1 := ha' k hk; have h2 := ha' l hl
    rw [← hkl, norm_sub_rev] at h2
    have h3 := norm_sub_le_norm_sub_add_norm_sub (PsiI (B n) (j n) 0 (pt (B n) (k - k₀))) (a k)
      (PsiI (B n) (j n) 0 (pt (B n) (l - k₀)))
    have hkp := (Finset.mem_Icc.1 (Finset.mem_filter.1 hk).1).2
    have hlp := (Finset.mem_Icc.1 (Finset.mem_filter.1 hl).1).2
    have hkl' : k₀ ≤ k := I.min'_le k hk
    have hll' : k₀ ≤ l := I.min'_le l hl
    by_contra hne
    have h4 := hcl.marks hj (pt_mem (B n) (k - k₀)) (pt_mem (B n) (l - k₀)) fun h => hne (by
      have := pt_inj (B n) (by omega) (by omega) h; omega)
    linarith
  calc I.card = (I.image a).card := (Finset.card_image_of_injOn hinj).symm
    _ = (I.image a : Set ℂ).ncard := (ncard_coe_finset _).symm
    _ ≤ _ := ncard_le_ncard hsub (H.partC.fin _)

end stat

end MLC.Ident
