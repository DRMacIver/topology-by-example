/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.InnerProductSpace.Spectrum
public import Mathlib.Analysis.InnerProductSpace.Projection.Submodule
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# Common eigenvectors of a compact self-adjoint operator and commuting isometries

Let `T` be a compact self-adjoint operator on a complex Hilbert space `E`, and let `L i` be a
family of pairwise commuting linear isometries of `E`, each commuting with `T`. Suppose some
`L i₀` moves a vector `y` of the range of `T`. Then there are a nonzero eigenvalue `μ` of `T`
and a vector `v ≠ 0` that is an eigenvector of `T` for `μ` and simultaneously an eigenvector of
every `L i`, with the eigenvalue of `L i₀` different from `1`.

This is a standard piece of functional analysis, used in the proof of the Peter–Weyl theorem for
compact abelian groups (with `T` a convolution operator and `L i` the translations). The proof:

* By the spectral theorem for compact self-adjoint operators, the eigenspaces of `T` have trivial
  joint orthogonal complement. If `L i₀` fixed every eigenspace with nonzero eigenvalue
  pointwise, then for `w` orthogonal to the fixed space `K` of `L i₀` the vector `T w` would be
  orthogonal to every eigenspace, hence zero; so the range of `T` would lie in `Kᗮᗮ = K`.
* Hence `L i₀` is not the identity on some eigenspace `V` of `T` with eigenvalue `μ ≠ 0`, which
  is finite-dimensional and invariant under every `L i`. Inside `V`, the orthogonal complement of
  the fixed vectors of `L i₀` is nonzero and invariant under the isometry `L i₀`, so carries an
  eigenvector of `L i₀` whose eigenvalue `c₀` is not `1`.
* The space of vectors of `V` with `L i₀ v = c₀ • v` is finite-dimensional, nonzero and invariant
  under the commuting family; a nonzero invariant subspace of least dimension consists of common
  eigenvectors of the whole family.

The surjectivity of the isometries is not needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Module Module.End

section Algebra

variable {E : Type*} [AddCommGroup E] [Module ℂ E]

/-- A complex linear map with a nonzero finite-dimensional invariant subspace `W` has an
eigenvector in `W`. -/
theorem exists_eigenvector_of_invariant (A : E →ₗ[ℂ] E) (W : Submodule ℂ E)
    [FiniteDimensional ℂ W] (hW : W ≠ ⊥) (hA : ∀ w ∈ W, A w ∈ W) :
    ∃ c : ℂ, ∃ w ∈ W, w ≠ 0 ∧ A w = c • w := by
  have : Nontrivial W := Submodule.nontrivial_iff_ne_bot.mpr hW
  obtain ⟨c, hc⟩ := Module.End.exists_eigenvalue (A.restrict hA)
  obtain ⟨w, hw, hw0⟩ := hc.exists_hasEigenvector
  rw [mem_eigenspace_iff] at hw
  refine ⟨c, w, w.property, fun h => hw0 (Subtype.ext h), ?_⟩
  simpa [LinearMap.restrict_apply] using congrArg Subtype.val hw

/-- A family of pairwise commuting complex linear maps with a common nonzero finite-dimensional
invariant subspace `W₀` has a common eigenvector in `W₀`. -/
theorem exists_common_eigenvector_of_commute {ι : Type*} (A : ι → E →ₗ[ℂ] E)
    (hcomm : ∀ i j x, A i (A j x) = A j (A i x)) (W₀ : Submodule ℂ E) [FiniteDimensional ℂ W₀]
    (hW₀ : W₀ ≠ ⊥) (hinv : ∀ i, ∀ w ∈ W₀, A i w ∈ W₀) :
    ∃ v ∈ W₀, v ≠ 0 ∧ ∃ c : ι → ℂ, ∀ i, A i v = c i • v := by
  let P : Set (Submodule ℂ E) := {W | W ≤ W₀ ∧ W ≠ ⊥ ∧ ∀ i, ∀ w ∈ W, A i w ∈ W}
  obtain ⟨W, ⟨hWle, hWne, hWinv⟩, hmin⟩ :=
    (measure fun W : Submodule ℂ E => finrank ℂ W).wf.has_min P ⟨W₀, le_rfl, hW₀, hinv⟩
  have : FiniteDimensional ℂ W := Submodule.finiteDimensional_of_le hWle
  obtain ⟨v, hvW, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hWne
  refine ⟨v, hWle hvW, hv0, ?_⟩
  have key : ∀ i, ∃ c : ℂ, A i v = c • v := by
    intro i
    obtain ⟨c, w, hwW, hw0, hw⟩ := exists_eigenvector_of_invariant (A i) W hWne (hWinv i)
    let W' := W ⊓ eigenspace (A i) c
    have hW'P : W' ∈ P := by
      refine ⟨inf_le_left.trans hWle, ?_, ?_⟩
      · rw [Submodule.ne_bot_iff]
        exact ⟨w, ⟨hwW, mem_eigenspace_iff.mpr hw⟩, hw0⟩
      · intro j u hu'
        obtain ⟨huW, hu⟩ := Submodule.mem_inf.mp hu'
        rw [mem_eigenspace_iff] at hu
        refine Submodule.mem_inf.mpr ?_
        refine ⟨hWinv j u huW, mem_eigenspace_iff.mpr ?_⟩
        rw [hcomm i j, hu, map_smul]
    have hle : finrank ℂ W ≤ finrank ℂ W' := not_lt.mp (hmin W' hW'P)
    have hEq : W' = W := Submodule.eq_of_le_of_finrank_le inf_le_left hle
    have hv' : v ∈ W' := hEq ▸ hvW
    exact ⟨c, mem_eigenspace_iff.mp hv'.2⟩
  choose c hc using key
  exact ⟨c, hc⟩

end Algebra

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

/-- Let `T` be a compact self-adjoint operator on a complex Hilbert space and `L i` a family of
pairwise commuting linear isometries commuting with `T`. If some `L i₀` moves a vector of the
range of `T`, then there is a common eigenvector `v` of `T` (for a nonzero eigenvalue `μ`) and
of all `L i` (with eigenvalues `c i`), such that `c i₀ ≠ 1`. -/
theorem exists_common_eigenvector {ι : Type*} (T : E →L[ℂ] E) (hT : IsCompactOperator T)
    (hTs : (T : E →ₗ[ℂ] E).IsSymmetric)
    (L : ι → E →L[ℂ] E) (hLiso : ∀ i x, ‖L i x‖ = ‖x‖)
    (hcomm : ∀ i j, (L i).comp (L j) = (L j).comp (L i))
    (hTL : ∀ i, T.comp (L i) = (L i).comp T)
    {i₀ : ι} {y : E} (hy : y ∈ LinearMap.range (T : E →ₗ[ℂ] E)) (hne : L i₀ y ≠ y) :
    ∃ (μ : ℂ) (v : E) (c : ι → ℂ), μ ≠ 0 ∧ v ≠ 0 ∧ T v = μ • v ∧
      (∀ i, L i v = c i • v) ∧ c i₀ ≠ 1 := by
  have hcomm' : ∀ i j x, L i (L j x) = L j (L i x) := fun i j x => by
    simpa using congrArg (fun f : E →L[ℂ] E => f x) (hcomm i j)
  have hTL' : ∀ i x, T (L i x) = L i (T x) := fun i x => by
    simpa using congrArg (fun f : E →L[ℂ] E => f x) (hTL i)
  -- Step 1: `L i₀` is not the identity on some eigenspace of `T` with nonzero eigenvalue.
  have hA : ∃ μ : ℂ, μ ≠ 0 ∧ ∃ v ∈ eigenspace (T : E →ₗ[ℂ] E) μ, L i₀ v ≠ v := by
    by_contra! h
    apply hne
    let K : Submodule ℂ E := LinearMap.eqLocus (L i₀ : E →ₗ[ℂ] E) LinearMap.id
    have hKc : IsClosed (K : Set E) := isClosed_eq (L i₀).continuous continuous_id
    have : CompleteSpace K := hKc.completeSpace_coe
    have hyK : y ∈ Kᗮᗮ := by
      obtain ⟨x, rfl⟩ := hy
      rw [Submodule.mem_orthogonal]
      intro w hw
      have hTw : T w ∈ (⨆ μ, eigenspace (T : E →ₗ[ℂ] E) μ)ᗮ := by
        rw [← Submodule.iInf_orthogonal, Submodule.mem_iInf]
        intro μ
        rw [Submodule.mem_orthogonal]
        intro u hu
        have hu' := mem_eigenspace_iff.mp hu
        have h1 := hTs u w
        simp only [ContinuousLinearMap.coe_coe] at h1 hu'
        rw [← h1, hu', inner_smul_left]
        by_cases hμ : μ = 0
        · simp [hμ]
        · have huK : u ∈ K := LinearMap.mem_eqLocus.mpr (h μ hμ u hu)
          rw [Submodule.inner_right_of_mem_orthogonal huK hw, mul_zero]
      rw [ContinuousLinearMap.orthogonalComplement_iSup_eigenspaces_eq_bot hT hTs,
        Submodule.mem_bot] at hTw
      have h1 := hTs w x
      simp only [ContinuousLinearMap.coe_coe] at h1 ⊢
      rw [← h1, hTw, inner_zero_left]
    rw [Submodule.orthogonal_orthogonal] at hyK
    exact LinearMap.mem_eqLocus.mp hyK
  obtain ⟨μ, hμ, v₁, hv₁V, hLv₁⟩ := hA
  -- Step 2: the eigenspace `V`, and an eigenvalue `c₀ ≠ 1` of `L i₀` on it.
  set V := eigenspace (T : E →ₗ[ℂ] E) μ with hVdef
  have hVfd : FiniteDimensional ℂ V :=
    ContinuousLinearMap.finite_dimensional_eigenspace hT μ hμ
  have hVinv : ∀ j, ∀ v ∈ V, L j v ∈ V := by
    intro j v hv
    have hv' := mem_eigenspace_iff.mp hv
    simp only [ContinuousLinearMap.coe_coe] at hv'
    refine mem_eigenspace_iff.mpr ?_
    simp only [ContinuousLinearMap.coe_coe]
    rw [hTL', hv', map_smul]
  let F : Submodule ℂ E := V ⊓ LinearMap.eqLocus (L i₀ : E →ₗ[ℂ] E) LinearMap.id
  have : FiniteDimensional ℂ F := Submodule.finiteDimensional_of_le inf_le_left
  obtain ⟨p, hpF, q, hqF, hv₁pq⟩ := F.exists_add_mem_mem_orthogonal v₁
  let G : Submodule ℂ E := V ⊓ Fᗮ
  have : FiniteDimensional ℂ G := Submodule.finiteDimensional_of_le inf_le_left
  have hqV : q ∈ V := by
    have : q = v₁ - p := by rw [hv₁pq]; abel
    rw [this]
    exact V.sub_mem hv₁V hpF.1
  have hGne : G ≠ ⊥ := by
    rw [Submodule.ne_bot_iff]
    refine ⟨q, ⟨hqV, hqF⟩, ?_⟩
    rintro rfl
    apply hLv₁
    rw [hv₁pq, add_zero]
    exact LinearMap.mem_eqLocus.mp hpF.2
  let Li : E →ₗᵢ[ℂ] E := { toLinearMap := (L i₀ : E →ₗ[ℂ] E), norm_map' := hLiso i₀ }
  have hGinv : ∀ u ∈ G, (L i₀ : E →ₗ[ℂ] E) u ∈ G := by
    intro u hu
    obtain ⟨huV, huF⟩ := Submodule.mem_inf.mp hu
    refine Submodule.mem_inf.mpr ⟨hVinv i₀ u huV, ?_⟩
    rw [Submodule.mem_orthogonal]
    intro f hf
    have hff : L i₀ f = f := LinearMap.mem_eqLocus.mp hf.2
    have := Li.inner_map_map f u
    simp only [Li, LinearIsometry.coe_mk, ContinuousLinearMap.coe_coe] at this ⊢
    rw [hff] at this
    rw [this]
    exact Submodule.inner_right_of_mem_orthogonal hf huF
  obtain ⟨c₀, u, ⟨huV, huF⟩, hu0, hLu⟩ :=
    exists_eigenvector_of_invariant (L i₀ : E →ₗ[ℂ] E) G hGne hGinv
  simp only [ContinuousLinearMap.coe_coe] at hLu
  have hc₀ : c₀ ≠ 1 := by
    rintro rfl
    rw [one_smul] at hLu
    have huF' : u ∈ F := ⟨huV, LinearMap.mem_eqLocus.mpr hLu⟩
    exact hu0 (inner_self_eq_zero.mp (Submodule.inner_right_of_mem_orthogonal huF' huF))
  -- Step 3: a common eigenvector of the family inside `V ⊓ eigenspace (L i₀) c₀`.
  let W₀ : Submodule ℂ E := V ⊓ eigenspace (L i₀ : E →ₗ[ℂ] E) c₀
  have : FiniteDimensional ℂ W₀ := Submodule.finiteDimensional_of_le inf_le_left
  have hW₀ne : W₀ ≠ ⊥ := by
    rw [Submodule.ne_bot_iff]
    exact ⟨u, ⟨huV, mem_eigenspace_iff.mpr hLu⟩, hu0⟩
  have hW₀inv : ∀ j, ∀ w ∈ W₀, (L j : E →ₗ[ℂ] E) w ∈ W₀ := by
    intro j w hw''
    obtain ⟨hwV, hw⟩ := Submodule.mem_inf.mp hw''
    have hw' := mem_eigenspace_iff.mp hw
    simp only [ContinuousLinearMap.coe_coe] at hw' ⊢
    refine Submodule.mem_inf.mpr ⟨hVinv j w hwV, mem_eigenspace_iff.mpr ?_⟩
    simp only [ContinuousLinearMap.coe_coe]
    rw [hcomm', hw', map_smul]
  obtain ⟨v, ⟨hvV, hvL⟩, hv0, c, hc⟩ :=
    exists_common_eigenvector_of_commute (fun j => (L j : E →ₗ[ℂ] E))
      (fun i j x => hcomm' i j x) W₀ hW₀ne hW₀inv
  simp only [ContinuousLinearMap.coe_coe] at hc
  have hvL' := mem_eigenspace_iff.mp hvL
  have hvT := mem_eigenspace_iff.mp hvV
  simp only [ContinuousLinearMap.coe_coe] at hvL' hvT
  refine ⟨μ, v, c, hμ, hv0, hvT, hc, ?_⟩
  have : c i₀ = c₀ := smul_left_injective ℂ hv0 ((hc i₀).symm.trans hvL')
  rwa [this]

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
