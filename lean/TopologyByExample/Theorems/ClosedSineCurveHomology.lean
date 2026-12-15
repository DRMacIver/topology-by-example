/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Theorems.BinaryHomology
public import TopologyByExample.Theorems.LocalHomotopy

/-!
# Homology and local path-connectedness of the closed topologist's sine curve

This file proves four properties of the closed topologist's sine curve
`TopologyByExample.ClosedTopologistsSineCurve`:

* it does not have open path components (`closedSineCurve_not_openPathComponents`);
* it has finitely generated total homology (`closedSineCurve_finitelyGeneratedHomologySpace`);
* it has torsion-free homology (`closedSineCurve_torsionFreeHomologySpace`);
* it has trivial first homology (`closedSineCurve_trivialFirstHomologySpace`).

The homology results follow from a general lemma: a continuous map `f : C(X, Y)` that induces a
bijection on singular `n`-simplices for every `n` induces a linear equivalence on singular homology
in every degree (`singularHomologyEquivOfBijectiveComp`). Applying this to the natural bijection
from `(0, 1] ⊕ [-1, 1]` onto `ClosedTopologistsSineCurve` (whose path components are the graph and
the limit segment, both contractible) transfers the homology properties from the disjoint sum of
two contractible spaces.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function CategoryTheory
open Convexity

namespace TopologyByExample.SatW1SineCurve

universe u

/-! ### Open path components -/

/-- The closed topologist's sine curve does not have open path components: every neighbourhood of
the origin meets the graph, which lies in a different path component. -/
theorem closedSineCurve_not_openPathComponents :
    ¬LocalHomotopy.OpenPathComponents ClosedTopologistsSineCurve := by
  intro h
  have hopen : IsOpen (pathComponent ClosedTopologistsSineCurve.origin) :=
    (LocalHomotopy.paths_iff.1 h) ClosedTopologistsSineCurve.origin
  have hs : pathComponent ClosedTopologistsSineCurve.origin ∈
      𝓝 ClosedTopologistsSineCurve.origin :=
    hopen.mem_nhds (mem_pathComponent_self _)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hs
  obtain ⟨x₀, hx₀, hsin₀⟩ :=
    SineCurves.exists_mem_Ioc_sin_inv_eq (y := 0) (by norm_num) (lt_min (half_pos hε) one_pos)
  have hx₀1 : x₀ ≤ 1 := hx₀.2.trans (min_le_right _ _)
  let q : ClosedTopologistsSineCurve :=
    ⟨(x₀, Real.sin x₀⁻¹), Or.inl (SineCurves.mk_mem_graph ⟨hx₀.1, hx₀1⟩)⟩
  have hq : q ∈ pathComponent ClosedTopologistsSineCurve.origin := by
    apply hball
    rw [Metric.mem_ball, Subtype.dist_eq]
    change max (dist x₀ 0) (dist (Real.sin x₀⁻¹) 0) < ε
    rw [hsin₀, dist_self, Real.dist_eq, sub_zero, abs_of_pos hx₀.1, max_eq_left hx₀.1.le]
    exact hx₀.2.trans_lt ((min_le_left _ _).trans_lt (half_lt_self hε))
  have hjoined : Joined ClosedTopologistsSineCurve.origin q := hq
  have hiff := (ClosedTopologistsSineCurve.joined_iff ClosedTopologistsSineCurve.origin q).1 hjoined
  have hq0 : (q : ℝ × ℝ).1 = 0 := hiff.1 rfl
  exact hx₀.1.ne' hq0

/-! ### Maps bijective on singular simplices -/

/-- A continuous map `f : C(X, Y)` such that postcomposition `σ ↦ f.comp σ` is bijective on
singular `n`-simplices for every `n` induces a linear equivalence on singular homology in every
degree. -/
def singularHomologyEquivOfBijectiveComp (R : Type) [CommRing R]
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] (f : C(X, Y))
    (hbij : ∀ n : ℕ, Bijective (fun s : C(StdSimplex ℝ (Fin (n + 1)), X) ↦ f.comp s))
    (n : ℕ) :
    SingularHomology R X n ≃ₗ[R] SingularHomology R Y n := by
  have hchainBij : ∀ k : ℕ, Bijective (concreteMapChain R f k) := fun k ↦
    ⟨Finsupp.mapDomain_injective (hbij k).1, Finsupp.mapDomain_surjective (hbij k).2⟩
  let isoChain : concreteSingularChainComplex R X ≅ concreteSingularChainComplex R Y :=
    HomologicalComplex.Hom.isoOfComponents
      (fun k ↦ (LinearEquiv.ofBijective (concreteMapChain R f k) (hchainBij k)).toModuleIso)
      (fun i j hij ↦ by
        change j + 1 = i at hij
        subst hij
        rw [concreteSingularChainComplex_d_succ, concreteSingularChainComplex_d_succ]
        apply ModuleCat.hom_ext
        exact concreteBoundary_comp_mapChain R f j)
  let isoH : SingularHomology R X n ≅ SingularHomology R Y n :=
    (singularHomologyIsoConcrete R X n) ≪≫
      HomologicalComplex.homologyMapIso isoChain n ≪≫
      (singularHomologyIsoConcrete R Y n).symm
  exact isoH.toLinearEquiv

/-! ### Homology of contractible spaces and of the closed sine curve -/

private theorem contractible_finitelyGeneratedHomologySpace
    {X : Type u} [TopologicalSpace X] [ContractibleSpace X] :
    FinitelyGeneratedHomologySpace X := by
  refine ⟨⟨1, fun n hn ↦ contractible_singularHomology_subsingleton ℤ hn⟩, fun n ↦ ?_⟩
  cases n with
  | zero => exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℤ).symm
  | succ m =>
    have : Subsingleton (SingularHomology ℤ X (m + 1)) :=
      contractible_singularHomology_subsingleton ℤ (Nat.succ_pos m)
    exact Module.Finite.of_finite

private theorem contractible_torsionFreeHomologySpace
    {X : Type u} [TopologicalSpace X] [ContractibleSpace X] :
    TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  cases n with
  | zero =>
    let e := pathConnectedSingularHomologyZeroEquiv ℤ (X := X)
    apply e.injective
    rw [map_zero]
    have hke : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [nsmul_eq_mul] at hke
    exact (mul_eq_zero.1 hke).resolve_left (Nat.cast_ne_zero.2 hk)
  | succ m =>
    have : Subsingleton (SingularHomology ℤ X (m + 1)) :=
      contractible_singularHomology_subsingleton ℤ (Nat.succ_pos m)
    exact Subsingleton.elim x 0

private theorem contractible_trivialFirstHomologySpace
    {X : Type u} [TopologicalSpace X] [ContractibleSpace X] :
    TrivialFirstHomologySpace X :=
  ⟨contractible_singularHomology_subsingleton ℤ le_rfl⟩

/-- The continuous bijection from `(0, 1] ⊕ [-1, 1]` onto the closed topologist's sine curve,
sending the first summand to the graph and the second to the limit segment. -/
private def sumToClosedSineCurve :
    C(Ioc (0 : ℝ) 1 ⊕ Icc (-1 : ℝ) 1, ClosedTopologistsSineCurve) where
  toFun := Sum.elim
    (fun x ↦ ⟨(x.val, Real.sin x.val⁻¹), Or.inl (SineCurves.mk_mem_graph x.property)⟩)
    (fun y ↦ ⟨(0, y.val), Or.inr ⟨rfl, y.property⟩⟩)
  continuous_toFun := by
    refine continuous_sum_dom.2 ⟨?_, ?_⟩
    · refine Continuous.subtype_mk ?_ _
      exact (SineCurves.continuousOn_graphMap.mono Ioc_subset_Ioi_self).comp_continuous
        continuous_subtypeVal fun x ↦ x.property
    · exact (continuous_const.prodMk continuous_subtypeVal).subtype_mk _

private theorem sumToClosedSineCurve_injective : Function.Injective sumToClosedSineCurve := by
  rintro (⟨x₁, hx₁⟩ | ⟨y₁, hy₁⟩) (⟨x₂, hx₂⟩ | ⟨y₂, hy₂⟩) h
  · have hx : x₁ = x₂ := congrArg (fun p : ClosedTopologistsSineCurve ↦ (p : ℝ × ℝ).1) h
    exact congrArg Sum.inl (Subtype.ext hx)
  · have hx : x₁ = 0 := congrArg (fun p : ClosedTopologistsSineCurve ↦ (p : ℝ × ℝ).1) h
    exact absurd hx hx₁.1.ne'
  · have hx : (0 : ℝ) = x₂ := congrArg (fun p : ClosedTopologistsSineCurve ↦ (p : ℝ × ℝ).1) h
    exact absurd hx.symm hx₂.1.ne'
  · have hy : y₁ = y₂ := congrArg (fun p : ClosedTopologistsSineCurve ↦ (p : ℝ × ℝ).2) h
    exact congrArg Sum.inr (Subtype.ext hy)

private theorem sumToClosedSineCurve_bijective_comp (n : ℕ) :
    Bijective (fun s : C(StdSimplex ℝ (Fin (n + 1)), Ioc (0 : ℝ) 1 ⊕ Icc (-1 : ℝ) 1) ↦
      sumToClosedSineCurve.comp s) := by
  refine ⟨fun s₁ s₂ h ↦ ContinuousMap.ext fun t ↦
      sumToClosedSineCurve_injective (ContinuousMap.congr_fun h t), fun σ ↦ ?_⟩
  let v₀ : StdSimplex ℝ (Fin (n + 1)) := StdSimplex.single 0
  have hjoined : ∀ t : StdSimplex ℝ (Fin (n + 1)), Joined (σ v₀) (σ t) := fun t ↦
    (PathConnectedSpace.joined v₀ t).map σ.continuous
  have hiff : ∀ t, (σ t : ℝ × ℝ).1 = 0 ↔ (σ v₀ : ℝ × ℝ).1 = 0 := fun t ↦
    ((ClosedTopologistsSineCurve.joined_iff (σ v₀) (σ t)).1 (hjoined t)).symm
  by_cases h0 : (σ v₀ : ℝ × ℝ).1 = 0
  · have hmem : ∀ t, (σ t : ℝ × ℝ).2 ∈ Icc (-1 : ℝ) 1 := fun t ↦ by
      have ht0 : (σ t : ℝ × ℝ).1 = 0 := (hiff t).2 h0
      rcases (σ t).property with hgr | ⟨-, hy⟩
      · exact absurd ht0 (SineCurves.of_mem_graph hgr).1.1.ne'
      · exact hy
    refine ⟨⟨fun t ↦ Sum.inr ⟨(σ t : ℝ × ℝ).2, hmem t⟩,
      continuous_inr.comp
        ((continuous_snd.comp (continuous_subtypeVal.comp σ.continuous)).subtype_mk hmem)⟩, ?_⟩
    ext t
    · exact ((hiff t).2 h0).symm
    · rfl
  · have hgr : ∀ t, (σ t : ℝ × ℝ) ∈ SineCurves.graph := fun t ↦ by
      have htne : (σ t : ℝ × ℝ).1 ≠ 0 := fun ht0 ↦ h0 ((hiff t).1 ht0)
      have htpos : 0 < (σ t : ℝ × ℝ).1 :=
        (ClosedTopologistsSineCurve.fst_nonneg (σ t).property).lt_of_ne' htne
      exact ClosedTopologistsSineCurve.mem_graph_of_pos (σ t).property htpos
    have hmem : ∀ t, (σ t : ℝ × ℝ).1 ∈ Ioc (0 : ℝ) 1 := fun t ↦
      (SineCurves.of_mem_graph (hgr t)).1
    refine ⟨⟨fun t ↦ Sum.inl ⟨(σ t : ℝ × ℝ).1, hmem t⟩,
      continuous_inl.comp
        ((continuous_fst.comp (continuous_subtypeVal.comp σ.continuous)).subtype_mk hmem)⟩, ?_⟩
    ext t
    · rfl
    · exact (SineCurves.of_mem_graph (hgr t)).2.symm

/-- Linear equivalence between the singular homology of `(0, 1] ⊕ [-1, 1]` and that of the closed
topologist's sine curve in every degree. -/
private def closedSineCurveHomologyEquiv (n : ℕ) :
    SingularHomology ℤ (Ioc (0 : ℝ) 1 ⊕ Icc (-1 : ℝ) 1) n ≃ₗ[ℤ]
      SingularHomology ℤ ClosedTopologistsSineCurve n :=
  singularHomologyEquivOfBijectiveComp ℤ sumToClosedSineCurve
    sumToClosedSineCurve_bijective_comp n

private theorem instContractible_Ioc : ContractibleSpace (Ioc (0 : ℝ) 1) :=
  (convex_Ioc (0 : ℝ) 1).contractibleSpace ⟨1, by norm_num⟩

private theorem instContractible_Icc : ContractibleSpace (Icc (-1 : ℝ) 1) :=
  (convex_Icc (-1 : ℝ) 1).contractibleSpace ⟨0, by norm_num⟩

/-- The closed topologist's sine curve has finitely generated total homology. -/
theorem closedSineCurve_finitelyGeneratedHomologySpace :
    FinitelyGeneratedHomologySpace ClosedTopologistsSineCurve := by
  have : ContractibleSpace (Ioc (0 : ℝ) 1) := instContractible_Ioc
  have : ContractibleSpace (Icc (-1 : ℝ) 1) := instContractible_Icc
  have hsum : FinitelyGeneratedHomologySpace (Ioc (0 : ℝ) 1 ⊕ Icc (-1 : ℝ) 1) :=
    CWComplexes.sum_finitelyGeneratedHomology_iff.2
      ⟨contractible_finitelyGeneratedHomologySpace, contractible_finitelyGeneratedHomologySpace⟩
  obtain ⟨N, hN⟩ := hsum.bounded
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hN n hn
    exact (closedSineCurveHomologyEquiv n).toEquiv.symm.subsingleton
  · have := hsum.fg n
    exact Module.Finite.equiv (closedSineCurveHomologyEquiv n)

/-- The closed topologist's sine curve has torsion-free homology. -/
theorem closedSineCurve_torsionFreeHomologySpace :
    TorsionFreeHomologySpace ClosedTopologistsSineCurve := by
  have : ContractibleSpace (Ioc (0 : ℝ) 1) := instContractible_Ioc
  have : ContractibleSpace (Icc (-1 : ℝ) 1) := instContractible_Icc
  have hsum : TorsionFreeHomologySpace (Ioc (0 : ℝ) 1 ⊕ Icc (-1 : ℝ) 1) :=
    CWComplexes.sum_torsionFreeHomology_iff.2
      ⟨contractible_torsionFreeHomologySpace, contractible_torsionFreeHomologySpace⟩
  refine ⟨fun n x k hk hx ↦ ?_⟩
  let e := (closedSineCurveHomologyEquiv n).symm
  apply e.injective
  rw [map_zero]
  exact hsum.out n (e x) k hk (by rw [← map_nsmul, hx, map_zero])

/-- The closed topologist's sine curve has trivial first homology. -/
theorem closedSineCurve_trivialFirstHomologySpace :
    TrivialFirstHomologySpace ClosedTopologistsSineCurve := by
  have : ContractibleSpace (Ioc (0 : ℝ) 1) := instContractible_Ioc
  have : ContractibleSpace (Icc (-1 : ℝ) 1) := instContractible_Icc
  have hsum : TrivialFirstHomologySpace (Ioc (0 : ℝ) 1 ⊕ Icc (-1 : ℝ) 1) :=
    CWComplexes.sum_trivialFirstHomology_iff.2
      ⟨contractible_trivialFirstHomologySpace, contractible_trivialFirstHomologySpace⟩
  have := hsum.out
  exact ⟨(closedSineCurveHomologyEquiv 1).toEquiv.symm.subsingleton⟩

end TopologyByExample.SatW1SineCurve
