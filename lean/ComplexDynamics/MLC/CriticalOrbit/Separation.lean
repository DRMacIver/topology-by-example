/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.CriticalOrbit.Cycles
public import MLC.CriticalOrbit.Exits

@[expose] public section

/-! # CriticalOrbit, Separation

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

section

namespace MLC.Crit

open Set Filter Topology Metric Complex MeasureTheory
open scoped Real Polynomial ENNReal
open MLC.Cusp (CuspChart Uniformization Cycle Moduli Added orb spacing rad cost pre)

/-! ## 7. Proposition 4.1 -/

/-- The constants of Lemma 2.3 as functions of `a`. -/
lemma exists_const (hU : Uniformization) : ∃ Cu cl : ℝ → ℝ, (∀ a < 1, 0 ≤ Cu a ∧ 0 < cl a) ∧
    ∀ a < 1, ∀ (E : Set ℂ), E.Finite → E.Nontrivial → ∀ e ∈ E, ∀ q, CuspChart E e q → ∀ t : ℂ, ‖t‖ ≤ a →
      ‖q t - e‖ ≤ Cu a * spacing E e ∧ ∀ e' ∈ E, e' ≠ e → cl a * ‖e - e'‖ ≤ ‖q t - e'‖ := by
  have h : ∀ a : ℝ, ∃ C c' : ℝ, a < 1 → (0 ≤ C ∧ 0 < c') ∧
      ∀ (E : Set ℂ), E.Finite → E.Nontrivial → ∀ e ∈ E, ∀ q, CuspChart E e q → ∀ t : ℂ, ‖t‖ ≤ a →
        ‖q t - e‖ ≤ C * spacing E e ∧ ∀ e' ∈ E, e' ≠ e → c' * ‖e - e'‖ ≤ ‖q t - e'‖ := fun a => by
    by_cases ha : a < 1
    · obtain ⟨C, c', h1, h2, h3⟩ := Cusp.lemma_2_3 hU (a := max a (1 / 2)) (lt_max_of_lt_right (by norm_num))
        (max_lt ha (by norm_num))
      exact ⟨C, c', fun _ => ⟨⟨by linarith, h2⟩, fun E a1 a2 e a3 q a4 t ht =>
        h3 E a1 a2 e a3 q a4 t (ht.trans (le_max_left _ _))⟩⟩
    · exact ⟨0, 0, fun h => absurd h ha⟩
  choose Cu cl h using h
  exact ⟨Cu, cl, fun a ha => (h a ha).1, fun a ha => (h a ha).2⟩

/-- A cusp chart after the affine change of coordinates `z = β + d w`. -/
lemma chart_normalize (hU : Uniformization) {Cu cl : ℝ → ℝ} (hc : ∀ a < 1, 0 ≤ Cu a ∧ 0 < cl a)
    (H : ∀ a < 1, ∀ (E : Set ℂ), E.Finite → E.Nontrivial → ∀ e ∈ E, ∀ q, CuspChart E e q → ∀ t : ℂ, ‖t‖ ≤ a →
      ‖q t - e‖ ≤ Cu a * spacing E e ∧ ∀ e' ∈ E, e' ≠ e → cl a * ‖e - e'‖ ≤ ‖q t - e'‖)
    {E : Set ℂ} (hE : E.Finite) (hE' : E.Nontrivial) {e : ℂ} (he : e ∈ E) {q : ℂ → ℂ} (hq : CuspChart E e q)
    {β d : ℂ} (hd : d ≠ 0) :
    Chart ((fun w => β + d * w) ⁻¹' E) (fun w => ‖d‖ * Cusp.lam Eᶜ (β + d * w)) Cu cl ((e - β) / d)
      (fun t => (q t - β) / d) := by
  have hd' : 0 < ‖d‖ := norm_pos_iff.2 hd
  have hinv : ∀ z, β + d * ((z - β) / d) = z := fun z => by field_simp; ring
  have hsub : ∀ z w, ‖(z - β) / d - w‖ = ‖z - (β + d * w)‖ / ‖d‖ := fun z w => by
    rw [← norm_div]; congr 1; field_simp; ring
  have hne : ∀ {w}, w ≠ (e - β) / d → β + d * w ≠ e := fun {w} h h1 => h (by rw [← h1]; field_simp; ring)
  have hder : ∀ t ∈ ball (0 : ℂ) 1, deriv (fun t => (q t - β) / d) t = deriv q t / d := fun t ht =>
    (((hq.analyticAt ht).differentiableAt.hasDerivAt.sub_const β).div_const d).deriv
  refine ⟨(hq.diff.sub_const _).div_const _, by simp only [hq.zero], fun t ht ht0 h => ?_, fun z r hz t ht ht0 htz => ?_,
    fun t ht ht0 => ?_, fun a ha t ht e' he' hne' => ?_, fun a ha t ht e' he' hne' => ?_, fun s hs => ?_⟩
  · rw [mem_preimage, hinv] at h; exact hq.maps t ht ht0 h
  · obtain ⟨F, h1, h2, h3, h4⟩ := hq.cov.lift isOpen_ball (convex_ball z r) (f := fun w => β + d * w) (by fun_prop)
      (fun w hw => hz hw) htz (⟨ht, ht0⟩ : t ∈ ball (0 : ℂ) 1 \ {0}) (hinv _).symm
    refine ⟨F, h1, h4, fun w hw => ⟨(h2 hw).1, ?_⟩⟩
    rw [h3 w hw]; field_simp; ring
  · have h1 := hq.lam_mul hE.isClosed ht ht0
    have h2 : 0 < ‖t‖ := norm_pos_iff.2 ht0
    have h3 : 0 < -Real.log ‖t‖ := neg_pos.2 (Real.log_neg h2 (mem_ball_zero_iff.1 ht))
    rw [hinv, hder t ht, norm_div, one_div, Real.log_inv]
    rw [eq_div_iff (by positivity)] at h1
    calc _ = Cusp.lam Eᶜ (q t) * ‖deriv q t‖ * (‖t‖ * -Real.log ‖t‖) * (‖d‖ / ‖d‖) := by ring
      _ = 1 := by rw [h1, div_self hd'.ne', one_mul]
  · have h1 := (H a ha E hE hE' e he q hq t ht).1
    have h2 := Cusp.spacing_le (show β + d * e' ∈ E from he') (hne hne')
    rw [hsub, hinv, norm_sub_rev e', hsub, ← mul_div_assoc, norm_sub_rev e]
    gcongr
    exact h1.trans (mul_le_mul_of_nonneg_left h2 (hc a ha).1)
  · have h1 := (H a ha E hE hE' e he q hq t ht).2 _ he' (hne hne')
    rw [hsub, hsub, ← mul_div_assoc]
    gcongr
  · rw [hder 0 Cusp.h00, norm_div, ← hq.rad_eq he, le_div_iff₀ hd']
    obtain ⟨x, hx, hxe, h1⟩ := Cusp.exists_nearest hE hE' e
    have h2 := hs ((x - β) / d) (by rw [mem_preimage, hinv]; exact hx) (fun h => hxe (by
      have := congrArg (fun w => β + d * w) h; simpa only [hinv] using this))
    rw [hsub, hinv, le_div_iff₀ hd', ← h1] at h2
    exact h2.trans (Cusp.lemma_2_1_a hU hE hE' he).1

/-- The hyperbolic area in the new coordinate. -/
lemma area_normalize (hU : Uniformization) (E : Finset ℂ) (hE' : (E : Set ℂ).Nontrivial) {β d : ℂ} (hd : d ≠ 0) :
    ∫⁻ w in ((fun w => β + d * w) ⁻¹' (E : Set ℂ))ᶜ, ENNReal.ofReal ((‖d‖ * Cusp.lam (E : Set ℂ)ᶜ (β + d * w)) ^ 2) =
      ENNReal.ofReal (2 * π * (E.card - 1)) := by
  rw [← hU.area E hE']
  have hinv : ∀ z, β + d * ((z - β) / d) = z := fun z => by field_simp; ring
  have himg : (fun w => β + d * w) '' ((fun w => β + d * w) ⁻¹' (E : Set ℂ))ᶜ = (E : Set ℂ)ᶜ := by
    rw [← preimage_compl]
    exact image_preimage_eq _ fun z => ⟨_, hinv z⟩
  have hm : MeasurableSet ((fun w => β + d * w) ⁻¹' (E : Set ℂ))ᶜ :=
    (E.finite_toSet.isClosed.preimage (by fun_prop : Continuous fun w => β + d * w)).isOpen_compl.measurableSet
  have hder : ∀ w ∈ ((fun w => β + d * w) ⁻¹' (E : Set ℂ))ᶜ, HasFDerivWithinAt (fun w => β + d * w)
      ((ContinuousLinearMap.toSpanSingleton ℂ d).restrictScalars ℝ) ((fun w => β + d * w) ⁻¹' (E : Set ℂ))ᶜ w := fun w _ => by
    have h1 : HasDerivAt (fun w : ℂ => β + d * w) d w := by simpa using ((hasDerivAt_id' w).const_mul d).const_add β
    exact (h1.hasFDerivAt.restrictScalars ℝ).hasFDerivWithinAt
  have hinj : InjOn (fun w => β + d * w) ((fun w => β + d * w) ⁻¹' (E : Set ℂ))ᶜ := fun x _ y _ hxy =>
    mul_left_cancel₀ hd (add_left_cancel hxy)
  rw [← himg, lintegral_image_eq_lintegral_abs_det_fderiv_mul volume hm hder hinj]
  rw [himg]
  refine lintegral_congr fun w => ?_
  rw [Cyl.abs_det_smulRight, ← ENNReal.ofReal_mul (by positivity), mul_pow]

/-- The conjugated polynomial. -/
noncomputable def conjP (c β d : ℂ) (w : ℂ) : ℂ := ((β + d * w) ^ 2 + c - β) / d

lemma conjP_iter (c β : ℂ) {d : ℂ} (hd : d ≠ 0) (l : ℕ) (w : ℂ) :
    (conjP c β d)^[l] w = ((fun z => z ^ 2 + c)^[l] (β + d * w) - β) / d := by
  induction l with
  | zero => simp; field_simp
  | succ l ih =>
    rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply', conjP]
    congr 3; field_simp; ring

lemma iter_poly (c : ℂ) (l : ℕ) : ∃ P : ℂ[X], ∀ z, (fun z => z ^ 2 + c)^[l] z = P.eval z := by
  induction l with
  | zero => exact ⟨Polynomial.X, by simp⟩
  | succ l ih =>
    obtain ⟨P, hP⟩ := ih
    exact ⟨P ^ 2 + Polynomial.C c, fun z => by rw [Function.iterate_succ_apply', hP]; simp⟩

lemma conjP_poly (c β : ℂ) {d : ℂ} (hd : d ≠ 0) (l : ℕ) : ∃ P : ℂ[X], ∀ z, (conjP c β d)^[l] z = P.eval z := by
  obtain ⟨P, hP⟩ := iter_poly c l
  refine ⟨(P.comp (Polynomial.C β + Polynomial.C d * Polynomial.X) - Polynomial.C β) * Polynomial.C d⁻¹, fun z => ?_⟩
  rw [conjP_iter c β hd, hP]; simp [div_eq_mul_inv]

/-- The points `P(E) ∪ {c}` lie in `E ∪ {v}`: Lemma 2.4(a) applies with `V = {v} \ E`. -/
lemma added_of {c : ℂ} {p : ℕ} {b : ℕ → ℂ} (hC : Cycle c p b) (hp : 2 ≤ p) {E : Finset ℂ} (hBE : orb p b ⊆ E) {v : ℂ}
    (himg : ∀ x ∈ E, x ^ 2 + c ∈ insert v (E : Set ℂ)) (hcv : c ∈ insert v (E : Set ℂ)) :
    Added c b (E : Set ℂ) ({v} \ (E : Set ℂ)) where
  fin := E.finite_toSet
  nontriv := (Cusp.orb_nontrivial hC hp).mono (by exact_mod_cast hBE)
  finV := (finite_singleton _).subset sdiff_subset
  disj := disjoint_sdiff_right
  cycle i := hBE (Cusp.mem_orb hC)
  image x hx := by rw [union_sdiff_self, union_comm]; exact himg x hx
  crit := by rw [union_sdiff_self, union_comm]; exact hcv

/-- A closest pair of points of the cycle. -/
lemma closest {c : ℂ} {p : ℕ} {b : ℕ → ℂ} (hC : Cycle c p b) (hp : 2 ≤ p) :
    ∃ k k', b k ≠ b k' ∧ ∀ i, ‖b k' - b k‖ ≤ spacing (orb p b) (b i) := by
  have hf := (orb p b).finite_toSet
  have hn := Cusp.orb_nontrivial hC hp
  obtain ⟨k, -, hk⟩ := Finset.exists_min_image (Finset.range p) (fun i => spacing (orb p b) (b i)) ⟨0, by simp; omega⟩
  obtain ⟨x, hx, hne, hs⟩ := Cusp.exists_nearest hf hn (b k)
  obtain ⟨k', -, rfl⟩ := Finset.mem_image.1 hx
  refine ⟨k, k', hne.symm, fun i => ?_⟩
  rw [← hs, ← (periodic hC).map_mod_nat i]
  exact hk _ (Finset.mem_range.2 (Nat.mod_lt _ hC.pos))

end MLC.Crit

end
