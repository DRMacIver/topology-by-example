/-
Copyright (c) 2026 Deklan Webster, David R. MacIver, Lucas Wiman,
  Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver, Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.Continuous
public import Mathlib.Analysis.InnerProductSpace.Projection.Submodule
public import Mathlib.Analysis.InnerProductSpace.Spectrum
public import Mathlib.Analysis.Normed.Operator.Compact.Basic
public import Mathlib.Analysis.Normed.Order.Lattice
public import Mathlib.Basic.Countable.Basic
public import Mathlib.Basic.Denumerable
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Nat.Find
public import Mathlib.Data.Rat.Denumerable
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.Order.ConditionallyCompleteLattice.WithTop
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Homotopy.HomotopyGroup
public import Mathlib.Topology.Homotopy.Product
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.MetricSpace.Equicontinuity
public import Mathlib.Topology.NhdsKer
import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.WithTop
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UniformSpace.Ascoli

/-!
# `TopologyByExample.Theorems.SparseTwin012`

Sparse DAG bundle of 14 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BaireUncountableOpen
section _Consolidated_001

/-!
# Open sets in Baire spaces without isolated points are uncountable

In a Baire `T₁` space without isolated points every nonempty open set is uncountable:
the complements of the points of a countable open set are dense open sets, and their
intersection misses it.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- In a Baire `T₁` space without isolated points, every nonempty open set is uncountable. -/
theorem notCountableOfIsOpen {X : Type*} [TopologicalSpace X] [BaireSpace X] [T1Space X]
    (hiso : ∀ x : X, ¬ IsOpen ({x} : Set X)) {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) :
    ¬ U.Countable := by
  intro hc
  have hd : Dense (⋂ x ∈ U, ({x}ᶜ : Set X)) :=
    dense_biInter_of_isOpen (fun x _ ↦ isOpen_compl_singleton) hc
      (fun x _ ↦ dense_compl_singleton_iff_not_open.2 (hiso x))
  obtain ⟨y, hyU, hy⟩ := hd.inter_open_nonempty U hU hne
  exact (mem_iInter₂.1 hy y hyU) rfl

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.ClosedDiscreteSubset
section _Consolidated_002

/-!
# Closed discrete subsets of noncompact Lindelöf spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Filter Topology
namespace TopologyByExample

/-- A noncompact Lindelöf T₁ space contains an infinite closed discrete subset. -/
theorem exists_infinite_closed_discrete_of_not_compact
    (X : Type*) [TopologicalSpace X] [T1Space X] [LindelofSpace X]
    (h : ¬ CompactSpace X) :
    ∃ D : Set X, D.Infinite ∧ IsClosed D ∧ IsDiscrete D := by
  have hn : ¬ IsCountablyCompact (Set.univ : Set X) := by
    intro hc
    exact h ⟨isLindelof_univ.isCompact hc⟩
  rw [isCountablyCompact_iff_infinite_subset_has_accPt] at hn
  push Not at hn
  obtain ⟨D, _, hD, ha⟩ := hn
  refine ⟨D, hD, ?_⟩
  apply compl_mem_codiscrete_iff.mp
  rw [mem_codiscrete_accPt]
  simpa using fun x => ha x (Set.mem_univ x)

/-- The closed discrete subset may be chosen countable and to contain a prescribed point. -/
theorem exists_countable_infinite_closed_discrete_containing
    {X : Type*} [TopologicalSpace X] [T1Space X] [LindelofSpace X]
    (h : ¬ CompactSpace X) (p : X) :
    ∃ A : Set X, p ∈ A ∧ A.Countable ∧ A.Infinite ∧ IsClosed A ∧ IsDiscrete A := by
  obtain ⟨D, hD, hc, hd⟩ := exists_infinite_closed_discrete_of_not_compact X h
  obtain ⟨E, hED, hEc, hEi⟩ := hD.exists_subset_countable_infinite
  have hEclosed := isClosed_of_subset_discrete_closed hED hd hc
  have hEdiscrete := hd.mono hED
  refine ⟨{p} ∪ E, by simp, (Set.countable_singleton p).union hEc,
    hEi.mono Set.subset_union_right, isClosed_singleton.union hEclosed, ?_⟩
  exact (Set.subsingleton_singleton.isDiscrete).union hEdiscrete
    isClosed_singleton hEclosed

/-- A discrete subset of a perfect space has empty interior. -/
theorem interior_eq_empty_of_isDiscrete
    {X : Type*} [TopologicalSpace X] [PerfectSpace X]
    {A : Set X} (hA : IsDiscrete A) : interior A = ∅ := by
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨U, hU, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hA x
    (interior_subset hx)
  have he' : U ∩ interior A = {x} := by
    apply Set.Subset.antisymm
    · exact (Set.inter_subset_inter_right _ interior_subset).trans he.le
    · rw [Set.singleton_subset_iff]
      exact ⟨(he.ge (Set.mem_singleton x)).1, hx⟩
  exact not_isOpen_singleton x (he' ▸ hU.inter isOpen_interior)

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompactAbelian.CommonEigen
section _Consolidated_003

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

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompactAbelian.L2ConvolutionBasic
section _Consolidated_004

/-!
# Evaluating a continuous family of vectors against a vector is a compact operator

Let `X` be a compact space, `E` a complex inner product space and `φ : C(X, E)` a continuous
family of vectors. The map sending `f : E` to the continuous function `x ↦ ⟪φ x, f⟫` is a
bounded linear operator `evalCLM φ : E →L[ℂ] C(X, ℂ)`, and it is a compact operator: the image
of the unit ball consists of functions bounded by `‖φ‖` and satisfying
`‖F x - F y‖ ≤ ‖φ x - φ y‖`, a family that is equicontinuous and pointwise bounded, hence
relatively compact by the Arzelà–Ascoli theorem.

In the proof of the abelian Peter–Weyl theorem this is how convolution operators on `L²` of a
compact group are seen to be compact: such an operator is `evalCLM φ` followed by the inclusion
of continuous functions into `L²`, for a suitable `φ` built from the convolution kernel.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]
  {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

/-- The linear map `f ↦ (x ↦ ⟪φ x, f⟫)` from `E` to continuous functions on `X`. -/
noncomputable def evalLM (φ : C(X, E)) : E →ₗ[ℂ] C(X, ℂ) where
  toFun f := ⟨fun x => inner ℂ (φ x) f, φ.continuous.inner continuous_const⟩
  map_add' f g := by ext x; simp [inner_add_right]
  map_smul' c f := by ext x; simp [inner_smul_right]

/-- The bounded linear operator `f ↦ (x ↦ ⟪φ x, f⟫)` from `E` to continuous functions on the
compact space `X`, of norm at most `‖φ‖`. -/
noncomputable def evalCLM (φ : C(X, E)) : E →L[ℂ] C(X, ℂ) :=
  (evalLM φ).mkContinuous ‖φ‖ fun f => by
    refine (ContinuousMap.norm_le _ (by positivity)).mpr fun x => ?_
    calc ‖inner ℂ (φ x) f‖ ≤ ‖φ x‖ * ‖f‖ := norm_inner_le_norm _ _
      _ ≤ ‖φ‖ * ‖f‖ := by gcongr; exact φ.norm_coe_le_norm x

@[simp]
theorem evalCLM_apply (φ : C(X, E)) (f : E) (x : X) :
    evalCLM φ f x = inner ℂ (φ x) f := rfl

/-- The operator `evalCLM φ` is compact. -/
theorem isCompactOperator_evalCLM (φ : C(X, E)) : IsCompactOperator (evalCLM φ) := by
  set C := ‖φ‖
  let P : Set (X → ℂ) :=
    {F | ∀ x, ‖F x‖ ≤ C ∧ ∀ y, ‖F x - F y‖ ≤ ‖φ x - φ y‖}
  let S : Set C(X, ℂ) := {F | ∀ x, ‖F x‖ ≤ C ∧ ∀ y, ‖F x - F y‖ ≤ ‖φ x - φ y‖}
  have hPS : ContinuousMap.toFun '' S = P := by
    ext F
    constructor
    · rintro ⟨G, hG, rfl⟩
      exact hG
    · intro hF
      refine ⟨⟨F, ?_⟩, hF, rfl⟩
      refine continuous_iff_continuousAt.mpr fun x₀ => ?_
      rw [ContinuousAt, Metric.tendsto_nhds]
      intro ε hε
      have := (Metric.tendsto_nhds.mp (φ.continuous.tendsto x₀)) ε hε
      filter_upwards [this] with x hx
      rw [dist_eq_norm] at hx ⊢
      exact (hF x).2 x₀ |>.trans_lt hx
  have hPc : IsCompact P := by
    have hK : IsCompact (Set.pi univ fun _ : X => Metric.closedBall (0 : ℂ) C) :=
      isCompact_univ_pi fun _ => isCompact_closedBall _ _
    refine hK.of_isClosed_subset ?_ ?_
    · simp only [P, Set.ofPred_forall, Set.ofPred_and]
      refine isClosed_iInter fun x => IsClosed.inter ?_ (isClosed_iInter fun y => ?_)
      · exact isClosed_le (continuous_norm.comp (continuous_apply x)) continuous_const
      · exact isClosed_le
          (continuous_norm.comp ((continuous_apply x).sub (continuous_apply y)))
          continuous_const
    · intro F hF x _
      simpa using (hF x).1
  have hSc : IsCompact S := by
    refine ArzelaAscoli.isCompact_of_equicontinuous S (hPS ▸ hPc) ?_
    intro x₀
    rw [Metric.equicontinuousAt_iff_right]
    intro ε hε
    have := (Metric.tendsto_nhds.mp (φ.continuous.tendsto x₀)) ε hε
    filter_upwards [this] with x hx
    rintro ⟨F, hF⟩
    rw [dist_eq_norm]
    rw [dist_eq_norm] at hx
    calc ‖F x₀ - F x‖ ≤ ‖φ x₀ - φ x‖ := (hF x₀).2 x
      _ = ‖φ x - φ x₀‖ := norm_sub_rev _ _
      _ < ε := hx
  refine (isCompactOperator_iff_image_closedBall_subset_compact
    (evalCLM φ : E →ₗ[ℂ] C(X, ℂ)) one_pos).mpr ⟨S, hSc, ?_⟩
  rintro _ ⟨f, hf, rfl⟩
  have hf' : ‖f‖ ≤ 1 := by simpa using hf
  intro x
  refine ⟨?_, fun y => ?_⟩
  · calc ‖inner ℂ (φ x) f‖ ≤ ‖φ x‖ * ‖f‖ := norm_inner_le_norm _ _
      _ ≤ C * 1 := by gcongr; exact φ.norm_coe_le_norm x
      _ = C := mul_one _
  · change ‖inner ℂ (φ x) f - inner ℂ (φ y) f‖ ≤ _
    rw [← inner_sub_left]
    calc ‖inner ℂ (φ x - φ y) f‖ ≤ ‖φ x - φ y‖ * ‖f‖ := norm_inner_le_norm _ _
      _ ≤ ‖φ x - φ y‖ * 1 := by gcongr
      _ = ‖φ x - φ y‖ := mul_one _

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
section _Consolidated_005

/-!
# Ordinal combinatorics on `ω₂`: number of steps of minimal walks

This file sets up the ordinal combinatorics behind a ZFC Dowker space of cardinality `ℵ₂`.

* `Omega2` is the well-ordered type of order type `ω₂` and `E` is the set of its points of
  cofinality `ω₁`. We show that `E` is stationary, so Fodor's pressing-down lemma (from Mathlib)
  applies to it (`exists_cofinal_fiber`).
* Points of `E` bound countable sets below them (`exists_bound_of_mem_E`), and below a point
  outside `E` there is a countable cofinal set (`exists_countable_cofinal_of_not_mem_E`).
* For every `η` we fix an injection of the initial segment below `η` into `ω₁`, and let
  `nxt ξ η` be the point of `[ξ, η)` with least code. This plays the role of `min (C_η \ ξ)` for
  a `C`-sequence: the step function is locally constant from the left at every point of `E`
  (`nxt_stable`).
* `rho2 ξ η` is the number of steps of the walk from `η` down to `ξ` along `nxt`, and it is
  additive near points of `E` (`rho2_add`).

## References

* R. R. Carvalho and V. de O. Rodrigues, *A Dowker P-space of cardinality ℵ₂ in ZFC*,
  arXiv:2612.09821v1 (2026), preprint, §2 and Definitions 6.1–6.2, Proposition 6.3 (read in
  full). The file follows that paper with one departure: instead of a `C`-sequence of clubs
  avoiding `E`, each `C_η` is implicitly the set of "record" points of an injection into `ω₁`,
  which has order type at most `ω₁`; Proposition 6.3 only uses that a point of `E` is not an
  accumulation point of `C_η`, and that holds for this choice.
* S. Todorčević, *Walks on ordinals and their characteristics* (the function `ρ₂`), not read.

Part of this file is adapted from the library's `TopologyByExample.Theorems.StationaryOrdinal`
(written by Codex, OpenAI's AI model, working under the direction of David R. MacIver), where the
corresponding lemmas are private and stated for a different cardinal, so they cannot be imported:
the basic facts about `Omega2` (its cofinality, `NoMaxOrder`, the size of initial segments), the
stationarity proof for `E`, the injections `code`, and the idea that the point of least code
above a given point is locally constant from the left at points of large cofinality (there the
"first member of a short enumeration bounding a point"), which is used here for `nxt_stable`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Cardinal Order

namespace TopologyByExample.DowkerAlephTwo

/-- The well-ordered type of order type `ω₂`. -/
abbrev Omega2 : Type := (succ ℵ₁ : Cardinal.{0}).ord.ToType

/-- The well-ordered type of order type `ω₁`. -/
abbrev Omega1 : Type := (ℵ₁ : Cardinal.{0}).ord.ToType

theorem isRegular_succ_aleph_one : (succ ℵ₁ : Cardinal.{0}).IsRegular :=
  isRegular_succ (aleph0_le_aleph 1)

instance : Nonempty Omega2 := Cardinal.nonempty_ord_toType isRegular_succ_aleph_one.ne_zero

theorem cof_omega2 : Order.cof Omega2 = succ ℵ₁ :=
  (Ordinal.cof_toType _).trans isRegular_succ_aleph_one.cof_ord

theorem mk_omega2 : #Omega2 = succ ℵ₁ := by simp [Omega2]

theorem mk_omega1 : #Omega1 = ℵ₁ := by simp [Omega1]

instance : IsRegularCardinalOrder Omega2 where
  type_lt_le_ord_cof := by rw [cof_omega2, Ordinal.type_toType]

theorem aleph0_lt_cof_omega2 : ℵ₀ < Order.cof Omega2 := by
  rw [cof_omega2]
  exact aleph0_lt_aleph_one.trans (lt_succ _)

instance : NoMaxOrder Omega2 where
  exists_gt a := by
    by_contra! h
    have hc : Order.cof Omega2 = 1 := Order.cof_eq_one_iff.mpr ⟨a, h⟩
    exact (aleph0_lt_cof_omega2.trans_le (by rw [hc]; exact one_le_aleph0)).false

/-- Initial segments of `ω₂` have cardinality at most `ℵ₁`. -/
theorem mk_Iio_le (b : Omega2) : #(Iio b) ≤ ℵ₁ := by
  have h := Cardinal.mk_Iio_lt b (by rw [mk_omega2, Ordinal.type_toType])
  rw [mk_omega2] at h
  exact lt_succ_iff.mp h

/-- Initial segments of `ω₁` are countable. -/
theorem countable_Iio_omega1 (c : Omega1) : (Iio c).Countable := by
  have h := Cardinal.mk_Iio_lt c (by rw [mk_omega1, Ordinal.type_toType])
  rw [mk_omega1] at h
  exact le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp h)

/-- Countable subsets of `ω₂` are bounded. -/
theorem exists_gt_of_countable {S : Set Omega2} (hS : S.Countable) : ∃ b, ∀ s ∈ S, s < b := by
  by_contra h
  have hcof : IsCofinal S := by
    intro x
    by_contra hx
    push Not at hx
    exact h ⟨x, hx⟩
  have h1 := Order.cof_le hcof
  have h2 : #S ≤ ℵ₀ := le_aleph0_iff_set_countable.mpr hS
  exact (aleph0_lt_cof_omega2.trans_le (h1.trans h2)).false

/-- An unbounded subset of `ω₂` is uncountable. -/
theorem not_countable_of_unbounded {S : Set Omega2} (hS : ∀ θ, ∃ s ∈ S, θ < s) :
    ¬ S.Countable := fun hc ↦ by
  obtain ⟨b, hb⟩ := exists_gt_of_countable hc
  obtain ⟨s, hs, hbs⟩ := hS b
  exact (hb s hs).asymm hbs

/-! ### Points of cofinality `ω₁` -/

/-- The points of `ω₂` of cofinality `ω₁`. -/
def E : Set Omega2 := {x | Order.cof (Iio x) = ℵ₁}

/-- A point of `E` bounds every countable set of smaller points strictly below itself. -/
theorem exists_bound_of_mem_E {δ : Omega2} (hδ : δ ∈ E) {S : Set Omega2} (hS : S.Countable)
    (hSδ : ∀ s ∈ S, s < δ) : ∃ γ < δ, ∀ s ∈ S, s < γ := by
  by_contra h
  push Not at h
  let T : Set (Iio δ) := Subtype.val ⁻¹' S
  have hT : IsCofinal T := by
    intro x
    obtain ⟨s, hs, hxs⟩ := h x.val x.property
    exact ⟨⟨s, hSδ s hs⟩, hs, hxs⟩
  have h1 := Order.cof_le hT
  have h2 : #T ≤ ℵ₀ :=
    le_aleph0_iff_set_countable.mpr (hS.preimage Subtype.val_injective)
  have hE : Order.cof (Iio δ) = ℵ₁ := hδ
  rw [hE] at h1
  exact (aleph0_lt_aleph_one.trans_le (h1.trans h2)).false

/-- A point of `E` has a smaller point. -/
theorem exists_lt_of_mem_E {δ : Omega2} (hδ : δ ∈ E) : ∃ γ, γ < δ := by
  have hE : Order.cof (Iio δ) = ℵ₁ := hδ
  have : Nonempty (Iio δ) := Order.cof_ne_zero_iff.mp (by rw [hE]; exact aleph_pos 1 |>.ne')
  obtain ⟨⟨γ, hγ⟩⟩ := this
  exact ⟨γ, hγ⟩

/-- Below a point outside `E` there is a countable cofinal set. -/
theorem exists_countable_cofinal_of_not_mem_E {β : Omega2} (hβ : β ∉ E) :
    ∃ S : Set Omega2, S.Countable ∧ (∀ s ∈ S, s < β) ∧ ∀ γ < β, ∃ s ∈ S, γ ≤ s := by
  obtain ⟨T, hT, hTc⟩ := Order.exists_cof_eq (Iio β)
  have hle : Order.cof (Iio β) ≤ ℵ₁ := (Order.cof_le_cardinalMk (α := Iio β)).trans (mk_Iio_le β)
  have hlt : Order.cof (Iio β) < ℵ₁ := lt_of_le_of_ne hle hβ
  refine ⟨Subtype.val '' T, ?_, ?_, ?_⟩
  · exact (le_aleph0_iff_set_countable.mp (hTc ▸ lt_aleph_one_iff.mp hlt)).image _
  · rintro _ ⟨x, -, rfl⟩
    exact x.property
  · intro γ hγ
    obtain ⟨y, hy, hle⟩ := hT ⟨γ, hγ⟩
    exact ⟨y, ⟨y, hy, rfl⟩, hle⟩

open Ordinal in
/-- The points of cofinality `ω₁` form a stationary subset of `ω₂`. -/
theorem isStationary_E : IsStationary E := by
  classical
  intro C hC
  have ht : (ℵ₁ : Cardinal.{0}).ord < typeLT Omega2 := by
    rw [Ordinal.type_toType]
    exact ord_strictMono (lt_succ _)
  let x : Omega2 := Ordinal.enum (α := Omega2) (· < ·) ⟨(ℵ₁ : Cardinal.{0}).ord, ht⟩
  have hx : Order.cof (Iio x) = ℵ₁ := by
    rw [Order.cof_Iio, Ordinal.typein_enum, isRegular_aleph_one.cof_ord]
  let f := Subtype.val ∘ Order.enum C hC.isCofinal
  have hf := hC.isNormal_enum
  have hn : Nonempty (Iio x) := by
    by_contra! he
    have : IsEmpty (Iio x) := he
    have hzero : Order.cof (Iio x) = 0 := by simp
    exact (aleph_pos 1).ne' (by rw [← hx, hzero])
  have hsup : IsLUB (Iio x) x := by
    refine ⟨fun a ha ↦ ha.le, fun a ha ↦ le_of_not_gt fun hax ↦ ?_⟩
    have top : IsTop (⟨a, hax⟩ : Iio x) := fun z ↦ ha z.property
    have hc : Order.cof (Iio x) = 1 := Order.cof_eq_one_iff.mpr ⟨_, top⟩
    exact (one_lt_aleph0.trans aleph0_lt_aleph_one).ne' (by rw [← hx, hc])
  let g : Iio x → Iio (f x) := fun z ↦ ⟨f z, hf.strictMono z.property⟩
  have hg : StrictMono g := fun _ _ h ↦ hf.strictMono h
  have hcof : IsCofinal (range g) := by
    intro z
    obtain ⟨_, ⟨a, ha, rfl⟩, hz, _⟩ :=
      (hf.leftOrdContinuous (Set.nonempty_coe_sort.mp hn) hsup).exists_between z.property
    exact ⟨g ⟨a, ha⟩, mem_range_self _, hz.le⟩
  exact ⟨f x, (Order.cof_congr_of_strictMono hg hcof).symm.trans hx,
    (Order.enum C hC.isCofinal x).property⟩

/-- **Fodor's lemma on `E`**, in the form used here: a regressive function on `E` is constant on
an unbounded subset of `E`. -/
theorem exists_cofinal_fiber {h : Omega2 → Omega2} (hh : ∀ x ∈ E, h x < x) :
    ∃ a, ∀ θ, ∃ η ∈ E, h η = a ∧ θ < η := by
  obtain ⟨a, ha⟩ := exists_isStationary_preimage_singleton aleph0_lt_cof_omega2.ne'
    isStationary_E hh
  refine ⟨a, fun θ ↦ ?_⟩
  obtain ⟨θ', hθ'⟩ := exists_gt θ
  obtain ⟨η, ⟨hηE, hηa⟩, hle⟩ := ha.isCofinal θ'
  exact ⟨η, hηE, hηa, hθ'.trans_le hle⟩

/-! ### Codes and the step function -/

/-- A fixed injection of the points below `η` into `ω₁`. -/
def code (η : Omega2) : Iio η ↪ Omega1 :=
  ((Cardinal.le_def _ _).mp ((mk_Iio_le η).trans_eq mk_omega1.symm)).some

/-- The next step of the walk from `η` towards `ξ < η`: the point of `[ξ, η)` with least code.
(Defined to be `η` when `η ≤ ξ`.) -/
def nxt (ξ η : Omega2) : Omega2 :=
  if h : ξ < η then
    (Function.argminOn (code η) {y : Iio η | ξ ≤ y.val} ⟨⟨ξ, h⟩, show ξ ≤ ξ from le_rfl⟩ :
      Iio η).val
  else η

theorem nxt_spec {ξ η : Omega2} (h : ξ < η) :
    ∃ hy : nxt ξ η < η, ξ ≤ nxt ξ η ∧
      ∀ y (hy' : y < η), ξ ≤ y → code η ⟨nxt ξ η, hy⟩ ≤ code η ⟨y, hy'⟩ := by
  have hne : ({y : Iio η | ξ ≤ y.val} : Set (Iio η)).Nonempty := ⟨⟨ξ, h⟩, show ξ ≤ ξ from le_rfl⟩
  set m := Function.argminOn (code η) {y : Iio η | ξ ≤ y.val} hne with hm
  have hval : nxt ξ η = m.val := by simp only [nxt, h, ↓reduceDIte, hm]
  have hmem : ξ ≤ m.val := Function.argminOn_mem (code η) _ hne
  refine ⟨hval ▸ m.property, hval ▸ hmem, fun y hy' hξy ↦ ?_⟩
  have hc : code η ⟨nxt ξ η, hval ▸ m.property⟩ = code η m := by
    congr 1
    exact Subtype.ext hval
  rw [hc]
  exact not_lt.mp (Function.not_lt_argminOn (code η) {y : Iio η | ξ ≤ y.val}
    (a := ⟨y, hy'⟩) hξy)

theorem nxt_lt {ξ η : Omega2} (h : ξ < η) : nxt ξ η < η := (nxt_spec h).1

theorem le_nxt {ξ η : Omega2} (h : ξ < η) : ξ ≤ nxt ξ η := (nxt_spec h).2.1

/-- A point of `[ξ, η)` whose code is least is `nxt ξ η`. -/
theorem nxt_eq_of {ξ η y₀ : Omega2} (h : ξ < η) (hy₀ : y₀ < η) (hξy₀ : ξ ≤ y₀)
    (hmin : ∀ y (hy : y < η), ξ ≤ y → code η ⟨y₀, hy₀⟩ ≤ code η ⟨y, hy⟩) :
    nxt ξ η = y₀ := by
  obtain ⟨hy, hξ, hmin'⟩ := nxt_spec h
  have h1 := hmin' y₀ hy₀ hξy₀
  have h2 := hmin (nxt ξ η) hy hξ
  have := (code η).injective (le_antisymm h1 h2)
  exact congrArg Subtype.val this

/-- At a point `δ` of cofinality `ω₁` below `η`, the first step of the walk from `η` is the same
for all `ξ` in a left neighbourhood of `δ`. -/
theorem nxt_stable {δ η : Omega2} (hδ : δ ∈ E) (hδη : δ < η) :
    ∃ γ < δ, ∀ ξ, γ < ξ → ξ ≤ δ → nxt ξ η = nxt δ η := by
  obtain ⟨hy0, hδy0, hmin⟩ := nxt_spec hδη
  set y₀ := nxt δ η with hy₀def
  let S : Set Omega2 := {y | ∃ hy : y < η, code η ⟨y, hy⟩ < code η ⟨y₀, hy0⟩}
  have hSc : S.Countable := by
    have hsub : S ⊆ Subtype.val '' (code η ⁻¹' Iio (code η ⟨y₀, hy0⟩)) := by
      rintro y ⟨hy, hc⟩
      exact ⟨⟨y, hy⟩, hc, rfl⟩
    exact (((countable_Iio_omega1 _).preimage (code η).injective).image _).mono hsub
  have hSδ : ∀ s ∈ S, s < δ := by
    rintro s ⟨hs, hc⟩
    by_contra hle
    push Not at hle
    exact absurd (hmin s hs hle) (not_le.mpr hc)
  obtain ⟨γ, hγδ, hγ⟩ := exists_bound_of_mem_E hδ hSc hSδ
  refine ⟨γ, hγδ, fun ξ hγξ hξδ ↦ ?_⟩
  refine nxt_eq_of (hξδ.trans_lt hδη) hy0 (hξδ.trans hδy0) fun y hy hξy ↦ ?_
  by_contra hlt
  push Not at hlt
  exact absurd ((hγ y ⟨hy, hlt⟩).trans hγξ) (not_lt.mpr hξy)

/-! ### Number of steps -/

/-- `rho2 ξ η` is the number of steps of the walk from `η` down to `ξ` along `nxt`
(and `0` when `η ≤ ξ`). -/
def rho2 (ξ : Omega2) : Omega2 → ℕ :=
  wellFounded_lt.fix fun η IH ↦ if h : ξ < η then 1 + IH (nxt ξ η) (nxt_lt h) else 0

theorem rho2_eq (ξ η : Omega2) :
    rho2 ξ η = if ξ < η then 1 + rho2 ξ (nxt ξ η) else 0 := by
  rw [rho2, WellFounded.fix_eq]
  split_ifs <;> rfl

theorem rho2_of_lt {ξ η : Omega2} (h : ξ < η) : rho2 ξ η = 1 + rho2 ξ (nxt ξ η) := by
  rw [rho2_eq]
  split_ifs
  rfl

theorem rho2_of_le {ξ η : Omega2} (h : η ≤ ξ) : rho2 ξ η = 0 := by
  rw [rho2_eq]
  split_ifs with h'
  · exact absurd h' (not_lt.mpr h)
  · rfl

@[simp]
theorem rho2_self (ξ : Omega2) : rho2 ξ ξ = 0 := rho2_of_le le_rfl

theorem one_le_rho2 {ξ η : Omega2} (h : ξ < η) : 1 ≤ rho2 ξ η := by
  rw [rho2_of_lt h]
  omega

/-- **Additivity of `ρ₂`** (Carvalho–Rodrigues, Proposition 6.3): for `δ` of cofinality `ω₁` and
`δ ≤ η`, the walk from `η` to any `ξ` close enough to `δ` from below passes through `δ`. -/
theorem rho2_add {δ : Omega2} (hδ : δ ∈ E) (η : Omega2) (hδη : δ ≤ η) :
    ∃ γ < δ, ∀ ξ, γ < ξ → ξ ≤ δ → rho2 ξ η = rho2 δ η + rho2 ξ δ := by
  induction η using WellFoundedLT.induction with
  | _ η IH =>
  rcases hδη.lt_or_eq with hlt | rfl
  · obtain ⟨γ₁, hγ₁, hst⟩ := nxt_stable hδ hlt
    obtain ⟨γ₀, hγ₀, hIH⟩ := IH (nxt δ η) (nxt_lt hlt) (le_nxt hlt)
    refine ⟨max γ₀ γ₁, max_lt hγ₀ hγ₁, fun ξ hξ hξδ ↦ ?_⟩
    rcases hξδ.lt_or_eq with hξδ' | rfl
    · rw [rho2_of_lt (hξδ'.trans hlt), rho2_of_lt hlt,
        hst ξ (lt_of_le_of_lt (le_max_right _ _) hξ) hξδ,
        hIH ξ (lt_of_le_of_lt (le_max_left _ _) hξ) hξδ]
      omega
    · simp
  · obtain ⟨γ, hγ⟩ := exists_lt_of_mem_E hδ
    exact ⟨γ, hγ, fun ξ _ _ ↦ by simp⟩

end TopologyByExample.DowkerAlephTwo

end
end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.HomotopyGroupProduct
section _Consolidated_006

/-!
# Homotopy groups of products

For a family of spaces `Z i` and a point `x : ∀ i, Z i`, the homotopy group of the product is
the product of the homotopy groups:

* `homotopyGroupMap`, `homotopyGroupMapHom`: the map induced on `HomotopyGroup N X x` by a
  continuous map, a homomorphism when `N` is nonempty;
* `homotopyGroupPiEquiv`, `homotopyGroupPiMulEquiv`: `π_n(∏ Z i, x) ≃ ∏ π_n(Z i, x i)`, a
  group isomorphism in degree `n + 1`;
* `homotopyImage U x hx`: the image of `π_{n+1}(U, x)` in `π_{n+1}(X, x)` for a subset `U ∋ x`;
* `homotopyGroup_eq_one_of_forall_mem_nhdsKer`: a generalized loop that stays in the least
  neighbourhood of its base point is nullhomotopic;
* `iInf_homotopyImage_eq_bot`: in a product of Alexandrov-discrete spaces the images of the
  homotopy groups of the open neighbourhoods of `x` meet in the trivial group;
* `trivialOnSubgroup`, `trivialOnSubgroupMulEquiv`, `exists_trivialOnSubgroup_le_homotopyImage`:
  for every neighbourhood `U` of `x` some finite set `E` of coordinates has the subgroup trivial
  on `E` inside the image of `π_{n+1}(U, x)`, and that subgroup is the product of the homotopy
  groups of the remaining factors.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function unitInterval

namespace TopologyByExample

section Map

variable {N X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The generalized loop obtained by composing a generalized loop at `x` with a continuous
map `f`: a generalized loop at `f x`. -/
def genLoopMap (f : C(X, Y)) (x : X) (p : GenLoop N X x) : GenLoop N Y (f x) :=
  ⟨f.comp p.val, fun t ht ↦ congrArg f (p.property t ht)⟩

@[simp]
theorem genLoopMap_apply (f : C(X, Y)) (x : X) (p : GenLoop N X x) (t : N → I) :
    genLoopMap f x p t = f (p t) :=
  rfl

/-- Composing with a continuous map preserves homotopy of generalized loops. -/
theorem genLoopMap_homotopic (f : C(X, Y)) {x : X} {p q : GenLoop N X x}
    (h : GenLoop.Homotopic p q) :
    GenLoop.Homotopic (genLoopMap f x p) (genLoopMap f x q) :=
  ContinuousMap.HomotopicRel.comp_continuousMap h f

/-- The map `π_N(X, x) → π_N(Y, f x)` induced by a continuous map `f`. -/
def homotopyGroupMap (f : C(X, Y)) (x : X) : HomotopyGroup N X x → HomotopyGroup N Y (f x) :=
  Quotient.map' (genLoopMap f x) fun _ _ h ↦ genLoopMap_homotopic f h

/-- The map induced by `f` sends the class of a generalized loop to the class of its image. -/
theorem homotopyGroupMap_mk (f : C(X, Y)) (x : X) (p : GenLoop N X x) :
    homotopyGroupMap f x (⟦p⟧ : HomotopyGroup N X x) = ⟦genLoopMap f x p⟧ :=
  rfl

theorem genLoopMap_const (f : C(X, Y)) (x : X) :
    genLoopMap f x (GenLoop.const : GenLoop N X x) = GenLoop.const :=
  GenLoop.ext _ _ fun _ ↦ rfl

theorem genLoopMap_transAt [DecidableEq N] (f : C(X, Y)) (x : X) (i : N)
    (p q : GenLoop N X x) :
    genLoopMap f x (GenLoop.transAt i p q) =
      GenLoop.transAt i (genLoopMap f x p) (genLoopMap f x q) := by
  ext t
  simp only [genLoopMap, GenLoop.transAt, GenLoop.coe_copy, GenLoop.coe_coe, GenLoop.mk_apply,
    ContinuousMap.comp_apply]
  split_ifs <;> rfl

/-- The homomorphism `π_N(X, x) → π_N(Y, f x)` induced by a continuous map `f`, for `N`
nonempty (in particular in degree `n + 1`). -/
def homotopyGroupMapHom [DecidableEq N] [Nonempty N] (f : C(X, Y)) (x : X) :
    HomotopyGroup N X x →* HomotopyGroup N Y (f x) where
  toFun := homotopyGroupMap f x
  map_one' := congrArg _ (genLoopMap_const f x)
  map_mul' a b := Quotient.inductionOn₂ a b fun p q ↦ by
    let i : N := Classical.arbitrary N
    change homotopyGroupMap f x
        (((· * ·) : HomotopyGroup N X x → _ → _) (Quotient.mk' p) (Quotient.mk' q)) =
      ((· * ·) : HomotopyGroup N Y (f x) → _ → _) (homotopyGroupMap f x (Quotient.mk' p))
        (homotopyGroupMap f x (Quotient.mk' q))
    erw [HomotopyGroup.mul_spec (i := i)]
    change (Quotient.mk' (genLoopMap f x (GenLoop.transAt i q p)) : HomotopyGroup N Y (f x)) =
      ((· * ·) : HomotopyGroup N Y (f x) → _ → _) (Quotient.mk' (genLoopMap f x p))
        (Quotient.mk' (genLoopMap f x q))
    erw [HomotopyGroup.mul_spec (i := i), genLoopMap_transAt]
    rfl

@[simp]
theorem homotopyGroupMapHom_apply [DecidableEq N] [Nonempty N] (f : C(X, Y)) (x : X)
    (a : HomotopyGroup N X x) : homotopyGroupMapHom f x a = homotopyGroupMap f x a :=
  rfl

end Map

section Pi

variable {N : Type*} {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

/-- A family of generalized loops, one in each factor, is a generalized loop in the product. -/
def genLoopPi {x : ∀ i, Z i} (p : ∀ i, GenLoop N (Z i) (x i)) : GenLoop N (∀ i, Z i) x :=
  ⟨ContinuousMap.pi fun i ↦ (p i).val, fun t ht ↦ funext fun i ↦ (p i).property t ht⟩

@[simp]
theorem genLoopPi_apply {x : ∀ i, Z i} (p : ∀ i, GenLoop N (Z i) (x i)) (t : N → I) (i : ι) :
    genLoopPi p t i = p i t :=
  rfl

/-- The coordinates of a generalized loop in a product are its images under the projections. -/
theorem genLoopMap_eval_genLoopPi {x : ∀ i, Z i} (p : ∀ i, GenLoop N (Z i) (x i)) (i : ι) :
    genLoopMap (ContinuousMap.eval i) x (genLoopPi p) = p i :=
  GenLoop.ext _ _ fun _ ↦ rfl

theorem genLoopPi_genLoopMap_eval {x : ∀ i, Z i} (p : GenLoop N (∀ i, Z i) x) :
    genLoopPi (fun i ↦ genLoopMap (ContinuousMap.eval i) x p) = p :=
  GenLoop.ext _ _ fun _ ↦ rfl

/-- A product of homotopies of generalized loops is a homotopy of the product loops. -/
theorem genLoopPi_homotopic {x : ∀ i, Z i} {p q : ∀ i, GenLoop N (Z i) (x i)}
    (h : ∀ i, GenLoop.Homotopic (p i) (q i)) :
    GenLoop.Homotopic (genLoopPi p) (genLoopPi q) :=
  ⟨ContinuousMap.HomotopyRel.pi fun i ↦ (h i).some⟩

/-- The homotopy group of a product is the product of the homotopy groups of the factors: a
class is sent to its images under the projections. -/
def homotopyGroupPiEquivOfIndex (N : Type*) (x : ∀ i, Z i) :
    HomotopyGroup N (∀ i, Z i) x ≃ ∀ i, HomotopyGroup N (Z i) (x i) :=
  Equiv.ofBijective (fun g i ↦ homotopyGroupMap (ContinuousMap.eval i) x g) ⟨by
    intro a b hab
    induction a using Quotient.inductionOn with | h p => ?_
    induction b using Quotient.inductionOn with | h q => ?_
    refine Quotient.sound ?_
    rw [← genLoopPi_genLoopMap_eval p, ← genLoopPi_genLoopMap_eval q]
    exact genLoopPi_homotopic fun i ↦ Quotient.exact (congrFun hab i), by
    intro g
    refine ⟨⟦genLoopPi fun i ↦ (g i).out⟧, funext fun i ↦ ?_⟩
    change (⟦genLoopMap (ContinuousMap.eval i) x (genLoopPi fun i ↦ (g i).out)⟧ :
      HomotopyGroup N (Z i) (x i)) = g i
    rw [genLoopMap_eval_genLoopPi]
    exact Quotient.out_eq (g i)⟩

/-- The `i`th coordinate of the class of a generalized loop in a product is the class of the
`i`th coordinate loop. -/
theorem homotopyGroupPiEquivOfIndex_mk (x : ∀ i, Z i) (p : GenLoop N (∀ i, Z i) x) (i : ι) :
    homotopyGroupPiEquivOfIndex N x (⟦p⟧ : HomotopyGroup N (∀ i, Z i) x) i =
      ⟦genLoopMap (ContinuousMap.eval i) x p⟧ :=
  rfl

/-- The `i`th coordinate of an element is its image under the map induced by the projection. -/
theorem homotopyGroupPiEquivOfIndex_apply (x : ∀ i, Z i) (g : HomotopyGroup N (∀ i, Z i) x)
    (i : ι) :
    homotopyGroupPiEquivOfIndex N x g i = homotopyGroupMap (ContinuousMap.eval i) x g :=
  rfl

/-- The homotopy group `π_n(∏ Z i, x)` is the product of the homotopy groups `π_n(Z i, x i)`. -/
def homotopyGroupPiEquiv (n : ℕ) (x : ∀ i, Z i) :
    HomotopyGroup.Pi n (∀ i, Z i) x ≃ ∀ i, HomotopyGroup.Pi n (Z i) (x i) :=
  homotopyGroupPiEquivOfIndex (Fin n) x

/-- The product isomorphism of homotopy groups, for an index type `N` that is nonempty. -/
def homotopyGroupPiMulEquivOfIndex (N : Type*) [DecidableEq N] [Nonempty N] (x : ∀ i, Z i) :
    HomotopyGroup N (∀ i, Z i) x ≃* ∀ i, HomotopyGroup N (Z i) (x i) where
  toEquiv := homotopyGroupPiEquivOfIndex N x
  map_mul' a b := funext fun i ↦ map_mul (homotopyGroupMapHom (ContinuousMap.eval i) x) a b

/-- In degree `n + 1` the homotopy group of a product is, as a group, the product of the
homotopy groups of the factors. -/
def homotopyGroupPiMulEquiv (n : ℕ) (x : ∀ i, Z i) :
    HomotopyGroup.Pi (n + 1) (∀ i, Z i) x ≃* ∀ i, HomotopyGroup.Pi (n + 1) (Z i) (x i) :=
  homotopyGroupPiMulEquivOfIndex (Fin (n + 1)) x

end Pi

section Contraction

variable {N Y : Type*} [TopologicalSpace Y]

/-- A generalized loop all of whose points lie in the least neighbourhood of its base point is
homotopic, relative to the boundary, to the constant loop: the homotopy is the base point at
time `0` and the loop afterwards. -/
theorem genLoop_homotopic_const_of_mem_nhdsKer {y : Y} (p : GenLoop N Y y)
    (h : ∀ t, p t ∈ nhdsKer {y}) : GenLoop.Homotopic GenLoop.const p := by
  classical
  refine ⟨{ toFun := fun q ↦ if q.1 = 0 then y else p q.2
            continuous_toFun := ?_
            map_zero_left := fun s ↦ by simp
            map_one_left := fun s ↦ by simp
            prop' := ?_ }⟩
  · rw [continuous_def]
    intro W hW
    by_cases hy : y ∈ W
    · convert isOpen_univ
      ext q
      simp only [mem_preimage, mem_univ, iff_true]
      split_ifs
      · exact hy
      · exact mem_nhdsKer.1 (h q.2) W hW (singleton_subset_iff.2 hy)
    · have : (fun q : I × (N → I) ↦ if q.1 = 0 then y else p q.2) ⁻¹' W =
          {q | q.1 ≠ 0} ∩ Prod.snd ⁻¹' (p.val ⁻¹' W) := by
        ext q
        simp only [mem_preimage, mem_inter_iff, mem_ofPred_eq]
        split_ifs with h0 <;> simp [h0, hy]
      rw [this]
      exact (isOpen_ne.preimage continuous_fst).inter
        ((hW.preimage p.val.continuous).preimage continuous_snd)
  · intro t s hs
    change (if t = 0 then y else p s) = y
    split_ifs
    · rfl
    · exact p.property s hs

/-- A class of generalized loops that stay in the least neighbourhood of the base point is
trivial. This is the contraction of a generalized loop into the least neighbourhood of its base
point. -/
theorem homotopyGroup_one_eq_mk_of_mem_nhdsKer [DecidableEq N] [Nonempty N] {y : Y}
    (p : GenLoop N Y y) (h : ∀ t, p t ∈ nhdsKer {y}) : (1 : HomotopyGroup N Y y) = ⟦p⟧ := by
  rw [HomotopyGroup.one_def]
  exact Quotient.sound (genLoop_homotopic_const_of_mem_nhdsKer p h)

end Contraction

section Image

variable (N : Type*) [DecidableEq N] [Nonempty N] {X : Type*} [TopologicalSpace X]

/-- The image in `π_N(X, x)` of the homotopy group of a subset `U` containing `x`, under the map
induced by the inclusion. -/
def homotopyImage (U : Set X) (x : X) (hx : x ∈ U) : Subgroup (HomotopyGroup N X x) :=
  (homotopyGroupMapHom (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X)) (⟨x, hx⟩ : U)).range

variable {N}

/-- The coordinates of a loop in `U` that stays in the least neighbourhood of the base point in
coordinate `j` give the trivial element: if every coordinate `j` of the points of `U` lies in the
least neighbourhood of `x j`, the image of `π_N(U, x)` in `π_N(Z j, x j)` is trivial. -/
theorem homotopyGroupPiMulEquivOfIndex_eq_one_of_mem_homotopyImage {ι : Type*}
    {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)] {U : Set (∀ i, Z i)}
    {x : ∀ i, Z i} {hx : x ∈ U} {j : ι} (hU : ∀ w ∈ U, w j ∈ nhdsKer {x j})
    {g : HomotopyGroup N (∀ i, Z i) x} (hg : g ∈ homotopyImage N U x hx) :
    homotopyGroupPiMulEquivOfIndex N x g j = 1 := by
  obtain ⟨a, rfl⟩ := hg
  induction a using Quotient.inductionOn with | h q => ?_
  exact (homotopyGroup_one_eq_mk_of_mem_nhdsKer (N := N)
    (genLoopMap (ContinuousMap.eval j) x
      (genLoopMap (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, ∀ i, Z i)) ⟨x, hx⟩ q))
    fun t ↦ hU _ (q t).property).symm

/-- In a product of Alexandrov-discrete spaces (for instance, finite spaces), the images of the
homotopy groups of the open neighbourhoods of `x` have trivial intersection. -/
theorem iInf_homotopyImage_eq_bot {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    [∀ i, AlexandrovDiscrete (Z i)] (x : ∀ i, Z i) :
    ⨅ (U : Set (∀ i, Z i)) (hU : IsOpen U ∧ x ∈ U), homotopyImage N U x hU.2 = ⊥ := by
  refine (Subgroup.eq_bot_iff_forall _).2 fun g hg ↦ ?_
  refine (homotopyGroupPiMulEquivOfIndex N x).injective (funext fun j ↦ ?_)
  rw [map_one]
  let U : Set (∀ i, Z i) := (fun w ↦ w j) ⁻¹' nhdsKer {x j}
  have hU : IsOpen U ∧ x ∈ U :=
    ⟨isOpen_nhdsKer.preimage (continuous_apply j), subset_nhdsKer (mem_singleton (x j))⟩
  have hgU : g ∈ homotopyImage N U x hU.2 := Subgroup.mem_iInf.1 (Subgroup.mem_iInf.1 hg U) hU
  exact homotopyGroupPiMulEquivOfIndex_eq_one_of_mem_homotopyImage (fun w hw ↦ hw) hgU

/-- In a product of Alexandrov-discrete spaces, the images of the homotopy groups of the
neighbourhoods of `x` have trivial intersection. -/
theorem iInf_homotopyImage_nhds_eq_bot {ι : Type*} {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, AlexandrovDiscrete (Z i)] (x : ∀ i, Z i) :
    ⨅ (U : Set (∀ i, Z i)) (hU : U ∈ 𝓝 x),
      homotopyImage N U x (mem_of_mem_nhds hU) = ⊥ := by
  refine eq_bot_iff.2 fun g hg ↦ ?_
  have h := iInf_homotopyImage_eq_bot (N := N) x
  refine h ▸ Subgroup.mem_iInf.2 fun U ↦ Subgroup.mem_iInf.2 fun hU ↦ ?_
  exact Subgroup.mem_iInf.1 (Subgroup.mem_iInf.1 hg U) (hU.1.mem_nhds hU.2)

end Image

section Trivial

variable (N : Type*) [DecidableEq N] [Nonempty N] {ι : Type*} {Z : ι → Type*}
  [∀ i, TopologicalSpace (Z i)]

/-- The elements of `π_N(∏ Z i, x)` whose coordinates indexed by `E` are trivial. -/
def trivialOnSubgroup (x : ∀ i, Z i) (E : Set ι) : Subgroup (HomotopyGroup N (∀ i, Z i) x) :=
  (Subgroup.pi E fun _ ↦ ⊥).comap (homotopyGroupPiMulEquivOfIndex N x).toMonoidHom

variable {N}

/-- An element lies in `trivialOnSubgroup N x E` when its coordinates indexed by `E` are
trivial. -/
theorem mem_trivialOnSubgroup {x : ∀ i, Z i} {E : Set ι} {g : HomotopyGroup N (∀ i, Z i) x} :
    g ∈ trivialOnSubgroup N x E ↔ ∀ i ∈ E, homotopyGroupPiMulEquivOfIndex N x g i = 1 :=
  Iff.rfl

/-- For each neighbourhood `U` of `x` there is a finite set `E` of indices such that every
element of `π_N(∏ Z i, x)` that is trivial on the coordinates in `E` comes from `π_N(U, x)`. -/
theorem exists_trivialOnSubgroup_le_homotopyImage {U : Set (∀ i, Z i)} {x : ∀ i, Z i}
    (hU : U ∈ 𝓝 x) :
    ∃ E : Finset ι, trivialOnSubgroup N x E ≤ homotopyImage N U x (mem_of_mem_nhds hU) := by
  classical
  have hx : x ∈ U := mem_of_mem_nhds hU
  rw [nhds_pi, Filter.mem_pi'] at hU
  obtain ⟨E, t, ht, hEU⟩ := hU
  refine ⟨E, fun g hg ↦ ?_⟩
  rw [mem_trivialOnSubgroup] at hg
  let γ : ∀ i, GenLoop N (Z i) (x i) := fun i ↦
    if i ∈ E then GenLoop.const else (homotopyGroupPiEquivOfIndex N x g i).out
  have hγ : ∀ s, genLoopPi γ s ∈ U := fun s ↦ hEU fun i hi ↦ by
    have : γ i = GenLoop.const := ite_eq_left (Finset.mem_coe.1 hi)
    simp only [genLoopPi_apply, this, GenLoop.const_apply]
    exact mem_of_mem_nhds (ht i)
  let δ : GenLoop N U ⟨x, hx⟩ :=
    ⟨⟨fun s ↦ ⟨genLoopPi γ s, hγ s⟩, (genLoopPi γ).val.continuous.subtype_mk _⟩,
      fun s hs ↦ Subtype.ext ((genLoopPi γ).property s hs)⟩
  refine ⟨⟦δ⟧, (homotopyGroupPiMulEquivOfIndex N x).injective (funext fun i ↦ ?_)⟩
  change (⟦genLoopMap (ContinuousMap.eval i) x (genLoopPi γ)⟧ :
    HomotopyGroup N (Z i) (x i)) = _
  rw [genLoopMap_eval_genLoopPi]
  by_cases hi : i ∈ E
  · rw [hg i hi]
    rw [show γ i = GenLoop.const from ite_eq_left hi, HomotopyGroup.one_def]
  · rw [show γ i = _ from ite_eq_right hi]
    exact Quotient.out_eq _

/-- The splitting of `π_N(∏ Z i, x)` into the product of the homotopy groups of the factors
indexed by `E` and of those indexed by the complement of `E`. -/
def homotopyGroupPiSubtypeProdMulEquiv (N : Type*) [DecidableEq N] [Nonempty N] (x : ∀ i, Z i)
    (E : Set ι) [DecidablePred (· ∈ E)] :
    HomotopyGroup N (∀ i, Z i) x ≃*
      (∀ i : {i // i ∈ E}, HomotopyGroup N (Z i.val) (x i.val)) ×
        ∀ i : {i // i ∉ E}, HomotopyGroup N (Z i.val) (x i.val) :=
  (homotopyGroupPiMulEquivOfIndex N x).trans
    { Equiv.piEquivPiSubtypeProd (· ∈ E) fun i ↦ HomotopyGroup N (Z i) (x i) with
      map_mul' _ _ := rfl }

/-- The two components of the splitting are the restrictions of the coordinates. -/
@[simp]
theorem homotopyGroupPiSubtypeProdMulEquiv_apply (x : ∀ i, Z i) (E : Set ι)
    [DecidablePred (· ∈ E)] (g : HomotopyGroup N (∀ i, Z i) x) :
    homotopyGroupPiSubtypeProdMulEquiv N x E g =
      (fun i : {i // i ∈ E} ↦ homotopyGroupPiMulEquivOfIndex N x g i.val,
        fun i : {i // i ∉ E} ↦ homotopyGroupPiMulEquivOfIndex N x g i.val) :=
  rfl

/-- Under the splitting `homotopyGroupPiSubtypeProdMulEquiv`, the elements trivial on `E` are
those whose first component is trivial: `trivialOnSubgroup N x E` is the second direct factor. -/
theorem mem_trivialOnSubgroup_iff_fst_eq_one {x : ∀ i, Z i} {E : Set ι}
    [DecidablePred (· ∈ E)] {g : HomotopyGroup N (∀ i, Z i) x} :
    g ∈ trivialOnSubgroup N x E ↔ (homotopyGroupPiSubtypeProdMulEquiv N x E g).1 = 1 := by
  rw [mem_trivialOnSubgroup, homotopyGroupPiSubtypeProdMulEquiv_apply, funext_iff]
  exact ⟨fun h i ↦ h i.val i.property, fun h i hi ↦ h ⟨i, hi⟩⟩

/-- The image of `trivialOnSubgroup N x E` under the splitting is the second factor. -/
theorem map_trivialOnSubgroup (x : ∀ i, Z i) (E : Set ι) [DecidablePred (· ∈ E)] :
    (trivialOnSubgroup N x E).map (homotopyGroupPiSubtypeProdMulEquiv N x E).toMonoidHom =
      (⊥ : Subgroup (∀ i : {i // i ∈ E}, HomotopyGroup N (Z i.val) (x i.val))).prod ⊤ := by
  ext ⟨a, b⟩
  simp only [Subgroup.mem_map, MulEquiv.coe_toMonoidHom, Subgroup.mem_prod, Subgroup.mem_bot,
    Subgroup.mem_top, and_true]
  constructor
  · rintro ⟨g, hg, h⟩
    rw [← show (homotopyGroupPiSubtypeProdMulEquiv N x E g).1 = a from congrArg Prod.fst h]
    exact mem_trivialOnSubgroup_iff_fst_eq_one.1 hg
  · rintro rfl
    refine ⟨(homotopyGroupPiSubtypeProdMulEquiv N x E).symm (1, b), ?_, by simp⟩
    rw [mem_trivialOnSubgroup_iff_fst_eq_one, MulEquiv.apply_symm_apply]

/-- The elements trivial on `E` form a group isomorphic to the product of the homotopy groups of
the factors indexed by the complement of `E`. -/
def trivialOnSubgroupMulEquiv (N : Type*) [DecidableEq N] [Nonempty N] (x : ∀ i, Z i)
    (E : Set ι) [DecidablePred (· ∈ E)] :
    trivialOnSubgroup N x E ≃* ∀ i : {i // i ∉ E}, HomotopyGroup N (Z i.val) (x i.val) where
  toFun g := (homotopyGroupPiSubtypeProdMulEquiv N x E g.val).2
  invFun b := ⟨(homotopyGroupPiSubtypeProdMulEquiv N x E).symm (1, b), by
    rw [mem_trivialOnSubgroup_iff_fst_eq_one, MulEquiv.apply_symm_apply]⟩
  left_inv g := by
    ext1
    refine (homotopyGroupPiSubtypeProdMulEquiv N x E).symm_apply_eq.2 ?_
    exact Prod.ext (mem_trivialOnSubgroup_iff_fst_eq_one.1 g.property).symm rfl
  right_inv b := by simp
  map_mul' g h := by
    simp only [Subgroup.coe_mul, map_mul]
    rfl

end Trivial

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.InjectivePathConcat
section _Consolidated_007

/-!
# Concatenating injective paths

Two injective paths that meet only at the junction concatenate to an injective path, and a path
whose values lie in a set is a path in that subspace.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set unitInterval

namespace TopologyByExample.InjectivePathConcat

/-- The concatenation of two injective paths meeting only at the junction is injective. -/
theorem injective_trans {X : Type*} [TopologicalSpace X] {x y z : X} (γ : Path x y)
    (δ : Path y z) (hγ : Function.Injective γ) (hδ : Function.Injective δ)
    (h : ∀ s t, γ s = δ t → s = 1 ∧ t = 0) : Function.Injective (γ.trans δ) := by
  intro s t hst
  simp only [Path.trans_apply] at hst
  split_ifs at hst with hs ht ht
  · have := congrArg Subtype.val (hγ hst)
    simp only at this
    exact Subtype.ext (by linarith)
  · obtain ⟨h1, h2⟩ := h _ _ hst
    have h1' := congrArg Subtype.val h1
    have h2' := congrArg Subtype.val h2
    simp only [Icc.coe_one, Icc.coe_zero] at h1' h2'
    exact absurd (show (t : ℝ) ≤ 1 / 2 by linarith) ht
  · obtain ⟨h1, h2⟩ := h _ _ hst.symm
    have h1' := congrArg Subtype.val h1
    have h2' := congrArg Subtype.val h2
    simp only [Icc.coe_one, Icc.coe_zero] at h1' h2'
    exact absurd (show (s : ℝ) ≤ 1 / 2 by linarith) hs
  · have := congrArg Subtype.val (hδ hst)
    simp only at this
    exact Subtype.ext (by linarith)

/-- A path whose values lie in a set, as a path in that subspace. -/
def toSub {X : Type*} [TopologicalSpace X] {S : Set X} {p q : S} (γ : Path (p : X) q)
    (h : ∀ s, γ s ∈ S) : Path p q where
  toFun s := ⟨γ s, h s⟩
  continuous_toFun := γ.continuous.subtype_mk _
  source' := Subtype.ext γ.source
  target' := Subtype.ext γ.target

/-- A path into a subspace is injective when the original path is. -/
theorem toSub_injective {X : Type*} [TopologicalSpace X] {S : Set X} {p q : S}
    {γ : Path (p : X) q} (h : ∀ s, γ s ∈ S) (hγ : Function.Injective γ) :
    Function.Injective (toSub γ h) :=
  fun _ _ hst ↦ hγ (congrArg Subtype.val hst)

end TopologyByExample.InjectivePathConcat

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.LocallyCompactCompression
section _Consolidated_008

/-!
# First countability from a locally compact compression

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace Filter
namespace TopologyByExample

/-- A weakly locally compact space admitting a continuous injection into a first-countable
Hausdorff space is first countable. -/
theorem firstCountable_of_weaklyLocallyCompact_compression
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [WeaklyLocallyCompactSpace X] [T2Space Y] [FirstCountableTopology Y]
    {f : X → Y} (hf : Continuous f) (hi : Function.Injective f) : FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨K, hK, hxK⟩ := exists_compact_mem_nhds x
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have he : IsClosedEmbedding (fun z : K ↦ f z.val) :=
    (hf.comp continuous_subtypeVal).isClosedEmbedding (hi.comp Subtype.val_injective)
  let _ : FirstCountableTopology K := he.isEmbedding.firstCountableTopology
  let z : K := ⟨x, mem_of_mem_nhds hxK⟩
  have hc : (map ((↑) : K → X) (𝓝 z)).IsCountablyGenerated := inferInstance
  rw [map_nhds_subtypeVal] at hc
  change (𝓝[K] x).IsCountablyGenerated at hc
  rwa [nhdsWithin_eq_nhds.mpr hxK] at hc

end TopologyByExample

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.OnePointCompletelyNormal
section _Consolidated_009

/-!
# Complete normality of a one-point compactification

A regular space in which the complement of some point is a completely normal open subspace is
completely normal: separated sets avoiding the point are separated inside the complement, and if
the point lies in one of them, regularity separates it from the closure of the other.

Consequently the one-point compactification of a completely normal, Hausdorff, weakly locally
compact space is completely normal: it is compact Hausdorff, hence regular, and the complement of
the point at infinity is the space itself.

## Main statements

* `TopologyByExample.completelyNormalSpace_of_isOpenEmbedding`: the criterion.
* `TopologyByExample.completelyNormalSpace_onePoint`: the one-point compactification.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology OnePoint

namespace TopologyByExample

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- **A regular space whose complement of a point is completely normal is completely normal.**
Let `e : Z → Y` be an open embedding of a completely normal space whose range is the complement
of a point `y`. Separated sets of `Y` lose at most `y`; without it they are separated in `Z`, and
if one of them contains `y`, then `y` is not in the closure of the other, from which regularity
separates it. -/
theorem completelyNormalSpace_of_isOpenEmbedding [RegularSpace Y] [CompletelyNormalSpace Z]
    {e : Z → Y} (he : IsOpenEmbedding e) {y : Y} (hrange : range e = {y}ᶜ) :
    CompletelyNormalSpace Y := by
  refine ⟨fun s t hst hts ↦ ?_⟩
  -- the parts of `s` and `t` other than `y` have disjoint neighbourhoods
  have hmain : Disjoint (𝓝ˢ (s \ {y})) (𝓝ˢ (t \ {y})) := by
    have h₁ : Disjoint (closure (e ⁻¹' s)) (e ⁻¹' t) :=
      (hst.preimage e).mono_left (he.continuous.closure_preimage_subset s)
    have h₂ : Disjoint (e ⁻¹' s) (closure (e ⁻¹' t)) :=
      (hts.preimage e).mono_right (he.continuous.closure_preimage_subset t)
    obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ :=
      separatedNhds_iff_disjoint.2 (completely_normal h₁ h₂)
    have himage (A : Set Y) : A \ {y} ⊆ e '' (e ⁻¹' A) := by
      rintro a ⟨ha, hay⟩
      obtain ⟨z, rfl⟩ : a ∈ range e := hrange ▸ hay
      exact mem_image_of_mem e ha
    refine separatedNhds_iff_disjoint.1 ⟨e '' U, e '' V, he.isOpenMap U hU, he.isOpenMap V hV,
      (himage s).trans (image_mono hsU), (himage t).trans (image_mono htV), ?_⟩
    exact (disjoint_image_iff he.injective).2 hUV
  have hsplit (A : Set Y) : 𝓝ˢ A ≤ 𝓝ˢ (A \ {y}) ⊔ 𝓝 y := by
    rw [← nhdsSet_singleton, ← nhdsSet_union]
    exact nhdsSet_mono fun a ha ↦ by
      by_cases hay : a = y
      · exact Or.inr hay
      · exact Or.inl ⟨ha, hay⟩
  by_cases hys : y ∈ s
  · -- `y ∉ closure t`, so regularity separates `y` from `t`
    have hyt : Disjoint (𝓝 y) (𝓝ˢ t) := disjoint_nhds_nhdsSet.2 (disjoint_left.1 hts hys)
    have hsub : t ⊆ t \ {y} := fun a ha ↦
      ⟨ha, fun h ↦ disjoint_left.1 hts hys ((mem_singleton_iff.1 h) ▸ subset_closure ha)⟩
    exact Disjoint.mono_left (hsplit s)
      (disjoint_sup_left.2 ⟨hmain.mono_right (nhdsSet_mono hsub), hyt⟩)
  · by_cases hyt : y ∈ t
    · have hys' : Disjoint (𝓝ˢ s) (𝓝 y) := disjoint_nhdsSet_nhds.2 (disjoint_right.1 hst hyt)
      have hsub : s ⊆ s \ {y} := fun a ha ↦ ⟨ha, fun h ↦ hys ((mem_singleton_iff.1 h) ▸ ha)⟩
      exact Disjoint.mono_right (hsplit t)
        (disjoint_sup_right.2 ⟨hmain.mono_left (nhdsSet_mono hsub), hys'⟩)
    · have hs : s = s \ {y} := (sdiff_singleton_eq_self hys).symm
      have ht : t = t \ {y} := (sdiff_singleton_eq_self hyt).symm
      rw [hs, ht]
      exact hmain

/-- **The one-point compactification of a completely normal, Hausdorff, weakly locally compact
space is completely normal.** It is compact and Hausdorff, hence regular, and the space is the
complement of the point at infinity. -/
theorem completelyNormalSpace_onePoint [CompletelyNormalSpace X] [T2Space X]
    [WeaklyLocallyCompactSpace X] : CompletelyNormalSpace (OnePoint X) :=
  completelyNormalSpace_of_isOpenEmbedding isOpenEmbedding_coe (y := ∞) <| by
    ext z
    induction z using OnePoint.rec with
    | infty => simp
    | coe x => simp

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.OnePointWithTop
section _Consolidated_010

/-!
# The one-point compactification of a well order is the order with a top added

Let `W` be a linear order with its order topology, and add a greatest element `⊤` to get
`WithTop W`, again with its order topology. The inclusion `W → WithTop W` is an embedding whose
range misses exactly `⊤` (Mathlib's `WithTop.isEmbedding_coe`), and `WithTop W` is Hausdorff,
being an order topology. So whenever `WithTop W` is compact, it is the one-point compactification
of `W`: the identity on `W`, sending the point at infinity to `⊤`, is a homeomorphism
`OnePoint W ≃ₜ WithTop W`.

`WithTop W` is compact when `W` is a well order (for instance an ordinal, such as `ω₁` or `ℕ`), and
more generally when `W` is a conditionally complete linear order with a least element: then
`WithTop W` is a complete linear order, and closed intervals of a complete linear order are
compact.

So the space `[0, ω₁]` of ordinals up to and including `ω₁`, with the order topology, is the
one-point compactification of the space `ω₁` of countable ordinals, and `ω + 1` is the one-point
compactification of the discrete space `ℕ`.

## Main definitions

* `TopologyByExample.onePointHomeomorphWithTop`: the homeomorphism `OnePoint W ≃ₜ WithTop W`, for
  a linear order `W` with the order topology such that `WithTop W` is compact.

## Main statements

* `TopologyByExample.compactSpace_withTop_of_wellFoundedLT`: `WithTop W` is compact for a well
  order `W`.
* `TopologyByExample.compactSpace_withTop`: `WithTop W` is compact for a conditionally complete
  linear order `W` with a least element (an instance).
* `TopologyByExample.exists_onePoint_homeomorph_withTop_of_wellFoundedLT`: the one-point
  compactification of a well order `W` is `WithTop W`.
* `TopologyByExample.exists_onePoint_homeomorph_withTop_of_conditionallyCompleteLinearOrderBot`:
  the same for a conditionally complete linear order `W` with a least element.
* `TopologyByExample.onePointHomeomorphWithTop_coe`,
  `TopologyByExample.onePointHomeomorphWithTop_infty`: the homeomorphism is the identity on `W`
  and sends `∞` to `⊤`.

## Tags

one-point compactification, order topology, well order, ordinal, `WithTop`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology OnePoint

namespace TopologyByExample

variable {W : Type*} [LinearOrder W] [TopologicalSpace W] [OrderTopology W]

/-- If `W` is a conditionally complete linear order with a least element, then `WithTop W`, with
its order topology, is compact: it is a complete linear order. -/
instance compactSpace_withTop {W : Type*} [ConditionallyCompleteLinearOrderBot W]
    [TopologicalSpace W] [OrderTopology W] : CompactSpace (WithTop W) :=
  compactSpace_of_completeLinearOrder

/-- If `W` is a well order, then `WithTop W`, with its order topology, is compact. -/
theorem compactSpace_withTop_of_wellFoundedLT [WellFoundedLT W] : CompactSpace (WithTop W) := by
  rcases isEmpty_or_nonempty W with hW | hW
  · have : Subsingleton (WithTop W) :=
      ⟨fun a b ↦ by
        induction a using WithTop.recTopCoe with
        | top =>
          induction b using WithTop.recTopCoe with
          | top => rfl
          | coe b => exact isEmptyElim b
        | coe a => exact isEmptyElim a⟩
    infer_instance
  · let : OrderBot W := WellFoundedLT.toOrderBot W
    let : ConditionallyCompleteLinearOrderBot W :=
      WellFoundedLT.conditionallyCompleteLinearOrderBot W
    exact compactSpace_withTop

/-- **The one-point compactification of a well order.** If `W` is a linear order with its order
topology and `WithTop W` is compact (for instance, if `W` is a well order, by
`TopologyByExample.compactSpace_withTop_of_wellFoundedLT`), then the one-point compactification of
`W` is `WithTop W`: the map that is the identity on `W` and sends `∞` to `⊤` is a
homeomorphism. -/
noncomputable def onePointHomeomorphWithTop (W : Type*) [LinearOrder W] [TopologicalSpace W]
    [OrderTopology W] [CompactSpace (WithTop W)] : OnePoint W ≃ₜ WithTop W :=
  OnePoint.equivOfIsEmbeddingOfRangeEq ⊤ (↑) WithTop.isEmbedding_coe <| by
    rw [WithTop.range_coe, ← compl_Ici, Ici_top]

/-- The homeomorphism `onePointHomeomorphWithTop` is the identity on `W`. -/
@[simp]
theorem onePointHomeomorphWithTop_coe [CompactSpace (WithTop W)] (x : W) :
    onePointHomeomorphWithTop W x = x :=
  OnePoint.equivOfIsEmbeddingOfRangeEq_apply_coe ..

/-- The homeomorphism `onePointHomeomorphWithTop` sends the point at infinity to `⊤`. -/
@[simp]
theorem onePointHomeomorphWithTop_infty [CompactSpace (WithTop W)] :
    onePointHomeomorphWithTop W ∞ = ⊤ :=
  OnePoint.equivOfIsEmbeddingOfRangeEq_apply_infty ..

/-- **The one-point compactification of a well order** is the order with a greatest element added:
for a well-ordered space `W` with its order topology there is a homeomorphism from `OnePoint W` to
`WithTop W`, with its order topology, that is the identity on `W` and sends `∞` to `⊤`. -/
theorem exists_onePoint_homeomorph_withTop_of_wellFoundedLT [WellFoundedLT W] :
    ∃ e : OnePoint W ≃ₜ WithTop W, (∀ x : W, e x = x) ∧ e ∞ = ⊤ :=
  have := compactSpace_withTop_of_wellFoundedLT (W := W)
  ⟨onePointHomeomorphWithTop W, onePointHomeomorphWithTop_coe, onePointHomeomorphWithTop_infty⟩

/-- **The one-point compactification of a conditionally complete linear order with a least element
is the order with a greatest element added**: if `W` is such an order with its order topology, there
is a homeomorphism from `OnePoint W` to `WithTop W`, with its order topology, that is the identity
on `W` and sends `∞` to `⊤`. -/
theorem exists_onePoint_homeomorph_withTop_of_conditionallyCompleteLinearOrderBot
    {W : Type*} [ConditionallyCompleteLinearOrderBot W] [TopologicalSpace W] [OrderTopology W] :
    ∃ e : OnePoint W ≃ₜ WithTop W, (∀ x : W, e x = x) ∧ e ∞ = ⊤ :=
  ⟨onePointHomeomorphWithTop W, onePointHomeomorphWithTop_coe, onePointHomeomorphWithTop_infty⟩

end TopologyByExample

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.PlaneBaire
section _Consolidated_011

/-!
# Topologies on the plane between the Euclidean topology and the cross topology are Baire

Let `X` be a space in bijection `e : ℝ × ℝ ≃ X` with the plane, such that the topology of `X` is
finer than the Euclidean one (`e.symm` is continuous) and every horizontal and every vertical line
carries a topology at least as coarse as its Euclidean one (`x ↦ e (x, b)` and `y ↦ e (a, y)` are
continuous). Then `X` is a Baire space.

Suppose a nonempty open set `U` of `X` lay in the union of closed sets `F n` with empty interiors.
Pick `e (a, b) ∈ U`. The vertical line through it meets `U` in a set containing an interval
`I` about `b`. For each `y ∈ I` the horizontal line at height `y` meets `U` in a nonempty open set
covered by the closed sets `F n`, so by the Baire category theorem for `ℝ` some `F n` contains a
segment `(q₁, q₂) × {y}` with rational ends. Countably many triples `(n, q₁, q₂)` arise, so, again
by the Baire category theorem, the heights `y` with one of them are dense in some open interval `J`.
For `x ∈ (q₁, q₂)` the vertical line at `x` meets the closed set `F n` in a closed set containing
those heights, so it contains `J`. Thus `F n` contains `e '' ((q₁, q₂) × J)`, which is open since
the topology is finer than the Euclidean one: a contradiction.

The finest topology satisfying the hypotheses is the *cross topology*, in which a set is open when
it meets every horizontal and every vertical line in an open set; the radial plane
(`TopologyByExample.RadialPlane`) also satisfies them.

## Main statements

* `TopologyByExample.baireSpace_of_continuous_horizontal_vertical`: the theorem.
* `TopologyByExample.exists_subset_of_isOpen_subset_iUnion`: the Baire category theorem localized
  to an open set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample

/-- **The Baire category theorem, localized**: in a Baire space, if a nonempty open set lies in the
union of countably many closed sets, then one of them contains a nonempty open set. -/
theorem exists_subset_of_isOpen_subset_iUnion {Y : Type*} [TopologicalSpace Y] [BaireSpace Y]
    {ι : Type*} [Countable ι] {O : Set Y} (hO : IsOpen O) (hne : O.Nonempty) {C : ι → Set Y}
    (hC : ∀ i, IsClosed (C i)) (hcov : O ⊆ ⋃ i, C i) :
    ∃ i, ∃ W : Set Y, IsOpen W ∧ W.Nonempty ∧ W ⊆ C i := by
  obtain ⟨y₀, hy₀⟩ := hne
  obtain ⟨i₀, -⟩ := mem_iUnion.1 (hcov hy₀)
  have hD : ⋃ i, (C i ∪ Oᶜ) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y ∈ O
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hy)
      exact mem_iUnion.2 ⟨i, Or.inl hi⟩
    · exact mem_iUnion.2 ⟨i₀, Or.inr hy⟩
  have hd := dense_iUnion_interior_of_closed (fun i ↦ (hC i).union hO.isClosed_compl) hD
  obtain ⟨y, hyO, hy⟩ := hd.inter_open_nonempty O hO ⟨y₀, hy₀⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 hy
  refine ⟨i, O ∩ interior (C i ∪ Oᶜ), hO.inter isOpen_interior, ⟨y, hyO, hi⟩, ?_⟩
  rintro z ⟨hzO, hz⟩
  exact (interior_subset hz).resolve_right (not_not.2 hzO)

/-- A nonempty open set of real numbers contains an open interval with rational ends. -/
theorem exists_rat_Ioo_subset {W : Set ℝ} (hW : IsOpen W) (hne : W.Nonempty) :
    ∃ q₁ q₂ : ℚ, q₁ < q₂ ∧ Ioo (q₁ : ℝ) q₂ ⊆ W := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hW x hx
  obtain ⟨q₁, h1, h2⟩ := exists_rat_btwn (show x - ε < x by linarith)
  obtain ⟨q₂, h3, h4⟩ := exists_rat_btwn (show x < x + ε by linarith)
  refine ⟨q₁, q₂, by exact_mod_cast h2.trans h3, fun z hz ↦ hball ?_⟩
  rw [Metric.mem_ball, Real.dist_eq, abs_sub_lt_iff]
  constructor <;> linarith [hz.1, hz.2]

/-- **A topology on the plane between the Euclidean topology and the cross topology is Baire.** Let
`e : ℝ × ℝ ≃ X` be a bijection onto a space `X` such that `e.symm` is continuous (the topology of
`X` is finer than the Euclidean one) and the horizontal and vertical lines `x ↦ e (x, b)` and
`y ↦ e (a, y)` are continuous. Then `X` is a Baire space. -/
theorem baireSpace_of_continuous_horizontal_vertical {X : Type*} [TopologicalSpace X]
    (e : ℝ × ℝ ≃ X) (he : Continuous e.symm) (hh : ∀ b : ℝ, Continuous fun a : ℝ ↦ e (a, b))
    (hv : ∀ a : ℝ, Continuous fun b : ℝ ↦ e (a, b)) : BaireSpace X := by
  rw [baireSpace_iff_interior_iUnion_eq_empty]
  intro F hFc hFnd
  have hFi : ∀ n, interior (F n) = ∅ := fun n ↦ (hFc n).isNowhereDense_iff.1 (hFnd n)
  by_contra hne
  obtain ⟨x₀, hx₀⟩ := Set.ne_empty_iff_nonempty.1 hne
  set U := interior (⋃ n, F n)
  have hU : IsOpen U := isOpen_interior
  set a := (e.symm x₀).1
  set b := (e.symm x₀).2
  have hab : e (a, b) = x₀ := by simp [a, b]
  -- an interval of the vertical line through `x₀` lies in `U`
  obtain ⟨δ, hδ, hδU⟩ : ∃ δ > 0, Ioo (b - δ) (b + δ) ⊆ (fun y ↦ e (a, y)) ⁻¹' U := by
    obtain ⟨δ, hδ, h⟩ := Metric.isOpen_iff.1 (hU.preimage (hv a)) b
      (show e (a, b) ∈ U by rw [hab]; exact hx₀)
    refine ⟨δ, hδ, fun y hy ↦ h ?_⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_sub_lt_iff]
    constructor <;> linarith [hy.1, hy.2]
  -- on each horizontal line through that interval, some `F n` contains a rational segment
  have hrow : ∀ y ∈ Ioo (b - δ) (b + δ), ∃ n : ℕ, ∃ q : ℚ × ℚ, q.1 < q.2 ∧
      ∀ x ∈ Ioo (q.1 : ℝ) q.2, e (x, y) ∈ F n := by
    intro y hy
    obtain ⟨n, W, hW, hWne, hWF⟩ := exists_subset_of_isOpen_subset_iUnion
      (hU.preimage (hh y)) ⟨a, hδU hy⟩ (C := fun n ↦ (fun x ↦ e (x, y)) ⁻¹' F n)
      (fun n ↦ (hFc n).preimage (hh y)) fun x hx ↦ by
        simpa only [mem_preimage, mem_iUnion] using interior_subset (s := ⋃ n, F n) hx
    obtain ⟨q₁, q₂, hq, hsub⟩ := exists_rat_Ioo_subset hW hWne
    exact ⟨n, (q₁, q₂), hq, fun x hx ↦ hWF (hsub hx)⟩
  choose! N Q hQ hNQ using hrow
  -- the heights with the same segment are dense in some open interval `G`
  set Y : ℕ × ℚ × ℚ → Set ℝ := fun i ↦ {y ∈ Ioo (b - δ) (b + δ) | N y = i.1 ∧ Q y = i.2}
  obtain ⟨⟨n, q⟩, G, hG, hGne, hGY⟩ := exists_subset_of_isOpen_subset_iUnion
    (O := Ioo (b - δ) (b + δ)) isOpen_Ioo ⟨b, by constructor <;> linarith⟩
    (C := fun i ↦ closure (Y i)) (fun _ ↦ isClosed_closure)
    fun y hy ↦ mem_iUnion.2 ⟨(N y, Q y), subset_closure ⟨hy, rfl, rfl⟩⟩
  obtain ⟨g, hg⟩ := hGne
  obtain ⟨y₀, hy₀⟩ := closure_nonempty_iff.1 ⟨g, hGY hg⟩
  have hq : (q.1 : ℝ) < q.2 := by
    have := hQ y₀ hy₀.1
    rw [hy₀.2.2] at this
    exact_mod_cast this
  -- so `F n` contains the open box `(q.1, q.2) × G`
  have hbox : ∀ x ∈ Ioo (q.1 : ℝ) q.2, ∀ y ∈ G, e (x, y) ∈ F n := by
    intro x hx y hy
    have hcl : IsClosed ((fun y ↦ e (x, y)) ⁻¹' F n) := (hFc n).preimage (hv x)
    have hYF : Y (n, q) ⊆ (fun y ↦ e (x, y)) ⁻¹' F n := by
      intro y' hy'
      have h := hNQ y' hy'.1
      rw [hy'.2.1, hy'.2.2] at h
      exact h x hx
    exact hcl.closure_subset_iff.2 hYF (hGY hy)
  have hopen : IsOpen (e.symm ⁻¹' (Ioo (q.1 : ℝ) q.2 ×ˢ G)) := (isOpen_Ioo.prod hG).preimage he
  have hsub : e.symm ⁻¹' (Ioo (q.1 : ℝ) q.2 ×ˢ G) ⊆ interior (F n) := by
    refine interior_maximal (fun z hz ↦ ?_) hopen
    have := hbox _ hz.1 _ hz.2
    simpa using this
  rw [hFi n] at hsub
  obtain ⟨x, hx⟩ := nonempty_Ioo.2 hq
  exact hsub (show e.symm (e (x, g)) ∈ Ioo (q.1 : ℝ) q.2 ×ˢ G by simpa using ⟨hx, hg⟩)

end TopologyByExample

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.SelectiveUltrafilters
section _Consolidated_012

/-!
# Selective ultrafilters and finite partition properties

The function definition of selectivity and the diagonal selection property
are kept explicit. Diagonal selection gives homogeneous members for every
finite colouring of fixed-size finite subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.UltrafilterProperties

/-- An ultrafilter is selective if every natural-valued function is constant or injective
on one of its members. Nonprincipality is a separate hypothesis. -/
def IsSelective (U : Ultrafilter ℕ) : Prop :=
  ∀ f : ℕ → ℕ, ∃ H ∈ U, (∃ k, ∀ n ∈ H, f n = k) ∨ Set.InjOn f H

/-- The diagonal selection property for a sequence of ultrafilter members. -/
def HasDiagonalSelection (U : Ultrafilter ℕ) : Prop :=
  ∀ A : ℕ → Set ℕ, (∀ n, A n ∈ U) → ∃ H ∈ U,
    ∀ n ∈ H, ∀ m ∈ H, n < m → m ∈ A n

/-- Every finite colouring of the n-element subsets has a homogeneous ultrafilter member. -/
def HasFiniteRamseyProperty (U : Ultrafilter ℕ) : Prop :=
  ∀ n r : ℕ, ∀ c : Finset ℕ → Fin r, ∃ H ∈ U, ∃ i : Fin r,
    ∀ s : Finset ℕ, (s : Set ℕ) ⊆ H → s.card = n → c s = i

/-- A finite-valued function is constant on some ultrafilter member. -/
theorem exists_constant_member {U : Ultrafilter ℕ} {Y : Type*} [Finite Y] (f : ℕ → Y) :
    ∃ i : Y, {n | f n = i} ∈ U :=
  Ultrafilter.eventually_exists_iff.mp (Eventually.of_forall fun n ↦ ⟨f n, rfl⟩)

/-- Diagonal selection yields homogeneous sets for every finite exponent and finite
number of colours. -/
theorem HasDiagonalSelection.finiteRamsey {U : Ultrafilter ℕ} (hU : HasDiagonalSelection U) :
    HasFiniteRamseyProperty U := by
  intro n
  induction n with
  | zero =>
    intro r c
    refine ⟨univ, univ_mem, c ∅, fun s _ hs ↦ ?_⟩
    rw [Finset.card_eq_zero.mp hs]
  | succ n ih =>
    intro r c
    choose A hA i hi using fun a : ℕ ↦ ih r (fun s ↦ c (insert a s))
    obtain ⟨j, hj⟩ := exists_constant_member i
    obtain ⟨H, hH, hHA⟩ := hU A hA
    refine ⟨H ∩ {a | i a = j}, inter_mem hH hj, j, fun s hs hcard ↦ ?_⟩
    have hsne : s.Nonempty := Finset.card_pos.mp (hcard ▸ Nat.succ_pos n)
    let a := s.min' hsne
    have has : a ∈ s := Finset.min'_mem s hsne
    have haH : a ∈ H := (hs has).1
    have hai : i a = j := (hs has).2
    have hsub : (↑(s.erase a) : Set ℕ) ⊆ A a := by
      intro b hb
      have hbs := Finset.mem_erase.mp hb
      exact hHA a haH b (hs hbs.2).1
        (lt_of_le_of_ne (Finset.min'_le s b hbs.2) hbs.1.symm)
    have hc : (s.erase a).card = n := by
      rw [Finset.card_erase_of_mem has, hcard]
      omega
    have hh := hi a (s.erase a) hsub hc
    simpa only [Finset.insert_erase has, hai] using hh

/-- The finite partition property implies the constant-or-injective function
characterization of selectivity. -/
theorem HasFiniteRamseyProperty.isSelective {U : Ultrafilter ℕ}
    (hU : HasFiniteRamseyProperty U) : IsSelective U := by
  classical
  intro f
  let c : Finset ℕ → Fin 2 := fun s ↦
    if ∀ a ∈ s, ∀ b ∈ s, f a = f b then 0 else 1
  obtain ⟨H, hH, i, hi⟩ := hU 2 2 c
  have hpair (a b : ℕ) : (∀ x ∈ ({a, b} : Finset ℕ),
      ∀ y ∈ ({a, b} : Finset ℕ), f x = f y) ↔ f a = f b := by
    simp only [Finset.mem_insert, Finset.mem_singleton]
    aesop
  have hc (a : ℕ) (ha : a ∈ H) (b : ℕ) (hb : b ∈ H) (hab : a ≠ b) :
      (if f a = f b then (0 : Fin 2) else 1) = i := by
    have hh := hi {a, b} (by simpa only [Finset.coe_insert, Finset.coe_singleton,
      insert_subset_iff, singleton_subset_iff] using And.intro ha hb)
      (Finset.card_pair hab)
    simpa only [c, hpair] using hh
  refine ⟨H, hH, ?_⟩
  by_cases hi0 : i = 0
  · left
    obtain ⟨a, ha⟩ := Ultrafilter.nonempty_of_mem hH
    refine ⟨f a, fun b hb ↦ ?_⟩
    by_cases hba : b = a
    · exact congrArg f hba
    · have hh := hc b hb a ha hba
      rw [hi0] at hh
      by_contra hne
      simp only [hne, ite_false] at hh
      exact (by decide : (1 : Fin 2) ≠ 0) hh
  · right
    intro a ha b hb he
    by_contra hab
    have hh := hc a ha b hb hab
    simp only [he, ite_true] at hh
    exact hi0 hh.symm

end TopologyByExample.UltrafilterProperties

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.SelectiveDiagonal
section _Consolidated_013

/-!
# Diagonal selection from selectivity

The constant-or-injective definition gives pseudointersections and sufficiently
spaced members. Together they give diagonal selection and the full finite
partition characterization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.UltrafilterProperties

/-- A selective ultrafilter has a member almost contained in every member of a
specified countable family. -/
theorem IsSelective.pseudointersection {U : Ultrafilter ℕ} (hU : IsSelective U)
    (A : ℕ → Set ℕ) (hA : ∀ n, A n ∈ U) :
    ∃ H ∈ U, ∀ n, (H \ A n).Finite := by
  classical
  by_cases hC : (⋂ n, A n) ∈ U
  · refine ⟨⋂ n, A n, hC, fun n ↦ ?_⟩
    have he : (⋂ n, A n) \ A n = ∅ := by
      apply sdiff_eq_empty.mpr
      exact iInter_subset A n
    rw [he]
    exact finite_empty
  let f : ℕ → ℕ := fun a ↦ if h : ∃ n, a ∉ A n then Nat.find h else 0
  obtain ⟨H, hH, hconst | hinj⟩ := hU f
  · obtain ⟨k, hk⟩ := hconst
    obtain ⟨a, ⟨haH, haC⟩, haA⟩ := Ultrafilter.nonempty_of_mem
      (inter_mem (inter_mem hH (Ultrafilter.compl_mem_iff_notMem.mpr hC)) (hA k))
    have hex : ∃ n, a ∉ A n := by
      simpa only [mem_compl_iff, mem_iInter, not_forall] using haC
    have hfk : Nat.find hex = k := by simpa only [f, dite_eq_left hex] using hk a haH
    exact False.elim (Nat.find_spec hex (hfk ▸ haA))
  · refine ⟨H, hH, fun n ↦ (finite_Iic n).of_injOn (f := f) ?_ ?_⟩
    · intro a ha
      have hex : ∃ k, a ∉ A k := ⟨n, ha.2⟩
      simpa only [f, dite_eq_left hex, mem_Iic] using Nat.find_min' hex ha.2
    · exact hinj.mono sdiff_subset

/-- A selective free ultrafilter contains a set on which any finite-to-one map
is injective. -/
theorem IsSelective.injOn_of_finite_fibres {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) (f : ℕ → ℕ)
    (hf : ∀ k, (f ⁻¹' {k}).Finite) : ∃ H ∈ U, InjOn f H := by
  obtain ⟨H, hH, hconst | hinj⟩ := hU f
  · obtain ⟨k, hk⟩ := hconst
    have hfin : H.Finite := (hf k).subset hk
    exact False.elim ((U : Filter ℕ).compl_notMem hH (hfree hfin.compl_mem_cofinite))
  · exact ⟨H, hH, hinj⟩

/-- A selective free ultrafilter has a member whose successive points exceed
any prescribed natural-valued bound at the earlier point. -/
theorem IsSelective.spaced {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) (t : ℕ → ℕ) :
    ∃ H ∈ U, ∀ n ∈ H, ∀ m ∈ H, n < m → t n < m := by
  classical
  let g : ℕ → ℕ := Nat.rec 0 fun _ b ↦
    max (b + 1) ((Finset.range (b + 1)).sup t + 1)
  have hgs (k : ℕ) : g k < g (k + 1) := by
    exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  have hgm : StrictMono g := strictMono_nat_of_lt_succ hgs
  have hgge (k : ℕ) : k ≤ g k := hgm.id_le k
  have hgt (k n : ℕ) (hn : n ≤ g k) : t n < g (k + 1) :=
    lt_of_lt_of_le (Nat.lt_succ_of_le (Finset.le_sup (Finset.mem_range.mpr
      (Nat.lt_succ_of_le hn)))) (le_max_right _ _)
  have hex (n : ℕ) : ∃ k, n < g (k + 1) := ⟨n, lt_of_lt_of_le
    (Nat.lt_succ_self n) (hgge (n + 1))⟩
  let b (n : ℕ) : ℕ := Nat.find (hex n)
  have hbhi (n : ℕ) : n < g (b n + 1) := Nat.find_spec (hex n)
  have hblo (n : ℕ) : g (b n) ≤ n := by
    by_cases hb : b n = 0
    · simp [hb, g]
    · have hmin := Nat.find_min (hex n) (show b n - 1 < b n by omega)
      have he : b n - 1 + 1 = b n := by omega
      rw [he] at hmin
      exact le_of_not_gt hmin
  have hbfin (k : ℕ) : (b ⁻¹' {k}).Finite :=
    (finite_Iio (g (k + 1))).subset (fun n hn ↦ by
      simpa only [mem_preimage, mem_singleton_iff] using hn ▸ hbhi n)
  obtain ⟨H, hH, hbinj⟩ := hU.injOn_of_finite_fibres hfree b hbfin
  obtain ⟨i, hi⟩ := exists_constant_member (fun n ↦ (⟨b n % 2, Nat.mod_lt _ (by decide)⟩ : Fin 2))
  refine ⟨H ∩ {n | (⟨b n % 2, Nat.mod_lt _ (by decide)⟩ : Fin 2) = i},
    inter_mem hH hi, fun n hn m hm hnm ↦ ?_⟩
  have hbnm : b n < b m := by
    have hne : b n ≠ b m := fun he ↦ (ne_of_lt hnm) (hbinj hn.1 hm.1 he)
    by_contra hnot
    have hbmn : b m + 1 ≤ b n := by omega
    have := (hbhi m).trans_le ((hgm.monotone hbmn).trans (hblo n))
    omega
  have hmod : b n % 2 = b m % 2 := congrArg Fin.val (hn.2.trans hm.2.symm)
  have hgap : b n + 2 ≤ b m := by omega
  exact (hgt (b n + 1) n (hbhi n).le).trans_le
    ((hgm.monotone hgap).trans (hblo m))

/-- Selectivity implies diagonal selection. -/
theorem IsSelective.diagonalSelection {U : Ultrafilter ℕ} (hU : IsSelective U) :
    HasDiagonalSelection U := by
  classical
  rcases U.le_cofinite_or_eq_pure with hfree | ⟨p, rfl⟩
  · intro A hA
    obtain ⟨H, hH, hHA⟩ := hU.pseudointersection A hA
    have hbound (n : ℕ) : ∃ t : ℕ, ∀ m ∈ H \ A n, m ≤ t :=
      (hHA n).bddAbove
    choose t ht using hbound
    obtain ⟨K, hK, hKt⟩ := hU.spaced hfree t
    refine ⟨H ∩ K, inter_mem hH hK, fun n hn m hm hnm ↦ ?_⟩
    by_contra hma
    exact (not_lt_of_ge (ht n m ⟨hm.1, hma⟩)) (hKt n hn.2 m hm.2 hnm)
  · intro A _
    refine ⟨{p}, by simp, ?_⟩
    intro n hn m hm hnm
    simp only [mem_singleton_iff] at hn hm
    omega

/-- The function and finite partition definitions of selectivity agree. -/
theorem isSelective_iff_finiteRamsey (U : Ultrafilter ℕ) :
    IsSelective U ↔ HasFiniteRamseyProperty U :=
  ⟨fun h ↦ h.diagonalSelection.finiteRamsey, fun h ↦ h.isSelective⟩

end TopologyByExample.UltrafilterProperties

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.TreeSiblings
section _Consolidated_014

/-!
# Sibling pairs in the binary tree

Number the nonempty finite binary words by the natural numbers. Each path
meets one node per level. Two paths can contain a sibling pair only at their
first disagreement. Thus finitely many paths contain only finitely many such
pairs. Yet after cutting off any finite initial segment on each path we can
still find two remaining siblings. Indeed two paths must have chosen the
same cut node, and their first disagreement lies beyond it.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Spaces.Incidence.Tree

/-- An infinite binary path. -/
abbrev Path := ℕ → Bool

/-- Number the words, keeping the length as part of the code. -/
def number : (Σ n : ℕ, Fin (n + 1) → Bool) ≃ ℕ := by
  have : Infinite (Σ n : ℕ, Fin (n + 1) → Bool) :=
    Infinite.of_injective (fun n : ℕ ↦ (⟨n, fun _ ↦ false⟩ : Σ k : ℕ, Fin (k + 1) → Bool))
      (fun _ _ h ↦ congrArg Sigma.fst h)
  exact Classical.choice nonempty_equiv_of_countable

/-- The word formed by the first n + 1 bits. -/
def node (p : Path) (n : ℕ) : ℕ := number ⟨n, fun i ↦ p i⟩

private theorem level {p q : Path} {m n : ℕ} (h : node p m = node q n) : m = n :=
  congrArg Sigma.fst (number.injective h)

private theorem agree {p q : Path} {n : ℕ} (h : node p n = node q n)
    {k : ℕ} (hk : k ≤ n) : p k = q k := by
  have he : (fun i : Fin (n + 1) ↦ p i) = fun i : Fin (n + 1) ↦ q i :=
    eq_of_heq (Sigma.mk.inj (number.injective h)).2
  exact congrFun he ⟨k, Nat.lt_succ_of_le hk⟩

/-- Distinct levels have distinct codes. -/
theorem inj (p : Path) : Injective (node p) := fun _ _ h ↦ level h

/-- Ordered siblings, with the false child listed first. -/
def Bad : Set (ℕ × ℕ) := {z | ∃ (p q : Path) (n : ℕ),
  z = (node p n, node q n) ∧ (∀ k < n, p k = q k) ∧ p n = false ∧ q n = true}

/-- The two children have different labels. -/
theorem distinct {i j : ℕ} (h : (i, j) ∈ Bad) : i ≠ j := by
  obtain ⟨p, q, n, he, _, hp, hq⟩ := h
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
  intro hh
  have := agree hh le_rfl
  simp [hp, hq] at this

/-- No choice of finite cutoffs removes every sibling pair. -/
theorem collision (N : Path → ℕ) :
    ∃ p q n, N p ≤ n ∧ N q ≤ n ∧ (node p n, node q n) ∈ Bad := by
  classical
  have not_inj : ¬ Injective (fun p ↦ node p (N p)) := by
    intro h
    have : Countable Path := h.countable
    obtain ⟨f, hf⟩ := exists_surjective_nat Path
    obtain ⟨n, hn⟩ := hf (fun k ↦ !(f k k))
    have := congrFun hn n
    simp at this
  obtain ⟨p, q, he, hpq⟩ := not_injective_iff.mp not_inj
  have hN : N p = N q := level he
  have diff : ∃ n, p n ≠ q n := by_contra fun h ↦ hpq (funext fun _ ↦
    by_contra fun hh ↦ h ⟨_, hh⟩)
  let n := Nat.find diff
  have hd : p n ≠ q n := Nat.find_spec diff
  have ha (k : ℕ) (hk : k < n) : p k = q k := not_not.mp (Nat.find_min diff hk)
  have hn : N q ≤ n := le_of_not_gt fun h ↦ hd (agree
    (show node p (N q) = node q (N q) by rw [← hN] at he ⊢; exact he) h.le)
  have hn' : N p ≤ n := hN.symm ▸ hn
  cases hp : p n <;> cases hq : q n
  · exact (hd (hp.trans hq.symm)).elim
  · exact ⟨p, q, n, hn', hn, p, q, n, rfl, ha, hp, hq⟩
  · exact ⟨q, p, n, hn, hn', q, p, n, rfl, fun k hk ↦ (ha k hk).symm, hq, hp⟩
  · exact (hd (hp.trans hq.symm)).elim

private theorem split_at (p q : Path) {z : ℕ × ℕ}
    (h : z ∈ Bad ∩ (range (node p) ×ˢ range (node q))) :
    ∃ n, z = (node p n, node q n) ∧ (∀ k < n, p k = q k) ∧ p n ≠ q n := by
  obtain ⟨⟨r, s, n, rfl, hsame, hr, hs⟩, ⟨i, hi⟩, j, hj⟩ := h
  have hp : node p i = node r n := hi
  have hq : node q j = node s n := hj
  obtain rfl := level hp
  obtain rfl := level hq
  refine ⟨_, Prod.ext hp.symm hq.symm, fun k hk ↦ ?_, ?_⟩
  · exact (agree hp hk.le).trans ((hsame k hk).trans (agree hq hk.le).symm)
  · rw [agree hp le_rfl, agree hq le_rfl, hr, hs]
    decide

/-- A pair of paths has at most one first disagreement. -/
theorem finite (p q : Path) :
    (Bad ∩ (range (node p) ×ˢ range (node q))).Finite := by
  apply Set.Subsingleton.finite
  intro x hx y hy
  obtain ⟨i, rfl, hi, hi'⟩ := split_at p q hx
  obtain ⟨j, rfl, hj, hj'⟩ := split_at p q hy
  have : i = j := le_antisymm (le_of_not_gt (fun h ↦ hj' (hi j h)))
    (le_of_not_gt (fun h ↦ hi' (hj i h)))
  rw [this]

/-- Sets covered by finitely many paths. -/
def Small (S : Set ℕ) : Prop :=
  ∃ A : Set Path, A.Finite ∧ S ⊆ ⋃ p ∈ A, range (node p)

variable {S T : Set ℕ}

/-- A single path is small. -/
theorem small_path (p : Path) : Small (range (node p)) :=
  ⟨{p}, finite_singleton _, fun _ h ↦ mem_iUnion₂.mpr ⟨p, rfl, h⟩⟩

/-- Subsets of small sets are small. -/
theorem Small.mono (h : Small S) (ht : T ⊆ S) : Small T := by
  obtain ⟨A, ha, hs⟩ := h
  exact ⟨A, ha, ht.trans hs⟩

/-- Small sets are closed under binary unions. -/
theorem Small.union (h : Small S) (k : Small T) : Small (S ∪ T) := by
  obtain ⟨A, ha, hs⟩ := h
  obtain ⟨B, hb, ht⟩ := k
  refine ⟨A ∪ B, ha.union hb, union_subset ?_ ?_⟩
  · exact hs.trans (biUnion_mono subset_union_left fun _ _ ↦ Subset.rfl)
  exact ht.trans (biUnion_mono subset_union_right fun _ _ ↦ Subset.rfl)

/-- Every natural number codes a word on some path. -/
theorem exists_path (i : ℕ) : ∃ p, i ∈ range (node p) := by
  obtain ⟨⟨n, w⟩, rfl⟩ := number.surjective i
  let p (k : ℕ) := if h : k < n + 1 then w ⟨k, h⟩ else false
  have he : (fun j : Fin (n + 1) ↦ p j) = w := by
    funext j
    simp only [p, j.isLt, ↓reduceDIte, Fin.eta]
  exact ⟨p, n, by rw [node, he]⟩

/-- In particular all finite sets are small. -/
theorem small_finite (h : S.Finite) : Small S := by
  choose p hp using exists_path
  exact ⟨p '' S, h.image _, fun i hi ↦
    mem_iUnion₂.mpr ⟨p i, mem_image_of_mem _ hi, hp i⟩⟩

/-- A finite family of paths contains only finitely many ordered sibling pairs. -/
theorem Small.pairs (h : Small S) : (Bad ∩ (S ×ˢ S)).Finite := by
  obtain ⟨A, ha, hs⟩ := h
  apply (ha.biUnion (fun p _ ↦ ha.biUnion (fun q _ ↦ finite p q))).subset
  intro z hz
  obtain ⟨p, hp, hpz⟩ := mem_iUnion₂.mp (hs hz.2.1)
  obtain ⟨q, hq, hqz⟩ := mem_iUnion₂.mp (hs hz.2.2)
  exact mem_iUnion₂.mpr ⟨p, hp, mem_iUnion₂.mpr ⟨q, hq, hz.1, hpz, hqz⟩⟩

/-- No finite family of paths covers the whole tree. -/
theorem Small.ne_univ (h : Small S) : S ≠ univ := by
  rintro rfl
  let p : Path := fun _ ↦ false
  apply infinite_range_of_injective (inj p)
  apply (h.pairs.image Prod.fst).subset
  rintro _ ⟨n, rfl⟩
  let q : Path := fun k ↦ decide (k = n)
  have hb : (node p n, node q n) ∈ Bad :=
    ⟨p, q, n, rfl, fun k hk ↦ by simp [p, q, hk.ne], rfl, by simp [q]⟩
  exact ⟨_, ⟨hb, trivial, trivial⟩, rfl⟩

end TopologyByExample.Spaces.Incidence.Tree

end
end _Consolidated_014
