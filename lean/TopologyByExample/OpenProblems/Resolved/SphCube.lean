/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SphChart
public import TopologyByExample.OpenProblems.Resolved.SphLift
public import TopologyByExample.OpenProblems.Resolved.SphDimension
import TopologyByExample.Theorems.LocalGroupFibres
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# The dimension of a compact group and of its Lie algebras

Let `N` be the kernel of a finite-dimensional unitary representation of a compact metrizable group
`G`. By the exponential chart the covering dimension of `G ⧸ N` is at most the dimension `d` of its
Lie algebra. The one-parameter subgroups of a basis lift to `G`, and their product embeds a cube of
dimension `d` in `G`. Since `N` can be arbitrarily small, a group of covering dimension exactly
`n + 1` has such a quotient with `d = n + 1`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology NormedSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp0322
open TopologyByExample.OpenProblems.Resolved.LieGroups
open scoped Matrix.Norms.L2Operator

namespace TopologyByExample.OpenProblems.Resolved.SevenSphere

section Algebra

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A]

theorem hasStrictFDerivAt_list {E ι : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f : ι → E → A} {f' : ι → E →L[ℝ] A} (h0 : ∀ i, f i 0 = 1)
    (h : ∀ i, HasStrictFDerivAt (f i) (f' i) 0) (l : List ι) :
    HasStrictFDerivAt (fun x ↦ (l.map fun i ↦ f i x).prod) (l.map f').sum 0 := by
  induction l with
  | nil => simpa using hasStrictFDerivAt_const (𝕜 := ℝ) (1 : A) (0 : E)
  | cons i l ih =>
    have h1 : (l.map fun i ↦ f i 0).prod = 1 := by simp [h0]
    simp only [List.map_cons, List.prod_cons, List.sum_cons]
    refine ((h i).mul' ih).congr_fderiv ?_
    rw [h0, h1, one_smul, MulOpposite.op_one, one_smul, add_comm]

variable [CompleteSpace A] [FiniteDimensional ℝ A]

/-- The product of the exponentials of multiples of linearly independent elements is locally
injective. -/
theorem exists_injOn {m : ℕ} {b : Fin m → A} (hb : LinearIndependent ℝ b) :
    ∃ U ∈ 𝓝 (0 : Fin m → ℝ),
      InjOn (fun t : Fin m → ℝ ↦ ((List.finRange m).map fun i ↦ exp (t i • b i)).prod) U := by
  let f' (i : Fin m) : (Fin m → ℝ) →L[ℝ] A := (ContinuousLinearMap.proj i).smulRight (b i)
  have hf (i : Fin m) : HasStrictFDerivAt (fun t : Fin m → ℝ ↦ exp (t i • b i)) (f' i) 0 := by
    have h : HasStrictFDerivAt (exp : A → A) (1 : A →L[ℝ] A) (f' i 0) := by
      rw [map_zero]
      exact hasStrictFDerivAt_exp_zero
    exact h.comp 0 (f' i).hasStrictFDerivAt
  have h1 := hasStrictFDerivAt_list (fun i ↦ by simp) hf (List.finRange m)
  rw [← Fin.sum_univ_def] at h1
  set T : (Fin m → ℝ) →L[ℝ] A := ∑ i, f' i with hT
  have hker : LinearMap.ker (T : (Fin m → ℝ) →ₗ[ℝ] A) = ⊥ := by
    refine LinearMap.ker_eq_bot'.2 fun t ht ↦ funext fun i ↦ ?_
    refine Fintype.linearIndependent_iff.1 hb t ?_ i
    have h2 : T t = ∑ i, t i • b i := by
      rw [hT, sum_apply]
      rfl
    rw [← h2]
    exact ht
  obtain ⟨g, hg⟩ := LinearMap.exists_leftInverse_of_injective _ hker
  let g' : A →L[ℝ] (Fin m → ℝ) := LinearMap.toContinuousLinearMap g
  have h3 := g'.hasStrictFDerivAt.comp (0 : Fin m → ℝ) h1
  have h4 : g'.comp T = ((ContinuousLinearEquiv.refl ℝ (Fin m → ℝ) :
      (Fin m → ℝ) ≃L[ℝ] (Fin m → ℝ)) : (Fin m → ℝ) →L[ℝ] (Fin m → ℝ)) :=
    ContinuousLinearMap.ext fun t ↦ LinearMap.congr_fun hg t
  rw [h4] at h3
  let e := h3.toOpenPartialHomeomorph _
  refine ⟨e.source, e.open_source.mem_nhds h3.mem_toOpenPartialHomeomorph_source,
    fun s hs t ht hst ↦ ?_⟩
  exact e.injOn hs ht (congrArg g' hst)

end Algebra

section Chart

variable {K : Type} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [T2Space K]
  [CompactSpace K] {L : EscapeLength K}
  {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [FiniteDimensional ℝ A]
  {σ : K →* A}

/-- The covering dimension is at most the dimension of the Lie algebra. -/
theorem coveringDimLe_finrank (D : Flat.Control L) (hσ : Continuous σ) (hi : Injective σ) :
    TopologyByExample.CoveringDimLe K (Module.finrank ℝ (Lie D)) := by
  obtain ⟨U, hU, hUc, f, hf, hfu⟩ := exists_chart D hσ hi
  let e : Lie D ≃L[ℝ] (Fin (Module.finrank ℝ (Lie D)) → ℝ) :=
    ContinuousLinearEquiv.ofFinrankEq (by rw [Module.finrank_fin_fun])
  refine coveringDimLe_of_local fun x ↦ ⟨(x⁻¹ * ·) ⁻¹' U, ?_, 
    fun y : (x⁻¹ * ·) ⁻¹' U ↦ e (f ⟨x⁻¹ * (y : K), y.property⟩), ?_⟩
  · refine (continuous_const_mul x⁻¹).continuousAt.preimage_mem_nhds ?_
    simpa using hU
  · have hc : IsCompact ((x⁻¹ * ·) ⁻¹' U) :=
      (Homeomorph.mulLeft x⁻¹).isCompact_preimage.2 hUc
    have := isCompact_iff_compactSpace.1 hc
    refine (Continuous.isClosedEmbedding ?_ ?_).isEmbedding
    · exact e.continuous.comp (hf.comp
        ((continuous_const.mul continuous_subtypeVal).subtype_mk _))
    · intro y z hyz
      have h1 := congrArg (fun X : Lie D ↦ X 1) (e.injective hyz)
      simp only [hfu] at h1
      exact Subtype.ext (mul_left_cancel h1)

end Chart

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
  [T2Space G]

/-- The dimension of the Lie algebra of a quotient by a unitary kernel is at most the covering
dimension of the group. -/
theorem finrank_le [FirstCountableTopology G] {N : Subgroup G} [N.Normal] (hN : UnitaryKernel N)
    [T2Space (G ⧸ N)] {L : EscapeLength (G ⧸ N)} (D : Flat.Control L) {n : ℕ}
    (hd : TopologyByExample.CoveringDimLe G n) : Module.finrank ℝ (Lie D) ≤ n := by
  by_contra! hlt
  obtain ⟨ι, _, _, σ, hσ, hi, -⟩ := hN.exists_faithful
  have : FiniteDimensional ℝ (Matrix ι ι ℂ) := FiniteDimensional.trans ℝ ℂ _
  let v (i : Fin (n + 1)) : Lie D := Module.finBasis ℝ (Lie D) (Fin.castLE hlt i)
  have hv : LinearIndependent ℝ v :=
    (Module.finBasis ℝ (Lie D)).linearIndependent.comp _ (Fin.castLE_injective hlt)
  have hb : LinearIndependent ℝ fun i ↦ Lie.diff hσ (v i) :=
    hv.map' (Lie.diffL (D := D) hσ).toLinearMap (LinearMap.ker_eq_bot.2 (diff_injective hσ hi))
  obtain ⟨U, hU, hinj⟩ := exists_injOn hb
  obtain ⟨ε, hε, hεU⟩ := Metric.nhds_basis_closedBall.mem_iff.1 hU
  choose Y hY using fun i ↦ hN.exists_lift (v i)
  let c (t : Fin (n + 1) → unitInterval) (i : Fin (n + 1)) : ℝ := ε * (t i : ℝ)
  have hcU (t) : c t ∈ U := hεU (by
    rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg hε.le]
    intro i
    rw [Real.norm_of_nonneg (mul_nonneg hε.le (t i).property.1)]
    exact mul_le_of_le_one_right hε.le (t i).property.2)
  let q (t : Fin (n + 1) → unitInterval) : G :=
    ((List.finRange (n + 1)).map fun i ↦ Y i (c t i)).prod
  have hq : Continuous q := continuous_list_prod _ fun i _ ↦ (Y i).continuous.comp
    (continuous_const.mul (continuous_subtypeVal.comp (continuous_apply i)))
  have hσq (t) : σ (q t : G ⧸ N) =
      ((List.finRange (n + 1)).map fun i ↦ exp (c t i • Lie.diff hσ (v i))).prod := by
    change (σ.comp (QuotientGroup.mk' N)) (q t) = _
    rw [map_list_prod, List.map_map]
    congr 1
    refine List.map_congr_left fun i _ ↦ ?_
    change σ ((Y i (c t i) : G) : G ⧸ N) = _
    rw [hY, Lie.rep_eq hσ (v i)]
  refine no_cube hd hq fun s t hst ↦ ?_
  have h1 : c s = c t := hinj (hcU s) (hcU t) (by
    change (List.map _ _).prod = (List.map _ _).prod
    rw [← hσq, ← hσq, hst])
  exact funext fun i ↦ Subtype.ext (mul_left_cancel₀ hε.ne' (congrFun h1 i))

/-- A compact group of covering dimension `n + 1` has a quotient by a unitary kernel with a Lie
algebra of dimension `n + 1`. -/
theorem exists_finrank_eq [FirstCountableTopology G] {n : ℕ}
    (hd : TopologyByExample.CoveringDimLe G (n + 1))
    (hn : ¬ TopologyByExample.CoveringDimLe G n) : ∃ (N : Subgroup G) (_ : N.Normal)
      (_ : UnitaryKernel N)
      (_ : T2Space (G ⧸ N)) (L : EscapeLength (G ⧸ N)) (D : Flat.Control L),
      Module.finrank ℝ (Lie D) = n + 1 := by
  by_contra! hcon
  refine hn (coveringDimLe_of_fibres fun m U hU hc ↦ ?_)
  let U' (i : Fin m) : Set (univ : Set G) := {x | (x : G) ∈ U i}
  have hU' : ⋃ i, U' i = univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hc.ge (mem_univ (x : G)))
    exact mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨W, hW, h⟩ := LocalGroup.exists_cover_neighbourhood (isCompact_univ (X := G)) U'
    (fun i ↦ (hU i).preimage continuous_subtypeVal) hU'
  obtain ⟨N, hN, hNW⟩ := UnitaryKernel.exists_mem_nhds hW
  have := hN.normal
  have := hN.isClosed
  have ht : T2Space (G ⧸ N) := inferInstance
  obtain ⟨L, ⟨D⟩⟩ := hN.exists_control
  obtain ⟨ι, _, _, σ, hσ, hi, -⟩ := hN.exists_faithful
  have : FiniteDimensional ℝ (Matrix ι ι ℂ) := FiniteDimensional.trans ℝ ℂ _
  have h1 := finrank_le hN D hd
  have h2 := hcon N hN.normal hN ht L D
  have h3 := coveringDimLe_finrank D hσ hi
  refine ⟨G ⧸ N, inferInstance, ht, QuotientGroup.mk, QuotientGroup.continuous_mk,
    TopologyByExample.CoveringDimLe.mono h3 (by omega), fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective y
  obtain ⟨i, hi⟩ := h ⟨x, mem_univ x⟩
  refine ⟨i, fun z hz ↦ hi ⟨z, mem_univ z⟩ (hNW ?_)⟩
  exact QuotientGroup.eq.1 (show (x : G ⧸ N) = z from (mem_singleton_iff.1 hz).symm)

end TopologyByExample.OpenProblems.Resolved.SevenSphere
