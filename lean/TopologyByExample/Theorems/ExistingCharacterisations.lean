/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.SierpinskiRationals

/-!
# Topological characterisations from existing Lean theorems

Packages the single-space and small-family homeomorphism characterisations already proved in
`SierpinskiRationals`, `PolishSpacesZeroDimChar`, `PolishSpacesCore`, and
`PolishSpacesExclusionsV3` in the exact `Nonempty (X ≃ₜ T₁) ∨ …` form used by canonical
`kind: characterisation` records:

* Sierpiński's characterisation of `ℚ` (nonempty countable metrizable without isolated points).
* Brouwer's characterisation of `ℕ → Bool`.
* Locally compact non-compact crowded zero-dimensional second-countable `T₁` spaces as
  `(ℕ → Bool) × ℕ`.
* Alexandroff–Urysohn's characterisation of `ℕ → ℕ`.
* Connected separable linearly orderable spaces as `∅`, `Unit`, `unitInterval`, `Ico 0 1`, or `ℝ`
  (plus the individual splits for `[0, 1]`, `ℝ`, and `[0, 1)`).
* Connected locally connected homogeneous Polish spaces with a cut point as `ℝ`.
* Homogeneous compact / locally compact zero-dimensional metrizable corollaries.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Characterisations

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### Sierpiński's characterisation of `ℚ` -/

/-- Every nonempty countable metrizable space with no isolated points is homeomorphic to `ℚ`. -/
theorem sierpinski_rationals [Countable X] [MetrizableSpace X]
    (hnoiso : ¬ HasIsolatedPoint X) (hne : ¬ IsEmpty X) :
    Nonempty (X ≃ₜ ℚ) := by
  have : Nonempty X := not_isEmpty_iff.1 hne
  exact SierpinskiRationals.nonempty_homeomorph_rat fun x hx ↦ hnoiso ⟨x, hx⟩

/-! ### Brouwer, `2^ω × ℕ`, and Alexandroff–Urysohn -/

/-- Brouwer's theorem: every nonempty compact zero-dimensional second-countable `T₁` space with no
isolated points is homeomorphic to `ℕ → Bool`. -/
theorem brouwer_cantorSet [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X]
    [T1Space X] (hnoiso : ¬ HasIsolatedPoint X) (hne : ¬ IsEmpty X) :
    Nonempty (X ≃ₜ (ℕ → Bool)) := by
  have : Nonempty X := not_isEmpty_iff.1 hne
  exact PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint hnoiso

/-- Every locally compact non-compact zero-dimensional second-countable `T₁` space with no
isolated points is homeomorphic to `(ℕ → Bool) × ℕ`. -/
theorem locallyCompact_noncompact_crowded_zeroDim [LocallyCompactSpace X]
    (hnc : ¬ CompactSpace X) [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X]
    (hnoiso : ¬ HasIsolatedPoint X) :
    Nonempty (X ≃ₜ ((ℕ → Bool) × ℕ)) := by
  obtain ⟨e⟩ := PolishSpaces.nonempty_homeomorph_nat_prod_cantorSet_of_locallyCompact_not_compact
    hnc hnoiso
  exact ⟨e.trans (Homeomorph.prodComm ℕ (ℕ → Bool))⟩

/-- Alexandroff–Urysohn's theorem: every nonempty nowhere locally compact zero-dimensional Polish
space is homeomorphic to `ℕ → ℕ`. -/
theorem alexandroff_urysohn_baireSpace [NowhereLocallyCompactSpace X] [ZeroDimensionalSpace X]
    (hp : SeparableSpace X ∧ IsCompletelyMetrizableSpace X) (hne : ¬ IsEmpty X) :
    Nonempty (X ≃ₜ (ℕ → ℕ)) := by
  have : SeparableSpace X := hp.1
  have : IsCompletelyMetrizableSpace X := hp.2
  have : Nonempty X := not_isEmpty_iff.1 hne
  exact PolishSpaces.nonempty_homeomorph_baireSpace_of_nowhereLocallyCompact_zeroDimensional_polish

/-! ### Homogeneous zero-dimensional compact / locally compact corollaries -/

private theorem noIsolatedPoint_of_homogeneous_not_discrete [HomogeneousSpace X]
    (hnd : ¬ DiscreteTopology X) : ¬ HasIsolatedPoint X := by
  intro ⟨x, hx⟩
  apply hnd
  rw [discreteTopology_iff_isOpen_singleton]
  intro y
  obtain ⟨e, he⟩ := HomogeneousSpace.out x y
  have hyeq : ({y} : Set X) = e '' {x} := by rw [image_singleton, he]
  rw [hyeq]
  exact e.isOpenMap _ hx

/-- Every infinite compact zero-dimensional metrizable homogeneous space is homeomorphic to
`ℕ → Bool`. -/
theorem compact_zeroDim_metrizable_homogeneous_infinite [CompactSpace X] [ZeroDimensionalSpace X]
    [MetrizableSpace X] [HomogeneousSpace X] (hinf : ¬ Finite X) :
    Nonempty (X ≃ₜ (ℕ → Bool)) := by
  let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have hnd : ¬ DiscreteTopology X := fun _ ↦ hinf (finite_of_compact_of_discrete)
  have hne : ¬ IsEmpty X := fun _ ↦ hinf inferInstance
  exact brouwer_cantorSet (noIsolatedPoint_of_homogeneous_not_discrete hnd) hne

/-- Every non-discrete locally compact zero-dimensional second-countable Hausdorff homogeneous space
is homeomorphic to `ℕ → Bool` or `(ℕ → Bool) × ℕ`. -/
theorem locallyCompact_zeroDim_secondCountable_t2_homogeneous_not_discrete [LocallyCompactSpace X]
    [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] [HomogeneousSpace X]
    (hnd : ¬ DiscreteTopology X) :
    Nonempty (X ≃ₜ (ℕ → Bool)) ∨ Nonempty (X ≃ₜ ((ℕ → Bool) × ℕ)) := by
  have hnoiso := noIsolatedPoint_of_homogeneous_not_discrete hnd
  have hne : ¬ IsEmpty X := fun _ ↦ hnd inferInstance
  by_cases hc : CompactSpace X
  · exact Or.inl (brouwer_cantorSet hnoiso hne)
  · exact Or.inr (locallyCompact_noncompact_crowded_zeroDim hc hnoiso)

/-! ### Connected separable linearly orderable spaces -/

/-- Helper: affine rescaling `[a, b] ≃ₜ unitInterval` for `a < b`. -/
private noncomputable def homeomorphUnitIntervalOfIcc {a b : ℝ} (hab : a < b) :
    Icc a b ≃ₜ unitInterval := by
  have hd : 0 < b - a := sub_pos.2 hab
  refine {
    toFun := fun x ↦ ⟨(x.val - a) / (b - a), div_nonneg (sub_nonneg.2 x.property.1) hd.le,
      (div_le_one hd).2 (sub_le_sub_right x.property.2 a)⟩
    invFun := fun t ↦ ⟨a + t.val * (b - a),
      le_add_of_nonneg_right (mul_nonneg t.property.1 hd.le),
      by nlinarith [t.property.2, hd]⟩
    left_inv := fun x ↦ Subtype.ext (by dsimp only; field_simp [ne_of_gt hd]; ring)
    right_inv := fun t ↦ Subtype.ext (by dsimp only; field_simp [ne_of_gt hd]; ring)
    continuous_toFun := ((continuous_subtypeVal.sub continuous_const).div_const _).subtype_mk _
    continuous_invFun :=
      (continuous_const.add (continuous_subtypeVal.mul continuous_const)).subtype_mk _ }

/-- Helper: affine rescaling `[a, b) ≃ₜ [0, 1)` for `a < b`. -/
private noncomputable def homeomorphIcoOfIco {a b : ℝ} (hab : a < b) :
    Ico a b ≃ₜ Ico (0 : ℝ) 1 := by
  have hd : 0 < b - a := sub_pos.2 hab
  refine {
    toFun := fun x ↦ ⟨(x.val - a) / (b - a), div_nonneg (sub_nonneg.2 x.property.1) hd.le,
      (div_lt_one hd).2 (sub_lt_sub_right x.property.2 a)⟩
    invFun := fun t ↦ ⟨a + t.val * (b - a),
      le_add_of_nonneg_right (mul_nonneg t.property.1 hd.le),
      by nlinarith [t.property.2, hd]⟩
    left_inv := fun x ↦ Subtype.ext (by dsimp only; field_simp [ne_of_gt hd]; ring)
    right_inv := fun t ↦ Subtype.ext (by dsimp only; field_simp [ne_of_gt hd]; ring)
    continuous_toFun := ((continuous_subtypeVal.sub continuous_const).div_const _).subtype_mk _
    continuous_invFun :=
      (continuous_const.add (continuous_subtypeVal.mul continuous_const)).subtype_mk _ }

/-- Helper: `(a, b] ≃ₜ [0, 1)` via reflection `x ↦ (b - x) / (b - a)`. -/
private noncomputable def homeomorphIcoOfIoc {a b : ℝ} (hab : a < b) :
    Ioc a b ≃ₜ Ico (0 : ℝ) 1 := by
  have hd : 0 < b - a := sub_pos.2 hab
  refine {
    toFun := fun x ↦ ⟨(b - x.val) / (b - a), div_nonneg (sub_nonneg.2 x.property.2) hd.le,
      (div_lt_one hd).2 (sub_lt_sub_left x.property.1 b)⟩
    invFun := fun t ↦ ⟨b - t.val * (b - a),
      by nlinarith [t.property.2, hd],
      sub_le_self b (mul_nonneg t.property.1 hd.le)⟩
    left_inv := fun x ↦ Subtype.ext (by dsimp only; field_simp [ne_of_gt hd]; ring)
    right_inv := fun t ↦ Subtype.ext (by dsimp only; field_simp [ne_of_gt hd]; ring)
    continuous_toFun := ((continuous_const.sub continuous_subtypeVal).div_const _).subtype_mk _
    continuous_invFun :=
      (continuous_const.sub (continuous_subtypeVal.mul continuous_const)).subtype_mk _ }

/-- Helper: `(a, b) ≃ₜ ℝ` for `a < b`. -/
private noncomputable def homeomorphRealOfIoo {a b : ℝ} (hab : a < b) :
    Ioo a b ≃ₜ ℝ := by
  have hd : 0 < b - a := sub_pos.2 hab
  let e1 : Ioo a b ≃ₜ Ioo (0 : ℝ) 1 := {
    toFun := fun x ↦ ⟨(x.val - a) / (b - a), div_pos (sub_pos.2 x.property.1) hd,
      (div_lt_one hd).2 (sub_lt_sub_right x.property.2 a)⟩
    invFun := fun t ↦ ⟨a + t.val * (b - a),
      lt_add_of_pos_right a (mul_pos t.property.1 hd),
      by nlinarith [t.property.2, hd]⟩
    left_inv := fun x ↦ Subtype.ext (by dsimp only; field_simp [ne_of_gt hd]; ring)
    right_inv := fun t ↦ Subtype.ext (by dsimp only; field_simp [ne_of_gt hd]; ring)
    continuous_toFun := ((continuous_subtypeVal.sub continuous_const).div_const _).subtype_mk _
    continuous_invFun :=
      (continuous_const.add (continuous_subtypeVal.mul continuous_const)).subtype_mk _ }
  let e2 : Ioo (0 : ℝ) 1 ≃ₜ ℝ := {
    toFun := fun t ↦ Real.log (t.val / (1 - t.val))
    invFun := fun y ↦ ⟨Real.exp y / (1 + Real.exp y),
      div_pos (Real.exp_pos y) (by positivity),
      (div_lt_one (by positivity)).2 (by linarith)⟩
    left_inv := fun t ↦ Subtype.ext (by
      dsimp only
      have hpos : 0 < t.val / (1 - t.val) := div_pos t.property.1 (sub_pos.2 t.property.2)
      rw [Real.exp_log hpos]
      have h1 : 1 - t.val ≠ 0 := ne_of_gt (sub_pos.2 t.property.2)
      field_simp [h1]
      ring)
    right_inv := fun y ↦ by
      dsimp only
      have hpos : 0 < 1 + Real.exp y := by positivity
      have hsub : 1 - Real.exp y / (1 + Real.exp y) = 1 / (1 + Real.exp y) := by
        field_simp [ne_of_gt hpos]; ring
      rw [hsub, div_div_div_cancel_right₀ (ne_of_gt hpos), div_one, Real.log_exp]
    continuous_toFun := by
      refine Real.continuousOn_log.comp_continuous ?_ fun t ↦
        ne_of_gt (div_pos t.property.1 (sub_pos.2 t.property.2))
      exact continuous_subtypeVal.div (continuous_const.sub continuous_subtypeVal)
        fun t ↦ ne_of_gt (sub_pos.2 t.property.2)
    continuous_invFun := by
      refine Continuous.subtype_mk ?_ _
      exact Real.continuous_exp.div (continuous_const.add Real.continuous_exp) fun y ↦ by
        positivity }
  exact e1.trans e2

/-- Helper: `[a, ∞) ≃ₜ [0, 1)` via `x ↦ 1 - exp (a - x)`. -/
private noncomputable def homeomorphIcoOfIci (a : ℝ) : Ici a ≃ₜ Ico (0 : ℝ) 1 := {
  toFun := fun x ↦ ⟨1 - Real.exp (a - x.val),
    sub_nonneg.2 (Real.exp_le_one_iff.2 (sub_nonpos.2 x.property)),
    sub_lt_self 1 (Real.exp_pos _)⟩
  invFun := fun t ↦ ⟨a - Real.log (1 - t.val), by
    have h1 : 1 - t.val ≤ 1 := sub_le_self 1 t.property.1
    have hlog : Real.log (1 - t.val) ≤ 0 := Real.log_nonpos (sub_pos.2 t.property.2).le h1
    change a ≤ a - Real.log (1 - t.val)
    linarith⟩
  left_inv := fun x ↦ Subtype.ext (by
    dsimp only
    rw [show 1 - (1 - Real.exp (a - x.val)) = Real.exp (a - x.val) by ring, Real.log_exp]
    ring)
  right_inv := fun t ↦ Subtype.ext (by
    dsimp only
    rw [show a - (a - Real.log (1 - t.val)) = Real.log (1 - t.val) by ring,
      Real.exp_log (sub_pos.2 t.property.2)]
    ring)
  continuous_toFun :=
    (continuous_const.sub (Real.continuous_exp.comp
      (continuous_const.sub continuous_subtypeVal))).subtype_mk _
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    exact continuous_const.sub (Real.continuousOn_log.comp_continuous
      (continuous_const.sub continuous_subtypeVal) fun t ↦ ne_of_gt (sub_pos.2 t.property.2)) }

/-- Helper: `(-∞, b] ≃ₜ [0, 1)` via `x ↦ 1 - exp (x - b)`. -/
private noncomputable def homeomorphIcoOfIic (b : ℝ) : Iic b ≃ₜ Ico (0 : ℝ) 1 := {
  toFun := fun x ↦ ⟨1 - Real.exp (x.val - b),
    sub_nonneg.2 (Real.exp_le_one_iff.2 (sub_nonpos.2 x.property)),
    sub_lt_self 1 (Real.exp_pos _)⟩
  invFun := fun t ↦ ⟨b + Real.log (1 - t.val), by
    have hlog : Real.log (1 - t.val) ≤ 0 :=
      Real.log_nonpos (sub_pos.2 t.property.2).le (sub_le_self 1 t.property.1)
    change b + Real.log (1 - t.val) ≤ b
    linarith⟩
  left_inv := fun x ↦ Subtype.ext (by
    dsimp only
    rw [show 1 - (1 - Real.exp (x.val - b)) = Real.exp (x.val - b) by ring, Real.log_exp]
    ring)
  right_inv := fun t ↦ Subtype.ext (by
    dsimp only
    rw [show b + Real.log (1 - t.val) - b = Real.log (1 - t.val) by ring,
      Real.exp_log (sub_pos.2 t.property.2)]
    ring)
  continuous_toFun :=
    (continuous_const.sub (Real.continuous_exp.comp
      (continuous_subtypeVal.sub continuous_const))).subtype_mk _
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    exact continuous_const.add (Real.continuousOn_log.comp_continuous
      (continuous_const.sub continuous_subtypeVal) fun t ↦ ne_of_gt (sub_pos.2 t.property.2)) }

/-- Helper: `(a, ∞) ≃ₜ ℝ` via `x ↦ log (x - a)`. -/
private noncomputable def homeomorphRealOfIoi (a : ℝ) : Ioi a ≃ₜ ℝ := {
  toFun := fun x ↦ Real.log (x.val - a)
  invFun := fun y ↦ ⟨a + Real.exp y, lt_add_of_pos_right a (Real.exp_pos y)⟩
  left_inv := fun x ↦ Subtype.ext (by dsimp only; rw [Real.exp_log (sub_pos.2 x.property)]; ring)
  right_inv := fun y ↦ by
    dsimp only
    rw [show a + Real.exp y - a = Real.exp y by ring, Real.log_exp]
  continuous_toFun := Real.continuousOn_log.comp_continuous
    (continuous_subtypeVal.sub continuous_const) fun x ↦ ne_of_gt (sub_pos.2 x.property)
  continuous_invFun := (continuous_const.add Real.continuous_exp).subtype_mk _ }

/-- Helper: `(-∞, b) ≃ₜ ℝ` via `x ↦ log (b - x)`. -/
private noncomputable def homeomorphRealOfIio (b : ℝ) : Iio b ≃ₜ ℝ := {
  toFun := fun x ↦ Real.log (b - x.val)
  invFun := fun y ↦ ⟨b - Real.exp y, sub_lt_self b (Real.exp_pos y)⟩
  left_inv := fun x ↦ Subtype.ext (by dsimp only; rw [Real.exp_log (sub_pos.2 x.property)]; ring)
  right_inv := fun y ↦ by
    dsimp only
    rw [show b - (b - Real.exp y) = Real.exp y by ring, Real.log_exp]
  continuous_toFun := Real.continuousOn_log.comp_continuous
    (continuous_const.sub continuous_subtypeVal) fun x ↦ ne_of_gt (sub_pos.2 x.property)
  continuous_invFun := (continuous_const.sub Real.continuous_exp).subtype_mk _ }

/-- Classification of nontrivial order-connected subsets of `ℝ` up to homeomorphism. -/
theorem ordConnected_real_homeomorph {S : Set ℝ} (hS : S.OrdConnected) (hnt : Nontrivial S) :
    Nonempty (S ≃ₜ unitInterval) ∨ Nonempty (S ≃ₜ Ico (0 : ℝ) 1) ∨ Nonempty (S ≃ₜ ℝ) := by
  have hne : S.Nonempty := by
    obtain ⟨x, _, _⟩ := exists_pair_ne S
    exact ⟨x.val, x.property⟩
  by_cases hbb : BddBelow S <;> by_cases hba : BddAbove S
  · let a := sInf S
    let b := sSup S
    have hab : a < b := by
      obtain ⟨⟨x, hx⟩, ⟨y, hy⟩, hxy⟩ := exists_pair_ne S
      have hne' : x ≠ y := fun h ↦ hxy (Subtype.ext h)
      rcases lt_or_gt_of_ne hne' with hlt | hlt
      · exact (csInf_le hbb hx).trans_lt (hlt.trans_le (le_csSup hba hy))
      · exact (csInf_le hbb hy).trans_lt (hlt.trans_le (le_csSup hba hx))
    have hIoo : Ioo a b ⊆ S := by
      intro z ⟨haz, hzb⟩
      obtain ⟨x, hxS, hxz⟩ := exists_lt_of_csInf_lt hne haz
      obtain ⟨y, hyS, hzy⟩ := exists_lt_of_lt_csSup hne hzb
      exact hS.out hxS hyS ⟨hxz.le, hzy.le⟩
    have hIcc : S ⊆ Icc a b := fun x hx ↦ ⟨csInf_le hbb hx, le_csSup hba hx⟩
    by_cases haS : a ∈ S <;> by_cases hbS : b ∈ S
    · have heq : S = Icc a b := subset_antisymm hIcc fun z hz ↦ by
        rcases eq_or_lt_of_le hz.1 with rfl | haz
        · exact haS
        · rcases eq_or_lt_of_le hz.2 with rfl | hzb
          · exact hbS
          · exact hIoo ⟨haz, hzb⟩
      exact Or.inl ⟨(Homeomorph.setCongr heq).trans (homeomorphUnitIntervalOfIcc hab)⟩
    · have heq : S = Ico a b := subset_antisymm
        (fun z hz ↦ ⟨(hIcc hz).1, lt_of_le_of_ne (hIcc hz).2 fun h ↦ hbS (h ▸ hz)⟩)
        (fun z hz ↦ by
          rcases eq_or_lt_of_le hz.1 with rfl | haz
          · exact haS
          · exact hIoo ⟨haz, hz.2⟩)
      exact Or.inr (Or.inl ⟨(Homeomorph.setCongr heq).trans (homeomorphIcoOfIco hab)⟩)
    · have heq : S = Ioc a b := subset_antisymm
        (fun z hz ↦ ⟨lt_of_le_of_ne (hIcc hz).1 fun h ↦ haS (h.symm ▸ hz), (hIcc hz).2⟩)
        (fun z hz ↦ by
          rcases eq_or_lt_of_le hz.2 with rfl | hzb
          · exact hbS
          · exact hIoo ⟨hz.1, hzb⟩)
      exact Or.inr (Or.inl ⟨(Homeomorph.setCongr heq).trans (homeomorphIcoOfIoc hab)⟩)
    · have heq : S = Ioo a b := subset_antisymm
        (fun z hz ↦ ⟨lt_of_le_of_ne (hIcc hz).1 fun h ↦ haS (h.symm ▸ hz),
          lt_of_le_of_ne (hIcc hz).2 fun h ↦ hbS (h ▸ hz)⟩)
        hIoo
      exact Or.inr (Or.inr ⟨(Homeomorph.setCongr heq).trans (homeomorphRealOfIoo hab)⟩)
  · let a := sInf S
    have hIoi : Ioi a ⊆ S := fun z haz ↦ by
      obtain ⟨x, hxS, hxz⟩ := exists_lt_of_csInf_lt hne haz
      have hnb : ¬ ∀ y ∈ S, y ≤ z := fun h ↦ hba ⟨z, h⟩
      push Not at hnb
      obtain ⟨y, hyS, hzy⟩ := hnb
      exact hS.out hxS hyS ⟨hxz.le, hzy.le⟩
    have hIci : S ⊆ Ici a := fun x hx ↦ csInf_le hbb hx
    by_cases haS : a ∈ S
    · have heq : S = Ici a := subset_antisymm hIci fun z hz ↦ by
        rcases eq_or_lt_of_le hz with rfl | haz
        · exact haS
        · exact hIoi haz
      exact Or.inr (Or.inl ⟨(Homeomorph.setCongr heq).trans (homeomorphIcoOfIci a)⟩)
    · have heq : S = Ioi a := subset_antisymm
        (fun z hz ↦ lt_of_le_of_ne (hIci hz) fun h ↦ haS (h.symm ▸ hz)) hIoi
      exact Or.inr (Or.inr ⟨(Homeomorph.setCongr heq).trans (homeomorphRealOfIoi a)⟩)
  · let b := sSup S
    have hIio : Iio b ⊆ S := fun z hzb ↦ by
      obtain ⟨y, hyS, hzy⟩ := exists_lt_of_lt_csSup hne hzb
      have hnb : ¬ ∀ x ∈ S, z ≤ x := fun h ↦ hbb ⟨z, h⟩
      push Not at hnb
      obtain ⟨x, hxS, hxz⟩ := hnb
      exact hS.out hxS hyS ⟨hxz.le, hzy.le⟩
    have hIic : S ⊆ Iic b := fun x hx ↦ le_csSup hba hx
    by_cases hbS : b ∈ S
    · have heq : S = Iic b := subset_antisymm hIic fun z hz ↦ by
        rcases eq_or_lt_of_le hz with rfl | hzb
        · exact hbS
        · exact hIio hzb
      exact Or.inr (Or.inl ⟨(Homeomorph.setCongr heq).trans (homeomorphIcoOfIic b)⟩)
    · have heq : S = Iio b := subset_antisymm
        (fun z hz ↦ lt_of_le_of_ne (hIic hz) fun h ↦ hbS (h ▸ hz)) hIio
      exact Or.inr (Or.inr ⟨(Homeomorph.setCongr heq).trans (homeomorphRealOfIio b)⟩)
  · have heq : S = univ := eq_univ_iff_forall.2 fun z ↦ by
      have hnb1 : ¬ ∀ x ∈ S, z ≤ x := fun h ↦ hbb ⟨z, h⟩
      have hnb2 : ¬ ∀ y ∈ S, y ≤ z := fun h ↦ hba ⟨z, h⟩
      push Not at hnb1 hnb2
      obtain ⟨x, hxS, hxz⟩ := hnb1
      obtain ⟨y, hyS, hzy⟩ := hnb2
      exact hS.out hxS hyS ⟨hxz.le, hzy.le⟩
    exact Or.inr (Or.inr ⟨(Homeomorph.setCongr heq).trans (Homeomorph.Set.univ ℝ)⟩)

/-- Every connected separable linearly orderable space is homeomorphic to `Empty`, `Unit`,
`unitInterval`, `Ico 0 1`, or `ℝ`. -/
theorem connected_separable_lots [PreconnectedSpace X] [SeparableSpace X]
    (hlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    Nonempty (X ≃ₜ Empty) ∨ Nonempty (X ≃ₜ Unit) ∨ Nonempty (X ≃ₜ unitInterval) ∨
      Nonempty (X ≃ₜ Ico (0 : ℝ) 1) ∨ Nonempty (X ≃ₜ ℝ) := by
  by_cases hsub : Subsingleton X
  · by_cases hne : Nonempty X
    · let _ : Unique X := uniqueOfSubsingleton (Classical.choice hne)
      exact Or.inr (Or.inl ⟨Homeomorph.homeomorphOfUnique X Unit⟩)
    · have : IsEmpty X := not_nonempty_iff.1 hne
      exact Or.inl ⟨{
        toFun := isEmptyElim
        invFun := isEmptyElim
        left_inv := isEmptyElim
        right_inv := isEmptyElim
        continuous_toFun := continuous_of_discreteTopology
        continuous_invFun := continuous_of_discreteTopology }⟩
  · have : Nontrivial X := not_subsingleton_iff_nontrivial.1 hsub
    obtain ⟨S, hS, ⟨e⟩⟩ :=
      PolishSpaces.connected_linearlyOrderable_separable_exists_ordConnected_homeo hlo
    have hntS : Nontrivial S := e.symm.surjective.nontrivial
    rcases ordConnected_real_homeomorph hS hntS with h | h | h
    · obtain ⟨h⟩ := h
      exact Or.inr (Or.inr (Or.inl ⟨e.trans h⟩))
    · obtain ⟨h⟩ := h
      exact Or.inr (Or.inr (Or.inr (Or.inl ⟨e.trans h⟩)))
    · obtain ⟨h⟩ := h
      exact Or.inr (Or.inr (Or.inr (Or.inr ⟨e.trans h⟩)))

private theorem not_compact_Ico_zero_one : ¬ CompactSpace (Ico (0 : ℝ) 1) := fun h ↦ by
  have hcl : IsClosed (Ico (0 : ℝ) 1) := (isCompact_iff_compactSpace.2 h).isClosed
  have h1 : (1 : ℝ) ∈ closure (Ico (0 : ℝ) 1) := by
    rw [closure_Ico zero_ne_one]
    exact right_mem_Icc.2 zero_le_one
  rw [hcl.closure_eq] at h1
  exact lt_irrefl 1 h1.2

private theorem not_compact_real : ¬ CompactSpace ℝ := fun h ↦ by
  obtain ⟨r, hr⟩ := isCompact_univ.isBounded.subset_closedBall (0 : ℝ)
  have hmem := hr (mem_univ (|r| + 1))
  rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_pos (by positivity)] at hmem
  linarith [le_abs_self r]

private theorem not_homogeneous_unitInterval : ¬ HomogeneousSpace unitInterval := fun h ↦ by
  obtain ⟨e, he⟩ := h.out (0 : unitInterval) ⟨1 / 2, by norm_num, by norm_num⟩
  let S0 : Set unitInterval := ({(0 : unitInterval)} : Set unitInterval)ᶜ
  have hconn : IsPreconnected S0 := by
    have hhomeo : S0 ≃ₜ Ioc (0 : ℝ) 1 := {
      toFun := fun x ↦ ⟨x.val.val,
        lt_of_le_of_ne x.val.property.1 (fun h ↦ x.property (Subtype.ext h.symm)),
        x.val.property.2⟩
      invFun := fun y ↦ ⟨⟨y.val, y.property.1.le, y.property.2⟩,
        fun h ↦ ne_of_gt y.property.1 (congrArg Subtype.val h)⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _ }
    rw [isPreconnected_iff_preconnectedSpace]
    have h1 : IsPreconnected (univ : Set (Ioc (0 : ℝ) 1)) :=
      (isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioc).isPreconnected_univ
    exact ⟨by
      rw [← image_univ_of_surjective hhomeo.symm.surjective]
      exact h1.image hhomeo.symm hhomeo.symm.continuous.continuousOn⟩
  have hconn' : IsPreconnected
      (({(⟨1 / 2, by norm_num, by norm_num⟩ : unitInterval)} : Set unitInterval)ᶜ) := by
    have himg : e '' S0 =
        ({(⟨1 / 2, by norm_num, by norm_num⟩ : unitInterval)} : Set unitInterval)ᶜ := by
      dsimp only [S0]
      rw [image_compl_eq e.bijective, image_singleton, he]
    rw [← himg]
    exact hconn.image e e.continuous.continuousOn
  have hsplit := hconn' (Subtype.val ⁻¹' Iio (1 / 2 : ℝ)) (Subtype.val ⁻¹' Ioi (1 / 2 : ℝ))
    (isOpen_Iio.preimage continuous_subtypeVal) (isOpen_Ioi.preimage continuous_subtypeVal)
    (fun x hx ↦ lt_or_gt_of_ne fun h ↦ hx (Subtype.ext h))
    ⟨0, fun h ↦ by have := congrArg Subtype.val h; norm_num at this,
      by change (0 : ℝ) < 1 / 2; norm_num⟩
    ⟨1, fun h ↦ by have := congrArg Subtype.val h; norm_num at this,
      by change (1 / 2 : ℝ) < 1; norm_num⟩
  obtain ⟨x, _, h1, h2⟩ := hsplit
  exact lt_asymm h1 h2

private theorem not_homogeneous_Ico_zero_one : ¬ HomogeneousSpace (Ico (0 : ℝ) 1) := fun h ↦ by
  obtain ⟨e, he⟩ := h.out ⟨0, by norm_num, by norm_num⟩ ⟨1 / 2, by norm_num, by norm_num⟩
  let S0 : Set (Ico (0 : ℝ) 1) := ({(⟨0, by norm_num, by norm_num⟩ : Ico (0 : ℝ) 1)} : Set _)ᶜ
  have hconn : IsPreconnected S0 := by
    have hhomeo : S0 ≃ₜ Ioo (0 : ℝ) 1 := {
      toFun := fun x ↦ ⟨x.val.val,
        lt_of_le_of_ne x.val.property.1 (fun h ↦ x.property (Subtype.ext h.symm)),
        x.val.property.2⟩
      invFun := fun y ↦ ⟨⟨y.val, y.property.1.le, y.property.2⟩,
        fun h ↦ ne_of_gt y.property.1 (congrArg Subtype.val h)⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _ }
    rw [isPreconnected_iff_preconnectedSpace]
    have h1 : IsPreconnected (univ : Set (Ioo (0 : ℝ) 1)) :=
      (isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioo).isPreconnected_univ
    exact ⟨by
      rw [← image_univ_of_surjective hhomeo.symm.surjective]
      exact h1.image hhomeo.symm hhomeo.symm.continuous.continuousOn⟩
  have hconn' : IsPreconnected
      (({(⟨1 / 2, by norm_num, by norm_num⟩ : Ico (0 : ℝ) 1)} : Set _)ᶜ) := by
    have himg : e '' S0 =
        ({(⟨1 / 2, by norm_num, by norm_num⟩ : Ico (0 : ℝ) 1)} : Set _)ᶜ := by
      dsimp only [S0]
      rw [image_compl_eq e.bijective, image_singleton, he]
    rw [← himg]
    exact hconn.image e e.continuous.continuousOn
  have hsplit := hconn' (Subtype.val ⁻¹' Iio (1 / 2 : ℝ)) (Subtype.val ⁻¹' Ioi (1 / 2 : ℝ))
    (isOpen_Iio.preimage continuous_subtypeVal) (isOpen_Ioi.preimage continuous_subtypeVal)
    (fun x hx ↦ lt_or_gt_of_ne fun h ↦ hx (Subtype.ext h))
    ⟨⟨0, by norm_num, by norm_num⟩, fun h ↦ by have := congrArg Subtype.val h; norm_num at this,
      by change (0 : ℝ) < 1 / 2; norm_num⟩
    ⟨⟨3 / 4, by norm_num, by norm_num⟩, fun h ↦ by have := congrArg Subtype.val h; norm_num at this,
      by change (1 / 2 : ℝ) < 3 / 4; norm_num⟩
  obtain ⟨x, _, h1, h2⟩ := hsplit
  exact lt_asymm h1 h2

private theorem homogeneous_real : HomogeneousSpace ℝ :=
  ⟨fun x y ↦ ⟨Homeomorph.addRight (y - x), by simp⟩⟩

/-- Every nontrivial compact connected separable linearly orderable space is homeomorphic to
`unitInterval`. -/
theorem compact_connected_separable_lots_nontrivial [CompactSpace X] [PreconnectedSpace X]
    [SeparableSpace X] (hlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    (hns : ¬ Subsingleton X) : Nonempty (X ≃ₜ unitInterval) := by
  rcases connected_separable_lots hlo with h | h | h | h | h
  · obtain ⟨e⟩ := h; exact (hns e.injective.subsingleton).elim
  · obtain ⟨e⟩ := h; exact (hns e.injective.subsingleton).elim
  · exact h
  · obtain ⟨e⟩ := h; exact (not_compact_Ico_zero_one e.compactSpace).elim
  · obtain ⟨e⟩ := h; exact (not_compact_real e.compactSpace).elim

/-- Every nontrivial homogeneous connected separable linearly orderable space is homeomorphic to
`ℝ`. -/
theorem connected_separable_lots_homogeneous_nontrivial [PreconnectedSpace X] [SeparableSpace X]
    (hlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [HomogeneousSpace X]
    (hns : ¬ Subsingleton X) : Nonempty (X ≃ₜ ℝ) := by
  rcases connected_separable_lots hlo with h | h | h | h | h
  · obtain ⟨e⟩ := h; exact (hns e.injective.subsingleton).elim
  · obtain ⟨e⟩ := h; exact (hns e.injective.subsingleton).elim
  · obtain ⟨e⟩ := h
    exact (not_homogeneous_unitInterval ((Homeomorph.homogeneousSpace_iff e).1 inferInstance)).elim
  · obtain ⟨e⟩ := h
    exact (not_homogeneous_Ico_zero_one ((Homeomorph.homogeneousSpace_iff e).1 inferInstance)).elim
  · exact h

/-- Every non-compact non-homogeneous connected separable linearly orderable space is homeomorphic
to `Ico 0 1`. -/
theorem connected_separable_lots_noncompact_nonhomogeneous [PreconnectedSpace X]
    [SeparableSpace X] (hlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    (hnc : ¬ CompactSpace X) (hnh : ¬ HomogeneousSpace X) :
    Nonempty (X ≃ₜ Ico (0 : ℝ) 1) := by
  rcases connected_separable_lots hlo with h | h | h | h | h
  · obtain ⟨e⟩ := h; exact (hnc e.symm.compactSpace).elim
  · obtain ⟨e⟩ := h; exact (hnc e.symm.compactSpace).elim
  · obtain ⟨e⟩ := h; exact (hnc e.symm.compactSpace).elim
  · exact h
  · obtain ⟨e⟩ := h
    exact (hnh ((Homeomorph.homogeneousSpace_iff e).2 homogeneous_real)).elim

/-! ### Connected locally connected homogeneous Polish space with a cut point -/

/-- Every locally connected homogeneous Polish space with a cut point is homeomorphic to `ℝ`. -/
theorem connected_lc_homogeneous_polish_cutPoint [LocallyConnectedSpace X]
    [HomogeneousSpace X] (hp : SeparableSpace X ∧ IsCompletelyMetrizableSpace X)
    [hc : HasCutPoint X] : Nonempty (X ≃ₜ ℝ) := by
  have : SeparableSpace X := hp.1
  have : IsCompletelyMetrizableSpace X := hp.2
  obtain ⟨p, hp_cut⟩ := hc.exists_point
  have hns : ¬ Subsingleton X := fun _ ↦
    hp_cut (Set.Subsingleton.isPreconnected Set.subsingleton_of_subsingleton)
  have : Nontrivial X := not_subsingleton_iff_nontrivial.1 hns
  have hlo :=
    PolishSpaces.connected_locallyConnected_homogeneous_polish_of_cutPoint_linearlyOrderable
      ⟨p, hp_cut⟩
  exact connected_separable_lots_homogeneous_nontrivial hlo hns

end TopologyByExample.Characterisations
