/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Topology.Order.IntermediateValue
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1

/-!
# Disjoint sum of Euclidean spaces

The topological disjoint union `Σ n : ℕ, (Fin (n + 1) → ℝ)` of the finite-dimensional Euclidean
spaces `ℝⁿ` for `n ≥ 1`.

Each summand `ℝⁿ` is strongly locally homogeneous via radial pushes supported on open balls, so
the disjoint sum is strongly locally homogeneous. Every summand `ℝⁿ` is finite-dimensional, while
`[0, 1]^(D + 1)` does not have covering dimension at most `D`; since autohomeomorphisms carry
connected components homeomorphically onto connected components, the space has infinitely many
homeomorphism orbits.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.SumOfEuclideanSpaces

/-- The `n`-th summand `ℝ^(n + 1)`. -/
abbrev Fiber (n : ℕ) : Type := Fin (n + 1) → ℝ

/-- The disjoint sum of `ℝ^(n + 1)` over all `n : ℕ`. -/
abbrev Space : Type := Sigma Fiber

instance : Nonempty Space := ⟨⟨0, 0⟩⟩

instance : Nontrivial Space := ⟨⟨⟨0, 0⟩, ⟨1, 0⟩, fun h ↦ by cases h⟩⟩

/-! ### Strong local homogeneity of `Fin (n + 1) → ℝ` and `Space` -/

/-- The radial push `x ↦ x + max (1 - ‖x‖) 0 • a` on `Fin (n + 1) → ℝ`. -/
noncomputable def radialPushFun {n : ℕ} (a : Fin (n + 1) → ℝ) (x : Fin (n + 1) → ℝ) :
    Fin (n + 1) → ℝ :=
  x + max (1 - ‖x‖) 0 • a

theorem continuous_radialPushFun {n : ℕ} (a : Fin (n + 1) → ℝ) :
    Continuous (radialPushFun a) := by
  unfold radialPushFun
  fun_prop

theorem radialPushFun_zero {n : ℕ} (a : Fin (n + 1) → ℝ) : radialPushFun a 0 = a := by
  simp [radialPushFun]

theorem radialPushFun_of_one_le_norm {n : ℕ} (a x : Fin (n + 1) → ℝ) (hx : 1 ≤ ‖x‖) :
    radialPushFun a x = x := by
  have hmax : max (1 - ‖x‖) 0 = 0 := max_eq_right (by linarith)
  simp [radialPushFun, hmax]

theorem norm_radialPushFun_le_one {n : ℕ} {a x : Fin (n + 1) → ℝ} (ha : ‖a‖ < 1) (hx : ‖x‖ ≤ 1) :
    ‖radialPushFun a x‖ ≤ 1 := by
  have hmax : max (1 - ‖x‖) 0 = 1 - ‖x‖ := max_eq_left (by linarith)
  calc
    ‖radialPushFun a x‖ = ‖x + (1 - ‖x‖) • a‖ := by rw [radialPushFun, hmax]
    _ ≤ ‖x‖ + ‖(1 - ‖x‖) • a‖ := norm_add_le _ _
    _ = ‖x‖ + (1 - ‖x‖) * ‖a‖ := by rw [norm_smul, Real.norm_of_nonneg (by linarith)]
    _ ≤ ‖x‖ + (1 - ‖x‖) * 1 := by gcongr
    _ = 1 := by ring

theorem radialPushFun_injective {n : ℕ} {a : Fin (n + 1) → ℝ} (ha : ‖a‖ < 1) :
    Function.Injective (radialPushFun a) := by
  intro x y hxy
  have hsub : x - y = (max (1 - ‖y‖) 0 - max (1 - ‖x‖) 0) • a := by
    have h1 : x + max (1 - ‖x‖) 0 • a = y + max (1 - ‖y‖) 0 • a := hxy
    rw [sub_smul]
    exact eq_sub_of_add_eq (by rw [sub_add_eq_add_sub, h1, add_sub_cancel_left])
  have hdiff : |max (1 - ‖y‖) 0 - max (1 - ‖x‖) 0| ≤ ‖x - y‖ := by
    have h1 : |max (1 - ‖y‖) 0 - max (1 - ‖x‖) 0| ≤ |(1 - ‖y‖) - (1 - ‖x‖)| :=
      abs_max_sub_max_le_abs (1 - ‖y‖) (1 - ‖x‖) 0
    have h2 : |(1 - ‖y‖) - (1 - ‖x‖)| = |‖x‖ - ‖y‖| := by ring_nf
    exact h1.trans (h2 ▸ abs_norm_sub_norm_le x y)
  have hle : ‖x - y‖ ≤ ‖x - y‖ * ‖a‖ := by
    calc
      ‖x - y‖ = |max (1 - ‖y‖) 0 - max (1 - ‖x‖) 0| * ‖a‖ := by
        rw [hsub, norm_smul, Real.norm_eq_abs]
      _ ≤ ‖x - y‖ * ‖a‖ := mul_le_mul_of_nonneg_right hdiff (norm_nonneg a)
  have hzero : ‖x - y‖ = 0 := by nlinarith [norm_nonneg (x - y)]
  exact sub_eq_zero.mp (norm_eq_zero.mp hzero)

theorem radialPushFun_surjOn_closedBall {n : ℕ} {a : Fin (n + 1) → ℝ} (ha : ‖a‖ < 1) :
    MapsTo (radialPushFun a) (Metric.closedBall 0 1) (Metric.closedBall 0 1) ∧
    SurjOn (radialPushFun a) (Metric.closedBall 0 1) (Metric.closedBall 0 1) := by
  refine ⟨fun x hx ↦ ?_, fun y hy ↦ ?_⟩
  · rw [Metric.mem_closedBall, dist_zero_right] at hx ⊢
    exact norm_radialPushFun_le_one ha hx
  · rw [Metric.mem_closedBall, dist_zero_right] at hy
    let h : ℝ → ℝ := fun t ↦ t - ‖y - (1 - t) • a‖
    have hcont : ContinuousOn h (Icc 0 1) := by
      have : Continuous h := by unfold h; fun_prop
      exact this.continuousOn
    have h0 : h 0 ≤ 0 := by simp [h]
    have h1 : 0 ≤ h 1 := by simp [h, hy]
    obtain ⟨t, ht, htz⟩ := intermediate_value_Icc (zero_le_one : (0 : ℝ) ≤ 1) hcont ⟨h0, h1⟩
    have hnorm : ‖y - (1 - t) • a‖ = t := by
      have : t - ‖y - (1 - t) • a‖ = 0 := htz
      linarith
    refine ⟨y - (1 - t) • a, ?_, ?_⟩
    · rw [Metric.mem_closedBall, dist_zero_right, hnorm]
      exact ht.2
    · have hmax : max (1 - ‖y - (1 - t) • a‖) 0 = 1 - t := by
        rw [hnorm]
        exact max_eq_left (by linarith [ht.2])
      rw [radialPushFun, hmax, sub_add_cancel]

/-- A homeomorphism of `Fin (n + 1) → ℝ` sending `0` to `a` (for `‖a‖ < 1`) and fixing every point
outside the open unit ball. -/
noncomputable def radialPushHomeomorph {n : ℕ} (a : Fin (n + 1) → ℝ) (ha : ‖a‖ < 1) :
    (Fin (n + 1) → ℝ) ≃ₜ (Fin (n + 1) → ℝ) := by
  classical
  have ⟨hmaps, hsurj⟩ := radialPushFun_surjOn_closedBall ha
  let fBall : Metric.closedBall (0 : Fin (n + 1) → ℝ) 1 →
      Metric.closedBall (0 : Fin (n + 1) → ℝ) 1 :=
    fun x ↦ ⟨radialPushFun a x.val, hmaps x.property⟩
  have hfBall_cont : Continuous fBall :=
    ((continuous_radialPushFun a).comp continuous_subtypeVal).subtype_mk _
  have hfBall_bij : Function.Bijective fBall := by
    refine ⟨fun x y hxy ↦ Subtype.ext (radialPushFun_injective ha (congrArg Subtype.val hxy)),
      fun y ↦ ?_⟩
    obtain ⟨x, hx, hxy⟩ := hsurj y.property
    exact ⟨⟨x, hx⟩, Subtype.ext hxy⟩
  haveI : CompactSpace (Metric.closedBall (0 : Fin (n + 1) → ℝ) 1) :=
    isCompact_iff_compactSpace.mp (isCompact_closedBall 0 1)
  let eBall : Metric.closedBall (0 : Fin (n + 1) → ℝ) 1 ≃ₜ
      Metric.closedBall (0 : Fin (n + 1) → ℝ) 1 :=
    (Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective fBall hfBall_bij) hfBall_cont)
  have heBall_apply (x : Metric.closedBall (0 : Fin (n + 1) → ℝ) 1) :
      (eBall x).val = radialPushFun a x.val := rfl
  have heBall_symm_boundary (y : Metric.closedBall (0 : Fin (n + 1) → ℝ) 1) (hy : ‖y.val‖ = 1) :
      (eBall.symm y).val = y.val := by
    have hfix : eBall y = y := Subtype.ext (radialPushFun_of_one_le_norm a y.val hy.ge)
    have := congrArg (fun z ↦ (eBall.symm z).val) hfix
    simpa using this.symm
  let invF : (Fin (n + 1) → ℝ) → (Fin (n + 1) → ℝ) :=
    fun y ↦ if h : y ∈ Metric.closedBall (0 : Fin (n + 1) → ℝ) 1 then (eBall.symm ⟨y, h⟩).val else y
  have hleft : Function.LeftInverse invF (radialPushFun a) := by
    intro x
    by_cases hx : x ∈ Metric.closedBall (0 : Fin (n + 1) → ℝ) 1
    · have hfx : radialPushFun a x ∈ Metric.closedBall (0 : Fin (n + 1) → ℝ) 1 := hmaps hx
      simp only [invF, hfx, ↓reduceDIte]
      have : (⟨radialPushFun a x, hfx⟩ : Metric.closedBall (0 : Fin (n + 1) → ℝ) 1) =
          eBall ⟨x, hx⟩ := rfl
      rw [this, eBall.symm_apply_apply]
    · have hge : 1 ≤ ‖x‖ := by
        rw [Metric.mem_closedBall, dist_zero_right] at hx
        linarith
      have hfix : radialPushFun a x = x := radialPushFun_of_one_le_norm a x hge
      rw [hfix]
      exact dite_eq_right hx
  have hright : Function.RightInverse invF (radialPushFun a) := by
    intro y
    by_cases hy : y ∈ Metric.closedBall (0 : Fin (n + 1) → ℝ) 1
    · simp only [invF, hy, ↓reduceDIte]
      have := congrArg Subtype.val (eBall.apply_symm_apply ⟨y, hy⟩)
      exact this
    · have hge : 1 ≤ ‖y‖ := by
        rw [Metric.mem_closedBall, dist_zero_right] at hy
        linarith
      simp only [invF, hy, ↓reduceDIte]
      exact radialPushFun_of_one_le_norm a y hge
  have hinv_cont : Continuous invF := by
    let C₁ : Set (Fin (n + 1) → ℝ) := Metric.closedBall 0 1
    let C₂ : Set (Fin (n + 1) → ℝ) := {y | 1 ≤ ‖y‖}
    have hC₁ : IsClosed C₁ := Metric.isClosed_closedBall
    have hC₂ : IsClosed C₂ := isClosed_le continuous_const continuous_norm
    have hcov : C₁ ∪ C₂ = univ := by
      ext y
      simp only [mem_union, C₁, C₂, Metric.mem_closedBall, dist_zero_right, mem_ofPred_eq,
        mem_univ, iff_true]
      exact le_total ‖y‖ 1
    have hcont₁ : ContinuousOn invF C₁ := by
      have hfun : Continuous (fun y : C₁ ↦ (eBall.symm y).val) :=
        continuous_subtypeVal.comp eBall.symm.continuous
      rw [continuousOn_iff_continuous_domRestrict]
      refine hfun.congr fun y ↦ ?_
      change (eBall.symm y).val = invF y.val
      have hy : y.val ∈ Metric.closedBall (0 : Fin (n + 1) → ℝ) 1 := y.property
      simp only [invF, hy, ↓reduceDIte]
      rfl
    have hcont₂ : ContinuousOn invF C₂ := by
      refine continuousOn_id.congr fun y hy ↦ ?_
      by_cases h1 : y ∈ Metric.closedBall (0 : Fin (n + 1) → ℝ) 1
      · rw [show invF y = (eBall.symm ⟨y, h1⟩).val from dite_eq_left h1]
        have hnorm : ‖y‖ = 1 := le_antisymm (by simpa [Metric.mem_closedBall] using h1) hy
        exact heBall_symm_boundary ⟨y, h1⟩ hnorm
      · exact dite_eq_right h1
    rw [← continuousOn_univ, ← hcov]
    exact hcont₁.union_of_isClosed hcont₂ hC₁ hC₂
  exact
    { toFun := radialPushFun a
      invFun := invF
      left_inv := hleft
      right_inv := hright
      continuous_toFun := continuous_radialPushFun a
      continuous_invFun := hinv_cont }

theorem radialPushHomeomorph_zero {n : ℕ} (a : Fin (n + 1) → ℝ) (ha : ‖a‖ < 1) :
    radialPushHomeomorph a ha 0 = a :=
  radialPushFun_zero a

theorem radialPushHomeomorph_outside {n : ℕ} (a : Fin (n + 1) → ℝ) (ha : ‖a‖ < 1)
    {x : Fin (n + 1) → ℝ} (hx : 1 ≤ ‖x‖) :
    radialPushHomeomorph a ha x = x :=
  radialPushFun_of_one_le_norm a x hx

/-- Every Euclidean space `Fin (n + 1) → ℝ` is strongly locally homogeneous. -/
theorem finReal_stronglyLocallyHomogeneousSpace (n : ℕ) :
    StronglyLocallyHomogeneousSpace (Fin (n + 1) → ℝ) where
  out x W hWo hxW := by
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hWo x hxW
    refine ⟨Metric.ball x r, Metric.isOpen_ball, Metric.mem_ball_self hr, hball, fun a ha b hb ↦ ?_⟩
    let aff : (Fin (n + 1) → ℝ) ≃ₜ (Fin (n + 1) → ℝ) :=
      (Homeomorph.smulOfNeZero r hr.ne').trans (Homeomorph.addLeft x)
    have haff_apply (y : Fin (n + 1) → ℝ) : aff y = x + r • y := rfl
    have haff_symm_apply (y : Fin (n + 1) → ℝ) : aff.symm y = r⁻¹ • (y - x) := by
      change r⁻¹ • (-x + y) = r⁻¹ • (y - x)
      rw [sub_eq_add_neg, add_comm (-x) y]
    have haff_zero : aff 0 = x := by simp [haff_apply]
    have hnorm_symm (u : Fin (n + 1) → ℝ) (hu : u ∈ Metric.ball x r) : ‖aff.symm u‖ < 1 := by
      rw [haff_symm_apply, norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hr.le)]
      rw [Metric.mem_ball, dist_eq_norm] at hu
      calc
        r⁻¹ * ‖u - x‖ < r⁻¹ * r := mul_lt_mul_of_pos_left hu (inv_pos.mpr hr)
        _ = 1 := inv_mul_cancel₀ hr.ne'
    let fa := radialPushHomeomorph (aff.symm a) (hnorm_symm a ha)
    let fb := radialPushHomeomorph (aff.symm b) (hnorm_symm b hb)
    let h : (Fin (n + 1) → ℝ) ≃ₜ (Fin (n + 1) → ℝ) :=
      (aff.symm.trans (fa.symm.trans fb)).trans aff
    refine ⟨h, ?_, ?_⟩
    · change aff (fb (fa.symm (aff.symm a))) = b
      have hfa0 : fa.symm (aff.symm a) = 0 := by
        rw [← radialPushHomeomorph_zero (aff.symm a) (hnorm_symm a ha)]
        exact fa.symm_apply_apply 0
      rw [hfa0, radialPushHomeomorph_zero, aff.apply_symm_apply]
    · intro z hz
      have hnorm_z : 1 ≤ ‖aff.symm z‖ := by
        rw [Metric.mem_ball, dist_eq_norm, not_lt] at hz
        rw [haff_symm_apply, norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hr.le)]
        calc
          1 = r⁻¹ * r := (inv_mul_cancel₀ hr.ne').symm
          _ ≤ r⁻¹ * ‖z - x‖ := mul_le_mul_of_nonneg_left hz (inv_nonneg.mpr hr.le)
      have hfa_fix : fa.symm (aff.symm z) = aff.symm z := by
        have h1 : fa (aff.symm z) = aff.symm z := radialPushHomeomorph_outside _ _ hnorm_z
        simpa using congrArg fa.symm h1.symm
      have hfb_fix : fb (aff.symm z) = aff.symm z := radialPushHomeomorph_outside _ _ hnorm_z
      change aff (fb (fa.symm (aff.symm z))) = z
      rw [hfa_fix, hfb_fix, aff.apply_symm_apply]

/-- Lift a homeomorphism of the `n`-th summand to a homeomorphism of `Space` acting as the identity
on all other summands. -/
def liftSummandHomeomorph (n : ℕ) (h : Fiber n ≃ₜ Fiber n) : Space ≃ₜ Space :=
  { toFun := fun p ↦ if hp : p.1 = n then ⟨n, h (hp ▸ p.2)⟩ else p
    invFun := fun p ↦ if hp : p.1 = n then ⟨n, h.symm (hp ▸ p.2)⟩ else p
    left_inv := fun ⟨k, v⟩ ↦ by
      by_cases hk : k = n
      · subst hk
        let f : Space → Space := fun p ↦ if hp : p.1 = k then ⟨k, h (hp ▸ p.2)⟩ else p
        let g : Space → Space := fun p ↦ if hp : p.1 = k then ⟨k, h.symm (hp ▸ p.2)⟩ else p
        change g (f ⟨k, v⟩) = ⟨k, v⟩
        have hf : f ⟨k, v⟩ = ⟨k, h v⟩ := by simp only [f, ↓reduceDIte]
        rw [hf]
        simp only [g, ↓reduceDIte, h.symm_apply_apply]
      · simp only [hk, ↓reduceDIte]
    right_inv := fun ⟨k, v⟩ ↦ by
      by_cases hk : k = n
      · subst hk
        let f : Space → Space := fun p ↦ if hp : p.1 = k then ⟨k, h (hp ▸ p.2)⟩ else p
        let g : Space → Space := fun p ↦ if hp : p.1 = k then ⟨k, h.symm (hp ▸ p.2)⟩ else p
        change f (g ⟨k, v⟩) = ⟨k, v⟩
        have hg : g ⟨k, v⟩ = ⟨k, h.symm v⟩ := by simp only [g, ↓reduceDIte]
        rw [hg]
        simp only [f, ↓reduceDIte, h.apply_symm_apply]
      · simp only [hk, ↓reduceDIte]
    continuous_toFun := by
      rw [continuous_sigma_iff]
      intro k
      by_cases hk : k = n
      · subst hk
        have hcont : Continuous (fun a : Fiber k ↦ (⟨k, h a⟩ : Space)) :=
          (continuous_sigmaMk (i := k)).comp h.continuous
        exact hcont.congr fun a ↦ by simp only [↓reduceDIte]
      · have hcont : Continuous (fun a : Fiber k ↦ (⟨k, a⟩ : Space)) :=
          continuous_sigmaMk (i := k)
        exact hcont.congr fun a ↦ by simp only [hk, ↓reduceDIte]
    continuous_invFun := by
      rw [continuous_sigma_iff]
      intro k
      by_cases hk : k = n
      · subst hk
        have hcont : Continuous (fun a : Fiber k ↦ (⟨k, h.symm a⟩ : Space)) :=
          (continuous_sigmaMk (i := k)).comp h.symm.continuous
        exact hcont.congr fun a ↦ by simp only [↓reduceDIte]
      · have hcont : Continuous (fun a : Fiber k ↦ (⟨k, a⟩ : Space)) :=
          continuous_sigmaMk (i := k)
        exact hcont.congr fun a ↦ by simp only [hk, ↓reduceDIte] }

/-- The disjoint sum of Euclidean spaces is strongly locally homogeneous. -/
theorem stronglyLocallyHomogeneousSpace : StronglyLocallyHomogeneousSpace Space where
  out p W hWo hpW := by
    rcases p with ⟨n, x⟩
    have hWn : IsOpen (Sigma.mk (β := Fiber) n ⁻¹' W) :=
      hWo.preimage (continuous_sigmaMk (i := n))
    have hxn : x ∈ Sigma.mk (β := Fiber) n ⁻¹' W := hpW
    obtain ⟨U, hUo, hxU, hUW, hact⟩ :=
      (finReal_stronglyLocallyHomogeneousSpace n).out x _ hWn hxn
    let V : Set Space := Sigma.mk (β := Fiber) n '' U
    have hVo : IsOpen V :=
      (Topology.IsOpenEmbedding.sigmaMk (i := n) :
        Topology.IsOpenEmbedding (Sigma.mk (β := Fiber) n)).isOpenMap U hUo
    refine ⟨V, hVo, ⟨x, hxU, rfl⟩, ?_, ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact hUW hy
    · rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      obtain ⟨h, hab, hfix⟩ := hact a ha b hb
      refine ⟨liftSummandHomeomorph n h, ?_, ?_⟩
      · simp [liftSummandHomeomorph, hab]
      · rintro ⟨k, z⟩ hz
        by_cases hk : k = n
        · subst hk
          have hzU : z ∉ U := fun hzU ↦ hz ⟨z, hzU, rfl⟩
          simp [liftSummandHomeomorph, hfix z hzU]
        · simp [liftSummandHomeomorph, hk]

/-! ### Finite dimensionality of `Fin n → ℝ` and infinitely many orbits -/

/-- The 1D open staggered tile: `(2k - 1, 2k + 1)` for `false` and `(2k, 2k + 2)` for `true`. -/
def realTileOpen (a : Bool) (k : ℤ) : Set ℝ :=
  if a then Ioo ((2 * k : ℤ) : ℝ) ((2 * k + 2 : ℤ) : ℝ)
  else Ioo ((2 * k - 1 : ℤ) : ℝ) ((2 * k + 1 : ℤ) : ℝ)

/-- The 1D closed staggered tile: `[2k - 1, 2k + 1]` for `false` and `[2k, 2k + 2]` for `true`. -/
def realTileClosed (a : Bool) (k : ℤ) : Set ℝ :=
  if a then Icc ((2 * k : ℤ) : ℝ) ((2 * k + 2 : ℤ) : ℝ)
  else Icc ((2 * k - 1 : ℤ) : ℝ) ((2 * k + 1 : ℤ) : ℝ)

theorem isOpen_realTileOpen (a : Bool) (k : ℤ) : IsOpen (realTileOpen a k) := by
  cases a <;> simp [realTileOpen, isOpen_Ioo]

theorem realTileOpen_subset_closed (a : Bool) (k : ℤ) : realTileOpen a k ⊆ realTileClosed a k := by
  cases a <;> simp [realTileOpen, realTileClosed, Ioo_subset_Icc_self]

theorem realTileOpen_disjoint (a : Bool) {k₁ k₂ : ℤ} (hne : k₁ ≠ k₂) :
    Disjoint (realTileOpen a k₁) (realTileOpen a k₂) := by
  rw [Set.disjoint_left]
  intro x hx₁ hx₂
  cases a <;> simp only [realTileOpen, ↓reduceIte, Bool.false_eq_true, mem_Ioo] at hx₁ hx₂
  · have hlt : k₁ < k₂ ∨ k₂ < k₁ := lt_or_gt_of_ne hne
    rcases hlt with h | h <;> push_cast at hx₁ hx₂ <;>
      have : (k₁ : ℝ) + 1 ≤ (k₂ : ℝ) ∨ (k₂ : ℝ) + 1 ≤ (k₁ : ℝ) := by
        exact_mod_cast (show k₁ + 1 ≤ k₂ ∨ k₂ + 1 ≤ k₁ by omega)
    · have : (k₁ : ℝ) + 1 ≤ (k₂ : ℝ) := by exact_mod_cast (show k₁ + 1 ≤ k₂ by omega)
      linarith
    · have : (k₂ : ℝ) + 1 ≤ (k₁ : ℝ) := by exact_mod_cast (show k₂ + 1 ≤ k₁ by omega)
      linarith
  · have hlt : k₁ < k₂ ∨ k₂ < k₁ := lt_or_gt_of_ne hne
    rcases hlt with h | h <;> push_cast at hx₁ hx₂
    · have : (k₁ : ℝ) + 1 ≤ (k₂ : ℝ) := by exact_mod_cast (show k₁ + 1 ≤ k₂ by omega)
      linarith
    · have : (k₂ : ℝ) + 1 ≤ (k₁ : ℝ) := by exact_mod_cast (show k₂ + 1 ≤ k₁ by omega)
      linarith

theorem exists_realTileOpen_mem (x : ℝ) : ∃ a : Bool, ∃ k : ℤ, x ∈ realTileOpen a k := by
  have hm₁ : (⌊x⌋ : ℝ) ≤ x := Int.floor_le x
  have hm₂ : x < (⌊x⌋ : ℝ) + 1 := Int.lt_floor_add_one x
  rcases Int.even_or_odd' ⌊x⌋ with ⟨k, hk | hk⟩
  · rw [hk] at hm₁ hm₂
    by_cases h : ((2 * k : ℤ) : ℝ) < x
    · refine ⟨true, k, ?_⟩
      simp only [realTileOpen, ↓reduceIte, mem_Ioo]
      push_cast at h hm₂ ⊢
      exact ⟨h, by linarith⟩
    · refine ⟨false, k, ?_⟩
      simp only [realTileOpen, Bool.false_eq_true, ↓reduceIte, mem_Ioo]
      push_cast at h hm₁ ⊢
      exact ⟨by linarith, by linarith⟩
  · rw [hk] at hm₁ hm₂
    refine ⟨true, k, ?_⟩
    simp only [realTileOpen, ↓reduceIte, mem_Ioo]
    push_cast at hm₁ hm₂ ⊢
    exact ⟨by linarith, by linarith⟩

/-- An affine homeomorphism from `[a, b]` to `[0, 1]` when `a < b`. -/
noncomputable def iccHomeomorphUnitInterval {a b : ℝ} (hab : a < b) : Icc a b ≃ₜ I where
  toFun x := ⟨(x.val - a) / (b - a),
    div_nonneg (sub_nonneg.mpr x.property.1) (sub_pos.mpr hab).le,
    (div_le_one (sub_pos.mpr hab)).mpr (sub_le_sub_right x.property.2 a)⟩
  invFun t := ⟨a + (b - a) * (t : ℝ),
    ⟨by nlinarith [t.property.1], by nlinarith [t.property.2]⟩⟩
  left_inv x := Subtype.ext (by field_simp [(sub_pos.mpr hab).ne']; ring)
  right_inv t := Subtype.ext (by field_simp [(sub_pos.mpr hab).ne']; ring)
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

theorem realTileClosed_homeomorph (a : Bool) (k : ℤ) : Nonempty (realTileClosed a k ≃ₜ I) := by
  cases a
  · refine ⟨iccHomeomorphUnitInterval ?_⟩
    push_cast; linarith
  · refine ⟨iccHomeomorphUnitInterval ?_⟩
    push_cast; linarith

/-- Every finite-dimensional Euclidean space `Fin n → ℝ` has finite covering dimension. -/
theorem finiteDimensional_fin_real (n : ℕ) : FiniteDimensionalSpace (Fin n → ℝ) := by
  classical
  obtain ⟨d, hd⟩ := (CWComplexes.finiteDimensional_fin_unitInterval n).out
  refine ⟨Fintype.card (Fin n → Bool) * (d + 1), fun m U hUo hUcov ↦ ?_⟩
  let tileOpen (a : Fin n → Bool) (k : Fin n → ℤ) : Set (Fin n → ℝ) :=
    Set.univ.pi fun i ↦ realTileOpen (a i) (k i)
  let tileClosed (a : Fin n → Bool) (k : Fin n → ℤ) : Set (Fin n → ℝ) :=
    Set.univ.pi fun i ↦ realTileClosed (a i) (k i)
  have htile : ∀ (a : Fin n → Bool) (k : Fin n → ℤ), ∃ W : Fin m → Set (Fin n → ℝ),
      (∀ i, IsOpen (W i)) ∧ (∀ i, W i ⊆ U i ∩ tileOpen a k) ∧
      (⋃ i, W i) = tileOpen a k ∧
      ∀ p : Fin n → ℝ, {i : Fin m | p ∈ W i}.ncard ≤ d + 1 := by
    intro a k
    let e : ∀ j : Fin n, realTileClosed (a j) (k j) ≃ₜ I :=
      fun j ↦ (realTileClosed_homeomorph (a j) (k j)).some
    let K := tileClosed a k
    let O := tileOpen a k
    have hOK : O ⊆ K := Set.pi_mono fun j _ ↦ realTileOpen_subset_closed (a j) (k j)
    have hOo : IsOpen O := isOpen_set_pi finite_univ fun j _ ↦ isOpen_realTileOpen (a j) (k j)
    let eK : K ≃ₜ (Fin n → I) :=
      { toFun := fun p j ↦ e j ⟨p.val j, p.property j trivial⟩
        invFun := fun q ↦ ⟨fun j ↦ ((e j).symm (q j)).val, fun j _ ↦ ((e j).symm (q j)).property⟩
        left_inv := fun p ↦ Subtype.ext (funext fun j ↦ by
          have := (e j).symm_apply_apply ⟨p.val j, p.property j trivial⟩
          exact congrArg Subtype.val this)
        right_inv := fun q ↦ funext fun j ↦ by simp
        continuous_toFun := continuous_pi fun j ↦
          (e j).continuous.comp (((continuous_apply j).comp continuous_subtypeVal).subtype_mk _)
        continuous_invFun := (continuous_pi fun j ↦
          continuous_subtypeVal.comp
            ((e j).symm.continuous.comp (continuous_apply j))).subtype_mk _ }
    have hKdim : CoveringDimLe K d := Homeomorph.coveringDimLe_of_homeomorph eK.symm hd
    let UK : Fin m → Set K := fun i ↦ Subtype.val ⁻¹' U i
    have hUKo : ∀ i, IsOpen (UK i) := fun i ↦ (hUo i).preimage continuous_subtypeVal
    have hUKcov : (⋃ i, UK i) = univ := by
      ext p
      simp only [mem_iUnion, mem_univ, iff_true, UK, mem_preimage]
      exact mem_iUnion.mp (hUcov ▸ mem_univ p.val)
    obtain ⟨VK, hVKo, hVKsub, hVKcov, hVKord⟩ := hKdim m UK hUKo hUKcov
    let W : Fin m → Set (Fin n → ℝ) := fun i ↦ (Subtype.val '' VK i) ∩ O
    refine ⟨W, ?_, ?_, ?_, ?_⟩
    · intro i
      obtain ⟨G, hGo, hGpre⟩ := isOpen_induced_iff.mp (hVKo i)
      have hWeq : W i = G ∩ O := by
        ext p
        simp only [W, mem_inter_iff, mem_image]
        constructor
        · rintro ⟨⟨q, hq, rfl⟩, hpO⟩
          have hqG : q ∈ Subtype.val ⁻¹' G := hGpre.symm ▸ hq
          exact ⟨hqG, hpO⟩
        · rintro ⟨hpG, hpO⟩
          exact ⟨⟨⟨p, hOK hpO⟩, hGpre ▸ hpG, rfl⟩, hpO⟩
      rw [hWeq]
      exact hGo.inter hOo
    · intro i p ⟨⟨q, hq, hqp⟩, hpO⟩
      exact ⟨hqp ▸ hVKsub i hq, hpO⟩
    · ext p
      simp only [mem_iUnion, W, mem_inter_iff, mem_image]
      constructor
      · rintro ⟨_, _, hpO⟩; exact hpO
      · intro hpO
        have hmem : (⟨p, hOK hpO⟩ : K) ∈ ⋃ i, VK i := hVKcov ▸ mem_univ _
        obtain ⟨i, hi⟩ := mem_iUnion.mp hmem
        exact ⟨i, ⟨⟨p, hOK hpO⟩, hi, rfl⟩, hpO⟩
    · intro p
      by_cases hpO : p ∈ O
      · have hsub : {i : Fin m | p ∈ W i} ⊆ {i : Fin m | (⟨p, hOK hpO⟩ : K) ∈ VK i} := by
          rintro i ⟨⟨q, hq, hqp⟩, -⟩
          have : q = ⟨p, hOK hpO⟩ := Subtype.ext hqp
          exact this ▸ hq
        exact (Set.ncard_le_ncard hsub (Set.toFinite _)).trans (hVKord ⟨p, hOK hpO⟩)
      · have hempty : {i : Fin m | p ∈ W i} = ∅ := by
          ext i
          simp only [mem_ofPred_eq, W, mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
          intro _; exact hpO
        rw [hempty, Set.ncard_empty]
        exact Nat.zero_le _
  choose W hWo hWsub hWcov hWord using htile
  let V : Fin m → Set (Fin n → ℝ) := fun i ↦ ⋃ (a : Fin n → Bool) (k : Fin n → ℤ), W a k i
  refine ⟨V, fun i ↦ isOpen_iUnion fun a ↦ isOpen_iUnion fun k ↦ hWo a k i, ?_, ?_, ?_⟩
  · intro i p hp
    obtain ⟨a, hp⟩ := mem_iUnion.mp hp
    obtain ⟨k, hp⟩ := mem_iUnion.mp hp
    exact (hWsub a k i hp).1
  · ext p
    simp only [mem_iUnion, mem_univ, iff_true, V]
    choose a k hak using fun j : Fin n ↦ exists_realTileOpen_mem (p j)
    have hpO : p ∈ tileOpen a k := fun j _ ↦ hak j
    have hpW : p ∈ ⋃ i, W a k i := (hWcov a k).symm ▸ hpO
    obtain ⟨i, hi⟩ := mem_iUnion.mp hpW
    exact ⟨i, a, k, hi⟩
  · intro p
    have hdisj (a : Fin n → Bool) {k₁ k₂ : Fin n → ℤ} (hp₁ : p ∈ tileOpen a k₁)
        (hp₂ : p ∈ tileOpen a k₂) : k₁ = k₂ := by
      ext j
      by_contra hne
      exact Set.disjoint_left.mp (realTileOpen_disjoint (a j) hne) (hp₁ j trivial) (hp₂ j trivial)
    have hcard_a (a : Fin n → Bool) :
        {i : Fin m | ∃ k, p ∈ W a k i}.ncard ≤ d + 1 := by
      by_cases hex : ∃ k, p ∈ tileOpen a k
      · obtain ⟨k₀, hk₀⟩ := hex
        have hsub : {i : Fin m | ∃ k, p ∈ W a k i} ⊆ {i : Fin m | p ∈ W a k₀ i} := by
          rintro i ⟨k, hki⟩
          have hk : k = k₀ := hdisj a (hWsub a k i hki).2 hk₀
          exact hk ▸ hki
        exact (Set.ncard_le_ncard hsub (Set.toFinite _)).trans (hWord a k₀ p)
      · have hempty : {i : Fin m | ∃ k, p ∈ W a k i} = ∅ := by
          ext i
          simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_exists]
          intro k hki
          exact hex ⟨k, (hWsub a k i hki).2⟩
        rw [hempty, Set.ncard_empty]
        exact Nat.zero_le _
    let S : Finset (Fin m) := Finset.univ.filter fun i ↦ p ∈ V i
    let Sa (a : Fin n → Bool) : Finset (Fin m) :=
      Finset.univ.filter fun i ↦ ∃ k, p ∈ W a k i
    have hScard : {i : Fin m | p ∈ V i}.ncard = S.card := by
      rw [Set.ncard_eq_toFinset_card']
      congr 1
      ext i
      simp [S]
    have hSacard (a : Fin n → Bool) : (Sa a).card ≤ d + 1 := by
      have : {i : Fin m | ∃ k, p ∈ W a k i}.ncard = (Sa a).card := by
        rw [Set.ncard_eq_toFinset_card']
        congr 1
        ext i
        simp [Sa]
      exact this ▸ hcard_a a
    have hSsub : S ⊆ Finset.univ.biUnion Sa := by
      intro i hi
      simp only [S, Finset.mem_filter, Finset.mem_univ, true_and, V, mem_iUnion] at hi
      obtain ⟨a, k, hki⟩ := hi
      exact Finset.mem_biUnion.mpr ⟨a, Finset.mem_univ a,
        Finset.mem_filter.mpr ⟨Finset.mem_univ i, k, hki⟩⟩
    calc
      {i : Fin m | p ∈ V i}.ncard = S.card := hScard
      _ ≤ (Finset.univ.biUnion Sa).card := Finset.card_le_card hSsub
      _ ≤ ∑ a ∈ (Finset.univ : Finset (Fin n → Bool)), (Sa a).card := Finset.card_biUnion_le
      _ ≤ ∑ _a ∈ (Finset.univ : Finset (Fin n → Bool)), (d + 1) :=
            Finset.sum_le_sum fun a _ ↦ hSacard a
      _ = Fintype.card (Fin n → Bool) * (d + 1) := by simp
      _ ≤ Fintype.card (Fin n → Bool) * (d + 1) + 1 := Nat.le_succ _

/-- The connected component of `⟨n, v⟩` in `Space` is homeomorphic to `Fin (n + 1) → ℝ`. -/
noncomputable def connectedComponentHomeomorph (n : ℕ) (v : Fiber n) :
    connectedComponent (⟨n, v⟩ : Space) ≃ₜ Fiber n := by
  let ι : Fiber n → Space := Sigma.mk (β := Fiber) n
  have hcc : connectedComponent (⟨n, v⟩ : Space) = range ι := by
    apply subset_antisymm
    · have hclopen : IsClopen (range ι) :=
        ⟨isClosed_range_sigmaMk, isOpen_range_sigmaMk⟩
      exact hclopen.connectedComponent_subset ⟨v, rfl⟩
    · have hconn : IsConnected (range ι) :=
        isConnected_range (continuous_sigmaMk (i := n))
      exact hconn.subset_connectedComponent ⟨v, rfl⟩
  let e1 : connectedComponent (⟨n, v⟩ : Space) ≃ₜ range ι := Homeomorph.setCongr hcc
  let e2 : Fiber n ≃ₜ range ι :=
    (Topology.IsOpenEmbedding.sigmaMk (i := n) :
      Topology.IsOpenEmbedding (Sigma.mk (β := Fiber) n)).toHomeomorph
  exact e1.trans e2.symm

/-- The disjoint sum of Euclidean spaces has infinitely many homeomorphism orbits. -/
theorem not_finitelyManyOrbitsSpace : ¬ FinitelyManyOrbitsSpace Space := by
  intro hfin
  have : Finite (Quotient (homeoOrbitSetoid Space)) := hfin.out
  have : Fintype (Quotient (homeoOrbitSetoid Space)) := Fintype.ofFinite _
  let rep : Quotient (homeoOrbitSetoid Space) → Space := Quotient.out
  choose dim hdim using fun q ↦ (finiteDimensional_fin_real ((rep q).1 + 1)).out
  let D : ℕ := Finset.univ.sup dim
  let x : Space := ⟨D, 0⟩
  let q : Quotient (homeoOrbitSetoid Space) := Quotient.mk (homeoOrbitSetoid Space) x
  have hrel : homeoOrbitSetoid Space (rep q) x := Quotient.exact (Quotient.out_eq q)
  obtain ⟨h, hhx⟩ := hrel
  have hcc_eq : h '' connectedComponent (rep q) = connectedComponent x := by
    apply subset_antisymm
    · exact (isConnected_connectedComponent.image h
        h.continuous.continuousOn).subset_connectedComponent
        ⟨rep q, mem_connectedComponent, hhx⟩
    · intro y hy
      have hpre : h.symm y ∈ connectedComponent (rep q) := by
        have hconn := (isConnected_connectedComponent (x := x)).image h.symm
          h.symm.continuous.continuousOn
        have hmem : rep q ∈ h.symm '' connectedComponent x :=
          ⟨x, mem_connectedComponent, by rw [← hhx, h.symm_apply_apply]⟩
        exact hconn.subset_connectedComponent hmem ⟨y, hy, rfl⟩
      exact ⟨h.symm y, hpre, h.apply_symm_apply y⟩
  let eComp : connectedComponent (rep q) ≃ₜ connectedComponent x :=
    (h.image (connectedComponent (rep q))).trans (Homeomorph.setCongr hcc_eq)
  let eDim : (Fin ((rep q).1 + 1) → ℝ) ≃ₜ (Fin (D + 1) → ℝ) :=
    ((connectedComponentHomeomorph (rep q).1 (rep q).2).symm.trans eComp).trans
      (connectedComponentHomeomorph D 0)
  have hD_real : CoveringDimLe (Fin (D + 1) → ℝ) D :=
    (Homeomorph.coveringDimLe_of_homeomorph eDim (hdim q)).mono
      (Finset.le_sup (f := dim) (Finset.mem_univ q))
  let emb : (Fin (D + 1) → I) → (Fin (D + 1) → ℝ) := fun f i ↦ (f i : ℝ)
  have hemb : Topology.IsClosedEmbedding emb := by
    have hI : Topology.IsClosedEmbedding (Subtype.val : I → ℝ) :=
      isClosed_Icc.isClosedEmbedding_subtypeVal
    exact Topology.IsClosedEmbedding.piMap fun _ : Fin (D + 1) ↦ hI
  exact PolishSpaces.not_coveringDimLe_fin_unitInterval D
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding hemb hD_real)

end TopologyByExample.SumOfEuclideanSpaces
