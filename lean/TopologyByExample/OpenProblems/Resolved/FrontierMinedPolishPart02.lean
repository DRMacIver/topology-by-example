/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Subgroup
import Mathlib.Analysis.CStarAlgebra.Classes
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.Theorems.Consolidated.Deep
public import TopologyByExample.Theorems.Consolidated.Sweep29
public import TopologyByExample.Theorems.Consolidated.Sweep30Part04
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer013

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedPolishPart02`

Consolidated from 67 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp5476.lean
section _Consolidated_001

/-!
# TBE-OP-5476: rigid, dim ≤ 1, not countable-dispersion-set Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x125NotHasCountableDispersionSetAndRigidAndDimAtMostOne`
using `RigidNowhereLocallyCompactPolish.Space`, which is `(ℕ → ℕ) × RigidDendrite` with one point
deleted above each element of a countable dense sequence in `ℕ → ℕ`. It is already proved rigid
and Polish. We prove:
1. It has no countable dispersion set: there are uncountably many untouched full vertical fibers
   `{q} × RigidDendrite` (`q ∉ range baseSeq`), each a nontrivial continuum, so any countable set
   misses some fiber.
2. It has covering dimension ≤ 1: `RigidDendrite` is compact with a countable dispersion set, so
   balls avoiding the dispersion set on their spheres form a basis with compact totally
   disconnected (hence zero-dimensional) frontiers, giving `ind(RigidDendrite) ≤ 1`. Thus
   `RigidDendrite = S₁ ∪ S₂` with `S₁, S₂` zero-dimensional, so `(ℕ → ℕ) × RigidDendrite` (and
   hence its subspace `Space`) is a union of two zero-dimensional subspaces, yielding `dim ≤ 1`.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5476

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
open Set Metric Topology TopologicalSpace

private theorem not_countable_baire : ¬Countable (ℕ → ℕ) := fun _ ↦ by
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ → ℕ)
  let bad : ℕ → ℕ := fun n ↦ e n n + 1
  obtain ⟨k, hk⟩ := he bad
  have hkk : e k k = e k k + 1 := congrFun hk k
  omega

private theorem rigidNLC_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet Space := by
  rintro ⟨D, hDc, hDtd⟩
  have hbad_c : (range baseSeq ∪ (fun x : Space ↦ x.val.1) '' D).Countable :=
    (countable_range baseSeq).union (hDc.image _)
  have hex : ∃ q : ℕ → ℕ, q ∉ range baseSeq ∧ q ∉ (fun x : Space ↦ x.val.1) '' D := by
    by_contra hall
    push Not at hall
    have huniv : (univ : Set (ℕ → ℕ)) ⊆ range baseSeq ∪ (fun x : Space ↦ x.val.1) '' D := by
      intro q _
      by_cases hq : q ∈ range baseSeq
      · exact Or.inl hq
      · exact Or.inr (hall q hq)
    have _ : Countable (univ : Set (ℕ → ℕ)) := (hbad_c.mono huniv).to_subtype
    exact not_countable_baire ((Equiv.Set.univ (ℕ → ℕ)).countable_iff.1 inferInstance)
  obtain ⟨q, hq_base, hq_D⟩ := hex
  let φ : RigidDendrite → Space := fun z ↦
    ⟨(q, z), fun ⟨n, hn⟩ ↦ hq_base ⟨n, congrArg Prod.fst hn⟩⟩
  have hφc : Continuous φ := (continuous_const.prodMk continuous_id).subtype_mk _
  have hsub : range φ ⊆ Dᶜ := by
    rintro _ ⟨z, rfl⟩ hxD
    exact hq_D ⟨φ z, hxD, rfl⟩
  have _ : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have hconn : IsPreconnected (range φ) := isPreconnected_range hφc
  have hss : (range φ).Subsingleton := hDtd (range φ) hsub hconn
  obtain ⟨z₁, z₂, hne⟩ := RigidDendrite.nontrivial
  have heq : φ z₁ = φ z₂ := hss ⟨z₁, rfl⟩ ⟨z₂, rfl⟩
  exact hne (congrArg (Prod.snd ∘ Subtype.val) heq)

private theorem prod_zeroDimensional {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [ZeroDimensionalSpace A] [ZeroDimensionalSpace B] : ZeroDimensionalSpace (A × B) := by
  have hA := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := A)).1 inferInstance
  have hB := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := B)).1 inferInstance
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) (fun p U hpU hUo ↦ ?_)
  obtain ⟨V, W, hVo, hWo, hpV, hpW, hsub⟩ := isOpen_prod_iff.1 hUo p.1 p.2 hpU
  obtain ⟨C, hCcl, hpC, hCV⟩ := hA.exists_subset_of_mem_open hpV hVo
  obtain ⟨D, hDcl, hpD, hDW⟩ := hB.exists_subset_of_mem_open hpW hWo
  exact ⟨C ×ˢ D, hCcl.prod hDcl, ⟨hpC, hpD⟩, (Set.prod_mono hCV hDW).trans hsub⟩

private theorem rigidDendrite_ind_le_one :
    HasSmallInductiveDimensionLE RigidDendrite 1 := by
  have _ : CompactSpace RigidDendrite := RigidDendrite.compactSpace
  have _ : MetrizableSpace RigidDendrite := RigidDendrite.metrizableSpace
  have _ : HasCountableDispersionSet RigidDendrite := RigidDendrite.hasCountableDispersionSet
  let _ : MetricSpace RigidDendrite := metrizableSpaceMetric RigidDendrite
  obtain ⟨D, hDc, hDtd⟩ := HasCountableDispersionSet.exists_set (X := RigidDendrite)
  let B : Set (Set RigidDendrite) := {U | IsOpen U ∧ frontier U ⊆ Dᶜ}
  have hB : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x W hxW hWo ↦ ?_
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hWo x hxW
    have hIoo_unc : ¬(Ioo (0 : ℝ) r).Countable := fun hc ↦ by
      have h1 : Cardinal.mk (Ioo (0 : ℝ) r) ≤ Cardinal.aleph0 :=
        Cardinal.le_aleph0_iff_set_countable.2 hc
      rw [Cardinal.mk_Ioo_real hr] at h1
      exact not_lt_of_ge h1 Cardinal.aleph0_lt_continuum
    have hex_t : ∃ t ∈ Ioo (0 : ℝ) r, t ∉ (fun y : RigidDendrite ↦ dist y x) '' D := by
      by_contra hnone
      push Not at hnone
      exact hIoo_unc ((hDc.image (fun y : RigidDendrite ↦ dist y x)).mono hnone)
    obtain ⟨t, ⟨ht0, htr⟩, htD⟩ := hex_t
    refine ⟨ball x t, ⟨isOpen_ball, ?_⟩, mem_ball_self ht0, (ball_subset_ball htr.le).trans hball⟩
    intro y hy hyD
    have hys : y ∈ sphere x t := frontier_ball_subset_sphere hy
    exact htD ⟨y, hyD, hys⟩
  refine .succ 1 B hB fun U ⟨_, hfrD⟩ ↦ ?_
  have _ : CompactSpace (frontier U) := isCompact_iff_compactSpace.1 isClosed_frontier.isCompact
  have _ : TotallyDisconnectedSpace (frontier U) := by
    refine ⟨fun s _ hs ↦ ?_⟩
    have hsub : Subtype.val '' s ⊆ Dᶜ := by
      rintro _ ⟨y, _, rfl⟩; exact hfrD y.property
    have hconn : IsPreconnected (Subtype.val '' s) :=
      hs.image Subtype.val continuous_subtypeVal.continuousOn
    have hss := hDtd _ hsub hconn
    intro a ha b hb
    exact Subtype.ext (hss ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
  exact SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace

private theorem rigidNLC_dimAtMostOne : DimAtMostOneSpace Space := by
  have _ : CompactSpace RigidDendrite := RigidDendrite.compactSpace
  have _ : SecondCountableTopology RigidDendrite := RigidDendrite.secondCountableTopology
  have _ : MetrizableSpace RigidDendrite := RigidDendrite.metrizableSpace
  have _ : HasSmallInductiveDimensionLE RigidDendrite 1 := rigidDendrite_ind_le_one
  let _ : MetricSpace RigidDendrite := metrizableSpaceMetric RigidDendrite
  obtain ⟨S₁, S₂, hcov, hS₁, hS₂⟩ :=
    exists_two_zeroDimensional_cover_of_ind_le_one (X := RigidDendrite)
  have _ : PolishSpace Space := polishSpace
  let _ : MetricSpace Space := completelyMetrizableMetric Space
  let T₁ : Set Space := {x : Space | x.val.2 ∈ S₁}
  let T₂ : Set Space := {x : Space | x.val.2 ∈ S₂}
  have hTcov : T₁ ∪ T₂ = univ := by
    ext x
    have hx : x.val.2 ∈ S₁ ∪ S₂ := hcov ▸ trivial
    simpa [T₁, T₂] using hx
  have hT₁ : ZeroDimensionalSpace T₁ := by
    have _ : ZeroDimensionalSpace ((ℕ → ℕ) × S₁) := prod_zeroDimensional
    let g : T₁ → (ℕ → ℕ) × S₁ := fun x ↦ (x.val.val.1, ⟨x.val.val.2, x.property⟩)
    have hind : IsInducing g := by
      have hi : IsInducing (fun x : T₁ ↦ x.val.val) :=
        IsInducing.subtypeVal.comp IsInducing.subtypeVal
      have hj : IsInducing (fun p : (ℕ → ℕ) × S₁ ↦ (p.1, p.2.val)) :=
        IsInducing.id.prodMap IsInducing.subtypeVal
      exact hj.of_comp_iff.1 hi
    exact zeroDimensionalSpace_of_isInducing hind
  have hT₂ : ZeroDimensionalSpace T₂ := by
    have _ : ZeroDimensionalSpace ((ℕ → ℕ) × S₂) := prod_zeroDimensional
    let g : T₂ → (ℕ → ℕ) × S₂ := fun x ↦ (x.val.val.1, ⟨x.val.val.2, x.property⟩)
    have hind : IsInducing g := by
      have hi : IsInducing (fun x : T₂ ↦ x.val.val) :=
        IsInducing.subtypeVal.comp IsInducing.subtypeVal
      have hj : IsInducing (fun p : (ℕ → ℕ) × S₂ ↦ (p.1, p.2.val)) :=
        IsInducing.id.prodMap IsInducing.subtypeVal
      exact hj.of_comp_iff.1 hi
    exact zeroDimensionalSpace_of_isInducing hind
  exact dimAtMostOne_of_union_two_zeroDimensional T₁ T₂ hTcov

/-- TBE-OP-5476: `RigidNowhereLocallyCompactPolish.Space` is a rigid Polish space of covering
dimension ≤ 1 without a countable dispersion set. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x125NotHasCountableDispersionSetAndRigidAndDimAtMostOne := by
  exact ⟨Space, inferInstance, isCompletelyMetrizableSpace, rigidNLC_dimAtMostOne,
    rigidNLC_not_hasCountableDispersionSet, rigidSpace, separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5476

end
end _Consolidated_001

-- Source: TbeOp5511.lean
section _Consolidated_002

/-!
# A Polish space with the fixed-point property from a wedge of three summands

Identify one point each of the Hilbert cube, the closed topologist's sine curve and the
complete rational-branching tree. Each summand has the fixed-point property, and retraction
to the summand containing the image of the common point proves it for the union. The cube
forces strong infinite-dimensionality, the tree prevents sigma-compactness, and the sine
curve prevents path connectivity and local connectivity.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions
open PolishSpaces FrontierMined

namespace FixedPointUnion

private abbrev Cube := ℕ → unitInterval
private abbrev Z := WedgeAt Cube ClosedTopologistsSineCurve 0 ClosedTopologistsSineCurve.origin
private abbrev W := WedgeAt Z BranchingTree.Space WedgeAt.glue (BranchingTree.point [] 0)

private instance : IsCompletelyMetrizableSpace Z :=
  (WedgeAt.isCompletelyMetrizableSpace_iff isClosed_singleton isClosed_singleton).mpr
    ⟨inferInstance, ClosedTopologistsSineCurve.isCompletelyMetrizableSpace⟩

private instance : SecondCountableTopology Z :=
  (WedgeAt.secondCountableTopology_iff isClosed_singleton isClosed_singleton).mpr
    ⟨inferInstance, inferInstance⟩

private instance : IsCompletelyMetrizableSpace W :=
  (WedgeAt.isCompletelyMetrizableSpace_iff isClosed_singleton isClosed_singleton).mpr
    ⟨inferInstance, inferInstance⟩

private instance : SecondCountableTopology W :=
  (WedgeAt.secondCountableTopology_iff isClosed_singleton isClosed_singleton).mpr
    ⟨inferInstance, inferInstance⟩

private instance : CompactSpace Z := WedgeAt.compactSpace_iff.mpr ⟨inferInstance, inferInstance⟩

private theorem fpp : FixedPointProperty W := wedgeAt_fixedPointProperty_iff.mpr
  ⟨wedgeAt_fixedPointProperty_iff.mpr ⟨fixedPointProperty_hilbertCube,
    closedSineCurve_fixedPointProperty⟩, BranchingTree.fixedPointProperty⟩

private theorem not_sigmaCompact : ¬SigmaCompactSpace W := fun h ↦
  BranchingTree.not_sigmaCompact (WedgeAt.sigmaCompactSpace_iff.mp h).2

private theorem not_compact : ¬CompactSpace W := fun _ ↦ not_sigmaCompact inferInstance

private theorem not_locallyCompact : ¬LocallyCompactSpace W :=
  fun _ ↦ not_sigmaCompact inferInstance

private theorem not_path : ¬PathPreconnectedSpace W := fun h ↦
  ClosedTopologistsSineCurve.not_pathPreconnectedSpace
    (WedgeAt.pathPreconnectedSpace_iff.mp (WedgeAt.pathPreconnectedSpace_iff.mp h).1).2

private theorem not_contractible : ¬ContractibleSpace W :=
  fun _ ↦ not_path contractible_pathPreconnected

private theorem not_locallyConnected : ¬LocallyConnectedSpace W := by
  intro h
  have hZ := ((WedgeAt.locallyConnectedSpace_iff isClosed_singleton isClosed_singleton).mp h).1
  exact ClosedTopologistsSineCurve.not_locallyConnectedSpace
    (((WedgeAt.locallyConnectedSpace_iff isClosed_singleton isClosed_singleton).mp hZ).2)

private theorem not_dispersion : ¬HasCountableDispersionSet W := by
  intro h
  have hZ := ((wedgeAt_hasCountableDispersionSet_iff isClosed_singleton isClosed_singleton).mp h).1
  exact hilbertCube_not_hasCountableDispersionSet
    (((wedgeAt_hasCountableDispersionSet_iff isClosed_singleton isClosed_singleton).mp hZ).1)

private noncomputable def cubeInclusion : Cube → W := fun x ↦ WedgeAt.inl (WedgeAt.inl x)

private theorem cube_closed : IsClosedEmbedding cubeInclusion :=
  (WedgeAt.isClosedEmbedding_inl isClosed_singleton).comp
    (WedgeAt.isClosedEmbedding_inl isClosed_singleton)

private theorem not_finiteDimensional : ¬FiniteDimensionalSpace W := fun _ ↦
  not_finiteDimensionalSpace_hilbertCube (finiteDimensionalSpace_of_isClosedEmbedding cube_closed)

private theorem not_dimOne : ¬DimAtMostOneSpace W := fun _ ↦
  not_finiteDimensional dimAtMostOne_finiteDimensional

private theorem not_countableDimensional : ¬CountableDimensionalSpace W := by
  intro _
  let : CountableDimensionalSpace Cube :=
    countableDimensionalSpace_of_isEmbedding cube_closed.isEmbedding
  exact not_weaklyInfiniteDimensionalSpace_hilbertCube
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

private theorem not_biconnected : ¬BiconnectedSpace W := by
  intro _
  have hZ := (wedgeAt_punctiform_iff.mp (biconnected_t2_punctiform (X := W))).1
  have hQ := (wedgeAt_punctiform_iff.mp hZ).1
  have hs := hQ.out univ isCompact_univ isPreconnected_univ
  exact (zero_ne_one : (0 : Cube) ≠ 1) (hs (mem_univ _) (mem_univ _))

private theorem not_bihomogeneous : ¬BihomogeneousSpace W := by
  intro _
  let : HomogeneousSpace W := bihomogeneous_homogeneous
  have hnow := homogeneous_t2_not_locallyCompact_nowhereLocallyCompact not_locallyCompact
  let z : Z := WedgeAt.inl (1 : Cube)
  have hz : z ≠ WedgeAt.glue := by
    intro he
    exact one_ne_zero (WedgeAt.inl_injective (he.trans WedgeAt.inl_base.symm))
  let i : Z → W := WedgeAt.inl
  have hO : IsOpen (i '' ({WedgeAt.glue}ᶜ : Set Z)) :=
    WedgeAt.isOpen_image_inl_of_notMem isClosed_singleton.isOpen_compl (by simp)
  have hmem : i z ∈ interior (range i) := mem_interior_iff_mem_nhds.mpr
    (Filter.mem_of_superset (hO.mem_nhds (mem_image_of_mem i hz)) (image_subset_range _ _))
  exact (hnow.out _ (isCompact_range WedgeAt.continuous_inl) ▸ hmem : i z ∈ (∅ : Set W))

/-- The noncompact wedge has the fixed-point property and no countable dispersion set. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5364.proved :
    PolishSpacesRowMUA3x009NotHasCountableDispersionSetAndFixedPointPropertyAHF557BD :=
  ⟨W, inferInstance, not_compact, inferInstance, fpp, not_dispersion, inferInstance⟩

/-- The wedge fails local connectedness and has covering dimension greater than one. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5373.proved :
    PolishSpacesRowMUA3x018NotLocallyConnectedAndFixedPointPropertyAndNotDimAH9C2BD5 :=
  ⟨W, inferInstance, inferInstance, not_dimOne, fpp, not_locallyConnected, inferInstance⟩

/-- The wedge is neither biconnected nor sigma-compact. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5385.proved :
    PolishSpacesRowMUA3x032NotBiconnectedAndFixedPointPropertyAndNotSigmaCompact :=
  ⟨W, inferInstance, not_biconnected, inferInstance, fpp, inferInstance, not_sigmaCompact⟩

/-- The wedge has the fixed-point property, is not contractible, and is not finite-dimensional. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5421.proved :
    PolishSpacesRowMUA3x069NotContractibleAndFixedPointPropertyAndNotFiniteDiH6C066C :=
  ⟨W, inferInstance, inferInstance, not_contractible, not_finiteDimensional, fpp,
    inferInstance⟩

/-- The noncontractible fixed-point witness is not countable-dimensional. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5480.proved :
    PolishSpacesRowMUA3x129NotContractibleAndFixedPointPropertyAndNotCountablHD924BE :=
  ⟨W, inferInstance, inferInstance, not_contractible, not_countableDimensional, fpp,
    inferInstance⟩

/-- The wedge is not locally compact and does not admit a countable dispersion set. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5481.proved :
    PolishSpacesRowMUA3x130NotHasCountableDispersionSetAndFixedPointPropertyAH3369A1 :=
  ⟨W, inferInstance, inferInstance, fpp, not_dispersion, not_locallyCompact, inferInstance⟩

/-- The fixed-point witness is not contractible or bihomogeneous and has dimension greater than
one. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5505.proved :
    PolishSpacesRowMUA4x154NotContractibleAndFixedPointPropertyAndNotBihomogeH1D646B :=
  ⟨W, inferInstance, not_bihomogeneous, inferInstance, not_contractible, not_dimOne, fpp,
    inferInstance⟩

/-- The fixed-point witness is neither path connected nor sigma-compact. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5511.proved :
    PolishSpacesRowMUA3x160NotPathConnectedAndFixedPointPropertyAndNotSigmaCompact :=
  ⟨W, inferInstance, inferInstance, fpp, not_path, inferInstance, not_sigmaCompact⟩

/-- The fixed-point witness is not path connected and has covering dimension greater than one. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5512.proved :
    PolishSpacesRowMUA3x161NotPathConnectedAndFixedPointPropertyAndNotDimAtMostOne :=
  ⟨W, inferInstance, inferInstance, not_dimOne, fpp, not_path, inferInstance⟩

/-- The fixed-point witness is not finite-dimensional and fails local connectedness. -/
public theorem _root_.TopologyByExample.OpenProblems.Solutions.TbeOp5513.proved :
    PolishSpacesRowMUA3x162NotLocallyConnectedAndFixedPointPropertyAndNotFiniHA117B4 :=
  ⟨W, inferInstance, inferInstance, not_finiteDimensional, fpp, not_locallyConnected,
    inferInstance⟩

end FixedPointUnion
end TopologyByExample.OpenProblems.Solutions

end _Consolidated_002

-- Source: TbeOp5425.lean
section _Consolidated_003

/-!
# Solution to TBE-OP-5425

We prove
`FrontierMined.PolishSpacesRowMUA3x073HasCountableDispersionSetAndNotDimAtMostOneAndCounHB697C6`:
there exists a countable-dimensional Polish space with a countable dispersion set whose covering
dimension is not at most `1`.

The witness is the countable disjoint sum `HighDimTDSum = Σ n : ℕ, FinRSW (n + 1)` constructed in
`Deep1PolishHighDimTD`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5425

open FrontierMined in
/-- There exists a countable-dimensional Polish space with a countable dispersion set that does
not have covering dimension at most `1`. -/
theorem solution :
    PolishSpacesRowMUA3x073HasCountableDispersionSetAndNotDimAtMostOneAndCounHB697C6 := by
  obtain ⟨X, hT, hCM, hSep, hDisp, hCD, _, _, hNotDim1⟩ := Deep1PolishHighDimTD.exists_space
  exact ⟨X, hT, hCM, hCD, hNotDim1, hDisp, hSep⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5425

end
end _Consolidated_003

-- Source: TbeOp5508.lean
section _Consolidated_004

/-!
# Solution to TBE-OP-5508

We prove
`FrontierMined.PolishSpacesRowMUA3x157HasCountableDispersionSetAndNotFiniteDimensionalAnH7E196D`:
there exists a weakly infinite-dimensional Polish space with a countable dispersion set that is
not finite-dimensional.

The witness is the countable disjoint sum `HighDimTDSum = Σ n : ℕ, FinRSW (n + 1)` constructed in
`Deep1PolishHighDimTD`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5508

open FrontierMined in
/-- There exists a weakly infinite-dimensional Polish space with a countable dispersion set
that is not finite-dimensional. -/
theorem solution :
    PolishSpacesRowMUA3x157HasCountableDispersionSetAndNotFiniteDimensionalAnH7E196D := by
  obtain ⟨X, hT, hCM, hSep, hDisp, _, hWID, hNotFin, _⟩ := Deep1PolishHighDimTD.exists_space
  exact ⟨X, hT, hCM, hNotFin, hDisp, hSep, hWID⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5508

end
end _Consolidated_004

-- Source: PolishRemainder.lean
section _Consolidated_005

/-!
# Components of products with totally disconnected spaces

In a product of a totally disconnected space with a connected space, the fibres of the first
projection are precisely the components. This restricts the possible compatible group structures
and the orbits of countable dense subsets under homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.PolishRemainder

open PolishSpaces FrontierMined

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
variable [TotallyDisconnectedSpace X] [PreconnectedSpace Y]

private theorem mem_component (p q : X × Y) :
    q ∈ connectedComponent p ↔ q.1 = p.1 := by
  obtain ⟨x, y⟩ := p
  rw [connectedComponent_prod, connectedComponent_eq_singleton,
    PreconnectedSpace.connectedComponent_eq_univ]
  simp only [mem_prod, mem_singleton_iff, mem_univ, and_true]

/-- If the product admits a topological group structure, so does its connected factor. -/
theorem group_of_prod [AdmitsTopologicalGroupStructure (X × Y)] :
    AdmitsTopologicalGroupStructure Y := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X × Y)
  let _ := g
  let H := Subgroup.connectedComponentOfOne (X × Y)
  let e : H ≃ₜ Y :=
    { toFun := fun p ↦ p.val.2
      invFun := fun y ↦ ⟨((1 : X × Y).1, y), (mem_component _ _).2 rfl⟩
      left_inv := fun p ↦ Subtype.ext (Prod.ext ((mem_component _ _).1 p.property).symm rfl)
      right_inv := fun _ ↦ rfl
      continuous_toFun := continuous_snd.comp continuous_subtypeVal
      continuous_invFun := (continuous_const.prodMk continuous_id).subtype_mk _ }
  exact (Homeomorph.admitsTopologicalGroupStructure_iff e).mp ⟨inferInstance, inferInstance⟩

/-- A dense grid can meet every occupied component twice. Adding a point on a previously
unoccupied component produces a countable dense subset in a different orbit. -/
theorem not_cdh_prod (hu : ¬Countable X) [SeparableSpace X] [SeparableSpace Y] [Nontrivial Y] :
    ¬CountableDenseHomogeneousSpace (X × Y) := by
  intro h
  obtain ⟨A, hAc, hAd⟩ := exists_countable_dense X
  obtain ⟨B, hBc, hBd⟩ := exists_countable_dense Y
  obtain ⟨a, ha⟩ : ∃ a, a ∉ A := by
    by_contra! hh
    exact hu (countable_univ_iff.mp (hAc.mono fun x _ ↦ hh x))
  obtain ⟨y, z, hyz⟩ := exists_pair_ne Y
  let T := insert y (insert z B)
  let D := A ×ˢ T
  let p := (a, y)
  have hd : Dense D := hAd.prod (hBd.mono fun u hu ↦ Or.inr (Or.inr hu))
  have hc : D.Countable := hAc.prod ((hBc.insert z).insert y)
  obtain ⟨f, hf⟩ := h.out (insert p D) D (hc.insert p) (hd.mono (subset_insert p D)) hc hd
  have hp : f p ∈ D := hf ▸ mem_image_of_mem _ (mem_insert p D)
  have hpre (v : Y) (hv : v ∈ T) : f.symm ((f p).1, v) = p := by
    let q := ((f p).1, v)
    have hq : q ∈ D := ⟨hp.1, hv⟩
    obtain ⟨w, hw, hwe⟩ := hf.symm ▸ hq
    have hwp : (f.symm q).1 = p.1 := by
      have hi := f.symm.continuous.mapsTo_connectedComponent (f p)
        ((mem_component (f p) q).2 rfl)
      exact (mem_component _ _).1 (by simpa only [Homeomorph.symm_apply_apply] using hi)
    have hw' : f.symm q = w := by rw [← hwe, f.symm_apply_apply]
    rcases hw with rfl | hw
    · exact hw'
    · have hwa : w.1 = a := hw' ▸ hwp
      exact (ha (hwa ▸ hw.1)).elim
  have he := f.symm.injective ((hpre y (Or.inl rfl)).trans (hpre z (Or.inr (Or.inl rfl))).symm)
  exact hyz (congrArg Prod.snd he)

/-- TBE-OP-5368. The product of Baire space and the real projective plane is bihomogeneous,
fails countable dense homogeneity and admits no compatible topological group structure. -/
theorem op5368 :
    PolishSpacesRowMUA3x013BihomogeneousAndNotCountableDenseHomogeneousAndNotHFED566 := by
  have := RealProjectivePlane.nontrivial
  have := RealProjectivePlane.pathPreconnectedSpace
  have := RealProjectivePlane.metrizableSpace
  have := RealProjectivePlane.compactSpace
  have : IsCompletelyMetrizableSpace RealProjectivePlane :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  have := realProjectivePlane_bihomogeneous
  have : BihomogeneousSpace ℕ := ⟨fun x y ↦
    ⟨(Equiv.swap x y).toHomeomorph (fun _ ↦ by simp only [isOpen_discrete]),
      by simp, by simp⟩⟩
  have : BihomogeneousSpace (ℕ → ℕ) := piNat_bihomogeneous
  exact ⟨(ℕ → ℕ) × RealProjectivePlane, inferInstance,
    fun _ ↦ realProjectivePlane_not_admitsTopologicalGroupStructure
      (group_of_prod (X := ℕ → ℕ)), prod_bihomogeneous, inferInstance,
    not_cdh_prod Sweep29CRigidPolish.not_countable_nat_fun, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.PolishRemainder

end
end _Consolidated_005

-- Source: TbeOp5362.lean
section _Consolidated_006

/-!
# TBE-OP-5362: the plane minus the rational pairs as a Polish witness

We prove `FrontierMined.PolishSpacesRowMUA3x007PathConnectedAndNotSigmaCompactAndFiniteDimensional`:
there is a completely metrizable separable space that is path connected, not σ-compact,
finite-dimensional.

The witness is the plane with the rational pairs removed: the points of `ℝ × ℝ` having at least
one irrational coordinate, a dense $G_\delta$ subset of the plane and hence Polish. It is
arc connected and locally arc connected, nowhere locally compact (so neither locally compact,
σ-compact nor compact), contains vertical segments (so it is not punctiform), is not
contractible, and has no countable dispersion set. It has covering dimension at most one, being
the union of the zero-dimensional sets of points with both coordinates irrational and with exactly
one rational coordinate (`Sweep29FIrrationalPlane.dimAtMostOne`). A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5362

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5362 holds: the plane with the rational pairs removed is a completely metrizable
separable space that is path connected, not σ-compact, finite-dimensional. -/
theorem proved :
    PolishSpacesRowMUA3x007PathConnectedAndNotSigmaCompactAndFiniteDimensional :=
  ⟨IrrationalCoordinatePlane, inferInstance,
    inferInstance,
    Sweep29FIrrationalPlane.finiteDimensional,
    Sweep29FIrrationalPlane.pathPreconnected,
    inferInstance,
    IrrationalCoordinatePlane.not_sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5362

end
end _Consolidated_006

-- Source: TbeOp5370.lean
section _Consolidated_007

/-!
# TBE-OP-5370: the plane minus the rational pairs as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA3x015LocallyConnectedAndNotSigmaCompactAndFiniteDimensional`: there
is a completely metrizable separable space that is locally connected, not σ-compact,
finite-dimensional.

The witness is the plane with the rational pairs removed: the points of `ℝ × ℝ` having at least
one irrational coordinate, a dense $G_\delta$ subset of the plane and hence Polish. It is
arc connected and locally arc connected, nowhere locally compact (so neither locally compact,
σ-compact nor compact), contains vertical segments (so it is not punctiform), is not
contractible, and has no countable dispersion set. It has covering dimension at most one, being
the union of the zero-dimensional sets of points with both coordinates irrational and with exactly
one rational coordinate (`Sweep29FIrrationalPlane.dimAtMostOne`). A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5370

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5370 holds: the plane with the rational pairs removed is a completely metrizable
separable space that is locally connected, not σ-compact, finite-dimensional. -/
theorem proved :
    PolishSpacesRowMUA3x015LocallyConnectedAndNotSigmaCompactAndFiniteDimensional :=
  ⟨IrrationalCoordinatePlane, inferInstance,
    inferInstance,
    Sweep29FIrrationalPlane.finiteDimensional,
    Sweep29FIrrationalPlane.locallyConnected,
    inferInstance,
    IrrationalCoordinatePlane.not_sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5370

end
end _Consolidated_007

-- Source: TbeOp5374.lean
section _Consolidated_008

/-!
# TBE-OP-5374: the plane minus the rational pairs as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA3x019LocallyConnectedAndNotHasCountableDispersionSetAndH2B7D97`:
there is a completely metrizable separable space that is locally connected, not has a countable
dispersion set, dimension at most one.

The witness is the plane with the rational pairs removed: the points of `ℝ × ℝ` having at least
one irrational coordinate, a dense $G_\delta$ subset of the plane and hence Polish. It is
arc connected and locally arc connected, nowhere locally compact (so neither locally compact,
σ-compact nor compact), contains vertical segments (so it is not punctiform), is not
contractible, and has no countable dispersion set. It has covering dimension at most one, being
the union of the zero-dimensional sets of points with both coordinates irrational and with exactly
one rational coordinate (`Sweep29FIrrationalPlane.dimAtMostOne`). A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5374

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5374 holds: the plane with the rational pairs removed is a completely metrizable
separable space that is locally connected, not has a countable dispersion set, dimension at most
one. -/
theorem proved :
    PolishSpacesRowMUA3x019LocallyConnectedAndNotHasCountableDispersionSetAndH2B7D97 :=
  ⟨IrrationalCoordinatePlane, inferInstance,
    inferInstance,
    Sweep29FIrrationalPlane.dimAtMostOne,
    irrationalCoordinatePlane_not_hasCountableDispersionSet,
    Sweep29FIrrationalPlane.locallyConnected,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5374

end
end _Consolidated_008

-- Source: TbeOp5378.lean
section _Consolidated_009

/-!
# TBE-OP-5378: the plane minus the rational pairs as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA3x023PathConnectedAndNotHasCountableDispersionSetAndDimHB83742`:
there is a completely metrizable separable space that is path connected, not has a countable
dispersion set, dimension at most one.

The witness is the plane with the rational pairs removed: the points of `ℝ × ℝ` having at least
one irrational coordinate, a dense $G_\delta$ subset of the plane and hence Polish. It is
arc connected and locally arc connected, nowhere locally compact (so neither locally compact,
σ-compact nor compact), contains vertical segments (so it is not punctiform), is not
contractible, and has no countable dispersion set. It has covering dimension at most one, being
the union of the zero-dimensional sets of points with both coordinates irrational and with exactly
one rational coordinate (`Sweep29FIrrationalPlane.dimAtMostOne`). A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5378

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5378 holds: the plane with the rational pairs removed is a completely metrizable
separable space that is path connected, not has a countable dispersion set, dimension at most one.
-/
theorem proved :
    PolishSpacesRowMUA3x023PathConnectedAndNotHasCountableDispersionSetAndDimHB83742 :=
  ⟨IrrationalCoordinatePlane, inferInstance,
    inferInstance,
    Sweep29FIrrationalPlane.dimAtMostOne,
    irrationalCoordinatePlane_not_hasCountableDispersionSet,
    Sweep29FIrrationalPlane.pathPreconnected,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5378

end
end _Consolidated_009

-- Source: TbeOp5380.lean
section _Consolidated_010

/-!
# TBE-OP-5380: the plane minus the rational pairs as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA3x027NotPunctiformAndNowhereLocallyCompactAndFiniteDimensional`:
there is a completely metrizable separable space that is not punctiform, nowhere locally compact,
finite-dimensional.

The witness is the plane with the rational pairs removed: the points of `ℝ × ℝ` having at least
one irrational coordinate, a dense $G_\delta$ subset of the plane and hence Polish. It is
arc connected and locally arc connected, nowhere locally compact (so neither locally compact,
σ-compact nor compact), contains vertical segments (so it is not punctiform), is not
contractible, and has no countable dispersion set. It has covering dimension at most one, being
the union of the zero-dimensional sets of points with both coordinates irrational and with exactly
one rational coordinate (`Sweep29FIrrationalPlane.dimAtMostOne`). A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5380

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5380 holds: the plane with the rational pairs removed is a completely metrizable
separable space that is not punctiform, nowhere locally compact, finite-dimensional. -/
theorem proved :
    PolishSpacesRowMUA3x027NotPunctiformAndNowhereLocallyCompactAndFiniteDimensional :=
  ⟨IrrationalCoordinatePlane, inferInstance,
    inferInstance,
    Sweep29FIrrationalPlane.finiteDimensional,
    irrationalCoordinatePlane_nowhereLocallyCompact,
    irrationalCoordinatePlane_not_punctiform,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5380

end
end _Consolidated_010

-- Source: TbeOp5405.lean
section _Consolidated_011

/-!
# TBE-OP-5405: the plane minus the rational pairs as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA3x053NotHasCountableDispersionSetAndNowhereLocallyCompaH5DD7D1`:
there is a completely metrizable separable space that is not has a countable dispersion set, nowhere
locally compact, finite-dimensional.

The witness is the plane with the rational pairs removed: the points of `ℝ × ℝ` having at least
one irrational coordinate, a dense $G_\delta$ subset of the plane and hence Polish. It is
arc connected and locally arc connected, nowhere locally compact (so neither locally compact,
σ-compact nor compact), contains vertical segments (so it is not punctiform), is not
contractible, and has no countable dispersion set. It has covering dimension at most one, being
the union of the zero-dimensional sets of points with both coordinates irrational and with exactly
one rational coordinate (`Sweep29FIrrationalPlane.dimAtMostOne`). A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5405

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5405 holds: the plane with the rational pairs removed is a completely metrizable
separable space that is not has a countable dispersion set, nowhere locally compact,
finite-dimensional. -/
theorem proved :
    PolishSpacesRowMUA3x053NotHasCountableDispersionSetAndNowhereLocallyCompaH5DD7D1 :=
  ⟨IrrationalCoordinatePlane, inferInstance,
    inferInstance,
    Sweep29FIrrationalPlane.finiteDimensional,
    irrationalCoordinatePlane_not_hasCountableDispersionSet,
    irrationalCoordinatePlane_nowhereLocallyCompact,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5405

end
end _Consolidated_011

-- Source: TbeOp5413.lean
section _Consolidated_012

/-!
# TBE-OP-5413: the plane minus the rational pairs as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA4x061PathConnectedAndNotContractibleAndNotCompactAndFinHEFBAB3`:
there is a completely metrizable separable space that is path connected, not contractible, not
compact, finite-dimensional.

The witness is the plane with the rational pairs removed: the points of `ℝ × ℝ` having at least
one irrational coordinate, a dense $G_\delta$ subset of the plane and hence Polish. It is
arc connected and locally arc connected, nowhere locally compact (so neither locally compact,
σ-compact nor compact), contains vertical segments (so it is not punctiform), is not
contractible, and has no countable dispersion set. It has covering dimension at most one, being
the union of the zero-dimensional sets of points with both coordinates irrational and with exactly
one rational coordinate (`Sweep29FIrrationalPlane.dimAtMostOne`). A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5413

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5413 holds: the plane with the rational pairs removed is a completely metrizable
separable space that is path connected, not contractible, not compact, finite-dimensional. -/
theorem proved :
    PolishSpacesRowMUA4x061PathConnectedAndNotContractibleAndNotCompactAndFinHEFBAB3 :=
  ⟨IrrationalCoordinatePlane, inferInstance,
    Sweep29FIrrationalPlane.not_compact,
    inferInstance,
    irrationalCoordinatePlane_not_contractible,
    Sweep29FIrrationalPlane.finiteDimensional,
    Sweep29FIrrationalPlane.pathPreconnected,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5413

end
end _Consolidated_012

-- Source: TbeOp5427.lean
section _Consolidated_013

/-!
# TBE-OP-5427: the plane minus the rational pairs as a Polish witness

We prove `FrontierMined.PolishSpacesRowMUA3x075PathConnectedAndNotLocallyCompactAndDimAtMostOne`:
there is a completely metrizable separable space that is path connected, not locally compact,
dimension at most one.

The witness is the plane with the rational pairs removed: the points of `ℝ × ℝ` having at least
one irrational coordinate, a dense $G_\delta$ subset of the plane and hence Polish. It is
arc connected and locally arc connected, nowhere locally compact (so neither locally compact,
σ-compact nor compact), contains vertical segments (so it is not punctiform), is not
contractible, and has no countable dispersion set. It has covering dimension at most one, being
the union of the zero-dimensional sets of points with both coordinates irrational and with exactly
one rational coordinate (`Sweep29FIrrationalPlane.dimAtMostOne`). A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5427

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5427 holds: the plane with the rational pairs removed is a completely metrizable
separable space that is path connected, not locally compact, dimension at most one. -/
theorem proved :
    PolishSpacesRowMUA3x075PathConnectedAndNotLocallyCompactAndDimAtMostOne :=
  ⟨IrrationalCoordinatePlane, inferInstance,
    inferInstance,
    Sweep29FIrrationalPlane.dimAtMostOne,
    irrationalCoordinatePlane_not_locallyCompact,
    Sweep29FIrrationalPlane.pathPreconnected,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5427

end
end _Consolidated_013

-- Source: TbeOp5441.lean
section _Consolidated_014

/-!
# TBE-OP-5441: the plane minus the rational pairs as a Polish witness

We prove `FrontierMined.PolishSpacesRowMUA3x089LocallyConnectedAndNotLocallyCompactAndDimAtMostOne`:
there is a completely metrizable separable space that is locally connected, not locally compact,
dimension at most one.

The witness is the plane with the rational pairs removed: the points of `ℝ × ℝ` having at least
one irrational coordinate, a dense $G_\delta$ subset of the plane and hence Polish. It is
arc connected and locally arc connected, nowhere locally compact (so neither locally compact,
σ-compact nor compact), contains vertical segments (so it is not punctiform), is not
contractible, and has no countable dispersion set. It has covering dimension at most one, being
the union of the zero-dimensional sets of points with both coordinates irrational and with exactly
one rational coordinate (`Sweep29FIrrationalPlane.dimAtMostOne`). A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5441

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5441 holds: the plane with the rational pairs removed is a completely metrizable
separable space that is locally connected, not locally compact, dimension at most one. -/
theorem proved :
    PolishSpacesRowMUA3x089LocallyConnectedAndNotLocallyCompactAndDimAtMostOne :=
  ⟨IrrationalCoordinatePlane, inferInstance,
    inferInstance,
    Sweep29FIrrationalPlane.dimAtMostOne,
    irrationalCoordinatePlane_not_locallyCompact,
    Sweep29FIrrationalPlane.locallyConnected,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5441

end
end _Consolidated_014

-- Source: TbeOp5462.lean
section _Consolidated_015

/-!
# TBE-OP-5462: the plane minus the rational pairs as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA4x111ConnectedAndNotBiconnectedAndNotSigmaCompactAndFinH8FF899`:
there is a completely metrizable separable space that is connected, not biconnected, not σ-compact,
finite-dimensional.

The witness is the plane with the rational pairs removed: the points of `ℝ × ℝ` having at least
one irrational coordinate, a dense $G_\delta$ subset of the plane and hence Polish. It is
arc connected and locally arc connected, nowhere locally compact (so neither locally compact,
σ-compact nor compact), contains vertical segments (so it is not punctiform), is not
contractible, and has no countable dispersion set. It has covering dimension at most one, being
the union of the zero-dimensional sets of points with both coordinates irrational and with exactly
one rational coordinate (`Sweep29FIrrationalPlane.dimAtMostOne`). A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5462

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5462 holds: the plane with the rational pairs removed is a completely metrizable
separable space that is connected, not biconnected, not σ-compact, finite-dimensional. -/
theorem proved :
    PolishSpacesRowMUA4x111ConnectedAndNotBiconnectedAndNotSigmaCompactAndFinH8FF899 :=
  ⟨IrrationalCoordinatePlane, inferInstance,
    Sweep29FIrrationalPlane.not_biconnected,
    inferInstance,
    Sweep29FIrrationalPlane.preconnected,
    Sweep29FIrrationalPlane.finiteDimensional,
    inferInstance,
    IrrationalCoordinatePlane.not_sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5462

end
end _Consolidated_015

-- Source: TbeOp5467.lean
section _Consolidated_016

/-!
# TBE-OP-5467: the plane minus the rational pairs as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA4x116ConnectedAndNotHasCountableDispersionSetAndNotCompH0DC9A5`:
there is a completely metrizable separable space that is connected, not has a countable dispersion
set, not compact, dimension at most one.

The witness is the plane with the rational pairs removed: the points of `ℝ × ℝ` having at least
one irrational coordinate, a dense $G_\delta$ subset of the plane and hence Polish. It is
arc connected and locally arc connected, nowhere locally compact (so neither locally compact,
σ-compact nor compact), contains vertical segments (so it is not punctiform), is not
contractible, and has no countable dispersion set. It has covering dimension at most one, being
the union of the zero-dimensional sets of points with both coordinates irrational and with exactly
one rational coordinate (`Sweep29FIrrationalPlane.dimAtMostOne`). A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5467

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5467 holds: the plane with the rational pairs removed is a completely metrizable
separable space that is connected, not has a countable dispersion set, not compact, dimension at
most one. -/
theorem proved :
    PolishSpacesRowMUA4x116ConnectedAndNotHasCountableDispersionSetAndNotCompH0DC9A5 :=
  ⟨IrrationalCoordinatePlane, inferInstance,
    Sweep29FIrrationalPlane.not_compact,
    inferInstance,
    Sweep29FIrrationalPlane.preconnected,
    Sweep29FIrrationalPlane.dimAtMostOne,
    irrationalCoordinatePlane_not_hasCountableDispersionSet,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5467

end
end _Consolidated_016

-- Source: TbeOp5515.lean
section _Consolidated_017

/-!
# TBE-OP-5515: the plane minus the rational pairs as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA4x165ConnectedAndNotHasCountableDispersionSetAndNotLocaHAE4376`:
there is a completely metrizable separable space that is connected, not has a countable dispersion
set, not locally compact, dimension at most one.

The witness is the plane with the rational pairs removed: the points of `ℝ × ℝ` having at least
one irrational coordinate, a dense $G_\delta$ subset of the plane and hence Polish. It is
arc connected and locally arc connected, nowhere locally compact (so neither locally compact,
σ-compact nor compact), contains vertical segments (so it is not punctiform), is not
contractible, and has no countable dispersion set. It has covering dimension at most one, being
the union of the zero-dimensional sets of points with both coordinates irrational and with exactly
one rational coordinate (`Sweep29FIrrationalPlane.dimAtMostOne`). A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5515

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5515 holds: the plane with the rational pairs removed is a completely metrizable
separable space that is connected, not has a countable dispersion set, not locally compact,
dimension at most one. -/
theorem proved :
    PolishSpacesRowMUA4x165ConnectedAndNotHasCountableDispersionSetAndNotLocaHAE4376 :=
  ⟨IrrationalCoordinatePlane, inferInstance,
    inferInstance,
    Sweep29FIrrationalPlane.preconnected,
    Sweep29FIrrationalPlane.dimAtMostOne,
    irrationalCoordinatePlane_not_hasCountableDispersionSet,
    irrationalCoordinatePlane_not_locallyCompact,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5515

end
end _Consolidated_017

-- Source: TbeOp5516.lean
section _Consolidated_018

/-!
# TBE-OP-5516: the plane minus the rational pairs as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA4x166PathConnectedAndNotContractibleAndNotLocallyCompacHF17B4F`:
there is a completely metrizable separable space that is path connected, not contractible, not
locally compact, finite-dimensional.

The witness is the plane with the rational pairs removed: the points of `ℝ × ℝ` having at least
one irrational coordinate, a dense $G_\delta$ subset of the plane and hence Polish. It is
arc connected and locally arc connected, nowhere locally compact (so neither locally compact,
σ-compact nor compact), contains vertical segments (so it is not punctiform), is not
contractible, and has no countable dispersion set. It has covering dimension at most one, being
the union of the zero-dimensional sets of points with both coordinates irrational and with exactly
one rational coordinate (`Sweep29FIrrationalPlane.dimAtMostOne`). A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5516

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5516 holds: the plane with the rational pairs removed is a completely metrizable
separable space that is path connected, not contractible, not locally compact, finite-dimensional.
-/
theorem proved :
    PolishSpacesRowMUA4x166PathConnectedAndNotContractibleAndNotLocallyCompacHF17B4F :=
  ⟨IrrationalCoordinatePlane, inferInstance,
    inferInstance,
    irrationalCoordinatePlane_not_contractible,
    Sweep29FIrrationalPlane.finiteDimensional,
    irrationalCoordinatePlane_not_locallyCompact,
    Sweep29FIrrationalPlane.pathPreconnected,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5516

end
end _Consolidated_018

-- Source: TbeOp5444.lean
section _Consolidated_019

/-!
# TBE-OP-5444: locally compact, totally path-disconnected, not FPP, not dim ≤ 1 Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x093TotallyPathDisconnectedAndNotFixedPointPropertyAndH8F8C2E`
using `(ℕ → PseudoArcConstruction.Space) ⊕ PUnit`. The countable power of the pseudo-arc is a
compact strongly infinite-dimensional totally path-disconnected Polish space; adding an isolated
point breaks the fixed-point property while preserving compactness and total path-disconnectedness.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5444

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem piNat_pseudoArc_totallyPathDisconnected :
    TotallyPathDisconnectedSpace (ℕ → PseudoArcConstruction.Space) := by
  refine ⟨fun x y h ↦ funext fun n ↦ ?_⟩
  have _ := PseudoArcConstruction.totallyPathDisconnectedSpace
  exact TotallyPathDisconnectedSpace.eq_of_joined (x n) (y n) (h.map (continuous_apply n))

private theorem piNat_pseudoArc_not_dimAtMostOne :
    ¬DimAtMostOneSpace (ℕ → PseudoArcConstruction.Space) := fun _ ↦ by
  have _ : FiniteDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
    dimAtMostOne_finiteDimensional
  have _ : CountableDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
    finiteDimensional_secondCountable_regular_countableDimensional
  have _ : WeaklyInfiniteDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
  exact OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
    inferInstance

/-- TBE-OP-5444: `(ℕ → PseudoArcConstruction.Space) ⊕ PUnit` is a locally compact, totally
path-disconnected Polish space without the fixed-point property and not of dimension ≤ 1. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x093TotallyPathDisconnectedAndNotFixedPointPropertyAndH8F8C2E :=
  by
  have _ : TotallyPathDisconnectedSpace (ℕ → PseudoArcConstruction.Space) :=
    piNat_pseudoArc_totallyPathDisconnected
  refine ⟨(ℕ → PseudoArcConstruction.Space) ⊕ PUnit, inferInstance, inferInstance, ?_,
    not_fixedPointProperty_sum, inferInstance, inferInstance, totallyPathDisconnected_sum⟩
  rw [sum_dimAtMostOne_iff]
  exact fun h ↦ piNat_pseudoArc_not_dimAtMostOne h.1

end TopologyByExample.OpenProblems.Solutions.TbeOp5444

end
end _Consolidated_019

-- Source: TbeOp5446.lean
section _Consolidated_020

/-!
# TBE-OP-5446: non-compact, locally compact, rigid, not countable-dispersion-set Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x095NotHasCountableDispersionSetAndNotCompactAndLocallHB238D2`
using `RigidSquare ⊕ OpenRigidDendrite`. Both summands are locally compact connected rigid Polish
spaces; `RigidSquare` is compact and lacks a countable dispersion set, while `OpenRigidDendrite` is
non-compact, so no homeomorphism can swap the two components.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5446

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

/-- TBE-OP-5446: `RigidSquare ⊕ OpenRigidDendrite` is a non-compact, locally compact, rigid Polish
space without a countable dispersion set. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x095NotHasCountableDispersionSetAndNotCompactAndLocallHB238D2 :=
  by
  have _ : IsCompletelyMetrizableSpace RigidSquare := RigidSquare.isCompletelyMetrizableSpace
  have _ : IsCompletelyMetrizableSpace OpenRigidDendrite :=
    OpenRigidDendrite.isCompletelyMetrizableSpace
  have _ : SeparableSpace RigidSquare := RigidSquare.separableSpace
  have _ : SeparableSpace OpenRigidDendrite := OpenRigidDendrite.separableSpace
  have _ : LocallyCompactSpace RigidSquare := RigidSquare.locallyCompactSpace
  have _ : LocallyCompactSpace OpenRigidDendrite := OpenRigidDendrite.locallyCompactSpace
  have _ : PreconnectedSpace RigidSquare := RigidSquare.preconnectedSpace
  have _ : ConnectedSpace OpenRigidDendrite := OpenRigidDendrite.connectedSpace
  have _ : Nonempty RigidSquare := by
    have _ := RigidSquare.nontrivial; infer_instance
  have _ : RigidSpace RigidSquare := RigidSquare.rigidSpace
  have _ : RigidSpace OpenRigidDendrite := OpenRigidDendrite.rigidSpace
  have hneq : ¬Nonempty (RigidSquare ≃ₜ OpenRigidDendrite) := fun ⟨e⟩ ↦ by
    have _ : CompactSpace RigidSquare := RigidSquare.compactSpace
    exact OpenRigidDendrite.not_compactSpace e.compactSpace
  refine ⟨RigidSquare ⊕ OpenRigidDendrite, inferInstance,
    not_compact_sum_right OpenRigidDendrite.not_compactSpace, inferInstance, ?_,
    locallyCompact_sum, rigid_sum_of_connected_not_homeomorph hneq, inferInstance⟩
  rw [sum_hasCountableDispersionSet_iff]
  exact fun h ↦ RigidSquare.not_hasCountableDispersionSet h.1

end TopologyByExample.OpenProblems.Solutions.TbeOp5446

end
end _Consolidated_020

-- Source: TbeOp5447.lean
section _Consolidated_021

/-!
# TBE-OP-5447: non-compact, locally compact, linearly orderable, not LC, not TPD Polish space

We prove
`FrontierMined.PolishSpacesRowMUA5x096NotLocallyConnectedAndNotTotallyPathDisconnectedAnHC6CAD6`
using the closed subset `S = {0} ∪ {1 / (n + 1) | n : ℕ} ∪ [2, ∞)` of `ℝ`. As a closed subset of
`ℝ`, `S` is locally compact and Polish; it is unbounded (non-compact), contains `[2, 3]` (not
totally path-disconnected), fails local connectedness at `0` (every neighborhood of `0` contains
isolated points `1 / (n + 1)`), and its subspace topology coincides with the order topology
inherited from `ℝ`.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5447

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open Set Filter

/-- The subset `{0} ∪ {1 / (n + 1) | n : ℕ} ∪ [2, ∞)` of `ℝ`. -/
noncomputable def seqRaySet : Set ℝ :=
  {0} ∪ range (fun n : ℕ ↦ (1 : ℝ) / (n + 1 : ℝ)) ∪ Ici (2 : ℝ)

/-- Subspace `seqRaySet` of `ℝ`. -/
abbrev SeqRay : Type := seqRaySet

private theorem seqRaySet_nonneg {x : ℝ} (hx : x ∈ seqRaySet) : 0 ≤ x := by
  rcases hx with (rfl | ⟨n, rfl⟩) | hx
  · exact le_rfl
  · positivity
  · linarith [mem_Ici.1 hx]

private theorem seqRaySet_not_Ioo_one_two {x : ℝ} (hx : x ∈ seqRaySet) : ¬(1 < x ∧ x < 2) := by
  rintro ⟨h1, h2⟩
  rcases hx with (rfl | ⟨n, rfl⟩) | hx
  · linarith
  · have : (1 : ℝ) / (n + 1 : ℝ) ≤ 1 := by
      rw [div_le_one (by positivity)]; linarith
    linarith
  · linarith [mem_Ici.1 hx]

private theorem isClosed_seqRaySet : IsClosed seqRaySet := by
  have hconv : IsClosed ({0} ∪ range (fun n : ℕ ↦ (1 : ℝ) / (n + 1 : ℝ))) := by
    rw [← isSeqClosed_iff_isClosed]
    intro u x hu hx
    by_cases h0 : x = 0
    · exact Or.inl h0
    · right
      have hpos : 0 < |x| := abs_pos.2 h0
      have hev : ∀ᶠ k in atTop, dist (u k) x < |x| / 2 :=
        hx.eventually (Metric.ball_mem_nhds x (half_pos hpos))
      have hgt : ∀ k, dist (u k) x < |x| / 2 → u k ≠ 0 := fun k hk h0k ↦ by
        rw [h0k, Real.dist_eq, zero_sub, abs_neg] at hk
        linarith
      obtain ⟨N, hN⟩ := eventually_atTop.1 hev
      have hbd : ∀ k ≥ N, ∃ n : ℕ, u k = 1 / (n + 1 : ℝ) ∧ (n + 1 : ℝ) ≤ 2 / |x| := by
        intro k hk
        have hne := hgt k (hN k hk)
        rcases hu k with hzero | ⟨n, hn⟩
        · exact (hne hzero).elim
        · refine ⟨n, hn.symm, ?_⟩
          have hdist := hN k hk
          rw [← hn, Real.dist_eq] at hdist
          have hlb : |x| / 2 < (1 : ℝ) / (n + 1 : ℝ) := by
            have h1 : |x| - |(1 : ℝ) / (n + 1 : ℝ)| ≤ |(1 : ℝ) / (n + 1 : ℝ) - x| := by
              have := abs_sub_abs_le_abs_sub x ((1 : ℝ) / (n + 1 : ℝ))
              rwa [abs_sub_comm] at this
            have h2 : 0 ≤ (1 : ℝ) / (n + 1 : ℝ) := by positivity
            rw [abs_of_nonneg h2] at h1
            linarith
          have hn_pos : (0 : ℝ) < (n + 1 : ℝ) := by positivity
          have : (n + 1 : ℝ) * (|x| / 2) < 1 := by
            have hmul := (lt_div_iff₀ hn_pos).1 hlb
            linarith
          rw [le_div_iff₀ hpos]
          linarith
      let M : ℕ := Nat.ceil (2 / |x|)
      have hfin : (range (fun i : Fin (M + 1) ↦ (1 : ℝ) / (i.val + 1 : ℝ))).Finite :=
        finite_range _
      have hcl : IsClosed (range (fun i : Fin (M + 1) ↦ (1 : ℝ) / (i.val + 1 : ℝ))) :=
        hfin.isClosed
      have hmem : x ∈ range (fun i : Fin (M + 1) ↦ (1 : ℝ) / (i.val + 1 : ℝ)) := by
        refine hcl.mem_of_tendsto hx (eventually_atTop.2 ⟨N, fun k hk ↦ ?_⟩)
        obtain ⟨n, hnk, hnbd⟩ := hbd k hk
        have hnM : n < M + 1 := by
          have hle : (n : ℝ) ≤ M := by
            have : (n : ℝ) ≤ 2 / |x| := by linarith
            exact this.trans (Nat.le_ceil _)
          have : n ≤ M := by exact_mod_cast hle
          omega
        exact ⟨⟨n, hnM⟩, hnk.symm⟩
      rcases hmem with ⟨i, hi⟩
      exact ⟨i.val, hi⟩
  exact hconv.union isClosed_Ici

private theorem seqRay_not_compact : ¬CompactSpace SeqRay := fun _ ↦ by
  have hc : IsCompact seqRaySet := isCompact_iff_compactSpace.2 inferInstance
  obtain ⟨C, hC⟩ := hc.isBounded.subset_closedBall (0 : ℝ)
  have hmem : max 2 (|C| + 1) ∈ seqRaySet := Or.inr (le_max_left _ _)
  have hb := hC hmem
  rw [Metric.mem_closedBall, Real.dist_eq, sub_zero,
    abs_of_pos (lt_of_lt_of_le (by norm_num) (le_max_left 2 _))] at hb
  linarith [le_max_right 2 (|C| + 1), le_abs_self C]

private theorem seqRay_not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace SeqRay := by
  intro h
  let a : SeqRay := ⟨2, Or.inr le_rfl⟩
  let b : SeqRay := ⟨3, Or.inr (by norm_num)⟩
  let γ : Path a b :=
    { toFun := fun t ↦ ⟨2 + (t : ℝ), Or.inr (mem_Ici.2 (by linarith [t.property.1]))⟩
      continuous_toFun := (continuous_const.add continuous_subtypeVal).subtype_mk _
      source' := by ext; simp only [Icc.coe_zero, add_zero, a]
      target' := by ext; norm_num [b] }
  have hab : a = b := h.eq_of_joined a b ⟨γ⟩
  have := congrArg Subtype.val hab
  norm_num [a, b] at this

private theorem seqRay_rec_singleton_eq_Ioo (n : ℕ) :
    ∃ a b : SeqRay, Ioo a b = {⟨(1 : ℝ) / (n + 1 : ℝ), Or.inl (Or.inr ⟨n, rfl⟩)⟩} := by
  cases n with
  | zero =>
    refine ⟨⟨(1 : ℝ) / 2, Or.inl (Or.inr ⟨1, by norm_num⟩)⟩, ⟨2, Or.inr le_rfl⟩, ?_⟩
    ext y
    simp only [mem_Ioo, mem_singleton_iff, Subtype.ext_iff]
    constructor
    · rintro ⟨h1, h2⟩
      have h1' : (1 : ℝ) / 2 < y.val := h1
      have h2' : y.val < 2 := h2
      rcases y.property with (hy | ⟨m, hm⟩) | hy
      · rw [hy] at h1'; norm_num at h1'
      · rw [← hm] at h1' ⊢
        have hm0 : m = 0 := by
          by_contra hm0
          have hm1 : (2 : ℝ) ≤ (m + 1 : ℝ) := by
            exact_mod_cast Nat.succ_le_succ (Nat.pos_of_ne_zero hm0)
          have : (1 : ℝ) / (m + 1 : ℝ) ≤ 1 / 2 :=
            one_div_le_one_div_of_le (by norm_num) hm1
          linarith
        simp only [hm0, CharP.cast_eq_zero, zero_add, ne_eq, one_ne_zero, not_false_eq_true,
            div_self]
      · linarith [mem_Ici.1 hy]
    · intro hy
      constructor
      · change (1 : ℝ) / 2 < y.val; rw [hy]; norm_num
      · change y.val < 2; rw [hy]; norm_num
  | succ k =>
    refine ⟨⟨(1 : ℝ) / (k + 3 : ℝ), Or.inl (Or.inr ⟨k + 2, by push_cast; ring⟩)⟩,
      ⟨(1 : ℝ) / (k + 1 : ℝ), Or.inl (Or.inr ⟨k, rfl⟩)⟩, ?_⟩
    ext y
    simp only [mem_Ioo, mem_singleton_iff, Subtype.ext_iff]
    constructor
    · rintro ⟨h1, h2⟩
      have h1' : (1 : ℝ) / (k + 3 : ℝ) < y.val := h1
      have h2' : y.val < (1 : ℝ) / (k + 1 : ℝ) := h2
      rcases y.property with (hy | ⟨m, hm⟩) | hy
      · rw [mem_singleton_iff] at hy
        have hpos : (0 : ℝ) < (1 : ℝ) / (k + 3 : ℝ) := by positivity
        linarith
      · rw [← hm] at h1' h2' ⊢
        have hlt1 : (m + 1 : ℝ) < (k + 3 : ℝ) :=
          (one_div_lt_one_div (by positivity) (by positivity)).1 h1'
        have hlt2 : (k + 1 : ℝ) < (m + 1 : ℝ) :=
          (one_div_lt_one_div (by positivity) (by positivity)).1 h2'
        have h1n : m + 1 < k + 3 := by exact_mod_cast hlt1
        have h2n : k + 1 < m + 1 := by exact_mod_cast hlt2
        have hm_eq : m = k + 1 := by omega
        simp only [hm_eq, Nat.cast_add, Nat.cast_one, one_div]
      · have : (1 : ℝ) / (k + 1 : ℝ) ≤ 1 := by
          rw [div_le_one (by positivity)]; linarith
        linarith [mem_Ici.1 hy]
    · intro hy
      constructor
      · change (1 : ℝ) / (k + 3 : ℝ) < y.val
        rw [hy]; push_cast
        exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
      · change y.val < (1 : ℝ) / (k + 1 : ℝ)
        rw [hy]; push_cast
        exact one_div_lt_one_div_of_lt (by positivity) (by linarith)

private theorem seqRay_not_locallyConnected : ¬LocallyConnectedSpace SeqRay := by
  intro hlc
  let z0 : SeqRay := ⟨0, Or.inl (Or.inl rfl)⟩
  obtain ⟨U, ⟨hUo, hz0U, hUc⟩, _⟩ :=
    (hlc.open_connected_basis z0).mem_iff.1 Filter.univ_mem
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hUo z0 hz0U
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
  let p : SeqRay := ⟨(1 : ℝ) / (n + 1 : ℝ), Or.inl (Or.inr ⟨n, rfl⟩)⟩
  have hpU : p ∈ U := by
    apply hball
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, sub_zero, abs_of_pos (by positivity)]
    exact hn
  obtain ⟨a, b, hab⟩ := seqRay_rec_singleton_eq_Ioo n
  have hp_open : IsOpen ({p} : Set SeqRay) := by
    rw [← hab]
    have hEq : Ioo a b = Subtype.val ⁻¹' Ioo a.val b.val := rfl
    rw [hEq]
    exact isOpen_Ioo.preimage continuous_subtypeVal
  have hcl : IsClopen ({p} : Set SeqRay) := ⟨isClosed_singleton, hp_open⟩
  have hne : (U ∩ {p}).Nonempty := ⟨p, hpU, rfl⟩
  have hne' : (U ∩ {p}ᶜ).Nonempty := ⟨z0, hz0U, fun h ↦ by
    have := congrArg Subtype.val h
    have hpos : (0 : ℝ) < (1 : ℝ) / (n + 1 : ℝ) := by positivity
    linarith⟩
  obtain ⟨x, _, hx1, hx2⟩ := hUc.isPreconnected {p} {p}ᶜ hcl.isOpen hcl.isClosed.isOpen_compl
    (fun x _ ↦ by by_cases h : x ∈ ({p} : Set SeqRay) <;> simp) hne hne'
  exact hx2 hx1

private theorem seqRay_orderTopology : @OrderTopology SeqRay _ inferInstance := by
  constructor
  have hle : (inferInstance : TopologicalSpace SeqRay) ≤ Preorder.topology SeqRay := by
    refine le_generateFrom ?_
    rintro s ⟨a, rfl | rfl⟩
    · exact (isOpen_Ioi (a := a.val)).preimage continuous_subtypeVal
    · exact (isOpen_Iio (a := a.val)).preimage continuous_subtypeVal
  have hge : Preorder.topology SeqRay ≤ (inferInstance : TopologicalSpace SeqRay) := by
    intro U hUo
    rw [@isOpen_iff_forall_mem_open SeqRay (Preorder.topology SeqRay)]
    intro x hxU
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hUo x hxU
    have hsub_ball : ∀ y : SeqRay, |y.val - x.val| < r → y ∈ U := fun y hy ↦
      hball (by simpa only [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] using hy)
    have hisOpen_Iio : ∀ a : SeqRay, @IsOpen SeqRay (Preorder.topology SeqRay) (Iio a) := fun a ↦
      TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inr rfl⟩
    have hisOpen_Ioi : ∀ a : SeqRay, @IsOpen SeqRay (Preorder.topology SeqRay) (Ioi a) := fun a ↦
      TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inl rfl⟩
    have hisOpen_Ioo : ∀ a b : SeqRay, @IsOpen SeqRay (Preorder.topology SeqRay) (Ioo a b) :=
      fun a b ↦ @IsOpen.inter SeqRay (Preorder.topology SeqRay) _ _ (hisOpen_Ioi a) (hisOpen_Iio b)
    rcases x.property with (hx0 | ⟨n, hn⟩) | hx2
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      let b : SeqRay := ⟨(1 : ℝ) / (n + 1 : ℝ), Or.inl (Or.inr ⟨n, rfl⟩)⟩
      refine ⟨Iio b, fun y hy ↦ hsub_ball y ?_, hisOpen_Iio b, ?_⟩
      · have hy0 : 0 ≤ y.val := seqRaySet_nonneg y.property
        have hyb : y.val < (1 : ℝ) / (n + 1 : ℝ) := hy
        rw [hx0, sub_zero, abs_of_nonneg hy0]
        exact hyb.trans hn
      · change x.val < b.val
        rw [hx0]; positivity
    · obtain ⟨a, b, hab⟩ := seqRay_rec_singleton_eq_Ioo n
      have hx_eq : x = ⟨(1 : ℝ) / (n + 1 : ℝ), Or.inl (Or.inr ⟨n, rfl⟩)⟩ := Subtype.ext hn.symm
      refine ⟨Ioo a b, ?_, hisOpen_Ioo a b, by rw [hab, hx_eq]; rfl⟩
      rw [hab, ← hx_eq]; exact singleton_subset_iff.2 hxU
    · rcases eq_or_lt_of_le (mem_Ici.1 hx2) with hx_eq2 | hx_gt2
      · let a : SeqRay := ⟨1, Or.inl (Or.inr ⟨0, by norm_num⟩)⟩
        let b : SeqRay := ⟨2 + r, Or.inr (mem_Ici.2 (by linarith))⟩
        refine ⟨Ioo a b, fun y ⟨hya, hyb⟩ ↦ hsub_ball y ?_, hisOpen_Ioo a b,
          ⟨by change (1 : ℝ) < x.val; linarith, by change x.val < 2 + r; linarith⟩⟩
        have hy2 : 2 ≤ y.val := by
          by_contra hlt
          push Not at hlt
          exact seqRaySet_not_Ioo_one_two y.property ⟨hya, hlt⟩
        have hyb' : y.val < 2 + r := hyb
        rw [← hx_eq2, abs_lt]
        constructor <;> linarith
      · let δ : ℝ := min r (x.val - 2)
        have hδ : 0 < δ := lt_min hr (by linarith)
        let a : SeqRay :=
          ⟨x.val - δ / 2, Or.inr (mem_Ici.2 (by linarith [min_le_right r (x.val - 2)]))⟩
        let b : SeqRay := ⟨x.val + δ / 2, Or.inr (mem_Ici.2 (by linarith))⟩
        refine ⟨Ioo a b, fun y ⟨hya, hyb⟩ ↦ hsub_ball y ?_, hisOpen_Ioo a b,
          ⟨by change x.val - δ / 2 < x.val; linarith,
           by change x.val < x.val + δ / 2; linarith⟩⟩
        have hya' : x.val - δ / 2 < y.val := hya
        have hyb' : y.val < x.val + δ / 2 := hyb
        rw [abs_lt]
        constructor <;> linarith [min_le_left r (x.val - 2)]
  exact le_antisymm hle hge

/-- TBE-OP-5447: `SeqRay = {0} ∪ {1 / (n + 1) | n : ℕ} ∪ [2, ∞)` is a non-compact, locally
compact, linearly orderable, not locally connected, not totally path-disconnected Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA5x096NotLocallyConnectedAndNotTotallyPathDisconnectedAnHC6CAD6 :=
  by
  have _ : TopologicalSpace.IsCompletelyMetrizableSpace SeqRay :=
    isClosed_seqRaySet.isCompletelyMetrizableSpace
  have _ : LocallyCompactSpace SeqRay :=
    locallyCompact_of_isClosedEmbedding isClosed_seqRaySet.isClosedEmbedding_subtypeVal
  exact ⟨SeqRay, inferInstance, seqRay_not_compact, inferInstance,
    ⟨inferInstance, seqRay_orderTopology⟩, inferInstance, seqRay_not_locallyConnected,
    inferInstance, seqRay_not_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5447

end
end _Consolidated_021

-- Source: TbeOp5448.lean
section _Consolidated_022

/-!
# TBE-OP-5448: compact, connected, not path-connected, not FPP, not homogeneous Polish space

We prove
`FrontierMined.PolishSpacesRowMUA5x097ConnectedAndNotPathConnectedAndNotFixedPointProperH533203`
using `ClosedPointWedge Circle ClosedTopologistsSineCurve`. Both summands are compact connected
Polish spaces; `Circle` lacks the fixed-point property (antipodal map), `ClosedTopologistsSineCurve`
is not path-connected, and any non-basepoint on `Circle` is a non-cut point whereas the wedge point
is a cut point, breaking homogeneity.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5448

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem circle_not_fixedPointProperty : ¬FixedPointProperty Circle := fun ⟨h⟩ ↦ by
  obtain ⟨z, hz⟩ := h (fun z : Circle ↦ -z) continuous_neg
  have h0 : (z : ℂ) = 0 := by
    have hc : (-z : Circle).val = z.val := congrArg Subtype.val hz
    simp only [Circle.coe_neg] at hc
    linear_combination -hc / 2
  have h1 : ‖(z : ℂ)‖ = 1 := Circle.norm_coe z
  rw [h0, norm_zero] at h1
  norm_num at h1

private theorem circle_isPreconnected_compl (x : Circle) : IsPreconnected ({x}ᶜ : Set Circle) := by
  let f : ℝ → Circle := fun t ↦ x * Circle.exp t
  have hf : Continuous f := continuous_const.mul Circle.exp.continuous
  have hEq : f '' Set.Ioo (0 : ℝ) (2 * Real.pi) = {x}ᶜ := by
    ext z
    simp only [Set.mem_image, Set.mem_Ioo, Set.mem_compl_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨t, ⟨ht0, ht2⟩, rfl⟩ heq
      have h1 : Circle.exp t = 1 := by
        simpa [f] using congrArg (x⁻¹ * ·) heq
      have hc : Complex.exp (t * Complex.I) = 1 := congrArg Subtype.val h1
      rw [Complex.exp_eq_one_iff] at hc
      obtain ⟨n, hn⟩ := hc
      have hr : t = n * (2 * Real.pi) := by
        simpa only [Complex.mul_im, Complex.ofReal_re, Complex.I_im, mul_one, Complex.ofReal_im,
            Complex.I_re, mul_zero, add_zero, Complex.intCast_re, Complex.mul_re, Complex.re_ofNat,
            Complex.im_ofNat, sub_zero, zero_mul, Complex.intCast_im,
            sub_self] using congrArg Complex.im hn
      have hn0 : (0 : ℝ) < n := by nlinarith [Real.pi_pos]
      have hn1 : (n : ℝ) < 1 := by nlinarith [Real.pi_pos]
      have hni0 : 0 < n := by exact_mod_cast hn0
      have hni1 : n < 1 := by exact_mod_cast hn1
      omega
    · intro hzx
      let w : Circle := x⁻¹ * z
      have hw1 : w ≠ 1 := fun hw ↦ hzx (by simpa [w] using congrArg (x * ·) hw)
      have harg_ne : Complex.arg (w : ℂ) ≠ 0 := fun ha ↦ by
        apply hw1
        apply Subtype.ext
        have habs := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
        rw [Circle.norm_coe w, ha] at habs
        simpa only [Circle.coe_one, Complex.ofReal_one, Complex.ofReal_zero, zero_mul,
            Complex.exp_zero, mul_one] using habs.symm
      by_cases hpos : 0 < Complex.arg (w : ℂ)
      · refine ⟨Complex.arg (w : ℂ), ⟨hpos, lt_of_le_of_lt (Complex.arg_le_pi _)
          (by linarith [Real.pi_pos])⟩, ?_⟩
        have hexp : Circle.exp (Complex.arg (w : ℂ)) = w := by
          apply Subtype.ext
          have habs := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
          rw [Circle.norm_coe w] at habs
          rw [Circle.coe_exp]
          simpa only [Complex.ofReal_one, one_mul] using habs
        change x * Circle.exp (Complex.arg (w : ℂ)) = z
        rw [hexp]; simp only [mul_inv_cancel_left, w]
      · have hneg : Complex.arg (w : ℂ) < 0 := lt_of_le_of_ne (not_lt.1 hpos) harg_ne
        refine ⟨Complex.arg (w : ℂ) + 2 * Real.pi,
          ⟨by linarith [Complex.neg_pi_lt_arg (w : ℂ)], by linarith⟩, ?_⟩
        have hexp : Circle.exp (Complex.arg (w : ℂ) + 2 * Real.pi) = w := by
          apply Subtype.ext
          have habs := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
          rw [Circle.norm_coe w] at habs
          rw [Circle.coe_exp]
          have hper : ((Complex.arg (w : ℂ) + 2 * Real.pi : ℝ) : ℂ) * Complex.I =
              (Complex.arg (w : ℂ) : ℂ) * Complex.I + 2 * Real.pi * Complex.I := by
            push_cast; ring
          rw [hper, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]
          simpa only [Complex.ofReal_one, one_mul] using habs
        change x * Circle.exp (Complex.arg (w : ℂ) + 2 * Real.pi) = z
        rw [hexp]; simp only [mul_inv_cancel_left, w]
  rw [← hEq]
  exact isPreconnected_Ioo.image f hf.continuousOn

/-- TBE-OP-5448: `ClosedPointWedge Circle ClosedTopologistsSineCurve` is a compact, connected,
non-path-connected, non-homogeneous Polish space without the fixed-point property. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA5x097ConnectedAndNotPathConnectedAndNotFixedPointProperH533203 :=
  by
  have hX : HasClosedPoint Circle := ⟨⟨1, isClosed_singleton⟩⟩
  have hY : HasClosedPoint ClosedTopologistsSineCurve :=
    ⟨⟨ClosedTopologistsSineCurve.origin, isClosed_singleton⟩⟩
  have _ : TopologicalSpace.IsCompletelyMetrizableSpace ClosedTopologistsSineCurve :=
    ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
  have _ : Nontrivial Circle := ⟨⟨1, -1, fun h ↦ by
    have := congrArg Subtype.val h; norm_num at this⟩⟩
  have _ : Nontrivial ClosedTopologistsSineCurve :=
    ⟨⟨ClosedTopologistsSineCurve.origin,
      ⟨(1, Real.sin 1), Or.inl ⟨1, ⟨zero_lt_one, le_rfl⟩, by simp only [inv_one]⟩⟩,
      fun h ↦ by
        have := congrArg (Prod.fst ∘ Subtype.val) h
        norm_num [ClosedTopologistsSineCurve.origin] at this⟩⟩
  obtain ⟨x, hx⟩ := exists_ne (ClosedPointWedge.canonicalBasepoint hX)
  exact ⟨ClosedPointWedge Circle ClosedTopologistsSineCurve, inferInstance,
    wedge_compactSpace,
    ClosedPointWedge.isCompletelyMetrizableSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ circle_not_fixedPointProperty (wedge_fixedPointProperty_iff.1 h).1,
    wedge_not_homogeneous_of_nonCutPoint_left ⟨x, hx, circle_isPreconnected_compl x⟩,
    fun h ↦ ClosedTopologistsSineCurve.not_pathPreconnectedSpace
      (ClosedPointWedge.pathPreconnectedSpace_iff.1 h).2,
    wedge_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5448

end
end _Consolidated_022

-- Source: TbeOp5449.lean
section _Consolidated_023

/-!
# TBE-OP-5449: nowhere locally compact, weakly infinite-dimensional, not dim ≤ 1 Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x098NowhereLocallyCompactAndNotDimAtMostOneAndWeaklyInHFE4232`
using `(ℝ × ℝ) × (ℕ → ℕ)`. Baire space `ℕ → ℕ` is zero-dimensional and nowhere locally compact,
while `ℝ × ℝ` is countable-dimensional and contains `I × I` as a closed subspace (hence not of
dimension ≤ 1). Their product is countable-dimensional (hence weakly infinite-dimensional),
nowhere locally compact, Polish, and not of dimension ≤ 1.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5449

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem not_compact_nat : ¬CompactSpace ℕ := fun _ ↦ by
  obtain ⟨t, ht⟩ := (isCompact_univ (X := ℕ)).elim_finite_subcover (fun n : ℕ ↦ {n})
    (fun n ↦ isOpen_discrete {n}) (fun n _ ↦ Set.mem_iUnion.2 ⟨n, rfl⟩)
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
  have hmem := ht (Set.mem_univ m)
  simp only [Set.mem_iUnion, Set.mem_singleton_iff, exists_prop, exists_eq_right'] at hmem
  exact hm hmem

private theorem realSq_not_dimAtMostOne : ¬DimAtMostOneSpace (ℝ × ℝ) := fun ⟨h⟩ ↦ by
  have hemb : Topology.IsClosedEmbedding
      (fun p : unitInterval × unitInterval ↦ ((p.1 : ℝ), (p.2 : ℝ))) :=
    isClosed_Icc.isClosedEmbedding_subtypeVal.prodMap isClosed_Icc.isClosedEmbedding_subtypeVal
  exact not_dimAtMostOneSpace_unitInterval_sq
    ⟨Sweep30F2Toolkit.coveringDimLe_of_isClosedEmbedding hemb h⟩

/-- TBE-OP-5449: `(ℝ × ℝ) × (ℕ → ℕ)` is a nowhere locally compact, weakly infinite-dimensional
Polish space not of dimension ≤ 1. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x098NowhereLocallyCompactAndNotDimAtMostOneAndWeaklyInHFE4232 :=
  by
  have _ : NowhereLocallyCompactSpace (ℕ → ℕ) := piNat_nowhereLocallyCompact not_compact_nat
  have _ : CountableDimensionalSpace ℝ :=
    have _ := realLine_embeddableInRealLine
    embeddableInRealLine_countableDimensional
  have _ : CountableDimensionalSpace (ℝ × ℝ) := prod_countableDimensional
  have _ : CountableDimensionalSpace (ℕ → ℕ) := zeroDimensional_countableDimensional
  have _ : CountableDimensionalSpace ((ℝ × ℝ) × (ℕ → ℕ)) := prod_countableDimensional
  exact ⟨(ℝ × ℝ) × (ℕ → ℕ), inferInstance, inferInstance,
    prod_not_dimAtMostOne_of_left realSq_not_dimAtMostOne,
    prod_nowhereLocallyCompact_of_right, inferInstance,
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5449

end
end _Consolidated_023

-- Source: TbeOp5451.lean
section _Consolidated_024

/-!
# TBE-OP-5451: non-compact, `σ`-compact, rigid, not dim ≤ 1 Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x100NotCompactAndSigmaCompactAndRigidAndNotDimAtMostOne`
using `RigidSquare ⊕ OpenRigidDendrite`. Both summands are `σ`-compact connected rigid Polish
spaces; `RigidSquare` is compact and contains a closed copy of `I × I` (so not dim ≤ 1), while
`OpenRigidDendrite` is non-compact, preventing any homeomorphism from exchanging the components.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5451

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

/-- TBE-OP-5451: `RigidSquare ⊕ OpenRigidDendrite` is a non-compact, `σ`-compact, rigid Polish
space not of dimension ≤ 1. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x100NotCompactAndSigmaCompactAndRigidAndNotDimAtMostOne := by
  have _ : IsCompletelyMetrizableSpace RigidSquare := RigidSquare.isCompletelyMetrizableSpace
  have _ : IsCompletelyMetrizableSpace OpenRigidDendrite :=
    OpenRigidDendrite.isCompletelyMetrizableSpace
  have _ : SeparableSpace RigidSquare := RigidSquare.separableSpace
  have _ : SeparableSpace OpenRigidDendrite := OpenRigidDendrite.separableSpace
  have _ : SigmaCompactSpace RigidSquare := RigidSquare.sigmaCompactSpace
  have _ : SigmaCompactSpace OpenRigidDendrite := OpenRigidDendrite.sigmaCompactSpace
  have _ : PreconnectedSpace RigidSquare := RigidSquare.preconnectedSpace
  have _ : ConnectedSpace OpenRigidDendrite := OpenRigidDendrite.connectedSpace
  have _ : Nonempty RigidSquare := by
    have _ := RigidSquare.nontrivial; infer_instance
  have _ : RigidSpace RigidSquare := RigidSquare.rigidSpace
  have _ : RigidSpace OpenRigidDendrite := OpenRigidDendrite.rigidSpace
  have hneq : ¬Nonempty (RigidSquare ≃ₜ OpenRigidDendrite) := fun ⟨e⟩ ↦ by
    have _ : CompactSpace RigidSquare := RigidSquare.compactSpace
    exact OpenRigidDendrite.not_compactSpace e.compactSpace
  refine ⟨RigidSquare ⊕ OpenRigidDendrite, inferInstance,
    not_compact_sum_right OpenRigidDendrite.not_compactSpace, inferInstance, ?_,
    rigid_sum_of_connected_not_homeomorph hneq, inferInstance, sigmaCompact_sum⟩
  rw [sum_dimAtMostOne_iff]
  intro ⟨hdim, _⟩
  exact not_dimAtMostOneSpace_unitInterval_sq
    ⟨Sweep30F2Toolkit.coveringDimLe_of_isClosedEmbedding RigidAttachment.isClosedEmbedding_baseIncl
      hdim.out⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5451

end
end _Consolidated_024

-- Source: TbeOp5453.lean
section _Consolidated_025

/-!
# TBE-OP-5453: rigid, not locally connected, not countable-dispersion-set Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x102NotLocallyConnectedAndNotHasCountableDispersionSetH78D32E`
using `RigidSquare ⊕ RigidCompactCombAttachment.Space`. Both summands are connected rigid Polish
spaces; `RigidSquare` is locally connected and lacks a countable dispersion set, whereas
`RigidCompactCombAttachment.Space` is not locally connected, so no homeomorphism can swap them.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5453

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.Spaces

/-- TBE-OP-5453: `RigidSquare ⊕ RigidCompactCombAttachment.Space` is a rigid, not locally
connected Polish space without a countable dispersion set. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x102NotLocallyConnectedAndNotHasCountableDispersionSetH78D32E :=
  by
  have _ : IsCompletelyMetrizableSpace RigidSquare := RigidSquare.isCompletelyMetrizableSpace
  have _ : IsCompletelyMetrizableSpace RigidCompactCombAttachment.Space :=
    RigidCompactCombAttachment.isCompletelyMetrizableSpace
  have _ : SeparableSpace RigidSquare := RigidSquare.separableSpace
  have _ : SeparableSpace RigidCompactCombAttachment.Space :=
    RigidCompactCombAttachment.separableSpace
  have _ : PreconnectedSpace RigidSquare := RigidSquare.preconnectedSpace
  have _ : ContractibleSpace RigidCompactCombAttachment.Space :=
    RigidCompactCombAttachment.contractibleSpace
  have _ : Nonempty RigidSquare := by
    have _ := RigidSquare.nontrivial; infer_instance
  have _ : RigidSpace RigidSquare := RigidSquare.rigidSpace
  have _ : RigidSpace RigidCompactCombAttachment.Space := RigidCompactCombAttachment.rigidSpace
  have hneq : ¬Nonempty (RigidSquare ≃ₜ RigidCompactCombAttachment.Space) := fun ⟨e⟩ ↦ by
    have _ : LocallyConnectedSpace RigidSquare := RigidSquare.locallyConnectedSpace
    exact RigidCompactCombAttachment.not_locallyConnectedSpace
      e.isQuotientMap.isCoinducing.locallyConnectedSpace
  refine ⟨RigidSquare ⊕ RigidCompactCombAttachment.Space, inferInstance, inferInstance, ?_,
    not_locallyConnected_sum_right RigidCompactCombAttachment.not_locallyConnectedSpace,
    rigid_sum_of_connected_not_homeomorph hneq, inferInstance⟩
  rw [sum_hasCountableDispersionSet_iff]
  exact fun h ↦ RigidSquare.not_hasCountableDispersionSet h.1

end TopologyByExample.OpenProblems.Solutions.TbeOp5453

end
end _Consolidated_025

-- Source: TbeOp5457.lean
section _Consolidated_026

/-!
# TBE-OP-5457: compact, connected, not path-connected, not FPP, not bihomogeneous Polish space

We prove
`FrontierMined.PolishSpacesRowMUA5x106ConnectedAndNotPathConnectedAndNotFixedPointProperHF68965`
using `ClosedPointWedge Circle ClosedTopologistsSineCurve`. Both summands are compact connected
Polish spaces; `Circle` lacks the fixed-point property, `ClosedTopologistsSineCurve` is not
path-connected, and the wedge point is a cut point whereas other circle points are not, breaking
homogeneity (and hence bihomogeneity).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5457

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem circle_not_fixedPointProperty : ¬FixedPointProperty Circle := fun ⟨h⟩ ↦ by
  obtain ⟨z, hz⟩ := h (fun z : Circle ↦ -z) continuous_neg
  have h0 : (z : ℂ) = 0 := by
    have hc : (-z : Circle).val = z.val := congrArg Subtype.val hz
    simp only [Circle.coe_neg] at hc
    linear_combination -hc / 2
  have h1 : ‖(z : ℂ)‖ = 1 := Circle.norm_coe z
  rw [h0, norm_zero] at h1
  norm_num at h1

private theorem circle_isPreconnected_compl (x : Circle) : IsPreconnected ({x}ᶜ : Set Circle) := by
  let f : ℝ → Circle := fun t ↦ x * Circle.exp t
  have hf : Continuous f := continuous_const.mul Circle.exp.continuous
  have hEq : f '' Set.Ioo (0 : ℝ) (2 * Real.pi) = {x}ᶜ := by
    ext z
    simp only [Set.mem_image, Set.mem_Ioo, Set.mem_compl_iff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨t, ⟨ht0, ht2⟩, rfl⟩ heq
      have h1 : Circle.exp t = 1 := by
        simpa [f] using congrArg (x⁻¹ * ·) heq
      have hc : Complex.exp (t * Complex.I) = 1 := congrArg Subtype.val h1
      rw [Complex.exp_eq_one_iff] at hc
      obtain ⟨n, hn⟩ := hc
      have hr : t = n * (2 * Real.pi) := by
        simpa only [Complex.mul_im, Complex.ofReal_re, Complex.I_im, mul_one, Complex.ofReal_im,
            Complex.I_re, mul_zero, add_zero, Complex.intCast_re, Complex.mul_re, Complex.re_ofNat,
            Complex.im_ofNat, sub_zero, zero_mul, Complex.intCast_im,
            sub_self] using congrArg Complex.im hn
      have hn0 : (0 : ℝ) < n := by nlinarith [Real.pi_pos]
      have hn1 : (n : ℝ) < 1 := by nlinarith [Real.pi_pos]
      have hni0 : 0 < n := by exact_mod_cast hn0
      have hni1 : n < 1 := by exact_mod_cast hn1
      omega
    · intro hzx
      let w : Circle := x⁻¹ * z
      have hw1 : w ≠ 1 := fun hw ↦ hzx (by simpa [w] using congrArg (x * ·) hw)
      have harg_ne : Complex.arg (w : ℂ) ≠ 0 := fun ha ↦ by
        apply hw1
        apply Subtype.ext
        have habs := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
        rw [Circle.norm_coe w, ha] at habs
        simpa only [Circle.coe_one, Complex.ofReal_one, Complex.ofReal_zero, zero_mul,
            Complex.exp_zero, mul_one] using habs.symm
      by_cases hpos : 0 < Complex.arg (w : ℂ)
      · refine ⟨Complex.arg (w : ℂ), ⟨hpos, lt_of_le_of_lt (Complex.arg_le_pi _)
          (by linarith [Real.pi_pos])⟩, ?_⟩
        have hexp : Circle.exp (Complex.arg (w : ℂ)) = w := by
          apply Subtype.ext
          have habs := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
          rw [Circle.norm_coe w] at habs
          rw [Circle.coe_exp]
          simpa only [Complex.ofReal_one, one_mul] using habs
        change x * Circle.exp (Complex.arg (w : ℂ)) = z
        rw [hexp]; simp only [mul_inv_cancel_left, w]
      · have hneg : Complex.arg (w : ℂ) < 0 := lt_of_le_of_ne (not_lt.1 hpos) harg_ne
        refine ⟨Complex.arg (w : ℂ) + 2 * Real.pi,
          ⟨by linarith [Complex.neg_pi_lt_arg (w : ℂ)], by linarith⟩, ?_⟩
        have hexp : Circle.exp (Complex.arg (w : ℂ) + 2 * Real.pi) = w := by
          apply Subtype.ext
          have habs := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
          rw [Circle.norm_coe w] at habs
          rw [Circle.coe_exp]
          have hper : ((Complex.arg (w : ℂ) + 2 * Real.pi : ℝ) : ℂ) * Complex.I =
              (Complex.arg (w : ℂ) : ℂ) * Complex.I + 2 * Real.pi * Complex.I := by
            push_cast; ring
          rw [hper, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]
          simpa only [Complex.ofReal_one, one_mul] using habs
        change x * Circle.exp (Complex.arg (w : ℂ) + 2 * Real.pi) = z
        rw [hexp]; simp only [mul_inv_cancel_left, w]
  rw [← hEq]
  exact isPreconnected_Ioo.image f hf.continuousOn

/-- TBE-OP-5457: `ClosedPointWedge Circle ClosedTopologistsSineCurve` is a compact, connected,
non-path-connected, non-bihomogeneous Polish space without the fixed-point property. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA5x106ConnectedAndNotPathConnectedAndNotFixedPointProperHF68965 :=
  by
  have hX : HasClosedPoint Circle := ⟨⟨1, isClosed_singleton⟩⟩
  have hY : HasClosedPoint ClosedTopologistsSineCurve :=
    ⟨⟨ClosedTopologistsSineCurve.origin, isClosed_singleton⟩⟩
  have _ : TopologicalSpace.IsCompletelyMetrizableSpace ClosedTopologistsSineCurve :=
    ClosedTopologistsSineCurve.isCompletelyMetrizableSpace
  have _ : Nontrivial Circle := ⟨⟨1, -1, fun h ↦ by
    have := congrArg Subtype.val h; norm_num at this⟩⟩
  have _ : Nontrivial ClosedTopologistsSineCurve :=
    ⟨⟨ClosedTopologistsSineCurve.origin,
      ⟨(1, Real.sin 1), Or.inl ⟨1, ⟨zero_lt_one, le_rfl⟩, by simp only [inv_one]⟩⟩,
      fun h ↦ by
        have := congrArg (Prod.fst ∘ Subtype.val) h
        norm_num [ClosedTopologistsSineCurve.origin] at this⟩⟩
  obtain ⟨x, hx⟩ := exists_ne (ClosedPointWedge.canonicalBasepoint hX)
  have hnb : ¬BihomogeneousSpace (ClosedPointWedge Circle ClosedTopologistsSineCurve) := fun hb ↦
    wedge_not_homogeneous_of_nonCutPoint_left ⟨x, hx, circle_isPreconnected_compl x⟩
      ⟨fun a b ↦ let ⟨e, he, _⟩ := hb.out a b; ⟨e, he⟩⟩
  exact ⟨ClosedPointWedge Circle ClosedTopologistsSineCurve, inferInstance, hnb,
    wedge_compactSpace,
    ClosedPointWedge.isCompletelyMetrizableSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ circle_not_fixedPointProperty (wedge_fixedPointProperty_iff.1 h).1,
    fun h ↦ ClosedTopologistsSineCurve.not_pathPreconnectedSpace
      (ClosedPointWedge.pathPreconnectedSpace_iff.1 h).2,
    wedge_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5457

end
end _Consolidated_026

-- Source: TbeOp5458.lean
section _Consolidated_027

/-!
# TBE-OP-5458: nowhere locally compact, not punctiform, totally path-disconnected Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x107TotallyPathDisconnectedAndNotPunctiformAndNowhereLH466978`
using `(ℕ → ℕ) × PseudoArcConstruction.Space`. Baire space `ℕ → ℕ` is nowhere locally compact and
totally path-disconnected, while the pseudo-arc is a nontrivial compact connected totally
path-disconnected Polish space (hence not punctiform).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5458

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem pseudoArc_not_punctiform : ¬PunctiformSpace PseudoArcConstruction.Space := by
  intro ⟨h⟩
  have hsub : (Set.univ : Set PseudoArcConstruction.Space).Subsingleton :=
    h Set.univ isCompact_univ isPreconnected_univ
  obtain ⟨x, y, hxy⟩ := (inferInstance : Nontrivial PseudoArcConstruction.Space)
  exact hxy (hsub (Set.mem_univ x) (Set.mem_univ y))

private theorem not_compact_nat : ¬CompactSpace ℕ := fun _ ↦ by
  obtain ⟨t, ht⟩ := (isCompact_univ (X := ℕ)).elim_finite_subcover (fun n : ℕ ↦ {n})
    (fun n ↦ isOpen_discrete {n}) (fun n _ ↦ Set.mem_iUnion.2 ⟨n, rfl⟩)
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
  have hmem := ht (Set.mem_univ m)
  simp only [Set.mem_iUnion, Set.mem_singleton_iff, exists_prop, exists_eq_right'] at hmem
  exact hm hmem

/-- TBE-OP-5458: `(ℕ → ℕ) × PseudoArcConstruction.Space` is a nowhere locally compact, totally
path-disconnected, non-punctiform Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x107TotallyPathDisconnectedAndNotPunctiformAndNowhereLH466978 :=
  by
  have _ : TotallyPathDisconnectedSpace PseudoArcConstruction.Space :=
    PseudoArcConstruction.totallyPathDisconnectedSpace
  have _ : NowhereLocallyCompactSpace (ℕ → ℕ) := piNat_nowhereLocallyCompact not_compact_nat
  exact ⟨(ℕ → ℕ) × PseudoArcConstruction.Space, inferInstance, inferInstance,
    prod_nowhereLocallyCompact_of_left, prod_not_punctiform_of_right pseudoArc_not_punctiform,
    inferInstance, totallyPathDisconnected_prod⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5458

end
end _Consolidated_027

-- Source: TbeOp5460.lean
section _Consolidated_028

/-!
# TBE-OP-5460: disconnected, `σ`-compact, totally path-disconnected, not dim ≤ 1 Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x109NotConnectedAndTotallyPathDisconnectedAndSigmaCompH8DB798`
using `(ℕ → PseudoArcConstruction.Space) ⊕ PUnit`. It is compact (hence `σ`-compact), disconnected,
totally path-disconnected, Polish, and not weakly infinite-dimensional (hence not of dimension ≤ 1).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5460

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem piNat_pseudoArc_totallyPathDisconnected :
    TotallyPathDisconnectedSpace (ℕ → PseudoArcConstruction.Space) := by
  refine ⟨fun x y h ↦ funext fun n ↦ ?_⟩
  have _ := PseudoArcConstruction.totallyPathDisconnectedSpace
  exact TotallyPathDisconnectedSpace.eq_of_joined (x n) (y n) (h.map (continuous_apply n))

private theorem not_preconnected_sum {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [Nonempty Y] : ¬PreconnectedSpace (X ⊕ Y) := fun h ↦ by
  obtain ⟨y⟩ := ‹Nonempty Y›
  have hcl : IsClopen (Set.range (Sum.inl : X → X ⊕ Y)) :=
    ⟨isClosed_range_inl, isOpen_range_inl⟩
  rcases isClopen_iff.1 hcl with hemp | huniv
  · exact (Set.range_nonempty Sum.inl).ne_empty hemp
  · have hy : Sum.inr y ∈ Set.range (Sum.inl : X → X ⊕ Y) := by
      rw [huniv]; exact Set.mem_univ _
    rcases hy with ⟨z, hz⟩
    exact Sum.inl_ne_inr hz

/-- TBE-OP-5460: `(ℕ → PseudoArcConstruction.Space) ⊕ PUnit` is a disconnected, `σ`-compact,
totally path-disconnected Polish space not of dimension ≤ 1. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x109NotConnectedAndTotallyPathDisconnectedAndSigmaCompH8DB798 :=
  by
  have _ : TotallyPathDisconnectedSpace (ℕ → PseudoArcConstruction.Space) :=
    piNat_pseudoArc_totallyPathDisconnected
  refine ⟨(ℕ → PseudoArcConstruction.Space) ⊕ PUnit, inferInstance, inferInstance,
    not_preconnected_sum, ?_, inferInstance, inferInstance, totallyPathDisconnected_sum⟩
  rw [sum_dimAtMostOne_iff]
  intro h
  have _ : DimAtMostOneSpace (ℕ → PseudoArcConstruction.Space) := h.1
  have _ : FiniteDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
    dimAtMostOne_finiteDimensional
  have _ : CountableDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
    finiteDimensional_secondCountable_regular_countableDimensional
  have _ : WeaklyInfiniteDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
  exact OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
    inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5460

end
end _Consolidated_028

-- Source: TbeOp5471.lean
section _Consolidated_029

/-!
# TBE-OP-5471: Polish space with a dispersion point and not finite-dimensional

We prove
`FrontierMined.PolishSpacesRowMUA2x120HasDispersionPointAndNotFiniteDimensional`
following `TopologyByExample.Spaces.HighDimDispersionPolishSpace`: collapsing `T × RSWSpace` to a
point inside `ClopenTransversalSeed.Space × RSWSpace` (where `T` is a compact clopen transversal)
yields a Polish space with a dispersion point containing a closed copy of `RSWSpace`, hence not
finite-dimensional.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5471

open Set Metric Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.RSWPol
open ClosedSetMetricCollapse

private theorem closed_slice {Y Z : Type} [MetricSpace Y] [MetricSpace Z] [CompleteSpace Z]
    {T : Set Y} (hT : IsClosed T) (ht : T.Nonempty) {b : Y} (hb : b ∉ T)
    (hS : (Prod.fst ⁻¹' T : Set (Y × Z)).Nonempty) :
    IsClosedEmbedding (fun z : Z ↦ mk (Prod.fst ⁻¹' T) (b, z)) := by
  let S : Set (Y × Z) := Prod.fst ⁻¹' T
  have hr := (hT.notMem_iff_infDist_pos ht).mp hb
  have hl (z : Z) : infDist b T ≤ infDist (b, z) S := by
    apply (le_infDist hS).mpr
    intro y hy
    exact (infDist_le_dist_of_mem (show y.1 ∈ T from hy)).trans (le_max_left _ _)
  apply IsUniformEmbedding.isClosedEmbedding
  apply Metric.isUniformEmbedding_iff'.mpr
  constructor
  · intro ε hε
    refine ⟨ε, hε, fun {z w} h ↦ ?_⟩
    rw [dist_mk]
    apply min_lt_of_left_lt
    simpa only [Prod.dist_eq, dist_self, dist_nonneg, sup_of_le_right] using h
  · intro ε hε
    refine ⟨min ε (infDist b T), lt_min hε hr, fun {z w} h ↦ ?_⟩
    have hd := dist_lt_of_mk_dist_lt S (x := (b, z)) (y := (b, w))
      (h.trans_le (min_le_min_left ε (hl z)))
    simpa only [gt_iff_lt, Prod.dist_eq, dist_self, dist_nonneg, sup_of_le_right] using hd

private theorem exists_collapsed {Y Z : Type} [TopologicalSpace Y] [PolishSpace Y]
    [TotallyDisconnectedSpace Y] [TopologicalSpace Z] [PolishSpace Z]
    [TotallyDisconnectedSpace Z] (z : Z) (hz : ¬FiniteDimensionalSpace Z)
    {T : Set Y} (hT : IsClosed T) {b : Y} (hb : b ∉ T)
    (hit : ∀ U : Set Y, IsClopen U → U.Nonempty → (U ∩ T).Nonempty) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsCompletelyMetrizableSpace X ∧ ¬FiniteDimensionalSpace X ∧
        HasDispersionPoint X ∧ SeparableSpace X := by
  let _ : MetricSpace Y := completelyMetrizableMetric Y
  let _ : CompleteSpace Y := complete_completelyMetrizableMetric Y
  let _ : MetricSpace Z := completelyMetrizableMetric Z
  let _ : CompleteSpace Z := complete_completelyMetrizableMetric Z
  let S : Set (Y × Z) := Prod.fst ⁻¹' T
  obtain ⟨t, -, ht⟩ := hit univ isClopen_univ ⟨b, trivial⟩
  have hS : S.Nonempty := ⟨(t, z), ht⟩
  have hdisp : HasDispersionPoint (ClosedSetMetricCollapse.Space S) := by
    apply hasDispersionPoint_of_transversal S (hT.preimage continuous_fst) hS
    rintro U hU ⟨⟨y, w⟩, hy⟩
    have hslice : Continuous (fun x : Y ↦ (x, w)) := continuous_id.prodMk continuous_const
    obtain ⟨a, haU, haT⟩ := hit _ (hU.preimage hslice) ⟨y, hy⟩
    exact ⟨(a, w), haU, haT⟩
  have _ : PolishSpace (ClosedSetMetricCollapse.Space S) := polishSpace S hS
  refine ⟨ClosedSetMetricCollapse.Space S, inferInstance, inferInstance, fun _ ↦ ?_,
    hdisp, inferInstance⟩
  exact hz (finiteDimensional_of_isClosedEmbedding (closed_slice hT ⟨t, ht⟩ hb hS))

/-- TBE-OP-5471: collapsing `T × RSWSpace` in `ClopenTransversalSeed.Space × RSWSpace` gives an
infinite-dimensional Polish space with a dispersion point. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA2x120HasDispersionPointAndNotFiniteDimensional := by
  have _ := rswSpace_completelyMetrizable
  have _ := rswSpace_totallyDisconnected
  obtain ⟨z, _⟩ := rswSpace_hasIsolatedPoint.exists_isOpen_singleton
  exact exists_collapsed z rswSpace_not_finiteDimensional
    ClopenTransversalSeed.isCompact_transversal.isClosed
    ClopenTransversalSeed.boundary_notMem_transversal fun _ ↦
      ClopenTransversalSeed.clopen_meets_transversal

end TopologyByExample.OpenProblems.Solutions.TbeOp5471

end
end _Consolidated_029

-- Source: TbeOp5472.lean
section _Consolidated_030

/-!
# TBE-OP-5472: `σ`-compact, totally path-disconnected, not FPP, not finite-dim Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x121TotallyPathDisconnectedAndNotFixedPointPropertyAndH2CDB16`
using `(ℕ → PseudoArcConstruction.Space) ⊕ PUnit`. It is compact (hence `σ`-compact), totally
path-disconnected, Polish, lacks the fixed-point property, and is not finite-dimensional.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5472

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem piNat_pseudoArc_totallyPathDisconnected :
    TotallyPathDisconnectedSpace (ℕ → PseudoArcConstruction.Space) := by
  refine ⟨fun x y h ↦ funext fun n ↦ ?_⟩
  have _ := PseudoArcConstruction.totallyPathDisconnectedSpace
  exact TotallyPathDisconnectedSpace.eq_of_joined (x n) (y n) (h.map (continuous_apply n))

/-- TBE-OP-5472: `(ℕ → PseudoArcConstruction.Space) ⊕ PUnit` is a `σ`-compact, totally
path-disconnected, infinite-dimensional Polish space without the fixed-point property. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x121TotallyPathDisconnectedAndNotFixedPointPropertyAndH2CDB16 :=
  by
  have _ : TotallyPathDisconnectedSpace (ℕ → PseudoArcConstruction.Space) :=
    piNat_pseudoArc_totallyPathDisconnected
  refine ⟨(ℕ → PseudoArcConstruction.Space) ⊕ PUnit, inferInstance, inferInstance, ?_,
    not_fixedPointProperty_sum, inferInstance, inferInstance, totallyPathDisconnected_sum⟩
  rw [sum_finiteDimensional_iff]
  intro h
  have _ : FiniteDimensionalSpace (ℕ → PseudoArcConstruction.Space) := h.1
  have _ : CountableDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
    finiteDimensional_secondCountable_regular_countableDimensional
  have _ : WeaklyInfiniteDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
  exact OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
    inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5472

end
end _Consolidated_030

-- Source: TbeOp5479.lean
section _Consolidated_031

/-!
# TBE-OP-5479: disconnected, locally connected, nowhere locally compact Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x128NotConnectedAndLocallyConnectedAndNowhereLocallyCompact`
using `Bool × (ℕ → ℝ)`. `Bool` is discrete (hence locally connected and disconnected), and `ℕ → ℝ`
is nowhere locally compact and locally connected (open cylinder boxes of open intervals form a
basis of convex, hence connected, neighborhoods).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5479

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem not_compact_real : ¬CompactSpace ℝ := fun _ ↦ by
  have hb : Bornology.IsBounded (Set.univ : Set ℝ) := isCompact_univ.isBounded
  obtain ⟨C, hC⟩ := hb.subset_closedBall (0 : ℝ)
  have hmem : |C| + 1 ∈ Metric.closedBall (0 : ℝ) C := hC (Set.mem_univ _)
  rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_pos (by positivity)] at hmem
  linarith [le_abs_self C]

private theorem piNat_real_locallyConnected : LocallyConnectedSpace (ℕ → ℝ) := by
  refine ⟨fun x ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨U, ⟨hUo, hxU, _⟩, hUs⟩ ↦
    Filter.mem_of_superset (hUo.mem_nhds hxU) hUs⟩⟩⟩
  rw [nhds_pi, Filter.mem_pi'] at hs
  obtain ⟨I, t, ht, hsub⟩ := hs
  choose r hr_pos hr_sub using fun i : ℕ ↦ Metric.mem_nhds_iff.1 (ht i)
  let U : Set (ℕ → ℝ) := Set.pi (I : Set ℕ) fun i ↦ Metric.ball (x i) (r i)
  refine ⟨U, ⟨?_, ?_, ?_⟩, ?_⟩
  · exact isOpen_set_pi I.finite_toSet fun i _ ↦ Metric.isOpen_ball
  · intro i _; exact Metric.mem_ball_self (hr_pos i)
  · refine ⟨⟨x, fun i _ ↦ Metric.mem_ball_self (hr_pos i)⟩, ?_⟩
    exact (convex_pi fun i _ ↦ convex_ball (x i) (r i)).isPreconnected
  · intro y hy; exact hsub (fun i hi ↦ hr_sub i (hy i hi))

/-- TBE-OP-5479: `Bool × (ℕ → ℝ)` is a disconnected, locally connected, nowhere locally compact
Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x128NotConnectedAndLocallyConnectedAndNowhereLocallyCompact := by
  have _ : NowhereLocallyCompactSpace (ℕ → ℝ) := piNat_nowhereLocallyCompact not_compact_real
  have _ : LocallyConnectedSpace (ℕ → ℝ) := piNat_real_locallyConnected
  exact ⟨Bool × (ℕ → ℝ), inferInstance, inferInstance,
    not_preconnected_prod_left (not_preconnected_of_discrete (a := false) (b := true) (by decide)),
    inferInstance, prod_nowhereLocallyCompact_of_right, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5479

end
end _Consolidated_031

-- Source: TbeOp5482.lean
section _Consolidated_032

/-!
# TBE-OP-5482: path-connected, not locally connected, nowhere locally compact Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x131PathConnectedAndNotLocallyConnectedAndNowhereLocalH6E32C1`
using `(ℕ → ℝ) × CombSpace`. Both factors are path-connected Polish spaces; `ℕ → ℝ` is nowhere
locally compact, while `CombSpace` is not locally connected.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5482

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem not_compact_real : ¬CompactSpace ℝ := fun _ ↦ by
  have hb : Bornology.IsBounded (Set.univ : Set ℝ) := isCompact_univ.isBounded
  obtain ⟨C, hC⟩ := hb.subset_closedBall (0 : ℝ)
  have hmem : |C| + 1 ∈ Metric.closedBall (0 : ℝ) C := hC (Set.mem_univ _)
  rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_pos (by positivity)] at hmem
  linarith [le_abs_self C]

/-- TBE-OP-5482: `(ℕ → ℝ) × CombSpace` is a path-connected, nowhere locally compact, not locally
connected Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x131PathConnectedAndNotLocallyConnectedAndNowhereLocalH6E32C1 :=
  by
  have _ : NowhereLocallyCompactSpace (ℕ → ℝ) := piNat_nowhereLocallyCompact not_compact_real
  have hpath : PathPreconnectedSpace ((ℕ → ℝ) × CombSpace) :=
    ⟨fun x y ↦ PathConnectedSpace.joined x y⟩
  exact ⟨(ℕ → ℝ) × CombSpace, inferInstance, inferInstance,
    not_locallyConnected_prod_right CombSpace.not_locallyConnectedSpace,
    prod_nowhereLocallyCompact_of_left, hpath, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5482

end
end _Consolidated_032

-- Source: TbeOp5483.lean
section _Consolidated_033

/-!
# TBE-OP-5483: contractible, dim ≤ 1, not countable-dispersion-set Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x132NotHasCountableDispersionSetAndContractibleAndDimAH5DC970`
using the geometric Cantor fan `{(t * f c, t) | c : ℕ → Bool, t ∈ [0, 1]} ⊆ ℝ × ℝ`, where
`f : (ℕ → Bool) → ℝ` is an embedding of the Cantor set into `ℝ`. The fan is compact Polish,
straight-line contractible to `(0, 0)`, has uncountably many pairwise disjoint open rays (so no
countable dispersion set), and splits into rational-height and irrational-height zero-dimensional
subspaces (giving covering dimension ≤ 1).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5483

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open Set Topology TopologicalSpace

/-- A chosen topological embedding of the Cantor set `ℕ → Bool` into `ℝ`. -/
noncomputable def cantorEmb : (ℕ → Bool) → ℝ :=
  cantorSet_embeddableInRealLine.out.choose

private theorem isEmbedding_cantorEmb : IsEmbedding cantorEmb :=
  cantorSet_embeddableInRealLine.out.choose_spec

/-- The geometric Cantor fan map `(c, t) ↦ (t * cantorEmb c, t)`. -/
noncomputable def fanMap (p : (ℕ → Bool) × unitInterval) : ℝ × ℝ :=
  ((p.2 : ℝ) * cantorEmb p.1, (p.2 : ℝ))

private theorem continuous_fanMap : Continuous fanMap :=
  ((continuous_subtypeVal.comp continuous_snd).mul
    (isEmbedding_cantorEmb.continuous.comp continuous_fst)).prodMk
    (continuous_subtypeVal.comp continuous_snd)

/-- The geometric Cantor fan subset of `ℝ × ℝ`. -/
noncomputable def cantorFanSet : Set (ℝ × ℝ) := range fanMap

/-- The geometric Cantor fan subspace of `ℝ × ℝ`. -/
abbrev CantorFan : Type := cantorFanSet

private theorem isCompact_cantorFanSet : IsCompact cantorFanSet :=
  isCompact_range continuous_fanMap

private theorem isClosed_cantorFanSet : IsClosed cantorFanSet :=
  isCompact_cantorFanSet.isClosed

private theorem cantorFan_contractible : ContractibleSpace CantorFan := by
  let apex : CantorFan := ⟨(0, 0), ⟨(fun _ ↦ false, 0), by simp [fanMap]⟩⟩
  refine (contractible_iff_id_nullhomotopic CantorFan).2 ⟨apex, ⟨{
    toFun := fun p ↦ ⟨((1 - (p.1 : ℝ)) * p.2.val.1, (1 - (p.1 : ℝ)) * p.2.val.2), by
      rcases p.2.property with ⟨⟨c, t⟩, hct⟩
      have h1s : 0 ≤ 1 - (p.1 : ℝ) := by linarith [p.1.property.2]
      have h1s' : 1 - (p.1 : ℝ) ≤ 1 := by linarith [p.1.property.1]
      refine ⟨(c, ⟨(1 - (p.1 : ℝ)) * (t : ℝ), mul_nonneg h1s t.property.1,
        by nlinarith [t.property.1, t.property.2]⟩), ?_⟩
      change (((1 - (p.1 : ℝ)) * (t : ℝ)) * cantorEmb c, (1 - (p.1 : ℝ)) * (t : ℝ)) = _
      have h1 : p.2.val.1 = (t : ℝ) * cantorEmb c := congrArg Prod.fst hct.symm
      have h2 : p.2.val.2 = (t : ℝ) := congrArg Prod.snd hct.symm
      rw [h1, h2]
      ext <;> simp [mul_assoc]⟩
    continuous_toFun := by
      refine Continuous.subtype_mk ?_ _
      have h1 : Continuous fun p : unitInterval × CantorFan ↦ 1 - (p.1 : ℝ) :=
        continuous_const.sub (continuous_subtypeVal.comp continuous_fst)
      have h2 : Continuous fun p : unitInterval × CantorFan ↦ p.2.val :=
        continuous_subtypeVal.comp continuous_snd
      exact (h1.mul (continuous_fst.comp h2)).prodMk (h1.mul (continuous_snd.comp h2))
    map_zero_left := fun x ↦ by ext <;> simp
    map_one_left := fun x ↦ by ext <;> simp [apex]
  }⟩⟩

private theorem not_countable_cantor : ¬Countable (ℕ → Bool) := fun _ ↦ by
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ → Bool)
  let bad : ℕ → Bool := fun n ↦ !e n n
  obtain ⟨k, hk⟩ := he bad
  have hkk : e k k = !e k k := congrFun hk k
  cases h : e k k <;> simp [h] at hkk

private theorem cantorFan_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet CantorFan := by
  rintro ⟨D, hDc, hDtd⟩
  have hray_mem : ∀ (c : ℕ → Bool) (t : unitInterval),
      fanMap (c, t) ∈ cantorFanSet := fun c t ↦ ⟨(c, t), rfl⟩
  let ray (c : ℕ → Bool) : Set CantorFan :=
    {x : CantorFan | ∃ t : unitInterval, 0 < (t : ℝ) ∧ x.val = fanMap (c, t)}
  have hdisj : Pairwise fun c₁ c₂ ↦ Disjoint (ray c₁) (ray c₂) := by
    intro c₁ c₂ hne
    rw [disjoint_left]
    rintro x ⟨t₁, ht₁, h1⟩ ⟨t₂, ht₂, h2⟩
    have heq := h1.symm.trans h2
    have ht : (t₁ : ℝ) = (t₂ : ℝ) := congrArg Prod.snd heq
    have hf : (t₁ : ℝ) * cantorEmb c₁ = (t₂ : ℝ) * cantorEmb c₂ := congrArg Prod.fst heq
    rw [ht] at hf
    have hc : cantorEmb c₁ = cantorEmb c₂ := mul_left_cancel₀ (ne_of_gt (ht ▸ ht₁)) hf
    exact hne (isEmbedding_cantorEmb.injective hc)
  have hex : ∃ c : ℕ → Bool, Disjoint (ray c) D := by
    by_contra hall
    push Not at hall
    have hpick : ∀ c : ℕ → Bool, ∃ x : CantorFan, x ∈ ray c ∧ x ∈ D := fun c ↦
      not_disjoint_iff.1 (hall c)
    choose g hg_ray hg_D using hpick
    have hginj : Function.Injective g := fun c₁ c₂ heq ↦ by
      by_contra hne
      exact disjoint_left.1 (hdisj hne) (hg_ray c₁) (heq ▸ hg_ray c₂)
    have hsub : Countable (ℕ → Bool) := by
      have _ : Countable D := hDc.to_subtype
      exact Function.Injective.countable (f := fun c ↦ (⟨g c, hg_D c⟩ : D))
        (fun _ _ h ↦ hginj (congrArg Subtype.val h))
    exact not_countable_cantor hsub
  obtain ⟨c, hcd⟩ := hex
  have hsubD : ray c ⊆ Dᶜ := fun x hx ↦ disjoint_left.1 hcd hx
  have hconn : IsPreconnected (ray c) := by
    let φ : Ioc (0 : ℝ) 1 → CantorFan := fun t ↦
      ⟨fanMap (c, ⟨t.val, le_of_lt t.property.1, t.property.2⟩), hray_mem c _⟩
    have hφc : Continuous φ :=
      (continuous_fanMap.comp
        (continuous_const.prodMk (continuous_subtypeVal.subtype_mk _))).subtype_mk _
    have hEq : range φ = ray c := by
      ext x
      constructor
      · rintro ⟨t, rfl⟩
        exact ⟨⟨t.val, le_of_lt t.property.1, t.property.2⟩, t.property.1, rfl⟩
      · rintro ⟨t, ht, hx⟩
        exact ⟨⟨t.val, ht, t.property.2⟩, Subtype.ext hx.symm⟩
    have _ : PreconnectedSpace (Ioc (0 : ℝ) 1) :=
      isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioc
    rw [← hEq]
    exact isPreconnected_range hφc
  have hsub : (ray c).Subsingleton := hDtd (ray c) hsubD hconn
  let p1 : CantorFan := ⟨fanMap (c, ⟨1 / 2, by norm_num, by norm_num⟩), hray_mem c _⟩
  let p2 : CantorFan := ⟨fanMap (c, 1), hray_mem c 1⟩
  have hp1 : p1 ∈ ray c := ⟨⟨1 / 2, by norm_num, by norm_num⟩, by norm_num, rfl⟩
  have hp2 : p2 ∈ ray c := ⟨1, zero_lt_one, rfl⟩
  have heq := congrArg (Prod.snd ∘ Subtype.val) (hsub hp1 hp2)
  norm_num [p1, p2, fanMap] at heq

private theorem irrat_zeroDimensional :
    ZeroDimensionalSpace {t : ℝ // ¬∃ q : ℚ, t = (q : ℝ)} := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) (fun x U hxU hUo ↦ ?_)
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hUo x hxU
  obtain ⟨q₁, hq₁1, hq₁2⟩ := exists_rat_btwn (sub_lt_self x.val hr)
  obtain ⟨q₂, hq₂1, hq₂2⟩ := exists_rat_btwn (lt_add_of_pos_right x.val hr)
  let C : Set {t : ℝ // ¬∃ q : ℚ, t = (q : ℝ)} :=
    {y | (q₁ : ℝ) < y.val ∧ y.val < (q₂ : ℝ)}
  have hCo : IsOpen C :=
    (isOpen_Ioo (a := (q₁ : ℝ)) (b := (q₂ : ℝ))).preimage continuous_subtypeVal
  have hCc : IsClosed C := by
    have hEq : C = Subtype.val ⁻¹' Icc (q₁ : ℝ) (q₂ : ℝ) := by
      ext y
      simp only [C, mem_ofPred_eq, mem_preimage, mem_Icc]
      refine ⟨fun ⟨h1, h2⟩ ↦ ⟨h1.le, h2.le⟩, fun ⟨h1, h2⟩ ↦ ⟨?_, ?_⟩⟩
      · exact lt_of_le_of_ne h1 (fun he ↦ y.property ⟨q₁, he.symm⟩)
      · exact lt_of_le_of_ne h2 (fun he ↦ y.property ⟨q₂, he⟩)
    rw [hEq]
    exact isClosed_Icc.preimage continuous_subtypeVal
  refine ⟨C, ⟨hCc, hCo⟩, ⟨hq₁2, hq₂1⟩, fun y ⟨hy1, hy2⟩ ↦ hball ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
  constructor <;> linarith

private theorem prod_zeroDimensional {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [ZeroDimensionalSpace A] [ZeroDimensionalSpace B] : ZeroDimensionalSpace (A × B) := by
  have hA := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := A)).1 inferInstance
  have hB := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := B)).1 inferInstance
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) (fun p U hpU hUo ↦ ?_)
  obtain ⟨V, W, hVo, hWo, hpV, hpW, hsub⟩ := isOpen_prod_iff.1 hUo p.1 p.2 hpU
  obtain ⟨C, hCcl, hpC, hCV⟩ := hA.exists_subset_of_mem_open hpV hVo
  obtain ⟨D, hDcl, hpD, hDW⟩ := hB.exists_subset_of_mem_open hpW hWo
  exact ⟨C ×ˢ D, hCcl.prod hDcl, ⟨hpC, hpD⟩, (Set.prod_mono hCV hDW).trans hsub⟩

private theorem isInducing_of_left_inv {A B C : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace C] {i : A → C} (hi : IsInducing i) {g : A → B} (hg : Continuous g)
    {h : B → C} (hh : Continuous h) (hinv : ∀ a, h (g a) = i a) : IsInducing g := by
  rw [isInducing_iff]
  refine le_antisymm hg.le_induced ?_
  intro U hUo
  rw [hi.isOpen_iff] at hUo
  obtain ⟨V, hVo, rfl⟩ := hUo
  refine ⟨h ⁻¹' V, hVo.preimage hh, ?_⟩
  ext a
  simp only [mem_preimage, hinv a]

private theorem cantorFan_dimAtMostOne : DimAtMostOneSpace CantorFan := by
  let S₁ : Set CantorFan := {p | ∃ q : ℚ, p.val.2 = (q : ℝ)}
  let S₂ : Set CantorFan := {p | ¬∃ q : ℚ, p.val.2 = (q : ℝ)}
  have hcov : S₁ ∪ S₂ = univ := by
    ext p; exact ⟨fun _ ↦ trivial, fun _ ↦ em _⟩
  have hRangeZD : ZeroDimensionalSpace (range cantorEmb) :=
    (Homeomorph.zeroDimensionalSpace_iff isEmbedding_cantorEmb.toHomeomorph.symm).2 inferInstance
  have hS₁ : ZeroDimensionalSpace S₁ := by
    let e : ℕ ≃ ℚ := (Denumerable.eqv ℚ).symm
    let D : ℕ → Set S₁ := fun n ↦ {p : S₁ | p.val.val.2 = ((e n : ℚ) : ℝ)}
    have hDc : ∀ n, IsClosed (D n) := fun n ↦
      isClosed_eq (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))
        continuous_const
    have hDcov : (⋃ n, D n) = univ := by
      ext p
      simp only [mem_iUnion, D, mem_ofPred_eq, mem_univ, iff_true]
      obtain ⟨q, hq⟩ := p.property
      exact ⟨e.symm q, by simpa only [Equiv.apply_symm_apply] using hq⟩
    have hDzd : ∀ n, ZeroDimensionalSpace (D n) := fun n ↦ by
      by_cases h0 : (e n : ℝ) = 0
      · have _ : Subsingleton (D n) := ⟨fun a b ↦ by
          apply Subtype.ext; apply Subtype.ext; apply Subtype.ext
          rcases a.val.val.property with ⟨⟨ca, ta⟩, ha⟩
          rcases b.val.val.property with ⟨⟨cb, tb⟩, hb⟩
          have hta : (ta : ℝ) = 0 := by
            have := congrArg Prod.snd ha
            rw [a.property, h0] at this; exact this
          have htb : (tb : ℝ) = 0 := by
            have := congrArg Prod.snd hb
            rw [b.property, h0] at this; exact this
          rw [← ha, ← hb]
          simp only [fanMap, hta, zero_mul, htb]⟩
        rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
        refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) ?_
        exact fun x U hxU _ ↦ ⟨univ, isClopen_univ, trivial,
          fun y _ ↦ Subsingleton.elim y x ▸ hxU⟩
      · let g : D n → range cantorEmb := fun p ↦ ⟨p.val.val.val.1 / (e n : ℝ), by
          rcases p.val.val.property with ⟨⟨c, t⟩, hct⟩
          have ht : (t : ℝ) = (e n : ℝ) := (congrArg Prod.snd hct).trans p.property
          have h1 : p.val.val.val.1 = (e n : ℝ) * cantorEmb c := by
            rw [← hct]; simp only [fanMap, ht]
          exact ⟨c, by rw [h1, mul_div_cancel_left₀ _ h0]⟩⟩
        have hg : Continuous g :=
          (((continuous_fst.comp (continuous_subtypeVal.comp
            (continuous_subtypeVal.comp continuous_subtypeVal))).div_const _)).subtype_mk _
        let h : range cantorEmb → ℝ × ℝ := fun y ↦ ((e n : ℝ) * y.val, (e n : ℝ))
        have hh : Continuous h :=
          (continuous_const.mul continuous_subtypeVal).prodMk continuous_const
        have hi : IsInducing (fun p : D n ↦ p.val.val.val) :=
          IsInducing.subtypeVal.comp (IsInducing.subtypeVal.comp IsInducing.subtypeVal)
        have hind : IsInducing g := isInducing_of_left_inv hi hg hh fun p ↦ by
          ext
          · simp only [mul_div_cancel₀ _ h0, h, g]
          · exact p.property.symm
        exact zeroDimensionalSpace_of_isInducing hind
    exact zeroDimensionalSpace_of_countable_isClosed_union D hDc hDcov hDzd
  have hS₂ : ZeroDimensionalSpace S₂ := by
    let Irr := {t : ℝ // ¬∃ q : ℚ, t = (q : ℝ)}
    have _ : ZeroDimensionalSpace Irr := irrat_zeroDimensional
    have _ : ZeroDimensionalSpace (range cantorEmb × Irr) := prod_zeroDimensional
    let g : S₂ → range cantorEmb × Irr := fun p ↦
      (⟨p.val.val.1 / p.val.val.2, by
        rcases p.val.property with ⟨⟨c, t⟩, hct⟩
        have h2 : p.val.val.2 = (t : ℝ) := (congrArg Prod.snd hct).symm
        have ht0 : (t : ℝ) ≠ 0 := fun h ↦ p.property ⟨0, by rw [h2, h]; simp only [Rat.cast_zero]⟩
        have h1 : p.val.val.1 = (t : ℝ) * cantorEmb c := (congrArg Prod.fst hct).symm
        exact ⟨c, by rw [h1, h2, mul_div_cancel_left₀ _ ht0]⟩⟩,
       ⟨p.val.val.2, p.property⟩)
    have hg : Continuous g := by
      have hp : Continuous fun p : S₂ ↦ p.val.val :=
        continuous_subtypeVal.comp continuous_subtypeVal
      have hne : ∀ p : S₂, p.val.val.2 ≠ 0 := fun p h ↦ p.property ⟨0, by simpa using h⟩
      refine Continuous.prodMk ?_ ((continuous_snd.comp hp).subtype_mk _)
      exact ((continuous_fst.comp hp).div (continuous_snd.comp hp) hne).subtype_mk _
    let h : range cantorEmb × Irr → ℝ × ℝ := fun z ↦ (z.2.val * z.1.val, z.2.val)
    have hh : Continuous h :=
      ((continuous_subtypeVal.comp continuous_snd).mul
        (continuous_subtypeVal.comp continuous_fst)).prodMk
        (continuous_subtypeVal.comp continuous_snd)
    have hi : IsInducing (fun p : S₂ ↦ p.val.val) :=
      IsInducing.subtypeVal.comp IsInducing.subtypeVal
    have hind : IsInducing g := isInducing_of_left_inv hi hg hh fun p ↦ by
      have hne : p.val.val.2 ≠ 0 := fun h0 ↦ p.property ⟨0, by simpa only [Rat.cast_zero] using h0⟩
      ext
      · simp only [mul_div_cancel₀ _ hne, g, h]
      · simp only [g, h]
    exact zeroDimensionalSpace_of_isInducing hind
  exact dimAtMostOne_of_union_two_zeroDimensional S₁ S₂ hcov

/-- TBE-OP-5483: the geometric Cantor fan is a contractible Polish space of dimension ≤ 1 without a
countable dispersion set. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x132NotHasCountableDispersionSetAndContractibleAndDimAH5DC970 :=
  by
  have _ : IsCompletelyMetrizableSpace CantorFan :=
    isClosed_cantorFanSet.isCompletelyMetrizableSpace
  exact ⟨CantorFan, inferInstance, inferInstance, cantorFan_contractible, cantorFan_dimAtMostOne,
    cantorFan_not_hasCountableDispersionSet, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5483

end
end _Consolidated_033

-- Source: TbeOp5488.lean
section _Consolidated_034

/-!
# TBE-OP-5488: totally path-disconnected, not TD, not finite-dim, countable dispersion set Polish

We prove
`FrontierMined.PolishSpacesRowMUA4x137TotallyPathDisconnectedAndNotTotallyDisconnectedAnHCD7A06`
using `CompleteErdosInfinity ⊕ RSWSpace`. Both summands are totally path-disconnected Polish spaces
with countable dispersion sets; `CompleteErdosInfinity` is nontrivial connected (not totally
disconnected), while `RSWSpace` is strongly infinite-dimensional (not finite-dimensional).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5488

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.RSWPol

private theorem erdosInf_totallyPathDisconnected :
    TotallyPathDisconnectedSpace CompleteErdosInfinity := by
  have hp : PunctiformSpace CompleteErdosInfinity := biconnected_t2_punctiform
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  have hsub := hp.out (Set.range γ) (isCompact_range γ.continuous)
    (isPreconnected_range γ.continuous)
  exact hsub ⟨0, γ.source⟩ ⟨1, γ.target⟩

private theorem erdosInf_not_totallyDisconnected :
    ¬TotallyDisconnectedSpace CompleteErdosInfinity := fun h ↦ by
  have hsub := h.isTotallyDisconnected_univ Set.univ (Set.subset_univ _) isPreconnected_univ
  exact CompleteErdosInfinity.ofErdos_ne_point 0 (hsub (Set.mem_univ _) (Set.mem_univ _))

/-- TBE-OP-5488: `CompleteErdosInfinity ⊕ RSWSpace` is a totally path-disconnected, not totally
disconnected, infinite-dimensional Polish space with a countable dispersion set. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x137TotallyPathDisconnectedAndNotTotallyDisconnectedAnHCD7A06 :=
  by
  have _ : TopologicalSpace.IsCompletelyMetrizableSpace RSWSpace := rswSpace_completelyMetrizable
  have _ : TopologicalSpace.SeparableSpace RSWSpace := rswSpace_separable
  have _ : TotallyPathDisconnectedSpace CompleteErdosInfinity := erdosInf_totallyPathDisconnected
  have _ : TotallyPathDisconnectedSpace RSWSpace := rswSpace_totallyPathDisconnected
  have hcdsE : HasCountableDispersionSet CompleteErdosInfinity :=
    ⟨{CompleteErdosInfinity.point}, Set.countable_singleton _,
      CompleteErdosInfinity.isTotallyDisconnected_compl_point⟩
  refine ⟨CompleteErdosInfinity ⊕ RSWSpace, inferInstance, inferInstance, ?_,
    sum_hasCountableDispersionSet_iff.2 ⟨hcdsE, rswSpace_hasCountableDispersionSet⟩,
    inferInstance, not_totallyDisconnected_sum_left erdosInf_not_totallyDisconnected,
    totallyPathDisconnected_sum⟩
  rw [sum_finiteDimensional_iff]
  exact fun h ↦ rswSpace_not_finiteDimensional h.2

end TopologyByExample.OpenProblems.Solutions.TbeOp5488

end
end _Consolidated_034

-- Source: TbeOp5491.lean
section _Consolidated_035

/-!
# TBE-OP-5491: non-compact, finite-dimensional, path-connected, not locally connected Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x140PathConnectedAndNotLocallyConnectedAndNotCompactAnH5E433C`
using `ClosedPointWedge ℝ CombSpace`. Both summands are path-connected, finite-dimensional Polish
spaces; `ℝ` is non-compact and `CombSpace` is not locally connected.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5491

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem not_compact_real : ¬CompactSpace ℝ := fun _ ↦ by
  have hb : Bornology.IsBounded (Set.univ : Set ℝ) := isCompact_univ.isBounded
  obtain ⟨C, hC⟩ := hb.subset_closedBall (0 : ℝ)
  have hmem : |C| + 1 ∈ Metric.closedBall (0 : ℝ) C := hC (Set.mem_univ _)
  rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_pos (by positivity)] at hmem
  linarith [le_abs_self C]

private theorem wedge_not_compact_left {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [hX : HasClosedPoint X] [hY : HasClosedPoint Y] (h : ¬CompactSpace X) :
    ¬CompactSpace (ClosedPointWedge X Y) := fun _ ↦ by
  let e := ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)
  have _ : CompactSpace (WedgeAt X Y (ClosedPointWedge.canonicalBasepoint hX)
      (ClosedPointWedge.canonicalBasepoint hY)) := e.compactSpace
  have hemb := WedgeAt.isClosedEmbedding_inl (X := X) (Y := Y)
    (x₀ := ClosedPointWedge.canonicalBasepoint hX)
    (ClosedPointWedge.isClosed_canonicalBasepoint hY)
  have hkc : IsCompact (Set.univ : Set X) := by
    have := hemb.isCompact_preimage isCompact_univ
    simpa only [Set.preimage_univ] using this
  exact h (isCompact_univ_iff.1 hkc)

/-- TBE-OP-5491: `ClosedPointWedge ℝ CombSpace` is a non-compact, finite-dimensional,
path-connected, not locally connected Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x140PathConnectedAndNotLocallyConnectedAndNotCompactAnH5E433C :=
  by
  have _ : HasClosedPoint ℝ := ⟨⟨0, isClosed_singleton⟩⟩
  have _ : HasClosedPoint CombSpace := ⟨⟨CombSpace.origin, isClosed_singleton⟩⟩
  have _ : FiniteDimensionalSpace ℝ :=
    have _ := realLine_embeddableInRealLine
    have _ : DimAtMostOneSpace ℝ := embeddableInRealLine_dimAtMostOne
    dimAtMostOne_finiteDimensional
  have _ : FiniteDimensionalSpace (ℝ × ℝ) := plane_finiteDimensional
  have _ : FiniteDimensionalSpace CombSpace :=
    finiteDimensional_of_isClosedEmbedding CombSpace.isClosed_comb.isClosedEmbedding_subtypeVal
  have _ : PathPreconnectedSpace ℝ := ⟨fun x y ↦ PathConnectedSpace.joined x y⟩
  have _ : PathPreconnectedSpace CombSpace := ⟨fun x y ↦ PathConnectedSpace.joined x y⟩
  exact ⟨ClosedPointWedge ℝ CombSpace, inferInstance,
    wedge_not_compact_left not_compact_real,
    ClosedPointWedge.isCompletelyMetrizableSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    wedge_finiteDimensional_iff.2 ⟨inferInstance, inferInstance⟩,
    fun hl ↦ CombSpace.not_locallyConnectedSpace
      (ClosedPointWedge.locallyConnectedSpace_iff.1 hl).2,
    ClosedPointWedge.pathPreconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    wedge_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5491

end
end _Consolidated_035

-- Source: TbeOp5495.lean
section _Consolidated_036

/-!
# TBE-OP-5495: punctiform, countable dispersion set, not totally separated, not countable-dim Polish

We prove
`FrontierMined.PolishSpacesRowMUA4x144NotTotallySeparatedAndPunctiformAndHasCountableDisHE69F99`
using `CompleteErdosInfinity ⊕ RSWSpace`. Both summands are punctiform Polish spaces with countable
dispersion sets; `CompleteErdosInfinity` is nontrivial connected (hence not totally separated), and
`RSWSpace` is not countable-dimensional.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5495

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.RSWPol

private theorem erdosInf_not_totallySeparated :
    ¬TotallySeparatedSpace CompleteErdosInfinity := fun _ ↦ by
  have htd : TotallyDisconnectedSpace CompleteErdosInfinity := inferInstance
  have hsub := htd.isTotallyDisconnected_univ Set.univ (Set.subset_univ _) isPreconnected_univ
  exact CompleteErdosInfinity.ofErdos_ne_point 0 (hsub (Set.mem_univ _) (Set.mem_univ _))

/-- TBE-OP-5495: `CompleteErdosInfinity ⊕ RSWSpace` is a punctiform, not totally separated, not
countable-dimensional Polish space with a countable dispersion set. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x144NotTotallySeparatedAndPunctiformAndHasCountableDisHE69F99 :=
  by
  have _ : TopologicalSpace.IsCompletelyMetrizableSpace RSWSpace := rswSpace_completelyMetrizable
  have _ : TopologicalSpace.SeparableSpace RSWSpace := rswSpace_separable
  have _ : PunctiformSpace CompleteErdosInfinity := biconnected_t2_punctiform
  have _ : PunctiformSpace RSWSpace := rswSpace_punctiform
  have hcdsE : HasCountableDispersionSet CompleteErdosInfinity :=
    ⟨{CompleteErdosInfinity.point}, Set.countable_singleton _,
      CompleteErdosInfinity.isTotallyDisconnected_compl_point⟩
  refine ⟨CompleteErdosInfinity ⊕ RSWSpace, inferInstance, inferInstance, ?_,
    sum_hasCountableDispersionSet_iff.2 ⟨hcdsE, rswSpace_hasCountableDispersionSet⟩,
    sum_punctiform_iff.2 ⟨inferInstance, inferInstance⟩, inferInstance,
    not_totallySeparated_sum_left erdosInf_not_totallySeparated⟩
  rw [sum_countableDimensional_iff]
  exact fun h ↦ rswSpace_not_countableDimensional h.2

end TopologyByExample.OpenProblems.Solutions.TbeOp5495

end
end _Consolidated_036

-- Source: TbeOp5497.lean
section _Consolidated_037

/-!
# TBE-OP-5497: contractible, countable-dim, not FPP, not locally connected Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x146NotLocallyConnectedAndContractibleAndNotFixedPointH5E5455`
using `ℝ × CombSpace`. Both factors are contractible countable-dimensional Polish spaces; `ℝ` lacks
the fixed-point property and `CombSpace` is not locally connected.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5497

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

/-- TBE-OP-5497: `ℝ × CombSpace` is a contractible, countable-dimensional, not locally connected
Polish space without the fixed-point property. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x146NotLocallyConnectedAndContractibleAndNotFixedPointH5E5455 :=
  by
  have _ : CountableDimensionalSpace ℝ :=
    have _ := realLine_embeddableInRealLine
    embeddableInRealLine_countableDimensional
  have _ : CountableDimensionalSpace (ℝ × ℝ) := prod_countableDimensional
  have _ : CountableDimensionalSpace CombSpace :=
    countableDimensional_of_isEmbedding Topology.IsEmbedding.subtypeVal
  have _ : ContractibleSpace ℝ := realLine_contractible
  exact ⟨ℝ × CombSpace, inferInstance, inferInstance,
    prod_contractible_iff.2 ⟨inferInstance, inferInstance⟩,
    prod_countableDimensional, prod_not_fixedPointProperty_of_left realLine_not_fixedPointProperty,
    not_locallyConnected_prod_right CombSpace.not_locallyConnectedSpace, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5497

end
end _Consolidated_037

-- Source: TbeOp5501.lean
section _Consolidated_038

/-!
# TBE-OP-5501: totally separated, nowhere locally compact, not bihomogeneous Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x150TotallySeparatedAndNowhereLocallyCompactAndNotBihoH31F8DB`
using `(ℕ → ℕ) ⊕ CompleteErdos`. Both summands are totally separated nowhere locally compact Polish
spaces; since `ℕ → ℕ` is zero-dimensional and `CompleteErdos` is not, their disjoint union is not
homogeneous (hence not bihomogeneous).
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5501

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

private theorem not_compact_nat : ¬CompactSpace ℕ := fun _ ↦ by
  obtain ⟨t, ht⟩ := (isCompact_univ (X := ℕ)).elim_finite_subcover (fun n : ℕ ↦ {n})
    (fun n ↦ isOpen_discrete {n}) (fun n _ ↦ Set.mem_iUnion.2 ⟨n, rfl⟩)
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
  have hmem := ht (Set.mem_univ m)
  simp only [Set.mem_iUnion, Set.mem_singleton_iff, exists_prop, exists_eq_right'] at hmem
  exact hm hmem

/-- TBE-OP-5501: `(ℕ → ℕ) ⊕ CompleteErdos` is a totally separated, nowhere locally compact,
non-bihomogeneous Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x150TotallySeparatedAndNowhereLocallyCompactAndNotBihoH31F8DB :=
  by
  have _ : NowhereLocallyCompactSpace (ℕ → ℕ) := piNat_nowhereLocallyCompact not_compact_nat
  have _ : NowhereLocallyCompactSpace CompleteErdos := completeErdos_nowhereLocallyCompact
  have _ : Nonempty CompleteErdos := ⟨⟨0, fun _ ↦ by simp [CompleteErdos.coordinates]⟩⟩
  have hnb : ¬BihomogeneousSpace ((ℕ → ℕ) ⊕ CompleteErdos) := fun h ↦
    not_homogeneous_sum_zeroDim_notZeroDim CompleteErdos.not_zeroDimensionalSpace
      ⟨fun x y ↦ let ⟨e, he, _⟩ := h.out x y; ⟨e, he⟩⟩
  exact ⟨(ℕ → ℕ) ⊕ CompleteErdos, inferInstance, hnb, inferInstance,
    sum_nowhereLocallyCompact_iff.2 ⟨inferInstance, inferInstance⟩,
    inferInstance, totallySeparated_sum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5501

end
end _Consolidated_038

-- Source: TbeOp5502.lean
section _Consolidated_039

/-!
# TBE-OP-5502: contractible, not `σ`-compact, weakly infinite-dimensional Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x151ContractibleAndNotSigmaCompactAndWeaklyInfiniteDimH82E463`
using `UniformCone (ℕ → ℕ)`. It is contractible (`uniformCone_contractible`), contains Baire space
`ℕ → ℕ` as a closed base (hence not `σ`-compact), decomposes into `{apex}` and `(ℕ → ℕ) × (0, 1]`
(hence countable-dimensional and weakly infinite-dimensional), and carries the complete separable
cone metric `ρ((x, s), (y, t)) = |s - t| + min s t * d_B(x, y)` inducing the `UniformCone`
topology.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5502

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open Set Filter Topology TopologicalSpace

open Classical in
private noncomputable def baireDist (x y : ℕ → ℕ) : ℝ :=
  if h : x = y then 0 else ((1 / 2 : ℝ) ^ Nat.find (Function.ne_iff.1 h))

private theorem baireDist_self (x : ℕ → ℕ) : baireDist x x = 0 := by simp only [baireDist,
    ↓reduceDIte]

private theorem baireDist_nonneg (x y : ℕ → ℕ) : 0 ≤ baireDist x y := by
  unfold baireDist; split_ifs <;> positivity

private theorem baireDist_le_one (x y : ℕ → ℕ) : baireDist x y ≤ 1 := by
  unfold baireDist
  split_ifs
  · norm_num
  · exact pow_le_one₀ (by norm_num) (by norm_num)

private theorem baireDist_comm (x y : ℕ → ℕ) : baireDist x y = baireDist y x := by
  by_cases h : x = y
  · subst h; rfl
  · have h' : y ≠ x := Ne.symm h
    simp only [baireDist, h, h', ↓reduceDIte]
    congr 1
    apply le_antisymm
    · exact Nat.find_le (Ne.symm (Nat.find_spec (Function.ne_iff.1 h')))
    · exact Nat.find_le (Ne.symm (Nat.find_spec (Function.ne_iff.1 h)))

private theorem baireDist_eq_zero {x y : ℕ → ℕ} (h : baireDist x y = 0) : x = y := by
  by_contra hne
  simp only [baireDist, hne, ↓reduceDIte] at h
  exact (pow_pos (by norm_num : (0 : ℝ) < 1 / 2) _).ne' h

private theorem baireDist_lt_pow_iff {x y : ℕ → ℕ} (N : ℕ) :
    baireDist x y < (1 / 2 : ℝ) ^ N ↔ ∀ k ≤ N, x k = y k := by
  by_cases h : x = y
  · subst h
    simp only [baireDist_self, one_div, inv_pow, inv_pos, Nat.ofNat_pos, pow_pos, implies_true]
  · simp only [baireDist, h, ↓reduceDIte]
    constructor
    · intro hlt k hk
      by_contra hne
      have hle : Nat.find (Function.ne_iff.1 h) ≤ k := Nat.find_le hne
      have hpow : (1 / 2 : ℝ) ^ N ≤ (1 / 2 : ℝ) ^ Nat.find (Function.ne_iff.1 h) :=
        pow_le_pow_of_le_one (by norm_num) (by norm_num) (hle.trans hk)
      linarith
    · intro hall
      have hgt : N < Nat.find (Function.ne_iff.1 h) := by
        by_contra hle
        push Not at hle
        exact Nat.find_spec (Function.ne_iff.1 h) (hall _ hle)
      exact pow_lt_pow_right_of_lt_one₀ (by norm_num) (by norm_num) hgt

private theorem baireDist_triangle (x y z : ℕ → ℕ) :
    baireDist x z ≤ baireDist x y + baireDist y z := by
  have hultra : baireDist x z ≤ max (baireDist x y) (baireDist y z) := by
    by_cases hxz : x = z
    · rw [hxz, baireDist_self]
      exact le_max_of_le_left (baireDist_nonneg z y)
    · let n := Nat.find (Function.ne_iff.1 hxz)
      have hne : x n ≠ z n := Nat.find_spec (Function.ne_iff.1 hxz)
      have hcases : x n ≠ y n ∨ y n ≠ z n := by
        by_contra h; push Not at h; exact hne (h.1.trans h.2)
      rcases hcases with hxy | hyz
      · refine le_max_of_le_left ?_
        have hxy' : x ≠ y := fun h ↦ hxy (congrFun h n)
        simp only [baireDist, hxz, hxy', ↓reduceDIte]
        exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.find_le hxy)
      · refine le_max_of_le_right ?_
        have hyz' : y ≠ z := fun h ↦ hyz (congrFun h n)
        simp only [baireDist, hxz, hyz', ↓reduceDIte]
        exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.find_le hyz)
  exact hultra.trans (max_le (le_add_of_nonneg_right (baireDist_nonneg y z))
    (le_add_of_nonneg_left (baireDist_nonneg x y)))

private noncomputable def coneDist : UniformCone (ℕ → ℕ) → UniformCone (ℕ → ℕ) → ℝ
  | none, none => 0
  | none, some q => q.2.val
  | some p, none => p.2.val
  | some p, some q => |p.2.val - q.2.val| + min p.2.val q.2.val * baireDist p.1 q.1

private theorem coneDist_self (a : UniformCone (ℕ → ℕ)) : coneDist a a = 0 := by
  cases a with
  | none => rfl
  | some p => simp only [coneDist, sub_self, abs_zero, min_self, baireDist_self, mul_zero, add_zero]

private theorem coneDist_comm (a b : UniformCone (ℕ → ℕ)) : coneDist a b = coneDist b a := by
  cases a <;> cases b <;> simp [coneDist, abs_sub_comm, min_comm, baireDist_comm]

private theorem coneDist_eq_zero {a b : UniformCone (ℕ → ℕ)} (h : coneDist a b = 0) : a = b := by
  cases a with
  | none =>
    cases b with
    | none => rfl
    | some q => exact (q.2.property.1.ne' h).elim
  | some p =>
    cases b with
    | none => exact (p.2.property.1.ne' h).elim
    | some q =>
      simp only [coneDist] at h
      have h1 : 0 ≤ |p.2.val - q.2.val| := abs_nonneg _
      have h2 : 0 ≤ min p.2.val q.2.val * baireDist p.1 q.1 :=
        mul_nonneg (le_min p.2.property.1.le q.2.property.1.le) (baireDist_nonneg _ _)
      have habs : |p.2.val - q.2.val| = 0 := by linarith
      have hprod : min p.2.val q.2.val * baireDist p.1 q.1 = 0 := by linarith
      have ht : p.2 = q.2 := Subtype.ext (sub_eq_zero.1 (abs_eq_zero.1 habs))
      have hmpos : 0 < min p.2.val q.2.val := lt_min p.2.property.1 q.2.property.1
      have hd0 : baireDist p.1 q.1 = 0 := (mul_eq_zero.1 hprod).resolve_left hmpos.ne'
      have hx : p.1 = q.1 := baireDist_eq_zero hd0
      cases p; cases q; simp only at hx ht; subst hx; subst ht; rfl

private theorem coneDist_triangle_aux {s u t dxy dyz dxz : ℝ}
    (hs : 0 ≤ s) (hu : 0 ≤ u) (ht : 0 ≤ t)
    (hd1 : 0 ≤ dxy) (hd2 : 0 ≤ dyz)
    (hdle : dxz ≤ 1) (hdtri : dxz ≤ dxy + dyz) :
    |s - t| + min s t * dxz ≤ |s - u| + min s u * dxy + (|u - t| + min u t * dyz) := by
  by_cases hmu : min s t ≤ u
  · have h1 : min s t ≤ min s u := le_min (min_le_left s t) hmu
    have h2 : min s t ≤ min u t := le_min hmu (min_le_right s t)
    have habs : |s - t| ≤ |s - u| + |u - t| := abs_sub_le s u t
    have hmul : min s t * dxz ≤ min s u * dxy + min u t * dyz := by
      have hm0 : 0 ≤ min s t := le_min hs ht
      calc min s t * dxz ≤ min s t * (dxy + dyz) := mul_le_mul_of_nonneg_left hdtri hm0
        _ = min s t * dxy + min s t * dyz := mul_add _ _ _
        _ ≤ min s u * dxy + min u t * dyz :=
          add_le_add (mul_le_mul_of_nonneg_right h1 hd1) (mul_le_mul_of_nonneg_right h2 hd2)
    linarith
  · push Not at hmu
    have hus : u ≤ s := (hmu.trans_le (min_le_left s t)).le
    have hut : u ≤ t := (hmu.trans_le (min_le_right s t)).le
    rw [min_eq_right hus, min_eq_left hut]
    have habs : |s - t| + (min s t - u) ≤ |s - u| + |u - t| := by
      rw [abs_of_nonneg (sub_nonneg.2 hus), abs_of_nonpos (sub_nonpos.2 hut)]
      by_cases hst : s ≤ t
      · rw [min_eq_left hst, abs_of_nonpos (sub_nonpos.2 hst)]; linarith
      · rw [min_eq_right (le_of_not_ge hst), abs_of_nonneg (sub_nonneg.2 (le_of_not_ge hst))]
        linarith
    have hmul : min s t * dxz ≤ (min s t - u) + u * dxy + u * dyz := by
      have h1 : (min s t - u) * dxz ≤ (min s t - u) * 1 :=
        mul_le_mul_of_nonneg_left hdle (by linarith)
      have h2 : u * dxz ≤ u * (dxy + dyz) := mul_le_mul_of_nonneg_left hdtri hu
      linarith
    linarith

private theorem coneDist_triangle (a b c : UniformCone (ℕ → ℕ)) :
    coneDist a c ≤ coneDist a b + coneDist b c := by
  cases a with
  | none =>
    cases b with
    | none => simp only [coneDist, zero_add, Std.le_refl]
    | some p =>
      cases c with
      | none => simp only [coneDist, nonneg_add_self_iff]; linarith [p.2.property.1]
      | some q =>
        simp only [coneDist]
        have h1 : q.2.val ≤ p.2.val + |p.2.val - q.2.val| := by
          linarith [neg_le_abs (p.2.val - q.2.val)]
        have h2 : 0 ≤ min p.2.val q.2.val * baireDist p.1 q.1 :=
          mul_nonneg (le_min p.2.property.1.le q.2.property.1.le) (baireDist_nonneg _ _)
        linarith
  | some p =>
    cases b with
    | none =>
      cases c with
      | none => simp only [coneDist, add_zero, Std.le_refl]
      | some q =>
        simp only [coneDist]
        have h1 : min p.2.val q.2.val * baireDist p.1 q.1 ≤ min p.2.val q.2.val :=
          mul_le_of_le_one_right (le_min p.2.property.1.le q.2.property.1.le) (baireDist_le_one _ _)
        by_cases hpq : p.2.val ≤ q.2.val
        · rw [min_eq_left hpq] at h1 ⊢
          rw [abs_of_nonpos (sub_nonpos.2 hpq)]; linarith [p.2.property.1]
        · rw [min_eq_right (le_of_not_ge hpq)] at h1 ⊢
          rw [abs_of_nonneg (sub_nonneg.2 (le_of_not_ge hpq))]; linarith [q.2.property.1]
    | some r =>
      cases c with
      | none =>
        simp only [coneDist]
        have h1 : p.2.val ≤ |p.2.val - r.2.val| + r.2.val := by
          linarith [le_abs_self (p.2.val - r.2.val)]
        have h2 : 0 ≤ min p.2.val r.2.val * baireDist p.1 r.1 :=
          mul_nonneg (le_min p.2.property.1.le r.2.property.1.le) (baireDist_nonneg _ _)
        linarith
      | some q =>
        exact coneDist_triangle_aux p.2.property.1.le r.2.property.1.le q.2.property.1.le
          (baireDist_nonneg _ _) (baireDist_nonneg _ _)
          (baireDist_le_one _ _) (baireDist_triangle _ _ _)

private theorem abs_height_sub_le_coneDist (a b : UniformCone (ℕ → ℕ)) :
    |UniformCone.height a - UniformCone.height b| ≤ coneDist a b := by
  cases a with
  | none =>
    cases b with
    | none => simp only [UniformCone.height, sub_self, abs_zero, coneDist, Std.le_refl]
    | some q => simp only [UniformCone.height, zero_sub, abs_neg, abs_of_pos q.2.property.1,
        coneDist, Std.le_refl]
  | some p =>
    cases b with
    | none => simp only [UniformCone.height, sub_zero, abs_of_pos p.2.property.1, coneDist,
        Std.le_refl]
    | some q =>
      simp only [coneDist, UniformCone.height]
      linarith [mul_nonneg (le_min p.2.property.1.le q.2.property.1.le)
        (baireDist_nonneg p.1 q.1)]

@[instance_reducible] private noncomputable def coneMetric : MetricSpace (UniformCone (ℕ → ℕ)) :=
  MetricSpace.ofDistTopology coneDist coneDist_self coneDist_comm coneDist_triangle
    (fun s ↦ by
      rw [UniformCone.isOpen_iff]
      constructor
      · intro ⟨hopen, hapex⟩ z hz
        cases z with
        | none =>
          obtain ⟨ε, hε, hstrip⟩ := hapex hz
          refine ⟨ε, hε, fun w hw ↦ ?_⟩
          cases w with
          | none => exact hz
          | some q => exact hstrip q hw
        | some p =>
          have hp : p ∈ UniformCone.of ⁻¹' s := hz
          rw [isOpen_prod_iff] at hopen
          obtain ⟨U, V, hUo, hVo, hpU, hpV, hsub⟩ := hopen p.1 p.2 hp
          have hpU' : U ∈ nhds p.1 := hUo.mem_nhds hpU
          rw [nhds_pi, Filter.mem_pi'] at hpU'
          obtain ⟨I, t, ht, hIsub⟩ := hpU'
          let N : ℕ := I.sup id
          obtain ⟨δ, hδ, hVball⟩ := Metric.isOpen_iff.1 hVo p.2 hpV
          let r : ℝ := min (p.2.val / 2) (min δ ((p.2.val / 2) * (1 / 2 : ℝ) ^ N))
          have hr : 0 < r := lt_min (half_pos p.2.property.1)
            (lt_min hδ (mul_pos (half_pos p.2.property.1) (pow_pos (by norm_num) N)))
          refine ⟨r, hr, fun w hw ↦ ?_⟩
          cases w with
          | none =>
            have h1 : p.2.val < r := hw
            have h2 : r ≤ p.2.val / 2 := min_le_left _ _
            linarith [p.2.property.1]
          | some q =>
            have hw' : |p.2.val - q.2.val| + min p.2.val q.2.val * baireDist p.1 q.1 < r := hw
            have habs : |p.2.val - q.2.val| < r := by
              have hnonneg : 0 ≤ min p.2.val q.2.val * baireDist p.1 q.1 :=
                mul_nonneg (le_min p.2.property.1.le q.2.property.1.le) (baireDist_nonneg _ _)
              linarith
            have hq2 : p.2.val / 2 < q.2.val := by
              have := (abs_lt.1 habs).2
              linarith [min_le_left (p.2.val / 2) (min δ ((p.2.val / 2) * (1 / 2 : ℝ) ^ N))]
            have hqV : q.2 ∈ V := by
              apply hVball
              rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_sub_comm]
              exact habs.trans_le ((min_le_right _ _).trans (min_le_left _ _))
            have hmin : p.2.val / 2 ≤ min p.2.val q.2.val :=
              le_min (by linarith [p.2.property.1]) hq2.le
            have hbd : baireDist p.1 q.1 < (1 / 2 : ℝ) ^ N := by
              have hprod : min p.2.val q.2.val * baireDist p.1 q.1 <
                  (p.2.val / 2) * (1 / 2 : ℝ) ^ N := by
                have h2 : r ≤ (p.2.val / 2) * (1 / 2 : ℝ) ^ N :=
                  (min_le_right _ _).trans (min_le_right _ _)
                linarith [abs_nonneg (p.2.val - q.2.val)]
              have h3 : (p.2.val / 2) * baireDist p.1 q.1 < (p.2.val / 2) * (1 / 2 : ℝ) ^ N :=
                lt_of_le_of_lt (mul_le_mul_of_nonneg_right hmin (baireDist_nonneg _ _)) hprod
              exact lt_of_mul_lt_mul_left h3 (half_pos p.2.property.1).le
            have hcoord : ∀ k ≤ N, p.1 k = q.1 k := (baireDist_lt_pow_iff N).1 hbd
            have hqU : q.1 ∈ U := by
              apply hIsub
              intro k hk
              have hle : k ≤ N := Finset.le_sup (f := id) hk
              rw [← hcoord k hle]
              exact mem_of_mem_nhds (ht k)
            exact hsub ⟨hqU, hqV⟩
      · intro hball
        constructor
        · rw [isOpen_prod_iff]
          intro x t hxt
          obtain ⟨ε, hε, hεsub⟩ := hball (some (x, t)) hxt
          obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (half_pos hε) (by norm_num : (1 / 2 : ℝ) < 1)
          let U : Set (ℕ → ℕ) := Set.pi (Finset.range (N + 1) : Set ℕ) fun k ↦ {x k}
          let V : Set ConeHeight := Metric.ball t (ε / 2)
          refine ⟨U, V, ?_, Metric.isOpen_ball, ?_, Metric.mem_ball_self (half_pos hε), ?_⟩
          · exact isOpen_set_pi (Finset.finite_toSet _) fun _ _ ↦ isOpen_discrete _
          · intro k _; rfl
          · rintro ⟨y, s⟩ ⟨hyU, hsV⟩
            apply hεsub
            have hcoord : ∀ k ≤ N, x k = y k := fun k hk ↦
              (hyU k (Finset.mem_coe.2 (Finset.mem_range.2 (Nat.lt_succ_of_le hk)))).symm
            have hbd : baireDist x y < (1 / 2 : ℝ) ^ N := (baireDist_lt_pow_iff N).2 hcoord
            have hst : |t.val - s.val| < ε / 2 := by
              rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_sub_comm] at hsV
              exact hsV
            have hmle : min t.val s.val ≤ 1 := (min_le_left _ _).trans t.property.2
            have hmul : min t.val s.val * baireDist x y ≤ baireDist x y :=
              mul_le_of_le_one_left (baireDist_nonneg _ _) hmle
            change |t.val - s.val| + min t.val s.val * baireDist x y < ε
            linarith
        · intro ha
          obtain ⟨ε, hε, hεsub⟩ := hball none ha
          exact ⟨ε, hε, fun p hp ↦ hεsub (some p) hp⟩)
    (fun _ _ ↦ coneDist_eq_zero)

private theorem coneMetric_complete :
    @CompleteSpace (UniformCone (ℕ → ℕ)) coneMetric.toUniformSpace := by
  let _ : MetricSpace (UniformCone (ℕ → ℕ)) := coneMetric
  refine Metric.complete_of_cauchySeq_tendsto fun u hu ↦ ?_
  have hheight : CauchySeq (fun k ↦ UniformCone.height (u k)) := by
    rw [Metric.cauchySeq_iff] at hu ⊢
    intro ε hε
    obtain ⟨N, hN⟩ := hu ε hε
    exact ⟨N, fun m hm n hn ↦ (abs_height_sub_le_coneDist (u m) (u n)).trans_lt (hN m hm n hn)⟩
  obtain ⟨h, hh⟩ := cauchySeq_tendsto_of_complete hheight
  have hh0 : 0 ≤ h := ge_of_tendsto hh (Eventually.of_forall fun k ↦ by
    cases u k with
    | none => exact le_rfl
    | some p => exact p.2.property.1.le)
  have hh1 : h ≤ 1 := le_of_tendsto hh (Eventually.of_forall fun k ↦ by
    cases u k with
    | none => simp only [UniformCone.height, zero_le_one]
    | some p => exact p.2.property.2)
  rcases eq_or_lt_of_le hh0 with rfl | hhpos
  · refine ⟨none, ?_⟩
    rw [Metric.tendsto_atTop] at hh
    refine Metric.tendsto_atTop.2 fun ε hε ↦ ?_
    obtain ⟨N, hN⟩ := hh ε hε
    refine ⟨N, fun n hn ↦ ?_⟩
    have h1 := hN n hn
    cases hu_n : u n with
    | none => change (0 : ℝ) < ε; exact hε
    | some p =>
      rw [hu_n] at h1
      simp only [UniformCone.height, Real.dist_eq, sub_zero, abs_of_pos p.2.property.1] at h1
      exact h1
  · have hev : ∀ᶠ n in atTop, h / 2 < UniformCone.height (u n) :=
      hh.eventually (Ioi_mem_nhds (half_lt_self hhpos))
    obtain ⟨N₀, hN₀⟩ := eventually_atTop.1 hev
    let x : ℕ → (ℕ → ℕ) := fun n ↦ match u n with
      | none => fun _ ↦ 0
      | some p => p.1
    have hbaire_cauchy : ∀ N : ℕ, ∃ M ≥ N₀, ∀ m ≥ M, ∀ n ≥ M, ∀ k ≤ N, x m k = x n k := by
      intro N
      rw [Metric.cauchySeq_iff] at hu
      obtain ⟨M₁, hM₁⟩ := hu ((h / 2) * (1 / 2 : ℝ) ^ N)
        (mul_pos (half_pos hhpos) (pow_pos (by norm_num) N))
      refine ⟨max N₀ M₁, le_max_left _ _, fun m hm n hn ↦ ?_⟩
      have hm0 := hN₀ m ((le_max_left _ _).trans hm)
      have hn0 := hN₀ n ((le_max_left _ _).trans hn)
      have hdist := hM₁ m ((le_max_right _ _).trans hm) n ((le_max_right _ _).trans hn)
      cases hum : u m with
      | none => rw [hum] at hm0; simp only [UniformCone.height] at hm0; linarith
      | some p =>
        cases hun : u n with
        | none => rw [hun] at hn0; simp only [UniformCone.height] at hn0; linarith
        | some q =>
          rw [hum] at hm0; simp only [UniformCone.height] at hm0
          rw [hun] at hn0; simp only [UniformCone.height] at hn0
          rw [hum, hun] at hdist
          have hbd : baireDist p.1 q.1 < (1 / 2 : ℝ) ^ N := by
            have hmin : h / 2 ≤ min p.2.val q.2.val := le_min hm0.le hn0.le
            have hprod : min p.2.val q.2.val * baireDist p.1 q.1 <
                (h / 2) * (1 / 2 : ℝ) ^ N := by
              have h1 : |p.2.val - q.2.val| + min p.2.val q.2.val * baireDist p.1 q.1 <
                  (h / 2) * (1 / 2 : ℝ) ^ N := hdist
              linarith [abs_nonneg (p.2.val - q.2.val)]
            have h3 : (h / 2) * baireDist p.1 q.1 < (h / 2) * (1 / 2 : ℝ) ^ N :=
              lt_of_le_of_lt (mul_le_mul_of_nonneg_right hmin (baireDist_nonneg _ _)) hprod
            exact lt_of_mul_lt_mul_left h3 (half_pos hhpos).le
          simpa only [hum, hun, x] using (baireDist_lt_pow_iff N).1 hbd
    choose M hM0 hM using hbaire_cauchy
    let x₀ : ℕ → ℕ := fun k ↦ x (M k) k
    have hx₀ : ∀ N : ℕ, ∀ m ≥ M N, ∀ k ≤ N, x m k = x₀ k := by
      intro N m hm k hk
      let L := max (M N) (M k)
      have h1 : x m k = x L k := hM N m hm L (le_max_left _ _) k hk
      have h2 : x (M k) k = x L k := hM k (M k) le_rfl L (le_max_right _ _) k le_rfl
      exact h1.trans h2.symm
    let lim : UniformCone (ℕ → ℕ) := some (x₀, ⟨h, hhpos, hh1⟩)
    refine ⟨lim, ?_⟩
    rw [Metric.tendsto_atTop] at hh
    refine Metric.tendsto_atTop.2 fun ε hε ↦ ?_
    obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (half_pos hε) (by norm_num : (1 / 2 : ℝ) < 1)
    obtain ⟨K, hK⟩ := hh (ε / 2) (half_pos hε)
    refine ⟨max (max N₀ (M N)) K, fun m hm ↦ ?_⟩
    have hm0 := hN₀ m (((le_max_left _ _).trans (le_max_left _ _)).trans hm)
    have hmM : M N ≤ m := ((le_max_right _ _).trans (le_max_left _ _)).trans hm
    have hmK : K ≤ m := (le_max_right _ _).trans hm
    cases hum : u m with
    | none => rw [hum] at hm0; simp only [UniformCone.height] at hm0; linarith
    | some p =>
      have hcoord : ∀ k ≤ N, p.1 k = x₀ k := by
        simpa only [hum, x] using hx₀ N m hmM
      have hbd : baireDist p.1 x₀ < (1 / 2 : ℝ) ^ N := (baireDist_lt_pow_iff N).2 hcoord
      have hht : |p.2.val - h| < ε / 2 := by
        have := hK m hmK
        rw [hum] at this
        simpa only [gt_iff_lt, UniformCone.height, Real.dist_eq] using this
      have hmle : min p.2.val h ≤ 1 := (min_le_right _ _).trans hh1
      have hmul : min p.2.val h * baireDist p.1 x₀ ≤ baireDist p.1 x₀ :=
        mul_le_of_le_one_left (baireDist_nonneg _ _) hmle
      change |p.2.val - h| + min p.2.val h * baireDist p.1 x₀ < ε
      linarith

private theorem uniformCone_baire_completelyMetrizable :
    IsCompletelyMetrizableSpace (UniformCone (ℕ → ℕ)) := by
  let _ : MetricSpace (UniformCone (ℕ → ℕ)) := coneMetric
  have _ : CompleteSpace (UniformCone (ℕ → ℕ)) := coneMetric_complete
  infer_instance

private theorem uniformCone_baire_separable : SeparableSpace (UniformCone (ℕ → ℕ)) := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense ((ℕ → ℕ) × ConeHeight)
  refine ⟨⟨insert UniformCone.apex (UniformCone.of '' D), (hDc.image _).insert _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨z, hzU⟩ := hUne
  cases z with
  | none => exact ⟨UniformCone.apex, hzU, mem_insert _ _⟩
  | some p =>
    have hpre_open : IsOpen (UniformCone.of ⁻¹' U) := hUo.preimage UniformCone.continuous_of
    obtain ⟨q, hqU, hqD⟩ := (dense_iff_inter_open.1 hDd) _ hpre_open ⟨p, hzU⟩
    exact ⟨UniformCone.of q, hqU, mem_insert_of_mem _ ⟨q, hqD, rfl⟩⟩

private theorem baire_not_sigmaCompact : ¬SigmaCompactSpace (ℕ → ℕ) := by
  intro _
  have hnlc : NowhereLocallyCompactSpace (ℕ → ℕ) :=
    piNat_nowhereLocallyCompact fun _ ↦ by
      obtain ⟨t, ht⟩ := (isCompact_univ (X := ℕ)).elim_finite_subcover (fun n : ℕ ↦ {n})
        (fun n ↦ isOpen_discrete {n}) (fun n _ ↦ mem_iUnion.2 ⟨n, rfl⟩)
      obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
      have hmem := ht (mem_univ m)
      simp only [mem_iUnion, mem_singleton_iff, exists_prop, exists_eq_right'] at hmem
      exact hm hmem
  obtain ⟨K, hKc, hKcov⟩ := SigmaCompactSpace.exists_compact_covering (X := ℕ → ℕ)
  have hdense : ∀ n, Dense (K n)ᶜ := fun n ↦ by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    by_contra hdisj
    have hsub : U ⊆ K n := fun y hyU ↦ by
      by_contra hyK
      exact hdisj ⟨y, hyU, hyK⟩
    exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.1 hnlc x)
      ⟨K n, Filter.mem_of_superset (hUo.mem_nhds hxU) hsub, hKc n⟩
  have hopen : ∀ n, IsOpen (K n)ᶜ := fun n ↦ (hKc n).isClosed.isOpen_compl
  have hbaire : Dense (⋂ n, (K n)ᶜ) := dense_iInter_of_isOpen hopen hdense
  obtain ⟨x, hx⟩ := hbaire.nonempty
  have hx' : x ∈ ⋃ n, K n := hKcov ▸ mem_univ x
  obtain ⟨n, hn⟩ := mem_iUnion.1 hx'
  exact (mem_iInter.1 hx n) hn

private theorem uniformCone_baire_weaklyInfiniteDimensional :
    WeaklyInfiniteDimensionalSpace (UniformCone (ℕ → ℕ)) := by
  have _ : IsCompletelyMetrizableSpace (UniformCone (ℕ → ℕ)) :=
    uniformCone_baire_completelyMetrizable
  have _ : SeparableSpace (UniformCone (ℕ → ℕ)) := uniformCone_baire_separable
  let _ : MetricSpace (UniformCone (ℕ → ℕ)) := coneMetric
  have _ : CountableDimensionalSpace (ℕ → ℕ) := zeroDimensional_countableDimensional
  have _ : CountableDimensionalSpace ℝ :=
    have _ := realLine_embeddableInRealLine
    embeddableInRealLine_countableDimensional
  have _ : CountableDimensionalSpace ConeHeight :=
    countableDimensional_of_isEmbedding IsEmbedding.subtypeVal
  have _ : CountableDimensionalSpace ((ℕ → ℕ) × ConeHeight) := prod_countableDimensional
  have hcd : CountableDimensionalSpace (UniformCone (ℕ → ℕ)) := by
    let S : ℕ → Set (UniformCone (ℕ → ℕ))
      | 0 => {UniformCone.apex}
      | _ + 1 => range UniformCone.of
    refine countableDimensional_of_iUnion (A := S) ?_ ?_
    · ext z
      simp only [mem_iUnion, mem_univ, iff_true]
      cases z with
      | none => exact ⟨0, rfl⟩
      | some p => exact ⟨1, ⟨p, rfl⟩⟩
    · intro n
      cases n with
      | zero =>
        have _ : Subsingleton ({UniformCone.apex} : Set (UniformCone (ℕ → ℕ))) :=
          Set.subsingleton_singleton.coe_sort
        exact countableDimensional_of_subsingleton
      | succ k =>
        exact (Homeomorph.countableDimensionalSpace_iff
          UniformCone.isOpenEmbedding_of.isEmbedding.toHomeomorph.symm).2 inferInstance
  exact countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- TBE-OP-5502: `UniformCone (ℕ → ℕ)` is a contractible, weakly infinite-dimensional,
non-`σ`-compact Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x151ContractibleAndNotSigmaCompactAndWeaklyInfiniteDimH82E463 :=
  by
  exact ⟨UniformCone (ℕ → ℕ), inferInstance, uniformCone_baire_completelyMetrizable,
    uniformCone_contractible, uniformCone_baire_separable,
    fun _ ↦ baire_not_sigmaCompact
      (sigmaCompact_of_isClosedEmbedding UniformCone.isClosedEmbedding_base),
    uniformCone_baire_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5502

end
end _Consolidated_039

-- Source: TbeOp5504.lean
section _Consolidated_040

/-!
# TBE-OP-5504: connected, countable-dim, not NLC, not `σ`-compact Polish space

We prove
`FrontierMined.PolishSpacesRowMUA4x153ConnectedAndNotSigmaCompactAndNotNowhereLocallyComHF374A1`
using `ClosedPointWedge unitInterval CompleteErdosInfinity`. Both summands are connected
countable-dimensional Polish spaces; `I` is nontrivial and locally compact (preventing nowhere
local compactness), while `CompleteErdosInfinity` is not `σ`-compact.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5504

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

/-- TBE-OP-5504: `ClosedPointWedge unitInterval CompleteErdosInfinity` is a connected,
countable-dimensional Polish space that is neither `σ`-compact nor nowhere locally compact. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA4x153ConnectedAndNotSigmaCompactAndNotNowhereLocallyComHF374A1 :=
  by
  have _ : HasClosedPoint unitInterval := ⟨⟨0, isClosed_singleton⟩⟩
  have _ : HasClosedPoint CompleteErdosInfinity :=
    ⟨⟨CompleteErdosInfinity.point, isClosed_singleton⟩⟩
  have _ : CountableDimensionalSpace unitInterval :=
    have _ := unitInterval_embeddableInRealLine
    embeddableInRealLine_countableDimensional
  have _ : DimAtMostOneSpace CompleteErdosInfinity := completeErdosDispersion_dimAtMostOne
  have _ : CountableDimensionalSpace CompleteErdosInfinity :=
    dimAtMostOne_secondCountable_regular_countableDimensional
  exact ⟨ClosedPointWedge unitInterval CompleteErdosInfinity, inferInstance,
    ClosedPointWedge.isCompletelyMetrizableSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    ClosedPointWedge.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    wedge_countableDimensional_iff.2 ⟨inferInstance, inferInstance⟩,
    wedge_not_nowhereLocallyCompact_of_locallyCompact_left,
    wedge_separableSpace,
    wedge_not_sigmaCompact_right CompleteErdosInfinity.not_sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5504

end
end _Consolidated_040

-- Source: TbeOp5507.lean
section _Consolidated_041

/-!
# TBE-OP-5507: not locally connected, rigid, countable-dimensional Polish space

We prove
`FrontierMined.PolishSpacesRowMUA3x156NotLocallyConnectedAndRigidAndCountableDimensional`
using `RigidCompactCombAttachment.Space`, which is a rigid attachment on `CombSpace × I`. It is
already proved rigid, Polish, and not locally connected; since `CombSpace × I` embeds in `ℝ³` it is
countable-dimensional, and attaching a countable family of 1-dimensional dendrites preserves
countable-dimensionality.
A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5507

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
open TopologyByExample.Spaces

/-- TBE-OP-5507: `RigidCompactCombAttachment.Space` is a rigid, countable-dimensional, not locally
connected Polish space. -/
theorem proved :
  FrontierMined.PolishSpacesRowMUA3x156NotLocallyConnectedAndRigidAndCountableDimensional := by
  have _ : CountableDimensionalSpace ℝ :=
    have _ := realLine_embeddableInRealLine
    embeddableInRealLine_countableDimensional
  have _ : CountableDimensionalSpace (ℝ × ℝ) := prod_countableDimensional
  have _ : CountableDimensionalSpace CombSpace :=
    countableDimensional_of_isEmbedding Topology.IsEmbedding.subtypeVal
  have _ : CountableDimensionalSpace unitInterval :=
    have _ := unitInterval_embeddableInRealLine
    embeddableInRealLine_countableDimensional
  have _ : CountableDimensionalSpace (CombSpace × unitInterval) := prod_countableDimensional
  exact ⟨RigidCompactCombAttachment.Space, inferInstance,
    RigidCompactCombAttachment.isCompletelyMetrizableSpace,
    rigidAttachment_countableDimensional,
    RigidCompactCombAttachment.not_locallyConnectedSpace,
    RigidCompactCombAttachment.rigidSpace,
    RigidCompactCombAttachment.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5507

end
end _Consolidated_041

-- Source: TbeOp5375.lean
section _Consolidated_042

/-!
# TBE-OP-5375: two disjoint Hilbert cubes as a Polish witness

We prove `FrontierMined.PolishSpacesRowMUA3x020NotConnectedAndHomogeneousAndNotFiniteDimensional`:
there is a completely metrizable separable space that is not connected, homogeneous, not
finite-dimensional.

The witness is the topological sum `Q ⊕ Q` of two copies of the Hilbert cube `Q = [0, 1]^ℕ`.
It is compact metrizable, homogeneous (the Hilbert cube is homogeneous, and the swap of the two
copies moves either copy onto the other), disconnected, and not finite-dimensional (it contains a
closed copy of the Hilbert cube, which is not finite-dimensional). A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5375

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5375 holds: the sum of two Hilbert cubes is a completely metrizable separable space that
is not connected, homogeneous, not finite-dimensional. -/
theorem proved :
    PolishSpacesRowMUA3x020NotConnectedAndHomogeneousAndNotFiniteDimensional :=
  ⟨(ℕ → unitInterval) ⊕ (ℕ → unitInterval), inferInstance,
    inferInstance,
    Sweep29FWitnesses.hcSum_not_preconnected,
    Sweep29FWitnesses.hcSum_not_finiteDimensional,
    Sweep29FWitnesses.hcSum_homogeneous,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5375

end
end _Consolidated_042

-- Source: TbeOp5383.lean
section _Consolidated_043

/-!
# TBE-OP-5383: countably many disjoint Hilbert cubes as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA3x030NotPathConnectedAndBihomogeneousAndNotAdmitsTopoloH4BAB66`:
there is a completely metrizable separable space that is not path connected, bihomogeneous, not
admits a topological group structure.

The witness is `Q × ℕ`, countably many disjoint copies of the Hilbert cube `Q = [0, 1]^ℕ`.
It is Polish, bihomogeneous (a product of bihomogeneous spaces) and hence homogeneous, neither
compact nor connected (nor path connected). It admits no topological group structure: in a
topological group the connected component of the identity is a subgroup, here a copy of the
Hilbert cube, and a nontrivial topological group cannot have the fixed-point property
(translations move every point), whereas the Hilbert cube has it. A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5383

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5383 holds: the product of the Hilbert cube with the discrete space `ℕ` is a completely
metrizable separable space that is not path connected, bihomogeneous, not admits a topological group
structure. -/
theorem proved :
    PolishSpacesRowMUA3x030NotPathConnectedAndBihomogeneousAndNotAdmitsTopoloH4BAB66 :=
  ⟨(ℕ → unitInterval) × ℕ, inferInstance,
    Sweep29FWitnesses.hcNat_not_admitsTopologicalGroupStructure,
    Sweep29FWitnesses.hcNat_bihomogeneous,
    inferInstance,
    Sweep29FWitnesses.hcNat_not_pathPreconnected,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5383

end
end _Consolidated_043

-- Source: TbeOp5397.lean
section _Consolidated_044

/-!
# TBE-OP-5397: the real line times the Hilbert cube as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA4x045PathConnectedAndNotFixedPointPropertyAndLocallyComH84B380`:
there is a completely metrizable separable space that is path connected, not fixed-point property,
locally compact, not finite-dimensional.

The witness is `ℝ × Q`, the product of the real line with the Hilbert cube `Q = [0, 1]^ℕ`. It
is Polish, locally compact, and contractible, hence path connected. It lacks the fixed-point
property (a translation of the first factor has no fixed point), and it is neither
finite-dimensional nor countable-dimensional, since it contains closed copies of the Hilbert cube,
which is not weakly infinite-dimensional. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5397

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5397 holds: the product of the real line with the Hilbert cube is a completely metrizable
separable space that is path connected, not fixed-point property, locally compact, not
finite-dimensional. -/
theorem proved :
    PolishSpacesRowMUA4x045PathConnectedAndNotFixedPointPropertyAndLocallyComH84B380 :=
  ⟨ℝ × (ℕ → unitInterval), inferInstance,
    inferInstance,
    Sweep29FWitnesses.realHc_not_finiteDimensional,
    Sweep29FWitnesses.realHc_not_fixedPointProperty,
    inferInstance,
    Sweep29FWitnesses.realHc_pathPreconnected,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5397

end
end _Consolidated_044

-- Source: TbeOp5399.lean
section _Consolidated_045

/-!
# TBE-OP-5399: countably many disjoint Hilbert cubes as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA3x047NotCompactAndHomogeneousAndNotAdmitsTopologicalGroH0BF429`:
there is a completely metrizable separable space that is not compact, homogeneous, not admits a
topological group structure.

The witness is `Q × ℕ`, countably many disjoint copies of the Hilbert cube `Q = [0, 1]^ℕ`.
It is Polish, bihomogeneous (a product of bihomogeneous spaces) and hence homogeneous, neither
compact nor connected (nor path connected). It admits no topological group structure: in a
topological group the connected component of the identity is a subgroup, here a copy of the
Hilbert cube, and a nontrivial topological group cannot have the fixed-point property
(translations move every point), whereas the Hilbert cube has it. A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5399

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5399 holds: the product of the Hilbert cube with the discrete space `ℕ` is a completely
metrizable separable space that is not compact, homogeneous, not admits a topological group
structure. -/
theorem proved :
    PolishSpacesRowMUA3x047NotCompactAndHomogeneousAndNotAdmitsTopologicalGroH0BF429 :=
  ⟨(ℕ → unitInterval) × ℕ, inferInstance,
    Sweep29FWitnesses.hcNat_not_admitsTopologicalGroupStructure,
    Sweep29FWitnesses.hcNat_not_compact,
    inferInstance,
    Sweep29FWitnesses.hcNat_homogeneous,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5399

end
end _Consolidated_045

-- Source: TbeOp5409.lean
section _Consolidated_046

/-!
# TBE-OP-5409: the real line times the Hilbert cube as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA4x057PathConnectedAndNotFixedPointPropertyAndLocallyComH722DF3`:
there is a completely metrizable separable space that is path connected, not fixed-point property,
locally compact, not countable-dimensional.

The witness is `ℝ × Q`, the product of the real line with the Hilbert cube `Q = [0, 1]^ℕ`. It
is Polish, locally compact, and contractible, hence path connected. It lacks the fixed-point
property (a translation of the first factor has no fixed point), and it is neither
finite-dimensional nor countable-dimensional, since it contains closed copies of the Hilbert cube,
which is not weakly infinite-dimensional. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5409

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5409 holds: the product of the real line with the Hilbert cube is a completely metrizable
separable space that is path connected, not fixed-point property, locally compact, not
countable-dimensional. -/
theorem proved :
    PolishSpacesRowMUA4x057PathConnectedAndNotFixedPointPropertyAndLocallyComH722DF3 :=
  ⟨ℝ × (ℕ → unitInterval), inferInstance,
    inferInstance,
    Sweep29FWitnesses.realHc_not_countableDimensional,
    Sweep29FWitnesses.realHc_not_fixedPointProperty,
    inferInstance,
    Sweep29FWitnesses.realHc_pathPreconnected,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5409

end
end _Consolidated_046

-- Source: TbeOp5415.lean
section _Consolidated_047

/-!
# TBE-OP-5415: countably many disjoint Hilbert cubes as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA3x063NotCompactAndBihomogeneousAndNotAdmitsTopologicalGH45FE3B`:
there is a completely metrizable separable space that is not compact, bihomogeneous, not admits a
topological group structure.

The witness is `Q × ℕ`, countably many disjoint copies of the Hilbert cube `Q = [0, 1]^ℕ`.
It is Polish, bihomogeneous (a product of bihomogeneous spaces) and hence homogeneous, neither
compact nor connected (nor path connected). It admits no topological group structure: in a
topological group the connected component of the identity is a subgroup, here a copy of the
Hilbert cube, and a nontrivial topological group cannot have the fixed-point property
(translations move every point), whereas the Hilbert cube has it. A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5415

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5415 holds: the product of the Hilbert cube with the discrete space `ℕ` is a completely
metrizable separable space that is not compact, bihomogeneous, not admits a topological group
structure. -/
theorem proved :
    PolishSpacesRowMUA3x063NotCompactAndBihomogeneousAndNotAdmitsTopologicalGH45FE3B :=
  ⟨(ℕ → unitInterval) × ℕ, inferInstance,
    Sweep29FWitnesses.hcNat_not_admitsTopologicalGroupStructure,
    Sweep29FWitnesses.hcNat_bihomogeneous,
    Sweep29FWitnesses.hcNat_not_compact,
    inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5415

end
end _Consolidated_047

-- Source: TbeOp5423.lean
section _Consolidated_048

/-!
# TBE-OP-5423: two disjoint Hilbert cubes as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA3x071NotConnectedAndBihomogeneousAndNotCountableDimensional`: there
is a completely metrizable separable space that is not connected, bihomogeneous, not
countable-dimensional.

The witness is `Q × {0, 1}`, two disjoint copies of the Hilbert cube `Q = [0, 1]^ℕ`. It is
compact metrizable and bihomogeneous (a product of bihomogeneous spaces: the Hilbert cube is
bihomogeneous, and the two-point group is), it is disconnected, and it is not
countable-dimensional (the Hilbert cube is not weakly infinite-dimensional, hence not
countable-dimensional, and it embeds in the product). A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5423

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5423 holds: the product of the Hilbert cube with a two-point space is a completely
metrizable separable space that is not connected, bihomogeneous, not countable-dimensional. -/
theorem proved :
    PolishSpacesRowMUA3x071NotConnectedAndBihomogeneousAndNotCountableDimensional :=
  ⟨(ℕ → unitInterval) × Bool, inferInstance,
    Sweep29FWitnesses.hcBool_bihomogeneous,
    inferInstance,
    Sweep29FWitnesses.hcBool_not_preconnected,
    Sweep29FWitnesses.hcBool_not_countableDimensional,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5423

end
end _Consolidated_048

-- Source: TbeOp5436.lean
section _Consolidated_049

/-!
# TBE-OP-5436: countably many disjoint Hilbert cubes as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA3x084NotConnectedAndHomogeneousAndNotAdmitsTopologicalGH10236B`:
there is a completely metrizable separable space that is not connected, homogeneous, not admits a
topological group structure.

The witness is `Q × ℕ`, countably many disjoint copies of the Hilbert cube `Q = [0, 1]^ℕ`.
It is Polish, bihomogeneous (a product of bihomogeneous spaces) and hence homogeneous, neither
compact nor connected (nor path connected). It admits no topological group structure: in a
topological group the connected component of the identity is a subgroup, here a copy of the
Hilbert cube, and a nontrivial topological group cannot have the fixed-point property
(translations move every point), whereas the Hilbert cube has it. A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5436

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5436 holds: the product of the Hilbert cube with the discrete space `ℕ` is a completely
metrizable separable space that is not connected, homogeneous, not admits a topological group
structure. -/
theorem proved :
    PolishSpacesRowMUA3x084NotConnectedAndHomogeneousAndNotAdmitsTopologicalGH10236B :=
  ⟨(ℕ → unitInterval) × ℕ, inferInstance,
    Sweep29FWitnesses.hcNat_not_admitsTopologicalGroupStructure,
    inferInstance,
    Sweep29FWitnesses.hcNat_not_preconnected,
    Sweep29FWitnesses.hcNat_homogeneous,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5436

end
end _Consolidated_049

-- Source: TbeOp5494.lean
section _Consolidated_050

/-!
# TBE-OP-5494: disjoint cubes plus a Cantor set as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA6x143NotLocallyConnectedAndNotCompactAndLocallyCompactAHE5AC4C`:
there is a completely metrizable separable space that is not locally connected, not compact, locally
compact, not has an isolated point, not finite-dimensional, countable-dimensional.

The witness is the topological sum of `DisjointCubes`, the disjoint union of the cubes
`[0, 1]^n` (`n ≥ 1`), with the Cantor set. It is Polish and locally compact, not compact, has no
isolated point, is not locally connected (the Cantor set is not), is countable-dimensional and
hence weakly infinite-dimensional, and is not finite-dimensional (it contains closed copies of every
cube). A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5494

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5494 holds: the sum of the disjoint union of the cubes `[0, 1]^n` with the Cantor set is
a completely metrizable separable space that is not locally connected, not compact, locally compact,
not has an isolated point, not finite-dimensional, countable-dimensional. -/
theorem proved :
    PolishSpacesRowMUA6x143NotLocallyConnectedAndNotCompactAndLocallyCompactAHE5AC4C :=
  ⟨DisjointCubes ⊕ (ℕ → Bool), inferInstance,
    Sweep29FWitnesses.cubesCantor_not_compact,
    Sweep29FWitnesses.cubesCantor_completelyMetrizable,
    Sweep29FWitnesses.cubesCantor_countableDimensional,
    Sweep29FWitnesses.cubesCantor_not_finiteDimensional,
    Sweep29FWitnesses.cubesCantor_not_hasIsolatedPoint,
    Sweep29FWitnesses.cubesCantor_locallyCompact,
    Sweep29FWitnesses.cubesCantor_not_locallyConnected,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5494

end
end _Consolidated_050

-- Source: TbeOp5500.lean
section _Consolidated_051

/-!
# TBE-OP-5500: disjoint cubes times Baire space as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA3x149NowhereLocallyCompactAndNotFiniteDimensionalAndCouHD7F2FC`:
there is a completely metrizable separable space that is nowhere locally compact, not
finite-dimensional, countable-dimensional.

The witness is the product of `DisjointCubes`, the disjoint union of the cubes `[0, 1]^n`
(`n ≥ 1`), with Baire space `ℕ^ℕ`. It is Polish, countable-dimensional (a product of
countable-dimensional spaces), not finite-dimensional (it contains closed copies of every cube), and
nowhere locally compact (Baire space is). A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5500

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5500 holds: the product of the disjoint union of the cubes `[0, 1]^n` with Baire space is
a completely metrizable separable space that is nowhere locally compact, not finite-dimensional,
countable-dimensional. -/
theorem proved :
    PolishSpacesRowMUA3x149NowhereLocallyCompactAndNotFiniteDimensionalAndCouHD7F2FC :=
  ⟨DisjointCubes × (ℕ → ℕ), inferInstance,
    Sweep29FWitnesses.cubesBaire_completelyMetrizable,
    Sweep29FWitnesses.cubesBaire_countableDimensional,
    Sweep29FWitnesses.cubesBaire_not_finiteDimensional,
    Sweep29FWitnesses.cubesBaire_nowhereLocallyCompact,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5500

end
end _Consolidated_051

-- Source: TbeOp5517.lean
section _Consolidated_052

/-!
# TBE-OP-5517: disjoint cubes plus a Cantor set as a Polish witness

We prove
`FrontierMined.PolishSpacesRowMUA6x167NotLocallyConnectedAndNotCompactAndLocallyCompactAH504CC8`:
there is a completely metrizable separable space that is not locally connected, not compact, locally
compact, not has an isolated point, not finite-dimensional, weakly infinite-dimensional.

The witness is the topological sum of `DisjointCubes`, the disjoint union of the cubes
`[0, 1]^n` (`n ≥ 1`), with the Cantor set. It is Polish and locally compact, not compact, has no
isolated point, is not locally connected (the Cantor set is not), is countable-dimensional and
hence weakly infinite-dimensional, and is not finite-dimensional (it contains closed copies of every
cube). A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5517

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5517 holds: the sum of the disjoint union of the cubes `[0, 1]^n` with the Cantor set is
a completely metrizable separable space that is not locally connected, not compact, locally compact,
not has an isolated point, not finite-dimensional, weakly infinite-dimensional. -/
theorem proved :
    PolishSpacesRowMUA6x167NotLocallyConnectedAndNotCompactAndLocallyCompactAH504CC8 :=
  ⟨DisjointCubes ⊕ (ℕ → Bool), inferInstance,
    Sweep29FWitnesses.cubesCantor_not_compact,
    Sweep29FWitnesses.cubesCantor_completelyMetrizable,
    Sweep29FWitnesses.cubesCantor_not_finiteDimensional,
    Sweep29FWitnesses.cubesCantor_not_hasIsolatedPoint,
    Sweep29FWitnesses.cubesCantor_locallyCompact,
    Sweep29FWitnesses.cubesCantor_not_locallyConnected,
    inferInstance,
    Sweep29FWitnesses.cubesCantor_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5517

end
end _Consolidated_052

-- Source: TbeOp5356.lean
section _Consolidated_053

/-!
# TBE-OP-5356: the uniform cone over the compactified disjoint cubes

We prove `PolishSpacesRowMUA3x001ConnectedAndNotFiniteDimensionalAndWeaklyInfiniteDHBB8CAF` (in
`FrontierMined`). The witness is `UniformCone CompactCubes`, the uniform-height cone over the
one-point compactification of the disjoint union of the cubes `[0, 1]^n` (`n ≥ 1`). It is compact
metrizable (hence Polish), contractible (hence path connected and connected),
countable-dimensional (hence weakly infinite-dimensional), and not finite-dimensional (it contains
`CompactCubes` as a closed subspace). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5356

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5356 holds: the uniform cone over the compactified disjoint cubes realizes the
row. -/
theorem proved :
    PolishSpacesRowMUA3x001ConnectedAndNotFiniteDimensionalAndWeaklyInfiniteDHBB8CAF :=
  ⟨UniformCone CompactCubes,
    inferInstance,
    Sweep30F1Witnesses.coneCubes_completelyMetrizable,
    Sweep30F1Witnesses.coneCubes_preconnected,
    Sweep30F1Witnesses.coneCubes_not_finiteDimensional,
    Sweep30F1Witnesses.coneCubes_separable,
    Sweep30F1Witnesses.coneCubes_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5356

end
end _Consolidated_053

-- Source: TbeOp5357.lean
section _Consolidated_054

/-!
# TBE-OP-5357: the square of the pseudo-arc

We prove `PolishSpacesRowMUA3x002TotallyPathDisconnectedAndNotDimAtMostOneAndWeaklyH14E460` (in
`FrontierMined`). The witness is `PA × PA`, the Cartesian square of the pseudo-arc. It is compact
metrizable (hence Polish), totally path-disconnected (product of totally path-disconnected
spaces), countable-dimensional (hence weakly infinite-dimensional, as a product of two `dim ≤ 1`
spaces), and has covering dimension greater than one (proved via `ε`-maps to the square and
Brouwer's fixed-point theorem). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5357

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5357 holds: the square of the pseudo-arc realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x002TotallyPathDisconnectedAndNotDimAtMostOneAndWeaklyH14E460 :=
  ⟨Sweep30F1Witnesses.PA × Sweep30F1Witnesses.PA,
    inferInstance,
    inferInstance,
    Sweep30F1Witnesses.paSq_not_dimAtMostOne,
    inferInstance,
    Sweep30F1Witnesses.paSq_totallyPathDisconnected,
    Sweep30F1Witnesses.paSq_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5357

end
end _Consolidated_054

-- Source: TbeOp5358.lean
section _Consolidated_055

/-!
# TBE-OP-5358: the uniform cone over the compactified disjoint cubes

We prove `PolishSpacesRowMUA3x003PathConnectedAndNotFiniteDimensionalAndWeaklyInfinHAC314C` (in
`FrontierMined`). The witness is `UniformCone CompactCubes`, the uniform-height cone over the
one-point compactification of the disjoint union of the cubes `[0, 1]^n` (`n ≥ 1`). It is compact
metrizable (hence Polish), contractible (hence path connected and connected),
countable-dimensional (hence weakly infinite-dimensional), and not finite-dimensional (it contains
`CompactCubes` as a closed subspace). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5358

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5358 holds: the uniform cone over the compactified disjoint cubes realizes the
row. -/
theorem proved :
    PolishSpacesRowMUA3x003PathConnectedAndNotFiniteDimensionalAndWeaklyInfinHAC314C :=
  ⟨UniformCone CompactCubes,
    inferInstance,
    Sweep30F1Witnesses.coneCubes_completelyMetrizable,
    Sweep30F1Witnesses.coneCubes_not_finiteDimensional,
    Sweep30F1Witnesses.coneCubes_pathPreconnected,
    Sweep30F1Witnesses.coneCubes_separable,
    Sweep30F1Witnesses.coneCubes_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5358

end
end _Consolidated_055

-- Source: TbeOp5359.lean
section _Consolidated_056

/-!
# TBE-OP-5359: the square of the pseudo-arc

We prove `PolishSpacesRowMUA3x004TotallyPathDisconnectedAndNotDimAtMostOneAndCountaHD5B607` (in
`FrontierMined`). The witness is `PA × PA`, the Cartesian square of the pseudo-arc. It is compact
metrizable (hence Polish), totally path-disconnected (product of totally path-disconnected
spaces), countable-dimensional (hence weakly infinite-dimensional, as a product of two `dim ≤ 1`
spaces), and has covering dimension greater than one (proved via `ε`-maps to the square and
Brouwer's fixed-point theorem). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5359

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5359 holds: the square of the pseudo-arc realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x004TotallyPathDisconnectedAndNotDimAtMostOneAndCountaHD5B607 :=
  ⟨Sweep30F1Witnesses.PA × Sweep30F1Witnesses.PA,
    inferInstance,
    inferInstance,
    Sweep30F1Witnesses.paSq_countableDimensional,
    Sweep30F1Witnesses.paSq_not_dimAtMostOne,
    inferInstance,
    Sweep30F1Witnesses.paSq_totallyPathDisconnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5359

end
end _Consolidated_056

-- Source: TbeOp5360.lean
section _Consolidated_057

/-!
# TBE-OP-5360: the complete Q-branching metric tree

We prove `PolishSpacesRowMUA3x005NotPunctiformAndHasCountableDispersionSetAndNowherHA347E9` (in
`FrontierMined`). The witness is `OpenProblemFrontierSpaces.CompleteQBranchingTree`, the complete
`ℚ`-branching metric tree. It is Polish, nowhere locally compact, not punctiform (it contains the
root edge `[0, 1]`), and has a countable dispersion set (removing all rational points along all
finite edges leaves a zero-dimensional space). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5360

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5360 holds: the complete Q-branching metric tree realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x005NotPunctiformAndHasCountableDispersionSetAndNowherHA347E9 :=
  ⟨OpenProblemFrontierSpaces.CompleteQBranchingTree,
    inferInstance,
    inferInstance,
    Sweep30F1Witnesses.qTree_hasCountableDispersionSet,
    OpenProblemFrontierSpaces.completeQBranchingTree_nowhereLocallyCompact,
    Sweep30F1Witnesses.qTree_not_punctiform,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5360

end
end _Consolidated_057

-- Source: TbeOp5361.lean
section _Consolidated_058

/-!
# TBE-OP-5361: a rigid nowhere locally compact Polish space

We prove `PolishSpacesRowMUA3x006NotLocallyConnectedAndNotContractibleAndRigid` (in
`FrontierMined`). The witness is `Spaces.RigidNowhereLocallyCompactPolish.Space`, the punctured
product of Baire space with the rigid dendrite. It is Polish, rigid, nowhere locally compact
(hence not locally compact), disconnected (hence neither contractible nor having the fixed-point
property), not locally connected (each connected component lies inside a vertical fiber with empty
interior), and weakly infinite-dimensional (it embeds in `(ℕ → ℕ) × RigidDendrite`, which is
countable-dimensional). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5361

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5361 holds: a rigid nowhere locally compact Polish space realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x006NotLocallyConnectedAndNotContractibleAndRigid :=
  ⟨Spaces.RigidNowhereLocallyCompactPolish.Space,
    inferInstance,
    Spaces.RigidNowhereLocallyCompactPolish.isCompletelyMetrizableSpace,
    Sweep30F1Witnesses.rnlcp_not_contractible,
    Sweep30F1Witnesses.rnlcp_not_locallyConnected,
    Spaces.RigidNowhereLocallyCompactPolish.rigidSpace,
    Spaces.RigidNowhereLocallyCompactPolish.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5361

end
end _Consolidated_058

-- Source: TbeOp5365.lean
section _Consolidated_059

/-!
# TBE-OP-5365: a rigid nowhere locally compact Polish space

We prove `PolishSpacesRowMUA3x010NotLocallyConnectedAndNotFixedPointPropertyAndRigid` (in
`FrontierMined`). The witness is `Spaces.RigidNowhereLocallyCompactPolish.Space`, the punctured
product of Baire space with the rigid dendrite. It is Polish, rigid, nowhere locally compact
(hence not locally compact), disconnected (hence neither contractible nor having the fixed-point
property), not locally connected (each connected component lies inside a vertical fiber with empty
interior), and weakly infinite-dimensional (it embeds in `(ℕ → ℕ) × RigidDendrite`, which is
countable-dimensional). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5365

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5365 holds: a rigid nowhere locally compact Polish space realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x010NotLocallyConnectedAndNotFixedPointPropertyAndRigid :=
  ⟨Spaces.RigidNowhereLocallyCompactPolish.Space,
    inferInstance,
    Spaces.RigidNowhereLocallyCompactPolish.isCompletelyMetrizableSpace,
    Sweep30F1Witnesses.rnlcp_not_fpp,
    Sweep30F1Witnesses.rnlcp_not_locallyConnected,
    Spaces.RigidNowhereLocallyCompactPolish.rigidSpace,
    Spaces.RigidNowhereLocallyCompactPolish.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5365

end
end _Consolidated_059

-- Source: TbeOp5366.lean
section _Consolidated_060

/-!
# TBE-OP-5366: the dyadic-coordinate subgroup of l2

We prove `PolishSpacesRowMUA3x011TotallyPathDisconnectedAndNotZeroDimensionalAndBihH6A04AE` (in
`FrontierMined`). The witness is `DyadicL2Group`, the closed additive subgroup of `ℓ²` consisting
of sequences with `n`-th coordinate in `(1 / 2^n) ℤ`. It is a separable complete topological group
(hence Polish and bihomogeneous), totally disconnected (hence totally path-disconnected), and not
zero-dimensional (every clopen neighborhood of the origin contains points of norm at least `1/2`,
by the Erdős-type inductive construction). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5366

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5366 holds: the dyadic-coordinate subgroup of l2 realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x011TotallyPathDisconnectedAndNotZeroDimensionalAndBihH6A04AE :=
  ⟨Sweep30F1Witnesses.DyadicL2Group,
    inferInstance,
    Sweep30F1Witnesses.dyadicL2_bihomogeneous,
    Sweep30F1Witnesses.dyadicL2_completelyMetrizable,
    Sweep30F1Witnesses.dyadicL2_separable,
    Sweep30F1Witnesses.dyadicL2_totallyPathDisconnected,
    Sweep30F1Witnesses.dyadicL2_not_zeroDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5366

end
end _Consolidated_060

-- Source: TbeOp5367.lean
section _Consolidated_061

/-!
# TBE-OP-5367: a Polish dispersion-point space containing RSWSpace

We prove `PolishSpacesRowMUA3x012HasCountableDispersionSetAndNotHasIsolatedPointAndH32937D` (in
`FrontierMined`). The witness is `HighDimDispersion`, obtained by collapsing `T × RSWSpace` to a
point in `ClopenTransversalSeed.Space × RSWSpace` with the shortcut metric. It is Polish, has a
dispersion point (hence is biconnected, has a countable dispersion set, and has no isolated
points), and contains `RSWSpace` as a closed slice (hence is neither finite-dimensional nor
countable-dimensional). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5367

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5367 holds: a Polish dispersion-point space containing RSWSpace realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x012HasCountableDispersionSetAndNotHasIsolatedPointAndH32937D :=
  ⟨Sweep30F1Witnesses.HighDimDispersion,
    inferInstance,
    Sweep30F1Witnesses.hdd_completelyMetrizable,
    Sweep30F1Witnesses.hdd_not_finiteDimensional,
    Sweep30F1Witnesses.hdd_hasCountableDispersionSet,
    Sweep30F1Witnesses.hdd_not_hasIsolatedPoint,
    Sweep30F1Witnesses.hdd_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5367

end
end _Consolidated_061

-- Source: TbeOp5376.lean
section _Consolidated_062

/-!
# TBE-OP-5376: the countable metric hedgehog

We prove `PolishSpacesRowMUA3x021LocallyConnectedAndHasCountableDispersionSetAndNotHA047A4` (in
`FrontierMined`). The witness is `Spaces.CountableMetricHedgehog.Hedgehog`, the countable metric
hedgehog in `ℓ¹`. It is Polish, locally connected, non-compact, not locally compact (every ball
around the origin contains a discrete sequence on distinct spines), contractible (by radial
scaling to the origin) and hence path connected, has the fixed-point property, and has a countable
dispersion set (the origin together with all rational points on the spines). A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5376

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5376 holds: the countable metric hedgehog realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x021LocallyConnectedAndHasCountableDispersionSetAndNotHA047A4 :=
  ⟨Spaces.CountableMetricHedgehog.Hedgehog,
    inferInstance,
    Spaces.CountableMetricHedgehog.isCompletelyMetrizableSpace,
    Sweep30F1Witnesses.hedgehog_hasCountableDispersionSet,
    Sweep30F1Witnesses.hedgehog_not_locallyCompact,
    Spaces.CountableMetricHedgehog.locallyConnected,
    Spaces.CountableMetricHedgehog.separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5376

end
end _Consolidated_062

-- Source: TbeOp5377.lean
section _Consolidated_063

/-!
# TBE-OP-5377: the disjoint union of Euclidean spaces R^(n+1)

We prove `PolishSpacesRowMUA3x022CountableDenseHomogeneousAndNotFiniteDimensionalAnH0708CE` (in
`FrontierMined`). The witness is `SigmaEuclid`, the countable disjoint union of the Euclidean
spaces `ℝ^(n + 1)` (`n ∈ ℕ`). It is Polish, countable dense homogeneous (each summand is countable
dense homogeneous and open), countable-dimensional (hence weakly infinite-dimensional), and not
finite-dimensional (the `n`-th summand has covering dimension `n + 1`). A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5377

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5377 holds: the disjoint union of Euclidean spaces R^(n+1) realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x022CountableDenseHomogeneousAndNotFiniteDimensionalAnH0708CE :=
  ⟨Sweep30F1Witnesses.SigmaEuclid,
    inferInstance,
    Sweep30F1Witnesses.sigmaEuclid_completelyMetrizable,
    Sweep30F1Witnesses.sigmaEuclid_cdh,
    Sweep30F1Witnesses.sigmaEuclid_not_finiteDimensional,
    Sweep30F1Witnesses.sigmaEuclid_separable,
    Sweep30F1Witnesses.sigmaEuclid_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5377

end
end _Consolidated_063

-- Source: TbeOp5379.lean
section _Consolidated_064

/-!
# TBE-OP-5379: Pol compactum with shrinking intervals attached at a dense sequence

We prove `PolishSpacesRowMUA3x026NotHasIsolatedPointAndNotCountableDimensionalAndWeH1A47B8` (in
`FrontierMined`). The witness is `PolNoIso`, obtained from Pol's weakly infinite-dimensional
non-countable-dimensional compactum by attaching shrinking unit intervals at a countable dense
sequence. It is compact metrizable (hence Polish), has no isolated points, is not
countable-dimensional (it contains `PolCompactum` as a closed subspace), and is weakly
infinite-dimensional (as a countable union of closed weakly infinite-dimensional subspaces). A
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5379

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5379 holds: Pol compactum with shrinking intervals attached at a dense sequence
realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x026NotHasIsolatedPointAndNotCountableDimensionalAndWeH1A47B8 :=
  ⟨Sweep30F1Witnesses.PolNoIso,
    inferInstance,
    Sweep30F1Witnesses.polNoIso_completelyMetrizable,
    Sweep30F1Witnesses.polNoIso_not_countableDimensional,
    Sweep30F1Witnesses.polNoIso_not_hasIsolatedPoint,
    Sweep30F1Witnesses.polNoIso_separable,
    Sweep30F1Witnesses.polNoIso_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5379

end
end _Consolidated_064

-- Source: TbeOp5381.lean
section _Consolidated_065

/-!
# TBE-OP-5381: a rigid nowhere locally compact Polish space

We prove `PolishSpacesRowMUA3x028NotLocallyCompactAndRigidAndWeaklyInfiniteDimensional` (in
`FrontierMined`). The witness is `Spaces.RigidNowhereLocallyCompactPolish.Space`, the punctured
product of Baire space with the rigid dendrite. It is Polish, rigid, nowhere locally compact
(hence not locally compact), disconnected (hence neither contractible nor having the fixed-point
property), not locally connected (each connected component lies inside a vertical fiber with empty
interior), and weakly infinite-dimensional (it embeds in `(ℕ → ℕ) × RigidDendrite`, which is
countable-dimensional). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5381

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5381 holds: a rigid nowhere locally compact Polish space realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x028NotLocallyCompactAndRigidAndWeaklyInfiniteDimensional :=
  ⟨Spaces.RigidNowhereLocallyCompactPolish.Space,
    inferInstance,
    Spaces.RigidNowhereLocallyCompactPolish.isCompletelyMetrizableSpace,
    Sweep30F1Witnesses.rnlcp_not_locallyCompact,
    Spaces.RigidNowhereLocallyCompactPolish.rigidSpace,
    Spaces.RigidNowhereLocallyCompactPolish.separableSpace,
    Sweep30F1Witnesses.rnlcp_weaklyInfiniteDimensional⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5381

end
end _Consolidated_065

-- Source: TbeOp5384.lean
section _Consolidated_066

/-!
# TBE-OP-5384: a Polish dispersion-point space containing RSWSpace

We prove `PolishSpacesRowMUA2x031BiconnectedAndNotFiniteDimensional` (in `FrontierMined`). The
witness is `HighDimDispersion`, obtained by collapsing `T × RSWSpace` to a point in
`ClopenTransversalSeed.Space × RSWSpace` with the shortcut metric. It is Polish, has a dispersion
point (hence is biconnected, has a countable dispersion set, and has no isolated points), and
contains `RSWSpace` as a closed slice (hence is neither finite-dimensional nor
countable-dimensional). A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5384

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5384 holds: a Polish dispersion-point space containing RSWSpace realizes the row. -/
theorem proved :
    PolishSpacesRowMUA2x031BiconnectedAndNotFiniteDimensional :=
  ⟨Sweep30F1Witnesses.HighDimDispersion,
    inferInstance,
    Sweep30F1Witnesses.hdd_biconnected,
    Sweep30F1Witnesses.hdd_completelyMetrizable,
    Sweep30F1Witnesses.hdd_not_finiteDimensional,
    Sweep30F1Witnesses.hdd_separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5384

end
end _Consolidated_066

-- Source: TbeOp5387.lean
section _Consolidated_067

/-!
# TBE-OP-5387: the countable metric hedgehog

We prove `PolishSpacesRowMUA3x034PathConnectedAndHasCountableDispersionSetAndNotLocHC7D2E9` (in
`FrontierMined`). The witness is `Spaces.CountableMetricHedgehog.Hedgehog`, the countable metric
hedgehog in `ℓ¹`. It is Polish, locally connected, non-compact, not locally compact (every ball
around the origin contains a discrete sequence on distinct spines), contractible (by radial
scaling to the origin) and hence path connected, has the fixed-point property, and has a countable
dispersion set (the origin together with all rational points on the spines). A short argument; not
claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5387

open TopologyByExample TopologyByExample.OpenProblems FrontierMined

/-- TBE-OP-5387 holds: the countable metric hedgehog realizes the row. -/
theorem proved :
    PolishSpacesRowMUA3x034PathConnectedAndHasCountableDispersionSetAndNotLocHC7D2E9 :=
  ⟨Spaces.CountableMetricHedgehog.Hedgehog,
    inferInstance,
    Spaces.CountableMetricHedgehog.isCompletelyMetrizableSpace,
    Sweep30F1Witnesses.hedgehog_hasCountableDispersionSet,
    Sweep30F1Witnesses.hedgehog_not_locallyCompact,
    Sweep30F1Witnesses.hedgehog_pathPreconnected,
    Spaces.CountableMetricHedgehog.separable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5387

end
end _Consolidated_067
