/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.ArmLoop.Growth

@[expose] public section

/-! # ArmLoop, Winding

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section PartC

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real ComplexConjugate ENNReal

namespace MLC.ArmLoop
open MLC.Cusp

section Winding

/-! ## 4. Winding numbers -/

lemma exp_inj_near (z : ℂ) : ∃ V, IsOpen V ∧ z ∈ V ∧ InjOn exp V := by
  have h1 := ((hasStrictDerivAt_exp z).hasStrictFDerivAt_equiv (exp_ne_zero z)).eventually_left_inverse
  obtain ⟨V, hV, hVo, hz⟩ := _root_.eventually_nhds_iff.1 h1
  exact ⟨V, hVo, hz, fun x hx y hy hxy => by rw [← hV x hx, ← hV y hy, hxy]⟩

/-- Two branches of a logarithm differ by a constant. -/
lemma log_unique {T : Type*} [TopologicalSpace T] {S : Set T} (hS : IsPreconnected S) {L₁ L₂ : T → ℂ} (h₁ : ContinuousOn L₁ S)
    (h₂ : ContinuousOn L₂ S) (he : ∀ t ∈ S, exp (L₁ t) = exp (L₂ t)) {x y : T} (hx : x ∈ S) (hy : y ∈ S) :
    L₁ y - L₁ x = L₂ y - L₂ x := by
  have h0 : exp (L₁ x - L₂ x) = 1 := by rw [exp_sub, he x hx, div_self (exp_ne_zero _)]
  have := lift_eq hS (q := exp) h₁ (g := fun t => L₂ t + (L₁ x - L₂ x)) (h₂.add continuousOn_const) (fun t _ => exp_inj_near _)
    (fun t ht => by rw [exp_add, h0, mul_one, he t ht]) hx (by ring) y hy
  rw [this]; ring

lemma two_pi_le {z : ℂ} (h : exp z = 1) (h0 : z ≠ 0) : 2 * π ≤ ‖z‖ := by
  obtain ⟨m, hm⟩ := exp_eq_one_iff.1 h
  have hm0 : m ≠ 0 := fun h => h0 (by rw [hm, h]; simp)
  have h1 : (1 : ℝ) ≤ |(m : ℝ)| := by exact_mod_cast Int.one_le_abs hm0
  have h2 : ‖z‖ = |(m : ℝ)| * (2 * π) := by
    rw [hm, norm_mul, norm_mul, norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg Real.pi_pos.le]
    simp
  rw [h2]; nlinarith [Real.pi_pos]

lemma simply_univ : IsSimplyConnected (univ : Set ℝ) := by
  have : ContractibleSpace (univ : Set ℝ) := convex_univ.contractibleSpace univ_nonempty
  unfold IsSimplyConnected; infer_instance

lemma exists_log_path {J : ℝ → ℂ} (hJ : ContinuousOn J (Icc 0 1)) {q : ℂ} (hq : ∀ t ∈ Icc (0 : ℝ) 1, J t ≠ q) :
    ∃ L : ℝ → ℂ, ContinuousOn L (Icc 0 1) ∧ ∀ t ∈ Icc (0 : ℝ) 1, exp (L t) = J t - q := by
  set g : ℝ → ℂ := IccExtend (zero_le_one' ℝ) ((Icc 0 1).domRestrict J) with hg
  have hgc : Continuous g := (continuousOn_iff_continuous_domRestrict.1 hJ).Icc_extend'
  have hge : ∀ t ∈ Icc (0 : ℝ) 1, g t = J t := fun t ht => IccExtend_of_mem _ _ ht
  have hne : ∀ t, g t - q ≠ 0 := fun t => sub_ne_zero.2 (hq _ (projIcc 0 1 zero_le_one t).2)
  obtain ⟨L, h1, h2⟩ := Complex.exists_continuousOn_eqOn_exp_comp (X := ℝ) (U := univ) simply_univ isOpen_univ
    (g := fun t => g t - q) (by fun_prop) (by rintro ⟨t, -, ht⟩; exact hne t ht)
  exact ⟨L, h1.mono (subset_univ _), fun t ht => by rw [← hge t ht]; exact h2 (mem_univ t)⟩

/-- The winding number about `q` of a closed path `J` on `[0, 1]` that omits `q`. -/
noncomputable def wind (J : ℝ → ℂ) (q : ℂ) : ℂ :=
  open Classical in if h : ∃ L : ℝ → ℂ, ContinuousOn L (Icc 0 1) ∧ ∀ t ∈ Icc (0 : ℝ) 1, exp (L t) = J t - q then
    (h.choose 1 - h.choose 0) / (2 * π * I) else 0

lemma wind_eq {J : ℝ → ℂ} {q : ℂ} {L : ℝ → ℂ} (h1 : ContinuousOn L (Icc 0 1)) (h2 : ∀ t ∈ Icc (0 : ℝ) 1, exp (L t) = J t - q) :
    L 1 - L 0 = 2 * π * I * wind J q := by
  have h : ∃ L : ℝ → ℂ, ContinuousOn L (Icc 0 1) ∧ ∀ t ∈ Icc (0 : ℝ) 1, exp (L t) = J t - q := ⟨L, h1, h2⟩
  rw [wind, dite_eq_left h, mul_div_cancel₀ _ two_pi_I_ne_zero]
  exact log_unique isPreconnected_Icc h1 h.choose_spec.1 (fun t ht => by rw [h2 t ht, h.choose_spec.2 t ht])
    (left_mem_Icc.2 zero_le_one) (right_mem_Icc.2 zero_le_one)

/-- **Jordan curve theorem with winding numbers.** PROVED (`PlaneRest.jordanIndex`; textbook): the winding numbers of a simple closed curve about the
points off the curve are all `0` or `1`, or all `0` or `-1`. -/
def JordanIndex : Prop := ∀ J : ℝ → ℂ, ContinuousOn J (Icc 0 1) → J 0 = J 1 → InjOn J (Ico 0 1) →
  ∃ ε : ℂ, (ε = 1 ∨ ε = -1) ∧ ∀ q : ℂ, (∀ t ∈ Icc (0 : ℝ) 1, J t ≠ q) → wind J q = 0 ∨ wind J q = ε

/-- the winding number is locally constant off the curve -/
lemma wind_const {J : ℝ → ℂ} (hJ : ContinuousOn J (Icc 0 1)) (h01 : J 0 = J 1) {S : Set ℂ} (hS : IsPreconnected S)
    (hd : ∀ q ∈ S, ∀ t ∈ Icc (0 : ℝ) 1, J t ≠ q) {x y : ℂ} (hx : x ∈ S) (hy : y ∈ S) : wind J x = wind J y := by
  have hloc : ∀ q ∈ S, ∀ᶠ q' in 𝓝 q, wind J q' = wind J q := fun q hq => by
    have hc : IsCompact (J '' Icc 0 1) := isCompact_Icc.image_of_continuousOn hJ
    have hq' : q ∉ J '' Icc 0 1 := by rintro ⟨t, ht, h⟩; exact hd q hq t ht h
    obtain ⟨δ, hδ, hb⟩ := Metric.isOpen_iff.1 hc.isClosed.isOpen_compl q hq'
    have hfar : ∀ t ∈ Icc (0 : ℝ) 1, δ ≤ ‖J t - q‖ := fun t ht => by
      by_contra! h
      exact hb (by rwa [mem_ball, dist_eq_norm]) ⟨t, ht, rfl⟩
    obtain ⟨L, h1, h2⟩ := exists_log_path hJ (hd q hq)
    filter_upwards [ball_mem_nhds q hδ] with q' hq'
    rw [mem_ball, dist_eq_norm] at hq'
    -- `log (1 - (q' - q) / (J - q))`
    have hs : ∀ t ∈ Icc (0 : ℝ) 1, J t - q ≠ 0 ∧ 1 - (q' - q) / (J t - q) ∈ slitPlane := fun t ht => by
      have h3 := hfar t ht
      refine ⟨norm_pos_iff.1 (by linarith), ?_⟩
      have h4 : ‖(q' - q) / (J t - q)‖ < 1 := by rw [norm_div, div_lt_one (by linarith)]; linarith
      left
      have := re_le_norm ((q' - q) / (J t - q))
      rw [sub_re, one_re]; linarith
    have h5 : ContinuousOn (fun t => L t + log (1 - (q' - q) / (J t - q))) (Icc 0 1) := by
      have k1 : ContinuousOn (fun t => J t - q) (Icc 0 1) := hJ.sub continuousOn_const
      have k2 : ContinuousOn (fun t => (q' - q) / (J t - q)) (Icc 0 1) :=
        ContinuousOn.div (f := fun _ => q' - q) continuousOn_const k1 fun t ht => (hs t ht).1
      have k3 : ContinuousOn (fun t => 1 - (q' - q) / (J t - q)) (Icc 0 1) :=
        ContinuousOn.sub (f := fun _ => (1 : ℂ)) continuousOn_const k2
      exact h1.add (ContinuousOn.clog k3 fun t ht => (hs t ht).2)
    have h8 : ∀ t ∈ Icc (0 : ℝ) 1, exp (L t + log (1 - (q' - q) / (J t - q))) = J t - q' := fun t ht => by
      rw [exp_add, exp_log (slitPlane_ne_zero (hs t ht).2), h2 t ht, mul_sub, mul_div_cancel₀ _ (hs t ht).1]; ring
    have h6 := wind_eq (J := J) (q := q') (L := fun t => L t + log (1 - (q' - q) / (J t - q))) h5 h8
    have h7 := wind_eq h1 h2
    simp only [h01] at h6
    refine mul_left_cancel₀ two_pi_I_ne_zero ?_
    rw [← h6, ← h7]; ring
  have key : IsLocallyConstant fun q : S => wind J q := by
    rw [IsLocallyConstant.iff_eventually_eq]
    rintro ⟨q, hq⟩
    have := (hloc q hq).filter_mono (nhdsWithin_le_nhds (s := S))
    rw [nhdsWithin_eq_map_subtypeVal hq] at this
    exact this
  have := isPreconnected_iff_preconnectedSpace.1 hS
  exact key.apply_eq_of_preconnectedSpace ⟨x, hx⟩ ⟨y, hy⟩

/-- **Argument principle** for a polynomial along a path: the logarithm of `R ∘ J` is the sum of those of `J - r`. -/
lemma log_poly {R : Polynomial ℂ} (hR : R ≠ 0) {J : ℝ → ℂ} {L : ℂ → ℝ → ℂ}
    (hL : ∀ r ∈ R.roots, ContinuousOn (L r) (Icc 0 1) ∧ ∀ t ∈ Icc (0 : ℝ) 1, exp (L r t) = J t - r)
    {Ψ : ℝ → ℂ} (hΨ : ContinuousOn Ψ (Icc 0 1)) (hΨe : ∀ t ∈ Icc (0 : ℝ) 1, exp (Ψ t) = R.eval (J t)) :
    Ψ 1 - Ψ 0 = ∑ r ∈ R.roots.toFinset, (R.roots.count r : ℂ) * (L r 1 - L r 0) := by
  classical
  have hlc : R.leadingCoeff ≠ 0 := Polynomial.leadingCoeff_ne_zero.2 hR
  have hev : ∀ z, R.eval z = R.leadingCoeff * ∏ r ∈ R.roots.toFinset, (z - r) ^ R.roots.count r := fun z => by
    conv_lhs => rw [(IsAlgClosed.splits R).eq_prod_roots]
    rw [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_multiset_prod, Multiset.map_map, Finset.prod_multiset_map_count]
    simp
  have h1 := log_unique (S := Icc (0 : ℝ) 1) isPreconnected_Icc hΨ
    (L₂ := fun t => log R.leadingCoeff + ∑ r ∈ R.roots.toFinset, (R.roots.count r : ℂ) * L r t)
    (continuousOn_const.add (continuousOn_finsetSum _ fun r hr => continuousOn_const.mul (hL r (Multiset.mem_toFinset.1 hr)).1))
    (fun t ht => by
      rw [hΨe t ht, hev, exp_add, exp_log hlc, exp_sum]
      congr 1
      refine Finset.prod_congr rfl fun r hr => ?_
      rw [exp_natCast_mul, (hL r (Multiset.mem_toFinset.1 hr)).2 t ht])
    (left_mem_Icc.2 zero_le_one) (right_mem_Icc.2 zero_le_one)
  rw [h1, add_sub_add_left_eq_sub, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun r _ => by ring

/-- [Jas26b, p. 56]: a Jordan curve that surrounds `w` is mapped by `q` to a curve that winds at least `M` times about `q w = w`,
if `q - w` vanishes at `w` to the order `M`. -/
lemma jordan_contra (hJI : JordanIndex) {q : Polynomial ℂ} {w : ℂ} {M : ℕ} (hq : q - Polynomial.C w ≠ 0)
    (hM : M ≤ (q - Polynomial.C w).rootMultiplicity w) (hM0 : 0 < M) {J : ℝ → ℂ} (hJ : ContinuousOn J (Icc 0 1)) (h01 : J 0 = J 1)
    (hinj : InjOn J (Ico 0 1)) (hav : ∀ t ∈ Icc (0 : ℝ) 1, q.eval (J t) ≠ w) (hw : wind J w ≠ 0) {Ψ : ℝ → ℂ}
    (hΨ : ContinuousOn Ψ (Icc 0 1)) (hΨe : ∀ t ∈ Icc (0 : ℝ) 1, exp (Ψ t) = q.eval (J t) - w)
    (hb : ‖Ψ 1 - Ψ 0‖ < 2 * π * M) : False := by
  classical
  obtain ⟨ε, hε, hind⟩ := hJI J hJ h01 hinj
  set R := q - Polynomial.C w with hRdef
  have hRe : ∀ z, R.eval z = q.eval z - w := fun z => by simp [hRdef]
  have hoff : ∀ r ∈ R.roots, ∀ t ∈ Icc (0 : ℝ) 1, J t ≠ r := fun r hr t ht h => by
    have := (Polynomial.mem_roots hq).1 hr
    rw [Polynomial.IsRoot, hRe, ← h] at this
    exact hav t ht (sub_eq_zero.1 this)
  have hwr : w ∈ R.roots := by
    rw [Polynomial.mem_roots hq, ← Polynomial.rootMultiplicity_pos hq]; omega
  choose! L hL using fun r (hr : r ∈ R.roots) => exists_log_path hJ (hoff r hr)
  have h1 := log_poly hq hL hΨ (fun t ht => by rw [hΨe t ht, hRe])
  have hr : ∀ r ∈ R.roots, ∃ e : ℕ, wind J r = e * ε := fun r hr => by
    rcases hind r (hoff r hr) with h | h
    · exact ⟨0, by simp [h]⟩
    · exact ⟨1, by simp [h]⟩
  choose! e he using hr
  have hew : e w = 1 := by
    have h2 := (hind w (hoff w hwr)).resolve_left hw
    have h3 := he w hwr
    have hε0 : ε ≠ 0 := by rcases hε with h | h <;> simp [h]
    rw [h2] at h3
    have : (e w : ℂ) = 1 := mul_right_cancel₀ hε0 (by rw [one_mul]; exact h3.symm)
    exact_mod_cast this
  have h2 : Ψ 1 - Ψ 0 = 2 * π * I * ε * ((∑ r ∈ R.roots.toFinset, R.roots.count r * e r : ℕ) : ℂ) := by
    rw [h1]; push_cast; rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun r hr => ?_
    have hr' := Multiset.mem_toFinset.1 hr
    rw [wind_eq (hL r hr').1 (hL r hr').2, he r hr']; ring
  have h3 : M ≤ ∑ r ∈ R.roots.toFinset, R.roots.count r * e r := by
    refine le_trans ?_ (Finset.single_le_sum (f := fun r => R.roots.count r * e r) (fun _ _ => Nat.zero_le _)
      (Multiset.mem_toFinset.2 hwr))
    simp only [hew, mul_one, Polynomial.count_roots]; exact hM
  have hεn : ‖ε‖ = 1 := by rcases hε with h | h <;> simp [h]
  rw [h2, norm_mul, norm_mul, norm_mul, norm_mul, hεn, norm_I, norm_natCast, norm_real, Real.norm_of_nonneg Real.pi_pos.le,
    Complex.norm_two, mul_one, mul_one] at hb
  have h4 : (M : ℝ) ≤ ((∑ r ∈ R.roots.toFinset, R.roots.count r * e r : ℕ) : ℝ) := by exact_mod_cast h3
  have := Real.pi_pos
  nlinarith

end Winding
end MLC.ArmLoop

end PartC
