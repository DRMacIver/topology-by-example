/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlexandroffPlank
public import TopologyByExample.Spaces.RigidBouquetPlane
public import TopologyByExample.Spaces.SparseTwin052
public import TopologyByExample.Theorems.BinaryHomology
public import TopologyByExample.Theorems.CountableMapsPairs
public import TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.HomotopyMoreLong
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import all TopologyByExample.Theorems.PolishSpacesAtlasV3

/-!
# `TopologyByExample.Theorems.LeafBundle002`

Sparse DAG bundle of 9 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CircleLocallyContractible
section _Consolidated_001

/-!
# The circle is locally contractible

Every point of the circle has a basis of open arcs, each homeomorphic to an open interval and
therefore contractible. The arcs come from the chart of the circle by the open embedding of the
real line, rotated to any prescribed point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample.SatV3

/-- Every point of the circle is the image of `0` under an open embedding of the real line. -/
theorem exists_isOpenEmbedding_real_circle (x : Circle) :
    ∃ e : ℝ → Circle, IsOpenEmbedding e ∧ e 0 = x := by
  obtain ⟨φ⟩ := Circle.nonempty_onePoint_real_homeomorph
  let c : Circle := x * (φ ((0 : ℝ) : OnePoint ℝ))⁻¹
  refine ⟨fun t ↦ c * φ ((t : ℝ) : OnePoint ℝ), ?_, by simp only [inv_mul_cancel_right, c]⟩
  exact (Homeomorph.mulLeft c).isOpenEmbedding.comp
    (φ.isOpenEmbedding.comp OnePoint.isOpenEmbedding_coe)

/-- The circle has a basis of open contractible neighbourhoods: images of small open intervals
under the open embeddings of the real line. -/
theorem circle_localContractible : LocalHomotopy.LocalContractible Circle := by
  intro x u hu
  obtain ⟨e, he, rfl⟩ := exists_isOpenEmbedding_real_circle x
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (he.continuous.continuousAt.preimage_mem_nhds hu)
  refine ⟨e '' ball 0 ε, he.isOpenMap.image_mem_nhds (ball_mem_nhds 0 hε),
    he.isOpenMap _ isOpen_ball, image_subset_iff.2 hball, ?_⟩
  have : ContractibleSpace (ball (0 : ℝ) ε) :=
    (convex_ball (0 : ℝ) ε).contractibleSpace ⟨0, mem_ball_self hε⟩
  exact (he.isEmbedding.homeomorphImage (ball (0 : ℝ) ε)).contractibleSpace_iff.1 this

end TopologyByExample.SatV3

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.ClosedSineCurveHomology
section _Consolidated_002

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

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CozeroTransfers
section _Consolidated_003

/-!
# Cozero complements in sums and products

An open summand inherits complements by restriction. For a product with a
separable factor, project a complement along that factor by taking countably
many sections through a dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CozeroComplementedSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem left [CozeroComplementedSpace (X ⊕ Y)] : CozeroComplementedSpace X := by
  refine ⟨fun U hu ↦ ?_⟩
  obtain ⟨f, hf, he⟩ := hu
  let g : X ⊕ Y → ℝ := Sum.elim f (fun _ ↦ 0)
  have cg : Continuous g := hf.sumElim continuous_const
  let W := {z | g z ≠ 0}
  have hw : IsCozero W := ⟨g, cg, by ext; simp [W]⟩
  have hwu : Sum.inl ⁻¹' W = U := by
    ext x
    have hx : f x = 0 ↔ x ∉ U := Set.ext_iff.mp he x
    exact (not_congr hx).trans not_not
  obtain ⟨V, hv, hd, hc⟩ := out _ hw
  refine ⟨_, hv.preimage continuous_inl, ?_, ?_⟩
  · rw [← hwu]
    exact hd.preimage _
  · rw [← hwu, ← preimage_union]
    exact fun x ↦ isOpenMap_inl.preimage_closure_subset_closure_preimage (hc (.inl x))

private theorem join {U : Set X} {V : Set Y} (hu : IsCozero U) (hv : IsCozero V) :
    IsCozero {p : X ⊕ Y | Sum.elim (· ∈ U) (· ∈ V) p} := by
  obtain ⟨f, hf, he⟩ := hu
  obtain ⟨g, hg, he'⟩ := hv
  refine ⟨Sum.elim f g, hf.sumElim hg, ?_⟩
  ext (x | y)
  · exact Set.ext_iff.mp he x
  · exact Set.ext_iff.mp he' y

/-- Cozero complements can be chosen separately on each summand. -/
theorem sum_iff :
    CozeroComplementedSpace (X ⊕ Y) ↔ CozeroComplementedSpace X ∧ CozeroComplementedSpace Y := by
  constructor
  · intro h
    have := (Homeomorph.cozeroComplementedSpace_iff (_root_.Homeomorph.sumComm X Y)).mp h
    exact ⟨left (Y := Y), left (Y := X)⟩
  · rintro ⟨hl, hr⟩
    refine ⟨fun U hu ↦ ?_⟩
    obtain ⟨A, ha, da, ca⟩ := hl.out _ (hu.preimage continuous_inl)
    obtain ⟨B, hb, db, cb⟩ := hr.out _ (hu.preimage continuous_inr)
    refine ⟨_, join ha hb, ?_, ?_⟩
    · apply disjoint_left.mpr
      rintro (x | y)
      · exact fun h k ↦ disjoint_left.mp da h k
      · exact fun h k ↦ disjoint_left.mp db h k
    · rintro (x | y)
      · exact continuous_inl.closure_preimage_subset _ (ca x)
      · exact continuous_inr.closure_preimage_subset _ (cb y)

/-- Project a cozero set along a nonempty separable factor by taking countably many sections. -/
theorem projection [Nonempty Y] [SeparableSpace Y] {V : Set (X × Y)} (hv : IsCozero V) :
    IsCozero (Prod.fst '' V) := by
  let F : ℕ → Set X := fun n ↦ (fun x ↦ (x, denseSeq Y n)) ⁻¹' V
  have he : Prod.fst '' V = ⋃₀ range F := by
    ext x
    constructor
    · rintro ⟨⟨x, y⟩, hp, rfl⟩
      obtain ⟨n, hn⟩ := (denseRange_denseSeq Y).exists_mem_open
        (hv.isOpen.preimage (continuous_const.prodMk continuous_id)) ⟨y, hp⟩
      exact mem_sUnion.mpr ⟨_, mem_range_self n, hn⟩
    · rintro ⟨_, ⟨n, rfl⟩, hn⟩
      exact ⟨(_, denseSeq Y n), hn, rfl⟩
  rw [he]
  refine isCozero_sUnion (countable_range F) ?_
  rintro _ ⟨n, rfl⟩
  exact hv.preimage (continuous_id.prodMk continuous_const)

/-- A cozero complement on the product projects to one on the first factor. -/
theorem fst [Nonempty Y] [SeparableSpace Y] (h : CozeroComplementedSpace (X × Y)) :
    CozeroComplementedSpace X := by
  refine ⟨fun U hu ↦ ?_⟩
  obtain ⟨V, hv, hd, hc⟩ := h.out _ (hu.preimage continuous_fst)
  refine ⟨_, projection hv, ?_, dense_iff_inter_open.mpr ?_⟩
  · apply disjoint_left.mpr
    rintro _ hx ⟨p, hp, rfl⟩
    exact disjoint_left.mp hd hx hp
  · rintro W hw ⟨x, hx⟩
    obtain ⟨y⟩ := ‹Nonempty Y›
    obtain ⟨p, hp, h'⟩ := hc.inter_open_nonempty _ (hw.preimage continuous_fst) ⟨(x, y), hx⟩
    exact ⟨p.1, hp, h'.imp_right fun hv ↦ ⟨p, hv, rfl⟩⟩

/-- The same argument applies to the second projection. -/
theorem snd [Nonempty X] [SeparableSpace X] (h : CozeroComplementedSpace (X × Y)) :
    CozeroComplementedSpace Y :=
  fst ((Homeomorph.cozeroComplementedSpace_iff (_root_.Homeomorph.prodComm X Y)).mp h)

end TopologyByExample.CozeroComplementedSpace

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CozeroWedge
section _Consolidated_004

/-!
# Obstructions to cozero complements

A nontrivial hyperconnected summand can leave a nonempty open set invisible to
all potential cozero complements. On a cone a cozero set can be extended up each
spine and a complement projected back to the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

open WedgeAt in
private theorem wedge_failure [PerfectlyNormalSpace X] [PreirreducibleSpace Y] [Nontrivial Y]
    (x : X) (y : Y) (hx : IsClosed ({x} : Set X)) (hy : IsClosed ({y} : Set Y))
    (hi : ¬ HasIsolatedPoint X) (h : CozeroComplementedSpace (WedgeAt X Y x y)) : False := by
  have hu : IsCozero ({x}ᶜ : Set X) := by
    unfold IsCozero
    rw [compl_compl]
    exact isZeroSet_of_closed_perfectlyNormal hx
  obtain ⟨V, hv, hd, hc⟩ := h.out _ (hu.preimage continuous_retractLeft)
  have hn : glue ∉ V := by
    intro hg
    apply hi
    refine ⟨x, ?_⟩
    have he : ({x} : Set X) = inl ⁻¹' V := by
      ext a
      constructor
      · rintro rfl
        simpa only [mem_preimage, inl_base] using hg
      · intro ha
        by_contra hax
        exact disjoint_left.mp hd (by simpa using hax) ha
    rw [he]
    exact hv.isOpen.preimage WedgeAt.continuous_inl
  obtain ⟨z, hz⟩ := exists_ne y
  have hop := isOpen_image_inr_of_notMem (x₀ := x) hy.isOpen_compl (by simp : y ∉ ({y}ᶜ : Set Y))
  obtain ⟨_, ⟨b, _, rfl⟩, hb⟩ := hc.inter_open_nonempty _ hop ⟨_, z, hz, rfl⟩
  have hb' : inr b ∈ V := hb.resolve_left (by simp)
  obtain ⟨f, hf, he⟩ := hv
  apply (Set.ext_iff.mp he _).mp _ hb'
  have hh := (PreirreducibleSpace.isPreirreducible_univ (X := Y)).image
    (f ∘ inr) (hf.comp WedgeAt.continuous_inr).continuousOn
  have eq := hh.subsingleton (mem_image_of_mem _ (mem_univ b)) (mem_image_of_mem _ (mem_univ y))
  simpa using eq.trans (by simpa using (Set.ext_iff.mp he _).mpr hn)

/-- An open punctured summand invisible to continuous real-valued functions obstructs
cozero complementation when the opposite basepoint is a non-isolated zero set. -/
theorem ClosedPointWedge.isolated_of_cozero [hx : HasClosedPoint X] [hy : HasClosedPoint Y]
    [PerfectlyNormalSpace X] [PreirreducibleSpace Y] [Nontrivial Y]
    (h : CozeroComplementedSpace (ClosedPointWedge X Y)) : HasIsolatedPoint X := by
  by_contra hi
  exact wedge_failure _ _ (isClosed_canonicalBasepoint hx) (isClosed_canonicalBasepoint hy) hi
    ((Homeomorph.cozeroComplementedSpace_iff equivWedgeAt).mp h)

namespace UniformCone

/-- A cozero complement on a cone projects to one on its base. -/
theorem cozero_base (h : CozeroComplementedSpace (UniformCone X)) :
    CozeroComplementedSpace X := by
  refine ⟨fun U hu ↦ ?_⟩
  obtain ⟨f, hf, he⟩ := hu
  let g : UniformCone X → ℝ
    | none => 0
    | some p => min |f p.1| p.2.val
  have cg : Continuous g := by
    rw [continuous_def]
    intro S hs
    apply (isOpen_iff _).mpr
    refine ⟨hs.preimage (((hf.comp continuous_fst).abs).min
      (continuous_subtypeVal.comp continuous_snd)), ?_⟩
    intro hzero
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hs 0 hzero
    refine ⟨ε, hε, fun p hp ↦ hball ?_⟩
    change dist (min |f p.1| p.2.val) 0 < ε
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (le_min (abs_nonneg _) p.2.property.1.le)]
    exact (min_le_right _ _).trans_lt hp
  let W := {z | g z ≠ 0}
  have hw : IsCozero W := ⟨g, cg, by ext; simp [W]⟩
  have hi (p : X × ConeHeight) : of p ∈ W ↔ p.1 ∈ U := by
    have h0 : f p.1 = 0 ↔ p.1 ∉ U := Set.ext_iff.mp he p.1
    change min |f p.1| p.2.val ≠ 0 ↔ _
    constructor
    · intro hn
      by_contra hc
      apply hn
      rw [h0.mpr hc, abs_zero, min_eq_left p.2.property.1.le]
    · intro hp
      exact (lt_min (abs_pos.mpr (mt h0.mp (not_not.mpr hp))) p.2.property.1).ne'
  obtain ⟨V, hv, hd, hc⟩ := h.out _ hw
  have : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
  refine ⟨_, CozeroComplementedSpace.projection (hv.preimage continuous_of), ?_,
    dense_iff_inter_open.mpr ?_⟩
  · apply disjoint_left.mpr
    rintro _ hx ⟨p, hp, rfl⟩
    exact disjoint_left.mp hd ((hi p).mpr hx) hp
  · rintro A ha ⟨x, hx⟩
    obtain ⟨_, ⟨p, hp, rfl⟩, he'⟩ := hc.inter_open_nonempty _
      (isOpen_image_of (ha.preimage (continuous_fst (Y := ConeHeight))))
      ⟨_, (x, ⟨1, zero_lt_one, le_rfl⟩), hx, rfl⟩
    exact ⟨p.1, hp, he'.imp (hi p).mp fun hp ↦ ⟨p, hp, rfl⟩⟩

end UniformCone

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.HomotopyMoreLocal
section _Consolidated_005

/-!
# Semilocal simple connectedness and the Warsaw circle

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.HomotopyMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

attribute [local instance] UnitInterval.pathConnectedSpace

private theorem scalar {x : X} (p : Path x x) {f : range p → ℝ}
    (hc : Continuous f) (hi : Injective f) : p.Homotopic (.refl x) := by
  have : CompactSpace (range p) := isCompact_iff_compactSpace.mp (isCompact_range p.continuous)
  have : PathConnectedSpace (range p) := isPathConnected_iff_pathConnectedSpace.mp
    (isPathConnected_range p.continuous)
  have h := (hc.isClosedEmbedding hi).isEmbedding.toHomeomorph
  exact inside (s := range p) p (h.contractibleSpace_iff.mpr
    ((isPreconnected_range hc).convex.contractibleSpace (range_nonempty _))) mem_range_self

private theorem project {x : X} (p : Path x x) {f : X → ℝ}
    (hc : Continuous f) (hi : ∀ s t, f (p s) = f (p t) → p s = p t) :
    p.Homotopic (.refl x) := by
  apply scalar p (hc.comp continuous_subtypeVal)
  rintro ⟨_, ⟨s, rfl⟩⟩ ⟨_, ⟨t, rfl⟩⟩ he
  exact Subtype.ext (hi s t he)

private theorem joinedAt {x : X} (p : Path x x) (t : I) : Joined x (p t) := by
  simpa only [p.source] using (PathConnectedSpace.joined (0 : I) t).map p.continuous

private theorem constant {x : X} (p : Path x x) (h : ∀ t, p t = x) :
    p.Homotopic (.refl x) := by
  have he : p = .refl x := Path.ext (funext h)
  rw [he]

open LocalHomotopy

/-- The compact first projection of a loop is finite and connected. -/
theorem cocountable : SemiSimple (CocountableTopology ℝ × WithTopology Bool ⊤) := by
  intro x
  refine ⟨univ, univ_mem, fun p _ ↦ ?_⟩
  let S : Set (CocountableTopology ℝ × WithTopology Bool ⊤) := {x.1} ×ˢ univ
  have ht := CocountableTopology.isCompact_iff_finite.mp (isCompact_range p.continuous.fst)
  have he : ∀ t, (p t).1 = x.1 := by
    let T := {t : I | (p t).1 = x.1}
    have hc : IsClopen T := by
      refine ⟨isClosed_singleton.preimage p.continuous.fst, isClosed_compl_iff.mp ?_⟩
      have h : Tᶜ = (fun t ↦ (p t).1) ⁻¹' (range (fun t ↦ (p t).1) \ {x.1}) :=
        Set.ext fun t ↦ ⟨fun h ↦ ⟨mem_range_self t, h⟩, fun h ↦ h.2⟩
      rw [h]
      exact (ht.sdiff (t := {x.1})).isClosed.preimage p.continuous.fst
    exact fun t ↦ (show t ∈ T from (hc.eq_univ ⟨0, by simp [T]⟩).symm ▸ mem_univ t)
  have hh : HasFocalPoint S := by
    refine ⟨⟨⟨x, rfl, mem_univ _⟩, fun y ↦ IsInducing.subtypeVal.specializes_iff.mp ?_⟩⟩
    have hu : y.val.1 = x.1 := y.property.1
    have hi : IndiscreteTopology (WithTopology Bool ⊤) := inferInstance
    exact (show y.val.1 ⤳ x.1 by rw [hu]).prod
      (show y.val.2 ⤳ x.2 from specializes_iff_forall_open.mpr (by
        intro U ho hx
        rcases (IndiscreteTopology.isOpen_iff _).mp ho with rfl | rfl
        · exact hx.elim
        exact mem_univ _))
  refine inside (s := S) p HasFocalPoint.contractible fun t ↦ ⟨?_, mem_univ _⟩
  exact he t

/-- A closed upper ray in a single sheet is a contractible neighbourhood. -/
theorem rightProduct : SemiSimple (WithUpper ℝ × WithDiscreteTopology ℝ) := by
  intro x
  obtain ⟨a, ha⟩ : ∃ a : WithUpper ℝ, a < x.1 := exists_lt (show ℝ from x.1)
  let S := Ici a ×ˢ ({x.2} : Set (WithDiscreteTopology ℝ))
  have h : HasFocalPoint S := by
    refine ⟨⟨⟨(a,x.2), self_mem_Ici, rfl⟩, fun y ↦ IsInducing.subtypeVal.specializes_iff.mp ?_⟩⟩
    exact (IsUpper.specializes_iff.mpr (show a ≤ y.val.1 from y.property.1)).prod
      (show y.val.2 ⤳ x.2 by rw [show y.val.2 = x.2 from y.property.2])
  refine ⟨S, ?_, fun p hp ↦ inside (s := S) p HasFocalPoint.contractible hp⟩
  exact prod_mem_nhds (mem_of_superset (isOpen_Ioi.mem_nhds ha) Ioi_subset_Ici_self)
    ((isOpen_discrete _).mem_nhds rfl)

open AlexandroffPlank in
/-- A loop stays over one ordinal, where its second coordinate separates points. -/
theorem plank : SemiSimple AlexandroffPlank := by
  intro x
  refine ⟨univ, univ_mem, fun p _ ↦ ?_⟩
  have := totallyDisconnectedSpace_onePoint
  have h := isTotallyDisconnected_of_totallyDisconnectedSpace _
    _ (Subset.refl _) (isPreconnected_range (continuous_toP.comp p.continuous).fst)
  apply project p (continuous_subtypeVal.comp continuous_toP.snd)
  intro s t he
  exact (show Injective toP from fun _ _ h ↦ h) (Prod.ext
    (h (mem_range_self s) (mem_range_self t)) (Subtype.ext he))

open RealsCocountablePoint in
/-- The added point is separated from the open real subspace by paths. -/
theorem added : SemiSimple RealsCocountablePoint := by
  intro x
  refine ⟨univ, univ_mem, fun p _ ↦ ?_⟩
  rcases eq_infty_or_exists x with rfl | ⟨r, rfl⟩
  · apply constant p
    intro t
    rcases eq_infty_or_exists (p t) with h | ⟨r, h⟩
    · exact h
    exact (infty_notMem_range (Joined.mem_of_isOpen_of_isSeqClosed isOpen_range_ofReal
      isSeqClosed_range_ofReal (joinedAt p t).symm ⟨r,h.symm⟩)).elim
  · exact inside (s := range ofReal) p
      (isOpenEmbedding_ofReal.isEmbedding.toHomeomorph.contractibleSpace_iff.mp inferInstance)
      fun t ↦ Joined.mem_of_isOpen_of_isSeqClosed isOpen_range_ofReal isSeqClosed_range_ofReal
        (joinedAt p t) (mem_range_self r)

open SineCurves in
private theorem sineLoop {S : Set (ℝ × ℝ)} {x : S} (p : Path x x)
    (hz : ∀ y ∈ S, 0 ≤ y.1) (hg : ∀ y ∈ S, 0 < y.1 → y ∈ SineCurves.graph)
    (hj : ∀ y : S, Joined x y → (x.val.1 = 0 ↔ y.val.1 = 0)) :
    p.Homotopic (.refl x) := by
  by_cases h : x.val.1 = 0
  · apply project p continuous_subtypeVal.snd
    intro s t he
    exact Subtype.ext (Prod.ext (((hj _ (joinedAt p s)).mp h).trans
      ((hj _ (joinedAt p t)).mp h).symm) he)
  have he (t) := (of_mem_graph (hg _ (p t).property (lt_of_le_of_ne
    (hz _ (p t).property) (fun e ↦ h ((hj _ (joinedAt p t)).mpr e.symm))))).2
  apply project p continuous_subtypeVal.fst
  intro s t hx
  change (p s).val.1 = (p t).val.1 at hx
  exact Subtype.ext (Prod.ext hx (by rw [he, he, hx]))

open TopologistsSineCurve in
/-- A loop lies in the graph or at the origin. -/
theorem sine : SemiSimple TopologistsSineCurve := fun x ↦ ⟨univ, univ_mem,
  fun p _ ↦ sineLoop p (fun _ ↦ fst_nonneg) (fun _ ↦ mem_graph_of_pos)
    (fun y ↦ (joined_iff x y).mp)⟩

open ClosedTopologistsSineCurve in
/-- A loop lies in the graph or on the limit segment. -/
theorem closedSine : SemiSimple ClosedTopologistsSineCurve := fun x ↦ ⟨univ, univ_mem,
  fun p _ ↦ sineLoop p (fun _ ↦ fst_nonneg) (fun _ ↦ mem_graph_of_pos)
    (fun y ↦ (joined_iff x y).mp)⟩

open AlexandroffDuplicate in
/-- The isolated outer points cannot occur in a loop on the inner circle. -/
theorem concentric : SemiSimple ConcentricCircles := by
  intro x
  induction x using AlexandroffDuplicate.induction with
  | outer z =>
    exact ⟨_, (isOpen_singleton_outer z).mem_nhds rfl, fun p hp ↦ constant p hp⟩
  | inner z =>
    obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
    let g : ℝ → Circle := ((Homeomorph.mulLeft (z / e (0 : ℝ))) ∘ e) ∘ OnePoint.some
    have hg : IsOpenEmbedding g := ((Homeomorph.mulLeft _).isOpenEmbedding.comp
      e.isOpenEmbedding).comp OnePoint.isOpenEmbedding_coe
    have hi : IsEmbedding (inner : Circle → ConcentricCircles) :=
      IsEmbedding.of_comp continuous_inner AlexandroffDuplicate.continuous_fst IsEmbedding.id
    have hz : z ∈ range g := ⟨0, by simp [g]⟩
    refine ⟨_, (isOpen_fst_preimage hg.isOpen_range).mem_nhds (show fst (inner z) ∈ _ from hz),
      fun p hp ↦ inside (s := range (inner ∘ g)) p
        ((hi.comp hg.isEmbedding).toHomeomorph.contractibleSpace_iff.mp inferInstance)
        (fun t ↦ ?_)⟩
    have ht := hp t
    change fst (p t) ∈ range g at ht
    obtain ⟨r, hr⟩ := ht
    refine ⟨r, ?_⟩
    simp only [comp_apply, hr]
    generalize he : p t = q
    induction q using AlexandroffDuplicate.induction with
    | inner => rfl
    | outer w =>
      have hc := ((isClopen_singleton_outer w).preimage p.continuous).eq_univ ⟨t, he⟩
      have h : p 0 = outer w := (show 0 ∈ p ⁻¹' {outer w} from hc.symm ▸ mem_univ _)
      exact (inner_ne_outer _ _ (p.source.symm.trans h)).elim

open Broom in
/-- Near the origin use the star of bristles. Elsewhere the slope of
a path stays constant. -/
theorem broom : SemiSimple InfiniteBroom := by
  intro x
  by_cases h : x.val.1 < 1/2
  · have hs : StarConvex ℝ (0 : ℝ × ℝ) bristles := by
      intro y hy a b ha hb hab
      obtain ⟨n, ⟨h1,h2⟩, h3⟩ := mem_bristles.mp hy
      rw [smul_zero, zero_add]
      exact mem_bristles.mpr ⟨n, ⟨mul_nonneg hb h1, (mul_le_of_le_one_right hb h2).trans
        (by linarith)⟩, by simp [h3, mul_assoc]⟩
    let S := (Subtype.val : InfiniteBroom → ℝ × ℝ) ⁻¹' bristles
    have he : Subtype.val '' S = bristles := by
      exact Subset.antisymm (image_preimage_subset _ _) fun y hy ↦
        ⟨⟨y, .inl hy⟩, hy, rfl⟩
    have hc : ContractibleSpace S :=
      (IsEmbedding.subtypeVal.homeomorphImage S).contractibleSpace_iff.mpr
        (he.symm ▸ hs.contractibleSpace ⟨_, zero_mem_bristles⟩)
    refine ⟨S, mem_of_superset ((isOpen_lt (continuous_subtypeVal.fst)
      continuous_const).mem_nhds h) ?_, fun p hp ↦ inside p hc hp⟩
    intro y hy
    exact y.property.resolve_right fun h' ↦ (show y.val.1 < 1/2 from hy).not_ge h'.1.1.le
  · refine ⟨_, (isOpen_lt continuous_const continuous_subtypeVal.fst).mem_nhds
      (show 0 < x.val.1 by linarith), fun p hp ↦ ?_⟩
    have ho (t) : 0 < (p t).val.1 := hp t
    let s (t) := (p t).val.2 / (p t).val.1
    have hs : Continuous s := (continuous_subtypeVal.comp p.continuous).snd.div
      (continuous_subtypeVal.comp p.continuous).fst (fun t ↦ (ho t).ne')
    have ht : (range s).Countable := by
      refine ((countable_range (fun n : ℕ ↦ 1 / ((n : ℝ) + 1))).insert 0).mono ?_
      rintro _ ⟨t, rfl⟩
      rcases (p t).property with h | h
      · obtain ⟨n, _, he⟩ := mem_bristles.mp h
        exact .inr ⟨n, by simp [s, he, (ho t).ne']⟩
      exact .inl (by simp only [show (p t).val.2 = 0 from h.2, zero_div, s])
    have he := ht.isTotallyDisconnected _ (Subset.refl _) (isPreconnected_range hs)
    apply project p continuous_subtypeVal.fst
    intro a b h
    change (p a).val.1 = (p b).val.1 at h
    have hz := he (mem_range_self a) (mem_range_self b)
    unfold s at hz
    rw [h] at hz
    exact Subtype.ext (Prod.ext h ((div_left_inj₀ (ho b).ne').mp hz))

open NestedRectangles

private noncomputable def level (p : NestedRectangles) : ℝ :=
  max |p.val.1| (|p.val.2| / (|p.val.2| + 1))

private theorem cont_level : Continuous level :=
  continuous_subtypeVal.fst.abs.max (continuous_subtypeVal.snd.abs.div
    (continuous_subtypeVal.snd.abs.add continuous_const) fun _ ↦ by positivity)

private theorem levels (p : NestedRectangles) : level p ∈ widths := by
  have hp := (Set.ext_iff.mp nestedRectangles_eq p.val).mp p.property
  simp only [mem_union, mem_ofPred_eq] at hp
  rcases hp with ⟨hx, hy⟩ | ⟨⟨n, hn⟩, hy⟩
  · unfold level
    rw [max_eq_left ((div_le_iff₀ (show 0 < |p.val.2|+1 by positivity)).mpr (by nlinarith))]
    exact hx
  · unfold level
    rw [max_eq_right ((le_div_iff₀ (show 0 < |p.val.2|+1 by positivity)).mpr hy), ← hn]
    exact .inr ⟨n, by unfold halfWidth; ring⟩

private theorem corner {a b c d r : ℝ} (hab : max |a| |b| = r) (hcd : max |c| |d| = r)
    (ha : -r < a) (hb : -r < b) (hc : -r < c) (hd : -r < d) (he : a - b = c - d) :
    a = c ∧ b = d := by
  have h (x y : ℝ) (hx : -r < x) (hy : -r < y) (hz : max |x| |y| = r) :
      max x y = r := by
    rw [abs_eq_max_neg, abs_eq_max_neg] at hz
    exact le_antisymm (max_le ((le_max_left x (-x)).trans ((le_max_left _ _).trans hz.le))
      ((le_max_left y (-y)).trans ((le_max_right _ _).trans hz.le)))
      (le_of_not_gt (fun h ↦ by
        have := max_lt (max_lt (max_lt_iff.mp h).1 (by linarith : -x < r))
          (max_lt (max_lt_iff.mp h).2 (by linarith : -y < r))
        exact this.ne hz))
  have h₁ := h a b ha hb hab
  have h₂ := h c d hc hd hcd
  rcases max_choice a b with h₃ | h₃ <;> rcases max_choice c d with h₄ | h₄ <;>
    constructor <;> linarith [le_max_left a b, le_max_right a b, le_max_left c d, le_max_right c d]

/-- Compress the vertical coordinate to make the rectangles squares.
A loop in a small neighbourhood sees just two adjacent sides of one square. -/
theorem nested : SemiSimple NestedRectangles := by
  intro x
  let y (t : ℝ) := t / (|t| + 1)
  have hy : Continuous y := continuous_id.div (continuous_abs.add continuous_const)
    (fun t ↦ by positivity)
  have he (t : ℝ) : |y t| = |t| / (|t|+1) := by
    rw [show y t = _ from rfl, abs_div, abs_of_pos (show 0 < |t| + 1 by positivity)]
  have hi : Injective y := by
    intro a b h
    have h' := congrArg abs h
    rw [he, he] at h'
    have heq : |a| = |b| := by
      have := (div_eq_div_iff (by positivity) (by positivity)).mp h'
      nlinarith
    unfold y at h
    rw [heq] at h
    exact (div_left_inj₀ (by positivity)).mp h
  have hp : 0 < level x := by
    rcases levels x with h | ⟨n, h⟩
    · exact h.symm ▸ one_pos
    exact h ▸ halfWidth_pos n
  have flip (a : ℝ) : ∃ b : ℝ, |b| = 1 ∧ 0 ≤ b*a := by
    rcases le_total 0 a with h | h
    · exact ⟨1, by simp only [abs_one], by simpa only [one_mul]⟩
    exact ⟨-1, by simp, by simpa⟩
  obtain ⟨s, hs, hs'⟩ := flip x.val.1
  obtain ⟨t, ht, ht'⟩ := flip (y x.val.2)
  let A (z : NestedRectangles) := s * z.val.1
  let B (z : NestedRectangles) := t * y z.val.2
  have ha : Continuous A := continuous_const.mul continuous_subtypeVal.fst
  have hb : Continuous B := continuous_const.mul (hy.comp continuous_subtypeVal.snd)
  refine ⟨_, ((isOpen_lt cont_level.neg ha).inter (isOpen_lt cont_level.neg hb)).mem_nhds
    (show -level x < A x ∧ -level x < B x from ⟨by exact (neg_lt_zero.mpr hp).trans_le hs',
      (neg_lt_zero.mpr hp).trans_le ht'⟩), fun p h ↦ ?_⟩
  have hl := countable_widths.isTotallyDisconnected _ (range_subset_iff.mpr
    fun u ↦ levels (p u)) (isPreconnected_range (cont_level.comp p.continuous))
  have hm (u) : max |A (p u)| |B (p u)| = level (p u) := by
    simp only [abs_mul, hs, one_mul, ht, he, level, A, B]
  apply project p (ha.sub hb)
  intro u v huv
  have h' : level (p v) = level (p u) := hl (mem_range_self _) (mem_range_self _)
  have hv : -level (p u) < A (p v) ∧ -level (p u) < B (p v) := by rw [← h']; exact h v
  obtain ⟨h₁,h₂⟩ := corner (hm u) ((hm v).trans h') (h u).1 (h u).2 hv.1 hv.2 huv
  exact Subtype.ext (Prod.ext (mul_left_cancel₀ (show s ≠ 0 by intro h; simp [h] at hs) h₁)
    (hi (mul_left_cancel₀ (show t ≠ 0 by intro h; simp only [h, abs_zero, zero_ne_one] at ht) h₂)))

open SineCurves

private def number (p : ℝ × ℝ) : ℝ := 2*p.1 + (2*p.1 - 1)*(p.2+2)

private theorem number_inj : InjOn number warsawArc := by
  rintro ⟨x,y⟩ hx ⟨u,v⟩ hu h
  simp only [warsawArc, mem_union, mem_prod, mem_singleton_iff, mem_Icc] at hx hu
  simp only [number] at h
  rcases hx with (⟨rfl,_,_⟩ | ⟨⟨_,_⟩,rfl⟩) | ⟨rfl,_,_⟩ <;>
    rcases hu with (⟨rfl,_,_⟩ | ⟨⟨_,_⟩,rfl⟩) | ⟨rfl,_,_⟩ <;>
    apply Prod.ext <;> dsimp <;> linarith

private theorem number_le {p : ℝ × ℝ} (h : p ∈ warsawArc) :
    number p ≤ 4 + Real.sin 1 := by
  obtain ⟨x,y⟩ := p
  simp only [warsawArc, mem_union, mem_prod, mem_singleton_iff, mem_Icc] at h
  rcases h with (⟨rfl,_,_⟩ | ⟨⟨_,_⟩,rfl⟩) | ⟨rfl,_,_⟩ <;>
    simp only [number] <;> linarith [Real.neg_one_le_sin 1]

private theorem number_agree {p : ℝ × ℝ} (ha : p ∈ warsawArc)
    (hg : p ∈ SineCurves.graph) : number p = 5 + Real.sin 1 - p.1 := by
  obtain ⟨⟨hx,_⟩, hy⟩ := of_mem_graph hg
  simp only [warsawArc, mem_union, mem_prod, mem_singleton_iff, mem_Icc] at ha
  have := Real.neg_one_le_sin p.1⁻¹
  rcases ha with (⟨h, _⟩ | ⟨_, h⟩) | ⟨h,_⟩
  · linarith
  · linarith
  simp only [number, hy, h, inv_one]
  ring

/-- Every loop misses a tail of the graph, so its image embeds in
the real line by parametrizing the remaining arc. -/
theorem warsaw : SimplyConnectedSpace WarsawCircle := by
  classical
  refine simply_connected_iff_loops_nullhomotopic.mpr ⟨inferInstance, fun x p ↦ ?_⟩
  obtain ⟨d, hd, _, ht⟩ := PolishSpaces.warsawCircle_path_misses_tail p.toContinuousMap
  let z (q : range p) := q.val.val
  have hz : Continuous z := continuous_subtypeVal.comp continuous_subtypeVal
  have hi : Injective z := Subtype.val_injective.comp Subtype.val_injective
  let A := z ⁻¹' warsawArc
  let B := z ⁻¹' closedSineCurve ∩ {q | d ≤ (z q).1}
  have ha : IsClosed A := (((isClosed_singleton.prod isClosed_Icc).union
    (isClosed_Icc.prod isClosed_singleton)).union
      (isClosed_singleton.prod isClosed_Icc)).preimage hz
  have hb : IsClosed B := (isClosed_closedSineCurve.preimage hz).inter
    (isClosed_le continuous_const hz.fst)
  have hg (q : range p) (h : q ∈ B) : z q ∈ SineCurves.graph := by
    refine h.1.resolve_right fun ht ↦ ?_
    exact (hd.trans_le h.2).ne' ht.1
  have he : A ∪ B = univ := by
    apply eq_univ_of_forall
    rintro ⟨_, ⟨t,rfl⟩⟩
    rcases (Set.ext_iff.mp WarsawCircle.warsawCircle_eq (p t).val).mp (p t).property with h | h
    · obtain ⟨⟨h₁,_⟩, h₂⟩ := of_mem_graph h
      have hh : -3/2 < (p t).val.2 := by rw [h₂]; linarith [Real.neg_one_le_sin (p t).val.1⁻¹]
      exact .inr ⟨.inl h, le_of_not_gt fun k ↦ ht t ⟨h₁,k,hh⟩⟩
    exact .inl h
  let f (q : range p) := if q ∈ A then number (z q) else 5 + Real.sin 1 - (z q).1
  have hb' (q) (h : q ∈ B) : f q = 5 + Real.sin 1 - (z q).1 := by
    unfold f
    split
    · exact number_agree (by assumption) (hg _ h)
    rfl
  have hf : Continuous f := by
    rw [← continuousOn_univ, ← he, continuousOn_union_iff_of_isClosed ha hb]
    exact ⟨(show Continuous fun q ↦ number (z q) by unfold number; fun_prop).continuousOn.congr
      (fun _ h ↦ ite_eq_left h), (continuous_const.sub hz.fst).continuousOn.congr hb'⟩
  have hlt (q) (h : q ∉ A) : 4 + Real.sin 1 < f q := by
    have h' := (show q ∈ A ∪ B from he.symm ▸ mem_univ _).resolve_left h
    obtain ⟨⟨_, hx⟩,hy⟩ := of_mem_graph (hg _ h')
    rw [hb' q h']
    rcases hx.lt_or_eq with hx | hx
    · linarith
    rw [hx, inv_one] at hy
    exact (h (.inr ⟨hx, by rw [hy]; exact ⟨by linarith [Real.neg_one_le_sin 1], le_rfl⟩⟩)).elim
  apply scalar p hf
  intro q r h
  by_cases hq : q ∈ A
  · rw [show f q = number (z q) from ite_eq_left hq] at h
    by_cases hr : r ∈ A
    · rw [show f r = number (z r) from ite_eq_left hr] at h
      exact hi (number_inj hq hr h)
    exact ((hlt _ hr).not_ge (h ▸ number_le hq)).elim
  by_cases hr : r ∈ A
  · rw [show f r = number (z r) from ite_eq_left hr] at h
    exact ((hlt _ hq).not_ge (h.symm ▸ number_le hr)).elim
  obtain ⟨_, h₁⟩ := of_mem_graph (hg q ((show q ∈ A ∪ B from he.symm ▸ mem_univ _).resolve_left hq))
  obtain ⟨_, h₂⟩ := of_mem_graph (hg r ((show r ∈ A ∪ B from he.symm ▸ mem_univ _).resolve_left hr))
  simp only [f, ite_eq_right hq, ite_eq_right hr, sub_right_inj] at h
  exact hi (Prod.ext h (by rw [h₁,h₂,h]))

end TopologyByExample.HomotopyMore

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.KannanLimits
section _Consolidated_006

/-!
# A space with few self-maps and infinitely many limits of a sequence

Every point of a second copy of the Kannan–Rajagopalan–Hart space is made
a limit of the nonnegative roots of the first. Projection onto the first
copy constrains all continuous self-maps. The common sequence excludes
every finite bound on covering dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- In a T₁ space with covering dimension at most n, a sequence has at most
n + 1 different limits. -/
theorem limits_of_dimension {X : Type*} [TopologicalSpace X] [T1Space X] {n : ℕ}
    (h : CoveringDimLe X n) (v : ℕ → X) (p : Fin (n + 2) → X)
    (ht : ∀ i, Tendsto v atTop (𝓝 (p i))) : ¬ Function.Injective p := by
  intro hi
  let U : Fin (n + 2) → Set X := fun i ↦ (p '' {i}ᶜ)ᶜ
  have ho (i) : IsOpen (U i) := ((toFinite _).image p).isClosed.isOpen_compl
  have hu (i j) : p i ∈ U j ↔ i = j := by simp only [mem_compl_iff, hi.mem_set_image,
      mem_singleton_iff, Decidable.not_not, U]
  have hc : ⋃ i, U i = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases he : x ∈ range p
    · obtain ⟨i, rfl⟩ := he
      exact mem_iUnion.mpr ⟨i, (hu _ _).mpr rfl⟩
    exact mem_iUnion.mpr ⟨0, fun hm ↦ he (image_subset_range _ _ hm)⟩
  obtain ⟨V, hv, hs, he, hord⟩ := h _ U ho hc
  have hp (i) : p i ∈ V i := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (he.symm ▸ mem_univ (p i))
    exact (hu i j).mp (hs j hj) |>.symm ▸ hj
  have hall : ∀ᶠ k in atTop, ∀ i, v k ∈ V i :=
    eventually_all.mpr fun i ↦ (ht i) ((hv i).mem_nhds (hp i))
  obtain ⟨k, hk⟩ := hall.exists
  have hu' : {i | v k ∈ V i} = univ := eq_univ_of_forall hk
  simpa only [hu', ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin, add_le_add_iff_left,
      Nat.not_ofNat_le_one] using hord (v k)

namespace KannanLimits

open Kannan.Space

/-- Two copies of the Kannan–Rajagopalan–Hart space. -/
inductive Space
  | old (x : Kannan.Space)
  | extra (x : Kannan.Space)

open Space

instance : Countable Space := by
  let f : Space → Bool × Kannan.Space
    | old x => (false, x)
    | extra x => (true, x)
  exact Function.Injective.countable (f := f) (by
    intro a b h
    cases a <;> cases b <;> simp_all [f])

instance : Nontrivial Space := ⟨old top, extra top, by simp⟩

/-- The nonnegative roots in the first copy. -/
def roots (n : ℕ) : Space := old (pt n [])

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ IsOpen (extra ⁻¹' U) ∧
    ∀ x, extra x ∈ U → ∀ᶠ n in atTop, roots n ∈ U
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter U V hu hv := ⟨hu.1.inter hv.1, hu.2.1.inter hv.2.1,
    fun x h ↦ (hu.2.2 x h.1).and (hv.2.2 x h.2)⟩
  isOpen_sUnion U hu := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun V hv ↦ (hu V hv).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun V hv ↦ (hu V hv).2.1
    intro x h
    obtain ⟨V, hv, ht⟩ := mem_sUnion.mp h
    exact ((hu V hv).2.2 x ht).mono fun _ hm ↦ mem_sUnion.mpr ⟨_, hv, hm⟩

/-- Open sets meeting the second copy contain the tail of the roots. -/
theorem open_iff {U : Set Space} : IsOpen U ↔ IsOpen (old ⁻¹' U) ∧ IsOpen (extra ⁻¹' U) ∧
    ∀ x, extra x ∈ U → ∀ᶠ n in atTop, roots n ∈ U := Iff.rfl

private theorem continuous_old : Continuous old :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).1

private theorem continuous_extra : Continuous extra :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).2.1

instance : T1Space Space := by
  constructor
  intro p
  apply isOpen_compl_iff.mp
  apply open_iff.mpr
  refine ⟨?_, ?_, ?_⟩
  · cases p with
    | old x =>
      rw [show old ⁻¹' {old x}ᶜ = {x}ᶜ by ext z; simp]
      exact isOpen_compl_singleton
    | extra x =>
      rw [show old ⁻¹' {extra x}ᶜ = univ by ext z; simp]
      exact isOpen_univ
  · cases p with
    | extra x =>
      rw [show extra ⁻¹' {extra x}ᶜ = {x}ᶜ by ext z; simp]
      exact isOpen_compl_singleton
    | old x =>
      rw [show extra ⁻¹' {old x}ᶜ = univ by ext z; simp]
      exact isOpen_univ
  intro _ _
  have hi : Function.Injective roots := fun i j e ↦ by simpa only [roots, old.injEq, pt.injEq,
      Nat.cast_inj, and_true] using e
  have hf := ((finite_singleton p).preimage hi.injOn).compl_mem_cofinite
  rw [Nat.cofinite_eq_atTop] at hf
  exact hf

/-- Infinitely many different limits force unbounded covering dimension. -/
theorem not_finiteDimensional : ¬ FiniteDimensionalSpace Space := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  apply limits_of_dimension hn roots (fun i ↦ extra (pt (i.val : ℤ) []))
  · intro i
    exact tendsto_nhds.mpr fun _ ho hx ↦ (open_iff.mp ho).2.2 _ hx
  intro i j he
  exact Fin.ext (by exact_mod_cast (pt.inj (extra.inj he)).1)

/-- Collapse the second copy to the positive end of the first. -/
def project : Space → Kannan.Space
  | old x => x
  | extra _ => top

private theorem continuous_project : Continuous project := by
  apply continuous_def.mpr
  intro U hu
  refine open_iff.mpr ⟨hu, (show IsOpen ((fun _ : Kannan.Space ↦ top) ⁻¹' U) from
    hu.preimage continuous_const), ?_⟩
  intro x hx
  exact (tendsto_natCast_atTop_atTop.eventually ((Kannan.open_iff.mp hu).upper hx)).mono
    fun _ h ↦ h []

private theorem old_open : IsOpen (range old) := by
  apply open_iff.mpr
  simp [show extra ⁻¹' range old = ∅ by ext x; simp]

private theorem extra_trace {U : Set Kannan.Space} (hu : IsOpen U) :
    IsOpen (range old ∪ extra '' U) := by
  refine open_iff.mpr ⟨?_, ?_, fun _ _ ↦ Eventually.of_forall fun n ↦
    .inl (mem_range_self _)⟩
  · rw [show old ⁻¹' (range old ∪ extra '' U) = univ by ext; simp]
    exact isOpen_univ
  rw [show extra ⁻¹' (range old ∪ extra '' U) = U by ext; simp]
  exact hu

private theorem classify {f : Kannan.Space → Space} (hf : Continuous f)
    {t : Kannan.Space} (he : ∀ x, project (f x) = t) :
    f = extra ∨ ∀ x, f x = f top := by
  have hc : IsClopen (f ⁻¹' range old) := by
    have he' : f ⁻¹' range old = f ⁻¹' {old t} := by
      ext x
      have h := he x
      cases h' : f x <;> simp_all [project]
    exact ⟨he'.symm ▸ (isClosed_singleton.preimage hf), old_open.preimage hf⟩
  rcases preconnectedSpace_iff_clopen.mp Kannan.connected _ hc with hem | hall
  · have hx (x) : ∃ y, f x = extra y := by
      cases h : f x with
      | extra y => exact ⟨y, rfl⟩
      | old y =>
        have : x ∈ f ⁻¹' range old := ⟨y, h.symm⟩
        simp only [hem, mem_empty_iff_false] at this
    choose g hg using hx
    have hg' : Continuous g := by
      apply continuous_def.mpr
      intro U hu
      rw [show g ⁻¹' U = f ⁻¹' (range old ∪ extra '' U) by ext z; simp [hg z]]
      exact (extra_trace hu).preimage hf
    rcases Kannan.rigid g hg' with h | ⟨y, hy⟩
    · exact .inl (funext fun x ↦ (hg x).trans (congrArg extra (congrFun h x)))
    exact .inr (fun x ↦ by rw [hg x, hg top, hy x, hy top])
  have hx (x) : f x = old t := by
    obtain ⟨y, hy⟩ := (show x ∈ f ⁻¹' range old from hall.symm ▸ mem_univ x)
    rw [← hy]
    have h := he x
    rw [← hy] at h
    exact congrArg old h
  exact .inr (fun x ↦ (hx x).trans (hx top).symm)

private theorem countable_from : Countable C(Kannan.Space, Space) := by
  have : Countable C(Kannan.Space, Kannan.Space) := CountableEndomorphisms.out
  let r : C(Kannan.Space, Space) → C(Kannan.Space, Kannan.Space) := fun f ↦
    ⟨project ∘ f, continuous_project.comp f.continuous⟩
  refine Function.Injective.countable (f := fun f ↦ (r f, f top, f bot)) ?_
  intro f g he
  obtain ⟨he, ht, hb⟩ := Prod.mk.inj he |>.imp_right Prod.mk.inj
  ext x
  rcases Kannan.rigid (r f) (r f).continuous with hi | ⟨t, hc⟩
  · by_cases hx : x = top
    · exact hx.symm ▸ ht
    have hf : project (f x) = x := congrFun hi x
    have hg : project (g x) = x := (DFunLike.congr_fun he.symm x).trans hf
    cases ef : f x <;> cases eg : g x <;> simp_all [project]
  have hg : ∀ y, project (g y) = t := fun y ↦ (DFunLike.congr_fun he.symm y).trans (hc y)
  rcases classify f.continuous hc with hf | hf <;>
    rcases classify g.continuous hg with hg | hg
  · simp only [hf, hg]
  · have h := (hb.trans (hg bot)).trans ht.symm
    simp only [hf, extra.injEq, reduceCtorEq] at h
  · have h := (hb.symm.trans (hf bot)).trans ht
    simp only [hg, extra.injEq, reduceCtorEq] at h
  exact (hf x).trans (ht.trans (hg x).symm)

/-- A map on the union is determined by its restrictions to the two copies. -/
theorem countableMaps : CountableEndomorphisms Space := by
  have := countable_from
  let r : C(Space, Space) → C(Kannan.Space, Space) × C(Kannan.Space, Space) := fun f ↦
    (⟨f ∘ old, f.continuous.comp continuous_old⟩,
     ⟨f ∘ extra, f.continuous.comp continuous_extra⟩)
  refine ⟨Function.Injective.countable (f := r) ?_⟩
  intro f g he
  ext x
  cases x with
  | old y => exact DFunLike.congr_fun (congrArg Prod.fst he) y
  | extra y => exact DFunLike.congr_fun (congrArg Prod.snd he) y

end KannanLimits

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.LocalMoreCircle
section _Consolidated_007

/-!
# Cutting the long circle

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore

open _root_.OnePoint Sum.Lex

private theorem compact_order {X Y : Type} [t : TopologicalSpace X] [CompactSpace X]
    [LinearOrder Y] [TopologicalSpace Y] [OrderTopology Y] (f : X → Y)
    (hf : Continuous f) (hi : Function.Injective f) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  let g : ULift.{0} X → Y := f ∘ ULift.down
  let := LinearOrder.lift' g (hi.comp ULift.down_injective)
  let : TopologicalSpace (ULift.{0} X) := Preorder.topology _
  have : OrderTopology (ULift.{0} X) := ⟨rfl⟩
  let e : X ≃ ULift.{0} X := Equiv.ulift.symm
  have hc : Continuous e := OrderTopology.continuous_iff.mpr fun a ↦
    (OrderTopology.continuous_iff.mp hf) (g a)
  let h := e.toHomeomorphOfContinuousOpen hc
    (hc.isClosedEmbedding e.injective |>.isEmbedding.isOpenMap_of_surjective e.surjective)
  exact (Homeomorph.linearlyOrderable_iff h).mpr ⟨inferInstance, inferInstance⟩

private abbrev L := OpenLongRay
private abbrev Y := WithTop L ⊕ₗ L

private def cut (a : L) : OnePoint L → Y :=
  OnePoint.rec (toLex (.inl ⊤)) fun x ↦
    if x < a then toLex (.inr x) else toLex (.inl ↑x)

private theorem inj (a : L) : Function.Injective (cut a) := by
  intro x y
  cases x <;> cases y <;> simp only [cut, OnePoint.rec]
  all_goals try split_ifs
  all_goals simp

private instance : TopologicalSpace Y := Preorder.topology Y
private instance : OrderTopology Y := ⟨rfl⟩

private theorem ordinary (a x : L) (h : x ≠ a) : ContinuousAt (cut a) ↑x := by
  rw [OnePoint.continuousAt_coe]
  rcases h.lt_or_gt with h | h
  · have hc : Continuous (fun y : L ↦ (toLex (.inr y) : Y)) := by
      rw [OrderTopology.continuous_iff]
      intro z
      obtain ⟨b | b, rfl⟩ := toLex.surjective z
      · simp [preimage]
      · simpa [preimage, Iio, Ioi] using
          And.intro (isOpen_Ioi (a := b)) (isOpen_Iio (a := b))
    apply hc.continuousAt.congr
    filter_upwards [Iio_mem_nhds h] with y hy
    exact (ite_eq_left (show y < a from hy)).symm
  · have hc : Continuous (fun y : L ↦ (toLex (.inl ↑y) : Y)) := by
      rw [OrderTopology.continuous_iff]
      intro z
      obtain ⟨b | b, rfl⟩ := toLex.surjective z
      · induction b using WithTop.recTopCoe with
        | top => simp [preimage]
        | coe b =>
          simpa [preimage, Iio, Ioi] using
            And.intro (isOpen_Ioi (a := b)) (isOpen_Iio (a := b))
      · simp only [preimage, mem_Ioi, toLex_lt_toLex, Sum.lex_inr_inl, ofPred_false, isOpen_empty,
          mem_Iio, sep, ofPred_true, isOpen_univ, and_self]
    apply hc.continuousAt.congr
    filter_upwards [Ioi_mem_nhds h] with y hy
    exact (ite_eq_right (show a < y from hy).not_gt).symm

private theorem endpoint (a : L) : ContinuousAt (cut a) ∞ := by
  change Tendsto (cut a) (𝓝 ∞) (𝓝 (toLex (.inl ⊤) : Y))
  rw [tendsto_order]
  constructor
  · intro z hz
    obtain ⟨b | b, rfl⟩ := toLex.surjective z
    swap
    · exact (not_inr_lt_inl hz).elim
    obtain ⟨b, rfl⟩ := WithTop.ne_top_iff_exists.mp (inl_lt_inl_iff.mp hz).ne
    filter_upwards [LongCircle.hasBasis_nhds_infty.mem_of_mem (i := (a, b)) trivial]
    rintro _ (⟨x, hx, rfl⟩ | rfl)
    · by_cases h : x < a
      · simp only [cut, OnePoint.rec, h, ↓reduceIte, toLex_lt_toLex, sep]
      · have h' : b < x := lt_of_not_ge fun he ↦ hx ⟨not_lt.mp h, he⟩
        simp only [cut, OnePoint.rec, h, ↓reduceIte, toLex_lt_toLex, Sum.lex_inl_inl,
            WithTop.coe_lt_coe, h']
    · exact hz
  · intro z hz
    obtain ⟨b | b, rfl⟩ := toLex.surjective z
    · exact (not_top_lt (inl_lt_inl_iff.mp hz)).elim
    filter_upwards [LongCircle.hasBasis_nhds_infty.mem_of_mem (i := (b, a)) trivial]
    rintro _ (⟨x, hx, rfl⟩ | rfl)
    · by_cases h : x < a
      · have h' : x < b := lt_of_not_ge fun he ↦ hx ⟨he, h.le⟩
        simp only [cut, OnePoint.rec, h, ↓reduceIte, toLex_lt_toLex, Sum.lex_inr_inr, h']
      · simp only [cut, OnePoint.rec, h, ↓reduceIte, toLex_lt_toLex, sep]
    · exact hz

/-- Remove an open interval from the long circle and put the upper tail
before the lower one, with infinity between them. -/
theorem circle : LocallyOrderableSpace (OnePoint OpenLongRay) := by
  constructor
  intro x
  cases x with
  | coe x =>
    have : LocallyOrderableSpace L := LocallyOrderableSpace.of_orderable
      ⟨inferInstance, inferInstance⟩
    exact LocallyOrderableSpace.image OnePoint.isOpenEmbedding_coe x
  | infty =>
    let a := OpenLongRay.r 0
    obtain ⟨b, hb⟩ := exists_lt a
    obtain ⟨c, hc⟩ := exists_gt a
    let S := (OnePoint.some '' Ioo b c)ᶜ
    have : CompactSpace S := isCompact_iff_compactSpace.mp
      (OnePoint.isOpenEmbedding_coe.isOpenMap _ isOpen_Ioo).isClosed_compl.isCompact
    refine ⟨S, mem_of_superset
      (LongCircle.hasBasis_nhds_infty.mem_of_mem (i := (b, c)) trivial) ?_,
      compact_order (cut a ∘ Subtype.val) ?_ ((inj _).comp Subtype.val_injective)⟩
    · rintro _ (⟨y, hy, rfl⟩ | rfl) ⟨z, hz, he⟩
      · obtain rfl := OnePoint.coe_injective he
        exact hy ⟨hz.1.le, hz.2.le⟩
      · cases he
    · apply continuous_iff_continuousAt.mpr
      rintro ⟨x, hx⟩
      refine ContinuousAt.comp ?_ continuous_subtypeVal.continuousAt
      cases x with
      | infty => exact endpoint a
      | coe x => exact ordinary a x (fun h ↦ hx ⟨a, ⟨hb, hc⟩, by rw [h]⟩)

end TopologyByExample.LocalMore

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.WedgeHomotopyAndBaireTransfers
section _Consolidated_008

/-!
# Closed-point wedge sums with an ultraconnected summand

Let `Y` be ultraconnected and `y₀` a closed point of `Y`. Then `y₀` lies in every nonempty
closed set of `Y`, so every open set of the wedge `X ∨ Y` that contains the glued point contains
the whole of `Y`. Consequently collapsing `Y` to the glued point is homotopic to the identity,
and `X` is homotopy equivalent to `X ∨ Y`. This transfers contractibility and simple connectedness.

Other facts about wedges proved here: a nontrivial ultraconnected summand with an isolated point
gives an isolated point of the wedge; wedges reflect acyclicity and asphericity (the summands are
retracts); and a closed-point wedge reflects the Baire property to a summand without isolated
points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology ContinuousMap

universe u v

namespace TopologyByExample.SatX2

namespace Wedge

open TopologyByExample.WedgeAt

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {x₀ : X} {y₀ : Y}

/-- In an ultraconnected space, a closed point lies in the closure of every point. -/
theorem mem_closure_of_closed [UltraconnectedSpace Y] (hy₀ : IsClosed ({y₀} : Set Y)) (y : Y) :
    y₀ ∈ closure ({y} : Set Y) := by
  obtain ⟨z, hz, hz'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty y y₀
  rw [hy₀.closure_eq, mem_singleton_iff] at hz'
  exact hz' ▸ hz

/-- In an ultraconnected space, an open set containing a closed point is everything. -/
theorem eq_univ_of_mem [UltraconnectedSpace Y] (hy₀ : IsClosed ({y₀} : Set Y)) {U : Set Y}
    (hU : IsOpen U) (h : y₀ ∈ U) : U = univ := by
  refine eq_univ_of_forall fun y ↦ ?_
  obtain ⟨z, hz, hzy⟩ := mem_closure_iff.mp (mem_closure_of_closed hy₀ y) U hU h
  rw [mem_singleton_iff] at hzy
  exact hzy ▸ hz

/-- An open set of the wedge containing the glued point contains the right summand. -/
theorem inr_mem_of_glue_mem [UltraconnectedSpace Y] (hy₀ : IsClosed ({y₀} : Set Y))
    {U : Set (WedgeAt X Y x₀ y₀)} (hU : IsOpen U) (h : (glue : WedgeAt X Y x₀ y₀) ∈ U)
    (y : Y) :
    inr y ∈ U := by
  have h1 : IsOpen (inr ⁻¹' U : Set Y) := hU.2
  have h2 : y₀ ∈ (inr ⁻¹' U : Set Y) := by simpa only [mem_preimage, inr_base] using h
  have := eq_univ_of_mem hy₀ h1 h2
  have h3 : y ∈ (inr ⁻¹' U : Set Y) := this ▸ mem_univ y
  exact h3

/-- Collapsing the right summand is the end of a homotopy from the identity. -/
def contraction [UltraconnectedSpace Y] (hy₀ : IsClosed ({y₀} : Set Y)) :
    Homotopy (ContinuousMap.id (WedgeAt X Y x₀ y₀))
      ((⟨inl, continuous_inl⟩ : C(X, WedgeAt X Y x₀ y₀)).comp
        ⟨retractLeft, continuous_retractLeft⟩) where
  toFun p := if p.1 = 1 then inl (retractLeft p.2) else p.2
  continuous_toFun := by
    rw [continuous_def]
    intro U hU
    have hV : IsOpen ((fun w : WedgeAt X Y x₀ y₀ ↦ inl (retractLeft w)) ⁻¹' U) :=
      hU.preimage ((TopologyByExample.WedgeAt.continuous_inl (X := X) (Y := Y) (x₀ := x₀)
        (y₀ := y₀)).comp continuous_retractLeft)
    have hVU : ((fun w : WedgeAt X Y x₀ y₀ ↦ inl (retractLeft w)) ⁻¹' U) ⊆ U := by
      intro w hw
      have hw' : inl (retractLeft w) ∈ U := hw
      have hs := range_inl_union_range_inr (X := X) (Y := Y) (x₀ := x₀) (y₀ := y₀)
      have hw2 : w ∈ range (inl : X → WedgeAt X Y x₀ y₀) ∪ range inr := by
        rw [hs]; trivial
      rcases hw2 with ⟨x, rfl⟩ | ⟨y, rfl⟩
      · simpa only [retractLeft_inl] using hw'
      · rw [retractLeft_inr, inl_base] at hw'
        exact inr_mem_of_glue_mem hy₀ hU hw' y
    have : (fun p : unitInterval × WedgeAt X Y x₀ y₀ ↦
        if p.1 = 1 then inl (retractLeft p.2) else p.2) ⁻¹' U =
        ({1}ᶜ ×ˢ U) ∪
          (univ ×ˢ ((fun w : WedgeAt X Y x₀ y₀ ↦ inl (retractLeft w)) ⁻¹' U)) := by
      ext ⟨t, w⟩
      by_cases ht : t = 1
      · simp only [ht, mem_preimage, ↓reduceIte, mem_union, mem_prod, mem_compl_iff,
          mem_singleton_iff, not_true_eq_false, false_and, mem_univ, true_and, false_or]
      · simp only [ht, ite_false, mem_preimage, mem_union, mem_prod, mem_compl_iff,
          mem_singleton_iff, not_false_eq_true, true_and, mem_univ]
        constructor
        · exact Or.inl
        · rintro (h | h)
          · exact h
          · exact hVU h
    rw [this]
    exact (isOpen_compl_singleton.prod hU).union (isOpen_univ.prod hV)
  map_zero_left w := by simp only [zero_ne_one, ↓reduceIte, id_apply]
  map_one_left w := by simp only [↓reduceIte, comp_apply, coe_mk]

/-- Collapsing an ultraconnected summand is a homotopy equivalence. -/
def homotopyEquivLeft [UltraconnectedSpace Y] (hy₀ : IsClosed ({y₀} : Set Y)) :
    X ≃ₕ WedgeAt X Y x₀ y₀ where
  toFun := ⟨inl, continuous_inl⟩
  invFun := ⟨retractLeft, continuous_retractLeft⟩
  left_inv := by
    have : (⟨retractLeft, continuous_retractLeft⟩ : C(WedgeAt X Y x₀ y₀, X)).comp
        ⟨inl, continuous_inl⟩ = ContinuousMap.id X :=
      ContinuousMap.ext fun x ↦ retractLeft_inl x
    rw [this]
  right_inv := ⟨(contraction hy₀).symm⟩

/-! ### Retracts and acyclicity -/

open CategoryTheory TopologyByExample.CWComplexes in
/-- A retract of an acyclic space is acyclic. -/
theorem acyclic_of_retract {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
    (i : C(A, B)) (r : C(B, A)) (h : Function.LeftInverse r i) (ht : AcyclicSpace B) :
    AcyclicSpace A := by
  have := ht.pathConnected
  refine ⟨h.surjective.pathConnectedSpace r.continuous, fun n hn ↦ ?_⟩
  have hs := ht.vanish n hn
  have hsplit : Function.LeftInverse (singularHomologyMap ℤ r n).hom
      (singularHomologyMap ℤ i n).hom := by
    intro x
    have he : r.comp i = ContinuousMap.id A := ContinuousMap.ext h
    have hf := singularHomologyMap_comp ℤ r i n
    rw [he, singularHomologyMap_id] at hf
    change (singularHomologyMap ℤ i n ≫ singularHomologyMap ℤ r n) x = x
    rw [← hf]
    rfl
  exact hsplit.injective.subsingleton

/-! ### Closed-point wedges -/

section ClosedPoint

open TopologyByExample.ClosedPointWedge

variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- If the right summand is ultraconnected, the left summand is homotopy equivalent to the
closed-point wedge. -/
def closedPointHomotopyEquiv [UltraconnectedSpace Y] : X ≃ₕ ClosedPointWedge X Y :=
  (homotopyEquivLeft (X := X) (x₀ := canonicalBasepoint hX)
    (isClosed_canonicalBasepoint hY)).trans (equivWedgeAt (X := X) (Y := Y)).symm.toHomotopyEquiv

/-- A closed-point wedge with an ultraconnected right summand is contractible if the left summand
is. -/
theorem contractible_wedge_of_ultraconnected [UltraconnectedSpace Y] [ContractibleSpace X] :
    ContractibleSpace (ClosedPointWedge X Y) :=
  (closedPointHomotopyEquiv (X := X) (Y := Y)).contractibleSpace_iff.mp inferInstance

/-- A closed-point wedge with an ultraconnected right summand is simply connected if the left
summand is. -/
theorem simplyConnected_wedge_of_ultraconnected [UltraconnectedSpace Y] [SimplyConnectedSpace X] :
    SimplyConnectedSpace (ClosedPointWedge X Y) :=
  (closedPointHomotopyEquiv (X := X) (Y := Y)).simplyConnectedSpace_iff.mp inferInstance

/-- A closed-point wedge with an ultraconnected right summand is simply connected only if the left
summand is. -/
theorem simplyConnected_left_of_wedge [UltraconnectedSpace Y]
    [SimplyConnectedSpace (ClosedPointWedge X Y)] : SimplyConnectedSpace X :=
  (closedPointHomotopyEquiv (X := X) (Y := Y)).simplyConnectedSpace_iff.mpr inferInstance

/-- The left summand is a retract of the closed-point wedge. -/
theorem exists_retract_left :
    ∃ (i : C(X, ClosedPointWedge X Y)) (r : C(ClosedPointWedge X Y, X)), ∀ x, r (i x) = x := by
  refine ⟨(equivWedgeAt (X := X) (Y := Y)).symm.toContinuousMap.comp
      (⟨WedgeAt.inl, WedgeAt.continuous_inl⟩ : C(X, WedgeAt X Y (canonicalBasepoint hX)
        (canonicalBasepoint hY))),
    (⟨WedgeAt.retractLeft, WedgeAt.continuous_retractLeft⟩ :
      C(WedgeAt X Y (canonicalBasepoint hX) (canonicalBasepoint hY), X)).comp
      (equivWedgeAt (X := X) (Y := Y)).toContinuousMap,
    fun x ↦ ?_⟩
  simp only [comp_apply, coe_mk, Homeomorph.coe_toContinuousMap, Homeomorph.apply_symm_apply,
      retractLeft_inl]

/-- The right summand is a retract of the closed-point wedge. -/
theorem exists_retract_right :
    ∃ (i : C(Y, ClosedPointWedge X Y)) (r : C(ClosedPointWedge X Y, Y)), ∀ y, r (i y) = y := by
  refine ⟨(equivWedgeAt (X := X) (Y := Y)).symm.toContinuousMap.comp
      (⟨WedgeAt.inr, WedgeAt.continuous_inr⟩ : C(Y, WedgeAt X Y (canonicalBasepoint hX)
        (canonicalBasepoint hY))),
    (⟨WedgeAt.retractRight, WedgeAt.continuous_retractRight⟩ :
      C(WedgeAt X Y (canonicalBasepoint hX) (canonicalBasepoint hY), Y)).comp
      (equivWedgeAt (X := X) (Y := Y)).toContinuousMap,
    fun y ↦ ?_⟩
  simp only [comp_apply, coe_mk, Homeomorph.coe_toContinuousMap, Homeomorph.apply_symm_apply,
      retractRight_inr]

/-- A closed-point wedge with an ultraconnected nontrivial right summand that has an isolated point
has an isolated point. -/
theorem hasIsolatedPoint_wedge_of_ultraconnected [UltraconnectedSpace Y] [Nontrivial Y]
    (h : HasIsolatedPoint Y) : HasIsolatedPoint (ClosedPointWedge X Y) := by
  obtain ⟨y, hy⟩ := h.exists_isOpen_singleton
  set x₀ := canonicalBasepoint hX
  set y₀ := canonicalBasepoint hY
  have hy₀ : IsClosed ({y₀} : Set Y) := isClosed_canonicalBasepoint hY
  have hne : y ≠ y₀ := by
    intro hyy
    obtain ⟨y', hy'⟩ := exists_ne y₀
    have hmem := Wedge.mem_closure_of_closed hy₀ y'
    have := mem_closure_iff.mp hmem {y} hy (by rw [hyy]; rfl)
    obtain ⟨z, hz, hz'⟩ := this
    rw [mem_singleton_iff] at hz hz'
    exact hy' (hz'.symm.trans (hz.trans hyy))
  have hopen : IsOpen (WedgeAt.inr '' ({y} : Set Y) : Set (WedgeAt X Y x₀ y₀)) :=
    WedgeAt.isOpen_image_inr_of_notMem hy (by simpa only [mem_singleton_iff, ne_eq] using hne.symm)
  refine (Homeomorph.hasIsolatedPoint_iff (equivWedgeAt (X := X) (Y := Y))).mpr
    ⟨⟨WedgeAt.inr y, ?_⟩⟩
  simpa only [image_singleton] using hopen

/-- A closed-point wedge with an ultraconnected nontrivial left summand that has an isolated point
has an isolated point. -/
theorem hasIsolatedPoint_wedge_of_ultraconnected_left [UltraconnectedSpace X] [Nontrivial X]
    (h : HasIsolatedPoint X) : HasIsolatedPoint (ClosedPointWedge X Y) := by
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  set x₀ := canonicalBasepoint hX
  set y₀ := canonicalBasepoint hY
  have hx₀ : IsClosed ({x₀} : Set X) := isClosed_canonicalBasepoint hX
  have hne : x ≠ x₀ := by
    intro hxx
    obtain ⟨x', hx'⟩ := exists_ne x₀
    have hmem := Wedge.mem_closure_of_closed hx₀ x'
    have := mem_closure_iff.mp hmem {x} hx (by rw [hxx]; rfl)
    obtain ⟨z, hz, hz'⟩ := this
    rw [mem_singleton_iff] at hz hz'
    exact hx' (hz'.symm.trans (hz.trans hxx))
  have hopen : IsOpen (WedgeAt.inl '' ({x} : Set X) : Set (WedgeAt X Y x₀ y₀)) :=
    WedgeAt.isOpen_image_inl_of_notMem hx (by simpa only [mem_singleton_iff, ne_eq] using hne.symm)
  refine (Homeomorph.hasIsolatedPoint_iff (equivWedgeAt (X := X) (Y := Y))).mpr
    ⟨⟨WedgeAt.inl x, ?_⟩⟩
  simpa only [image_singleton] using hopen

/-- A closed-point wedge whose left summand has no isolated point is Baire only if the left summand
is Baire. -/
theorem baireSpace_left_of_wedge (hi : ¬ HasIsolatedPoint X)
    (h : BaireSpace (ClosedPointWedge X Y)) : BaireSpace X := by
  set x₀ := canonicalBasepoint hX
  set y₀ := canonicalBasepoint hY
  have hx₀ : IsClosed ({x₀} : Set X) := isClosed_canonicalBasepoint hX
  have hy₀ : IsClosed ({y₀} : Set Y) := isClosed_canonicalBasepoint hY
  have hW : BaireSpace (WedgeAt X Y x₀ y₀) :=
    (Homeomorph.baireSpace_iff (equivWedgeAt (X := X) (Y := Y))).mp h
  let A : Set X := {x₀}ᶜ
  have hAo : IsOpen A := hx₀.isOpen_compl
  have hAd : Dense A := by
    rw [dense_iff_inter_open]
    intro U hU ⟨u, hu⟩
    by_contra hcon
    have hsub : U ⊆ {x₀} := by
      intro z hz
      by_contra hz'
      exact hcon ⟨z, hz, hz'⟩
    have hU1 : U = {x₀} := by
      refine Subset.antisymm hsub ?_
      have : u = x₀ := hsub hu
      subst this
      simpa only [singleton_subset_iff] using hu
    exact hi ⟨⟨x₀, hU1 ▸ hU⟩⟩
  have hemb : Topology.IsOpenEmbedding
      (fun a : A ↦ (WedgeAt.inl a.val : WedgeAt X Y x₀ y₀)) := by
    refine ⟨(WedgeAt.isClosedEmbedding_inl hy₀).isEmbedding.comp
      Topology.IsEmbedding.subtypeVal, ?_⟩
    have : range (fun a : A ↦ (WedgeAt.inl a.val : WedgeAt X Y x₀ y₀)) =
        WedgeAt.inl '' A := by
      ext z
      constructor
      · rintro ⟨a, rfl⟩; exact ⟨a.val, a.property, rfl⟩
      · rintro ⟨a, ha, rfl⟩; exact ⟨⟨a, ha⟩, rfl⟩
    rw [this]
    exact WedgeAt.isOpen_image_inl_of_notMem hAo (by simp [A])
  have hBA : BaireSpace A := hemb.baireSpace
  refine ⟨fun D hDo hDd ↦ ?_⟩
  have hg : ∀ n, Dense ((Subtype.val : A → X) ⁻¹' D n) := fun n ↦
    (hDd n).preimage hAo.isOpenMap_subtypeVal
  have hd := dense_iInter_of_isOpen_nat (fun n ↦ (hDo n).preimage continuous_subtypeVal) hg
  have hd' : Dense ((Subtype.val : A → X) '' ⋂ n, (Subtype.val : A → X) ⁻¹' D n) :=
    hAd.denseRange_subtypeVal.dense_image continuous_subtypeVal hd
  refine hd'.mono ?_
  rintro _ ⟨a, ha, rfl⟩
  exact mem_iInter.mpr fun n ↦ mem_iInter.mp ha n

/-- A closed-point wedge reflects acyclicity to its left summand. -/
theorem acyclic_left_of_wedge {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [HasClosedPoint X] [HasClosedPoint Y] (h : AcyclicSpace (ClosedPointWedge X Y)) :
    AcyclicSpace X := by
  obtain ⟨i, r, hr⟩ := exists_retract_left (X := X) (Y := Y)
  exact acyclic_of_retract i r hr h

/-- A closed-point wedge reflects acyclicity to its right summand. -/
theorem acyclic_right_of_wedge {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [HasClosedPoint X] [HasClosedPoint Y] (h : AcyclicSpace (ClosedPointWedge X Y)) :
    AcyclicSpace Y := by
  obtain ⟨i, r, hr⟩ := exists_retract_right (X := X) (Y := Y)
  exact acyclic_of_retract i r hr h

/-- A closed-point wedge reflects asphericity to its left summand. -/
theorem aspherical_left_of_wedge [AsphericalSpace (ClosedPointWedge X Y)] :
    AsphericalSpace X := by
  obtain ⟨i, r, hr⟩ := exists_retract_left (X := X) (Y := Y)
  exact asphericalSpace_of_retract i r hr

/-- A closed-point wedge reflects asphericity to its right summand. -/
theorem aspherical_right_of_wedge [AsphericalSpace (ClosedPointWedge X Y)] :
    AsphericalSpace Y := by
  obtain ⟨i, r, hr⟩ := exists_retract_right (X := X) (Y := Y)
  exact asphericalSpace_of_retract i r hr

end ClosedPoint

end Wedge

end TopologyByExample.SatX2

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.WedgeAbelian
section _Consolidated_009

/-!
# Fundamental groups of summands of a closed-point wedge

Both inclusions are split by retractions, so a nonabelian fundamental group
in a summand obstructs commutativity in the wedge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.SatX2.Wedge

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [HasClosedPoint X] [HasClosedPoint Y]

/-- Abelian fundamental groups pass to the left summand. -/
theorem abelian_left_of_wedge [AbelianFundamentalGroupSpace (ClosedPointWedge X Y)] :
    AbelianFundamentalGroupSpace X := by
  obtain ⟨i, r, h⟩ := exists_retract_left (X := X) (Y := Y)
  exact abelianFundamentalGroupSpace_of_retract i r h

/-- Abelian fundamental groups pass to the right summand. -/
theorem abelian_right_of_wedge [AbelianFundamentalGroupSpace (ClosedPointWedge X Y)] :
    AbelianFundamentalGroupSpace Y := by
  obtain ⟨i, r, h⟩ := exists_retract_right (X := X) (Y := Y)
  exact abelianFundamentalGroupSpace_of_retract i r h

end TopologyByExample.SatX2.Wedge

end
end _Consolidated_009
