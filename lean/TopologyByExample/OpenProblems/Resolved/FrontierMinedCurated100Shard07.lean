/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Topology.Instances.ZMod
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Slices.FiniteT0.MapSearchExamples
public import TopologyByExample.Slices.FiniteT0.Stong
public import TopologyByExample.Spaces.ApexCube
public import TopologyByExample.Spaces.ArmTailBooleanGroup
public import TopologyByExample.Spaces.BetaNatCloud
public import TopologyByExample.Spaces.BetaNatCofiniteNat
public import TopologyByExample.Spaces.BiconnectedPSpace
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.ClubFan
public import TopologyByExample.Spaces.CoarseBetaSpace
public import TopologyByExample.Spaces.CoarseCantorSequenceProduct
public import TopologyByExample.Spaces.CocompactRat
public import TopologyByExample.Spaces.CocompactRationals
public import TopologyByExample.Spaces.CocountableBlockSpace
public import TopologyByExample.Spaces.CompactComplementRationals
public import TopologyByExample.Spaces.ContinuumFan
public import TopologyByExample.Spaces.CorkscrewDispersionTreeUnit
public import TopologyByExample.Spaces.CosetNoetherian
public import TopologyByExample.Spaces.CountableClosureLine
public import TopologyByExample.Spaces.CountableClosureRefinement
public import TopologyByExample.Spaces.CountableDeletionCantor
public import TopologyByExample.Spaces.EdgedPlank
public import TopologyByExample.Spaces.FiniteSupportSequences
public import TopologyByExample.Spaces.GadgetPoset
public import TopologyByExample.Spaces.GolombSpace
public import TopologyByExample.Spaces.HewittCondensedBernsteinNiemytzki
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Spaces.KhalimskyOmegaOneOpenParacompact
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOneEventualSuccessors
public import TopologyByExample.Spaces.OmegaOneInitialCantor
public import TopologyByExample.Spaces.OmegaOneSuccFinsetCosets
public import TopologyByExample.Spaces.OmegaOneSuccUpperSets
public import TopologyByExample.Spaces.PlaneApex
public import TopologyByExample.Spaces.RationalEndTree
public import TopologyByExample.Spaces.RealLineIsolatedPointAtZero
public import TopologyByExample.Spaces.RealUltrafilterPoint
public import TopologyByExample.Spaces.RealWithTwoGenericPoints
public import TopologyByExample.Spaces.SequenceLinePreimageInBetaD
public import TopologyByExample.Spaces.SmallSetLTwo
public import TopologyByExample.Spaces.SparseSpikes
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
public import TopologyByExample.Spaces.ThreeSequenceDispersionSpace
public import TopologyByExample.Spaces.TreeOverBeta
public import TopologyByExample.Spaces.UltraCopies
public import TopologyByExample.Spaces.UltrafilterRudinDowker
public import TopologyByExample.Spaces.UpperSetFinsetReal
public import TopologyByExample.Theorems.AlexandrovBiconnectedCoherent
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BetaNatInPower
public import TopologyByExample.Theorems.BiconnectedBridgeTree
public import TopologyByExample.Theorems.BiconnectedPCoherent
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWDispersion
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactUltrafilterNotSober
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CoreCompactPSpaceLocallyConnected
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSupportCoarse
public import TopologyByExample.Theorems.CountablyParacompactSubmetrizable
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtensionDispersion
public import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HereditarilyParacompactCompactSets
public import TopologyByExample.Theorems.HereditarilyParacompactSober
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.KhalimskyOmegaOneNotMetacompact
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LiphamZfcHarvest
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.LowerSetWellOrder
public import TopologyByExample.Theorems.MediumCluster4MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetacompactnessSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderTopologyZeroDimensional
public import TopologyByExample.Theorems.PLimitClosure
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParacompactSigmaLocallyFinite
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerWeight
public import TopologyByExample.Theorems.PowerWeightContinuum
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.SeparableHereditarilyParacompact
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SmallSetTopology
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StationaryPsi
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechNotCDH
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.StronglyConnectedPower
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SubmetrizableCountablyParacompactRegular
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniformConeFixedPoint
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public import TopologyByExample.Slices.FiniteT0.FixedPointModelsPart01

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard07`

Consolidated from 80 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CuratedWitnesses/ClubFan.lean
section _Consolidated_001

/-!
# A witness from the club fan

The club fan over `ℕ` has exactly `ℵ₁` points, hence at most `2 ^ 𝔠`; it is a P-space and is not
radial. This settles TBE-OP-10203 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.ClubFan

open FrontierMined

/-- TBE-OP-10203: a P-space of cardinality at most `2 ^ 𝔠` that is not radial. -/
theorem op10203 : Curated100Frontier10203 :=
  ⟨TopologyByExample.ClubFan ℕ, inferInstance,
    CompactHausdorff.cardinalityAtMostContinuum_le_two_to_c
      (CardinalityAlephOne.atMostContinuum TopologyByExample.ClubFan.mk_eq_aleph_one),
    inferInstance, TopologyByExample.ClubFan.not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.ClubFan

end
end _Consolidated_001

-- Source: ExploitAudit/CuratedWitnessUltrafilterRudinDowker.lean
section _Consolidated_002

/-!
# Curated frontier rows witnessed by Ultrafilter closed extension of Rudin’s Dowker space

Each row below asks for a space with three listed properties; the space
`TopologyByExample.UltrafilterRudinDowker` has them, by its recorded properties and the library's
implication theorems.

Found by the leaderboard-exploit audit: the row was already witnessed by a space of the library.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterRudinDowker

open TopologyByExample.OpenProblems.FrontierMined

theorem derive10472Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X]
    [T1Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace
theorem derive10472 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.AnticompactSpace X)
    (h1 : ¬(TopologyByExample.HomogeneousSpace X)) (h2 : PreirreducibleSpace X) (h3 : T1Space X) :
    (PreirreducibleSpace X) ∧
    (TopologyByExample.SequentiallyDiscreteSpace X) ∧
    (¬(TopologyByExample.HomogeneousSpace X)) := by
  have h4 : TopologyByExample.SequentiallyDiscreteSpace X := (@derive10472Rule0 X t h0 h3)
  exact ⟨h2, h4, h1⟩

/-- TBE-OP-10472: witnessed by Ultrafilter closed extension of Rudin’s Dowker space (content space
`ultrafilter-rudin-dowker`). -/
theorem op10472 : Curated100Frontier10472 :=
  ⟨TopologyByExample.UltrafilterRudinDowker, inferInstance,
    derive10472 TopologyByExample.UltrafilterRudinDowker
        TopologyByExample.MediumCluster4MainClosures.UltrafilterRudinDowkerClosures.anticompactSpace
        TopologyByExample.UltrafilterRudinDowker.not_homogeneousSpace
        TopologyByExample.UltrafilterRudinDowker.preirreducibleSpace
        TopologyByExample.UltrafilterRudinDowker.t1Space⟩

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterRudinDowker

end
end _Consolidated_002

-- Source: TbeOp10038.lean
section _Consolidated_003

/-!
# A sequentially discrete, weakly locally compact space that is not Baire (TBE-OP-10038)

The space `TopologyByExample.TreeOverBeta.X`, a copy of `βZ` below the ultrafilter tree on the
finite lists of naturals, is compact (hence weakly locally compact) and sequentially discrete but
not Baire.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10038

/-- `TBE-OP-10038`: a sequentially discrete, weakly locally compact space that is not Baire. -/
theorem curated100Frontier10038 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10038 :=
  ⟨TreeOverBeta.X, inferInstance, TreeOverBeta.sequentiallyDiscreteSpace, inferInstance,
    TreeOverBeta.notBaireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10038

end
end _Consolidated_003

-- Source: TbeOp10041.lean
section _Consolidated_004

/-!
# TBE-OP-10041

TBE-OP-10041: every hereditarily paracompact space with no nontrivial convergent sequence is
coherent. The proof uses `TopologyByExample.Theorems.HereditarilyParacompactCompactSets`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10041

open TopologyByExample.HereditarilyParacompactCompactSets

/-- TBE-OP-10041: every hereditarily paracompact space with no nontrivial convergent sequence is
coherent. -/
theorem not_curated100Frontier10041 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10041 := by
  rintro ⟨X, _, ⟨hpc⟩, hnc, hns⟩
  exact hnc ⟨fun K₁ K₂ h₁ _ _ _ ↦
    ((finite_of_isCompact_of_hereditarilyParacompact hpc hns h₁).subset
      inter_subset_left).isCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10041

end
end _Consolidated_004

-- Source: TbeOp10042.lean
section _Consolidated_005

/-!
# A finite space with the fixed-point property that is not contractible (TBE-OP-10042)

The eleven-point finite `T₀` model of the circle `fppCircleElevenCode.Space` is finite, has the
fixed-point property and is not simply connected, hence not contractible.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10042

open TopologyByExample.FinitePoset.MapSearch.FPPModels
open TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-10042: the eleven-point model of the circle is finite and has the fixed-point property,
but is not contractible. -/
theorem curated100Frontier10042 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10042 :=
  ⟨fppCircleElevenCode.Space, inferInstance, inferInstance, fppCircleEleven_fixedPointProperty,
    fun h ↦ fppCircleEleven_not_simplyConnected (@SimplyConnectedSpace.ofContractible _ _ h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10042

end
end _Consolidated_005

-- Source: TbeOp10056.lean
section _Consolidated_006

/-!
# An anticompact realcompact space that is not totally separated (TBE-OP-10056)

The reals with the initial topology of the identity and all thin spikes are realcompact, have only
finite compact sets, and are connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10056

/-- TBE-OP-10056 has a positive answer: the reals refined by thin spikes. -/
theorem curated100Frontier10056 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10056 :=
  ⟨SparseSpikes.Sp, inferInstance, SparseSpikes.anticompactSpace, SparseSpikes.realcompactSpace,
    fun _ ↦ SparseSpikes.notTotallyDisconnectedSpace inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10056

end
end _Consolidated_006

-- Source: TbeOp10067.lean
section _Consolidated_007

/-!
# A biconnected space containing `βℕ` without a dispersion point (TBE-OP-10067)

The biconnected bridge tree over the totally disconnected space `βℕ` is biconnected, has no
dispersion point, and its copy of the base is a closed embedding of `βℕ`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10067

open OpenProblems.FrontierMined

/-- TBE-OP-10067: some biconnected space contains a copy of `βℕ` and has no dispersion point. -/
theorem curated100Frontier10067 : Curated100Frontier10067 :=
  ⟨BiconnectedBridgeTree (Ultrafilter ℕ), inferInstance,
    BiconnectedBridgeTree.biconnectedSpace,
    ⟨⟨_, BiconnectedBridgeTree.isClosedEmbedding_base.isEmbedding⟩⟩,
    BiconnectedBridgeTree.not_hasDispersionPoint⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10067

end
end _Consolidated_007

-- Source: TbeOp10071.lean
section _Consolidated_008

/-!
# TBE-OP-10071

TBE-OP-10071 has a positive answer: `CompactUltrafilterDoubledCantor` is biconnected, not locally
connected and not sober. The proof uses `TopologyByExample.Theorems.CompactUltrafilterNotSober`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10071

open TopologyByExample.CompactUltrafilterDoubledCantor
open TopologyByExample.CompactUltrafilterNotSober

/-- TBE-OP-10071 has a positive answer: `CompactUltrafilterDoubledCantor` is biconnected, not
locally connected and not sober. -/
theorem curated100Frontier10071 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10071 :=
  ⟨CompactUltrafilterDoubledCantor, inferInstance, biconnectedSpace, not_locallyConnectedSpace,
    fun h ↦ not_quasiSober h.toQuasiSober⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10071

end
end _Consolidated_008

-- Source: TbeOp10087.lean
section _Consolidated_009

/-!
# A Hausdorff space with the fixed-point property, not functionally Hausdorff (TBE-OP-10087)

The Golomb space is countable, Hausdorff and connected with more than one point. Being countable
and Hausdorff it has no nonconstant paths, and being connected it is not functionally Hausdorff.
The cone over it is Hausdorff, has the fixed-point property, and is not functionally Hausdorff
because it contains a copy of the Golomb space.

The fixed-point property of the cone is
`TopologyByExample.UniformCone.fixedPointProperty`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

open TopologyByExample.UniformCone

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10087

/-- The Golomb space is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace_golomb : ¬ FunctionallyHausdorffSpace GolombSpace := by
  intro h
  have := totallySeparatedSpace_of_countable (X := GolombSpace)
  have hs := (isPreconnected_univ (α := GolombSpace)).subsingleton
  have : ArithProgSpace.mk 1 one_pos = (ArithProgSpace.mk 2 two_pos : GolombSpace) :=
    hs (mem_univ _) (mem_univ _)
  have := congrArg ArithProgSpace.val this
  simp [ArithProgSpace.val, ArithProgSpace.mk] at this

/-- The Golomb space has no nonconstant paths. -/
theorem totallyPathDisconnectedSpace_golomb : TotallyPathDisconnectedSpace GolombSpace :=
  totallyPathDisconnectedSpace_of_mk_lt_continuum (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- The cone over the Golomb space is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace_cone :
    ¬ FunctionallyHausdorffSpace (UniformCone GolombSpace) := by
  intro h
  exact not_functionallyHausdorffSpace_golomb
    (FunctionallyHausdorffSpace.of_injective_continuous isEmbedding_base.injective continuous_base)

/-- `TBE-OP-10087` has a positive answer, witnessed by the cone over the Golomb space. -/
theorem curated100Frontier10087 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10087 := by
  have := totallyPathDisconnectedSpace_golomb
  exact ⟨UniformCone GolombSpace, inferInstance, UniformCone.fixedPointProperty, inferInstance,
    not_functionallyHausdorffSpace_cone⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10087

end
end _Consolidated_009

-- Source: TbeOp10091.lean
section _Consolidated_010

/-!
# A P-space with a dispersion point that is not path connected (TBE-OP-10091)

The cube `2^ℝ` with countable-coordinate cylinders and an apex
(`TopologyByExample.ApexCube`) is a P-space with a dispersion point and is not path connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10091

/-- TBE-OP-10091 holds: a P-space with a dispersion point need not be path connected. -/
theorem curated100Frontier10091 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10091 :=
  ⟨ApexCube, inferInstance, ApexCube.hasDispersionPoint, ApexCube.pSpace,
    ApexCube.not_pathPreconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10091

end
end _Consolidated_010

-- Source: TbeOp10102.lean
section _Consolidated_011

/-!
# A KC, locally path-connected space that is not sober (TBE-OP-10102)

`ℓ²(ω₁)`, with the closed sets the whole space and the norm-closed sets supported on countably
many coordinates (`TopologyByExample.SmallSetLTwo`), is KC and locally path-connected, and not
sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10102

/-- `TBE-OP-10102` has a positive answer. -/
theorem curated100Frontier10102 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10102 :=
  ⟨SmallSetLTwo, inferInstance, SmallSetLTwo.kcSpace, SmallSetLTwo.locallyPathConnectedSpace,
    SmallSetLTwo.not_soberSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10102

end
end _Consolidated_011

-- Source: TbeOp10115.lean
section _Consolidated_012

/-!
# A strongly connected Hausdorff space of weight above the continuum (TBE-OP-10115)

Powers of strongly connected spaces are strongly connected
(`TopologyByExample.stronglyConnectedSpace_pi`), and a power of a Hausdorff space with two points
has weight at least the size of the index set
(`TopologyByExample.PowerWeight.mk_le_of_isTopologicalBasis`). Hence the power of the strongly
connected Hausdorff space `HewittCondensedBernsteinNiemytzki.Space` indexed by `Set ℝ` is
strongly connected, Hausdorff and of weight above the continuum.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/
@[expose] public section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10115

/-- TBE-OP-10115 holds: a power of a strongly connected Hausdorff space with many factors. -/
theorem curated100Frontier10115 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10115 := by
  have := HewittCondensedBernsteinNiemytzki.stronglyConnectedSpace
  obtain ⟨a, b, hab⟩ := exists_pair_ne HewittCondensedBernsteinNiemytzki.Space
  refine ⟨Set ℝ → HewittCondensedBernsteinNiemytzki.Space, inferInstance,
    inferInstance, inferInstance, fun ⟨B, hB, hc⟩ => ?_⟩
  have h1 := PowerWeight.mk_le_of_isTopologicalBasis hab hB
  have h2 : 𝔠 < #(Set ℝ) := by
    rw [Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor _
  exact absurd (h2.trans_le (h1.trans hc)) (lt_irrefl _)


end TopologyByExample.OpenProblems.Solutions.TbeOp10115

end
end _Consolidated_012

-- Source: TbeOp10130.lean
section _Consolidated_013

/-!
# A homogeneous totally separated space that is not completely regular (TBE-OP-10130)

The Cantor set with its topology refined by deleting countable sets
(`TopologyByExample.CountableDeletionCantor.Space`) is homogeneous and totally separated but
not regular, hence not completely regular.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10130

open TopologyByExample.CountableDeletionCantor

/-- TBE-OP-10130 has a positive answer. -/
theorem curated100Frontier10130 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10130 :=
  ⟨Space, inferInstance, homogeneousSpace, totallySeparatedSpace,
    fun _ ↦ not_regularSpace inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10130

end
end _Consolidated_013

-- Source: TbeOp10137.lean
section _Consolidated_014

/-!
# A rigid space with no countable dispersion set and no injective convergent sequence (TBE-OP-10137)

Let `W` be a well-ordered set (here `ω₁`). The poset `GadgetPoset W` has a point `v a` for each
`a : W` and, for each pair `a < b`, two points `m a b < v b` and `n a b < m a b`, with also
`n a b < v a`. Give it the topology whose open sets are its upper sets.

* Every point has finitely many points above it, so every compact set is finite and there is no
  injective convergent sequence.
* Homeomorphisms are order automorphisms. Such an automorphism permutes the maximal points
  `v a`, the points `n a b` (minimal, not maximal) and the points `m a b` (neither). The gadget
  over a pair `a < b` records which of `v a`, `v b` is the larger, so the induced permutation of
  `W` is strictly monotone in both directions, hence the identity, and then the automorphism is
  the identity: the space is rigid.
* For uncountable `W`, a countable set `D` involves countably many indices, so some pair `a < b`
  avoids them; the upper set of `n a b` misses `D`, has a least element, hence is preconnected,
  and has more than one point. So `D` is not a dispersion set.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10137

open TopologyByExample.OpenProblems.FrontierMined

open GadgetPoset

/-- The gadget poset over an uncountable well-order, in the upper set topology, is rigid, has no
countable dispersion set and has no injective convergent sequence. -/
theorem curated100Frontier10137 : Curated100Frontier10137 := by
  let : TopologicalSpace (GadgetPoset OmegaOne) := Topology.upperSet _
  refine ⟨GadgetPoset OmegaOne, inferInstance, ⟨fun h ↦ ?_⟩, fun ⟨D, hD, hdisp⟩ ↦ ?_, ?_⟩
  · -- a homeomorphism is an order automorphism
    have hmono : ∀ g : GadgetPoset OmegaOne ≃ₜ GadgetPoset OmegaOne, Monotone g := fun g ↦
      IsUpperSet.monotone_iff_continuous.2 g.continuous
    let e : GadgetPoset OmegaOne ≃o GadgetPoset OmegaOne :=
      { toEquiv := h.toEquiv
        map_rel_iff' := fun {x y} ↦ ⟨fun hxy ↦ by
          simpa using hmono h.symm hxy, fun hxy ↦ hmono h hxy⟩ }
    ext x
    exact congrArg (· x) (eq_refl e)
  · -- a countable set misses the gadget over some pair
    set A : Set OmegaOne := ⋃ x ∈ D, x.support
    have hA : A.Countable := hD.biUnion fun x _ ↦ (support_finite x).countable
    have hinf : Aᶜ.Infinite := fun hf ↦
      Set.not_countable_univ (by simpa using hA.union hf.countable)
    have key : ∀ a b : OmegaOne, a ∉ A → b ∉ A → a < b → False := by
      intro a b ha hb h
      have hT : Ici (n a b h) ⊆ Dᶜ := by
        intro y hy hyD
        have hy' : a ∈ y.support ∨ b ∈ y.support := by
          cases y <;> simp_all [le_def, le, support]
        rcases hy' with hy' | hy'
        · exact ha (mem_biUnion hyD hy')
        · exact hb (mem_biUnion hyD hy')
      have hpre : IsPreconnected (Ici (n a b h)) := by
        rintro u w hu hw hTuw ⟨y, hyT, hyu⟩ ⟨z, hzT, hzw⟩
        rcases hTuw (self_mem_Ici (a := n a b h)) with hxu | hxw
        · exact ⟨z, hzT, IsUpperSet.isOpen_iff_isUpperSet.1 hu hzT hxu, hzw⟩
        · exact ⟨y, hyT, hyu, IsUpperSet.isOpen_iff_isUpperSet.1 hw hyT hxw⟩
      have := hdisp _ hT hpre (self_mem_Ici (a := n a b h))
        (show v a ∈ Ici (n a b h) from Or.inl rfl)
      cases this
    obtain ⟨a, ha, b, hb, hab⟩ := hinf.nontrivial
    rcases hab.lt_or_gt with h | h
    · exact key a b ha hb h
    · exact key b a hb ha h
  · have : AnticompactSpace (GadgetPoset OmegaOne) :=
      ⟨fun _ hs ↦ IsUpperSet.finite_of_isCompact GadgetPoset.finite_Ici hs⟩
    exact not_hasNontrivialConvergentSequence_of_anticompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10137

end
end _Consolidated_014

-- Source: TbeOp10164.lean
section _Consolidated_015

/-!
# A pseudocompact Tychonoff space that is not countably metacompact (TBE-OP-10164)

The space `TopologyByExample.StationaryPsi.Space`, built from a free ultrafilter Ψ-like
construction over `ω₁` and Ulam's disjoint stationary sets, is completely regular and
pseudocompact but not countably metacompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.StationaryPsi

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10164

/-- TBE-OP-10164: a completely regular pseudocompact space that is not countably metacompact. -/
theorem curated100Frontier10164 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10164 :=
  ⟨Space, inferInstance, inferInstance, pseudocompactSpace, notCountablyMetacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10164

end
end _Consolidated_015

-- Source: TbeOp10165.lean
section _Consolidated_016

/-!
# Countably paracompact spaces with a σ-locally finite base are metacompact (TBE-OP-10165)

Let `B = ⋃ n, B n` be a base with every `B n` locally finite, and let `𝒰` be an open cover. Let
`R n` be the members of `B n` contained in some member of `𝒰`, and `G n` the union of all members
of `R k` for `k ≤ n`. The sets `G n` form a countable open cover, so they have a locally finite
open refinement `𝒱`; for each `V ∈ 𝒱` choose `N V` with `V ⊆ G (N V)`. The sets `V ∩ b` with
`V ∈ 𝒱` and `b ∈ R k` for some `k ≤ N V` form an open cover refining `𝒰`, and each point lies in
only finitely many of them, because it lies in only finitely many `V ∈ 𝒱` and in only finitely
many members of each `B k`. No separation axiom is assumed.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10165

variable {X : Type*} [TopologicalSpace X]

/-- A locally finite family of sets, indexed by itself, has only finitely many members containing
a given point. -/
theorem finite_mem_of_locallyFinite {s : Set (Set X)} (hs : LocallyFinite fun b : s ↦ (b : Set X))
    (x : X) : {b ∈ s | x ∈ b}.Finite := by
  refine ((hs.point_finite x).image Subtype.val).subset ?_
  rintro b ⟨hb, hxb⟩
  exact ⟨⟨b, hb⟩, hxb, rfl⟩

/-- A countably paracompact space with a σ-locally finite base is metacompact. -/
theorem metacompactSpace [CountablyParacompactSpace X] [SigmaLocallyFiniteBase X] :
    MetacompactSpace X := by
  obtain ⟨B, hB, hBlf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  refine ⟨fun U hUo hUcov ↦ ?_⟩
  let R : ℕ → Set (Set X) := fun n ↦ {b ∈ B n | ∃ u ∈ U, b ⊆ u}
  let G : ℕ → Set X := fun n ↦ ⋃ k ∈ Iic n, ⋃₀ R k
  have hRo : ∀ k, ∀ b ∈ R k, IsOpen b := fun k b hb ↦ hB.isOpen (mem_iUnion.2 ⟨k, hb.1⟩)
  have hGo : ∀ n, IsOpen (G n) := fun n ↦
    isOpen_biUnion fun k _ ↦ isOpen_sUnion fun b hb ↦ hRo k b hb
  have hGcov : ⋃₀ range G = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hUcov.symm ▸ mem_univ x : x ∈ ⋃₀ U)
    obtain ⟨b, hb, hxb, hbu⟩ := hB.exists_subset_of_mem_open hxu (hUo u hu)
    obtain ⟨k, hbk⟩ := mem_iUnion.1 hb
    exact mem_sUnion.2 ⟨G k, mem_range_self k,
      mem_biUnion self_mem_Iic (mem_sUnion.2 ⟨b, ⟨hbk, u, hu, hbu⟩, hxb⟩)⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range G) (countable_range G) (by rintro _ ⟨n, rfl⟩; exact hGo n) hGcov
  have hN : ∀ v ∈ V, ∃ n, v ⊆ G n := by
    intro v hv
    obtain ⟨_, ⟨n, rfl⟩, hvg⟩ := hVref v hv
    exact ⟨n, hvg⟩
  choose! N hN using hN
  let W : Set (Set X) := {w | ∃ v ∈ V, ∃ k ∈ Iic (N v), ∃ b ∈ R k, w = v ∩ b}
  refine ⟨W, ?_, ?_, ?_, ?_⟩
  · rintro w ⟨v, hv, k, -, b, hb, rfl⟩
    exact (hVo v hv).inter (hRo k b hb)
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVcov.symm ▸ mem_univ x : x ∈ ⋃₀ V)
    obtain ⟨k, hk, b, hb, hxb⟩ : ∃ k ∈ Iic (N v), ∃ b ∈ R k, x ∈ b := by
      simpa [G] using hN v hv hxv
    exact mem_sUnion.2 ⟨v ∩ b, ⟨v, hv, k, hk, b, hb, rfl⟩, hxv, hxb⟩
  · intro x
    have hVx := finite_mem_of_locallyFinite hVlf x
    have hS : (⋃ v ∈ {v ∈ V | x ∈ v}, ⋃ k ∈ Iic (N v),
        (fun b ↦ v ∩ b) '' {b ∈ B k | x ∈ b}).Finite :=
      hVx.biUnion fun v _ ↦ (finite_Iic _).biUnion fun k _ ↦
        (finite_mem_of_locallyFinite (hBlf k) x).image _
    refine (hS.preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨w, v, hv, k, hk, b, hb, rfl⟩ hx
    simp only [mem_ofPred_eq] at hx
    simp only [mem_preimage, mem_iUnion, mem_image, mem_ofPred_eq, exists_prop]
    exact ⟨v, ⟨hv, hx.1⟩, k, hk, b, ⟨hb.1, hx.2⟩, rfl⟩
  · rintro w ⟨v, -, k, -, b, ⟨-, u, hu, hbu⟩, rfl⟩
    exact ⟨u, hu, inter_subset_right.trans hbu⟩

/-- `TBE-OP-10165` has a negative answer: every countably paracompact space with a σ-locally
finite base is metacompact. -/
theorem not_curated100Frontier10165 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10165 := by
  rintro ⟨X, _, hc, hb, hm⟩
  exact hm metacompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10165

end
end _Consolidated_016

-- Source: TbeOp10168.lean
section _Consolidated_017

/-!
# A locally arc connected non-T₀ space with a countable dispersion set (TBE-OP-10168)

The real line with two topologically indistinguishable generic points
(`TopologyByExample.RealWithTwoGenericPoints`) is arc connected and locally arc connected,
is not `T₀`, and has a countable dispersion set.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10168

/-- TBE-OP-10168 has a positive answer: the real line with two indistinguishable generic points
has a countable dispersion set and is locally arc connected, but is not T₀. -/
theorem curated100Frontier10168 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10168 :=
  ⟨RealWithTwoGenericPoints, inferInstance, RealWithTwoGenericPoints.hasCountableDispersionSet,
    RealWithTwoGenericPoints.locallyInjectivelyPathConnectedSpace,
        RealWithTwoGenericPoints.not_t0Space⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp10168

end
end _Consolidated_017

-- Source: TbeOp10170.lean
section _Consolidated_018

/-!
# A preirreducible metacompact space that is not Lindelöf

Give a preorder the topology whose open sets are its upper sets. If any two elements have a
common upper bound, any two nonempty open sets meet, so the space is preirreducible. If every
element has only finitely many elements below it, the smallest neighbourhoods `Ici a` form a
point-finite open refinement of every open cover, so the space is metacompact.

The nonempty finite sets of reals, ordered by inclusion, satisfy both conditions, and the
neighbourhoods of the singletons form an open cover with no countable subcover.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp10170.preirreducibleSpace_of_isUpperSet`
* `TopologyByExample.OpenProblems.Solutions.TbeOp10170.metacompactSpace_of_isUpperSet`
* `TopologyByExample.OpenProblems.Solutions.TbeOp10170.curated100Frontier10170`

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10170

open TopologyByExample.OpenProblems.FrontierMined

section UpperSet

variable {α : Type*} [Preorder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- An upper set topology in which any two elements have a common upper bound is
preirreducible. -/
theorem preirreducibleSpace_of_isUpperSet (h : ∀ a b : α, ∃ c, a ≤ c ∧ b ≤ c) :
    PreirreducibleSpace α where
  isPreirreducible_univ u v hu hv := by
    rintro ⟨a, -, ha⟩ ⟨b, -, hb⟩
    obtain ⟨c, hac, hbc⟩ := h a b
    rw [IsUpperSet.isOpen_iff_isUpperSet] at hu hv
    exact ⟨c, trivial, hu hac ha, hv hbc hb⟩

/-- An upper set topology in which every element has finitely many elements below it is
metacompact: the smallest neighbourhoods `Ici a` refine every open cover point-finitely. -/
theorem metacompactSpace_of_isUpperSet (hfin : ∀ b : α, (Iic b).Finite) :
    TopologyByExample.MetacompactSpace α where
  pointFinite_refinement U hUo hU := by
    refine ⟨range Ici, ?_, ?_, fun x ↦ ?_, ?_⟩
    · rintro _ ⟨a, rfl⟩
      exact IsUpperSet.isOpen_iff_isUpperSet.2 (_root_.IsUpperSet.Ici a)
    · exact eq_univ_of_forall fun a ↦ mem_sUnion.2 ⟨Ici a, mem_range_self a, self_mem_Ici⟩
    · refine (((hfin x).image Ici).preimage Subtype.val_injective.injOn).subset ?_
      rintro ⟨_, a, rfl⟩ hx
      exact ⟨a, hx, rfl⟩
    · rintro _ ⟨a, rfl⟩
      obtain ⟨u, hu, hau⟩ := mem_sUnion.1 (hU ▸ mem_univ a)
      exact ⟨u, hu, fun b hb ↦ IsUpperSet.isOpen_iff_isUpperSet.1 (hUo u hu) hb hau⟩

end UpperSet

/-- The nonempty finite sets of reals, ordered by inclusion. -/
abbrev NonemptyFinsetReal : Type := {A : Finset ℝ // A.Nonempty}

/-- The upper set topology on the nonempty finite sets of reals is preirreducible and metacompact
but not Lindelöf. -/
theorem curated100Frontier10170 : Curated100Frontier10170 := by
  let : TopologicalSpace NonemptyFinsetReal := Topology.upperSet _
  refine ⟨NonemptyFinsetReal, inferInstance,
    preirreducibleSpace_of_isUpperSet fun a b ↦
      ⟨⟨a.val ∪ b.val, a.property.mono Finset.subset_union_left⟩, Finset.subset_union_left,
        Finset.subset_union_right⟩,
    metacompactSpace_of_isUpperSet fun b ↦ ?_, fun hL ↦ ?_⟩
  · exact (b.val.powerset.finite_toSet.preimage Subtype.val_injective.injOn).subset
      fun a ha ↦ Finset.mem_powerset.2 ha
  · let S : ℝ → NonemptyFinsetReal := fun s ↦ ⟨{s}, Finset.singleton_nonempty s⟩
    obtain ⟨r, hr, hcov⟩ := hL.isLindelof_univ.elim_countable_subcover (fun s ↦ Ici (S s))
      (fun s ↦ IsUpperSet.isOpen_iff_isUpperSet.2 (_root_.IsUpperSet.Ici _))
      fun A _ ↦ mem_iUnion.2
        ⟨A.property.choose, Finset.singleton_subset_iff.2 A.property.choose_spec⟩
    obtain ⟨t, ht⟩ : ∃ t, t ∉ r := by
      by_contra! h
      exact Cardinal.not_countable_real (eq_univ_of_forall h ▸ hr)
    obtain ⟨i, hi, hit⟩ := mem_iUnion₂.1 (hcov (mem_univ (S t)))
    exact ht (Finset.singleton_subset_singleton.1 hit ▸ hi)

end TopologyByExample.OpenProblems.Solutions.TbeOp10170

end
end _Consolidated_018

-- Source: TbeOp10172.lean
section _Consolidated_019

/-!
# TBE-OP-10172

TBE-OP-10172: there is a locally relatively compact strongly connected space that is not
paracompact. The proof uses `TopologyByExample.Spaces.KhalimskyOmegaOneOpenParacompact`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10172

/-- TBE-OP-10172: there is a locally relatively compact strongly connected space that is not
paracompact. -/
theorem curated100Frontier10172 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10172 :=
  ⟨KhalimskyOmegaOneOpen, inferInstance, KhalimskyOmegaOneOpen.locallyRelativelyCompactSpace,
    KhalimskyOmegaOneOpen.stronglyConnectedSpace, KhalimskyOmegaOneOpen.not_paracompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10172

end
end _Consolidated_019

-- Source: TbeOp10173.lean
section _Consolidated_020

/-!
# A semiregular space with a dispersion point that is not coherent (TBE-OP-10173)

The witness and its properties are in `TopologyByExample.Spaces.ThreeSequenceDispersionSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.ThreeSequenceDispersionSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10173

/-- TBE-OP-10173 holds: there is a semiregular space with a dispersion point that is not
coherent. -/
theorem curated100Frontier10173 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10173 :=
  ⟨Pt, inferInstance, hasDispersionPoint, semiregularSpace, not_coherentSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10173

end
end _Consolidated_020

-- Source: TbeOp10179.lean
section _Consolidated_021

/-!
# A perfectly normal sequentially discrete space that is not metacompact (TBE-OP-10179)

In Bing's Example H keep the distinguished points together with the nondistinguished points whose
set of odd coordinates is countable. The subspace is perfectly normal, since perfect normality is
hereditary.

A sequence of nondistinguished points of the subspace converging to a distinguished point `p`
would have a countable union `S` of odd supports; a coordinate containing `p` outside `S` gives a
clopen neighbourhood of `p` that the sequence never enters. As the other points are isolated and
the distinguished points form a discrete set, every convergent sequence is eventually constant.

Bing's argument against metacompactness goes through: given finite parity conditions at
uncountably many distinguished points, infinitely many of them are met by one lifted binary
pattern, and the pattern can be cut down to the countably many coordinates involved.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10179

namespace BingSub

open BingExampleH

/-- The coordinates at which a point of Example H takes an odd value. -/
def oddSupp (x : Space) : Set Coord := {q | x.value q % 2 = 1}

/-- The distinguished points and the points with countably many odd coordinates. -/
def sub : Set Space := {x | x ∈ range point ∨ (oddSupp x).Countable}

/-- The subspace of Example H. -/
abbrev Y : Type := sub

/-- A distinguished point of the subspace. -/
noncomputable def pt (p : ℝ) : Y := ⟨point p, Or.inl ⟨p, rfl⟩⟩

/-- The traces of the spikes form a neighbourhood basis at a distinguished point. -/
theorem nhdsPt (p : ℝ) : (𝓝 (pt p)).HasBasis (fun _ ↦ True)
    (fun a : Finset Coord × ℕ ↦ Subtype.val ⁻¹' spike (point p) a.1 a.2) := by
  rw [nhds_subtype]
  exact (nhds_point p).comap _

/-- Nondistinguished points of the subspace are isolated. -/
theorem isOpenSingleton {y : Y} (hy : y.val ∉ range point) : IsOpen ({y} : Set Y) := by
  have : IsOpen ((Subtype.val : Y → Space) ⁻¹' {y.val}) :=
    (isOpen_singleton_of_not_principal hy).preimage continuous_subtypeVal
  rwa [show Subtype.val ⁻¹' {y.val} = ({y} : Set Y) from
    Set.ext fun z ↦ by simp [Subtype.ext_iff]] at this

/-- Uncountably many coordinates contain a given label. -/
theorem existsCoord (p : ℝ) {S : Set Coord} (hS : S.Countable) : ∃ q : Coord, p ∈ q ∧ q ∉ S := by
  by_contra! h
  have hinj : Injective (fun t : ℝ ↦ ({t}ᶜ : Set ℝ)) :=
    compl_injective.comp singleton_injective
  have hc : ({p}ᶜ : Set ℝ).Countable :=
    (hS.preimage hinj).mono fun t ht ↦ h _ (mem_compl_singleton_iff.2 (Ne.symm ht))
  apply not_countable_univ (α := ℝ)
  rw [← compl_union_self {p}]
  exact hc.union (countable_singleton p)

/-- Every convergent sequence in the subspace is eventually constant. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace Y := by
  classical
  refine ⟨fun u y hu ↦ ?_⟩
  by_cases hy : y.val ∈ range point
  · obtain ⟨p, hp⟩ := hy
    obtain rfl : y = pt p := Subtype.ext hp.symm
    let S : Set Coord := ⋃ n, if (u n).val ∈ range point then ∅ else oddSupp (u n).val
    have hS : S.Countable := countable_iUnion fun n ↦ by
      by_cases h : (u n).val ∈ range point
      · simp only [h, ↓reduceIte]
        exact countable_empty
      · simp only [h, ↓reduceIte]
        exact (u n).property.resolve_left h
    obtain ⟨q, hpq, hqS⟩ := existsCoord p hS
    have hyes : Subtype.val ⁻¹' yes q ∈ 𝓝 (pt p) :=
      continuous_subtypeVal.continuousAt.preimage_mem_nhds
        ((isClopen_yes q).isOpen.mem_nhds ((point_mem_yes p q).2 hpq))
    have hsp : Subtype.val ⁻¹' spike (point p) ∅ 0 ∈ 𝓝 (pt p) :=
      (nhdsPt p).mem_of_mem (i := (∅, 0)) trivial
    filter_upwards [hu hyes, hu hsp] with n h1 h2
    rcases h2 with h2 | h2
    · exact Subtype.ext h2
    · exfalso
      have hnd : (u n).val ∉ range point := fun ⟨r, hr⟩ ↦
        not_point_mem_tail _ _ _ r (hr ▸ h2)
      exact hqS (mem_iUnion.2 ⟨n, by simp only [hnd, ↓reduceIte]; exact h1⟩)
  · exact hu ((isOpenSingleton hy).mem_nhds rfl)

/-- One lifted pattern with countably many odd coordinates lies in infinitely many of any given
spikes. -/
theorem infiniteSpikes (f : ℝ → Finset Coord) (height : ℝ → ℕ) :
    ∃ x ∈ sub, {p | x ∈ spike (point p) (f p) (height p)}.Infinite := by
  classical
  obtain ⟨a, ha⟩ : ∃ a : ℕ × ℕ, ({p | ((f p).card, height p) = a}).Infinite := by
    by_contra! h
    have hc := countable_iUnion fun a ↦ (h a).countable
    apply not_countable_univ (α := ℝ)
    exact hc.mono fun p _ ↦ mem_iUnion.2 ⟨((f p).card, height p), rfl⟩
  obtain ⟨s, hs⟩ := BingExampleG.compatible_of_bounded
    (fun p ↦ (BingExampleG.point p).support) a.1 ha f
    (fun p hp ↦ (congrArg Prod.fst hp).le)
  let g := hs.natEmbedding
  let U : Set Coord := ⋃ n, ((f (g n).val : Finset Coord) : Set Coord)
  have hU : U.Countable := countable_iUnion fun n ↦ (f (g n).val).finite_toSet.countable
  refine ⟨liftBinary (s ∩ U) a.2, Or.inr (hU.mono fun q hq ↦ ?_), ?_⟩
  · have := liftBinary_parity (s ∩ U) a.2 q
    change (liftBinary (s ∩ U) a.2).value q % 2 = 1 at hq
    rw [hq] at this
    by_contra hn
    simp only [show q ∉ s ∩ U from fun h ↦ hn h.2, ↓reduceIte] at this
    exact one_ne_zero this
  · refine (infinite_range_of_injective (fun m n h ↦ g.injective (Subtype.ext h))).mono ?_
    rintro _ ⟨n, rfl⟩
    have hp := (g n).property
    apply Or.inr
    constructor
    · intro q
      rw [show height (g n).val = a.2 from congrArg Prod.snd hp.1]
      exact liftBinary_high _ a.2 q
    · intro q hq
      rw [liftBinary_parity]
      have hqU : q ∈ U := mem_iUnion.2 ⟨n, hq⟩
      have hq' : q ∈ s ↔ (g n).val ∈ q := hp.2 q hq
      by_cases h : (g n).val ∈ q <;> simp [point, h, hq', hqU]

/-- The subspace is not metacompact. -/
theorem notMetacompactSpace : ¬MetacompactSpace Y := by
  classical
  intro h
  let S : Set (Set Y) := {U | IsOpen U ∧ (pt ⁻¹' U).Subsingleton}
  have hcov : ⋃₀ S = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y.val ∈ range point
    · obtain ⟨p, hp⟩ := hy
      refine mem_sUnion.2 ⟨Subtype.val ⁻¹' basic (point p) (∅, 0),
        ⟨(isOpen_basic _ _).preimage continuous_subtypeVal, fun r hr s hs ↦ ?_⟩, ?_⟩
      · change point r ∈ basic (point p) (∅, 0) at hr
        change point s ∈ basic (point p) (∅, 0) at hs
        rw [basic_point] at hr hs
        exact point_injective (((point_mem_spike_iff _ _ _ r).1 hr).trans
          ((point_mem_spike_iff _ _ _ s).1 hs).symm)
      · change y.val ∈ basic (point p) (∅, 0)
        rw [← hp]
        exact mem_basic_self _ _
    · refine mem_sUnion.2 ⟨{y}, ⟨isOpenSingleton hy, fun r hr ↦ ?_⟩, rfl⟩
      exact (hy ⟨r, congrArg Subtype.val (mem_singleton_iff.1 hr)⟩).elim
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := h.pointFinite_refinement S (fun _ h ↦ h.1) hcov
  have hchoose (p : ℝ) : ∃ v : V, pt p ∈ v.val := by
    obtain ⟨v, hv, hpv⟩ := mem_sUnion.1 (hV ▸ mem_univ (pt p))
    exact ⟨⟨v, hv⟩, hpv⟩
  choose k hk using hchoose
  have hki : Injective k := by
    intro p q he
    obtain ⟨U, hU, hsub⟩ := hVU _ (k p).property
    exact hU.2 (hsub (hk p)) (hsub (he.symm ▸ hk q))
  have hb (p : ℝ) := (nhdsPt p).mem_iff.1 ((hVo _ (k p).property).mem_nhds (hk p))
  choose a _ ha using hb
  obtain ⟨x, hxY, hx⟩ := infiniteSpikes (fun p ↦ (a p).1) (fun p ↦ (a p).2)
  exact hx (((hVf ⟨x, hxY⟩).preimage hki.injOn).subset fun p hp ↦ ha p hp)

end BingSub

/-- TBE-OP-10179: a subspace of Bing's Example H is perfectly normal and sequentially discrete
but not metacompact. -/
theorem curated100Frontier10179 : Curated100Frontier10179 :=
  ⟨BingSub.Y, inferInstance, inferInstance, BingSub.sequentiallyDiscreteSpace,
    BingSub.notMetacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10179

end
end _Consolidated_021

-- Source: TbeOp10188.lean
section _Consolidated_022

/-!
# Every linearly orderable space is countably metacompact

TBE-OP-10188 asks for a linearly orderable space that is not countably metacompact. There is
none: a linearly ordered space with the order topology is countably metacompact
(`TopologyByExample.OrderTopology.countablyMetacompactSpace`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10188

/-- TBE-OP-10188. A linearly orderable space is countably metacompact. -/
theorem op10188 : ¬FrontierMined.Curated100Frontier10188 := by
  rintro ⟨X, _, ⟨o, ho⟩, h⟩
  exact h (@OrderTopology.countablyMetacompactSpace X _ o ho)

end TopologyByExample.OpenProblems.Solutions.TbeOp10188

end
end _Consolidated_022

-- Source: TbeOp10206.lean
section _Consolidated_023

/-!
# A realcompact space of cardinality `𝔠` and weight above `𝔠` (TBE-OP-10206)

The fan `TopologyByExample.ContinuumFan.Fan` of continuum many sequences converging to one vertex
has cardinality `𝔠`, is realcompact, and has weight above `𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10206

/-- `TBE-OP-10206`: a realcompact space of cardinality `𝔠` whose weight exceeds `𝔠`. -/
theorem curated100Frontier10206 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10206 :=
  ⟨ContinuumFan.Fan, inferInstance, ContinuumFan.mkFan, ContinuumFan.realcompactSpace,
    ContinuumFan.notWeightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10206

end
end _Consolidated_023

-- Source: TbeOp10208.lean
section _Consolidated_024

/-!
# TBE-OP-10208

`βℕ` is compact, sequentially discrete, and not countable dense
homogeneous.

The witness and lemmas are in `TopologyByExample.StoneCechNotCDH`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample TopologyByExample.StoneCechNaturals
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.StoneCechNotCDH

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10208

/-- Resolution of `TBE-OP-10208`: `βℕ` is compact, sequentially discrete, and not countable dense
homogeneous. -/
theorem curated100Frontier10208 : Curated100Frontier10208 := by
  have _ : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
  exact ⟨Ultrafilter ℕ, inferInstance, inferInstance,
    SequentiallyDiscreteSpace.of_extremallyDisconnected,
    not_countableDenseHomogeneousSpace_ultrafilter⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10208

end
end _Consolidated_024

-- Source: TbeOp10211.lean
section _Consolidated_025

/-!
# A strongly connected Urysohn space containing `βℕ` (TBE-OP-10211)

If a Hausdorff space `Y` has two distinct points, then `βℕ` embeds in `Y ^ 𝒫(ℕ)`
(`TopologyByExample.containsBetaNat_pi`). The power of the corkscrew dispersion tree over `𝒫(ℕ)`
is strongly connected and Urysohn, and so it settles the problem.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10211

/-- TBE-OP-10211 has a positive answer: a power of the corkscrew dispersion tree contains `βℕ`,
is strongly connected and is Urysohn. -/
theorem curated100Frontier10211 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10211 := by
  have := CorkscrewDispersionTreeUnit.t25Space
  have := CorkscrewDispersionTreeUnit.stronglyConnectedSpace
  obtain ⟨a, c, hac⟩ := CorkscrewDispersionTreeUnit.nontrivial.exists_pair_ne
  exact ⟨Set ℕ → CorkscrewDispersionTreeUnit, inferInstance, containsBetaNat_pi hac,
    inferInstance, inferInstance⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp10211

end
end _Consolidated_025

-- Source: TbeOp10215.lean
section _Consolidated_026

/-!
# A countably paracompact space with KC square that is not sober (TBE-OP-10215)

The countable ordinals whose nonempty open sets are the order-open sets containing all sufficiently
large successor ordinals, `TopologyByExample.OmegaOneEventualSuccessors.Space`, are countably
paracompact with KC square, and not sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.OmegaOneEventualSuccessors

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10215

/-- TBE-OP-10215 has a positive answer: the countable ordinals, with the order-open sets that
contain all sufficiently large successor ordinals as open sets, form a countably paracompact
space with KC square that is not sober. -/
theorem curated100Frontier10215 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10215 :=
  ⟨Space, inferInstance, countablyParacompact, kcSquare, notSober⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10215

end
end _Consolidated_026

-- Source: TbeOp10226.lean
section _Consolidated_027

/-!
# Hereditarily paracompact spaces with unique sequential limits are sober (TBE-OP-10226)

Every hereditarily paracompact space with unique sequential limits is sober
(`TopologyByExample.HereditarilyParacompactSober.soberSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10226

/-- TBE-OP-10226 has a negative answer. -/
theorem not_curated100Frontier10226 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10226 := by
  rintro ⟨X, _, hp, hu, hs⟩
  exact hs HereditarilyParacompactSober.soberSpace


end TopologyByExample.OpenProblems.Solutions.TbeOp10226

end
end _Consolidated_027

-- Source: TbeOp10230.lean
section _Consolidated_028

/-!
# A contractible space that is neither arc connected nor pseudocompact (TBE-OP-10230)

The real line with an extra isolated point in every neighbourhood of `0`
(`TopologyByExample.RealLineIsolatedPointAtZero.Space`) is contractible, not arc connected
and not pseudocompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10230

open TopologyByExample.RealLineIsolatedPointAtZero

/-- TBE-OP-10230 has a positive answer. -/
theorem curated100Frontier10230 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10230 :=
  haveI := RealLineIsolatedPointAtZero.contractibleSpace
  ⟨Space, inferInstance, inferInstance,
    fun h ↦ not_injectivelyPathConnectedSpace
      (@ArcConnectedSpace.injectivelyPathConnectedSpace _ _ h),
    not_pseudocompactSpace⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp10230

end
end _Consolidated_028

-- Source: TbeOp10252.lean
section _Consolidated_029

/-!
# A hereditarily separable sequentially discrete space that is not countably metacompact
(TBE-OP-10252)

Split the real line into levels: for `k ≥ 0` the level `k + 1` is the countable dense set `ℚ + (k +
1) √2`, and level `0` is the rest. The witness is the refined real line
`TopologyByExample.CountableClosureRefinement.Refined` in which the basic neighbourhoods of `x`
contain only points of level at most the level of `x`. It is sequentially discrete. It is
hereditarily separable, since within a single level the neighbourhoods are those of the refined real
line. The sets of points of level at most `n` form a countable open cover. Given a point-finite open
refinement, the members of the refinement containing the points of level `n + 1` cover, near each
such point, all points of level `0` outside a set with countable closure; by the Baire category
theorem some point of level `0` lies in such members for every `n`, and these members are pairwise
distinct for large `n`, contradicting point-finiteness.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10252

open TopologyByExample.CountableClosureRefinement

/-- TBE-OP-10252 has a positive answer: the refined real line with levels. -/
theorem curated100Frontier10252 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10252 :=
  ⟨LevelledLine, inferInstance,
    Refined.hereditarilySeparableSpaceOfPieces injective_id level fun _ _ h ↦ h.le,
    Refined.sequentiallyDiscreteSpace injective_id, notCountablyMetacompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10252

end
end _Consolidated_029

-- Source: TbeOp10270.lean
section _Consolidated_030

/-!
# A sequentially discrete topological group that is not anticompact (TBE-OP-10270)

There is a topological group that is sequentially discrete (so it has no nontrivial convergent
sequence) and is not anticompact.

Let `V` be the Boolean group of finitely supported functions `βℕ → ℤ/2`. For `A ⊆ ℕ` let `χ_A`
be the homomorphism counting, modulo two, the support points that contain `A`. Give `V` the
coarsest topology making every `χ_A` continuous into discrete `ℤ/2`; it is a group topology.

* The map `u ↦ δ_u` from `βℕ` is continuous and injective, so `V` contains an infinite compact set.
* Let `y_n → 0` with infinitely many `y_n ≠ 0`. Call `R ⊆ ℕ` *good* if infinitely many supports
  meet the clopen set of `R`. A good set splits into two good sets: otherwise the good sets
  relative to `R` form an ultrafilter `x`, and either support points different from `x` give a
  sequence in `βℕ` converging to `x` but never equal to it, or `χ_R(y_n) ≠ 0` infinitely often.
  Hence for a good `R` and a finite set of ultrafilters there is a good subset of `R` lying in none
  of them. Recursively choose indices `n_k`, disjoint sets `B_k` isolating one support point of
  `y_{n_k}`, and shrinking good sets `R_k` avoiding the support of `y_{n_k}`, with `χ` of the
  earlier union vanishing at `y_{n_k}`. Then `χ_A(y_{n_k}) ≠ 0` for `A = ⋃ B_k` and every `k`,
  contradicting convergence.

The declarations are in the namespace
`TopologyByExample.OpenProblems.Solutions.TbeOp10270.UltrafilterParity`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Filter Topology Set
attribute [local instance] Classical.propDecidable

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10270

namespace UltrafilterParity

/-- The parity of the number of support points of `f` containing `A`. -/
noncomputable def chi (A : Set ℕ) : (Ultrafilter ℕ →₀ ZMod 2) →+ ZMod 2 :=
  Finsupp.liftAddHom fun u ↦ if A ∈ u then AddMonoidHom.id _ else 0

/-- The coarsest topology making every parity character continuous. -/
@[instance_reducible]
noncomputable def tau : TopologicalSpace (Ultrafilter ℕ →₀ ZMod 2) :=
  ⨅ A : Set ℕ, TopologicalSpace.induced (chi A) inferInstance

attribute [local instance] tau

theorem chi_apply (A : Set ℕ) (f : Ultrafilter ℕ →₀ ZMod 2) :
    chi A f = ∑ u ∈ f.support, if A ∈ u then f u else 0 := by
  rw [chi, Finsupp.liftAddHom_apply, Finsupp.sum]
  refine Finset.sum_congr rfl fun u _ ↦ ?_
  split_ifs <;> rfl

theorem chi_union {A B : Set ℕ} (hAB : Disjoint A B) (f : Ultrafilter ℕ →₀ ZMod 2) :
    chi (A ∪ B) f = chi A f + chi B f := by
  rw [chi_apply, chi_apply, chi_apply, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun u _ ↦ ?_
  by_cases hA : A ∈ u <;> by_cases hB : B ∈ u
  · exact absurd (mem_of_superset (inter_mem hA hB) hAB.inter_eq.subset) Ultrafilter.empty_notMem
  · simp [hA, hB]
  · simp [hA, hB]
  · simp [hA, hB, Ultrafilter.union_mem_iff]

theorem chi_eq_zero {A : Set ℕ} {f : Ultrafilter ℕ →₀ ZMod 2} (h : ∀ u ∈ f.support, A ∉ u) :
    chi A f = 0 := by
  rw [chi_apply]
  exact Finset.sum_eq_zero fun u hu ↦ ite_eq_right (h u hu)

theorem chi_eq_single {A : Set ℕ} {f : Ultrafilter ℕ →₀ ZMod 2} {u : Ultrafilter ℕ}
    (hu : u ∈ f.support) (h : ∀ v ∈ f.support, A ∈ v ↔ v = u) : chi A f = f u := by
  rw [chi_apply, Finset.sum_eq_single_of_mem u hu fun v hv hne ↦ ite_eq_right (mt (h v hv).1 hne)]
  exact ite_eq_left ((h u hu).2 rfl)

theorem continuous_chi (A : Set ℕ) : Continuous (chi A) :=
  continuous_iInf_dom continuous_induced_dom

theorem isTopologicalAddGroup : IsTopologicalAddGroup (Ultrafilter ℕ →₀ ZMod 2) :=
  isTopologicalAddGroup_iInf fun A ↦ isTopologicalAddGroup_induced (chi A)

attribute [local instance] isTopologicalAddGroup

theorem eventually_chi {y : ℕ → Ultrafilter ℕ →₀ ZMod 2} (hy : Tendsto y atTop (𝓝 0))
    (A : Set ℕ) : ∀ᶠ n in atTop, chi A (y n) = 0 := by
  have h := ((continuous_chi A).tendsto 0).comp hy
  rw [map_zero, nhds_discrete] at h
  exact tendsto_pure.1 h

theorem exists_sep {u v : Ultrafilter ℕ} (h : v ≠ u) : ∃ T ∈ u, T ∉ v := by
  by_contra hc
  push Not at hc
  exact h (Ultrafilter.eq_of_le hc)

theorem exists_isolate (S : Finset (Ultrafilter ℕ)) (u : Ultrafilter ℕ) :
    ∃ B ∈ u, ∀ v ∈ S, B ∈ v → v = u := by
  have h : ∀ v : Ultrafilter ℕ, ∃ T ∈ u, v ≠ u → T ∉ v := fun v ↦ by
    by_cases hv : v = u
    · exact ⟨univ, univ_mem, fun h' ↦ (h' hv).elim⟩
    · obtain ⟨T, hT, hTv⟩ := exists_sep hv
      exact ⟨T, hT, fun _ ↦ hTv⟩
  choose T hT hTv using h
  refine ⟨⋂ v ∈ S, T v, (biInter_finset_mem S).2 fun v _ ↦ hT v, fun v hv hB ↦ ?_⟩
  by_contra hne
  exact hTv v hne (mem_of_superset hB (biInter_subset_of_mem hv))

section Diagonal

variable {y : ℕ → Ultrafilter ℕ →₀ ZMod 2}

/-- A set is good if infinitely many supports meet its clopen set. -/
def Good (y : ℕ → Ultrafilter ℕ →₀ ZMod 2) (R : Set ℕ) : Prop :=
  ∃ᶠ n in atTop, ∃ u ∈ (y n).support, R ∈ u

theorem Good.mono {R S : Set ℕ} (hRS : R ⊆ S) (h : Good y R) : Good y S :=
  Frequently.mono h fun _ ⟨u, hu, hR⟩ ↦ ⟨u, hu, mem_of_superset hR hRS⟩

theorem Good.inter_or_diff {R : Set ℕ} (h : Good y R) (D : Set ℕ) :
    Good y (R ∩ D) ∨ Good y (R \ D) := by
  refine frequently_or_distrib.1 (Frequently.mono h fun n ⟨u, hu, hR⟩ ↦ ?_)
  by_cases hD : D ∈ u
  · exact Or.inl ⟨u, hu, inter_mem hR hD⟩
  · exact Or.inr ⟨u, hu, inter_mem hR (Ultrafilter.compl_mem_iff_notMem.2 hD)⟩

theorem Good.split (hy : Tendsto y atTop (𝓝 0)) {R : Set ℕ} (hR : Good y R) :
    ∃ D ⊆ R, Good y D ∧ Good y (R \ D) := by
  by_contra hno
  push Not at hno
  let F : Filter ℕ :=
    { sets := {D | Good y (R ∩ D)}
      univ_sets := by simpa using hR
      sets_of_superset := fun hD hDE ↦ Good.mono (inter_subset_inter_right _ hDE) hD
      inter_sets := fun {D E} hD hE ↦ by
        rcases Good.inter_or_diff hE D with h | h
        · exact h.mono (by intro a ha; exact ⟨ha.1.1, ha.2, ha.1.2⟩)
        · exact absurd (h.mono (by intro a ha; exact ⟨ha.1.1, fun h4 ↦ ha.2 h4.2⟩))
            (hno (R ∩ D) inter_subset_left hD) }
  have hcompl : ∀ D, Dᶜ ∉ F ↔ D ∈ F := fun D ↦ by
    constructor
    · intro h
      rcases hR.inter_or_diff D with h' | h'
      · exact h'
      · exact absurd h' h
    · intro h h'
      exact hno (R ∩ D) inter_subset_left h
        (h'.mono (by intro a ha; exact ⟨ha.1, fun h3 ↦ ha.2 h3.2⟩))
  let x := Ultrafilter.ofComplNotMemIff F hcompl
  have hx : ∀ D ∈ x, ∀ᶠ n in atTop, ∀ u ∈ (y n).support, R ∈ u → D ∈ u := fun D hD ↦ by
    have h : ¬Good y (R ∩ Dᶜ) := (hcompl D).2 hD
    refine (not_frequently.1 h).mono fun n hn u hu hRu ↦ ?_
    by_contra hDu
    exact hn ⟨u, hu, inter_mem hRu (Ultrafilter.compl_mem_iff_notMem.2 hDu)⟩
  by_cases hc : ∃ᶠ n in atTop, ∃ u ∈ (y n).support, R ∈ u ∧ u ≠ x
  · obtain ⟨φ, hφ, hP⟩ := extraction_of_frequently_atTop hc
    choose w hw using hP
    have ht : Tendsto w atTop (𝓝 x) := by
      rw [ultrafilterBasis_is_basis.nhds_hasBasis.tendsto_right_iff]
      rintro _ ⟨⟨D, rfl⟩, hxD⟩
      exact (hφ.tendsto_atTop.eventually (hx D hxD)).mono fun k hk ↦
        hk _ (hw k).1 (hw k).2.1
    have : SequentiallyDiscreteSpace (Ultrafilter ℕ) := by
      have := StoneCechNaturals.extremallyDisconnected
      exact SequentiallyDiscreteSpace.of_extremallyDisconnected
    obtain ⟨k, hk⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto w x ht).exists
    exact (hw k).2.2 hk
  · rw [not_frequently] at hc
    obtain ⟨n, ⟨u, hu, hRu⟩, hchi, hn⟩ :=
      (hR.and_eventually ((eventually_chi hy R).and hc)).exists
    have hux : ∀ v ∈ (y n).support, R ∈ v ↔ v = u := fun v hv ↦ by
      constructor
      · intro hRv
        have h1 : v = x := by
          by_contra h
          exact hn ⟨v, hv, hRv, h⟩
        have h2 : u = x := by
          by_contra h
          exact hn ⟨u, hu, hRu, h⟩
        rw [h1, h2]
      · rintro rfl
        exact hRu
    rw [chi_eq_single hu hux] at hchi
    exact Finsupp.mem_support_iff.1 hu hchi

theorem Good.avoid (hy : Tendsto y atTop (𝓝 0)) {R : Set ℕ} (hR : Good y R)
    (S : Finset (Ultrafilter ℕ)) : ∃ R' ⊆ R, Good y R' ∧ ∀ v ∈ S, R' ∉ v := by
  classical
  induction S using Finset.induction_on with
  | empty => exact ⟨R, subset_rfl, hR, by simp⟩
  | insert v S _ ih =>
    obtain ⟨R1, h1, g1, a1⟩ := ih
    obtain ⟨D, hD, gD, gD'⟩ := g1.split hy
    by_cases hDv : D ∈ v
    · refine ⟨R1 \ D, sdiff_subset.trans h1, gD', fun w hw ↦ ?_⟩
      rcases Finset.mem_insert.1 hw with rfl | hw
      · intro h
        exact Ultrafilter.empty_notMem
          (mem_of_superset (inter_mem h hDv) fun a ⟨⟨_, h2⟩, h3⟩ ↦ h2 h3)
      · exact fun h ↦ a1 w hw (mem_of_superset h sdiff_subset)
    · refine ⟨D, hD.trans h1, gD, fun w hw ↦ ?_⟩
      rcases Finset.mem_insert.1 hw with rfl | hw
      · exact hDv
      · exact fun h ↦ a1 w hw (mem_of_superset h hD)

theorem Good.step (hy : Tendsto y atTop (𝓝 0)) {R : Set ℕ} (hR : Good y R) (A : Set ℕ)
    (N : ℕ) : ∃ n B R', N ≤ n ∧ B ⊆ R ∧ R' ⊆ R ∧ Good y R' ∧ Disjoint B R' ∧
      chi B (y n) ≠ 0 ∧ chi A (y n) = 0 ∧ ∀ v ∈ (y n).support, R' ∉ v := by
  obtain ⟨n, hn, ⟨u, hu, hRu⟩, hA⟩ :=
    (hR.and_eventually (eventually_chi hy A)).forall_exists_of_atTop N
  obtain ⟨R', hR'R, gR', hav⟩ := hR.avoid hy (y n).support
  obtain ⟨B0, hB0, hiso⟩ := exists_isolate (y n).support u
  have hRR' : R \ R' ∈ u := inter_mem hRu (Ultrafilter.compl_mem_iff_notMem.2 (hav u hu))
  refine ⟨n, B0 ∩ (R \ R'), R', hn, fun a ha ↦ ha.2.1, hR'R, gR',
    Set.disjoint_left.2 fun a ha h ↦ ha.2.2 h, ?_, hA, hav⟩
  rw [chi_eq_single hu fun v hv ↦ ⟨fun h ↦ hiso v hv (mem_of_superset h inter_subset_left),
    by rintro rfl; exact inter_mem hB0 hRR'⟩]
  exact Finsupp.mem_support_iff.1 hu

/-- A state of the diagonal recursion. -/
structure St (y : ℕ → Ultrafilter ℕ →₀ ZMod 2) where
  /-- The remaining good set. -/
  R : Set ℕ
  /-- The union of the sets chosen so far. -/
  A : Set ℕ
  /-- The lower bound for the next index. -/
  N : ℕ
  good : Good y R
  disj : Disjoint A R

theorem eventually_eq_zero (hy : Tendsto y atTop (𝓝 0)) : ∀ᶠ n in atTop, y n = 0 := by
  by_contra h
  rw [not_eventually] at h
  have g0 : Good y univ := Frequently.mono h fun n hn ↦ by
    obtain ⟨u, hu⟩ := Finsupp.support_nonempty_iff.2 hn
    exact ⟨u, hu, univ_mem⟩
  have hstep : ∀ s : St y, ∃ p : ℕ × Set ℕ × St y, s.N ≤ p.1 ∧ p.2.1 ⊆ s.R ∧
      p.2.2.R ⊆ s.R ∧ Disjoint p.2.1 p.2.2.R ∧ chi p.2.1 (y p.1) ≠ 0 ∧ chi s.A (y p.1) = 0 ∧
      (∀ v ∈ (y p.1).support, p.2.2.R ∉ v) ∧ p.2.2.A = s.A ∪ p.2.1 ∧ p.2.2.N = p.1 + 1 := by
    intro s
    obtain ⟨n, B, R', hn, hB, hR', gR', hBR', h1, h2, h3⟩ := s.good.step hy s.A s.N
    refine ⟨⟨n, B, ⟨R', s.A ∪ B, n + 1, gR', ?_⟩⟩, hn, hB, hR', hBR', h1, h2, h3, rfl, rfl⟩
    exact Disjoint.union_left (s.disj.mono_right hR') hBR'
  choose F hF using hstep
  let seq : ℕ → St y := fun k ↦ Nat.rec ⟨univ, ∅, 0, g0, disjoint_bot_left⟩
    (fun _ s ↦ (F s).2.2) k
  have hseq : ∀ k, seq (k + 1) = (F (seq k)).2.2 := fun _ ↦ rfl
  set n : ℕ → ℕ := fun k ↦ (F (seq k)).1 with hn_def
  set B : ℕ → Set ℕ := fun k ↦ (F (seq k)).2.1 with hB_def
  have hanti : Antitone fun k ↦ (seq k).R :=
    antitone_nat_of_succ_le fun k ↦ by rw [hseq]; exact (hF (seq k)).2.2.1
  have hBR : ∀ k, B k ⊆ (seq k).R := fun k ↦ (hF (seq k)).2.1
  have hA : ∀ k a, a ∈ (seq k).A ↔ ∃ j < k, a ∈ B j := by
    intro k
    induction k with
    | zero => intro a; simp [seq]
    | succ k ih =>
      intro a
      rw [hseq, (hF (seq k)).2.2.2.2.2.2.2.1, mem_union, ih]
      constructor
      · rintro (⟨j, hj, ha⟩ | ha)
        · exact ⟨j, by omega, ha⟩
        · exact ⟨k, by omega, ha⟩
      · rintro ⟨j, hj, ha⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
        · exact Or.inl ⟨j, hj, ha⟩
        · exact Or.inr ha
  have hmono : StrictMono n := strictMono_nat_of_lt_succ fun k ↦ by
    have h1 := (hF (seq (k + 1))).1
    rw [hseq, (hF (seq k)).2.2.2.2.2.2.2.2] at h1
    exact Nat.lt_of_succ_le h1
  let Aall := ⋃ j, B j
  have hkey : ∀ k, chi Aall (y (n k)) ≠ 0 := by
    intro k
    let T := ⋃ j, ⋃ (_ : k < j), B j
    have hT : T ⊆ (seq (k + 1)).R := by
      refine iUnion₂_subset fun j hj ↦ (hBR j).trans (hanti (Nat.succ_le_of_lt hj))
    have hsplit : Aall = (seq k).A ∪ (B k ∪ T) := by
      ext a
      simp only [Aall, T, mem_iUnion, mem_union, hA, exists_prop]
      constructor
      · rintro ⟨j, ha⟩
        rcases lt_trichotomy j k with h | rfl | h
        · exact Or.inl ⟨j, h, ha⟩
        · exact Or.inr (Or.inl ha)
        · exact Or.inr (Or.inr ⟨j, h, ha⟩)
      · rintro (⟨j, _, ha⟩ | ha | ⟨j, _, ha⟩)
        · exact ⟨j, ha⟩
        · exact ⟨k, ha⟩
        · exact ⟨j, ha⟩
    have hTk : T ⊆ (F (seq k)).2.2.R := by rw [← hseq]; exact hT
    have hd1 : Disjoint (seq k).A (B k ∪ T) :=
      (seq k).disj.mono_right (union_subset (hBR k)
        (hT.trans (hanti (Nat.le_succ k))))
    have hd2 : Disjoint (B k) T := (hF (seq k)).2.2.2.1.mono_right hTk
    rw [hsplit, chi_union hd1, chi_union hd2, (hF (seq k)).2.2.2.2.2.1,
      chi_eq_zero fun v hv hTv ↦ (hF (seq k)).2.2.2.2.2.2.1 v hv (mem_of_superset hTv hTk),
      zero_add, add_zero]
    exact (hF (seq k)).2.2.2.2.1
  obtain ⟨k, hk⟩ := (hmono.tendsto_atTop.eventually (eventually_chi hy Aall)).exists
  exact hkey k hk

end Diagonal

theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace (Ultrafilter ℕ →₀ ZMod 2) := by
  refine ⟨fun u x hux ↦ ?_⟩
  have h : Tendsto (fun n ↦ u n - x) atTop (𝓝 0) := by
    simpa using hux.sub_const x
  exact (eventually_eq_zero h).mono fun n hn ↦ sub_eq_zero.1 hn

theorem not_anticompactSpace : ¬AnticompactSpace (Ultrafilter ℕ →₀ ZMod 2) := by
  intro h
  let ι : Ultrafilter ℕ → Ultrafilter ℕ →₀ ZMod 2 := fun u ↦ Finsupp.single u 1
  have hinj : Function.Injective ι := Finsupp.single_left_injective one_ne_zero
  have hcont : Continuous ι := by
    refine continuous_iInf_rng.2 fun A ↦ continuous_induced_rng.2 ?_
    refine IsLocallyConstant.continuous ((IsLocallyConstant.iff_exists_open _).2 fun u ↦ ?_)
    have hval : ∀ v, (chi A ∘ ι) v = if A ∈ v then 1 else 0 := fun v ↦ by
      simp only [Function.comp_apply, ι, chi, Finsupp.liftAddHom_apply_single]
      split_ifs <;> rfl
    by_cases hA : A ∈ u
    · refine ⟨{v | A ∈ v}, ultrafilter_isOpen_basic A, hA, fun v hv ↦ ?_⟩
      rw [hval, hval, ite_eq_left (show A ∈ v from hv), ite_eq_left hA]
    · refine ⟨{v | Aᶜ ∈ v}, ultrafilter_isOpen_basic Aᶜ,
        Ultrafilter.compl_mem_iff_notMem.2 hA, fun v hv ↦ ?_⟩
      rw [hval, hval, ite_eq_right (Ultrafilter.compl_mem_iff_notMem.1 hv), ite_eq_right hA]
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective pure Ultrafilter.pure_injective
  exact (infinite_range_of_injective hinj)
    (h.finite_of_isCompact _ (isCompact_range hcont))

/-- The multiplicative copy of the Boolean group structure. -/
@[instance_reducible]
noncomputable def groupInst : Group (Ultrafilter ℕ →₀ ZMod 2) :=
  inferInstanceAs (Group (Multiplicative (Ultrafilter ℕ →₀ ZMod 2)))

theorem admitsTopologicalGroupStructure :
    TopologyByExample.AdmitsTopologicalGroupStructure (Ultrafilter ℕ →₀ ZMod 2) :=
  ⟨⟨groupInst, inferInstanceAs (IsTopologicalGroup (Multiplicative (Ultrafilter ℕ →₀ ZMod 2)))⟩⟩

end UltrafilterParity

open UltrafilterParity in
/-- TBE-OP-10270: a sequentially discrete topological group that is not anticompact. -/
theorem curated100Frontier10270 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10270 :=
  ⟨Ultrafilter ℕ →₀ ZMod 2, tau, admitsTopologicalGroupStructure, sequentiallyDiscreteSpace,
    not_anticompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10270

end
end _Consolidated_030

-- Source: TbeOp10274.lean
section _Consolidated_031

/-!
# Alexandrov biconnected spaces are coherent (TBE-OP-10274)

The theorem is in `TopologyByExample.Theorems.AlexandrovBiconnectedCoherent`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.AlexandrovBiconnectedCoherent

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10274

/-- Resolution of `TBE-OP-10274`: no Alexandrov-discrete biconnected space fails to be coherent. -/
theorem not_curated100Frontier10274 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10274 := by
  rintro ⟨X, _, _, _, hX⟩
  exact hX coherentSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10274

end
end _Consolidated_031

-- Source: TbeOp10275.lean
section _Consolidated_032

/-!
# An Alexandrov-discrete non-simply-connected space with the fixed-point property (TBE-OP-10275)

The eleven-point finite `T₀` model of the circle `fppCircleElevenCode.Space` has the fixed-point
property and is not simply connected; being finite, it is Alexandrov-discrete.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10275

open TopologyByExample.FinitePoset.MapSearch.FPPModels
open TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-10275: the eleven-point model of the circle is Alexandrov and has the fixed-point
property, but is not simply connected. -/
theorem curated100Frontier10275 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10275 :=
  ⟨fppCircleElevenCode.Space, inferInstance, inferInstance, fppCircleEleven_fixedPointProperty,
    fppCircleEleven_not_simplyConnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10275

end
end _Consolidated_032

-- Source: TbeOp10277.lean
section _Consolidated_033

/-!
# A finite Alexandrov-discrete non-contractible space with the fixed-point property (TBE-OP-10277)

The eleven-point finite `T₀` model of the circle `fppCircleElevenCode.Space` has the fixed-point
property and is not simply connected, hence not contractible; being finite, it is
Alexandrov-discrete.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10277

open TopologyByExample.FinitePoset.MapSearch.FPPModels
open TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-10277 has a positive answer: the eleven-point model of the circle is
Alexandrov-discrete, has the fixed-point property and is not contractible. -/
theorem curated100Frontier10277 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10277 :=
  ⟨fppCircleElevenCode.Space, inferInstance, inferInstance, fppCircleEleven_fixedPointProperty,
    fun _ ↦ fppCircleEleven_not_simplyConnected
      (SimplyConnectedSpace.ofContractible fppCircleElevenCode.Space)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10277

end
end _Consolidated_033

-- Source: TbeOp10289.lean
section _Consolidated_034

/-!
# A biconnected hereditarily separable space that is not Lindelöf (TBE-OP-10289)

The witness is the closed extension of `OmegaOneInitialCantor`: a new point is added to every
nonempty open set. `OmegaOneInitialCantor` is totally separated, hereditarily separable and not
Lindelöf. The closed extension of a totally disconnected space has a dispersion point, hence is
biconnected; it is Lindelöf exactly when the original space is. A subset containing the new point
has that point as a dense point, and a subset missing it is a copy of a subspace of the original
space, so the closed extension is hereditarily separable.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10289

open ClosedExtension

/-- TBE-OP-10289 has a positive answer: the closed extension of `OmegaOneInitialCantor` is
biconnected and hereditarily separable but not Lindelöf. -/
theorem curated100Frontier10289 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10289 := by
  have : HasDispersionPoint (ClosedExtension OmegaOneInitialCantor) :=
    ClosedExtension.hasDispersionPoint_iff.2 inferInstance
  exact ⟨ClosedExtension OmegaOneInitialCantor, inferInstance, inferInstance,
    ClosedExtension.separable_transfer.2 inferInstance,
    fun h ↦ OmegaOneInitialCantor.not_lindelofSpace (lindelofSpace_iff.1 h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10289

end
end _Consolidated_034

-- Source: TbeOp10295.lean
section _Consolidated_035

/-!
# Biconnected P-spaces are coherent (TBE-OP-10295)

Every biconnected `P`-space is coherent (`TopologyByExample.BiconnectedPCoherent.coherentSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10295

/-- TBE-OP-10295 has a negative answer: every biconnected P-space is coherent. -/
theorem not_curated100Frontier10295 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10295 := by
  rintro ⟨X, _, hb, hp, hc⟩
  exact hc BiconnectedPCoherent.coherentSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10295

end
end _Consolidated_035

-- Source: TbeOp10305.lean
section _Consolidated_036

/-!
# TBE-OP-10305

A space containing `βℕ` that is strongly connected and totally
path disconnected.

The witness and lemmas are in `TopologyByExample.BetaNatCloud`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.BetaNatCloud

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10305

/-- Resolution of `TBE-OP-10305`: a space containing `βℕ` that is strongly connected and totally
path disconnected. -/
theorem curated100Frontier10305 : Curated100Frontier10305 :=
  ⟨CP, inferInstance, inferInstance, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10305

end
end _Consolidated_036

-- Source: TbeOp10311.lean
section _Consolidated_037

/-!
# Core-compact P-spaces are locally connected (TBE-OP-10311)

Every core-compact P-space is locally connected
(`TopologyByExample.CoreCompactPSpace.locallyConnectedSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10311

/-- TBE-OP-10311 has a negative answer. -/
theorem not_curated100Frontier10311 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10311 := by
  rintro ⟨X, _, hc, hp, hl⟩
  exact hl CoreCompactPSpace.locallyConnectedSpace


end TopologyByExample.OpenProblems.Solutions.TbeOp10311

end
end _Consolidated_037

-- Source: TbeOp10312.lean
section _Consolidated_038

/-!
# TBE-OP-10312

TBE-OP-10312: every countably paracompact submetrizable space is regular. The proof uses
`TopologyByExample.Theorems.SubmetrizableCountablyParacompactRegular`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10312

open TopologyByExample.SubmetrizableCountablyParacompactRegular

/-- TBE-OP-10312: every countably paracompact submetrizable space is regular. -/
theorem not_curated100Frontier10312 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10312 := by
  rintro ⟨X, _, hcp, hsm, hreg⟩
  exact hreg regularSpace_of_countablyParacompact_of_submetrizable

end TopologyByExample.OpenProblems.Solutions.TbeOp10312

end
end _Consolidated_038

-- Source: TbeOp10314.lean
section _Consolidated_039

/-!
# CW-complexes with a countable dispersion set are Fréchet–Urysohn (TBE-OP-10314)

A CW-complex in which the complement of a countable set is totally disconnected has no cells of
dimension two or more (`TopologyByExample.CWDispersion.isEmpty_cell_of_two_le`), and a CW-complex
of dimension at most one is Fréchet–Urysohn and a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.CWDispersion

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10314

/-- **TBE-OP-10314**: a CW-complex with a countable dispersion set is Fréchet–Urysohn. -/
theorem not_curated100Frontier10314 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10314 := by
  rintro ⟨X, _, hcw, ⟨D, hD, htd⟩, hfu⟩
  have := hcw.t2
  obtain ⟨cw⟩ := hcw.cw
  exact hfu (frechetUrysohnSpace_of_dim_le_one fun _ hn ↦ isEmpty_cell_of_two_le hD htd hn)

end TopologyByExample.OpenProblems.Solutions.TbeOp10314

end
end _Consolidated_039

-- Source: TbeOp10315.lean
section _Consolidated_040

/-!
# A P-space with the fixed-point property that is not simply connected (TBE-OP-10315)

The eleven-point finite `T₀` model of the circle `fppCircleElevenCode.Space` has the fixed-point
property and is not simply connected. Being finite, it is Alexandrov-discrete, hence a
`P`-space (`TopologyByExample.alexandrov_pSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10315

open TopologyByExample.FinitePoset.MapSearch.FPPModels
open TopologyByExample.FinitePoset.Pi1Cert.Examples

/-- TBE-OP-10315 has a positive answer: the eleven-point model of the circle has the
fixed-point property, is a `P`-space and is not simply connected. -/
theorem curated100Frontier10315 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10315 :=
  ⟨fppCircleElevenCode.Space, inferInstance, fppCircleEleven_fixedPointProperty,
    alexandrov_pSpace, fppCircleEleven_not_simplyConnected⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10315

end
end _Consolidated_040

-- Source: TbeOp10329.lean
section _Consolidated_041

/-!
# A homogeneous Noetherian space that is not radial (TBE-OP-10329)

The witness is the product of the natural numbers with the cofinite topology and the coset space
`CosetNoetherian.CS` over `ω₁`. Both factors are homogeneous (for the first,
`TopologyByExample.HasCofiniteTopology.homogeneous`) and Noetherian, hence so is the
product. The point `(0, e₀)` lies in the closure of `({0}ᶜ) × A`, where `A` is the dense sheet of
`CS` not containing `e₀`. A well-ordered subset of this set converging to `(0, e₀)` must leave
behind each value `n ≠ 0` of the first coordinate, so it has a countable cofinal subset; but a
countable subset of `A` lies in a closed block missing `e₀`, so the second coordinates cannot
converge to `e₀`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10329

open CosetNoetherian

/-- The product of the cofinite natural numbers with the coset space over `ω₁` is not radial. -/
theorem not_radialSpace_prod : ¬ RadialSpace (CofiniteTopology ℕ × CS) := by
  rintro ⟨hrad⟩
  have hcount : Countable (CofiniteTopology ℕ) := Countable.of_equiv _ CofiniteTopology.of
  set o : CofiniteTopology ℕ := CofiniteTopology.of 0
  let S0 : Set (CofiniteTopology ℕ × CS) := ({o}ᶜ : Set (CofiniteTopology ℕ)) ×ˢ A
  have hdense : Dense ({o}ᶜ : Set (CofiniteTopology ℕ)) := by
    refine dense_iff_inter_open.2 fun U hU hne ↦ ?_
    have hfin := CofiniteTopology.isOpen_iff.1 hU hne
    obtain ⟨n, hn⟩ := (hfin.union (finite_singleton o)).infinite_compl.nonempty
    simp only [compl_union, mem_inter_iff, mem_compl_iff, not_not] at hn
    exact ⟨n, hn.1, hn.2⟩
  have hP : (o, e₀) ∈ closure S0 := by
    rw [closure_prod_eq, hdense.closure_eq, dense_A.closure_eq]
    exact ⟨mem_univ _, mem_univ _⟩
  obtain ⟨S, hSne, hlin, hwf, hSsub, hS⟩ := hrad S0 (o, e₀) hP
  -- the first coordinate eventually avoids each value `n ≠ 0`
  have hev : ∀ n : CofiniteTopology ℕ, n ≠ o →
      ∀ᶠ t : S in atTop, (t : CofiniteTopology ℕ × CS).fst ≠ n := by
    intro n hn
    have hopen : IsOpen {x : CofiniteTopology ℕ | x ≠ n} :=
      CofiniteTopology.isOpen_iff.2 fun _ ↦ by
        simp [compl_ofPred]
    exact (continuous_fst.tendsto _).comp hS (hopen.mem_nhds (show o ≠ n from Ne.symm hn))
  have hex : ∀ n : CofiniteTopology ℕ, ∃ s : S, n ≠ o →
      ∀ t, s ≤ t → ((t : CofiniteTopology ℕ × CS).fst) ≠ n := by
    intro n
    by_cases hn : n = o
    · exact ⟨hSne.some, fun h ↦ absurd hn h⟩
    · obtain ⟨s, hs⟩ := eventually_atTop.1 (hev n hn)
      exact ⟨s, fun _ ↦ hs⟩
  choose s hs using hex
  -- every element lies below some `s n`
  have hcof : ∀ t : S, ∃ n, t < s n := by
    intro t
    have hmem := hSsub t.property
    refine ⟨(t : CofiniteTopology ℕ × CS).fst, ?_⟩
    by_contra hle
    exact hs _ hmem.1 t (not_lt.1 hle) rfl
  -- the second coordinates of the `s n` lie in a block missing `e₀`
  obtain ⟨α, hα⟩ := countable_subset_block (C := range fun n ↦ ((s n : S) :
      CofiniteTopology ℕ × CS).snd) (countable_range _) (by
        rintro _ ⟨n, rfl⟩
        exact (hSsub (s n).property).2)
  have hV : (block 0 α)ᶜ ∈ 𝓝 e₀ :=
    (isClosed_block 0 α).isOpen_compl.mem_nhds (e₀_notMem_block α)
  obtain ⟨t₀, ht₀⟩ := eventually_atTop.1 ((continuous_snd.tendsto _).comp hS hV)
  obtain ⟨n, hn⟩ := hcof t₀
  exact ht₀ (s n) hn.le (hα ⟨n, rfl⟩)

/-- TBE-OP-10329: the product of the cofinite natural numbers with the coset space over `ω₁` is
homogeneous and Noetherian, but not radial. -/
theorem curated100Frontier10329 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10329 := by
  have : HasCofiniteTopology (CofiniteTopology ℕ) := HasCofiniteTopology.canonical
  have : HomogeneousSpace (CofiniteTopology ℕ) := HasCofiniteTopology.homogeneous
  exact ⟨CofiniteTopology ℕ × CS, inferInstance, PolishSpaces.prod_homogeneous, inferInstance,
    not_radialSpace_prod⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10329

end
end _Consolidated_041

-- Source: TbeOp10330.lean
section _Consolidated_042

/-!
# A homogeneous Noetherian space that is not sequential (TBE-OP-10330)

The witness and its properties are in `TopologyByExample.Spaces.OmegaOneSuccFinsetCosets`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open scoped symmDiff
open TopologyByExample.OmegaOneSuccFinsetCosets

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10330

/-- Resolution of `TBE-OP-10330`: the finite sets of indices in `ω₁ + 1`, with the topology
generated by the complements of the classes of countable level, form a homogeneous Noetherian
space that is not sequential. -/
theorem curated100Frontier10330 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10330 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_sequentialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10330

end
end _Consolidated_042

-- Source: TbeOp10332.lean
section _Consolidated_043

/-!
# A homogeneous locally relatively compact space that is not locally compact (TBE-OP-10332)

The rationals with the cocompact topology (`TopologyByExample.CocompactRationals`) are
compact, homogeneous and locally relatively compact, and not locally compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10332

/-- `TBE-OP-10332`: there is a homogeneous locally relatively compact space that is not locally
compact. -/
theorem curated100Frontier10332 : OpenProblems.FrontierMined.Curated100Frontier10332 :=
  ⟨CocompactRationals, inferInstance, CocompactRationals.homogeneousSpace,
    CocompactRationals.locallyRelativelyCompactSpace, CocompactRationals.not_locallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10332

end
end _Consolidated_043

-- Source: TbeOp10333.lean
section _Consolidated_044

/-!
# TBE-OP-10333

TBE-OP-10333: there is a homogeneous σ-compact, weakly locally compact space that is not locally
compact. The proof uses `TopologyByExample.Spaces.CompactComplementRationals`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10333

open TopologyByExample.CompactComplementRationals

/-- TBE-OP-10333: there is a homogeneous σ-compact, weakly locally compact space that is not
locally compact. -/
theorem curated100Frontier10333 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10333 :=
  ⟨CQ, inferInstance, homogeneousSpace, ⟨inferInstance, inferInstance⟩, not_locallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10333

end
end _Consolidated_044

-- Source: TbeOp10334.lean
section _Consolidated_045

/-!
# A homogeneous ultraconnected space that is not locally path connected (TBE-OP-10334)

The space `TopologyByExample.RationalEndTree` of representatives of the vertices of the tree with
levels indexed by `ℤ` and children labelled by the rationals is homogeneous and ultraconnected,
and not locally path connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.RationalEndTree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10334

/-- `TBE-OP-10334` has a positive answer. -/
theorem curated100Frontier10334 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10334 :=
  ⟨RationalEndTree, inferInstance, homogeneousSpace, ultraconnectedSpace,
    not_locallyPathConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10334

end
end _Consolidated_045

-- Source: TbeOp10341.lean
section _Consolidated_046

/-!
# A σ-compact P-space that is not weakly locally compact (TBE-OP-10341)

The space `TopologyByExample.CocountableBlockSpace` is a σ-compact P-space that is not
weakly locally compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10341

/-- `Curated100Frontier10341` holds: the block space is a σ-compact P-space that is not weakly
locally compact. -/
theorem curated100Frontier10341 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10341 :=
  ⟨CocountableBlockSpace, inferInstance, CocountableBlockSpace.pSpace, inferInstance,
    fun h ↦ CocountableBlockSpace.not_weaklyLocallyCompactSpace h.2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10341

end
end _Consolidated_046

-- Source: TbeOp10348.lean
section _Consolidated_047

/-!
# A strongly connected Urysohn space of weight above `𝔠` (TBE-OP-10348)

A power of a strongly connected space is strongly connected
(`TopologyByExample.StronglyConnectedPower.stronglyConnectedSpace_pi`), and a power of a
nontrivial `T₁` space indexed by `Set ℝ` has weight above `𝔠`
(`TopologyByExample.PowerWeightContinuum.notWeightAtMostContinuumPi`).
The power of Hewitt's regular condensed comb indexed by `Set ℝ` is therefore regular
Hausdorff (so Urysohn), strongly connected, and of weight above `𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10348

/-- TBE-OP-10348 has a positive answer. -/
theorem curated100Frontier10348 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10348 := by
  have := HewittCondensedComb.regularSpace
  have := HewittCondensedComb.t2Space
  have := HewittCondensedComb.stronglyConnectedSpace
  have := HewittCondensedComb.nontrivial
  exact ⟨Set ℝ → HewittCondensedComb, inferInstance,
    StronglyConnectedPower.stronglyConnectedSpace_pi, inferInstance,
    PowerWeightContinuum.notWeightAtMostContinuumPi⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10348

end
end _Consolidated_047

-- Source: TbeOp10357.lean
section _Consolidated_048

/-!
# TBE-OP-10357

The coarsened `βℕ` is locally relatively compact,
sequentially discrete, and not Baire.

The witness and lemmas are in `TopologyByExample.CoarseBetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.CoarseBetaSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10357

/-- `Curated100Frontier10357` holds: the coarsened `βℕ` is locally relatively compact,
sequentially discrete, and not Baire. -/
theorem curated100Frontier10357 : OpenProblems.FrontierMined.Curated100Frontier10357 :=
  ⟨CoarseBeta, inferInstance, locallyRelativelyCompactSpace, inferInstance, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10357

end
end _Consolidated_048

-- Source: TbeOp10358.lean
section _Consolidated_049

/-!
# A sequentially compact, totally disconnected space that is not Baire (TBE-OP-10358)

The product of the Cantor space with a convergent sequence, with a coarser topology
(`TopologyByExample.CoarseCantorSequenceProduct`), is sequentially compact and totally
disconnected, and not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10358

/-- `TBE-OP-10358` has a positive answer. -/
theorem curated100Frontier10358 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10358 :=
  ⟨CoarseCantorSequenceProduct, inferInstance, inferInstance, inferInstance,
    CoarseCantorSequenceProduct.not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10358

end
end _Consolidated_049

-- Source: TbeOp10364.lean
section _Consolidated_050

/-!
# TBE-OP-10364

The coarsened `βℕ` is σ-compact and weakly locally compact,
not Baire, and has no nontrivial convergent sequence.

The witness and lemmas are in `TopologyByExample.CoarseBetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.CoarseBetaSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10364

/-- `Curated100Frontier10364` holds: the coarsened `βℕ` is σ-compact and weakly locally compact,
not Baire, and has no nontrivial convergent sequence. -/
theorem curated100Frontier10364 : OpenProblems.FrontierMined.Curated100Frontier10364 :=
  ⟨CoarseBeta, inferInstance, ⟨inferInstance, inferInstance⟩, not_baireSpace,
    not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10364

end
end _Consolidated_050

-- Source: TbeOp10375.lean
section _Consolidated_051

/-!
# A homogeneous σ-compact weakly locally compact space that is not core-compact (TBE-OP-10375)

The compact homogeneous non-core-compact space of `TopologyByExample.ArmTailBooleanGroup` is
σ-compact and weakly locally compact because it is compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10375

open TopologyByExample.ArmTailBooleanGroup

/-- TBE-OP-10375 has a positive answer: the compact homogeneous non-core-compact space of
`TopologyByExample.ArmTailBooleanGroup` is σ-compact and weakly locally compact. -/
theorem curated100Frontier10375 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10375 := by
  let := topology
  have := compactSpace
  exact ⟨Pt, topology, homogeneousSpace, ⟨inferInstance, inferInstance⟩, not_coreCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10375

end
end _Consolidated_051

-- Source: TbeOp10376.lean
section _Consolidated_052

/-!
# A homogeneous compact space that is not core-compact (TBE-OP-10376)

The rationals with the cocompact-complement topology (`TopologyByExample.CocompactRat`) are
homogeneous and compact, hence weakly locally compact, but not core-compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10376

/-- `Curated100Frontier10376` holds: the rationals with the cocompact-complement topology are
homogeneous and compact (so weakly locally compact) but not core-compact. -/
theorem curated100Frontier10376 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10376 :=
  ⟨CocompactRat, inferInstance, CocompactRat.homogeneousSpace, inferInstance,
    CocompactRat.not_coreCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10376

end
end _Consolidated_052

-- Source: TbeOp10415.lean
section _Consolidated_053

/-!
# Every completely normal space is coherent

TBE-OP-10415 asks for a completely normal space that is not coherent. There is none: in a
completely normal space the intersection of two compact saturated sets is compact
(`TopologyByExample.CompletelyNormalSpace.coherentSpace`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10415

/-- TBE-OP-10415. A completely normal space is coherent. -/
theorem op10415 : ¬FrontierMined.Curated100Frontier10415 := by
  rintro ⟨X, _, _, h⟩
  exact h inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp10415

end
end _Consolidated_053

-- Source: TbeOp10433.lean
section _Consolidated_054

/-!
# Countably paracompact submetrizable spaces are semiregular (TBE-OP-10433)

Countably paracompact submetrizable spaces are regular
(`TopologyByExample.regularSpace_of_countablyParacompactSpace_of_submetrizableSpace`), hence
semiregular.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10433

/-- TBE-OP-10433 fails: countably paracompact submetrizable spaces are semiregular. -/
theorem not_curated100Frontier10433 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10433 := by
  rintro ⟨X, _, h1, h2, h3⟩
  have := regularSpace_of_countablyParacompactSpace_of_submetrizableSpace (X := X)
  exact h3 inferInstance


end TopologyByExample.OpenProblems.Solutions.TbeOp10433

end
end _Consolidated_054

-- Source: TbeOp10436.lean
section _Consolidated_055

/-!
# A sequentially discrete fixed-point space with no countable dispersion set (TBE-OP-10436)

The refined plane with an apex (`TopologyByExample.PlaneApex`) is sequentially discrete, has
the fixed-point property and has no countable dispersion set.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10436

/-- TBE-OP-10436 holds: a sequentially discrete space with the fixed-point property and no
countable dispersion set. -/
theorem curated100Frontier10436 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10436 :=
  ⟨PlaneApex, inferInstance, PlaneApex.fixedPointProperty, PlaneApex.sequentiallyDiscreteSpace,
    PlaneApex.not_hasCountableDispersionSet⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10436

end
end _Consolidated_055

-- Source: TbeOp10443.lean
section _Consolidated_056

/-!
# TBE-OP-10443

No linearly orderable, totally disconnected space fails to be
zero-dimensional.

The lemmas are in `TopologyByExample.OrderTopologyZeroDimensional`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology OrderDual TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OrderTopologyZeroDimensional

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10443

/-- `TBE-OP-10443`: no linearly orderable, totally disconnected space fails to be
zero-dimensional. -/
theorem not_curated100Frontier10443 : ¬Curated100Frontier10443 := by
  rintro ⟨X, t, ⟨o, ho⟩, htd, hz⟩
  exact hz (@zeroDimensionalSpace X t o ho htd)

end TopologyByExample.OpenProblems.Solutions.TbeOp10443

end
end _Consolidated_056

-- Source: TbeOp10459.lean
section _Consolidated_057

/-!
# A finite non-contractible space with the fixed-point property (TBE-OP-10459)

There is a finite space with the fixed-point property that is not contractible; being finite, it
is Noetherian.

The witness is the fourteen-point finite model of the circle `circleFppCode` of the finite-space
study, with the topology of upper sets. Its fixed-point property is the checked search
certificate `circleFpp_fpp`. A direct check shows that it has no beat points, so by Stong's
theorem it is not contractible. A finite space is Noetherian.

The lemmas on the model are in the namespace
`TopologyByExample.OpenProblems.Solutions.TbeOp10459.CircleModel`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologyByExample.FinitePoset TopologyByExample.FinitePoset.MapSearch.Examples

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10459

namespace CircleModel

section

attribute [local instance] decidableLTOfDecidableLE

/-- The circle model has no beat points. -/
theorem not_isBeatPoint : ∀ x : circleFppCode.Space, ¬ IsBeatPoint x := by
  decide +kernel

end

theorem fixedPointProperty : FixedPointProperty circleFppCode.Space :=
  fixedPointProperty_iff.2 circleFpp_fpp

theorem nontrivial : Nontrivial circleFppCode.Space := by
  rw [← Finite.one_lt_card_iff_nontrivial, Nat.card_eq_fintype_card]
  decide +kernel

theorem not_contractibleSpace : ¬ ContractibleSpace circleFppCode.Space := by
  have := nontrivial
  exact not_contractibleSpace_of_nontrivial not_isBeatPoint

theorem scatteredSpace : ScatteredSpace circleFppCode.Space := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  obtain ⟨a, ha⟩ := s.toFinite.exists_maximal hs
  refine ⟨a, ha.prop, Ici a, ?_, fun x hx ↦ ha.eq_of_ge hx.2 hx.1⟩
  exact (IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici a)).mem_nhds self_mem_Ici

end CircleModel

/-- TBE-OP-10459: a fourteen-point finite model of the circle has the fixed-point property, is
Noetherian, and is not contractible. -/
theorem curated100Frontier10459 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10459 :=
  ⟨circleFppCode.Space, inferInstance, CircleModel.fixedPointProperty, inferInstance,
    CircleModel.not_contractibleSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10459

end
end _Consolidated_057

-- Source: TbeOp10468.lean
section _Consolidated_058

/-!
# TBE-OP-10468

An uncountable well-order with the co-small topology is
hereditarily separable and sequentially discrete, and has no countable dispersion set.

The witness and lemmas are in `TopologyByExample.SmallSetTopology`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.SmallSetTopology TopologyByExample.LowerSetWellOrder

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10468

/-- `Curated100Frontier10468` holds: an uncountable well-order with the co-small topology is
hereditarily separable and sequentially discrete, and has no countable dispersion set. -/
theorem curated100Frontier10468 : OpenProblems.FrontierMined.Curated100Frontier10468 := by
  let _ : TopologicalSpace Big := coSmallTop Big
  have hX : ∀ U : Set Big, IsOpen U ↔ (U = ∅ ∨ IsSmall Uᶜ) := fun _ ↦ Iff.rfl
  exact ⟨Big, _, hereditarilySeparableSpace_coSmall hX, sequentiallyDiscreteSpace_coSmall hX,
    not_hasCountableDispersionSet_coSmall hX not_countable_big⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10468

end
end _Consolidated_058

-- Source: TbeOp10475.lean
section _Consolidated_059

/-!
# A dispersion space of cardinality `𝔠` and weight above `𝔠` (TBE-OP-10475)

Some ultrafilter `𝒰` on `ℝ` has no base indexed by `ℝ`; it is free, since a principal
ultrafilter has a one-set base. Adjoin to the discrete space `ℝ` one point whose neighbourhoods
trace members of `𝒰` on `ℝ`. Every real is a clopen singleton, so this space is totally
disconnected, and any basis of size at most `𝔠` would yield a base of `𝒰` indexed by `ℝ`, so its
weight exceeds `𝔠`. Its open extension has cardinality `𝔠`, has a dispersion point (the added
point), and still has weight above `𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Cardinal Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10475

open OpenProblems.FrontierMined

/-- TBE-OP-10475: some space of cardinality `𝔠` with a dispersion point has weight above `𝔠`. -/
theorem curated100Frontier10475 : Curated100Frontier10475 := by
  obtain ⟨𝒰, h𝒰⟩ := exists_ultrafilter_no_real_base
  have hfree : ∀ x, ({x}ᶜ : Set ℝ) ∈ 𝒰 := fun x ↦ by
    by_contra hx
    have hx' : ({x} : Set ℝ) ∈ 𝒰 := Ultrafilter.compl_notMem_iff.1 hx
    obtain ⟨A, hA, hnot⟩ := h𝒰 (fun _ ↦ {x}) fun _ ↦ hx'
    obtain ⟨y, hyx, hyA⟩ := Ultrafilter.nonempty_of_mem (inter_mem hx' hA)
    rw [mem_singleton_iff.1 hyx] at hyA
    exact hnot 0 (singleton_subset_iff.2 hyA)
  have := RealUltrafilterPoint.totallyDisconnectedSpace hfree
  refine ⟨OpenExtension (RealUltrafilterPoint 𝒰), inferInstance, ?_,
    OpenExtension.hasDispersionPoint_iff.2 this, fun hw ↦ ?_⟩
  · change #(Option (Option ℝ)) = 𝔠
    rw [mk_option, mk_option, mk_real, add_assoc, one_add_one_eq_two, continuum_add_ofNat]
  · obtain ⟨g, hg, hbase⟩ :=
      RealUltrafilterPoint.exists_base_of_weight (OpenExtension.weight_iff.1 hw)
    obtain ⟨A, hA, hnot⟩ := h𝒰 g hg
    obtain ⟨i, hi⟩ := hbase A hA
    exact hnot i hi

end TopologyByExample.OpenProblems.Solutions.TbeOp10475

end
end _Consolidated_059

-- Source: TbeOp10476.lean
section _Consolidated_060

/-!
# TBE-OP-10476

The lower-set topology on a large well-order is completely
normal, separable, and of weight above `𝔠`.

The witness and lemmas are in `TopologyByExample.LowerSetWellOrder`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.LowerSetWellOrder

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10476

/-- `Curated100Frontier10476` holds: the lower-set topology on a large well-order is completely
normal, separable, and of weight above `𝔠`. -/
theorem curated100Frontier10476 : OpenProblems.FrontierMined.Curated100Frontier10476 := by
  let _ : TopologicalSpace Big := lowerTop Big
  have hX : ∀ U : Set Big, IsOpen U ↔ IsLowerSet U := fun _ ↦ Iff.rfl
  exact ⟨Big, _, completelyNormalSpace hX, separableSpace hX,
    not_weightAtMostContinuum hX continuum_lt_mk_big⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10476

end
end _Consolidated_060

-- Source: TbeOp10479.lean
section _Consolidated_061

/-!
# A countably compact space with KC square that is not sober (TBE-OP-10479)

The coarsened countably supported ultrafilter space (`TopologyByExample.CountableSupportCoarse`)
is countably compact with a KC square and not sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.CountableSupportCoarse

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10479

/-- There is a countably compact space with a KC square that is not sober. -/
theorem curated100Frontier10479 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10479 :=
  ⟨Space, coarse, countablyCompactSpace_coarse, kcSquare_coarse, not_soberSpace_coarse⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10479

end
end _Consolidated_061

-- Source: TbeOp10488.lean
section _Consolidated_062

/-!
# A Noetherian radial space that is not sequential (TBE-OP-10488)

`ω₁ + 1`, with the upper sets that are empty or contain a countable ordinal as its open sets
(`TopologyByExample.OmegaOneSuccUpperSets`), is Noetherian and radial but not sequential.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10488

/-- `TBE-OP-10488` has a positive answer, witnessed by `ω₁ + 1` with the topology of upper sets
containing a countable ordinal. -/
theorem curated100Frontier10488 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10488 :=
  ⟨OmegaOneSuccUpperSets, inferInstance, inferInstance, OmegaOneSuccUpperSets.radialSpace,
    OmegaOneSuccUpperSets.not_sequentialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10488

end
end _Consolidated_062

-- Source: TbeOp10503.lean
section _Consolidated_063

/-!
# Separable hereditarily paracompact spaces are hereditarily Lindelöf (TBE-OP-10503)

Every separable hereditarily paracompact space is hereditarily Lindelöf
(`TopologyByExample.hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10503

/-- TBE-OP-10503 has a negative answer: every separable hereditarily paracompact space is
hereditarily Lindelöf. -/
theorem not_curated100Frontier10503 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10503 := by
  rintro ⟨X, _, hP, hS, hL⟩
  exact hL hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact


end TopologyByExample.OpenProblems.Solutions.TbeOp10503

end
end _Consolidated_063

-- Source: TbeOp10513.lean
section _Consolidated_064

/-!
# An anticompact countably compact space with more than `2 ^ 𝔠` points (TBE-OP-10513)

The closure of a large discrete set under `p`-limits (`TopologyByExample.PLimitClosure`)
is anticompact and countably compact and has more than `2 ^ 𝔠` points.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.PLimitClosure

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10513

/-- There is an anticompact countably compact space with more than `2 ^ 𝔠` points. -/
theorem curated100Frontier10513 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10513 :=
  ⟨Space, inferInstance, anticompactSpace, countablyCompactSpace, not_mk_space_le⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10513

end
end _Consolidated_064

-- Source: TbeOp10519.lean
section _Consolidated_065

/-!
# A connected scattered space that is not pseudocompact (TBE-OP-10519)

The space has a point `q` for each rational number, isolated, and a point `r*` for each real
number `r`, whose neighbourhoods are generated by `r*` together with the rational points in an
interval around `r`.

* Every nonempty subset has an isolated point: a rational point if it contains one, and otherwise
  any of its points, since a point `r*` has a neighbourhood containing no other point `s*`.
* If `U` is clopen, the set of reals `r` with `r* ∈ U` is clopen in the real line (two nearby reals
  see a common rational), so it is empty or everything, and then so is `U`.
* The map sending `q` to `q` and `r*` to `r` is continuous and unbounded.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10519

/-- The underlying set: isolated rational points and a layer of real points. -/
def Space : Type := ℚ ⊕ ℝ

/-- The topology: a set is open if, with each real point `r*`, it contains all rational points
near `r`. -/
@[instance_reducible]
def topology : TopologicalSpace Space where
  IsOpen U := ∀ r : ℝ, (Sum.inr r : Space) ∈ U →
    ∀ᶠ q in comap ((↑) : ℚ → ℝ) (𝓝 r), (Sum.inl q : Space) ∈ U
  isOpen_univ := fun _ _ => Eventually.of_forall fun _ => mem_univ _
  isOpen_inter := fun U V hU hV r hr => (hU r hr.1).and (hV r hr.2)
  isOpen_sUnion := by
    rintro S hS r ⟨U, hUS, hrU⟩
    exact (hS U hUS r hrU).mono fun q hq => ⟨U, hUS, hq⟩

attribute [local instance] topology

/-- The open-set condition, in metric form. -/
theorem existsEps {U : Set Space} (hU : IsOpen U) {r : ℝ} (hr : (Sum.inr r : Space) ∈ U) :
    ∃ ε > 0, ∀ q : ℚ, dist (q : ℝ) r < ε → (Sum.inl q : Space) ∈ U := by
  have h := hU r hr
  rw [eventually_comap, Metric.eventually_nhds_iff] at h
  obtain ⟨ε, hε, h⟩ := h
  exact ⟨ε, hε, fun q hq => h hq q rfl⟩

/-- If `U` and its complement are open, then the reals `r` with `r* ∈ U` form an open set. -/
theorem isOpenTrace {U : Set Space} (hU : IsOpen U) (hU' : IsOpen Uᶜ) :
    IsOpen {r : ℝ | (Sum.inr r : Space) ∈ U} := by
  rw [Metric.isOpen_iff]
  intro r hr
  obtain ⟨ε, hε, hq⟩ := existsEps hU hr
  refine ⟨ε / 2, by positivity, fun r' hr' => ?_⟩
  by_contra hn
  obtain ⟨ε', hε', hq'⟩ := existsEps hU' hn
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn
    (show r' < r' + min (ε / 2) ε' from lt_add_of_pos_right _ (lt_min (by positivity) hε'))
  have hd' : dist (q : ℝ) r' < min (ε / 2) ε' := by
    rw [Real.dist_eq, abs_lt]; constructor <;> linarith
  have hr'r : dist r' r < ε / 2 := hr'
  have hd : dist (q : ℝ) r < ε := by
    calc dist (q : ℝ) r ≤ dist (q : ℝ) r' + dist r' r := dist_triangle _ _ _
      _ < ε / 2 + ε / 2 := add_lt_add (lt_of_lt_of_le hd' (min_le_left _ _)) hr'r
      _ = ε := by ring
  exact hq' q (lt_of_lt_of_le hd' (min_le_right _ _)) (hq q hd)

/-- Every rational point is open. -/
theorem isOpenInl (q : ℚ) : IsOpen ({Sum.inl q} : Set Space) := by
  intro r hr
  exact absurd (mem_singleton_iff.1 hr) Sum.inr_ne_inl

/-- The set consisting of a real point and all rational points is open. -/
theorem isOpenStar (r : ℝ) : IsOpen ({Sum.inr r} ∪ range Sum.inl : Set Space) :=
  fun _ _ => Eventually.of_forall fun q => Or.inr ⟨q, rfl⟩

/-- The witness is connected. -/
theorem preconnected : PreconnectedSpace Space := by
  rw [preconnectedSpace_iff_clopen]
  intro U hU
  have hR : IsClopen {r : ℝ | (Sum.inr r : Space) ∈ U} := by
    refine ⟨?_, isOpenTrace hU.2 hU.1.isOpen_compl⟩
    rw [← isOpen_compl_iff]
    exact isOpenTrace hU.1.isOpen_compl (by rw [compl_compl]; exact hU.2)
  -- each rational point lies in `U` iff its real point does
  have hrat : ∀ (W : Set Space), IsOpen W → ∀ q : ℚ, (Sum.inr (q : ℝ) : Space) ∈ W →
      (Sum.inl q : Space) ∈ W := by
    intro W hW q hq
    obtain ⟨ε, hε, h⟩ := existsEps hW hq
    exact h q (by simpa using hε)
  rcases isClopen_iff.1 hR with h | h
  · left
    refine eq_empty_iff_forall_notMem.2 fun x hx => ?_
    rcases x with q | r
    · have hc : (Sum.inl q : Space) ∈ Uᶜ := by
        refine hrat _ hU.1.isOpen_compl q ?_
        intro hq
        have : (q : ℝ) ∈ ({r : ℝ | (Sum.inr r : Space) ∈ U}) := hq
        rw [h] at this
        exact this
      exact hc hx
    · have : r ∈ ({r : ℝ | (Sum.inr r : Space) ∈ U}) := hx
      rw [h] at this
      exact this
  · right
    refine eq_univ_of_forall fun x => ?_
    rcases x with q | r
    · refine hrat _ hU.2 q ?_
      have : (q : ℝ) ∈ ({r : ℝ | (Sum.inr r : Space) ∈ U}) := by rw [h]; exact mem_univ _
      exact this
    · have : r ∈ ({r : ℝ | (Sum.inr r : Space) ∈ U}) := by rw [h]; exact mem_univ _
      exact this

/-- The witness is scattered. -/
theorem scattered : ScatteredSpace Space := by
  refine ⟨fun s hs => ?_⟩
  by_contra hne
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.1 hne
  have key : ∃ y ∈ s, ∃ W : Set Space, IsOpen W ∧ y ∈ W ∧ ∀ z ∈ W ∩ s, z = y := by
    by_cases hq : ∃ q : ℚ, (Sum.inl q : Space) ∈ s
    · obtain ⟨q, hq⟩ := hq
      exact ⟨_, hq, _, isOpenInl q, rfl, fun z hz => hz.1⟩
    · push Not at hq
      refine ⟨x, hx, ?_⟩
      rcases x with q | r
      · exact absurd hx (hq q)
      · refine ⟨_, isOpenStar r, Or.inl rfl, fun z hz => ?_⟩
        rcases hz.1 with h | ⟨q, rfl⟩
        · exact h
        · exact absurd hz.2 (hq q)
  obtain ⟨y, hy, W, hW, hyW, hWs⟩ := key
  have := accPt_iff_nhds.1 (hs y hy) W (hW.mem_nhds hyW)
  obtain ⟨z, hz, hzy⟩ := this
  exact hzy (hWs z hz)

/-- The projection to the real line. -/
def proj : Space → ℝ
  | Sum.inl q => q
  | Sum.inr r => r

/-- The projection is continuous. -/
theorem continuousProj : Continuous proj := by
  rw [continuous_def]
  intro V hV r hr
  rw [eventually_comap]
  filter_upwards [hV.mem_nhds hr] with y hy q hq
  change ((q : ℝ)) ∈ V
  rw [hq]
  exact hy

/-- The witness is not pseudocompact. -/
theorem notPseudocompact : ¬ PseudocompactSpace Space := by
  intro h
  obtain ⟨⟨M, hM⟩, -⟩ := h.bddAbove_and_bddBelow_range ⟨proj, continuousProj⟩
  have := hM ⟨Sum.inr (M + 1), rfl⟩
  change M + 1 ≤ M at this
  linarith

/-- TBE-OP-10519 has a positive answer. -/
theorem curated100Frontier10519 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10519 :=
  ⟨Space, topology, preconnected, scattered, notPseudocompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10519

end
end _Consolidated_065

-- Source: TbeOp10520.lean
section _Consolidated_066

/-!
# A ccc metacompact space that is not Lindelöf (TBE-OP-10520)

The nonempty finite sets of reals with the upper set topology of inclusion
(`TopologyByExample.UpperSetFinsetReal.Space`) satisfy the countable chain condition and are
metacompact but not Lindelöf.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10520

open TopologyByExample.UpperSetFinsetReal

/-- TBE-OP-10520 has a positive answer. -/
theorem curated100Frontier10520 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10520 :=
  ⟨Space, inferInstance, ccc, metacompactSpace, not_lindelofSpace⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp10520

end
end _Consolidated_066

-- Source: TbeOp10521.lean
section _Consolidated_067

/-!
# A countably tight, sequentially discrete space that is not countably metacompact (TBE-OP-10521)

The space `TopologyByExample.UltraCopies` of isolated reals together with countably many copies
of each free ultrafilter on `ℝ` containing a countable set is countably tight and sequentially
discrete but not countably metacompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10521

/-- TBE-OP-10521: isolated reals together with countably many copies of each free ultrafilter on
`ℝ` containing a countable set form a countably tight, sequentially discrete space that is not
countably metacompact. -/
theorem curated100Frontier10521 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10521 :=
  ⟨UltraCopies, inferInstance, UltraCopies.countablyTightSpace,
    UltraCopies.sequentiallyDiscreteSpace, UltraCopies.not_countablyMetacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10521

end
end _Consolidated_067

-- Source: TbeOp10522.lean
section _Consolidated_068

/-!
# A countably tight sequentially discrete space without a countable dispersion set
(TBE-OP-10522)

The witness is the product of the discrete space of reals with
`TopologyByExample.CountableClosureLine.RefinedLine`, that is, continuum many disjoint open copies
of the refined line. Sequential discreteness and countable tightness pass from the refined line to
the copies. A countable set misses some copy entirely, and that copy is connected with more than one
point, so the complement of the countable set is not totally disconnected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10522

open TopologyByExample.CountableClosureLine

/-- Continuum many disjoint open copies of the refined line. -/
abbrev Space : Type := WithDiscreteTopology ℝ × RefinedLine

/-- The witness is sequentially discrete. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace Space := by
  refine ⟨fun u x hux ↦ ?_⟩
  have h₁ : ∀ᶠ n in atTop, (u n).1 = x.1 := by
    have := (continuous_fst.tendsto x).comp hux
    rw [nhds_discrete] at this
    exact tendsto_pure.1 this
  have h₂ : ∀ᶠ n in atTop, (u n).2 = x.2 :=
    RefinedLine.sequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((continuous_snd.tendsto x).comp hux)
  filter_upwards [h₁, h₂] with n hn₁ hn₂
  exact Prod.ext hn₁ hn₂

/-- The witness is countably tight. -/
theorem countablyTightSpace : CountablyTightSpace Space := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨i, p⟩ := x
  let g : RefinedLine → Space := fun q ↦ (i, q)
  have hg : Continuous g := continuous_const.prodMk continuous_id
  have hp : p ∈ closure (g ⁻¹' A) := by
    rw [mem_closure_iff]
    intro W hW hpW
    obtain ⟨⟨j, q⟩, ⟨hj, hqW⟩, hqA⟩ :=
      (mem_closure_iff.1 hx) ({i} ×ˢ W) ((isOpen_discrete _).prod hW) ⟨rfl, hpW⟩
    have hji : j = i := hj
    subst hji
    exact ⟨q, hqW, hqA⟩
  obtain ⟨C, hCA, hCc, hpC⟩ := RefinedLine.countablyTightSpace.out _ _ hp
  exact ⟨g '' C, image_subset_iff.2 hCA, hCc.image g,
    image_closure_subset_closure_image hg ⟨p, hpC, rfl⟩⟩

/-- The witness has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Space := by
  rintro ⟨D, hD, htd⟩
  let f : Space → ℝ := fun x ↦ WithTopology.equiv ℝ ⊥ x.1
  obtain ⟨r, hr⟩ := ((hD.image f).dense_compl ℝ).nonempty
  let i : WithDiscreteTopology ℝ := (WithTopology.equiv ℝ ⊥).symm r
  let g : RefinedLine → Space := fun q ↦ (i, q)
  have hg : Continuous g := continuous_const.prodMk continuous_id
  have : PreconnectedSpace RefinedLine := RefinedLine.preconnectedSpace
  have hsub : range g ⊆ Dᶜ := by
    rintro _ ⟨q, rfl⟩ hq
    exact hr ⟨g q, hq, by simp [f, g, i]⟩
  have hss := htd (range g) hsub (isPreconnected_range hg)
  have h01 : g ((0 : ℝ) : RefinedLine) = g ((1 : ℝ) : RefinedLine) :=
    hss ⟨_, rfl⟩ ⟨_, rfl⟩
  have : (0 : ℝ) = 1 := congrArg Prod.snd h01
  norm_num at this

/-- TBE-OP-10522 has a positive answer: continuum many disjoint open copies of the refined line
form a countably tight, sequentially discrete space with no countable dispersion set. -/
theorem curated100Frontier10522 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10522 :=
  ⟨Space, inferInstance, countablyTightSpace, sequentiallyDiscreteSpace,
    not_hasCountableDispersionSet⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10522

end
end _Consolidated_068

-- Source: TbeOp10523.lean
section _Consolidated_069

/-!
# No countably metacompact space with a σ-locally finite base fails to be metacompact (TBE-OP-10523)

A countably metacompact space with a σ-locally finite base is metacompact
(`TopologyByExample.metacompactSpace_of_countablyMetacompactSpace_of_sigmaLocallyFiniteBase`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10523

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-10523: no space is countably metacompact, has a σ-locally finite base and fails to be
metacompact. -/
theorem not_curated100Frontier10523 : ¬Curated100Frontier10523 := by
  rintro ⟨X, _, _, _, hX⟩
  exact hX metacompactSpace_of_countablyMetacompactSpace_of_sigmaLocallyFiniteBase

end TopologyByExample.OpenProblems.Solutions.TbeOp10523

end
end _Consolidated_069

-- Source: TbeOp10524.lean
section _Consolidated_070

/-!
# TBE-OP-10524

No space is countably paracompact, has a σ-locally
finite base, and is not paracompact.

The lemmas are in `TopologyByExample.ParacompactSigmaLocallyFinite`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.ParacompactSigmaLocallyFinite

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10524

/-- Resolution of `TBE-OP-10524` (negative): no space is countably paracompact, has a σ-locally
finite base, and is not paracompact. -/
theorem not_curated100Frontier10524 : ¬ Curated100Frontier10524 := by
  rintro ⟨X, _, hcp, hσ, hnp⟩
  exact hnp paracompactSpace_of_sigmaLocallyFiniteBase

end TopologyByExample.OpenProblems.Solutions.TbeOp10524

end
end _Consolidated_070

-- Source: TbeOp10525.lean
section _Consolidated_071

/-!
# The preimage of the diagonal sequence line in `βD` is not metacompact (TBE-OP-10525)

This Hausdorff space is extremally disconnected and locally compact, hence locally relatively
compact (in a Hausdorff space a compact neighbourhood has a compact closure), and it is not
countably metacompact, hence not metacompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10525

/-- The space is locally relatively compact. -/
theorem locallyRelativelyCompactSpace :
    LocallyRelativelyCompactSpace SequenceLinePreimageInBetaD := by
  have := SequenceLinePreimageInBetaD.locallyCompactSpace
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hU, hxU, hc⟩ :=
    exists_isOpen_superset_and_isCompact_closure (isCompact_singleton (x := x))
  exact ⟨U, hU, hxU rfl, hc⟩

/-- The space is not metacompact. -/
theorem not_metacompactSpace : ¬ MetacompactSpace SequenceLinePreimageInBetaD := fun _ ↦
  SequenceLinePreimageInBetaD.not_countablyMetacompactSpace inferInstance

/-- `TBE-OP-10525`: there is an extremally disconnected, locally relatively compact space that is
not metacompact. -/
theorem curated100Frontier10525 : OpenProblems.FrontierMined.Curated100Frontier10525 :=
  ⟨SequenceLinePreimageInBetaD, inferInstance, SequenceLinePreimageInBetaD.extremallyDisconnected,
    locallyRelativelyCompactSpace, not_metacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10525

end
end _Consolidated_071

-- Source: TbeOp10528.lean
section _Consolidated_072

/-!
# A locally relatively compact strongly connected space that is not metacompact (TBE-OP-10528)

The Khalimsky topology on `ω₁` is locally relatively compact and strongly connected but not
metacompact (`TopologyByExample.not_metacompactSpace_khalimskyOmegaOneOpen`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10528

/-- TBE-OP-10528 has a positive answer: the Khalimsky topology on `ω₁` is locally relatively
compact and strongly connected, but not metacompact. -/
theorem curated100Frontier10528 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10528 :=
  ⟨KhalimskyOmegaOneOpen, inferInstance, KhalimskyOmegaOneOpen.locallyRelativelyCompactSpace,
    KhalimskyOmegaOneOpen.stronglyConnectedSpace, not_metacompactSpace_khalimskyOmegaOneOpen⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp10528

end
end _Consolidated_072

-- Source: TbeOp10534.lean
section _Consolidated_073

/-!
# A locally relatively compact, strongly connected, non-countably-paracompact space (TBE-OP-10534)

The deleted plank with edges `TopologyByExample.EdgedPlank.P` is locally relatively compact and
strongly connected but not countably paracompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10534

/-- `TBE-OP-10534`: a locally relatively compact, strongly connected space that is not countably
paracompact. -/
theorem curated100Frontier10534 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10534 :=
  ⟨EdgedPlank.P, inferInstance, EdgedPlank.locallyRelativelyCompactSpace,
    EdgedPlank.stronglyConnectedSpace, EdgedPlank.notCountablyParacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10534

end
end _Consolidated_073

-- Source: TbeOp10546.lean
section _Consolidated_074

/-!
# An anticompact Lindelöf space of weight greater than `𝔠` (TBE-OP-10546)

The witness is the cocountable topology on `Set ℝ`, a set of cardinality `2 ^ 𝔠`. It is
anticompact and Lindelöf for every underlying set. Its weight exceeds `𝔠`: given a base `B`,
every point `x` is missed by some nonempty member of `B` contained in the open set `{x}ᶜ`, and the
complement of a nonempty open set is countable, so the space is covered by `#B` countable sets.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10546

/-- The cocountable topology on a set of cardinality `2 ^ 𝔠`. -/
abbrev Space : Type := CocountableTopology (Set ℝ)

/-- Every base of the cocountable topology on a space with at least two points covers the space
by the complements of its nonempty members. -/
theorem card_le_of_isTopologicalBasis {X : Type} [Nontrivial X]
    {B : Set (Set (CocountableTopology X))}
    (hB : IsTopologicalBasis B) : #(CocountableTopology X) ≤ #B * ℵ₀ := by
  classical
  let f : B → Set (CocountableTopology X) := fun b ↦
    if (b : Set (CocountableTopology X)).Nonempty then (b : Set (CocountableTopology X))ᶜ else ∅
  have hcover : (univ : Set (CocountableTopology X)) ⊆ ⋃ b, f b := by
    intro x _
    obtain ⟨y, hyx⟩ := exists_ne x
    obtain ⟨b, hbB, hyb, hbx⟩ :=
      hB.exists_subset_of_mem_open (a := y) (u := {x}ᶜ) hyx isOpen_compl_singleton
    refine mem_iUnion.2 ⟨⟨b, hbB⟩, ?_⟩
    have hb : b.Nonempty := ⟨y, hyb⟩
    simp only [f, hb, ↓reduceIte, mem_compl_iff]
    exact fun hxb ↦ hbx hxb rfl
  have hf : ∀ b, #(f b) ≤ ℵ₀ := by
    intro b
    by_cases hb : (b : Set (CocountableTopology X)).Nonempty
    · simp only [f, hb, ↓reduceIte]
      exact mk_le_aleph0_iff.2
        ((CocountableTopology.isOpen_iff.1 (hB.isOpen b.property)) hb).to_subtype
    · simp [f, hb]
  calc #(CocountableTopology X) = #(univ : Set (CocountableTopology X)) := mk_univ.symm
    _ ≤ #(⋃ b, f b) := mk_le_mk_of_subset hcover
    _ ≤ #B * ⨆ b, #(f b) := mk_iUnion_le f
    _ ≤ #B * ℵ₀ := by
        gcongr
        exact ciSup_le' hf

/-- The cocountable topology on `Set ℝ` does not have weight at most `𝔠`. -/
theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum Space := by
  rintro ⟨B, hB, hcard⟩
  have h := card_le_of_isTopologicalBasis hB
  have h2 : #Space ≤ 𝔠 := by
    refine h.trans (le_trans ?_ continuum_mul_aleph0.le)
    gcongr
  have h3 : #Space = 2 ^ 𝔠 := by
    rw [← mk_congr (CocountableTopology.of (X := Set ℝ)), mk_set, mk_real]
  rw [h3] at h2
  exact (cantor 𝔠).not_ge h2

/-- Resolution of `TBE-OP-10546`: the cocountable topology on `Set ℝ` is anticompact and Lindelöf
and does not have weight at most `𝔠`. -/
theorem curated100Frontier10546 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10546 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10546

end
end _Consolidated_074

-- Source: TbeOp10556.lean
section _Consolidated_075

/-!
# A biconnected space of size `𝔠` and weight above `𝔠` (TBE-OP-10556)

For an ultrafilter `u` on a set `X`, the members of `u` together with `∅` form a topology. Any two
nonempty open sets meet, so the space is connected; a set outside `u` is a discrete subspace
(each of its points is cut out by an open set built from its complement), so in a partition of `X`
into two connected sets the part outside `u` has at most one point: the space is biconnected.

A basis determines the topology and hence the ultrafilter, and there are at most
`(2 ^ 𝔠) ^ 𝔠 = 2 ^ 𝔠` families of at most `𝔠` subsets of a set of size `𝔠`. On the set
`X = Finset ℝ × Finset (Finset ℝ)` of size `𝔠`, the sets `A S = {(F, H) | S ∩ F ∈ H}` for
`S ⊆ ℝ` form an independent family, so each `φ : Set (Set ℝ)` gives an ultrafilter containing
`A S` for `S ∈ φ` and the complements of the others; these `2 ^ (2 ^ 𝔠)` ultrafilters are
distinct. Hence one of them gives a topology of weight above `𝔠`.

This follows the witness proposed with the claim.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10556

/-- The carrier: pairs of a finite set of reals and a finite family of finite sets of reals. -/
abbrev Carrier : Type := Finset ℝ × Finset (Finset ℝ)

open Classical in
/-- The trace of `S` on a finite set `F`. -/
noncomputable def trace (S : Set ℝ) (F : Finset ℝ) : Finset ℝ := F.filter (· ∈ S)

/-- The independent sets `A S = {(F, H) | S ∩ F ∈ H}`. -/
def test (S : Set ℝ) : Set Carrier := {x | trace S x.1 ∈ x.2}

open Classical in
/-- The set prescribed for `S` by `φ`: `A S` if `S ∈ φ`, its complement otherwise. -/
noncomputable def gen (φ : Set (Set ℝ)) (S : Set ℝ) : Set Carrier :=
  if S ∈ φ then test S else (test S)ᶜ

/-- Finitely many distinct sets of reals have distinct traces on some finite set. -/
theorem exists_separating (P : Finset (Set ℝ)) :
    ∃ F : Finset ℝ, ∀ S ∈ P, ∀ T ∈ P, trace S F = trace T F → S = T := by
  have hd : ∀ S T : Set ℝ, S ≠ T → ∃ i, ¬ (i ∈ S ↔ i ∈ T) := fun S T h => by
    by_contra h'
    push Not at h'
    exact h (Set.ext h')
  choose! d hd using hd
  refine ⟨(P ×ˢ P).image fun p => d p.1 p.2, fun S hS T hT h => ?_⟩
  by_contra hne
  have hi : d S T ∈ (P ×ˢ P).image fun p => d p.1 p.2 :=
    Finset.mem_image.2 ⟨(S, T), Finset.mem_product.2 ⟨hS, hT⟩, rfl⟩
  apply hd S T hne
  have := congrArg (d S T ∈ ·) h
  simp only [trace, Finset.mem_filter, hi, true_and] at this
  exact this.to_iff

/-- The prescribed sets have the finite intersection property. -/
theorem neBot (φ : Set (Set ℝ)) : (generate (range (gen φ))).NeBot := by
  classical
  rw [generate_neBot_iff]
  intro t ht htf
  rw [← image_univ] at ht
  obtain ⟨P, -, hPf, hP⟩ := (exists_subset_image_finite_and (f := gen φ) (s := univ)
    (p := fun t' => t' = t)).1 ⟨t, ht, htf, rfl⟩
  subst hP
  obtain ⟨F, hF⟩ := exists_separating hPf.toFinset
  refine ⟨(F, (hPf.toFinset.filter (· ∈ φ)).image (trace · F)), ?_⟩
  rw [sInter_image]
  refine mem_iInter₂.2 fun S hS => ?_
  unfold gen
  split_ifs with hSφ
  · exact Finset.mem_image.2 ⟨S, Finset.mem_filter.2 ⟨hPf.mem_toFinset.2 hS, hSφ⟩, rfl⟩
  · intro h
    obtain ⟨T, hT, hTS⟩ := Finset.mem_image.1 h
    obtain ⟨hTP, hTφ⟩ := Finset.mem_filter.1 hT
    exact hSφ (hF T hTP S (hPf.mem_toFinset.2 hS) hTS ▸ hTφ)

/-- The ultrafilter attached to `φ`. -/
noncomputable def ultra (φ : Set (Set ℝ)) : Ultrafilter Carrier :=
  have := neBot φ
  Ultrafilter.of (generate (range (gen φ)))

/-- The ultrafilter attached to `φ` contains the prescribed sets. -/
theorem gen_mem (φ : Set (Set ℝ)) (S : Set ℝ) : gen φ S ∈ ultra φ := by
  have := neBot φ
  exact Ultrafilter.of_le (generate (range (gen φ))) (mem_generate_of_mem ⟨S, rfl⟩)

/-- Distinct `φ` give distinct ultrafilters. -/
theorem ultra_injective : Function.Injective ultra := by
  have key : ∀ φ ψ : Set (Set ℝ), ∀ S, S ∈ φ → S ∉ ψ → ultra φ ≠ ultra ψ := by
    intro φ ψ S hφ hψ h
    have h1 := gen_mem φ S
    have h2 := gen_mem ψ S
    simp only [gen, hφ, hψ, ite_true, ite_false] at h1 h2
    rw [h] at h1
    exact Ultrafilter.compl_mem_iff_notMem.1 h2 h1
  intro φ ψ h
  by_contra hne
  obtain ⟨S, hS⟩ := (Set.ext_iff.not.1 hne : ¬ ∀ S, S ∈ φ ↔ S ∈ ψ) |> not_forall.1
  by_cases hSφ : S ∈ φ
  · exact key φ ψ S hSφ (fun h' => hS ⟨fun _ => h', fun _ => hSφ⟩) h
  · exact key ψ φ S (by tauto) hSφ h.symm

/-- The topology whose nonempty open sets are the members of an ultrafilter. -/
@[instance_reducible]
def ultraTop (u : Ultrafilter Carrier) : TopologicalSpace Carrier where
  IsOpen s := s ∈ u ∨ s = ∅
  isOpen_univ := Or.inl univ_mem
  isOpen_inter s t hs ht := by
    rcases hs with hs | rfl
    · rcases ht with ht | rfl
      · exact Or.inl (inter_mem hs ht)
      · exact Or.inr (inter_empty _)
    · exact Or.inr (empty_inter _)
  isOpen_sUnion S hS := by
    by_cases h : ∃ s ∈ S, s ∈ u
    · obtain ⟨s, hs, hsu⟩ := h
      exact Or.inl (mem_of_superset hsu (subset_sUnion_of_mem hs))
    · exact Or.inr (sUnion_eq_empty.2 fun s hs => (hS s hs).resolve_left fun h' => h ⟨s, hs, h'⟩)

/-- The ultrafilter topology is biconnected. -/
theorem biconnectedSpace (u : Ultrafilter Carrier) :
    @BiconnectedSpace Carrier (ultraTop u) := by
  let := ultraTop u
  have hopen : ∀ s : Set Carrier, IsOpen s → s.Nonempty → s ∈ u := fun s hs hne =>
    hs.resolve_right hne.ne_empty
  have key : ∀ s : Set Carrier, IsPreconnected s → s ∉ u → s.Subsingleton := by
    intro s hs hsu a ha b hb
    by_contra hab
    have hc : sᶜ ∈ u := Ultrafilter.compl_mem_iff_notMem.2 hsu
    obtain ⟨x, hxs, hxU, hxV⟩ := hs ({a} ∪ sᶜ) {a}ᶜ
      (Or.inl (mem_of_superset hc subset_union_right))
      (Or.inl (mem_of_superset hc (compl_subset_compl.2 (singleton_subset_iff.2 ha))))
      (fun x _ => by by_cases hx : x = a <;> simp [hx])
      ⟨a, ha, Or.inl rfl⟩ ⟨b, hb, fun h => hab (h.symm ▸ rfl)⟩
    rcases hxU with h | h
    · exact hxV h
    · exact h hxs
  refine { isPreconnected_univ := ?_, partition_subsingleton := ?_ }
  · rintro U V hU hV - ⟨x, -, hx⟩ ⟨y, -, hy⟩
    have := (inter_mem (hopen U hU ⟨x, hx⟩) (hopen V hV ⟨y, hy⟩))
    obtain ⟨z, hz⟩ := u.nonempty_of_mem this
    exact ⟨z, mem_univ z, hz⟩
  · intro s t hs ht hst hcov
    by_cases hsu : s ∈ u
    · refine Or.inr (key t ht fun htu => ?_)
      obtain ⟨z, hz⟩ := u.nonempty_of_mem (inter_mem hsu htu)
      exact hst.ne_of_mem hz.1 hz.2 rfl
    · exact Or.inl (key s hs hsu)

/-- The carrier has the cardinality of the continuum. -/
theorem mk_carrier : #Carrier = 𝔠 := by
  simp only [Carrier, mk_prod, lift_id, mk_finset_of_infinite, mk_real]
  exact mul_eq_self aleph0_le_continuum

/-- Some `φ` gives an ultrafilter topology with no basis of at most `𝔠` sets. -/
theorem exists_not_weightAtMostContinuum :
    ∃ φ : Set (Set ℝ), ¬ @WeightAtMostContinuum Carrier (ultraTop (ultra φ)) := by
  by_contra h
  push Not at h
  have hB : ∀ φ, ∃ B : Set (Set Carrier),
      @IsTopologicalBasis Carrier (ultraTop (ultra φ)) B ∧ #B ≤ 𝔠 := fun φ => (h φ).out
  choose B hB hBc using hB
  let f : Set (Set ℝ) → {t : Set (Set Carrier) // #t ≤ 𝔠} := fun φ => ⟨B φ, hBc φ⟩
  have hf : Function.Injective f := by
    intro φ ψ hfe
    have hBe : B φ = B ψ := congrArg Subtype.val hfe
    have htop : ultraTop (ultra φ) = ultraTop (ultra ψ) := by
      rw [@IsTopologicalBasis.eq_generateFrom _ (ultraTop (ultra φ)) _ (hB φ),
        @IsTopologicalBasis.eq_generateFrom _ (ultraTop (ultra ψ)) _ (hB ψ), hBe]
    apply ultra_injective
    have key : ∀ (u : Ultrafilter Carrier) (s : Set Carrier),
        s ∈ u ↔ IsOpen[ultraTop u] s ∧ s.Nonempty := fun u s =>
      ⟨fun h => ⟨Or.inl h, u.nonempty_of_mem h⟩, fun ⟨h1, h2⟩ => h1.resolve_right h2.ne_empty⟩
    ext s
    rw [key, key, htop]
  have h1 := mk_le_of_injective hf
  have h2 := mk_bounded_set_le (Set Carrier) 𝔠
  rw [mk_set, mk_carrier,
    max_eq_left (aleph0_le_continuum.trans (cantor 𝔠).le), ← power_mul,
    mul_eq_self aleph0_le_continuum] at h2
  have h3 : #(Set (Set ℝ)) = (2 : Cardinal) ^ ((2 : Cardinal) ^ 𝔠) := by
    rw [mk_set, mk_set, mk_real]
  rw [h3] at h1
  exact absurd (h1.trans h2) (not_le.2 (cantor _))

/-- `TBE-OP-10556` has a positive answer. -/
theorem curated100Frontier10556 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10556 := by
  obtain ⟨φ, hφ⟩ := exists_not_weightAtMostContinuum
  exact ⟨Carrier, ultraTop (ultra φ), biconnectedSpace _, mk_carrier, hφ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10556

end
end _Consolidated_075

-- Source: TbeOp10557.lean
section _Consolidated_076

/-!
# A biconnected, non-sober space containing `βℕ` (TBE-OP-10557)

Let `U = βℕ × 2^ℕ`: a `T₁`, totally disconnected space without isolated points (the Cantor
factor has none). The ultrafilter double space over `U` is then `T₁` and biconnected, and its
open copy of `U` contains a copy of `βℕ`. Its free-ultrafilter copy of `ℕ` is irreducible, since
any two open sets meeting it trace members of one ultrafilter. The closure of that copy is an
irreducible closed set with more than one point, which in a `T₁` space has no generic point, so
the space is not sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10557

open OpenProblems.FrontierMined T1NonLocallyConnectedBiconnected

/-- No point of `βℕ × 2^ℕ` is isolated. -/
theorem not_isOpen_singleton_ultrafilter_prod_cantor (p : Ultrafilter ℕ × (ℕ → Bool)) :
    ¬IsOpen ({p} : Set (Ultrafilter ℕ × (ℕ → Bool))) := by
  intro h
  obtain ⟨u, c⟩ := p
  have hs : Tendsto (fun n : ℕ ↦ (u, Function.update c n (!c n))) atTop (𝓝 (u, c)) := by
    refine tendsto_const_nhds.prodMk_nhds (tendsto_pi_nhds.2 fun i ↦ ?_)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    exact (Function.update_of_ne hn.ne _ _).symm
  obtain ⟨n, hn⟩ := (hs.eventually (h.mem_nhds rfl)).exists
  have := congrArg (fun q : Ultrafilter ℕ × (ℕ → Bool) ↦ q.2 n) hn
  simp at this

/-- TBE-OP-10557: some biconnected space contains a copy of `βℕ` and is not sober. -/
theorem curated100Frontier10557 : Curated100Frontier10557 := by
  have : T1Space (UltrafilterDoubleSpace (Ultrafilter ℕ × (ℕ → Bool))) :=
    UltrafilterDoubleSpace.t1Space
  refine ⟨UltrafilterDoubleSpace (Ultrafilter ℕ × (ℕ → Bool)), inferInstance,
    UltrafilterDoubleSpace.biconnectedSpace not_isOpen_singleton_ultrafilter_prod_cantor,
    ⟨⟨_, UltrafilterDoubleSpace.isOpenEmbedding_base.isEmbedding.comp
      (isEmbedding_prodMkLeft fun _ ↦ false)⟩⟩, fun hsober ↦ ?_⟩
  have hirr : IsIrreducible (range (UltrafilterDoubleSpace.nat :
      ℕ → UltrafilterDoubleSpace (Ultrafilter ℕ × (ℕ → Bool)))) := by
    refine ⟨range_nonempty _, fun u v hu hv ⟨_, ⟨m, rfl⟩, hm⟩ ⟨_, ⟨n, rfl⟩, hn⟩ ↦ ?_⟩
    obtain ⟨k, hku, hkv⟩ := Filter.nonempty_of_mem
      (inter_mem (UltrafilterDoubleSpace.nat_preimage_mem_of_isOpen hu hm)
        (UltrafilterDoubleSpace.nat_preimage_mem_of_isOpen hv hn))
    exact ⟨_, ⟨k, rfl⟩, hku, hkv⟩
  obtain ⟨x, hx⟩ := hsober.toQuasiSober.sober hirr.closure isClosed_closure
  have hx' : closure ({x} : Set _) = _ := hx
  rw [isClosed_singleton.closure_eq] at hx'
  have h0 : UltrafilterDoubleSpace.nat 0 ∈ ({x} : Set _) := hx' ▸ subset_closure ⟨0, rfl⟩
  have h1 : UltrafilterDoubleSpace.nat 1 ∈ ({x} : Set _) := hx' ▸ subset_closure ⟨1, rfl⟩
  exact absurd ((mem_singleton_iff.1 h0).trans (mem_singleton_iff.1 h1).symm) (by simp)

end TopologyByExample.OpenProblems.Solutions.TbeOp10557

end
end _Consolidated_076

-- Source: TbeOp10558.lean
section _Consolidated_077

/-!
# TBE-OP-10558

The reals as a discrete set with two extra points form a
biconnected P-space that is not path connected.

The witness and lemmas are in `TopologyByExample.BiconnectedPSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology
open TopologyByExample.BiconnectedPSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10558

/-- `Curated100Frontier10558` holds: the reals as a discrete set with two extra points form a
biconnected P-space that is not path connected. -/
theorem curated100Frontier10558 : OpenProblems.FrontierMined.Curated100Frontier10558 :=
  ⟨PQ, inferInstance, inferInstance, inferInstance, PQ.not_pathPreconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10558

end
end _Consolidated_077

-- Source: TbeOp10570.lean
section _Consolidated_078

/-!
# A locally connected, totally path disconnected space containing `βℕ` (TBE-OP-10570)

The sum of `βℕ` and `ℕ` in which nonempty open sets are cofinite on `ℕ`
(`TopologyByExample.BetaNatCofiniteNat.Space`) contains `βℕ`, is locally connected and is totally
path disconnected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10570

open TopologyByExample.BetaNatCofiniteNat

/-- TBE-OP-10570 has a positive answer. -/
theorem curated100Frontier10570 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10570 :=
  ⟨Space, inferInstance, containsBetaNat, locallyConnectedSpace, totallyPathDisconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10570

end
end _Consolidated_078

-- Source: TbeOp10572.lean
section _Consolidated_079

/-!
# A contractible metrizable meagre space (TBE-OP-10572)

The space of eventually-zero real sequences, with the topology of the countable product, is a
real topological vector space, hence contractible; it is metrizable, and it is the countable union
of the closed nowhere dense subspaces of sequences supported below a fixed index, so it is meagre
in itself.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10572

/-- TBE-OP-10572: there is a contractible metrizable space that is not of second category. -/
theorem curated100Frontier10572 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10572 :=
  ⟨FiniteSupportSequences, inferInstance, inferInstance, FiniteSupportSequences.metrizableSpace,
    FiniteSupportSequences.not_secondCategory⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10572

end
end _Consolidated_079

-- Source: TbeOp10052.lean
section _Consolidated_080

/-!
# A non-anticompact topological group without nontrivial convergent sequences (TBE-OP-10052)

The Boolean group of finitely supported functions `βℕ → ℤ/2`, with the coarsest topology making the
parity characters continuous
(`TopologyByExample.OpenProblems.Solutions.TbeOp10270.UltrafilterParity`), is a
sequentially discrete topological group that is not anticompact. A sequentially discrete
space has no nontrivial convergent sequence.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Filter Topology Set
attribute [local instance] Classical.propDecidable
open TopologyByExample.OpenProblems.Solutions.TbeOp10270.UltrafilterParity
attribute [local instance] tau

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10052

/-- TBE-OP-10052: a topological group that is not anticompact and has no nontrivial convergent
sequence. -/
theorem curated100Frontier10052 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10052 := by
  refine ⟨Ultrafilter ℕ →₀ ZMod 2, tau, admitsTopologicalGroupStructure, not_anticompactSpace,
    fun ⟨f, x, hinj, hf⟩ ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (sequentiallyDiscreteSpace.eventually_eq_of_tendsto f x hf)
  exact absurd (hinj ((hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm)) (by omega)

end TopologyByExample.OpenProblems.Solutions.TbeOp10052

end
end _Consolidated_080
