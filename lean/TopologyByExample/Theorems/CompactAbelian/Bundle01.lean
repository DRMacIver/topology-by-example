/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Analysis.InnerProductSpace.Continuous
public import Mathlib.Analysis.InnerProductSpace.Projection.Submodule
public import Mathlib.Analysis.InnerProductSpace.Spectrum
public import Mathlib.Analysis.Normed.Operator.Compact.Basic
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.Nat.Factorization.Induction
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.MeasureTheory.Function.L2Space
public import Mathlib.MeasureTheory.Function.LpSpace.ContinuousFunctions
public import Mathlib.MeasureTheory.Group.Measure
public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Free
public import Mathlib.Topology.Algebra.ContinuousMonoidHom
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Group.CompactOpen
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Algebra.PontryaginDual
public import Mathlib.Topology.Bases
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Topology.Instances.RealVectorSpace
public import Mathlib.Topology.MetricSpace.Equicontinuity
public import Mathlib.Topology.UniformSpace.Ascoli
public import Mathlib.Topology.UniformSpace.CompactConvergence
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Theorems.CompactAbelian.Bundle01`

Consolidated from 21 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CompactAbelian.CommonEigen
section _Consolidated_001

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

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactAbelian.Defs
section _Consolidated_002

/-!
# Shared definitions for the theory of determined compact abelian groups

`CharsSeparate G` says that the continuous characters `G → Circle` separate the points of `G`.
For compact Hausdorff abelian groups this is the abelian case of the Peter–Weyl theorem;
`CompactAbelianCharsSeparate` is that statement for every such group in `Type`. The files of
this directory prove it and use it to show that a compact Hausdorff abelian group is determined
exactly when it is metrizable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

/-- The continuous characters of `G` separate points: every `g ≠ 1` is moved by some
continuous homomorphism `G → Circle`. -/
def CharsSeparate (G : Type*) [Monoid G] [TopologicalSpace G] : Prop :=
  ∀ g : G, g ≠ 1 → ∃ χ : ContinuousMonoidHom G Circle, χ g ≠ 1

/-- Continuous characters separate the points of every compact Hausdorff abelian topological
group in `Type`. -/
def CompactAbelianCharsSeparate : Prop :=
  ∀ (K : Type) [CommGroup K] [TopologicalSpace K],
    IsTopologicalGroup K → CompactSpace K → T2Space K → CharsSeparate K

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompactAbelian.Determined
section _Consolidated_003

/-!
# Character groups and determined abelian groups

The *character group* `CharDual G` of an abelian topological group `G` is the group of
continuous homomorphisms `G → Circle`, as a subtype of `C(G, Circle)` with the compact-open
topology. A Hausdorff abelian topological group `G` is *determined* if, for every dense subgroup
`D ≤ G`, restriction of characters `CharDual G → CharDual D` is a homeomorphism.

These definitions were written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews them and is responsible for them; they were moved here from an
open-problem statement module by Claude (Anthropic's AI model).
-/

@[expose] public section

open Function

namespace TopologyByExample

universe u

/-- The Pontryagin character dual of an abelian topological group with compact-open topology. -/
abbrev CharDual (G : Type u) [CommGroup G] [TopologicalSpace G] : Type u :=
  {χ : C(G, Circle) // ∀ x y : G, χ (x * y) = χ x * χ y}

/-- A Hausdorff abelian topological group `G` is *determined* if restriction `G^ → D^` is a
homeomorphism for every dense subgroup `D ≤ G`. -/
abbrev IsDeterminedAbelianGroup (G : Type) [CommGroup G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
  ∀ D : Subgroup G, Dense (D : Set G) →
    let res : CharDual G → CharDual D := fun χ =>
      ⟨⟨fun d => χ.val d.val, χ.val.continuous.comp continuous_subtypeVal⟩,
        fun x y => χ.property x.val y.val⟩
    Bijective res ∧ Continuous res ∧ IsOpenMap res

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompactAbelian.DualDiscrete
section _Consolidated_004

/-!
# The character group of a compact abelian group is discrete

Write `H` for the open right half-plane `Re z > 0`, viewed as an open subset of the unit circle.
The basic estimate of this file is that a point `z` of the circle with `z ^ j ∈ H` for every
`1 ≤ j ≤ m` satisfies `‖z - 1‖ ≤ π / (2 m)`: writing `z = exp (i θ)` with `θ ∈ (-π, π]`, if
`|θ| > π / (2 m)` then the least `j` with `j |θ| ≥ π / 2` is at most `m` and has
`j |θ| < 3π / 2`, so that `Re (z ^ j) = cos (j θ) ≤ 0`. In particular a subgroup of the circle
contained in `H` is trivial.

Consequently, if a topological abelian group `X` contains a compact set `K` such that the only
continuous character mapping `K` into `H` is the trivial one, then the set of characters mapping
`K` into `H` is an open set of the compact-open topology equal to the singleton of the trivial
character, and the character group is discrete. For a compact group one may take `K` to be the
whole group, so the character group of a compact abelian group is discrete (for
`ContinuousMonoidHom G Circle` this is Mathlib's instance for `PontryaginDual`). These are
standard facts of Pontryagin duality; the arguments here are elementary and written for this
project.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Real

/-- The points of the unit circle in the open right half-plane `Re z > 0`. -/
def halfPlane : Set Circle := {z | 0 < (z : ℂ).re}

/-- The open right half-plane is open in the circle. -/
theorem isOpen_halfPlane : IsOpen halfPlane :=
  isOpen_lt continuous_const (Complex.continuous_re.comp continuous_subtypeVal)

/-- `1` lies in the open right half-plane. -/
theorem one_mem_halfPlane : (1 : Circle) ∈ halfPlane := by
  simp [halfPlane]

/-- If `z ^ j` lies in the open right half-plane for every `1 ≤ j ≤ m`, then
`‖z - 1‖ ≤ π / (2 m)`. -/
theorem norm_sub_one_le_of_pow_mem_halfPlane (z : Circle) {m : ℕ} (hm : 1 ≤ m)
    (h : ∀ j : ℕ, 1 ≤ j → j ≤ m → z ^ j ∈ halfPlane) :
    ‖(z : ℂ) - 1‖ ≤ π / (2 * m) := by
  set θ := Complex.arg (z : ℂ) with hθ
  have hz : Circle.exp θ = z := Circle.exp_arg z
  have hθpi : |θ| ≤ π := abs_le.2 ⟨(Complex.neg_pi_lt_arg _).le, Complex.arg_le_pi _⟩
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have hnorm : ‖(z : ℂ) - 1‖ ≤ |θ| := by
    rw [← hz, Circle.coe_exp, mul_comm]
    exact Real.norm_exp_I_mul_ofReal_sub_one_le
  refine hnorm.trans ?_
  by_contra hlt
  push Not at hlt
  have hpos : 0 < |θ| := lt_trans (by positivity) hlt
  set a : ℝ := π / (2 * |θ|) with ha
  have ha0 : 0 < a := by positivity
  set j : ℕ := ⌈a⌉₊ with hj
  have hj1 : 1 ≤ j := Nat.one_le_iff_ne_zero.2 (Nat.ceil_pos.2 ha0).ne'
  have ham : a ≤ m := by
    rw [ha, div_le_iff₀ (by positivity)]
    rw [div_lt_iff₀ (by positivity)] at hlt
    linarith
  have hjm : j ≤ m := Nat.ceil_le.2 ham
  have hle : a ≤ j := Nat.le_ceil a
  have hlt' : (j : ℝ) < a + 1 := Nat.ceil_lt_add_one ha0.le
  have h1 : π / 2 ≤ j * |θ| := by
    have : a * |θ| = π / 2 := by rw [ha]; field_simp
    nlinarith
  have h2 : j * |θ| ≤ π + π / 2 := by
    have : a * |θ| = π / 2 := by rw [ha]; field_simp
    nlinarith
  have hre : ((z ^ j : Circle) : ℂ).re = Real.cos (j * |θ|) := by
    rw [← hz, ← Circle.exp_natCast_mul, Circle.coe_exp, Complex.exp_ofReal_mul_I_re]
    rcases abs_choice θ with h | h <;> rw [h]
    rw [mul_neg, Real.cos_neg]
  have := h j hj1 hjm
  simp only [halfPlane, mem_ofPred_eq, hre] at this
  linarith [Real.cos_nonpos_of_pi_div_two_le_of_le h1 h2]

/-- A point of the circle all of whose positive powers lie in the open right half-plane is
`1`. -/
theorem eq_one_of_forall_pow_mem_halfPlane (z : Circle)
    (h : ∀ j : ℕ, 1 ≤ j → z ^ j ∈ halfPlane) : z = 1 := by
  by_contra hne
  have hc : 0 < ‖(z : ℂ) - 1‖ := by
    rw [norm_pos_iff, sub_ne_zero]
    exact fun h' => hne (Circle.coe_eq_one.1 h')
  obtain ⟨m, hm⟩ := exists_nat_gt (π / (2 * ‖(z : ℂ) - 1‖))
  have hm1 : 1 ≤ m := by
    rcases Nat.eq_zero_or_pos m with rfl | h0
    · simp only [CharP.cast_eq_zero] at hm
      exact absurd hm (not_lt.2 (by positivity))
    · exact h0
  have hle := norm_sub_one_le_of_pow_mem_halfPlane z hm1 (fun j hj _ => h j hj)
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm1
  rw [div_lt_iff₀ (by positivity)] at hm
  rw [le_div_iff₀ (by positivity)] at hle
  linarith

/-- A homomorphism into the circle whose image lies in the open right half-plane is trivial. -/
theorem eq_one_of_forall_mem_halfPlane {X F : Type*} [Monoid X] [FunLike F X Circle]
    [MonoidHomClass F X Circle] (f : F) (h : ∀ x, f x ∈ halfPlane) (x : X) : f x = 1 :=
  eq_one_of_forall_pow_mem_halfPlane (f x) fun j _ => by
    rw [← map_pow]
    exact h _

/-- The continuous characters of `X` are discrete in the compact-open topology as soon as some
compact set `K` has the property that the trivial character is the only one mapping `K` into the
open right half-plane. -/
theorem discreteTopology_continuousMonoidHom_of_isCompact {X : Type*} [Monoid X]
    [TopologicalSpace X] {K : Set X} (hK : IsCompact K)
    (h : ∀ φ : ContinuousMonoidHom X Circle, MapsTo φ K halfPlane → φ = 1) :
    DiscreteTopology (ContinuousMonoidHom X Circle) := by
  apply discreteTopology_of_isOpen_singleton_one
  have hset : ({1} : Set (ContinuousMonoidHom X Circle)) =
      ContinuousMonoidHom.toContinuousMap ⁻¹' {f : C(X, Circle) | MapsTo f K halfPlane} := by
    ext φ
    simp only [mem_singleton_iff, mem_preimage, mem_ofPred_eq]
    constructor
    · rintro rfl x _
      exact one_mem_halfPlane
    · exact h φ
  rw [hset]
  exact (ContinuousMonoidHom.isInducing_toContinuousMap X Circle).continuous.isOpen_preimage _
    (ContinuousMap.isOpen_setOfPred_mapsTo hK isOpen_halfPlane)

/-- The continuous characters of a compact group form a discrete group (Mathlib's instance for
`PontryaginDual`). -/
theorem discreteTopology_continuousMonoidHom_of_compactSpace (G : Type*) [CommGroup G]
    [TopologicalSpace G] [CompactSpace G] :
    DiscreteTopology (ContinuousMonoidHom G Circle) :=
  inferInstanceAs (DiscreteTopology (PontryaginDual G))

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CompactAbelian.CharDualDiscrete
section _Consolidated_005

/-!
# The character group `CharDual` of a compact abelian group is discrete

The character group `CharDual X` is the group of continuous characters of `X` as a subtype of
`C(X, Circle)`. It is identified here with `ContinuousMonoidHom X Circle`, and discreteness of
the latter for compact `X` is transferred to it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Real
open TopologyByExample.OpenProblems

/-- An element of the character group `CharDual X`, as a continuous monoid
homomorphism. -/
def charDualToHom {X : Type*} [CommGroup X] [TopologicalSpace X]
    (χ : TopologyByExample.CharDual X) : ContinuousMonoidHom X Circle where
  toFun := χ.val
  map_one' := by
    have h := χ.property 1 1
    rw [mul_one] at h
    exact (mul_eq_left.1 h.symm)
  map_mul' := χ.property
  continuous_toFun := χ.val.continuous

/-- Evaluation of `charDualToHom`. -/
@[simp]
theorem charDualToHom_apply {X : Type*} [CommGroup X] [TopologicalSpace X]
    (χ : TopologyByExample.CharDual X) (x : X) : charDualToHom χ x = χ.val x :=
  rfl

/-- `charDualToHom` is continuous. -/
theorem continuous_charDualToHom {X : Type*} [CommGroup X] [TopologicalSpace X] :
    Continuous (charDualToHom (X := X)) :=
  (ContinuousMonoidHom.isInducing_toContinuousMap X Circle).continuous_iff.2
    continuous_subtypeVal

/-- `charDualToHom` is injective. -/
theorem injective_charDualToHom {X : Type*} [CommGroup X] [TopologicalSpace X] :
    Function.Injective (charDualToHom (X := X)) := by
  intro χ ψ h
  apply Subtype.ext
  ext x
  exact congrArg (fun φ : ContinuousMonoidHom X Circle => (φ x : ℂ)) h

/-- If the continuous characters of `X` are discrete, so is `CharDual X`. -/
theorem discreteTopology_charDual_of_discrete {X : Type*} [CommGroup X] [TopologicalSpace X]
    [DiscreteTopology (ContinuousMonoidHom X Circle)] :
    DiscreteTopology (TopologyByExample.CharDual X) := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro χ
  have : ({χ} : Set (TopologyByExample.CharDual X)) = charDualToHom ⁻¹' {charDualToHom χ} := by
    ext ψ
    simp only [mem_singleton_iff, mem_preimage]
    exact ⟨fun h => h ▸ rfl, fun h => injective_charDualToHom h⟩
  rw [this]
  exact continuous_charDualToHom.isOpen_preimage _ (isOpen_discrete _)

/-- The character group `CharDual G` of a compact abelian group, with the compact-open topology,
is discrete. -/
theorem discreteTopology_charDual_of_compactSpace (G : Type*) [CommGroup G]
    [TopologicalSpace G] [CompactSpace G] :
    DiscreteTopology (TopologyByExample.CharDual G) :=
  haveI := discreteTopology_continuousMonoidHom_of_compactSpace G
  discreteTopology_charDual_of_discrete

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CompactAbelian.Independent
section _Consolidated_006

/-!
# Uncountable independent families in uncountable abelian groups

An uncountable abelian group `Γ` contains an uncountable family which is independent in one of
two senses:

* `IntIndependent`: no nontrivial relation `∏ x_b ^ n_b = 1` with integer exponents holds; or
* `ModIndependent p`, for a prime `p`: every member has order dividing `p`, and in every relation
  `∏ x_b ^ n_b = 1` all exponents are divisible by `p`.

The proof is elementary. Write `T_n` for the elements killed by `n`. If some `T_n` with `n ≠ 0`
is uncountable, then some `T_p` with `p` prime is uncountable (an element of `T_(ab)` is sent by
`b`-th powers into `T_a`, and the fibres are cosets of `T_b`); `T_p` is a vector space over
`ZMod p`, and a basis of it is uncountable. Otherwise every `T_n` is countable, and a maximal
integer-independent subset `S` must be uncountable: every element has a nonzero multiple in the
span of `S`, so if `S` were countable the group would be a countable union of fibres of the maps
`x ↦ n • x` over a countable set, each fibre being a coset of a countable `T_n`.

The main result is `exists_uncountable_independent`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Submodule

universe u

/-- A family in a commutative group is independent over `ℤ`: in every relation
`∏ b ∈ s, x b ^ n b = 1` all the exponents `n b`, `b ∈ s`, vanish. -/
def IntIndependent {B Γ : Type*} [CommGroup Γ] (x : B → Γ) : Prop :=
  ∀ (s : Finset B) (n : B → ℤ), ∏ b ∈ s, x b ^ n b = 1 → ∀ b ∈ s, n b = 0

/-- A family in a commutative group is independent modulo `p`: every member has order dividing
`p`, and in every relation `∏ b ∈ s, x b ^ n b = 1` all the exponents `n b`, `b ∈ s`, are
divisible by `p`. -/
def ModIndependent (p : ℕ) {B Γ : Type*} [CommGroup Γ] (x : B → Γ) : Prop :=
  (∀ b, x b ^ p = 1) ∧
    ∀ (s : Finset B) (n : B → ℤ), ∏ b ∈ s, x b ^ n b = 1 → ∀ b ∈ s, (p : ℤ) ∣ n b

/-- Independence over `ℤ` passes to subfamilies. -/
theorem IntIndependent.comp_injective {B C Γ : Type*} [CommGroup Γ] {x : B → Γ}
    (hx : IntIndependent x) {e : C → B} (he : Function.Injective e) : IntIndependent (x ∘ e) := by
  classical
  intro s n hprod c hc
  have key := hx (s.map ⟨e, he⟩) (Function.extend e n 0) ?_ (e c) (Finset.mem_map_of_mem _ hc)
  · rwa [he.extend_apply] at key
  · rw [Finset.prod_map]
    simpa only [Function.Embedding.coeFn_mk, he.extend_apply, Function.comp_apply] using hprod

/-- Independence modulo `p` passes to subfamilies. -/
theorem ModIndependent.comp_injective {p : ℕ} {B C Γ : Type*} [CommGroup Γ] {x : B → Γ}
    (hx : ModIndependent p x) {e : C → B} (he : Function.Injective e) :
    ModIndependent p (x ∘ e) := by
  classical
  refine ⟨fun c => hx.1 (e c), fun s n hprod c hc => ?_⟩
  have key := hx.2 (s.map ⟨e, he⟩) (Function.extend e n 0) ?_ (e c) (Finset.mem_map_of_mem _ hc)
  · rwa [he.extend_apply] at key
  · rw [Finset.prod_map]
    simpa only [Function.Embedding.coeFn_mk, he.extend_apply, Function.comp_apply] using hprod

section Additive

variable {M : Type u} [AddCommGroup M]

/-- If the elements killed by `b` form a countable set, every fibre of `x ↦ b • x` is
countable. -/
theorem countable_zsmul_fibre {b : ℤ} (hb : {x : M | b • x = 0}.Countable) (y : M) :
    {x : M | b • x = y}.Countable := by
  rcases eq_empty_or_nonempty {x : M | b • x = y} with h | ⟨x₀, hx₀⟩
  · simp [h]
  · refine (hb.image (x₀ + ·)).mono ?_
    intro x hx
    refine ⟨x - x₀, ?_, add_sub_cancel x₀ x⟩
    simp only [mem_ofPred_eq] at hx hx₀ ⊢
    rw [smul_sub, hx, hx₀, sub_self]

/-- If the `a`-torsion and the `b`-torsion are countable, so is the `a * b`-torsion. -/
theorem countable_torsion_mul {a b : ℤ} (ha : {x : M | a • x = 0}.Countable)
    (hb : {x : M | b • x = 0}.Countable) : {x : M | (a * b) • x = 0}.Countable := by
  have hsub : {x : M | (a * b) • x = 0} ⊆ ⋃ y ∈ {x : M | a • x = 0}, {x | b • x = y} := by
    intro x hx
    simp only [mem_iUnion, mem_ofPred_eq] at hx ⊢
    exact ⟨b • x, by rwa [smul_smul], rfl⟩
  exact (ha.biUnion fun y _ => countable_zsmul_fibre hb y).mono hsub

/-- If the `p`-torsion is countable for every prime `p`, the `n`-torsion is countable for every
`n ≠ 0`. -/
theorem countable_torsion_of_prime (hp : ∀ p : ℕ, p.Prime → {x : M | (p : ℤ) • x = 0}.Countable)
    (n : ℕ) (hn : n ≠ 0) : {x : M | (n : ℤ) • x = 0}.Countable := by
  induction n using induction_on_primes with
  | zero => exact absurd rfl hn
  | one => simp
  | prime_mul p a hp' ih =>
    push_cast
    exact countable_torsion_mul (hp p hp') (ih (right_ne_zero_of_mul hn))

/-- If every torsion subgroup `T_a`, `a ≠ 0`, is countable but the group is uncountable, then
the group has an uncountable integer-independent subset. -/
theorem exists_uncountable_linearIndepOn (hM : ¬ Countable M)
    (ht : ∀ a : ℤ, a ≠ 0 → {x : M | a • x = 0}.Countable) :
    ∃ s : Set M, ¬ s.Countable ∧ LinearIndepOn ℤ id s := by
  obtain ⟨s, hs, hmax⟩ := exists_maximal_linearIndepOn ℤ (id : M → M)
  refine ⟨s, fun hsc => hM ?_, hs⟩
  have hspan : (span ℤ s : Set M).Countable := by
    have : Countable s := hsc.to_subtype
    have h := Finsupp.range_linearCombination ℤ (v := (Subtype.val : s → M))
    rw [Subtype.range_coe] at h
    rw [← h, LinearMap.coe_range]
    exact countable_range _
  rw [← Set.countable_univ_iff]
  refine ((Set.to_countable {a : ℤ | a ≠ 0}).biUnion fun a ha =>
    hspan.biUnion fun y _ => countable_zsmul_fibre (ht a ha) y).mono ?_
  intro x _
  simp only [mem_iUnion, mem_ofPred_eq, SetLike.mem_coe]
  by_cases hx : x ∈ s
  · exact ⟨1, one_ne_zero, x, subset_span hx, one_smul _ _⟩
  · obtain ⟨a, ha, hax⟩ := hmax x hx
    rw [image_id] at hax
    exact ⟨a, ha, a • x, hax, rfl⟩

/-- If the `p`-torsion of `M` is uncountable for a prime `p`, then it has an uncountable family
of elements killed by `p` whose integer relations all have coefficients divisible by `p`. -/
theorem exists_uncountable_modIndependent {p : ℕ} (hp : p.Prime)
    (hT : ¬ {x : M | (p : ℤ) • x = 0}.Countable) :
    ∃ (ι : Type u) (v : ι → M), Uncountable ι ∧ (∀ i, (p : ℤ) • v i = 0) ∧
      ∀ (s : Finset ι) (n : ι → ℤ), ∑ i ∈ s, n i • v i = 0 → ∀ i ∈ s, (p : ℤ) ∣ n i := by
  have : Fact p.Prime := ⟨hp⟩
  let V := AddSubgroup.torsionBy M (p : ℤ)
  let _ : Module (ZMod p) V := AddSubgroup.torsionBy.zmodModule
  let b := Module.Basis.ofVectorSpace (ZMod p) V
  refine ⟨_, fun i => ((b i : V) : M), ?_,
    fun i => (Submodule.mem_torsionBy_iff _ _).mp (b i).property, ?_⟩
  · rw [← not_countable_iff]
    intro hι
    apply hT
    have : Countable V := b.repr.toEquiv.countable_iff.mpr inferInstance
    refine (countable_range (Subtype.val : V → M)).mono ?_
    intro x hx
    exact ⟨⟨x, hx⟩, rfl⟩
  · intro s n hsum i hi
    have hV : ∑ j ∈ s, ((n j : ZMod p) • b j) = 0 := by
      simp_rw [Int.cast_smul_eq_zsmul]
      apply Subtype.ext
      rw [AddSubmonoidClass.coe_finsetSum]
      simpa using hsum
    have hli := b.linearIndependent
    rw [linearIndependent_iff'] at hli
    have := hli s (fun j => (n j : ZMod p)) hV i hi
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp this

end Additive

/-- An uncountable commutative group contains an uncountable family which is either independent
over `ℤ`, or, for some prime `p`, independent modulo `p`. -/
theorem exists_uncountable_independent {Γ : Type u} [CommGroup Γ] (hΓ : ¬ Countable Γ) :
    ∃ (B : Type u) (x : B → Γ), Uncountable B ∧
      (IntIndependent x ∨ ∃ p : ℕ, p.Prime ∧ ModIndependent p x) := by
  let M := Additive Γ
  have hM : ¬ Countable M := hΓ
  by_cases ht : ∀ a : ℤ, a ≠ 0 → {x : M | a • x = 0}.Countable
  · obtain ⟨s, hs, hind⟩ := exists_uncountable_linearIndepOn hM ht
    refine ⟨s, fun b => Additive.toMul (b : M), ?_, Or.inl ?_⟩
    · rwa [← not_countable_iff, Set.countable_coe_iff]
    · intro t n hprod b hb
      apply linearIndependent_iff'.mp hind t n _ b hb
      have := congrArg Additive.ofMul hprod
      simpa [ofMul_prod, ofMul_zpow] using this
  · push Not at ht
    obtain ⟨a, ha, hau⟩ := ht
    have hn : {x : M | (a.natAbs : ℤ) • x = 0} = {x : M | a • x = 0} := by
      ext x
      rcases Int.natAbs_eq a with h | h <;> simp only [mem_ofPred_eq] <;>
        conv_rhs => rw [h]
      simp [neg_smul]
    have hp : ∃ p : ℕ, p.Prime ∧ ¬ {x : M | (p : ℤ) • x = 0}.Countable := by
      by_contra! hp
      exact hau (hn ▸ countable_torsion_of_prime hp _ (Int.natAbs_ne_zero.mpr ha))
    obtain ⟨p, hp, hpu⟩ := hp
    obtain ⟨ι, v, hι, hv, hind⟩ := exists_uncountable_modIndependent hp hpu
    refine ⟨ι, fun i => Additive.toMul (v i), hι, Or.inr ⟨p, hp, fun i => ?_, ?_⟩⟩
    · have := hv i
      apply_fun Additive.ofMul
      simpa [ofMul_pow, natCast_zsmul] using this
    · intro t n hprod i hi
      apply hind t n _ i hi
      have := congrArg Additive.ofMul hprod
      simpa [ofMul_prod, ofMul_zpow] using this

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.CompactAbelian.L2ConvolutionBasic
section _Consolidated_007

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

end _Consolidated_007

-- Source: TopologyByExample.Theorems.CompactAbelian.L2ConvolutionCompact
section _Consolidated_008

/-!
# Translations and convolution operators on `L²` of a compact abelian group

Let `G` be a compact abelian topological group with a finite left-invariant Borel measure `μ`.
On `E = L²(μ)` (complex valued) we define

* the translation operators `translOp μ a`, with `(translOp μ a f) x = f (a * x)`: linear
  isometries with `translOp μ a ∘ translOp μ a⁻¹ = id`, pairwise commuting;
* for a continuous kernel `k`, the family `kernelVec μ k x = (y ↦ conj (k (x * y⁻¹)))` of
  vectors of `E`, which depends continuously on `x` and satisfies
  `⟪kernelVec μ k (a * x), f⟫ = ⟪kernelVec μ k x, translOp μ a f⟫`;
* the convolution operator `convOp μ k`, sending `f` to the class of the continuous function
  `x ↦ ⟪kernelVec μ k x, f⟫ = ∫ k (x * y⁻¹) f y dμ(y)`. It is compact (via
  `isCompactOperator_evalCLM`) and commutes with all translations;
* the operator `convSq μ k = (convOp μ k)† ∘ convOp μ k`, which is moreover self-adjoint.

Using `convSq` instead of a convolution operator with a symmetric kernel avoids any use of
Fubini's theorem: self-adjointness is automatic. Finally, for `g ≠ 1` and a continuous bump `k`
concentrated near `1` (so that `k z` and `k (g * z)` never both differ from zero), the
translation by `g` moves a vector in the range of `convSq μ k` (`exists_mem_range_convSq_ne`),
provided `μ` charges nonempty open sets.

These are the analytic ingredients of the standard textbook proof of the abelian case of the
Peter–Weyl theorem (Peter and Weyl, 1927); the arrangement here (the operator `T† T`, and
compactness through `evalCLM`) is our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open MeasureTheory Set Filter Topology ComplexConjugate Pointwise

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

section Topology

variable {G : Type*} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Left multiplication by `a`, as a continuous map. -/
def leftMul (a : G) : C(G, G) := ⟨(a * ·), continuous_const.mul continuous_id⟩

@[simp]
theorem leftMul_apply (a x : G) : leftMul a x = a * x := rfl

/-- The continuous family of functions `x ↦ (y ↦ conj (k (x * y⁻¹)))`. -/
noncomputable def kernelFamily (k : C(G, ℂ)) : C(G, C(G, ℂ)) :=
  ContinuousMap.curry ⟨fun p : G × G => conj (k (p.1 * p.2⁻¹)),
    Complex.continuous_conj.comp (k.continuous.comp (continuous_fst.mul continuous_snd.inv))⟩

@[simp]
theorem kernelFamily_apply (k : C(G, ℂ)) (x y : G) :
    kernelFamily k x y = conj (k (x * y⁻¹)) := rfl

/-- For `g ≠ 1` there is a continuous `k` with `k 1 ≠ 0` such that `k z` and `k (g * z)` are
never both nonzero. -/
theorem exists_bump [CompactSpace G] [T2Space G] {g : G} (hg : g ≠ 1) :
    ∃ k : C(G, ℂ), k 1 ≠ 0 ∧ ∀ z, k z = 0 ∨ k (g * z) = 0 := by
  have hW : ({g}ᶜ : Set G) ∈ 𝓝 (1 : G) :=
    isOpen_compl_singleton.mem_nhds (Ne.symm hg)
  obtain ⟨U, hU, hUW⟩ := exists_nhds_one_split hW
  set V := U ∩ U⁻¹
  have hV : V ∈ 𝓝 (1 : G) := inter_mem hU (inv_mem_nhds_one G hU)
  have hVg : ∀ z, z ∈ V → g * z ∈ V → False := by
    intro z hz hgz
    have := hUW (g * z) hgz.1 z⁻¹ hz.2
    simp at this
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed
    (isOpen_interior.isClosed_compl) (isClosed_singleton (x := (1 : G)))
    (Set.disjoint_singleton_right.mpr (by simpa using mem_interior_iff_mem_nhds.mpr hV))
  refine ⟨⟨fun z => (f z : ℂ), Complex.continuous_ofReal.comp f.continuous⟩, ?_, ?_⟩
  · simp [hf1 (mem_singleton (1 : G))]
  · intro z
    by_contra! h
    have hz : ∀ w, (f w : ℂ) ≠ 0 → w ∈ V := by
      intro w hw
      by_contra hwV
      exact hw (by simp [hf0 (fun h' => hwV (interior_subset h'))])
    exact hVg z (hz z h.1) (hz (g * z) h.2)

end Topology

variable {G : Type*} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]
  [MeasurableSpace G] [BorelSpace G] (μ : Measure G) [μ.IsMulLeftInvariant]

/-- Translation `f ↦ f (a * ·)` on `L²(μ)`, as a linear isometry. -/
noncomputable def translLI (a : G) : Lp ℂ 2 μ →ₗᵢ[ℂ] Lp ℂ 2 μ :=
  Lp.compMeasurePreservingₗᵢ ℂ (a * ·) (measurePreserving_mul_left μ a)

/-- Translation `f ↦ f (a * ·)` on `L²(μ)`, as a continuous linear map. -/
noncomputable def translOp (a : G) : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ :=
  (translLI μ a).toContinuousLinearMap

theorem translOp_eq (a : G) (f : Lp ℂ 2 μ) : translOp μ a f = translLI μ a f := rfl

theorem coeFn_translOp (a : G) (f : Lp ℂ 2 μ) : translOp μ a f =ᵐ[μ] f ∘ (a * ·) :=
  Lp.coeFn_compMeasurePreserving f _

theorem norm_translOp (a : G) (f : Lp ℂ 2 μ) : ‖translOp μ a f‖ = ‖f‖ :=
  (translLI μ a).norm_map f

theorem inner_translOp (a : G) (f g : Lp ℂ 2 μ) :
    inner ℂ (translOp μ a f) (translOp μ a g) = inner ℂ f g :=
  (translLI μ a).inner_map_map f g

theorem translOp_translOp (a b : G) (f : Lp ℂ 2 μ) :
    translOp μ a (translOp μ b f) = translOp μ (b * a) f := by
  apply Lp.ext
  have h1 := coeFn_translOp μ a (translOp μ b f)
  have h2 := (measurePreserving_mul_left μ a).quasiMeasurePreserving.ae_eq_comp
    (coeFn_translOp μ b f)
  have h3 := coeFn_translOp μ (b * a) f
  filter_upwards [h1, h2, h3] with x hx1 hx2 hx3
  rw [hx1, hx2, hx3]
  simp [mul_assoc]

theorem translOp_one (f : Lp ℂ 2 μ) : translOp μ 1 f = f := by
  apply Lp.ext
  filter_upwards [coeFn_translOp μ 1 f] with x hx
  rw [hx]
  simp

theorem translOp_translOp_inv (a : G) (f : Lp ℂ 2 μ) :
    translOp μ a (translOp μ a⁻¹ f) = f := by
  rw [translOp_translOp, inv_mul_cancel, translOp_one]

theorem translOp_comm (a b : G) :
    (translOp μ a).comp (translOp μ b) = (translOp μ b).comp (translOp μ a) := by
  ext1 f
  simp only [ContinuousLinearMap.comp_apply, translOp_translOp, mul_comm]

theorem adjoint_translOp (a : G) :
    ContinuousLinearMap.adjoint (translOp μ a) = translOp μ a⁻¹ := by
  symm
  rw [ContinuousLinearMap.eq_adjoint_iff]
  intro f g
  rw [← inner_translOp μ a, translOp_translOp_inv]

variable [CompactSpace G] [IsFiniteMeasure μ]

theorem translOp_toLp (a : G) (F : C(G, ℂ)) :
    translOp μ a (ContinuousMap.toLp 2 μ ℂ F) =
      ContinuousMap.toLp 2 μ ℂ (F.comp (leftMul a)) := by
  apply Lp.ext
  have h1 := coeFn_translOp μ a (ContinuousMap.toLp 2 μ ℂ F)
  have h2 := (measurePreserving_mul_left μ a).quasiMeasurePreserving.ae_eq_comp
    (ContinuousMap.coeFn_toLp (p := 2) (𝕜 := ℂ) μ F)
  have h3 := ContinuousMap.coeFn_toLp (p := 2) (𝕜 := ℂ) μ (F.comp (leftMul a))
  filter_upwards [h1, h2, h3] with x hx1 hx2 hx3
  rw [hx1, hx2, hx3]
  rfl


/-- The continuous family of vectors `x ↦ (y ↦ conj (k (x * y⁻¹)))` of `L²(μ)`. -/
noncomputable def kernelVec (k : C(G, ℂ)) : C(G, Lp ℂ 2 μ) :=
  ⟨fun x => ContinuousMap.toLp 2 μ ℂ (kernelFamily k x),
    (ContinuousMap.toLp 2 μ ℂ).continuous.comp (kernelFamily k).continuous⟩

omit [μ.IsMulLeftInvariant] in
theorem kernelVec_apply (k : C(G, ℂ)) (x : G) :
    kernelVec μ k x = ContinuousMap.toLp 2 μ ℂ (kernelFamily k x) := rfl

theorem kernelVec_mul (k : C(G, ℂ)) (a x : G) :
    kernelVec μ k (a * x) = translOp μ a⁻¹ (kernelVec μ k x) := by
  rw [kernelVec_apply, kernelVec_apply, translOp_toLp]
  congr 1
  ext y
  simp only [kernelFamily_apply, ContinuousMap.comp_apply, leftMul_apply]
  congr 2
  rw [mul_inv_rev, inv_inv, mul_comm y⁻¹ a, ← mul_assoc, mul_comm x a]

theorem inner_kernelVec_mul (k : C(G, ℂ)) (a x : G) (f : Lp ℂ 2 μ) :
    inner ℂ (kernelVec μ k (a * x)) f = inner ℂ (kernelVec μ k x) (translOp μ a f) := by
  rw [kernelVec_mul, ← inner_translOp μ a, translOp_translOp_inv]

/-- The convolution operator with kernel `k` on `L²(μ)`:
`f ↦ (x ↦ ∫ k (x * y⁻¹) f y dμ(y))`, factored through continuous functions. -/
noncomputable def convOp (k : C(G, ℂ)) : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ :=
  (ContinuousMap.toLp 2 μ ℂ).comp (evalCLM (kernelVec μ k))

omit [μ.IsMulLeftInvariant] in
theorem convOp_apply (k : C(G, ℂ)) (f : Lp ℂ 2 μ) :
    convOp μ k f = ContinuousMap.toLp 2 μ ℂ (evalCLM (kernelVec μ k) f) := rfl

omit [μ.IsMulLeftInvariant] in
theorem isCompactOperator_convOp (k : C(G, ℂ)) : IsCompactOperator (convOp μ k) :=
  (isCompactOperator_evalCLM (kernelVec μ k)).clm_comp (ContinuousMap.toLp 2 μ ℂ)

theorem evalCLM_translOp (k : C(G, ℂ)) (a : G) (f : Lp ℂ 2 μ) :
    evalCLM (kernelVec μ k) (translOp μ a f) = (evalCLM (kernelVec μ k) f).comp (leftMul a) := by
  ext x
  simp [inner_kernelVec_mul]

theorem convOp_translOp (k : C(G, ℂ)) (a : G) (f : Lp ℂ 2 μ) :
    convOp μ k (translOp μ a f) = translOp μ a (convOp μ k f) := by
  rw [convOp_apply, convOp_apply, evalCLM_translOp, translOp_toLp]

/-- The compact self-adjoint operator `T† T` for the convolution operator `T = convOp μ k`. -/
noncomputable def convSq (k : C(G, ℂ)) : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ :=
  (ContinuousLinearMap.adjoint (convOp μ k)).comp (convOp μ k)

omit [μ.IsMulLeftInvariant] in
theorem isCompactOperator_convSq (k : C(G, ℂ)) : IsCompactOperator (convSq μ k) :=
  (isCompactOperator_convOp μ k).clm_comp _

omit [μ.IsMulLeftInvariant] in
theorem isSymmetric_convSq (k : C(G, ℂ)) : (convSq μ k : Lp ℂ 2 μ →ₗ[ℂ] Lp ℂ 2 μ).IsSymmetric := by
  have h := (IsSelfAdjoint.star_mul_self (convOp μ k)).isSymmetric
  rwa [ContinuousLinearMap.star_eq_adjoint] at h

theorem adjoint_convOp_translOp (k : C(G, ℂ)) (a : G) (f : Lp ℂ 2 μ) :
    ContinuousLinearMap.adjoint (convOp μ k) (translOp μ a f) =
      translOp μ a (ContinuousLinearMap.adjoint (convOp μ k) f) := by
  set T := convOp μ k
  refine ext_inner_right ℂ fun w => ?_
  calc inner ℂ (T.adjoint (translOp μ a f)) w
      = inner ℂ (translOp μ a f) (T w) := T.adjoint_inner_left _ _
    _ = inner ℂ (translOp μ a f) (translOp μ a (translOp μ a⁻¹ (T w))) := by
        rw [translOp_translOp_inv]
    _ = inner ℂ f (T (translOp μ a⁻¹ w)) := by
        rw [inner_translOp, convOp_translOp]
    _ = inner ℂ (T.adjoint f) (translOp μ a⁻¹ w) := (T.adjoint_inner_left _ _).symm
    _ = inner ℂ (translOp μ a (T.adjoint f)) w := by
        rw [← inner_translOp μ a, translOp_translOp_inv]

theorem convSq_translOp (k : C(G, ℂ)) (a : G) (f : Lp ℂ 2 μ) :
    convSq μ k (translOp μ a f) = translOp μ a (convSq μ k f) := by
  simp only [convSq, ContinuousLinearMap.comp_apply, convOp_translOp, adjoint_convOp_translOp]

theorem convSq_comp_translOp (k : C(G, ℂ)) (a : G) :
    (convSq μ k).comp (translOp μ a) = (translOp μ a).comp (convSq μ k) := by
  ext1 f
  exact convSq_translOp μ k a f

variable [μ.IsOpenPosMeasure]

omit [μ.IsMulLeftInvariant] in
theorem kernelVec_one_ne_zero {k : C(G, ℂ)} (hk : k 1 ≠ 0) : kernelVec μ k 1 ≠ 0 := by
  intro h
  rw [kernelVec_apply, ← map_zero (ContinuousMap.toLp 2 μ ℂ),
    ContinuousMap.toLp_inj] at h
  have := congrArg (fun F : C(G, ℂ) => F 1) h
  simp [hk] at this

theorem translOp_convOp_ne {g : G} {k : C(G, ℂ)} (hk : k 1 ≠ 0)
    (hkg : ∀ z, k z = 0 ∨ k (g * z) = 0) :
    translOp μ g (convOp μ k (kernelVec μ k 1)) ≠ convOp μ k (kernelVec μ k 1) := by
  intro h
  rw [convOp_apply, translOp_toLp, ContinuousMap.toLp_inj] at h
  have h1 := congrArg (fun F : C(G, ℂ) => F 1) h
  simp only [ContinuousMap.comp_apply, leftMul_apply, mul_one, evalCLM_apply] at h1
  have hg0 : inner ℂ (kernelVec μ k g) (kernelVec μ k 1) = 0 := by
    rw [kernelVec_apply, kernelVec_apply, ContinuousMap.inner_toLp]
    refine (integral_congr_ae (Eventually.of_forall fun y => ?_)).trans (integral_zero G ℂ)
    simp only [kernelFamily_apply, one_mul, Complex.conj_conj]
    rcases hkg y⁻¹ with h0 | h0
    · simp [h0]
    · simp [h0]
  rw [hg0] at h1
  exact inner_self_ne_zero.mpr (kernelVec_one_ne_zero μ hk) h1.symm

/-- Translation by `g` moves a vector of the range of `convSq μ k`, for a bump `k` as in
`exists_bump`. -/
theorem exists_mem_range_convSq_ne {g : G} {k : C(G, ℂ)} (hk : k 1 ≠ 0)
    (hkg : ∀ z, k z = 0 ∨ k (g * z) = 0) :
    ∃ y ∈ LinearMap.range (convSq μ k : Lp ℂ 2 μ →ₗ[ℂ] Lp ℂ 2 μ), translOp μ g y ≠ y := by
  set f := kernelVec μ k 1
  refine ⟨convSq μ k f, ⟨f, rfl⟩, fun h => translOp_convOp_ne μ hk hkg ?_⟩
  have hker : translOp μ g f - f ∈ (convSq μ k : Lp ℂ 2 μ →ₗ[ℂ] Lp ℂ 2 μ).ker := by
    rw [LinearMap.mem_ker, ContinuousLinearMap.coe_coe, map_sub, convSq_translOp, h, sub_self]
  rw [convSq, ContinuousLinearMap.ker_adjoint_comp_self, LinearMap.mem_ker,
    ContinuousLinearMap.coe_coe, map_sub, convOp_translOp, sub_eq_zero] at hker
  exact hker

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.CompactAbelian.MetrizableDeterminedExtend
section _Consolidated_009

/-!
# Extending characters from a dense subgroup

A continuous character `ψ` of a dense subgroup `D` of an abelian topological group `G` extends
uniquely to a continuous character of `G`. For the group uniformity of `G` (left and right
uniformities agree since `G` is commutative) the character `ψ` is uniformly continuous, being a
homomorphism continuous at `1`; the circle is compact, hence complete; so `ψ` extends
continuously along the dense uniform inclusion `D → G`. The extension is multiplicative because
the set of pairs on which it is multiplicative is closed and contains the dense set `D × D`.

This is a standard fact; the proof is written for this project.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Filter Topology

/-- A continuous character of a dense subgroup of an abelian topological group extends to a
continuous character of the whole group. -/
theorem exists_extend_of_dense {G : Type*} [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] {D : Subgroup G} (hD : Dense (D : Set G))
    (ψ : ContinuousMonoidHom D Circle) :
    ∃ χ : ContinuousMonoidHom G Circle, ∀ d : D, χ d = ψ d := by
  let : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have : IsUniformGroup G := isUniformGroup_of_commGroup
  have hψ : UniformContinuous ψ := uniformContinuous_of_continuousAt_one ψ
    ψ.continuous.continuousAt
  have he : IsUniformInducing (Subtype.val : D → G) := isUniformInducing_val _
  have hdense : DenseRange (Subtype.val : D → G) := hD.denseRange_subtypeVal
  set f := (he.isDenseInducing hdense).extend ψ with hf
  have hfc : Continuous f := (uniformContinuous_uniformly_extend he hdense hψ).continuous
  have hfd : ∀ d : D, f d = ψ d := uniformly_extend_of_ind he hdense hψ
  have hmul : ∀ x y : G, f (x * y) = f x * f y := by
    intro x y
    refine hdense.induction_on₂ (p := fun x y => f (x * y) = f x * f y) ?_ ?_ x y
    · exact isClosed_eq (hfc.comp continuous_mul)
        ((hfc.comp continuous_fst).mul (hfc.comp continuous_snd))
    · intro a b
      change f ((a * b : D) : G) = f a * f b
      rw [hfd, hfd, hfd, map_mul]
  have hone : f 1 = 1 := by
    have := hfd 1
    rwa [map_one] at this
  exact ⟨{ toFun := f, map_one' := hone, map_mul' := hmul, continuous_toFun := hfc }, hfd⟩

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.CompactAbelian.MetrizableDeterminedDual
section _Consolidated_010

/-!
# The character group of a dense subgroup of a compact metrizable abelian group is discrete

Let `G` be a compact first-countable abelian group and `D` a dense subgroup. We construct a
compact subset `L` of `D` such that the trivial character is the only continuous character of
`D` mapping `L` into the open right half-plane `H`; by the criterion of `DualDiscrete`, the
character group of `D` is then discrete in the compact-open topology.

Construction. Take a neighbourhood sequence `U n` of `1` with `U 0 = G` that is eventually
inside every neighbourhood of `1`. Put `m n = 2 ^ (n + 2)` and let `W n` be the set of `x` with
`x ^ j ∈ U n` for `j ≤ m n`. Choose neighbourhoods `Y n` with `Y n / Y n ⊆ W (n + 1)` and put
`V n = ⋂_{k < n} (Y k ∩ U (k + 1))`, so that `V 0 = G`, `V n * V (n + 1)⁻¹ ⊆ W n` and `V n` is
eventually inside every neighbourhood of `1`. By compactness and density there are finite sets
`F n ⊆ D` containing `1` with `G = ⋃_{f ∈ F n} f V n`. The set `L` consists of `1` and the
powers `e ^ j`, `1 ≤ j ≤ m n`, of the elements `e = f⁻¹ f'` (`f ∈ F n`, `f' ∈ F (n + 1)`)
that lie in `W n`. The `n`-th level of `L` is finite and contained in `U n`, so `L` is compact.

If a continuous character `ψ` of `D` maps `L` into `H`, extend it to a continuous character
`χ` of `G`. Every `e` as above has `‖χ e - 1‖ ≤ π / 2 ^ (n + 3)`. Given `g ∈ G`, choose
`f n ∈ F n` with `g ∈ f n * V n`, starting from `f 0 = 1`; then `(f n)⁻¹ f (n + 1)` is such an
`e`, so `‖χ (f n) - 1‖ ≤ π / 4`, and choosing `n` with `‖χ - 1‖ < 1 - π / 4` on `V n` gives
`‖χ g - 1‖ < 1`, so `χ g ∈ H`. Thus `χ` maps `G` into `H` and is trivial, hence so is `ψ`.

This is a direct argument for the compact case written for this project; it is not taken from
the literature and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Filter Topology Real

/-- On the circle, `‖z w - 1‖ ≤ ‖z - 1‖ + ‖w - 1‖`. -/
theorem norm_mul_sub_one_le (z w : Circle) :
    ‖((z * w : Circle) : ℂ) - 1‖ ≤ ‖(z : ℂ) - 1‖ + ‖(w : ℂ) - 1‖ := by
  have : ((z * w : Circle) : ℂ) - 1 = (z : ℂ) * ((w : ℂ) - 1) + ((z : ℂ) - 1) := by
    push_cast; ring
  rw [this]
  refine (norm_add_le _ _).trans ?_
  rw [norm_mul, Circle.norm_coe, one_mul, add_comm]

/-- A point of the circle at distance less than `1` from `1` lies in the open right
half-plane. -/
theorem mem_halfPlane_of_norm_sub_one_lt (z : Circle) (h : ‖(z : ℂ) - 1‖ < 1) :
    z ∈ halfPlane := by
  simp only [halfPlane, mem_ofPred_eq]
  by_contra hle
  push Not at hle
  have h1 : |((z : ℂ) - 1).re| ≤ ‖(z : ℂ) - 1‖ := Complex.abs_re_le_norm _
  rw [Complex.sub_re, Complex.one_re, abs_of_nonpos (by linarith)] at h1
  linarith

/-- If `u` is indexed by a sigma type with finite fibres and its `n`-th fibre is eventually
inside every neighbourhood of `x`, then `insert x (range u)` is compact. -/
theorem isCompact_insert_range_sigma {X : Type*} [TopologicalSpace X] {κ : ℕ → Type*}
    [∀ n, Finite (κ n)] (x : X) (u : (Σ n, κ n) → X)
    (hu : ∀ N ∈ 𝓝 x, ∀ᶠ n in atTop, ∀ k, u ⟨n, k⟩ ∈ N) :
    IsCompact (insert x (range u)) := by
  apply Filter.Tendsto.isCompact_insert_range_of_cofinite
  intro N hN
  obtain ⟨n₀, hn₀⟩ := eventually_atTop.1 (hu N hN)
  rw [mem_map, mem_cofinite]
  refine ((finite_Iio n₀).sigma fun _ _ => toFinite (univ : Set (κ _))).subset ?_
  rintro ⟨n, k⟩ hnk
  simp only [mem_compl_iff, mem_preimage] at hnk
  simp only [mem_sigma_iff, mem_Iio, mem_univ, and_true]
  by_contra h
  push Not at h
  exact hnk (hn₀ n h k)

/-- In a first-countable space, a sequence of neighbourhoods of `x` starting with the whole
space and eventually inside every neighbourhood of `x`. -/
theorem exists_nhds_seq_univ {X : Type*} [TopologicalSpace X] [FirstCountableTopology X]
    (x : X) : ∃ U : ℕ → Set X, U 0 = univ ∧ (∀ n, U n ∈ 𝓝 x) ∧
      ∀ N ∈ 𝓝 x, ∀ᶠ n in atTop, U n ⊆ N := by
  obtain ⟨B, hB⟩ := (𝓝 x).exists_antitone_basis
  refine ⟨fun n => Nat.casesOn n univ B, rfl, ?_, ?_⟩
  · rintro (_ | n)
    · exact univ_mem
    · exact hB.mem n
  · intro N hN
    obtain ⟨i, -, hi⟩ := hB.toHasBasis.mem_iff.1 hN
    rw [eventually_atTop]
    refine ⟨i + 1, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    exact (hB.antitone (by omega : i ≤ k)).trans hi

/-- Telescoping estimate. Suppose every `g` lies in `f * V n` for some `f ∈ F n`, with
`V 0` everything and `1 ∈ F 0`, that `V n * (V (n + 1))⁻¹ ⊆ W n`, and that every quotient
`f⁻¹ f'` (`f ∈ F n`, `f' ∈ F (n + 1)`) lying in `W n` is moved by `χ` by at most
`π / 2 ^ (n + 3)`. Then every `g` lies in some `f * V n` with `‖χ f - 1‖ ≤ π/4 - π/2^(n+2)`. -/
theorem exists_mem_chain_bound {G FF : Type*} [Group G] [FunLike FF G Circle]
    [MonoidHomClass FF G Circle] (χ : FF) (V W F : ℕ → Set G) (hV0 : V 0 = univ)
    (hF0 : (1 : G) ∈ F 0) (hF : ∀ n g, ∃ f ∈ F n, f⁻¹ * g ∈ V n)
    (hVW : ∀ n a b, a ∈ V n → b ∈ V (n + 1) → a * b⁻¹ ∈ W n)
    (hE : ∀ n, ∀ f ∈ F n, ∀ f' ∈ F (n + 1), f⁻¹ * f' ∈ W n →
      ‖(χ (f⁻¹ * f') : ℂ) - 1‖ ≤ π / 2 ^ (n + 3))
    (g : G) (n : ℕ) :
    ∃ f ∈ F n, f⁻¹ * g ∈ V n ∧ ‖(χ f : ℂ) - 1‖ ≤ π / 4 - π / 2 ^ (n + 2) := by
  induction n with
  | zero => exact ⟨1, hF0, by simp [hV0], by norm_num⟩
  | succ n ih =>
    obtain ⟨f, hf, hfg, hfb⟩ := ih
    obtain ⟨f', hf', hf'g⟩ := hF (n + 1) g
    have hw : f⁻¹ * f' ∈ W n := by
      have := hVW n _ _ hfg hf'g
      simpa [mul_assoc] using this
    refine ⟨f', hf', hf'g, ?_⟩
    have h1 := hE n f hf f' hf' hw
    have hff : f' = f * (f⁻¹ * f') := by group
    have h2 : ‖(χ f' : ℂ) - 1‖ ≤ ‖(χ f : ℂ) - 1‖ + ‖(χ (f⁻¹ * f') : ℂ) - 1‖ := by
      conv_lhs => rw [hff, map_mul]
      exact norm_mul_sub_one_le _ _
    have h3 : π / 2 ^ (n + 2) = 2 * (π / 2 ^ (n + 3)) := by
      rw [pow_succ _ (n + 2)]; field_simp
    have h4 : π / 2 ^ (n + 1 + 2) = π / 2 ^ (n + 3) := by ring_nf
    rw [h4]
    linarith

variable {G : Type*} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- In a compact group, for a dense subgroup `D` and a neighbourhood `N` of `1`, finitely many
translates `f N` with `f ∈ D` (one of them `1 N`) cover the group. -/
theorem exists_finset_cover [CompactSpace G] {D : Subgroup G} (hD : Dense (D : Set G))
    {N : Set G} (hN : N ∈ 𝓝 (1 : G)) :
    ∃ F : Finset D, (1 : D) ∈ F ∧ ∀ g : G, ∃ f ∈ F, (f : G)⁻¹ * g ∈ N := by
  classical
  have hO : IsOpen (interior N) := isOpen_interior
  have h1O : (1 : G) ∈ interior N := mem_interior_iff_mem_nhds.2 hN
  have hopen : ∀ d : D, IsOpen {g : G | (d : G)⁻¹ * g ∈ interior N} :=
    fun d => hO.preimage (continuous_const.mul continuous_id)
  have hcover : (univ : Set G) ⊆ ⋃ d : D, {g : G | (d : G)⁻¹ * g ∈ interior N} := by
    intro g _
    have hW : IsOpen {x : G | x⁻¹ * g ∈ interior N} :=
      hO.preimage (continuous_id.inv.mul continuous_const)
    obtain ⟨x, hxD, hxW⟩ := hD.exists_mem_open hW ⟨g, by simpa using h1O⟩
    exact mem_iUnion.2 ⟨⟨x, hxD⟩, hxW⟩
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover _ hopen hcover
  refine ⟨insert 1 t, Finset.mem_insert_self _ _, fun g => ?_⟩
  obtain ⟨d, hd, hdg⟩ := mem_iUnion₂.1 (ht (mem_univ g))
  exact ⟨d, Finset.mem_insert_of_mem hd, interior_subset hdg⟩

/-- The continuous characters of a dense subgroup of a compact first-countable abelian group
form a discrete group in the compact-open topology. -/
theorem discreteTopology_continuousMonoidHom_of_dense [CompactSpace G]
    [FirstCountableTopology G] {D : Subgroup G} (hD : Dense (D : Set G)) :
    DiscreteTopology (ContinuousMonoidHom D Circle) := by
  classical
  obtain ⟨U, hU0, hUn, hUt⟩ := exists_nhds_seq_univ (1 : G)
  set m : ℕ → ℕ := fun n => 2 ^ (n + 2) with hm
  set W : ℕ → Set G := fun n => {x | ∀ j : ℕ, j ≤ m n → x ^ j ∈ U n} with hW
  have hWn : ∀ n, W n ∈ 𝓝 (1 : G) := by
    intro n
    have hj : ∀ j : ℕ, ∀ᶠ x in 𝓝 (1 : G), x ^ j ∈ U n := fun j =>
      ((continuous_pow j).tendsto' 1 1 (one_pow j)).eventually_mem (hUn n)
    have h' : ∀ᶠ x in 𝓝 (1 : G), ∀ j ∈ Finset.range (m n + 1), x ^ j ∈ U n :=
      (eventually_all_finset _).2 fun j _ => hj j
    filter_upwards [h'] with x hx j hjm
    exact hx j (Finset.mem_range.2 (Nat.lt_succ_of_le hjm))
  have hW0 : W 0 = univ := by
    ext x
    simp [hW, hU0]
  choose Y hYn hY using fun n => exists_nhds_split_inv (hWn (n + 1))
  set V : ℕ → Set G := fun n => ⋂ k ∈ Finset.range n, (Y k ∩ U (k + 1)) with hV
  have hV0 : V 0 = univ := by simp [hV]
  have hVn : ∀ n, V n ∈ 𝓝 (1 : G) := fun n =>
    (biInter_finset_mem (Finset.range n)).2 fun k _ => inter_mem (hYn k) (hUn (k + 1))
  have hVsub : ∀ n k, k < n → V n ⊆ Y k ∩ U (k + 1) := fun n k hk =>
    biInter_subset_of_mem (Finset.mem_coe.2 (Finset.mem_range.2 hk))
  have hVW : ∀ n a b, a ∈ V n → b ∈ V (n + 1) → a * b⁻¹ ∈ W n := by
    rintro (_ | n) a b ha hb
    · rw [hW0]
      exact mem_univ _
    · have := hY n a (hVsub _ n (by omega) ha).1 b (hVsub _ n (by omega) hb).1
      rwa [div_eq_mul_inv] at this
  have hVt : ∀ N ∈ 𝓝 (1 : G), ∀ᶠ n in atTop, V n ⊆ N := by
    intro N hN
    obtain ⟨n₀, hn₀⟩ := eventually_atTop.1 (hUt N hN)
    rw [eventually_atTop]
    exact ⟨n₀ + 1, fun n hn =>
      (hVsub n n₀ (by omega)).trans (inter_subset_right.trans (hn₀ _ (by omega)))⟩
  choose F hF1 hF using fun n => exists_finset_cover hD (hVn n)
  let κ : ℕ → Type _ := fun n => (F n) × (F (n + 1)) × Fin (m n)
  let e : (Σ n, κ n) → D := fun i => ((i.2.1 : D))⁻¹ * (i.2.2.1 : D)
  let u : (Σ n, κ n) → D := fun i =>
    if ((e i : D) : G) ∈ W i.1 then e i ^ ((i.2.2.2 : ℕ) + 1) else 1
  have hu : ∀ i, ((u i : D) : G) ∈ U i.1 := by
    intro i
    by_cases h : ((e i : D) : G) ∈ W i.1
    · simp only [u, h, ↓reduceIte, SubgroupClass.coe_pow]
      exact h _ i.2.2.2.isLt
    · simp only [u, h, ↓reduceIte, OneMemClass.coe_one]
      exact mem_of_mem_nhds (hUn _)
  have hK : IsCompact (insert (1 : D) (range u)) := by
    apply isCompact_insert_range_sigma
    intro N hN
    obtain ⟨N', hN', hN'N⟩ := (mem_nhds_subtype _ _ _).1 hN
    filter_upwards [hUt N' hN'] with n hn k
    exact hN'N (hn (hu ⟨n, k⟩))
  apply discreteTopology_continuousMonoidHom_of_isCompact hK
  intro φ hφ
  obtain ⟨χ, hχ⟩ := exists_extend_of_dense hD φ
  let Fs : ℕ → Set G := fun n => Subtype.val '' (F n : Set D)
  have hE : ∀ n, ∀ f ∈ Fs n, ∀ f' ∈ Fs (n + 1), f⁻¹ * f' ∈ W n →
      ‖(χ (f⁻¹ * f') : ℂ) - 1‖ ≤ π / 2 ^ (n + 3) := by
    rintro n _ ⟨d, hd, rfl⟩ _ ⟨d', hd', rfl⟩ hw
    have hpow : ∀ j : ℕ, 1 ≤ j → j ≤ m n → χ ((d : G)⁻¹ * d') ^ j ∈ halfPlane := by
      intro j hj1 hjm
      let i : Σ n, κ n := ⟨n, ⟨d, hd⟩, ⟨d', hd'⟩, ⟨j - 1, by omega⟩⟩
      have hui : u i = ((d : D)⁻¹ * d') ^ j := by
        have hj' : j - 1 + 1 = j := by omega
        have hw' : ((e i : D) : G) ∈ W n := by simpa [e, i] using hw
        simp only [u, hw', ↓reduceIte, e, i, hj']
      have := hφ (mem_insert_of_mem _ (mem_range_self i))
      rw [hui, ← hχ] at this
      simpa using this
    have := norm_sub_one_le_of_pow_mem_halfPlane _ (Nat.one_le_two_pow : 1 ≤ m n) hpow
    have hmn : ((m n : ℕ) : ℝ) = 2 ^ (n + 2) := by simp [hm]
    rw [hmn] at this
    calc _ ≤ π / (2 * 2 ^ (n + 2)) := this
      _ = π / 2 ^ (n + 3) := by ring_nf
  have hset : {x : G | ‖(χ x : ℂ) - 1‖ < 1 - π / 4} ∈ 𝓝 (1 : G) := by
    apply IsOpen.mem_nhds
    · exact isOpen_lt (continuous_norm.comp
        ((continuous_subtypeVal.comp χ.continuous).sub continuous_const)) continuous_const
    · simp only [mem_ofPred_eq, map_one, Circle.coe_one, sub_self, norm_zero]
      linarith [pi_lt_four]
  obtain ⟨n, hn⟩ := (hVt _ hset).exists
  have hall : ∀ g : G, χ g ∈ halfPlane := by
    intro g
    obtain ⟨f, _, hfg, hfb⟩ := exists_mem_chain_bound χ V W Fs hV0
      ⟨1, hF1 0, rfl⟩ (fun n g => by
        obtain ⟨f, hf, hfg⟩ := hF n g
        exact ⟨f, ⟨f, hf, rfl⟩, hfg⟩) hVW hE g n
    have hgf : g = f * (f⁻¹ * g) := by group
    have h1 := hn hfg
    simp only [mem_ofPred_eq] at h1
    have h2 : ‖(χ g : ℂ) - 1‖ ≤ ‖(χ f : ℂ) - 1‖ + ‖(χ (f⁻¹ * g) : ℂ) - 1‖ := by
      conv_lhs => rw [hgf, map_mul]
      exact norm_mul_sub_one_le _ _
    have h3 : 0 < π / 2 ^ (n + 2) := by positivity
    exact mem_halfPlane_of_norm_sub_one_lt _ (by linarith)
  ext d
  rw [← hχ d, eq_one_of_forall_mem_halfPlane χ hall]
  rfl

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.CompactAbelian.MetrizableDetermined
section _Consolidated_011

/-!
# Compact metrizable abelian groups are determined

A Hausdorff abelian topological group `G` is *determined* (in the sense of
`IsDeterminedAbelianGroup`) if for every dense subgroup `D` the restriction map from the
character group of `G` to that of `D`, both with the compact-open topology, is bijective,
continuous and open. We prove that every compact Hausdorff first-countable (in particular every
compact metrizable, or second-countable) abelian group is determined:

* the restriction is injective because two continuous maps into the circle that agree on a dense
  set are equal;
* it is surjective because a continuous character of `D` extends to `G`
  (`exists_extend_of_dense`);
* it is continuous and open because both character groups are discrete
  (`discreteTopology_charDual_of_compactSpace` and
  `discreteTopology_continuousMonoidHom_of_dense`).

That metrizable abelian groups are determined is due to M. J. Chasco (Arch. Math. 70 (1998)) and,
independently, L. Außenhofer (Dissertationes Math. 384 (1999)); neither paper was read for this
file. The proof here is a direct argument for the compact case written for this project, not
taken from those papers, and it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Function TopologyByExample.OpenProblems

/-- Every compact Hausdorff first-countable abelian topological group is determined. -/
theorem isDeterminedAbelianGroup_of_firstCountable {G : Type} [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] [CompactSpace G] [FirstCountableTopology G] :
    TopologyByExample.IsDeterminedAbelianGroup G := by
  refine ⟨inferInstance, inferInstance, fun D hD => ?_⟩
  have := discreteTopology_charDual_of_compactSpace G
  have : DiscreteTopology (ContinuousMonoidHom D Circle) :=
    discreteTopology_continuousMonoidHom_of_dense hD
  have : DiscreteTopology (TopologyByExample.CharDual D) := discreteTopology_charDual_of_discrete
  intro res
  refine ⟨⟨?_, ?_⟩, continuous_of_discreteTopology, fun s _ => isOpen_discrete _⟩
  · intro χ₁ χ₂ h
    have hval : ∀ d : D, χ₁.val d = χ₂.val d := fun d =>
      congrArg (fun ψ : TopologyByExample.CharDual D => ψ.val d) h
    have hfun : (χ₁.val : G → Circle) = χ₂.val :=
      Continuous.ext_on hD χ₁.val.continuous χ₂.val.continuous fun x hx => hval ⟨x, hx⟩
    exact Subtype.ext (ContinuousMap.ext (congrFun hfun))
  · intro ψ
    obtain ⟨χ, hχ⟩ := exists_extend_of_dense hD (charDualToHom ψ)
    refine ⟨⟨χ.toContinuousMap, map_mul χ⟩, Subtype.ext (ContinuousMap.ext fun d => ?_)⟩
    exact hχ d

/-- Every compact Hausdorff second-countable (equivalently, metrizable) abelian topological group
is determined. -/
theorem isDeterminedAbelianGroup_of_secondCountable {G : Type} [CommGroup G]
    [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [CompactSpace G]
    [SecondCountableTopology G] :
    TopologyByExample.IsDeterminedAbelianGroup G :=
  isDeterminedAbelianGroup_of_firstCountable

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.CompactAbelian.NotDeterminedBasic
section _Consolidated_012

/-!
# Counting characters of compact abelian groups

This file contains the two counting statements used to show that a determined compact abelian
group is metrizable.

* `secondCountableTopology_of_separating`: a compact space on which countably many continuous
  maps into second countable Hausdorff spaces separate points is second countable, because the
  combined map into the product is a continuous injection of a compact space into a Hausdorff
  space, hence an embedding. Two consequences: a countable compact Hausdorff space is second
  countable (`secondCountableTopology_of_countable`, separating points by Urysohn functions), and,
  when continuous characters separate points, a compact abelian group with countably many
  continuous characters is second countable
  (`not_countable_continuousMonoidHom_of_not_secondCountable`).
* `countable_continuousMonoidHom_of_isCompact`: if a topological abelian group `K` contains a
  countable compact set `X` and a neighbourhood `U` of `1` in the circle such that the trivial
  character is the only continuous character mapping `X` into `U`, then `K` has only countably
  many continuous characters. Restriction to `X` sends the continuous characters injectively
  into the space `C(X, Circle)` of continuous maps with the compact-open topology, which is
  second countable because `X` is; and the image is discrete, because two characters whose
  restrictions are uniformly close on `X` have a quotient mapping `X` into `U`. A discrete
  subspace of a second countable space is countable.

The second statement is the countable case of Theorem 2.2 of D. Dikranjan and D. Shakhmatov,
*Quasi-convex density and determining subgroups of compact abelian groups*, J. Math. Anal. Appl.
363 (2010), arXiv:0807.3846 (which bounds the weight of the group by the weight of such a compact
set). Their proof also restricts characters to the compact set and bounds the weight of
`C(X, Circle)`, then counts with a clopen subgroup of the image; the argument here is a
simplification of it for countable `X`, using that a discrete subspace of a second countable
space is countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Topology Filter TopologicalSpace

/-- A compact space on which a countable family of continuous maps into second countable
Hausdorff spaces separates points is second countable. -/
theorem secondCountableTopology_of_separating {X : Type*} [TopologicalSpace X] [CompactSpace X]
    {ι : Type*} [Countable ι] {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
    [∀ i, SecondCountableTopology (Y i)] [∀ i, T2Space (Y i)]
    (f : ∀ i, X → Y i) (hf : ∀ i, Continuous (f i))
    (hsep : ∀ x y, x ≠ y → ∃ i, f i x ≠ f i y) : SecondCountableTopology X := by
  let F : X → ∀ i, Y i := fun x i => f i x
  have hF : Continuous F := continuous_pi hf
  have hinj : Function.Injective F := by
    intro x y hxy
    by_contra hne
    obtain ⟨i, hi⟩ := hsep x y hne
    exact hi (congrFun hxy i)
  exact (hF.isClosedEmbedding hinj).isInducing.secondCountableTopology

/-- A countable compact Hausdorff space is second countable. -/
theorem secondCountableTopology_of_countable (X : Type*) [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [Countable X] : SecondCountableTopology X := by
  have key : ∀ p : {p : X × X // p.1 ≠ p.2}, ∃ g : C(X, ℝ), g p.val.1 ≠ g p.val.2 := by
    rintro ⟨⟨x, y⟩, hxy⟩
    obtain ⟨g, hg0, hg1, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
      isClosed_singleton (Set.disjoint_singleton.2 hxy)
    refine ⟨g, ?_⟩
    rw [hg0 (mem_singleton x), hg1 (mem_singleton y)]
    simp
  choose g hg using key
  exact secondCountableTopology_of_separating (Y := fun _ => ℝ) (fun p => g p)
    (fun p => (g p).continuous) fun x y hxy => ⟨⟨(x, y), hxy⟩, hg _⟩

/-- If continuous characters separate the points of compact Hausdorff abelian groups, a compact
Hausdorff abelian group that is not second countable has uncountably many continuous
characters. -/
theorem not_countable_continuousMonoidHom_of_not_secondCountable
    (hsep : CompactAbelianCharsSeparate) {G : Type} [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] [T2Space G] (hG : ¬ SecondCountableTopology G) :
    ¬ Countable (ContinuousMonoidHom G Circle) := by
  intro hc
  apply hG
  refine secondCountableTopology_of_separating
    (Y := fun _ : ContinuousMonoidHom G Circle => Circle) (fun χ g => χ g)
    (fun χ => χ.continuous) ?_
  intro x y hxy
  obtain ⟨χ, hχ⟩ := hsep G inferInstance inferInstance inferInstance (x * y⁻¹)
    (by rwa [Ne, mul_inv_eq_one])
  refine ⟨χ, fun h => hχ ?_⟩
  rw [map_mul, map_inv, h, mul_inv_cancel]

/-- In the circle, the distance from `a * b⁻¹` to `1` is the distance from `a` to `b`. -/
theorem circle_dist_mul_inv_one (a b : Circle) : dist (a * b⁻¹) 1 = dist a b := by
  have hb : (b : ℂ) ≠ 0 := Circle.coe_ne_zero b
  change dist ((a * b⁻¹ : Circle) : ℂ) ((1 : Circle) : ℂ) = dist (a : ℂ) b
  rw [dist_eq_norm, dist_eq_norm, Circle.coe_mul, Circle.coe_inv, Circle.coe_one]
  have : (a : ℂ) * (b : ℂ)⁻¹ - 1 = ((a : ℂ) - b) * (b : ℂ)⁻¹ := by field_simp
  rw [this, norm_mul, norm_inv, Circle.norm_coe, inv_one, mul_one]

/-- If the trivial character is the only continuous character mapping `X` into the ball of
radius `ε` about `1`, two continuous characters that are `ε`-close at every point of `X` are
equal. -/
theorem eq_of_forall_dist_lt {K : Type*} [CommGroup K] [TopologicalSpace K] {X : Set K} {ε : ℝ}
    (h : ∀ χ : ContinuousMonoidHom K Circle, MapsTo χ X (Metric.ball 1 ε) → χ = 1)
    {χ ψ : ContinuousMonoidHom K Circle} (hχψ : ∀ x ∈ X, dist (χ x) (ψ x) < ε) : χ = ψ := by
  have h1 := h (χ / ψ) fun x hx => by
    change dist (χ x / ψ x) 1 < ε
    rw [div_eq_mul_inv, circle_dist_mul_inv_one]
    exact hχψ x hx
  exact div_eq_one.1 h1

/-- If a topological abelian group contains a countable compact set `X` and a neighbourhood `U`
of `1` in the circle such that only the trivial continuous character maps `X` into `U`, then it
has only countably many continuous characters. -/
theorem countable_continuousMonoidHom_of_isCompact {K : Type*} [CommGroup K]
    [TopologicalSpace K] [T2Space K] {X : Set K} (hXc : IsCompact X) (hX : X.Countable)
    {U : Set Circle} (hU : IsOpen U) (h1 : (1 : Circle) ∈ U)
    (h : ∀ χ : ContinuousMonoidHom K Circle, MapsTo χ X U → χ = 1) :
    Countable (ContinuousMonoidHom K Circle) := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU 1 h1
  have h' : ∀ χ : ContinuousMonoidHom K Circle, MapsTo χ X (Metric.ball 1 ε) → χ = 1 :=
    fun χ hχ => h χ (hχ.mono_right hball)
  have : CompactSpace X := isCompact_iff_compactSpace.1 hXc
  have : Countable X := hX.to_subtype
  have : SecondCountableTopology X := secondCountableTopology_of_countable X
  let r : ContinuousMonoidHom K Circle → C(X, Circle) := fun χ =>
    χ.toContinuousMap.restrict X
  have hr : ∀ χ ψ, (∀ x : X, dist (r χ x) (r ψ x) < ε) → χ = ψ := fun χ ψ hχψ =>
    eq_of_forall_dist_lt h' fun x hx => hχψ ⟨x, hx⟩
  have hdisc : DiscreteTopology (range r) := by
    rw [discreteTopology_iff_singleton_mem_nhds]
    rintro ⟨_, χ, rfl⟩
    rw [mem_nhds_subtype]
    have hb := (ContinuousMap.hasBasis_compactConvergenceUniformity_of_compact
      (α := X) (β := Circle)).comap (Prod.mk (r χ))
    rw [← nhds_eq_comap_uniformity] at hb
    refine ⟨_, hb.mem_of_mem (Metric.dist_mem_uniformity hε), ?_⟩
    rintro ⟨_, ψ, rfl⟩ hψ
    simp only [mem_preimage, mem_ofPred_eq] at hψ
    simp only [mem_singleton_iff]
    rw [hr χ ψ hψ]
  have : Countable (range r) := separableSpace_iff_countable.1 inferInstance
  refine Function.Injective.countable (f := fun χ => (⟨r χ, χ, rfl⟩ : range r)) ?_
  intro χ ψ hχψ
  refine hr χ ψ fun x => ?_
  have : r χ = r ψ := congrArg Subtype.val hχψ
  rw [this, dist_self]
  exact hε

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.CompactAbelian.PeterWeyl
section _Consolidated_013

/-!
# Characters separate the points of a compact Hausdorff abelian group

This is the abelian case of the Peter–Weyl theorem (Peter and Weyl, 1927): on a compact
Hausdorff abelian topological group `G`, every `g ≠ 1` is moved by a continuous homomorphism
`G → Circle` (`charsSeparate_of_compact`). We follow the standard textbook argument through
compact convolution operators (found, for example, in the books of Hewitt and Ross and of
Folland on abstract harmonic analysis, which were not consulted for this file), in our own
arrangement:

* Fix a Haar measure `μ` on `G` (finite, left invariant, positive on nonempty open sets) and a
  continuous bump `k` with `k 1 ≠ 0` such that `k z` and `k (g * z)` are never both nonzero.
* On `L²(μ)` the operator `S = T† T`, for the convolution operator `T` with kernel `k`, is
  compact and self-adjoint and commutes with every translation `L a`; and `L g` moves a vector
  of the range of `S` (file `L2ConvolutionCompact`).
* By the spectral theorem (file `CommonEigen`) there is a common eigenvector `v` of `S`, with
  eigenvalue `m ≠ 0`, and of every `L a`, with eigenvalue `c a`, such that `c g ≠ 1`.
* The continuous function `ψ x = ⟪φ x, v⟫` representing `T v` is not identically zero and
  satisfies `ψ (a * x) = c a * ψ x`. Hence `c a = ψ (a * x₀) / ψ x₀` for a point `x₀` with
  `ψ x₀ ≠ 0`, so `c` is continuous and multiplicative, and `‖c a‖ = 1` because `L a` is an
  isometry. Thus `c` is a continuous character with `c g ≠ 1`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open MeasureTheory

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

/-- A nonzero continuous function `ψ` with `ψ (a * x) = c a * ψ x` and `‖c a‖ = 1` makes `c` a
continuous character. -/
theorem exists_char_of_eigenfunction {G : Type*} [CommGroup G] [TopologicalSpace G]
    [ContinuousMul G]
    (ψ : C(G, ℂ)) {x₀ : G} (hx₀ : ψ x₀ ≠ 0) (c : G → ℂ) (hc : ∀ a x, ψ (a * x) = c a * ψ x)
    (hnorm : ∀ a, ‖c a‖ = 1) : ∃ χ : ContinuousMonoidHom G Circle, ∀ a, (χ a : ℂ) = c a := by
  have hceq : c = fun a => ψ (a * x₀) / ψ x₀ :=
    funext fun a => by rw [hc, mul_div_cancel_right₀ _ hx₀]
  have hcont : Continuous c := by
    rw [hceq]
    exact (ψ.continuous.comp (continuous_id.mul continuous_const)).div_const _
  have hmul : ∀ a b, c (a * b) = c a * c b := by
    intro a b
    have h := hc (a * b) x₀
    rw [mul_assoc, hc, hc, ← mul_assoc] at h
    exact (mul_right_cancel₀ hx₀ h).symm
  have hone : c 1 = 1 := mul_right_cancel₀ hx₀ (by rw [← hc, one_mul, one_mul])
  refine ⟨{ toFun := fun a => ⟨c a, mem_sphere_zero_iff_norm.2 (hnorm a)⟩
            map_one' := Circle.ext hone
            map_mul' := fun a b => Circle.ext (hmul a b)
            continuous_toFun := hcont.subtype_mk _ }, fun a => rfl⟩

/-- **Peter–Weyl theorem, abelian case.** The continuous characters of a compact Hausdorff
abelian topological group separate its points. -/
theorem charsSeparate_of_compact (G : Type*) [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] [T2Space G] : CharsSeparate G := by
  intro g hg
  borelize G
  let μ : Measure G := Measure.haar
  obtain ⟨k, hk1, hkg⟩ := exists_bump hg
  obtain ⟨y, hy, hne⟩ := exists_mem_range_convSq_ne μ hk1 hkg
  obtain ⟨m, v, c, hm, hv, hSv, hLv, hcg⟩ :=
    exists_common_eigenvector (convSq μ k) (isCompactOperator_convSq μ k)
      (isSymmetric_convSq μ k) (translOp μ) (norm_translOp μ) (translOp_comm μ)
      (convSq_comp_translOp μ k) hy hne
  set ψ := evalCLM (kernelVec μ k) v with hψdef
  have hTv : convOp μ k v ≠ 0 := by
    intro h
    apply hv
    have : m • v = 0 := by
      rw [← hSv, convSq, ContinuousLinearMap.comp_apply, h, map_zero]
    exact (smul_eq_zero.mp this).resolve_left hm
  have hψ : ψ ≠ 0 := by
    intro h
    apply hTv
    rw [convOp_apply, ← hψdef, h, map_zero]
  obtain ⟨x₀, hx₀⟩ : ∃ x₀, ψ x₀ ≠ 0 := by
    by_contra! h
    exact hψ (ContinuousMap.ext h)
  have hc : ∀ a x, ψ (a * x) = c a * ψ x := by
    intro a x
    simp only [ψ, evalCLM_apply]
    rw [inner_kernelVec_mul, hLv, inner_smul_right]
  have hnorm : ∀ a, ‖c a‖ = 1 := by
    intro a
    have h := norm_translOp μ a v
    rw [hLv, norm_smul] at h
    exact mul_right_cancel₀ (norm_ne_zero_iff.mpr hv) (h.trans (one_mul _).symm)
  obtain ⟨χ, hχ⟩ := exists_char_of_eigenfunction ψ hx₀ c hc hnorm
  exact ⟨χ, fun h => hcg (by rw [← hχ, h, Circle.coe_one])⟩

/-- Continuous characters separate the points of every compact Hausdorff abelian group. -/
theorem compactAbelianCharsSeparate : CompactAbelianCharsSeparate :=
  fun K _ _ hK hc ht => @charsSeparate_of_compact K _ _ hK hc ht

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.CompactAbelian.ProductChars
section _Consolidated_014

/-!
# Continuous characters of the circle and of products

* `exists_zpow_of_circle_char`: every continuous homomorphism `Circle → Circle` is `z ↦ z ^ n`
  for an integer `n`. The composite with `Circle.exp` is lifted along the covering map
  `Circle.exp : ℝ → Circle`; the lift is additive by uniqueness of lifts, hence linear, and the
  slope is an integer because `Circle.exp (2 * π) = 1`.
* `circleRoots p`: the subgroup of `p`-th roots of unity in the circle; every homomorphism from
  it to the circle is again a power map (`exists_zpow_of_circleRoots_hom`).
* `exists_finset_char_pi`: a continuous character of a product `A → H` depends on finitely many
  coordinates: it is the product of its restrictions to finitely many coordinate copies of `H`.
  Indeed, continuity at `1` gives a finite set `F` of coordinates such that the subgroup of
  points equal to `1` on `F` maps into the open arc of half-width `π / 2` around `1`, hence to
  `1` (`Circle.eq_one_of_forall_pow_mem_centeredArc_pi_div_two`).
* `exists_finset_zpow_char_pi`: if every continuous character of `H` is a power of a fixed one
  `ι`, then every continuous character of `A → H` has the form `x ↦ ∏ a ∈ F, ι (x a) ^ n a`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Real Set

/-! ### Characters of the circle -/

/-- A continuous homomorphism `ℝ → Circle`, viewed through `Circle.exp`, has a continuous
additive lift: it is `t ↦ Circle.exp (c * t)` for a real number `c`. -/
theorem exists_mul_of_continuous_hom_exp (φ : ℝ → Circle) (hφ : Continuous φ)
    (hadd : ∀ s t, φ (s + t) = φ s * φ t) :
    ∃ c : ℝ, ∀ t, φ t = Circle.exp (c * t) := by
  have h0 : φ 0 = 1 := by
    have := hadd 0 0
    rw [add_zero] at this
    exact left_eq_mul.mp this |>.symm ▸ rfl
  obtain ⟨L, ⟨hL0, hL⟩, huniq⟩ := Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts
    ⟨φ, hφ⟩ 0 0 (by simp [h0])
  have hLt : ∀ t, Circle.exp (L t) = φ t := fun t => congrFun hL t
  have hLadd : ∀ s t, L (s + t) = L s + L t := by
    intro s t
    let L' : C(ℝ, ℝ) := ⟨fun t => L (s + t) - L s, by fun_prop⟩
    have hL' : L' = L := huniq L' ⟨by simp [L'], by
      funext t
      simp only [Function.comp_apply, ContinuousMap.coe_mk, L', Circle.exp_sub, hLt, hadd]
      simp⟩
    have := congrArg (fun F : C(ℝ, ℝ) => F t) hL'
    simp only [ContinuousMap.coe_mk, L'] at this
    linarith
  let Lh : ℝ →+ ℝ := ⟨⟨L, hL0⟩, hLadd⟩
  refine ⟨L 1, fun t => ?_⟩
  have : L t = t * L 1 := by
    have := map_real_smul Lh L.continuous t 1
    simpa [Lh] using this
  rw [← hLt, this, mul_comm]

/-- Every continuous homomorphism from the circle to itself is a power map. -/
theorem exists_zpow_of_circle_char (ψ : ContinuousMonoidHom Circle Circle) :
    ∃ n : ℤ, ∀ z, ψ z = z ^ n := by
  obtain ⟨c, hc⟩ := exists_mul_of_continuous_hom_exp (fun t => ψ (Circle.exp t))
    (by fun_prop) (fun s t => by simp [Circle.exp_add])
  have h2π : Circle.exp (c * (2 * π)) = 1 := by
    rw [← hc]
    simp
  obtain ⟨n, hn⟩ := Circle.exp_eq_one.mp h2π
  have hcn : c = n := by
    have hπ : (2 * π) ≠ 0 := by positivity
    exact mul_right_cancel₀ hπ hn
  refine ⟨n, fun z => ?_⟩
  obtain ⟨t, rfl⟩ := Circle.exp_surjective z
  rw [hc, hcn, ← Circle.exp_zsmul, zsmul_eq_mul]

/-! ### Roots of unity in the circle -/

/-- The subgroup of `p`-th roots of unity in the circle. -/
noncomputable def circleRoots (p : ℕ) : Subgroup Circle :=
  (powMonoidHom p : Circle →* Circle).ker

/-- Membership in `circleRoots p`. -/
theorem mem_circleRoots {p : ℕ} {z : Circle} : z ∈ circleRoots p ↔ z ^ p = 1 :=
  Iff.rfl

/-- The `p`-th roots of unity form a closed subset of the circle. -/
theorem isClosed_circleRoots (p : ℕ) : IsClosed (circleRoots p : Set Circle) :=
  isClosed_eq (continuous_pow p) continuous_const

/-- The `p`-th roots of unity form a compact group. -/
instance (p : ℕ) : CompactSpace (circleRoots p) :=
  isCompact_iff_compactSpace.mp (isClosed_circleRoots p).isCompact

/-- The standard generator `Circle.exp (2 * π / p)` of the `p`-th roots of unity. -/
noncomputable def circleRootGen (p : ℕ) : Circle :=
  Circle.exp (2 * π / p)

/-- `circleRootGen p` is a `p`-th root of unity. -/
theorem circleRootGen_mem {p : ℕ} (hp : p ≠ 0) : circleRootGen p ∈ circleRoots p := by
  rw [mem_circleRoots, circleRootGen, ← Circle.exp_nsmul, nsmul_eq_mul]
  rw [mul_div_cancel₀ _ (by exact_mod_cast hp)]
  exact Circle.exp_two_pi

/-- Every `p`-th root of unity in the circle is a power of `circleRootGen p`. -/
theorem exists_eq_circleRootGen_zpow {p : ℕ} (hp : p ≠ 0) {z : Circle} (hz : z ^ p = 1) :
    ∃ m : ℤ, z = circleRootGen p ^ m := by
  obtain ⟨t, rfl⟩ := Circle.exp_surjective z
  rw [← Circle.exp_nsmul, nsmul_eq_mul] at hz
  obtain ⟨m, hm⟩ := Circle.exp_eq_one.mp hz
  refine ⟨m, ?_⟩
  rw [circleRootGen, ← Circle.exp_zsmul, zsmul_eq_mul]
  congr 1
  have hp' : (p : ℝ) ≠ 0 := by exact_mod_cast hp
  field_simp
  linarith

/-- Every homomorphism from the `p`-th roots of unity to the circle is a power map. -/
theorem exists_zpow_of_circleRoots_hom {p : ℕ} (hp : p ≠ 0) (ψ : circleRoots p →* Circle) :
    ∃ n : ℤ, ∀ z, ψ z = (z : Circle) ^ n := by
  let ζ : circleRoots p := ⟨circleRootGen p, circleRootGen_mem hp⟩
  have hζ : ψ ζ ^ p = 1 := by
    rw [← map_pow]
    have : ζ ^ p = 1 := Subtype.ext (circleRootGen_mem hp)
    rw [this, map_one]
  obtain ⟨k, hk⟩ := exists_eq_circleRootGen_zpow hp hζ
  refine ⟨k, fun z => ?_⟩
  obtain ⟨m, hm⟩ := exists_eq_circleRootGen_zpow hp (mem_circleRoots.mp z.property)
  have hz : z = ζ ^ m := Subtype.ext (by simpa [ζ] using hm)
  rw [hz, map_zpow, hk, Subgroup.coe_zpow, ← zpow_mul, ← zpow_mul, mul_comm]

/-! ### Characters of products -/

/-- The arc of half-width `π / 2` around `1` contains `1`. -/
theorem one_mem_centeredArc_half : (1 : Circle) ∈ Circle.centeredArc (π / 2) :=
  ⟨0, by simp [pi_pos], Circle.exp_zero⟩

/-- A continuous character of a product `A → H` is the product of its restrictions to finitely
many coordinates. -/
theorem exists_finset_char_pi {A H : Type*} [DecidableEq A] [CommGroup H] [TopologicalSpace H]
    (ψ : ContinuousMonoidHom (A → H) Circle) :
    ∃ F : Finset A, ∀ x : A → H, ψ x = ∏ a ∈ F, ψ (Pi.mulSingle a (x a)) := by
  have hopen : IsOpen (ψ ⁻¹' Circle.centeredArc (π / 2)) :=
    (Circle.isOpen_centeredArc (π / 2)).preimage ψ.continuous
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hopen 1 (by simpa using one_mem_centeredArc_half)
  have hker : ∀ y : A → H, (∀ a ∈ F, y a = 1) → ψ y = 1 := by
    intro y hy
    apply Circle.eq_one_of_forall_pow_mem_centeredArc_pi_div_two
    intro k _
    rw [← map_pow]
    apply hsub
    intro a ha
    simp only [Pi.pow_apply, hy a ha, one_pow]
    exact (hu a ha).2
  refine ⟨F, fun x => ?_⟩
  set P := ∏ a ∈ F, Pi.mulSingle a (x a) with hP
  have hy : ∀ a ∈ F, (P⁻¹ * x) a = 1 := by
    intro a ha
    simp [hP, Finset.prod_apply, Pi.mulSingle_apply, ha]
  have : x = P * (P⁻¹ * x) := by group
  rw [this, map_mul, hker _ hy, mul_one, hP, map_prod]
  refine Finset.prod_congr rfl fun a ha => ?_
  congr 2
  simp [Finset.prod_apply, Pi.mulSingle_apply, ha]

/-- If every continuous character of `H` is a power of a fixed character `ι`, then every
continuous character of `A → H` is `x ↦ ∏ a ∈ F, ι (x a) ^ n a` for a finite set `F` of
coordinates and integers `n a`. -/
theorem exists_finset_zpow_char_pi {A H : Type*} [CommGroup H] [TopologicalSpace H]
    (ι : ContinuousMonoidHom H Circle)
    (hpow : ∀ φ : ContinuousMonoidHom H Circle, ∃ n : ℤ, ∀ h, φ h = ι h ^ n)
    (ψ : ContinuousMonoidHom (A → H) Circle) :
    ∃ (F : Finset A) (n : A → ℤ), ∀ x : A → H, ψ x = ∏ a ∈ F, ι (x a) ^ n a := by
  classical
  obtain ⟨F, hF⟩ := exists_finset_char_pi ψ
  have hφ : ∀ a, ∃ n : ℤ, ∀ h, ψ (Pi.mulSingle a h) = ι h ^ n := fun a =>
    hpow (ψ.comp ⟨MonoidHom.mulSingle (fun _ => H) a,
      continuous_mulSingle (A := fun _ : A => H) a⟩)
  choose n hn using hφ
  exact ⟨F, n, fun x => by rw [hF x]; exact Finset.prod_congr rfl fun a _ => hn a (x a)⟩

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.CompactAbelian.SeparableQuotientDense
section _Consolidated_015

/-!
# Separable products indexed by subsets of the Cantor set

`separableSpace_pi_of_injective`: if `A` admits an injection into `ℕ → Bool` (so it has at most
continuum many points) and `H` is a nonempty separable space, then the product `A → H` is
separable. This is the special case of the Hewitt–Marczewski–Pondiczery theorem that we need,
with the usual proof: fix a dense sequence `d` in `H`; for every length `N` and every map
`g : (Fin N → Bool) → ℕ`, consider the point `a ↦ d (g (first N digits of a))`. These countably
many points are dense, because finitely many distinct points of `ℕ → Bool` are already
distinguished by their first `N` digits for some `N`.

`exists_countable_dense_subgroup`: a separable topological group has a countable dense subgroup,
namely the subgroup generated by a countable dense subset.

`dense_comap_of_surjective`: the preimage of a dense subgroup under a continuous surjective
homomorphism from a compact group onto a Hausdorff group is dense (the image of its closure is
compact, hence closed, and contains the dense subgroup, and the closure contains the kernel).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set TopologicalSpace

/-- Finitely many distinct binary sequences are distinguished by an initial segment of
uniform length. -/
theorem exists_prefix_length (S : Finset (ℕ → Bool)) :
    ∃ N : ℕ, ∀ s ∈ S, ∀ t ∈ S, (∀ i < N, s i = t i) → s = t := by
  classical
  let k : (ℕ → Bool) × (ℕ → Bool) → ℕ := fun q =>
    if h : q.1 ≠ q.2 then (Function.ne_iff.mp h).choose + 1 else 0
  refine ⟨(S ×ˢ S).sup k, fun s hs t ht hst => ?_⟩
  by_contra hne
  have hk : k (s, t) ≤ (S ×ˢ S).sup k := Finset.le_sup (Finset.mem_product.mpr ⟨hs, ht⟩)
  have hspec := (Function.ne_iff.mp hne).choose_spec
  have hk' : k (s, t) = (Function.ne_iff.mp hne).choose + 1 := by
    simp only [k, ne_eq, hne, not_false_eq_true, dite_true]
  exact hspec (hst _ (by omega))

/-- A product of a nonempty separable space over an index set which injects into `ℕ → Bool` is
separable. -/
theorem separableSpace_pi_of_injective {A H : Type*} [TopologicalSpace H] [SeparableSpace H]
    [Nonempty H] (e : A → ℕ → Bool) (he : Function.Injective e) : SeparableSpace (A → H) := by
  classical
  obtain ⟨d, hd⟩ := exists_dense_seq H
  let P : (Σ N : ℕ, ((Fin N → Bool) → ℕ)) → A → H := fun q a =>
    d (q.2 fun i => e a i)
  refine ⟨⟨range P, countable_range P, ?_⟩⟩
  rw [dense_iff_inter_open]
  rintro U hU ⟨x₀, hx₀⟩
  obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.mp hU x₀ hx₀
  obtain ⟨N, hN⟩ := exists_prefix_length (I.image e)
  have hpre : ∀ a ∈ I, ∀ b ∈ I, (fun i : Fin N => e a i) = (fun i : Fin N => e b i) → a = b := by
    intro a ha b hb hab
    refine he (hN _ (Finset.mem_image_of_mem e ha) _ (Finset.mem_image_of_mem e hb) ?_)
    intro i hi
    exact congrFun hab ⟨i, hi⟩
  have hm : ∀ a ∈ I, ∃ m : ℕ, d m ∈ u a := fun a ha =>
    hd.exists_mem_open (hu a ha).1 ⟨x₀ a, (hu a ha).2⟩
  choose! m hm using hm
  let g : (Fin N → Bool) → ℕ := fun σ =>
    if h : ∃ a ∈ I, (fun i : Fin N => e a i) = σ then m h.choose else 0
  refine ⟨P ⟨N, g⟩, hIU ?_, ⟨N, g⟩, rfl⟩
  intro a ha
  have hex : ∃ b ∈ I, (fun i : Fin N => e b i) = (fun i : Fin N => e a i) := ⟨a, ha, rfl⟩
  have hb := hex.choose_spec
  have hba : hex.choose = a := hpre _ hb.1 _ ha hb.2
  change d (g fun i => e a i) ∈ u a
  simp only [g, hex, dite_true, hba]
  exact hm a ha

/-- A separable topological group has a countable dense subgroup. -/
theorem exists_countable_dense_subgroup {K : Type*} [Group K] [TopologicalSpace K]
    [SeparableSpace K] : ∃ D : Subgroup K, (D : Set K).Countable ∧ Dense (D : Set K) := by
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense K
  have : Countable S := hSc.to_subtype
  refine ⟨Subgroup.closure S, ?_, hSd.mono Subgroup.subset_closure⟩
  have h := FreeGroup.range_lift_eq_closure (f := (Subtype.val : S → K))
  rw [Subtype.range_coe] at h
  rw [← h, MonoidHom.coe_range]
  exact countable_range _

/-- The preimage of a dense subgroup under a continuous surjective homomorphism from a compact
group to a Hausdorff group is dense. -/
theorem dense_comap_of_surjective {G K : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] [Group K] [TopologicalSpace K] [T2Space K]
    (f : ContinuousMonoidHom G K) (hf : Function.Surjective f) (D : Subgroup K)
    (hD : Dense (D : Set K)) : Dense ((D.comap (f : G →* K) : Subgroup G) : Set G) := by
  set D' : Subgroup G := D.comap (f : G →* K)
  let H := D'.topologicalClosure
  have himg : IsClosed (f '' (H : Set G)) :=
    (D'.isClosed_topologicalClosure.isCompact.image f.continuous).isClosed
  have hDsub : (D : Set K) ⊆ f '' (H : Set G) := by
    intro d hd
    obtain ⟨g, rfl⟩ := hf d
    exact ⟨g, D'.le_topologicalClosure (Subgroup.mem_comap.2 hd), rfl⟩
  have huniv : f '' (H : Set G) = univ :=
    eq_univ_of_univ_subset (hD.closure_eq ▸ closure_minimal hDsub himg)
  intro g
  rw [← D'.topologicalClosure_coe]
  obtain ⟨h, hh, hfh⟩ : f g ∈ f '' (H : Set G) := huniv ▸ mem_univ _
  have hk : h⁻¹ * g ∈ D' := by
    refine Subgroup.mem_comap.2 ?_
    simp only [MonoidHom.coe_ofClass, map_mul, map_inv, hfh, inv_mul_cancel]
    exact D.one_mem
  have := H.mul_mem hh (D'.le_topologicalClosure hk)
  rwa [mul_inv_cancel_left] at this

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.CompactAbelian.NotDeterminedTransfer
section _Consolidated_016

/-!
# A determined compact group yields a small determining compact set in its quotients

Let `G` be a compact abelian group which is determined: for every dense subgroup `D'` of `G`,
restriction of characters from `G` to `D'` is a homeomorphism of character groups (with the
compact-open topologies). Let `f : G → K` be a continuous surjective homomorphism onto a
Hausdorff abelian group and `D` a dense subgroup of `K`. Then there are a compact set `X ⊆ D`
and a neighbourhood `U` of `1` in the circle such that the trivial character is the only
continuous character of `K` mapping `X` into `U`
(`exists_isCompact_forall_mapsTo_eq_one`).

The proof: the preimage `D' = f⁻¹(D)` is dense in `G` (`dense_comap_of_surjective`; the image
under `f` of the closure of `D'` is compact, hence closed, and contains `D`, so it is all of
`K`, and the closure of `D'` contains the kernel of `f`). The character group of the compact
group `G` is discrete, so, restriction to `D'` being an open bijection, the trivial character of
`D'` is isolated among the characters of `D'`. The compact-open topology on `C(D', Circle)` is
the topology of uniform convergence on compact sets, so there are a compact set `C ⊆ D'` and
`ε > 0` such that every character of `D'` that is `ε`-close to `1` on `C` is trivial. Then
`X = f(C)` and `U` the open ball of radius `ε` about `1` work: a character `χ` of `K` mapping
`X` into `U` gives a character `χ ∘ f` of `D'` that is trivial, hence trivial on the dense
set `D'` of `G`, hence trivial on `G`, and `χ` is trivial because `f` is surjective.

In the proof of Corollary 2.6 of D. Dikranjan and D. Shakhmatov, *Quasi-convex density and
determining subgroups of compact abelian groups*, J. Math. Anal. Appl. 363 (2010),
arXiv:0807.3846, this step is done with their Fact 1.8 (a continuous homomorphic image of a
determined compact abelian group is determined) and their Fact 1.6 (a subgroup determining a
compact abelian group contains a compact quasi-convexly dense set). The argument above does not
pass determinedness to the quotient; it works with the dense preimage `f⁻¹(D)` instead, and is
written for this project.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Topology Filter TopologyByExample.OpenProblems

/-- If `G` is a determined compact abelian group, `f : G → K` a continuous surjective
homomorphism onto a Hausdorff abelian group and `D` a dense subgroup of `K`, then some compact
`X ⊆ D` and some open neighbourhood `U` of `1` in the circle are such that the only continuous
character of `K` mapping `X` into `U` is the trivial one. -/
theorem exists_isCompact_forall_mapsTo_eq_one {G : Type} [CommGroup G] [TopologicalSpace G]
    [CompactSpace G] (hG : TopologyByExample.IsDeterminedAbelianGroup G) {K : Type} [CommGroup K]
    [TopologicalSpace K] [T2Space K] (f : ContinuousMonoidHom G K)
    (hf : Function.Surjective f) (D : Subgroup K) (hD : Dense (D : Set K)) :
    ∃ X : Set K, X ⊆ D ∧ IsCompact X ∧ ∃ U : Set Circle, IsOpen U ∧ (1 : Circle) ∈ U ∧
      ∀ χ : ContinuousMonoidHom K Circle, MapsTo χ X U → χ = 1 := by
  obtain ⟨hTG, -, hdet⟩ := hG
  set D' : Subgroup G := D.comap (f : G →* K)
  have hD' : Dense (D' : Set G) := dense_comap_of_surjective f hf D hD
  obtain ⟨-, -, hopen⟩ := hdet D' hD'
  have := discreteTopology_charDual_of_compactSpace G
  let tG : TopologyByExample.CharDual G := ⟨1, fun x y => by simp⟩
  have ho := hopen {tG} (isOpen_discrete _)
  rw [image_singleton] at ho
  obtain ⟨W, hW, hWeq⟩ := isOpen_induced_iff.1 ho
  set e : C(D', Circle) := ⟨fun d => tG.val d.val, tG.val.continuous.comp continuous_subtypeVal⟩
  have he : e ∈ W := by
    have : (⟨e, fun x y => tG.property x.val y.val⟩ : TopologyByExample.CharDual D') ∈
        Subtype.val ⁻¹' W := by
      rw [hWeq]
      rfl
    exact this
  have hb := (ContinuousMap.hasBasis_compactConvergenceUniformity
    (α := D') (β := Circle)).comap (Prod.mk e)
  rw [← nhds_eq_comap_uniformity] at hb
  obtain ⟨⟨C, V⟩, ⟨hC, hV⟩, hsub⟩ := hb.mem_iff.1 (hW.mem_nhds he)
  obtain ⟨ε, hε, hεV⟩ := Metric.mem_uniformity_dist.1 hV
  refine ⟨f '' (Subtype.val '' C), ?_, (hC.image continuous_subtypeVal).image f.continuous,
    Metric.ball 1 ε, Metric.isOpen_ball, Metric.mem_ball_self hε, ?_⟩
  · rintro _ ⟨_, ⟨⟨g, hg⟩, -, rfl⟩, rfl⟩
    exact Subgroup.mem_comap.1 hg
  intro χ hχ
  let ψ : TopologyByExample.CharDual D' :=
    ⟨⟨fun d => χ (f d.val), (χ.continuous.comp f.continuous).comp continuous_subtypeVal⟩,
      fun x y => by simp⟩
  have hψW : ψ ∈ Subtype.val ⁻¹' W := by
    refine hsub ?_
    intro x hx
    refine hεV ?_
    have hx' := hχ ⟨x.val, ⟨x, hx, rfl⟩, rfl⟩
    rw [Metric.mem_ball, dist_comm] at hx'
    exact hx'
  rw [hWeq, mem_singleton_iff] at hψW
  have hD'one : ∀ d : D', χ (f d.val) = 1 := fun d =>
    congrArg (fun φ : TopologyByExample.CharDual D' => φ.val d) hψW
  have hclosed : IsClosed {g : G | χ (f g) = 1} :=
    isClosed_eq (χ.continuous.comp f.continuous) continuous_const
  have hall : ∀ g : G, χ (f g) = 1 := fun g =>
    closure_minimal (fun d hd => hD'one ⟨d, hd⟩) hclosed (hD' g)
  refine ContinuousMonoidHom.ext fun k => ?_
  obtain ⟨g, rfl⟩ := hf k
  exact hall g

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.CompactAbelian.SeparableQuotientOnto
section _Consolidated_017

/-!
# Onto maps into products from independent families of characters

Throughout, continuous characters are assumed to separate the points of compact Hausdorff
abelian groups (`CompactAbelianCharsSeparate`).

* `eq_top_of_forall_char_eq_one`: a closed subgroup `S` of a compact Hausdorff abelian group `K`
  is all of `K` as soon as every continuous character of `K` which is trivial on `S` is trivial:
  otherwise a character of the compact Hausdorff group `K ⧸ S` separating a point from `1`
  pulls back to a nontrivial character of `K` vanishing on `S`.
* `surjective_of_independent`: let `H` be a compact Hausdorff abelian group whose continuous
  characters are all powers of one character `ι`, and let `χ a : G → H` (`a ∈ A`) be continuous
  homomorphisms on a compact group `G` which are independent in the sense that a relation
  `∏ a ∈ s, ι (χ a g) ^ n a = 1` (for all `g`) forces each `ι ^ n a` to be trivial. Then
  `g ↦ (χ a g)_a` maps `G` onto `A → H`. Its image is a closed subgroup, and a continuous
  character of `A → H` trivial on it has the form `x ↦ ∏ a ∈ F, ι (x a) ^ n a`, which is
  trivial by independence.
* `not_countable_char_pi`: if `ι` is not trivial and `A` is uncountable, then `A → H` has
  uncountably many continuous characters (the characters `ι ∘ eval a` are distinct).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

/-- A closed subgroup of a compact abelian group on which only the trivial continuous character
vanishes is the whole group. -/
theorem eq_top_of_forall_char_eq_one (hsep : CompactAbelianCharsSeparate) {K : Type}
    [CommGroup K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
    (S : Subgroup K) (hS : IsClosed (S : Set K))
    (h : ∀ ψ : ContinuousMonoidHom K Circle, (∀ s ∈ S, ψ s = 1) → ∀ k, ψ k = 1) : S = ⊤ := by
  have : IsClosed (S : Set K) := hS
  rw [eq_top_iff]
  intro k _
  by_contra hk
  have hne : (QuotientGroup.mk k : K ⧸ S) ≠ 1 := by
    rwa [Ne, QuotientGroup.eq_one_iff]
  obtain ⟨χ, hχ⟩ := hsep (K ⧸ S) inferInstance inferInstance inferInstance _ hne
  let π : ContinuousMonoidHom K (K ⧸ S) := ⟨QuotientGroup.mk' S, continuous_quot_mk⟩
  apply hχ
  have hπ : ∀ x, π x = (QuotientGroup.mk x : K ⧸ S) := fun _ => rfl
  have := h (χ.comp π) (fun s hs => by
    rw [ContinuousMonoidHom.comp_toFun, hπ, (QuotientGroup.eq_one_iff s).mpr hs, map_one]) k
  rwa [ContinuousMonoidHom.comp_toFun, hπ] at this

/-- Evaluation at a point, as a homomorphism on the group of continuous homomorphisms. -/
def evalHom {G H : Type*} [Monoid G] [TopologicalSpace G] [CommGroup H] [TopologicalSpace H]
    [IsTopologicalGroup H] (g : G) : ContinuousMonoidHom G H →* H where
  toFun χ := χ g
  map_one' := rfl
  map_mul' _ _ := rfl

/-- `evalHom g χ = χ g`. -/
@[simp]
theorem evalHom_apply {G H : Type*} [Monoid G] [TopologicalSpace G] [CommGroup H]
    [TopologicalSpace H] [IsTopologicalGroup H] (g : G) (χ : ContinuousMonoidHom G H) :
    evalHom g χ = χ g :=
  rfl

/-- The continuous homomorphism `g ↦ (χ a g)_a` into a product. -/
def piHom {G H A : Type*} [Monoid G] [TopologicalSpace G] [Monoid H] [TopologicalSpace H]
    (χ : A → ContinuousMonoidHom G H) : ContinuousMonoidHom G (A → H) :=
  ⟨MonoidHom.pi fun a => (χ a : G →* H), continuous_pi fun a => (χ a).continuous⟩

/-- `piHom χ g a = χ a g`. -/
@[simp]
theorem piHom_apply {G H A : Type*} [Monoid G] [TopologicalSpace G] [Monoid H]
    [TopologicalSpace H] (χ : A → ContinuousMonoidHom G H) (g : G) (a : A) :
    piHom χ g a = χ a g :=
  rfl

/-- An independent family `χ` of continuous homomorphisms from a compact group `G` to a compact
Hausdorff abelian group `H`, all of whose continuous characters are powers of `ι`, maps `G` onto
the product `A → H`. -/
theorem surjective_of_independent (hsep : CompactAbelianCharsSeparate) {G H A : Type}
    [CommGroup G] [TopologicalSpace G] [CompactSpace G]
    [CommGroup H] [TopologicalSpace H] [IsTopologicalGroup H] [CompactSpace H] [T2Space H]
    (ι : ContinuousMonoidHom H Circle)
    (hpow : ∀ φ : ContinuousMonoidHom H Circle, ∃ n : ℤ, ∀ h, φ h = ι h ^ n)
    (χ : A → ContinuousMonoidHom G H)
    (hind : ∀ (s : Finset A) (n : A → ℤ), (∀ g, ∏ a ∈ s, ι (χ a g) ^ n a = 1) →
      ∀ a ∈ s, ∀ h, ι h ^ n a = 1) :
    Function.Surjective (piHom χ) := by
  let S : Subgroup (A → H) := (piHom χ : G →* (A → H)).range
  have hS : IsClosed (S : Set (A → H)) := by
    have : (S : Set (A → H)) = Set.range (piHom χ) := MonoidHom.coe_range _
    rw [this]
    exact (isCompact_range (piHom χ).continuous).isClosed
  have htop : S = ⊤ := by
    refine eq_top_of_forall_char_eq_one hsep S hS fun ψ hψ k => ?_
    obtain ⟨F, n, hF⟩ := exists_finset_zpow_char_pi ι hpow ψ
    have hrel : ∀ g, ∏ a ∈ F, ι (χ a g) ^ n a = 1 := fun g => by
      have := hψ (piHom χ g) ⟨g, rfl⟩
      rwa [hF] at this
    rw [hF]
    exact Finset.prod_eq_one fun a ha => hind F n hrel a ha (k a)
  intro y
  have hy : y ∈ S := htop ▸ Subgroup.mem_top y
  obtain ⟨g, hg⟩ := hy
  exact ⟨g, hg⟩

/-- If `ι` is a nontrivial continuous character of `H` and `A` is uncountable, the product
`A → H` has uncountably many continuous characters. -/
theorem not_countable_char_pi {A H : Type*} [Uncountable A] [CommGroup H] [TopologicalSpace H]
    (ι : ContinuousMonoidHom H Circle) {h₀ : H} (hh₀ : ι h₀ ≠ 1) :
    ¬ Countable (ContinuousMonoidHom (A → H) Circle) := by
  classical
  intro hc
  let c : A → ContinuousMonoidHom (A → H) Circle := fun a =>
    ι.comp ⟨Pi.evalMonoidHom (fun _ => H) a, continuous_apply a⟩
  have hinj : Function.Injective c := by
    intro a b hab
    by_contra hne
    have := congrArg (fun ψ : ContinuousMonoidHom (A → H) Circle => ψ (Pi.mulSingle a h₀)) hab
    change ι ((Pi.mulSingle a h₀ : A → H) a) = ι ((Pi.mulSingle a h₀ : A → H) b) at this
    apply hh₀
    simpa [Pi.mulSingle_apply, Ne.symm hne] using this
  exact not_countable (hinj.countable)

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.CompactAbelian.SeparableQuotient
section _Consolidated_018

/-!
# Separable quotients with uncountably many characters

`exists_separableQuotient`: assume that continuous characters separate the points of compact
Hausdorff abelian groups. If a compact Hausdorff abelian group `G` has uncountably many
continuous characters, then `G` maps by a continuous surjective homomorphism onto a compact
Hausdorff abelian group `K` which has a countable dense subgroup and still has uncountably many
continuous characters.

The proof: the character group of `G` contains an uncountable family `(χ_b)` which is either
independent over `ℤ` or, for a prime `p`, independent modulo `p` (`exists_uncountable_independent`).
Pass to a subfamily indexed by a set `A` of cardinality `ℵ₁`, which injects into `ℕ → Bool`.
Let `H` be the circle in the first case and the group of `p`-th roots of unity in the second;
in both cases every continuous character of `H` is a power of the inclusion. Then
`g ↦ (χ_a g)_a` maps `G` onto `K = A → H` (`surjective_of_independent`), the product `K` is
separable (`separableSpace_pi_of_injective`) and hence has a countable dense subgroup, and the
coordinate characters of `K` are uncountably many.

In Dikranjan and Shakhmatov's proof that a compact abelian group with uncountably many
characters is not determined (their Corollary 2.6, arXiv:0807.3846), the corresponding step is
obtained from the structure theory of compact abelian groups: a non-metrizable compact abelian
group maps continuously onto `H ^ ω₁`, where `H` is the circle or a cyclic group of prime order,
and this power is separable. The argument here replaces the structure theory by the elementary
one just described; this replacement is this project's own write-up of standard ideas and is
not claimed to be new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Real Cardinal TopologicalSpace

/-- For `p > 1`, the generator `circleRootGen p` of the `p`-th roots of unity is not `1`. -/
theorem circleRootGen_ne_one {p : ℕ} (hp : 1 < p) : circleRootGen p ≠ 1 := by
  intro h
  obtain ⟨n, hn⟩ := Circle.exp_eq_one.mp h
  have hp' : (p : ℝ) ≠ 0 := by positivity
  have h1 : (n : ℝ) * p = 1 := by
    field_simp at hn
    linarith
  have h2 : n * (p : ℤ) = 1 := by exact_mod_cast h1
  have := Int.eq_one_of_mul_eq_one_left (by positivity) h2
  omega

/-- An uncountable type in `Type` contains a subset of cardinality `ℵ₁`, which also injects into
`ℕ → Bool`. -/
theorem exists_uncountable_embeddings (B : Type) [Uncountable B] :
    ∃ (A : Type) (_ : Uncountable A) (e₁ : A → B) (e₂ : A → ℕ → Bool),
      Function.Injective e₁ ∧ Function.Injective e₂ := by
  let A := (ℵ₁ : Cardinal.{0}).out
  have hA : #A = ℵ₁ := Cardinal.mk_out _
  have h1 : ℵ₁ ≤ #B := by
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt (Cardinal.aleph0_lt_mk_iff.mpr ‹_›)
  have h2 : ℵ₁ ≤ #(ℕ → Bool) := by
    rw [← Cardinal.power_def, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.two_power_aleph0]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨e₁⟩ := (Cardinal.le_def A B).mp (hA ▸ h1)
  obtain ⟨e₂⟩ := (Cardinal.le_def A (ℕ → Bool)).mp (hA ▸ h2)
  have hu : Uncountable A :=
    Cardinal.aleph0_lt_mk_iff.mp (by rw [hA]; exact Cardinal.aleph0_lt_aleph_one)
  exact ⟨A, hu, e₁, e₂, e₁.injective, e₂.injective⟩

/-- The conclusion of the main theorem for `K = A → H`, from an independent family of continuous
homomorphisms `G → H` indexed by an uncountable set `A` which injects into `ℕ → Bool`. -/
theorem exists_separableQuotient_of_family (hsep : CompactAbelianCharsSeparate)
    {G H A : Type} [CommGroup G] [TopologicalSpace G] [CompactSpace G]
    [CommGroup H] [TopologicalSpace H] [IsTopologicalGroup H] [CompactSpace H] [T2Space H]
    [SeparableSpace H] [Uncountable A]
    (ι : ContinuousMonoidHom H Circle)
    (hpow : ∀ φ : ContinuousMonoidHom H Circle, ∃ n : ℤ, ∀ h, φ h = ι h ^ n)
    {h₀ : H} (hh₀ : ι h₀ ≠ 1) {e : A → ℕ → Bool} (he : Function.Injective e)
    (χ : A → ContinuousMonoidHom G H)
    (hind : ∀ (s : Finset A) (n : A → ℤ), (∀ g, ∏ a ∈ s, ι (χ a g) ^ n a = 1) →
      ∀ a ∈ s, ∀ h, ι h ^ n a = 1) :
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K), IsTopologicalGroup K ∧
      CompactSpace K ∧ T2Space K ∧
      ∃ f : ContinuousMonoidHom G K, Function.Surjective f ∧
        (∃ D : Subgroup K, (D : Set K).Countable ∧ Dense (D : Set K)) ∧
        ¬ Countable (ContinuousMonoidHom K Circle) := by
  have : Nonempty H := ⟨h₀⟩
  have : SeparableSpace (A → H) := separableSpace_pi_of_injective e he
  exact ⟨A → H, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    piHom χ, surjective_of_independent hsep ι hpow χ hind, exists_countable_dense_subgroup,
    not_countable_char_pi ι hh₀⟩

/-- A compact abelian group with uncountably many continuous characters maps onto a compact
Hausdorff abelian group which has a countable dense subgroup and uncountably many continuous
characters (assuming that continuous characters separate the points of compact Hausdorff abelian
groups). -/
theorem exists_separableQuotient (hsep : CompactAbelianCharsSeparate)
    {G : Type} [CommGroup G] [TopologicalSpace G] [CompactSpace G]
    (hG : ¬ Countable (ContinuousMonoidHom G Circle)) :
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K), IsTopologicalGroup K ∧
      CompactSpace K ∧ T2Space K ∧
      ∃ f : ContinuousMonoidHom G K, Function.Surjective f ∧
        (∃ D : Subgroup K, (D : Set K).Countable ∧ Dense (D : Set K)) ∧
        ¬ Countable (ContinuousMonoidHom K Circle) := by
  obtain ⟨B, x, hB, hx⟩ := exists_uncountable_independent hG
  obtain ⟨A, hA, e₁, e₂, he₁, he₂⟩ := exists_uncountable_embeddings B
  have hprod : ∀ (s : Finset A) (n : A → ℤ) (g : G),
      (∏ a ∈ s, x (e₁ a) ^ n a) g = ∏ a ∈ s, x (e₁ a) g ^ n a := by
    intro s n g
    rw [← evalHom_apply g, map_prod]
    simp only [map_zpow, evalHom_apply]
  rcases hx with hx | ⟨p, hp, hx⟩
  · refine exists_separableQuotient_of_family hsep (ContinuousMonoidHom.id Circle)
      (fun φ => exists_zpow_of_circle_char φ) (h₀ := circleRootGen 2)
      (circleRootGen_ne_one one_lt_two) he₂ (fun a => x (e₁ a)) ?_
    intro s n hrel a ha h
    have h1 : ∏ a ∈ s, x (e₁ a) ^ n a = 1 := ContinuousMonoidHom.ext fun g => by
      rw [hprod]
      exact hrel g
    rw [(hx.comp_injective he₁) s n h1 a ha, zpow_zero]
  · have hp0 : p ≠ 0 := hp.ne_zero
    have hmem : ∀ b g, x b g ∈ circleRoots p := fun b g => by
      rw [mem_circleRoots, ← ContinuousMonoidHom.pow_apply, hx.1 b]
      rfl
    let χ : A → ContinuousMonoidHom G (circleRoots p) := fun a =>
      ⟨(x (e₁ a) : G →* Circle).codRestrict (circleRoots p) (hmem (e₁ a)),
        (x (e₁ a)).continuous.subtype_mk _⟩
    let ι : ContinuousMonoidHom (circleRoots p) Circle :=
      ⟨(circleRoots p).subtype, continuous_subtypeVal⟩
    refine exists_separableQuotient_of_family hsep ι
      (fun φ => exists_zpow_of_circleRoots_hom hp0 φ.toMonoidHom)
      (h₀ := ⟨circleRootGen p, circleRootGen_mem hp0⟩) (circleRootGen_ne_one hp.one_lt) he₂ χ ?_
    intro s n hrel a ha h
    have h1 : ∏ a ∈ s, x (e₁ a) ^ n a = 1 := ContinuousMonoidHom.ext fun g => by
      rw [hprod]
      exact hrel g
    obtain ⟨k, hk⟩ := (hx.comp_injective he₁).2 s n h1 a ha
    have hh : (h : Circle) ^ p = 1 := mem_circleRoots.mp h.property
    change (h : Circle) ^ n a = 1
    rw [hk, zpow_mul, zpow_natCast, hh, one_zpow]

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.CompactAbelian.WeightBridge
section _Consolidated_019

/-!
# Weight below `ℵ₁` is second countability

The weight `topWeight X` is the least cardinality of a basis of `X`. Since cardinals are well
ordered and every space has a basis (its family of open sets), this least value is attained, so
`topWeight X < ℵ₁` holds exactly when `X` has a basis of cardinality at most `ℵ₀`, that is,
exactly when `X` is second countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Cardinal TopologicalSpace

universe u

/-- A space has weight below `ℵ₁` exactly when it is second countable. -/
theorem topWeight_lt_aleph_one_iff {X : Type u} [TopologicalSpace X] :
    TopologyByExample.OpenProblems.topWeight X < ℵ₁ ↔ SecondCountableTopology X := by
  rw [lt_aleph_one_iff]
  constructor
  · intro h
    have hne : {κ : Cardinal.{u} | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
      ⟨_, _, isTopologicalBasis_opens, rfl⟩
    obtain ⟨B, hB, hBκ⟩ := csInf_mem hne
    have hc : B.Countable := by
      rw [← Cardinal.le_aleph0_iff_set_countable]
      exact hBκ ▸ h
    exact hB.secondCountableTopology hc
  · intro h
    obtain ⟨B, hc, -, hB⟩ := exists_countable_basis X
    have hmem : #B ∈ {κ : Cardinal.{u} | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ} :=
      ⟨B, hB, rfl⟩
    exact (csInf_le' hmem).trans (Cardinal.le_aleph0_iff_set_countable.2 hc)

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.CompactAbelian.NotDetermined
section _Consolidated_020

/-!
# A determined compact abelian group is metrizable

This file proves that a compact abelian group which is determined (restriction of characters
to any dense subgroup is a homeomorphism of character groups) is second countable, hence of
weight below `ℵ₁` (`secondCountable_of_isDetermined`, `topWeight_lt_aleph_one_of_isDetermined`).
Two inputs are taken as hypotheses, as they are proved separately:

* `CompactAbelianCharsSeparate`: continuous characters separate the points of compact
  Hausdorff abelian groups;
* `SeparableQuotientStatement`: a compact Hausdorff abelian group with uncountably many
  continuous characters has a compact Hausdorff quotient that still has uncountably many
  continuous characters and contains a countable dense subgroup.

The argument: if `G` is not second countable, it has uncountably many continuous characters
(characters separate points). Take a quotient `f : G → K` as above, with a countable dense
subgroup `D`. Since `G` is determined, some compact `X ⊆ D` and some neighbourhood `U` of `1`
in the circle are such that only the trivial character of `K` maps `X` into `U`. But `X` is
countable, so `K` has only countably many continuous characters, a contradiction.

This follows D. Dikranjan and D. Shakhmatov, *Quasi-convex density and determining subgroups
of compact abelian groups*, J. Math. Anal. Appl. 363 (2010), arXiv:0807.3846, Theorem 2.2 and
Corollaries 2.4–2.6. (As recalled there, Comfort, Raczkowski and Trigos-Arrieta proved that
determined compact abelian groups are metrizable under the Continuum Hypothesis, and Hernández,
Macario and Trigos-Arrieta removed that assumption; Corollary 2.6 of Dikranjan and Shakhmatov
gives another proof.) Departures: only the
countable case of their Theorem 2.2 is used; determinedness is not passed to the quotient
(their Fact 1.8) but transferred through the dense preimage of `D`; and the reduction to a
quotient with a countable dense subgroup, which they obtain from the structure theory of compact
abelian groups, is proved by an elementary argument elsewhere (`exists_separableQuotient`) and
taken here as a hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set TopologicalSpace TopologyByExample.OpenProblems

/-- Every compact Hausdorff abelian group with uncountably many continuous characters maps
continuously onto a compact Hausdorff abelian group that has a countable dense subgroup and
still has uncountably many continuous characters. -/
def SeparableQuotientStatement : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G], IsTopologicalGroup G → CompactSpace G →
    T2Space G → ¬ Countable (ContinuousMonoidHom G Circle) →
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K), IsTopologicalGroup K ∧
      CompactSpace K ∧ T2Space K ∧ ∃ f : ContinuousMonoidHom G K, Function.Surjective f ∧
        (∃ D : Subgroup K, (D : Set K).Countable ∧ Dense (D : Set K)) ∧
        ¬ Countable (ContinuousMonoidHom K Circle)

/-- A determined compact abelian group is second countable, given that continuous characters
separate points of compact abelian groups and that compact abelian groups with uncountably many
characters have quotients with a countable dense subgroup and uncountably many characters. -/
theorem secondCountable_of_isDetermined (hsep : CompactAbelianCharsSeparate)
    (hquot : SeparableQuotientStatement) {G : Type} [CommGroup G] [TopologicalSpace G]
    [CompactSpace G] (hG : TopologyByExample.IsDeterminedAbelianGroup G) :
    SecondCountableTopology G := by
  have hTG := hG.1
  have hT2 := hG.2.1
  by_contra hnot
  have hunc := not_countable_continuousMonoidHom_of_not_secondCountable hsep hnot
  obtain ⟨K, _, _, -, -, _, f, hf, ⟨D, hDc, hDd⟩, hK⟩ :=
    hquot G hTG inferInstance hT2 hunc
  obtain ⟨X, hXD, hXc, U, hU, h1, hX⟩ := exists_isCompact_forall_mapsTo_eq_one hG f hf D hDd
  exact hK (countable_continuousMonoidHom_of_isCompact hXc (hDc.mono hXD) hU h1 hX)

/-- A determined compact abelian group has weight below `ℵ₁`, under the same hypotheses as
`secondCountable_of_isDetermined`. -/
theorem topWeight_lt_aleph_one_of_isDetermined (hsep : CompactAbelianCharsSeparate)
    (hquot : SeparableQuotientStatement) {G : Type} [CommGroup G] [TopologicalSpace G]
    [CompactSpace G] (hG : TopologyByExample.IsDeterminedAbelianGroup G) :
    topWeight G < (Cardinal.aleph 1 : Cardinal.{0}) :=
  topWeight_lt_aleph_one_iff.2 (secondCountable_of_isDetermined hsep hquot hG)

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.CompactAbelian.DeterminedIffMetrizable
section _Consolidated_021

/-!
# A compact abelian group is determined if and only if it has countable weight

A compact Hausdorff abelian topological group `G` is *determined* (every dense subgroup `D`
induces, by restriction, a topological isomorphism between the character groups of `G` and of
`D`) exactly when its weight is countable, that is, when `G` is metrizable.

* Countable weight gives determinedness: `isDeterminedAbelianGroup_of_secondCountable`.
* Conversely, a determined compact abelian group of uncountable weight would have uncountably
  many continuous characters (they separate points, by the abelian case of the Peter–Weyl
  theorem `compactAbelianCharsSeparate`), hence a quotient with a countable dense subgroup and
  uncountably many characters (`exists_separableQuotient`); a determining countable subgroup of
  that quotient would force it to have only countably many characters
  (`secondCountable_of_isDetermined`).

The converse direction is due to S. Hernández, S. Macario and F. J. Trigos-Arrieta (J. Math.
Anal. Appl. 2008), after W. W. Comfort, S. U. Raczkowski and F. J. Trigos-Arrieta proved it under
the continuum hypothesis; the proof here follows the short proof of D. Dikranjan and
D. Shakhmatov (arXiv:0807.3846, Corollary 2.6), with their use of the structure theory of compact
abelian groups replaced by an elementary argument of this project's own. The direct direction is
due to M. J. Chasco and to L. Außenhofer; the proof here is a direct argument for the compact
case written for this project, not taken from their papers. Of these sources only the paper of
Dikranjan and Shakhmatov was read; the papers of Hernández, Macario and Trigos-Arrieta, of
Chasco and of Außenhofer were not. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open TopologyByExample.OpenProblems

/-- The hypothesis form of `exists_separableQuotient`, discharged by it. -/
theorem separableQuotientStatement : SeparableQuotientStatement :=
  fun _ _ _ _ h2 _ hG => by
    have := h2
    exact exists_separableQuotient compactAbelianCharsSeparate hG

/-- **A compact Hausdorff abelian group is determined iff its weight is countable.** -/
theorem isDeterminedAbelianGroup_iff_topWeight_lt_aleph_one {G : Type} [CommGroup G]
    [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [CompactSpace G] :
    TopologyByExample.IsDeterminedAbelianGroup G ↔
      topWeight G < (Cardinal.aleph 1 : Cardinal.{0}) := by
  constructor
  · exact topWeight_lt_aleph_one_of_isDetermined compactAbelianCharsSeparate
      separableQuotientStatement
  · intro h
    have : SecondCountableTopology G := topWeight_lt_aleph_one_iff.mp h
    exact isDeterminedAbelianGroup_of_secondCountable

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end

end _Consolidated_021
