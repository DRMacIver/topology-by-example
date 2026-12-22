/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Data.Rat.Encodable
public import Mathlib.Order.Filter.Cocardinal
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Compactness.LocallyFinite
public import TopologyByExample.Axioms.Independence.SmallPowerAboveContinuum
public import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SparseTwin002
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.HalfDouble
public import TopologyByExample.Spaces.ArcConnectedPSpace
public import TopologyByExample.Spaces.BetaNatFork
public import TopologyByExample.Spaces.BetaRealExt
public import TopologyByExample.Spaces.BoundedHedgehog
public import TopologyByExample.Spaces.SparseTwin017
public import TopologyByExample.Spaces.CantorDoubledFinitePoints
public import TopologyByExample.Spaces.CantorPlusCofinitePoint
public import TopologyByExample.Spaces.ErdosInfinity
public import TopologyByExample.Spaces.CantorWithFiniteSets
public import TopologyByExample.Spaces.CocountableLeafSpace
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Spaces.CofiniteTrace
public import TopologyByExample.Spaces.TripledUltrafilter
public import TopologyByExample.Spaces.CosetNoetherian
public import TopologyByExample.Spaces.SparseTwin015
public import TopologyByExample.Spaces.SparseTwin048
public import TopologyByExample.Spaces.SparseTwin021
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubledZeroLine
public import TopologyByExample.Spaces.SparseTwin046
public import TopologyByExample.Spaces.SparseTwin009
public import TopologyByExample.Spaces.HairyInterval
public import TopologyByExample.Spaces.SparseTwin035
public import TopologyByExample.Spaces.KleinBottleCDH
public import TopologyByExample.Spaces.SparseTwin042
public import TopologyByExample.Spaces.KnasterKuratowskiSheets
import TopologyByExample.Spaces.NovakTightness
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaTwoCountablyClosedBounded
public import TopologyByExample.Spaces.PuncturedOrdinalCone
public import TopologyByExample.Spaces.SparseTwin053
public import TopologyByExample.Spaces.UltrafilterLimitFan
public import TopologyByExample.Spaces.OpenDenseRigid
public import TopologyByExample.Spaces.RealDirectSum
import TopologyByExample.Spaces.RigidBouquetPlane
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.UltrafilterLayers
public import TopologyByExample.Theorems.AlexandrovDSpaceScattered
public import TopologyByExample.Theorems.SparseTwin014
public import TopologyByExample.Theorems.SparseTwin015
public import TopologyByExample.Theorems.SparseTwin024
public import TopologyByExample.Theorems.SparseTwin051
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin021
public import TopologyByExample.Theorems.SparseTwin045
public import TopologyByExample.Theorems.SparseTwin085
public import TopologyByExample.Theorems.TinyBundle020
public import TopologyByExample.Theorems.CompactScatteredAndT1Biconnected
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin060
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.SparseTwin046
import TopologyByExample.Theorems.CofinitePairs
import TopologyByExample.Theorems.CofiniteTopologyHomogeneous
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SparseTwin048
import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.SparseTwin061
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.NotT1BiconnectedNoDispersion
public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin064
import TopologyByExample.Theorems.DuplicateCovering
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FrechetCWBaire
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.SparseTwin086
public import TopologyByExample.Theorems.KCSquareSober
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.SparseTwin070
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.LiphamSeedProfiles
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.SparseTwin074
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.SparseTwin076
public import TopologyByExample.Theorems.SparseTwin077
public import TopologyByExample.Theorems.SparseTwin078
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.SparseTwin084
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PairDensity
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.SparseTwin083
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.ForcingBaseTwin092
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.UpperRayLinearOrder
public import TopologyByExample.Theorems.StoneCechNotCDH
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart03
public import TopologyByExample.Slices.FiniteT0.FixedPointModelsPart02
public import TopologyByExample.Slices.FiniteT0.BundlePart11
import all TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider
public import TopologyByExample.Spaces.NonseparableRigidCW

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard08`

Consolidated from 80 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AntipodalHomotopy.lean
section _Consolidated_001

/-!
# An aspherical space with torsion

Identify antipodes in the space of nonzero real sequences. The punctured product
contracts using the right shift and double covers the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.AntipodalHomotopy

open FrontierMined

/-- The aspherical quotient has fundamental group of order two. -/
theorem op10897 : Curated100Frontier10897 :=
  ⟨AntipodalSequences.Space, inferInstance, AntipodalSequences.aspherical,
    AntipodalSequences.not_torsionFreeFundamentalGroup⟩

end TopologyByExample.OpenProblems.Solutions.AntipodalHomotopy

end
end _Consolidated_001

-- Source: CofiniteWeight.lean
section _Consolidated_002

/-!
# A separable homogeneous space of large weight

The double power set of the reals exceeds the size bound for a T₀ space of
weight at most continuum. Give it the cofinite topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CofiniteWeight

open FrontierMined

/-- The cofinite topology is homogeneous and separable. -/
theorem op10854 : Curated100Frontier10854 :=
  (by
    let X := _root_.CofiniteTopology (Set (Set ℝ))
    have : HasCofiniteTopology X := HasCofiniteTopology.canonical
    exact ⟨X, inferInstance, HasCofiniteTopology.homogeneous, CofiniteTopology.separableSpace,
      fun hw ↦ HasCofiniteTopology.doublePower_card
        (CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum (X := X))⟩)

end TopologyByExample.OpenProblems.Solutions.CofiniteWeight

end
end _Consolidated_002

-- Source: CorsonPaths.lean
section _Consolidated_003


/-!
# Paths in locally connected Corson compacta

Take two points of a connected open set inside a basic cylinder. Retract
onto countably many coordinates containing their supports and the finite
list of coordinates defining the cylinder. The image is compact metrizable
and locally connected, so we can join the two points inside the cylinder.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CorsonPaths

open FrontierMined

private theorem in_range {X Γ : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [LocallyConnectedSpace X]
    {e : X → (Γ → ℝ)} (he : IsEmbedding e)
    {r : X → X} (hr : Continuous r) (A : Set Γ) (ha : A.Countable)
    (hz : ∀ x : X, ∀ i ∉ A, e (r x) i = 0) :
    LocallyPathConnectedSpace (range r) := by
  have : CompactSpace (range r) := isCompact_iff_compactSpace.mp (isCompact_range hr)
  have hf := hr.rangeFactorization
  have : LocallyConnectedSpace (range r) :=
    (hf.isClosedMap.isQuotientMap hf
      rangeFactorization_surjective).isCoinducing.locallyConnectedSpace
  let g := fun z : range r ↦ fun i : A ↦ e z.val i.val
  have hg : Continuous g := continuous_pi fun _ ↦ (continuous_apply _).comp
    (he.continuous.comp continuous_subtypeVal)
  have hi : Function.Injective g := by
    rintro ⟨_,x,rfl⟩ ⟨_,y,rfl⟩ h
    apply Subtype.ext
    apply he.injective
    ext i
    by_cases hai : i ∈ A
    · exact congrFun h ⟨i,hai⟩
    exact (hz x i hai).trans (hz y i hai).symm
  have : Countable A := ha
  have := (hg.isClosedEmbedding hi).IsCompletelyMetrizableSpace
  exact locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected

private theorem join {X Γ : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [LocallyConnectedSpace X]
    {e : X → (Γ → ℝ)} (he : IsEmbedding e)
    (hs : ∀ x : X, {i | e x i ≠ 0}.Countable)
    (F : Finset Γ) (T : Γ → Set ℝ) {U V : Set X} (ho : IsOpen U)
    (hu : e ⁻¹' ((F : Set Γ).pi T) ⊆ U) (hv : V ⊆ e ⁻¹' ((F : Set Γ).pi T))
    (hc : IsConnected V) {x y : X} (hx : x ∈ V) (hy : y ∈ V) :
    JoinedIn U x y := by
  let B := (F : Set Γ) ∪ {i | e x i ≠ 0} ∪ {i | e y i ≠ 0}
  have hb : B.Countable := (F.countable_toSet.union (hs x)).union (hs y)
  obtain ⟨A,r,ha,hcard,hr,hrin,hout⟩ :=
    CompactHausdorff.corson_retract_exists he hs B
  have ha' : A.Countable := Cardinal.le_aleph0_iff_set_countable.mp
    (hcard.trans (max_le (Cardinal.le_aleph0_iff_set_countable.mpr hb) le_rfl))
  have := in_range he hr A ha' hout
  have fix (z) (hz : {i | e z i ≠ 0} ⊆ B) : r z = z := by
    apply he.injective
    ext i
    by_cases hai : i ∈ A
    · exact hrin z i hai
    exact (hout z i hai).trans (not_not.mp (fun h ↦ hai (ha (hz h)))).symm
  let q := rangeFactorization r
  let W := (Subtype.val ⁻¹' U : Set (range r))
  have hw : IsOpen W := ho.preimage continuous_subtypeVal
  have sub : q '' V ⊆ W := by
    rintro _ ⟨z,hz,rfl⟩
    apply hu
    intro i hi
    change e (r z) i ∈ T i
    rw [hrin _ i (ha (Or.inl (Or.inl hi)))]
    exact hv hz i hi
  have hq : IsConnected (q '' V) := hc.image _ hr.rangeFactorization.continuousOn
  have hx' := mem_image_of_mem q hx
  have hy' := mem_image_of_mem q hy
  have hcomp := hq.isPreconnected.subset_connectedComponentIn hx' sub
  have hp := (hw.connectedComponentIn (x := q x)).isConnected_iff_isPathConnected.mp
    (isConnected_connectedComponentIn_iff.mpr (sub hx'))
  have hpath := (hp.joinedIn _ (hcomp hx') _ (hcomp hy')).map continuous_subtypeVal.continuousOn
  have h : JoinedIn U (r x) (r y) :=
    hpath.mono (image_subset_iff.mpr (connectedComponentIn_subset _ _))
  rwa [fix x (fun _ hi ↦ Or.inl (Or.inr hi)),fix y (fun _ hi ↦ Or.inr hi)] at h

/-- TBE-OP-10839. Every locally connected Corson compactum is locally path connected. -/
public theorem op10839 : ¬Curated100Frontier10839 := by
  rintro ⟨X,t,hc,hl,hn⟩
  obtain ⟨hk,ht,Γ,e,he,hs⟩ := hc.out
  apply hn
  constructor
  intro x
  rw [hasBasis_self]
  intro N hN
  obtain ⟨U,hsub,hu,hx⟩ := mem_nhds_iff.mp hN
  have h := hu.mem_nhds hx
  rw [he.nhds_eq_comap,mem_comap,nhds_pi] at h
  obtain ⟨D,hd,hd'⟩ := h
  obtain ⟨F,T,hT,hF⟩ := Filter.mem_pi'.mp hd
  have hm : e ⁻¹' ((F : Set Γ).pi T) ∈ 𝓝 x :=
    he.continuous.continuousAt.preimage_mem_nhds
      (set_pi_mem_nhds F.finite_toSet fun i _ ↦ hT i)
  obtain ⟨V,hv,ho,hx',hc'⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    hl x _ hm
  refine ⟨pathComponentIn U x,Filter.mem_of_superset (ho.mem_nhds hx') ?_,
    isPathConnected_pathComponentIn hx,pathComponentIn_subset.trans hsub⟩
  intro y hy
  exact join he hs F T hu ((preimage_mono hF).trans hd') hv hc' hx' hy

end TopologyByExample.OpenProblems.Solutions.CorsonPaths

end _Consolidated_003

-- Source: ExploitAudit/CuratedCompactUltrafilter.lean
section _Consolidated_004

/-!
# Curated frontier rows witnessed by Compactified free ultrafilter topology on ℕ

Each row below asks for a space with three listed properties; the space
`TopologyByExample.CompactUltrafilterTopology` has them, by its recorded properties and the
library's implication theorems.

Found by the leaderboard-exploit audit: the row was already witnessed by a space of the library.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUltrafilter

open TopologyByExample.OpenProblems.FrontierMined

theorem derive10892Rule0 (X : Type u) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X]
    [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive10892Rule1 (X : Type u) [TopologicalSpace X] (h1 : ¬(T1Space X))
    [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) :
    Finite X :=
    TopologyByExample.finite_of_not_t1_biconnected_not_dispersion h1 h3
theorem derive10892Rule2 (X : Type u) [TopologicalSpace X] [Finite X] :
    AlexandrovDiscrete X :=
    Finite.toAlexandrovDiscrete
theorem derive10892Rule3 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    FirstCountableTopology X :=
    inferInstance
theorem derive10892 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : ¬(FirstCountableTopology X)) (h2 : ¬(TopologyByExample.HasDispersionPoint X)) (h3 :
    ¬(TopologyByExample.HomogeneousSpace X)) (h4 : LocallyConnectedSpace X) (h5 :
    TopologyByExample.TotallyPathDisconnectedSpace X) :
    (PreirreducibleSpace X) ∧
    (TopologyByExample.TotallyPathDisconnectedSpace X) ∧
    (¬(TopologyByExample.HomogeneousSpace X)) := by
  have h6 : ¬(AlexandrovDiscrete X) := (fun hx ↦ h1 (@derive10892Rule3 X t hx))
  have h7 : ¬(Finite X) := (fun hx ↦ h6 (@derive10892Rule2 X t hx))
  have h8 : T1Space X := Classical.byContradiction (fun hx ↦ h7 (@derive10892Rule1 X t hx h0 h2))
  have h9 : PreirreducibleSpace X := (@derive10892Rule0 X t h8 h4 h0)
  exact ⟨h9, h5, h3⟩

/-- TBE-OP-10892: witnessed by Compactified free ultrafilter topology on ℕ (content space
`compact-ultrafilter-topology`). -/
theorem op10892 : Curated100Frontier10892 :=
  ⟨TopologyByExample.CompactUltrafilterTopology, inferInstance,
    derive10892 TopologyByExample.CompactUltrafilterTopology
        TopologyByExample.CompactUltrafilterTopology.biconnectedSpace
        TopologyByExample.LiphamSpaces.compactUltrafilter_not_firstCountable
        TopologyByExample.CompactUltrafilterTopology.not_hasDispersionPoint
        TopologyByExample.LiphamSpaces.compactUltrafilter_not_homogeneous
        TopologyByExample.CompactUltrafilterTopology.locallyConnectedSpace
        TopologyByExample.CompactUltrafilterTopology.totallyPathDisconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedCompactUltrafilter

end
end _Consolidated_004

-- Source: NovakDuplicateFrontier.lean
section _Consolidated_005

/-!
# A countably compact anticompact space of weight above the continuum

The Alexandroff duplicate of Novák's space retains countable compactness and
anticompactness. Every dense subset contains the entire isolated outer layer,
whose cardinality is the power set cardinal of the continuum. The weight is
at least the density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.NovakDuplicateFrontier

open Cardinals

/-- TBE-OP-10925 is witnessed by the Alexandroff duplicate of Novák's space. -/
theorem op10925 : FrontierMined.Curated100Frontier10925 := by
  refine ⟨AlexandroffDuplicate NovakSpace.Carrier, inferInstance,
    AlexandroffDuplicate.anticompactSpace_iff.mpr NovakSpace.anticompactSpace,
    AlexandroffDuplicate.countablyCompactSpace_iff.mpr inferInstance, fun hw ↦ ?_⟩
  have h := SmallDensity.duplicate ((density_le_weight _).trans (weight_le_continuum_iff.mpr hw))
  rw [NovakSpace.cardinal_carrier] at h
  exact (Cardinal.cantor _).not_ge h

end TopologyByExample.OpenProblems.Solutions.NovakDuplicateFrontier

end
end _Consolidated_005

-- Source: RigidHomotopy.lean
section _Consolidated_006

/-!
# Rigid spaces with nontrivial homotopy

Attach finite chains of different lengths along a dense sequence in the sum of
a figure-eight and a projective plane. The sum is a retract of the rigid extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RigidHomotopy

open FrontierMined

/-- The projective plane supplies torsion in the fundamental group. -/
theorem op10899 : Curated100Frontier10899 :=
  ⟨RigidBouquetPlane.Space, inferInstance, RigidBouquetPlane.rigid,
    RigidBouquetPlane.not_torsionFree⟩

/-- The figure-eight supplies a nonabelian fundamental group. -/
theorem op10903 : Curated100Frontier10903 :=
  ⟨RigidBouquetPlane.Space, inferInstance, RigidBouquetPlane.rigid,
    RigidBouquetPlane.not_abelian⟩

/-- The projective plane obstructs asphericity. -/
theorem op10906 : Curated100Frontier10906 :=
  ⟨RigidBouquetPlane.Space, inferInstance, RigidBouquetPlane.rigid,
    RigidBouquetPlane.not_aspherical⟩

end TopologyByExample.OpenProblems.Solutions.RigidHomotopy

end
end _Consolidated_006

-- Source: StoneCechLocal.lean
section _Consolidated_007

/-!
# A locally relatively compact example from the Stone–Čech compactification

Use the same witness as for TBE-OP-10208 and Deklan Webster's proof that it
fails countable dense homogeneity. The whole space is a compact open
neighbourhood of each point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.StoneCechLocal

open FrontierMined

/-- The space βℕ is locally relatively compact and sequentially discrete but fails CDH. -/
theorem op10886 : Curated100Frontier10886 :=
  (by
    have : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
    exact ⟨Ultrafilter ℕ, inferInstance, ⟨fun _ ↦ ⟨Set.univ, isOpen_univ, trivial,
      by rw [closure_univ]; exact isCompact_univ⟩⟩,
      SequentiallyDiscreteSpace.of_extremallyDisconnected,
      StoneCechNotCDH.not_countableDenseHomogeneousSpace_ultrafilter⟩)

end TopologyByExample.OpenProblems.Solutions.StoneCechLocal

end
end _Consolidated_007

-- Source: TbeOp10599.lean
section _Consolidated_008

/-!
# TBE-OP-10599

A homogeneous Noetherian space that is not separable.

The witness and lemmas are in `TopologyByExample.CosetNoetherian`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.CosetNoetherian

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10599

/-- Resolution of `TBE-OP-10599`: a homogeneous Noetherian space that is not separable. -/
theorem curated100Frontier10599 : Curated100Frontier10599 :=
  ⟨CS, inferInstance, inferInstance, inferInstance, not_separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10599

end
end _Consolidated_008

-- Source: TbeOp10601.lean
section _Consolidated_009

/-!
# A sequentially compact space with KC square that is not sober (TBE-OP-10601)

The witness and its properties are in `TopologyByExample.Spaces.OmegaTwoCountablyClosedBounded`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Ordinal hiding univ
open Cardinal hiding univ
open TopologyByExample.OmegaTwoCountablyClosedBounded

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10601

/-- Resolution of `TBE-OP-10601`: `ω₂`, with the whole space and the bounded sets closed under
countable suprema as closed sets, has KC square, is sequentially compact, and is not sober. -/
theorem curated100Frontier10601 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10601 :=
  ⟨Space, inferInstance, kcSquare, seqCompactSpace, not_soberSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10601

end
end _Consolidated_009

-- Source: TbeOp10610.lean
section _Consolidated_010

/-!
# Every second countable totally separated space is submetrizable (TBE-OP-10610)

A second countable totally separated space is submetrizable
(`TopologyByExample.SecondCountableTotallySeparated.submetrizableSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10610

/-- `Curated100Frontier10610` is false: every second countable totally separated space is
submetrizable. -/
theorem not_curated100Frontier10610 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10610 := by
  rintro ⟨X, _, _, _, hS⟩
  exact hS SecondCountableTotallySeparated.submetrizableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10610

end
end _Consolidated_010

-- Source: TbeOp10614.lean
section _Consolidated_011

/-!
# Completely regular pseudocompact spaces are Baire spaces (TBE-OP-10614)

A completely regular pseudocompact space is a Baire space
(`TopologyByExample.PseudocompactSpace.baireSpace_of_completelyRegular`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10614

/-- `TBE-OP-10614` has a negative answer: every completely regular pseudocompact space is a Baire
space. -/
theorem not_curated100Frontier10614 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10614 := by
  rintro ⟨X, _, hcr, hp, hb⟩
  exact hb PseudocompactSpace.baireSpace_of_completelyRegular

end TopologyByExample.OpenProblems.Solutions.TbeOp10614

end
end _Consolidated_011

-- Source: TbeOp10617.lean
section _Consolidated_012

/-!
# Finitely supported real sequences (TBE-OP-10617)

The real sequences that vanish from some index on form a linear subspace `X` of the product
`ℝ^ℕ`. With the subspace topology, `X` is metrizable (a subspace of a countable product of
metrizable spaces) and is a real topological vector space, hence contractible and so simply
connected. It is the union of the closed sets `Vₙ` of sequences vanishing from index `n` on, and
each `Vₙ` has empty interior: from any of its points one can move a little in the direction of the
`n`-th unit vector and leave `Vₙ`. So `X` is not a Baire space, and TBE-OP-10617 holds.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10617

/-- The real sequences that vanish from some index on. -/
def finSupp : Submodule ℝ (ℕ → ℝ) where
  carrier := {f | ∃ N : ℕ, ∀ i, N ≤ i → f i = 0}
  zero_mem' := ⟨0, fun _ _ ↦ rfl⟩
  add_mem' := by
    rintro f g ⟨M, hM⟩ ⟨N, hN⟩
    refine ⟨max M N, fun i hi ↦ ?_⟩
    simp only [Pi.add_apply, hM i ((le_max_left _ _).trans hi), hN i ((le_max_right _ _).trans hi),
        add_zero]
  smul_mem' := by
    rintro c f ⟨N, hN⟩
    exact ⟨N, fun i hi ↦ by simp only [Pi.smul_apply, hN i hi, smul_eq_mul, mul_zero]⟩

/-- The `n`-th unit vector lies in `finSupp`. -/
theorem single_mem (n : ℕ) : (Pi.single n 1 : ℕ → ℝ) ∈ finSupp :=
  ⟨n + 1, fun i hi ↦ Pi.single_eq_of_ne (by omega) _⟩

/-- The sequences of `finSupp` vanishing from index `n` on. -/
def layer (n : ℕ) : Set finSupp := {f | ∀ i, n ≤ i → (f : ℕ → ℝ) i = 0}

/-- Each layer is closed. -/
theorem isClosed_layer (n : ℕ) : IsClosed (layer n) := by
  have : layer n = ⋂ i ∈ Ici n, {f : finSupp | (f : ℕ → ℝ) i = 0} := by
    ext f; simp only [layer, mem_ofPred_eq, mem_Ici, mem_iInter]
  rw [this]
  exact isClosed_biInter fun i _ ↦
    isClosed_eq ((continuous_apply i).comp continuous_subtypeVal) continuous_const

/-- Each layer has empty interior. -/
theorem interior_layer (n : ℕ) : interior (layer n) = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun g hg ↦ ?_
  set e : finSupp := ⟨Pi.single n 1, single_mem n⟩
  have hcont : Continuous fun t : ℝ ↦ g + t • e := by fun_prop
  have hmem : interior (layer n) ∈ 𝓝 (g + (0 : ℝ) • e) := by
    rw [zero_smul, add_zero]; exact isOpen_interior.mem_nhds hg
  have hev : ∀ᶠ t : ℝ in 𝓝[≠] 0, g + t • e ∈ interior (layer n) :=
    nhdsWithin_le_nhds (hcont.continuousAt.preimage_mem_nhds hmem)
  obtain ⟨t, ht, ht0⟩ := (hev.and self_mem_nhdsWithin).exists
  have h1 := interior_subset ht n le_rfl
  have h2 := (interior_subset hg : g ∈ layer n) n le_rfl
  simp only [Submodule.coe_add, Submodule.coe_smul, Pi.add_apply, Pi.smul_apply, e,
    Pi.single_eq_same, smul_eq_mul, mul_one, h2, zero_add] at h1
  exact ht0 h1

/-- The layers cover `finSupp`. -/
theorem iUnion_layer : ⋃ n, layer n = univ :=
  eq_univ_of_forall fun f ↦ mem_iUnion.2 f.property

/-- `finSupp` is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace finSupp := by
  intro _
  obtain ⟨n, hn⟩ := nonempty_interior_of_iUnion_of_closed isClosed_layer iUnion_layer
  simp only [interior_layer, Set.not_nonempty_empty] at hn

/-- TBE-OP-10617 holds: there is a metrizable, simply connected space that is not Baire. -/
theorem curated100Frontier10617 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10617 :=
  ⟨finSupp, inferInstance, Topology.IsEmbedding.subtypeVal.metrizableSpace, inferInstance,
    not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10617

end
end _Consolidated_012

-- Source: TbeOp10619.lean
section _Consolidated_013

/-!
# A compact totally disconnected space that is not Baire (TBE-OP-10619)

The witness and its properties are in `TopologyByExample.Spaces.CantorDoubledFinitePoints`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CantorDoubledFinitePoints

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10619

/-- `TBE-OP-10619` has a positive answer. -/
theorem curated100Frontier10619 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10619 := by
  have := compactSpace
  exact ⟨Pt, inferInstance, totallyDisconnectedSpace, inferInstance, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10619

end
end _Consolidated_013

-- Source: TbeOp10620.lean
section _Consolidated_014

/-!
# A space with the fixed-point property that is neither a Baire space nor a d-space (TBE-OP-10620)

`ℚ × ℕ∞` with an apex (`TopologyByExample.FiberApex`) has the fixed-point property and is
neither a Baire space nor a d-space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10620

/-- TBE-OP-10620 holds: a space with the fixed-point property that is neither a Baire space nor
a d-space. -/
theorem curated100Frontier10620 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10620 :=
  ⟨FiberApex, inferInstance, FiberApex.fixedPointProperty, FiberApex.not_baireSpace,
    FiberApex.not_dSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10620

end
end _Consolidated_014

-- Source: TbeOp10625.lean
section _Consolidated_015

/-!
# A rigid locally arc connected space that is not coherent (TBE-OP-10625)

Doubling the vertex of the component of a vertex of the rigid CW-complex
(`TopologyByExample.NonseparableRigidCW`) on the side of one branch
(`TopologyByExample.HalfDouble`) gives a rigid, locally arc connected space that is not coherent.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.HalfDouble

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10625

open NonseparableRigidCW Cardinal

/-- The vertex `root`, as a point of its component. -/
noncomputable def rootPt : RootComponent := ⟨root, mem_connectedComponent⟩

/-- The trace on the component of the branch at `root` with label `i`. -/
noncomputable def side (i : (cellData.label root).out) : Set RootComponent :=
  Subtype.val ⁻¹' cellData.branch root i

/-- The vertex is not in any of its branches. -/
theorem root_notMem_branch (i : (cellData.label root).out) : root ∉ cellData.branch root i :=
  fun h ↦ cellData.branch_not_closed root i
    (insert_eq_of_mem h ▸ cellData.branch_closed_insert root i)

/-- Each branch meets the component of the vertex. -/
theorem side_nonempty (i : (cellData.label root).out) : (side i).Nonempty := by
  obtain ⟨x, hx, hi⟩ := _root_.mem_closure_iff.mp (cellData.mem_closure_branch root i)
    (connectedComponent root) (cellData.component_clopen root).isOpen mem_connectedComponent
  exact ⟨⟨x, hx⟩, hi⟩

/-- Two distinct branches at the vertex satisfy the hypotheses of the construction. -/
theorem hyp {i j : (cellData.label root).out} (hij : i ≠ j) : Hyp rootPt (side i) where
  isOpenA := (cellData.branch_open root i).preimage continuous_subtypeVal
  notMem := root_notMem_branch i
  isClosedHalf := by
    have : insert rootPt (side i) = Subtype.val ⁻¹' insert root (cellData.branch root i) := by
      ext x
      simp only [rootPt, side, mem_insert_iff, Subtype.ext_iff, mem_preimage]
    rw [this]
    exact (cellData.branch_closed_insert root i).preimage continuous_subtypeVal
  complNonempty := by
    obtain ⟨x, hx⟩ := side_nonempty j
    refine ⟨x, ?_⟩
    rintro (h | h)
    · subst h
      exact root_notMem_branch j hx
    · exact Set.disjoint_left.mp (cellData.branch_disjoint root hij) h hx
  nonempty := side_nonempty i

/-- Doubling the vertex of the rigid CW component on the side of one branch gives a rigid,
locally arc connected space that is not coherent. -/
theorem curated100Frontier10625 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10625 := by
  have : Uncountable (cellData.label root).out := aleph0_lt_mk_iff.mp (cellData.index_large root)
  obtain ⟨i, j, hij⟩ := exists_pair_ne (cellData.label root).out
  have H := hyp hij
  have := cellData.component_connected root
  have := cellData.component_pathConnected root
  have := cellData.component_locallyInjectivelyPathConnected root
  have : LocallyArcConnectedSpace RootComponent := .of_locallyInjectivelyPathConnectedSpace
  have := cellData.component_rigid root
  exact ⟨Space rootPt (side i), inferInstance, locallyArcConnectedSpace H, rigidSpace H,
    not_coherentSpace H⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10625

end
end _Consolidated_015

-- Source: TbeOp10648.lean
section _Consolidated_016

/-!
# Every Alexandrov $d$-space is scattered (TBE-OP-10648)

An Alexandrov-discrete $d$-space is scattered
(`TopologyByExample.AlexandrovDSpace.scatteredSpace_of_alexandrov_dSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10648

/-- `Curated100Frontier10648` is false: every Alexandrov-discrete $d$-space is scattered. -/
theorem not_curated100Frontier10648 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10648 := by
  rintro ⟨X, _, hA, hD, hS⟩
  exact hS AlexandrovDSpace.scatteredSpace_of_alexandrov_dSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10648

end
end _Consolidated_016

-- Source: TbeOp10659.lean
section _Consolidated_017

/-!
# A hereditarily Lindelöf space of cardinality `𝔠` and weight greater than `𝔠` (TBE-OP-10659)

The witness is `TopologyByExample.BranchTree.Node`: binary strings of length below the least
cardinal `κ` with `𝔠 < 2 ^ κ`, topologised by path complements and Cantor-set code cylinders.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10659

open TopologyByExample.BranchTree

/-- TBE-OP-10659 has a positive answer: the branch tree has cardinality `𝔠`, is
hereditarily Lindelöf, and does not have weight at most `𝔠`. -/
theorem curated100Frontier10659 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10659 :=
  ⟨Node, inferInstance, le_antisymm mk_node_le continuum_le_mk_node, hereditarilyLindelofSpace,
    not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10659

end
end _Consolidated_017

-- Source: TbeOp10663.lean
section _Consolidated_018

/-!
# Compact hereditarily Lindelöf spaces are sequentially compact (TBE-OP-10663)

No separation axiom is assumed. Fix a sequence `x`. For an infinite set `A ⊆ ℕ` let `clu x A`
be the set of cluster points of `x` along `A`: the intersection of the closures of the tails
`x '' (A ∩ [n, ∞))`. It is closed, nonempty by compactness, and decreases when `A` is replaced by
an almost subset (a set `B` with `B \ A` finite).

Call `A` *stable* if `clu x B = clu x A` for every infinite `B ⊆ A`. If `A` is stable and
`p ∈ clu x A`, then `x` converges to `p` along `A`: otherwise some open `U ∋ p` misses `x k` for
infinitely many `k ∈ A`, and these `k` form a set whose cluster points lie outside `U`.

A stable set exists. By Zorn's lemma take a maximal family `Σ` of infinite sets that is a chain
for almost inclusion along which `clu x` is strictly monotone. Hereditary Lindelöfness makes the
intersection `K` of the cluster sets of `Σ` a countable subintersection. If some member of `Σ` has
cluster set `K` and is not stable, a subset of it with a smaller cluster set extends `Σ`;
otherwise a pseudointersection of the countably many members extends `Σ`. Both contradict
maximality.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10663

/-- `B` is almost contained in `A`: only finitely many elements of `B` lie outside `A`. -/
def AlmostSub (B A : Set ℕ) : Prop := (B \ A).Finite

/-- A subset is an almost subset. -/
theorem almostSubOfSubset {A B : Set ℕ} (h : B ⊆ A) : AlmostSub B A :=
  finite_empty.subset fun _ hk => (hk.2 (h hk.1)).elim

/-- Almost inclusion is transitive. -/
theorem almostSubTrans {A B C : Set ℕ} (h1 : AlmostSub C B) (h2 : AlmostSub B A) :
    AlmostSub C A := by
  refine (h1.union h2).subset fun k hk => ?_
  by_cases hkB : k ∈ B
  · exact Or.inr ⟨hkB, hk.2⟩
  · exact Or.inl ⟨hk.1, hkB⟩

/-- A countable family of infinite sets that is a chain for almost inclusion has an infinite
pseudointersection. -/
theorem existsPseudo (e : ℕ → Set ℕ) (hinf : ∀ n, (e n).Infinite)
    (hcmp : ∀ i j, AlmostSub (e i) (e j) ∨ AlmostSub (e j) (e i)) :
    ∃ B : Set ℕ, B.Infinite ∧ ∀ n, AlmostSub B (e n) := by
  have hmin : ∀ n, ∃ j, ∀ i ≤ n, AlmostSub (e j) (e i) := by
    intro n
    induction n with
    | zero => exact ⟨0, fun i hi => by
        rw [Nat.le_zero.1 hi]; exact almostSubOfSubset subset_rfl⟩
    | succ n ih =>
      obtain ⟨j, hj⟩ := ih
      rcases hcmp j (n + 1) with h | h
      · refine ⟨j, fun i hi => ?_⟩
        rcases Nat.lt_or_ge i (n + 1) with hi' | hi'
        · exact hj i (Nat.lt_succ_iff.1 hi')
        · rw [le_antisymm hi hi']; exact h
      · refine ⟨n + 1, fun i hi => ?_⟩
        rcases Nat.lt_or_ge i (n + 1) with hi' | hi'
        · exact almostSubTrans h (hj i (Nat.lt_succ_iff.1 hi'))
        · rw [le_antisymm hi hi']; exact almostSubOfSubset subset_rfl
  let D : ℕ → Set ℕ := fun n => {k | ∀ i ≤ n, k ∈ e i}
  have hD : ∀ n, (D n).Infinite := by
    intro n
    obtain ⟨j, hj⟩ := hmin n
    have hF : (⋃ i ∈ Iic n, (e j \ e i)).Finite :=
      (finite_Iic n).biUnion fun i hi => hj i hi
    refine ((hinf j).sdiff hF).mono fun k hk i hi => ?_
    by_contra hki
    exact hk.2 (mem_biUnion (show i ∈ Iic n from hi) ⟨hk.1, hki⟩)
  choose f hfD hfn using fun n => (hD n).exists_gt n
  refine ⟨range f, ?_, fun i => ?_⟩
  · refine infinite_of_not_bddAbove fun ⟨M, hM⟩ => ?_
    have := hM ⟨M, rfl⟩
    have := hfn M
    omega
  · refine ((finite_Iio i).image f).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    refine ⟨n, ?_, rfl⟩
    by_contra hni
    exact hn (hfD n i (not_lt.1 hni))

variable {X : Type} [TopologicalSpace X]

/-- The cluster points of the sequence `x` along the set of indices `A`. -/
def clu (x : ℕ → X) (A : Set ℕ) : Set X := ⋂ n, closure (x '' (A ∩ Ici n))

/-- Cluster sets are closed. -/
theorem isClosedClu (x : ℕ → X) (A : Set ℕ) : IsClosed (clu x A) :=
  isClosed_iInter fun _ => isClosed_closure

/-- Cluster sets are monotone for almost inclusion. -/
theorem cluMono (x : ℕ → X) {A B : Set ℕ} (h : AlmostSub B A) : clu x B ⊆ clu x A := by
  intro p hp
  simp only [clu, mem_iInter] at hp ⊢
  intro n
  obtain ⟨m, hm⟩ := h.bddAbove
  refine closure_mono ?_ (hp (max n (m + 1)))
  rintro _ ⟨k, ⟨hkB, hk⟩, rfl⟩
  have hk' : max n (m + 1) ≤ k := hk
  refine ⟨k, ⟨?_, le_trans (le_max_left _ _) hk'⟩, rfl⟩
  by_contra hkA
  have h1 : k ≤ m := hm ⟨hkB, hkA⟩
  have h2 : m + 1 ≤ k := le_trans (le_max_right _ _) hk'
  omega

/-- In a compact space, the cluster set along an infinite set is nonempty. -/
theorem cluNonempty [CompactSpace X] (x : ℕ → X) {A : Set ℕ} (hA : A.Infinite) :
    (clu x A).Nonempty := by
  apply IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
  · intro i
    exact closure_mono (image_mono (inter_subset_inter_right _
      (Ici_subset_Ici.2 (Nat.le_succ i))))
  · intro i
    obtain ⟨k, hkA, hk⟩ := hA.exists_gt i
    exact ⟨x k, subset_closure ⟨k, ⟨hkA, hk.le⟩, rfl⟩⟩
  · exact isClosed_closure.isCompact
  · intro i
    exact isClosed_closure

/-- A family of infinite sets that is a chain for almost inclusion, along which the cluster set
is strictly monotone. -/
def Good (x : ℕ → X) (S : Set (Set ℕ)) : Prop :=
  (∀ A ∈ S, A.Infinite) ∧ ∀ A ∈ S, ∀ A' ∈ S, A ≠ A' →
    (AlmostSub A A' ∧ clu x A ⊂ clu x A') ∨ (AlmostSub A' A ∧ clu x A' ⊂ clu x A)

/-- In a hereditarily Lindelöf space every sequence has a stable infinite set of indices. -/
theorem existsStable [HereditarilyLindelofSpace X] (x : ℕ → X) :
    ∃ A : Set ℕ, A.Infinite ∧ ∀ B ⊆ A, B.Infinite → clu x A ⊆ clu x B := by
  by_contra hcon
  push Not at hcon
  obtain ⟨m, hm⟩ := zorn_subset {S | Good x S} (by
    intro c hc hchain
    refine ⟨⋃₀ c, ⟨fun A ⟨s, hs, hAs⟩ => (hc hs).1 A hAs, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
    rintro A ⟨s1, hs1, hA1⟩ A' ⟨s2, hs2, hA2⟩ hne
    rcases hchain.total hs1 hs2 with h | h
    · exact (hc hs2).2 A (h hA1) A' hA2 hne
    · exact (hc hs1).2 A hA1 A' (h hA2) hne)
  have hgood : Good x m := hm.prop
  -- an infinite set below every member of `m`, with a strictly smaller cluster set
  have hD : ∃ D : Set ℕ, D.Infinite ∧ ∀ A ∈ m, AlmostSub D A ∧ clu x D ⊂ clu x A := by
    rcases eq_empty_or_nonempty m with hm0 | hmne
    · exact ⟨univ, infinite_univ, fun A hA => by simp only [hm0, mem_empty_iff_false] at hA⟩
    have : Nonempty m := hmne.to_subtype
    obtain ⟨k, hk⟩ := eq_closed_inter_nat (fun A : m => clu x A) (fun A => isClosedClu x A)
    by_cases hmin : ∃ A0 ∈ m, clu x A0 ⊆ ⋂ A : m, clu x A
    · obtain ⟨A0, hA0, hA0K⟩ := hmin
      obtain ⟨B, hBA, hBinf, hBnot⟩ := hcon A0 (hgood.1 A0 hA0)
      refine ⟨B, hBinf, fun A hA => ?_⟩
      have hB0 : AlmostSub B A0 := almostSubOfSubset hBA
      have hBs : clu x B ⊂ clu x A0 := ⟨cluMono x hB0, hBnot⟩
      by_cases hAA : A0 = A
      · subst hAA; exact ⟨hB0, hBs⟩
      rcases hgood.2 A0 hA0 A hA hAA with h | h
      · exact ⟨almostSubTrans hB0 h.1, hBs.trans h.2⟩
      · exfalso
        have : clu x A0 ⊆ clu x A := hA0K.trans (iInter_subset (fun A : m => clu x A) ⟨A, hA⟩)
        exact h.2.2 this
    · push Not at hmin
      let e : ℕ → Set ℕ := fun n => (k n : Set ℕ)
      obtain ⟨B, hBinf, hBe⟩ := existsPseudo e (fun n => hgood.1 _ (k n).property) (by
        intro i j
        by_cases hij : e i = e j
        · left; rw [hij]; exact almostSubOfSubset subset_rfl
        rcases hgood.2 _ (k i).property _ (k j).property hij with h | h
        · exact Or.inl h.1
        · exact Or.inr h.1)
      have hBK : clu x B ⊆ ⋂ A : m, clu x A := by
        rw [← hk]
        exact subset_iInter fun n => cluMono x (hBe n)
      refine ⟨B, hBinf, fun A hA => ?_⟩
      have hex : ∃ n, AlmostSub (e n) A := by
        by_contra hno
        push Not at hno
        apply hmin A hA
        rw [← hk]
        refine subset_iInter fun n => ?_
        have hne : e n ≠ A := fun h => hno n (h ▸ almostSubOfSubset subset_rfl)
        rcases hgood.2 _ (k n).property A hA hne with h | h
        · exact absurd h.1 (hno n)
        · exact h.2.1
      obtain ⟨n, hn⟩ := hex
      refine ⟨almostSubTrans (hBe n) hn, hBK.trans (iInter_subset (fun A : m => clu x A) ⟨A, hA⟩),
        fun h => hmin A hA (h.trans hBK)⟩
  obtain ⟨D, hDinf, hDm⟩ := hD
  have hDnot : D ∉ m := fun h => (hDm D h).2.ne rfl
  have hgood' : Good x (insert D m) := by
    refine ⟨fun A hA => ?_, ?_⟩
    · rcases hA with rfl | hA
      · exact hDinf
      · exact hgood.1 A hA
    · rintro A hA A' hA' hne
      rcases hA with rfl | hA <;> rcases hA' with rfl | hA'
      · exact absurd rfl hne
      · exact Or.inl (hDm A' hA')
      · exact Or.inr (hDm A hA)
      · exact hgood.2 A hA A' hA' hne
  exact hDnot (hm.2 hgood' (subset_insert D m) (mem_insert D m))

/-- Every compact hereditarily Lindelöf space is sequentially compact. -/
theorem seqCompactSpaceOfCompactHL [CompactSpace X] [HereditarilyLindelofSpace X] :
    SeqCompactSpace X := by
  refine ⟨fun x _ => ?_⟩
  obtain ⟨A, hAinf, hstab⟩ := existsStable x
  obtain ⟨p, hp⟩ := cluNonempty x hAinf
  have hAinf' : (Set.ofPred (· ∈ A)).Infinite := hAinf
  refine ⟨p, mem_univ _, Nat.nth (· ∈ A), Nat.nth_strictMono hAinf', ?_⟩
  rw [(nhds_basis_opens p).tendsto_right_iff]
  rintro U ⟨hpU, hU⟩
  have hfin : {k | k ∈ A ∧ x k ∉ U}.Finite := by
    by_contra hinf
    have hpB := hstab {k | k ∈ A ∧ x k ∉ U} (fun k hk => hk.1) hinf hp
    have h0 : clu x {k | k ∈ A ∧ x k ∉ U} ⊆ Uᶜ := by
      intro q hq
      refine closure_minimal ?_ hU.isClosed_compl (mem_iInter.1 hq 0)
      rintro _ ⟨k, ⟨hk, -⟩, rfl⟩
      exact hk.2
    exact h0 hpB hpU
  have hfin' : {n | Nat.nth (· ∈ A) n ∈ {k | k ∈ A ∧ x k ∉ U}}.Finite :=
    hfin.preimage (Nat.nth_strictMono hAinf').injective.injOn
  rw [← Nat.cofinite_eq_atTop]
  filter_upwards [hfin'.eventually_cofinite_notMem] with n hn
  by_contra hxU
  exact hn ⟨Nat.nth_mem_of_infinite hAinf' n, hxU⟩

/-- TBE-OP-10663 has a negative answer: every compact hereditarily Lindelöf space is sequentially
compact. -/
theorem not_curated100Frontier10663 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10663 := by
  rintro ⟨X, _, hC, hL, hS⟩
  exact hS seqCompactSpaceOfCompactHL

end TopologyByExample.OpenProblems.Solutions.TbeOp10663

end
end _Consolidated_018

-- Source: TbeOp10670.lean
section _Consolidated_019

/-!
# A Noetherian space with the fixed-point property that is not simply connected (TBE-OP-10670)

The eleven-point finite `T₀` model of the circle `fppCircleElevenCode.Space` has the fixed-point
property and is not simply connected; being finite, it is Noetherian.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10670

open TopologyByExample.FinitePoset.MapSearch.FPPModels
open TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-10670 has a positive answer: the eleven-point model of the circle has the
fixed-point property, is Noetherian and is not simply connected. -/
theorem curated100Frontier10670 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10670 :=
  ⟨fppCircleElevenCode.Space, inferInstance, fppCircleEleven_fixedPointProperty, inferInstance,
    fppCircleEleven_not_simplyConnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10670

end
end _Consolidated_019

-- Source: TbeOp10671.lean
section _Consolidated_020

/-!
# A perfectly normal space with the fixed-point property that is not radial (TBE-OP-10671)

The unit interval with a hair attached at each point `1 / (n + 1)`, with the final topology
(`TopologyByExample.HairyInterval.Pt`), has the fixed-point property, is perfectly normal and is
not radial.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10671

open HairyInterval in
/-- TBE-OP-10671: there is a space with the fixed-point property that is perfectly normal and not
radial. -/
theorem curated100Frontier10671 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10671 :=
  ⟨Pt, inferInstance, fixedPointProperty, perfectlyNormalSpace, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10671

end
end _Consolidated_020

-- Source: TbeOp10678.lean
section _Consolidated_021

/-!
# No P-space has an infinite compact set and no injective convergent sequence (TBE-OP-10678)

In a P-space with no injective convergent sequence every compact set is finite
(`TopologyByExample.PSpace.finite_of_isCompact_of_not_hasNontrivialConvergentSequence`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10678

open TopologyByExample.OpenProblems.FrontierMined

/-- No P-space has an infinite compact subset and no injective convergent sequence. -/
theorem not_curated100Frontier10678 : ¬Curated100Frontier10678 := by
  rintro ⟨X, _, hP, hA, hseq⟩
  exact hA ⟨fun _ hK ↦ PSpace.finite_of_isCompact_of_not_hasNontrivialConvergentSequence hseq hK⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10678

end
end _Consolidated_021

-- Source: TbeOp10680.lean
section _Consolidated_022

/-!
# A contractible space that is neither arc connected nor pseudocompact (TBE-OP-10680)

The real line with a sticky point (`TopologyByExample.LineWithStickyPoint`) is contractible, not
arc connected and not pseudocompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10680

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-10680: a contractible space that is neither arc connected nor pseudocompact. -/
theorem curated100Frontier10680 : Curated100Frontier10680 :=
  ⟨LineWithStickyPoint, inferInstance, LineWithStickyPoint.contractibleSpace,
    fun h ↦ LineWithStickyPoint.not_injectivelyPathConnectedSpace
      (haveI := h; inferInstance),
        LineWithStickyPoint.not_pseudocompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10680

end
end _Consolidated_022

-- Source: TbeOp10683.lean
section _Consolidated_023

/-!
# Locally compact biconnected spaces are Baire (TBE-OP-10683)

Every biconnected space is well-filtered, and every locally compact well-filtered space is a Baire
space. Hence there is no biconnected, locally compact space that fails to be Baire.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10683

/-- TBE-OP-10683 has a negative answer: a biconnected locally compact space is a Baire space. -/
theorem not_curated100Frontier10683 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10683 := by
  rintro ⟨X, _, hB, hL, hNB⟩
  have : WellFilteredSpace X := BiconnectedSpace.wellFilteredSpace
  exact hNB baireSpace_of_locallyCompact_of_wellFiltered

end TopologyByExample.OpenProblems.Solutions.TbeOp10683

end
end _Consolidated_023

-- Source: TbeOp10684.lean
section _Consolidated_024

/-!
# A biconnected metrizable space that is not a Baire space (TBE-OP-10684)

Erdős space with a point at infinity (`TopologyByExample.ErdosInfinity`) is a biconnected
metrizable space, with the point at infinity as dispersion point, and it is not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10684

/-- `TBE-OP-10684`: there is a biconnected metrizable space that is not a Baire space. -/
theorem curated100Frontier10684 : OpenProblems.FrontierMined.Curated100Frontier10684 :=
  have := ErdosInfinity.hasDispersionPoint
  ⟨ErdosInfinity, inferInstance, inferInstance, inferInstance, ErdosInfinity.not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10684

end
end _Consolidated_024

-- Source: TbeOp10697.lean
section _Consolidated_025

/-!
# A normal space that is not coherent and has no nontrivial convergent sequence (TBE-OP-10697)

`βℕ` with two extra points above a free ultrafilter (`TopologyByExample.TripledUltrafilter`)
is normal, is not coherent, and has no nontrivial convergent sequence.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10697

/-- `Curated100Frontier10697` holds: `βℕ` with two extra points above a free ultrafilter is
normal, not coherent, and has no nontrivial convergent sequence. -/
theorem curated100Frontier10697 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10697 :=
  ⟨TripledUltrafilter, inferInstance, inferInstance, TripledUltrafilter.not_coherentSpace,
    TripledUltrafilter.not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10697

end
end _Consolidated_025

-- Source: TbeOp10703.lean
section _Consolidated_026

/-!
# A locally arc connected submetrizable space without countable tightness (TBE-OP-10703)

The hedgehog `TopologyByExample.BoundedHedgehog.Space` is locally arc connected and submetrizable
but not countably tight.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10703

/-- TBE-OP-10703 has a positive answer. -/
theorem curated100Frontier10703 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10703 :=
  ⟨BoundedHedgehog.Space, inferInstance, BoundedHedgehog.locallyArcConnectedSpace,
    BoundedHedgehog.submetrizableSpace, BoundedHedgehog.notCountablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10703

end
end _Consolidated_026

-- Source: TbeOp10712.lean
section _Consolidated_027

/-!
# No `T₀` space without injective convergent sequences fails to be a $d$-space (TBE-OP-10712)

Every `T₀` space without a nontrivial convergent sequence is a $d$-space
(`TopologyByExample.dSpace_of_not_hasNontrivialConvergentSequence`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10712

/-- `Curated100Frontier10712` is false: every `T₀` space without a nontrivial convergent
sequence is a $d$-space. -/
theorem not_curated100Frontier10712 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10712 := by
  rintro ⟨X, _, _, hD, hS⟩
  exact hD (dSpace_of_not_hasNontrivialConvergentSequence hS)

end TopologyByExample.OpenProblems.Solutions.TbeOp10712

end
end _Consolidated_027

-- Source: TbeOp10714.lean
section _Consolidated_028

/-!
# A homogeneous Noetherian space that is not hereditarily separable (TBE-OP-10714)

Let `G` be the group of finitely supported functions `ω₁ → ℤ`. For `g ∈ G` and `β < ω₁` let the
*cylinder* `cyl g β` be the set of functions agreeing with `g` from `β` on (a coset of the
subgroup of functions supported below `β`). Give `G` the topology whose subbasic closed sets are
the cylinders.

* Two cylinders are either disjoint or nested, the one with the smaller level inside the other.
  Hence a family of cylinders with empty intersection on a set `s` has a subfamily of at most two
  members with the same property, and by Alexander's subbasis theorem every subset is compact:
  the space is Noetherian.
* Translations permute the cylinders, so they are homeomorphisms: the space is homogeneous.
* A countable set of functions has its supports bounded below some `β < ω₁`, so it lies in the
  proper closed set `cyl 0 β`: the space is not separable.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10714

/-- The underlying group: finitely supported integer functions on `ω₁`. -/
abbrev Space : Type := OmegaOne →₀ ℤ

/-- The cylinder of functions agreeing with `g` from level `β` on. -/
def cyl (g : Space) (β : OmegaOne) : Set Space := {f | ∀ α, β ≤ α → f α = g α}

/-- The subbasic open sets: complements of cylinders. -/
def subbasis : Set (Set Space) := {U | ∃ g β, U = (cyl g β)ᶜ}

/-- The topology generated by the complements of the cylinders. -/
@[instance_reducible]
def topology : TopologicalSpace Space := TopologicalSpace.generateFrom subbasis

attribute [local instance] topology

/-- Cylinders are closed. -/
theorem isClosedCyl (g : Space) (β : OmegaOne) : IsClosed (cyl g β) := by
  rw [← isOpen_compl_iff]
  exact TopologicalSpace.isOpen_generateFrom_of_mem ⟨g, β, rfl⟩

/-- A cylinder meeting a cylinder of higher level lies inside it. -/
theorem cylSubset {g h : Space} {β γ : OmegaOne} (hβγ : β ≤ γ) {f : Space} (hfg : f ∈ cyl g β)
    (hfh : f ∈ cyl h γ) : cyl g β ⊆ cyl h γ := by
  intro f' hf' α hα
  rw [hf' α (hβγ.trans hα), ← hfg α (hβγ.trans hα), hfh α hα]

/-- The space is Noetherian. -/
theorem noetherian : TopologicalSpace.NoetherianSpace Space := by
  rw [TopologicalSpace.noetherianSpace_iff_isCompact]
  intro s
  refine isCompact_generateFrom rfl fun P hP hsP => ?_
  rcases eq_empty_or_nonempty P with hP0 | hPne
  · refine ⟨∅, empty_subset _, finite_empty, ?_⟩
    rw [hP0] at hsP
    exact hsP
  -- a cylinder of least level in `P`
  have hlev : {β : OmegaOne | ∃ g, (cyl g β)ᶜ ∈ P}.Nonempty := by
    obtain ⟨U, hU⟩ := hPne
    obtain ⟨g, β, rfl⟩ := hP hU
    exact ⟨β, g, hU⟩
  obtain ⟨β0, ⟨g0, hg0⟩, hmin⟩ := wellFounded_lt.has_min _ hlev
  by_cases hall : ∀ U ∈ P, (cyl g0 β0)ᶜ ⊇ U
  · refine ⟨{(cyl g0 β0)ᶜ}, singleton_subset_iff.2 hg0, finite_singleton _, ?_⟩
    intro x hx
    obtain ⟨U, hUP, hxU⟩ := hsP hx
    exact ⟨_, rfl, hall U hUP hxU⟩
  · push Not at hall
    obtain ⟨U, hUP, hU⟩ := hall
    obtain ⟨h, γ, rfl⟩ := hP hUP
    have hle : β0 ≤ γ := not_lt.1 (hmin γ ⟨h, hUP⟩)
    have hdisj : cyl g0 β0 ∩ cyl h γ = ∅ := by
      refine eq_empty_iff_forall_notMem.2 fun f hf => hU ?_
      exact compl_subset_compl.2 (cylSubset hle hf.1 hf.2)
    refine ⟨{(cyl g0 β0)ᶜ, (cyl h γ)ᶜ}, insert_subset hg0 (singleton_subset_iff.2 hUP),
      (finite_singleton _).insert _, ?_⟩
    intro x _
    by_cases hx : x ∈ cyl g0 β0
    · refine ⟨(cyl h γ)ᶜ, Or.inr rfl, fun hxh => ?_⟩
      have : x ∈ cyl g0 β0 ∩ cyl h γ := ⟨hx, hxh⟩
      rw [hdisj] at this
      exact this
    · exact ⟨(cyl g0 β0)ᶜ, Or.inl rfl, hx⟩

/-- Translation by a fixed function is continuous. -/
theorem continuousAdd (c : Space) : Continuous fun f : Space => f + c := by
  refine continuous_generateFrom_iff.2 ?_
  rintro U ⟨g, β, rfl⟩
  have : (fun f : Space => f + c) ⁻¹' (cyl g β)ᶜ = (cyl (g - c) β)ᶜ := by
    ext f
    simp only [mem_preimage, mem_compl_iff, cyl, mem_ofPred_eq, Finsupp.coe_add, Pi.add_apply,
      Finsupp.coe_sub, Pi.sub_apply]
    refine not_congr (forall_congr' fun α => imp_congr_right fun _ => ?_)
    constructor <;> intro h <;> linarith
  rw [this]
  exact TopologicalSpace.isOpen_generateFrom_of_mem ⟨g - c, β, rfl⟩

/-- The space is homogeneous. -/
theorem homogeneous : HomogeneousSpace Space := by
  refine ⟨fun x y => ?_⟩
  refine ⟨⟨Equiv.addRight (y - x), by exact continuousAdd (y - x),
    by exact continuousAdd (-(y - x))⟩, ?_⟩
  change x + (y - x) = y
  abel

/-- The space is not separable. -/
theorem notSeparable : ¬ TopologicalSpace.SeparableSpace Space := by
  intro hS
  obtain ⟨D, hDc, hDd⟩ := hS.exists_countable_dense
  have hB : (⋃ f ∈ D, (f.support : Set OmegaOne)).Countable :=
    hDc.biUnion fun f _ => (f.support.finite_toSet).countable
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hB
  obtain ⟨β, hβ⟩ := exists_gt b
  have hDsub : D ⊆ cyl 0 β := by
    intro f hf α hα
    by_contra hne
    have hmem : α ∈ ⋃ f ∈ D, (f.support : Set OmegaOne) :=
      mem_biUnion hf (Finsupp.mem_support_iff.2 hne)
    have := hb hmem
    exact absurd (hβ.trans_le hα) (not_lt.2 this)
  have hcl : closure D ⊆ cyl 0 β := closure_minimal hDsub (isClosedCyl 0 β)
  rw [hDd.closure_eq] at hcl
  have := hcl (mem_univ (Finsupp.single β 1)) β le_rfl
  simp only [Finsupp.single_eq_same, Finsupp.coe_zero, Pi.zero_apply, one_ne_zero] at this

/-- The space is not hereditarily separable. -/
theorem notHereditarilySeparable : ¬ HereditarilySeparableSpace Space := by
  intro h
  have := h.out univ
  apply notSeparable
  refine DenseRange.separableSpace (f := ((↑) : ↥(univ : Set Space) → Space)) ?_
    continuous_subtypeVal
  rw [DenseRange, Subtype.range_coe]
  exact dense_univ

/-- TBE-OP-10714 has a positive answer. -/
theorem curated100Frontier10714 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10714 :=
  ⟨Space, topology, homogeneous, noetherian, notHereditarilySeparable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10714

end
end _Consolidated_028

-- Source: TbeOp10722.lean
section _Consolidated_029

/-!
# An arc connected rigid space that is not sober (TBE-OP-10722)

The rigid dendrite with the topology of its dense open sets
(`TopologyByExample.Spaces.OpenDense.X`) is arc connected, rigid and `T₁`, and it is not sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10722

/-- TBE-OP-10722 holds: the rigid dendrite with its dense-open topology. -/
theorem curated100Frontier10722 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10722 := by
  have := RigidDendrite.compactSpace
  have := RigidDendrite.metrizableSpace
  have := RigidDendrite.rigidSpace
  have := RigidDendrite.nontrivial
  have := RigidDendrite.pathConnectedSpace
  have : InjectivelyPathConnectedSpace RigidDendrite
      := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  have hY : ∀ x : RigidDendrite, ¬ IsOpen ({x} : Set RigidDendrite) := fun x hx =>
    RigidDendrite.not_hasIsolatedPoint ⟨x, hx⟩
  have := Spaces.OpenDense.t1Space hY
  exact ⟨Spaces.OpenDense.X RigidDendrite, inferInstance,
    Spaces.OpenDense.arcConnectedSpace fun _ hγ hinj ↦
      RigidDendrite.interior_range_eq_empty_of_injective hγ hinj,
    Spaces.OpenDense.rigidSpace hY, Spaces.OpenDense.notSober⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10722

end
end _Consolidated_029

-- Source: TbeOp10726.lean
section _Consolidated_030

/-!
# TBE-OP-10726

An arc-connected P-space that is not locally connected.

The witness and lemmas are in `TopologyByExample.ArcConnectedPSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.ArcConnectedPSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10726

/-- Resolution of `TBE-OP-10726`: an arc-connected P-space that is not locally connected. -/
theorem curated100Frontier10726 : Curated100Frontier10726 :=
  ⟨W, inferInstance, inferInstance, inferInstance, not_locallyConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10726

end
end _Consolidated_030

-- Source: TbeOp10735.lean
section _Consolidated_031

/-!
# Compact P-spaces are sequentially compact (TBE-OP-10735)

Let `u` be a sequence in a P-space and `x` a point. If only finitely many terms of `u` lie in
every neighbourhood of `x`, then the countably many remaining terms can each be excluded by an
open neighbourhood of `x`; the intersection of these neighbourhoods is open, so `x` has an open
neighbourhood containing only finitely many terms. If on the other hand infinitely many terms lie
in every neighbourhood of `x`, the subsequence formed by them converges to `x`.

Consequently a compact P-space is sequentially compact, and `TBE-OP-10735` has a negative
answer. No separation axiom is assumed.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10735

variable {X : Type*} [TopologicalSpace X]

/-- In a P-space, if only finitely many terms of a sequence lie in every neighbourhood of `x`,
then `x` has an open neighbourhood containing only finitely many terms. -/
theorem exists_isOpen_finite_of_pSpace [PSpace X] (u : ℕ → X) (x : X)
    (h : {n | ∀ U ∈ 𝓝 x, u n ∈ U}.Finite) :
    ∃ W, IsOpen W ∧ x ∈ W ∧ {n | u n ∈ W}.Finite := by
  have hex : ∀ n : {n // n ∉ {n | ∀ U ∈ 𝓝 x, u n ∈ U}},
      ∃ W, IsOpen W ∧ x ∈ W ∧ u n ∉ W := by
    intro ⟨n, hn⟩
    simp only [mem_ofPred_eq, not_forall] at hn
    obtain ⟨U, hU, hnU⟩ := hn
    obtain ⟨W, hWU, hW, hxW⟩ := mem_nhds_iff.1 hU
    exact ⟨W, hW, hxW, fun h ↦ hnU (hWU h)⟩
  choose W hWo hxW hnW using hex
  refine ⟨⋂ n, W n, PSpace.isOpen_iInter W hWo, mem_iInter.2 hxW, h.subset ?_⟩
  intro n hn
  by_contra hn'
  exact hnW ⟨n, hn'⟩ (mem_iInter.1 hn ⟨n, hn'⟩)

/-- If every point of a compact set has an open neighbourhood containing only finitely many terms
of a sequence in that set, we have a contradiction. -/
theorem false_of_isCompact {K : Set X} (hK : IsCompact K) (u : ℕ → X) (hu : ∀ n, u n ∈ K)
    (h : ∀ x ∈ K, ∃ W, IsOpen W ∧ x ∈ W ∧ {n | u n ∈ W}.Finite) : False := by
  choose! W hWo hxW hWf using h
  obtain ⟨t, htK, hcover⟩ := hK.elim_nhds_subcover W fun x hx ↦ (hWo x hx).mem_nhds (hxW x hx)
  have : (univ : Set ℕ) ⊆ ⋃ x ∈ t, {n | u n ∈ W x} := by
    intro n _
    simpa only [mem_iUnion, mem_ofPred_eq, exists_prop] using hcover (hu n)
  exact infinite_univ ((t.finite_toSet.biUnion fun x hx ↦ hWf x (htK x hx)).subset this)

/-- If infinitely many terms of a sequence lie in every neighbourhood of `x`, some subsequence
converges to `x`. -/
theorem exists_subseq_tendsto (u : ℕ → X) (x : X) (h : {n | ∀ U ∈ 𝓝 x, u n ∈ U}.Infinite) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x) := by
  obtain ⟨φ, hφ, hφx⟩ := extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.2 h)
  refine ⟨φ, hφ, ?_⟩
  rw [tendsto_nhds]
  intro U hU hxU
  exact mem_of_superset univ_mem fun n _ ↦ hφx n U (hU.mem_nhds hxU)

/-- A compact P-space is sequentially compact. -/
theorem seqCompactSpace [PSpace X] [CompactSpace X] : SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  by_contra hcon
  refine false_of_isCompact isCompact_univ u (fun _ ↦ mem_univ _) fun x _ ↦ ?_
  refine exists_isOpen_finite_of_pSpace u x (not_infinite.1 fun hinf ↦ hcon ?_)
  obtain ⟨φ, hφ, hφx⟩ := exists_subseq_tendsto u x hinf
  exact ⟨x, mem_univ _, φ, hφ, hφx⟩

/-- `TBE-OP-10735` has a negative answer: every compact P-space is sequentially compact. -/
theorem not_curated100Frontier10735 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10735 := by
  rintro ⟨X, _, hc, hp, hs⟩
  exact hs seqCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10735

end
end _Consolidated_031

-- Source: TbeOp10736.lean
section _Consolidated_032

/-!
# TBE-OP-10736

A compact radial space is sequentially compact.

The lemmas are in `TopologyByExample.CompactRadialSeqCompact`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.CompactRadialSeqCompact

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10736

/-- `Curated100Frontier10736` is false: a compact radial space is sequentially compact. -/
theorem not_curated100Frontier10736 : ¬OpenProblems.FrontierMined.Curated100Frontier10736 := by
  rintro ⟨X, _, hC, hR, hS⟩
  exact hS seqCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10736

end
end _Consolidated_032

-- Source: TbeOp10739.lean
section _Consolidated_033

/-!
# TBE-OP-10739

TBE-OP-10739: every completely normal Noetherian space is radial. The proof uses
`TopologyByExample.Theorems.CompletelyNormalNoetherianRadial`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10739

open TopologyByExample.CompletelyNormalNoetherianRadial

/-- TBE-OP-10739: every completely normal Noetherian space is radial. -/
theorem not_curated100Frontier10739 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10739 := by
  rintro ⟨X, _, hcn, hno, hrad⟩
  exact hrad radialSpace_of_completelyNormal_of_noetherian

end TopologyByExample.OpenProblems.Solutions.TbeOp10739

end
end _Consolidated_033

-- Source: TbeOp10750.lean
section _Consolidated_034

/-!
# A Noetherian space with the fixed-point property that is not path connected (TBE-OP-10750)

The countable ordinals with an extra point and successor-tail open sets
(`TopologyByExample.OmegaOneSuccTailSpace`) form a Noetherian space with the fixed-point
property that is not path connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Order

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10750

/-- `Curated100Frontier10750` holds: the countable ordinals with an extra point, with
successor-tail open sets, are Noetherian with the fixed-point property and not path connected. -/
theorem curated100Frontier10750 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10750 :=
  ⟨OmegaOneSuccTailSpace, inferInstance, OmegaOneSuccTailSpace.fixedPointProperty, inferInstance,
    OmegaOneSuccTailSpace.not_pathPreconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10750

end
end _Consolidated_034

-- Source: TbeOp10751.lean
section _Consolidated_035

/-!
# TBE-OP-10751

TBE-OP-10751: there is a P-space with the fixed-point property that is not path connected. The proof
uses `TopologyByExample.Spaces.CocountableLeafSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10751

open TopologyByExample.CocountableLeafSpace

/-- TBE-OP-10751: there is a P-space with the fixed-point property that is not path connected. -/
theorem curated100Frontier10751 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10751 :=
  ⟨Pt, inferInstance, inferInstance, inferInstance, fun h ↦ not_joined (h.joined _ _)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10751

end
end _Consolidated_035

-- Source: TbeOp10764.lean
section _Consolidated_036

/-!
# `TBE-OP-10764`: a Noetherian well-filtered space that is not radial

Let `Y` be `ω₁ + 1` with the Scott topology, whose nonempty proper open sets are the rays
`{x : b < x}` for `b < ω₁`. It is Noetherian and sober, hence so is `X = Y × Y`, and sober
spaces are well-filtered.

Let `w < ω₁` be the supremum of a strictly increasing sequence `eₙ`, and let `A` be the set of
pairs `(eₙ, c)` with `c < ω₁`. The point `p = (w, ω₁)` lies in the closure of `A`. But no
well-ordered (indeed no linearly ordered) subset `S ⊆ A` converges to `p`. Convergence forces,
for each `n`, a stage `sₙ` beyond which first coordinates exceed `eₙ`. If the `sₙ` are bounded
in `S`, a bound has a first coordinate `eₘ` exceeding every `eₙ`, which is absurd. Otherwise the
`sₙ` are cofinal, the countably many second coordinates of the `sₙ` are bounded by some
`c < ω₁`, and beyond the stage after which second coordinates exceed `c` lies some `sₙ`, which is
absurd again. So `X` is not radial.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10764

/-- The Scott space `ω₁ + 1`. -/
abbrev Y := OmegaOneSuccScottSpace

/-- A strictly increasing sequence in `ω₁`. -/
noncomputable def e (n : ℕ) : OmegaOne := Order.succ^[n] ⊥

/-- The sequence `e` is strictly increasing. -/
theorem e_strictMono : StrictMono e :=
  strictMono_nat_of_lt_succ fun n => by
    simp only [e, Function.iterate_succ_apply']
    exact Order.lt_succ _

/-- The supremum of the sequence `e`. -/
noncomputable def w : OmegaOne := sSup (range e)

/-- The sequence `e` is bounded in `ω₁`. -/
theorem bddAbove_range_e : BddAbove (range e) := OmegaOne.bddAbove_of_countable (countable_range e)

/-- Each `eₙ` lies below `w`. -/
theorem e_lt_w (n : ℕ) : e n < w :=
  (e_strictMono (Nat.lt_succ_self n)).trans_le (le_csSup bddAbove_range_e ⟨n + 1, rfl⟩)

/-- Everything below `w` lies below some `eₙ`. -/
theorem exists_lt_e {b : OmegaOne} (hb : b < w) : ∃ n, b < e n := by
  obtain ⟨_, ⟨n, rfl⟩, h⟩ := exists_lt_of_lt_csSup (range_nonempty e) hb
  exact ⟨n, h⟩

/-- The rays are open. -/
theorem isOpen_ray (b : OmegaOne) : IsOpen {x : Y | (b : WithTop OmegaOne) < x.val} :=
  OmegaOneSuccScottSpace.isOpen_iff.2 (Or.inr (Or.inr ⟨b, rfl⟩))

/-- The set `A`. -/
def A : Set (Y × Y) := {x | (∃ n, x.1.val = e n) ∧ x.2.val ≠ ⊤}

/-- The point `p`. -/
noncomputable def p : Y × Y := (⟨w⟩, ⟨⊤⟩)

/-- The point `p` lies in the closure of `A`. -/
theorem mem_closure_A : p ∈ closure A := by
  rw [mem_closure_iff_nhds]
  intro U hU
  rw [p, nhds_prod_eq] at hU
  obtain ⟨t₁, ht₁, t₂, ht₂, hsub⟩ := mem_prod_iff.1 hU
  obtain ⟨V₁, hV₁t, hV₁o, hwV₁⟩ := mem_nhds_iff.1 ht₁
  obtain ⟨V₂, hV₂t, hV₂o, htV₂⟩ := mem_nhds_iff.1 ht₂
  have h₁ : ∃ n, (⟨(e n : WithTop OmegaOne)⟩ : Y) ∈ V₁ := by
    rcases OmegaOneSuccScottSpace.isOpen_iff.1 hV₁o with rfl | rfl | ⟨b, rfl⟩
    · exact hwV₁.elim
    · exact ⟨0, mem_univ _⟩
    · obtain ⟨n, hn⟩ := exists_lt_e (WithTop.coe_lt_coe.1 hwV₁)
      exact ⟨n, WithTop.coe_lt_coe.2 hn⟩
  have h₂ : ∃ c : OmegaOne, (⟨(c : WithTop OmegaOne)⟩ : Y) ∈ V₂ := by
    rcases OmegaOneSuccScottSpace.isOpen_iff.1 hV₂o with rfl | rfl | ⟨b, rfl⟩
    · exact htV₂.elim
    · exact ⟨⊥, mem_univ _⟩
    · exact ⟨Order.succ b, WithTop.coe_lt_coe.2 (Order.lt_succ b)⟩
  obtain ⟨n, hn⟩ := h₁
  obtain ⟨c, hc⟩ := h₂
  exact ⟨(⟨e n⟩, ⟨c⟩), hsub ⟨hV₁t hn, hV₂t hc⟩, ⟨n, rfl⟩, WithTop.coe_ne_top⟩

/-- No linearly ordered subset of `A` converges to `p`. -/
theorem not_tendsto (S : Set (Y × Y)) [Nonempty S] [LinearOrder S] (hSA : S ⊆ A)
    (hS : Tendsto (Subtype.val : S → Y × Y) atTop (𝓝 p)) : False := by
  have h₁ : ∀ n, ∃ s₀ : S, ∀ s ≥ s₀, ((e n : OmegaOne) : WithTop OmegaOne) < s.val.1.val := by
    intro n
    have hU : {x : Y × Y | ((e n : OmegaOne) : WithTop OmegaOne) < x.1.val} ∈ 𝓝 p :=
      ((isOpen_ray (e n)).preimage continuous_fst).mem_nhds (WithTop.coe_lt_coe.2 (e_lt_w n))
    exact eventually_atTop.1 (hS.eventually hU)
  have h₂ : ∀ c : OmegaOne, ∃ s₀ : S, ∀ s ≥ s₀, (c : WithTop OmegaOne) < s.val.2.val := by
    intro c
    have hU : {x : Y × Y | (c : WithTop OmegaOne) < x.2.val} ∈ 𝓝 p :=
      ((isOpen_ray c).preimage continuous_snd).mem_nhds (WithTop.coe_lt_top c)
    exact eventually_atTop.1 (hS.eventually hU)
  choose s hs using h₁
  by_cases hbdd : ∃ t : S, ∀ n, s n ≤ t
  · obtain ⟨t, ht⟩ := hbdd
    obtain ⟨m, hm⟩ := (hSA t.property).1
    have := hs (m + 1) t (ht (m + 1))
    rw [hm, WithTop.coe_lt_coe] at this
    exact (e_strictMono (Nat.lt_succ_self m)).not_gt this
  · push Not at hbdd
    -- The second coordinates of the `s n` are bounded below `ω₁`.
    have hval : ∀ n, ∃ c : OmegaOne, (s n).val.2.val = c := fun n =>
      WithTop.ne_top_iff_exists.1 (hSA (s n).property).2 |>.imp fun _ h => h.symm
    choose c hc using hval
    obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable (countable_range c)
    obtain ⟨t, ht⟩ := h₂ d
    obtain ⟨n, hn⟩ := hbdd t
    have := ht (s n) hn.le
    rw [hc n, WithTop.coe_lt_coe] at this
    exact (hd ⟨n, rfl⟩).not_gt this

/-- `Y × Y` is not radial. -/
theorem not_radialSpace : ¬ RadialSpace (Y × Y) := by
  intro h
  obtain ⟨S, hne, hlo, -, hSA, hS⟩ := h.out A p mem_closure_A
  exact not_tendsto S hSA hS

/-- `TBE-OP-10764` has a positive answer. -/
theorem curated100Frontier10764 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10764 :=
  ⟨Y × Y, inferInstance, inferInstance, wellFilteredSpace_of_soberSpace, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10764

end
end _Consolidated_036

-- Source: TbeOp10765.lean
section _Consolidated_037

/-!
# A rigid sequentially compact space that is not weakly locally compact (TBE-OP-10765)

The blocks `ω₁ · (n + 1)` with the down-set topology, together with a point whose neighbourhoods
contain all but finitely many blocks (`TopologyByExample.OmegaOneBlocks.Pt`), form a rigid
sequentially compact space that is not weakly locally compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10765

open TopologyByExample.OmegaOneBlocks

/-- TBE-OP-10765 has a positive answer: the blocks `ω₁ · (n + 1)` with the down-set topology,
together with a point whose neighbourhoods contain all but finitely many blocks, form a rigid
sequentially compact space that is not weakly locally compact. -/
theorem curated100Frontier10765 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10765 :=
  ⟨Pt, inferInstance, Pt.rigidSpace, Pt.seqCompactSpace, Pt.not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10765

end
end _Consolidated_037

-- Source: TbeOp10767.lean
section _Consolidated_038

/-!
# A countable dense homogeneous space with non-abelian fundamental group (TBE-OP-10767)

The Klein bottle is countable dense homogeneous
(`TopologyByExample.KleinBottleCDH.countableDenseHomogeneousSpace`), separable, and its fundamental
group is not abelian.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10767

open TopologyByExample.KleinBottle

/-- TBE-OP-10767 holds: the Klein bottle. -/
theorem curated100Frontier10767 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10767 := by
  have := KleinBottleCDH.secondCountableTopology
  exact ⟨KleinBottle, inferInstance, KleinBottleCDH.countableDenseHomogeneousSpace, inferInstance,
    not_abelianFundamentalGroupSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10767

end
end _Consolidated_038

-- Source: TbeOp10769.lean
section _Consolidated_039

/-!
# A biconnected realcompact space that is not Baire (TBE-OP-10769)

The union of the rationally tilted sheets over the Knaster–Kuratowski fan
(`TopologyByExample.KnasterKuratowskiSheets.Sheets`) is biconnected and realcompact but not a
Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10769

open TopologyByExample.KnasterKuratowskiSheets

/-- TBE-OP-10769 has a positive answer: the union of the rationally tilted sheets over the
Knaster–Kuratowski fan is biconnected and realcompact, but not a Baire space. -/
theorem curated100Frontier10769 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10769 :=
  ⟨Sheets, inferInstance, biconnectedSpace, realcompactSpace, not_baireSpace⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp10769

end
end _Consolidated_039

-- Source: TbeOp10772.lean
section _Consolidated_040

/-!
# TBE-OP-10772

The lower-set topology on a well-order of cardinality
`2 ^ 2 ^ 𝔠` is hereditarily separable and rigid.

The witness and lemmas are in `TopologyByExample.LowerSetWellOrder`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.LowerSetWellOrder

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10772

/-- `Curated100Frontier10772` holds: the lower-set topology on a well-order of cardinality
`2 ^ 2 ^ 𝔠` is hereditarily separable and rigid. -/
theorem curated100Frontier10772 : OpenProblems.FrontierMined.Curated100Frontier10772 := by
  let _ : TopologicalSpace Big := lowerTop Big
  have hX : ∀ U : Set Big, IsOpen U ↔ IsLowerSet U := fun _ ↦ Iff.rfl
  exact ⟨Big, _, hereditarilySeparableSpace hX, rigidSpace hX,
    not_le.2 two_pow_continuum_lt_mk_big⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10772

end
end _Consolidated_040

-- Source: TbeOp10782.lean
section _Consolidated_041

/-!
# TBE-OP-10782

TBE-OP-10782 has a positive answer: the fork over a free ultrafilter in `βℕ` is fully T₄, not
coherent, and has no nontrivial convergent sequence. The proof uses
`TopologyByExample.Spaces.BetaNatFork`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10782

open TopologyByExample.BetaNatFork

/-- TBE-OP-10782 has a positive answer: the fork over a free ultrafilter in `βℕ` is fully T₄,
not coherent, and has no nontrivial convergent sequence. -/
theorem curated100Frontier10782 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10782 :=
  ⟨ForkPt, inferInstance, ForkPt.fullyT4Space, ForkPt.not_coherentSpace,
    ForkPt.not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10782

end
end _Consolidated_041

-- Source: TbeOp10788.lean
section _Consolidated_042

/-!
# TBE-OP-10788

Many copies of an ultrafilter limit over `ℕ` form a
sequentially discrete space that is not countable dense homogeneous and has weight above `𝔠`.

The witness and lemmas are in `TopologyByExample.UltrafilterLimitFan`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal
open TopologyByExample.UltrafilterLimitFan

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10788

/-- `Curated100Frontier10788` holds: many copies of an ultrafilter limit over `ℕ` form a
sequentially discrete space that is not countable dense homogeneous and has weight above `𝔠`. -/
theorem curated100Frontier10788 : OpenProblems.FrontierMined.Curated100Frontier10788 :=
  ⟨PFan, inferInstance, inferInstance, not_countableDenseHomogeneousSpace,
    not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10788

end
end _Consolidated_042

-- Source: TbeOp10792.lean
section _Consolidated_043

/-!
# A locally connected submetrizable space without countable tightness (TBE-OP-10792)

Let `V = (List Bool → ℝ) × ((ℕ → Bool) → ℝ)` with the product topology, and let `X ⊆ V` be the set
of pairs `(g, h)` such that, for every branch `s : ℕ → Bool` of the binary tree, `g` converges to
`h s` along the prefixes of `s`. Then:

* `X` is convex, so it is locally (path) connected;
* the first projection is a continuous injection of `X` into the metrizable space
  `List Bool → ℝ` (limits are unique), so `X` is submetrizable;
* the point `0` lies in the closure of the set `A` of those `(g, h) ∈ X` with `h s = 1` for all
  but finitely many branches `s`, since the branches of the tree are almost disjoint; but any
  countable subset of `A` has `h s = 1` throughout at a common branch `s`, so `0` is not in its
  closure. Hence `X` does not have countable tightness.

The suggested witness, the cube `[0,1]^{ω₁}`, is compact and not metrizable, so it is not
submetrizable; this file uses the space above instead.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10792

attribute [local instance] Classical.propDecidable

/-- The prefix of length `n` of a branch `s` of the binary tree. -/
def pre (s : ℕ → Bool) (n : ℕ) : List Bool := (List.range n).map s

/-- Equal prefixes have equal lengths and come from branches agreeing below that length. -/
theorem preEq {s t : ℕ → Bool} {n m : ℕ} (h : pre s n = pre t m) :
    n = m ∧ ∀ i < n, s i = t i := by
  have hl := congrArg List.length h
  simp only [pre, List.length_map, List.length_range] at hl
  subst hl
  refine ⟨rfl, fun i hi => ?_⟩
  exact (List.map_inj_left.1 h) i (List.mem_range.2 hi)

/-- A branch meets a finite set of nodes only finitely often. -/
theorem finitePreMem (s : ℕ → Bool) (I : Finset (List Bool)) :
    {n | pre s n ∈ I}.Finite := by
  refine (I.finite_toSet).preimage ?_
  intro a _ b _ h
  exact (preEq h).1

/-- Two distinct branches share only finitely many nodes. -/
theorem finitePreCommon {s t : ℕ → Bool} (hst : s ≠ t) :
    {n | pre s n ∈ range (pre t)}.Finite := by
  obtain ⟨k, hk⟩ := Function.ne_iff.1 hst
  refine (finite_Iic k).subset ?_
  rintro n ⟨m, hm⟩
  by_contra hn
  simp only [mem_Iic, not_le] at hn
  exact hk ((preEq hm.symm).2 k ((preEq hm.symm).1 ▸ hn))

/-- The ambient product space. -/
abbrev V : Type := (List Bool → ℝ) × ((ℕ → Bool) → ℝ)

/-- The pairs `(g, h)` with `g` converging to `h s` along every branch `s`. -/
def carrier : Set V :=
  {p | ∀ s, Tendsto (fun n => p.1 (pre s n)) atTop (𝓝 (p.2 s))}

/-- The witness space. -/
abbrev Space : Type := carrier

/-- The carrier is convex. -/
theorem convexCarrier : Convex ℝ carrier := by
  intro p hp q hq a b _ _ _ s
  have := ((hp s).const_smul a).add ((hq s).const_smul b)
  simpa only [Prod.fst_add, Prod.smul_fst, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Prod.snd_add,
      Prod.smul_snd] using this

/-- The witness is locally connected. -/
theorem locallyConnected : LocallyConnectedSpace Space := by
  have := convexCarrier.locallyPathConnectedSpace
  infer_instance

/-- The witness is submetrizable. -/
theorem submetrizable : SubmetrizableSpace Space := by
  let φ : Space → (List Bool → ℝ) := fun p => (p : V).1
  have hinj : Function.Injective φ := by
    intro p q h
    apply Subtype.ext
    refine Prod.ext h (funext fun s => ?_)
    have hq := q.property s
    have hp := p.property s
    simp only [φ] at h
    rw [h] at hp
    exact tendsto_nhds_unique hp hq
  have hφ : Continuous φ := continuous_fst.comp continuous_subtypeVal
  refine ⟨⟨TopologicalSpace.induced φ inferInstance, continuous_iff_le_induced.1 hφ, ?_⟩⟩
  exact @Topology.IsEmbedding.metrizableSpace _ _ (TopologicalSpace.induced φ inferInstance) _ _
    φ (hinj.isEmbedding_induced)

/-- The zero point. -/
def zero : Space := ⟨0, fun _ => tendsto_const_nhds⟩

/-- The set of points `(g, h)` with `h s = 1` for all but finitely many branches `s`. -/
def bigA : Set Space := {p | {s | (p : V).2 s ≠ 1}.Finite}

/-- The nodes on which the approximant `approx I J` vanishes. -/
def zeroSet (I : Finset (List Bool)) (J : Finset (ℕ → Bool)) : Set (List Bool) :=
  (I : Set (List Bool)) ∪ ⋃ t ∈ J, range (pre t)

/-- The approximant of `zero` that vanishes on the nodes `I` and branches `J`. -/
noncomputable def approxV (I : Finset (List Bool)) (J : Finset (ℕ → Bool)) : V :=
  ((zeroSet I J)ᶜ.indicator 1, ((J : Set (ℕ → Bool))ᶜ).indicator 1)

/-- The approximants lie in the carrier. -/
theorem approxMem (I : Finset (List Bool)) (J : Finset (ℕ → Bool)) :
    approxV I J ∈ carrier := by
  intro s
  by_cases hs : s ∈ J
  · have h2 : (approxV I J).2 s = 0 := indicator_of_notMem (by simpa using hs) _
    rw [h2]
    refine tendsto_const_nhds.congr fun n => ?_
    refine (indicator_of_notMem ?_ _).symm
    simp only [mem_compl_iff, not_not]
    exact Or.inr (mem_biUnion hs ⟨n, rfl⟩)
  · have h2 : (approxV I J).2 s = 1 := indicator_of_mem (by simpa using hs) _
    rw [h2]
    have hfin : {n | pre s n ∈ zeroSet I J}.Finite := by
      have : {n | pre s n ∈ zeroSet I J} ⊆
          {n | pre s n ∈ I} ∪ ⋃ t ∈ J, {n | pre s n ∈ range (pre t)} := by
        intro n hn
        rcases hn with hn | hn
        · exact Or.inl hn
        · right
          simpa only [mem_range, mem_iUnion, mem_ofPred_eq, exists_prop] using hn
      refine (Set.Finite.subset ?_ this)
      refine (finitePreMem s I).union ?_
      exact J.finite_toSet.biUnion fun t ht => finitePreCommon fun h => hs (h ▸ ht)
    refine tendsto_const_nhds.congr' ?_
    have hev : ∀ᶠ n in atTop, pre s n ∉ zeroSet I J := by
      rw [← Nat.cofinite_eq_atTop]
      exact hfin.eventually_cofinite_notMem
    filter_upwards [hev] with n hn
    exact (indicator_of_mem (show pre s n ∈ (zeroSet I J)ᶜ from hn) (1 : List Bool → ℝ)).symm

/-- The approximant as a point of the witness. -/
noncomputable def approx (IJ : Finset (List Bool) × Finset (ℕ → Bool)) : Space :=
  ⟨approxV IJ.1 IJ.2, approxMem IJ.1 IJ.2⟩

/-- The approximants lie in `bigA`. -/
theorem approxMemA (IJ : Finset (List Bool) × Finset (ℕ → Bool)) : approx IJ ∈ bigA := by
  refine (IJ.2.finite_toSet).subset fun s hs => ?_
  by_contra h
  exact hs (indicator_of_mem (by simpa only [mem_compl_iff, SetLike.mem_coe] using h) _)

/-- The approximants converge to `zero`. -/
theorem tendstoApprox : Tendsto approx atTop (𝓝 zero) := by
  rw [tendsto_subtype_rng]
  refine Tendsto.prodMk_nhds ?_ ?_
  · rw [tendsto_pi_nhds]
    intro w
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop (({w}, ∅) : Finset (List Bool) × Finset (ℕ → Bool))]
      with IJ hIJ
    have hw : w ∈ IJ.1 := hIJ.1 (Finset.mem_singleton_self w)
    refine (indicator_of_notMem ?_ _).symm
    simp only [mem_compl_iff, not_not]
    exact Or.inl hw
  · rw [tendsto_pi_nhds]
    intro s
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop ((∅, {s}) : Finset (List Bool) × Finset (ℕ → Bool))]
      with IJ hIJ
    have hs : s ∈ IJ.2 := hIJ.2 (Finset.mem_singleton_self s)
    exact (indicator_of_notMem (by simpa using hs) _).symm

/-- The witness does not have countable tightness. -/
theorem notCountablyTight : ¬ CountablyTightSpace Space := by
  intro hT
  have hcl : zero ∈ closure bigA :=
    mem_closure_of_tendsto tendstoApprox (Eventually.of_forall approxMemA)
  obtain ⟨C, hCA, hCc, hzC⟩ := hT.out bigA zero hcl
  have hE : (⋃ p ∈ C, {s | (p : V).2 s ≠ 1}).Countable :=
    hCc.biUnion fun p hp => (hCA hp).countable
  obtain ⟨s, hs⟩ : ∃ s, s ∉ ⋃ p ∈ C, {s | (p : V).2 s ≠ 1} := by
    obtain ⟨f, hf⟩ := (Set.countable_iff_exists_subset_range.1 hE)
    refine ⟨fun n => !(f n n), fun hmem => ?_⟩
    obtain ⟨k, hk⟩ := hf hmem
    have := congrFun hk k
    simp only [Bool.eq_not_self] at this
  have hcont : Continuous fun p : Space => (p : V).2 s :=
    (continuous_apply s).comp (continuous_snd.comp continuous_subtypeVal)
  have hclosed : IsClosed {p : Space | (1 : ℝ) ≤ (p : V).2 s} :=
    isClosed_le continuous_const hcont
  have hsub : C ⊆ {p : Space | (1 : ℝ) ≤ (p : V).2 s} := by
    intro p hp
    have : (p : V).2 s = 1 := by
      by_contra hne
      exact hs (mem_biUnion hp hne)
    simp only [mem_ofPred_eq, this, Std.le_refl]
  have := closure_minimal hsub hclosed hzC
  simp only [zero, mem_ofPred_eq, Prod.snd_zero, Pi.zero_apply] at this
  norm_num at this

/-- TBE-OP-10792 has a positive answer. -/
theorem curated100Frontier10792 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10792 :=
  ⟨Space, inferInstance, locallyConnected, submetrizable, notCountablyTight⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10792

end
end _Consolidated_043

-- Source: TbeOp10793.lean
section _Consolidated_044

/-!
# TBE-OP-10793

TBE-OP-10793 has a positive answer: `CocountableLevelsSpace` is perfectly normal, has weight at most
`𝔠`, and does not have countable tightness. The proof uses
`TopologyByExample.Spaces.CocountableLevelsSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10793

/-- TBE-OP-10793 has a positive answer: `CocountableLevelsSpace` is perfectly normal, has
weight at most `𝔠`, and does not have countable tightness. -/
theorem curated100Frontier10793 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10793 :=
  ⟨CocountableLevelsSpace, inferInstance, inferInstance, inferInstance,
    CocountableLevelsSpace.notCountablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10793

end
end _Consolidated_044

-- Source: TbeOp10799.lean
section _Consolidated_045

/-!
# A locally compact space without convergent sequences that is not countably paracompact
(TBE-OP-10799)

Let `B ⊆ βℝ` (the space of ultrafilters on the discrete set `ℝ`) consist of the ultrafilters
containing a countable set; it is open. The space is the open subspace of `βℝ × βℕ` formed by
`B × βℕ` together with the rows `βℝ × {n}`, `n ∈ ℕ`.

* An open subspace of a compact Hausdorff space is locally compact, so every point has a
  closed compact neighbourhood.
* `βℝ` and `βℕ` are extremally disconnected and Hausdorff, so their convergent sequences are
  eventually constant; hence the same holds in the product and in the subspace, which therefore
  has no injective convergent sequence.
* Cover the space by `B × βℕ` and the rows. Fix an ultrafilter `u` containing all co-countable
  sets, so `u ∉ B`. In an open refinement, the point `(u, n)` lies in a member contained in the
  `n`-th row, which contains a point `(a_n, n)` with `a_n` principal. The closure in `βℝ` of the
  countably many `a_n` lies in `B`, so its product with `βℕ` is a compact subset of the space
  meeting infinitely many members of the refinement; the refinement is not locally finite.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10799

/-- The ultrafilters on `ℝ` that contain a countable set. -/
def B : Set (Ultrafilter ℝ) := {u | ∃ C : Set ℝ, C.Countable ∧ C ∈ u}

/-- The points of `βℝ × βℕ` whose first coordinate lies in `B` or whose second coordinate is
principal. -/
def S : Set (Ultrafilter ℝ × Ultrafilter ℕ) := {p | p.1 ∈ B ∨ ∃ n : ℕ, p.2 = pure n}

/-- The space: the subspace `S` of `βℝ × βℕ`. -/
abbrev Space : Type := S

/-- The set `B` is open. -/
theorem isOpen_B : IsOpen B := by
  have : B = ⋃ C : {C : Set ℝ // C.Countable}, {u : Ultrafilter ℝ | (C : Set ℝ) ∈ u} := by
    ext u
    simp only [B, mem_ofPred_eq, mem_iUnion, Subtype.exists, exists_prop]
  rw [this]
  exact isOpen_iUnion fun C ↦ ultrafilter_isOpen_basic _

/-- An ultrafilter on `ℕ` equals `pure n` exactly when it contains `{n}`. -/
theorem eq_pure_iff {v : Ultrafilter ℕ} {n : ℕ} : v = pure n ↔ ({n} : Set ℕ) ∈ v := by
  constructor
  · rintro rfl
    exact Ultrafilter.mem_pure.2 rfl
  · intro h
    exact Ultrafilter.eq_of_le (le_pure_iff.2 h)

/-- The set `S` is open. -/
theorem isOpen_S : IsOpen S := by
  have : S = Prod.fst ⁻¹' B ∪ ⋃ n : ℕ, Prod.snd ⁻¹' {v : Ultrafilter ℕ | ({n} : Set ℕ) ∈ v} := by
    ext p
    simp only [S, eq_pure_iff, mem_ofPred_eq, preimage_ofPred_eq, mem_union, mem_preimage,
        mem_iUnion]
  rw [this]
  exact (isOpen_B.preimage continuous_fst).union
    (isOpen_iUnion fun n ↦ (ultrafilter_isOpen_basic _).preimage continuous_snd)

/-- The space is locally relatively compact. -/
theorem locallyRelativelyCompactSpace : TopologyByExample.LocallyRelativelyCompactSpace Space := by
  have : LocallyCompactSpace Space := isOpen_S.locallyCompactSpace
  refine TopologyByExample.locallyRelativelyCompactSpace_iff_closed.2 fun x ↦ ?_
  obtain ⟨K, hKc, hK⟩ := exists_compact_mem_nhds x
  exact ⟨K, hK, hKc.isClosed, hKc⟩

/-- Convergent sequences of ultrafilters are eventually constant. -/
theorem eventually_eq_of_tendsto {α : Type} {u : ℕ → Ultrafilter α} {x : Ultrafilter α}
    (h : Tendsto u atTop (𝓝 x)) : ∀ᶠ n in atTop, u n = x := by
  have := TopologyByExample.extremallyDisconnected_ultrafilter α
  have : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter α) :=
    TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected
  exact TopologyByExample.SequentiallyDiscreteSpace.eventually_eq_of_tendsto u x h

/-- The space has no injective convergent sequence. -/
theorem not_hasNontrivialConvergentSequence :
    ¬ TopologyByExample.HasNontrivialConvergentSequence Space := by
  rintro ⟨f, x, hinj, hfx⟩
  have h := continuous_subtypeVal.tendsto x |>.comp hfx
  have h1 := eventually_eq_of_tendsto ((continuous_fst.tendsto _).comp h)
  have h2 := eventually_eq_of_tendsto ((continuous_snd.tendsto _).comp h)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (h1.and h2)
  have heq : ∀ n ≥ N, f n = x := fun n hn ↦
    Subtype.ext (Prod.ext (hN n hn).1 (hN n hn).2)
  exact absurd (hinj ((heq N le_rfl).trans (heq (N + 1) (Nat.le_succ N)).symm)) (by omega)

/-- The co-countable filter on `ℝ` is proper. -/
theorem cocountable_neBot : (Filter.cocountable : Filter ℝ).NeBot := by
  rw [Filter.neBot_iff, Ne, ← Filter.empty_mem_iff_bot, Filter.mem_cocountable, compl_empty]
  exact Set.not_countable_univ

/-- An ultrafilter on `ℝ` containing every co-countable set. -/
noncomputable def u₀ : Ultrafilter ℝ :=
  @Ultrafilter.of _ Filter.cocountable cocountable_neBot

/-- The ultrafilter `u₀` contains no countable set. -/
theorem u₀_notMem_B : u₀ ∉ B := by
  have := cocountable_neBot
  rintro ⟨C, hC, hCu⟩
  have hc : Cᶜ ∈ (Filter.cocountable : Filter ℝ) := by
    rw [Filter.mem_cocountable, compl_compl]
    exact hC
  exact (Ultrafilter.compl_mem_iff_notMem.1 (Ultrafilter.of_le _ hc)) hCu

/-- The point of the `n`-th row with first coordinate `a`. -/
def rowPoint (n : ℕ) (a : Ultrafilter ℝ) : Space := ⟨(a, pure n), Or.inr ⟨n, rfl⟩⟩

/-- The points of a row depend continuously on the first coordinate. -/
theorem continuous_rowPoint (n : ℕ) : Continuous (rowPoint n) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The `n`-th row. -/
def row (n : ℕ) : Set Space := {x | x.val.2 = pure n}

/-- The space is not countably paracompact. -/
theorem not_countablyParacompactSpace :
    ¬ TopologyByExample.CountablyParacompactSpace Space := by
  rintro ⟨h⟩
  let Bpart : Set Space := {x | x.val.1 ∈ B}
  have hBpart : IsOpen Bpart := isOpen_B.preimage (continuous_fst.comp continuous_subtypeVal)
  have hrow : ∀ n, IsOpen (row n) := fun n ↦ by
    have : row n = (fun x : Space ↦ x.val.2) ⁻¹' {v | ({n} : Set ℕ) ∈ v} := by
      ext x
      simp only [row, eq_pure_iff, mem_ofPred_eq, preimage_ofPred_eq]
    rw [this]
    exact (ultrafilter_isOpen_basic _).preimage (continuous_snd.comp continuous_subtypeVal)
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ := h (insert Bpart (range row))
    ((countable_range row).insert _)
    (by
      rintro _ (rfl | ⟨n, rfl⟩)
      · exact hBpart
      · exact hrow n)
    (by
      refine eq_univ_of_forall fun x ↦ ?_
      rcases x.property with hx | ⟨n, hn⟩
      · exact ⟨Bpart, mem_insert _ _, hx⟩
      · exact ⟨row n, mem_insert_of_mem _ ⟨n, rfl⟩, hn⟩)
  have hv : ∀ n, ∃ v ∈ V, rowPoint n u₀ ∈ v := fun n ↦ by
    obtain ⟨v, hvV, hv⟩ := mem_sUnion.1 (hVcov.symm ▸ mem_univ (rowPoint n u₀))
    exact ⟨v, hvV, hv⟩
  choose v hvV hvu using hv
  have hvrow : ∀ n, v n ⊆ row n := by
    intro n
    obtain ⟨w, hw, hvw⟩ := hVref (v n) (hvV n)
    rcases hw with rfl | ⟨k, rfl⟩
    · exact absurd (hvw (hvu n)) u₀_notMem_B
    · have hk : (pure n : Ultrafilter ℕ) = pure k := hvw (hvu n)
      obtain rfl := Ultrafilter.pure_injective hk
      exact hvw
  have ha : ∀ n, ∃ a : ℝ, rowPoint n (pure a) ∈ v n := fun n ↦
    denseRange_pure.exists_mem_open ((hVo _ (hvV n)).preimage (continuous_rowPoint n))
      ⟨u₀, hvu n⟩
  choose a ha using ha
  let K : Set (Ultrafilter ℝ × Ultrafilter ℕ) := {u : Ultrafilter ℝ | range a ∈ u} ×ˢ univ
  have hKS : K ⊆ S := fun p hp ↦ Or.inl ⟨range a, countable_range a, hp.1⟩
  have hK : IsCompact (Subtype.val ⁻¹' K : Set Space) := by
    rw [Subtype.isCompact_iff, Subtype.image_preimage_coe, inter_eq_right.2 hKS]
    exact (ultrafilter_isClosed_basic _).isCompact.prod isCompact_univ
  have hfin := hVlf.finite_nonempty_inter_compact hK
  refine (infinite_of_injective_forall_mem (f := fun n ↦ (⟨v n, hvV n⟩ : V)) ?_ ?_) hfin
  · intro m n hmn
    have hmn' : v m = v n := congrArg Subtype.val hmn
    have hm := hvrow n (hmn' ▸ ha m)
    exact Ultrafilter.pure_injective hm
  · intro n
    exact ⟨rowPoint n (pure (a n)), ha n, Ultrafilter.mem_pure.2 ⟨n, rfl⟩, mem_univ _⟩

/-- Resolution of `TBE-OP-10799`: the subspace `(B × βℕ) ∪ (βℝ × ℕ)` of `βℝ × βℕ` is locally
relatively compact, not countably paracompact, and has no nontrivial convergent sequence. -/
theorem curated100Frontier10799 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10799 :=
  ⟨Space, inferInstance, locallyRelativelyCompactSpace, not_countablyParacompactSpace,
    not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10799

end
end _Consolidated_045

-- Source: TbeOp10803.lean
section _Consolidated_046

/-!
# A non-rigid space with the fixed point property that is not a d-space

Take two disjoint copies of `ℕ`, with no order relation between the copies, and add a top
element; give the result the topology whose open sets are its upper sets. Continuous self-maps
are the monotone ones. A monotone map `f` either fixes the top, or sends every element into
the set below `m := f ⊤`; since `m` has only finitely many elements below it, a minimal
`x ≤ m` with `f x ≤ x` is a fixed point. Exchanging the two copies is a nontrivial homeomorphism.
The first copy is directed and its only upper bound is the top, which does not lie in its closure
(the lower set it generates), so the space is not a d-space.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp10803.exists_fixed_of_monotone`
* `TopologyByExample.OpenProblems.Solutions.TbeOp10803.curated100Frontier10803`

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10803

open TopologyByExample.OpenProblems.FrontierMined

/-- A monotone self-map of a partial order with a top element, in which every element other than
the top has finitely many elements below it, has a fixed point. -/
theorem exists_fixed_of_monotone {α : Type*} [PartialOrder α] [OrderTop α]
    (hfin : ∀ x ≠ (⊤ : α), (Iic x).Finite) {f : α → α} (hf : Monotone f) : ∃ x, f x = x := by
  by_cases htop : f ⊤ = ⊤
  · exact ⟨⊤, htop⟩
  have hS : {x | x ≤ f ⊤ ∧ f x ≤ x}.Finite := (hfin _ htop).subset fun x hx ↦ hx.1
  obtain ⟨y, ⟨hym, hyf⟩, hmin⟩ := hS.exists_minimal ⟨f ⊤, le_rfl, hf le_top⟩
  exact ⟨y, (Minimal.eq_of_le ⟨⟨hym, hyf⟩, hmin⟩ ⟨hyf.trans hym, hf hyf⟩ hyf)⟩

/-- Two copies of `ℕ` side by side, with a top element added. -/
abbrev TwoChainsTop : Type := WithTop (ℕ ⊕ ℕ)

/-- Below a point of `TwoChainsTop` other than the top there are finitely many points. -/
theorem twoChainsTop_finite_Iic (x : TwoChainsTop) (hx : x ≠ ⊤) : (Iic x).Finite := by
  obtain ⟨y | y, rfl⟩ := WithTop.ne_top_iff_exists.1 hx
  · refine (((finite_Iic y).image Sum.inl).image WithTop.some).subset fun z hz ↦ ?_
    induction z with
    | top => exact absurd hz (by simp)
    | coe z =>
      have hz' := WithTop.coe_le_coe.1 hz
      cases z with
      | inl k => exact ⟨_, ⟨k, Sum.inl_le_inl_iff.1 hz', rfl⟩, rfl⟩
      | inr k => exact absurd hz' Sum.not_inr_le_inl
  · refine (((finite_Iic y).image Sum.inr).image WithTop.some).subset fun z hz ↦ ?_
    induction z with
    | top => exact absurd hz (by simp)
    | coe z =>
      have hz' := WithTop.coe_le_coe.1 hz
      cases z with
      | inr k => exact ⟨_, ⟨k, Sum.inr_le_inr_iff.1 hz', rfl⟩, rfl⟩
      | inl k => exact absurd hz' Sum.not_inl_le_inr

/-- Two side-by-side copies of `ℕ` with a top, in the upper set topology, have the fixed point
property, are not rigid and are not a d-space. -/
theorem curated100Frontier10803 : Curated100Frontier10803 := by
  let : TopologicalSpace TwoChainsTop := Topology.upperSet _
  have hspec : ∀ x y : TwoChainsTop, SpecLE x y ↔ x ≤ y := fun x y ↦
    specLE_iff_specializes.trans IsUpperSet.specializes_iff_le
  refine ⟨TwoChainsTop, inferInstance, ⟨fun f hf ↦ exists_fixed_of_monotone
    twoChainsTop_finite_Iic (IsUpperSet.monotone_iff_continuous.2 hf)⟩, fun hD ↦ ?_,
    fun hR ↦ ?_⟩
  · let D : Set TwoChainsTop := range fun n : ℕ ↦ ((Sum.inl n : ℕ ⊕ ℕ) : TwoChainsTop)
    have hdir : DirectedOn SpecLE D := by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
      refine ⟨_, ⟨max i j, rfl⟩, (hspec _ _).2 ?_, (hspec _ _).2 ?_⟩ <;>
        exact WithTop.coe_le_coe.2 (Sum.inl_le_inl_iff.2 (by omega))
    obtain ⟨s, hs, hcl⟩ := hD.exists_lub_and_mem_closure D ⟨_, 0, rfl⟩ hdir
    rw [IsUpperSet.closure_eq_lowerClosure] at hcl
    obtain ⟨_, ⟨n, rfl⟩, hsn⟩ := hcl
    have h := (hspec _ _).1 (hs.1 _ ⟨n + 1, rfl⟩)
    have := Sum.inl_le_inl_iff.1 (WithTop.coe_le_coe.1 (h.trans hsn))
    omega
  · have h := congrArg (fun h : TwoChainsTop ≃ₜ TwoChainsTop ↦ h ((Sum.inl 0 : ℕ ⊕ ℕ) :
      TwoChainsTop)) (hR.out
        { toEquiv := (OrderIso.sumComm ℕ ℕ).withTopCongr.toEquiv
          continuous_toFun :=
            IsUpperSet.monotone_iff_continuous.1 (OrderIso.sumComm ℕ ℕ).withTopCongr.monotone
          continuous_invFun :=
            IsUpperSet.monotone_iff_continuous.1
              (OrderIso.sumComm ℕ ℕ).withTopCongr.symm.monotone })
    simp only [Homeomorph.homeomorph_mk_coe, RelIso.coe_fn_toEquiv, OrderIso.withTopCongr_apply,
        WithTop.map_coe, OrderIso.sumComm_apply, Sum.swap_inl, Homeomorph.refl_apply, id_eq,
        WithTop.coe_inj, reduceCtorEq] at h

end TopologyByExample.OpenProblems.Solutions.TbeOp10803

end
end _Consolidated_046

-- Source: TbeOp10804.lean
section _Consolidated_047

/-!
# A rigid locally arc connected space that is not a `d`-space (TBE-OP-10804)

Replace each rational `q` of the real line by a finite chain of length `encode q + 2` and keep each
irrational as a single point, ordered lexicographically, and give the result its upper topology.

* Two points have the same real coordinate exactly when the closed interval between them is
  finite, so an order automorphism permutes the chains, preserving their lengths; as the lengths
  of the rational chains are distinct, it fixes each of them, and then by density it fixes every
  point. A homeomorphism of an upper topology is an order automorphism, so the space is rigid.
* Above every point lies an injective continuous copy of the real line, so the space is locally
  arc connected (`TopologyByExample.UpperRay.locallyInjectivelyPathConnectedSpace`).
* The whole space is directed and has no largest element, so it is not a `d`-space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function Topology.WithUpper

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10804

open Classical in
/-- The length of the chain replacing a real number: `encode q + 2` at a rational `q`, and `1`
elsewhere. -/
noncomputable def len (r : ℝ) : ℕ :=
  if h : ∃ q : ℚ, (q : ℝ) = r then Encodable.encode h.choose + 2 else 1

/-- The length at a rational. -/
theorem lenRat (q : ℚ) : len q = Encodable.encode q + 2 := by
  have h : ∃ q' : ℚ, (q' : ℝ) = q := ⟨q, rfl⟩
  rw [len, dite_eq_left h]
  congr 2
  exact_mod_cast h.choose_spec

/-- The length at an irrational. -/
theorem lenIrr {r : ℝ} (h : ¬ ∃ q : ℚ, (q : ℝ) = r) : len r = 1 := by
  rw [len, dite_eq_right h]

/-- Every length is positive. -/
theorem lenPos (r : ℝ) : 0 < len r := by
  unfold len; split_ifs <;> omega

/-- The decorated line: pairs `(r, i)` with `i < len r`, ordered lexicographically. -/
abbrev Base : Type := {p : ℝ ×ₗ ℕ // (ofLex p).2 < len (ofLex p).1}

/-- The real coordinate. -/
def fst (a : Base) : ℝ := (ofLex a.val).1

/-- The position in the chain. -/
def snd (a : Base) : ℕ := (ofLex a.val).2

/-- A point of the decorated line. -/
def mk (r : ℝ) (i : ℕ) (h : i < len r) : Base := ⟨toLex (r, i), h⟩

/-- The real coordinate of `mk`. -/
theorem fstMk (r : ℝ) (i : ℕ) (h : i < len r) : fst (mk r i h) = r := rfl

/-- The position of `mk`. -/
theorem sndMk (r : ℝ) (i : ℕ) (h : i < len r) : snd (mk r i h) = i := rfl

/-- Positions are below the length. -/
theorem sndLt (a : Base) : snd a < len (fst a) := a.property

/-- Points are determined by their coordinates. -/
theorem extFstSnd {a b : Base} (h1 : fst a = fst b) (h2 : snd a = snd b) : a = b := by
  apply Subtype.ext
  apply ofLex.injective
  exact Prod.ext h1 h2

/-- The lexicographic order. -/
theorem ltIff {a b : Base} : a < b ↔ fst a < fst b ∨ fst a = fst b ∧ snd a < snd b :=
  Prod.Lex.lt_iff

/-- The real coordinate is monotone. -/
theorem fstMono {a b : Base} (h : a ≤ b) : fst a ≤ fst b := by
  rcases h.lt_or_eq with h | rfl
  · rcases ltIff.1 h with h | h
    · exact h.le
    · exact h.1.le
  · exact le_rfl

/-- The block of a real number is finite. -/
theorem blockFinite (r : ℝ) : {c : Base | fst c = r}.Finite := by
  refine Set.Finite.of_finite_image (f := snd) ?_ ?_
  · exact (Set.finite_Iio (len r)).subset (by
      rintro _ ⟨c, hc, rfl⟩; exact hc ▸ sndLt c)
  · intro a ha b hb hab
    exact extFstSnd (ha.trans hb.symm) hab

/-- A closed interval is finite exactly when its endpoints have the same real coordinate. -/
theorem iccFiniteIff {a b : Base} (hab : a ≤ b) : (Icc a b).Finite ↔ fst a = fst b := by
  constructor
  · intro hfin
    by_contra hne
    have hlt : fst a < fst b := lt_of_le_of_ne (fstMono hab) hne
    have hinf : (Ioo (fst a) (fst b)).Infinite := Set.Ioo_infinite hlt
    apply hinf
    refine Set.Finite.of_finite_image (f := fun r => mk r 0 (lenPos r)) (hfin.subset ?_) ?_
    · rintro _ ⟨r, hr, rfl⟩
      exact ⟨le_of_lt (ltIff.2 (Or.inl hr.1)), le_of_lt (ltIff.2 (Or.inl hr.2))⟩
    · intro r _ s _ h
      exact congrArg fst h
  · intro h
    refine (blockFinite (fst a)).subset fun c hc => ?_
    exact le_antisymm (h ▸ fstMono hc.2) (fstMono hc.1)

/-- Same real coordinate, as a finiteness condition. -/
theorem sameIff {a b : Base} : fst a = fst b ↔ (Icc (min a b) (max a b)).Finite := by
  rcases le_total a b with h | h
  · rw [min_eq_left h, max_eq_right h, iccFiniteIff h]
  · rw [min_eq_right h, max_eq_left h, iccFiniteIff h, eq_comm]

/-- Order isomorphisms preserve the relation of having the same real coordinate. -/
theorem sameMap (φ : Base ≃o Base) {a b : Base} : fst (φ a) = fst (φ b) ↔ fst a = fst b := by
  rw [sameIff, sameIff, ← φ.map_inf, ← φ.map_sup, ← φ.image_Icc]
  exact Set.finite_image_iff φ.injective.injOn

/-- The block of `r` has `len r` points. -/
theorem cardBlock (r : ℝ) : Nat.card {c : Base | fst c = r} = len r := by
  rw [← Nat.card_fin (len r)]
  refine Nat.card_congr
    { toFun := fun c => ⟨snd c.val, lt_of_lt_of_eq (sndLt c.val) (congrArg len c.property)⟩
      invFun := fun i => ⟨mk r i i.isLt, rfl⟩
      left_inv := fun c => Subtype.ext (extFstSnd c.property.symm rfl)
      right_inv := fun i => rfl }

/-- Order isomorphisms preserve the lengths of blocks. -/
theorem lenMap (φ : Base ≃o Base) (a : Base) : len (fst (φ a)) = len (fst a) := by
  rw [← cardBlock, ← cardBlock]
  have himg : φ '' {c : Base | fst c = fst a} = {c : Base | fst c = fst (φ a)} := by
    ext c
    constructor
    · rintro ⟨d, hd, rfl⟩
      exact (sameMap φ).2 hd
    · intro hc
      refine ⟨φ.symm c, ?_, φ.apply_symm_apply c⟩
      have := (sameMap φ (a := φ.symm c) (b := a)).1 (by rw [φ.apply_symm_apply]; exact hc)
      exact this
  rw [← himg, Nat.card_image_of_injective φ.injective]

/-- Order isomorphisms fix the real coordinate of rational points. -/
theorem fstMapRat (φ : Base ≃o Base) (a : Base) (q : ℚ) (hq : fst a = q) :
    fst (φ a) = q := by
  have hl := lenMap φ a
  rw [hq, lenRat] at hl
  by_cases h : ∃ q' : ℚ, (q' : ℝ) = fst (φ a)
  · obtain ⟨q', hq'⟩ := h
    rw [← hq', lenRat] at hl
    have : q' = q := Encodable.encode_injective (by omega)
    rw [← hq', this]
  · rw [lenIrr h] at hl
    omega

/-- An order automorphism does not lower positions in rational blocks. -/
theorem leSnd (φ : Base ≃o Base) (q : ℚ) :
    ∀ (i : ℕ) (h : i < len q), i ≤ snd (φ (mk q i h)) := by
  intro i
  induction i with
  | zero => intro _; exact Nat.zero_le _
  | succ i ih =>
    intro h
    have hi : i < len q := by omega
    have hlt : mk q i hi < mk q (i + 1) h := ltIff.2 (Or.inr ⟨rfl, Nat.lt_succ_self i⟩)
    have hφ := φ.strictMono hlt
    rw [ltIff, fstMapRat φ _ q rfl, fstMapRat φ _ q rfl] at hφ
    rcases hφ with h' | h'
    · exact absurd h' (lt_irrefl _)
    · exact Nat.succ_le_of_lt ((ih hi).trans_lt h'.2)

/-- Order automorphisms fix rational points. -/
theorem fixRat (φ : Base ≃o Base) (a : Base) (q : ℚ) (hq : fst a = q) : φ a = a := by
  have h1 : fst (φ a) = fst a := (fstMapRat φ a q hq).trans hq.symm
  have ha : a = mk q (snd a) (hq ▸ sndLt a) := extFstSnd hq rfl
  have hb : φ a = mk q (snd (φ a)) (by rw [← fstMapRat φ a q hq]; exact sndLt _) :=
    extFstSnd (fstMapRat φ a q hq) rfl
  have i1 : snd a ≤ snd (φ a) := by
    have := leSnd φ q (snd a) (hq ▸ sndLt a)
    rwa [← ha] at this
  have i2 : snd (φ a) ≤ snd a := by
    have := leSnd φ.symm q (snd (φ a)) (by rw [← fstMapRat φ a q hq]; exact sndLt _)
    rwa [← hb, φ.symm_apply_apply] at this
  exact extFstSnd h1 (le_antisymm i2 i1)

/-- The decorated line is rigid as an order. -/
theorem orderRigid (φ : Base ≃o Base) (a : Base) : φ a = a := by
  by_cases hq : ∃ q : ℚ, (q : ℝ) = fst a
  · obtain ⟨q, hq⟩ := hq
    exact fixRat φ a q hq.symm
  by_contra hne
  rcases lt_trichotomy (fst (φ a)) (fst a) with h | h | h
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
    have hc : mk q 0 (lenPos q) < a := ltIff.2 (Or.inl hq2)
    have := φ.strictMono hc
    rw [fixRat φ (mk q 0 (lenPos q)) q (fstMk _ _ _), ltIff] at this
    rcases this with h' | h'
    · exact absurd (hq1.trans h') (lt_irrefl _)
    · exact absurd (h'.1 ▸ hq1) (lt_irrefl _)
  · apply hne
    have hl : len (fst a) = 1 := lenIrr hq
    have h1 := sndLt a
    have h2 := sndLt (φ a)
    rw [hl] at h1
    rw [h, hl] at h2
    exact extFstSnd h (by omega)
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
    have hc : a < mk q 0 (lenPos q) := ltIff.2 (Or.inl hq1)
    have := φ.strictMono hc
    rw [fixRat φ (mk q 0 (lenPos q)) q (fstMk _ _ _), ltIff] at this
    rcases this with h' | h'
    · exact absurd (h'.trans hq2) (lt_irrefl _)
    · exact absurd (h'.1 ▸ hq2) (lt_irrefl _)

/-- The decorated line with its upper topology. -/
abbrev Space : Type := Topology.WithUpper Base

/-- A homeomorphism of an upper topology is monotone. -/
theorem homeoMono {T : Type*} [PartialOrder T] [TopologicalSpace T] [Topology.IsUpper T]
    (h : T ≃ₜ T) {x y : T} (hxy : x ≤ y) : h x ≤ h y := by
  have hs : y ⤳ x := specializes_iff_mem_closure.2 (by
    rw [Topology.IsUpper.closure_singleton]; exact hxy)
  have := specializes_iff_mem_closure.1 (hs.map h.continuous)
  rwa [Topology.IsUpper.closure_singleton] at this

/-- The decorated line with its upper topology is rigid. -/
theorem rigid : RigidSpace Space := by
  refine ⟨fun h => ?_⟩
  let φ : Base ≃o Base :=
    { toEquiv := h.toEquiv
      map_rel_iff' := fun {a b} => ⟨fun hab => by
          have := homeoMono h.symm (x := h a) (y := h b) hab
          exact ((h.symm_apply_apply a).symm.trans_le this).trans_eq (h.symm_apply_apply b),
        fun hab => homeoMono h hab⟩ }
  ext x
  exact orderRigid φ x

/-- An increasing real line above a real coordinate. -/
noncomputable def line (x : ℝ) (t : ℝ) : Space := toUpper (mk (x + 1 + Real.exp t) 0 (lenPos _))

/-- Above every point lies an injective continuous real line. -/
theorem existsLine (m : Space) :
    ∃ g : ℝ → Space, Continuous g ∧ Injective g ∧ ∀ r, m < g r := by
  refine ⟨line (fst (ofUpper m)), ?_, ?_, fun t => ?_⟩
  · refine continuous_iff_continuousAt.2 fun t => ?_
    refine Topology.IsUpper.tendsto_nhds_iff_lt.2 fun y hy => ?_
    have hy' : fst (ofUpper y) < fst (ofUpper m) + 1 + Real.exp t := by
      rcases ltIff.1 (toUpper_lt_toUpper.1 hy) with h | h
      · exact h
      · exact absurd h.2 (Nat.not_lt_zero _)
    have hc : Continuous fun t : ℝ => fst (ofUpper m) + 1 + Real.exp t :=
      continuous_const.add Real.continuous_exp
    filter_upwards [(hc.tendsto t).eventually_const_lt hy'] with s hs
    exact toUpper_lt_toUpper.2 (ltIff.2 (Or.inl hs))
  · intro s t hst
    have := congrArg (fun z : Space => fst (ofUpper z)) hst
    simp only [line, ofUpper_toUpper, fstMk, add_right_inj] at this
    exact Real.exp_injective this
  · change ofUpper m < mk _ 0 _
    refine ltIff.2 (Or.inl ?_)
    rw [fstMk]
    linarith [Real.exp_pos t]

/-- The specialisation order is the order of the line. -/
theorem specLEIff {x y : Space} : SpecLE x y ↔ x ≤ y := by
  rw [SpecLE, Topology.IsUpper.closure_singleton]; rfl

/-- The decorated line with its upper topology is not a `d`-space: the whole space is directed
and has no supremum. -/
theorem notDSpace : ¬ DSpace Space := by
  intro hd
  obtain ⟨s, hs, -⟩ := hd.exists_lub_and_mem_closure univ ⟨toUpper (mk 0 0 (lenPos 0)), mem_univ _⟩
    (fun x _ y _ =>
    ⟨max x y, mem_univ _, specLEIff.2 (le_max_left x y), specLEIff.2 (le_max_right x y)⟩)
  obtain ⟨g, -, -, hg⟩ := existsLine s
  exact (specLEIff.1 (hs.1 (g 0) (mem_univ _))).not_gt (hg 0)

/-- TBE-OP-10804 has a positive answer: the decorated real line with its upper topology is
locally arc connected and rigid but not a `d`-space. -/
theorem curated100Frontier10804 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10804 :=
  ⟨Space, inferInstance, UpperRay.locallyInjectivelyPathConnectedSpace existsLine, rigid, notDSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10804

end
end _Consolidated_047

-- Source: TbeOp10821.lean
section _Consolidated_048

/-!
# An arc connected rigid space that is not well-filtered (TBE-OP-10821)

The open rigid dendrite with a cofinite trace on an infinite closed discrete set
(`TopologyByExample.CofiniteTrace`) is arc connected and rigid but not well-filtered.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologyByExample
open TopologyByExample.CofiniteTrace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10821

/-- TBE-OP-10821: an arc connected rigid space that is not well-filtered. -/
theorem curated100Frontier10821 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10821 := by
  have : LocallyCompactSpace OpenRigidDendrite := OpenRigidDendrite.locallyCompactSpace
  have : SigmaCompactSpace OpenRigidDendrite := OpenRigidDendrite.sigmaCompactSpace
  have : PathConnectedSpace OpenRigidDendrite := OpenRigidDendrite.pathConnectedSpace
  have : InjectivelyPathConnectedSpace OpenRigidDendrite :=
    injectivelyPathConnectedSpace_of_t2_pathPreconnected
  have : ArcConnectedSpace OpenRigidDendrite := .of_injectivelyPathConnectedSpace
  have : RigidSpace OpenRigidDendrite := OpenRigidDendrite.rigidSpace
  obtain ⟨A, hA, hcl⟩ := exists_infinite_discrete OpenRigidDendrite.not_compactSpace
  exact ⟨Traced A, inferInstance, arcConnectedSpace hcl, rigidSpace hA hcl,
    not_wellFilteredSpace hA⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10821

end
end _Consolidated_048

-- Source: TbeOp10822.lean
section _Consolidated_049

/-!
# TBE-OP-10822

An arc-connected P-space that is not locally path connected.

The witness and lemmas are in `TopologyByExample.ArcConnectedPSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.ArcConnectedPSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10822

/-- Resolution of `TBE-OP-10822`: an arc-connected P-space that is not locally path connected. -/
theorem curated100Frontier10822 : Curated100Frontier10822 :=
  ⟨W, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_locallyConnectedSpace inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10822

end
end _Consolidated_049

-- Source: TbeOp10828.lean
section _Consolidated_050

/-!
# TBE-OP-10828

TBE-OP-10828 holds: a locally compact space of cardinality `𝔠` need not have weight at most `𝔠`. The
proof uses `TopologyByExample.Spaces.PwoUpperSetTree`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10828

open TopologyByExample.PwoUpperSetTree

/-- TBE-OP-10828 holds: a locally compact space of cardinality `𝔠` need not have weight at most
`𝔠`. -/
theorem curated100Frontier10828 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10828 :=
  ⟨Node, inferInstance, mk_node, locallyCompactSpace, not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10828

end
end _Consolidated_050

-- Source: TbeOp10834.lean
section _Consolidated_051

/-!
# A locally connected, sequentially discrete space containing `βℕ` (TBE-OP-10834)

`βℕ` with the real line adjoined (`TopologyByExample.BetaRealExt`) is locally connected,
sequentially discrete and contains a copy of `βℕ`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10834

/-- TBE-OP-10834 holds: `βℕ` embeds in a locally connected, sequentially discrete space. -/
theorem curated100Frontier10834 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10834 :=
  ⟨BetaRealExt, inferInstance, BetaRealExt.containsBetaNat, inferInstance,
    BetaRealExt.sequentiallyDiscreteSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10834

end
end _Consolidated_051

-- Source: TbeOp10838.lean
section _Consolidated_052

/-!
# A core-compact semiregular space that is not locally compact (TBE-OP-10838)

`TopologyByExample.UltrafilterLayers X` is a core-compact space `X` with countably many
layers of ultrafilters on `X` added.

Applied to the core-compact but not locally compact Hofmann–Lawson space, `Z` is core-compact,
semiregular, and not locally compact, since local compactness passes to closed subspaces.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10838

/-- `TBE-OP-10838` has a positive answer, witnessed by the layered Hofmann–Lawson space. -/
theorem curated100Frontier10838 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10838 :=
  ⟨UltrafilterLayers HofmannLawsonSpace, inferInstance, UltrafilterLayers.coreCompactSpace,
    UltrafilterLayers.semiregularSpace,
    UltrafilterLayers.not_locallyCompactSpace HofmannLawsonSpace.not_locallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10838

end
end _Consolidated_052

-- Source: TbeOp10852.lean
section _Consolidated_053

/-!
# Second countable functionally Hausdorff spaces are submetrizable (TBE-OP-10852)

Every second countable functionally Hausdorff space is submetrizable
(`TopologyByExample.submetrizableSpace_of_secondCountableTopology_of_functionallyHausdorffSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10852

/-- `TBE-OP-10852` has a negative answer: every second countable functionally Hausdorff space is
submetrizable. -/
theorem not_curated100Frontier10852 :
    ¬TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10852 := by
  rintro ⟨X, _, hF, hS, hN⟩
  exact hN submetrizableSpace_of_secondCountableTopology_of_functionallyHausdorffSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10852

end
end _Consolidated_053

-- Source: TbeOp10853.lean
section _Consolidated_054

/-!
# Every hereditarily Lindelöf P-space is locally connected (TBE-OP-10853)

Hereditarily Lindelöf P-spaces are locally connected
(`TopologyByExample.locallyConnectedSpace_of_hereditarilyLindelof_pSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10853

/-- TBE-OP-10853 is false: every hereditarily Lindelöf P-space is locally connected. -/
theorem not_curated100Frontier10853 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10853 := by
  rintro ⟨X, _, _, _, h⟩
  exact h locallyConnectedSpace_of_hereditarilyLindelof_pSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10853

end
end _Consolidated_054

-- Source: TbeOp10854.lean
section _Consolidated_055

/-!
# A homogeneous separable space of weight above the continuum (TBE-OP-10854)

The cofinite topology on a set `X` of cardinality `2 ^ 𝔠` (we take `X = Set ℝ`) is the witness.

* Every permutation of `X` is a homeomorphism, so the space is homogeneous.
* Every countably infinite subset is dense, so the space is separable.
* If `B` is a base, then for every point `x` and any other point `y` some member of `B` contains
  `y` and misses `x`; that member is nonempty, so its complement is finite and contains `x`. Hence
  `X` is the union of the finite complements of the nonempty members of `B`, and
  `#X ≤ #B * ℵ₀`. Since `#X = 2 ^ 𝔠 > 𝔠`, no base has cardinality at most `𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10854

/-- The cofinite topology on `Set ℝ` does not have weight at most the continuum. -/
theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum (CofiniteTopology (Set ℝ)) := by
  rintro ⟨B, hB, hcard⟩
  have : Nontrivial (CofiniteTopology (Set ℝ)) :=
    (CofiniteTopology.of (X := Set ℝ)).symm.nontrivial
  have h1 : #(Set ℝ) ≤ 𝔠 := (mk_congr CofiniteTopology.of).le.trans <|
    (CofiniteTopology.mk_le_mul_aleph0 hB).trans
      ((mul_le_mul' hcard le_rfl).trans continuum_mul_aleph0.le)
  rw [mk_set, mk_real] at h1
  exact (cantor 𝔠).not_ge h1

/-- `TBE-OP-10854`: there is a homogeneous separable space whose weight exceeds `𝔠`. -/
theorem curated100Frontier10854 :
    OpenProblems.FrontierMined.Curated100Frontier10854 :=
  ⟨CofiniteTopology (Set ℝ), inferInstance, CofiniteTopology.homogeneousSpace,
    CofiniteTopology.separableSpace, not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10854

end
end _Consolidated_055

-- Source: TbeOp10858.lean
section _Consolidated_056

/-!
# TBE-OP-10858

A paracompact space with KC square is sober.

The lemmas are in `TopologyByExample.KCSquareSober`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter
open TopologyByExample.KCSquareSober

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10858

/-- `Curated100Frontier10858` is false: a paracompact space with KC square is sober. -/
theorem not_curated100Frontier10858 : ¬OpenProblems.FrontierMined.Curated100Frontier10858 := by
  rintro ⟨X, _, hK, hP, hS⟩
  exact hS soberSpace_of_paracompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10858

end
end _Consolidated_056

-- Source: TbeOp10859.lean
section _Consolidated_057

/-!
# Every scattered linearly orderable space is zero-dimensional (TBE-OP-10859)

Scattered linearly ordered spaces are zero-dimensional
(`TopologyByExample.zeroDimensionalSpace_of_scattered`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10859

/-- TBE-OP-10859 is false: every scattered linearly orderable space is zero-dimensional. -/
theorem not_curated100Frontier10859 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10859 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, h⟩
  exact h zeroDimensionalSpace_of_scattered

end TopologyByExample.OpenProblems.Solutions.TbeOp10859

end
end _Consolidated_057

-- Source: TbeOp10863.lean
section _Consolidated_058

/-!
# A metrizable, simply connected, meagre space (TBE-OP-10863)

The eventually-zero real sequences, as a subspace of the countable product `ℕ → ℝ`, form a
metrizable space. The subspace is convex, hence contractible and simply connected. It is the
union of the sets `F n` of sequences vanishing from index `n` on; each `F n` is closed, and it has
empty interior because moving a point of `F n` slightly in the `n`th coordinate leaves `F n`. So
the whole space is meagre, which proves `Curated100Frontier10863`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10863

/-- The eventually-zero real sequences. -/
def finSupp : Set (ℕ → ℝ) := {f | ∃ N, ∀ k ≥ N, f k = 0}

theorem convex_finSupp : Convex ℝ finSupp := by
  rintro f ⟨M, hM⟩ g ⟨N, hN⟩ a b - - -
  refine ⟨max M N, fun k hk ↦ ?_⟩
  simp only [Pi.add_apply, Pi.smul_apply, hM k (le_of_max_le_left hk), smul_eq_mul, mul_zero,
      hN k (le_of_max_le_right hk), add_zero]

theorem zero_mem_finSupp : (0 : ℕ → ℝ) ∈ finSupp := ⟨0, fun _ _ ↦ rfl⟩

/-- The space of eventually-zero real sequences, with the product topology. -/
abbrev Space := ↥finSupp

/-- Sequences in the space vanishing from index `n` on. -/
def layer (n : ℕ) : Set Space := {x | ∀ k ≥ n, (x : ℕ → ℝ) k = 0}

theorem isClosed_layer (n : ℕ) : IsClosed (layer n) := by
  have : layer n = ⋂ k ∈ Ici n, (fun x : Space ↦ (x : ℕ → ℝ) k) ⁻¹' {0} := by
    ext x; simp only [layer, ge_iff_le, mem_ofPred_eq, mem_Ici, mem_iInter, mem_preimage,
        mem_singleton_iff]
  rw [this]
  exact isClosed_biInter fun k _ ↦
    isClosed_singleton.preimage ((continuous_apply k).comp continuous_subtypeVal)

theorem interior_layer (n : ℕ) : interior (layer n) = ∅ := by
  refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
  have hxn : (x : ℕ → ℝ) n = 0 := interior_subset hx n le_rfl
  let e : ℕ → ℝ := Pi.single n 1
  have hmem : ∀ t : ℝ, (x : ℕ → ℝ) + t • e ∈ finSupp := fun t ↦ by
    obtain ⟨N, hN⟩ := x.property
    refine ⟨max N (n + 1), fun k hk ↦ ?_⟩
    simp only [Pi.add_apply, hN k (le_of_max_le_left hk), Pi.smul_apply, ne_eq,
        show k ≠ n by omega, not_false_eq_true, Pi.single_eq_of_ne, smul_eq_mul, mul_zero,
        add_zero, e]
  let y : ℝ → Space := fun t ↦ ⟨(x : ℕ → ℝ) + t • e, hmem t⟩
  have hy : Continuous y := by
    refine Continuous.subtype_mk ?_ _
    fun_prop
  have hy0 : y 0 = x := by ext; simp only [zero_smul, Pi.add_apply, Pi.zero_apply, add_zero, y]
  have hU : y ⁻¹' interior (layer n) ∈ 𝓝 (0 : ℝ) :=
    hy.continuousAt.preimage_mem_nhds (by rw [hy0]; exact isOpen_interior.mem_nhds hx)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
  have h1 : ε / 2 ∈ Metric.ball (0 : ℝ) ε := by
    rw [Metric.mem_ball, dist_zero_right, Real.norm_eq_abs, abs_of_pos (half_pos hε)]
    linarith
  have h2 := interior_subset (hball h1) n le_rfl
  simp only [Pi.add_apply, hxn, Pi.smul_apply, Pi.single_eq_same, smul_eq_mul, mul_one, zero_add,
      div_eq_zero_iff, OfNat.ofNat_ne_zero, or_false, e, y] at h2
  linarith

theorem isMeagre_univ : IsMeagre (univ : Set Space) := by
  have : (univ : Set Space) = ⋃ n, layer n := by
    refine (eq_univ_of_forall fun x ↦ ?_).symm
    obtain ⟨N, hN⟩ := x.property
    exact mem_iUnion.mpr ⟨N, hN⟩
  rw [this]
  exact isMeagre_iUnion fun n ↦
    ((isClosed_layer n).isNowhereDense_iff.mpr (interior_layer n)).isMeagre

/-- `Curated100Frontier10863` holds: the eventually-zero real sequences are metrizable, simply
connected and meagre. -/
theorem curated100Frontier10863 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10863 := by
  have : ContractibleSpace Space := convex_finSupp.contractibleSpace ⟨0, zero_mem_finSupp⟩
  exact ⟨Space, inferInstance, inferInstance, inferInstance, fun h ↦ h isMeagre_univ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10863

end
end _Consolidated_058

-- Source: TbeOp10866.lean
section _Consolidated_059

/-!
# A Noetherian sober space from a maximal almost disjoint family (TBE-OP-10866)

The witness and its properties are in `TopologyByExample.Spaces.MadColumnsNoetherian`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function TopologicalSpace
open TopologyByExample.MadColumnsNoetherian

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10866

/-- TBE-OP-10866 holds: there is a Noetherian sober space that is not radial. -/
theorem curated100Frontier10866 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10866 :=
  ⟨Pt, inferInstance, noetherianSpace, soberSpace, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10866

end
end _Consolidated_059

-- Source: TbeOp10874.lean
section _Consolidated_060

/-!
# A contractible metrizable space that is not Baire (TBE-OP-10874)

The finitely supported real sequences, with the topology of pointwise convergence inherited from
the countable product `ℕ → ℝ`, form a convex subset of a real topological vector space, hence a
contractible space, and a subspace of a metrizable space, hence metrizable. It is the countable
union of the closed sets of sequences vanishing from index `n` on, each of which has empty
interior: adding a small multiple of the `n`-th unit vector to one of its points leaves it while
staying arbitrarily close. Hence it is not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10874

/-- The finitely supported real sequences, as a subset of `ℕ → ℝ`. -/
def finSupp : Set (ℕ → ℝ) := {f | ∃ N, ∀ m, N ≤ m → f m = 0}

/-- The witness space: finitely supported real sequences with the product topology. -/
abbrev Space : Type := finSupp

/-- The finitely supported sequences form a convex set. -/
theorem convexFinSupp : Convex ℝ finSupp := by
  rintro f ⟨N, hN⟩ g ⟨M, hM⟩ a b - - -
  refine ⟨max N M, fun m hm => ?_⟩
  simp only [Pi.add_apply, Pi.smul_apply, hN m (le_of_max_le_left hm), smul_eq_mul, mul_zero,
      hM m (le_of_max_le_right hm), add_zero]

/-- The witness is contractible. -/
theorem contractible : ContractibleSpace Space :=
  convexFinSupp.contractibleSpace ⟨0, 0, fun _ _ => rfl⟩

/-- The sequences vanishing from index `n` on. -/
def tail (n : ℕ) : Set Space := {x | ∀ m, n ≤ m → (x : ℕ → ℝ) m = 0}

/-- Each `tail n` is closed. -/
theorem isClosedTail (n : ℕ) : IsClosed (tail n) := by
  have : tail n = ⋂ m, ⋂ (_ : n ≤ m), (fun x : Space => (x : ℕ → ℝ) m) ⁻¹' {0} := by
    ext x; simp only [tail, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
  rw [this]
  exact isClosed_iInter fun m => isClosed_iInter fun _ =>
    isClosed_singleton.preimage ((continuous_apply m).comp continuous_subtypeVal)

/-- Each `tail n` has empty interior. -/
theorem interiorTail (n : ℕ) : interior (tail n) = ∅ := by
  rw [eq_empty_iff_forall_notMem]
  intro x hx
  have hmem : ∀ k : ℕ, (x : ℕ → ℝ) + (1 / ((k : ℝ) + 1)) • Pi.single n 1 ∈ finSupp := by
    intro k
    obtain ⟨N, hN⟩ := x.property
    refine ⟨max N (n + 1), fun m hm => ?_⟩
    have hmn : m ≠ n := by omega
    simp only [one_div, Pi.add_apply, hN m (le_of_max_le_left hm), Pi.smul_apply, ne_eq, hmn,
        not_false_eq_true, Pi.single_eq_of_ne, smul_eq_mul, mul_zero, add_zero]
  let g : ℕ → Space := fun k => ⟨_, hmem k⟩
  have hg : Tendsto g atTop (𝓝 x) := by
    rw [tendsto_subtype_rng]
    have h := (tendsto_const_nhds (x := (x : ℕ → ℝ))).add
      ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).smul_const (Pi.single n (1 : ℝ) : ℕ → ℝ))
    rw [zero_smul, add_zero] at h
    exact h
  obtain ⟨k, hk⟩ := (hg.eventually (mem_interior_iff_mem_nhds.1 hx)).exists
  have h1 := hk n le_rfl
  have h0 : (x : ℕ → ℝ) n = 0 := interior_subset hx n le_rfl
  simp only [g, Pi.add_apply, Pi.smul_apply, Pi.single_eq_same, smul_eq_mul, mul_one, h0,
    zero_add] at h1
  have : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
  linarith

/-- The witness is not a Baire space. -/
theorem notBaire : ¬ BaireSpace Space := by
  intro hB
  have hU : ⋃ n, tail n = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨N, hN⟩ := x.property
    exact mem_iUnion.2 ⟨N, hN⟩
  have : Nonempty Space := ⟨⟨0, 0, fun _ _ => rfl⟩⟩
  obtain ⟨n, hn⟩ := nonempty_interior_of_iUnion_of_closed isClosedTail hU
  rw [interiorTail n] at hn
  exact not_nonempty_empty hn

/-- TBE-OP-10874 has a positive answer: the finitely supported real sequences with the product
topology are contractible and metrizable but not Baire. -/
theorem curated100Frontier10874 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10874 :=
  ⟨Space, inferInstance, contractible, inferInstance, notBaire⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10874

end
end _Consolidated_060

-- Source: TbeOp10875.lean
section _Consolidated_061

/-!
# Fréchet–Urysohn CW-complexes are Baire spaces (TBE-OP-10875)

Every Fréchet–Urysohn CW-complex is a Baire space (`TopologyByExample.FrechetCWBaire.baireSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10875

/-- TBE-OP-10875 has a negative answer: every Fréchet–Urysohn CW-complex is a Baire space. -/
theorem not_curated100Frontier10875 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10875 := by
  rintro ⟨X, _, hcw, hf, hb⟩
  exact hb (FrechetCWBaire.baireSpace (X := X))

end TopologyByExample.OpenProblems.Solutions.TbeOp10875

end
end _Consolidated_061

-- Source: TbeOp10877.lean
section _Consolidated_062

/-!
# A compact totally disconnected space that is not Baire (TBE-OP-10877)

The Cantor space with an open upper copy of the countable set of finite-set indicators
(`TopologyByExample.CantorWithFiniteSets`) is compact and totally disconnected, and not a Baire
space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10877

/-- `TBE-OP-10877` has a positive answer. -/
theorem curated100Frontier10877 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10877 :=
  ⟨CantorWithFiniteSets, inferInstance, inferInstance, inferInstance,
    CantorWithFiniteSets.not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10877

end
end _Consolidated_062

-- Source: TbeOp10889.lean
section _Consolidated_063

/-!
# A meagre space with the fixed-point property that is not a d-space (TBE-OP-10889)

`ℚ × ℕ∞` with an apex (`TopologyByExample.FiberApex`) has the fixed-point property, is not a
d-space, and is meagre in itself.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10889

/-- TBE-OP-10889 holds: a space with the fixed-point property that is not a d-space and is of
first category in itself. -/
theorem curated100Frontier10889 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10889 :=
  ⟨FiberApex, inferInstance, FiberApex.fixedPointProperty, FiberApex.not_dSpace,
    not_not.2 FiberApex.isMeagre_univ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10889

end
end _Consolidated_063

-- Source: TbeOp10890.lean
section _Consolidated_064

/-!
# TBE-OP-10890

A locally arc connected space with a countable dispersion set
that is not a d-space.

The witness and lemmas are in `TopologyByExample.DoubledZeroLine`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.DoubledZeroLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10890

/-- Resolution of `TBE-OP-10890`: a locally arc connected space with a countable dispersion set
that is not a d-space. -/
theorem curated100Frontier10890 : Curated100Frontier10890 :=
  ⟨GP, inferInstance, hasCountableDispersionSet, inferInstance, not_dSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10890

end
end _Consolidated_064

-- Source: TbeOp10891.lean
section _Consolidated_065

/-!
# A Noetherian sequential space that is not Fréchet–Urysohn (TBE-OP-10891)

The witness and its properties are in `TopologyByExample.Spaces.MadSequentialNoetherian`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.MadSequentialNoetherian

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10891

/-- `TBE-OP-10891`: there is a Noetherian sequential space that is not Fréchet–Urysohn. -/
theorem curated100Frontier10891 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10891 :=
  ⟨Pt, inferInstance, noetherianSpace, sequentialSpace, not_frechetUrysohnSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10891

end
end _Consolidated_065

-- Source: TbeOp10898.lean
section _Consolidated_066

/-!
# TBE-OP-10898: fewer than continuum many points, weight above the continuum

A space with fewer than `𝔠` points whose weight exceeds `𝔠` exists exactly when some cardinal
`κ < 𝔠` satisfies `𝔠 < 2 ^ κ`
(`TopologyByExample.exists_mk_lt_continuum_not_weightAtMostContinuum_iff`). That cardinal
statement is independent of ZFC: it fails under the continuum hypothesis and holds when
`ℵ₁ < 𝔠 < 2 ^ ℵ₁`. The equivalence with the topological statement holds in the ambient universe.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10898

open Cardinal FrontierMined Forcing

/-- The cardinal criterion for TBE-OP-10898. -/
theorem iff10898 :
    Curated100Frontier10898 ↔ ∃ κ : Cardinal.{0}, κ < continuum ∧ continuum < 2 ^ κ :=
  exists_mk_lt_continuum_not_weightAtMostContinuum_iff

/-- Independence of TBE-OP-10898 via the sentence asserting that some cardinal below the
continuum has more than continuum many subsets. -/
def op10898 : IndependentOfZFC Curated100Frontier10898 :=
  smallPowerAboveContinuumIndependentOfZFC.congr iff10898.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp10898

end
end _Consolidated_066

-- Source: TbeOp10899.lean
section _Consolidated_067

/-!
# A rigid space whose fundamental group has torsion (TBE-OP-10899)

The finite T₀ catalogue realises the profile `18359488` by a rigid finite order (a decorated
finite model whose fundamental group is infinite abelian with torsion), see
`TopologyByExample.FinitePoset.FixedAbelian.nonzero`. Bit `6` of the profile (rigidity) is set and
bit `26` (torsion-free fundamental group) is not, which settles TBE-OP-10899.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10899

open TopologyByExample.FinitePoset

/-- TBE-OP-10899 holds: a rigid finite T₀ space whose fundamental group has torsion. -/
theorem curated100Frontier10899 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10899 := by
  obtain ⟨X, t, -, -, h⟩ := FixedAbelian.nonzero
  exact ⟨X, t, (h 6).2 (by decide), fun hX => absurd ((h 26).1 hX) (by decide)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10899

end
end _Consolidated_067

-- Source: TbeOp10901.lean
section _Consolidated_068

/-!
# A space with the fixed-point property and non-abelian fundamental group (TBE-OP-10901)

The 84-point finite `T₀` space `acyclic84Code.Space` is acyclic, so by the Lefschetz
fixed-point theorem for finite partial orders it has the fixed-point property, and its
fundamental group is Higman's group, which is not abelian.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10901

open TopologyByExample.FinitePoset TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-10901 has a positive answer: an acyclic finite space whose fundamental group is
Higman's group has the fixed-point property and a non-abelian fundamental group. -/
theorem curated100Frontier10901 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10901 :=
  ⟨acyclic84Code.Space, inferInstance, fixedPointProperty_iff.mpr acyclic84_fixed,
    fun h ↦ Bool.false_ne_true (acyclic84_pi1Values.abelianFundamentalGroup.mp h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10901

end
end _Consolidated_068

-- Source: TbeOp10902.lean
section _Consolidated_069

/-!
# A homogeneous space with non-abelian fundamental group (TBE-OP-10902)

The Klein bottle is homogeneous, and its fundamental group (the group of deck transformations of
the plane generated by a translation and a glide reflection) is not abelian. Both facts are
proved in `TopologyByExample.Spaces.KleinBottle`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section



namespace TopologyByExample.OpenProblems.Solutions.TbeOp10902

/-- Resolution of `TBE-OP-10902`: the Klein bottle is homogeneous and does not have an abelian
fundamental group. -/
theorem curated100Frontier10902 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10902 :=
  ⟨KleinBottle, inferInstance, KleinBottle.homogeneousSpace,
    KleinBottle.not_abelianFundamentalGroupSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10902

end
end _Consolidated_069

-- Source: TbeOp10913.lean
section _Consolidated_070

/-!
# Second-category topological groups are Baire (TBE-OP-10913)

A space admitting a topological group structure is homogeneous (left translations are
homeomorphisms), and by the Banach category theorem a homogeneous space of the second category
is a Baire space. Hence the answer to TBE-OP-10913 is negative.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10913

/-- TBE-OP-10913 has a negative answer: a topological group of the second category is a Baire
space. -/
theorem not_curated100Frontier10913 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10913 := by
  rintro ⟨X, _, ⟨⟨G, hG⟩⟩, hSec, hNB⟩
  have : HomogeneousSpace X :=
    ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y * x⁻¹), by simp⟩⟩
  exact hNB (homogeneous_not_isMeagre_univ_baireSpace hSec)

end TopologyByExample.OpenProblems.Solutions.TbeOp10913

end
end _Consolidated_070

-- Source: TbeOp10915.lean
section _Consolidated_071

/-!
# `ℝ^∞` is not countable dense homogeneous (TBE-OP-10915)

The direct sum `ℝ^∞` of countably many real lines, with the inductive-limit topology of its
finite-dimensional subspaces, is a topological group and a CW-complex. We show that it is not
countable dense homogeneous, which answers TBE-OP-10915 positively.

The set `D₁` of finitely supported rational vectors is countable and dense, and every point is the
limit of a sequence in `D₁`. The set `D₂` of those vectors `d ∈ D₁` with a coordinate `k` such that
`m * |d k| ≥ 1` whenever `d` vanishes from coordinate `m` on is also countable and dense. However,
no sequence in `D₂` converges to `0`: a convergent sequence lies in a single finite stage `ℝ^n`, so
its terms each have a coordinate below `n` of absolute value at least `1 / n`. A homeomorphism
carrying `D₁` onto `D₂` would carry a sequence in `D₁` converging to the preimage of `0` to a
sequence in `D₂` converging to `0`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10915

/-- The rational numbers, as a subset of `ℝ`. -/
def ratSet : Set ℝ := range ((↑) : ℚ → ℝ)

/-- The finitely supported rational vectors in `ℝ^∞`. -/
noncomputable def ratVectors : Set RealDirectSum :=
  ⋃ n, RealDirectSum.embedN n '' univ.pi fun _ : Fin n ↦ ratSet

/-- Rational vectors whose largest coordinate is large compared with the length of the support. -/
noncomputable def farVectors : Set RealDirectSum :=
  {d ∈ ratVectors | ∃ k, d k ≠ 0 ∧ ∀ m : ℕ, (∀ i, m ≤ i → d i = 0) → 1 ≤ m * |d k|}

/-- The rational vectors form a countable set. -/
theorem countable_ratVectors : ratVectors.Countable := by
  refine countable_iUnion fun n ↦ Countable.image ?_ _
  have : univ.pi (fun _ : Fin n ↦ ratSet) = {f | ∀ a, f a ∈ ratSet} := by ext; simp only [
      Set.mem_pi, mem_univ, forall_const, mem_ofPred_eq]
  rw [this]
  exact countable_pi fun _ ↦ countable_range _

/-- Every point of `ℝ^∞` is the limit of a sequence of rational vectors. -/
theorem exists_seq_tendsto (x : RealDirectSum) :
    ∃ u : ℕ → RealDirectSum, (∀ j, u j ∈ ratVectors) ∧ Tendsto u atTop (𝓝 x) := by
  obtain ⟨n, v, rfl⟩ := RealDirectSum.exists_embedN x
  have hd : Dense (univ.pi fun _ : Fin n ↦ ratSet) :=
    dense_pi _ fun _ _ ↦ Rat.denseRange_cast
  obtain ⟨w, hw, hwt⟩ := mem_closure_iff_seq_limit.1 (hd v)
  exact ⟨fun j ↦ RealDirectSum.embedN n (w j), fun j ↦ mem_iUnion.2 ⟨n, w j, hw j, rfl⟩,
    ((RealDirectSum.continuous_embedN n).tendsto v).comp hwt⟩

/-- The rational vectors are dense. -/
theorem dense_ratVectors : Dense ratVectors := fun x ↦ by
  obtain ⟨u, hu, hut⟩ := exists_seq_tendsto x
  exact mem_closure_of_tendsto hut (Eventually.of_forall hu)

/-- The vectors of `farVectors` are dense. -/
theorem dense_farVectors : Dense farVectors := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨x, hx⟩
  obtain ⟨ε, hε, hεU⟩ := RealDirectSum.exists_openBox_subset hU hx
  obtain ⟨n, v, hv⟩ := RealDirectSum.exists_embedN x
  have hx0 : ∀ i, n ≤ i → x i = 0 := fun i hi ↦ by
    rw [← hv, RealDirectSum.embedN_apply]
    simp only [not_lt.2 hi, ↓reduceDIte]
  set N := max n ⌈2 / ε 0⌉₊ + 1 with hN
  have ha : ∃ a : ℚ, |(a : ℝ) - x 0| < ε 0 ∧ ε 0 / 2 ≤ |(a : ℝ)| := by
    have := hε 0
    rcases le_or_gt 0 (x 0) with h | h
    · obtain ⟨a, h1, h2⟩ := exists_rat_btwn (show x 0 + ε 0 / 2 < x 0 + ε 0 by linarith)
      refine ⟨a, ?_, ?_⟩
      · rw [abs_lt]; constructor <;> linarith
      · rw [abs_of_pos (by linarith)]; linarith
    · obtain ⟨a, h1, h2⟩ := exists_rat_btwn (show x 0 - ε 0 < x 0 - ε 0 / 2 by linarith)
      refine ⟨a, ?_, ?_⟩
      · rw [abs_lt]; constructor <;> linarith
      · rw [abs_of_neg (by linarith)]; linarith
  obtain ⟨a, ha1, ha2⟩ := ha
  obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (hε N)
  have hr : ∀ i, ∃ q : ℚ, |(q : ℝ) - x i| < ε i := fun i ↦ by
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show x i - ε i < x i + ε i by linarith [hε i])
    exact ⟨q, by rw [abs_lt]; constructor <;> linarith⟩
  choose r hr using hr
  let c : ℕ → ℚ := fun i ↦ if i = 0 then a else if i = N then b else r i
  let d := RealDirectSum.embedN (N + 1) fun i ↦ (c i : ℝ)
  have hd : ∀ i, d i = if i ≤ N then (c i : ℝ) else 0 := fun i ↦ by
    rw [RealDirectSum.embedN_apply]
    by_cases h : i < N + 1
    · simp only [h, ↓reduceDIte, Nat.lt_succ_iff.1 h, ↓reduceIte]
    · simp only [h, ↓reduceDIte, show ¬i ≤ N by omega, ↓reduceIte]
  have hN0 : N ≠ 0 := by omega
  have hεpos := hε 0
  have hapos : 0 < |(a : ℝ)| := by linarith
  refine ⟨d, hεU fun i ↦ ?_, ⟨mem_iUnion.2 ⟨N + 1, _, fun i _ ↦ ⟨c i, rfl⟩, rfl⟩, 0, ?_, ?_⟩⟩
  · rw [hd]
    by_cases hi : i ≤ N
    · simp only [hi, ite_true, c]
      by_cases h0 : i = 0
      · subst h0; simpa only [↓reduceIte] using ha1
      by_cases hiN : i = N
      · subst hiN
        rw [hx0 _ (by omega)]
        simp only [h0, ite_false, ite_true, sub_zero]
        rw [abs_of_pos (by exact_mod_cast hb1)]
        exact hb2
      · simpa only [h0, ↓reduceIte, hiN] using hr i
    · simp only [hi, ite_false, hx0 i (by omega), sub_zero, abs_zero]
      exact hε i
  · rw [hd]
    simpa [c] using hapos.ne'
  · intro m hm
    have hmN : N < m := by
      by_contra h
      have := hm N (by omega)
      rw [hd] at this
      simp only [le_refl, ite_true, hN0, ite_false, c, Rat.cast_eq_zero] at this
      exact hb1.ne' (by exact_mod_cast this)
    have h2 : 2 / ε 0 ≤ m := by
      calc 2 / ε 0 ≤ ⌈2 / ε 0⌉₊ := Nat.le_ceil _
        _ ≤ (m : ℝ) := by exact_mod_cast (show ⌈2 / ε 0⌉₊ ≤ m by omega)
    rw [hd]
    simp only [zero_le, ite_true, c]
    calc (1 : ℝ) = 2 / ε 0 * (ε 0 / 2) := by field_simp
      _ ≤ m * |(a : ℝ)| := by gcongr

/-- No sequence of `farVectors` converges to `0`. -/
theorem not_tendsto_zero (u : ℕ → RealDirectSum) (hu : ∀ j, u j ∈ farVectors) :
    ¬ Tendsto u atTop (𝓝 0) := by
  intro ht
  obtain ⟨n, hn⟩ := RealDirectSum.isCompact_subset_range_embedN ht.isCompact_insert_range
  have hzero : ∀ j i, n ≤ i → u j i = 0 := by
    intro j i hi
    obtain ⟨v, hv⟩ := hn (mem_insert_of_mem _ ⟨j, rfl⟩)
    rw [← hv, RealDirectSum.embedN_apply]
    simp only [not_lt.2 hi, ↓reduceDIte]
  choose k hk0 hk using fun j ↦ (hu j).2
  have hkn : ∀ j, k j < n := fun j ↦ by
    by_contra h
    exact hk0 j (hzero j _ (not_lt.1 h))
  have hbig : ∀ j, 1 ≤ n * |u j (k j)| := fun j ↦ hk j n (hzero j)
  obtain ⟨y, hy⟩ := Finite.exists_infinite_fiber fun j ↦ (⟨k j, hkn j⟩ : Fin n)
  have hfreq : ∃ᶠ j in atTop, k j = y.val := by
    rw [Nat.frequently_atTop_iff_infinite]
    convert Set.infinite_coe_iff.1 hy using 1
    ext j
    simp only [mem_ofPred_eq, mem_preimage, mem_singleton_iff, Fin.ext_iff]
  have hpos : (0 : ℝ) < n := by
    have := hkn 0
    exact_mod_cast (show 0 < n by omega)
  have hev : ∀ᶠ j in atTop, |u j y.val| < 1 / n := by
    have h := ((RealDirectSum.continuous_eval y.val).tendsto 0).comp ht
    simp only [Function.comp_def, RealDirectSum.zero_apply] at h
    filter_upwards [(Metric.tendsto_nhds.1 h) (1 / n) (by positivity)] with j hj
    simpa only [one_div, dist_zero_right, Real.norm_eq_abs] using hj
  obtain ⟨j, hj1, hj2⟩ := (hfreq.and_eventually hev).exists
  have h1 := hbig j
  rw [hj1] at h1
  have h2 : (n : ℝ) * |u j y.val| < 1 := by
    calc (n : ℝ) * |u j y.val| < n * (1 / n) := by gcongr
      _ = 1 := by field_simp
  linarith

/-- TBE-OP-10915 holds: `ℝ^∞` admits a topological group structure, is a CW-complex, and is not
countable dense homogeneous. -/
theorem curated100Frontier10915 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10915 := by
  refine ⟨RealDirectSum, inferInstance, RealDirectSum.admitsTopologicalGroupStructure,
    RealDirectSum.cwComplexSpace, fun h ↦ ?_⟩
  obtain ⟨φ, hφ⟩ := h.out ratVectors farVectors countable_ratVectors dense_ratVectors
    (countable_ratVectors.mono (sep_subset _ _)) dense_farVectors
  obtain ⟨u, hu, hut⟩ := exists_seq_tendsto (φ.symm 0)
  refine not_tendsto_zero (φ ∘ u) (fun j ↦ hφ ▸ mem_image_of_mem φ (hu j)) ?_
  simpa only [Homeomorph.apply_symm_apply] using (φ.continuous.tendsto _).comp hut

end TopologyByExample.OpenProblems.Solutions.TbeOp10915

end
end _Consolidated_071

-- Source: TbeOp10917.lean
section _Consolidated_072

/-!
# Every arc connected Alexandrov space is locally arc connected (TBE-OP-10917)

Arc connected Alexandrov spaces are locally arc connected
(`TopologyByExample.locallyInjectivelyPathConnectedSpace_of_alexandrovDiscrete`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10917

/-- TBE-OP-10917 has a negative answer: every arc connected Alexandrov space is locally arc
connected. -/
theorem not_curated100Frontier10917 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10917 := by
  rintro ⟨X, _, hA, hArc, hnot⟩
  exact hnot locallyInjectivelyPathConnectedSpace_of_alexandrovDiscrete

end TopologyByExample.OpenProblems.Solutions.TbeOp10917

end
end _Consolidated_072

-- Source: TbeOp10939.lean
section _Consolidated_073

/-!
# An arc connected Noetherian space that is not locally path connected (TBE-OP-10939)

Let `Y` be the product of the cofinite topologies on `ℕ` and on `ℝ`, and let `X` be its open
extension: a new point `p` is adjoined whose only neighbourhood is the whole space.

* `Y` is Noetherian, as a product of two Noetherian spaces, and so is `X`.
* `X` is arc connected. Every injective map from the unit interval to the cofinite topology on `ℝ`
  is continuous, which joins two points with the same first coordinate. Any point is joined to
  `p` by an arc that stays in one fibre `{n} × ℝ` before reaching `p`, because a map into `X` is
  continuous at a point sent to `p`; two points in different fibres are joined through `p`.
* `Y` is not locally path connected: every neighbourhood of a point contains points with
  different first coordinates, while every path in the countable T₁ space `CofiniteTopology ℕ`
  is constant by Sierpiński's theorem. Since `Y` is an open subspace of `X`, neither is `X`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10939

/-- The product of the cofinite topologies on `ℕ` and on `ℝ`. -/
abbrev Y : Type := CofiniteTopology ℕ × CofiniteTopology ℝ

/-- The open extension of `Y`. -/
abbrev X : Type := OpenExtension Y

/-- An injective map from a T₁ space to the cofinite topology on `ℝ` is continuous. -/
theorem continuous_of_injective {Z : Type*} [TopologicalSpace Z] [T1Space Z]
    {f : Z → CofiniteTopology ℝ} (hf : Injective f) : Continuous f := by
  refine continuous_def.2 fun s hs ↦ ?_
  rcases CofiniteTopology.isOpen_iff'.1 hs with rfl | hfin
  · simp only [preimage_empty, isOpen_empty]
  · rw [← isClosed_compl_iff, ← preimage_compl]
    exact (hfin.preimage hf.injOn).isClosed

/-- The affine maps `t ↦ c + k t` with `k ≠ 0`, into the cofinite topology on `ℝ`, are
continuous on the unit interval. -/
theorem continuous_affine (c k : ℝ) (hk : k ≠ 0) :
    Continuous fun t : I ↦ CofiniteTopology.of (c + k * (t : ℝ)) := by
  refine continuous_of_injective fun s t h ↦ ?_
  have h' : c + k * (s : ℝ) = c + k * (t : ℝ) := CofiniteTopology.of.injective h
  exact Subtype.ext (mul_left_cancel₀ hk (add_left_cancel h'))

/-- A map into the open extension is continuous at a point sent to the new point. -/
theorem continuousAt_of_eq_point {f : I → X} {t : I} (h : f t = OpenExtension.point) :
    ContinuousAt f t := by
  unfold ContinuousAt
  rw [h, OpenExtension.nhds_point]
  exact tendsto_top

/-- A map into the open extension that agrees near `t` with a continuous map into `Y` is
continuous at `t`. -/
theorem continuousAt_of_eventuallyEq {f : I → X} {g : I → Y} {t : I} (hg : Continuous g)
    (h : ∀ᶠ s in 𝓝 t, f s = OpenExtension.some (g s)) : ContinuousAt f t :=
  ((OpenExtension.continuous_some.comp hg).continuousAt).congr (h.mono fun _ h ↦ h.symm)

/-- The arc from the new point to `y`, staying in the fibre of `y` away from its start. -/
noncomputable def arcFromPoint (y : Y) : I → X := fun t ↦
  if (t : ℝ) = 0 then OpenExtension.point
  else OpenExtension.some (y.1, CofiniteTopology.of (CofiniteTopology.of.symm y.2 + 1 - t))

theorem arcFromPoint_injective (y : Y) : Injective (arcFromPoint y) := by
  intro s t h
  unfold arcFromPoint at h
  by_cases hs : (s : ℝ) = 0 <;> by_cases ht : (t : ℝ) = 0
  · exact Subtype.ext (hs.trans ht.symm)
  · simp only [hs, ht, ite_true, ite_false] at h
    exact (OpenExtension.point_ne_some _ h).elim
  · simp only [hs, ht, ite_true, ite_false] at h
    exact (OpenExtension.some_ne_point _ h).elim
  · simp only [hs, ht, ite_false] at h
    have h1 := (Prod.ext_iff.1 (OpenExtension.some_injective h)).2
    have h2 := CofiniteTopology.of.injective h1
    exact Subtype.ext (by linarith)

theorem continuous_arcFromPoint (y : Y) : Continuous (arcFromPoint y) := by
  refine continuous_iff_continuousAt.2 fun t ↦ ?_
  by_cases ht : (t : ℝ) = 0
  · exact continuousAt_of_eq_point (by simp only [arcFromPoint, ht, ↓reduceIte])
  · refine continuousAt_of_eventuallyEq (g := fun s : I ↦ (y.1, CofiniteTopology.of
      (CofiniteTopology.of.symm y.2 + 1 + (-1) * (s : ℝ))))
      (continuous_const.prodMk (continuous_affine _ _ (by norm_num))) ?_
    have hopen : IsOpen {s : I | (s : ℝ) ≠ 0} := isOpen_ne_fun continuous_subtypeVal
      continuous_const
    filter_upwards [hopen.mem_nhds ht] with s hs
    simp only [arcFromPoint, hs, ite_false]
    congr 3
    ring

/-- The arc from the new point to `y` as a path. -/
noncomputable def pathFromPoint (y : Y) :
    Path (OpenExtension.point : X) (OpenExtension.some y) where
  toFun := arcFromPoint y
  continuous_toFun := continuous_arcFromPoint y
  source' := by simp only [arcFromPoint, Icc.coe_zero, ↓reduceIte]
  target' := by simp only [arcFromPoint, Icc.coe_one, one_ne_zero, ↓reduceIte,
      add_sub_cancel_right, Equiv.apply_symm_apply, Prod.mk.eta]

/-- The arc through the new point between two points in different fibres. -/
noncomputable def arcThrough (y z : Y) : I → X := fun t ↦
  if (t : ℝ) < 1 / 2 then
    OpenExtension.some (y.1, CofiniteTopology.of (CofiniteTopology.of.symm y.2 + t))
  else if (t : ℝ) = 1 / 2 then OpenExtension.point
  else OpenExtension.some (z.1, CofiniteTopology.of (CofiniteTopology.of.symm z.2 + 1 - t))

theorem arcThrough_of_lt {y z : Y} {t : I} (h : (t : ℝ) < 1 / 2) :
    arcThrough y z t =
      OpenExtension.some (y.1, CofiniteTopology.of (CofiniteTopology.of.symm y.2 + t)) := by
  simp only [arcThrough, h, ite_true]

theorem arcThrough_of_eq {y z : Y} {t : I} (h : (t : ℝ) = 1 / 2) :
    arcThrough y z t = OpenExtension.point := by
  unfold arcThrough
  rw [ite_eq_right_of_eq_false _ _ (eq_false (by linarith)), ite_eq_left_of_eq_true _ _ (eq_true h)]

theorem arcThrough_of_gt {y z : Y} {t : I} (h : 1 / 2 < (t : ℝ)) :
    arcThrough y z t =
      OpenExtension.some (z.1, CofiniteTopology.of (CofiniteTopology.of.symm z.2 + 1 - t)) := by
  have h' : ¬ (t : ℝ) < 1 / 2 := by linarith
  have h'' : ¬ (t : ℝ) = 1 / 2 := by linarith
  simp only [arcThrough, h', h'', ite_false]

theorem arcThrough_injective {y z : Y} (hyz : y.1 ≠ z.1) : Injective (arcThrough y z) := by
  intro s t h
  rcases lt_trichotomy (s : ℝ) (1 / 2) with hs | hs | hs <;>
    rcases lt_trichotomy (t : ℝ) (1 / 2) with ht | ht | ht
  · rw [arcThrough_of_lt hs, arcThrough_of_lt ht] at h
    have h2 := CofiniteTopology.of.injective (Prod.ext_iff.1 (OpenExtension.some_injective h)).2
    exact Subtype.ext (by linarith)
  · rw [arcThrough_of_lt hs, arcThrough_of_eq ht] at h
    exact (OpenExtension.some_ne_point _ h).elim
  · rw [arcThrough_of_lt hs, arcThrough_of_gt ht] at h
    exact (hyz (Prod.ext_iff.1 (OpenExtension.some_injective h)).1).elim
  · rw [arcThrough_of_eq hs, arcThrough_of_lt ht] at h
    exact (OpenExtension.point_ne_some _ h).elim
  · exact Subtype.ext (hs.trans ht.symm)
  · rw [arcThrough_of_eq hs, arcThrough_of_gt ht] at h
    exact (OpenExtension.point_ne_some _ h).elim
  · rw [arcThrough_of_gt hs, arcThrough_of_lt ht] at h
    exact (hyz (Prod.ext_iff.1 (OpenExtension.some_injective h)).1.symm).elim
  · rw [arcThrough_of_gt hs, arcThrough_of_eq ht] at h
    exact (OpenExtension.some_ne_point _ h).elim
  · rw [arcThrough_of_gt hs, arcThrough_of_gt ht] at h
    have h2 := CofiniteTopology.of.injective (Prod.ext_iff.1 (OpenExtension.some_injective h)).2
    exact Subtype.ext (by linarith)

theorem continuous_arcThrough (y z : Y) : Continuous (arcThrough y z) := by
  refine continuous_iff_continuousAt.2 fun t ↦ ?_
  rcases lt_trichotomy (t : ℝ) (1 / 2) with ht | ht | ht
  · refine continuousAt_of_eventuallyEq (g := fun s : I ↦ (y.1, CofiniteTopology.of
      (CofiniteTopology.of.symm y.2 + 1 * (s : ℝ))))
      (continuous_const.prodMk (continuous_affine _ _ one_ne_zero)) ?_
    have hopen : IsOpen {s : I | (s : ℝ) < 1 / 2} :=
      isOpen_lt continuous_subtypeVal continuous_const
    filter_upwards [hopen.mem_nhds ht] with s hs
    rw [arcThrough_of_lt hs, one_mul]
  · exact continuousAt_of_eq_point (arcThrough_of_eq ht)
  · refine continuousAt_of_eventuallyEq (g := fun s : I ↦ (z.1, CofiniteTopology.of
      (CofiniteTopology.of.symm z.2 + 1 + (-1) * (s : ℝ))))
      (continuous_const.prodMk (continuous_affine _ _ (by norm_num))) ?_
    have hopen : IsOpen {s : I | 1 / 2 < (s : ℝ)} :=
      isOpen_lt continuous_const continuous_subtypeVal
    filter_upwards [hopen.mem_nhds ht] with s hs
    rw [arcThrough_of_gt hs]
    congr 3
    ring

/-- The open extension of `Y` is injectively path connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases x with _ | x <;> rcases y with _ | y
  · exact (hxy rfl).elim
  · exact ⟨pathFromPoint y, arcFromPoint_injective y⟩
  · exact ⟨(pathFromPoint x).symm,
      (arcFromPoint_injective x).comp unitInterval.symm_involutive.injective⟩
  · by_cases h1 : x.1 = y.1
    · have h2 : CofiniteTopology.of.symm x.2 ≠ CofiniteTopology.of.symm y.2 := by
        intro h
        exact hxy (congrArg OpenExtension.some
          (Prod.ext h1 (CofiniteTopology.of.symm.injective h)))
      let k := CofiniteTopology.of.symm y.2 - CofiniteTopology.of.symm x.2
      have hk : k ≠ 0 := sub_ne_zero.2 (Ne.symm h2)
      let γ : Path (OpenExtension.some x : X) (OpenExtension.some y) :=
        { toFun := fun t ↦ OpenExtension.some (x.1, CofiniteTopology.of
            (CofiniteTopology.of.symm x.2 + k * (t : ℝ)))
          continuous_toFun := OpenExtension.continuous_some.comp
            (continuous_const.prodMk (continuous_affine _ _ hk))
          source' := by simp only [Icc.coe_zero, mul_zero, add_zero, Equiv.apply_symm_apply,
              Prod.mk.eta]
          target' := by
            simp only [Icc.coe_one, mul_one, k, add_sub_cancel, Equiv.apply_symm_apply]
            rw [h1] }
      refine ⟨γ, fun s t h ↦ ?_⟩
      have h3 := CofiniteTopology.of.injective
        (Prod.ext_iff.1 (OpenExtension.some_injective h)).2
      exact Subtype.ext (mul_left_cancel₀ hk (add_left_cancel h3))
    · refine ⟨{ toFun := arcThrough x y
                continuous_toFun := continuous_arcThrough x y
                source' := by
                  rw [arcThrough_of_lt (by norm_num)]
                  simp only [Icc.coe_zero, add_zero, Equiv.apply_symm_apply]
                  rfl
                target' := by
                  rw [arcThrough_of_gt (by norm_num)]
                  simp only [Icc.coe_one, add_sub_cancel_right, Equiv.apply_symm_apply]
                  rfl }, arcThrough_injective h1⟩

/-- The product of the cofinite topologies on `ℕ` and `ℝ` is not locally path connected. -/
theorem not_locallyPathConnectedSpace_Y : ¬ LocallyPathConnectedSpace Y := by
  intro h
  let y : Y := (CofiniteTopology.of 0, CofiniteTopology.of 0)
  obtain ⟨W, ⟨hW, hWc⟩, -⟩ := (h.path_connected_basis y).mem_iff.1 univ_mem
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 hW
  rw [CofiniteTopology.nhds_eq, mem_sup] at hu
  have hev : ∀ᶠ n : CofiniteTopology ℕ in cofinite, n ∈ u ∧ n ≠ CofiniteTopology.of 0 :=
    Filter.Eventually.and hu.2 (Filter.eventually_cofinite_ne _)
  obtain ⟨n, hnu, hn⟩ := hev.exists
  have hy : y ∈ W := huv ⟨mem_pure.1 hu.1, mem_of_mem_nhds hv⟩
  have hz : ((n : CofiniteTopology ℕ), (CofiniteTopology.of 0 : CofiniteTopology ℝ)) ∈ W :=
    huv ⟨hnu, mem_of_mem_nhds hv⟩
  have hj := ((hWc.joinedIn _ hy _ hz).joined).map continuous_fst
  exact hn (Joined.eq_of_countable hj).symm

/-- TBE-OP-10939 holds: there is an arc connected Noetherian space that is not locally path
connected. -/
theorem curated100Frontier10939 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10939 :=
  ⟨X, inferInstance, injectivelyPathConnectedSpace, inferInstance,
    fun h ↦ not_locallyPathConnectedSpace_Y (OpenExtension.locallyPathConnectedSpace_iff.1 h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10939

end
end _Consolidated_073

-- Source: TbeOp10942.lean
section _Consolidated_074

/-!
# TBE-OP-10942

TBE-OP-10942: there is a biconnected space that is not sober and has weight greater than `𝔠`. The
proof uses `TopologyByExample.Spaces.HyperfilterSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10942

/-- TBE-OP-10942: there is a biconnected space that is not sober and has weight greater
than `𝔠`. -/
theorem curated100Frontier10942 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10942 :=
  ⟨HyperfilterSpace.Space, inferInstance, HyperfilterSpace.biconnectedSpace,
    HyperfilterSpace.not_soberSpace,
    HyperfilterSpace.not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10942

end
end _Consolidated_074

-- Source: TbeOp10959.lean
section _Consolidated_075

/-!
# Completely normal $d$-spaces are sober (TBE-OP-10959)

In a completely normal space, two points that are incomparable in the specialisation order have
disjoint open neighbourhoods, so an irreducible set is a chain for the specialisation order. In a
$d$-space a nonempty chain has a specialisation supremum in its closure; for an irreducible closed
set this supremum is a generic point. Hence every completely normal $d$-space is sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10959

variable {X : Type} [TopologicalSpace X]

/-- In a completely normal space, any two points of an irreducible set are comparable in the
specialisation order. -/
theorem specLETotal [CompletelyNormalSpace X] {S : Set X} (hS : IsIrreducible S) {x y : X}
    (hx : x ∈ S) (hy : y ∈ S) : SpecLE x y ∨ SpecLE y x := by
  by_contra h
  push Not at h
  obtain ⟨hxy, hyx⟩ := h
  have h1 : Disjoint (closure ({x} : Set X)) {y} := disjoint_singleton_right.2 hyx
  have h2 : Disjoint ({x} : Set X) (closure {y}) := disjoint_singleton_left.2 hxy
  have hd := completely_normal h1 h2
  rw [nhdsSet_singleton, nhdsSet_singleton] at hd
  obtain ⟨U, hU, V, hV, hUV⟩ := (Filter.disjoint_iff).1 hd
  obtain ⟨U', hU'U, hU'o, hxU'⟩ := mem_nhds_iff.1 hU
  obtain ⟨V', hV'V, hV'o, hyV'⟩ := mem_nhds_iff.1 hV
  obtain ⟨z, -, hzU, hzV⟩ := hS.2 U' V' hU'o hV'o ⟨x, hx, hxU'⟩ ⟨y, hy, hyV'⟩
  exact hUV.ne_of_mem (hU'U hzU) (hV'V hzV) rfl

/-- Every completely normal $d$-space is sober. -/
theorem soberSpaceOfCompletelyNormalDSpace [CompletelyNormalSpace X] (hD : DSpace X) :
    SoberSpace X := by
  have : T0Space X := hD.t0
  refine { sober := ?_ }
  intro S hS hSc
  have hdir : DirectedOn SpecLE S := by
    intro x hx y hy
    rcases specLETotal hS hx hy with h | h
    · exact ⟨y, hy, h, subset_closure rfl⟩
    · exact ⟨x, hx, subset_closure rfl, h⟩
  obtain ⟨s, hlub, hsS⟩ := hD.exists_lub_and_mem_closure S hS.nonempty hdir
  rw [hSc.closure_eq] at hsS
  refine ⟨s, ?_⟩
  rw [isGenericPoint_def]
  apply Subset.antisymm
  · exact (closure_minimal (singleton_subset_iff.2 hsS) hSc)
  · intro d hd
    exact hlub.1 d hd

/-- TBE-OP-10959 has a negative answer: every completely normal $d$-space is sober. -/
theorem not_curated100Frontier10959 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10959 := by
  rintro ⟨X, _, hN, hD, hS⟩
  exact hS (soberSpaceOfCompletelyNormalDSpace hD)

end TopologyByExample.OpenProblems.Solutions.TbeOp10959

end
end _Consolidated_075

-- Source: TbeOp10960.lean
section _Consolidated_076

/-!
# Completely normal $d$-spaces are sober (TBE-OP-10960)

The theorem is in `TopologyByExample.Theorems.CompletelyNormalDSpaceSober`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CompletelyNormalDSpaceSober

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10960

/-- `TBE-OP-10960` has a negative answer: a completely normal $d$-space is well-filtered. -/
theorem not_curated100Frontier10960 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10960 := by
  rintro ⟨X, _, hcn, hd, hwf⟩
  have := hcn
  have := hd
  have := soberSpace_of_completelyNormal_dSpace (X := X)
  exact hwf wellFilteredSpace_of_soberSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10960

end
end _Consolidated_076

-- Source: TbeOp10964.lean
section _Consolidated_077

/-!
# A contractible, locally relatively compact, non-metacompact space (TBE-OP-10964)

The cone over `[0, ω₁]` with the endpoint `(ω₁, 0)` of its base removed
(`TopologyByExample.PuncturedOrdinalCone`) is contractible and locally relatively compact, and
not metacompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10964

/-- `TBE-OP-10964` has a positive answer. -/
theorem curated100Frontier10964 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10964 :=
  ⟨PuncturedOrdinalCone, inferInstance, inferInstance, inferInstance,
    PuncturedOrdinalCone.not_metacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10964

end
end _Consolidated_077

-- Source: TbeOp10978.lean
section _Consolidated_078

/-!
# No countably compact P-space fails to be sequentially compact (TBE-OP-10978)

Countably compact P-spaces are sequentially compact
(`TopologyByExample.seqCompactSpace_of_countablyCompact_pSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10978

/-- TBE-OP-10978 is false: no countably compact P-space fails to be sequentially compact. -/
theorem not_curated100Frontier10978 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10978 := by
  rintro ⟨X, _, _, _, h⟩
  exact h seqCompactSpace_of_countablyCompact_pSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10978

end
end _Consolidated_078

-- Source: TbeOp10979.lean
section _Consolidated_079

/-!
# A countably compact P-space that is not weakly locally compact (TBE-OP-10979)

The witness and its properties are in `TopologyByExample.Spaces.CountableSubsetsRealPSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CountableSubsetsRealPSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10979

/-- `TBE-OP-10979` has a positive answer. -/
theorem curated100Frontier10979 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10979 :=
  ⟨Pt, inferInstance, countablyCompactSpace, pSpace, not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10979

end
end _Consolidated_079

-- Source: TbeOp10992.lean
section _Consolidated_080

/-!
# A totally path-disconnected fixed-point space with non-unique sequential limits (TBE-OP-10992)

The Cantor set with one extra point whose neighbourhoods are the cofinite sets
(`TopologyByExample.CantorPlusCofinitePoint`) is `T₁`, totally path-disconnected and has the
fixed-point property, and its sequential limits are not unique.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10992

/-- `TBE-OP-10992` has a positive answer. -/
theorem curated100Frontier10992 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10992 :=
  ⟨CantorPlusCofinitePoint, inferInstance, inferInstance, inferInstance,
    CantorPlusCofinitePoint.not_uniqueSequentialLimitsSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10992

end
end _Consolidated_080
