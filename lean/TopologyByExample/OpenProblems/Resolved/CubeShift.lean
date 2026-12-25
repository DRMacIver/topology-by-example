/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.EReal.Lemmas
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Topology.Order.MonotoneContinuity

/-!
# Translations of a closed interval

The closed interval `[-1, 1]` is homeomorphic to the extended real line. Hence the additive group of
real numbers acts on it by homeomorphisms which fix the two end points, and the action is simply
transitive on the open interval.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CubeMatch

/-- The closed interval `[-1, 1]`. -/
abbrev Seg : Type := Icc (-1 : ℝ) 1

/-- The point is not an end point of the interval. -/
@[expose] def Inner (y : Seg) : Prop := |(y : ℝ)| < 1

/-- The middle of the interval. -/
@[expose] def mid : Seg := ⟨0, by norm_num, by norm_num⟩

theorem inner_mid : Inner mid := by simp [Inner, mid]

private noncomputable def toE (y : Seg) : EReal :=
  if (y : ℝ) = 1 then ⊤ else if (y : ℝ) = -1 then ⊥ else (Real.tan (Real.pi / 2 * y) : ℝ)

private theorem toE_inner {y : Seg} (h : Inner y) :
    toE y = (Real.tan (Real.pi / 2 * y) : ℝ) := by
  have h := abs_lt.1 h
  rw [toE, ite_eq_right h.2.ne, ite_eq_right h.1.ne']

private theorem inner_or (y : Seg) : (y : ℝ) = -1 ∨ Inner y ∨ (y : ℝ) = 1 := by
  rcases y.property.1.eq_or_lt with h | h
  · exact .inl h.symm
  · rcases y.property.2.eq_or_lt with h' | h'
    · exact .inr (.inr h')
    · exact .inr (.inl (abs_lt.2 ⟨h, h'⟩))

private theorem toE_top {y : Seg} (h : (y : ℝ) = 1) : toE y = ⊤ := ite_eq_left h

private theorem toE_bot {y : Seg} (h : (y : ℝ) = -1) : toE y = ⊥ := by
  rw [toE, ite_eq_right (by rw [h]; norm_num), ite_eq_left h]

private theorem mem_angle {y : Seg} (h : Inner y) :
    Real.pi / 2 * y ∈ Ioo (-(Real.pi / 2)) (Real.pi / 2) := by
  have h := abs_lt.1 h
  have h1 := Real.pi_pos
  constructor <;> nlinarith

private theorem strictMono_toE : StrictMono toE := by
  intro x y hxy
  have hxy : (x : ℝ) < y := hxy
  rcases inner_or x with hx | hx | hx
  · rw [toE_bot hx]
    rcases inner_or y with hy | hy | hy
    · exact absurd hxy (by rw [hx, hy]; exact lt_irrefl _)
    · rw [toE_inner hy]
      exact EReal.bot_lt_coe _
    · rw [toE_top hy]
      exact bot_lt_top
  · rcases inner_or y with hy | hy | hy
    · exact absurd hxy (by rw [hy]; exact not_lt.2 x.property.1)
    · rw [toE_inner hx, toE_inner hy, EReal.coe_lt_coe_iff]
      exact Real.strictMonoOn_tan (mem_angle hx) (mem_angle hy)
        (mul_lt_mul_of_pos_left hxy (by positivity))
    · rw [toE_inner hx, toE_top hy]
      exact EReal.coe_lt_top _
  · exact absurd hxy (by rw [hx]; exact not_lt.2 y.property.2)

private theorem exists_toE (r : ℝ) : ∃ y : Seg, Inner y ∧ toE y = r := by
  have h1 := Real.pi_pos
  have h2 := Real.arctan_lt_pi_div_two r
  have h3 := Real.neg_pi_div_two_lt_arctan r
  have h4 : |2 / Real.pi * Real.arctan r| < 1 := by
    rw [abs_lt, div_mul_eq_mul_div, lt_div_iff₀ h1, div_lt_iff₀ h1]
    constructor <;> linarith
  have h5 := abs_lt.1 h4
  have h6 : Inner ⟨2 / Real.pi * Real.arctan r, h5.1.le, h5.2.le⟩ := h4
  refine ⟨_, h6, ?_⟩
  rw [toE_inner h6]
  change ((Real.tan (Real.pi / 2 * (2 / Real.pi * Real.arctan r)) : ℝ) : EReal) = r
  rw [show Real.pi / 2 * (2 / Real.pi * Real.arctan r) = Real.arctan r by field_simp,
    Real.tan_arctan]

private theorem surjective_toE : Function.Surjective toE := by
  intro r
  induction r with
  | bot => exact ⟨⟨-1, le_rfl, by norm_num⟩, toE_bot rfl⟩
  | coe r => exact (exists_toE r).imp fun _ h ↦ h.2
  | top => exact ⟨⟨1, by norm_num, le_rfl⟩, toE_top rfl⟩

private noncomputable def eE : Seg ≃ₜ EReal :=
  (strictMono_toE.orderIsoOfSurjective toE surjective_toE).toHomeomorph

private theorem eE_apply (y : Seg) : eE y = toE y := rfl

private theorem eE_mid : eE mid = 0 := by
  rw [eE_apply, toE_inner inner_mid]
  simp [mid]

private theorem inner_iff {y : Seg} : Inner y ↔ ∃ r : ℝ, eE y = r := by
  constructor
  · exact fun h ↦ ⟨_, toE_inner h⟩
  · rintro ⟨r, hr⟩
    rcases inner_or y with h | h | h
    · rw [eE_apply, toE_bot h] at hr
      exact absurd hr (EReal.bot_ne_coe r)
    · exact h
    · rw [eE_apply, toE_top h] at hr
      exact absurd hr (EReal.top_ne_coe r)

/-- Translation by a real number. -/
noncomputable def add (r : ℝ) (y : Seg) : Seg := eE.symm (eE y + r)

private theorem eE_add (r : ℝ) (y : Seg) : eE (add r y) = eE y + r := eE.apply_symm_apply _

theorem continuous_add : Continuous fun p : ℝ × Seg ↦ add p.1 p.2 := by
  refine eE.symm.continuous.comp (continuous_iff_continuousAt.2 fun p ↦ ?_)
  have h1 : ContinuousAt (fun p : EReal × EReal ↦ p.1 + p.2) (eE p.2, (p.1 : EReal)) :=
    EReal.continuousAt_add (.inr (EReal.coe_ne_bot _)) (.inr (EReal.coe_ne_top _))
  have h2 : Continuous fun p : ℝ × Seg ↦ (eE p.2, (p.1 : EReal)) :=
    (eE.continuous.comp continuous_snd).prodMk (continuous_coe_real_ereal.comp continuous_fst)
  exact h1.comp (f := fun p : ℝ × Seg ↦ (eE p.2, (p.1 : EReal))) h2.continuousAt

theorem add_add (r s : ℝ) (y : Seg) : add r (add s y) = add (r + s) y := by
  refine eE.injective ?_
  rw [eE_add, eE_add, eE_add, add_assoc, ← EReal.coe_add, _root_.add_comm s r]

theorem add_zero (y : Seg) : add 0 y = y := eE.injective (by simp [eE_add])

theorem inner_add {r : ℝ} {y : Seg} (h : Inner y) : Inner (add r y) := by
  obtain ⟨s, hs⟩ := inner_iff.1 h
  exact inner_iff.2 ⟨s + r, by rw [eE_add, hs, EReal.coe_add]⟩

/-- The real number which translates the middle to the given point. -/
noncomputable def val (y : Seg) : ℝ := (eE y).toReal

theorem add_val {y : Seg} (h : Inner y) : add (val y) mid = y := by
  obtain ⟨s, hs⟩ := inner_iff.1 h
  refine eE.injective ?_
  rw [eE_add, eE_mid, zero_add, val, hs, EReal.toReal_coe]

theorem val_add (r : ℝ) : val (add r mid) = r := by
  rw [val, eE_add, eE_mid, zero_add, EReal.toReal_coe]

theorem continuous_val {κ : Type*} [TopologicalSpace κ] {y : κ → Seg} (hy : Continuous y)
    (h : ∀ k, Inner (y k)) : Continuous fun k ↦ val (y k) := by
  refine continuous_iff_continuousAt.2 fun k ↦ ?_
  obtain ⟨s, hs⟩ := inner_iff.1 (h k)
  exact ContinuousAt.comp (f := fun k ↦ eE (y k)) (g := EReal.toReal)
    (EReal.tendsto_toReal (by rw [hs]; exact EReal.coe_ne_top _)
      (by rw [hs]; exact EReal.coe_ne_bot _)) (eE.continuous.comp hy).continuousAt

/-- The real number of a point, truncated to the interval `[-c, c]`. -/
noncomputable def cl (c : ℝ) (y : Seg) : ℝ :=
  (max ((-c : ℝ) : EReal) (min (c : EReal) (eE y))).toReal

private theorem coe_max (a b : ℝ) : ((max a b : ℝ) : EReal) = max (a : EReal) b :=
  EReal.coe_strictMono.monotone.map_max

private theorem coe_min (a b : ℝ) : ((min a b : ℝ) : EReal) = min (a : EReal) b :=
  EReal.coe_strictMono.monotone.map_min

private theorem exists_cl {c : ℝ} (hc : 0 ≤ c) (y : Seg) :
    ∃ r : ℝ, |r| ≤ c ∧ max ((-c : ℝ) : EReal) (min (c : EReal) (eE y)) = r := by
  have h1 : ((-c : ℝ) : EReal) ≤ c := EReal.coe_le_coe_iff.2 (by linarith)
  generalize eE y = z
  induction z with
  | bot => exact ⟨-c, by rw [abs_neg, abs_of_nonneg hc], by simp⟩
  | top => exact ⟨c, by rw [abs_of_nonneg hc], by simpa using h1⟩
  | coe z =>
    refine ⟨max (-c) (min c z), abs_le.2 ⟨le_max_left _ _, max_le (by linarith)
      (min_le_left _ _)⟩, ?_⟩
    rw [coe_max, coe_min]

theorem abs_cl_le {c : ℝ} (hc : 0 ≤ c) (y : Seg) : |cl c y| ≤ c := by
  obtain ⟨r, hr, h⟩ := exists_cl hc y
  rwa [cl, h, EReal.toReal_coe]

theorem continuous_cl {c : ℝ} (hc : 0 ≤ c) : Continuous (cl c) := by
  refine continuous_iff_continuousAt.2 fun y ↦ ?_
  obtain ⟨r, -, h⟩ := exists_cl hc y
  exact ContinuousAt.comp (f := fun y ↦ max ((-c : ℝ) : EReal) (min (c : EReal) (eE y)))
    (g := EReal.toReal) (EReal.tendsto_toReal (by rw [h]; exact EReal.coe_ne_top _)
      (by rw [h]; exact EReal.coe_ne_bot _))
    (continuous_const.max (continuous_const.min eE.continuous)).continuousAt

theorem cl_add {c r : ℝ} (h : |r| ≤ c) : cl c (add r mid) = r := by
  have h := abs_le.1 h
  rw [cl, eE_add, eE_mid, zero_add, ← coe_min, ← coe_max, EReal.toReal_coe,
    min_eq_right h.2, max_eq_right h.1]

/-- Large translations move bounded sets close to the upper end point. -/
theorem exists_large (M : ℝ) : ∃ t : ℝ, ∀ r, |r| ≤ M → (1 / 2 : ℝ) < add t (add r mid) := by
  have h0 : Inner ⟨3 / 4, by norm_num, by norm_num⟩ := by norm_num [Inner, abs_lt]
  obtain ⟨s, hs⟩ := inner_iff.1 h0
  refine ⟨s + M, fun r hr ↦ ?_⟩
  have h1 : (⟨3 / 4, by norm_num, by norm_num⟩ : Seg) ≤ add (s + M) (add r mid) := by
    refine (strictMono_toE.le_iff_le).1 ?_
    rw [← eE_apply, ← eE_apply, hs, add_add, eE_add, eE_mid, zero_add, EReal.coe_le_coe_iff]
    linarith [(abs_le.1 hr).1]
  have h2 : (3 / 4 : ℝ) ≤ add (s + M) (add r mid) := h1
  linarith

/-- The values of a function on a compact set are bounded translations of the middle, if they are
not end points. -/
theorem exists_bound {X : Type*} [TopologicalSpace X] {K : Set X} (hK : IsCompact K) {y : X → Seg}
    (hy : Continuous y) (h : ∀ x ∈ K, Inner (y x)) :
    ∃ M : ℝ, ∀ x ∈ K, ∃ r, |r| ≤ M ∧ y x = add r mid := by
  have := isCompact_iff_compactSpace.1 hK
  have h1 : Continuous fun x : K ↦ val (y x) :=
    continuous_val (hy.comp continuous_subtypeVal) fun x ↦ h x x.property
  obtain ⟨M, hM⟩ := isCompact_univ.exists_bound_of_continuousOn h1.continuousOn
  exact ⟨M, fun x hx ↦ ⟨val (y x), hM ⟨x, hx⟩ trivial, (add_val (h x hx)).symm⟩⟩

end TopologyByExample.OpenProblems.Resolved.CubeMatch

end
