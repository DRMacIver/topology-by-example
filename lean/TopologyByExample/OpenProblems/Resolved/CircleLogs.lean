/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import TopologyByExample.OpenProblems.Resolved.CrookedCover
import Mathlib.Analysis.Complex.Tietze
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Convex.PartitionOfUnity
import Mathlib.Tactic

/-!
# Maps to the circle with a logarithm

A map `f` of a space to the circle is called inessential if it has the form `exp (i t)` with a
continuous real function `t`. We prove that maps to the circle which are close to each other differ
by a small logarithm, and that every map of a subcontinuum of a hereditarily unicoherent continuum
to the circle extends to the whole space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CircleLogs

/-- The map to the circle has a continuous logarithm. -/
@[expose] public def Inessential {X : Type*} [TopologicalSpace X] (f : X → Circle) : Prop :=
  ∃ t : X → ℝ, Continuous t ∧ ∀ x, f x = Circle.exp (t x)

public theorem dist_eq_norm_sub (z w : Circle) : dist z w = ‖(z : ℂ) - w‖ :=
  (Subtype.dist_eq z w).trans (dist_eq_norm _ _)

public theorem dist_exp_mul (z : Circle) (s : ℝ) : dist (z * Circle.exp s) z ≤ |s| := by
  rw [dist_eq_norm_sub, Circle.coe_mul, Circle.coe_exp]
  have h : (z : ℂ) * Complex.exp (s * Complex.I) - z =
      z * (Complex.exp (Complex.I * s) - 1) := by
    rw [mul_comm Complex.I]
    ring
  rw [h, norm_mul, Circle.norm_coe, one_mul]
  exact (Real.norm_exp_I_mul_ofReal_sub_one_le (x := s)).trans (Real.norm_eq_abs s).le

/-- The argument is at most twice the distance to `1`. -/
public theorem abs_arg_le (z : Circle) : |Complex.arg z| ≤ 2 * dist z 1 := by
  have h1 : dist z 1 = 2 * |Real.sin (Complex.arg z / 2)| := by
    have h2 : ‖Complex.exp (Complex.I * (Complex.arg z : ℝ)) - 1‖ =
        ‖2 * Real.sin (Complex.arg z / 2)‖ := Complex.norm_exp_I_mul_ofReal_sub_one _
    have h3 : Complex.exp (Complex.I * (Complex.arg z : ℝ)) = z := by
      rw [mul_comm]
      exact congrArg Subtype.val (Circle.exp_arg z)
    rw [h3, Real.norm_eq_abs, abs_mul, abs_two] at h2
    rw [dist_eq_norm_sub, Circle.coe_one]
    exact h2
  have h4 := abs_le.2 ⟨(Complex.neg_pi_lt_arg z).le, Complex.arg_le_pi z⟩
  have h5 : |Complex.arg z / 2| = |Complex.arg z| / 2 := by rw [abs_div, abs_two]
  have h6 := Real.mul_abs_le_abs_sin (by rw [h5]; linarith)
  have h7 : 1 / 2 ≤ 2 / Real.pi := by
    rw [div_le_div_iff₀ two_pos Real.pi_pos]
    linarith [Real.pi_le_four]
  rw [h1]
  have h8 := mul_le_mul_of_nonneg_right h7 (abs_nonneg (Complex.arg z / 2))
  linarith

public theorem dist_div_one (z w : Circle) : dist (z / w) 1 = dist z w := by
  have h : ((z / w : Circle) : ℂ) - 1 = ((z : ℂ) - w) / w := by
    rw [Circle.coe_div, sub_div, div_self (Circle.coe_ne_zero w)]
  rw [dist_eq_norm_sub, dist_eq_norm_sub, Circle.coe_one, h, norm_div, Circle.norm_coe, div_one]

/-- Maps which are close to each other differ by a small logarithm. -/
public theorem exists_log {X : Type*} [TopologicalSpace X] {f g : X → Circle} (hf : Continuous f)
    (hg : Continuous g) (h : ∀ x, dist (f x) (g x) < 1) :
    ∃ s : X → ℝ, Continuous s ∧ (∀ x, f x = g x * Circle.exp (s x)) ∧
      ∀ x, |s x| ≤ 2 * dist (f x) (g x) := by
  refine ⟨fun x ↦ Complex.arg (f x / g x : Circle), ?_, fun x ↦ ?_, fun x ↦ ?_⟩
  · refine continuous_iff_continuousAt.2 fun x ↦ ContinuousAt.comp
      (f := fun x ↦ ((f x / g x : Circle) : ℂ)) (Complex.continuousAt_arg ?_) (by fun_prop)
    have h1 : ‖((f x / g x : Circle) : ℂ) - 1‖ < 1 := by
      have := h x
      rwa [← dist_div_one, dist_eq_norm_sub, Circle.coe_one] at this
    refine .inl ?_
    have h2 := (Complex.abs_re_le_norm _).trans_lt h1
    rw [Complex.sub_re, Complex.one_re, abs_lt] at h2
    linarith
  · rw [Circle.exp_arg, mul_div_cancel]
  · rw [← dist_div_one]
    exact abs_arg_le _

public theorem Inessential.congr {X : Type*} [TopologicalSpace X] {f g : X → Circle}
    (hf : Inessential f) {s : X → ℝ} (hs : Continuous s) (h : ∀ x, g x = f x * Circle.exp (s x)) :
    Inessential g := by
  obtain ⟨t, ht, ht'⟩ := hf
  exact ⟨fun x ↦ t x + s x, ht.add hs, fun x ↦ by rw [h, ht', Circle.exp_add]⟩

/-- Real functions on a closed subspace extend with the same bound. -/
public theorem exists_extend_real {X C : Type*} [TopologicalSpace X] [NormalSpace X]
    [TopologicalSpace C] {e : C → X} (he : IsClosedEmbedding e) {s : C → ℝ} (hs : Continuous s)
    {r : ℝ} (hr : 0 ≤ r) (h : ∀ c, |s c| ≤ r) :
    ∃ S : X → ℝ, Continuous S ∧ (∀ c, S (e c) = s c) ∧ ∀ x, |S x| ≤ r := by
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension he ⟨s, hs⟩
  have hg' : ∀ c, g (e c) = s c := fun c ↦ congrArg (fun f ↦ f c) hg
  refine ⟨fun x ↦ max (-r) (min r (g x)), by fun_prop, fun c ↦ ?_, fun x ↦ abs_le.2
    ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩⟩
  change max (-r) (min r (g (e c))) = s c
  rw [hg', min_eq_right (abs_le.1 (h c)).2, max_eq_right (abs_le.1 (h c)).1]

/-- A map to the circle can be corrected on a closed subspace. -/
public theorem exists_correction {X C : Type*} [TopologicalSpace X] [NormalSpace X]
    [TopologicalSpace C] {e : C → X} (he : IsClosedEmbedding e) {f : X → Circle}
    (hf : Continuous f) {g : C → Circle} (hg : Continuous g) {r : ℝ} (hr : 0 ≤ r) (hr1 : r < 1)
    (h : ∀ c, dist (g c) (f (e c)) ≤ r) :
    ∃ F : X → Circle, Continuous F ∧ (∀ c, F (e c) = g c) ∧ ∀ x, dist (F x) (f x) ≤ 2 * r := by
  obtain ⟨s, hs, h1, h2⟩ := exists_log hg (hf.comp he.continuous) fun c ↦ (h c).trans_lt hr1
  obtain ⟨S, hS, h3, h4⟩ := exists_extend_real he hs (r := 2 * r) (by linarith)
    fun c ↦ (h2 c).trans (mul_le_mul_of_nonneg_left (h c) two_pos.le)
  refine ⟨fun x ↦ f x * Circle.exp (S x), by fun_prop, fun c ↦ ?_, fun x ↦
    (dist_exp_mul _ _).trans (h4 x)⟩
  change f (e c) * Circle.exp (S (e c)) = g c
  rw [h3, h1]
  rfl

private theorem exp_arccos {z : Circle} (hz : 0 ≤ (z : ℂ).im) :
    Circle.exp (Real.arccos (z : ℂ).re) = z := by
  have h1 : (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1 := by
    have h2 := Circle.normSq_coe z
    rw [Complex.normSq_apply] at h2
    linarith
  refine Circle.ext (Complex.ext ?_ ?_)
  · rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_re, Real.cos_arccos] <;> nlinarith
  · rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_im, Real.sin_arccos,
      show 1 - (z : ℂ).re ^ 2 = (z : ℂ).im ^ 2 by linarith, Real.sqrt_sq hz]

private theorem exp_neg_arccos {z : Circle} (hz : (z : ℂ).im ≤ 0) :
    Circle.exp (-Real.arccos (z : ℂ).re) = z := by
  have h := exp_arccos (z := z⁻¹) (by rw [Circle.coe_inv_eq_conj, Complex.conj_im]; linarith)
  rw [Circle.coe_inv_eq_conj, Complex.conj_re] at h
  rw [Circle.exp_neg, h, inv_inv]

private theorem im_eq_zero_cases {z : Circle} (hz : (z : ℂ).im = 0) :
    (z : ℂ).re = 1 ∨ (z : ℂ).re = -1 := by
  have h2 := Circle.normSq_coe z
  rw [Complex.normSq_apply, hz, mul_zero, add_zero] at h2
  exact mul_self_eq_one_iff.1 h2

/-- A map of a subcontinuum to the circle extends if the intersections of the subcontinuum with
other subcontinua are connected. -/
public theorem exists_extend {X C : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [TopologicalSpace C] {e : C → X} (he : IsClosedEmbedding e)
    (hC : ∀ K : Set X, IsCompact K → IsPreconnected K → IsPreconnected (K ∩ range e))
    {f : C → Circle} (hf : Continuous f) :
    ∃ F : X → Circle, Continuous F ∧ ∀ c, F (e c) = f c := by
  classical
  obtain ⟨G, hG⟩ := ContinuousMap.exists_extension he
    (⟨fun c ↦ (f c : ℂ), by fun_prop⟩ : C(C, ℂ))
  have hG' : ∀ c, G (e c) = f c := fun c ↦ congrArg (fun f ↦ f c) hG
  let A : Set X := {x | 1 / 2 ≤ ‖G x‖ ∧ 0 ≤ (G x).im}
  let B : Set X := {x | ‖G x‖ ≤ 1 / 2 ∨ (G x).im ≤ 0}
  let K : Set X := {x | ‖G x‖ ≤ 1 / 2 ∨ (G x).im = 0}
  have hc1 : Continuous fun x ↦ ‖G x‖ := by fun_prop
  have hc2 : Continuous fun x ↦ (G x).im := by fun_prop
  have hA : IsClosed A := (isClosed_le continuous_const hc1).inter
    (isClosed_le continuous_const hc2)
  have hB : IsClosed B := (isClosed_le hc1 continuous_const).union
    (isClosed_le hc2 continuous_const)
  have hK : IsClosed K := (isClosed_le hc1 continuous_const).union
    (isClosed_eq hc2 continuous_const)
  have hAB : ∀ x ∈ A, x ∈ B → x ∈ K := by
    rintro x ⟨h1, h2⟩ (h3 | h3)
    · exact .inl h3
    · exact .inr (le_antisymm h3 h2)
  have hABu : ∀ x, x ∈ A ∨ x ∈ B := fun x ↦ by
    by_cases h1 : ‖G x‖ ≤ 1 / 2
    · exact .inr (.inl h1)
    · rcases le_total 0 (G x).im with h2 | h2
      · exact .inl ⟨(not_le.1 h1).le, h2⟩
      · exact .inr (.inr h2)
  have hr : IsClosed (range e) := he.isClosed_range
  let P : Set X := range e ∩ {x | G x = 1}
  let Q : Set X := range e ∩ {x | G x = -1}
  have hP : IsClosed P := hr.inter (isClosed_eq (by fun_prop) continuous_const)
  have hQ : IsClosed Q := hr.inter (isClosed_eq (by fun_prop) continuous_const)
  have hPK : P ⊆ K := fun x hx ↦ .inr (by rw [show G x = 1 from hx.2, Complex.one_im])
  have hQK : Q ⊆ K := fun x hx ↦ .inr (by
    rw [show G x = -1 from hx.2, Complex.neg_im, Complex.one_im, neg_zero])
  have hreal : ∀ x ∈ K, x ∈ range e → (G x).im = 0 ∧ ((G x).re = 1 ∨ (G x).re = -1) := by
    rintro _ h ⟨c, rfl⟩
    have h1 : (G (e c)).im = 0 := by
      rcases h with h | h
      · rw [hG', Circle.norm_coe] at h
        norm_num at h
      · exact h
    refine ⟨h1, ?_⟩
    rw [hG'] at h1 ⊢
    exact im_eq_zero_cases h1
  obtain ⟨K₀, hK₀K, hK₀, hK₁, hPK₀, hQK₀⟩ := CrookedCover.exists_isClosed hK hP hQ hPK (by
    rintro L hLK hL hLc ⟨x, hxL, hxC, hx⟩ ⟨y, hyL, hyC, hy⟩
    have h1 := (hC L hL hLc).image (fun x ↦ (G x).re) (by fun_prop)
    have h2 := h1.ordConnected.out ⟨y, ⟨hyL, hyC⟩, rfl⟩ ⟨x, ⟨hxL, hxC⟩, rfl⟩
    have hx' : (G x).re = 1 := by rw [show G x = 1 from hx, Complex.one_re]
    have hy' : (G y).re = -1 := by rw [show G y = -1 from hy, Complex.neg_re, Complex.one_re]
    obtain ⟨z, ⟨hzL, hzC⟩, hz⟩ := h2 (show (0 : ℝ) ∈ _ from
      ⟨by change (G y).re ≤ 0; linarith, by change 0 ≤ (G x).re; linarith⟩)
    have hz' : (G z).re = 0 := hz
    rcases (hreal z (hLK hzL) hzC).2 with h | h <;> linarith)
  obtain ⟨u, hu0, hu1, -⟩ := exists_continuous_zero_one_of_isClosed hK₀ hK₁ disjoint_sdiff_right
  have huK : ∀ x ∈ K, Circle.exp (2 * Real.pi * u x) = 1 := fun x hx ↦ by
    by_cases h : x ∈ K₀
    · rw [hu0 h, Pi.zero_apply, mul_zero, Circle.exp_zero]
    · rw [hu1 ⟨hx, h⟩, Pi.one_apply, mul_one, Circle.exp_two_pi]
  let g : X → Circle := fun x ↦ if x ∈ A then Circle.exp (2 * Real.pi * u x) else 1
  have hgA : ∀ x ∈ A, g x = Circle.exp (2 * Real.pi * u x) := fun x hx ↦ ite_eq_left hx
  have hgB : ∀ x ∈ B, g x = 1 := fun x hx ↦ by
    by_cases h : x ∈ A
    · rw [hgA x h, huK x (hAB x h hx)]
    · exact ite_eq_right h
  have hABuniv : A ∪ B = univ := eq_univ_of_forall hABu
  have hg : Continuous g := by
    rw [← continuousOn_univ, ← hABuniv]
    exact ContinuousOn.union_of_isClosed
      ((show Continuous fun x ↦ Circle.exp (2 * Real.pi * u x) by fun_prop).continuousOn.congr hgA)
      (continuousOn_const.congr hgB) hA hB
  -- the logarithm of the quotient on the subcontinuum
  let r : C → ℝ := fun c ↦ if e c ∈ A then Real.arccos (f c : ℂ).re - 2 * Real.pi * u (e c)
    else -Real.arccos (f c : ℂ).re
  have hrA : ∀ c ∈ e ⁻¹' A, r c = Real.arccos (f c : ℂ).re - 2 * Real.pi * u (e c) :=
    fun c hc ↦ ite_eq_left hc
  have hrB : ∀ c ∈ e ⁻¹' B, r c = -Real.arccos (f c : ℂ).re := fun c hc ↦ by
    by_cases h : e c ∈ A
    · rw [hrA c h]
      have h1 := hAB _ h hc
      obtain ⟨h2, h3 | h3⟩ := hreal _ h1 ⟨c, rfl⟩
      · have h4 : e c ∈ P := ⟨⟨c, rfl⟩, Complex.ext h3 h2⟩
        rw [hu0 (hPK₀ h4), Pi.zero_apply]
        rw [hG'] at h3
        rw [h3, Real.arccos_one]
        ring
      · have h4 : e c ∈ Q := ⟨⟨c, rfl⟩, Complex.ext h3 (by
          rw [h2, Complex.neg_im, Complex.one_im, neg_zero])⟩
        rw [hu1 ⟨h1, fun h5 ↦ Set.disjoint_left.1 hQK₀ h5 h4⟩, Pi.one_apply]
        rw [hG'] at h3
        rw [h3, Real.arccos_neg_one]
        ring
    · exact ite_eq_right h
  have hrc : Continuous r := by
    rw [← continuousOn_univ, ← preimage_univ (f := e), ← hABuniv, preimage_union]
    have he' := he.continuous
    exact ContinuousOn.union_of_isClosed
      ((show Continuous fun c ↦ Real.arccos (f c : ℂ).re - 2 * Real.pi * u (e c) by
        fun_prop).continuousOn.congr hrA)
      ((show Continuous fun c ↦ -Real.arccos (f c : ℂ).re by fun_prop).continuousOn.congr hrB)
      (hA.preimage he') (hB.preimage he')
  obtain ⟨R, hR⟩ := ContinuousMap.exists_extension he ⟨r, hrc⟩
  have hR' : ∀ c, R (e c) = r c := fun c ↦ congrArg (fun f ↦ f c) hR
  refine ⟨fun x ↦ g x * Circle.exp (R x), by fun_prop, fun c ↦ ?_⟩
  change g (e c) * Circle.exp (R (e c)) = f c
  have hn : ¬ ‖G (e c)‖ ≤ 1 / 2 := by
    rw [hG', Circle.norm_coe]
    norm_num
  rw [hR']
  rcases hABu (e c) with h | h
  · rw [hgA _ h, hrA c h, ← Circle.exp_add, add_sub_cancel]
    refine exp_arccos ?_
    have := h.2
    rwa [hG'] at this
  · rw [hgB _ h, hrB c h, one_mul]
    refine exp_neg_arccos ?_
    have := h.resolve_left hn
    rwa [hG'] at this

end TopologyByExample.OpenProblems.Resolved.CircleLogs
