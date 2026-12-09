/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.Defs

/-!
# Rational circles in the plane

Plane facts about the rational circles used in M. G. Charalambous, *Resolving a question of
Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76 (section 3 of the paper, where they are used
without proof).

* A local criterion for zero-dimensionality of a subspace `T` of a metric space: every point
  has arbitrarily small open sets `U ⊆ F` (`F` closed) with `T ∩ F ⊆ U`
  (`zeroDimensionalSpace_of_local`).
* `RatCircleIdx` is countable, distinct rational circles meet in finitely many points
  (`ratCircle_inter_finite`), so `Q` is countable (`Q_countable`); every point of `P \ Q` lies
  on exactly one rational circle (`existsUnique_ratCircle_of_mem_P_diff_Q`).
* Every point of a rational circle with rational coordinates lies in `Q`, and such points are
  dense in the circle (rational stereographic parametrisation), so
  `ratCircle c ⊆ closure (ratCircle c ∩ Q)` (`ratCircle_subset_closure_inter_Q`).
* `ℂ \ P` is zero-dimensional (discs bounded by rational circles are clopen in it), and so is
  each `ratCircle c \ Q` (the same discs, now cutting the circle at points of `Q`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Complex Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-! ### A local criterion for zero-dimensionality -/

/-- If `U ⊆ F` with `U` open and `F` closed, and `T ∩ F ⊆ U`, then the trace of `U` on `T` is
clopen in `T`. -/
theorem isClopen_preimage_val_of_subset {X : Type*} [TopologicalSpace X] {T U F : Set X}
    (hU : IsOpen U) (hF : IsClosed F) (hUF : U ⊆ F) (hTF : T ∩ F ⊆ U) :
    IsClopen (((↑) : T → X) ⁻¹' U) := by
  have heq : ((↑) : T → X) ⁻¹' U = ((↑) : T → X) ⁻¹' F := by
    ext x
    exact ⟨fun h => hUF h, fun h => hTF ⟨x.property, h⟩⟩
  refine ⟨?_, hU.preimage continuous_subtypeVal⟩
  rw [heq]
  exact hF.preimage continuous_subtypeVal

/-- A subspace `T` of a pseudometric space is zero-dimensional as soon as every point `z ∈ T`
has, inside every ball around it, an open set `U ∋ z` and a closed set `F ⊇ U` with
`T ∩ F ⊆ U`. -/
theorem zeroDimensionalSpace_of_local {X : Type*} [PseudoMetricSpace X] (T : Set X)
    (h : ∀ z ∈ T, ∀ ε > 0, ∃ U F : Set X, IsOpen U ∧ IsClosed F ∧ U ⊆ F ∧ z ∈ U ∧
      F ⊆ ball z ε ∧ T ∩ F ⊆ U) :
    ZeroDimensionalSpace T := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ hs => hs.isOpen) ?_
  intro x W hxW hW
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hW x hxW
  obtain ⟨U, F, hU, hF, hUF, hxU, hFb, hTF⟩ := h x x.property ε hε
  refine ⟨((↑) : T → X) ⁻¹' U, isClopen_preimage_val_of_subset hU hF hUF hTF, hxU, ?_⟩
  intro y hy
  apply hball
  have : (y : X) ∈ ball (x : X) ε := hFb (hUF hy)
  exact this

/-! ### Rational approximation -/

/-- Points of a shifted rational grid `(x₀ + ℚ) + (y₀ + ℚ) i` approximate every point. -/
theorem exists_rat_near (x₀ y₀ : ℝ) (z : ℂ) {ε : ℝ} (hε : 0 < ε) :
    ∃ p q : ℚ, dist z (((x₀ + p : ℝ) : ℂ) + ((y₀ + q : ℝ) : ℂ) * I) < ε := by
  obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (show z.re - x₀ - ε / 2 < z.re - x₀ by linarith)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show z.im - y₀ - ε / 2 < z.im - y₀ by linarith)
  refine ⟨p, q, ?_⟩
  rw [dist_eq_norm]
  refine (norm_le_abs_re_add_abs_im _).trans_lt ?_
  simp only [sub_re, add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one,
    sub_zero, sub_im, add_im, mul_im, zero_add, add_zero]
  rw [abs_of_pos (by linarith), abs_of_pos (by linarith)]
  linarith

/-! ### Basic facts about rational circles -/

/-- There are countably many rational circles. -/
instance : Countable RatCircleIdx := by
  have : Function.Injective (fun c : RatCircleIdx => (c.p, c.q, c.r)) := by
    rintro ⟨p, q, r, hr⟩ ⟨p', q', r', hr'⟩ h
    simp only [Prod.mk.injEq] at h
    obtain ⟨rfl, rfl, rfl⟩ := h
    rfl
  exact this.countable

/-- The real part of the centre. -/
@[simp] theorem RatCircleIdx.centre_re (c : RatCircleIdx) : c.centre.re = c.p := by
  simp [RatCircleIdx.centre]

/-- The imaginary part of the centre. -/
@[simp] theorem RatCircleIdx.centre_im (c : RatCircleIdx) : c.centre.im = c.q := by
  simp [RatCircleIdx.centre]

/-- The radius is positive. -/
theorem RatCircleIdx.radius_pos (c : RatCircleIdx) : 0 < c.radius := by
  simpa [RatCircleIdx.radius] using c.r_pos

/-- Two indices with the same centre and radius are equal. -/
theorem RatCircleIdx.eq_of_centre_radius {c d : RatCircleIdx} (h1 : c.centre = d.centre)
    (h2 : c.radius = d.radius) : c = d := by
  have hp : (c.p : ℝ) = d.p := by simpa using congrArg Complex.re h1
  have hq : (c.q : ℝ) = d.q := by simpa using congrArg Complex.im h1
  have hr : (c.r : ℝ) = d.r := h2
  obtain ⟨p, q, r, _⟩ := c
  obtain ⟨p', q', r', _⟩ := d
  simp only [Rat.cast_inj] at hp hq hr
  subst hp hq hr
  rfl

/-- Membership in a rational circle. -/
theorem mem_ratCircle {c : RatCircleIdx} {z : ℂ} :
    z ∈ ratCircle c ↔ dist z c.centre = c.radius := Iff.rfl

/-- Each rational circle lies in `P`. -/
theorem ratCircle_subset_P (c : RatCircleIdx) : ratCircle c ⊆ P :=
  subset_iUnion ratCircle c

/-- `Q ⊆ P`. -/
theorem Q_subset_P : Q ⊆ P := by
  rintro z ⟨c, -, -, hc, -⟩
  exact ratCircle_subset_P c hc

/-- Two distinct rational circles meet inside `Q`. -/
theorem inter_ratCircle_subset_Q {c d : RatCircleIdx} (hcd : c ≠ d) :
    ratCircle c ∩ ratCircle d ⊆ Q :=
  fun _ hz => ⟨c, d, hcd, hz.1, hz.2⟩

/-- Every point of `P \ Q` lies on exactly one rational circle. -/
theorem existsUnique_ratCircle_of_mem_P_diff_Q {x : ℂ} (hx : x ∈ P \ Q) :
    ∃! c : RatCircleIdx, x ∈ ratCircle c := by
  obtain ⟨hP, hQ⟩ := hx
  obtain ⟨c, hc⟩ := mem_iUnion.1 hP
  refine ⟨c, hc, fun d hd => ?_⟩
  by_contra hdc
  exact hQ ⟨d, c, hdc, hd, hc⟩

/-- Distinct rational circles meet in finitely many points (in fact at most two). -/
theorem ratCircle_inter_finite {c d : RatCircleIdx} (hcd : c ≠ d) :
    (ratCircle c ∩ ratCircle d).Finite := by
  by_cases hab : c.centre = d.centre
  · have hrs : c.radius ≠ d.radius := fun h => hcd (RatCircleIdx.eq_of_centre_radius hab h)
    convert Set.finite_empty
    ext z
    simp only [mem_inter_iff, mem_ratCircle, mem_empty_iff_false, iff_false, not_and]
    intro h1 h2
    rw [hab] at h1
    exact hrs (h1.symm.trans h2)
  · set a := c.centre
    set b := d.centre
    set r := c.radius
    set s := d.radius
    set e := b - a with he_def
    have he : e ≠ 0 := sub_ne_zero.2 (Ne.symm hab)
    have hce : (starRingEnd ℂ) e ≠ 0 := (map_ne_zero _).2 he
    set k : ℝ := (r ^ 2 - s ^ 2 + normSq e) / 2
    set β : ℝ := Real.sqrt (r ^ 2 * normSq e - k ^ 2)
    let T : Set ℂ := {⟨k, β⟩, ⟨k, -β⟩}
    have hT : T.Finite := (Set.finite_singleton _).insert _
    refine (hT.image fun v => a + v / (starRingEnd ℂ) e).subset ?_
    rintro z ⟨h1, h2⟩
    have h1 : dist z a = r := h1
    have h2 : dist z b = s := h2
    set u := z - a
    have hu : normSq u = r ^ 2 := by
      rw [normSq_eq_norm_sq, ← dist_eq_norm, h1]
    have hue : normSq (u - e) = s ^ 2 := by
      have : u - e = z - b := by simp only [u, e]; ring
      rw [this, normSq_eq_norm_sq, ← dist_eq_norm, h2]
    rw [normSq_sub] at hue
    set v := u * (starRingEnd ℂ) e
    have hvre : v.re = k := by simp only [k]; linarith
    have hvn : v.re ^ 2 + v.im ^ 2 = r ^ 2 * normSq e := by
      have : normSq v = normSq u * normSq e := by simp [v, normSq_mul]
      rw [hu, normSq_apply] at this
      nlinarith
    have hvim : v.im = β ∨ v.im = -β := by
      have : β = |v.im| := by
        simp only [β]
        rw [← hvre, ← Real.sqrt_sq_eq_abs]
        congr 1
        linarith
      rcases abs_choice v.im with h | h
      · left; rw [this, h]
      · right; rw [this, h]; ring
    refine ⟨v, ?_, ?_⟩
    · rcases hvim with h | h
      · left; exact Complex.ext hvre h
      · right; exact Complex.ext hvre h
    · simp only [v, mul_div_cancel_right₀ _ hce, u]
      ring

/-- The set `Q` of crossing points of rational circles is countable. -/
theorem Q_countable : Q.Countable := by
  have : Q ⊆ ⋃ c : RatCircleIdx, ⋃ d : RatCircleIdx, ⋃ (_ : c ≠ d),
      ratCircle c ∩ ratCircle d := by
    rintro z ⟨c, d, hcd, hc, hd⟩
    exact mem_iUnion₂.2 ⟨c, d, mem_iUnion.2 ⟨hcd, hc, hd⟩⟩
  refine Set.Countable.mono this ?_
  exact countable_iUnion fun c => countable_iUnion fun d =>
    countable_iUnion fun h => (ratCircle_inter_finite h).countable

/-- A point of a rational circle with rational coordinates lies in `Q`: it also lies on the
circle of radius `r + 1` centred at the rational point `r + 1` to its right. -/
theorem mem_Q_of_rat {c : RatCircleIdx} {z : ℂ} (hz : z ∈ ratCircle c) {a b : ℚ}
    (hab : z = (a : ℂ) + (b : ℂ) * I) : z ∈ Q := by
  let d : RatCircleIdx := ⟨a + (c.r + 1), b, c.r + 1, by linarith [c.r_pos]⟩
  have hcd : c ≠ d := by
    intro h
    have : c.r = d.r := by rw [← h]
    simp only [d] at this
    linarith
  refine ⟨c, d, hcd, hz, ?_⟩
  rw [mem_ratCircle, dist_eq_norm, hab]
  have : (a : ℂ) + (b : ℂ) * I - d.centre = -(((c.r + 1 : ℚ) : ℝ) : ℂ) := by
    apply Complex.ext <;> simp [d, RatCircleIdx.centre]
  rw [this, norm_neg, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by
    have := c.r_pos; positivity)]
  simp [d, RatCircleIdx.radius]

/-! ### Density of `Q` on each rational circle -/

/-- The rational stereographic parametrisation of the unit circle (missing `-1`). -/
def unitParam (t : ℝ) : ℂ := ((1 - t ^ 2) / (1 + t ^ 2) : ℝ) + ((2 * t) / (1 + t ^ 2) : ℝ) * I

/-- The parametrisation is continuous. -/
theorem continuous_unitParam : Continuous unitParam := by
  unfold unitParam
  have h : ∀ t : ℝ, 1 + t ^ 2 ≠ 0 := fun t => by positivity
  have h1 : Continuous fun t : ℝ => (1 - t ^ 2) / (1 + t ^ 2) :=
    Continuous.div (by fun_prop) (by fun_prop) h
  have h2 : Continuous fun t : ℝ => (2 * t) / (1 + t ^ 2) :=
    Continuous.div (by fun_prop) (by fun_prop) h
  fun_prop

/-- The parametrisation lands on the unit circle. -/
theorem norm_unitParam (t : ℝ) : ‖unitParam t‖ = 1 := by
  have h : (1 + t ^ 2) ≠ 0 := by positivity
  have hsq : normSq (unitParam t) = 1 := by
    rw [unitParam, normSq_add_mul_I]
    field_simp
    ring
  rw [← Real.sqrt_one, ← hsq, ← Complex.norm_def]

/-- Real part of the parametrisation. -/
@[simp] theorem unitParam_re (t : ℝ) : (unitParam t).re = (1 - t ^ 2) / (1 + t ^ 2) := by
  simp only [unitParam, add_re, mul_re, ofReal_re, ofReal_im, I_re, I_im]
  ring

/-- Imaginary part of the parametrisation. -/
@[simp] theorem unitParam_im (t : ℝ) : (unitParam t).im = (2 * t) / (1 + t ^ 2) := by
  simp only [unitParam, add_im, mul_im, ofReal_re, ofReal_im, I_re, I_im]
  ring

/-- Every point of the unit circle other than `-1` is reached by the parametrisation. -/
theorem unitParam_surj {v : ℂ} (hv : ‖v‖ = 1) (hv1 : v ≠ -1) :
    unitParam (v.im / (1 + v.re)) = v := by
  have hs : v.re ^ 2 + v.im ^ 2 = 1 := by
    have := Complex.sq_norm v
    rw [hv, normSq_apply] at this
    nlinarith
  have hx : 1 + v.re ≠ 0 := by
    intro h
    apply hv1
    have hre : v.re = -1 := by linarith
    have him : v.im = 0 := by nlinarith
    exact Complex.ext (by simp [hre]) (by simp [him])
  set t := v.im / (1 + v.re)
  have ht : t * (1 + v.re) = v.im := div_mul_cancel₀ _ hx
  have key : t ^ 2 * (1 + v.re) = 1 - v.re := by
    apply mul_right_cancel₀ hx
    linear_combination (t * (1 + v.re) + v.im) * ht + hs
  have hpos : (1 + t ^ 2) ≠ 0 := by positivity
  apply Complex.ext
  · rw [unitParam_re, div_eq_iff hpos]
    linear_combination (-1 : ℝ) * key
  · rw [unitParam_im, div_eq_iff hpos]
    linear_combination (1 + t ^ 2) * ht - t * key

/-- Points of a rational circle reached by a rational-coefficient parametrisation are limits
of points of `ratCircle c ∩ Q`. -/
private theorem mem_closure_of_param {c : RatCircleIdx} {z : ℂ} (ρ : ℚ)
    (hρ : |(ρ : ℝ)| = c.radius) {w : ℂ} (hw : ‖w‖ = 1) (hw1 : w ≠ -1)
    (hz : z = c.centre + (ρ : ℂ) * w) : z ∈ closure (ratCircle c ∩ Q) := by
  let f : ℝ → ℂ := fun t => c.centre + (ρ : ℂ) * unitParam t
  have hf : Continuous f := by
    have := continuous_unitParam
    fun_prop
  have hzf : z = f (w.im / (1 + w.re)) := by simp only [f, unitParam_surj hw hw1, hz]
  rw [hzf]
  refine map_mem_closure hf (Rat.denseRange_cast _) ?_
  rintro _ ⟨q, rfl⟩
  have hcirc : f q ∈ ratCircle c := by
    rw [mem_ratCircle, dist_eq_norm]
    simp only [f, add_sub_cancel_left, norm_mul, norm_unitParam, mul_one]
    rw [← hρ, ← Complex.ofReal_ratCast, Complex.norm_real, Real.norm_eq_abs]
  refine ⟨hcirc, mem_Q_of_rat hcirc (a := c.p + ρ * ((1 - q ^ 2) / (1 + q ^ 2)))
    (b := c.q + ρ * (2 * q / (1 + q ^ 2))) ?_⟩
  apply Complex.ext <;>
  · simp only [f, add_re, add_im, mul_re, mul_im, unitParam_re, unitParam_im,
      RatCircleIdx.centre_re, RatCircleIdx.centre_im, ratCast_re, ratCast_im, I_re, I_im]
    push_cast
    ring

/-- `Q ∩ ratCircle c` is dense in `ratCircle c`. -/
theorem ratCircle_subset_closure_inter_Q (c : RatCircleIdx) :
    ratCircle c ⊆ closure (ratCircle c ∩ Q) := by
  intro z hz
  have hr : (c.radius : ℂ) ≠ 0 := by exact_mod_cast c.radius_pos.ne'
  set v := (z - c.centre) / (c.radius : ℂ) with hv_def
  have hv : ‖v‖ = 1 := by
    rw [hv_def, norm_div, ← dist_eq_norm, mem_ratCircle.1 hz, Complex.norm_real,
      Real.norm_eq_abs, abs_of_pos c.radius_pos, div_self c.radius_pos.ne']
  have hzv : z = c.centre + (c.radius : ℂ) * v := by
    rw [hv_def, mul_div_cancel₀ _ hr]
    ring
  have hrad : ((c.r : ℝ) : ℂ) = (c.radius : ℂ) := rfl
  by_cases hv1 : v = -1
  · refine mem_closure_of_param (-c.r) ?_ (w := -v) (by rw [norm_neg, hv]) ?_ ?_
    · rw [Rat.cast_neg, abs_neg, abs_of_pos (show (0 : ℝ) < c.r by exact_mod_cast c.r_pos)]
      rfl
    · rw [hv1, neg_neg]
      intro h
      have := congrArg Complex.re h
      norm_num at this
    · rw [hzv, ← hrad, Complex.ofReal_ratCast]
      push_cast
      ring
  · refine mem_closure_of_param c.r ?_ hv hv1 ?_
    · rw [abs_of_pos (by exact_mod_cast c.r_pos)]
      rfl
    · rw [hzv, ← hrad, Complex.ofReal_ratCast]

/-! ### Zero-dimensional pieces -/

/-- Small discs bounded by rational circles around any point. -/
theorem exists_ratCircleIdx_ball (z : ℂ) {ε : ℝ} (hε : 0 < ε) :
    ∃ d : RatCircleIdx, z ∈ ball d.centre d.radius ∧
      closedBall d.centre d.radius ⊆ ball z ε ∧ d.radius < ε := by
  obtain ⟨p, q, hpq⟩ := exists_rat_near 0 0 z (show 0 < ε / 4 by positivity)
  obtain ⟨ρ, hρ1, hρ2⟩ := exists_rat_btwn (show ε / 4 < ε / 2 by linarith)
  have hρ : (0 : ℚ) < ρ := by
    have : (0 : ℝ) < ρ := by linarith
    exact_mod_cast this
  let d : RatCircleIdx := ⟨p, q, ρ, hρ⟩
  have hc : d.centre = (((0 : ℝ) + p : ℝ) : ℂ) + (((0 : ℝ) + q : ℝ) : ℂ) * I := by
    simp [d, RatCircleIdx.centre]
  have hrad : d.radius = ρ := rfl
  refine ⟨d, ?_, ?_, ?_⟩
  · rw [mem_ball, hc, hrad]
    linarith
  · intro y hy
    rw [mem_closedBall, hrad, hc] at hy
    rw [mem_ball]
    have := dist_triangle y d.centre z
    rw [dist_comm d.centre z, hc] at this
    linarith
  · rw [hrad]
    linarith

/-- The complement of `P` is zero-dimensional. -/
theorem zeroDimensionalSpace_compl_P : ZeroDimensionalSpace (Pᶜ : Set ℂ) := by
  apply zeroDimensionalSpace_of_local
  intro z _ ε hε
  obtain ⟨d, hzd, hsub, -⟩ := exists_ratCircleIdx_ball z hε
  refine ⟨ball d.centre d.radius, closedBall d.centre d.radius, isOpen_ball, isClosed_closedBall,
    ball_subset_closedBall, hzd, hsub, ?_⟩
  rintro y ⟨hyP, hy⟩
  rcases (mem_closedBall.1 hy).lt_or_eq with h | h
  · exact h
  · exact absurd (ratCircle_subset_P d (mem_ratCircle.2 h)) hyP

/-- Each rational circle minus `Q` is zero-dimensional. -/
theorem zeroDimensionalSpace_ratCircle_diff_Q (c : RatCircleIdx) :
    ZeroDimensionalSpace (ratCircle c \ Q : Set ℂ) := by
  apply zeroDimensionalSpace_of_local
  intro z _ ε hε
  obtain ⟨d, hzd, hsub, hdr⟩ := exists_ratCircleIdx_ball z (lt_min hε c.radius_pos)
  have hdc : d ≠ c := by
    rintro rfl
    exact (lt_irrefl _) (hdr.trans_le (min_le_right _ _))
  refine ⟨ball d.centre d.radius, closedBall d.centre d.radius, isOpen_ball, isClosed_closedBall,
    ball_subset_closedBall, hzd, hsub.trans (ball_subset_ball (min_le_left _ _)), ?_⟩
  rintro y ⟨⟨hyc, hyQ⟩, hy⟩
  rcases (mem_closedBall.1 hy).lt_or_eq with h | h
  · exact h
  · exact absurd (inter_ratCircle_subset_Q hdc ⟨mem_ratCircle.2 h, hyc⟩) hyQ

end TopologyByExample.OpenProblems.Solutions.TbeOp1242
