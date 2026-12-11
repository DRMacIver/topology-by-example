/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Theorems.PolishSpacesAtlasV3

/-!
# Double-stick spheres `Sⁿ ∨ [0, 1] ∨ [0, 1]` at antipodal points

This module attaches two arcs `[0, 1]` to the Euclidean sphere `EuclSphere n` at the antipodal
points `e₀ = (+1, 0, …, 0)` and `-e₀ = (-1, 0, …, 0)`, via iterated `CWStick`:
`DoubleStick X a b := CWStick (CWStick X a) (WedgeAt.inl b)`.

It establishes:
* `cwStick_not_homogeneous_of_preconnected`: for any preconnected space `Y` and `y₀ : Y`,
  `CWStick Y y₀` is not homogeneous (removing the stick midpoint disconnects it while removing the
  stick tip does not).
* `doubleStick_not_hfpp`: any fixed-point-free involution of `X` swapping `a` and `b` extends to
  a fixed-point-free autohomeomorphism of `DoubleStick X a b` swapping the two sticks.
* `euclSphereDoubleStick_cwComplexSpace`: `DoubleStick (EuclSphere n) (±e₀)` is a CW-complex,
  using the standard hemisphere CW structure on `EuclSphere n` with two `k`-cells for each
  `0 ≤ k ≤ n` and `0`-cells `±e₀`.

Instantiating at `n = 3` resolves TBE-OP-4983 and TBE-OP-4987, and instantiating at `n = 1`
resolves TBE-OP-4993. Standard geometric arguments; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric
open TopologyByExample.CWComplexes TopologyByExample.CWManifolds
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Sweep30GDoubleStick

open TopologyByExample

universe u

/-! ### Part 1: Non-homogeneity of any `CWStick Y y₀` -/

/-- Removing the midpoint `cwStickMid` from `CWStick Y y₀` leaves a disconnected set. -/
theorem cwStick_compl_mid_not_isPreconnected {Y : Type u} [TopologicalSpace Y] (y₀ : Y) :
    ¬IsPreconnected ({cwStickMid (X := Y) (x₀ := y₀)}ᶜ : Set (CWStick Y y₀)) := by
  intro hpc
  let U : Set (CWStick Y y₀) :=
    {z | ((WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0) z : I) : ℝ) < 1 / 2}
  let V : Set (CWStick Y y₀) :=
    {z | (1 / 2 : ℝ) < ((WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0) z : I) : ℝ)}
  have hUo : IsOpen U :=
    isOpen_Iio.preimage (continuous_subtypeVal.comp WedgeAt.continuous_retractRight)
  have hVo : IsOpen V :=
    isOpen_Ioi.preimage (continuous_subtypeVal.comp WedgeAt.continuous_retractRight)
  have hcov : ({cwStickMid (X := Y) (x₀ := y₀)}ᶜ : Set (CWStick Y y₀)) ⊆ U ∪ V := by
    intro z hz
    cases z with
    | glue =>
      left
      change ((WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0) WedgeAt.glue : I) : ℝ) <
        1 / 2
      rw [← WedgeAt.inr_base (X := Y) (x₀ := y₀) (y₀ := (0 : I)), WedgeAt.retractRight_inr]
      norm_num
    | left y =>
      left
      change ((WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0)
        (WedgeAt.left y) : I) : ℝ) < 1 / 2
      rw [← WedgeAt.inl_of_ne y.property, WedgeAt.retractRight_inl]
      norm_num
    | right s =>
      have hsne : (s.val : ℝ) ≠ 1 / 2 := fun h ↦ hz <| by
        change WedgeAt.right s = WedgeAt.inr ⟨1 / 2, by norm_num, by norm_num⟩
        rw [← WedgeAt.inr_of_ne s.property]
        congr 1
        exact Subtype.ext h
      have hr : WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0) (WedgeAt.right s) =
          s.val := by
        rw [← WedgeAt.inr_of_ne s.property, WedgeAt.retractRight_inr]
      rcases lt_or_gt_of_ne hsne with hlt | hgt
      · left; change ((WedgeAt.retractRight _ : I) : ℝ) < 1 / 2; rw [hr]; exact hlt
      · right; change (1 / 2 : ℝ) < ((WedgeAt.retractRight _ : I) : ℝ); rw [hr]; exact hgt
  have hU_ne : (({cwStickMid (X := Y) (x₀ := y₀)}ᶜ : Set (CWStick Y y₀)) ∩ U).Nonempty := by
    refine ⟨WedgeAt.glue, fun h ↦ ?_, ?_⟩
    · have := WedgeAt.inr_injective (WedgeAt.inr_base.trans h)
      have := congrArg Subtype.val this
      norm_num at this
    · change ((WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0)
        WedgeAt.glue : I) : ℝ) < 1 / 2
      rw [← WedgeAt.inr_base (X := Y) (x₀ := y₀) (y₀ := (0 : I)), WedgeAt.retractRight_inr]
      norm_num
  have hV_ne : (({cwStickMid (X := Y) (x₀ := y₀)}ᶜ : Set (CWStick Y y₀)) ∩ V).Nonempty := by
    refine ⟨cwStickTip, fun h ↦ ?_, ?_⟩
    · have := WedgeAt.inr_injective h
      have := congrArg Subtype.val this
      norm_num at this
    · change (1 / 2 : ℝ) < ((WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0)
        (WedgeAt.inr 1) : I) : ℝ)
      rw [WedgeAt.retractRight_inr]
      norm_num
  obtain ⟨z, -, hzU, hzV⟩ := hpc U V hUo hVo hcov hU_ne hV_ne
  have h1 : ((WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0) z : I) : ℝ) < 1 / 2 :=
    hzU
  have h2 : (1 / 2 : ℝ) < ((WedgeAt.retractRight (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0)
      z : I) : ℝ) := hzV
  exact lt_asymm h1 h2

/-- Removing the tip `cwStickTip` from `CWStick Y y₀` leaves a preconnected set whenever `Y` is
preconnected. -/
theorem cwStick_compl_tip_isPreconnected {Y : Type u} [TopologicalSpace Y] [PreconnectedSpace Y]
    (y₀ : Y) :
    IsPreconnected ({cwStickTip (X := Y) (x₀ := y₀)}ᶜ : Set (CWStick Y y₀)) := by
  have hEq : ({cwStickTip (X := Y) (x₀ := y₀)}ᶜ : Set (CWStick Y y₀)) =
      range (WedgeAt.inl (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0)) ∪
        WedgeAt.inr '' (Ico (0 : I) 1) := by
    ext z
    simp only [mem_compl_iff, mem_singleton_iff, mem_union, mem_range, mem_image, mem_Ico]
    constructor
    · intro hz
      cases z with
      | glue => exact Or.inl ⟨y₀, WedgeAt.inl_base⟩
      | left y => exact Or.inl ⟨y.val, WedgeAt.inl_of_ne y.property⟩
      | right s =>
        refine Or.inr ⟨s.val, ⟨s.val.property.1, ?_⟩, WedgeAt.inr_of_ne s.property⟩
        refine lt_of_le_of_ne s.val.property.2 fun h1 ↦ hz ?_
        rw [← WedgeAt.inr_of_ne s.property]
        exact congrArg WedgeAt.inr h1
    · rintro (⟨y, rfl⟩ | ⟨t, ht, rfl⟩)
      · intro h
        have := (WedgeAt.inl_eq_inr_iff.1 h).2
        exact zero_ne_one this.symm
      · intro h
        have := WedgeAt.inr_injective h
        exact ne_of_lt ht.2 this
  rw [hEq]
  have hL : IsPreconnected (range (WedgeAt.inl (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0))) := by
    rw [← image_univ]
    exact isPreconnected_univ.image _ WedgeAt.continuous_inl.continuousOn
  have hR : IsPreconnected ((WedgeAt.inr (X := Y) (Y := I) (x₀ := y₀) (y₀ := 0)) ''
      (Ico (0 : I) 1)) :=
    isPreconnected_Ico.image _ WedgeAt.continuous_inr.continuousOn
  exact hL.union WedgeAt.glue ⟨y₀, WedgeAt.inl_base⟩
    ⟨0, ⟨le_rfl, zero_lt_one⟩, WedgeAt.inr_base⟩ hR

/-- `CWStick Y y₀` is never homogeneous when `Y` is preconnected. -/
theorem cwStick_not_homogeneous_of_preconnected {Y : Type u} [TopologicalSpace Y]
    [PreconnectedSpace Y] (y₀ : Y) : ¬HomogeneousSpace (CWStick Y y₀) := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out (cwStickTip (X := Y) (x₀ := y₀)) (cwStickMid (X := Y) (x₀ := y₀))
  have himg : h '' ({cwStickTip (X := Y) (x₀ := y₀)}ᶜ : Set (CWStick Y y₀)) =
      ({cwStickMid (X := Y) (x₀ := y₀)}ᶜ : Set (CWStick Y y₀)) := by
    ext z
    constructor
    · rintro ⟨w, hw, rfl⟩ hEq
      exact hw (h.injective (hEq.trans hh.symm))
    · intro hz
      refine ⟨h.symm z, fun hEq ↦ hz ?_, h.apply_symm_apply z⟩
      have := congrArg h hEq
      rwa [h.apply_symm_apply, hh] at this
  have hpc := (cwStick_compl_tip_isPreconnected y₀).image h h.continuous.continuousOn
  rw [himg] at hpc
  exact cwStick_compl_mid_not_isPreconnected y₀ hpc

/-! ### Part 2: Double-stick attachment and antipodal swap -/

/-- `X` with two sticks `[0, 1]` attached at points `a` and `b`. -/
abbrev DoubleStick (X : Type u) (a b : X) : Type u :=
  CWStick (CWStick X a) (WedgeAt.inl b)

section DoubleStickSwap

variable {X : Type u} [TopologicalSpace X] {a b : X}

private def doubleStickSwapInner (φ : X ≃ₜ X) : CWStick X a → DoubleStick X a b :=
  WedgeAt.paste (fun x ↦ WedgeAt.inl (WedgeAt.inl (φ x))) WedgeAt.inr

private def doubleStickSwapFun (φ : X ≃ₜ X) : DoubleStick X a b → DoubleStick X a b :=
  WedgeAt.paste (doubleStickSwapInner (a := a) (b := b) φ) (fun t ↦ WedgeAt.inl (WedgeAt.inr t))

private lemma doubleStickSwapInner_continuous (φ : X ≃ₜ X) (hab : φ a = b) :
    Continuous (doubleStickSwapInner (a := a) (b := b) φ) := by
  refine WedgeAt.continuous_paste (WedgeAt.continuous_inl.comp (WedgeAt.continuous_inl.comp
    φ.continuous)) WedgeAt.continuous_inr ?_
  rw [hab, WedgeAt.inl_base, WedgeAt.inr_base]

private lemma doubleStickSwapFun_continuous (φ : X ≃ₜ X)
    (hab : φ a = b) (hba : φ b = a) :
    Continuous (doubleStickSwapFun (a := a) (b := b) φ) := by
  refine WedgeAt.continuous_paste (doubleStickSwapInner_continuous φ hab)
    (WedgeAt.continuous_inl.comp WedgeAt.continuous_inr) ?_
  simp only [doubleStickSwapInner, WedgeAt.paste_inl, hba, WedgeAt.inl_base, WedgeAt.inr_base]

private lemma doubleStickSwapFun_inl_inl (φ : X ≃ₜ X) (x : X) :
    doubleStickSwapFun (a := a) (b := b) φ (WedgeAt.inl (WedgeAt.inl x)) =
      WedgeAt.inl (WedgeAt.inl (φ x)) := by
  simp [doubleStickSwapFun, doubleStickSwapInner]

private lemma doubleStickSwapFun_inl_inr (φ : X ≃ₜ X) (hab : φ a = b) (t : I) :
    doubleStickSwapFun (a := a) (b := b) φ (WedgeAt.inl (WedgeAt.inr t)) = WedgeAt.inr t := by
  simp only [doubleStickSwapFun, WedgeAt.paste_inl, doubleStickSwapInner]
  exact WedgeAt.paste_inr _ _ (by rw [hab, WedgeAt.inl_base, WedgeAt.inr_base]) t

private lemma doubleStickSwapFun_inr (φ : X ≃ₜ X) (hba : φ b = a) (t : I) :
    doubleStickSwapFun (a := a) (b := b) φ (WedgeAt.inr t) = WedgeAt.inl (WedgeAt.inr t) := by
  refine WedgeAt.paste_inr _ _ ?_ t
  simp [doubleStickSwapInner, hba, WedgeAt.inl_base, WedgeAt.inr_base]

private lemma doubleStickSwapFun_involutive (φ : X ≃ₜ X) (hinv : ∀ x, φ (φ x) = x)
    (hab : φ a = b) (hba : φ b = a) (z : DoubleStick X a b) :
    doubleStickSwapFun (a := a) (b := b) φ (doubleStickSwapFun (a := a) (b := b) φ z) = z := by
  cases z with
  | glue =>
    rw [← WedgeAt.inr_base (X := CWStick X a) (x₀ := WedgeAt.inl b) (y₀ := (0 : I)),
      doubleStickSwapFun_inr φ hba, doubleStickSwapFun_inl_inr φ hab]
  | left w =>
    rw [← WedgeAt.inl_of_ne w.property]
    cases hw : w.val with
    | glue =>
      rw [← WedgeAt.inl_base (X := X) (x₀ := a) (y₀ := (0 : I)),
        doubleStickSwapFun_inl_inl, doubleStickSwapFun_inl_inl, hinv]
    | left x =>
      rw [← WedgeAt.inl_of_ne x.property,
        doubleStickSwapFun_inl_inl, doubleStickSwapFun_inl_inl, hinv]
    | right t =>
      rw [← WedgeAt.inr_of_ne t.property,
        doubleStickSwapFun_inl_inr φ hab, doubleStickSwapFun_inr φ hba]
  | right t =>
    rw [← WedgeAt.inr_of_ne t.property,
      doubleStickSwapFun_inr φ hba, doubleStickSwapFun_inl_inr φ hab]

private lemma doubleStickSwapFun_no_fixed (φ : X ≃ₜ X) (hne : ∀ x, φ x ≠ x)
    (hab : φ a = b) (hba : φ b = a) (z : DoubleStick X a b) :
    doubleStickSwapFun (a := a) (b := b) φ z ≠ z := by
  cases z with
  | glue =>
    rw [← WedgeAt.inl_base (X := CWStick X a) (x₀ := WedgeAt.inl b) (y₀ := (0 : I)),
      doubleStickSwapFun_inl_inl]
    intro h
    exact hne b (WedgeAt.inl_injective (WedgeAt.inl_injective h))
  | left w =>
    rw [← WedgeAt.inl_of_ne w.property]
    cases hw : w.val with
    | glue =>
      rw [← WedgeAt.inl_base (X := X) (x₀ := a) (y₀ := (0 : I)), doubleStickSwapFun_inl_inl]
      intro h
      exact hne a (WedgeAt.inl_injective (WedgeAt.inl_injective h))
    | left x =>
      rw [← WedgeAt.inl_of_ne x.property, doubleStickSwapFun_inl_inl]
      intro h
      exact hne x.val (WedgeAt.inl_injective (WedgeAt.inl_injective h))
    | right t =>
      rw [← WedgeAt.inr_of_ne t.property, doubleStickSwapFun_inl_inr φ hab]
      intro h
      exact t.property (WedgeAt.inl_eq_inr_iff.1 h.symm).2
  | right t =>
    rw [← WedgeAt.inr_of_ne t.property, doubleStickSwapFun_inr φ hba]
    intro h
    exact t.property (WedgeAt.inl_eq_inr_iff.1 h).2

/-- Any fixed-point-free involution of `X` swapping `a` and `b` yields a fixed-point-free
autohomeomorphism of `DoubleStick X a b`, refuting `HomeomorphismFixedPointProperty`. -/
theorem doubleStick_not_hfpp (φ : X ≃ₜ X) (hinv : ∀ x, φ (φ x) = x)
    (hne : ∀ x, φ x ≠ x) (hab : φ a = b) (hba : φ b = a) :
    ¬HomeomorphismFixedPointProperty (DoubleStick X a b) := by
  intro hfp
  let f : DoubleStick X a b ≃ₜ DoubleStick X a b :=
    { toFun := doubleStickSwapFun φ
      invFun := doubleStickSwapFun φ
      left_inv := doubleStickSwapFun_involutive φ hinv hab hba
      right_inv := doubleStickSwapFun_involutive φ hinv hab hba
      continuous_toFun := doubleStickSwapFun_continuous φ hab hba
      continuous_invFun := doubleStickSwapFun_continuous φ hab hba }
  obtain ⟨z, hz⟩ := hfp.out f
  exact doubleStickSwapFun_no_fixed φ hne hab hba z hz

end DoubleStickSwap

/-! ### Part 3: Explicit `CWComplex` on `CWStick X (cwX.map 0 i₀ 0)` lifting `0`-cells -/

section CWStickExplicit

variable {X : Type u} [TopologicalSpace X]

private def stickUnitCell1 (v : Fin 1 → ℝ) : I :=
  ⟨max 0 (min 1 ((v 0 + 1) / 2)), le_max_left _ _,
    max_le zero_le_one (min_le_left _ _)⟩

private lemma stickUnitCell1_apply {v : Fin 1 → ℝ} (hv : v ∈ Metric.closedBall (0 : Fin 1 → ℝ) 1) :
    (stickUnitCell1 v : ℝ) = (v 0 + 1) / 2 := by
  have h1 : |v 0| ≤ 1 := by
    simpa [Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans (mem_closedBall_zero_iff.mp hv)
  rcases abs_le.mp h1 with ⟨hl, hr⟩
  change max 0 (min 1 ((v 0 + 1) / 2)) = (v 0 + 1) / 2
  rw [min_eq_right (by linarith), max_eq_right (by linarith)]

private def liftCell (cwX : Topology.CWComplex (Set.univ : Set X)) (x₀ : X)
    (n : ℕ) (i : cwX.cell n) : PartialEquiv (Fin n → ℝ) (CWStick X x₀) where
  toFun v := WedgeAt.inl (cwX.map n i v)
  invFun z := (cwX.map n i).symm (WedgeAt.retractLeft z)
  source := Metric.ball 0 1
  target := WedgeAt.inl '' (cwX.map n i).target
  map_source' v hv := ⟨cwX.map n i v, (cwX.map n i).map_source (by rwa [cwX.source_eq]), rfl⟩
  map_target' z hz := by
    obtain ⟨x, hx, rfl⟩ := hz
    rw [WedgeAt.retractLeft_inl]
    have := (cwX.map n i).map_target hx
    rwa [cwX.source_eq] at this
  left_inv' v hv := by
    rw [WedgeAt.retractLeft_inl]
    exact (cwX.map n i).left_inv (by rwa [cwX.source_eq])
  right_inv' z hz := by
    obtain ⟨x, hx, rfl⟩ := hz
    rw [WedgeAt.retractLeft_inl, (cwX.map n i).right_inv hx]

private def tipCellMap (X : Type u) (x₀ : X) : PartialEquiv (Fin 0 → ℝ) (CWStick X x₀) where
  toFun _ := WedgeAt.inr 1
  invFun _ := Fin.elim0
  source := Metric.ball 0 1
  target := {WedgeAt.inr 1}
  map_source' _ _ := rfl
  map_target' _ _ := by
    rw [Metric.mem_ball, dist_zero_right]
    have : ‖(Fin.elim0 : Fin 0 → ℝ)‖ = 0 := by simp [Pi.norm_def]
    linarith
  left_inv' v _ := by ext i; exact i.elim0
  right_inv' _ hx := hx.symm

private def arcCellMap (X : Type u) (x₀ : X) : PartialEquiv (Fin 1 → ℝ) (CWStick X x₀) where
  toFun v := WedgeAt.inr (stickUnitCell1 v)
  invFun z _ :=
    2 * ((WedgeAt.retractRight (X := X) (Y := I) (x₀ := x₀) (y₀ := 0) z : I) : ℝ) - 1
  source := Metric.ball 0 1
  target := WedgeAt.inr '' {t : I | 0 < (t : ℝ) ∧ (t : ℝ) < 1}
  map_source' v hv := by
    have h1 : |v 0| < 1 := by
      simpa [Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_lt (mem_ball_zero_iff.mp hv)
    rcases abs_lt.mp h1 with ⟨hl, hr⟩
    refine ⟨stickUnitCell1 v, ?_, rfl⟩
    change 0 < (stickUnitCell1 v : ℝ) ∧ (stickUnitCell1 v : ℝ) < 1
    rw [stickUnitCell1_apply (Metric.ball_subset_closedBall hv)]
    exact ⟨by linarith, by linarith⟩
  map_target' z hz := by
    obtain ⟨t, ht, rfl⟩ := hz
    rw [WedgeAt.retractRight_inr, mem_ball_zero_iff, pi_norm_lt_iff zero_lt_one]
    intro k; fin_cases k
    rw [Real.norm_eq_abs, abs_lt]
    exact ⟨by linarith [ht.1], by linarith [ht.2]⟩
  left_inv' v hv := by
    ext k; fin_cases k
    rw [WedgeAt.retractRight_inr]
    change 2 * (stickUnitCell1 v : ℝ) - 1 = v 0
    rw [stickUnitCell1_apply (Metric.ball_subset_closedBall hv)]; ring
  right_inv' z hz := by
    obtain ⟨t, ht, rfl⟩ := hz
    rw [WedgeAt.retractRight_inr]
    congr 1; apply Subtype.ext
    have hv : (fun _ : Fin 1 ↦ 2 * (t : ℝ) - 1) ∈ Metric.closedBall (0 : Fin 1 → ℝ) 1 := by
      rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
      intro k; fin_cases k
      rw [Real.norm_eq_abs, abs_le]
      exact ⟨by linarith [ht.1], by linarith [ht.2]⟩
    rw [stickUnitCell1_apply hv]; ring

private lemma arcCellMap_image_closedBall (X : Type u) (x₀ : X) :
    arcCellMap X x₀ '' Metric.closedBall 0 1 =
      range (WedgeAt.inr (X := X) (x₀ := x₀) (y₀ := (0 : I))) := by
  ext z
  simp only [mem_image, mem_range]
  constructor
  · rintro ⟨v, _, rfl⟩; exact ⟨stickUnitCell1 v, rfl⟩
  · rintro ⟨t, rfl⟩
    let v : Fin 1 → ℝ := fun _ ↦ 2 * (t : ℝ) - 1
    have hv : v ∈ Metric.closedBall (0 : Fin 1 → ℝ) 1 := by
      rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
      intro k; fin_cases k
      rw [Real.norm_eq_abs, abs_le]
      exact ⟨by linarith [t.property.1], by linarith [t.property.2]⟩
    refine ⟨v, hv, ?_⟩
    change WedgeAt.inr (stickUnitCell1 v) = WedgeAt.inr t
    congr 1; apply Subtype.ext
    rw [stickUnitCell1_apply hv]; dsimp [v]; ring

private def stickCell (cwX : Topology.CWComplex (Set.univ : Set X)) : ℕ → Type u
  | 0 => cwX.cell 0 ⊕ PUnit
  | 1 => cwX.cell 1 ⊕ PUnit
  | n + 2 => cwX.cell (n + 2)

private def stickMapCell (cwX : Topology.CWComplex (Set.univ : Set X)) (x₀ : X) :
    (n : ℕ) → stickCell cwX n → PartialEquiv (Fin n → ℝ) (CWStick X x₀)
  | 0, Sum.inl i => liftCell cwX x₀ 0 i
  | 0, Sum.inr _ => tipCellMap X x₀
  | 1, Sum.inl i => liftCell cwX x₀ 1 i
  | 1, Sum.inr _ => arcCellMap X x₀
  | n + 2, i => liftCell cwX x₀ (n + 2) i

private lemma liftCell_disj_tip (cwX : Topology.CWComplex (Set.univ : Set X)) (x₀ : X)
    (n : ℕ) (i : cwX.cell n) :
    Disjoint (liftCell cwX x₀ n i '' Metric.ball 0 1)
      (tipCellMap X x₀ '' Metric.ball 0 1) := by
  rw [disjoint_left]
  rintro z ⟨v₁, _, rfl⟩ ⟨v₂, _, hEq⟩
  exact zero_ne_one (WedgeAt.inl_eq_inr_iff.mp hEq.symm).2.symm

private lemma liftCell_disj_arc (cwX : Topology.CWComplex (Set.univ : Set X)) (x₀ : X)
    (n : ℕ) (i : cwX.cell n) :
    Disjoint (liftCell cwX x₀ n i '' Metric.ball 0 1)
      (arcCellMap X x₀ '' Metric.ball 0 1) := by
  rw [disjoint_left]
  rintro z ⟨v₁, _, rfl⟩ ⟨v₂, hv₂, hEq⟩
  have h0 : stickUnitCell1 v₂ = 0 := (WedgeAt.inl_eq_inr_iff.mp hEq.symm).2
  obtain ⟨t, ht, htEq⟩ := (arcCellMap X x₀).map_source hv₂
  have h0t : t = 0 := WedgeAt.inr_injective (htEq.trans (congrArg WedgeAt.inr h0))
  have hpos : (0 : ℝ) < (t : ℝ) := ht.1
  rw [h0t] at hpos; norm_num at hpos

private lemma tipCell_disj_arc (X : Type u) (x₀ : X) :
    Disjoint (tipCellMap X x₀ '' Metric.ball 0 1)
      (arcCellMap X x₀ '' Metric.ball 0 1) := by
  rw [disjoint_left]
  rintro z ⟨v₁, _, rfl⟩ ⟨v₂, hv₂, hEq⟩
  obtain ⟨t, ht, htEq⟩ := (arcCellMap X x₀).map_source hv₂
  have h1t : t = 1 := WedgeAt.inr_injective (htEq.trans hEq)
  have hlt : (t : ℝ) < 1 := ht.2
  rw [h1t] at hlt; norm_num at hlt

private lemma liftCell_disj_lift (cwX : Topology.CWComplex (Set.univ : Set X)) (x₀ : X)
    (n₁ : ℕ) (i₁ : cwX.cell n₁) (n₂ : ℕ) (i₂ : cwX.cell n₂)
    (hne : (⟨n₁, i₁⟩ : Σ n, cwX.cell n) ≠ ⟨n₂, i₂⟩) :
    Disjoint (liftCell cwX x₀ n₁ i₁ '' Metric.ball 0 1)
      (liftCell cwX x₀ n₂ i₂ '' Metric.ball 0 1) := by
  rw [disjoint_left]
  rintro z ⟨v₁, hv₁, rfl⟩ ⟨v₂, hv₂, hEq⟩
  have hx := WedgeAt.inl_injective hEq
  exact Set.disjoint_left.mp (cwX.pairwiseDisjoint' (Set.mem_univ _) (Set.mem_univ _) hne)
    ⟨v₁, hv₁, rfl⟩ ⟨v₂, hv₂, hx⟩

@[instance_reducible]
private def cwStickCWComplex (cwX : Topology.CWComplex (Set.univ : Set X))
    (i₀ : cwX.cell 0) :
    Topology.CWComplex (Set.univ : Set (CWStick X (cwX.map 0 i₀ 0))) := by
  classical
  let x₀ : X := cwX.map 0 i₀ 0
  let hinjX : ∀ (n : ℕ) (i : cwX.cell n), stickCell cwX n := fun n i ↦ match n with
    | 0 => Sum.inl i
    | 1 => Sum.inl i
    | _ + 2 => i
  have hmap_injX : ∀ (n : ℕ) (i : cwX.cell n),
      stickMapCell cwX x₀ n (hinjX n i) = liftCell cwX x₀ n i := fun n i ↦ by
    match n with | 0 => rfl | 1 => rfl | _ + 2 => rfl
  have hcont_lift : ∀ (n : ℕ) (i : cwX.cell n),
      ContinuousOn (liftCell cwX x₀ n i) (Metric.closedBall 0 1) :=
    fun n i ↦ WedgeAt.continuous_inl.comp_continuousOn (cwX.continuousOn n i)
  have hcont_lift_symm : ∀ (n : ℕ) (i : cwX.cell n),
      ContinuousOn (liftCell cwX x₀ n i).symm (liftCell cwX x₀ n i).target :=
    fun n i ↦ (cwX.continuousOn_symm n i).comp WedgeAt.continuous_retractLeft.continuousOn
      fun z hz ↦ by obtain ⟨x, hx, rfl⟩ := hz; rwa [WedgeAt.retractLeft_inl]
  have hcont_arc : ContinuousOn (arcCellMap X x₀) (Metric.closedBall 0 1) :=
    (WedgeAt.continuous_inr.comp ((continuous_const.max (continuous_const.min
      (((continuous_apply 0).add continuous_const).div_const 2))).subtype_mk _)).continuousOn
  have hcont_arc_symm : ContinuousOn (arcCellMap X x₀).symm (arcCellMap X x₀).target :=
    (continuous_pi fun _ ↦
      (continuous_const.mul (continuous_subtypeVal.comp WedgeAt.continuous_retractRight)).sub
        continuous_const).continuousOn
  have hmaps_lift : ∀ (n : ℕ) (i : cwX.cell n),
      ∃ K : Π m, Finset (stickCell cwX m),
        MapsTo (liftCell cwX x₀ n i) (Metric.sphere 0 1)
          (⋃ (m < n) (j ∈ K m), stickMapCell cwX x₀ m j '' Metric.closedBall 0 1) := by
    intro n i
    obtain ⟨J, hJ⟩ := cwX.mapsTo' n i
    refine ⟨fun m ↦ (J m).image (hinjX m), fun v hv ↦ ?_⟩
    have hmem := hJ hv
    simp only [mem_iUnion, exists_prop] at hmem ⊢
    obtain ⟨m, hmn, j, hj, w, hw, hwm⟩ := hmem
    refine ⟨m, hmn, hinjX m j, Finset.mem_image_of_mem _ hj, ?_⟩
    rw [hmap_injX]
    exact ⟨w, hw, congrArg WedgeAt.inl hwm⟩
  exact Topology.CWComplex.mk
    (cell := stickCell cwX)
    (map := stickMapCell cwX x₀)
    (source_eq := fun n c ↦ by
      match n, c with
      | 0, Sum.inl _ => rfl | 0, Sum.inr _ => rfl
      | 1, Sum.inl _ => rfl | 1, Sum.inr _ => rfl | _ + 2, _ => rfl)
    (continuousOn := fun n c ↦ by
      match n, c with
      | 0, Sum.inl i => exact hcont_lift 0 i
      | 0, Sum.inr _ => exact continuousOn_const
      | 1, Sum.inl i => exact hcont_lift 1 i
      | 1, Sum.inr _ => exact hcont_arc
      | n + 2, i => exact hcont_lift (n + 2) i)
    (continuousOn_symm := fun n c ↦ by
      match n, c with
      | 0, Sum.inl i => exact hcont_lift_symm 0 i
      | 0, Sum.inr _ => exact continuousOn_const
      | 1, Sum.inl i => exact hcont_lift_symm 1 i
      | 1, Sum.inr _ => exact hcont_arc_symm
      | n + 2, i => exact hcont_lift_symm (n + 2) i)
    (pairwiseDisjoint' := by
      rintro ⟨n₁, c₁⟩ _ ⟨n₂, c₂⟩ _ hne
      match n₁, c₁, n₂, c₂ with
      | 0, Sum.inl i₁, 0, Sum.inl i₂ =>
        exact liftCell_disj_lift cwX x₀ 0 i₁ 0 i₂ (fun h ↦ hne (by
          have := eq_of_heq (Sigma.mk.inj_iff.mp h).2; subst this; rfl))
      | 0, Sum.inl i₁, 0, Sum.inr _ => exact liftCell_disj_tip cwX x₀ 0 i₁
      | 0, Sum.inr _, 0, Sum.inl i₂ => exact (liftCell_disj_tip cwX x₀ 0 i₂).symm
      | 0, Sum.inr PUnit.unit, 0, Sum.inr PUnit.unit => exact (hne rfl).elim
      | 0, Sum.inl i₁, 1, Sum.inl i₂ => exact liftCell_disj_lift cwX x₀ 0 i₁ 1 i₂ (by simp)
      | 0, Sum.inl i₁, 1, Sum.inr _ => exact liftCell_disj_arc cwX x₀ 0 i₁
      | 0, Sum.inr _, 1, Sum.inl i₂ => exact (liftCell_disj_tip cwX x₀ 1 i₂).symm
      | 0, Sum.inr _, 1, Sum.inr _ => exact tipCell_disj_arc X x₀
      | 0, Sum.inl i₁, m + 2, i₂ => exact liftCell_disj_lift cwX x₀ 0 i₁ (m + 2) i₂ (by rintro ⟨⟩)
      | 0, Sum.inr _, m + 2, i₂ => exact (liftCell_disj_tip cwX x₀ (m + 2) i₂).symm
      | 1, Sum.inl i₁, 0, Sum.inl i₂ => exact liftCell_disj_lift cwX x₀ 1 i₁ 0 i₂ (by simp)
      | 1, Sum.inl i₁, 0, Sum.inr _ => exact liftCell_disj_tip cwX x₀ 1 i₁
      | 1, Sum.inr _, 0, Sum.inl i₂ => exact (liftCell_disj_arc cwX x₀ 0 i₂).symm
      | 1, Sum.inr _, 0, Sum.inr _ => exact (tipCell_disj_arc X x₀).symm
      | 1, Sum.inl i₁, 1, Sum.inl i₂ =>
        exact liftCell_disj_lift cwX x₀ 1 i₁ 1 i₂ (fun h ↦ hne (by
          have := eq_of_heq (Sigma.mk.inj_iff.mp h).2; subst this; rfl))
      | 1, Sum.inl i₁, 1, Sum.inr _ => exact liftCell_disj_arc cwX x₀ 1 i₁
      | 1, Sum.inr _, 1, Sum.inl i₂ => exact (liftCell_disj_arc cwX x₀ 1 i₂).symm
      | 1, Sum.inr PUnit.unit, 1, Sum.inr PUnit.unit => exact (hne rfl).elim
      | 1, Sum.inl i₁, m + 2, i₂ => exact liftCell_disj_lift cwX x₀ 1 i₁ (m + 2) i₂ (by rintro ⟨⟩)
      | 1, Sum.inr _, m + 2, i₂ => exact (liftCell_disj_arc cwX x₀ (m + 2) i₂).symm
      | k + 2, i₁, 0, Sum.inl i₂ => exact liftCell_disj_lift cwX x₀ (k + 2) i₁ 0 i₂ (by rintro ⟨⟩)
      | k + 2, i₁, 0, Sum.inr _ => exact liftCell_disj_tip cwX x₀ (k + 2) i₁
      | k + 2, i₁, 1, Sum.inl i₂ => exact liftCell_disj_lift cwX x₀ (k + 2) i₁ 1 i₂ (by rintro ⟨⟩)
      | k + 2, i₁, 1, Sum.inr _ => exact liftCell_disj_arc cwX x₀ (k + 2) i₁
      | k + 2, i₁, m + 2, i₂ =>
        exact liftCell_disj_lift cwX x₀ (k + 2) i₁ (m + 2) i₂ (fun h ↦ hne (by
          obtain ⟨hkm, hi⟩ := Sigma.mk.inj_iff.mp h
          have hk : k = m := Nat.add_right_cancel hkm
          subst hk; cases hi; rfl)))
    (mapsTo' := fun n c ↦ by
      match n, c with
      | 0, Sum.inl i => exact hmaps_lift 0 i
      | 0, Sum.inr _ =>
        refine ⟨fun _ ↦ ∅, fun v hv ↦ ?_⟩
        rw [Metric.mem_sphere, dist_zero_right] at hv
        have : ‖v‖ = 0 := by simp [Pi.norm_def]
        linarith
      | 1, Sum.inl i => exact hmaps_lift 1 i
      | 1, Sum.inr _ =>
        let J : (m : ℕ) → Finset (stickCell cwX m)
          | 0 => {Sum.inl i₀, Sum.inr PUnit.unit}
          | _ + 1 => ∅
        refine ⟨J, fun v hv ↦ ?_⟩
        have hv1 := mem_sphere_zero_iff_norm.mp hv
        have h1 : |v 0| = 1 := le_antisymm
          (by simpa [Real.norm_eq_abs] using (norm_le_pi_norm v 0).trans_eq hv1)
          (by
            rw [← hv1]
            exact (pi_norm_le_iff_of_nonneg (abs_nonneg _)).mpr fun k ↦ by
              fin_cases k; simp [Real.norm_eq_abs])
        have hmem : v ∈ Metric.closedBall (0 : Fin 1 → ℝ) 1 := Metric.sphere_subset_closedBall hv
        refine Set.mem_iUnion₂.mpr ⟨0, Nat.zero_lt_one, ?_⟩
        rcases (abs_eq zero_le_one).mp h1 with hpos | hneg
        · refine Set.mem_iUnion₂.mpr
            ⟨Sum.inr PUnit.unit, Finset.mem_insert_of_mem (Finset.mem_singleton_self _),
              ⟨0, Metric.mem_closedBall_self zero_le_one, ?_⟩⟩
          change WedgeAt.inr 1 = WedgeAt.inr (stickUnitCell1 v)
          congr 1; apply Subtype.ext
          change (1 : ℝ) = (stickUnitCell1 v : ℝ)
          rw [stickUnitCell1_apply hmem, hpos]; norm_num
        · refine Set.mem_iUnion₂.mpr
            ⟨Sum.inl i₀, Finset.mem_insert_self _ _,
              ⟨0, Metric.mem_closedBall_self zero_le_one, ?_⟩⟩
          change WedgeAt.inl x₀ = WedgeAt.inr (stickUnitCell1 v)
          rw [WedgeAt.inl_base, ← WedgeAt.inr_base (X := X) (x₀ := x₀) (y₀ := (0 : I))]
          congr 1; apply Subtype.ext
          change (0 : ℝ) = (stickUnitCell1 v : ℝ)
          rw [stickUnitCell1_apply hmem, hneg]; norm_num
      | n + 2, i => exact hmaps_lift (n + 2) i)
    (closed' := fun A _ hA ↦ by
      rw [WedgeAt.isClosed_iff]
      constructor
      · refine cwX.closed' (WedgeAt.inl ⁻¹' A) (Set.subset_univ _) fun n i ↦ ?_
        have hEq : (WedgeAt.inl ⁻¹' A) ∩ cwX.map n i '' Metric.closedBall 0 1 =
            WedgeAt.inl ⁻¹' (A ∩ stickMapCell cwX x₀ n (hinjX n i) '' Metric.closedBall 0 1) := by
          ext x; rw [hmap_injX]
          simp only [mem_inter_iff, mem_preimage, mem_image, liftCell]
          exact ⟨fun ⟨hxA, v, hv, hxv⟩ ↦ ⟨hxA, v, hv, hxv ▸ rfl⟩,
            fun ⟨hxA, v, hv, hEq⟩ ↦ ⟨hxA, v, hv, WedgeAt.inl_injective hEq⟩⟩
        rw [hEq]
        exact (hA n (hinjX n i)).preimage WedgeAt.continuous_inl
      · have hEq : WedgeAt.inr ⁻¹' A =
            WedgeAt.inr ⁻¹'
              (A ∩ stickMapCell cwX x₀ 1 (Sum.inr PUnit.unit) '' Metric.closedBall 0 1) := by
          change WedgeAt.inr ⁻¹' A =
            WedgeAt.inr ⁻¹' (A ∩ arcCellMap X x₀ '' Metric.closedBall 0 1)
          rw [arcCellMap_image_closedBall]
          ext t; simp
        rw [hEq]
        exact (hA 1 (Sum.inr PUnit.unit)).preimage WedgeAt.continuous_inr)
    (union' := by
      ext z
      simp only [mem_iUnion, mem_univ, iff_true]
      cases z with
      | glue =>
        refine ⟨1, Sum.inr PUnit.unit, ?_⟩
        change WedgeAt.glue ∈ arcCellMap X x₀ '' Metric.closedBall 0 1
        rw [arcCellMap_image_closedBall]; exact ⟨0, WedgeAt.inr_base⟩
      | left x =>
        have hx : x.val ∈ ⋃ (n : ℕ) (i : cwX.cell n), cwX.map n i '' Metric.closedBall 0 1 := by
          rw [cwX.union']; trivial
        simp only [mem_iUnion] at hx
        obtain ⟨n, i, v, hv, hxv⟩ := hx
        refine ⟨n, hinjX n i, ?_⟩
        rw [hmap_injX]
        exact ⟨v, hv, by
          change WedgeAt.inl (cwX.map n i v) = WedgeAt.left x
          rw [hxv, WedgeAt.inl_of_ne x.property]⟩
      | right t =>
        refine ⟨1, Sum.inr PUnit.unit, ?_⟩
        change WedgeAt.right t ∈ arcCellMap X x₀ '' Metric.closedBall 0 1
        rw [arcCellMap_image_closedBall]; exact ⟨t.val, WedgeAt.inr_of_ne t.property⟩)

/-- Attaching sticks at two `0`-cells of a CW-complex yields a CW-complex. -/
theorem doubleStick_cwComplexSpace [T2Space X] (cwX : Topology.CWComplex (Set.univ : Set X))
    (i₀ i₁ : cwX.cell 0) :
    CWComplexSpace (DoubleStick X (cwX.map 0 i₀ 0) (cwX.map 0 i₁ 0)) := by
  have : T2Space (CWStick X (cwX.map 0 i₀ 0)) := cwStick_t2Space
  have : T2Space (DoubleStick X (cwX.map 0 i₀ 0) (cwX.map 0 i₁ 0)) := cwStick_t2Space
  let cw1 := cwStickCWComplex cwX i₀
  exact ⟨inferInstance, ⟨cwStickCWComplex cw1 (Sum.inl i₁)⟩⟩

end CWStickExplicit

/-! ### Part 4: Hemisphere CW structure on `EuclSphere n` with antipodal `0`-cells `±e₀` -/

section HemisphereCW

private def hemiSign (b : Bool) : ℝ := if b then 1 else -1

private lemma hemiSign_sq (b : Bool) : hemiSign b ^ 2 = 1 := by
  cases b <;> norm_num [hemiSign]

private lemma hemiSign_mul_self (b : Bool) : hemiSign b * hemiSign b = 1 := by
  cases b <;> norm_num [hemiSign]

/-- The positive `0`-th coordinate pole `(+1, 0, …, 0)` on `EuclSphere n`. -/
def euclSpherePolePos (n : ℕ) : EuclSphere n :=
  ⟨WithLp.toLp 2 (fun j : Fin (n + 1) ↦ if j.val = 0 then (1 : ℝ) else 0), by
    rw [euclSphere_mem_iff]
    rw [Finset.sum_eq_single (0 : Fin (n + 1))]
    · simp
    · intro j _ hj; simp [hj]
    · intro h; exact (h (Finset.mem_univ _)).elim⟩

/-- The negative `0`-th coordinate pole `(-1, 0, …, 0)` on `EuclSphere n`. -/
def euclSpherePoleNeg (n : ℕ) : EuclSphere n :=
  ⟨WithLp.toLp 2 (fun j : Fin (n + 1) ↦ if j.val = 0 then (-1 : ℝ) else 0), by
    rw [euclSphere_mem_iff]
    rw [Finset.sum_eq_single (0 : Fin (n + 1))]
    · simp
    · intro j _ hj; simp [hj]
    · intro h; exact (h (Finset.mem_univ _)).elim⟩

/-- Antipodal involution `x ↦ -x` on `EuclSphere n`. -/
def euclSphereAntipodal (n : ℕ) : EuclSphere n ≃ₜ EuclSphere n where
  toFun x := ⟨-x.val, by simp⟩
  invFun x := ⟨-x.val, by simp⟩
  left_inv x := Subtype.ext (neg_neg x.val)
  right_inv x := Subtype.ext (neg_neg x.val)
  continuous_toFun := continuous_subtypeVal.neg.subtype_mk _
  continuous_invFun := continuous_subtypeVal.neg.subtype_mk _

/-- `euclSphereAntipodal n` is an involution. -/
lemma euclSphereAntipodal_involutive (n : ℕ) (x : EuclSphere n) :
    euclSphereAntipodal n (euclSphereAntipodal n x) = x :=
  Subtype.ext (neg_neg x.val)

/-- `euclSphereAntipodal n` has no fixed points. -/
lemma euclSphereAntipodal_no_fixed (n : ℕ) (x : EuclSphere n) :
    euclSphereAntipodal n x ≠ x := by
  intro h
  have hv : -x.val = x.val := congrArg Subtype.val h
  have h0 : x.val = 0 := by
    have : x.val + x.val = 0 := by
      calc x.val + x.val = -x.val + x.val := by rw [hv]
        _ = 0 := neg_add_cancel _
    have h2 : (2 : ℝ) • x.val = 0 := by rwa [two_smul]
    exact (smul_eq_zero.1 h2).resolve_left (by norm_num)
  have h1 : ‖x.val‖ = 1 := mem_sphere_zero_iff_norm.1 x.property
  rw [h0, norm_zero] at h1
  norm_num at h1

/-- `euclSphereAntipodal n` sends `euclSpherePolePos n` to `euclSpherePoleNeg n`. -/
lemma euclSphereAntipodal_pos (n : ℕ) :
    euclSphereAntipodal n (euclSpherePolePos n) = euclSpherePoleNeg n := by
  apply Subtype.ext; ext j
  change -(if j.val = 0 then (1 : ℝ) else 0) = if j.val = 0 then (-1 : ℝ) else 0
  split_ifs <;> norm_num

/-- `euclSphereAntipodal n` sends `euclSpherePoleNeg n` to `euclSpherePolePos n`. -/
lemma euclSphereAntipodal_neg (n : ℕ) :
    euclSphereAntipodal n (euclSpherePoleNeg n) = euclSpherePolePos n := by
  apply Subtype.ext; ext j
  change -(if j.val = 0 then (-1 : ℝ) else 0) = if j.val = 0 then (1 : ℝ) else 0
  split_ifs <;> norm_num

private lemma eucl_norm_sq_eq_sum {k : ℕ} (w : EuclideanSpace ℝ (Fin k)) :
    ‖w‖ ^ 2 = ∑ i : Fin k, (w i) ^ 2 := by
  rw [EuclideanSpace.norm_eq, Real.sq_sqrt (Finset.sum_nonneg fun _ _ ↦ sq_nonneg _)]
  simp [Real.norm_eq_abs, sq_abs]

private def hemiClamp {k : ℕ} (v : Fin k → ℝ) : EuclideanSpace ℝ (Fin k) :=
  let w := boxToBallHomeomorph k v
  if ‖w‖ ≤ 1 then w else ‖w‖⁻¹ • w

private lemma hemiClamp_eq_of_mem {k : ℕ} {v : Fin k → ℝ} (hv : v ∈ Metric.closedBall 0 1) :
    hemiClamp v = boxToBallHomeomorph k v := by
  have hle : ‖boxToBallHomeomorph k v‖ ≤ 1 := by
    rw [boxToBallHomeomorph_norm]
    exact mem_closedBall_zero_iff.mp hv
  exact ite_eq_left hle

private lemma hemiClamp_norm_le_one {k : ℕ} (v : Fin k → ℝ) : ‖hemiClamp v‖ ≤ 1 := by
  dsimp only [hemiClamp]
  split_ifs with h
  · exact h
  · have hpos : 0 < ‖boxToBallHomeomorph k v‖ := lt_trans zero_lt_one (not_le.1 h)
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.2 hpos), inv_mul_cancel₀ hpos.ne']

private def hemiVec (n k : ℕ) (b : Bool) (v : Fin k → ℝ) :
    EuclideanSpace ℝ (Fin (n + 1)) :=
  let u := hemiClamp v
  WithLp.toLp 2 fun j : Fin (n + 1) ↦
    if hj : j.val < k then u ⟨j.val, hj⟩
    else if j.val = k then hemiSign b * Real.sqrt (1 - ‖u‖ ^ 2)
    else 0

private lemma hemiVec_mem_sphere (n k : ℕ) (hk : k ≤ n) (b : Bool) (v : Fin k → ℝ) :
    hemiVec n k b v ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1 := by
  rw [euclSphere_mem_iff]
  set u := hemiClamp v
  have hu1 : ‖u‖ ^ 2 ≤ 1 := by nlinarith [hemiClamp_norm_le_one v, norm_nonneg u]
  let kFin : Fin (n + 1) := ⟨k, Nat.lt_succ_of_le hk⟩
  have hsum_split :
      ∑ j : Fin (n + 1), (hemiVec n k b v j) ^ 2 =
        (∑ i : Fin k, (u i) ^ 2) + (hemiSign b * Real.sqrt (1 - ‖u‖ ^ 2)) ^ 2 := by
    have hsplit : ∑ j : Fin (n + 1), (hemiVec n k b v j) ^ 2 =
        (∑ j ∈ Finset.univ.filter (fun j : Fin (n + 1) ↦ j.val < k),
          (hemiVec n k b v j) ^ 2) +
        (∑ j ∈ Finset.univ.filter (fun j : Fin (n + 1) ↦ ¬j.val < k),
          (hemiVec n k b v j) ^ 2) := (Finset.sum_filter_add_sum_filter_not _ _ _).symm
    rw [hsplit]
    congr 1
    · refine Finset.sum_bij (fun (j : Fin (n + 1)) (hj : j ∈ Finset.univ.filter _) ↦
          (⟨j.val, (Finset.mem_filter.1 hj).2⟩ : Fin k))
        (fun _ _ ↦ Finset.mem_univ _)
        (fun j₁ _ j₂ _ h ↦ Fin.ext (Fin.mk.inj h))
        (fun i _ ↦ ⟨⟨i.val, by omega⟩, Finset.mem_filter.2 ⟨Finset.mem_univ _, i.isLt⟩, rfl⟩)
        (fun j hj ↦ by
          have hlt : j.val < k := (Finset.mem_filter.1 hj).2
          simp [hemiVec, u, hlt])
    · rw [Finset.sum_eq_single kFin]
      · simp [hemiVec, u, kFin]
      · intro j hj hne
        have hnot : ¬j.val < k := (Finset.mem_filter.1 hj).2
        have hneq : j.val ≠ k := fun h ↦ hne (Fin.ext h)
        simp [hemiVec, hnot, hneq]
      · intro h
        exact (h (Finset.mem_filter.2 ⟨Finset.mem_univ _, lt_irrefl k⟩)).elim
  rw [hsum_split, ← eucl_norm_sq_eq_sum u, mul_pow, hemiSign_sq, one_mul,
    Real.sq_sqrt (sub_nonneg.2 hu1)]
  ring

private def hemiCellMap (n k : ℕ) (hk : k ≤ n) (b : Bool) (v : Fin k → ℝ) : EuclSphere n :=
  ⟨hemiVec n k b v, hemiVec_mem_sphere n k hk b v⟩

private def hemiCellInv (n k : ℕ) (hk : k ≤ n) (x : EuclSphere n) : Fin k → ℝ :=
  (boxToBallHomeomorph k).symm
    (WithLp.toLp 2 (fun i : Fin k ↦ x.val ⟨i.val, by omega⟩))

private def hemiTarget (n k : ℕ) (hk : k ≤ n) (b : Bool) : Set (EuclSphere n) :=
  {x | (∀ j : Fin (n + 1), k < j.val → x.val j = 0) ∧
    0 < hemiSign b * x.val ⟨k, Nat.lt_succ_of_le hk⟩}

private lemma hemi_sum_le_eq (n k : ℕ) (hk : k ≤ n) (x : EuclSphere n)
    (hzero : ∀ j : Fin (n + 1), k < j.val → x.val j = 0) :
    (∑ i : Fin k, (x.val ⟨i.val, by omega⟩) ^ 2) + (x.val ⟨k, Nat.lt_succ_of_le hk⟩) ^ 2 = 1 := by
  have h1 := euclSphere_norm_sq x
  let kFin : Fin (n + 1) := ⟨k, Nat.lt_succ_of_le hk⟩
  have hsplit : ∑ j : Fin (n + 1), (x.val j) ^ 2 =
      (∑ j ∈ Finset.univ.filter (fun j : Fin (n + 1) ↦ j.val < k), (x.val j) ^ 2) +
      (∑ j ∈ Finset.univ.filter (fun j : Fin (n + 1) ↦ ¬j.val < k), (x.val j) ^ 2) :=
    (Finset.sum_filter_add_sum_filter_not _ _ _).symm
  rw [hsplit] at h1
  have hL : ∑ j ∈ Finset.univ.filter (fun j : Fin (n + 1) ↦ j.val < k), (x.val j) ^ 2 =
      ∑ i : Fin k, (x.val ⟨i.val, by omega⟩) ^ 2 := by
    refine Finset.sum_bij (fun (j : Fin (n + 1)) (hj : j ∈ Finset.univ.filter _) ↦
        (⟨j.val, (Finset.mem_filter.1 hj).2⟩ : Fin k))
      (fun _ _ ↦ Finset.mem_univ _)
      (fun j₁ _ j₂ _ h ↦ Fin.ext (Fin.mk.inj h))
      (fun i _ ↦ ⟨⟨i.val, by omega⟩, Finset.mem_filter.2 ⟨Finset.mem_univ _, i.isLt⟩, rfl⟩)
      (fun j _ ↦ rfl)
  have hR : ∑ j ∈ Finset.univ.filter (fun j : Fin (n + 1) ↦ ¬j.val < k), (x.val j) ^ 2 =
      (x.val kFin) ^ 2 := by
    rw [Finset.sum_eq_single kFin]
    · intro j hj hne
      have hnot : ¬j.val < k := (Finset.mem_filter.1 hj).2
      have hgt : k < j.val := lt_of_le_of_ne (not_lt.1 hnot) (fun h ↦ hne (Fin.ext h.symm))
      rw [hzero j hgt]; norm_num
    · intro h; exact (h (Finset.mem_filter.2 ⟨Finset.mem_univ _, lt_irrefl k⟩)).elim
  rw [hL, hR] at h1
  exact h1

private def hemiPartialEquiv (n k : ℕ) (hk : k ≤ n) (b : Bool) :
    PartialEquiv (Fin k → ℝ) (EuclSphere n) where
  toFun := hemiCellMap n k hk b
  invFun := hemiCellInv n k hk
  source := Metric.ball 0 1
  target := hemiTarget n k hk b
  map_source' v hv := by
    have hu : hemiClamp v = boxToBallHomeomorph k v :=
      hemiClamp_eq_of_mem (Metric.ball_subset_closedBall hv)
    have hlt : ‖boxToBallHomeomorph k v‖ < 1 := by
      rw [boxToBallHomeomorph_norm]; exact mem_ball_zero_iff.mp hv
    refine ⟨fun j hj ↦ ?_, ?_⟩
    · have h1 : ¬j.val < k := not_lt.2 (le_of_lt hj)
      have h2 : j.val ≠ k := ne_of_gt hj
      simp [hemiCellMap, hemiVec, h1, h2]
    · change 0 < hemiSign b * hemiVec n k b v ⟨k, Nat.lt_succ_of_le hk⟩
      have hnot : ¬k < k := lt_irrefl k
      simp only [hemiVec, hnot, ↓reduceDIte, ↓reduceIte, hu]
      rw [← mul_assoc, hemiSign_mul_self, one_mul]
      exact Real.sqrt_pos.2 (by nlinarith [norm_nonneg (boxToBallHomeomorph k v)])
  map_target' x hx := by
    rw [mem_ball_zero_iff, hemiCellInv, boxToBallHomeomorph_symm_norm]
    have hsq := hemi_sum_le_eq n k hk x hx.1
    have hpos : 0 < (x.val ⟨k, Nat.lt_succ_of_le hk⟩) ^ 2 := by
      have hne : x.val ⟨k, Nat.lt_succ_of_le hk⟩ ≠ 0 := by
        intro h0; have := hx.2; rw [h0, mul_zero] at this; exact lt_irrefl 0 this
      exact sq_pos_of_ne_zero hne
    have hnorm : ‖WithLp.toLp 2 (fun i : Fin k ↦ x.val ⟨i.val, by omega⟩)‖ ^ 2 < 1 := by
      rw [eucl_norm_sq_eq_sum]
      exact lt_of_lt_of_eq (lt_add_of_pos_right _ hpos) hsq
    nlinarith [norm_nonneg (WithLp.toLp 2 (fun i : Fin k ↦ x.val ⟨i.val, by omega⟩))]
  left_inv' v hv := by
    have hu : hemiClamp v = boxToBallHomeomorph k v :=
      hemiClamp_eq_of_mem (Metric.ball_subset_closedBall hv)
    dsimp only [hemiCellInv, hemiCellMap]
    have hEq : WithLp.toLp 2 (fun i : Fin k ↦ hemiVec n k b v ⟨i.val, by omega⟩) =
        boxToBallHomeomorph k v := by
      ext i
      simp [hemiVec, hu, i.isLt]
    rw [hEq, Homeomorph.symm_apply_apply]
  right_inv' x hx := by
    apply Subtype.ext; ext j
    let w : EuclideanSpace ℝ (Fin k) :=
      WithLp.toLp 2 (fun i : Fin k ↦ x.val ⟨i.val, by omega⟩)
    have hsq := hemi_sum_le_eq n k hk x hx.1
    have hw_sq : ‖w‖ ^ 2 = ∑ i : Fin k, (x.val ⟨i.val, by omega⟩) ^ 2 := eucl_norm_sq_eq_sum w
    have hw_le : ‖w‖ ≤ 1 := by
      have : ‖w‖ ^ 2 ≤ 1 := by nlinarith [sq_nonneg (x.val ⟨k, Nat.lt_succ_of_le hk⟩)]
      nlinarith [norm_nonneg w]
    have hcl : hemiClamp (hemiCellInv n k hk x) = w := by
      dsimp only [hemiClamp, hemiCellInv]
      rw [Homeomorph.apply_symm_apply, ite_eq_left hw_le]
    change hemiVec n k b (hemiCellInv n k hk x) j = x.val j
    dsimp only [hemiVec]
    rw [hcl]
    split_ifs with hlt heq
    · rfl
    · have hjEq : j = ⟨k, Nat.lt_succ_of_le hk⟩ := Fin.ext heq
      subst hjEq
      have h1 : 1 - ‖w‖ ^ 2 = (x.val ⟨k, Nat.lt_succ_of_le hk⟩) ^ 2 := by linarith
      rw [h1, Real.sqrt_sq_eq_abs]
      cases b
      · have hneg : x.val ⟨k, Nat.lt_succ_of_le hk⟩ < 0 := by
          have := hx.2; simp only [hemiSign, Bool.false_eq_true, ↓reduceIte] at this; linarith
        simp [hemiSign, abs_of_neg hneg]
      · have hpos : 0 < x.val ⟨k, Nat.lt_succ_of_le hk⟩ := by
          have := hx.2; simp only [hemiSign, ↓reduceIte] at this; linarith
        simp [hemiSign, abs_of_pos hpos]
    · exact (hx.1 j (by omega)).symm

private lemma hemiPartialEquiv_continuousOn (n k : ℕ) (hk : k ≤ n) (b : Bool) :
    ContinuousOn (hemiPartialEquiv n k hk b) (Metric.closedBall 0 1) := by
  have hval : ContinuousOn (fun v : Fin k → ℝ ↦ (hemiCellMap n k hk b v).val)
      (Metric.closedBall 0 1) := by
    let g : (Fin k → ℝ) → EuclideanSpace ℝ (Fin (n + 1)) := fun v ↦
      WithLp.toLp 2 fun j : Fin (n + 1) ↦
        if hj : j.val < k then boxToBallHomeomorph k v ⟨j.val, hj⟩
        else if j.val = k then hemiSign b * Real.sqrt (1 - ‖boxToBallHomeomorph k v‖ ^ 2)
        else 0
    have hg : Continuous g := by
      refine (PiLp.continuous_toLp 2 (fun _ : Fin (n + 1) ↦ ℝ)).comp (continuous_pi fun j ↦ ?_)
      split_ifs with hlt heq
      · exact (PiLp.continuous_apply 2 (fun _ : Fin k ↦ ℝ) ⟨j.val, hlt⟩).comp
          (boxToBallHomeomorph k).continuous
      · exact continuous_const.mul (Real.continuous_sqrt.comp
          (continuous_const.sub (((boxToBallHomeomorph k).continuous.norm).pow 2)))
      · exact continuous_const
    refine hg.continuousOn.congr fun v hv ↦ ?_
    ext j
    simp [hemiCellMap, hemiVec, hemiClamp_eq_of_mem hv, g]
  exact continuousOn_iff_continuous_domRestrict.2
    ((continuousOn_iff_continuous_domRestrict.1 hval).subtype_mk _)

private lemma hemiPartialEquiv_continuousOn_symm (n k : ℕ) (hk : k ≤ n) (b : Bool) :
    ContinuousOn (hemiPartialEquiv n k hk b).symm (hemiPartialEquiv n k hk b).target := by
  have hc : Continuous (hemiCellInv n k hk) :=
    (boxToBallHomeomorph k).symm.continuous.comp
      ((PiLp.continuous_toLp 2 (fun _ : Fin k ↦ ℝ)).comp (continuous_pi fun i ↦
        (PiLp.continuous_apply 2 (fun _ : Fin (n + 1) ↦ ℝ) ⟨i.val, by omega⟩).comp
          continuous_subtypeVal))
  exact hc.continuousOn

private abbrev hemiCell (n k : ℕ) : Type :=
  PLift (k ≤ n) × Bool

private def hemiMapCell (n : ℕ) (k : ℕ) (c : hemiCell n k) :
    PartialEquiv (Fin k → ℝ) (EuclSphere n) :=
  hemiPartialEquiv n k c.1.down c.2

private lemma hemi_exists_cell_mem (n : ℕ) (x : EuclSphere n) :
    ∃ (k : ℕ) (hk : k ≤ n) (b : Bool), x ∈ hemiTarget n k hk b := by
  let S : Finset (Fin (n + 1)) := Finset.univ.filter fun j ↦ x.val j ≠ 0
  have hSne : S.Nonempty := by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty] at h
    have h0 : ∀ j : Fin (n + 1), x.val j = 0 := fun j ↦ by
      by_contra hj
      have : j ∈ S := Finset.mem_filter.2 ⟨Finset.mem_univ _, hj⟩
      rw [h] at this; exact Finset.notMem_empty _ this
    have h1 := euclSphere_norm_sq x
    simp [h0] at h1
  let m : Fin (n + 1) := S.max' hSne
  have hm_ne : x.val m ≠ 0 := (Finset.mem_filter.1 (Finset.max'_mem S hSne)).2
  have hm_le : m.val ≤ n := Nat.lt_succ_iff.1 m.isLt
  have hzero : ∀ j : Fin (n + 1), m.val < j.val → x.val j = 0 := fun j hj ↦ by
    by_contra hne
    have hle : j ≤ m := Finset.le_max' S j (Finset.mem_filter.2 ⟨Finset.mem_univ _, hne⟩)
    exact not_le_of_gt hj hle
  rcases lt_or_gt_of_ne hm_ne with hneg | hpos
  · refine ⟨m.val, hm_le, false, hzero, ?_⟩
    simp only [hemiSign, Bool.false_eq_true, ↓reduceIte]; linarith
  · refine ⟨m.val, hm_le, true, hzero, ?_⟩
    simp only [hemiSign, ↓reduceIte]; linarith

@[instance_reducible]
private def euclSphereHemisphereCW (n : ℕ) :
    Topology.CWComplex (Set.univ : Set (EuclSphere n)) := by
  classical
  have hmem_open : ∀ (k : ℕ) (c : hemiCell n k),
      hemiMapCell n k c '' Metric.ball 0 1 = hemiTarget n k c.1.down c.2 := fun k c ↦
    (hemiPartialEquiv n k c.1.down c.2).image_source_eq_target
  have hunion : (⋃ (k : ℕ) (c : hemiCell n k),
      hemiMapCell n k c '' Metric.closedBall 0 1) = Set.univ := by
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨k, hk, b, hxt⟩ := hemi_exists_cell_mem n x
    have hxt' : x ∈ hemiMapCell n k (PLift.up hk, b) '' Metric.ball 0 1 := by
      rwa [hmem_open]
    obtain ⟨v, hv, rfl⟩ := hxt'
    exact ⟨k, (PLift.up hk, b), v, Metric.ball_subset_closedBall hv, rfl⟩
  exact Topology.CWComplex.mk
    (cell := hemiCell n)
    (map := hemiMapCell n)
    (source_eq := fun _ _ ↦ rfl)
    (continuousOn := fun k c ↦ hemiPartialEquiv_continuousOn n k c.1.down c.2)
    (continuousOn_symm := fun k c ↦ hemiPartialEquiv_continuousOn_symm n k c.1.down c.2)
    (pairwiseDisjoint' := by
      rintro ⟨k₁, c₁⟩ _ ⟨k₂, c₂⟩ _ hne
      change Disjoint (hemiMapCell n k₁ c₁ '' Metric.ball 0 1)
        (hemiMapCell n k₂ c₂ '' Metric.ball 0 1)
      rw [hmem_open, hmem_open, disjoint_left]
      intro x hx₁ hx₂
      have hkEq : k₁ = k₂ := by
        by_contra hkn
        rcases lt_or_gt_of_ne hkn with hlt | hgt
        · have hz := hx₁.1 ⟨k₂, Nat.lt_succ_of_le c₂.1.down⟩ hlt
          have := hx₂.2; rw [hz, mul_zero] at this; exact lt_irrefl 0 this
        · have hz := hx₂.1 ⟨k₁, Nat.lt_succ_of_le c₁.1.down⟩ hgt
          have := hx₁.2; rw [hz, mul_zero] at this; exact lt_irrefl 0 this
      subst hkEq
      rcases c₁ with ⟨⟨hk₁⟩, b₁⟩
      rcases c₂ with ⟨⟨hk₂⟩, b₂⟩
      have hbEq : b₁ = b₂ := by
        have h1 := hx₁.2; have h2 := hx₂.2
        cases b₁ <;> cases b₂ <;> simp only [hemiSign, Bool.false_eq_true, ↓reduceIte] at h1 h2
        · rfl
        · linarith
        · linarith
        · rfl
      subst hbEq
      exact hne rfl)
    (mapsTo' := fun k c ↦ by
      let J : (m : ℕ) → Finset (hemiCell n m) := fun m ↦
        if hm : m ≤ n then {(PLift.up hm, true), (PLift.up hm, false)} else ∅
      refine ⟨J, fun v hv ↦ ?_⟩
      set x := hemiCellMap n k c.1.down c.2 v
      have hv1 : ‖boxToBallHomeomorph k v‖ = 1 := by
        rw [boxToBallHomeomorph_norm]; exact mem_sphere_zero_iff_norm.mp hv
      have hu : hemiClamp v = boxToBallHomeomorph k v :=
        hemiClamp_eq_of_mem (Metric.sphere_subset_closedBall hv)
      have hxk_zero : ∀ j : Fin (n + 1), k ≤ j.val → x.val j = 0 := fun j hj ↦ by
        change hemiVec n k c.2 v j = 0
        dsimp only [hemiVec]
        have hnot : ¬j.val < k := not_lt.2 hj
        rw [dite_eq_right hnot]
        split_ifs with heq
        · rw [hu, hv1]; simp
        · rfl
      obtain ⟨m, hm, bm, hxm⟩ := hemi_exists_cell_mem n x
      have hmk : m < k := by
        by_contra hge
        have hz := hxk_zero ⟨m, Nat.lt_succ_of_le hm⟩ (not_lt.1 hge)
        have := hxm.2; rw [hz, mul_zero] at this; exact lt_irrefl 0 this
      have hxm' : x ∈ hemiMapCell n m (PLift.up hm, bm) '' Metric.ball 0 1 := by
        rwa [hmem_open]
      obtain ⟨w, hw, hwx⟩ := hxm'
      refine mem_iUnion₂.2 ⟨m, hmk, mem_iUnion₂.2 ⟨(PLift.up hm, bm), ?_, ?_⟩⟩
      · simp only [J, hm, ↓reduceDIte, Finset.mem_insert, Finset.mem_singleton]
        cases bm <;> simp
      · exact ⟨w, Metric.ball_subset_closedBall hw, hwx⟩)
    (closed' := fun A _ hA ↦ by
      let idx : Finset (Fin (n + 1) × Bool) := Finset.univ
      have hEq : A = ⋃ p ∈ idx,
          A ∩ hemiMapCell n p.1.val (PLift.up (Nat.lt_succ_iff.1 p.1.isLt), p.2) ''
            Metric.closedBall 0 1 := by
        ext x
        simp only [mem_iUnion, mem_inter_iff, exists_prop]
        constructor
        · intro hxA
          have hxU : x ∈ ⋃ (k : ℕ) (c : hemiCell n k),
              hemiMapCell n k c '' Metric.closedBall 0 1 := by rw [hunion]; trivial
          obtain ⟨k, hxc⟩ := mem_iUnion.1 hxU
          obtain ⟨⟨⟨hk⟩, b⟩, hxc⟩ := mem_iUnion.1 hxc
          exact ⟨(⟨k, Nat.lt_succ_of_le hk⟩, b), Finset.mem_univ _, hxA, hxc⟩
        · rintro ⟨_, _, hxA, _⟩; exact hxA
      rw [hEq]
      exact isClosed_biUnion_finset fun p _ ↦
        hA p.1.val (PLift.up (Nat.lt_succ_iff.1 p.1.isLt), p.2))
    (union' := hunion)

private lemma euclSphereHemisphereCW_zero_true (n : ℕ) :
    (euclSphereHemisphereCW n).map 0 (PLift.up (Nat.zero_le n), true) 0 =
      euclSpherePolePos n := by
  apply Subtype.ext; ext j
  change hemiVec n 0 true 0 j = if j.val = 0 then 1 else 0
  have h0 : ‖hemiClamp (0 : Fin 0 → ℝ)‖ = 0 := by
    rw [hemiClamp_eq_of_mem (Metric.mem_closedBall_self zero_le_one), boxToBallHomeomorph_norm]
    simp [Pi.norm_def]
  dsimp only [hemiVec, hemiSign]
  rw [h0]
  simp

private lemma euclSphereHemisphereCW_zero_false (n : ℕ) :
    (euclSphereHemisphereCW n).map 0 (PLift.up (Nat.zero_le n), false) 0 =
      euclSpherePoleNeg n := by
  apply Subtype.ext; ext j
  change hemiVec n 0 false 0 j = if j.val = 0 then -1 else 0
  have h0 : ‖hemiClamp (0 : Fin 0 → ℝ)‖ = 0 := by
    rw [hemiClamp_eq_of_mem (Metric.mem_closedBall_self zero_le_one), boxToBallHomeomorph_norm]
    simp [Pi.norm_def]
  dsimp only [hemiVec, hemiSign]
  rw [h0]
  simp

/-- `DoubleStick (EuclSphere n) (euclSpherePolePos n) (euclSpherePoleNeg n)` is a CW-complex. -/
theorem euclSphereDoubleStick_cwComplexSpace (n : ℕ) :
    CWComplexSpace
      (DoubleStick (EuclSphere n) (euclSpherePolePos n) (euclSpherePoleNeg n)) := by
  have h := doubleStick_cwComplexSpace (euclSphereHemisphereCW n)
    (PLift.up (Nat.zero_le n), true) (PLift.up (Nat.zero_le n), false)
  rwa [euclSphereHemisphereCW_zero_true, euclSphereHemisphereCW_zero_false] at h

end HemisphereCW

/-! ### Part 5: Concrete double-stick witnesses for `S³` and `S¹` -/

/-- `EuclSphere 3` with sticks attached at the antipodal poles `±e₀`. -/
abbrev Sphere3DoubleStick : Type :=
  DoubleStick (EuclSphere 3) (euclSpherePolePos 3) (euclSpherePoleNeg 3)

/-- `EuclSphere 1` with sticks attached at the antipodal poles `±e₀`. -/
abbrev Sphere1DoubleStick : Type :=
  DoubleStick (EuclSphere 1) (euclSpherePolePos 1) (euclSpherePoleNeg 1)

private instance : CompactSpace (EuclSphere 3) :=
  isCompact_iff_compactSpace.1 (isCompact_sphere _ _)

private instance : CompactSpace (EuclSphere 1) :=
  isCompact_iff_compactSpace.1 (isCompact_sphere _ _)

private instance : PathConnectedSpace (EuclSphere 3) := euclSphere_pathConnected 2

private instance : PathConnectedSpace (EuclSphere 1) := euclSphere_pathConnected 0

private instance : T2Space (CWStick (EuclSphere 3) (euclSpherePolePos 3)) := cwStick_t2Space

private instance : T2Space (CWStick (EuclSphere 1) (euclSpherePolePos 1)) := cwStick_t2Space

private instance : CompactSpace (CWStick (EuclSphere 3) (euclSpherePolePos 3)) :=
  cwStick_compactSpace

private instance : CompactSpace (CWStick (EuclSphere 1) (euclSpherePolePos 1)) :=
  cwStick_compactSpace

private instance : PathConnectedSpace (CWStick (EuclSphere 3) (euclSpherePolePos 3)) :=
  cwStick_pathConnectedSpace

private instance : PathConnectedSpace (CWStick (EuclSphere 1) (euclSpherePolePos 1)) :=
  cwStick_pathConnectedSpace

/-- `Sphere3DoubleStick` is compact. -/
theorem sphere3DoubleStick_compactSpace : CompactSpace Sphere3DoubleStick := cwStick_compactSpace

/-- `Sphere3DoubleStick` is preconnected. -/
theorem sphere3DoubleStick_preconnectedSpace : PreconnectedSpace Sphere3DoubleStick :=
  cwStick_connectedSpace.toPreconnectedSpace

/-- `Sphere3DoubleStick` is a CW-complex. -/
theorem sphere3DoubleStick_cwComplexSpace : CWComplexSpace Sphere3DoubleStick :=
  euclSphereDoubleStick_cwComplexSpace 3

/-- `Sphere3DoubleStick` is not aspherical (homotopy equivalent to `S³`). -/
theorem sphere3DoubleStick_not_aspherical : ¬AsphericalSpace Sphere3DoubleStick := by
  rw [cwStick_aspherical_iff, cwStick_aspherical_iff]
  intro h
  exact threeSphere_not_aspherical
    (asphericalSpace_of_homeomorph threeSphereHomeomorphEuclSphere3.symm)

/-- `Sphere3DoubleStick` has finite (trivial) fundamental group. -/
theorem sphere3DoubleStick_finiteFundamentalGroup :
    FiniteFundamentalGroupSpace Sphere3DoubleStick := by
  rw [cwStick_finiteFundamentalGroup_iff, cwStick_finiteFundamentalGroup_iff]
  have : FiniteFundamentalGroupSpace ThreeSphere := threeSphere_finiteFundamentalGroup
  exact finiteFundamentalGroupSpace_of_homeomorph threeSphereHomeomorphEuclSphere3

/-- `Sphere3DoubleStick` does not have the homeomorphism fixed-point property. -/
theorem sphere3DoubleStick_not_hfpp : ¬HomeomorphismFixedPointProperty Sphere3DoubleStick :=
  doubleStick_not_hfpp (euclSphereAntipodal 3) (euclSphereAntipodal_involutive 3)
    (euclSphereAntipodal_no_fixed 3) (euclSphereAntipodal_pos 3) (euclSphereAntipodal_neg 3)

/-- `Sphere3DoubleStick` is not homogeneous. -/
theorem sphere3DoubleStick_not_homogeneous : ¬HomogeneousSpace Sphere3DoubleStick :=
  cwStick_not_homogeneous_of_preconnected _

/-- `Sphere1DoubleStick` is compact. -/
theorem sphere1DoubleStick_compactSpace : CompactSpace Sphere1DoubleStick := cwStick_compactSpace

/-- `Sphere1DoubleStick` is preconnected. -/
theorem sphere1DoubleStick_preconnectedSpace : PreconnectedSpace Sphere1DoubleStick :=
  cwStick_connectedSpace.toPreconnectedSpace

/-- `Sphere1DoubleStick` is a CW-complex. -/
theorem sphere1DoubleStick_cwComplexSpace : CWComplexSpace Sphere1DoubleStick :=
  euclSphereDoubleStick_cwComplexSpace 1

/-- `Sphere1DoubleStick` has covering dimension at most `1`. -/
theorem sphere1DoubleStick_dimAtMostOne : DimAtMostOneSpace Sphere1DoubleStick := by
  have hS1 : CoveringDimLe (EuclSphere 1) 1 :=
    Homeomorph.coveringDimLe_of_homeomorph circleHomeomorphEuclSphereOne circle_coveringDimLe_one
  have h1 : CoveringDimLe (CWStick (EuclSphere 1) (euclSpherePolePos 1)) 1 :=
    (PolishSpaces.wedgeAt_coveringDimLe_iff isClosed_singleton isClosed_singleton 1).2
      ⟨hS1, unitInterval_coveringDimLe_one⟩
  exact ⟨(PolishSpaces.wedgeAt_coveringDimLe_iff isClosed_singleton isClosed_singleton 1).2
    ⟨h1, unitInterval_coveringDimLe_one⟩⟩

/-- `Sphere1DoubleStick` does not have the homeomorphism fixed-point property. -/
theorem sphere1DoubleStick_not_hfpp : ¬HomeomorphismFixedPointProperty Sphere1DoubleStick :=
  doubleStick_not_hfpp (euclSphereAntipodal 1) (euclSphereAntipodal_involutive 1)
    (euclSphereAntipodal_no_fixed 1) (euclSphereAntipodal_pos 1) (euclSphereAntipodal_neg 1)

/-- `Sphere1DoubleStick` is not homogeneous. -/
theorem sphere1DoubleStick_not_homogeneous : ¬HomogeneousSpace Sphere1DoubleStick :=
  cwStick_not_homogeneous_of_preconnected _

end TopologyByExample.OpenProblems.Solutions.Sweep30GDoubleStick
