/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LieAd
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# The exponential chart of a compact group of matrices

Let `σ` be an injective continuous homomorphism of a compact group `K` to a real normed algebra of
finite dimension. The differentials of the one-parameter subgroups of `K` form a subspace `V`, with
a complement `W`. Near the identity every element is `exp x * exp y` with `x` in `V` and `y` in
`W`. If `exp y` lies in the image of `K` for a sequence of nonzero `y` in `W` that tends to `0`,
then the limit of the directions of the `y` generates a one-parameter subgroup of the image and
therefore lies in `V`, which is impossible. Hence all elements of `K` near the identity are values
of one-parameter subgroups that depend continuously on the element.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology NormedSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp0322
open TopologyByExample.OpenProblems.Resolved.LieGroups

namespace TopologyByExample.OpenProblems.Resolved.SevenSphere

variable {K : Type} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [T2Space K]
  {L : EscapeLength K} {D : Flat.Control L}
  {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] {σ : K →* A}

omit [IsTopologicalGroup K] [T2Space K] in
theorem diff_injective (hσ : Continuous σ) (hi : Injective σ) :
    Injective (Lie.diff (D := D) hσ) := fun X Y h ↦
  OneParam.ext' fun s ↦ hi (by rw [Lie.rep_eq hσ X, Lie.rep_eq hσ Y, h])

omit [IsTopologicalGroup K] [CompleteSpace A] in
omit [T2Space K] in
/-- A one-parameter subgroup of the image comes from the group. -/
theorem exists_diff_eq [CompleteSpace A] [CompactSpace K] (hσ : Continuous σ) (hi : Injective σ)
    {w : A} (h : ∀ t : ℝ, exp (t • w) ∈ range σ) : ∃ X : Lie D, Lie.diff hσ X = w := by
  choose g hg using h
  have he := hσ.isClosedEmbedding hi
  have hexp : Continuous fun t : ℝ ↦ exp (t • w) :=
    (continuous_iff_continuousAt.2 fun t ↦ (hasDerivAt_exp_smul_const w t).continuousAt)
  have hgc : Continuous g := he.isEmbedding.continuous_iff.2 (by
    convert hexp using 1
    exact funext hg)
  have hga (s t : ℝ) : g (s + t) = g s * g t := hi (by
    let : NormedAlgebra ℚ A := NormedAlgebra.restrictScalars ℚ ℝ A
    rw [map_mul, hg, hg, hg, add_smul]
    exact NormedSpace.exp_add_of_commute (((Commute.refl w).smul_left s).smul_right t))
  refine ⟨(⟨g, hgc, hga⟩ : OneParam K), Lie.diff_eq hσ ?_⟩
  have h1 := hasDerivAt_exp_smul_const (𝕂 := ℝ) w (0 : ℝ)
  rw [zero_smul, exp_zero, one_mul] at h1
  exact h1.congr_of_eventuallyEq (Eventually.of_forall fun t ↦ hg t)

omit [CompleteSpace A] in
/-- Multiples of small vectors approximate all multiples of a limit direction. -/
theorem tendsto_floor {F : Filter A} {w : A} (h0 : Tendsto id F (𝓝 0))
    (hw : Tendsto (fun y : A ↦ ‖y‖⁻¹ • y) F (𝓝 w)) (t : ℝ) :
    Tendsto (fun y : A ↦ (⌊t * ‖y‖⁻¹⌋ : ℝ) • y) F (𝓝 (t • w)) := by
  have h1 := hw.const_smul t
  have h2 : Tendsto (fun y : A ↦ (⌊t * ‖y‖⁻¹⌋ : ℝ) • y - t • ‖y‖⁻¹ • y) F (𝓝 0) := by
    refine squeeze_zero_norm (fun y ↦ ?_) (tendsto_norm_zero.comp h0)
    rw [smul_smul, ← sub_smul, norm_smul, Real.norm_eq_abs]
    refine (mul_le_mul_of_nonneg_right ?_ (norm_nonneg y)).trans_eq (one_mul _)
    rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.2 (Int.floor_le _))]
    exact (sub_lt_iff_lt_add'.2 (Int.lt_floor_add_one _)).le
  have h3 := h2.add h1
  simpa using h3

variable [CompactSpace K] [FiniteDimensional ℝ A]

/-- Near the identity all elements are values of one-parameter subgroups that depend continuously
on the element. -/
theorem exists_chart (D : Flat.Control L) (hσ : Continuous σ) (hi : Injective σ) :
    ∃ U : Set K, U ∈ 𝓝 (1 : K) ∧ IsCompact U ∧ ∃ f : U → Lie D, Continuous f ∧
      ∀ u : U, f u 1 = u := by
  let : NormedAlgebra ℚ A := NormedAlgebra.restrictScalars ℚ ℝ A
  let V : Submodule ℝ A := LinearMap.range (Lie.diffL (D := D) hσ).toLinearMap
  obtain ⟨W, hW⟩ := V.exists_isCompl
  let E : (V × W) ≃L[ℝ] A := (Submodule.prodEquivOfIsCompl V W hW).toContinuousLinearEquiv
  let Φ (p : V × W) : A := exp (p.1 : A) * exp (p.2 : A)
  have hE (p : V × W) : E p = (p.1 : A) + (p.2 : A) := rfl
  have hΦ : HasStrictFDerivAt Φ (E : (V × W) →L[ℝ] A) 0 := by
    have h1 : HasStrictFDerivAt (fun p : V × W ↦ exp (p.1 : A))
        (V.subtypeL.comp (ContinuousLinearMap.fst ℝ V W)) 0 := by
      have h := (hasStrictFDerivAt_exp_zero (𝕂 := ℝ) (𝔸 := A))
      have h' : HasStrictFDerivAt (exp : A → A) (1 : A →L[ℝ] A)
        ((V.subtypeL.comp (ContinuousLinearMap.fst ℝ V W)) 0) := by rwa [map_zero]
      exact h'.comp 0 (V.subtypeL.comp (ContinuousLinearMap.fst ℝ V W)).hasStrictFDerivAt
    have h2 : HasStrictFDerivAt (fun p : V × W ↦ exp (p.2 : A))
        (W.subtypeL.comp (ContinuousLinearMap.snd ℝ V W)) 0 := by
      have h := (hasStrictFDerivAt_exp_zero (𝕂 := ℝ) (𝔸 := A))
      have h' : HasStrictFDerivAt (exp : A → A) (1 : A →L[ℝ] A)
        ((W.subtypeL.comp (ContinuousLinearMap.snd ℝ V W)) 0) := by rwa [map_zero]
      exact h'.comp 0 (W.subtypeL.comp (ContinuousLinearMap.snd ℝ V W)).hasStrictFDerivAt
    refine (h1.mul' h2).congr_fderiv (ContinuousLinearMap.ext fun p ↦ ?_)
    change exp ((0 : V × W).1 : A) • (p.2 : A) + MulOpposite.op (exp ((0 : V × W).2 : A)) •
      (p.1 : A) = (p.1 : A) + (p.2 : A)
    simp [add_comm]
  let e := hΦ.toOpenPartialHomeomorph Φ
  have he0 : (0 : V × W) ∈ e.source := hΦ.mem_toOpenPartialHomeomorph_source
  have he1 : e 0 = 1 := by
    change exp ((0 : V × W).1 : A) * exp ((0 : V × W).2 : A) = 1
    simp
  have h1t : (1 : A) ∈ e.target := he1 ▸ e.map_source he0
  have hs1 : e.symm 1 = 0 := by rw [← he1, e.left_inv he0]
  have hsc : ContinuousAt e.symm 1 := e.continuousAt_symm h1t
  have hσ1 : Tendsto σ (𝓝 1) (𝓝 1) := by simpa using hσ.tendsto 1
  have hlim : Tendsto (fun g ↦ e.symm (σ g)) (𝓝 1) (𝓝 0) := by
    have h := hsc.tendsto.comp hσ1
    rwa [hs1] at h
  have hmem : ∀ᶠ g in 𝓝 (1 : K), σ g ∈ e.target := hσ1 (e.open_target.mem_nhds h1t)
  have hval {g : K} (hg : σ g ∈ e.target) :
      exp ((e.symm (σ g)).1 : A) * exp ((e.symm (σ g)).2 : A) = σ g := e.right_inv hg
  have hcl : IsClosed (range σ) := (hσ.isClosedEmbedding hi).isClosed_range
  have hV (x : V) (t : ℝ) : ∃ g, σ g = exp (t • (x : A)) := by
    obtain ⟨X, hX⟩ := x.property
    refine ⟨X t, ?_⟩
    rw [Lie.rep_eq hσ X, ← hX]
    rfl
  have hzero : ∀ᶠ g in 𝓝 (1 : K), (e.symm (σ g)).2 = 0 := by
    by_contra hne
    have hfr : ∃ᶠ g in 𝓝 (1 : K), (e.symm (σ g)).2 ≠ 0 := not_eventually.1 hne
    have := frequently_iff_neBot.1 (hfr.and_eventually hmem)
    obtain ⟨F, hFl⟩ := exists_ultrafilter_iff.2 this
    obtain ⟨hF, hFn⟩ := le_inf_iff.1 hFl
    rw [le_principal_iff] at hFn
    let y (g : K) : A := ((e.symm (σ g)).2 : A)
    have hy0 : Tendsto y F (𝓝 0) := by
      have h := (continuous_subtypeVal.comp continuous_snd).tendsto (0 : V × W)
      exact h.comp (hlim.mono_left hF)
    have hyW (g : K) : ‖y g‖⁻¹ • y g ∈ W := W.smul_mem _ (e.symm (σ g)).2.property
    have hball : ∀ᶠ g in (F : Filter K), ‖y g‖⁻¹ • y g ∈ Metric.sphere (0 : A) 1 := by
      filter_upwards [hFn] with g hg
      have h : ‖y g‖ ≠ 0 := norm_ne_zero_iff.2 fun h ↦ hg.1 (Subtype.ext h)
      rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ h]
    have : ProperSpace A := FiniteDimensional.proper ℝ A
    obtain ⟨w, hw, hwl⟩ := (isCompact_sphere (0 : A) 1).ultrafilter_le_nhds
      (F.map fun g ↦ ‖y g‖⁻¹ • y g) (le_principal_iff.2 hball)
    have hwW : w ∈ W := W.isClosed_of_finiteDimensional.mem_of_tendsto (b := (F : Filter K))
      (show Tendsto (fun g ↦ ‖y g‖⁻¹ • y g) F (𝓝 w) from hwl) (Eventually.of_forall hyW)
    have hyr : ∀ᶠ g in (F : Filter K), exp (y g) ∈ range σ := by
      filter_upwards [hFn] with g hg
      obtain ⟨k, hk⟩ := hV (e.symm (σ g)).1 1
      rw [one_smul] at hk
      refine ⟨k⁻¹ * g, ?_⟩
      have h := hval hg.2
      rw [← hk] at h
      rw [map_mul, ← h, ← mul_assoc, ← map_mul, inv_mul_cancel, map_one, one_mul]
    have hline (t : ℝ) : exp (t • w) ∈ range σ := by
      have h1 := tendsto_floor (F := (F : Filter K).map y) hy0 (tendsto_map'_iff.2 hwl) t
      have h2 := (exp_continuous (𝔸 := A)).continuousAt.tendsto.comp h1
      refine hcl.mem_of_tendsto (tendsto_map'_iff.1 h2) ?_
      filter_upwards [hyr] with g ⟨k, hk⟩
      refine ⟨k ^ ⌊t * ‖y g‖⁻¹⌋, ?_⟩
      change σ (k ^ ⌊t * ‖y g‖⁻¹⌋) = exp ((⌊t * ‖y g‖⁻¹⌋ : ℝ) • y g)
      rw [Int.cast_smul_eq_zsmul]
      cases ⌊t * ‖y g‖⁻¹⌋ with
      | ofNat n =>
        rw [Int.ofNat_eq_natCast, zpow_natCast, natCast_zsmul, exp_nsmul, map_pow, hk]
      | negSucc n =>
        rw [zpow_negSucc, negSucc_zsmul]
        refine left_inv_eq_right_inv (a := σ (k ^ (n + 1))) ?_ ?_
        · rw [← map_mul, inv_mul_cancel, map_one]
        · rw [map_pow, hk, ← exp_nsmul, ← exp_add_of_commute (Commute.refl _).neg_right,
            add_neg_cancel, exp_zero]
    obtain ⟨X, hX⟩ := exists_diff_eq (D := D) hσ hi hline
    have hwV : w ∈ V := ⟨X, hX⟩
    have hw0 : w = 0 := (Submodule.disjoint_def.1 hW.disjoint) w hwV hwW
    rw [hw0, mem_sphere_zero_iff_norm, norm_zero] at hw
    exact zero_ne_one hw
  obtain ⟨U, hU, hUs, hUc⟩ := local_compact_nhds (hmem.and hzero)
  let I : Lie D ≃L[ℝ] V := (LinearEquiv.ofInjective (Lie.diffL (D := D) hσ).toLinearMap
    (diff_injective hσ hi)).toContinuousLinearEquiv
  refine ⟨U, hU, hUc, fun u ↦ I.symm (e.symm (σ u)).1, ?_, fun u ↦ hi ?_⟩
  · refine I.symm.continuous.comp (continuous_fst.comp ?_)
    exact e.continuousOn_symm.comp_continuous (hσ.comp continuous_subtypeVal)
      fun u ↦ (hUs u.property).1
  · have h1 : Lie.diff hσ (I.symm (e.symm (σ u)).1) = ((e.symm (σ u)).1 : A) :=
      congrArg Subtype.val (I.apply_symm_apply (e.symm (σ u)).1)
    have h2 := hval (hUs u.property).1
    rw [(hUs u.property).2, ZeroMemClass.coe_zero, exp_zero, mul_one] at h2
    rw [Lie.rep_eq hσ, h1, one_smul, h2]

end TopologyByExample.OpenProblems.Resolved.SevenSphere
