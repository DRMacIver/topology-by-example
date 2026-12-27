/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.LemmaA2.FirstCase
public import MLC.LemmaA2.LongRays

@[expose] public section

/-! # LemmaA2, Identity

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

/-! ## 20. Lemma A.2 -/

section
variable {T : CuspTheory} {c : ℕ → ℂ} {p : ℕ → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)} {j : ℕ → ℕ}

/-- Lemma A.2(a) along an ultrafilter that contains the tails. -/
lemma idAt_ultrafilter (N : CuspLemmas T) (hS : Near.Schottky) (RM : RiemannMapping) (hp : ∀ n, 2 ≤ p n)
    (hμ : Tendsto (fun n => (B n).mult) atTop (𝓝 1)) {K : ℝ} (hK : 1 ≤ K) (hL : ∀ n, RatioLe (B n) K)
    (hj : ∀ n, ell (B n) (j n) ≠ 0) (hcl : ∀ n, Closest (B n) (j n)) (hG : IdAt atTop (fun n => GG (B n) (j n)) 0)
    {𝒰 : Ultrafilter ℕ} (h𝒰 : (𝒰 : Filter ℕ) ≤ atTop) : ∀ x, IdAt 𝒰 (fun n => GG (B n) (j n)) x := by
  have hG' : IdAt 𝒰 (fun n => GG (B n) (j n)) 0 := by
    obtain ⟨r, hr, h⟩ := hG
    exact ⟨r, hr, fun ε hε => h𝒰 (h ε hε)⟩
  have hμ' := hμ.mono_left h𝒰
  rcases first_or_second T h𝒰 B with h | h
  · exact first_case N hS hp hμ' hK hL hj hcl hG' h
  · obtain ⟨Y, c₃, hsec⟩ := second_of_case N hp hμ' hK hL h
    obtain ⟨ρ₀, C, h1, -, h2, h3⟩ := N.l25 K hK
    have hμn : Tendsto (fun n => ‖(B n).mult‖) 𝒰 (𝓝 1) := by simpa using hμ'.norm
    have S : Setting T 𝒰 B j Y c₃ := ⟨N, hp, hμ', hj, hcl, ⟨ρ₀, C, h1, h2, by
      filter_upwards [hμ'.eventually_ne one_ne_zero, hμn.eventually_le_const (show (1 : ℝ) < 2 by norm_num)] with n g1 g2
      exact h3 _ _ (B n) (hp n) g1 g2 (hL n)⟩, hG', hsec⟩
    exact fun x => W0_sub (by rw [S.W0_univ RM]; trivial)

/-- **Lemma A.2 (identity lemma)**, all of (a), (b), (c), for a sequence of cycles. The theory of cusp charts enters
through `T` (textbook facts) and `N` (Sections 2 and 3 of [Jas26d], proved in `MLC.Cusps`). -/
theorem identity_lemma (N : CuspLemmas T) (hS : Near.Schottky) (RM : RiemannMapping) (hp : ∀ n, 2 ≤ p n)
    (hμ : Tendsto (fun n => (B n).mult) atTop (𝓝 1)) {K : ℝ} (hL : ∀ n, RatioLe (B n) K)
    (hj : ∀ n, ell (B n) (j n) ≠ 0) (hcl : ∀ n, Closest (B n) (j n))
    (hG : ∃ r > 0, ∀ ε > 0, ∀ᶠ n in atTop, ∀ x ∈ ball (0 : ℂ) r, ‖GG (B n) (j n) x - x‖ ≤ ε) :
    ToId atTop (fun n => GG (B n) (j n)) ∧ PartB atTop B j ∧
      ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ (S : Set ℂ) (η : ℂ → ℂ), PartC atTop (fun n => B (φ n)) (fun n => j (φ n)) S η := by
  have hL' : ∀ n, RatioLe (B n) (max K 1) := fun n => by
    obtain ⟨i, k, h1, h2, h3⟩ := hL n
    exact ⟨i, k, h1, h2, h3.trans (mul_le_mul_of_nonneg_right (le_max_left _ _) (norm_nonneg _))⟩
  have ha : ToId atTop (fun n => GG (B n) (j n)) := fun R ε hε => mem_iff_ultrafilter.2 fun 𝒰 h𝒰 =>
    toId_of_idAt (idAt_ultrafilter N hS RM hp hμ (le_max_right _ _) hL' hj hcl hG h𝒰) R ε hε
  have hg : ∀ L ε : ℝ, 0 < ε → ∀ᶠ n in atTop, Good (B n) (j n) L ε := fun L ε hε =>
    eventually_good (by filter_upwards [hμ.eventually_ne one_ne_zero] with n h using ⟨h, hj n⟩) ha L hε
  refine ⟨ha, partB hg hcl, ?_⟩
  obtain ⟨φ, hφ, S, hScl, hSc⟩ := exists_locConv (A := fun n => marks (B n) (j n) 0) fun n =>
    ⟨pt (B n) 0, pt_mem _ _, PsiI_pt _ _⟩
  exact ⟨φ, hφ, S, etaOf S, partC (l := atTop) (B := fun n => B (φ n)) (j := fun n => j (φ n))
    ⟨fun L ε hε => hφ.tendsto_atTop.eventually (hg L ε hε), fun n => hcl _, hScl, hSc⟩⟩

end

end MLC.Ident
