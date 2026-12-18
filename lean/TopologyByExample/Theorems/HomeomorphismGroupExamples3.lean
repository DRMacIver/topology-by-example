/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin005
public import TopologyByExample.Spaces.SparseTwin052
public import TopologyByExample.Spaces.WheelWithoutHub
public import TopologyByExample.Theorems.TinyBundle021
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# Further failures of compact-open topological homeomorphism groups

This module provides reusable compact-open control lemmas for inversion and composition at the
identity, and proves that `WheelWithoutHub` does not have a compact-open topological homeomorphism
group (discontinuity of inversion at the identity via single-ray radial power homeomorphisms).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.HomeoGroups

namespace TopologyByExample

/-! ### Compact-open control helpers at the identity -/

/-- If `Homeo(X)` is a compact-open topological group on a Hausdorff space `X`, then continuity of
inversion at the identity yields a compact control set `K` and an open neighbourhood `V` of any
given point `x` such that every autohomeomorphism fixing `K` outside `V` and preserving `V` on
`K ∩ V` has inverse mapping `K₀` into `U₀`. -/
theorem exists_compactOpenControl_of_compactOpenHomeoGroup_symm {X : Type*} [TopologicalSpace X]
    [T2Space X] [hco : CompactOpenHomeoGroup X] (x : X) {K₀ U₀ : Set X}
    (hK₀ : IsCompact K₀) (hU₀ : IsOpen U₀) (hsub : K₀ ⊆ U₀) :
    ∃ K V : Set X, IsCompact K ∧ IsOpen V ∧ x ∈ V ∧
      ∀ h : X ≃ₜ X, (∀ y ∈ K, h y = y ∨ y ∈ V ∧ h y ∈ V) → MapsTo h.symm K₀ U₀ := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let W : Set (X ≃ₜ X) :=
    (fun h : X ≃ₜ X ↦ h.symm) ⁻¹'
      (Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f K₀ U₀})
  have hWo : IsOpen W :=
    ((ContinuousMap.isOpen_setOfPred_mapsTo hK₀ hU₀).preimage
      continuous_induced_dom).preimage hco.continuous_symm
  have hreflW : Homeomorph.refl X ∈ W := by
    intro y hy
    exact hsub hy
  rw [isOpen_induced_iff] at hWo
  obtain ⟨S, hSo, hSW⟩ := hWo
  have hreflS : (Homeomorph.refl X).toContinuousMap ∈ S := by
    rw [← hSW] at hreflW
    exact hreflW
  obtain ⟨K, V, hK, hV, hxV, hctrl⟩ := compactOpenControl x hSo hreflS
  refine ⟨K, V, hK, hV, hxV, fun h hh ↦ ?_⟩
  have hmem : h ∈ W := by
    rw [← hSW]
    exact hctrl h hh
  exact hmem

/-- If `Homeo(X)` is a compact-open topological group on a Hausdorff space `X`, then continuity of
composition at `(id, id)` yields a compact control set `K` and an open neighbourhood `V` of `x`
such that any two autohomeomorphisms controlled by `(K, V)` compose to keep `x` inside `U₀`. -/
theorem exists_compactOpenControl_of_compactOpenHomeoGroup_comp {X : Type*} [TopologicalSpace X]
    [T2Space X] [hco : CompactOpenHomeoGroup X] (x : X) {U₀ : Set X}
    (hU₀ : IsOpen U₀) (hxU₀ : x ∈ U₀) :
    ∃ K V : Set X, IsCompact K ∧ IsOpen V ∧ x ∈ V ∧
      ∀ h₁ h₂ : X ≃ₜ X,
        (∀ y ∈ K, h₁ y = y ∨ y ∈ V ∧ h₁ y ∈ V) →
        (∀ y ∈ K, h₂ y = y ∨ y ∈ V ∧ h₂ y ∈ V) →
        h₂ (h₁ x) ∈ U₀ := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let W : Set ((X ≃ₜ X) × (X ≃ₜ X)) :=
    (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) ⁻¹'
      (Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f {x} U₀})
  have hWo : IsOpen W :=
    ((ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hU₀).preimage
      continuous_induced_dom).preimage hco.continuous_comp
  have hreflW : (Homeomorph.refl X, Homeomorph.refl X) ∈ W := by
    intro y hy
    simpa only [Homeomorph.toContinuousMap_trans, Homeomorph.toContinuousMap_refl,
        ContinuousMap.comp_id, mem_singleton_iff.mp hy, ContinuousMap.id_apply] using hxU₀
  obtain ⟨A, B, hAo, hBo, hA, hB, hAB⟩ := isOpen_prod_iff.mp hWo _ _ hreflW
  rw [isOpen_induced_iff] at hAo hBo
  obtain ⟨SA, hSAo, hSAW⟩ := hAo
  obtain ⟨SB, hSBo, hSBW⟩ := hBo
  have hreflA : (Homeomorph.refl X).toContinuousMap ∈ SA := by rw [← hSAW] at hA; exact hA
  have hreflB : (Homeomorph.refl X).toContinuousMap ∈ SB := by rw [← hSBW] at hB; exact hB
  obtain ⟨K₁, V₁, hK₁, hV₁, hxV₁, hctrl₁⟩ := compactOpenControl x hSAo hreflA
  obtain ⟨K₂, V₂, hK₂, hV₂, hxV₂, hctrl₂⟩ := compactOpenControl x hSBo hreflB
  refine ⟨K₁ ∪ K₂, V₁ ∩ V₂, hK₁.union hK₂, hV₁.inter hV₂, ⟨hxV₁, hxV₂⟩, fun h₁ h₂ hh₁ hh₂ ↦ ?_⟩
  have h₁A : h₁ ∈ A := by
    rw [← hSAW]
    exact hctrl₁ h₁ fun y hy ↦ (hh₁ y (.inl hy)).imp_right fun h ↦ ⟨h.1.1, h.2.1⟩
  have h₂B : h₂ ∈ B := by
    rw [← hSBW]
    exact hctrl₂ h₂ fun y hy ↦ (hh₂ y (.inr hy)).imp_right fun h ↦ ⟨h.1.2, h.2.2⟩
  have hmem : (h₁, h₂) ∈ W := hAB ⟨h₁A, h₂B⟩
  exact hmem (mem_singleton x)

/-! ### `WheelWithoutHub` does not have a compact-open topological homeomorphism group -/

namespace WheelWithoutHubHomeo

open WheelWithoutHub

private lemma norm_val_pos (z : WheelWithoutHub) : 0 < ‖val z‖ := z.property.1

private lemma norm_val_le_one (z : WheelWithoutHub) : ‖val z‖ ≤ 1 := z.property.2

private lemma mem_radialInterval_iff {u : ℂ} (hu : ‖u‖ = 1) {a b : ℝ} (ha : 0 ≤ a)
    {z : WheelWithoutHub} :
    z ∈ radialInterval u a b ↔ a < ‖val z‖ ∧ ‖val z‖ < b ∧ val z = ‖val z‖ • u := by
  constructor
  · rintro ⟨r, har, hrb, hval⟩
    have hrpos : 0 < r := lt_of_le_of_lt ha har
    have hnorm : ‖val z‖ = r := by
      rw [hval, Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_of_nonneg hrpos.le,
        hu, mul_one]
    exact ⟨hnorm ▸ har, hnorm ▸ hrb, hnorm ▸ hval⟩
  · rintro ⟨ha', hb', hval⟩
    exact ⟨‖val z‖, ha', hb', hval⟩

private lemma radialInterval_disjoint_of_ne {u w : ℂ} (hu : ‖u‖ = 1) (hw : ‖w‖ = 1)
    (hne : u ≠ w) {a b c d : ℝ} (ha : 0 ≤ a) (hc : 0 ≤ c) :
    Disjoint (radialInterval u a b) (radialInterval w c d) := by
  rw [Set.disjoint_left]
  intro z hzu hzw
  have h1 := ((mem_radialInterval_iff hu ha).mp hzu).2.2
  have h2 := ((mem_radialInterval_iff hw hc).mp hzw).2.2
  have hpos : (‖val z‖ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (norm_val_pos z).ne'
  rw [Complex.real_smul] at h1 h2
  exact hne (mul_left_cancel₀ hpos (h1.symm.trans h2))

private lemma exists_ball_subset_of_isOpen_norm_eq_one {V : Set WheelWithoutHub} (hVo : IsOpen V)
    {z : WheelWithoutHub} (hzV : z ∈ V) (hz1 : ‖val z‖ = 1) :
    ∃ ε > 0, val ⁻¹' Metric.ball (val z) ε ⊆ V := by
  have hgen : GenerateOpen
      ({U | ∃ W : Set ℂ, IsOpen W ∧ U = val ⁻¹' W} ∪
        {U | ∃ u : ℂ, ∃ a b : ℝ, ‖u‖ = 1 ∧ 0 ≤ a ∧ b ≤ 1 ∧ U = radialInterval u a b}) V := hVo
  clear hVo
  revert hzV
  induction hgen with
  | basic s hs =>
    intro hzV
    rcases hs with ⟨W, hWo, rfl⟩ | ⟨u, a, b, hu, ha, hb, rfl⟩
    · obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hWo (val z) hzV
      exact ⟨ε, hε, fun y hy ↦ hsub hy⟩
    · exfalso
      have hlt := ((mem_radialInterval_iff hu ha).mp hzV).2.1
      linarith
  | univ => intro _; exact ⟨1, zero_lt_one, fun _ _ ↦ trivial⟩
  | inter s t _ _ ihs iht =>
    intro hzV
    obtain ⟨ε₁, hε₁, hs₁⟩ := ihs hzV.1
    obtain ⟨ε₂, hε₂, hs₂⟩ := iht hzV.2
    exact ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun y hy ↦
      ⟨hs₁ (Metric.ball_subset_ball (min_le_left _ _) hy),
       hs₂ (Metric.ball_subset_ball (min_le_right _ _) hy)⟩⟩
  | sUnion T _ ih =>
    intro hzV
    obtain ⟨s, hsT, hzs⟩ := mem_sUnion.mp hzV
    obtain ⟨ε, hε, hsub⟩ := ih s hsT hzs
    exact ⟨ε, hε, fun y hy ↦ mem_sUnion_of_mem (hsub hy) hsT⟩

private lemma tendsto_of_norm_eq_one {p : ℕ → WheelWithoutHub} {z : WheelWithoutHub}
    (hz1 : ‖val z‖ = 1) (ht : Tendsto (fun n ↦ val (p n)) atTop (𝓝 (val z))) :
    Tendsto p atTop (𝓝 z) := by
  rw [tendsto_nhds]
  intro V hVo hzV
  obtain ⟨ε, hε, hsub⟩ := exists_ball_subset_of_isOpen_norm_eq_one hVo hzV hz1
  filter_upwards [ht (Metric.ball_mem_nhds (val z) hε)] with n hn
  exact hsub hn

/-- Apply `r ↦ r ^ α` on the single open ray `radialInterval w 0 1`, fixing all other points. -/
private noncomputable def rayPowerFun (w : ℂ) (hw : ‖w‖ = 1) (α : ℝ) (hα : 0 < α)
    (z : WheelWithoutHub) : WheelWithoutHub := by
  classical
  exact if hz : z ∈ radialInterval w 0 1 then
    ⟨(‖val z‖ ^ α) • w, by
      have hpos : 0 < ‖val z‖ := norm_val_pos z
      have hlt : ‖val z‖ < 1 := ((mem_radialInterval_iff hw le_rfl).mp hz).2.1
      have hpow_pos : 0 < ‖val z‖ ^ α := Real.rpow_pos_of_pos hpos α
      have hpow_lt : ‖val z‖ ^ α < 1 := Real.rpow_lt_one hpos.le hlt hα
      rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_of_nonneg hpow_pos.le,
        hw, mul_one]
      exact ⟨hpow_pos, hpow_lt.le⟩⟩
  else z

private lemma rayPowerFun_of_mem {w : ℂ} (hw : ‖w‖ = 1) {α : ℝ} (hα : 0 < α)
    {z : WheelWithoutHub} (hz : z ∈ radialInterval w 0 1) :
    val (rayPowerFun w hw α hα z) = (‖val z‖ ^ α) • w := by
  classical
  simp only [val, rayPowerFun, hz, ↓reduceDIte, Complex.real_smul]

private lemma rayPowerFun_of_notMem {w : ℂ} (hw : ‖w‖ = 1) {α : ℝ} (hα : 0 < α)
    {z : WheelWithoutHub} (hz : z ∉ radialInterval w 0 1) :
    rayPowerFun w hw α hα z = z := by
  classical
  simp only [rayPowerFun, hz, ↓reduceDIte]

private lemma rayPowerFun_mem_radialInterval {w : ℂ} (hw : ‖w‖ = 1) {α : ℝ} (hα : 0 < α)
    {z : WheelWithoutHub} :
    rayPowerFun w hw α hα z ∈ radialInterval w 0 1 ↔ z ∈ radialInterval w 0 1 := by
  by_cases hz : z ∈ radialInterval w 0 1
  · simp only [hz, iff_true]
    have hpos : 0 < ‖val z‖ := norm_val_pos z
    have hlt : ‖val z‖ < 1 := ((mem_radialInterval_iff hw le_rfl).mp hz).2.1
    exact ⟨‖val z‖ ^ α, Real.rpow_pos_of_pos hpos α, Real.rpow_lt_one hpos.le hlt hα,
      rayPowerFun_of_mem hw hα hz⟩
  · simp only [rayPowerFun_of_notMem hw hα hz, hz]

private lemma rayPowerFun_comp {w : ℂ} (hw : ‖w‖ = 1) {α : ℝ} (hα : 0 < α)
    (z : WheelWithoutHub) :
    rayPowerFun w hw α⁻¹ (inv_pos.mpr hα) (rayPowerFun w hw α hα z) = z := by
  by_cases hz : z ∈ radialInterval w 0 1
  · have hz' : rayPowerFun w hw α hα z ∈ radialInterval w 0 1 :=
      (rayPowerFun_mem_radialInterval hw hα).mpr hz
    apply val_injective
    rw [rayPowerFun_of_mem hw (inv_pos.mpr hα) hz', rayPowerFun_of_mem hw hα hz]
    have hpos : 0 < ‖val z‖ := norm_val_pos z
    have hpow_pos : 0 < ‖val z‖ ^ α := Real.rpow_pos_of_pos hpos α
    have hnorm : ‖(‖val z‖ ^ α) • w‖ = ‖val z‖ ^ α := by
      rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_of_nonneg hpow_pos.le,
        hw, mul_one]
    rw [hnorm, ← Real.rpow_mul hpos.le, mul_inv_cancel₀ hα.ne', Real.rpow_one]
    exact ((mem_radialInterval_iff hw le_rfl).mp hz).2.2.symm
  · have hz' : rayPowerFun w hw α hα z ∉ radialInterval w 0 1 := by
      rwa [rayPowerFun_mem_radialInterval hw hα]
    rw [rayPowerFun_of_notMem hw (inv_pos.mpr hα) hz', rayPowerFun_of_notMem hw hα hz]

private lemma continuous_val_rayPowerFun {w : ℂ} (hw : ‖w‖ = 1) {α : ℝ} (hα : 0 < α) :
    Continuous (fun z ↦ val (rayPowerFun w hw α hα z)) := by
  rw [continuous_iff_continuousAt]
  intro z
  by_cases hz : z ∈ radialInterval w 0 1
  · have heq : (fun y ↦ val (rayPowerFun w hw α hα y)) =ᶠ[𝓝 z]
        (fun y ↦ (‖val y‖ ^ α) • w) := by
      filter_upwards [(isOpen_radialInterval hw le_rfl le_rfl).mem_nhds hz] with y hy
      exact rayPowerFun_of_mem hw hα hy
    refine ContinuousAt.congr ?_ heq.symm
    have hcont : ContinuousAt (fun y : WheelWithoutHub ↦ ‖val y‖ ^ α) z :=
      ContinuousAt.comp (f := fun y : WheelWithoutHub ↦ ‖val y‖)
        (Real.continuousAt_rpow_const (‖val z‖) α (Or.inl (norm_val_pos z).ne'))
        (continuous_norm.comp continuous_val).continuousAt
    exact hcont.smul continuousAt_const
  · by_cases hlt : ‖val z‖ < 1
    · let u : ℂ := (‖val z‖⁻¹ : ℝ) • val z
      have hu : ‖u‖ = 1 := by
        simp only [Complex.real_smul, Complex.ofReal_inv, Complex.norm_mul, norm_inv,
            Complex.norm_real, norm_norm, inv_mul_cancel₀ (norm_val_pos z).ne', u]
      have hzu : z ∈ radialInterval u 0 1 := by
        refine ⟨‖val z‖, norm_val_pos z, hlt, ?_⟩
        simp only [u, Complex.real_smul, ← mul_assoc, ← Complex.ofReal_mul,
          mul_inv_cancel₀ (norm_val_pos z).ne', Complex.ofReal_one, one_mul]
      have huw : u ≠ w := by
        intro heq
        exact hz (heq ▸ hzu)
      have heq : (fun y ↦ val (rayPowerFun w hw α hα y)) =ᶠ[𝓝 z] val := by
        filter_upwards [(isOpen_radialInterval hu le_rfl le_rfl).mem_nhds hzu] with y hy
        have hyw : y ∉ radialInterval w 0 1 :=
          Set.disjoint_left.mp (radialInterval_disjoint_of_ne hu hw huw le_rfl le_rfl) hy
        rw [rayPowerFun_of_notMem hw hα hyw]
      exact continuous_val.continuousAt.congr heq.symm
    · have hz1 : ‖val z‖ = 1 := le_antisymm (norm_val_le_one z) (not_lt.mp hlt)
      by_cases hzw : val z = w
      · rw [ContinuousAt, rayPowerFun_of_notMem hw hα hz, hzw, Metric.tendsto_nhds]
        intro δ hδ
        have hcont1 : ContinuousAt (fun r : ℝ ↦ r ^ α) 1 :=
          Real.continuousAt_rpow_const 1 α (Or.inl one_ne_zero)
        obtain ⟨η₀, hη₀, hη₀sub⟩ := Metric.continuousAt_iff.mp hcont1 δ hδ
        let η : ℝ := min (min η₀ (1 / 2)) δ
        have hη : 0 < η := lt_min (lt_min hη₀ (by norm_num)) hδ
        have hmem : val ⁻¹' Metric.ball w η ∈ 𝓝 z :=
          (isOpen_preimage_val Metric.isOpen_ball).mem_nhds (by simp [hzw, hη])
        filter_upwards [hmem] with y hy
        by_cases hyw : y ∈ radialInterval w 0 1
        · rw [rayPowerFun_of_mem hw hα hyw]
          have hdist : ‖val y - w‖ < η := by simpa only [mem_preimage, Metric.mem_ball,
              dist_eq_norm] using hy
          have hdiff : |‖val y‖ - 1| < η := by
            have h1 : |‖val y‖ - ‖w‖| ≤ ‖val y - w‖ := abs_norm_sub_norm_le (val y) w
            rw [hw] at h1
            exact lt_of_le_of_lt h1 hdist
          have hpow : |‖val y‖ ^ α - 1| < δ := by
            have h := hη₀sub (show dist ‖val y‖ 1 < η₀ by
              rw [Real.dist_eq]
              exact lt_of_lt_of_le hdiff ((min_le_left _ _).trans (min_le_left _ _)))
            simpa only [gt_iff_lt, Real.one_rpow, Real.dist_eq] using h
          have heq' : (‖val y‖ ^ α) • w - w = (‖val y‖ ^ α - 1) • w := by
            rw [sub_smul, one_smul]
          rw [dist_eq_norm, heq', Complex.real_smul, norm_mul, Complex.norm_real,
            Real.norm_eq_abs, hw, mul_one]
          exact hpow
        · rw [rayPowerFun_of_notMem hw hα hyw]
          exact lt_of_lt_of_le (Metric.mem_ball.mp hy) (min_le_right _ _)
      · -- `‖val z‖ = 1` and `val z ≠ w`: `val z` stays away from the closed segment `[0, 1] • w`.
        let seg : Set ℂ := (fun r : ℝ ↦ r • w) '' Icc (0 : ℝ) 1
        have hseg_closed : IsClosed seg :=
          (isCompact_Icc.image
            (continuous_id.smul continuous_const : Continuous fun r : ℝ ↦ r • w)).isClosed
        have hz_not_seg : val z ∉ seg := by
          rintro ⟨r, hr, hval⟩
          dsimp only at hval
          have hnorm : ‖r • w‖ = r := by
            rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_of_nonneg hr.1,
              hw, mul_one]
          have hr1 : r = 1 := by rw [← hnorm, hval, hz1]
          rw [hr1, one_smul] at hval
          exact hzw hval.symm
        have heq : (fun y ↦ val (rayPowerFun w hw α hα y)) =ᶠ[𝓝 z] val := by
          filter_upwards [(isOpen_preimage_val hseg_closed.isOpen_compl).mem_nhds hz_not_seg]
            with y hy
          have hyw : y ∉ radialInterval w 0 1 := by
            intro hyw
            obtain ⟨r, hr0, hr1, hval⟩ := hyw
            exact hy ⟨r, ⟨hr0.le, hr1.le⟩, hval.symm⟩
          rw [rayPowerFun_of_notMem hw hα hyw]
        exact continuous_val.continuousAt.congr heq.symm

private lemma continuous_rayPowerFun {w : ℂ} (hw : ‖w‖ = 1) {α : ℝ} (hα : 0 < α) :
    Continuous (rayPowerFun w hw α hα) := by
  rw [continuous_generateFrom_iff]
  rintro U (⟨W, hWo, rfl⟩ | ⟨u, a, b, hu, ha, hb, rfl⟩)
  · exact hWo.preimage (continuous_val_rayPowerFun hw hα)
  · by_cases hb0 : b ≤ 0
    · have hempty : radialInterval u a b = ∅ := by
        ext z
        simp only [mem_empty_iff_false, iff_false]
        rintro ⟨r, har, hrb, _⟩
        linarith
      rw [hempty, preimage_empty]
      exact isOpen_empty
    · push Not at hb0
      by_cases huw : u = w
      · subst huw
        have hpre : rayPowerFun u hu α hα ⁻¹' radialInterval u a b =
            radialInterval u (a ^ α⁻¹) (b ^ α⁻¹) := by
          ext z
          simp only [mem_preimage]
          by_cases hz : z ∈ radialInterval u 0 1
          · rw [mem_radialInterval_iff hu ha, rayPowerFun_of_mem hu hα hz]
            have hpos : 0 < ‖val z‖ := norm_val_pos z
            have hpow_pos : 0 < ‖val z‖ ^ α := Real.rpow_pos_of_pos hpos α
            have hnorm : ‖(‖val z‖ ^ α) • u‖ = ‖val z‖ ^ α := by
              rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_of_nonneg hpow_pos.le,
                hu, mul_one]
            rw [hnorm, mem_radialInterval_iff hu (Real.rpow_nonneg ha _)]
            have hzval := ((mem_radialInterval_iff hu le_rfl).mp hz).2.2
            have h1 : a < ‖val z‖ ^ α ↔ a ^ α⁻¹ < ‖val z‖ := by
              by_cases ha0 : a = 0
              · subst ha0
                simp only [hpow_pos, Real.zero_rpow (inv_pos.mpr hα).ne', hpos]
              · have hapos : 0 < a := lt_of_le_of_ne ha (Ne.symm ha0)
                constructor
                · intro h
                  have := Real.rpow_lt_rpow hapos.le h (inv_pos.mpr hα)
                  rwa [← Real.rpow_mul hpos.le, mul_inv_cancel₀ hα.ne', Real.rpow_one] at this
                · intro h
                  have := Real.rpow_lt_rpow (Real.rpow_nonneg hapos.le _) h hα
                  rwa [← Real.rpow_mul hapos.le, inv_mul_cancel₀ hα.ne', Real.rpow_one] at this
            have h2 : ‖val z‖ ^ α < b ↔ ‖val z‖ < b ^ α⁻¹ := by
              constructor
              · intro h
                have := Real.rpow_lt_rpow hpow_pos.le h (inv_pos.mpr hα)
                rwa [← Real.rpow_mul hpos.le, mul_inv_cancel₀ hα.ne', Real.rpow_one] at this
              · intro h
                have := Real.rpow_lt_rpow hpos.le h hα
                rwa [← Real.rpow_mul hb0.le, inv_mul_cancel₀ hα.ne', Real.rpow_one] at this
            exact ⟨fun ⟨h', h'', _⟩ ↦ ⟨h1.mp h', h2.mp h'', hzval⟩,
              fun ⟨h', h'', _⟩ ↦ ⟨h1.mpr h', h2.mpr h'', rfl⟩⟩
          · rw [rayPowerFun_of_notMem hu hα hz]
            have hnot1 : z ∉ radialInterval u a b := fun h ↦
              hz ⟨‖val z‖, norm_val_pos z,
                lt_of_lt_of_le ((mem_radialInterval_iff hu ha).mp h).2.1 hb,
                ((mem_radialInterval_iff hu ha).mp h).2.2⟩
            have hnot2 : z ∉ radialInterval u (a ^ α⁻¹) (b ^ α⁻¹) := fun h ↦
              hz ⟨‖val z‖, norm_val_pos z,
                lt_of_lt_of_le ((mem_radialInterval_iff hu (Real.rpow_nonneg ha _)).mp h).2.1
                  (Real.rpow_le_one hb0.le hb (inv_pos.mpr hα).le),
                ((mem_radialInterval_iff hu (Real.rpow_nonneg ha _)).mp h).2.2⟩
            exact iff_of_false hnot1 hnot2
        rw [hpre]
        exact isOpen_radialInterval hu (Real.rpow_nonneg ha _)
          (Real.rpow_le_one hb0.le hb (inv_pos.mpr hα).le)
      · have hpre : rayPowerFun w hw α hα ⁻¹' radialInterval u a b = radialInterval u a b := by
          ext z
          simp only [mem_preimage]
          by_cases hz : z ∈ radialInterval w 0 1
          · have hz' : rayPowerFun w hw α hα z ∈ radialInterval w 0 1 :=
              (rayPowerFun_mem_radialInterval hw hα).mpr hz
            have hdisj := radialInterval_disjoint_of_ne (b := b) (d := 1) hu hw huw ha le_rfl
            exact iff_of_false (Set.disjoint_right.mp hdisj hz') (Set.disjoint_right.mp hdisj hz)
          · rw [rayPowerFun_of_notMem hw hα hz]
        rw [hpre]
        exact isOpen_radialInterval hu ha hb

private noncomputable def rayPowerHomeo (w : ℂ) (hw : ‖w‖ = 1) (α : ℝ) (hα : 0 < α) :
    WheelWithoutHub ≃ₜ WheelWithoutHub where
  toFun := rayPowerFun w hw α hα
  invFun := rayPowerFun w hw α⁻¹ (inv_pos.mpr hα)
  left_inv := rayPowerFun_comp hw hα
  right_inv z := by
    have h := rayPowerFun_comp hw (inv_pos.mpr hα) z
    simpa only [inv_inv] using h
  continuous_toFun := continuous_rayPowerFun hw hα
  continuous_invFun := continuous_rayPowerFun hw (inv_pos.mpr hα)

end WheelWithoutHubHomeo

open WheelWithoutHub WheelWithoutHubHomeo in
/-- `WheelWithoutHub` does not have a compact-open topological homeomorphism group: inversion is
discontinuous at the identity because single-ray radial power homeomorphisms can stay arbitrarily
close to the identity on any compact set while pulling a convergent sequence near `1` down to
radius `1 / 4`. -/
theorem wheelWithoutHub_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup WheelWithoutHub := by
  intro hco
  let x₁ : WheelWithoutHub := ⟨1, by norm_num⟩
  have hx₁_norm : ‖val x₁‖ = 1 := by simp only [val, norm_one, x₁]
  let θ : ℕ → ℝ := fun n ↦ 1 / ((n : ℝ) + 3)
  let u : ℕ → ℂ := fun n ↦ Complex.exp ((θ n : ℂ) * Complex.I)
  have hu_norm : ∀ n, ‖u n‖ = 1 := fun n ↦ by
    simp only [Complex.norm_exp_ofReal_mul_I, u]
  have hu_inj : Function.Injective u := by
    intro m n hmn
    have hre : Real.cos (θ m) = Real.cos (θ n) := by
      have h := congrArg Complex.re hmn
      simpa [u, Complex.exp_ofReal_mul_I_re] using h
    have hθm : θ m ∈ Icc (0 : ℝ) Real.pi := by
      refine ⟨by positivity, ?_⟩
      have h1 : θ m ≤ 1 / 3 := by
        dsimp only [θ]
        exact one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) m])
      linarith [Real.two_le_pi]
    have hθn : θ n ∈ Icc (0 : ℝ) Real.pi := by
      refine ⟨by positivity, ?_⟩
      have h1 : θ n ≤ 1 / 3 := by
        dsimp only [θ]
        exact one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) n])
      linarith [Real.two_le_pi]
    have hθeq : θ m = θ n := Real.injOn_cos hθm hθn hre
    dsimp only [θ] at hθeq
    have hcast : (m : ℝ) = (n : ℝ) := by
      have h1 : (m : ℝ) + 3 = (n : ℝ) + 3 := inv_injective (by simpa [one_div] using hθeq)
      linarith
    exact Nat.cast_injective hcast
  let r : ℕ → ℝ := fun n ↦ 1 - θ n
  have hr_bounds : ∀ n, 2 / 3 ≤ r n ∧ r n < 1 := fun n ↦ by
    have hpos : 0 < θ n := by dsimp only [θ]; positivity
    have hle : θ n ≤ 1 / 3 := by
      dsimp only [θ]
      exact one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) n])
    exact ⟨by dsimp only [r]; linarith, by dsimp only [r]; linarith⟩
  let p : ℕ → WheelWithoutHub := fun n ↦ ⟨(r n) • u n, by
    have hpos : 0 < r n := lt_of_lt_of_le (by norm_num) (hr_bounds n).1
    rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_of_nonneg hpos.le,
      hu_norm n, mul_one]
    exact ⟨hpos, (hr_bounds n).2.le⟩⟩
  have hθ_tendsto : Tendsto θ atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
  have hu_tendsto : Tendsto u atTop (𝓝 1) := by
    have h1 : Tendsto (fun n ↦ (θ n : ℂ) * Complex.I) atTop (𝓝 0) := by
      simpa using (Complex.continuous_ofReal.continuousAt.tendsto.comp hθ_tendsto).mul
        tendsto_const_nhds
    have h2 : Tendsto (fun n ↦ Complex.exp ((θ n : ℂ) * Complex.I)) atTop (𝓝 (Complex.exp 0)) :=
      Complex.continuous_exp.continuousAt.tendsto.comp h1
    simpa only [Complex.exp_zero] using h2
  have hp_tendsto : Tendsto p atTop (𝓝 x₁) := by
    refine tendsto_of_norm_eq_one hx₁_norm ?_
    have hr_t : Tendsto r atTop (𝓝 1) := by
      simpa [r] using tendsto_const_nhds.sub hθ_tendsto
    have hmul := hr_t.smul hu_tendsto
    simpa [p, val, x₁, one_smul] using hmul
  let K₀ : Set WheelWithoutHub := insert x₁ (range p)
  have hK₀ : IsCompact K₀ := hp_tendsto.isCompact_insert_range
  let U₀ : Set WheelWithoutHub := val ⁻¹' {z : ℂ | 1 / 2 < ‖z‖}
  have hU₀ : IsOpen U₀ := isOpen_preimage_val (isOpen_lt continuous_const continuous_norm)
  have hK₀U₀ : K₀ ⊆ U₀ := by
    rintro z (rfl | ⟨n, rfl⟩)
    · change (1 / 2 : ℝ) < ‖val x₁‖
      rw [hx₁_norm]; norm_num
    · change (1 / 2 : ℝ) < ‖(r n) • u n‖
      have hpos : 0 < r n := lt_of_lt_of_le (by norm_num) (hr_bounds n).1
      rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_of_nonneg hpos.le,
        hu_norm n, mul_one]
      linarith [(hr_bounds n).1]
  obtain ⟨K, V, hK, hV, hx₁V, hctrl⟩ :=
    exists_compactOpenControl_of_compactOpenHomeoGroup_symm x₁ hK₀ hU₀ hK₀U₀
  obtain ⟨ε₀, hε₀, hball⟩ := exists_ball_subset_of_isOpen_norm_eq_one hV hx₁V hx₁_norm
  let ε : ℝ := min ε₀ (1 / 2)
  have hε : 0 < ε := lt_min hε₀ (by norm_num)
  let K' : Set WheelWithoutHub := K ∩ val ⁻¹' {z : ℂ | ‖z‖ ≤ 1 - ε / 4}
  have hK' : IsCompact K' :=
    hK.inter_right ((isClosed_le continuous_norm continuous_const).preimage continuous_val)
  -- Cover `K'` by open rays `radialInterval w 0 1` for unit vectors `w`.
  let S_unit : Set ℂ := {w : ℂ | ‖w‖ = 1}
  have hcov : K' ⊆ ⋃ w ∈ S_unit, radialInterval w 0 1 := by
    intro z hz
    have hpos : 0 < ‖val z‖ := norm_val_pos z
    have hlt : ‖val z‖ < 1 := by
      have hle : ‖val z‖ ≤ 1 - ε / 4 := hz.2
      linarith
    let w : ℂ := (‖val z‖⁻¹ : ℝ) • val z
    have hw : ‖w‖ = 1 := by
      simp only [Complex.real_smul, Complex.ofReal_inv, Complex.norm_mul, norm_inv,
          Complex.norm_real, norm_norm, inv_mul_cancel₀ hpos.ne', w]
    refine mem_iUnion₂.mpr ⟨w, hw, ‖val z‖, hpos, hlt, ?_⟩
    simp only [w, Complex.real_smul, ← mul_assoc, ← Complex.ofReal_mul,
      mul_inv_cancel₀ hpos.ne', Complex.ofReal_one, one_mul]
  obtain ⟨F, hFsub, hFfin, hFcov⟩ := hK'.elim_finite_subcover_image
    (fun w hw ↦ isOpen_radialInterval hw le_rfl le_rfl) hcov
  -- Since `u` is injective and `u n → 1`, `θ n → 0`, pick `n` avoiding `F` and close to `1`.
  have hev_avoid : ∀ᶠ n in atTop, u n ∉ F := by
    have hfin : (u ⁻¹' F).Finite := hFfin.preimage hu_inj.injOn
    obtain ⟨N, hN⟩ := hfin.bddAbove.imp fun N hN ↦ fun n hn hmem ↦
      not_lt_of_ge (hN hmem) hn
    exact Filter.eventually_atTop.mpr ⟨N + 1, fun n hn ↦ hN n (by omega)⟩
  have hev_u : ∀ᶠ n in atTop, ‖u n - 1‖ < ε / 4 := by
    filter_upwards [hu_tendsto (Metric.ball_mem_nhds 1 (by positivity : 0 < ε / 4))] with n hn
    simpa only [mem_preimage, Metric.mem_ball, dist_eq_norm] using hn
  have hev_θ : ∀ᶠ n in atTop, θ n < ε / 4 :=
    hθ_tendsto (Iio_mem_nhds (by positivity : 0 < ε / 4))
  obtain ⟨n, hnF, hnu, hnθ⟩ := (hev_avoid.and (hev_u.and hev_θ)).exists
  -- On ray `u n`, every point of `K` has norm `> 1 - ε / 4`.
  have hK_ray : ∀ y ∈ K, y ∈ radialInterval (u n) 0 1 → 1 - ε / 4 < ‖val y‖ := by
    intro y hyK hyray
    by_contra hle
    push Not at hle
    have hyK' : y ∈ K' := ⟨hyK, hle⟩
    obtain ⟨w, hwF, hyw⟩ := mem_iUnion₂.mp (hFcov hyK')
    have hw : ‖w‖ = 1 := hFsub hwF
    have hne : u n ≠ w := fun h ↦ hnF (h ▸ hwF)
    exact Set.disjoint_left.mp (radialInterval_disjoint_of_ne (hu_norm n) hw hne le_rfl le_rfl)
      hyray hyw
  -- Choose `α ∈ (0, 1)` so that `(1 / 4) ^ α = r n`.
  have hrn_pos : 0 < r n := lt_of_lt_of_le (by norm_num) (hr_bounds n).1
  have hrn_lt1 : r n < 1 := (hr_bounds n).2
  have hlog_rn_neg : Real.log (r n) < 0 := Real.log_neg hrn_pos hrn_lt1
  have hlog_q_neg : Real.log (1 / 4 : ℝ) < 0 := Real.log_neg (by norm_num) (by norm_num)
  have hlog_lt : Real.log (1 / 4 : ℝ) < Real.log (r n) :=
    Real.log_lt_log (by norm_num) (by linarith [(hr_bounds n).1])
  let α : ℝ := Real.log (r n) / Real.log (1 / 4 : ℝ)
  have hα_pos : 0 < α := div_pos_of_neg_of_neg hlog_rn_neg hlog_q_neg
  have hα_lt1 : α < 1 := (div_lt_one_of_neg hlog_q_neg).mpr hlog_lt
  let h : WheelWithoutHub ≃ₜ WheelWithoutHub := rayPowerHomeo (u n) (hu_norm n) α hα_pos
  have hmaps : MapsTo h.symm K₀ U₀ := by
    refine hctrl h fun y hyK ↦ ?_
    by_cases hyray : y ∈ radialInterval (u n) 0 1
    · right
      have hy_gt : 1 - ε / 4 < ‖val y‖ := hK_ray y hyK hyray
      have hy_lt1 : ‖val y‖ < 1 := ((mem_radialInterval_iff (hu_norm n) le_rfl).mp hyray).2.1
      have hy_val : val y = ‖val y‖ • u n :=
        ((mem_radialInterval_iff (hu_norm n) le_rfl).mp hyray).2.2
      have hpow_gt : ‖val y‖ < ‖val y‖ ^ α := by
        simpa [Real.rpow_one] using
          Real.rpow_lt_rpow_of_exponent_gt (norm_val_pos y) hy_lt1 hα_lt1
      have hpow_lt1 : ‖val y‖ ^ α < 1 := Real.rpow_lt_one (norm_val_pos y).le hy_lt1 hα_pos
      have hy_in_ball : val y ∈ Metric.ball (1 : ℂ) ε₀ := by
        rw [Metric.mem_ball, dist_eq_norm, hy_val]
        calc ‖‖val y‖ • u n - 1‖
            = ‖(‖val y‖ - 1) • u n + (u n - 1)‖ := by rw [sub_smul, one_smul]; ring_nf
          _ ≤ ‖(‖val y‖ - 1) • u n‖ + ‖u n - 1‖ := norm_add_le _ _
          _ = |‖val y‖ - 1| + ‖u n - 1‖ := by
              rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_eq_abs, hu_norm n,
                mul_one]
          _ < ε / 4 + ε / 4 := by
              have habs : |‖val y‖ - 1| = 1 - ‖val y‖ := by
                rw [abs_of_neg (by linarith)]; linarith
              linarith
          _ ≤ ε₀ := by linarith [min_le_left ε₀ (1 / 2 : ℝ)]
      have hhy_in_ball : val (h y) ∈ Metric.ball (1 : ℂ) ε₀ := by
        rw [Metric.mem_ball, dist_eq_norm]
        change ‖val (rayPowerFun (u n) (hu_norm n) α hα_pos y) - 1‖ < ε₀
        rw [rayPowerFun_of_mem (hu_norm n) hα_pos hyray]
        calc ‖(‖val y‖ ^ α) • u n - 1‖
            = ‖(‖val y‖ ^ α - 1) • u n + (u n - 1)‖ := by rw [sub_smul, one_smul]; ring_nf
          _ ≤ ‖(‖val y‖ ^ α - 1) • u n‖ + ‖u n - 1‖ := norm_add_le _ _
          _ = |‖val y‖ ^ α - 1| + ‖u n - 1‖ := by
              rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_eq_abs, hu_norm n,
                mul_one]
          _ < ε / 4 + ε / 4 := by
              have habs : |‖val y‖ ^ α - 1| = 1 - ‖val y‖ ^ α := by
                rw [abs_of_neg (by linarith)]; linarith
              linarith
          _ ≤ ε₀ := by linarith [min_le_left ε₀ (1 / 2 : ℝ)]
      exact ⟨hball hy_in_ball, hball hhy_in_ball⟩
    · left
      exact rayPowerFun_of_notMem (hu_norm n) hα_pos hyray
  -- Yet `h.symm (p n)` has norm `1 / 4 ≤ 1 / 2`, contradicting `hmaps`.
  have hpn_K₀ : p n ∈ K₀ := Or.inr ⟨n, rfl⟩
  have hsymm_mem : h.symm (p n) ∈ U₀ := hmaps hpn_K₀
  let q : WheelWithoutHub := ⟨(1 / 4 : ℝ) • u n, by
    rw [Complex.real_smul, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by norm_num),
      hu_norm n, mul_one]
    norm_num⟩
  have hq_ray : q ∈ radialInterval (u n) 0 1 := ⟨1 / 4, by norm_num, by norm_num, rfl⟩
  have hq_norm : ‖val q‖ = 1 / 4 := by
    simp only [val, one_div, Complex.real_smul, Complex.ofReal_inv, Complex.ofReal_ofNat,
        Complex.norm_mul, norm_inv, Complex.norm_ofNat, hu_norm n, mul_one, q]
  have hhq : h q = p n := by
    apply val_injective
    change val (rayPowerFun (u n) (hu_norm n) α hα_pos q) = (r n) • u n
    rw [rayPowerFun_of_mem (hu_norm n) hα_pos hq_ray, hq_norm]
    have hpow : (1 / 4 : ℝ) ^ α = r n := by
      rw [Real.rpow_def_of_pos (by norm_num : (0 : ℝ) < 1 / 4)]
      dsimp only [α]
      rw [mul_div_cancel₀ _ hlog_q_neg.ne, Real.exp_log hrn_pos]
    rw [hpow]
  have hsymm_eq : h.symm (p n) = q := by
    rw [← hhq, Homeomorph.symm_apply_apply]
  rw [hsymm_eq] at hsymm_mem
  have hgt : (1 / 2 : ℝ) < ‖val q‖ := hsymm_mem
  linarith [hq_norm]

/-! ### `TopologistsSineCurve` does not have a compact-open topological homeomorphism group -/

namespace TopologistsSineCurveHomeo

/-- Piecewise-linear autohomeomorphism of `ℝ` supported on `[u, w]` mapping `v ↦ v'`. -/
private noncomputable def bumpFun (u v w v' : ℝ) (x : ℝ) : ℝ :=
  if x ≤ u then x
  else if x ≤ v then u + (v' - u) / (v - u) * (x - u)
  else if x ≤ w then v' + (w - v') / (w - v) * (x - v)
  else x

private lemma bumpFun_of_le {u v w v' x : ℝ} (hx : x ≤ u) : bumpFun u v w v' x = x := by
  simp only [bumpFun, hx, ↓reduceIte]

private lemma bumpFun_of_ge {u v w v' x : ℝ} (huv : u < v) (hvw : v < w) (hx : w ≤ x) :
    bumpFun u v w v' x = x := by
  rcases eq_or_lt_of_le hx with rfl | hlt
  · have h1 : ¬ w ≤ u := not_le.mpr (huv.trans hvw)
    have h2 : ¬ w ≤ v := not_le.mpr hvw
    simp only [bumpFun, h1, h2, le_rfl, ↓reduceIte]
    have hne : w - v ≠ 0 := sub_ne_zero.mpr hvw.ne'
    field_simp [hne]
    ring
  · have h1 : ¬ x ≤ u := not_le.mpr ((huv.trans hvw).trans hlt)
    have h2 : ¬ x ≤ v := not_le.mpr (hvw.trans hlt)
    have h3 : ¬ x ≤ w := not_le.mpr hlt
    simp only [bumpFun, h1, ↓reduceIte, h2, h3]

private lemma bumpFun_at_mid {u v w v' : ℝ} (huv : u < v) : bumpFun u v w v' v = v' := by
  have h1 : ¬ v ≤ u := not_le.mpr huv
  simp only [bumpFun, h1, le_rfl, ↓reduceIte]
  have hne : v - u ≠ 0 := sub_ne_zero.mpr huv.ne'
  field_simp [hne]
  ring

private lemma continuous_bumpFun {u v w v' : ℝ} (huv : u < v) (hvw : v < w) :
    Continuous (bumpFun u v w v') := by
  unfold bumpFun
  have hne1 : v - u ≠ 0 := sub_ne_zero.mpr huv.ne'
  have hne2 : w - v ≠ 0 := sub_ne_zero.mpr hvw.ne'
  have hc3 : Continuous (fun x : ℝ ↦
      if x ≤ w then v' + (w - v') / (w - v) * (x - v) else x) := by
    refine Continuous.if_le
      (continuous_const.add (continuous_const.mul (continuous_id.sub continuous_const)))
      continuous_id continuous_id continuous_const fun x hx ↦ ?_
    subst hx
    field_simp [hne2]
    ring
  have hc2 : Continuous (fun x : ℝ ↦
      if x ≤ v then u + (v' - u) / (v - u) * (x - u)
      else if x ≤ w then v' + (w - v') / (w - v) * (x - v) else x) := by
    refine Continuous.if_le
      (continuous_const.add (continuous_const.mul (continuous_id.sub continuous_const)))
      hc3 continuous_id continuous_const fun x hx ↦ ?_
    subst hx
    simp only [hvw.le, ↓reduceIte]
    field_simp [hne1]
    ring
  refine Continuous.if_le continuous_id hc2 continuous_id continuous_const fun x hx ↦ ?_
  subst hx
  simp only [huv.le, ↓reduceIte]
  ring

private lemma bumpFun_comp {u v w v' : ℝ} (huv : u < v) (hvw : v < w)
    (huv' : u < v') (hv'w : v' < w) (x : ℝ) :
    bumpFun u v' w v (bumpFun u v w v' x) = x := by
  have h1pos : 0 < v - u := sub_pos.mpr huv
  have h2pos : 0 < w - v := sub_pos.mpr hvw
  have h1'pos : 0 < v' - u := sub_pos.mpr huv'
  have h2'pos : 0 < w - v' := sub_pos.mpr hv'w
  by_cases hxu : x ≤ u
  · rw [bumpFun_of_le hxu, bumpFun_of_le hxu]
  · push Not at hxu
    by_cases hxv : x ≤ v
    · have hfx : bumpFun u v w v' x = u + (v' - u) / (v - u) * (x - u) := by
        simp only [bumpFun, not_le.mpr hxu, ↓reduceIte, hxv]
      rw [hfx]
      have hgt : u < u + (v' - u) / (v - u) * (x - u) := by
        have : 0 < (v' - u) / (v - u) * (x - u) := mul_pos (div_pos h1'pos h1pos) (sub_pos.mpr hxu)
        linarith
      have hle : u + (v' - u) / (v - u) * (x - u) ≤ v' := by
        have hratio : (x - u) / (v - u) ≤ 1 := (div_le_one h1pos).mpr (by linarith)
        have : (v' - u) / (v - u) * (x - u) = (v' - u) * ((x - u) / (v - u)) := by ring
        nlinarith
      simp only [bumpFun, not_le.mpr hgt, hle, ↓reduceIte]
      field_simp [h1pos.ne', h1'pos.ne']
      ring
    · push Not at hxv
      by_cases hxw : x ≤ w
      · have hfx : bumpFun u v w v' x = v' + (w - v') / (w - v) * (x - v) := by
          simp only [bumpFun, not_le.mpr (hxu), ↓reduceIte, not_le.mpr hxv, hxw]
        rw [hfx]
        have hgt1 : v' < v' + (w - v') / (w - v) * (x - v) := by
          have : 0 < (w - v') / (w - v) * (x - v) :=
            mul_pos (div_pos h2'pos h2pos) (sub_pos.mpr hxv)
          linarith
        have hgt0 : u < v' + (w - v') / (w - v) * (x - v) := huv'.trans hgt1
        have hle : v' + (w - v') / (w - v) * (x - v) ≤ w := by
          have hratio : (x - v) / (w - v) ≤ 1 := (div_le_one h2pos).mpr (by linarith)
          have : (w - v') / (w - v) * (x - v) = (w - v') * ((x - v) / (w - v)) := by ring
          nlinarith
        simp only [bumpFun, not_le.mpr hgt0, not_le.mpr hgt1, hle, ↓reduceIte]
        field_simp [h2pos.ne', h2'pos.ne']
        ring
      · push Not at hxw
        rw [bumpFun_of_ge huv hvw hxw.le, bumpFun_of_ge huv' hv'w hxw.le]

private lemma strictMono_bumpFun {u v w v' : ℝ} (huv : u < v) (hvw : v < w)
    (huv' : u < v') (hv'w : v' < w) : StrictMono (bumpFun u v w v') := by
  have h1pos : 0 < v - u := sub_pos.mpr huv
  have h2pos : 0 < w - v := sub_pos.mpr hvw
  have h1'pos : 0 < v' - u := sub_pos.mpr huv'
  have h2'pos : 0 < w - v' := sub_pos.mpr hv'w
  have hslope1 : 0 < (v' - u) / (v - u) := div_pos h1'pos h1pos
  have hslope2 : 0 < (w - v') / (w - v) := div_pos h2'pos h2pos
  have hmem1 : ∀ {x}, u < x → x ≤ v → u < bumpFun u v w v' x ∧ bumpFun u v w v' x ≤ v' := by
    intro x hux hxv
    have hfx : bumpFun u v w v' x = u + (v' - u) / (v - u) * (x - u) := by
      simp only [bumpFun, not_le.mpr hux, ↓reduceIte, hxv]
    rw [hfx]
    refine ⟨by nlinarith, ?_⟩
    have hratio : (x - u) / (v - u) ≤ 1 := (div_le_one h1pos).mpr (by linarith)
    have : (v' - u) / (v - u) * (x - u) = (v' - u) * ((x - u) / (v - u)) := by ring
    nlinarith
  have hmem2 : ∀ {x}, v < x → x ≤ w → v' < bumpFun u v w v' x ∧ bumpFun u v w v' x ≤ w := by
    intro x hvx hxw
    have hfx : bumpFun u v w v' x = v' + (w - v') / (w - v) * (x - v) := by
      simp only [bumpFun, not_le.mpr (huv.trans hvx), ↓reduceIte, not_le.mpr hvx, hxw]
    rw [hfx]
    refine ⟨by nlinarith, ?_⟩
    have hratio : (x - v) / (w - v) ≤ 1 := (div_le_one h2pos).mpr (by linarith)
    have : (w - v') / (w - v) * (x - v) = (w - v') * ((x - v) / (w - v)) := by ring
    nlinarith
  intro x y hxy
  by_cases hxu : x ≤ u
  · rw [bumpFun_of_le hxu]
    by_cases hyu : y ≤ u
    · rw [bumpFun_of_le hyu]; exact hxy
    · push Not at hyu
      by_cases hyv : y ≤ v
      · exact lt_of_le_of_lt hxu (hmem1 hyu hyv).1
      · push Not at hyv
        by_cases hyw : y ≤ w
        · exact lt_of_le_of_lt (hxu.trans huv'.le) (hmem2 hyv hyw).1
        · push Not at hyw
          rw [bumpFun_of_ge huv hvw hyw.le]; exact hxy
  · push Not at hxu
    by_cases hxv : x ≤ v
    · by_cases hyv : y ≤ v
      · simp only [bumpFun, not_le.mpr hxu, hxv, not_le.mpr (hxu.trans hxy), hyv, ↓reduceIte]
        nlinarith
      · push Not at hyv
        by_cases hyw : y ≤ w
        · exact lt_of_le_of_lt (hmem1 hxu hxv).2 (hmem2 hyv hyw).1
        · push Not at hyw
          rw [bumpFun_of_ge huv hvw hyw.le]
          exact lt_of_le_of_lt ((hmem1 hxu hxv).2.trans hv'w.le) hyw
    · push Not at hxv
      by_cases hxw : x ≤ w
      · by_cases hyw : y ≤ w
        · simp only [bumpFun, not_le.mpr hxu, not_le.mpr hxv, hxw,
            not_le.mpr (hxu.trans hxy), not_le.mpr (hxv.trans hxy), hyw, ↓reduceIte]
          nlinarith
        · push Not at hyw
          rw [bumpFun_of_ge huv hvw hyw.le]
          exact lt_of_le_of_lt (hmem2 hxv hxw).2 hyw
      · push Not at hxw
        rw [bumpFun_of_ge huv hvw hxw.le, bumpFun_of_ge huv hvw (hxw.trans hxy).le]
        exact hxy

private noncomputable def bumpHomeo {u v w v' : ℝ} (huv : u < v) (hvw : v < w)
    (huv' : u < v') (hv'w : v' < w) : ℝ ≃ₜ ℝ where
  toFun := bumpFun u v w v'
  invFun := bumpFun u v' w v
  left_inv := bumpFun_comp huv hvw huv' hv'w
  right_inv := bumpFun_comp huv' hv'w huv hvw
  continuous_toFun := continuous_bumpFun huv hvw
  continuous_invFun := continuous_bumpFun huv' hv'w

/-- Lift an autohomeomorphism `φ : ℝ ≃ₜ ℝ` fixing `(-∞, a]` and `[b, ∞)` (with `0 < a < b < 1`)
to an autohomeomorphism of `TopologistsSineCurve`. -/
private noncomputable def liftHomeo (φ : ℝ ≃ₜ ℝ) {a b : ℝ} (ha : 0 < a) (hb : b < 1)
    (hfix_le : ∀ x ≤ a, φ x = x) (hfix_ge : ∀ x ≥ b, φ x = x)
    (hmono : StrictMono φ) : TopologistsSineCurve ≃ₜ TopologistsSineCurve := by
  have hmaps : ∀ {x : ℝ}, x ∈ Ioc (0 : ℝ) 1 → φ x ∈ Ioc (0 : ℝ) 1 := by
    intro x hx
    refine ⟨?_, ?_⟩
    · by_cases hxa : x ≤ a
      · rw [hfix_le x hxa]; exact hx.1
      · push Not at hxa
        calc (0 : ℝ) < a := ha
          _ = φ a := (hfix_le a le_rfl).symm
          _ < φ x := hmono hxa
    · by_cases hxb : b ≤ x
      · rw [hfix_ge x hxb]; exact hx.2
      · push Not at hxb
        exact le_of_lt <| calc φ x < φ b := hmono hxb
          _ = b := hfix_ge b le_rfl
          _ < 1 := hb
  have hsymm_le : ∀ x ≤ a, φ.symm x = x := fun x hx ↦
    φ.injective (by rw [Homeomorph.apply_symm_apply, hfix_le x hx])
  have hsymm_ge : ∀ x ≥ b, φ.symm x = x := fun x hx ↦
    φ.injective (by rw [Homeomorph.apply_symm_apply, hfix_ge x hx])
  have hsymm_mono : StrictMono φ.symm := fun x y hxy ↦ by
    by_contra hle
    push Not at hle
    have := hmono.monotone hle
    rw [Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply] at this
    linarith
  have hsymm_maps : ∀ {x : ℝ}, x ∈ Ioc (0 : ℝ) 1 → φ.symm x ∈ Ioc (0 : ℝ) 1 := by
    intro x hx
    refine ⟨?_, ?_⟩
    · by_cases hxa : x ≤ a
      · rw [hsymm_le x hxa]; exact hx.1
      · push Not at hxa
        calc (0 : ℝ) < a := ha
          _ = φ.symm a := (hsymm_le a le_rfl).symm
          _ < φ.symm x := hsymm_mono hxa
    · by_cases hxb : b ≤ x
      · rw [hsymm_ge x hxb]; exact hx.2
      · push Not at hxb
        exact le_of_lt <| calc φ.symm x < φ.symm b := hsymm_mono hxb
          _ = b := hsymm_ge b le_rfl
          _ < 1 := hb
  let f : TopologistsSineCurve → TopologistsSineCurve := fun q ↦
    if hq : q.val.1 = 0 then q
    else
      have hqpos : 0 < q.val.1 :=
        lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg q.property) (Ne.symm hq)
      have hgr := SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos q.property hqpos)
      ⟨(φ q.val.1, Real.sin (φ q.val.1)⁻¹), Or.inr (SineCurves.mk_mem_graph (hmaps hgr.1))⟩
  let g : TopologistsSineCurve → TopologistsSineCurve := fun q ↦
    if hq : q.val.1 = 0 then q
    else
      have hqpos : 0 < q.val.1 :=
        lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg q.property) (Ne.symm hq)
      have hgr := SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos q.property hqpos)
      ⟨(φ.symm q.val.1, Real.sin (φ.symm q.val.1)⁻¹),
        Or.inr (SineCurves.mk_mem_graph (hsymm_maps hgr.1))⟩
  have hcont : ∀ (ψ : ℝ ≃ₜ ℝ)
      (hψ_le : ∀ x ≤ a, ψ x = x)
      (hψ_maps : ∀ {x : ℝ}, x ∈ Ioc (0 : ℝ) 1 → ψ x ∈ Ioc (0 : ℝ) 1),
      Continuous (fun q : TopologistsSineCurve ↦
        if hq : q.val.1 = 0 then q
        else
          have hqpos : 0 < q.val.1 :=
            lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg q.property) (Ne.symm hq)
          have hgr :=
            SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos q.property hqpos)
          ⟨(ψ q.val.1, Real.sin (ψ q.val.1)⁻¹),
            Or.inr (SineCurves.mk_mem_graph (hψ_maps hgr.1))⟩) := by
    intro ψ hψ_le hψ_maps
    rw [continuous_iff_continuousAt]
    intro q
    by_cases hq : q.val.1 = 0
    · have hopen : IsOpen {r : TopologistsSineCurve | r.val.1 < a} :=
        isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const
      have hqmem : q ∈ {r : TopologistsSineCurve | r.val.1 < a} := by
        change q.val.1 < a; rw [hq]; exact ha
      have heq : (fun r : TopologistsSineCurve ↦
          if hr : r.val.1 = 0 then r
          else
            have hrpos : 0 < r.val.1 :=
              lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg r.property) (Ne.symm hr)
            have hgr :=
              SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos r.property hrpos)
            ⟨(ψ r.val.1, Real.sin (ψ r.val.1)⁻¹),
              Or.inr (SineCurves.mk_mem_graph (hψ_maps hgr.1))⟩)
          =ᶠ[𝓝 q] id := by
        filter_upwards [hopen.mem_nhds hqmem] with r hr
        by_cases hr0 : r.val.1 = 0
        · simp only [hr0, ↓reduceDIte, id_eq]
        · simp only [hr0, ↓reduceDIte, id_eq]
          apply Subtype.ext
          have hrpos : 0 < r.val.1 :=
            lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg r.property) (Ne.symm hr0)
          have hgr :=
            SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos r.property hrpos)
          apply Prod.ext
          · dsimp only; exact hψ_le r.val.1 (le_of_lt hr)
          · dsimp only; rw [hψ_le r.val.1 (le_of_lt hr)]; exact hgr.2.symm
      exact continuousAt_id.congr heq.symm
    · have hqpos : 0 < q.val.1 :=
        lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg q.property) (Ne.symm hq)
      have hopen : IsOpen {r : TopologistsSineCurve | 0 < r.val.1} :=
        isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)
      rw [IsInducing.subtypeVal.continuousAt_iff]
      have heq : (fun r : TopologistsSineCurve ↦
          (if hr : r.val.1 = 0 then r
          else
            have hrpos : 0 < r.val.1 :=
              lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg r.property) (Ne.symm hr)
            have hgr :=
              SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos r.property hrpos)
            ⟨(ψ r.val.1, Real.sin (ψ r.val.1)⁻¹),
              Or.inr (SineCurves.mk_mem_graph (hψ_maps hgr.1))⟩).val)
          =ᶠ[𝓝 q] (fun r : TopologistsSineCurve ↦ (ψ r.val.1, Real.sin (ψ r.val.1)⁻¹)) := by
        filter_upwards [hopen.mem_nhds hqpos] with r hr
        have hr0 : r.val.1 ≠ 0 := ne_of_gt hr
        simp only [hr0, ↓reduceDIte]
      refine ContinuousAt.congr ?_ heq.symm
      have hψq : ContinuousAt (fun r : TopologistsSineCurve ↦ ψ r.val.1) q :=
        (ψ.continuous.comp (continuous_fst.comp continuous_subtypeVal)).continuousAt
      have hψq_pos : 0 < ψ q.val.1 :=
        (hψ_maps ⟨hqpos, (SineCurves.of_mem_graph
          (TopologistsSineCurve.mem_graph_of_pos q.property hqpos)).1.2⟩).1
      exact hψq.prodMk (Real.continuous_sin.continuousAt.comp (hψq.inv₀ hψq_pos.ne'))
  exact
    { toFun := f
      invFun := g
      left_inv := fun q ↦ by
        by_cases hq : q.val.1 = 0
        · simp only [hq, ↓reduceDIte, g, f]
        · have hqpos : 0 < q.val.1 :=
            lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg q.property) (Ne.symm hq)
          have hgr :=
            SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos q.property hqpos)
          have hφpos : 0 < φ q.val.1 := (hmaps hgr.1).1
          simp only [f, g, hq, hφpos.ne', ↓reduceDIte]
          apply Subtype.ext
          apply Prod.ext
          · dsimp only; exact φ.symm_apply_apply q.val.1
          · dsimp only; rw [φ.symm_apply_apply q.val.1]; exact hgr.2.symm
      right_inv := fun q ↦ by
        by_cases hq : q.val.1 = 0
        · simp only [hq, ↓reduceDIte, f, g]
        · have hqpos : 0 < q.val.1 :=
            lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg q.property) (Ne.symm hq)
          have hgr :=
            SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos q.property hqpos)
          have hφpos : 0 < φ.symm q.val.1 := (hsymm_maps hgr.1).1
          simp only [f, g, hq, hφpos.ne', ↓reduceDIte]
          apply Subtype.ext
          apply Prod.ext
          · dsimp only; exact φ.apply_symm_apply q.val.1
          · dsimp only; rw [φ.apply_symm_apply q.val.1]; exact hgr.2.symm
      continuous_toFun := hcont φ hfix_le hmaps
      continuous_invFun := hcont φ.symm hsymm_le hsymm_maps }

private lemma sin_abs_ge_half_of_mem_Icc (N : ℕ) {x : ℝ}
    (hx : x ∈ Icc (1 / (((N : ℝ) + 1) * Real.pi + 3 * Real.pi / 4))
            (1 / (((N : ℝ) + 1) * Real.pi + Real.pi / 4)) ∨
          x ∈ Icc (1 / (((N : ℝ) + 1) * Real.pi - Real.pi / 4))
            (1 / (((N : ℝ) + 1) * Real.pi - 3 * Real.pi / 8))) :
    1 / 2 ≤ |Real.sin x⁻¹| := by
  let M : ℝ := ((N : ℝ) + 1) * Real.pi
  have hM_pos : 3 * Real.pi / 8 < M := by
    have h1 : (1 : ℝ) ≤ (N : ℝ) + 1 := by linarith [Nat.cast_nonneg (α := ℝ) N]
    dsimp only [M]; nlinarith [Real.pi_pos]
  have hxpos : 0 < x := by
    rcases hx with ⟨h1, _⟩ | ⟨h1, _⟩
    · exact lt_of_lt_of_le (by positivity) h1
    · exact lt_of_lt_of_le (by exact div_pos one_pos (by linarith [Real.pi_pos])) h1
  have hsqrt : (1 / 2 : ℝ) ≤ Real.sin (Real.pi / 4) := by
    rw [Real.sin_pi_div_four]
    have : (1 : ℝ) ≤ Real.sqrt 2 := by
      rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num
    linarith
  rcases hx with ⟨hxa, hxc⟩ | ⟨hxd, hxb⟩
  · have h1 : M + Real.pi / 4 ≤ x⁻¹ :=
      (le_inv_comm₀ (by linarith [Real.pi_pos]) hxpos).mpr (by simpa only [one_div, M] using hxc)
    have h2 : x⁻¹ ≤ M + 3 * Real.pi / 4 :=
      (inv_le_comm₀ hxpos (by linarith [Real.pi_pos])).mpr (by simpa only [one_div, M] using hxa)
    have hsin_eq : |Real.sin x⁻¹| = |Real.sin (x⁻¹ - M)| := by
      calc |Real.sin x⁻¹|
          = |Real.sin ((x⁻¹ - M) + ((N + 1 : ℕ) : ℝ) * Real.pi)| := by
              congr 2; dsimp only [M]; push_cast; ring
        _ = |(-1) ^ (N + 1) * Real.sin (x⁻¹ - M)| := by rw [Real.sin_add_nat_mul_pi]
        _ = |Real.sin (x⁻¹ - M)| := by
              rcases (neg_one_pow_eq_or ℝ (N + 1)) with h1' | h1' <;> simp [h1']
    rw [hsin_eq]
    have hsin_ge : Real.sin (Real.pi / 4) ≤ Real.sin (x⁻¹ - M) := by
      by_cases hmid : x⁻¹ - M ≤ Real.pi / 2
      · exact Real.sin_le_sin_of_le_of_le_pi_div_two
          (by linarith [Real.pi_pos]) hmid (by linarith)
      · push Not at hmid
        rw [show Real.sin (x⁻¹ - M) = Real.sin (Real.pi - (x⁻¹ - M)) from
          (Real.sin_pi_sub _).symm]
        exact Real.sin_le_sin_of_le_of_le_pi_div_two
          (by linarith [Real.pi_pos]) (by linarith) (by linarith)
    exact (hsqrt.trans hsin_ge).trans (le_abs_self _)
  · have h1 : M - 3 * Real.pi / 8 ≤ x⁻¹ :=
      (le_inv_comm₀ (by linarith [Real.pi_pos]) hxpos).mpr (by simpa only [one_div, M] using hxb)
    have h2 : x⁻¹ ≤ M - Real.pi / 4 :=
      (inv_le_comm₀ hxpos (by linarith [Real.pi_pos])).mpr (by simpa only [one_div, M] using hxd)
    have hsin_eq : |Real.sin x⁻¹| = |Real.sin (M - x⁻¹)| := by
      calc |Real.sin x⁻¹|
          = |Real.sin (-(M - x⁻¹) + ((N + 1 : ℕ) : ℝ) * Real.pi)| := by
              congr 2; dsimp only [M]; push_cast; ring
        _ = |(-1) ^ (N + 1) * Real.sin (-(M - x⁻¹))| := by rw [Real.sin_add_nat_mul_pi]
        _ = |Real.sin (M - x⁻¹)| := by
              rw [Real.sin_neg]
              rcases (neg_one_pow_eq_or ℝ (N + 1)) with h1' | h1' <;> simp [h1']
    rw [hsin_eq]
    have hsin_ge : Real.sin (Real.pi / 4) ≤ Real.sin (M - x⁻¹) :=
      Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith [Real.pi_pos])
        (by linarith [Real.pi_pos]) (by linarith)
    exact (hsqrt.trans hsin_ge).trans (le_abs_self _)

private lemma exists_pos_lb_of_compact_avoiding_origin {K : Set TopologistsSineCurve}
    (hK : IsCompact K) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ q ∈ K, q.val.1 < δ → |q.val.2| < ε / 2 := by
  let K' : Set TopologistsSineCurve := K ∩ {q : TopologistsSineCurve | ε / 2 ≤ |q.val.2|}
  have hK' : IsCompact K' :=
    hK.inter_right (isClosed_le continuous_const
      (continuous_abs.comp (continuous_snd.comp continuous_subtypeVal)))
  by_cases hne : K'.Nonempty
  · obtain ⟨q₀, hq₀, hmin⟩ := hK'.exists_isMinOn hne
      (continuous_fst.comp continuous_subtypeVal).continuousOn
    have hq₀_pos : 0 < q₀.val.1 := by
      refine lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg q₀.property) ?_
      intro h0
      have hq₀_orig : q₀ = TopologistsSineCurve.origin := by
        rcases q₀.property with h | h
        · exact Subtype.ext h
        · exfalso; linarith [(SineCurves.of_mem_graph h).1.1]
      have hge : ε / 2 ≤ |q₀.val.2| := hq₀.2
      rw [hq₀_orig] at hge
      change ε / 2 ≤ |(0 : ℝ)| at hge
      rw [abs_zero] at hge
      linarith
    refine ⟨q₀.val.1, hq₀_pos, fun q hqK hqlt ↦ ?_⟩
    by_contra hge
    push Not at hge
    exact not_le_of_gt hqlt (hmin ⟨hqK, hge⟩)
  · refine ⟨1, zero_lt_one, fun q hqK _ ↦ ?_⟩
    by_contra hge
    push Not at hge
    exact hne ⟨q, hqK, hge⟩

private lemma sin_abs_lt_of_mem_Ioo (N : ℕ) {ε x : ℝ} (hε : 0 < ε)
    (hM_pos : ε / 4 < ((N : ℝ) + 1) * Real.pi)
    (h1 : 1 / (((N : ℝ) + 1) * Real.pi) < x)
    (h2 : x < 1 / (((N : ℝ) + 1) * Real.pi - ε / 4)) :
    |Real.sin x⁻¹| < ε / 2 := by
  let M : ℝ := ((N : ℝ) + 1) * Real.pi
  have hM0 : 0 < M := lt_trans (by positivity) hM_pos
  have hxpos : 0 < x := lt_trans (div_pos one_pos hM0) h1
  have h1' : M - ε / 4 < x⁻¹ :=
    (lt_inv_comm₀ (by linarith) hxpos).mpr (by simpa only [one_div, M] using h2)
  have h2' : x⁻¹ < M :=
    (inv_lt_comm₀ hxpos hM0).mpr (by simpa only [mul_inv_rev, one_div, M] using h1)
  have hsin_eq : |Real.sin x⁻¹| = |Real.sin (M - x⁻¹)| := by
    calc |Real.sin x⁻¹|
        = |Real.sin (-(M - x⁻¹) + ((N + 1 : ℕ) : ℝ) * Real.pi)| := by
            congr 2; dsimp only [M]; push_cast; ring
      _ = |(-1) ^ (N + 1) * Real.sin (-(M - x⁻¹))| := by rw [Real.sin_add_nat_mul_pi]
      _ = |Real.sin (M - x⁻¹)| := by
            rw [Real.sin_neg]
            rcases (neg_one_pow_eq_or ℝ (N + 1)) with h1'' | h1'' <;> simp [h1'']
  rw [hsin_eq]
  have hle : |Real.sin (M - x⁻¹)| ≤ |M - x⁻¹| := Real.abs_sin_le_abs
  have hlt' : |M - x⁻¹| < ε / 4 := by rw [abs_of_pos (by linarith)]; linarith
  linarith

private noncomputable def zeroSeqPt (n : ℕ) : TopologistsSineCurve :=
  ⟨(1 / (((n : ℝ) + 1) * Real.pi), Real.sin (1 / (((n : ℝ) + 1) * Real.pi))⁻¹),
    Or.inr (SineCurves.mk_mem_graph <| by
      have hpi : (2 : ℝ) ≤ Real.pi := Real.two_le_pi
      have hpos : 0 < ((n : ℝ) + 1) * Real.pi := by positivity
      refine ⟨div_pos one_pos hpos, (div_le_one hpos).mpr ?_⟩
      have hn : (1 : ℝ) ≤ (n : ℝ) + 1 := by linarith [Nat.cast_nonneg (α := ℝ) n]
      nlinarith)⟩

private lemma zeroSeqPt_snd (n : ℕ) : (zeroSeqPt n).val.2 = 0 := by
  change Real.sin (1 / (((n : ℝ) + 1) * Real.pi))⁻¹ = 0
  simp only [one_div, inv_inv]
  simpa only [Nat.cast_add, Nat.cast_one] using Real.sin_nat_mul_pi (n + 1)

private lemma tendsto_zeroSeqPt : Tendsto zeroSeqPt atTop (𝓝 TopologistsSineCurve.origin) := by
  rw [tendsto_subtype_rng]
  have hx_t : Tendsto (fun n : ℕ ↦ 1 / (((n : ℝ) + 1) * Real.pi)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop
      ((tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds).atTop_mul_const Real.pi_pos)
  have hy_t : Tendsto (fun n : ℕ ↦ (zeroSeqPt n).val.2) atTop (𝓝 0) := by
    simp only [zeroSeqPt_snd]; exact tendsto_const_nhds
  exact hx_t.prodMk_nhds hy_t

private lemma liftHomeo_eq_self (φ : ℝ ≃ₜ ℝ) {a b : ℝ} (ha : 0 < a) (hb : b < 1)
    (hfix_le : ∀ x ≤ a, φ x = x) (hfix_ge : ∀ x ≥ b, φ x = x) (hmono : StrictMono φ)
    {q : TopologistsSineCurve} (hfix : q.val.1 = 0 ∨ φ q.val.1 = q.val.1) :
    liftHomeo φ ha hb hfix_le hfix_ge hmono q = q := by
  by_cases hq0 : q.val.1 = 0
  · simp only [liftHomeo, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, hq0, ↓reduceDIte]
  · have hφ : φ q.val.1 = q.val.1 := hfix.resolve_left hq0
    apply Subtype.ext
    have hval : (liftHomeo φ ha hb hfix_le hfix_ge hmono q).val =
        (φ q.val.1, Real.sin (φ q.val.1)⁻¹) := by
      simp only [liftHomeo, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, hq0, ↓reduceDIte]
    rw [hval]
    have hqpos : 0 < q.val.1 :=
      lt_of_le_of_ne (TopologistsSineCurve.fst_nonneg q.property) (Ne.symm hq0)
    have hgr := SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos q.property hqpos)
    apply Prod.ext
    · exact hφ
    · rw [hφ]; exact hgr.2.symm

end TopologistsSineCurveHomeo

open TopologistsSineCurveHomeo in
/-- `TopologistsSineCurve` does not have a compact-open topological homeomorphism group:
inversion is discontinuous at the identity because a piecewise-linear homeomorphism supported on
a tiny interval `[a, b]` near `0` can keep any compact set inside a neighbourhood of the origin
while mapping a peak `(1 / (Nπ + π/2), ±1)` to the zero `(1 / (Nπ), 0)`. -/
theorem topologistsSineCurve_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup TopologistsSineCurve := by
  intro hco
  let K₀ : Set TopologistsSineCurve := insert TopologistsSineCurve.origin (range zeroSeqPt)
  have hK₀ : IsCompact K₀ := tendsto_zeroSeqPt.isCompact_insert_range
  let U₀ : Set TopologistsSineCurve := {q : TopologistsSineCurve | |q.val.2| < 1 / 2}
  have hU₀ : IsOpen U₀ :=
    isOpen_lt (continuous_abs.comp (continuous_snd.comp continuous_subtypeVal)) continuous_const
  have hK₀U₀ : K₀ ⊆ U₀ := by
    rintro q (rfl | ⟨n, rfl⟩)
    · change |(0 : ℝ)| < 1 / 2; norm_num
    · change |(zeroSeqPt n).val.2| < 1 / 2; rw [zeroSeqPt_snd]; norm_num
  obtain ⟨K, V, hK, hV, horigV, hctrl⟩ :=
    exists_compactOpenControl_of_compactOpenHomeoGroup_symm TopologistsSineCurve.origin
      hK₀ hU₀ hK₀U₀
  obtain ⟨ε₀, hε₀, hball⟩ := Metric.isOpen_iff.mp hV TopologistsSineCurve.origin horigV
  let ε : ℝ := min ε₀ (1 / 2)
  have hε : 0 < ε := lt_min hε₀ (by norm_num)
  obtain ⟨δ₀, hδ₀, hK'lt⟩ := exists_pos_lb_of_compact_avoiding_origin hK hε
  let δ : ℝ := min (min δ₀ ε) (1 / 2)
  have hδ : 0 < δ := lt_min (lt_min hδ₀ hε) (by norm_num)
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / δ + 2)
  let M : ℝ := ((N : ℝ) + 1) * Real.pi
  have hpi2 : (2 : ℝ) ≤ Real.pi := Real.two_le_pi
  have hM_gt : 1 / δ + Real.pi < M := by
    have h1 : (N : ℝ) + 1 > 1 / δ + 3 := by linarith
    have hinv_pos : 0 < 1 / δ := by positivity
    dsimp only [M]; nlinarith
  let a : ℝ := 1 / (M + 3 * Real.pi / 4)
  let p : ℝ := 1 / (M + Real.pi / 2)
  let c : ℝ := 1 / (M + Real.pi / 4)
  let x₀ : ℝ := 1 / M
  let d₀ : ℝ := 1 / (M - ε / 4)
  let d : ℝ := 1 / (M - Real.pi / 4)
  let b : ℝ := 1 / (M - 3 * Real.pi / 8)
  have hM_pos : 3 * Real.pi / 8 < M := by
    have hinv_pos : 0 < 1 / δ := by positivity
    linarith [Real.pi_pos]
  have hε_lt_pi : ε / 4 < Real.pi / 4 := by linarith [min_le_right ε₀ (1 / 2 : ℝ)]
  have ha_pos : 0 < a := by dsimp only [a]; positivity
  have hap : a < p :=
    one_div_lt_one_div_of_lt (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])
  have hpc : p < c :=
    one_div_lt_one_div_of_lt (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])
  have hcx₀ : c < x₀ :=
    one_div_lt_one_div_of_lt (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])
  have hx₀d₀ : x₀ < d₀ :=
    one_div_lt_one_div_of_lt (by linarith [Real.pi_pos]) (by linarith)
  have hd₀d : d₀ < d :=
    one_div_lt_one_div_of_lt (by linarith [Real.pi_pos]) (by linarith)
  have hdb : d < b :=
    one_div_lt_one_div_of_lt (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])
  have hb_lt_δ : b < δ := by
    dsimp only [b]
    rw [div_lt_iff₀ (by linarith)]
    have h1 : 1 / δ < M - 3 * Real.pi / 8 := by linarith [Real.pi_pos]
    have h2 := mul_lt_mul_of_pos_right h1 hδ
    rw [one_div_mul_cancel hδ.ne'] at h2
    linarith
  have hb_lt_one : b < 1 := lt_of_lt_of_le hb_lt_δ ((min_le_right _ _).trans (by norm_num))
  -- Build `φ = φ₂ ∘ φ₁`: `φ₁` maps `p ↦ x₀` on `[a, b]` and `φ₂` maps `φ₁ d ↦ d₀` on `[x₀, b]`.
  let φ₁ : ℝ ≃ₜ ℝ := bumpHomeo hap (hpc.trans (hcx₀.trans (hx₀d₀.trans (hd₀d.trans hdb))))
    (hap.trans (hpc.trans hcx₀)) (hx₀d₀.trans (hd₀d.trans hdb))
  have hφ₁_mono : StrictMono φ₁ :=
    strictMono_bumpFun hap (hpc.trans (hcx₀.trans (hx₀d₀.trans (hd₀d.trans hdb))))
      (hap.trans (hpc.trans hcx₀)) (hx₀d₀.trans (hd₀d.trans hdb))
  have hφ₁_p : φ₁ p = x₀ := bumpFun_at_mid hap
  have hφ₁_b : φ₁ b = b :=
    bumpFun_of_ge hap (hpc.trans (hcx₀.trans (hx₀d₀.trans (hd₀d.trans hdb)))) le_rfl
  have hx₀_lt_φ₁d : x₀ < φ₁ d := by
    rw [← hφ₁_p]; exact hφ₁_mono (hpc.trans (hcx₀.trans (hx₀d₀.trans hd₀d)))
  have hφ₁d_lt_b : φ₁ d < b := by rw [← hφ₁_b]; exact hφ₁_mono hdb
  let φ₂ : ℝ ≃ₜ ℝ := bumpHomeo hx₀_lt_φ₁d hφ₁d_lt_b hx₀d₀ (hd₀d.trans hdb)
  have hφ₂_mono : StrictMono φ₂ :=
    strictMono_bumpFun hx₀_lt_φ₁d hφ₁d_lt_b hx₀d₀ (hd₀d.trans hdb)
  let φ : ℝ ≃ₜ ℝ := φ₁.trans φ₂
  have hφ_mono : StrictMono φ := hφ₂_mono.comp hφ₁_mono
  have hφ_le : ∀ x ≤ a, φ x = x := fun x hx ↦ by
    change φ₂ (φ₁ x) = x
    have h1 : φ₁ x = x := bumpFun_of_le hx
    rw [h1]
    exact bumpFun_of_le (hx.trans (hap.trans (hpc.trans hcx₀)).le)
  have hφ_ge : ∀ x ≥ b, φ x = x := fun x hx ↦ by
    change φ₂ (φ₁ x) = x
    have h1 : φ₁ x = x :=
      bumpFun_of_ge hap (hpc.trans (hcx₀.trans (hx₀d₀.trans (hd₀d.trans hdb)))) hx
    rw [h1]
    exact bumpFun_of_ge hx₀_lt_φ₁d hφ₁d_lt_b hx
  let h : TopologistsSineCurve ≃ₜ TopologistsSineCurve :=
    liftHomeo φ ha_pos hb_lt_one hφ_le hφ_ge hφ_mono
  have hmaps : MapsTo h.symm K₀ U₀ := by
    refine hctrl h fun q hqK ↦ ?_
    by_cases hqa : q.val.1 ≤ a
    · exact Or.inl (liftHomeo_eq_self φ ha_pos hb_lt_one hφ_le hφ_ge hφ_mono
        (Or.inr (hφ_le q.val.1 hqa)))
    · by_cases hqb : b ≤ q.val.1
      · exact Or.inl (liftHomeo_eq_self φ ha_pos hb_lt_one hφ_le hφ_ge hφ_mono
          (Or.inr (hφ_ge q.val.1 hqb)))
      · right
        push Not at hqa hqb
        have hq_lt_δ : q.val.1 < δ := hqb.trans hb_lt_δ
        have hq_y_lt : |q.val.2| < ε / 2 :=
          hK'lt q hqK (lt_of_lt_of_le hq_lt_δ ((min_le_left _ _).trans (min_le_left _ _)))
        have hqpos : 0 < q.val.1 := ha_pos.trans hqa
        have hgr := SineCurves.of_mem_graph (TopologistsSineCurve.mem_graph_of_pos q.property hqpos)
        have hq_in_cd : c < q.val.1 ∧ q.val.1 < d := by
          constructor
          · by_contra hle
            push Not at hle
            have hge := sin_abs_ge_half_of_mem_Icc N (Or.inl ⟨hqa.le, hle⟩)
            rw [← hgr.2] at hge
            linarith [min_le_right ε₀ (1 / 2 : ℝ)]
          · by_contra hle
            push Not at hle
            have hge := sin_abs_ge_half_of_mem_Icc N (Or.inr ⟨hle, hqb.le⟩)
            rw [← hgr.2] at hge
            linarith [min_le_right ε₀ (1 / 2 : ℝ)]
        -- `q ∈ V`
        have hqV : q ∈ V := by
          apply hball
          rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
          have h1 : dist q.val.1 (0 : ℝ) < ε₀ := by
            rw [Real.dist_eq, sub_zero, abs_of_pos hqpos]
            exact lt_of_lt_of_le hq_lt_δ
              (((min_le_left _ _).trans (min_le_right _ _)).trans (min_le_left _ _))
          have h2 : dist q.val.2 (0 : ℝ) < ε₀ := by
            rw [Real.dist_eq, sub_zero]
            exact lt_of_lt_of_le hq_y_lt (by linarith [min_le_left ε₀ (1 / 2 : ℝ)])
          exact max_lt h1 h2
        -- `φ q.val.1 ∈ (x₀, d₀)` so `h q ∈ V`
        have hφ_gt_x₀ : x₀ < φ q.val.1 := by
          change x₀ < φ₂ (φ₁ q.val.1)
          have h1 : x₀ < φ₁ q.val.1 := by
            rw [← hφ₁_p]
            exact hφ₁_mono (hpc.trans hq_in_cd.1)
          have h2 : φ₂ x₀ = x₀ := bumpFun_of_le le_rfl
          rw [← h2]
          exact hφ₂_mono h1
        have hφ_lt_d₀ : φ q.val.1 < d₀ := by
          change φ₂ (φ₁ q.val.1) < d₀
          have h1 : φ₁ q.val.1 < φ₁ d := hφ₁_mono hq_in_cd.2
          have h2 : φ₂ (φ₁ d) = d₀ := bumpFun_at_mid hx₀_lt_φ₁d
          rw [← h2]
          exact hφ₂_mono h1
        have hφ_pos : 0 < φ q.val.1 :=
          (ha_pos.trans (hap.trans (hpc.trans hcx₀))).trans hφ_gt_x₀
        have hsin_φ_lt : |Real.sin (φ q.val.1)⁻¹| < ε / 2 :=
          sin_abs_lt_of_mem_Ioo N hε (by linarith [Real.pi_pos]) hφ_gt_x₀ hφ_lt_d₀
        have hhqV : h q ∈ V := by
          apply hball
          rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
          have hq0 : q.val.1 ≠ 0 := hqpos.ne'
          have hval : (h q).val = (φ q.val.1, Real.sin (φ q.val.1)⁻¹) := by
            simp only [liftHomeo, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, hq0, ↓reduceDIte,
                h]
          rw [hval]
          have h1 : dist (φ q.val.1) (0 : ℝ) < ε₀ := by
            rw [Real.dist_eq, sub_zero, abs_of_pos hφ_pos]
            have hlt_δ : φ q.val.1 < δ := (hφ_lt_d₀.trans (hd₀d.trans hdb)).trans hb_lt_δ
            exact lt_of_lt_of_le hlt_δ
              (((min_le_left _ _).trans (min_le_right _ _)).trans (min_le_left _ _))
          have h2 : dist (Real.sin (φ q.val.1)⁻¹) (0 : ℝ) < ε₀ := by
            rw [Real.dist_eq, sub_zero]
            exact lt_of_lt_of_le hsin_φ_lt (by linarith [min_le_left ε₀ (1 / 2 : ℝ)])
          exact max_lt h1 h2
        exact ⟨hqV, hhqV⟩
  -- Yet `h.symm (zeroSeqPt N)` is the peak `(p, sin p⁻¹)` with `|sin p⁻¹| = 1 ≥ 1 / 2`!
  have hpN_K₀ : zeroSeqPt N ∈ K₀ := Or.inr ⟨N, rfl⟩
  have hsymm_mem : h.symm (zeroSeqPt N) ∈ U₀ := hmaps hpN_K₀
  have hp_mem : p ∈ Ioc (0 : ℝ) 1 :=
    ⟨ha_pos.trans hap, (hpc.trans (hcx₀.trans (hx₀d₀.trans (hd₀d.trans (hdb.trans hb_lt_one))))).le⟩
  let peak : TopologistsSineCurve :=
    ⟨(p, Real.sin p⁻¹), Or.inr (SineCurves.mk_mem_graph hp_mem)⟩
  have hφ_p : φ p = x₀ := by
    change φ₂ (φ₁ p) = x₀
    rw [hφ₁_p]
    exact bumpFun_of_le le_rfl
  have hh_peak : h peak = zeroSeqPt N := by
    have hp0 : p ≠ 0 := (ha_pos.trans hap).ne'
    apply Subtype.ext
    have hval : (h peak).val = (φ p, Real.sin (φ p)⁻¹) := by
      simp only [liftHomeo, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, hp0, ↓reduceDIte, h,
          peak]
    rw [hval]
    apply Prod.ext
    · exact hφ_p
    · rw [hφ_p]; rfl
  have hsymm_eq : h.symm (zeroSeqPt N) = peak := by
    rw [← hh_peak, Homeomorph.symm_apply_apply]
  rw [hsymm_eq] at hsymm_mem
  have hlt_half : |Real.sin p⁻¹| < 1 / 2 := hsymm_mem
  have hsin_peak : |Real.sin p⁻¹| = 1 := by
    dsimp only [p]
    simp only [one_div, inv_inv]
    rw [show M + Real.pi / 2 = Real.pi / 2 + ((N + 1 : ℕ) : ℝ) * Real.pi by
      dsimp only [M]; push_cast; ring, Real.sin_add_nat_mul_pi, Real.sin_pi_div_two]
    rcases (neg_one_pow_eq_or ℝ (N + 1)) with h1' | h1' <;> simp [h1']
  linarith

/-! ### `NestedAngles` does not have a compact-open topological homeomorphism group -/

namespace NestedAnglesHomeo

open NestedAngles TopologistsSineCurveHomeo

private noncomputable def segPt (k : ℕ) (x : ℝ) (hx0 : 0 ≤ x) (hxk : x ≤ (k : ℝ) + 1) :
    NestedAngles :=
  ⟨(x, 1 - x / ((k : ℝ) + 2)), Or.inl (mem_iUnion.mpr ⟨k, Or.inl ⟨hx0, hxk, rfl⟩⟩)⟩

private lemma isOpen_segment_Ioo {k : ℕ} (hk : 2 ≤ k) :
    IsOpen {q : NestedAngles | q.val ∈ segment k ∧ 0 < q.val.1 ∧ q.val.1 < 2} := by
  let W : Set (ℝ × ℝ) :=
    {p | 0 < p.1 ∧ p.1 < 2 ∧ 1 / 2 < p.2 ∧
      p.1 < (1 - p.2) * ((k : ℝ) + 3) ∧ (1 - p.2) * ((k : ℝ) + 1) < p.1}
  have hWo : IsOpen W :=
    (isOpen_lt continuous_const continuous_fst).inter <|
    (isOpen_lt continuous_fst continuous_const).inter <|
    (isOpen_lt continuous_const continuous_snd).inter <|
    (isOpen_lt continuous_fst ((continuous_const.sub continuous_snd).mul continuous_const)).inter
      (isOpen_lt ((continuous_const.sub continuous_snd).mul continuous_const) continuous_fst)
  have heq : {q : NestedAngles | q.val ∈ segment k ∧ 0 < q.val.1 ∧ q.val.1 < 2} =
      Subtype.val ⁻¹' W := by
    ext q
    simp only [mem_ofPred_eq, mem_preimage, W]
    have hk2 : (2 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk
    constructor
    · rintro ⟨⟨_, _, hq2⟩, hpos, hlt2⟩
      refine ⟨hpos, hlt2, ?_, ?_, ?_⟩
      · rw [hq2]
        have hdiv : q.val.1 / ((k : ℝ) + 2) < 1 / 2 := by
          rw [div_lt_div_iff₀ (by linarith) (by norm_num)]; linarith
        linarith
      · rw [hq2, sub_sub_cancel]
        have hposk : (0 : ℝ) < (k : ℝ) + 2 := by linarith
        rw [div_mul_eq_mul_div, lt_div_iff₀ hposk]; nlinarith
      · rw [hq2, sub_sub_cancel]
        have hposk : (0 : ℝ) < (k : ℝ) + 2 := by linarith
        rw [div_mul_eq_mul_div, div_lt_iff₀ hposk]; nlinarith
    · rintro ⟨hpos, hlt2, hgt, hlow, hhigh⟩
      refine ⟨?_, hpos, hlt2⟩
      rcases q.property with h | h0
      · obtain ⟨j, hj⟩ := mem_iUnion.mp h
        rcases hj with ⟨hj0, hjk, hj2⟩ | ⟨_, hj2⟩
        · have hjeq : j = k := by
            have hjpos : (0 : ℝ) < (j : ℝ) + 2 := by positivity
            rw [hj2, sub_sub_cancel, div_mul_eq_mul_div, lt_div_iff₀ hjpos] at hlow
            rw [hj2, sub_sub_cancel, div_mul_eq_mul_div, div_lt_iff₀ hjpos] at hhigh
            have h1 : (j : ℝ) + 2 < (k : ℝ) + 3 := by nlinarith
            have h2 : (k : ℝ) + 1 < (j : ℝ) + 2 := by nlinarith
            have h1' : j < k + 1 := by exact_mod_cast (show (j : ℝ) < (k : ℝ) + 1 by linarith)
            have h2' : k < j + 1 := by exact_mod_cast (show (k : ℝ) < (j : ℝ) + 1 by linarith)
            omega
          subst hjeq
          exact ⟨hj0, hjk, hj2⟩
        · exfalso
          have hle : (1 : ℝ) / ((j : ℝ) + 2) ≤ 1 / 2 :=
            one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) j])
          linarith
      · exfalso
        have : q.val.2 = 0 := h0
        linarith
  rw [heq]
  exact hWo.preimage continuous_subtypeVal

private noncomputable def segHomeoFun (k : ℕ) (hk : 2 ≤ k) (φ : ℝ ≃ₜ ℝ)
    (hmaps : ∀ x ∈ Icc (0 : ℝ) 2, φ x ∈ Icc (0 : ℝ) 2) (q : NestedAngles) : NestedAngles := by
  classical
  exact if hq : q.val ∈ segment k ∧ q.val.1 ≤ 2 then
    segPt k (φ q.val.1) (hmaps q.val.1 ⟨hq.1.1, hq.2⟩).1
      ((hmaps q.val.1 ⟨hq.1.1, hq.2⟩).2.trans (by
        have hk2 : (2 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk
        linarith))
  else q

private lemma segHomeoFun_of_mem {k : ℕ} (hk : 2 ≤ k) (φ : ℝ ≃ₜ ℝ)
    (hmaps : ∀ x ∈ Icc (0 : ℝ) 2, φ x ∈ Icc (0 : ℝ) 2) {q : NestedAngles}
    (hq : q.val ∈ segment k ∧ q.val.1 ≤ 2) :
    (segHomeoFun k hk φ hmaps q).val = (φ q.val.1, 1 - φ q.val.1 / ((k : ℝ) + 2)) := by
  classical
  simp only [segHomeoFun, hq, and_self, ↓reduceDIte, segPt]

private lemma segHomeoFun_of_notMem {k : ℕ} (hk : 2 ≤ k) (φ : ℝ ≃ₜ ℝ)
    (hmaps : ∀ x ∈ Icc (0 : ℝ) 2, φ x ∈ Icc (0 : ℝ) 2) {q : NestedAngles}
    (hq : ¬ (q.val ∈ segment k ∧ q.val.1 ≤ 2)) :
    segHomeoFun k hk φ hmaps q = q := by
  classical
  simp only [segHomeoFun, hq, ↓reduceDIte]

private lemma continuous_segHomeoFun {k : ℕ} (hk : 2 ≤ k) (φ : ℝ ≃ₜ ℝ)
    (hmaps : ∀ x ∈ Icc (0 : ℝ) 2, φ x ∈ Icc (0 : ℝ) 2)
    (h0 : φ 0 = 0) (h2 : φ 2 = 2) :
    Continuous (segHomeoFun k hk φ hmaps) := by
  let S : Set NestedAngles := {q | q.val ∈ segment k ∧ q.val.1 ≤ 2}
  let B : Set NestedAngles := {q | q.val ∈ segment k ∧ 0 < q.val.1 ∧ q.val.1 < 2}ᶜ
  have hS_closed : IsClosed S := by
    have hseg_closed : IsClosed (segment k) :=
      (isClosed_le continuous_const continuous_fst).inter <|
      (isClosed_le continuous_fst continuous_const).inter <|
      isClosed_eq continuous_snd
        (continuous_const.sub (continuous_fst.div_const ((k : ℝ) + 2)))
    exact (hseg_closed.preimage continuous_subtypeVal).inter
      (isClosed_le (continuous_fst.comp continuous_subtypeVal) continuous_const)
  have hB_closed : IsClosed B := (isOpen_segment_Ioo hk).isClosed_compl
  have hcov : S ∪ B = univ := by
    ext q
    simp only [mem_union, mem_univ, iff_true, S, B, mem_compl_iff, mem_ofPred_eq]
    by_cases h : q.val ∈ segment k ∧ q.val.1 ≤ 2
    · exact Or.inl h
    · exact Or.inr fun h' ↦ h ⟨h'.1, h'.2.2.le⟩
  rw [← continuousOn_univ, ← hcov]
  refine ContinuousOn.union_of_isClosed ?_ ?_ hS_closed hB_closed
  · rw [IsInducing.subtypeVal.continuousOn_iff]
    have hφx : Continuous (fun q : NestedAngles ↦ φ q.val.1) :=
      φ.continuous.comp (continuous_fst.comp continuous_subtypeVal)
    have hcontS : ContinuousOn (fun q : NestedAngles ↦
        (φ q.val.1, 1 - φ q.val.1 / ((k : ℝ) + 2))) S :=
      (hφx.prodMk (continuous_const.sub (hφx.div_const ((k : ℝ) + 2)))).continuousOn
    exact hcontS.congr fun q hq ↦ segHomeoFun_of_mem hk φ hmaps hq
  · refine continuousOn_id.congr fun q hq ↦ ?_
    by_cases hS : q.val ∈ segment k ∧ q.val.1 ≤ 2
    · have hnot : ¬ (0 < q.val.1 ∧ q.val.1 < 2) := fun h' ↦ hq ⟨hS.1, h'⟩
      have heq02 : q.val.1 = 0 ∨ q.val.1 = 2 := by
        rcases eq_or_lt_of_le hS.1.1 with h' | h'
        · exact Or.inl h'.symm
        · rcases eq_or_lt_of_le hS.2 with h'' | h''
          · exact Or.inr h''
          · exact (hnot ⟨h', h''⟩).elim
      apply Subtype.ext
      rw [segHomeoFun_of_mem hk φ hmaps hS]
      apply Prod.ext
      · rcases heq02 with h' | h' <;> simp [h', h0, h2]
      · rcases heq02 with h' | h'
        · simp only [h', h0, zero_div, sub_zero, id_eq, hS.1.2.2]
        · simp only [h', h2, id_eq, hS.1.2.2]
    · exact segHomeoFun_of_notMem hk φ hmaps hS

private noncomputable def segHomeo {k : ℕ} (hk : 2 ≤ k) (φ : ℝ ≃ₜ ℝ)
    (hmaps : ∀ x ∈ Icc (0 : ℝ) 2, φ x ∈ Icc (0 : ℝ) 2)
    (hsymm_maps : ∀ x ∈ Icc (0 : ℝ) 2, φ.symm x ∈ Icc (0 : ℝ) 2)
    (h0 : φ 0 = 0) (h2 : φ 2 = 2) : NestedAngles ≃ₜ NestedAngles where
  toFun := segHomeoFun k hk φ hmaps
  invFun := segHomeoFun k hk φ.symm hsymm_maps
  left_inv q := by
    by_cases hq : q.val ∈ segment k ∧ q.val.1 ≤ 2
    · have hval := segHomeoFun_of_mem hk φ hmaps hq
      have hmem : (segHomeoFun k hk φ hmaps q).val ∈ segment k ∧
          (segHomeoFun k hk φ hmaps q).val.1 ≤ 2 := by
        have hk2 : (2 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk
        rw [hval]
        exact ⟨⟨(hmaps q.val.1 ⟨hq.1.1, hq.2⟩).1,
          (hmaps q.val.1 ⟨hq.1.1, hq.2⟩).2.trans (by linarith), rfl⟩,
          (hmaps q.val.1 ⟨hq.1.1, hq.2⟩).2⟩
      apply Subtype.ext
      rw [segHomeoFun_of_mem hk φ.symm hsymm_maps hmem, hval]
      apply Prod.ext
      · exact φ.symm_apply_apply q.val.1
      · dsimp only; rw [φ.symm_apply_apply q.val.1, hq.1.2.2]
    · rw [segHomeoFun_of_notMem hk φ hmaps hq, segHomeoFun_of_notMem hk φ.symm hsymm_maps hq]
  right_inv q := by
    by_cases hq : q.val ∈ segment k ∧ q.val.1 ≤ 2
    · have hval := segHomeoFun_of_mem hk φ.symm hsymm_maps hq
      have hmem : (segHomeoFun k hk φ.symm hsymm_maps q).val ∈ segment k ∧
          (segHomeoFun k hk φ.symm hsymm_maps q).val.1 ≤ 2 := by
        have hk2 : (2 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk
        rw [hval]
        exact ⟨⟨(hsymm_maps q.val.1 ⟨hq.1.1, hq.2⟩).1,
          (hsymm_maps q.val.1 ⟨hq.1.1, hq.2⟩).2.trans (by linarith), rfl⟩,
          (hsymm_maps q.val.1 ⟨hq.1.1, hq.2⟩).2⟩
      apply Subtype.ext
      rw [segHomeoFun_of_mem hk φ hmaps hmem, hval]
      apply Prod.ext
      · exact φ.apply_symm_apply q.val.1
      · dsimp only; rw [φ.apply_symm_apply q.val.1, hq.1.2.2]
    · rw [segHomeoFun_of_notMem hk φ.symm hsymm_maps hq, segHomeoFun_of_notMem hk φ hmaps hq]
  continuous_toFun := continuous_segHomeoFun hk φ hmaps h0 h2
  continuous_invFun := continuous_segHomeoFun hk φ.symm hsymm_maps
    (φ.injective (by rw [Homeomorph.apply_symm_apply, h0]))
    (φ.injective (by rw [Homeomorph.apply_symm_apply, h2]))

private lemma exists_gap_below_one_of_compact {K : Set NestedAngles} (hK : IsCompact K)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ q ∈ K, ε / 2 ≤ q.val.1 → q.val.1 ≤ 2 → q.val.2 ≤ 1 - δ := by
  let K' : Set NestedAngles := K ∩ {q | ε / 2 ≤ q.val.1 ∧ q.val.1 ≤ 2}
  have hK' : IsCompact K' :=
    hK.inter_right ((isClosed_le continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      (isClosed_le (continuous_fst.comp continuous_subtypeVal) continuous_const))
  by_cases hne : K'.Nonempty
  · obtain ⟨q₀, hq₀, hmax⟩ := hK'.exists_isMaxOn hne
      (continuous_snd.comp continuous_subtypeVal).continuousOn
    have hlt1 : q₀.val.2 < 1 := by
      rcases q₀.property with h | h0
      · obtain ⟨j, hj⟩ := mem_iUnion.mp h
        rcases hj with ⟨_, _, hj2⟩ | ⟨_, hj2⟩
        · have hpos : 0 < q₀.val.1 := lt_of_lt_of_le (by positivity) hq₀.2.1
          have hdiv : 0 < q₀.val.1 / ((j : ℝ) + 2) := div_pos hpos (by positivity)
          linarith
        · have hle : (1 : ℝ) / ((j : ℝ) + 2) ≤ 1 / 2 :=
            one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) j])
          linarith
      · have : q₀.val.2 = 0 := h0
        linarith
    refine ⟨1 - q₀.val.2, by linarith, fun q hqK h1 h2 ↦ ?_⟩
    have hle : q.val.2 ≤ q₀.val.2 := hmax ⟨hqK, h1, h2⟩
    linarith
  · exact ⟨1, zero_lt_one, fun q hqK h1 h2 ↦ (hne ⟨q, hqK, h1, h2⟩).elim⟩

end NestedAnglesHomeo

open NestedAngles TopologistsSineCurveHomeo NestedAnglesHomeo in
/-- `NestedAngles` does not have a compact-open topological homeomorphism group: inversion is
discontinuous at the identity because a piecewise-linear homeomorphism supported on `[0, 2]` along
a single high segment `S_{m + 3}` can stay arbitrarily close to the identity on any compact set
while pulling a convergent sequence near the apex `(0, 1)` out to abscissa `1`. -/
theorem nestedAngles_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup NestedAngles := by
  intro hco
  let pSeq : ℕ → NestedAngles := fun m ↦
    segPt (m + 2) (1 / ((m : ℝ) + 3)) (by positivity) (by
      have hm : (0 : ℝ) ≤ (m : ℝ) := Nat.cast_nonneg m
      have h1 : (1 : ℝ) / ((m : ℝ) + 3) ≤ 1 :=
        (div_le_one (by linarith)).mpr (by linarith)
      push_cast; linarith)
  have hp_tendsto : Tendsto pSeq atTop (𝓝 NestedAngles.apex) := by
    rw [tendsto_subtype_rng]
    have hx_t : Tendsto (fun m : ℕ ↦ 1 / ((m : ℝ) + 3)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
    have hdiv_t : Tendsto (fun m : ℕ ↦ (1 / ((m : ℝ) + 3)) / (((m + 2 : ℕ) : ℝ) + 2))
        atTop (𝓝 0) := by
      have hden : Tendsto (fun m : ℕ ↦ (((m + 2 : ℕ) : ℝ) + 2)) atTop atTop :=
        (tendsto_natCast_atTop_atTop.atTop_add (tendsto_const_nhds (x := (4 : ℝ)))).congr
          fun m ↦ by push_cast; ring
      simpa only [one_div, Nat.cast_add, Nat.cast_ofNat] using hx_t.div_atTop hden
    have hy_t : Tendsto (fun m : ℕ ↦ 1 - (1 / ((m : ℝ) + 3)) / (((m + 2 : ℕ) : ℝ) + 2))
        atTop (𝓝 1) := by
      simpa only [one_div, Nat.cast_add, Nat.cast_ofNat,
          sub_zero] using tendsto_const_nhds.sub hdiv_t
    exact hx_t.prodMk_nhds hy_t
  let K₀ : Set NestedAngles := insert NestedAngles.apex (range pSeq)
  have hK₀ : IsCompact K₀ := hp_tendsto.isCompact_insert_range
  let U₀ : Set NestedAngles := {q : NestedAngles | q.val.1 < 1 / 2}
  have hU₀ : IsOpen U₀ := isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const
  have hK₀U₀ : K₀ ⊆ U₀ := by
    rintro q (rfl | ⟨m, rfl⟩)
    · change (0 : ℝ) < 1 / 2; norm_num
    · change (1 : ℝ) / ((m : ℝ) + 3) < 1 / 2
      exact one_div_lt_one_div_of_lt (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) m])
  obtain ⟨K, V, hK, hV, hapexV, hctrl⟩ :=
    exists_compactOpenControl_of_compactOpenHomeoGroup_symm NestedAngles.apex hK₀ hU₀ hK₀U₀
  obtain ⟨ε₀, hε₀, hball⟩ := Metric.isOpen_iff.mp hV NestedAngles.apex hapexV
  let ε : ℝ := min ε₀ (1 / 2)
  have hε : 0 < ε := lt_min hε₀ (by norm_num)
  obtain ⟨δ, hδ, hKgap⟩ := exists_gap_below_one_of_compact hK hε
  obtain ⟨m, hm⟩ := exists_nat_gt (max (2 / δ) (2 / ε))
  let k : ℕ := m + 2
  have hk2 : 2 ≤ k := by omega
  let v' : ℝ := 1 / ((m : ℝ) + 3)
  have hv'_pos : 0 < v' := by dsimp only [v']; positivity
  have hv'_lt1 : v' < 1 := by
    dsimp [v']; exact (div_lt_one (by positivity)).mpr (by linarith [Nat.cast_nonneg (α := ℝ) m])
  have hv'_lt2 : v' < 2 := by linarith
  have h2_div_lt_δ : 2 / ((k : ℝ) + 2) < δ := by
    have hm1 : 2 / δ < (m : ℝ) := lt_of_le_of_lt (le_max_left _ _) hm
    have hk_eq : (k : ℝ) + 2 = (m : ℝ) + 4 := by dsimp only [k]; push_cast; ring
    rw [hk_eq, div_lt_iff₀ (by positivity)]
    have h1 := mul_lt_mul_of_pos_right hm1 hδ
    rw [div_mul_cancel₀ _ hδ.ne'] at h1
    nlinarith
  let φ : ℝ ≃ₜ ℝ := bumpHomeo (u := 0) (v := 1) (w := 2) (v' := v')
    zero_lt_one one_lt_two hv'_pos hv'_lt2
  have hφ_mono : StrictMono φ := strictMono_bumpFun zero_lt_one one_lt_two hv'_pos hv'_lt2
  have hφ_0 : φ 0 = 0 := bumpFun_of_le le_rfl
  have hφ_2 : φ 2 = 2 := bumpFun_of_ge zero_lt_one one_lt_two le_rfl
  have hφ_maps : ∀ x ∈ Icc (0 : ℝ) 2, φ x ∈ Icc (0 : ℝ) 2 := fun x hx ↦
    ⟨hφ_0 ▸ hφ_mono.monotone hx.1, hφ_2 ▸ hφ_mono.monotone hx.2⟩
  have hφ_symm_mono : StrictMono φ.symm := fun x y hxy ↦ by
    by_contra hle; push Not at hle
    have := hφ_mono.monotone hle
    rw [Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply] at this
    linarith
  have hφ_symm_0 : φ.symm 0 = 0 := φ.injective (by rw [Homeomorph.apply_symm_apply, hφ_0])
  have hφ_symm_2 : φ.symm 2 = 2 := φ.injective (by rw [Homeomorph.apply_symm_apply, hφ_2])
  have hφ_symm_maps : ∀ x ∈ Icc (0 : ℝ) 2, φ.symm x ∈ Icc (0 : ℝ) 2 := fun x hx ↦
    ⟨hφ_symm_0 ▸ hφ_symm_mono.monotone hx.1, hφ_symm_2 ▸ hφ_symm_mono.monotone hx.2⟩
  let h : NestedAngles ≃ₜ NestedAngles := segHomeo hk2 φ hφ_maps hφ_symm_maps hφ_0 hφ_2
  have hmaps : MapsTo h.symm K₀ U₀ := by
    refine hctrl h fun q hqK ↦ ?_
    classical
    by_cases hq : q.val ∈ segment k ∧ q.val.1 ≤ 2
    · right
      have hq_lt_half : q.val.1 < ε / 2 := by
        by_contra hge; push Not at hge
        have hgap := hKgap q hqK hge hq.2
        have hq2_ge : 1 - 2 / ((k : ℝ) + 2) ≤ q.val.2 := by
          rw [hq.1.2.2]
          have : q.val.1 / ((k : ℝ) + 2) ≤ 2 / ((k : ℝ) + 2) :=
            div_le_div_of_nonneg_right hq.2 (by positivity)
          linarith
        linarith
      have hφ_le_self : φ q.val.1 ≤ q.val.1 := by
        by_cases h0 : q.val.1 ≤ 0
        · rw [le_antisymm h0 hq.1.1, hφ_0]
        · push Not at h0
          have hle1 : q.val.1 ≤ 1 := by linarith [min_le_right ε₀ (1 / 2 : ℝ)]
          change bumpFun 0 1 2 v' q.val.1 ≤ q.val.1
          simp only [bumpFun, not_le.mpr h0, hle1, ↓reduceIte, sub_zero, div_one, zero_add]
          nlinarith
      have hqV : q ∈ V := by
        apply hball
        rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
        have h1 : dist q.val.1 (0 : ℝ) < ε₀ := by
          rw [Real.dist_eq, sub_zero, abs_of_nonneg hq.1.1]
          linarith [min_le_left ε₀ (1 / 2 : ℝ)]
        have h2 : dist q.val.2 (1 : ℝ) < ε₀ := by
          rw [Real.dist_eq, hq.1.2.2, show 1 - q.val.1 / ((k : ℝ) + 2) - 1 =
            -(q.val.1 / ((k : ℝ) + 2)) by ring, abs_neg,
            abs_of_nonneg (div_nonneg hq.1.1 (by positivity))]
          have hdiv : q.val.1 / ((k : ℝ) + 2) ≤ q.val.1 :=
            div_le_self hq.1.1 (by linarith [Nat.cast_nonneg (α := ℝ) k])
          linarith [min_le_left ε₀ (1 / 2 : ℝ)]
        exact max_lt h1 h2
      have hhqV : h q ∈ V := by
        apply hball
        rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
        have hval : (h q).val = (φ q.val.1, 1 - φ q.val.1 / ((k : ℝ) + 2)) := by
          simp only [segHomeo, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, segHomeoFun, hq,
              and_self, ↓reduceDIte, segPt, h]
        rw [hval]
        have hφ_nonneg : 0 ≤ φ q.val.1 := (hφ_maps q.val.1 ⟨hq.1.1, hq.2⟩).1
        have h1 : dist (φ q.val.1) (0 : ℝ) < ε₀ := by
          rw [Real.dist_eq, sub_zero, abs_of_nonneg hφ_nonneg]
          linarith [min_le_left ε₀ (1 / 2 : ℝ)]
        have h2 : dist (1 - φ q.val.1 / ((k : ℝ) + 2)) (1 : ℝ) < ε₀ := by
          rw [Real.dist_eq, show 1 - φ q.val.1 / ((k : ℝ) + 2) - 1 =
            -(φ q.val.1 / ((k : ℝ) + 2)) by ring, abs_neg,
            abs_of_nonneg (div_nonneg hφ_nonneg (by positivity))]
          have hdiv : φ q.val.1 / ((k : ℝ) + 2) ≤ φ q.val.1 :=
            div_le_self hφ_nonneg (by linarith [Nat.cast_nonneg (α := ℝ) k])
          linarith [min_le_left ε₀ (1 / 2 : ℝ)]
        exact max_lt h1 h2
      exact ⟨hqV, hhqV⟩
    · left
      simp only [segHomeo, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, segHomeoFun, hq,
          ↓reduceDIte, h]
  -- Yet `h.symm (pSeq m) = segPt k 1`, which has first coordinate `1 ≥ 1 / 2`.
  have hpm_K₀ : pSeq m ∈ K₀ := Or.inr ⟨m, rfl⟩
  have hsymm_mem : h.symm (pSeq m) ∈ U₀ := hmaps hpm_K₀
  let q₁ : NestedAngles := segPt k 1 zero_le_one (by linarith [Nat.cast_nonneg (α := ℝ) k])
  have hhq₁ : h q₁ = pSeq m := by
    have hq₁_mem : q₁.val ∈ segment k ∧ q₁.val.1 ≤ 2 := by
      dsimp only [segPt, q₁]
      exact ⟨⟨zero_le_one, by linarith [Nat.cast_nonneg (α := ℝ) k], rfl⟩, by norm_num⟩
    have hφ1 : φ 1 = v' := bumpFun_at_mid zero_lt_one
    apply Subtype.ext
    rw [show (h q₁).val = (segHomeoFun k hk2 φ hφ_maps q₁).val from rfl,
      segHomeoFun_of_mem hk2 φ hφ_maps hq₁_mem]
    dsimp only [segPt, q₁, pSeq]
    rw [hφ1]
  have hsymm_eq : h.symm (pSeq m) = q₁ := by
    rw [← hhq₁, Homeomorph.symm_apply_apply]
  rw [hsymm_eq] at hsymm_mem
  have hlt_half : (1 : ℝ) < 1 / 2 := hsymm_mem
  linarith

end TopologyByExample
