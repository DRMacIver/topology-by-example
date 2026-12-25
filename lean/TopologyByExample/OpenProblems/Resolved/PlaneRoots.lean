/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PlaneLogs
import TopologyByExample.Theorems.MillerGlobalSeparator
import Mathlib.Tactic

/-!
# Essential maps of plane continua which are not powers

Let `C` be a plane continuum with an essential map to the circle, that is, with a map which has no
continuous logarithm. Then there is an essential map `u` of `C` to the circle which is not
homotopic to a power `v ^ d` with `|d| ≥ 2`. For this we take the direction from a suitable point
`a` outside `C`. If it were such a power, there would be a continuous root `w` of `z - a` on `C`.
Let `ζ ≠ 1` be a root of unity. The continuum `w(C)` is disjoint from `ζ w(C)`, and it can be joined
to `0` and to infinity along two rays, since the two sets have the same distances from `0`. Hence
`ζ w(C)` does not separate `0` from infinity, and `w` has a logarithm.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CircleLogs

variable {C : Type*} [TopologicalSpace C] {e : C → ℂ}

/-! ### The direction from a point -/

/-- A nonzero complex number divided by its absolute value. -/
@[expose] public noncomputable def direction (z : ℂ) (hz : z ≠ 0) : Circle :=
  ⟨z / (‖z‖ : ℂ), mem_sphere_zero_iff_norm.2 (by
    rw [norm_div, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.2 hz)])⟩

theorem coe_direction (z : ℂ) (hz : z ≠ 0) : (direction z hz : ℂ) = z / (‖z‖ : ℂ) := rfl

public theorem continuous_direction {f : C → ℂ} (hf : Continuous f) (h : ∀ x, f x ≠ 0) :
    Continuous fun x ↦ direction (f x) (h x) :=
  (hf.div (by fun_prop) fun x ↦ by exact_mod_cast norm_ne_zero_iff.2 (h x)).subtype_mk _

theorem direction_re (z : ℂ) (hz : z ≠ 0) : (direction z hz : ℂ).re = z.re / ‖z‖ := by
  rw [coe_direction, Complex.div_ofReal_re]

theorem direction_im (z : ℂ) (hz : z ≠ 0) : (direction z hz : ℂ).im = z.im / ‖z‖ := by
  rw [coe_direction, Complex.div_ofReal_im]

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

private theorem exp_arcsin {z : Circle} (hz : 0 ≤ (z : ℂ).re) :
    Circle.exp (Real.arcsin (z : ℂ).im) = z := by
  have h1 : (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1 := by
    have h2 := Circle.normSq_coe z
    rw [Complex.normSq_apply] at h2
    linarith
  refine Circle.ext (Complex.ext ?_ ?_)
  · rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_re, Real.cos_arcsin,
      show 1 - (z : ℂ).im ^ 2 = (z : ℂ).re ^ 2 by linarith, Real.sqrt_sq hz]
  · rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_im, Real.sin_arcsin] <;> nlinarith

private theorem exp_neg_arccos {z : Circle} (hz : (z : ℂ).im ≤ 0) :
    Circle.exp (-Real.arccos (z : ℂ).re) = z := by
  have h := exp_arccos (z := z⁻¹) (by rw [Circle.coe_inv_eq_conj, Complex.conj_im]; linarith)
  rw [Circle.coe_inv_eq_conj, Complex.conj_re] at h
  rw [Circle.exp_neg, h, inv_inv]

private theorem exp_pi_sub_arcsin {z : Circle} (hz : (z : ℂ).re ≤ 0) :
    Circle.exp (Real.pi - Real.arcsin (z : ℂ).im) = z := by
  have h1 : (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1 := by
    have h2 := Circle.normSq_coe z
    rw [Complex.normSq_apply] at h2
    linarith
  refine Circle.ext (Complex.ext ?_ ?_)
  · rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_re, Real.cos_pi_sub, Real.cos_arcsin,
      show 1 - (z : ℂ).im ^ 2 = (-(z : ℂ).re) ^ 2 by linarith, Real.sqrt_sq (by linarith), neg_neg]
  · rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_im, Real.sin_pi_sub, Real.sin_arcsin] <;> nlinarith

/-! ### Steps -/

private theorem exp_sub_eq_one {a b : ℝ} (h : Circle.exp a = Circle.exp b) :
    Circle.exp (a - b) = 1 := by rw [Circle.exp_sub, h, div_self']

private theorem direction_cases {z : ℂ} (hz : z ≠ 0) (h : z.re = 0) :
    (z.im < 0 → (direction z hz : ℂ).im = -1) ∧ (0 < z.im → (direction z hz : ℂ).im = 1) := by
  have h1 : ‖z‖ = |z.im| := by
    rw [← Complex.re_add_im z, h]
    simp
  rw [direction_im, h1]
  exact ⟨fun h2 ↦ by rw [abs_of_neg h2, div_neg, div_self h2.ne],
    fun h2 ↦ by rw [abs_of_pos h2, div_self h2.ne']⟩

private theorem direction_cases' {z : ℂ} (hz : z ≠ 0) (h : z.im = 0) :
    (z.re < 0 → (direction z hz : ℂ).re = -1) ∧ (0 < z.re → (direction z hz : ℂ).re = 1) := by
  have h1 : ‖z‖ = |z.re| := by
    rw [← Complex.re_add_im z, h]
    simp
  rw [direction_re, h1]
  exact ⟨fun h2 ↦ by rw [abs_of_neg h2, div_neg, div_self h2.ne],
    fun h2 ↦ by rw [abs_of_pos h2, div_self h2.ne']⟩

/-- A step on a vertical line. -/
theorem hasStep_re (he : Continuous e) {a : ℂ} (ha : ∀ x, e x - a ≠ 0)
    (hl : Inessential fun x ↦ direction (e x - a) (ha x)) (F : Set C) :
    HasStep (fun x ↦ (e x).re) (fun x ↦ (e x).im) F a.re a.im := by
  obtain ⟨l, hl, hl'⟩ := hl
  beta_reduce at hl'
  have hd := continuous_direction (he.sub continuous_const) ha
  refine ⟨fun x ↦ l x - (Real.pi - Real.arcsin (direction (e x - a) (ha x) : ℂ).im) + 2 * Real.pi,
    fun x ↦ l x - Real.arcsin (direction (e x - a) (ha x) : ℂ).im,
    by fun_prop, by fun_prop, fun x _ hx ↦ ?_, fun x _ hx ↦ ?_, fun x _ hx ↦ ?_⟩
  · rw [Circle.exp_add, Circle.exp_two_pi, mul_one]
    refine exp_sub_eq_one ((hl' x).symm.trans (exp_pi_sub_arcsin ?_).symm)
    rw [direction_re, Complex.sub_re]
    exact div_nonpos_of_nonpos_of_nonneg (by linarith) (norm_nonneg _)
  · refine exp_sub_eq_one ((hl' x).symm.trans (exp_arcsin ?_).symm)
    rw [direction_re, Complex.sub_re]
    exact div_nonneg (by linarith) (norm_nonneg _)
  · obtain ⟨h1, h2⟩ := direction_cases (ha x) (by rw [Complex.sub_re]; linarith)
    rw [Complex.sub_im] at h1 h2
    constructor <;> intro h <;> beta_reduce at h ⊢
    · rw [h1 (by linarith), Real.arcsin_neg_one]
      ring
    · rw [h2 (by linarith), Real.arcsin_one]
      ring

/-- A step on a horizontal line. -/
theorem hasStep_im (he : Continuous e) {a : ℂ} (ha : ∀ x, e x - a ≠ 0)
    (hl : Inessential fun x ↦ direction (e x - a) (ha x)) (F : Set C) :
    HasStep (fun x ↦ (e x).im) (fun x ↦ (e x).re) F a.im a.re := by
  obtain ⟨l, hl, hl'⟩ := hl
  beta_reduce at hl'
  have hd := continuous_direction (he.sub continuous_const) ha
  refine ⟨fun x ↦ -Real.arccos (direction (e x - a) (ha x) : ℂ).re - l x + 2 * Real.pi,
    fun x ↦ Real.arccos (direction (e x - a) (ha x) : ℂ).re - l x,
    by fun_prop, by fun_prop, fun x _ hx ↦ ?_, fun x _ hx ↦ ?_, fun x _ hx ↦ ?_⟩
  · rw [Circle.exp_add, Circle.exp_two_pi, mul_one]
    refine exp_sub_eq_one ((exp_neg_arccos ?_).trans (hl' x))
    rw [direction_im, Complex.sub_im]
    exact div_nonpos_of_nonpos_of_nonneg (by linarith) (norm_nonneg _)
  · refine exp_sub_eq_one ((exp_arccos ?_).trans (hl' x))
    rw [direction_im, Complex.sub_im]
    exact div_nonneg (by linarith) (norm_nonneg _)
  · obtain ⟨h1, h2⟩ := direction_cases' (ha x) (by rw [Complex.sub_im]; linarith)
    rw [Complex.sub_re] at h1 h2
    constructor <;> intro h <;> beta_reduce at h ⊢
    · rw [h1 (by linarith), Real.arccos_neg_one]
      ring
    · rw [h2 (by linarith), Real.arccos_one]
      ring

theorem hasStep_of_lt {f g : C → ℝ} {F : Set C} {s y : ℝ} (h : ∀ x ∈ F, f x = s → g x < y) :
    HasStep f g F s y :=
  ⟨fun _ ↦ 0, fun _ ↦ 0, continuousOn_const, continuousOn_const, fun _ _ _ ↦ Circle.exp_zero,
    fun _ _ _ ↦ Circle.exp_zero, fun x hx h1 ↦ ⟨fun _ ↦ sub_zero 0, fun h2 ↦
      absurd (h x hx h1) h2.not_gt⟩⟩

theorem hasStep_of_gt {f g : C → ℝ} {F : Set C} {s y : ℝ} (h : ∀ x ∈ F, f x = s → y < g x) :
    HasStep f g F s y :=
  ⟨fun _ ↦ 2 * Real.pi, fun _ ↦ 0, continuousOn_const, continuousOn_const,
    fun _ _ _ ↦ Circle.exp_two_pi, fun _ _ _ ↦ Circle.exp_zero, fun x hx h1 ↦ ⟨fun h2 ↦
      absurd (h x hx h1) h2.not_gt, fun _ ↦ sub_zero _⟩⟩

/-! ### Borsuk's theorem -/

private theorem LogOn.of_dist {φ : C → Circle} (hφ : Continuous φ) {F : Set C}
    (h : ∀ x ∈ F, ∀ y ∈ F, dist (φ x) (φ y) < 1) : LogOn φ F := by
  rcases F.eq_empty_or_nonempty with rfl | ⟨x₀, hx₀⟩
  · exact ⟨fun _ ↦ 0, continuousOn_const, fun x hx ↦ hx.elim⟩
  obtain ⟨s, hs, h1, -⟩ := exists_log (X := F) (f := fun x ↦ φ x) (g := fun _ ↦ φ x₀)
    (by fun_prop) continuous_const fun x ↦ h x x.property x₀ hx₀
  obtain ⟨c, hc⟩ := Circle.exp_surjective (φ x₀)
  classical
  refine ⟨fun x ↦ if hx : x ∈ F then c + s ⟨x, hx⟩ else 0, ?_, fun x hx ↦ ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    refine (show Continuous fun x ↦ c + s x by fun_prop).congr fun x ↦ ?_
    simp [Set.domRestrict]
  · simp only [dite_eq_left hx]
    rw [Circle.exp_add, hc, h1 ⟨x, hx⟩]

/-- If all directions from points outside a plane compactum have logarithms, then all maps to the
circle have logarithms. -/
public theorem exists_direction [CompactSpace C] (he : Continuous e) (hi : Injective e)
    {φ : C → Circle} (hφ : Continuous φ) (hess : ¬ Inessential φ) :
    ∃ (a : ℂ) (ha : ∀ x, e x - a ≠ 0), ¬ Inessential fun x ↦ direction (e x - a) (ha x) := by
  by_contra! hall
  have : T2Space C := .of_injective_continuous hi he
  obtain ⟨δ, hδ, h⟩ : ∃ δ : ℝ, 0 < δ ∧ ∀ x y, |(e x).re - (e y).re| ≤ δ →
      |(e x).im - (e y).im| ≤ δ → dist (φ x) (φ y) < 1 := by
    let K : Set (C × C) := {p | 1 ≤ dist (φ p.1) (φ p.2)}
    have hK : IsCompact K := (isClosed_le continuous_const (by fun_prop)).isCompact
    let q : C × C → ℝ := fun p ↦ max |(e p.1).re - (e p.2).re| |(e p.1).im - (e p.2).im|
    have hq : Continuous q := by fun_prop
    rcases K.eq_empty_or_nonempty with hK0 | hne
    · refine ⟨1, one_pos, fun x y _ _ ↦ not_le.1 fun h ↦ ?_⟩
      exact (hK0 ▸ (show (x, y) ∈ K from h) : (x, y) ∈ (∅ : Set (C × C))).elim
    · obtain ⟨p, hp, hpm⟩ := hK.exists_isMinOn hne hq.continuousOn
      have h0 : 0 < q p := by
        by_contra! h1
        have h2 : (e p.1).re = (e p.2).re :=
          sub_eq_zero.1 (abs_nonpos_iff.1 ((le_max_left _ _).trans h1))
        have h3 : (e p.1).im = (e p.2).im :=
          sub_eq_zero.1 (abs_nonpos_iff.1 ((le_max_right _ _).trans h1))
        have h4 : (1 : ℝ) ≤ dist (φ p.1) (φ p.2) := hp
        rw [hi (Complex.ext h2 h3), dist_self] at h4
        linarith
      refine ⟨q p / 2, half_pos h0, fun x y h1 h2 ↦ not_le.1 fun h3 ↦ ?_⟩
      have h4 : q p ≤ q (x, y) := hpm (show (x, y) ∈ K from h3)
      have h5 : q (x, y) ≤ q p / 2 := max_le h1 h2
      linarith
  have hre : Continuous fun x ↦ (e x).re := by fun_prop
  have him : Continuous fun x ↦ (e x).im := by fun_prop
  have hne : ∀ a : ℂ, a ∉ range e → ∀ x, e x - a ≠ 0 := fun a ha x h1 ↦
    ha ⟨x, sub_eq_zero.1 h1⟩
  have hstrip : ∀ s, LogOn φ (univ ∩ {x | s ≤ (e x).re ∧ (e x).re ≤ s + δ}) := fun s ↦ by
    refine LogOn.of_pieces him hre (isClosed_univ.inter
      ((isClosed_le continuous_const hre).inter (isClosed_le hre continuous_const)))
      (fun x _ y _ h1 h2 ↦ hi (Complex.ext h2 h1)) hδ (fun t ↦ ?_) fun t y hy ↦ ?_
    · refine LogOn.of_dist hφ ?_
      rintro x ⟨⟨-, h1, h2⟩, h3, h4⟩ y ⟨⟨-, h5, h6⟩, h7, h8⟩
      refine h x y ?_ ?_ <;> rw [abs_le] <;> constructor <;> linarith
    · by_cases h1 : y < s
      · exact hasStep_of_gt fun x hx _ ↦ h1.trans_le hx.2.1
      by_cases h2 : s + δ < y
      · exact hasStep_of_lt fun x hx _ ↦ hx.2.2.trans_lt h2
      refine hasStep_im he (a := ⟨y, t⟩) (hne _ ?_) (hall _ _) _
      rintro ⟨x, hx⟩
      exact hy x ⟨mem_univ x, by rw [hx]; exact not_lt.1 h1, by rw [hx]; exact not_lt.1 h2⟩
        (by rw [hx]) (by rw [hx])
  obtain ⟨t, ht, h1⟩ := LogOn.of_pieces hre him isClosed_univ
    (fun x _ y _ h1 h2 ↦ hi (Complex.ext h1 h2)) hδ hstrip fun s y hy ↦
      hasStep_re he (a := ⟨s, y⟩) (hne _ (by
        rintro ⟨x, hx⟩
        exact hy x (mem_univ x) (by rw [hx]) (by rw [hx]))) (hall _ _) _
  exact hess ⟨t, continuousOn_univ.1 ht, fun x ↦ h1 x (mem_univ x)⟩

/-! ### Roots of directions -/

/-- If the direction from a point outside a plane continuum is homotopic to a proper power of a
map, this map has a logarithm. -/
theorem inessential_of_pow [CompactSpace C] [ConnectedSpace C] (he : Continuous e)
    (hi : Injective e) {a : ℂ} (ha : ∀ x, e x - a ≠ 0) {v : C → Circle} (hv : Continuous v) {k : ℕ}
    (hk : 2 ≤ k) {s : C → ℝ} (hs : Continuous s)
    (h : ∀ x, direction (e x - a) (ha x) = v x ^ k * Circle.exp (s x)) : Inessential v := by
  have hk0 : (k : ℝ) ≠ 0 := by exact_mod_cast (by omega : k ≠ 0)
  have hk0' : (k : ℂ) ≠ 0 := by exact_mod_cast hk0
  -- the root
  let ρ : C → ℝ := fun x ↦ Real.exp (Real.log ‖e x - a‖ / k)
  have hρ0 : ∀ x, 0 < ρ x := fun x ↦ Real.exp_pos _
  have hρ : Continuous ρ := Real.continuous_exp.comp (((continuous_norm.comp
    (he.sub continuous_const)).log fun x ↦ norm_ne_zero_iff.2 (ha x)).div_const _)
  have hρk : ∀ x, ρ x ^ k = ‖e x - a‖ := fun x ↦ by
    change Real.exp _ ^ k = _
    rw [← Real.exp_natCast_mul, mul_div_cancel₀ _ hk0, Real.exp_log (norm_pos_iff.2 (ha x))]
  let b : C → Circle := fun x ↦ v x * Circle.exp (s x / k)
  have hb : Continuous b := by fun_prop
  have hbk : ∀ x, b x ^ k = direction (e x - a) (ha x) := fun x ↦ by
    change (v x * _) ^ k = _
    rw [mul_pow, ← Circle.exp_natCast_mul, mul_div_cancel₀ _ hk0, h]
  let w : C → ℂ := fun x ↦ ρ x * b x
  have hw : Continuous w := by fun_prop
  have hwk : ∀ x, w x ^ k = e x - a := fun x ↦ by
    have h1 : (b x : ℂ) ^ k = (e x - a) / (‖e x - a‖ : ℂ) := by
      rw [← coe_direction _ (ha x), ← hbk x, Circle.coe_pow]
    change ((ρ x : ℂ) * b x) ^ k = _
    rw [mul_pow, h1, ← Complex.ofReal_pow, hρk, mul_div_cancel₀]
    exact_mod_cast norm_ne_zero_iff.2 (ha x)
  have hwn : ∀ x, ‖w x‖ = ρ x := fun x ↦ by
    change ‖(ρ x : ℂ) * b x‖ = _
    rw [norm_mul, Circle.norm_coe, mul_one, Complex.norm_real, Real.norm_eq_abs,
      abs_of_pos (hρ0 x)]
  -- a root of unity
  obtain ⟨ζ, hζk, hζ1, hζn⟩ : ∃ ζ : ℂ, ζ ^ k = 1 ∧ ζ ≠ 1 ∧ ‖ζ‖ = 1 := by
    have h1 := Complex.isPrimitiveRoot_exp k (by omega)
    exact ⟨_, h1.pow_eq_one, h1.ne_one (by omega), h1.norm'_eq_one (by omega)⟩
  have hζ0 : ζ ≠ 0 := norm_ne_zero_iff.1 (by rw [hζn]; exact one_ne_zero)
  have hdis : ∀ x y, w x ≠ ζ * w y := fun x y hxy ↦ by
    have h1 : x = y := hi (sub_left_injective (b := a) (by
      change e x - a = e y - a
      rw [← hwk x, ← hwk y, hxy, mul_pow, hζk, one_mul]))
    rw [h1] at hxy
    have h2 : w y ≠ 0 := norm_ne_zero_iff.1 (by rw [hwn]; exact (hρ0 y).ne')
    exact hζ1 (mul_right_cancel₀ h2 (by rw [← hxy, one_mul]))
  let F : Set ℂ := range fun y ↦ ζ * w y
  have hF : IsCompact F := isCompact_range (by fun_prop)
  obtain ⟨x₀, hx₀⟩ : ∃ x₀, ∀ x, ρ x₀ ≤ ρ x := by
    obtain ⟨x₀, -, h1⟩ := isCompact_univ.exists_isMinOn univ_nonempty hρ.continuousOn
    exact ⟨x₀, fun x ↦ h1 (mem_univ x)⟩
  obtain ⟨x₁, hx₁⟩ : ∃ x₁, ∀ x, ρ x ≤ ρ x₁ := by
    obtain ⟨x₁, -, h1⟩ := isCompact_univ.exists_isMaxOn univ_nonempty hρ.continuousOn
    exact ⟨x₁, fun x ↦ h1 (mem_univ x)⟩
  -- the continuum and the two rays
  let Y : Set ℂ := (fun r : ℝ ↦ (r : ℂ) * w x₀) '' Icc 0 1 ∪ range w ∪
    (fun r : ℝ ↦ (r : ℂ) * w x₁) '' Icc 1 2
  have hY : IsPreconnected Y := by
    refine IsPreconnected.union (w x₁) (.inr ⟨x₁, rfl⟩) ⟨1, by norm_num, by simp⟩
      (IsPreconnected.union (w x₀) ⟨1, by norm_num, by simp⟩ ⟨x₀, rfl⟩
        (isPreconnected_Icc.image _ (by fun_prop)) (isPreconnected_range hw))
      (isPreconnected_Icc.image _ (by fun_prop))
  have hYF : ∀ z ∈ Y, z ∉ F := by
    rintro _ ((⟨r, hr, rfl⟩ | ⟨x, rfl⟩) | ⟨r, hr, rfl⟩) ⟨y, hy⟩
    · beta_reduce at hy
      have h1 := congrArg norm hy
      rw [norm_mul ζ, norm_mul (r : ℂ), hζn, one_mul, hwn, hwn, Complex.norm_real, Real.norm_eq_abs,
        abs_of_nonneg hr.1] at h1
      have h2 : r = 1 := by nlinarith [hx₀ y, hρ0 x₀, hr.2]
      rw [h2, Complex.ofReal_one, one_mul] at hy
      exact hdis _ _ hy.symm
    · exact hdis _ _ hy.symm
    · beta_reduce at hy
      have h1 := congrArg norm hy
      rw [norm_mul ζ, norm_mul (r : ℂ), hζn, one_mul, hwn, hwn, Complex.norm_real, Real.norm_eq_abs,
        abs_of_nonneg (by linarith [hr.1])] at h1
      have h2 : r = 1 := by nlinarith [hx₁ y, hρ0 x₁, hr.1]
      rw [h2, Complex.ofReal_one, one_mul] at hy
      exact hdis _ _ hy.symm
  let β : ℂ := (2 : ℝ) * w x₁
  have h0Y : (0 : ℂ) ∈ Y := .inl (.inl ⟨0, by norm_num, by simp⟩)
  have hβY : β ∈ Y := .inr ⟨2, by norm_num, rfl⟩
  have hns : ¬ MillerPlane.SeparatesPoints F 0 β := by
    rintro ⟨U, V, hU, hV, hUV, hc, h0, hβ⟩
    obtain ⟨z, -, hzU, hzV⟩ := hY U V hU hV (fun z hz ↦ hc ▸ hYF z hz) ⟨0, h0Y, h0⟩ ⟨β, hβY, hβ⟩
    exact Set.disjoint_left.1 hUV hzU hzV
  obtain ⟨g, hg⟩ := MillerPlane.exists_log_of_not_separatesPoints hF (hYF 0 h0Y) (hYF β hβY) hns
  have hβn : ‖β‖ = 2 * ρ x₁ := by
    change ‖((2 : ℝ) : ℂ) * w x₁‖ = _
    rw [norm_mul, hwn, Complex.norm_real, Real.norm_eq_abs, abs_two]
  have hβ0 : β ≠ 0 := norm_ne_zero_iff.1 (by rw [hβn]; linarith [hρ0 x₁])
  -- the logarithm
  let q : C → ℂ := fun x ↦ 1 - ζ * w x / β
  have hq : ∀ x, q x ∈ Complex.slitPlane := fun x ↦ by
    refine MillerPlane.mem_slitPlane_of_norm_sub_one_lt_one ?_
    change ‖1 - ζ * w x / β - 1‖ < 1
    rw [sub_sub_cancel_left, norm_neg, norm_div, norm_mul, hζn, one_mul, hwn, hβn,
      div_lt_one (by linarith [hρ0 x₁])]
    linarith [hx₁ x, hρ0 x₁]
  let H : C → ℂ := fun x ↦ g ⟨ζ * w x, x, rfl⟩ + Complex.log (q x) + Complex.log (-β / ζ)
  have hgc : Continuous fun x ↦ g ⟨ζ * w x, x, rfl⟩ :=
    g.continuous.comp ((continuous_const.mul hw).subtype_mk _)
  have hqc : Continuous q := by fun_prop
  have hH : Continuous H := (hgc.add (hqc.clog hq)).add continuous_const
  have hHw : ∀ x, Complex.exp (H x) = w x := fun x ↦ by
    change Complex.exp (_ + _ + _) = _
    have h1 : q x ≠ 0 := Complex.slitPlane_ne_zero (hq x)
    have h2 : ζ * w x - β ≠ 0 := fun h3 ↦ h1 (by
      change 1 - ζ * w x / β = 0
      rw [sub_eq_zero.1 h3, div_self hβ0, sub_self])
    rw [Complex.exp_add, Complex.exp_add, hg, Complex.exp_log h1,
      Complex.exp_log (div_ne_zero (neg_ne_zero.2 hβ0) hζ0)]
    change (ζ * w x - 0) / (ζ * w x - β) * (1 - ζ * w x / β) * (-β / ζ) = w x
    field_simp
    ring
  refine ⟨fun x ↦ (H x).im - s x / k, by fun_prop, fun x ↦ ?_⟩
  have h1 : b x = Circle.exp (H x).im := by
    refine Circle.ext ?_
    have h2 : (ρ x : ℂ) * b x = Complex.exp (H x).re * Complex.exp ((H x).im * Complex.I) := by
      rw [← Complex.exp_add, Complex.re_add_im, hHw]
    have h3 : ρ x = Real.exp (H x).re := by rw [← hwn, ← hHw, Complex.norm_exp]
    rw [Circle.coe_exp]
    refine mul_left_cancel₀ (a := (ρ x : ℂ)) (by exact_mod_cast (hρ0 x).ne') ?_
    rw [h2, h3, Complex.ofReal_exp]
  rw [Circle.exp_sub, ← h1]
  change v x = v x * _ / _
  rw [mul_div_cancel_right]

/-- A plane continuum with an essential map to the circle has an essential map to the circle which
is not homotopic to a power `v ^ d` with `|d| ≠ 1`. -/
public theorem exists_primitive [CompactSpace C] [ConnectedSpace C] (he : Continuous e)
    (hi : Injective e) {φ : C → Circle} (hφ : Continuous φ) (hess : ¬ Inessential φ) :
    ∃ u : C → Circle, Continuous u ∧ ¬ Inessential u ∧ ∀ v : C → Circle, Continuous v →
      ∀ (d : ℤ) (s : C → ℝ), Continuous s → (∀ x, u x = v x ^ d * Circle.exp (s x)) →
        d = 1 ∨ d = -1 := by
  obtain ⟨a, ha, h⟩ := exists_direction he hi hφ hess
  refine ⟨_, continuous_direction (he.sub continuous_const) ha, h, fun v hv d s hs hd ↦ ?_⟩
  by_contra hne
  have key : ∀ (v : C → Circle) (k : ℕ), Continuous v →
      (∀ x, direction (e x - a) (ha x) = v x ^ k * Circle.exp (s x)) → k ≠ 1 → False := by
    intro v k hv hk hk1
    rcases Nat.eq_zero_or_pos k with rfl | hk0
    · exact h ⟨s, hs, fun x ↦ by beta_reduce; rw [hk, pow_zero, one_mul]⟩
    · obtain ⟨t, ht, ht'⟩ := inessential_of_pow he hi ha hv (by omega) hs hk
      refine h ⟨fun x ↦ k * t x + s x, by fun_prop, fun x ↦ ?_⟩
      beta_reduce
      rw [hk, ht', Circle.exp_add, Circle.exp_natCast_mul]
  rcases Int.natAbs_eq d with h1 | h1
  · exact key v d.natAbs hv (fun x ↦ by rw [← zpow_natCast, ← h1]; exact hd x) (by omega)
  · refine key (fun x ↦ (v x)⁻¹) d.natAbs hv.inv (fun x ↦ ?_) (by omega)
    rw [← zpow_natCast, inv_zpow, ← zpow_neg, ← h1]
    exact hd x

end TopologyByExample.OpenProblems.Resolved.CircleLogs
