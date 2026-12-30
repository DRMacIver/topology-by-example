/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# A local MO-mapping need not be an MO-mapping

The fibres of the example are built from a null star: countably many arcs, shrinking to a common
vertex. Over a point `z` of the circle the arms of one sheet are indexed by the real numbers `τ`
with `exp (2πiτ) = z`, so that going once around the circle shifts the arms by one. A second sheet
is the constant null star. A whisker is attached to each vertex, and the map records the point of
the circle and the position on the whisker.

Over an arc of the circle the monodromy is trivial, so the map is there an open map (forgetting the
sheet) followed by a monotone map (collapsing the star). A global factorisation through a compact
metrizable space does not exist: openness of the first factor would give a continuous choice of a
finite nonempty set of arm indices around the circle which is invariant under the shift.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4588

/-- The point at distance `r` (relative to the length of the arm) on the arm with index `τ`. -/
private noncomputable def pt (τ r : ℝ) : ℝ × ℝ := (r / (1 + |τ|), r * τ / (1 + |τ|) ^ 2)

/-- The index of the arm through `(a, b)`. -/
private noncomputable def tau (a b : ℝ) : ℝ := b / (a - |b|)

/-- The relative distance of `(a, b)` from the vertex. -/
private noncomputable def rad (a b : ℝ) : ℝ := a ^ 2 / (a - |b|)

/-- Membership in the union of all possible arms. -/
private def V (a b : ℝ) : Prop := 0 ≤ a ∧ |b| ≤ a * (1 - a)

private theorem V_zero : V 0 0 := by simp [V]

private theorem V.b_eq {a b : ℝ} (h : V a b) (ha : a = 0) : b = 0 := by
  have := h.2
  rw [ha] at this
  exact abs_nonpos_iff.1 (by simpa using this)

private theorem V.pos {a b : ℝ} (h : V a b) (ha : a ≠ 0) : 0 < a ∧ 0 < a - |b| := by
  have h0 : 0 < a := lt_of_le_of_ne h.1 ha.symm
  refine ⟨h0, ?_⟩
  nlinarith [h.2, mul_pos h0 h0]

private theorem V.le_one {a b : ℝ} (h : V a b) : a ≤ 1 := by
  by_contra hc
  nlinarith [h.2, abs_nonneg b, h.1]

private theorem V.abs_b_le {a b : ℝ} (h : V a b) : |b| ≤ 1 := by
  nlinarith [h.2, h.le_one, h.1]

private theorem rad_zero (b : ℝ) : rad 0 b = 0 := by simp [rad]

private theorem V.rad_mem {a b : ℝ} (h : V a b) : rad a b ∈ Icc (0 : ℝ) 1 := by
  rcases eq_or_ne a 0 with ha | ha
  · rw [ha, rad_zero]
    simp
  · obtain ⟨-, hd⟩ := h.pos ha
    refine ⟨div_nonneg (sq_nonneg _) hd.le, ?_⟩
    rw [rad, div_le_one hd]
    nlinarith [h.2]

private theorem V.rad_ne {a b : ℝ} (h : V a b) (ha : a ≠ 0) : rad a b ≠ 0 :=
  div_ne_zero (pow_ne_zero 2 ha) (h.pos ha).2.ne'

private theorem one_add_abs_pos (τ : ℝ) : 0 < 1 + |τ| := by positivity

private theorem pt_zero (τ : ℝ) : pt τ 0 = (0, 0) := by simp [pt]

private theorem V.one_add_tau {a b : ℝ} (h : V a b) (ha : a ≠ 0) :
    1 + |tau a b| = a / (a - |b|) := by
  obtain ⟨-, hd⟩ := h.pos ha
  rw [tau, abs_div, abs_of_pos hd]
  field_simp
  ring

private theorem V.pt_tau_rad {a b : ℝ} (h : V a b) : pt (tau a b) (rad a b) = (a, b) := by
  rcases eq_or_ne a 0 with ha | ha
  · rw [ha, rad_zero, pt_zero, h.b_eq ha]
  · obtain ⟨-, hd⟩ := h.pos ha
    have hd' := hd.ne'
    rw [pt, h.one_add_tau ha, tau, rad]
    refine Prod.ext ?_ ?_
    · dsimp only
      field_simp
    · dsimp only
      field_simp

private theorem V_pt (τ : ℝ) {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) : V (pt τ r).1 (pt τ r).2 := by
  have hp := one_add_abs_pos τ
  refine ⟨div_nonneg hr.1 hp.le, ?_⟩
  have h1 : |(pt τ r).2| = (pt τ r).1 * (|τ| / (1 + |τ|)) := by
    simp only [pt]
    rw [abs_div, abs_mul, abs_of_nonneg hr.1, abs_of_pos (pow_pos hp 2)]
    field_simp
  rw [h1]
  refine mul_le_mul_of_nonneg_left ?_ (div_nonneg hr.1 hp.le)
  simp only [pt]
  rw [le_sub_iff_add_le, ← add_div, div_le_one hp, add_comm 1]
  exact add_le_add le_rfl hr.2

private theorem tau_rad_pt (τ : ℝ) {r : ℝ} (hr : 0 < r) :
    tau (pt τ r).1 (pt τ r).2 = τ ∧ rad (pt τ r).1 (pt τ r).2 = r := by
  have hp := one_add_abs_pos τ
  have hp' := hp.ne'
  have hr' := hr.ne'
  have h1 : (pt τ r).1 - |(pt τ r).2| = r / (1 + |τ|) ^ 2 := by
    simp only [pt]
    rw [abs_div, abs_mul, abs_of_pos hr, abs_of_pos (pow_pos hp 2)]
    field_simp
    ring
  constructor
  · rw [tau, h1]
    simp only [pt]
    field_simp
  · rw [rad, h1]
    simp only [pt]
    field_simp

/-- The motion of the null star which lowers all arm indices by `θ`. -/
private noncomputable def Phi (θ a b : ℝ) : ℝ × ℝ := pt (tau a b - θ) (rad a b)

private theorem V_Phi (θ : ℝ) {a b : ℝ} (h : V a b) : V (Phi θ a b).1 (Phi θ a b).2 :=
  V_pt _ h.rad_mem

private theorem Phi_of_eq_zero (θ b : ℝ) : Phi θ 0 b = (0, 0) := by
  rw [Phi, rad_zero, pt_zero]

private theorem Phi_zero {a b : ℝ} (h : V a b) : Phi 0 a b = (a, b) := by
  rw [Phi, sub_zero, h.pt_tau_rad]

private theorem Phi_Phi (θ θ' : ℝ) {a b : ℝ} (h : V a b) :
    Phi θ' (Phi θ a b).1 (Phi θ a b).2 = Phi (θ + θ') a b := by
  rcases eq_or_ne a 0 with ha | ha
  · simp only [ha, Phi_of_eq_zero]
  · have hr : 0 < rad a b := lt_of_le_of_ne h.rad_mem.1 (h.rad_ne ha).symm
    obtain ⟨h1, h2⟩ := tau_rad_pt (tau a b - θ) hr
    change pt (tau _ _ - θ') (rad _ _) = _
    rw [show Phi θ a b = pt (tau a b - θ) (rad a b) from rfl, h1, h2, Phi, sub_sub]

/-- The condition that the arm through `(a, b)` lies over the point `w` of the circle. -/
private def S (w : Circle) (a b : ℝ) : Prop :=
  a ≠ 0 → Circle.exp (2 * Real.pi * tau a b) = w

private theorem S_Phi (θ : ℝ) {a b : ℝ} {w : Circle} (h : V a b) (hs : S w a b) :
    S (w * (Circle.exp (2 * Real.pi * θ))⁻¹) (Phi θ a b).1 (Phi θ a b).2 := by
  intro h0
  have ha : a ≠ 0 := by
    intro ha
    rw [ha, Phi_of_eq_zero] at h0
    exact h0 rfl
  have hr : 0 < rad a b := lt_of_le_of_ne h.rad_mem.1 (h.rad_ne ha).symm
  rw [show Phi θ a b = pt (tau a b - θ) (rad a b) from rfl, (tau_rad_pt _ hr).1, mul_sub,
    Circle.exp_sub, hs ha, div_eq_mul_inv]

private theorem Phi_bound (θ : ℝ) {a b : ℝ} (h : V a b) :
    ‖Phi θ a b‖ ≤ a * (1 + |θ|) := by
  rcases eq_or_ne a 0 with ha | ha
  · rw [ha, Phi_of_eq_zero]
    simp
  have hV := V_Phi θ h
  have h1 : |(Phi θ a b).2| ≤ (Phi θ a b).1 := by
    refine hV.2.trans ?_
    nlinarith [hV.1]
  have h2 : (Phi θ a b).1 ≤ a * (1 + |θ|) := by
    obtain ⟨-, hd⟩ := h.pos ha
    have hr : rad a b = a * (1 + |tau a b|) := by
      rw [h.one_add_tau ha, rad]
      ring
    change rad a b / (1 + |tau a b - θ|) ≤ _
    rw [div_le_iff₀ (one_add_abs_pos _), hr, mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ h.1
    have h3 : |tau a b| ≤ |tau a b - θ| + |θ| := by
      have := abs_add_le (tau a b - θ) θ
      simpa using this
    nlinarith [abs_nonneg θ, abs_nonneg (tau a b - θ)]
  rw [Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg hV.1]
  exact max_le h2 (h1.trans h2)

/-- Continuity of the arm index away from the vertex. -/
private theorem continuousAt_tau {α : Type*} [TopologicalSpace α] {a b : α → ℝ} {x : α}
    (ha : ContinuousAt a x) (hb : ContinuousAt b x) (h : a x - |b x| ≠ 0) :
    ContinuousAt (fun y ↦ tau (a y) (b y)) x :=
  hb.div (ha.sub hb.abs) h

private theorem continuous_Phi {α : Type*} [TopologicalSpace α] {θ a b : α → ℝ}
    (hθ : Continuous θ) (ha : Continuous a) (hb : Continuous b) (h : ∀ x, V (a x) (b x)) :
    Continuous fun x ↦ Phi (θ x) (a x) (b x) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  rcases eq_or_ne (a x) 0 with h0 | h0
  · have hx : Phi (θ x) (a x) (b x) = 0 := by
      rw [h0, Phi_of_eq_zero]
      rfl
    rw [ContinuousAt, hx]
    refine squeeze_zero_norm (fun y ↦ Phi_bound (θ y) (h y)) ?_
    have : Tendsto (fun y ↦ a y * (1 + |θ y|)) (𝓝 x) (𝓝 (a x * (1 + |θ x|))) :=
      (ha.mul (continuous_const.add hθ.abs)).tendsto x
    rwa [h0, zero_mul] at this
  · obtain ⟨-, hd⟩ := (h x).pos h0
    have ht := (continuousAt_tau ha.continuousAt hb.continuousAt hd.ne').sub hθ.continuousAt
    have hr : ContinuousAt (fun y ↦ rad (a y) (b y)) x :=
      (ha.continuousAt.pow 2).div (ha.continuousAt.sub hb.continuousAt.abs) hd.ne'
    have hp : ContinuousAt (fun y ↦ 1 + |tau (a y) (b y) - θ y|) x :=
      continuousAt_const.add ht.abs
    exact (hr.div hp (one_add_abs_pos _).ne').prodMk
      ((hr.mul ht).div (hp.pow 2) (pow_ne_zero 2 (one_add_abs_pos _).ne'))

/-- The fibre coordinates `(a, b, u)` over the point of the circle with arms labelled by `w`. -/
private def Good (w : Circle) (a b u : ℝ) : Prop :=
  V a b ∧ u ∈ Icc (0 : ℝ) 1 ∧ (u = 0 ∨ a = 0) ∧ S w a b

/-- Sheet, point of the circle, two star coordinates and whisker coordinate. -/
private abbrev P : Type := Bool × Circle × ℝ × ℝ × ℝ

/-- Point of the circle, two star coordinates and whisker coordinate. -/
private abbrev Q : Type := Circle × ℝ × ℝ × ℝ

private def XS : Set P :=
  {p | Good (bif p.1 then p.2.1 else 1) p.2.2.1 p.2.2.2.1 p.2.2.2.2}

private theorem isClosed_XS : IsClosed XS := by
  let C : Set P := {p | V p.2.2.1 p.2.2.2.1 ∧ p.2.2.2.2 ∈ Icc (0 : ℝ) 1 ∧
    (p.2.2.2.2 = 0 ∨ p.2.2.1 = 0)}
  have ha : Continuous fun p : P ↦ p.2.2.1 := by fun_prop
  have hb : Continuous fun p : P ↦ p.2.2.2.1 := by fun_prop
  have hu : Continuous fun p : P ↦ p.2.2.2.2 := by fun_prop
  have hC : IsClosed C := by
    refine IsClosed.inter (IsClosed.inter (isClosed_le continuous_const ha)
      (isClosed_le hb.abs (ha.mul (continuous_const.sub ha)))) (IsClosed.inter
      (isClosed_Icc.preimage hu) (IsClosed.union (isClosed_eq hu continuous_const)
      (isClosed_eq ha continuous_const)))
  let w : P → Circle := fun p ↦ bif p.1 then p.2.1 else 1
  have hw : Continuous w := by
    have : Continuous fun q : Bool × Circle ↦ bif q.1 then q.2 else 1 := by
      refine continuous_prod_of_discrete_left.2 fun σ ↦ ?_
      cases σ
      · exact continuous_const
      · exact continuous_id
    exact this.comp (continuous_fst.prodMk (continuous_fst.comp continuous_snd))
  let F : P → ℂ := fun p ↦
    (p.2.2.1 : ℂ) * ((Circle.exp (2 * Real.pi * tau p.2.2.1 p.2.2.2.1) : ℂ) - (w p : ℂ))
  have hF : ContinuousOn F C := by
    intro p hp
    rcases eq_or_ne p.2.2.1 0 with h0 | h0
    · refine ContinuousAt.continuousWithinAt ?_
      have hFp : F p = 0 := by simp [F, h0]
      rw [ContinuousAt, hFp]
      refine squeeze_zero_norm (a := fun q : P ↦ |q.2.2.1| * 2) (fun q ↦ ?_) ?_
      · simp only [F]
        rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
        refine mul_le_mul_of_nonneg_left ?_ (abs_nonneg _)
        refine (norm_sub_le _ _).trans ?_
        rw [Circle.norm_coe, Circle.norm_coe]
        norm_num
      · have : Tendsto (fun q : P ↦ |q.2.2.1| * 2) (𝓝 p) (𝓝 (|p.2.2.1| * 2)) :=
          (ha.abs.mul continuous_const).tendsto p
        rwa [h0, abs_zero, zero_mul] at this
    · obtain ⟨-, hd⟩ := hp.1.pos h0
      have ht := continuousAt_tau ha.continuousAt hb.continuousAt hd.ne'
      have he : ContinuousAt
          (fun q : P ↦ (Circle.exp (2 * Real.pi * tau q.2.2.1 q.2.2.2.1) : ℂ)) p :=
        continuous_subtypeVal.continuousAt.comp
          (Circle.exp.continuous.continuousAt.comp (continuousAt_const.mul ht))
      exact ((Complex.continuous_ofReal.comp ha).continuousAt.mul
        (he.sub (continuous_subtypeVal.comp hw).continuousAt)).continuousWithinAt
  have hXS : XS = C ∩ F ⁻¹' {0} := by
    ext p
    have hS : S (w p) p.2.2.1 p.2.2.2.1 ↔ F p = 0 := by
      simp only [F, S, mul_eq_zero, Complex.ofReal_eq_zero, sub_eq_zero, Circle.coe_inj]
      exact or_iff_not_imp_left.symm
    constructor
    · rintro ⟨h1, h2, h3, h4⟩
      exact ⟨⟨h1, h2, h3⟩, hS.1 h4⟩
    · rintro ⟨⟨h1, h2, h3⟩, h4⟩
      exact ⟨h1, h2, h3, hS.2 h4⟩
  rw [hXS]
  exact hF.preimage_isClosed_of_isClosed hC isClosed_singleton

private theorem isCompact_XS : IsCompact XS := by
  have hK : IsCompact ((univ : Set Bool) ×ˢ (univ : Set Circle) ×ˢ Icc (0 : ℝ) 1 ×ˢ
      Icc (-1 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) :=
    isCompact_univ.prod (isCompact_univ.prod (isCompact_Icc.prod
      (isCompact_Icc.prod isCompact_Icc)))
  refine hK.of_isClosed_subset isClosed_XS ?_
  rintro p ⟨h1, h2, -, -⟩
  exact ⟨mem_univ _, mem_univ _, ⟨h1.1, h1.le_one⟩, abs_le.1 h1.abs_b_le, h2⟩

/-- The total space. -/
private abbrev X : Type := XS

/-- The base space. -/
private abbrev Y : Type := Circle × Icc (0 : ℝ) 1

private def f (p : X) : Y := (p.val.2.1, ⟨p.val.2.2.2.2, p.property.2.1⟩)

private theorem continuous_f : Continuous f := by
  unfold f
  fun_prop

/-- The point over `(z, u)` at the vertex of the sheet `σ`. -/
private def vertex (σ : Bool) (z : Circle) (u : Icc (0 : ℝ) 1) : X :=
  ⟨(σ, z, 0, 0, u.val), V_zero, u.property, Or.inr rfl, fun h ↦ (h rfl).elim⟩

private theorem surjective_f : Surjective f := fun y ↦ ⟨vertex false y.1 y.2, rfl⟩

/-- The argument of the circle, cut at the antipode of `w`. -/
private noncomputable def lift (w z : Circle) : ℝ :=
  (Complex.arg (z * w⁻¹ : Circle) + Complex.arg (w : ℂ)) / (2 * Real.pi)

private theorem exp_lift (w z : Circle) : Circle.exp (2 * Real.pi * lift w z) = z := by
  have h : 2 * Real.pi * lift w z
      = Complex.arg (z * w⁻¹ : Circle) + Complex.arg (w : ℂ) := by
    rw [lift]
    field_simp
  rw [h, Circle.exp_add, Circle.exp_arg, Circle.exp_arg, inv_mul_cancel_right]

private theorem continuousAt_lift {w z : Circle} (h : z ≠ -w) : ContinuousAt (lift w) z := by
  have hm : ((z * w⁻¹ : Circle) : ℂ) ∈ Complex.slitPlane := by
    refine Complex.mem_slitPlane_iff_arg.2 ⟨fun hc ↦ h ?_, Circle.coe_ne_zero _⟩
    have h1 : z * w⁻¹ = -1 := by
      have h2 := Circle.exp_arg (z * w⁻¹)
      rw [hc] at h2
      rw [← h2]
      refine Circle.ext ?_
      rw [Circle.coe_exp, Complex.exp_pi_mul_I]
      simp
    have h3 := congrArg (· * w) h1
    simpa using h3
  have h1 : ContinuousAt (fun v : Circle ↦ ((v * w⁻¹ : Circle) : ℂ)) z :=
    (continuous_subtypeVal.comp (continuous_id.mul continuous_const)).continuousAt
  have h2 := ContinuousAt.comp (f := fun v : Circle ↦ ((v * w⁻¹ : Circle) : ℂ))
    (Complex.continuousAt_arg hm) h1
  exact (h2.add continuousAt_const).div_const _

/-- The part of the standard fibre bundle over the arc avoiding `-w`. -/
private abbrev W (w : Circle) : Type := {q : Q // q.1 ≠ -w ∧ Good 1 q.2.1 q.2.2.1 q.2.2.2}

private abbrev arc (w : Circle) : Set Y := {y | y.1 ≠ -w}

/-- The angle by which the sheet `σ` is turned over the point of `q`. -/
private noncomputable def ang (w : Circle) (σ : Bool) (z : Circle) : ℝ :=
  bif σ then lift w z else 0

private theorem exp_ang (w : Circle) (σ : Bool) (z : Circle) :
    Circle.exp (2 * Real.pi * ang w σ z) = bif σ then z else 1 := by
  cases σ
  · simp [ang]
  · exact exp_lift w z

private theorem continuous_ang {α : Type*} [TopologicalSpace α] (w : Circle) (σ : Bool)
    {z : α → Circle} (hz : Continuous z) (h : ∀ x, z x ≠ -w) :
    Continuous fun x ↦ ang w σ (z x) := by
  cases σ
  · exact continuous_const
  · exact continuous_iff_continuousAt.2 fun x ↦
      (continuousAt_lift (h x)).comp hz.continuousAt

private noncomputable def toW (w : Circle) (p : f ⁻¹' arc w) : Bool × W w :=
  let q := p.val.val
  let m := Phi (ang w q.1 q.2.1) q.2.2.1 q.2.2.2.1
  (q.1, ⟨(q.2.1, m.1, m.2, q.2.2.2.2), p.property, by
    obtain ⟨hV, hu, h0, hs⟩ := p.val.property
    refine ⟨V_Phi _ hV, hu, h0.imp_right fun ha ↦ ?_, ?_⟩
    · change (Phi _ _ _).1 = 0
      rw [ha, Phi_of_eq_zero]
    · have := S_Phi (ang w p.val.val.1 p.val.val.2.1) hV hs
      rwa [exp_ang, mul_inv_cancel] at this⟩)

private noncomputable def ofW (w : Circle) (q : Bool × W w) : f ⁻¹' arc w :=
  let m := Phi (-ang w q.1 q.2.val.1) q.2.val.2.1 q.2.val.2.2.1
  ⟨⟨(q.1, q.2.val.1, m.1, m.2, q.2.val.2.2.2), by
    obtain ⟨hV, hu, h0, hs⟩ := q.2.property.2
    refine ⟨V_Phi _ hV, hu, h0.imp_right fun ha ↦ ?_, ?_⟩
    · change (Phi _ _ _).1 = 0
      rw [ha, Phi_of_eq_zero]
    · have := S_Phi (-ang w q.1 q.2.val.1) hV hs
      rwa [mul_neg, Circle.exp_neg, inv_inv, one_mul, exp_ang] at this⟩, q.2.property.1⟩

private theorem continuous_toW (w : Circle) : Continuous (toW w) := by
  have hc : Continuous fun p : f ⁻¹' arc w ↦ p.val.val :=
    continuous_subtypeVal.comp continuous_subtypeVal
  have hz : Continuous fun p : f ⁻¹' arc w ↦ p.val.val.2.1 := by fun_prop
  have ha : Continuous fun p : f ⁻¹' arc w ↦ p.val.val.2.2.1 := by fun_prop
  have hb : Continuous fun p : f ⁻¹' arc w ↦ p.val.val.2.2.2.1 := by fun_prop
  have hu : Continuous fun p : f ⁻¹' arc w ↦ p.val.val.2.2.2.2 := by fun_prop
  have hθ : Continuous fun p : f ⁻¹' arc w ↦ ang w p.val.val.1 p.val.val.2.1 := by
    have h1 : Continuous fun p : f ⁻¹' arc w ↦ lift w p.val.val.2.1 :=
      continuous_iff_continuousAt.2 fun p ↦
        ContinuousAt.comp (f := fun p : f ⁻¹' arc w ↦ p.val.val.2.1)
          (continuousAt_lift p.property) hz.continuousAt
    have h2 : Continuous fun q : Bool × ℝ ↦ bif q.1 then q.2 else 0 := by
      refine continuous_prod_of_discrete_left.2 fun σ ↦ ?_
      cases σ
      · exact continuous_const
      · exact continuous_id
    exact h2.comp ((continuous_fst.comp hc).prodMk h1)
  have hm := continuous_Phi hθ ha hb fun p ↦ p.val.property.1
  refine (continuous_fst.comp hc).prodMk (Continuous.subtype_mk ?_ _)
  exact hz.prodMk (hm.fst.prodMk (hm.snd.prodMk hu))

private theorem continuous_ofW (w : Circle) : Continuous (ofW w) := by
  refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
  refine continuous_prod_of_discrete_left.2 fun σ ↦ ?_
  have hc : Continuous fun q : W w ↦ q.val := continuous_subtypeVal
  have hz : Continuous fun q : W w ↦ q.val.1 := by fun_prop
  have ha : Continuous fun q : W w ↦ q.val.2.1 := by fun_prop
  have hb : Continuous fun q : W w ↦ q.val.2.2.1 := by fun_prop
  have hu : Continuous fun q : W w ↦ q.val.2.2.2 := by fun_prop
  have hθ := (continuous_ang w σ hz fun q ↦ q.property.1).neg
  have hm := continuous_Phi hθ ha hb fun q ↦ q.property.2.1
  exact continuous_const.prodMk (hz.prodMk (hm.fst.prodMk (hm.snd.prodMk hu)))

private noncomputable def chart (w : Circle) : f ⁻¹' arc w ≃ₜ Bool × W w where
  toFun := toW w
  invFun := ofW w
  left_inv p := by
    have hV : V p.val.val.2.2.1 p.val.val.2.2.2.1 := p.val.property.1
    have h : Phi (-ang w p.val.val.1 p.val.val.2.1)
        (Phi (ang w p.val.val.1 p.val.val.2.1) p.val.val.2.2.1 p.val.val.2.2.2.1).1
        (Phi (ang w p.val.val.1 p.val.val.2.1) p.val.val.2.2.1 p.val.val.2.2.2.1).2
        = (p.val.val.2.2.1, p.val.val.2.2.2.1) := by
      rw [Phi_Phi _ _ hV, add_neg_cancel, Phi_zero hV]
    refine Subtype.ext (Subtype.ext ?_)
    exact congrArg (fun m : ℝ × ℝ ↦ (p.val.val.1, p.val.val.2.1, m.1, m.2, p.val.val.2.2.2.2)) h
  right_inv q := by
    have hV : V q.2.val.2.1 q.2.val.2.2.1 := q.2.property.2.1
    have h : Phi (ang w q.1 q.2.val.1)
        (Phi (-ang w q.1 q.2.val.1) q.2.val.2.1 q.2.val.2.2.1).1
        (Phi (-ang w q.1 q.2.val.1) q.2.val.2.1 q.2.val.2.2.1).2
        = (q.2.val.2.1, q.2.val.2.2.1) := by
      rw [Phi_Phi _ _ hV, neg_add_cancel, Phi_zero hV]
    refine Prod.ext rfl (Subtype.ext ?_)
    exact congrArg (fun m : ℝ × ℝ ↦ (q.snd.val.1, m.1, m.2, q.snd.val.2.2.2)) h
  continuous_toFun := continuous_toW w
  continuous_invFun := continuous_ofW w

/-- Collapsing the star. -/
private def collapse (w : Circle) (q : W w) : arc w :=
  ⟨(q.val.1, ⟨q.val.2.2.2, q.property.2.2.1⟩), q.property.1⟩

private theorem monotone_collapse (w : Circle) : IsMonotoneMap (collapse w) := by
  have hsurj : Surjective (collapse w) := fun y ↦
    ⟨⟨(y.val.1, 0, 0, y.val.2.val), y.property, V_zero, y.val.2.property, Or.inr rfl,
      fun h ↦ (h rfl).elim⟩, rfl⟩
  refine ⟨?_, hsurj, fun y ↦ ?_⟩
  · unfold collapse
    fun_prop
  have hfib : ∀ q : W w, q ∈ collapse w ⁻¹' {y} → q.val.1 = y.val.1 ∧ q.val.2.2.2 = y.val.2.val :=
    fun q hq ↦ ⟨congrArg (fun v : arc w ↦ v.val.1) hq, congrArg (fun v : arc w ↦ v.val.2.val) hq⟩
  have hmem : ∀ q : W w, q.val.1 = y.val.1 → q.val.2.2.2 = y.val.2.val → q ∈ collapse w ⁻¹' {y} :=
    fun q h1 h2 ↦ Subtype.ext (Prod.ext h1 (Subtype.ext h2))
  obtain ⟨c, hc⟩ := hsurj y
  refine ⟨⟨c, hc⟩, ?_⟩
  rcases eq_or_ne y.val.2.val 0 with hu | hu
  swap
  · refine Set.Subsingleton.isPreconnected fun q hq q' hq' ↦ Subtype.ext ?_
    have key : ∀ r : W w, r ∈ collapse w ⁻¹' {y} → r.val = (y.val.1, 0, 0, y.val.2.val) := by
      intro r hr
      obtain ⟨h1, h2⟩ := hfib r hr
      have ha : r.val.2.1 = 0 := r.property.2.2.2.1.resolve_left (h2 ▸ hu)
      exact Prod.ext h1 (Prod.ext ha (Prod.ext (r.property.2.1.b_eq ha) h2))
    rw [key q hq, key q' hq']
  have harm : ∀ (n : ℤ) (r : Icc (0 : ℝ) 1),
      y.val.1 ≠ -w ∧ Good 1 (pt n r.val).1 (pt n r.val).2 0 := by
    intro n r
    refine ⟨y.property, V_pt _ r.property, by simp, Or.inl rfl, fun h0 ↦ ?_⟩
    have hr : 0 < r.val := by
      refine lt_of_le_of_ne r.property.1 fun h ↦ h0 ?_
      rw [← h, pt_zero]
    rw [(tau_rad_pt _ hr).1, mul_comm, Circle.exp_int_mul_two_pi]
  let arm : ℤ → Icc (0 : ℝ) 1 → W w := fun n r ↦
    ⟨(y.val.1, (pt n r.val).1, (pt n r.val).2, 0), harm n r⟩
  have harmc : ∀ n, Continuous (arm n) := by
    intro n
    refine Continuous.subtype_mk ?_ _
    have h1 : Continuous fun r : Icc (0 : ℝ) 1 ↦ pt n r.val := by
      unfold pt
      fun_prop
    exact continuous_const.prodMk (h1.fst.prodMk (h1.snd.prodMk continuous_const))
  have hF : collapse w ⁻¹' {y} = ⋃ n, range (arm n) := by
    apply Set.Subset.antisymm
    · intro q hq
      obtain ⟨h1, h2⟩ := hfib q hq
      rw [hu] at h2
      have hV : V q.val.2.1 q.val.2.2.1 := q.property.2.1
      have hn : ∃ n : ℤ, pt n (rad q.val.2.1 q.val.2.2.1) = (q.val.2.1, q.val.2.2.1) := by
        rcases eq_or_ne q.val.2.1 0 with ha | ha
        · exact ⟨0, by rw [ha, rad_zero, pt_zero, hV.b_eq ha]⟩
        · obtain ⟨n, hn⟩ := Circle.exp_eq_one.1 (q.property.2.2.2.2 ha)
          have h3 : tau q.val.2.1 q.val.2.2.1 = n :=
            mul_left_cancel₀ Real.two_pi_pos.ne' (hn.trans (mul_comm _ _))
          exact ⟨n, by rw [← h3, hV.pt_tau_rad]⟩
      obtain ⟨n, hn⟩ := hn
      refine mem_iUnion.2 ⟨n, ⟨_, hV.rad_mem⟩, Subtype.ext ?_⟩
      change (y.val.1, (pt n (rad q.val.2.1 q.val.2.2.1)).1,
        (pt n (rad q.val.2.1 q.val.2.2.1)).2, (0 : ℝ)) = q.val
      rw [hn]
      exact Prod.ext h1.symm (Prod.ext rfl (Prod.ext rfl h2.symm))
    · refine iUnion_subset fun n ↦ ?_
      rintro _ ⟨r, rfl⟩
      exact hmem _ rfl hu.symm
  rw [hF]
  have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := by simp
  have hv : ∀ n, arm n ⟨0, h0⟩ = arm 0 ⟨0, h0⟩ := by
    intro n
    refine Subtype.ext ?_
    simp only [arm, pt_zero]
  refine isPreconnected_iUnion ⟨arm 0 ⟨0, h0⟩, mem_iInter.2 fun n ↦ ⟨_, hv n⟩⟩ fun n ↦ ?_
  have : PreconnectedSpace (Icc (0 : ℝ) 1) := Subtype.preconnectedSpace isPreconnected_Icc
  exact isPreconnected_range (harmc n)

private theorem local_factor (w : Circle) :
    ∃ (Z : Type) (_ : TopologicalSpace Z) (h : ↥(f ⁻¹' arc w) → Z) (g : Z → ↥(arc w)),
      MetrizableSpace Z ∧ Continuous h ∧ IsOpenMap h ∧ Surjective h ∧
      IsMonotoneMap g ∧ ∀ x : ↥(f ⁻¹' arc w), g (h x) = ⟨f x.val, x.property⟩ := by
  refine ⟨W w, inferInstance, fun p ↦ (chart w p).2, collapse w, inferInstance,
    continuous_snd.comp (chart w).continuous, isOpenMap_snd.comp (chart w).isOpenMap,
    Prod.snd_surjective.comp (chart w).surjective, monotone_collapse w, fun p ↦ rfl⟩

/-- The loop in the constant sheet. -/
private noncomputable def loop (t : ℝ) : X :=
  ⟨(false, Circle.exp (2 * Real.pi * t), 1 / 2, 0, 0), ⟨by norm_num, by norm_num⟩,
    by simp, Or.inl rfl, fun _ ↦ by simp [tau]⟩

private theorem continuous_loop : Continuous loop := by
  refine Continuous.subtype_mk ?_ _
  have : Continuous fun t : ℝ ↦ Circle.exp (2 * Real.pi * t) :=
    Circle.exp.continuous.comp (continuous_const.mul continuous_id)
  exact continuous_const.prodMk (this.prodMk continuous_const)

/-- The point of the twisted sheet with loop parameter and star coordinates given by `v`. -/
private noncomputable def mk (v : ℝ × ℝ × ℝ) : P :=
  (true, Circle.exp (2 * Real.pi * v.1), v.2.1, v.2.2, 0)

/-- The arm index relative to the position on the loop. -/
private noncomputable def κ (v : ℝ × ℝ × ℝ) : ℝ := tau v.2.1 v.2.2 - v.1

section Factorisation

variable {Z : Type} [TopologicalSpace Z] {h : X → Z} {g : Z → Y}

/-- The points of the twisted sheet which `h` identifies with points of the loop. -/
private def G (h : X → Z) : Set (ℝ × ℝ × ℝ) :=
  {v | v.1 ∈ Icc (0 : ℝ) 1 ∧ ∃ q : X, q.val = mk v ∧ h q = h (loop v.1)}

/-- The relative arm indices which occur at time `t`. -/
private def N (h : X → Z) (t : ℝ) : Set ℤ := {k | ∃ v ∈ G h, v.1 = t ∧ κ v = k}

/-- Equivalent points are not at the vertex. -/
private theorem away (hh : Continuous h) (hho : IsOpenMap h) (hfg : f = g ∘ h) :
    ∀ v ∈ G h, v.2.1 ≠ 0 := by
  rintro v ⟨-, q, hq, hqx⟩ h0
  let U : Set Y := {y | 0 < y.2.val}
  have hsat : closure (f ⁻¹' U) = h ⁻¹' closure (g ⁻¹' U) := by
    rw [hho.preimage_closure_eq_closure_preimage hh, hfg, preimage_comp]
  have hVq : V q.val.2.2.1 q.val.2.2.2.1 := q.property.1
  have ha : q.val.2.2.1 = 0 := by rw [hq]; exact h0
  have hb : q.val.2.2.2.1 = 0 := hVq.b_eq ha
  have hq' : q = vertex true (Circle.exp (2 * Real.pi * v.1)) ⟨0, by simp⟩ := by
    refine Subtype.ext ?_
    change q.val = (true, _, 0, 0, 0)
    refine Prod.ext (by rw [hq]; rfl) (Prod.ext (by rw [hq]; rfl) (Prod.ext ha
      (Prod.ext hb (by rw [hq]; rfl))))
  have hqU : q ∈ closure (f ⁻¹' U) := by
    let c : Icc (0 : ℝ) 1 → X := vertex true (Circle.exp (2 * Real.pi * v.1))
    have hc : Continuous c := by
      refine Continuous.subtype_mk ?_ _
      exact continuous_const.prodMk (continuous_const.prodMk
        (continuous_const.prodMk (continuous_const.prodMk continuous_subtypeVal)))
    have h1 : (⟨0, by simp⟩ : Icc (0 : ℝ) 1) ∈ closure {u : Icc (0 : ℝ) 1 | 0 < u.val} := by
      rw [closure_subtype]
      have h2 : (Subtype.val '' {u : Icc (0 : ℝ) 1 | 0 < u.val}) = Ioc (0 : ℝ) 1 := by
        ext r
        constructor
        · rintro ⟨u, hu, rfl⟩
          exact ⟨hu, u.property.2⟩
        · intro hr
          exact ⟨⟨r, hr.1.le, hr.2⟩, hr.1, rfl⟩
      rw [h2, closure_Ioc zero_ne_one]
      simp
    rw [hq']
    have h3 := image_closure_subset_closure_image hc (mem_image_of_mem c h1)
    refine closure_mono ?_ h3
    rintro _ ⟨u, hu, rfl⟩
    exact hu
  have hxU : loop v.1 ∈ closure (f ⁻¹' U) := by
    rw [hsat] at hqU ⊢
    rwa [mem_preimage, ← hqx]
  have hcl : closure (f ⁻¹' U) ⊆ {p : X | p.val.2.2.1 = 0} := by
    refine closure_minimal (fun p hp ↦ ?_)
      (isClosed_eq (by fun_prop) continuous_const)
    exact p.property.2.2.1.resolve_left (ne_of_gt hp)
  have h4 : (1 / 2 : ℝ) = 0 := hcl hxU
  norm_num at h4

private theorem twisted (hh : Continuous h) (hho : IsOpenMap h) (hfg : f = g ∘ h) :
    ∀ v ∈ G h, V v.2.1 v.2.2 ∧
      Circle.exp (2 * Real.pi * tau v.2.1 v.2.2) = Circle.exp (2 * Real.pi * v.1) := by
  intro v hv
  have ha := away hh hho hfg v hv
  obtain ⟨-, q, hq, -⟩ := hv
  have h1 : mk v ∈ XS := hq ▸ q.property
  exact ⟨h1.1, h1.2.2.2 ha⟩

private theorem isCompact_G [T2Space Z] (hh : Continuous h) : IsCompact (G h) := by
  have : CompactSpace X := isCompact_iff_compactSpace.1 isCompact_XS
  let T : Set (ℝ × X) := {r | r.1 ∈ Icc (0 : ℝ) 1 ∧ r.2.val.1 = true ∧
    r.2.val.2.1 = Circle.exp (2 * Real.pi * r.1) ∧ r.2.val.2.2.2.2 = 0 ∧ h r.2 = h (loop r.1)}
  have hqc : Continuous fun r : ℝ × X ↦ r.2.val := continuous_subtypeVal.comp continuous_snd
  have hT : IsCompact T := by
    refine (isCompact_Icc.prod (isCompact_univ (X := X))).of_isClosed_subset ?_
      fun r hr ↦ ⟨hr.1, mem_univ _⟩
    refine IsClosed.inter (isClosed_Icc.preimage continuous_fst) (IsClosed.inter
      (isClosed_eq (continuous_fst.comp hqc) continuous_const) (IsClosed.inter
      (isClosed_eq (continuous_fst.comp (continuous_snd.comp hqc))
        (Circle.exp.continuous.comp (continuous_const.mul continuous_fst)))
      (IsClosed.inter (isClosed_eq (by fun_prop) continuous_const)
        (isClosed_eq (hh.comp continuous_snd) (hh.comp (continuous_loop.comp continuous_fst))))))
  have hGT : G h = (fun r : ℝ × X ↦ (r.1, r.2.val.2.2.1, r.2.val.2.2.2.1)) '' T := by
    apply Set.Subset.antisymm
    · rintro v ⟨ht, q, hq, hqx⟩
      refine ⟨(v.1, q), ⟨ht, by rw [hq]; rfl, by rw [hq]; rfl, by rw [hq]; rfl, hqx⟩, ?_⟩
      simp only [hq, mk]
    · rintro _ ⟨r, ⟨ht, h1, h2, h3, h4⟩, rfl⟩
      refine ⟨ht, r.2, ?_, h4⟩
      exact Prod.ext h1 (Prod.ext h2 (Prod.ext rfl (Prod.ext rfl h3)))
  rw [hGT]
  refine hT.image (continuous_fst.prodMk ?_)
  exact (continuous_fst.comp (continuous_snd.comp (continuous_snd.comp hqc))).prodMk
    (continuous_fst.comp (continuous_snd.comp (continuous_snd.comp (continuous_snd.comp hqc))))

private theorem exists_index (hh : Continuous h) (hho : IsOpenMap h) (hfg : f = g ∘ h) :
    ∀ v ∈ G h, ∃ k : ℤ, κ v = k := by
  intro v hv
  obtain ⟨k, hk⟩ := Circle.exp_eq_exp.1 (twisted hh hho hfg v hv).2
  refine ⟨k, mul_left_cancel₀ Real.two_pi_pos.ne' ?_⟩
  simp only [κ]
  linear_combination hk

private theorem continuousOn_κ (hh : Continuous h) (hho : IsOpenMap h) (hfg : f = g ∘ h) :
    ContinuousOn κ (G h) := by
  intro v hv
  obtain ⟨-, hd⟩ := (twisted hh hho hfg v hv).1.pos (away hh hho hfg v hv)
  have h1 : Continuous fun v : ℝ × ℝ × ℝ ↦ v.2.1 := continuous_fst.comp continuous_snd
  have h2 : Continuous fun v : ℝ × ℝ × ℝ ↦ v.2.2 := continuous_snd.comp continuous_snd
  exact ((continuousAt_tau h1.continuousAt h2.continuousAt hd.ne').sub
    continuous_fst.continuousAt).continuousWithinAt

/-- Every point of the loop has an equivalent point in the twisted sheet. -/
private theorem nonempty_N [T2Space Z] (hh : Continuous h) (hho : IsOpenMap h)
    (hg : IsMonotoneMap g) (hfg : f = g ∘ h) : ∀ t ∈ Icc (0 : ℝ) 1, (N h t).Nonempty := by
  have : CompactSpace X := isCompact_iff_compactSpace.1 isCompact_XS
  have hgh : ∀ p, g (h p) = f p := fun p ↦ (congrFun hfg p).symm
  intro t ht
  let y : Y := f (loop t)
  let B : Set Z := g ⁻¹' {y}
  have hBc : PreconnectedSpace B := Subtype.preconnectedSpace (hg.2.2 y).isPreconnected
  let res := B.restrictPreimage h
  have hres : IsOpenMap res := hho.restrictPreimage B
  have hcpt : CompactSpace (h ⁻¹' B) :=
    isCompact_iff_compactSpace.1
      ((isClosed_singleton.preimage hg.1).preimage hh).isCompact
  let C : Set (h ⁻¹' B) := {q | q.val.val.1 = true}
  have hC : IsClopen C := by
    have : Continuous fun q : h ⁻¹' B ↦ q.val.val.1 := by fun_prop
    exact (isClopen_discrete {true}).preimage this
  have himg : IsClopen (res '' C) :=
    ⟨(hC.1.isCompact.image hh.restrictPreimage).isClosed, hres _ hC.2⟩
  have hvert : g (h (vertex true y.1 y.2)) = y := hgh _
  have huniv := himg.eq_univ ⟨_, ⟨⟨_, hvert⟩, rfl, rfl⟩⟩
  have hxB : h (loop t) ∈ B := hgh _
  obtain ⟨⟨q, hqB⟩, hqC, hqx⟩ : (⟨h (loop t), hxB⟩ : B) ∈ res '' C := huniv ▸ mem_univ _
  have hqx' : h q = h (loop t) := congrArg Subtype.val hqx
  have hfq : f q = f (loop t) := by rw [← hgh, hqx', hgh]
  have hz : q.val.2.1 = Circle.exp (2 * Real.pi * t) := congrArg Prod.fst hfq
  have hu : q.val.2.2.2.2 = 0 := congrArg (fun y : Y ↦ y.2.val) hfq
  have hv : (t, q.val.2.2.1, q.val.2.2.2.1) ∈ G h :=
    ⟨ht, q, Prod.ext hqC (Prod.ext hz (Prod.ext rfl (Prod.ext rfl hu))), hqx'⟩
  obtain ⟨k, hk⟩ := exists_index hh hho hfg _ hv
  exact ⟨k, _, hv, rfl, hk⟩

/-- The sets where a given index occurs are closed. -/
private theorem isClosed_N [T2Space Z] (hh : Continuous h) (hho : IsOpenMap h)
    (hfg : f = g ∘ h) : ∀ k : ℤ, IsClosed {t | k ∈ N h t} := by
  intro k
  have h1 : {t | k ∈ N h t} = Prod.fst '' (G h ∩ κ ⁻¹' {(k : ℝ)}) := by
    ext t
    constructor
    · rintro ⟨v, hv, rfl, hk⟩
      exact ⟨v, ⟨hv, hk⟩, rfl⟩
    · rintro ⟨v, ⟨hv, hk⟩, rfl⟩
      exact ⟨v, hv, rfl, hk⟩
  have h2 : IsClosed (G h ∩ κ ⁻¹' {(k : ℝ)}) :=
    (continuousOn_κ hh hho hfg).preimage_isClosed_of_isClosed
      (isCompact_G hh).isClosed isClosed_singleton
  rw [h1]
  exact (((isCompact_G hh).of_isClosed_subset h2 inter_subset_left).image continuous_fst).isClosed

/-- The sets where a given index occurs are open in the interval, because `h` is open. -/
private theorem eventually_N (hh : Continuous h) (hho : IsOpenMap h) (hfg : f = g ∘ h) :
    ∀ k : ℤ, ∀ t₀ ∈ Icc (0 : ℝ) 1, k ∈ N h t₀ → ∀ᶠ t in 𝓝[Icc (0 : ℝ) 1] t₀, k ∈ N h t := by
  have hgh : ∀ p, g (h p) = f p := fun p ↦ (congrFun hfg p).symm
  rintro k t₀ ht₀ ⟨v, hv, rfl, hk⟩
  let base : Set Y := {y | y.2.val = 0}
  let B : Set Z := g ⁻¹' base
  let res := B.restrictPreimage h
  have hres : IsOpenMap res := hho.restrictPreimage B
  let τ : h ⁻¹' B → ℝ := fun q ↦ tau q.val.val.2.2.1 q.val.val.2.2.2.1
  let A : Set (h ⁻¹' B) := {q | q.val.val.1 = true ∧ q.val.val.2.2.1 ≠ 0}
  have hA : IsOpen A := by
    have h1 : Continuous fun q : h ⁻¹' B ↦ q.val.val.1 := by fun_prop
    have h2 : Continuous fun q : h ⁻¹' B ↦ q.val.val.2.2.1 := by fun_prop
    exact ((isOpen_discrete {true}).preimage h1).inter (isOpen_ne.preimage h2)
  have hτ : ContinuousOn τ A := by
    intro q hq
    have hVq : V q.val.val.2.2.1 q.val.val.2.2.2.1 := q.val.property.1
    obtain ⟨-, hd⟩ := hVq.pos hq.2
    have h1 : Continuous fun q : h ⁻¹' B ↦ q.val.val.2.2.1 := by fun_prop
    have h2 : Continuous fun q : h ⁻¹' B ↦ q.val.val.2.2.2.1 := by fun_prop
    exact (continuousAt_tau h1.continuousAt h2.continuousAt hd.ne').continuousWithinAt
  let O := A ∩ τ ⁻¹' Metric.ball (v.1 + k) (1 / 4)
  have hO : IsOpen (res '' O) := hres _ (hτ.isOpen_inter_preimage hA Metric.isOpen_ball)
  have hxB : ∀ t, h (loop t) ∈ B := fun t ↦ by
    change (g (h (loop t))).2.val = 0
    rw [hgh]
    rfl
  let γ : ℝ → B := fun t ↦ ⟨h (loop t), hxB t⟩
  have hγ : Continuous γ := (hh.comp continuous_loop).subtype_mk _
  have h0 : γ v.1 ∈ res '' O := by
    have hv' := hv
    obtain ⟨-, q, hq, hqx⟩ := hv'
    have hqB : h q ∈ B := by rw [hqx]; exact hxB _
    refine ⟨⟨q, hqB⟩, ⟨⟨?_, ?_⟩, ?_⟩, Subtype.ext hqx⟩
    · change q.val.1 = true
      rw [hq]
      rfl
    · change q.val.2.2.1 ≠ 0
      rw [hq]
      exact away hh hho hfg v hv
    · have h1 : τ ⟨q, hqB⟩ = v.1 + k := by
        simp only [τ, hq, mk, ← hk, κ]
        ring
      rw [mem_preimage, h1]
      exact Metric.mem_ball_self (by norm_num)
  have h1 : ∀ᶠ t in 𝓝 v.1, γ t ∈ res '' O := hγ.continuousAt (hO.mem_nhds h0)
  have h2 : ∀ᶠ t in 𝓝 v.1, t ∈ Metric.ball v.1 (1 / 4) :=
    Metric.ball_mem_nhds _ (by norm_num)
  filter_upwards [nhdsWithin_le_nhds h1, nhdsWithin_le_nhds h2, self_mem_nhdsWithin]
    with t ht htb htI
  obtain ⟨⟨q, hqB⟩, ⟨⟨hq1, hqa⟩, hqτ⟩, hqx⟩ := ht
  have hqx' : h q = h (loop t) := congrArg Subtype.val hqx
  have hfq : f q = f (loop t) := by rw [← hgh, hqx', hgh]
  have hz : q.val.2.1 = Circle.exp (2 * Real.pi * t) := congrArg Prod.fst hfq
  have hu : q.val.2.2.2.2 = 0 := congrArg (fun y : Y ↦ y.2.val) hfq
  have hw : (t, q.val.2.2.1, q.val.2.2.2.1) ∈ G h :=
    ⟨htI, q, Prod.ext hq1 (Prod.ext hz (Prod.ext rfl (Prod.ext rfl hu))), hqx'⟩
  refine ⟨_, hw, rfl, ?_⟩
  obtain ⟨j, hj⟩ := exists_index hh hho hfg _ hw
  have hτq : tau q.val.2.2.1 q.val.2.2.2.1 = t + j := by
    rw [← hj]
    simp only [κ]
    ring
  have h3 : |t + j - (v.1 + k)| < 1 / 4 := by
    rw [← hτq, ← Real.dist_eq]
    exact hqτ
  have h4 : |t - v.1| < 1 / 4 := by
    rw [← Real.dist_eq]
    exact htb
  have h5 : |((j - k : ℤ) : ℝ)| < 1 := by
    rw [abs_lt] at h3 h4 ⊢
    push_cast
    constructor <;> linarith [h3.1, h3.2, h4.1, h4.2]
  have h6 : j - k = 0 := Int.abs_lt_one_iff.1 (by exact_mod_cast h5)
  rw [hj, sub_eq_zero.1 h6]

end Factorisation

private theorem not_mo : ¬ IsMoMap f := by
  rintro ⟨Z, _, h, g, _, _, hh, hho, hhs, hg, hfg⟩
  have hκ := continuousOn_κ hh hho hfg
  have hGc := isCompact_G hh
  -- Hence the set of indices is the same at both ends of the loop.
  have hconst : ∀ k : ℤ, k ∈ N h 0 ↔ k ∈ N h 1 := by
    intro k
    have : PreconnectedSpace (Icc (0 : ℝ) 1) := Subtype.preconnectedSpace isPreconnected_Icc
    let E : Set (Icc (0 : ℝ) 1) := {t | k ∈ N h t.val}
    have hE : IsClopen E := by
      refine ⟨(isClosed_N hh hho hfg k).preimage continuous_subtypeVal,
        isOpen_iff_mem_nhds.2 fun t ht ↦ ?_⟩
      have h1 := eventually_N hh hho hfg k t.val t.property ht
      rw [← map_nhds_subtypeVal] at h1
      exact h1
    have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := by simp
    have h1 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := by simp
    constructor
    · intro hk
      have : E = univ := hE.eq_univ ⟨⟨0, h0⟩, hk⟩
      exact (this ▸ mem_univ (⟨1, h1⟩ : Icc (0 : ℝ) 1) : (⟨1, h1⟩ : Icc (0 : ℝ) 1) ∈ E)
    · intro hk
      have : E = univ := hE.eq_univ ⟨⟨1, h1⟩, hk⟩
      exact (this ▸ mem_univ (⟨0, h0⟩ : Icc (0 : ℝ) 1) : (⟨0, h0⟩ : Icc (0 : ℝ) 1) ∈ E)
  -- The seam shifts the indices.
  have hx01 : loop 1 = loop 0 := by
    refine Subtype.ext ?_
    simp only [loop, mul_one, mul_zero, Circle.exp_two_pi, Circle.exp_zero]
  have hseam : ∀ k : ℤ, k ∈ N h 0 → k - 1 ∈ N h 1 := by
    rintro k ⟨v, hv, h0, hk⟩
    have hv' := hv
    obtain ⟨-, q, hq, hqx⟩ := hv'
    refine ⟨(1, v.2.1, v.2.2), ⟨by simp, q, ?_, ?_⟩, rfl, ?_⟩
    · rw [hq]
      simp only [mk, h0, mul_one, mul_zero, Circle.exp_two_pi, Circle.exp_zero]
    · change h q = h (loop 1)
      rw [hqx, h0, hx01]
    · simp only [κ, h0, sub_zero] at hk ⊢
      rw [hk]
      push_cast
      ring
  have hfin : (N h 0).Finite := by
    have h1 : (κ '' G h).Finite → (N h 0).Finite := by
      intro hf
      refine (hf.preimage Int.cast_injective.injOn).subset ?_
      rintro k ⟨v, hv, -, hk⟩
      exact ⟨v, hv, hk⟩
    refine h1 ?_
    have h2 : IsCompact (κ '' G h) := hGc.image_of_continuousOn hκ
    obtain ⟨M, hM⟩ := h2.isBounded.subset_closedBall 0
    refine ((Set.finite_Icc (⌈-M⌉) (⌊M⌋)).image ((↑) : ℤ → ℝ)).subset ?_
    rintro _ ⟨v, hv, rfl⟩
    obtain ⟨k, hk⟩ := exists_index hh hho hfg v hv
    have h3 := hM ⟨v, hv, rfl⟩
    rw [Metric.mem_closedBall, dist_zero_right, Real.norm_eq_abs, abs_le, hk] at h3
    exact ⟨k, ⟨Int.ceil_le.2 h3.1, Int.le_floor.2 h3.2⟩, hk.symm⟩
  obtain ⟨k, hk, hmin⟩ := Set.exists_min_image (N h 0) id hfin
    (nonempty_N hh hho hg hfg 0 (by simp))
  have := hmin (k - 1) ((hconst _).2 (hseam k hk))
  simp only [id_eq] at this
  omega

public section

/-- A mapping which is locally an MO-mapping need not be an MO-mapping. -/
theorem disproved : ¬ LelekLocalMoMappingIsMoMapping := by
  intro H
  have : CompactSpace X := isCompact_iff_compactSpace.1 isCompact_XS
  have hcover : arc 1 ∪ arc (-1) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y.1 = -1
    · refine Or.inr ?_
      change y.1 ≠ - -1
      rw [hy, neg_neg]
      intro hc
      have h1 := congrArg (fun z : Circle ↦ (z : ℂ)) hc
      norm_num at h1
    · exact Or.inl hy
  have hopen : ∀ w : Circle, IsOpen (arc w) := fun w ↦ isOpen_ne.preimage continuous_fst
  exact not_mo (H X Y f (arc 1) (arc (-1)) inferInstance inferInstance inferInstance
    inferInstance continuous_f surjective_f (hopen 1) (hopen (-1)) hcover
    (local_factor 1) (local_factor (-1)))

end

end TopologyByExample.OpenProblems.Resolved.TbeOp4588
