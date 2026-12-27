/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.PropositionA3.Integers

@[expose] public section

/-! # PropositionA3, Squares

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate

namespace MLC.Ident
open Quad (Cycle)
open Bornology

section squares
open MeasureTheory

/-- the open unit square with center `z` -/
def sq (z : ℂ) : Set ℂ := {x | |x.re - z.re| < 1 / 2 ∧ |x.im - z.im| < 1 / 2}

lemma isOpen_sq (z : ℂ) : IsOpen (sq z) := by
  have h1 : Continuous fun x : ℂ => |x.re - z.re| := (Complex.continuous_re.sub continuous_const).abs
  have h2 : Continuous fun x : ℂ => |x.im - z.im| := (Complex.continuous_im.sub continuous_const).abs
  exact (isOpen_lt h1 continuous_const).inter (isOpen_lt h2 continuous_const)

lemma sq_sub_ball (z : ℂ) : sq z ⊆ ball z 1 := fun x hx => by
  rw [mem_ball, dist_eq_norm]
  refine (Complex.norm_le_abs_re_add_abs_im _).trans_lt ?_
  rw [Complex.sub_re, Complex.sub_im]; linarith [hx.1, hx.2]

lemma ball_sub_sq (z : ℂ) : ball z (1 / 2) ⊆ sq z := fun x hx => by
  rw [mem_ball, dist_eq_norm] at hx
  have h1 := Complex.abs_re_le_norm (x - z)
  have h2 := Complex.abs_im_le_norm (x - z)
  rw [Complex.sub_re] at h1; rw [Complex.sub_im] at h2
  exact ⟨by linarith, by linarith⟩

lemma sq_add (z w x : ℂ) : x + w ∈ sq (z + w) ↔ x ∈ sq z := by
  show |(x + w).re - (z + w).re| < _ ∧ |(x + w).im - (z + w).im| < _ ↔ _
  rw [add_re, add_re, add_im, add_im, add_sub_add_right_eq_sub, add_sub_add_right_eq_sub]; rfl

lemma countable_ZZ : ZZ.Countable := countable_range _

/-- the integral over a square and a translate by an integer -/
lemma integral_sq_add {E : ℂ → ℝ} (hper : ∀ x ∉ ZZ, E (x + 1) = E x) (z : ℂ) (n : ℕ) : ∫ x in sq (z + n), E x = ∫ x in sq z, E x := by
  classical
  rw [← integral_indicator (isOpen_sq _).measurableSet, ← integral_indicator (isOpen_sq _).measurableSet,
    ← integral_add_right_eq_self _ (n : ℂ)]
  refine integral_congr_ae ?_
  have h0 : ∀ᵐ x : ℂ, x ∉ ZZ := (countable_ZZ.ae_notMem _)
  filter_upwards [h0] with x hx
  have h1 := periodic_int (F := fun x => if x ∈ ZZ then (0 : ℝ) else E x) (fun y => by
    have h1 : y + 1 ∈ ZZ ↔ y ∈ ZZ := by simpa using add_int_mem (x := y) 1
    by_cases hy : y ∈ ZZ
    · simp [h1, hy]
    · simp only [h1, hy, ite_false]; exact hper y hy) x n
  have h2 : x + (n : ℤ) ∉ ZZ := fun h => hx ((add_int_mem n).1 h)
  simp only [hx, h2, ite_false] at h1
  rw [Int.cast_natCast] at h1
  by_cases hs : x ∈ sq z
  · rw [indicator_of_mem ((sq_add _ _ _).2 hs), indicator_of_mem hs, h1]
  · rw [indicator_of_notMem (fun h => hs ((sq_add _ _ _).1 h)), indicator_of_notMem hs]

/-- **The masses of a column of squares are summable**, with a bound independent of the column. -/
lemma sq_sum {E : ℂ → ℝ} (hE0 : ∀ x, 0 ≤ E x) (hper : ∀ x ∉ ZZ, E (x + 1) = E x)
    (hint : ∀ r : ℝ, 0 ≤ r → IntegrableOn E (ball 0 r) ∧ ∫ x in ball 0 r, E x ≤ (4 * r + 7) * (2 * π)) (z : ℂ) {e : ℂ} (he : e = I ∨ e = -I) (K : ℕ) :
    ∑ k ∈ Finset.range K, ∫ x in sq (z + k * e), E x ≤ 8 * π := by
  set T := ∑ k ∈ Finset.range K, ∫ x in sq (z + k * e), E x
  have hre : ∀ (n k : ℕ), (z + k * e + n).re = z.re + n := fun n k => by rcases he with rfl | rfl <;> simp
  have him : ∀ (n k : ℕ), (z + k * e + n).im = z.im + k ∨ (z + k * e + n).im = z.im - k := fun n k => by
    rcases he with rfl | rfl
    · left; simp
    · right; simp; ring
  have hen : ‖e‖ = 1 := by rcases he with rfl | rfl <;> simp
  have key : ∀ N : ℕ, N * T ≤ (4 * (‖z‖ + N + K + 1) + 7) * (2 * π) := by
    intro N
    set R : ℝ := ‖z‖ + N + K + 1
    have hR : 0 ≤ R := by positivity
    obtain ⟨h1, h2⟩ := hint R hR
    set A : ℕ × ℕ → Set ℂ := fun q => sq (z + q.2 * e + q.1)
    set I := Finset.range N ×ˢ Finset.range K
    have hsub : ∀ q ∈ I, A q ⊆ ball 0 R := by
      intro q hq x hx
      obtain ⟨hq1, hq2⟩ := Finset.mem_product.1 hq
      have hq1 : (q.1 : ℝ) ≤ N := by exact_mod_cast (Finset.mem_range.1 hq1).le
      have hq2 : (q.2 : ℝ) ≤ K := by exact_mod_cast (Finset.mem_range.1 hq2).le
      have h3 := sq_sub_ball _ hx
      rw [mem_ball, dist_eq_norm] at h3
      rw [mem_ball_zero_iff]
      have h4 := norm_sub_norm_le x (z + q.2 * e + q.1)
      have h5 : ‖z + q.2 * e + q.1‖ ≤ ‖z‖ + q.2 + q.1 := by
        refine (norm_add_le _ _).trans (add_le_add ((norm_add_le _ _).trans (add_le_add le_rfl ?_)) ?_)
        · rw [norm_mul, hen, mul_one, Complex.norm_natCast]
        · rw [Complex.norm_natCast]
      simp only [R]; linarith
    have hdis : (I : Set (ℕ × ℕ)).Pairwise (Function.onFun Disjoint A) := by
      rintro ⟨n, k⟩ - ⟨n', k'⟩ - hne
      refine Set.disjoint_left.2 fun x hx hx' => hne ?_
      have a1 : |x.re - (z + k * e + n).re| < 1 / 2 := hx.1
      have a2 : |x.re - (z + k' * e + n').re| < 1 / 2 := hx'.1
      have b1 : |x.im - (z + k * e + n).im| < 1 / 2 := hx.2
      have b2 : |x.im - (z + k' * e + n').im| < 1 / 2 := hx'.2
      rw [hre] at a1 a2
      have hn : n = n' := by
        have h3 : |(n : ℝ) - n'| < 1 := by rw [abs_lt] at a1 a2 ⊢; constructor <;> linarith [a1.1, a1.2, a2.1, a2.2]
        have h4 : |(n : ℤ) - n'| < 1 := by exact_mod_cast h3
        have := Int.abs_lt_one_iff.1 h4; omega
      have hk : k = k' := by
        have h3 : |(k : ℝ) - k'| < 1 := by
          rw [abs_lt] at b1 b2 ⊢
          rcases he with rfl | rfl
          · simp at b1 b2; constructor <;> linarith [b1.1, b1.2, b2.1, b2.2]
          · simp at b1 b2; constructor <;> linarith [b1.1, b1.2, b2.1, b2.2]
        have h4 : |(k : ℤ) - k'| < 1 := by exact_mod_cast h3
        have := Int.abs_lt_one_iff.1 h4; omega
      rw [hn, hk]
    have h3 : ∫ x in ⋃ q ∈ I, A q, E x = ∑ q ∈ I, ∫ x in A q, E x :=
      integral_biUnion_finset I (fun q _ => (isOpen_sq _).measurableSet) hdis fun q hq => h1.mono_set (hsub q hq)
    have h4 : ∑ q ∈ I, ∫ x in A q, E x = N * T := by
      rw [Finset.sum_product]
      simp only [A, integral_sq_add hper]
      rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
    rw [← h4, ← h3]
    exact (setIntegral_mono_set h1 (Eventually.of_forall hE0) (Eventually.of_forall (iUnion₂_subset hsub))).trans h2
  by_contra hlt
  push Not at hlt
  obtain ⟨N, hN⟩ := exists_nat_gt ((4 * (‖z‖ + K + 1) + 7) * (2 * π) / (T - 8 * π))
  rw [div_lt_iff₀ (by linarith)] at hN
  have := key N
  nlinarith

/-- Fubini on a square for a function whose integrals over horizontal unit segments are all equal to `γ` -/
lemma sq_fubini {g G : ℂ → ℂ} (hG : ∀ x, HasDerivAt G (g x) x) (hgc : Continuous g) {γ : ℂ} (hγ : ∀ x, G (x + 1) - G x = γ) {w : ℝ → ℝ} (hw : Continuous w)
    {z : ℂ} {M : ℝ} (hM : ∀ t ∈ Ioo (z.im - 1 / 2) (z.im + 1 / 2), |w t| ≤ M) :
    ‖∫ x in sq z, (w x.im : ℂ) * g x‖ ≤ M * ‖γ‖ := by
  have h1 : ∫ x in sq z, (w x.im : ℂ) * g x =
      ∫ q in Ioo (z.re - 1 / 2) (z.re + 1 / 2) ×ˢ Ioo (z.im - 1 / 2) (z.im + 1 / 2), (w q.2 : ℂ) * g (q.1 + q.2 * I) := by
    have e := Complex.volume_preserving_equiv_real_prod.symm.setIntegral_preimage_emb Complex.measurableEquivRealProd.symm.measurableEmbedding
      (fun x : ℂ => (w x.im : ℂ) * g x) (sq z)
    rw [← e]
    have hs : Complex.measurableEquivRealProd.symm ⁻¹' sq z = Ioo (z.re - 1 / 2) (z.re + 1 / 2) ×ˢ Ioo (z.im - 1 / 2) (z.im + 1 / 2) := by
      ext q
      show (|q.1 - z.re| < 1 / 2 ∧ |q.2 - z.im| < 1 / 2) ↔ _
      simp only [mem_prod, mem_Ioo, abs_lt]
      constructor
      · rintro ⟨⟨a, b⟩, c, d⟩; exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
      · rintro ⟨⟨a, b⟩, c, d⟩; exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
    rw [hs]
    refine setIntegral_congr_fun (measurableSet_Ioo.prod measurableSet_Ioo) fun q _ => ?_
    have e2 : Complex.measurableEquivRealProd.symm q = q.1 + q.2 * I := Complex.ext (by simp) (by simp)
    show (w (Complex.measurableEquivRealProd.symm q).im : ℂ) * g (Complex.measurableEquivRealProd.symm q) = _
    rw [e2]; simp
  have hcont : Continuous fun q : ℝ × ℝ => (w q.2 : ℂ) * g (q.1 + q.2 * I) :=
    (Complex.continuous_ofReal.comp (hw.comp continuous_snd)).mul (hgc.comp (by fun_prop))
  have hint : IntegrableOn (fun q : ℝ × ℝ => (w q.2 : ℂ) * g (q.1 + q.2 * I)) (Ioo (z.re - 1 / 2) (z.re + 1 / 2) ×ˢ Ioo (z.im - 1 / 2) (z.im + 1 / 2)) :=
    (hcont.continuousOn.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)).mono_set (prod_mono Ioo_subset_Icc_self Ioo_subset_Icc_self)
  rw [h1, Measure.volume_eq_prod]
  have h2 : ∫ q in Ioo (z.re - 1 / 2) (z.re + 1 / 2) ×ˢ Ioo (z.im - 1 / 2) (z.im + 1 / 2), (w q.2 : ℂ) * g (q.1 + q.2 * I) ∂(volume.prod volume) =
      ∫ t in Ioo (z.im - 1 / 2) (z.im + 1 / 2), (w t : ℂ) * γ := by
    rw [← Measure.prod_restrict, integral_prod_symm _ (by rw [Measure.prod_restrict]; exact hint)]
    refine setIntegral_congr_fun measurableSet_Ioo fun t _ => ?_
    show ∫ u in Ioo (z.re - 1 / 2) (z.re + 1 / 2), (w t : ℂ) * g (u + t * I) = _
    rw [integral_const_mul]
    congr 1
    rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le (by linarith)]
    have hd : ∀ u ∈ uIcc (z.re - 1 / 2) (z.re + 1 / 2), HasDerivAt (fun u : ℝ => G (u + t * I)) (g (u + t * I)) u := fun u _ => by
      have a3 : HasDerivAt (fun u : ℝ => (u : ℂ) + t * I) 1 u := (Complex.ofRealCLM.hasDerivAt (x := u)).add_const _
      have := HasDerivAt.scomp (h := fun u : ℝ => (u : ℂ) + t * I) u (hG _) a3
      rwa [one_smul] at this
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd ((hgc.comp (by fun_prop)).intervalIntegrable _ _), ← hγ (((z.re - 1 / 2 : ℝ) : ℂ) + t * I)]
    congr 2; push_cast; ring
  rw [h2]
  refine (norm_setIntegral_le_of_norm_le_const (C := M * ‖γ‖) measure_Ioo_lt_top fun t ht => ?_).trans (le_of_eq ?_)
  · rw [norm_mul, Complex.norm_real]; gcongr; exact hM t ht
  · rw [Real.volume_real_Ioo_of_le (by linarith)]; ring

/-- **The estimate at the upper end.** -/
lemma upper_end {s Q : ℂ → ℂ} (hs : Differentiable ℂ s) {m : ℕ} {c : ℂ} (hc : c ≠ 0)
    (hQ : Tendsto (fun x => Q x / WW x ^ m) (comap Complex.im atTop) (𝓝 c)) {θ : ℂ} (hθ : ‖θ‖ = 1)
    (hE : ∀ r : ℝ, 0 ≤ r → IntegrableOn (fun x => Ed θ (s x) (Q x)) (ball 0 r)) {G : ℂ → ℂ} {γ : ℂ}
    (hG : ∀ x, HasDerivAt G (s x * (WW x ^ m)⁻¹) x) (hγ : ∀ x, G (x + 1) - G x = γ) :
    ∃ y₀ : ℝ, ∀ z : ℂ, y₀ ≤ z.im → ‖s z‖ ≤ 4 * (∫ x in sq z, Ed θ (s x) (Q x)) + 4 * ‖γ‖ := by
  set c' : ℂ := conj c / ‖c‖
  have hc'1 : ‖c'‖ = 1 := by simp only [c']; rw [norm_div, RCLike.norm_conj, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.2 hc)]
  have hph : ∀ᶠ x in comap Complex.im atTop, 1 / 2 * ‖s x‖ ≤ Ed θ (s x) (Q x) + (θ * c' * ((‖WW x ^ m‖ : ℝ) * (s x * (WW x ^ m)⁻¹))).re := by
    have h1 : Tendsto (fun x => conj (Q x / WW x ^ m) / ‖Q x / WW x ^ m‖) (comap Complex.im atTop) (𝓝 c') :=
      ((Complex.continuous_conj.tendsto _).comp hQ).div ((Complex.continuous_ofReal.tendsto _).comp hQ.norm)
        (Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 hc))
    filter_upwards [Metric.tendsto_nhds.1 h1 (1 / 2) (by norm_num), hQ.eventually_ne hc] with x a1 a2
    have a4 : WW x ^ m ≠ 0 := pow_ne_zero m (WW_ne x)
    generalize WW x ^ m = V at a1 a2 a4 ⊢
    have hnp : 0 < ‖V‖ := norm_pos_iff.2 a4
    generalize hy : Q x / V = y at a1 a2
    have hQy : Q x = y * V := by rw [← hy]; field_simp
    have e1 : conj (Q x) / ‖Q x‖ = conj y / ‖y‖ * ((‖V‖ : ℝ) * V⁻¹) := by
      have e2 : conj V * V = ((‖V‖ : ℝ) : ℂ) ^ 2 := by
        rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq]; push_cast; ring
      rw [hQy, map_mul, norm_mul]
      have h3 : ((‖V‖ : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hnp.ne'
      have h4 : (‖y‖ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 a2)
      rw [Complex.ofReal_mul]
      field_simp
      linear_combination (conj y) * e2
    rw [Ed_eq, e1]
    rw [dist_eq_norm] at a1
    have e3 : ‖((‖V‖ : ℝ) : ℂ) * V⁻¹‖ = 1 := by
      rw [norm_mul, Complex.norm_real, norm_norm, norm_inv, mul_inv_cancel₀ hnp.ne']
    have e4 : (θ * s x * (conj y / ‖y‖ * ((‖V‖ : ℝ) * V⁻¹))).re - (θ * c' * ((‖V‖ : ℝ) * (s x * V⁻¹))).re ≤ 1 / 2 * ‖s x‖ := by
      rw [← Complex.sub_re]
      have : θ * s x * (conj y / ‖y‖ * ((‖V‖ : ℝ) * V⁻¹)) - θ * c' * ((‖V‖ : ℝ) * (s x * V⁻¹)) =
          θ * s x * (conj y / ‖y‖ - c') * ((‖V‖ : ℝ) * V⁻¹) := by ring
      rw [this]
      refine (re_le_norm _).trans ?_
      rw [norm_mul, norm_mul, norm_mul, e3, hθ, one_mul, mul_one, mul_comm]
      gcongr
    linarith
  obtain ⟨y₁, hy₁⟩ := eventually_atTop.1 (eventually_comap.1 hph)
  refine ⟨max y₁ 0 + 1 / 2, fun z hz => ?_⟩
  have hsqc : sq z ⊆ closedBall z 1 := (sq_sub_ball z).trans ball_subset_closedBall
  have hci : ∀ {f : ℂ → ℂ}, Continuous f → IntegrableOn f (sq z) := fun hf =>
    (hf.continuousOn.integrableOn_compact (isCompact_closedBall z 1)).mono_set hsqc
  have hEi : IntegrableOn (fun x => Ed θ (s x) (Q x)) (sq z) := (hE (‖z‖ + 1) (by positivity)).mono_set fun x hx => by
    have := sq_sub_ball z hx
    rw [mem_ball, dist_eq_norm] at this
    rw [mem_ball_zero_iff]; have := norm_sub_norm_le x z; linarith
  set w : ℝ → ℝ := fun t => Real.exp (-(2 * π * t)) ^ m
  have hwc : Continuous w := by simp only [w]; fun_prop
  have hww : ∀ x : ℂ, ‖WW x ^ m‖ = w x.im := fun x => by rw [norm_pow, norm_WW]
  have hgc : Continuous fun x => s x * (WW x ^ m)⁻¹ :=
    hs.continuous.mul ((differentiable_WW.continuous.pow m).inv₀ fun x => pow_ne_zero m (WW_ne x))
  have hF := sq_fubini hG hgc hγ hwc (z := z) (M := 1) fun t ht => by
    have h0 : 0 ≤ t := by linarith [ht.1, le_max_right y₁ 0]
    simp only [w]
    rw [abs_of_nonneg (by positivity)]
    refine pow_le_one₀ (by positivity) (Real.exp_le_one_iff.2 ?_)
    have := Real.pi_pos
    have : 0 ≤ 2 * π * t := by positivity
    linarith
  rw [one_mul] at hF
  set F : ℂ → ℂ := fun x => (w x.im : ℂ) * (s x * (WW x ^ m)⁻¹)
  have hFi : IntegrableOn F (sq z) := hci ((Complex.continuous_ofReal.comp (hwc.comp Complex.continuous_im)).mul hgc)
  have h1 : 1 / 2 * ∫ x in sq z, ‖s x‖ ≤ (∫ x in sq z, Ed θ (s x) (Q x)) + ‖γ‖ := by
    have hri : IntegrableOn (fun x => (θ * c' * F x).re) (sq z) := (hFi.const_mul (θ * c')).re
    calc 1 / 2 * ∫ x in sq z, ‖s x‖ = ∫ x in sq z, 1 / 2 * ‖s x‖ := (integral_const_mul _ _).symm
      _ ≤ ∫ x in sq z, (Ed θ (s x) (Q x) + (θ * c' * F x).re) := by
          refine setIntegral_mono_on ((hci hs.continuous).norm.const_mul _) (hEi.add hri) (isOpen_sq z).measurableSet fun x hx => ?_
          have h2 := (abs_lt.1 hx.2).1
          have := hy₁ x.im (by linarith [le_max_left y₁ 0]) x rfl
          rw [hww] at this; exact this
      _ = (∫ x in sq z, Ed θ (s x) (Q x)) + ∫ x in sq z, (θ * c' * F x).re := integral_add hEi hri
      _ ≤ _ := by
          refine _root_.add_le_add le_rfl ?_
          have h3 : ∫ x in sq z, (θ * c' * F x).re = (∫ x in sq z, θ * c' * F x).re := integral_re (hFi.const_mul (θ * c'))
          rw [h3, integral_const_mul]
          refine (re_le_norm _).trans ?_
          rw [norm_mul, norm_mul, hθ, hc'1, one_mul, one_mul]; exact hF
  have h2 : π * (1 / 2) ^ 2 * ‖s z‖ ≤ ∫ x in sq z, ‖s x‖ := by
    have h3 := area_mean (g := s) (x := z) (r := 1 / 2) (R := 1) (by positivity) (by norm_num) hs.differentiableOn
    calc π * (1 / 2) ^ 2 * ‖s z‖ = ‖∫ x in ball z (1 / 2), s x‖ := by
          rw [h3, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
      _ ≤ ∫ x in ball z (1 / 2), ‖s x‖ := norm_integral_le_integral_norm _
      _ ≤ _ := setIntegral_mono_set (hci hs.continuous).norm (Eventually.of_forall fun _ => norm_nonneg _) (Eventually.of_forall (ball_sub_sq z))
  have hpi := Real.pi_gt_three
  have h3 := norm_nonneg (s z)
  nlinarith

end squares

end MLC.Ident
