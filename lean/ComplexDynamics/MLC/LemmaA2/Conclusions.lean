/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.LemmaA2.Symmetries

@[expose] public section

/-! # LemmaA2, Conclusions

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)

/-! ## 8. The conclusions of Lemma A.2 -/

section seq
variable {ι : Type*} {l : Filter ι} {c : ι → ℂ} {p : ι → ℕ} [∀ n, NeZero (p n)] {B : ∀ n, Cycle (c n) (p n)}
  {j : ι → ℕ}

/-- **Lemma A.2(b)**, as a property of the sequence. The index `m + m'` is reduced modulo `p`. -/
structure PartB (l : Filter ι) (B : ∀ n, Cycle (c n) (p n)) (j : ι → ℕ) : Prop where
  /-- `|ℓ_m| / s_m → 1` uniformly in `m`. -/
  spacing : ∀ ε > 0, ∀ᶠ n in l, ∀ m < p n, |‖lm (B n) (j n) m‖ / sp (B n) m - 1| ≤ ε
  /-- `Ψ_{m+m'}⁻¹ ∘ f^{m'} ∘ Ψ_m → id` locally uniformly on the plane, uniformly in `m` and `m'`. -/
  toId : ∀ R ε : ℝ, 0 < ε → ∀ᶠ n in l, ∀ m < p n, ∀ m', 1 ≤ m' → m' ≤ p n → ∀ x : ℂ, ‖x‖ ≤ R →
    ‖PsiI (B n) (j n) ((m + m') % p n) ((f (c n))^[m'] (Psi (B n) (j n) m x)) - x‖ ≤ ε
  /-- `f^{m'}` is univalent on `D(b_m, R s_m)`. -/
  univalent : ∀ R : ℝ, ∀ᶠ n in l, ∀ m < p n, ∀ m', 1 ≤ m' → m' ≤ p n →
    InjOn (f (c n))^[m'] (ball (pt (B n) m) (R * sp (B n) m))

theorem partB (hg : ∀ L ε : ℝ, 0 < ε → ∀ᶠ n in l, Good (B n) (j n) L ε) (hcl : ∀ n, Closest (B n) (j n)) :
    PartB l B j where
  spacing ε hε := by
    set ε' := min (ε / 4) (1 / 4)
    have h0 : 0 < ε' := by positivity
    have h1 : ε' ≤ ε / 4 := min_le_left _ _
    have h2 : ε' ≤ 1 / 4 := min_le_right _ _
    filter_upwards [hg 3 ε' h0] with n g m hm
    have h3 := abs_le.1 (g.spacing h0 (hcl n) hm.le (by linarith))
    have hl : 0 < ‖lm (B n) (j n) m‖ := norm_pos_iff.2 (lm_ne _ g.mult_ne g.ell_ne m)
    set q := sp (B n) m / ‖lm (B n) (j n) m‖ with hq
    have hq0 : 1 / 2 ≤ q := by linarith [h3.1]
    have h4 : ‖lm (B n) (j n) m‖ / sp (B n) m = q⁻¹ := by rw [hq, inv_div]
    have hq1 : 0 < q := by linarith
    have h5 : q⁻¹ - 1 = (1 - q) / q := by field_simp
    rw [h4, h5, abs_div, abs_of_pos hq1, div_le_iff₀ hq1, abs_sub_comm]
    have := abs_le.2 h3
    nlinarith
  toId R ε hε := by
    filter_upwards [hg (2 * R + 3 * (ε / 3)) (ε / 3) (by positivity)] with n g m hm m' _ hm' x hx
    exact (g.step (by positivity) hm hm' (by linarith)).trans (by linarith)
  univalent R := by
    filter_upwards [hg (4 * max R 0 + 4 * (1 / 4) + 2) (1 / 4) (by norm_num)] with n g m hm m' _ hm'
    exact (g.univalent (by norm_num) le_rfl (hcl n) hm hm' (le_max_right R 0) le_rfl).mono
      (ball_subset_ball (mul_le_mul_of_nonneg_right (le_max_left _ _) infDist_nonneg))

/-- **Lemma A.2(c)**, as a property of a (sub)sequence and the limit set `S = B_*`, with `g_a(x) = a + η_a x`. -/
structure PartC (l : Filter ι) (B : ∀ n, Cycle (c n) (p n)) (j : ι → ℕ) (S : Set ℂ) (η : ℂ → ℂ) : Prop where
  closed : IsClosed S
  zero : (0 : ℂ) ∈ S
  one : (1 : ℂ) ∈ S
  /-- mutual distances at least `1`; in particular `S` is discrete -/
  sep : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → 1 ≤ ‖a - b‖
  /-- `Ψ_m⁻¹(B) → S` locally, uniformly in `m` -/
  conv : ∀ R ε : ℝ, 0 < ε → ∀ᶠ n in l, ∀ m < p n,
    (∀ x ∈ PsiI (B n) (j n) m '' pts (B n), ‖x‖ ≤ R → ∃ y ∈ S, ‖x - y‖ ≤ ε) ∧
      ∀ y ∈ S, ‖y‖ ≤ R → ∃ x ∈ PsiI (B n) (j n) m '' pts (B n), ‖x - y‖ ≤ ε
  /-- the index `m(a)` -/
  index : ∀ a ∈ S, ∀ᶠ n in l, ∃! m, m < p n ∧ ‖PsiI (B n) (j n) 0 (pt (B n) m) - a‖ < 1 / 2
  norm : ∀ a ∈ S, ‖η a‖ = 1
  /-- `Ψ⁻¹ ∘ f^{m(a)} ∘ Ψ → g_a` -/
  limit : ∀ a ∈ S, ∀ m : ι → ℕ, (∀ᶠ n in l, m n < p n) →
    Tendsto (fun n => PsiI (B n) (j n) 0 (pt (B n) (m n))) l (𝓝 a) →
    ToFun l (fun n x => PsiI (B n) (j n) 0 ((f (c n))^[m n] (Psi (B n) (j n) 0 x))) (fun x => a + η a * x)
  comm : ∀ a ∈ S, ∀ b ∈ S, ∀ x, a + η a * (b + η b * x) = b + η b * (a + η a * x)
  onto : ∀ a ∈ S, (fun x => a + η a * x) '' S = S
  /-- if `S` is infinite, `g_a` is the translation by `a` -/
  infinite : S.Infinite → ∀ a ∈ S, η a = 1
  /-- if `S` is finite, it is a regular polygon, and `g_a` fixes its center (and takes `0` to `a`) -/
  finite : S.Finite → ∃ x₀ : ℂ, x₀ ≠ 0 ∧ (∀ a ∈ S, a + η a * x₀ = x₀) ∧
    S = {z | ∃ ω : ℂ, ω ^ S.ncard = 1 ∧ z = x₀ - ω * x₀}
  /-- the last statement of (c) -/
  general : ∀ a ∈ S, ∀ m m' : ι → ℕ, (∀ᶠ n in l, m n < p n) → (∀ᶠ n in l, m' n < p n) →
    Tendsto (fun n => PsiI (B n) (j n) (m n) (pt (B n) (m n + m' n))) l (𝓝 a) →
    Tendsto (fun n => PsiI (B n) (j n) 0 (pt (B n) (m' n))) l (𝓝 a) ∧
    ToFun l (fun n x => PsiI (B n) (j n) (m n) ((f (c n))^[m' n] (Psi (B n) (j n) (m n) x))) (fun x => a + η a * x)

lemma toFun_iff_ultrafilter {F : ι → ℂ → ℂ} {g : ℂ → ℂ} :
    ToFun l F g ↔ ∀ 𝒰 : Ultrafilter ι, ↑𝒰 ≤ l → ToFun (𝒰 : Filter ι) F g :=
  ⟨fun h _ h𝒰 R ε hε => h𝒰 (h R ε hε), fun h R ε hε => mem_iff_ultrafilter.2 fun 𝒰 h𝒰 => h 𝒰 h𝒰 R ε hε⟩

/-- Lemma A.2(c), once the marks converge. No further subsequence is needed: `η` is `etaOf S`. -/
theorem partC [l.NeBot] {S : Set ℂ} (h : Lim l B j S) : PartC l B j S (etaOf S) := by
  obtain ⟨𝒰₀, h𝒰₀⟩ := Ultrafilter.exists_le l
  obtain ⟨η₀, s₀, -⟩ := (h.mono h𝒰₀).sym
  have hs : Sym S (etaOf S) :=
    ⟨s₀.zero, s₀.one, s₀.sep, fun a ha => by rw [← s₀.eta_eq ha]; exact s₀.norm a ha,
      fun a ha b hb => by rw [← s₀.eta_eq ha, ← s₀.eta_eq hb]; exact s₀.comm a ha b hb,
      fun a ha b hb => by rw [← s₀.eta_eq ha]; exact s₀.maps a ha b hb,
      fun a ha b hb => by rw [← s₀.eta_eq ha]; exact s₀.surj a ha b hb⟩
  have hlim : ∀ a ∈ S, ∀ m : ι → ℕ, (∀ᶠ n in l, m n < p n) →
      Tendsto (fun n => PsiI (B n) (j n) 0 (pt (B n) (m n))) l (𝓝 a) →
      ToFun l (fun n x => PsiI (B n) (j n) 0 ((f (c n))^[m n] (Psi (B n) (j n) 0 x)))
        (fun x => a + etaOf S a * x) := fun a ha m hm hma => by
    refine toFun_iff_ultrafilter.2 fun 𝒰 h𝒰 => ?_
    obtain ⟨η, s, hη⟩ := (h.mono h𝒰).sym
    rw [← s.eta_eq ha]
    exact (h.mono h𝒰).toFun (h𝒰 (hm.mono fun n hn => hn.le)) (hma.mono_left h𝒰)
      (hη a ha m (h𝒰 hm) (hma.mono_left h𝒰))
  refine ⟨h.closed, s₀.zero, s₀.one, s₀.sep, fun R ε hε => ?_, fun a ha => ?_, hs.norm, hlim, fun a ha b hb x => ?_,
    fun a ha => ?_, fun hi a ha => hs.translation hi ha, fun hf => hs.polygon hf, fun a ha m m' hm hm' hma => ?_⟩
  · filter_upwards [h.conv (R + ε) (ε / 2) (by positivity), h.good (2 * |R| + 3 * ε) (ε / 2) (by positivity)]
      with n h1 g m hm
    refine ⟨?_, fun y hy hyR => ?_⟩
    · rintro _ ⟨z, hz, rfl⟩ hzR
      obtain ⟨w, hw, -, -, h2⟩ := g.exists_mark (by positivity) hm.le hz (by linarith [le_abs_self R])
      obtain ⟨y, hy, h3⟩ := h1.1 _ (mem_image_of_mem _ hw) (by
        have := norm_add_le (PsiI (B n) (j n) 0 w - PsiI (B n) (j n) m z) (PsiI (B n) (j n) m z)
        rw [sub_add_cancel] at this; linarith)
      refine ⟨y, hy, ?_⟩
      have := norm_sub_le_norm_sub_add_norm_sub (PsiI (B n) (j n) m z) (PsiI (B n) (j n) 0 w) y
      rw [norm_sub_rev (PsiI (B n) (j n) m z) (PsiI (B n) (j n) 0 w)] at this; linarith
    · obtain ⟨_, ⟨w, hw, rfl⟩, h3⟩ := h1.2 y hy (by linarith)
      refine ⟨_, mem_image_of_mem _ (iter_mem hw m), ?_⟩
      rw [← TT_mark g]
      have h4 := g.T_near m hm.le (PsiI (B n) (j n) 0 w) (by
        have := norm_add_le (PsiI (B n) (j n) 0 w - y) y
        rw [sub_add_cancel] at this; linarith [le_abs_self R, abs_nonneg R])
      have := norm_sub_le_norm_sub_add_norm_sub (TT (B n) (j n) m (PsiI (B n) (j n) 0 w)) (PsiI (B n) (j n) 0 w) y
      linarith
  · obtain ⟨m, hm, hma⟩ := h.exists_index ha
    filter_upwards [hma.eventually (ball_mem_nhds _ (show (0 : ℝ) < 1 / 2 by norm_num)), h.good 1 1 one_pos] with n h1 g
    have h1 : ‖PsiI (B n) (j n) 0 (pt (B n) (m n)) - a‖ < 1 / 2 := by rw [← dist_eq_norm]; exact h1
    refine ⟨m n, ⟨hm n, h1⟩, fun k ⟨hk, h2⟩ => ?_⟩
    by_contra hne
    have h3 := (h.closest n).marks g.ell_ne (pt_mem _ k) (pt_mem _ (m n)) fun he => hne (pt_inj _ hk (hm n) he)
    have h4 := norm_sub_le_norm_sub_add_norm_sub (PsiI (B n) (j n) 0 (pt (B n) k)) a (PsiI (B n) (j n) 0 (pt (B n) (m n)))
    rw [norm_sub_rev a] at h4; linarith
  · linear_combination hs.comm a ha b hb
  · ext y
    constructor
    · rintro ⟨b, hb, rfl⟩; exact hs.maps a ha b hb
    · intro hy
      refine ⟨_, hs.surj a ha y hy, ?_⟩
      have := hs.ne ha
      field_simp; ring
  · have key : ∀ ε > 0, ∀ᶠ n in l, ‖PsiI (B n) (j n) 0 (pt (B n) (m' n)) -
        PsiI (B n) (j n) (m n) (pt (B n) (m n + m' n))‖ ≤ ε := fun ε hε => by
      filter_upwards [h.good (2 * (‖a‖ + 1) + 3 * ε) ε hε, hm, hm', hma.norm.eventually_lt_const (lt_add_one _)]
        with n g h1 h2 h3
      obtain ⟨w, hw, hwm, -, h4⟩ := g.exists_mark hε h1.le (pt_mem (B n) (m n + m' n)) (by linarith)
      obtain ⟨k, hk, rfl⟩ := exists_pt _ hw
      rw [iter_pt, pt_eq_iff, Nat.ModEq.symm (Nat.ModEq.refl _)] at hwm
      have h5 : k = m' n := by
        have h6 : m n + k ≡ m n + m' n [MOD p n] := by rw [Nat.ModEq, ← hwm, add_comm]
        have h7 := Nat.ModEq.add_left_cancel' _ h6
        rwa [Nat.ModEq, Nat.mod_eq_of_lt hk, Nat.mod_eq_of_lt h2] at h7
      rwa [h5] at h4
    have h0 : Tendsto (fun n => PsiI (B n) (j n) 0 (pt (B n) (m' n))) l (𝓝 a) := by
      have h1 : Tendsto (fun n => PsiI (B n) (j n) 0 (pt (B n) (m' n)) -
          PsiI (B n) (j n) (m n) (pt (B n) (m n + m' n))) l (𝓝 0) := by
        rw [Metric.tendsto_nhds]; intro ε hε
        filter_upwards [key (ε / 2) (by positivity)] with n hn
        rw [dist_zero_right]; linarith
      simpa using h1.add hma
    refine ⟨h0, fun R ε hε => ?_⟩
    set R' := max R 0
    set η := etaOf S a
    have hη : ‖η‖ = 1 := hs.norm a ha
    have h1 := hlim a ha m' hm' h0
    filter_upwards [h1 (R' + 1) (min (ε / 3) 1) (by positivity), h.good (2 * R' + ‖a‖ + 5) (min (ε / 3) 1) (by positivity),
      hm] with n h2 g h3 y hy
    have e1 := min_le_left (ε / 3) 1
    have e2 := min_le_right (ε / 3) 1
    have e3 : 0 < min (ε / 3) 1 := by positivity
    have hyR : ‖y‖ ≤ R' := hy.trans (le_max_left _ _)
    have ha0 := norm_nonneg a
    obtain ⟨x, hx, hxy⟩ := g.surj e3 h3.le (y := y) (by linarith)
    have hx1 : ‖x‖ ≤ R' + 1 := by
      have := norm_add_le (x - y) y
      rw [sub_add_cancel] at this; linarith
    set W := PsiI (B n) (j n) 0 ((f (c n))^[m' n] (Psi (B n) (j n) 0 x)) with hW
    have h4 : (f (c n))^[m' n] (Psi (B n) (j n) (m n) y) = (f (c n))^[m n] (Psi (B n) (j n) 0 W) := by
      rw [← hx, Psi_TT _ g.mult_ne g.ell_ne, hW, Psi_PsiI _ g.mult_ne g.ell_ne, ← Function.iterate_add_apply,
        ← Function.iterate_add_apply, add_comm]
    have h5 := h2 x hx1
    have h6 : ‖a + η * x‖ ≤ ‖a‖ + (R' + 1) := by
      refine (norm_add_le _ _).trans ?_
      rw [norm_mul, hη, one_mul]; gcongr
    have h7 : ‖W‖ ≤ 2 * R' + ‖a‖ + 5 := by
      have := norm_add_le (W - (a + η * x)) (a + η * x)
      rw [sub_add_cancel] at this
      linarith [le_max_right R 0]
    have h8 := g.T_near (m n) h3.le W h7
    rw [h4]
    change ‖TT (B n) (j n) (m n) W - _‖ ≤ ε
    have h9 : TT (B n) (j n) (m n) W - (a + η * y) = (TT (B n) (j n) (m n) W - W) + (W - (a + η * x)) + η * (x - y) := by
      ring
    rw [h9]
    have h10 : ‖η * (x - y)‖ ≤ ε / 3 := by rw [norm_mul, hη, one_mul]; linarith
    exact norm_add₃_le.trans (by linarith)

end seq

end MLC.Ident
