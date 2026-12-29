/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Radial maps for a local fixed-point calculation

Extend a map of the unit sphere radially, doubling the radius near the origin.
Beyond the unit sphere increase the radius to infinity at radius two, and
send the rest of the compactification to infinity. Only the origin and
infinity are fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Filter Topology NormedSpace
open scoped OnePoint

namespace TopologyByExample.FixedPointIndex

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [Nontrivial E]

open Classical in
/-- Radial projection to the unit sphere, with an arbitrary value at zero. -/
@[expose] def direction (x : E) : sphere (0 : E) 1 :=
  if h : x = 0 then (sphere_nonempty.mpr zero_le_one).coe_sort.some
  else ⟨normalize x, mem_sphere_zero_iff_norm.mpr (norm_normalize h)⟩

theorem direction_val {x : E} (hx : x ≠ 0) : (direction x).val = normalize x := by
  rw [direction, dite_eq_right hx]

theorem direction_unit (x : sphere (0 : E) 1) : direction x.val = x := by
  have h := mem_sphere_zero_iff_norm.mp x.property
  apply Subtype.ext
  rw [direction_val (norm_ne_zero_iff.mp (h.trans_ne one_ne_zero)),
    normalize_eq_self_of_norm_eq_one h]

theorem continuousAt_direction {x : E} (hx : x ≠ 0) : ContinuousAt direction x := by
  apply IsInducing.subtypeVal.continuousAt_iff.mpr
  have hc : ContinuousAt NormedSpace.normalize x :=
    (continuous_norm.continuousAt.inv₀ (norm_ne_zero_iff.mpr hx)).smul continuousAt_id
  exact hc.congr (eventually_ne_nhds hx |>.mono fun _ hy ↦ (direction_val hy).symm)

variable [ProperSpace E] {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The extension homogeneous in nonnegative scalars of a map from the sphere. -/
@[expose] def cone (f : C(sphere (0 : E) 1, F)) : C(E, F) where
  toFun x := ‖x‖ • f (direction x)
  continuous_toFun := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    by_cases hx : x = 0
    · obtain ⟨M, hM⟩ := isCompact_univ.exists_bound_of_continuousOn f.continuous.continuousOn
      subst x
      rw [ContinuousAt, norm_zero, zero_smul]
      refine squeeze_zero_norm (a := fun y : E ↦ ‖y‖ * M) (fun y ↦ ?_) ?_
      · rw [norm_smul, Real.norm_of_nonneg (norm_nonneg _)]
        exact mul_le_mul_of_nonneg_left (hM _ (mem_univ _)) (norm_nonneg y)
      · have h : Continuous (fun y : E ↦ ‖y‖ * M) := continuous_norm.mul continuous_const
        simpa only [norm_zero, zero_mul] using h.tendsto (0 : E)
    exact continuous_norm.continuousAt.smul
      (f.continuous.continuousAt.comp (continuousAt_direction hx))

theorem cone_unit (f : C(sphere (0 : E) 1, F)) (x : sphere (0 : E) 1) :
    cone f x = f x := by
  change ‖x.val‖ • f (direction x.val) = _
  rw [direction_unit, mem_sphere_zero_iff_norm.mp x.property, one_smul]

variable (φ : C(sphere (0 : E) 1, sphere (0 : E) 1))

/-- The expanding map in the central chart. -/
@[expose] def expand : C(E, E) :=
  let g : C(sphere (0 : E) 1, E) := ⟨fun x ↦ (φ x).val, continuous_subtypeVal.comp φ.continuous⟩
  ⟨fun x ↦ (2 : ℝ) • cone g x, continuous_const.smul (cone g).continuous⟩

theorem norm_expand (x : E) : ‖expand φ x‖ = 2 * ‖x‖ := by
  change ‖(2 : ℝ) • ‖x‖ • (φ (direction x)).val‖ = _
  rw [norm_smul, norm_smul, Real.norm_of_nonneg (by norm_num : (0 : ℝ) ≤ 2),
    Real.norm_of_nonneg (norm_nonneg _), mem_sphere_zero_iff_norm.mp (φ _).property, mul_one]

theorem expand_unit (x : sphere (0 : E) 1) : expand φ x = (2 : ℝ) • (φ x).val := by
  change (2 : ℝ) • ‖x.val‖ • (φ (direction x.val)).val = _
  rw [direction_unit, mem_sphere_zero_iff_norm.mp x.property, one_smul]

theorem expand_zero : expand φ 0 = 0 :=
  norm_eq_zero.mp (by rw [norm_expand, norm_zero, mul_zero])

omit [ProperSpace E] [Nontrivial E] in
private theorem continuous_ratio {X : Type*} [TopologicalSpace X] {d : X → ℝ} {f : X → E}
    (hd : Continuous d) (hf : Continuous f) (hne : ∀ x, d x = 0 → f x ≠ 0) :
    Continuous (fun x ↦ if d x = 0 then (∞ : OnePoint E) else ↑((d x)⁻¹ • f x)) := by
  apply continuous_def.mpr
  intro U hu
  by_cases h : ∞ ∈ U
  · let K : Set E := ((↑) ⁻¹' U)ᶜ
    have : CompactSpace K := isCompact_iff_compactSpace.mp ((OnePoint.isOpen_def.mp hu).1 h)
    let A := {z : X × K | f z.1 = d z.1 • z.2.val}
    have ha : IsClosed A := isClosed_eq (hf.comp continuous_fst)
      ((hd.comp continuous_fst).smul (continuous_subtypeVal.comp continuous_snd))
    rw [← isClosed_compl_iff]
    convert isClosedMap_fst_of_compactSpace _ ha using 1
    ext x
    simp only [mem_compl_iff, mem_preimage]
    constructor
    · intro hx
      by_cases hz : d x = 0
      · exact (hx ((ite_eq_left hz).symm ▸ h)).elim
      rw [ite_eq_right hz] at hx
      exact ⟨(x, ⟨_, hx⟩), (smul_inv_smul₀ hz (f x)).symm, rfl⟩
    · rintro ⟨⟨x, y⟩, hy, rfl⟩
      change f x = d x • y.val at hy
      have hz : d x ≠ 0 := fun he ↦ hne x he (by rw [hy, he, zero_smul])
      rw [ite_eq_right hz, hy, inv_smul_smul₀ hz]
      exact y.property
  · apply isOpen_iff_mem_nhds.mpr
    intro x hx
    simp only [mem_preimage] at hx
    have hn : d x ≠ 0 := fun he ↦ h (by rwa [ite_eq_left he] at hx)
    have hc : ContinuousAt (fun y ↦ ((↑) : E → OnePoint E) ((d y)⁻¹ • f y)) x :=
      OnePoint.continuous_coe.continuousAt.comp
        ((hd.continuousAt.inv₀ hn).smul hf.continuousAt)
    rw [ite_eq_right hn] at hx
    filter_upwards [hd.continuousAt.eventually (eventually_ne_nhds hn),
      hc.eventually (hu.mem_nhds hx)] with y hy hy'
    rwa [mem_preimage, ite_eq_right hy]

private def denominator (x : E) : ℝ := max 0 (min 1 (2 - ‖x‖))

omit [ProperSpace E] [Nontrivial E] [NormedSpace ℝ E] in
private theorem denominator_zero (x : E) : denominator x = 0 ↔ 2 ≤ ‖x‖ := by
  simp [denominator, min_le_iff]

private def compactified (y : OnePoint E) : OnePoint E :=
  y.elim ∞ fun x ↦ if denominator x = 0 then (∞ : OnePoint E) else ↑((denominator x)⁻¹ • expand φ x)

private theorem compactified_infty :
    ∀ᶠ y in 𝓝 (∞ : OnePoint E), compactified φ y = ∞ := by
  have ho := OnePoint.isOpen_compl_image_coe.mpr
    ⟨isClosed_closedBall, isCompact_closedBall (0 : E) 2⟩
  filter_upwards [ho.mem_nhds (mem_compl OnePoint.infty_notMem_image_coe)] with y hy
  cases y with
  | infty => rfl
  | coe x =>
    have hn : x ∉ closedBall (0 : E) 2 := fun hx ↦ hy ⟨x, hx, rfl⟩
    rw [mem_closedBall, dist_zero_right, not_le] at hn
    exact ite_eq_left ((denominator_zero x).mpr hn.le)

/-- Double the radius at the origin and collapse the complement of the
open ball of radius two to infinity. -/
def model : C(OnePoint E, OnePoint E) where
  toFun := compactified φ
  continuous_toFun := by
    apply continuous_iff_continuousAt.mpr
    intro y
    cases y with
    | infty =>
      exact continuousAt_const.congr ((compactified_infty φ).mono fun _ h ↦ h.symm)
    | coe x =>
      apply OnePoint.continuousAt_coe.mpr
      have hd : Continuous (denominator (E := E)) :=
        continuous_const.max (continuous_const.min (continuous_const.sub continuous_norm))
      apply (continuous_ratio hd (expand φ).continuous ?_).continuousAt
      intro z hz
      rw [denominator_zero] at hz
      exact norm_pos_iff.mp (by rw [norm_expand]; linarith)

theorem model_infty : ∀ᶠ y in 𝓝 (∞ : OnePoint E), model φ y = ∞ :=
  compactified_infty φ

theorem model_small {x : E} (hx : ‖x‖ ≤ 1) : model φ ↑x = ↑(expand φ x) := by
  have hd : denominator x = 1 := by
    rw [denominator, min_eq_left (by linarith), max_eq_right zero_le_one]
  change (if denominator x = 0 then (∞ : OnePoint E) else ↑((denominator x)⁻¹ • expand φ x)) = _
  simp [hd]

theorem model_fixed (y : OnePoint E) (h : model φ y = y) : y = ↑(0 : E) ∨ y = ∞ := by
  cases y with
  | infty => exact Or.inr rfl
  | coe x =>
    change (if denominator x = 0 then (∞ : OnePoint E)
      else ↑((denominator x)⁻¹ • expand φ x)) = ↑x at h
    split at h
    · exact (OnePoint.infty_ne_coe _ h).elim
    next hn =>
      have he : expand φ x = denominator x • x :=
        (smul_inv_smul₀ hn (expand φ x)).symm.trans
          (congrArg (denominator x • ·) (OnePoint.coe_injective h))
      have hb : denominator x ≤ 1 := max_le zero_le_one (min_le_left _ _)
      have hp : 0 ≤ denominator x := le_max_left _ _
      have hnorm := norm_expand φ x
      rw [he, norm_smul, Real.norm_of_nonneg hp] at hnorm
      have hz : x = 0 := norm_le_zero_iff.mp (by
        linarith [mul_le_mul_of_nonneg_right hb (norm_nonneg x)])
      exact Or.inl (congrArg _ hz)

theorem model_ball : MapsTo (model φ) ((↑) '' ball (0 : E) 2) {∞}ᶜ := by
  rintro _ ⟨x, hx, rfl⟩
  rw [mem_ball, dist_zero_right] at hx
  change (if denominator x = 0 then (∞ : OnePoint E) else ↑((denominator x)⁻¹ • expand φ x)) ≠ ∞
  rw [ite_eq_right (mt (denominator_zero x).mp hx.not_ge)]
  exact OnePoint.coe_ne_infty _

theorem model_punctured : MapsTo (model φ) {(↑(0 : E) : OnePoint E)}ᶜ {↑(0 : E)}ᶜ := by
  intro y hy
  cases y with
  | infty => exact OnePoint.infty_ne_coe _
  | coe x =>
    have hx : x ≠ 0 := fun h ↦ hy (congrArg _ h)
    have hp : expand φ x ≠ 0 := norm_pos_iff.mp (by
      rw [norm_expand]
      exact mul_pos (by norm_num) (norm_pos_iff.mpr hx))
    change (if denominator x = 0 then (∞ : OnePoint E)
      else ↑((denominator x)⁻¹ • expand φ x)) ≠ ↑(0 : E)
    split
    · exact OnePoint.infty_ne_coe _
    next hn =>
      exact fun h ↦ smul_ne_zero (inv_ne_zero hn) hp (OnePoint.coe_injective h)

end TopologyByExample.FixedPointIndex
