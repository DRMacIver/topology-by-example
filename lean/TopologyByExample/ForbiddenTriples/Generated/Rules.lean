/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.ForbiddenTriples.Cardinals
public import TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.ForbiddenTriples.GamesCompact
public import TopologyByExample.ForbiddenTriples.GamesExamples
public import TopologyByExample.ForbiddenTriples.GamesFinite
public import TopologyByExample.ForbiddenTriples.GamesMenger
public import TopologyByExample.ForbiddenTriples.LocalChains
public import TopologyByExample.ForbiddenTriples.LocalCharts
public import TopologyByExample.ForbiddenTriples.LocalOrder
public import TopologyByExample.ForbiddenTriples.LocalPaths
public import TopologyByExample.ForbiddenTriples.LocalSpheres
public import TopologyByExample.ForbiddenTriples.LocalTransitive
public import TopologyByExample.ForbiddenTriples.Orbits
public import TopologyByExample.ForbiddenTriples.Separation
public import TopologyByExample.ForbiddenTriples.SeparationCovers
public import TopologyByExample.ForbiddenTriples.SeparationExhaustion
public import TopologyByExample.ForbiddenTriples.SeparationRadial
public import TopologyByExample.ForbiddenTriples.SeparationSequences
public import TopologyByExample.ForbiddenTriples.SeparationTransitive
public import TopologyByExample.ForbiddenTriples.SeparationUniform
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
public import TopologyByExample.Prelude
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.AnticompactCoherent
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.AuxiliaryStudyTheorems
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BiconnectedSmallNormal
public import TopologyByExample.Theorems.BiconnectedStrong
public import TopologyByExample.Theorems.BiconnectedT0
public import TopologyByExample.Theorems.BinaryCW
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWCompactTheorems
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWLefschetz
public import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.CWTorus
public import TopologyByExample.Theorems.CWWhiteheadContractible
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ClopenExamples
public import TopologyByExample.Theorems.ClopenHSpace
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentBaire
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
public import TopologyByExample.Theorems.CompactBiconnectedObstructions
public import TopologyByExample.Theorems.CompactGroupCcc
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompatibleGroupSeparation
public import TopologyByExample.Theorems.CompleteLocallyConnected
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.CompletelyNormalConnectedScattered
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.ConnectedCardinality
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CountableOpenOrbits
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountablyCompactRegular
public import TopologyByExample.Theorems.CountablyInfinite
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CuratedHundredResolutions
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CuratedPruningPass2
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionLocallyConnectedObstructions
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionT0
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryLandmarks
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormalCountableParacompact
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HereditarilyConnectedDispersion
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HyperconnectedSobriety
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LindelofCharacterBound
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
public import TopologyByExample.Theorems.LocalArcCardinality
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalMoreObstructions
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocallyConnectedZeroDimensional
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricSigmaBasis
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NagataSmirnov
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NoetherianParacompact
public import TopologyByExample.Theorems.NoetherianValues
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.NotT1BiconnectedNoDispersion
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenOrbitDomain
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderHSpace
public import TopologyByExample.Theorems.OrderSeqCompact
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalPerfectNormality
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParacompactScattered
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathClasses
public import TopologyByExample.Theorems.PathDispersionUltraconnected
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PathlessDegreeZero
public import TopologyByExample.Theorems.PathlessHomology
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCompactDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerContinuum
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PropertyCombinations
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.PseudocompactCovers
public import TopologyByExample.Theorems.PunctiformActions
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealEmbeddings
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.SampleTrivialResolutions
public import TopologyByExample.Theorems.ScatteredObstructions
public import TopologyByExample.Theorems.ScatteredStudyObstructions
public import TopologyByExample.Theorems.ScatteredZeroDimensional
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SequentiallyDiscretePSpace
public import TopologyByExample.Theorems.SharpOrbits
public import TopologyByExample.Theorems.SigmaCompactZeroDimensional
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.T1BiconnectedTPD
public import TopologyByExample.Theorems.TorsionOrbits
public import TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch3Theorems
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TriageBatch7Theorems
public import TopologyByExample.Theorems.TriageBatch9Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedBiconnected
public import TopologyByExample.Theorems.UltraconnectedDispersion
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeakConvergence
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WellFilteredKC
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Implications used in the triple proofs

Generated by `notes/forbidden-triples/generate.py`. Edit the input and regenerate.

The generator was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

-- The generator spells out every property and retains uniform template binders.
set_option linter.style.longLine false
set_option linter.style.whitespace false
set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.style.nameCheck false
set_option maxRecDepth 10000

universe u

open Set Filter Topology Cardinal

namespace TopologyByExample.ForbiddenTriples

/-- Application of `stonean-implies-extremally-disconnected`. -/
@[nolint unusedArguments]
theorem imp0001 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    ExtremallyDisconnected X :=
    TopologyByExample.PropertyCombinations.Stonean.toExtremallyDisconnected h1

/-- Application of `stonean-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0002 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.Stonean.toT2 h1

/-- Application of `extremally-disconnected-t2-implies-sequentially-discrete`. -/
@[nolint unusedArguments]
theorem imp0003 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected

/-- Application of `sequentially-discrete-implies-totally-path-disconnected`. -/
@[nolint unusedArguments]
theorem imp0004 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace

/-- Application of `weakly-locally-simply-connected-implies-open-path-components`. -/
@[nolint unusedArguments]
theorem imp0005 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.LocalHomotopy.paths_of_weak h1

/-- Application of `stonean-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0006 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    CompactSpace X :=
    TopologyByExample.PropertyCombinations.Stonean.toCompact h1

/-- Application of `discrete-compact-implies-finite`. -/
@[nolint unusedArguments]
theorem imp0007 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [CompactSpace X] :
    Finite X :=
    finite_of_compact_of_discrete

/-- Application of `topological-manifold-with-boundary-implies-locally-n-euclidean-half-space`. -/
@[nolint unusedArguments]
theorem imp0008 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.dimension h1

/-- Application of `locally-n-euclidean-half-space-implies-locally-euclidean-half-space`. -/
@[nolint unusedArguments]
theorem imp0009 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) :
    TopologyByExample.LocalModels.Variable true X :=
    TopologyByExample.LocalModels.Fixed.variable h1

/-- Application of `locally-contractible-implies-locally-simply-connected`. -/
@[nolint unusedArguments]
theorem imp0010 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    TopologyByExample.LocalHomotopy.simple_of_local h1

/-- Application of `locally-simply-connected-implies-lc-one`. -/
@[nolint unusedArguments]
theorem imp0011 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalSimple (X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    TopologyByExample.LocalHomotopy.one_of_simple h1

/-- Application of `lc-one-implies-locally-path-connected`. -/
@[nolint unusedArguments]
theorem imp0012 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) :
    LocallyPathConnectedSpace X :=
    TopologyByExample.LocalHomotopy.local_of_one h1

/-- Application of `topological-manifold-with-boundary-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0013 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    T2Space X :=
    TopologyByExample.LocalModels.hausdorff h1

/-- Application of `hausdorff-locally-path-connected-implies-locally-arc-connected`. -/
@[nolint unusedArguments]
theorem imp0014 (X : Type u) [TopologicalSpace X] [T2Space X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    TopologyByExample.locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

/-- Application of `topological-manifold-with-boundary-implies-second-countable`. -/
@[nolint unusedArguments]
theorem imp0015 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    SecondCountableTopology X :=
    TopologyByExample.LocalModels.countable_base h1

/-- Application of `second-countable-implies-first-countable`. -/
@[nolint unusedArguments]
theorem imp0016 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    FirstCountableTopology X :=
    inferInstance

/-- Application of `second-countable-implies-lindelof`. -/
@[nolint unusedArguments]
theorem imp0017 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
    inferInstance

/-- Application of `first-countable-lindelof-cardinality`. -/
@[nolint unusedArguments]
theorem imp0018 (X : Type u) [TopologicalSpace X] [T2Space X] [FirstCountableTopology X] [LindelofSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof

/-- Application of `cardinality-at-most-c-not-less-implies-cardinality-c`. -/
@[nolint unusedArguments]
theorem imp0019 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    Cardinal.mk X = Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2

/-- Application of `locally-arc-connected-less-than-continuum-implies-discrete`. -/
@[nolint unusedArguments]
theorem imp0020 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_cardinalityLessThanContinuum h2

/-- Application of `discrete-implies-slh`. -/
@[nolint unusedArguments]
theorem imp0021 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.discrete_slh

/-- Application of `locally-path-connected-implies-locally-connected`. -/
@[nolint unusedArguments]
theorem imp0022 (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    LocallyConnectedSpace X :=
    inferInstance

/-- Application of `t2-weakly-locally-compact-implies-regular`. -/
@[nolint unusedArguments]
theorem imp0023 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance

/-- Application of `fixed-point-property-implies-t0`. -/
@[nolint unusedArguments]
theorem imp0024 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    T0Space X :=
    TopologyByExample.fixedPointProperty_t0Space

/-- Application of `second-countable-implies-sigma-locally-finite-base`. -/
@[nolint unusedArguments]
theorem imp0025 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    inferInstance

/-- Application of `regular-t0-sigma-locally-finite-base-implies-metrizable`. -/
@[nolint unusedArguments]
theorem imp0026 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T0Space X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_sigmaLocallyFiniteBase

/-- Application of `metrizable-weakly-locally-compact-implies-completely-metrizable`. -/
@[nolint unusedArguments]
theorem imp0027 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace

/-- Application of `second-countable-implies-separable`. -/
@[nolint unusedArguments]
theorem imp0028 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologicalSpace.SeparableSpace X :=
    inferInstance

/-- Application of `regular-weakly-locally-compact-implies-locally-compact`. -/
@[nolint unusedArguments]
theorem imp0029 (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_regularSpace_of_weaklyLocallyCompactSpace

/-- Application of `polish-locally-compact-locally-connected-noncompact-implies-not-fpp`. -/
@[nolint unusedArguments]
theorem imp0030 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [LocallyCompactSpace X] [LocallyConnectedSpace X] (h5 : ¬(CompactSpace X)) :
    ¬(TopologyByExample.FixedPointProperty X) :=
    TopologyByExample.PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact h5

/-- Application of `t2-cardinality-less-than-c-implies-totally-path-disconnected`. -/
@[nolint unusedArguments]
theorem imp0031 (X : Type u) [TopologicalSpace X] [T2Space X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_mk_lt_continuum h2

/-- Application of `totally-path-disconnected-implies-abelian-fundamental-group`. -/
@[nolint unusedArguments]
theorem imp0032 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.abelianFundamentalGroupSpace

/-- Application of `totally-path-disconnected-implies-aspherical`. -/
@[nolint unusedArguments]
theorem imp0033 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.asphericalSpace

/-- Application of `totally-path-disconnected-implies-finite-fundamental-group`. -/
@[nolint unusedArguments]
theorem imp0034 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.FiniteFundamentalGroupSpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.finiteFundamentalGroupSpace

/-- Application of `finite-fundamental-group-implies-finitely-generated-fundamental-group`. -/
@[nolint unusedArguments]
theorem imp0035 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteFundamentalGroupSpace X] :
    TopologyByExample.FinitelyGeneratedFundamentalGroupSpace X :=
    TopologyByExample.CWComplexes.finiteFundamentalGroup_finitelyGeneratedFundamentalGroup

/-- Application of `totally-path-disconnected-implies-semilocally-simply-connected`. -/
@[nolint unusedArguments]
theorem imp0036 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_disconnected

/-- Application of `totally-path-disconnected-implies-torsion-free-fundamental-group`. -/
@[nolint unusedArguments]
theorem imp0037 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.TorsionFreeFundamentalGroupSpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.torsionFreeFundamentalGroupSpace

/-- Application of `totally-path-disconnected-implies-torsion-free-homology`. -/
@[nolint unusedArguments]
theorem imp0038 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.TorsionFreeHomologySpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.torsionFreeHomologySpace

/-- Application of `totally-path-disconnected-implies-trivial-first-homology`. -/
@[nolint unusedArguments]
theorem imp0039 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
    TopologyByExample.TotallyPathDisconnectedSpace.trivialFirstHomologySpace

/-- Application of `regular-hausdorff-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0040 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.RegularHausdorff.toT2 h1

/-- Application of `strategically-menger-implies-menger`. -/
@[nolint unusedArguments]
theorem imp0041 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1

/-- Application of `menger-implies-lindelof`. -/
@[nolint unusedArguments]
theorem imp0042 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) :
    LindelofSpace X :=
    TopologyByExample.CoverGames.menger_lindelof h1

/-- Application of `metrizable-implies-perfectly-normal`. -/
@[nolint unusedArguments]
theorem imp0043 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    PerfectlyNormalSpace X :=
    inferInstance

/-- Application of `lindelof-perfectly-normal-implies-hereditarily-lindelof`. -/
@[nolint unusedArguments]
theorem imp0044 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace

/-- Application of `metrizable-implies-regular`. -/
@[nolint unusedArguments]
theorem imp0045 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
    inferInstance

/-- Application of `metrizable-implies-pseudometrizable`. -/
@[nolint unusedArguments]
theorem imp0046 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    inferInstance

/-- Application of `sigma-space-implies-regular-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0047 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Sigma.regularHausdorff h1

/-- Application of `regular-hausdorff-implies-regular`. -/
@[nolint unusedArguments]
theorem imp0048 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) :
    RegularSpace X :=
    TopologyByExample.PropertyCombinations.RegularHausdorff.toRegular h1

/-- Application of `spectral-implies-sober`. -/
@[nolint unusedArguments]
theorem imp0049 (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.Spectral.sober

/-- Application of `sober-implies-t0`. -/
@[nolint unusedArguments]
theorem imp0050 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    T0Space X :=
    inferInstance

/-- Application of `spectral-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0051 (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    CompactSpace X :=
    TopologyByExample.Spectral.compact

/-- Application of `compact-implies-countably-compact`. -/
@[nolint unusedArguments]
theorem imp0052 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance

/-- Application of `sigma-space-implies-sigma-locally-finite-network`. -/
@[nolint unusedArguments]
theorem imp0053 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.Networks.Sigma.network h1

/-- Application of `countably-compact-sigma-locally-finite-network-implies-countable-network`. -/
@[nolint unusedArguments]
theorem imp0054 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_countablyCompact

/-- Application of `separable-compression-implies-submetrizable`. -/
@[nolint unusedArguments]
theorem imp0055 (X : Type u) [TopologicalSpace X] [TopologyByExample.SeparableCompression X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.SeparableCompression.submetrizable

/-- Application of `submetrizable-countably-compact-implies-metrizable`. -/
@[nolint unusedArguments]
theorem imp0056 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [CountablyCompactSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace

/-- Application of `locally-connected-totally-disconnected-implies-discrete`. -/
@[nolint unusedArguments]
theorem imp0057 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyConnectedSpace

/-- Application of `kc-square-implies-kc`. -/
@[nolint unusedArguments]
theorem imp0058 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSquare X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kcSpace_of_kcSquare

/-- Application of `kc-space-implies-weak-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0059 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.WeakHausdorffSpace X :=
    TopologyByExample.weakHausdorff_of_kc

/-- Application of `completely-metrizable-implies-metrizable`. -/
@[nolint unusedArguments]
theorem imp0060 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_isCompletelyMetrizableSpace

/-- Application of `metrizable-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0061 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    T2Space X :=
    inferInstance

/-- Application of `metrizable-implies-first-countable`. -/
@[nolint unusedArguments]
theorem imp0062 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    FirstCountableTopology X :=
    inferInstance

/-- Application of `at-most-c-implies-less-than-2-to-c`. -/
@[nolint unusedArguments]
theorem imp0063 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    TopologyByExample.ltPowerContinuum_of_le_continuum h1

/-- Application of `countable-chain-condition-implies-weakly-lindelof`. -/
@[nolint unusedArguments]
theorem imp0064 (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeaklyLindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.of_ccc h1

/-- Application of `weakly-lindelof-sigma-locally-finite-base-implies-second-countable`. -/
@[nolint unusedArguments]
theorem imp0065 (X : Type u) [TopologicalSpace X] [TopologyByExample.WeaklyLindelofSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
    TopologyByExample.WeaklyLindelofSpace.second_countable

/-- Application of `symmetrizable-implies-weakly-first-countable`. -/
@[nolint unusedArguments]
theorem imp0066 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.RadialMore.Weak X :=
    TopologyByExample.RadialMore.weak_symm

/-- Application of `weakly-first-countable-implies-sequential`. -/
@[nolint unusedArguments]
theorem imp0067 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Weak X] :
    SequentialSpace X :=
    TopologyByExample.RadialMore.sequential

/-- Application of `sequential-implies-pseudoradial`. -/
@[nolint unusedArguments]
theorem imp0068 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.RadialMore.Pseudo X :=
    TopologyByExample.RadialMore.pseudo_seq

/-- Application of `sequential-implies-countable-tightness`. -/
@[nolint unusedArguments]
theorem imp0069 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.sequential_countablyTight

/-- Application of `radial-countable-tightness-implies-frechet-urysohn`. -/
@[nolint unusedArguments]
theorem imp0070 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [TopologyByExample.CountablyTightSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.radial_countablyTight_frechetUrysohn

/-- Application of `symmetrizable-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0071 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    T1Space X :=
    TopologyByExample.Develop.t1

/-- Application of `almost-discrete-t1-implies-strongly-kc`. -/
@[nolint unusedArguments]
theorem imp0072 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [T1Space X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_almostDiscrete_t1

/-- Application of `strongly-kc-implies-kc-space`. -/
@[nolint unusedArguments]
theorem imp0073 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyKCSpace X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kc_of_stronglyKC

/-- Application of `kc-implies-unique-sequential-limits`. -/
@[nolint unusedArguments]
theorem imp0074 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace

/-- Application of `t1-first-countable-almost-discrete-implies-completely-metrizable`. -/
@[nolint unusedArguments]
theorem imp0075 (X : Type u) [TopologicalSpace X] [T1Space X] [FirstCountableTopology X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_almostDiscreteSpace

/-- Application of `k-omega-1-space-k1-hausdorff-implies-k-omega-3-space`. -/
@[nolint unusedArguments]
theorem imp0076 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.CompactTests.KOmega true X :=
    TopologyByExample.CompactTests.omega_strong h1

/-- Application of `normal-hausdorff-implies-normal`. -/
@[nolint unusedArguments]
theorem imp0077 (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) :
    NormalSpace X :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.toNormal h1

/-- Application of `unique-sequential-limits-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0078 (X : Type u) [TopologicalSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    T1Space X :=
    TopologyByExample.t1Space_of_uniqueSequentialLimitsSpace

/-- Application of `t1-implies-r0`. -/
@[nolint unusedArguments]
theorem imp0079 (X : Type u) [TopologicalSpace X] [T1Space X] :
    R0Space X :=
    TopologyByExample.r0Space_of_t1Space

/-- Application of `normal-r0-implies-completely-regular`. -/
@[nolint unusedArguments]
theorem imp0080 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance

/-- Application of `completely-regular-implies-regular`. -/
@[nolint unusedArguments]
theorem imp0081 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance

/-- Application of `regular-implies-semiregular`. -/
@[nolint unusedArguments]
theorem imp0082 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.SemiregularSpace X :=
    inferInstance

/-- Application of `sigma-compact-implies-lindelof`. -/
@[nolint unusedArguments]
theorem imp0083 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance

/-- Application of `zero-dimensional-lindelof-implies-ultraparacompact`. -/
@[nolint unusedArguments]
theorem imp0084 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.ultra_of_zero_lindelof

/-- Application of `alexandrov-implies-first-countable`. -/
@[nolint unusedArguments]
theorem imp0085 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    FirstCountableTopology X :=
    inferInstance

/-- Application of `alexandrov-implies-locally-path-connected`. -/
@[nolint unusedArguments]
theorem imp0086 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyPathConnectedSpace X :=
    inferInstance

/-- Application of `first-countable-locally-connected-t1-biconnected-implies-subsingleton`. -/
@[nolint unusedArguments]
theorem imp0087 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [LocallyConnectedSpace X] [T1Space X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_firstCountable_locallyConnected_t1_biconnected

/-- Application of `construction_induced.subsingleton-characterisation.hemicompact.True`. -/
@[nolint unusedArguments]
theorem imp0088 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactTests.Hemicompact X := by
  have s1 : TopologyByExample.CompactTests.Hemicompact Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → WeaklyLocallyCompactSpace Empty := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Empty)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Empty := (i_2 v_discrete)
    have i_3 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_3 v_subsingleton)
    have i_4 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_4 v_finite)
    have i_5 : (CompactSpace Empty) → SigmaCompactSpace Empty := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Empty)
    have v_sigma_compact : SigmaCompactSpace Empty := (i_5 v_compact)
    have i_6 : (WeaklyLocallyCompactSpace Empty) → (SigmaCompactSpace Empty) → TopologyByExample.CompactTests.Hemicompact Empty := by
      intro h1 h2
      exact (TopologyByExample.CompactTests.weak_sigma_hemi : TopologyByExample.CompactTests.Hemicompact Empty)
    have v_hemicompact : TopologyByExample.CompactTests.Hemicompact Empty := (i_6 v_weakly_locally_compact v_sigma_compact)
    exact v_hemicompact
  have s2 : TopologyByExample.CompactTests.Hemicompact Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → WeaklyLocallyCompactSpace Unit := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Unit)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Unit := (i_2 v_compact)
    have i_3 : (CompactSpace Unit) → SigmaCompactSpace Unit := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Unit)
    have v_sigma_compact : SigmaCompactSpace Unit := (i_3 v_compact)
    have i_4 : (WeaklyLocallyCompactSpace Unit) → (SigmaCompactSpace Unit) → TopologyByExample.CompactTests.Hemicompact Unit := by
      intro h1 h2
      exact (TopologyByExample.CompactTests.weak_sigma_hemi : TopologyByExample.CompactTests.Hemicompact Unit)
    have v_hemicompact : TopologyByExample.CompactTests.Hemicompact Unit := (i_4 v_weakly_locally_compact v_sigma_compact)
    exact v_hemicompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CompactTests.hemi_iff h.some).2 s1
  · exact (TopologyByExample.CompactTests.hemi_iff h.some).2 s2

/-- Application of `markov-k-rothberger-implies-strategically-k-rothberger`. -/
@[nolint unusedArguments]
theorem imp0089 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CoverGames.Wins .compact .one .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1

/-- Application of `strategically-k-rothberger-implies-k-rothberger`. -/
@[nolint unusedArguments]
theorem imp0090 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1

/-- Application of `k-rothberger-implies-k-menger`. -/
@[nolint unusedArguments]
theorem imp0091 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- Application of `omega-menger-implies-omega-lindelof`. -/
@[nolint unusedArguments]
theorem imp0092 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    TopologyByExample.CoverGames.Wins.countable h1

/-- Application of `ultraconnected-dispersion-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0093 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasDispersionPoint X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_ultraconnectedSpace_of_hasDispersionPoint

/-- Application of `compact-implies-sigma-compact`. -/
@[nolint unusedArguments]
theorem imp0094 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
    inferInstance

/-- Application of `alexandrov-implies-locally-compact`. -/
@[nolint unusedArguments]
theorem imp0095 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyCompactSpace X :=
    inferInstance

/-- Application of `locally-compact-implies-weakly-locally-compact`. -/
@[nolint unusedArguments]
theorem imp0096 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_locallyCompactSpace

/-- Application of `weakly-locally-compact-sigma-compact-implies-hemicompact`. -/
@[nolint unusedArguments]
theorem imp0097 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CompactTests.weak_sigma_hemi

/-- Application of `not-t1-biconnected-not-dispersion-implies-finite`. -/
@[nolint unusedArguments]
theorem imp0098 (X : Type u) [TopologicalSpace X] (h1 : ¬(T1Space X)) [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) :
    Finite X :=
    TopologyByExample.finite_of_not_t1_biconnected_not_dispersion h1 h3

/-- Application of `finite-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0099 (X : Type u) [TopologicalSpace X] [Finite X] :
    CompactSpace X :=
    Finite.compactSpace

/-- Application of `ultraconnected-biconnected-not-dispersion-implies-finite`. -/
@[nolint unusedArguments]
theorem imp0100 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) :
    Finite X :=
    TopologyByExample.finite_of_ultraconnected_biconnected_not_dispersion h3

/-- Application of `finite-implies-alexandrov`. -/
@[nolint unusedArguments]
theorem imp0101 (X : Type u) [TopologicalSpace X] [Finite X] :
    AlexandrovDiscrete X :=
    Finite.toAlexandrovDiscrete

/-- Application of `compact-implies-weakly-locally-compact`. -/
@[nolint unusedArguments]
theorem imp0102 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance

/-- Application of `normal-hausdorff-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0103 (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.toT2 h1

/-- Application of `t2-implies-r1`. -/
@[nolint unusedArguments]
theorem imp0104 (X : Type u) [TopologicalSpace X] [T2Space X] :
    R1Space X :=
    inferInstance

/-- Application of `r1-implies-r0`. -/
@[nolint unusedArguments]
theorem imp0105 (X : Type u) [TopologicalSpace X] [R1Space X] :
    R0Space X :=
    inferInstance

/-- Application of `completely-regular-strongly-zero-dimensional-implies-zero-dimensional`. -/
@[nolint unusedArguments]
theorem imp0106 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensional_of_completelyRegular_strong

/-- Application of `t2-implies-sober`. -/
@[nolint unusedArguments]
theorem imp0107 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_t2Space

/-- Application of `zero-dimensional-t0-implies-totally-separated`. -/
@[nolint unusedArguments]
theorem imp0108 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] :
    TotallySeparatedSpace X :=
    inferInstance

/-- Application of `totally-path-disconnected-path-connected-implies-subsingleton`. -/
@[nolint unusedArguments]
theorem imp0109 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.TotallyPathDisconnectedSpace.subsingleton

/-- Application of `construction_induced.subsingleton-characterisation.hereditarily-connected.True`. -/
@[nolint unusedArguments]
theorem imp0110 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HereditarilyConnectedSpace X := by
  have s1 : TopologyByExample.HereditarilyConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → PreirreducibleSpace Empty := by
      intro h1
      exact (TopologyByExample.preirreducibleSpace_of_indiscreteTopology : PreirreducibleSpace Empty)
    have v_hyperconnected : PreirreducibleSpace Empty := (i_2 v_indiscrete)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_3 v_cw_complex)
    have i_4 : (PerfectlyNormalSpace Empty) → CompletelyNormalSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Empty)
    have v_completely_normal : CompletelyNormalSpace Empty := (i_4 v_perfectly_normal)
    have i_5 : (PreirreducibleSpace Empty) → (CompletelyNormalSpace Empty) → TopologyByExample.HereditarilyConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace : TopologyByExample.HereditarilyConnectedSpace Empty)
    have v_hereditarily_connected : TopologyByExample.HereditarilyConnectedSpace Empty := (i_5 v_hyperconnected v_completely_normal)
    exact v_hereditarily_connected
  have s2 : TopologyByExample.HereditarilyConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → PreirreducibleSpace Unit := by
      intro h1
      exact (TopologyByExample.preirreducibleSpace_of_indiscreteTopology : PreirreducibleSpace Unit)
    have v_hyperconnected : PreirreducibleSpace Unit := (i_2 v_indiscrete)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_3 v_cw_complex)
    have i_4 : (PerfectlyNormalSpace Unit) → CompletelyNormalSpace Unit := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Unit)
    have v_completely_normal : CompletelyNormalSpace Unit := (i_4 v_perfectly_normal)
    have i_5 : (PreirreducibleSpace Unit) → (CompletelyNormalSpace Unit) → TopologyByExample.HereditarilyConnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace : TopologyByExample.HereditarilyConnectedSpace Unit)
    have v_hereditarily_connected : TopologyByExample.HereditarilyConnectedSpace Unit := (i_5 v_hyperconnected v_completely_normal)
    exact v_hereditarily_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hereditarilyConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hereditarilyConnectedSpace_iff h.some).2 s2

/-- Application of `countable-sets-closed-implies-strongly-kc`. -/
@[nolint unusedArguments]
theorem imp0111 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_countableSetsClosed

/-- Application of `frechet-urysohn-implies-sequential`. -/
@[nolint unusedArguments]
theorem imp0112 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance

/-- Application of `discrete-implies-linearly-orderable`. -/
@[nolint unusedArguments]
theorem imp0113 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.discrete_linearlyOrderable

/-- Application of `linearly-orderable-implies-locally-orderable`. -/
@[nolint unusedArguments]
theorem imp0114 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.LocallyOrderableSpace X :=
    TopologyByExample.LocallyOrderableSpace.of_orderable h1

/-- Application of `discrete-implies-completely-metrizable`. -/
@[nolint unusedArguments]
theorem imp0115 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology

/-- Application of `discrete-implies-locally-connected`. -/
@[nolint unusedArguments]
theorem imp0116 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    LocallyConnectedSpace X :=
    inferInstance

/-- Application of `completely-metrizable-locally-connected-implies-locally-path-connected`. -/
@[nolint unusedArguments]
theorem imp0117 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected

/-- Application of `moore-space-implies-regular-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0118 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Moore X] :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Develop.regular

/-- Application of `markov-k-menger-implies-strategically-k-menger`. -/
@[nolint unusedArguments]
theorem imp0119 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1

/-- Application of `strategically-k-menger-implies-k-menger`. -/
@[nolint unusedArguments]
theorem imp0120 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .history X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1

/-- Application of `k-menger-implies-k-lindelof`. -/
@[nolint unusedArguments]
theorem imp0121 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    TopologyByExample.CoverGames.Wins.countable h1

/-- Application of `regular-lindelof-implies-normal`. -/
@[nolint unusedArguments]
theorem imp0122 (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    NormalSpace X :=
    inferInstance

/-- Application of `regular-lindelof-implies-paracompact`. -/
@[nolint unusedArguments]
theorem imp0123 (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_regularSpace_of_lindelofSpace

/-- Application of `normal-paracompact-implies-fully-t4`. -/
@[nolint unusedArguments]
theorem imp0124 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace

/-- Application of `fully-t4-implies-strongly-collectionwise-normal`. -/
@[nolint unusedArguments]
theorem imp0125 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    TopologyByExample.strongCollectionwise_of_fullyT4

/-- Application of `strongly-collectionwise-normal-implies-collectionwise-normal`. -/
@[nolint unusedArguments]
theorem imp0126 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyCollectionwiseNormalSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    TopologyByExample.collectionwise_of_strongCollectionwise

/-- Application of `t2-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0127 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance

/-- Application of `moore-space-implies-developable`. -/
@[nolint unusedArguments]
theorem imp0128 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Moore X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.developable

/-- Application of `collectionwise-normal-t1-developable-implies-metrizable`. -/
@[nolint unusedArguments]
theorem imp0129 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] [T1Space X] [TopologyByExample.Develop.Developable X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizable_of_collectionwise_developable

/-- Application of `developable-implies-first-countable`. -/
@[nolint unusedArguments]
theorem imp0130 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] :
    FirstCountableTopology X :=
    TopologyByExample.Develop.first

/-- Application of `first-countable-hemicompact-implies-weakly-locally-compact`. -/
@[nolint unusedArguments]
theorem imp0131 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.CompactTests.Hemicompact X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.CompactTests.first_hemi

/-- Application of `stone-space-implies-totally-disconnected`. -/
@[nolint unusedArguments]
theorem imp0132 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TotallyDisconnectedSpace X :=
    TopologyByExample.PropertyCombinations.StoneSpace.toTotallyDisconnected h1

/-- Application of `discrete-implies-extremally-disconnected`. -/
@[nolint unusedArguments]
theorem imp0133 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ExtremallyDisconnected X :=
    inferInstance

/-- Application of `extremally-disconnected-implies-basically-disconnected`. -/
@[nolint unusedArguments]
theorem imp0134 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.extremallyDisconnected_basicallyDisconnected

/-- Application of `basically-disconnected-implies-cozero-complemented`. -/
@[nolint unusedArguments]
theorem imp0135 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.basicallyDisconnected_cozeroComplemented

/-- Application of `dowker-implies-normal-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0136 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.DowkerSpace (X)) :
    NormalSpace X ∧ T2Space X :=
    TopologyByExample.DowkerSpace.normal h1

/-- Application of `ultranormal-implies-normal`. -/
@[nolint unusedArguments]
theorem imp0137 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    NormalSpace X :=
    TopologyByExample.normal_of_ultranormal

/-- Application of `strongly-connected-implies-pseudocompact`. -/
@[nolint unusedArguments]
theorem imp0138 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.PseudocompactSpace X :=
    inferInstance

/-- Application of `normal-pseudocompact-implies-limit-point-compact`. -/
@[nolint unusedArguments]
theorem imp0139 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.PseudocompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_normalSpace_of_pseudocompactSpace

/-- Application of `limit-point-compact-implies-countable-extent`. -/
@[nolint unusedArguments]
theorem imp0140 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_limitPointCompact h1

/-- Application of `closed-discrete-continuum-implies-not-countable-extent`. -/
@[nolint unusedArguments]
theorem imp0141 (X : Type u) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.not_countableExtent_of_exists_closed_discrete_continuum_le h1

/-- Application of `zero-set-f-space-implies-f-space`. -/
@[nolint unusedArguments]
theorem imp0142 (X : Type u) [TopologicalSpace X] [TopologyByExample.ZeroSetFSpace X] :
    TopologyByExample.FSpace X :=
    TopologyByExample.zeroSetF_fSpace

/-- Application of `f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence`. -/
@[nolint unusedArguments]
theorem imp0143 (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] [CompletelyRegularSpace X] [T2Space X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence

/-- Application of `not-has-nontrivial-convergent-sequence-implies-alpha-1`. -/
@[nolint unusedArguments]
theorem imp0144 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.Alpha.of_no_sequence h1

/-- Application of `alpha-1-implies-alpha-1-5`. -/
@[nolint unusedArguments]
theorem imp0145 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .one X) :
    TopologyByExample.Alpha.Space .half X :=
    TopologyByExample.Alpha.one_half h1

/-- Application of `alpha-1-5-implies-alpha-2`. -/
@[nolint unusedArguments]
theorem imp0146 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .half X) :
    TopologyByExample.Alpha.Space .two X :=
    TopologyByExample.Alpha.half_two h1

/-- Application of `alpha-2-implies-alpha-3`. -/
@[nolint unusedArguments]
theorem imp0147 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .two X) :
    TopologyByExample.Alpha.Space .three X :=
    TopologyByExample.Alpha.two_three h1

/-- Application of `alpha-3-implies-alpha-4`. -/
@[nolint unusedArguments]
theorem imp0148 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .three X) :
    TopologyByExample.Alpha.Space .four X :=
    TopologyByExample.Alpha.three_four h1

/-- Application of `punctiform-implies-totally-path-disconnected`. -/
@[nolint unusedArguments]
theorem imp0149 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.PolishSpaces.punctiform_totallyPathDisconnected

/-- Application of `discrete-implies-cw-complex`. -/
@[nolint unusedArguments]
theorem imp0150 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CWComplexSpace X :=
    TopologyByExample.CWComplexes.discrete_cwComplexSpace

/-- Application of `cw-complex-implies-perfectly-normal`. -/
@[nolint unusedArguments]
theorem imp0151 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.CWComplexes.cw_perfectlyNormal

/-- Application of `linearly-orderable-perfectly-normal-implies-first-countable`. -/
@[nolint unusedArguments]
theorem imp0152 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_linearlyOrderable_perfectlyNormal h2

/-- Application of `first-countable-implies-alpha-1`. -/
@[nolint unusedArguments]
theorem imp0153 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.Alpha.firstCountable

/-- Application of `k-omega-3-space-implies-k-omega-1-space`. -/
@[nolint unusedArguments]
theorem imp0154 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CompactTests.KOmega false X :=
    TopologyByExample.CompactTests.omega_weaken h1

/-- Application of `k-omega-1-space-t1-implies-hemicompact`. -/
@[nolint unusedArguments]
theorem imp0155 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [T1Space X] :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CompactTests.omega_hemi h1

/-- Application of `hemicompact-implies-sigma-compact`. -/
@[nolint unusedArguments]
theorem imp0156 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    SigmaCompactSpace X :=
    TopologyByExample.CompactTests.hemi_sigma

/-- Application of `dispersion-point-implies-biconnected`. -/
@[nolint unusedArguments]
theorem imp0157 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance

/-- Application of `sigma-compact-t2-normal-biconnected-implies-subsingleton`. -/
@[nolint unusedArguments]
theorem imp0158 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [T2Space X] [NormalSpace X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_sigmaCompactSpace_of_t2Space_of_normalSpace_of_biconnectedSpace

/-- Application of `construction_induced.subsingleton-characterisation.alpha-2.True`. -/
@[nolint unusedArguments]
theorem imp0159 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.Alpha.Space .two X := by
  have s1 : TopologyByExample.Alpha.Space .two Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → TopologyByExample.Alpha.Space .one Empty := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Empty)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Empty := (i_3 v_first_countable)
    have i_4 : (TopologyByExample.Alpha.Space .one Empty) → TopologyByExample.Alpha.Space .half Empty := by
      intro h1
      exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half Empty)
    have v_alpha_1_5 : TopologyByExample.Alpha.Space .half Empty := (i_4 v_alpha_1)
    have i_5 : (TopologyByExample.Alpha.Space .half Empty) → TopologyByExample.Alpha.Space .two Empty := by
      intro h1
      exact (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two Empty)
    have v_alpha_2 : TopologyByExample.Alpha.Space .two Empty := (i_5 v_alpha_1_5)
    exact v_alpha_2
  have s2 : TopologyByExample.Alpha.Space .two Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → TopologyByExample.Alpha.Space .one Unit := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Unit)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Unit := (i_3 v_first_countable)
    have i_4 : (TopologyByExample.Alpha.Space .one Unit) → TopologyByExample.Alpha.Space .half Unit := by
      intro h1
      exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half Unit)
    have v_alpha_1_5 : TopologyByExample.Alpha.Space .half Unit := (i_4 v_alpha_1)
    have i_5 : (TopologyByExample.Alpha.Space .half Unit) → TopologyByExample.Alpha.Space .two Unit := by
      intro h1
      exact (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two Unit)
    have v_alpha_2 : TopologyByExample.Alpha.Space .two Unit := (i_5 v_alpha_1_5)
    exact v_alpha_2
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s1
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s2

/-- Application of `weakly-locally-contractible-implies-semilocally-contractible`. -/
@[nolint unusedArguments]
theorem imp0160 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.LocalHomotopy.SemiContractible (X) :=
    TopologyByExample.LocalHomotopy.semi_of_weak h1

/-- Application of `totally-disconnected-implies-totally-path-disconnected`. -/
@[nolint unusedArguments]
theorem imp0161 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    inferInstance

/-- Application of `discrete-implies-metrizable`. -/
@[nolint unusedArguments]
theorem imp0162 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance

/-- Application of `cw-complex-implies-locally-connected`. -/
@[nolint unusedArguments]
theorem imp0163 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_locallyConnected

/-- Application of `cw-complex-implies-paracompact`. -/
@[nolint unusedArguments]
theorem imp0164 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    ParacompactSpace X :=
    TopologyByExample.CWComplexes.cw_paracompact

/-- Application of `cw-complex-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0165 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    T2Space X :=
    TopologyByExample.CWComplexes.cw_t2

/-- Application of `paracompact-t2-implies-normal`. -/
@[nolint unusedArguments]
theorem imp0166 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space

/-- Application of `perfectly-normal-implies-r0`. -/
@[nolint unusedArguments]
theorem imp0167 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace

/-- Application of `ultranormal-implies-strongly-zero-dimensional`. -/
@[nolint unusedArguments]
theorem imp0168 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    TopologyByExample.strong_of_ultranormal

/-- Application of `locally-connected-zero-dimensional-implies-alexandrov`. -/
@[nolint unusedArguments]
theorem imp0169 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_locallyConnectedSpace

/-- Application of `discrete-implies-fully-t4`. -/
@[nolint unusedArguments]
theorem imp0170 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.FullyT4Space X :=
    inferInstance

/-- Application of `collectionwise-normal-implies-collectionwise-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0171 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    TopologyByExample.collectionwiseHausdorff_of_collectionwise

/-- Application of `construction_induced.subsingleton-characterisation.contains-beta-nat.False`. -/
@[nolint unusedArguments]
theorem imp0172 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(TopologyByExample.ContainsBetaNat X) := by
  have s1 : ¬(TopologyByExample.ContainsBetaNat Empty) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Empty) → CompletelyNormalSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Empty)
    have v_completely_normal : CompletelyNormalSpace Empty := (i_2 v_perfectly_normal)
    have i_3 : (TopologyByExample.ContainsBetaNat Empty) → ¬(CompletelyNormalSpace Empty) := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal : ¬(CompletelyNormalSpace Empty))
    have v_contains_beta_nat : ¬(TopologyByExample.ContainsBetaNat Empty) := fun hj ↦ (i_3 hj) v_completely_normal
    exact v_contains_beta_nat
  have s2 : ¬(TopologyByExample.ContainsBetaNat Unit) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Unit) → CompletelyNormalSpace Unit := by
      intro h1
      exact (inferInstance : CompletelyNormalSpace Unit)
    have v_completely_normal : CompletelyNormalSpace Unit := (i_2 v_perfectly_normal)
    have i_3 : (TopologyByExample.ContainsBetaNat Unit) → ¬(CompletelyNormalSpace Unit) := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal : ¬(CompletelyNormalSpace Unit))
    have v_contains_beta_nat : ¬(TopologyByExample.ContainsBetaNat Unit) := fun hj ↦ (i_3 hj) v_completely_normal
    exact v_contains_beta_nat
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.Homeomorph.containsBetaNat_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.Homeomorph.containsBetaNat_iff h.some).1 hx)

/-- Application of `construction_induced.subsingleton-characterisation.well-filtered.True`. -/
@[nolint unusedArguments]
theorem imp0173 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.WellFilteredSpace X := by
  have s1 : TopologyByExample.WellFilteredSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → TopologyByExample.WellFilteredSpace Empty := by
      intro h1
      exact (TopologyByExample.finite_wellFilteredSpace : TopologyByExample.WellFilteredSpace Empty)
    have v_well_filtered : TopologyByExample.WellFilteredSpace Empty := (i_2 v_finite)
    exact v_well_filtered
  have s2 : TopologyByExample.WellFilteredSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have c_nonempty : Nonempty Unit := inferInstance
    have i_1 : (Subsingleton Unit) → (Nonempty Unit) → TopologyByExample.HasDispersionPoint Unit := by
      intro h1 c1
      exact (inferInstance : TopologyByExample.HasDispersionPoint Unit)
    have v_has_dispersion_point : TopologyByExample.HasDispersionPoint Unit := (i_1 v_subsingleton c_nonempty)
    have i_2 : (TopologyByExample.HasDispersionPoint Unit) → TopologyByExample.WellFilteredSpace Unit := by
      intro h1
      exact (TopologyByExample.hasDispersionPoint_wellFilteredSpace : TopologyByExample.WellFilteredSpace Unit)
    have v_well_filtered : TopologyByExample.WellFilteredSpace Unit := (i_2 v_has_dispersion_point)
    exact v_well_filtered
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.wellFilteredSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.wellFilteredSpace_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.unique-path-class.True`. -/
@[nolint unusedArguments]
theorem imp0174 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    IsEmpty X ∨ SimplyConnectedSpace X := by
  have s1 : IsEmpty Empty ∨ SimplyConnectedSpace Empty := by
    have v_empty_space_property : IsEmpty Empty := inferInstance
    have i_1 : (IsEmpty Empty) → IsEmpty Empty ∨ SimplyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.uniquePathClass_of_isEmpty : IsEmpty Empty ∨ SimplyConnectedSpace Empty)
    have v_unique_path_class : IsEmpty Empty ∨ SimplyConnectedSpace Empty := (i_1 v_empty_space_property)
    exact v_unique_path_class
  have s2 : IsEmpty Unit ∨ SimplyConnectedSpace Unit := by
    have v_contractible : ContractibleSpace Unit := TopologyByExample.PolishSpaces.unit_contractible
    have i_1 : (ContractibleSpace Unit) → SimplyConnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.contractible_simplyConnected : SimplyConnectedSpace Unit)
    have v_simply_connected : SimplyConnectedSpace Unit := (i_1 v_contractible)
    have i_2 : (SimplyConnectedSpace Unit) → IsEmpty Unit ∨ SimplyConnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.uniquePathClass_of_simplyConnectedSpace : IsEmpty Unit ∨ SimplyConnectedSpace Unit)
    have v_unique_path_class : IsEmpty Unit ∨ SimplyConnectedSpace Unit := (i_2 v_simply_connected)
    exact v_unique_path_class
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.uniquePathClass_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.uniquePathClass_iff h.some).2 s2

/-- Application of `nonempty-unique-path-class-implies-simply-connected`. -/
@[nolint unusedArguments]
theorem imp0175 (X : Type u) [TopologicalSpace X] (h1 : IsEmpty X ∨ SimplyConnectedSpace X) (h2 : ¬(IsEmpty X)) :
    SimplyConnectedSpace X :=
    TopologyByExample.simplyConnectedSpace_of_uniquePathClass h1 h2

/-- Application of `construction_induced.subsingleton-characterisation.cw-complex.True`. -/
@[nolint unusedArguments]
theorem imp0176 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CWComplexSpace X := by
  have s1 : TopologyByExample.CWComplexSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    exact v_cw_complex
  have s2 : TopologyByExample.CWComplexSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    exact v_cw_complex
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.cwComplexSpace_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.compact.True`. -/
@[nolint unusedArguments]
theorem imp0177 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompactSpace X := by
  have s1 : CompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    exact v_compact
  have s2 : CompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    exact v_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.compactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.compactSpace_iff h.some).2 s2

/-- Application of `subsingleton-implies-aspherical`. -/
@[nolint unusedArguments]
theorem imp0178 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AsphericalSpace X :=
    TopologyByExample.CWComplexes.subsingleton_aspherical

/-- Application of `cw-compact-simply-connected-aspherical-implies-contractible`. -/
@[nolint unusedArguments]
theorem imp0179 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [SimplyConnectedSpace X] [TopologyByExample.AsphericalSpace X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.cw_compact_simplyConnected_aspherical_contractible

/-- Application of `construction_induced.subsingleton-characterisation.scattered.True`. -/
@[nolint unusedArguments]
theorem imp0180 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ScatteredSpace X := by
  have s1 : TopologyByExample.ScatteredSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.ScatteredSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Empty)
    have v_scattered : TopologyByExample.ScatteredSpace Empty := (i_2 v_discrete)
    exact v_scattered
  have s2 : TopologyByExample.ScatteredSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.ScatteredSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.ScatteredSpace Unit)
    have v_scattered : TopologyByExample.ScatteredSpace Unit := (i_2 v_discrete)
    exact v_scattered
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.scatteredSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.scatteredSpace_iff h.some).2 s2

/-- Application of `isolated-point-implies-second-category`. -/
@[nolint unusedArguments]
theorem imp0181 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasIsolatedPoint X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    TopologyByExample.not_isMeagre_univ_of_hasIsolatedPoint

/-- Application of `scattered-no-isolated-implies-not-contractible`. -/
@[nolint unusedArguments]
theorem imp0182 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(ContractibleSpace X) :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_not_contractible h2

/-- Application of `ultraparacompact-implies-subparacompact`. -/
@[nolint unusedArguments]
theorem imp0183 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.SubparacompactSpace X :=
    TopologyByExample.subpara_of_ultra

/-- Application of `strongly-2-homogeneous-implies-bihomogeneous`. -/
@[nolint unusedArguments]
theorem imp0184 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_bihomogeneous

/-- Application of `bihomogeneous-implies-homogeneous`. -/
@[nolint unusedArguments]
theorem imp0185 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous

/-- Application of `homogeneous-abelian-homeo-implies-uniquely-homogeneous`. -/
@[nolint unusedArguments]
theorem imp0186 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    TopologyByExample.UniquelyHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.homogeneous_abelian_uniquelyHomogeneous

/-- Application of `strongly-2-homogeneous-uniquely-homogeneous-implies-finite`. -/
@[nolint unusedArguments]
theorem imp0187 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    Finite X :=
    TopologyByExample.SampleTrivialResolutions.finite_of_stronglyTwoHomogeneous_uniquelyHomogeneous

/-- Application of `homogeneous-implies-open-orbits`. -/
@[nolint unusedArguments]
theorem imp0188 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
    TopologyByExample.HomeoGroups.homogeneous_openOrbits

/-- Application of `bihomogeneous-abelian-homeo-implies-torsion-homeo`. -/
@[nolint unusedArguments]
theorem imp0189 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.bihomogeneous_abelian_torsion

/-- Application of `open-orbits-torsion-implies-r0`. -/
@[nolint unusedArguments]
theorem imp0190 (X : Type u) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.TorsionHomeomorphismGroup X] :
    R0Space X :=
    TopologyByExample.r0Space_of_openOrbits_torsion

/-- Application of `alexandrov-r0-implies-zero-dimensional`. -/
@[nolint unusedArguments]
theorem imp0191 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [R0Space X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensional_of_alexandrov_r0

/-- Application of `zero-dimensional-implies-completely-regular`. -/
@[nolint unusedArguments]
theorem imp0192 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    CompletelyRegularSpace X :=
    inferInstance

/-- Application of `finite-implies-f-space`. -/
@[nolint unusedArguments]
theorem imp0193 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.FSpace X :=
    TopologyByExample.finite_fSpace

/-- Application of `finite-implies-noetherian`. -/
@[nolint unusedArguments]
theorem imp0194 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologicalSpace.NoetherianSpace X :=
    inferInstance

/-- Application of `noetherian-implies-ccc`. -/
@[nolint unusedArguments]
theorem imp0195 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SizeTwoGapResolutions.countableChainCondition_of_noetherian

/-- Application of `completely-regular-f-space-ccc-implies-extremally-disconnected`. -/
@[nolint unusedArguments]
theorem imp0196 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.FSpace X] (h3 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ExtremallyDisconnected X :=
    TopologyByExample.CompactHausdorff.completelyRegular_fSpace_ccc_extremallyDisconnected h3

/-- Application of `extremally-disconnected-connected-implies-hyperconnected`. -/
@[nolint unusedArguments]
theorem imp0197 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [PreconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace

/-- Application of `noetherian-implies-locally-connected`. -/
@[nolint unusedArguments]
theorem imp0198 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.SizeTwoGapResolutions.locallyConnectedSpace_of_noetherian

/-- Application of `locally-connected-zero-dimensional-implies-perfectly-normal`. -/
@[nolint unusedArguments]
theorem imp0199 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_locallyConnected_zeroDimensional

/-- Application of `perfectly-normal-implies-completely-normal`. -/
@[nolint unusedArguments]
theorem imp0200 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance

/-- Application of `hyperconnected-completely-normal-implies-hereditarily-connected`. -/
@[nolint unusedArguments]
theorem imp0201 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [CompletelyNormalSpace X] :
    TopologyByExample.HereditarilyConnectedSpace X :=
    TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace

/-- Application of `uniquely-homogeneous-not-connected-implies-discrete`. -/
@[nolint unusedArguments]
theorem imp0202 (X : Type u) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] (h2 : ¬(PreconnectedSpace X)) :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.uniquelyHomogeneous_disconnected_discrete h2

/-- Application of `cosmic-implies-regular-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0203 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Cosmic.regularHausdorff h1

/-- Application of `cosmic-implies-countable-network`. -/
@[nolint unusedArguments]
theorem imp0204 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.Networks.Cosmic.network h1

/-- Application of `k3-space-implies-k2-space`. -/
@[nolint unusedArguments]
theorem imp0205 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KThree X] :
    CompactlyGeneratedSpace X :=
    TopologyByExample.CompactTests.three_two

/-- Application of `k2-space-implies-k1-space`. -/
@[nolint unusedArguments]
theorem imp0206 (X : Type u) [TopologicalSpace X] [CompactlyGeneratedSpace X] :
    CompactlyCoherentSpace X :=
    TopologyByExample.CompactTests.two_one

/-- Application of `k1-space-submetrizable-implies-sequential`. -/
@[nolint unusedArguments]
theorem imp0207 (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.SubmetrizableSpace X] :
    SequentialSpace X :=
    TopologyByExample.CompactTests.one_submetric_seq

/-- Application of `cgwh-implies-weak-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0208 (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) :
    TopologyByExample.WeakHausdorffSpace X :=
    TopologyByExample.weakHausdorff_of_cgwh h1

/-- Application of `k2-hausdorff-implies-unique-sequential-limits`. -/
@[nolint unusedArguments]
theorem imp0209 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KTwoHausdorff X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.CompactTests.k2h_us

/-- Application of `noetherian-unique-sequential-limits-implies-finite`. -/
@[nolint unusedArguments]
theorem imp0210 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    Finite X :=
    TopologyByExample.NoetherianValues.finite

/-- Application of `finite-implies-finite-homeomorphism-group`. -/
@[nolint unusedArguments]
theorem imp0211 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.finite_finiteHomeomorphismGroup

/-- Application of `finite-homeo-implies-torsion-homeo`. -/
@[nolint unusedArguments]
theorem imp0212 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.finiteHomeomorphismGroup_torsionHomeomorphismGroup

/-- Application of `t2-implies-locally-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0213 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyHausdorffSpace.of_t2

/-- Application of `locally-hausdorff-implies-quasi-sober`. -/
@[nolint unusedArguments]
theorem imp0214 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    QuasiSober X :=
    TopologyByExample.LocallyHausdorffSpace.quasiSober

/-- Application of `fully-normal-implies-fully-t4`. -/
@[nolint unusedArguments]
theorem imp0215 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_fullyNormalSpace h1

/-- Application of `fully-t4-implies-normal`. -/
@[nolint unusedArguments]
theorem imp0216 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    NormalSpace X :=
    inferInstance

/-- Application of `fully-normal-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0217 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    T1Space X :=
    TopologyByExample.t1Space_of_fullyNormalSpace h1

/-- Application of `zero-dimensional-implies-connected-quasicomponents`. -/
@[nolint unusedArguments]
theorem imp0218 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_zeroDimensional

/-- Application of `paracompact-implies-metacompact`. -/
@[nolint unusedArguments]
theorem imp0219 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
    inferInstance

/-- Application of `metacompact-implies-submetacompact`. -/
@[nolint unusedArguments]
theorem imp0220 (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.SubmetacompactSpace X :=
    TopologyByExample.submeta_of_metacompact

/-- Application of `locally-connected-zero-dimensional-implies-paracompact`. -/
@[nolint unusedArguments]
theorem imp0221 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace

/-- Application of `paracompact-implies-para-lindelof`. -/
@[nolint unusedArguments]
theorem imp0222 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    TopologyByExample.para_of_paracompact

/-- Application of `metacompact-implies-meta-lindelof`. -/
@[nolint unusedArguments]
theorem imp0223 (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.MetaLindelofSpace X :=
    TopologyByExample.meta_of_metacompact

/-- Application of `discrete-implies-toronto`. -/
@[nolint unusedArguments]
theorem imp0224 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.TorontoSpace.of_discrete

/-- Application of `locally-euclidean-implies-locally-metrizable`. -/
@[nolint unusedArguments]
theorem imp0225 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocalModels.Variable.local_metric_space h1

/-- Application of `locally-metrizable-implies-first-countable`. -/
@[nolint unusedArguments]
theorem imp0226 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.LocallyMetrizableSpace.first_countable

/-- Application of `locally-metrizable-implies-locally-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0227 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyMetrizableSpace.locally_hausdorff

/-- Application of `locally-hausdorff-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0228 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    T1Space X :=
    TopologyByExample.LocallyHausdorffSpace.t1

/-- Application of `t1-implies-t0`. -/
@[nolint unusedArguments]
theorem imp0229 (X : Type u) [TopologicalSpace X] [T1Space X] :
    T0Space X :=
    inferInstance

/-- Application of `real-tvs-topology-implies-admits-topological-group-structure`. -/
@[nolint unusedArguments]
theorem imp0230 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.group_of_vector

/-- Application of `first-countable-t0-admits-group-implies-metrizable`. -/
@[nolint unusedArguments]
theorem imp0231 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T0Space X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.firstCountable_t0_admitsGroup_metrizable

/-- Application of `real-tvs-topology-implies-arc-connected`. -/
@[nolint unusedArguments]
theorem imp0232 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.injectivelyPathConnected_of_vector

/-- Application of `arc-connected-implies-path-connected`. -/
@[nolint unusedArguments]
theorem imp0233 (X : Type u) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    inferInstance

/-- Application of `path-connected-implies-connected`. -/
@[nolint unusedArguments]
theorem imp0234 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance

/-- Application of `admits-group-implies-completely-regular`. -/
@[nolint unusedArguments]
theorem imp0235 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegularSpace_of_admitsGroup

/-- Application of `connected-locally-compact-metrizable-implies-sigma-compact`. -/
@[nolint unusedArguments]
theorem imp0236 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.connected_locallyCompact_metrizable_sigmaCompact

/-- Application of `sigma-compact-weakly-locally-compact-implies-sigma-locally-compact`. -/
@[nolint unusedArguments]
theorem imp0237 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace

/-- Application of `anticompact-implies-coherent`. -/
@[nolint unusedArguments]
theorem imp0238 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.coherentSpace_of_anticompactSpace

/-- Application of `condition.nonempty.~anticompact`. -/
@[nolint unusedArguments]
theorem imp0239 (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.AnticompactSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h

/-- Application of `discrete-nonempty-implies-admits-topological-group-structure`. -/
@[nolint unusedArguments]
theorem imp0240 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.discrete_nonempty_admitsTopologicalGroupStructure

/-- Application of `regular-implies-coherent`. -/
@[nolint unusedArguments]
theorem imp0241 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.SizeTwoGapResolutions.coherentSpace_of_regular

/-- Application of `subsingleton-implies-compact-open-homeo-group`. -/
@[nolint unusedArguments]
theorem imp0242 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_compactOpenHomeoGroup

/-- Application of `infinite-implies-at-least-four-points`. -/
@[nolint unusedArguments]
theorem imp0243 (X : Type u) [TopologicalSpace X] (h1 : ¬(Finite X)) :
    4 ≤ Cardinal.mk X :=
    TopologyByExample.SmallCardinalities.four_of_not_finite h1

/-- Application of `alexandrov-implies-p-space`. -/
@[nolint unusedArguments]
theorem imp0244 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.PSpace X :=
    TopologyByExample.alexandrov_pSpace

/-- Application of `p-space-implies-basically-disconnected`. -/
@[nolint unusedArguments]
theorem imp0245 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.pSpace_basicallyDisconnected

/-- Application of `normal-strongly-zero-dimensional-implies-ultranormal`. -/
@[nolint unusedArguments]
theorem imp0246 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.ultra_of_normal_strong

/-- Application of `t1-implies-t-d`. -/
@[nolint unusedArguments]
theorem imp0247 (X : Type u) [TopologicalSpace X] [T1Space X] :
    TopologyByExample.TDSpace X :=
    TopologyByExample.tdSpace_of_t1Space

/-- Application of `indiscrete-perfectly-normal`. -/
@[nolint unusedArguments]
theorem imp0248 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.IndiscreteTopology.perfectlyNormalSpace

/-- Application of `totally-separated-implies-totally-disconnected`. -/
@[nolint unusedArguments]
theorem imp0249 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TotallyDisconnectedSpace X :=
    inferInstance

/-- Application of `cut-point-space-implies-has-cut-point`. -/
@[nolint unusedArguments]
theorem imp0250 (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    TopologyByExample.HasCutPoint X :=
    TopologyByExample.CutPointSpace.hasCutPoint

/-- Application of `has-cut-point-implies-connected`. -/
@[nolint unusedArguments]
theorem imp0251 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] :
    PreconnectedSpace X :=
    inferInstance

/-- Application of `connected-totally-disconnected-implies-subsingleton`. -/
@[nolint unusedArguments]
theorem imp0252 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    Subsingleton X :=
    subsingleton_of_preconnected_totallyDisconnected

/-- Application of `construction_induced.subsingleton-characterisation.cut-point-space.False`. -/
@[nolint unusedArguments]
theorem imp0253 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(TopologyByExample.CutPointSpace X) := by
  have s1 : ¬(TopologyByExample.CutPointSpace Empty) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    have v_has_dispersion_point : ¬(TopologyByExample.HasDispersionPoint Empty) := TopologyByExample.not_hasDispersionPoint_of_isEmpty
    have i_2 : (TopologyByExample.BiconnectedSpace Empty) → (TopologyByExample.HasCutPoint Empty) → TopologyByExample.HasDispersionPoint Empty := by
      intro h1 h2
      exact (TopologyByExample.BiconnectedSpace.hasDispersionPoint_of_hasCutPoint : TopologyByExample.HasDispersionPoint Empty)
    have v_has_cut_point : ¬(TopologyByExample.HasCutPoint Empty) := fun hj ↦ v_has_dispersion_point (i_2 v_biconnected hj)
    have i_3 : (TopologyByExample.CutPointSpace Empty) → TopologyByExample.HasCutPoint Empty := by
      intro h1
      exact (TopologyByExample.CutPointSpace.hasCutPoint : TopologyByExample.HasCutPoint Empty)
    have v_cut_point_space : ¬(TopologyByExample.CutPointSpace Empty) := fun hj ↦ v_has_cut_point (i_3 hj)
    exact v_cut_point_space
  have s2 : ¬(TopologyByExample.CutPointSpace Unit) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (3 ≤ Cardinal.mk Unit) → ¬(Subsingleton Unit) := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.not_subsingleton h1 : ¬(Subsingleton Unit))
    have v_at_least_three_points : ¬(3 ≤ Cardinal.mk Unit) := fun hj ↦ (i_1 hj) v_subsingleton
    have i_2 : (TopologyByExample.HasCutPoint Unit) → 3 ≤ Cardinal.mk Unit := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.three_of_hasCutPoint : 3 ≤ Cardinal.mk Unit)
    have v_has_cut_point : ¬(TopologyByExample.HasCutPoint Unit) := fun hj ↦ v_at_least_three_points (i_2 hj)
    have i_3 : (TopologyByExample.CutPointSpace Unit) → TopologyByExample.HasCutPoint Unit := by
      intro h1
      exact (TopologyByExample.CutPointSpace.hasCutPoint : TopologyByExample.HasCutPoint Unit)
    have v_cut_point_space : ¬(TopologyByExample.CutPointSpace Unit) := fun hj ↦ v_has_cut_point (i_3 hj)
    exact v_cut_point_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.Homeomorph.cutPointSpace_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.Homeomorph.cutPointSpace_iff h.some).1 hx)

/-- Application of `contractible-implies-rationally-acyclic`. -/
@[nolint unusedArguments]
theorem imp0254 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.RationallyAcyclicSpace X :=
    TopologyByExample.CWComplexes.contractible_rationallyAcyclic

/-- Application of `rationally-acyclic-implies-not-euler-characteristic-zero`. -/
@[nolint unusedArguments]
theorem imp0255 (X : Type u) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    TopologyByExample.CWComplexes.rationallyAcyclic_not_eulerCharacteristicZero

/-- Application of `empty-implies-subsingleton`. -/
@[nolint unusedArguments]
theorem imp0256 (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    Subsingleton X :=
    inferInstance

/-- Application of `construction_induced.subsingleton-characterisation.countable.True`. -/
@[nolint unusedArguments]
theorem imp0257 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Countable X := by
  have s1 : Countable Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    exact v_countable
  have s2 : Countable Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    exact v_countable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countable_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countable_iff h.some).2 s2

/-- Application of `finite-implies-countable-endomorphisms`. -/
@[nolint unusedArguments]
theorem imp0258 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.CountableEndomorphisms X :=
    TopologyByExample.countableEndomorphisms_of_finite

/-- Application of `countable-endomorphisms-implies-countable-homeomorphism-group`. -/
@[nolint unusedArguments]
theorem imp0259 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    TopologyByExample.countableHomeos_of_countableEndomorphisms

/-- Application of `perfectly-normal-t1-implies-perfectly-normal`. -/
@[nolint unusedArguments]
theorem imp0260 (X : Type u) [TopologicalSpace X] (h1 : PerfectlyNormalSpace X ∧ T1Space X) :
    PerfectlyNormalSpace X :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.toPerfectlyNormal h1

/-- Application of `completely-normal-implies-normal`. -/
@[nolint unusedArguments]
theorem imp0261 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance

/-- Application of `perfectly-normal-implies-cozero-complemented`. -/
@[nolint unusedArguments]
theorem imp0262 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.perfectlyNormal_cozeroComplemented

/-- Application of `f-space-cozero-complemented-implies-basically-disconnected`. -/
@[nolint unusedArguments]
theorem imp0263 (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] [TopologyByExample.CozeroComplementedSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.fSpace_cozeroComplemented_basicallyDisconnected

/-- Application of `perfectly-normal-t1-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0264 (X : Type u) [TopologicalSpace X] (h1 : PerfectlyNormalSpace X ∧ T1Space X) :
    T1Space X :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.toT1 h1

/-- Application of `construction_induced.subsingleton-characterisation.has-cut-point.False`. -/
@[nolint unusedArguments]
theorem imp0265 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(TopologyByExample.HasCutPoint X) := by
  have s1 : ¬(TopologyByExample.HasCutPoint Empty) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    have v_has_dispersion_point : ¬(TopologyByExample.HasDispersionPoint Empty) := TopologyByExample.not_hasDispersionPoint_of_isEmpty
    have i_2 : (TopologyByExample.BiconnectedSpace Empty) → (TopologyByExample.HasCutPoint Empty) → TopologyByExample.HasDispersionPoint Empty := by
      intro h1 h2
      exact (TopologyByExample.BiconnectedSpace.hasDispersionPoint_of_hasCutPoint : TopologyByExample.HasDispersionPoint Empty)
    have v_has_cut_point : ¬(TopologyByExample.HasCutPoint Empty) := fun hj ↦ v_has_dispersion_point (i_2 v_biconnected hj)
    exact v_has_cut_point
  have s2 : ¬(TopologyByExample.HasCutPoint Unit) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (3 ≤ Cardinal.mk Unit) → ¬(Subsingleton Unit) := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.not_subsingleton h1 : ¬(Subsingleton Unit))
    have v_at_least_three_points : ¬(3 ≤ Cardinal.mk Unit) := fun hj ↦ (i_1 hj) v_subsingleton
    have i_2 : (TopologyByExample.HasCutPoint Unit) → 3 ≤ Cardinal.mk Unit := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.three_of_hasCutPoint : 3 ≤ Cardinal.mk Unit)
    have v_has_cut_point : ¬(TopologyByExample.HasCutPoint Unit) := fun hj ↦ v_at_least_three_points (i_2 hj)
    exact v_has_cut_point
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.Homeomorph.hasCutPoint_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.Homeomorph.hasCutPoint_iff h.some).1 hx)

/-- Application of `embedded-arc-connected-implies-arc-connected`. -/
@[nolint unusedArguments]
theorem imp0266 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.arc

/-- Application of `embedded-arc-connected-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0267 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] :
    T1Space X :=
    TopologyByExample.EmbeddedArcs.t1

/-- Application of `connected-t1-has-isolated-point-implies-subsingleton`. -/
@[nolint unusedArguments]
theorem imp0268 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [T1Space X] [TopologyByExample.HasIsolatedPoint X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.connected_t1_hasIsolatedPoint_subsingleton

/-- Application of `omega-rothberger-implies-omega-menger`. -/
@[nolint unusedArguments]
theorem imp0269 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- Application of `sigma-connected-implies-connected`. -/
@[nolint unusedArguments]
theorem imp0270 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.SigmaConnected X] :
    PreconnectedSpace X :=
    TopologyByExample.RadialMore.connected

/-- Application of `connected-zero-dimensional-implies-indiscrete`. -/
@[nolint unusedArguments]
theorem imp0271 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [ZeroDimensionalSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_preconnectedSpace

/-- Application of `indiscrete-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0272 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    CompactSpace X :=
    inferInstance

/-- Application of `corson-compact-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0273 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    T2Space X :=
    TopologyByExample.CompactHausdorff.corsonCompact_t2

/-- Application of `t2-implies-kc`. -/
@[nolint unusedArguments]
theorem imp0274 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kcSpace_of_t2Space

/-- Application of `corson-compact-implies-frechet-urysohn`. -/
@[nolint unusedArguments]
theorem imp0275 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_frechetUrysohn

/-- Application of `first-countable-implies-well-based`. -/
@[nolint unusedArguments]
theorem imp0276 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.RadialMore.WellBased X :=
    TopologyByExample.RadialMore.first

/-- Application of `not-has-dispersion-point-implies-dispersion-free`. -/
@[nolint unusedArguments]
theorem imp0277 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasDispersionPoint X)) :
    ¬ TopologyByExample.HasDispersionPoint X :=
    ‹¬ TopologyByExample.HasDispersionPoint X›

/-- Application of `has-dispersion-point-implies-well-filtered`. -/
@[nolint unusedArguments]
theorem imp0278 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.hasDispersionPoint_wellFilteredSpace

/-- Application of `well-filtered-t0-implies-d-space`. -/
@[nolint unusedArguments]
theorem imp0279 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.WellFilteredSpace X] :
    TopologyByExample.DSpace X :=
    TopologyByExample.dSpace_of_wellFilteredSpace

/-- Application of `dispersion-point-not-t0-implies-indiscrete`. -/
@[nolint unusedArguments]
theorem imp0280 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : ¬(T0Space X)) :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_hasDispersionPoint_not_t0 h2

/-- Application of `indiscrete-implies-hyperconnected`. -/
@[nolint unusedArguments]
theorem imp0281 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_indiscreteTopology

/-- Application of `biconnected-not-t0-implies-completely-normal`. -/
@[nolint unusedArguments]
theorem imp0282 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(T0Space X)) :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_biconnected_not_t0 h2

/-- Application of `first-countable-unique-sequential-limits-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0283 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    T2Space X :=
    TopologyByExample.t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace

/-- Application of `finitely-many-open-sets-implies-artinian`. -/
@[nolint unusedArguments]
theorem imp0284 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    TopologyByExample.ArtinianSpace X :=
    TopologyByExample.FiniteOpens.artinian h1

/-- Application of `artinian-implies-alexandrov`. -/
@[nolint unusedArguments]
theorem imp0285 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.ArtinianSpace.alexandrov

/-- Application of `compact-implies-k-omega-1-space`. -/
@[nolint unusedArguments]
theorem imp0286 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    TopologyByExample.CompactTests.KOmega false X :=
    TopologyByExample.CompactTests.compact_omega

/-- Application of `weakly-locally-compact-t2-implies-cech-complete`. -/
@[nolint unusedArguments]
theorem imp0287 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] :
    TopologyByExample.CechCompleteSpace X :=
    TopologyByExample.CechCompleteSpace.of_weaklyLocallyCompact

/-- Application of `cech-complete-implies-strongly-choquet`. -/
@[nolint unusedArguments]
theorem imp0288 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.cech

/-- Application of `regular-implies-well-filtered`. -/
@[nolint unusedArguments]
theorem imp0289 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.regular_wellFilteredSpace

/-- Application of `locally-compact-well-filtered-implies-baire`. -/
@[nolint unusedArguments]
theorem imp0290 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [TopologyByExample.WellFilteredSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_locallyCompact_of_wellFiltered

/-- Application of `perfectly-normal-implies-gdelta-space`. -/
@[nolint unusedArguments]
theorem imp0291 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.GDeltaSpace.of_perfectlyNormal

/-- Application of `gdelta-space-p-space-implies-partition-topology`. -/
@[nolint unusedArguments]
theorem imp0292 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.GDeltaSpace.partition

/-- Application of `partition-topology-implies-pseudometrizable`. -/
@[nolint unusedArguments]
theorem imp0293 (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.PartitionTopologySpace.pseudoMetrizable

/-- Application of `countable-implies-cardinality-less-than-c`. -/
@[nolint unusedArguments]
theorem imp0294 (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum

/-- Application of `normal-less-than-continuum-implies-dim-at-most-one`. -/
@[nolint unusedArguments]
theorem imp0295 (X : Type u) [TopologicalSpace X] [NormalSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.dimAtMostOne_of_normal_small h2

/-- Application of `dim-at-most-one-implies-finite-dimensional`. -/
@[nolint unusedArguments]
theorem imp0296 (X : Type u) [TopologicalSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
    TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional

/-- Application of `ordinal-space-implies-scattered`. -/
@[nolint unusedArguments]
theorem imp0297 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.scattered_of_ordinal

/-- Application of `hereditarily-lindelof-scattered-implies-countable`. -/
@[nolint unusedArguments]
theorem imp0298 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
    TopologyByExample.ScatteredSpace.countable

/-- Application of `first-countable-cardinality-at-most-c-implies-weight-at-most-c`. -/
@[nolint unusedArguments]
theorem imp0299 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] (h2 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.firstCountable_cardAtMostContinuum_weightAtMostContinuum h2

/-- Application of `zero-dimensional-implies-countable-dimensional`. -/
@[nolint unusedArguments]
theorem imp0300 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.PolishSpaces.zeroDimensional_countableDimensional

/-- Application of `aleph-zero-space-implies-regular-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0301 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.AlephZero.regularHausdorff h1

/-- Application of `well-filtered-core-compact-implies-locally-compact`. -/
@[nolint unusedArguments]
theorem imp0302 (X : Type u) [TopologicalSpace X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoreCompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_wellFiltered_of_coreCompact

/-- Application of `aleph-zero-space-implies-countable-k-network`. -/
@[nolint unusedArguments]
theorem imp0303 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.Networks.AlephZero.network h1

/-- Application of `countable-k-network-implies-countable-network`. -/
@[nolint unusedArguments]
theorem imp0304 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.CountableKNetwork.network

/-- Application of `countable-network-implies-hereditarily-lindelof`. -/
@[nolint unusedArguments]
theorem imp0305 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.CountableNetwork.hereditarilyLindelof

/-- Application of `hereditarily-lindelof-regular-implies-hereditarily-paracompact`. -/
@[nolint unusedArguments]
theorem imp0306 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact

/-- Application of `hereditarily-paracompact-implies-paracompact`. -/
@[nolint unusedArguments]
theorem imp0307 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact

/-- Application of `cech-complete-paracompact-submetrizable-implies-metrizable`. -/
@[nolint unusedArguments]
theorem imp0308 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [ParacompactSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizable_of_cech_paracompact_submetrizable

/-- Application of `countable-network-implies-hereditarily-separable`. -/
@[nolint unusedArguments]
theorem imp0309 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CountableNetwork.hereditarilySeparable

/-- Application of `hereditarily-separable-implies-separable`. -/
@[nolint unusedArguments]
theorem imp0310 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable

/-- Application of `conditions-imply-polish`. -/
@[nolint unusedArguments]
theorem imp0311 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.intro

/-- Application of `construction_induced.subsingleton-characterisation.cardinality-at-most-2-to-c.True`. -/
@[nolint unusedArguments]
theorem imp0312 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
  have s1 : Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_2 : (TopologyByExample.RigidSpace Empty) → T0Space Empty := by
      intro h1
      exact (TopologyByExample.rigid_t0Space : T0Space Empty)
    have v_t0 : T0Space Empty := (i_2 v_rigid)
    have i_3 : (SecondCountableTopology Empty) → (T0Space Empty) → Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0 : Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum)
    have v_cardinality_at_most_2_to_c : Cardinal.mk Empty ≤ 2 ^ Cardinal.continuum := (i_3 v_second_countable v_t0)
    exact v_cardinality_at_most_2_to_c
  have s2 : Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_2 : (TopologyByExample.FixedPointProperty Unit) → T0Space Unit := by
      intro h1
      exact (TopologyByExample.fixedPointProperty_t0Space : T0Space Unit)
    have v_t0 : T0Space Unit := (i_2 v_fixed_point_property)
    have i_3 : (SecondCountableTopology Unit) → (T0Space Unit) → Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.cardinalityAtMostTwoToContinuum_of_secondCountable_t0 : Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum)
    have v_cardinality_at_most_2_to_c : Cardinal.mk Unit ≤ 2 ^ Cardinal.continuum := (i_3 v_second_countable v_t0)
    exact v_cardinality_at_most_2_to_c
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.cardinalityAtMostTwoToContinuum_iff h.some).2 s1
  · exact (TopologyByExample.cardinalityAtMostTwoToContinuum_iff h.some).2 s2

/-- Application of `finite-homeo-implies-countable-homeo`. -/
@[nolint unusedArguments]
theorem imp0313 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteHomeomorphismGroup X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.finiteHomeomorphismGroup_countableHomeomorphismGroup

/-- Application of `partition-topology-implies-alexandrov`. -/
@[nolint unusedArguments]
theorem imp0314 (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.PartitionTopologySpace.alexandrov

/-- Application of `pseudometrizable-implies-locally-pseudometrizable`. -/
@[nolint unusedArguments]
theorem imp0315 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.of_pseudoMetrizable

/-- Application of `locally-pseudometrizable-implies-r0`. -/
@[nolint unusedArguments]
theorem imp0316 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    R0Space X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.r0

/-- Application of `countable-homeo-alexandrov-r0-implies-finite`. -/
@[nolint unusedArguments]
theorem imp0317 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [AlexandrovDiscrete X] [R0Space X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finite_of_countableHomeo_alexandrov_r0

/-- Application of `finite-implies-countable`. -/
@[nolint unusedArguments]
theorem imp0318 (X : Type u) [TopologicalSpace X] [Finite X] :
    Countable X :=
    inferInstance

/-- Application of `cardinality-less-than-c-implies-cardinality-at-most-c`. -/
@[nolint unusedArguments]
theorem imp0319 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityLessThanContinuum_le h1

/-- Application of `cw-complex-implies-sequential`. -/
@[nolint unusedArguments]
theorem imp0320 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    SequentialSpace X :=
    TopologyByExample.CWComplexes.cw_sequential

/-- Application of `weakly-infinite-dimensional-implies-normal`. -/
@[nolint unusedArguments]
theorem imp0321 (X : Type u) [TopologicalSpace X] [TopologyByExample.WeaklyInfiniteDimensionalSpace X] :
    NormalSpace X :=
    TopologyByExample.PolishSpaces.normalSpace_of_weaklyInfiniteDimensional

/-- Application of `subsingleton-implies-rigid`. -/
@[nolint unusedArguments]
theorem imp0322 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RigidSpace X :=
    TopologyByExample.subsingleton_rigidSpace

/-- Application of `discrete-implies-countable-dense-homogeneous`. -/
@[nolint unusedArguments]
theorem imp0323 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete

/-- Application of `first-countable-implies-w-space`. -/
@[nolint unusedArguments]
theorem imp0324 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.WSpace.of_first

/-- Application of `construction_induced.subsingleton-characterisation.dim-at-most-one.True`. -/
@[nolint unusedArguments]
theorem imp0325 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.DimAtMostOneSpace X := by
  have s1 : TopologyByExample.DimAtMostOneSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologyByExample.DimAtMostOneSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne : TopologyByExample.DimAtMostOneSpace Empty)
    have v_dim_at_most_one : TopologyByExample.DimAtMostOneSpace Empty := (i_1 v_embeddable_in_real_line)
    exact v_dim_at_most_one
  have s2 : TopologyByExample.DimAtMostOneSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologyByExample.DimAtMostOneSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne : TopologyByExample.DimAtMostOneSpace Unit)
    have v_dim_at_most_one : TopologyByExample.DimAtMostOneSpace Unit := (i_1 v_embeddable_in_real_line)
    exact v_dim_at_most_one
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.dimAtMostOneSpace_iff h.some).2 s2

/-- Application of `normal-implies-pseudonormal`. -/
@[nolint unusedArguments]
theorem imp0326 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal

/-- Application of `t1-pseudonormal-implies-regular`. -/
@[nolint unusedArguments]
theorem imp0327 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular

/-- Application of `hereditarily-paracompact-t2-implies-hereditarily-collectionwise-normal`. -/
@[nolint unusedArguments]
theorem imp0328 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [T2Space X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwise_of_hereditarilyParacompact

/-- Application of `paracompact-implies-countably-paracompact`. -/
@[nolint unusedArguments]
theorem imp0329 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance

/-- Application of `countably-paracompact-implies-countably-metacompact`. -/
@[nolint unusedArguments]
theorem imp0330 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    inferInstance

/-- Application of `aleph-space-implies-regular-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0331 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Aleph.regularHausdorff h1

/-- Application of `aleph-space-implies-sigma-locally-finite-k-network`. -/
@[nolint unusedArguments]
theorem imp0332 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.Networks.Aleph.network h1

/-- Application of `sigma-locally-finite-k-network-implies-sigma-locally-finite-network`. -/
@[nolint unusedArguments]
theorem imp0333 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteKNetwork X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.network

/-- Application of `sigma-locally-finite-network-lindelof-implies-countable-network`. -/
@[nolint unusedArguments]
theorem imp0334 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] [LindelofSpace X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_lindelof

/-- Application of `separable-compression-implies-cardinality-at-most-c`. -/
@[nolint unusedArguments]
theorem imp0335 (X : Type u) [TopologicalSpace X] [TopologyByExample.SeparableCompression X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.SeparableCompression.cardinality

/-- Application of `t1-limit-point-compact-implies-countably-compact`. -/
@[nolint unusedArguments]
theorem imp0336 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_limitPointCompact h2

/-- Application of `metrizable-implies-developable`. -/
@[nolint unusedArguments]
theorem imp0337 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.metric

/-- Application of `developable-t1-implies-semimetrizable`. -/
@[nolint unusedArguments]
theorem imp0338 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] [T1Space X] :
    TopologyByExample.Develop.Semi X :=
    TopologyByExample.Develop.semi

/-- Application of `lindelof-countably-paracompact-implies-paracompact`. -/
@[nolint unusedArguments]
theorem imp0339 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace

/-- Application of `submetrizable-implies-functionally-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0340 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace

/-- Application of `functionally-hausdorff-implies-urysohn`. -/
@[nolint unusedArguments]
theorem imp0341 (X : Type u) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance

/-- Application of `urysohn-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0342 (X : Type u) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
    inferInstance

/-- Application of `t2-implies-k1-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0343 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    TopologyByExample.CompactTests.t2_k1h

/-- Application of `normal-paracompact-implies-shrinking`. -/
@[nolint unusedArguments]
theorem imp0344 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.ShrinkingSpace X :=
    TopologyByExample.shrinking_of_normal_paracompact

/-- Application of `gdelta-space-lindelof-implies-hereditarily-lindelof`. -/
@[nolint unusedArguments]
theorem imp0345 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] [LindelofSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.GDeltaSpace.hereditarilyLindelof

/-- Application of `hereditarily-lindelof-implies-countable-spread`. -/
@[nolint unusedArguments]
theorem imp0346 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilyLindelof

/-- Application of `completely-regular-t0-implies-functionally-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0347 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance

/-- Application of `complete-linearly-orderable-implies-linearly-orderable`. -/
@[nolint unusedArguments]
theorem imp0348 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.exists_linearOrder_of_exists_completeLinearOrder h1

/-- Application of `linearly-orderable-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0349 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    T2Space X :=
    TopologyByExample.t2Space_of_exists_linearOrder h1

/-- Application of `complete-linearly-orderable-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0350 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_exists_completeLinearOrder h1

/-- Application of `compact-implies-paracompact`. -/
@[nolint unusedArguments]
theorem imp0351 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace

/-- Application of `metrizable-implies-sigma-locally-finite-base`. -/
@[nolint unusedArguments]
theorem imp0352 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.sigmaLocallyFiniteBase_of_metrizableSpace

/-- Application of `countably-compact-sigma-locally-finite-base-implies-second-countable`. -/
@[nolint unusedArguments]
theorem imp0353 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace

/-- Application of `second-countable-linearly-orderable-implies-embeddable-in-real-line`. -/
@[nolint unusedArguments]
theorem imp0354 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.EmbeddableInRealLine X :=
    TopologyByExample.PolishSpaces.secondCountable_linearlyOrderable_embeddableInRealLine h2

/-- Application of `embeddable-in-real-line-implies-has-countable-dispersion-set`. -/
@[nolint unusedArguments]
theorem imp0355 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.HasCountableDispersionSet X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet

/-- Application of `discrete-implies-p-space`. -/
@[nolint unusedArguments]
theorem imp0356 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.PSpace X :=
    TopologyByExample.DiscreteTopology.pSpace

/-- Application of `totally-disconnected-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0357 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    T1Space X :=
    inferInstance

/-- Application of `t1-p-space-implies-countable-sets-closed`. -/
@[nolint unusedArguments]
theorem imp0358 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.PSpace X] :
    TopologyByExample.CountableSetsClosed X :=
    TopologyByExample.countableSetsClosed_of_t1_pSpace

/-- Application of `go-space-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0359 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    T2Space X :=
    TopologyByExample.t2_of_go

/-- Application of `hereditarily-realcompact-implies-realcompact`. -/
@[nolint unusedArguments]
theorem imp0360 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyRealcompactSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompact_of_hereditary

/-- Application of `realcompact-implies-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0361 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    T2Space X :=
    inferInstance

/-- Application of `hausdorff-path-connected-implies-arc-connected`. -/
@[nolint unusedArguments]
theorem imp0362 (X : Type u) [TopologicalSpace X] [T2Space X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.injectivelyPathConnectedSpace_of_t2_pathPreconnected

/-- Application of `countable-implies-hereditarily-lindelof`. -/
@[nolint unusedArguments]
theorem imp0363 (X : Type u) [TopologicalSpace X] [Countable X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_countable

/-- Application of `embeddable-in-real-line-nowhere-locally-compact-implies-zero-dimensional`. -/
@[nolint unusedArguments]
theorem imp0364 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional

/-- Application of `embeddable-in-real-line-implies-second-countable`. -/
@[nolint unusedArguments]
theorem imp0365 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    SecondCountableTopology X :=
    TopologyByExample.embeddableInRealLine_secondCountable

/-- Application of `normal-strongly-connected-implies-ultraconnected`. -/
@[nolint unusedArguments]
theorem imp0366 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace

/-- Application of `ultraparacompact-implies-strongly-paracompact`. -/
@[nolint unusedArguments]
theorem imp0367 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.strong_of_ultra

/-- Application of `strongly-paracompact-implies-paracompact`. -/
@[nolint unusedArguments]
theorem imp0368 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompact_of_strong

/-- Application of `ultraconnected-metacompact-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0369 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.MetacompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_ultraconnectedSpace_of_metacompactSpace

/-- Application of `strongly-connected-functionally-hausdorff-implies-subsingleton`. -/
@[nolint unusedArguments]
theorem imp0370 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace

/-- Application of `subsingleton-implies-finitely-generated-homology`. -/
@[nolint unusedArguments]
theorem imp0371 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    TopologyByExample.CWComplexes.subsingleton_finitelyGeneratedHomology

/-- Application of `condition.nonempty.~functionally-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0372 (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.FunctionallyHausdorffSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h

/-- Application of `compact-ultraconnected-implies-has-focal-point`. -/
@[nolint unusedArguments]
theorem imp0373 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] :
    TopologyByExample.HasFocalPoint X :=
    TopologyByExample.HasFocalPoint.of_compact

/-- Application of `has-focal-point-implies-contractible`. -/
@[nolint unusedArguments]
theorem imp0374 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    ContractibleSpace X :=
    TopologyByExample.HasFocalPoint.contractible

/-- Application of `contractible-implies-acyclic`. -/
@[nolint unusedArguments]
theorem imp0375 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.AcyclicSpace X :=
    TopologyByExample.CWComplexes.contractible_acyclic

/-- Application of `acyclic-implies-finitely-generated-homology`. -/
@[nolint unusedArguments]
theorem imp0376 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    TopologyByExample.CWComplexes.acyclic_finitelyGeneratedHomology

/-- Application of `discrete-implies-strongly-2-homogeneous`. -/
@[nolint unusedArguments]
theorem imp0377 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.discrete_stronglyTwoHomogeneous

/-- Application of `totally-path-disconnected-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0378 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    T1Space X :=
    inferInstance

/-- Application of `p-space-t1-implies-anticompact`. -/
@[nolint unusedArguments]
theorem imp0379 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.anticompactSpace_of_pSpace_of_t1Space

/-- Application of `anticompact-t1-implies-kc-space`. -/
@[nolint unusedArguments]
theorem imp0380 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kcSpace_of_anticompactSpace_of_t1Space

/-- Application of `collectionwise-normal-implies-normal`. -/
@[nolint unusedArguments]
theorem imp0381 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] :
    NormalSpace X :=
    inferInstance

/-- Application of `countably-infinite-implies-countable`. -/
@[nolint unusedArguments]
theorem imp0382 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) :
    Countable X :=
    TopologyByExample.countable_of_cardinalityAleph0 h1

/-- Application of `countable-t1-implies-totally-path-disconnected`. -/
@[nolint unusedArguments]
theorem imp0383 (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    inferInstance

/-- Application of `construction_induced.subsingleton-characterisation.countably-infinite.False`. -/
@[nolint unusedArguments]
theorem imp0384 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(Cardinal.mk X = Cardinal.aleph0) := by
  have s1 : ¬(Cardinal.mk Empty = Cardinal.aleph0) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Cardinal.mk Empty = Cardinal.aleph0) → ¬(Finite Empty) := by
      intro h1
      exact (TopologyByExample.not_finite_of_cardinalityAleph0 h1 : ¬(Finite Empty))
    have v_countably_infinite : ¬(Cardinal.mk Empty = Cardinal.aleph0) := fun hj ↦ (i_2 hj) v_finite
    exact v_countably_infinite
  have s2 : ¬(Cardinal.mk Unit = Cardinal.aleph0) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Cardinal.mk Unit = Cardinal.aleph0) → ¬(Finite Unit) := by
      intro h1
      exact (TopologyByExample.not_finite_of_cardinalityAleph0 h1 : ¬(Finite Unit))
    have v_countably_infinite : ¬(Cardinal.mk Unit = Cardinal.aleph0) := fun hj ↦ (i_2 hj) v_finite
    exact v_countably_infinite
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.Homeomorph.cardinalityAleph0_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.Homeomorph.cardinalityAleph0_iff h.some).1 hx)

/-- Application of `paracompact-regular-implies-normal`. -/
@[nolint unusedArguments]
theorem imp0385 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [RegularSpace X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_regularSpace

/-- Application of `submetrizable-implies-gdelta-diagonal`. -/
@[nolint unusedArguments]
theorem imp0386 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    IsGδ (Set.diagonal X) :=
    TopologyByExample.gdeltaDiagonal_of_submetrizable

/-- Application of `semi-hausdorff-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0387 (X : Type u) [TopologicalSpace X] [TopologyByExample.SemiHausdorffSpace X] :
    T1Space X :=
    TopologyByExample.SemiHausdorffSpace.t1

/-- Application of `has-focal-point-implies-ultraconnected`. -/
@[nolint unusedArguments]
theorem imp0388 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.HasFocalPoint.ultraconnected

/-- Application of `ultraconnected-implies-strongly-connected`. -/
@[nolint unusedArguments]
theorem imp0389 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    inferInstance

/-- Application of `proximal-implies-completely-regular`. -/
@[nolint unusedArguments]
theorem imp0390 (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.ProximalSpace.completelyRegular

/-- Application of `strongly-connected-completely-regular-implies-indiscrete`. -/
@[nolint unusedArguments]
theorem imp0391 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [CompletelyRegularSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_stronglyConnectedSpace_of_completelyRegularSpace

/-- Application of `locally-contractible-implies-lc`. -/
@[nolint unusedArguments]
theorem imp0392 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    LocallyContractibleSpace (X) :=
    TopologyByExample.LocalHomotopy.lc_of_local h1

/-- Application of `topological-manifold-implies-locally-n-euclidean`. -/
@[nolint unusedArguments]
theorem imp0393 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.dimension h1

/-- Application of `locally-n-euclidean-implies-locally-euclidean`. -/
@[nolint unusedArguments]
theorem imp0394 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) :
    TopologyByExample.LocalModels.Variable false X :=
    TopologyByExample.LocalModels.Fixed.variable h1

/-- Application of `topological-manifold-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0395 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) :
    T2Space X :=
    TopologyByExample.LocalModels.hausdorff h1

/-- Application of `totally-path-disconnected-locally-path-connected-implies-discrete`. -/
@[nolint unusedArguments]
theorem imp0396 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [LocallyPathConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.TotallyPathDisconnectedSpace.discreteTopology

/-- Application of `discrete-implies-scattered`. -/
@[nolint unusedArguments]
theorem imp0397 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.ScatteredSpace X :=
    inferInstance

/-- Application of `topological-manifold-implies-second-countable`. -/
@[nolint unusedArguments]
theorem imp0398 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) :
    SecondCountableTopology X :=
    TopologyByExample.LocalModels.countable_base h1

/-- Application of `scattered-second-countable-implies-countable`. -/
@[nolint unusedArguments]
theorem imp0399 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
    TopologyByExample.PolishSpaces.scattered_secondCountable_countable

/-- Application of `ultrametrizable-implies-metrizable`. -/
@[nolint unusedArguments]
theorem imp0400 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltrametrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizable_of_ultrametrizable

/-- Application of `open-path-components-implies-open-components`. -/
@[nolint unusedArguments]
theorem imp0401 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.LocalHomotopy.components_of_paths h1

/-- Application of `ultrametrizable-implies-ultranormal`. -/
@[nolint unusedArguments]
theorem imp0402 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltrametrizableSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.ultranormal_of_ultrametrizable

/-- Application of `metrizable-implies-monotonically-normal`. -/
@[nolint unusedArguments]
theorem imp0403 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    TopologyByExample.monotoneNormal_of_metrizable

/-- Application of `monotonically-normal-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0404 (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    T1Space X :=
    TopologyByExample.t1_of_monotoneNormal

/-- Application of `first-countable-p-space-implies-alexandrov`. -/
@[nolint unusedArguments]
theorem imp0405 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.PSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_pSpace_alexandrovDiscrete

/-- Application of `alexandrov-implies-b-space`. -/
@[nolint unusedArguments]
theorem imp0406 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.BSpace X :=
    TopologyByExample.bSpace_of_alexandrovDiscrete

/-- Application of `b-space-implies-c-space`. -/
@[nolint unusedArguments]
theorem imp0407 (X : Type u) [TopologicalSpace X] [TopologyByExample.BSpace X] :
    TopologyByExample.CSpace X :=
    TopologyByExample.cSpace_of_bSpace

/-- Application of `t1-implies-d-space`. -/
@[nolint unusedArguments]
theorem imp0408 (X : Type u) [TopologicalSpace X] [T1Space X] :
    TopologyByExample.DSpace X :=
    TopologyByExample.dSpace_of_t1Space

/-- Application of `c-space-d-space-implies-scott`. -/
@[nolint unusedArguments]
theorem imp0409 (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.ScottTopologySpace X :=
    TopologyByExample.scottTopologySpace_of_cSpace_of_dSpace

/-- Application of `discrete-implies-zero-dimensional`. -/
@[nolint unusedArguments]
theorem imp0410 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ZeroDimensionalSpace X :=
    inferInstance

/-- Application of `door-implies-t0`. -/
@[nolint unusedArguments]
theorem imp0411 (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] :
    T0Space X :=
    TopologyByExample.DoorSpace.t0

/-- Application of `door-t2-not-discrete-implies-almost-discrete`. -/
@[nolint unusedArguments]
theorem imp0412 (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [T2Space X] (h3 : ¬(DiscreteTopology X)) :
    TopologyByExample.AlmostDiscreteSpace X :=
    TopologyByExample.DoorSpace.almostDiscrete h3

/-- Application of `almost-discrete-t1-implies-zero-dimensional`. -/
@[nolint unusedArguments]
theorem imp0413 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [T1Space X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensional_of_almostDiscrete

/-- Application of `2-markov-menger-implies-strategically-menger`. -/
@[nolint unusedArguments]
theorem imp0414 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .two X) :
    TopologyByExample.CoverGames.Wins .point .fin .history X :=
    TopologyByExample.CoverGames.Wins.history h1

/-- Application of `sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence`. -/
@[nolint unusedArguments]
theorem imp0415 (X : Type u) [TopologicalSpace X] [SeqCompactSpace X] (h2 : ¬(Finite X)) :
    TopologyByExample.HasNontrivialConvergentSequence X :=
    TopologyByExample.CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence h2

/-- Application of `unique-path-class-implies-path-connected`. -/
@[nolint unusedArguments]
theorem imp0416 (X : Type u) [TopologicalSpace X] (h1 : IsEmpty X ∨ SimplyConnectedSpace X) :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathPreconnectedSpace_of_uniquePathClass h1

/-- Application of `construction_induced.subsingleton-characterisation.locally-orderable.True`. -/
@[nolint unusedArguments]
theorem imp0417 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyOrderableSpace X := by
  have s1 : TopologyByExample.LocallyOrderableSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := by
      intro h1
      exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder)
    have v_linearly_orderable : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := (i_2 v_discrete)
    have i_3 : (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) → TopologyByExample.LocallyOrderableSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyOrderableSpace.of_orderable h1 : TopologyByExample.LocallyOrderableSpace Empty)
    have v_locally_orderable : TopologyByExample.LocallyOrderableSpace Empty := (i_3 v_linearly_orderable)
    exact v_locally_orderable
  have s2 : TopologyByExample.LocallyOrderableSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
      intro h1
      exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have v_linearly_orderable : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := (i_2 v_discrete)
    have i_3 : (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) → TopologyByExample.LocallyOrderableSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyOrderableSpace.of_orderable h1 : TopologyByExample.LocallyOrderableSpace Unit)
    have v_locally_orderable : TopologyByExample.LocallyOrderableSpace Unit := (i_3 v_linearly_orderable)
    exact v_locally_orderable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyOrderableSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyOrderableSpace_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.locally-path-connected.True`. -/
@[nolint unusedArguments]
theorem imp0418 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    LocallyPathConnectedSpace X := by
  have s1 : LocallyPathConnectedSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyPathConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyPathConnected : LocallyPathConnectedSpace Empty)
    have v_locally_path_connected : LocallyPathConnectedSpace Empty := (i_1 v_cw_complex)
    exact v_locally_path_connected
  have s2 : LocallyPathConnectedSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → LocallyPathConnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyPathConnected : LocallyPathConnectedSpace Unit)
    have v_locally_path_connected : LocallyPathConnectedSpace Unit := (i_1 v_cw_complex)
    exact v_locally_path_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyPathConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyPathConnectedSpace_iff h.some).2 s2

/-- Application of `regular-implies-r0`. -/
@[nolint unusedArguments]
theorem imp0419 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_regularSpace

/-- Application of `alexandrov-r0-implies-partition-topology`. -/
@[nolint unusedArguments]
theorem imp0420 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [R0Space X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.PartitionTopologySpace.of_alexandrov_r0

/-- Application of `sigma-locally-finite-base-implies-sigma-locally-finite-k-network`. -/
@[nolint unusedArguments]
theorem imp0421 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis

/-- Application of `continuum-space-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0422 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.toT2 h1

/-- Application of `continuum-space-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0423 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    CompactSpace X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.toCompact h1

/-- Application of `metrizable-implies-locally-metrizable`. -/
@[nolint unusedArguments]
theorem imp0424 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocallyMetrizableSpace.of_metrizable

/-- Application of `locally-metrizable-implies-locally-pseudometrizable`. -/
@[nolint unusedArguments]
theorem imp0425 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable

/-- Application of `weak-hausdorff-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0426 (X : Type u) [TopologicalSpace X] [TopologyByExample.WeakHausdorffSpace X] :
    T1Space X :=
    TopologyByExample.t1_of_weakHausdorff

/-- Application of `alexandrov-t1-implies-discrete`. -/
@[nolint unusedArguments]
theorem imp0427 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance

/-- Application of `discrete-implies-locally-arc-connected`. -/
@[nolint unusedArguments]
theorem imp0428 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    inferInstance

/-- Application of `hereditarily-separable-implies-countable-tightness`. -/
@[nolint unusedArguments]
theorem imp0429 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight

/-- Application of `p-space-regular-zero-dimensional`. -/
@[nolint unusedArguments]
theorem imp0430 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [RegularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PSpace.zeroDimensionalSpace

/-- Application of `locally-half-line-implies-locally-n-euclidean-half-space`. -/
@[nolint unusedArguments]
theorem imp0431 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.half_fixed h1

/-- Application of `locally-euclidean-half-space-implies-locally-metrizable`. -/
@[nolint unusedArguments]
theorem imp0432 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocalModels.Variable.local_metric_space h1

/-- Application of `strongly-connected-implies-basically-disconnected`. -/
@[nolint unusedArguments]
theorem imp0433 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.stronglyConnected_basicallyDisconnected

/-- Application of `cech-complete-implies-tychonoff-space`. -/
@[nolint unusedArguments]
theorem imp0434 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    TopologyByExample.tychonoff_of_cech

/-- Application of `tychonoff-implies-completely-regular`. -/
@[nolint unusedArguments]
theorem imp0435 (X : Type u) [TopologicalSpace X] (h1 : CompletelyRegularSpace X ∧ T2Space X) :
    CompletelyRegularSpace X :=
    TopologyByExample.PropertyCombinations.Tychonoff.toCompletelyRegular h1

/-- Application of `tychonoff-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0436 (X : Type u) [TopologicalSpace X] (h1 : CompletelyRegularSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.Tychonoff.toT2 h1

/-- Application of `hereditarily-lindelof-implies-lindelof`. -/
@[nolint unusedArguments]
theorem imp0437 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    LindelofSpace X :=
    inferInstance

/-- Application of `eberlein-compact-implies-corson-compact`. -/
@[nolint unusedArguments]
theorem imp0438 (X : Type u) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] :
    TopologyByExample.CorsonCompactSpace X :=
    TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact

/-- Application of `sequentially-compact-implies-countably-compact`. -/
@[nolint unusedArguments]
theorem imp0439 (X : Type u) [TopologicalSpace X] [SeqCompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance

/-- Application of `countably-compact-implies-pseudocompact`. -/
@[nolint unusedArguments]
theorem imp0440 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.PseudocompactSpace X :=
    inferInstance

/-- Application of `realcompact-pseudocompact-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0441 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] [TopologyByExample.PseudocompactSpace X] :
    CompactSpace X :=
    TopologyByExample.RealcompactSpace.compactSpace

/-- Application of `locally-one-euclidean-implies-locally-n-euclidean`. -/
@[nolint unusedArguments]
theorem imp0442 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.real_fixed h1

/-- Application of `totally-path-disconnected-finitely-generated-homology-implies-finite`. -/
@[nolint unusedArguments]
theorem imp0443 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.FinitelyGeneratedHomologySpace X] :
    Finite X :=
    TopologyByExample.TotallyPathDisconnectedSpace.finite_of_finitelyGeneratedHomology

/-- Application of `finite-t1-implies-linearly-orderable`. -/
@[nolint unusedArguments]
theorem imp0444 (X : Type u) [TopologicalSpace X] [Finite X] [T1Space X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.CompactHausdorff.finite_t1_linearlyOrderable

/-- Application of `t-d-c-space-implies-alexandrov`. -/
@[nolint unusedArguments]
theorem imp0445 (X : Type u) [TopologicalSpace X] [TopologyByExample.TDSpace X] [TopologyByExample.CSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_tdSpace_of_cSpace

/-- Application of `rationally-acyclic-implies-connected`. -/
@[nolint unusedArguments]
theorem imp0446 (X : Type u) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.CWComplexes.rationallyAcyclic_connected

/-- Application of `connected-rothberger-implies-strongly-connected`. -/
@[nolint unusedArguments]
theorem imp0447 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .sequence X) :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.CoverGames.strongly_connected h2

/-- Application of `completely-normal-hausdorff-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0448 (X : Type u) [TopologicalSpace X] (h1 : CompletelyNormalSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.toT2 h1

/-- Application of `first-countable-t1-implies-gdelta-points`. -/
@[nolint unusedArguments]
theorem imp0449 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_firstCountable

/-- Application of `discrete-implies-locally-finite`. -/
@[nolint unusedArguments]
theorem imp0450 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.LocallyFiniteSpace.of_discrete

/-- Application of `locally-finite-implies-alexandrov`. -/
@[nolint unusedArguments]
theorem imp0451 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.LocallyFiniteSpace.alexandrov

/-- Application of `compact-open-basis-implies-locally-compact`. -/
@[nolint unusedArguments]
theorem imp0452 (X : Type u) [TopologicalSpace X] [PrespectralSpace X] :
    LocallyCompactSpace X :=
    inferInstance

/-- Application of `linearly-orderable-implies-completely-normal`. -/
@[nolint unusedArguments]
theorem imp0453 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    CompletelyNormalSpace X :=
    by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact OrderTopology.completelyNormalSpace

/-- Application of `dyadic-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0454 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    T2Space X :=
    TopologyByExample.CompactHausdorff.dyadic_t2

/-- Application of `simply-connected-implies-path-connected`. -/
@[nolint unusedArguments]
theorem imp0455 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_pathPreconnected

/-- Application of `path-connected-scattered-implies-strongly-connected`. -/
@[nolint unusedArguments]
theorem imp0456 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_scatteredSpace

/-- Application of `strategically-rothberger-implies-rothberger`. -/
@[nolint unusedArguments]
theorem imp0457 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.CoverGames.Wins .point .one .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1

/-- Application of `rothberger-implies-menger`. -/
@[nolint unusedArguments]
theorem imp0458 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- Application of `pseudometrizable-implies-regular`. -/
@[nolint unusedArguments]
theorem imp0459 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    RegularSpace X :=
    inferInstance

/-- Application of `strategically-rothberger-implies-strategically-menger`. -/
@[nolint unusedArguments]
theorem imp0460 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.CoverGames.Wins .point .fin .history X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- Application of `sigma-compact-implies-sigma-relatively-compact`. -/
@[nolint unusedArguments]
theorem imp0461 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CoverGames.SigmaRelative X :=
    TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact

/-- Application of `pseudometrizable-implies-embeds-in-w-group`. -/
@[nolint unusedArguments]
theorem imp0462 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    TopologyByExample.PointGames.pseudometrizable_group

/-- Application of `completely-metrizable-implies-cech-complete`. -/
@[nolint unusedArguments]
theorem imp0463 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologyByExample.CechCompleteSpace X :=
    TopologyByExample.CechCompleteSpace.of_completelyMetrizable

/-- Application of `locally-pseudometrizable-implies-first-countable`. -/
@[nolint unusedArguments]
theorem imp0464 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.firstCountable

/-- Application of `regular-weakly-locally-compact-implies-locally-relatively-compact`. -/
@[nolint unusedArguments]
theorem imp0465 (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace

/-- Application of `construction_induced.subsingleton-characterisation.countably-compact.True`. -/
@[nolint unusedArguments]
theorem imp0466 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CountablyCompactSpace X := by
  have s1 : CountablyCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → CountablyCompactSpace Empty := by
      intro h1
      exact (inferInstance : CountablyCompactSpace Empty)
    have v_countably_compact : CountablyCompactSpace Empty := (i_3 v_compact)
    exact v_countably_compact
  have s2 : CountablyCompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → CountablyCompactSpace Unit := by
      intro h1
      exact (inferInstance : CountablyCompactSpace Unit)
    have v_countably_compact : CountablyCompactSpace Unit := (i_2 v_compact)
    exact v_countably_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countablyCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countablyCompactSpace_iff h.some).2 s2

/-- Application of `locally-embedded-arc-connected-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0467 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    T1Space X :=
    TopologyByExample.EmbeddedArcs.local_t1

/-- Application of `lindelof-countably-compact-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0468 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
    LindelofSpace.compactSpace

/-- Application of `compact-implies-omega-bounded`. -/
@[nolint unusedArguments]
theorem imp0469 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ∀ s : Set X, s.Countable → IsCompact (closure s) :=
    fun _ _ ↦ isClosed_closure.isCompact

/-- Application of `embeddable-in-euclidean-space-implies-metrizable`. -/
@[nolint unusedArguments]
theorem imp0470 (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.EuclideanEmbeddable.metrizable

/-- Application of `perfectly-normal-t1-implies-gdelta-points`. -/
@[nolint unusedArguments]
theorem imp0471 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_perfectlyNormal

/-- Application of `markov-rothberger-implies-strategically-rothberger`. -/
@[nolint unusedArguments]
theorem imp0472 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .point .one .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1

/-- Application of `metrizable-implies-paracompact`. -/
@[nolint unusedArguments]
theorem imp0473 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace

/-- Application of `countable-completely-regular-implies-zero-dimensional`. -/
@[nolint unusedArguments]
theorem imp0474 (X : Type u) [TopologicalSpace X] [Countable X] [CompletelyRegularSpace X] :
    ZeroDimensionalSpace X :=
    inferInstance

/-- Application of `embeddable-in-euclidean-space-implies-second-countable`. -/
@[nolint unusedArguments]
theorem imp0475 (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] :
    SecondCountableTopology X :=
    TopologyByExample.EuclideanEmbeddable.second_countable

/-- Application of `regular-normal-finite-cantor-bendixson-rank-implies-zero-dimensional`. -/
@[nolint unusedArguments]
theorem imp0476 (X : Type u) [TopologicalSpace X] [RegularSpace X] [NormalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_regularSpace_of_normalSpace_of_finiteCBRank

/-- Application of `finite-cantor-bendixson-rank-implies-scattered`. -/
@[nolint unusedArguments]
theorem imp0477 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.scatteredSpace_of_finiteCantorBendixsonRankSpace

/-- Application of `scattered-implies-t0`. -/
@[nolint unusedArguments]
theorem imp0478 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance

/-- Application of `has-generic-point-implies-hyperconnected`. -/
@[nolint unusedArguments]
theorem imp0479 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    PreirreducibleSpace X :=
    TopologyByExample.HasGenericPoint.hyperconnected

/-- Application of `hyperconnected-implies-countable-chain-condition`. -/
@[nolint unusedArguments]
theorem imp0480 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_preirreducibleSpace

/-- Application of `countable-chain-condition-sigma-locally-finite-base-implies-second-countable`. -/
@[nolint unusedArguments]
theorem imp0481 (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc h1

/-- Application of `locally-finite-implies-locally-countable`. -/
@[nolint unusedArguments]
theorem imp0482 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.LocallyCountableSpace X :=
    TopologyByExample.LocallyFiniteSpace.locally_countable

/-- Application of `locally-countable-lindelof-implies-countable`. -/
@[nolint unusedArguments]
theorem imp0483 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [LindelofSpace X] :
    Countable X :=
    TopologyByExample.LocallyCountableSpace.countable

/-- Application of `finite-implies-finitely-many-open-sets`. -/
@[nolint unusedArguments]
theorem imp0484 (X : Type u) [TopologicalSpace X] [Finite X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologyByExample.FiniteOpens.of_finite

/-- Application of `connected-locally-path-connected-implies-path-connected`. -/
@[nolint unusedArguments]
theorem imp0485 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathPreconnectedSpace_of_locallyPathConnectedSpace

/-- Application of `fully-t4-implies-countably-paracompact`. -/
@[nolint unusedArguments]
theorem imp0486 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.FullyT4Space.countablyParacompactSpace

/-- Application of `dowker-implies-not-countably-paracompact`. -/
@[nolint unusedArguments]
theorem imp0487 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.DowkerSpace (X)) :
    ¬(TopologyByExample.CountablyParacompactSpace X) :=
    TopologyByExample.DowkerSpace.not_countablyParacompact h1

/-- Application of `construction_induced.subsingleton-characterisation.closed-discrete-continuum.False`. -/
@[nolint unusedArguments]
theorem imp0488 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := by
  have s1 : ¬(∃ s : Set Empty, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologicalSpace.SeparableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Empty)
    have v_separable : TopologicalSpace.SeparableSpace Empty := (i_2 v_second_countable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_3 v_cw_complex)
    have i_4 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_4 v_cw_complex)
    have i_5 : (ParacompactSpace Empty) → (T2Space Empty) → NormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_5 v_paracompact v_t2)
    have i_6 : (TopologicalSpace.SeparableSpace Empty) → (∃ s : Set Empty, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → ¬(NormalSpace Empty) := by
      intro h1 h2
      exact (TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le h2 : ¬(NormalSpace Empty))
    have v_closed_discrete_continuum : ¬(∃ s : Set Empty, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := fun hj ↦ (i_6 v_separable hj) v_normal
    exact v_closed_discrete_continuum
  have s2 : ¬(∃ s : Set Unit, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → TopologicalSpace.SeparableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Unit)
    have v_separable : TopologicalSpace.SeparableSpace Unit := (i_2 v_second_countable)
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_3 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_3 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_4 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_4 v_cw_complex)
    have i_5 : (CompactSpace Unit) → (T2Space Unit) → NormalSpace Unit := by
      intro h1 h2
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_5 v_compact v_t2)
    have i_6 : (TopologicalSpace.SeparableSpace Unit) → (∃ s : Set Unit, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → ¬(NormalSpace Unit) := by
      intro h1 h2
      exact (TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le h2 : ¬(NormalSpace Unit))
    have v_closed_discrete_continuum : ¬(∃ s : Set Unit, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := fun hj ↦ (i_6 v_separable hj) v_normal
    exact v_closed_discrete_continuum
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.Homeomorph.exists_closed_discrete_continuum_le_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.Homeomorph.exists_closed_discrete_continuum_le_iff h.some).1 hx)

/-- Application of `indiscrete-nontrivial-implies-not-has-closed-point`. -/
@[nolint unusedArguments]
theorem imp0489 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] (h2 : ¬(Subsingleton X)) :
    ¬(TopologyByExample.HasClosedPoint X) :=
    TopologyByExample.indiscrete_not_subsingleton_not_hasClosedPoint h2

/-- Application of `closed-discrete-continuum-implies-has-closed-point`. -/
@[nolint unusedArguments]
theorem imp0490 (X : Type u) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.SizeTwoGapResolutions.hasClosedPoint_of_closedDiscreteContinuum h1

/-- Application of `construction_induced.subsingleton-characterisation.countable-extent.True`. -/
@[nolint unusedArguments]
theorem imp0491 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  have s1 : ∀ s : Set Empty, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → LindelofSpace Empty := by
      intro h1
      exact (inferInstance : LindelofSpace Empty)
    have v_lindelof : LindelofSpace Empty := (i_2 v_second_countable)
    have i_3 : (LindelofSpace Empty) → ∀ s : Set Empty, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
      intro h1
      exact (TopologyByExample.countableExtent_of_lindelofSpace : ∀ s : Set Empty, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    have v_countable_extent : ∀ s : Set Empty, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := (i_3 v_lindelof)
    exact v_countable_extent
  have s2 : ∀ s : Set Unit, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → LindelofSpace Unit := by
      intro h1
      exact (inferInstance : LindelofSpace Unit)
    have v_lindelof : LindelofSpace Unit := (i_2 v_second_countable)
    have i_3 : (LindelofSpace Unit) → ∀ s : Set Unit, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
      intro h1
      exact (TopologyByExample.countableExtent_of_lindelofSpace : ∀ s : Set Unit, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))
    have v_countable_extent : ∀ s : Set Unit, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := (i_3 v_lindelof)
    exact v_countable_extent
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableExtent_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableExtent_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.alpha-4.True`. -/
@[nolint unusedArguments]
theorem imp0492 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.Alpha.Space .four X := by
  have s1 : TopologyByExample.Alpha.Space .four Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → TopologyByExample.Alpha.Space .one Empty := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Empty)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Empty := (i_3 v_first_countable)
    have i_4 : (TopologyByExample.Alpha.Space .one Empty) → TopologyByExample.Alpha.Space .half Empty := by
      intro h1
      exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half Empty)
    have v_alpha_1_5 : TopologyByExample.Alpha.Space .half Empty := (i_4 v_alpha_1)
    have i_5 : (TopologyByExample.Alpha.Space .half Empty) → TopologyByExample.Alpha.Space .two Empty := by
      intro h1
      exact (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two Empty)
    have v_alpha_2 : TopologyByExample.Alpha.Space .two Empty := (i_5 v_alpha_1_5)
    have i_6 : (TopologyByExample.Alpha.Space .two Empty) → TopologyByExample.Alpha.Space .three Empty := by
      intro h1
      exact (TopologyByExample.Alpha.two_three h1 : TopologyByExample.Alpha.Space .three Empty)
    have v_alpha_3 : TopologyByExample.Alpha.Space .three Empty := (i_6 v_alpha_2)
    have i_7 : (TopologyByExample.Alpha.Space .three Empty) → TopologyByExample.Alpha.Space .four Empty := by
      intro h1
      exact (TopologyByExample.Alpha.three_four h1 : TopologyByExample.Alpha.Space .four Empty)
    have v_alpha_4 : TopologyByExample.Alpha.Space .four Empty := (i_7 v_alpha_3)
    exact v_alpha_4
  have s2 : TopologyByExample.Alpha.Space .four Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → TopologyByExample.Alpha.Space .one Unit := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Unit)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Unit := (i_3 v_first_countable)
    have i_4 : (TopologyByExample.Alpha.Space .one Unit) → TopologyByExample.Alpha.Space .half Unit := by
      intro h1
      exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half Unit)
    have v_alpha_1_5 : TopologyByExample.Alpha.Space .half Unit := (i_4 v_alpha_1)
    have i_5 : (TopologyByExample.Alpha.Space .half Unit) → TopologyByExample.Alpha.Space .two Unit := by
      intro h1
      exact (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two Unit)
    have v_alpha_2 : TopologyByExample.Alpha.Space .two Unit := (i_5 v_alpha_1_5)
    have i_6 : (TopologyByExample.Alpha.Space .two Unit) → TopologyByExample.Alpha.Space .three Unit := by
      intro h1
      exact (TopologyByExample.Alpha.two_three h1 : TopologyByExample.Alpha.Space .three Unit)
    have v_alpha_3 : TopologyByExample.Alpha.Space .three Unit := (i_6 v_alpha_2)
    have i_7 : (TopologyByExample.Alpha.Space .three Unit) → TopologyByExample.Alpha.Space .four Unit := by
      intro h1
      exact (TopologyByExample.Alpha.three_four h1 : TopologyByExample.Alpha.Space .four Unit)
    have v_alpha_4 : TopologyByExample.Alpha.Space .four Unit := (i_7 v_alpha_3)
    exact v_alpha_4
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s1
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s2

/-- Application of `indiscrete-t0-implies-subsingleton`. -/
@[nolint unusedArguments]
theorem imp0493 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [T0Space X] :
    Subsingleton X :=
    subsingleton_iff_indiscreteTopology.2 inferInstance

/-- Application of `construction_induced.subsingleton-characterisation.alpha-1.True`. -/
@[nolint unusedArguments]
theorem imp0494 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.Alpha.Space .one X := by
  have s1 : TopologyByExample.Alpha.Space .one Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → TopologyByExample.Alpha.Space .one Empty := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Empty)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Empty := (i_3 v_first_countable)
    exact v_alpha_1
  have s2 : TopologyByExample.Alpha.Space .one Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → TopologyByExample.Alpha.Space .one Unit := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Unit)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Unit := (i_3 v_first_countable)
    exact v_alpha_1
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s1
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s2

/-- Application of `cw-complex-implies-locally-path-connected`. -/
@[nolint unusedArguments]
theorem imp0495 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_locallyPathConnected

/-- Application of `compact-hausdorff-implies-realcompact`. -/
@[nolint unusedArguments]
theorem imp0496 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.RealcompactSpace.of_compactSpace

/-- Application of `realcompact-implies-completely-regular`. -/
@[nolint unusedArguments]
theorem imp0497 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    CompletelyRegularSpace X :=
    inferInstance

/-- Application of `continuum-space-implies-connected`. -/
@[nolint unusedArguments]
theorem imp0498 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    PreconnectedSpace X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.toConnected h1

/-- Application of `nondegenerate-implies-not-subsingleton`. -/
@[nolint unusedArguments]
theorem imp0499 (X : Type u) [TopologicalSpace X] [Nontrivial X] :
    ¬(Subsingleton X) :=
    not_subsingleton_iff_nontrivial.2 inferInstance

/-- Application of `indiscrete-implies-second-countable`. -/
@[nolint unusedArguments]
theorem imp0500 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    SecondCountableTopology X :=
    inferInstance

/-- Application of `almost-discrete-implies-door`. -/
@[nolint unusedArguments]
theorem imp0501 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.DoorSpace X :=
    TopologyByExample.DoorSpace.of_almostDiscrete

/-- Application of `r0-t0-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0502 (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance

/-- Application of `almost-discrete-implies-scattered`. -/
@[nolint unusedArguments]
theorem imp0503 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.SampleTrivialResolutions.scattered_of_almostDiscrete

/-- Application of `scattered-t1-implies-totally-disconnected`. -/
@[nolint unusedArguments]
theorem imp0504 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] :
    TotallyDisconnectedSpace X :=
    inferInstance

/-- Application of `almost-discrete-implies-not-discrete`. -/
@[nolint unusedArguments]
theorem imp0505 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    ¬(DiscreteTopology X) :=
    TopologyByExample.AlmostDiscreteSpace.not_discreteTopology

/-- Application of `subsingleton-implies-abelian-homeomorphism-group`. -/
@[nolint unusedArguments]
theorem imp0506 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_abelianHomeomorphismGroup

/-- Application of `k-omega-1-space-implies-k1-space`. -/
@[nolint unusedArguments]
theorem imp0507 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) :
    CompactlyCoherentSpace X :=
    TopologyByExample.CompactTests.omega_one h1

/-- Application of `k1-space-k1-hausdorff-implies-k3-space`. -/
@[nolint unusedArguments]
theorem imp0508 (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.one_three

/-- Application of `subsingleton-implies-torsion-homeomorphism-group`. -/
@[nolint unusedArguments]
theorem imp0509 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TorsionHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_torsionHomeomorphismGroup

/-- Application of `compact-t2-implies-connected-quasicomponents`. -/
@[nolint unusedArguments]
theorem imp0510 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_compact

/-- Application of `k2-space-weak-hausdorff-implies-cgwh`. -/
@[nolint unusedArguments]
theorem imp0511 (X : Type u) [TopologicalSpace X] [CompactlyGeneratedSpace X] [TopologyByExample.WeakHausdorffSpace X] :
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X :=
    TopologyByExample.cgwh_of_compactlyGenerated_weakHausdorff

/-- Application of `construction_induced.subsingleton-characterisation.submetacompact.True`. -/
@[nolint unusedArguments]
theorem imp0512 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SubmetacompactSpace X := by
  have s1 : TopologyByExample.SubmetacompactSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (ParacompactSpace Empty) → TopologyByExample.MetacompactSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.MetacompactSpace Empty)
    have v_metacompact : TopologyByExample.MetacompactSpace Empty := (i_2 v_paracompact)
    have i_3 : (TopologyByExample.MetacompactSpace Empty) → TopologyByExample.SubmetacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.submeta_of_metacompact : TopologyByExample.SubmetacompactSpace Empty)
    have v_submetacompact : TopologyByExample.SubmetacompactSpace Empty := (i_3 v_metacompact)
    exact v_submetacompact
  have s2 : TopologyByExample.SubmetacompactSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → ParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Unit)
    have v_paracompact : ParacompactSpace Unit := (i_1 v_cw_complex)
    have i_2 : (ParacompactSpace Unit) → TopologyByExample.MetacompactSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.MetacompactSpace Unit)
    have v_metacompact : TopologyByExample.MetacompactSpace Unit := (i_2 v_paracompact)
    have i_3 : (TopologyByExample.MetacompactSpace Unit) → TopologyByExample.SubmetacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.submeta_of_metacompact : TopologyByExample.SubmetacompactSpace Unit)
    have v_submetacompact : TopologyByExample.SubmetacompactSpace Unit := (i_3 v_metacompact)
    exact v_submetacompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.submeta_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.submeta_iff h.some).2 s2

/-- Application of `lindelof-implies-para-lindelof`. -/
@[nolint unusedArguments]
theorem imp0513 (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    TopologyByExample.para_of_lindelof

/-- Application of `construction_induced.subsingleton-characterisation.meta-lindelof.True`. -/
@[nolint unusedArguments]
theorem imp0514 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.MetaLindelofSpace X := by
  have s1 : TopologyByExample.MetaLindelofSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (ParacompactSpace Empty) → TopologyByExample.MetacompactSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.MetacompactSpace Empty)
    have v_metacompact : TopologyByExample.MetacompactSpace Empty := (i_2 v_paracompact)
    have i_3 : (TopologyByExample.MetacompactSpace Empty) → TopologyByExample.MetaLindelofSpace Empty := by
      intro h1
      exact (TopologyByExample.meta_of_metacompact : TopologyByExample.MetaLindelofSpace Empty)
    have v_meta_lindelof : TopologyByExample.MetaLindelofSpace Empty := (i_3 v_metacompact)
    exact v_meta_lindelof
  have s2 : TopologyByExample.MetaLindelofSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → ParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Unit)
    have v_paracompact : ParacompactSpace Unit := (i_1 v_cw_complex)
    have i_2 : (ParacompactSpace Unit) → TopologyByExample.MetacompactSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.MetacompactSpace Unit)
    have v_metacompact : TopologyByExample.MetacompactSpace Unit := (i_2 v_paracompact)
    have i_3 : (TopologyByExample.MetacompactSpace Unit) → TopologyByExample.MetaLindelofSpace Unit := by
      intro h1
      exact (TopologyByExample.meta_of_metacompact : TopologyByExample.MetaLindelofSpace Unit)
    have v_meta_lindelof : TopologyByExample.MetaLindelofSpace Unit := (i_3 v_metacompact)
    exact v_meta_lindelof
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.metaL_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.metaL_iff h.some).2 s2

/-- Application of `at-least-four-points-implies-at-least-three-points`. -/
@[nolint unusedArguments]
theorem imp0515 (X : Type u) [TopologicalSpace X] (h1 : 4 ≤ Cardinal.mk X) :
    3 ≤ Cardinal.mk X :=
    TopologyByExample.SmallCardinalities.three_of_four h1

/-- Application of `connected-countable-implies-strongly-connected`. -/
@[nolint unusedArguments]
theorem imp0516 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [Countable X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_of_countable

/-- Application of `construction_induced.subsingleton-characterisation.toronto.True`. -/
@[nolint unusedArguments]
theorem imp0517 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.TorontoSpace X := by
  have s1 : TopologyByExample.TorontoSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.TorontoSpace Empty := by
      intro h1
      exact (TopologyByExample.TorontoSpace.of_discrete : TopologyByExample.TorontoSpace Empty)
    have v_toronto : TopologyByExample.TorontoSpace Empty := (i_2 v_discrete)
    exact v_toronto
  have s2 : TopologyByExample.TorontoSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.TorontoSpace Unit := by
      intro h1
      exact (TopologyByExample.TorontoSpace.of_discrete : TopologyByExample.TorontoSpace Unit)
    have v_toronto : TopologyByExample.TorontoSpace Unit := (i_2 v_discrete)
    exact v_toronto
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.TorontoSpace.invariant h.some).2 s1
  · exact (TopologyByExample.TorontoSpace.invariant h.some).2 s2

/-- Application of `discrete-implies-compact-open-homeo-group`. -/
@[nolint unusedArguments]
theorem imp0518 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.discrete_compactOpenHomeoGroup

/-- Application of `construction_induced.subsingleton-characterisation.at-least-four-points.False`. -/
@[nolint unusedArguments]
theorem imp0519 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(4 ≤ Cardinal.mk X) := by
  have s1 : ¬(4 ≤ Cardinal.mk Empty) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (3 ≤ Cardinal.mk Empty) → ¬(Subsingleton Empty) := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.not_subsingleton h1 : ¬(Subsingleton Empty))
    have v_at_least_three_points : ¬(3 ≤ Cardinal.mk Empty) := fun hj ↦ (i_1 hj) v_subsingleton
    have i_2 : (4 ≤ Cardinal.mk Empty) → 3 ≤ Cardinal.mk Empty := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.three_of_four h1 : 3 ≤ Cardinal.mk Empty)
    have v_at_least_four_points : ¬(4 ≤ Cardinal.mk Empty) := fun hj ↦ v_at_least_three_points (i_2 hj)
    exact v_at_least_four_points
  have s2 : ¬(4 ≤ Cardinal.mk Unit) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (3 ≤ Cardinal.mk Unit) → ¬(Subsingleton Unit) := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.not_subsingleton h1 : ¬(Subsingleton Unit))
    have v_at_least_three_points : ¬(3 ≤ Cardinal.mk Unit) := fun hj ↦ (i_1 hj) v_subsingleton
    have i_2 : (4 ≤ Cardinal.mk Unit) → 3 ≤ Cardinal.mk Unit := by
      intro h1
      exact (TopologyByExample.SmallCardinalities.three_of_four h1 : 3 ≤ Cardinal.mk Unit)
    have v_at_least_four_points : ¬(4 ≤ Cardinal.mk Unit) := fun hj ↦ v_at_least_three_points (i_2 hj)
    exact v_at_least_four_points
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.SmallCardinalities.four_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.SmallCardinalities.four_iff h.some).1 hx)

/-- Application of `linearly-orderable-implies-radial`. -/
@[nolint unusedArguments]
theorem imp0520 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.linearlyOrderable_radial h1

/-- Application of `markov-k-rothberger-implies-markov-k-menger`. -/
@[nolint unusedArguments]
theorem imp0521 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CoverGames.Wins .compact .fin .current X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- Application of `hereditarily-connected-implies-no-cut-point`. -/
@[nolint unusedArguments]
theorem imp0522 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    ¬(TopologyByExample.HasCutPoint X) :=
    TopologyByExample.HereditarilyConnectedSpace.not_hasCutPoint

/-- Application of `condition.nonempty.~discrete`. -/
@[nolint unusedArguments]
theorem imp0523 (X : Type u) [TopologicalSpace X] :
    (¬(DiscreteTopology X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h

/-- Application of `nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero`. -/
@[nolint unusedArguments]
theorem imp0524 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [Nonempty X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
    TopologyByExample.TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace

/-- Application of `homogeneous-implies-finitely-many-orbits`. -/
@[nolint unusedArguments]
theorem imp0525 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.homogeneous_finitelyManyOrbits

/-- Application of `subsingleton-implies-countable-homeomorphism-group`. -/
@[nolint unusedArguments]
theorem imp0526 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_countableHomeomorphismGroup

/-- Application of `embeds-in-w-group-implies-completely-regular`. -/
@[nolint unusedArguments]
theorem imp0527 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] :
    CompletelyRegularSpace X :=
    TopologyByExample.EmbedsInWGroup.completelyRegular

/-- Application of `linearly-orderable-countably-compact-implies-sequentially-compact`. -/
@[nolint unusedArguments]
theorem imp0528 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [CountablyCompactSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_exists_linearOrder h1

/-- Application of `sequentially-discrete-sequentially-compact-implies-finite`. -/
@[nolint unusedArguments]
theorem imp0529 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [SeqCompactSpace X] :
    Finite X :=
    TopologyByExample.SequentiallyDiscreteSpace.finite

/-- Application of `finite-implies-baire`. -/
@[nolint unusedArguments]
theorem imp0530 (X : Type u) [TopologicalSpace X] [Finite X] :
    BaireSpace X :=
    TopologyByExample.SizeTwoGapResolutions.baireSpace_of_finite

/-- Application of `countable-t1-second-category-implies-isolated-point`. -/
@[nolint unusedArguments]
theorem imp0531 (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] (h3 : ¬ IsMeagre (Set.univ : Set X)) :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.hasIsolatedPoint_of_countable_of_not_isMeagre_univ h3

/-- Application of `baire-not-second-category-implies-subsingleton`. -/
@[nolint unusedArguments]
theorem imp0532 (X : Type u) [TopologicalSpace X] [BaireSpace X] (h2 : ¬(¬ IsMeagre (Set.univ : Set X))) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_baireSpace_of_isMeagre_univ (not_not.mp h2)

/-- Application of `complete-linearly-orderable-implies-h-space`. -/
@[nolint unusedArguments]
theorem imp0533 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.completeLinearlyOrderable_admitsHSpace h1

/-- Application of `subsingleton-h-space-implies-contractible`. -/
@[nolint unusedArguments]
theorem imp0534 (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.AdmitsHSpaceStructure X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.subsingleton_admitsHSpaceStructure_contractible

/-- Application of `sequentially-discrete-linearly-orderable-implies-p-space`. -/
@[nolint unusedArguments]
theorem imp0535 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.PSpace X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.SequentiallyDiscreteSpace.pSpace_of_orderTopology

/-- Application of `p-space-weakly-locally-compact-discrete`. -/
@[nolint unusedArguments]
theorem imp0536 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] [WeaklyLocallyCompactSpace X] :
    DiscreteTopology X :=
    TopologyByExample.PSpace.discreteTopology_of_weaklyLocallyCompactSpace

/-- Application of `linearly-orderable-ccc-implies-first-countable`. -/
@[nolint unusedArguments]
theorem imp0537 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_linearlyOrderable_of_ccc h1 h2

/-- Application of `biconnected-not-t0-implies-finite`. -/
@[nolint unusedArguments]
theorem imp0538 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(T0Space X)) :
    Finite X :=
    TopologyByExample.BiconnectedSpace.finite_of_not_t0 h2

/-- Application of `totally-separated-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0539 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T2Space X :=
    inferInstance

/-- Application of `indiscrete-implies-finitely-many-open-sets`. -/
@[nolint unusedArguments]
theorem imp0540 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologyByExample.FiniteOpens.of_indiscrete

/-- Application of `locally-finite-implies-strongly-choquet`. -/
@[nolint unusedArguments]
theorem imp0541 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.locally_finite

/-- Application of `countably-compact-regular-implies-baire`. -/
@[nolint unusedArguments]
theorem imp0542 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [RegularSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_countablyCompactSpace_of_regularSpace

/-- Application of `construction_induced.subsingleton-characterisation.locally-connected.True`. -/
@[nolint unusedArguments]
theorem imp0543 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    LocallyConnectedSpace X := by
  have s1 : LocallyConnectedSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_1 v_cw_complex)
    exact v_locally_connected
  have s2 : LocallyConnectedSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → LocallyConnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Unit)
    have v_locally_connected : LocallyConnectedSpace Unit := (i_1 v_cw_complex)
    exact v_locally_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyConnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyConnectedSpace_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.finite-dimensional.True`. -/
@[nolint unusedArguments]
theorem imp0544 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FiniteDimensionalSpace X := by
  have s1 : TopologyByExample.FiniteDimensionalSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologyByExample.DimAtMostOneSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne : TopologyByExample.DimAtMostOneSpace Empty)
    have v_dim_at_most_one : TopologyByExample.DimAtMostOneSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologyByExample.DimAtMostOneSpace Empty) → TopologyByExample.FiniteDimensionalSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional : TopologyByExample.FiniteDimensionalSpace Empty)
    have v_finite_dimensional : TopologyByExample.FiniteDimensionalSpace Empty := (i_2 v_dim_at_most_one)
    exact v_finite_dimensional
  have s2 : TopologyByExample.FiniteDimensionalSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologyByExample.DimAtMostOneSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_dimAtMostOne : TopologyByExample.DimAtMostOneSpace Unit)
    have v_dim_at_most_one : TopologyByExample.DimAtMostOneSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologyByExample.DimAtMostOneSpace Unit) → TopologyByExample.FiniteDimensionalSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional : TopologyByExample.FiniteDimensionalSpace Unit)
    have v_finite_dimensional : TopologyByExample.FiniteDimensionalSpace Unit := (i_2 v_dim_at_most_one)
    exact v_finite_dimensional
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.finiteDimensionalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.finiteDimensionalSpace_iff h.some).2 s2

/-- Application of `ordinal-space-implies-linearly-orderable`. -/
@[nolint unusedArguments]
theorem imp0545 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.orderable_of_ordinal

/-- Application of `subsingleton-implies-indiscrete`. -/
@[nolint unusedArguments]
theorem imp0546 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    IndiscreteTopology X :=
    inferInstance

/-- Application of `construction_induced.subsingleton-characterisation.countable-dimensional.True`. -/
@[nolint unusedArguments]
theorem imp0547 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableDimensionalSpace X := by
  have s1 : TopologyByExample.CountableDimensionalSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologyByExample.CountableDimensionalSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_countableDimensional : TopologyByExample.CountableDimensionalSpace Empty)
    have v_countable_dimensional : TopologyByExample.CountableDimensionalSpace Empty := (i_1 v_embeddable_in_real_line)
    exact v_countable_dimensional
  have s2 : TopologyByExample.CountableDimensionalSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologyByExample.CountableDimensionalSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_countableDimensional : TopologyByExample.CountableDimensionalSpace Unit)
    have v_countable_dimensional : TopologyByExample.CountableDimensionalSpace Unit := (i_1 v_embeddable_in_real_line)
    exact v_countable_dimensional
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableDimensionalSpace_iff h.some).2 s2

/-- Application of `sequentially-discrete-implies-not-has-nontrivial-convergent-sequence`. -/
@[nolint unusedArguments]
theorem imp0548 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence

/-- Application of `sequential-no-injective-convergent-sequence-implies-alexandrov`. -/
@[nolint unusedArguments]
theorem imp0549 (X : Type u) [TopologicalSpace X] [SequentialSpace X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_sequentialSpace_of_not_hasNontrivialConvergentSequence h2

/-- Application of `locally-compact-implies-core-compact`. -/
@[nolint unusedArguments]
theorem imp0550 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] :
    TopologyByExample.CoreCompactSpace X :=
    TopologyByExample.coreCompactSpace_of_locallyCompactSpace

/-- Application of `separable-t2-implies-cardinality-at-most-2-to-c`. -/
@[nolint unusedArguments]
theorem imp0551 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [T2Space X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_of_separable_t2

/-- Application of `subsingleton-implies-finite-homeomorphism-group`. -/
@[nolint unusedArguments]
theorem imp0552 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_finiteHomeomorphismGroup

/-- Application of `acyclic-implies-rationally-acyclic`. -/
@[nolint unusedArguments]
theorem imp0553 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    TopologyByExample.RationallyAcyclicSpace X :=
    TopologyByExample.CWComplexes.acyclic_rationallyAcyclic

/-- Application of `cw-compact-rationally-acyclic-implies-fixed-point-property`. -/
@[nolint unusedArguments]
theorem imp0554 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.CWComplexes.cw_compact_rationallyAcyclic_fixedPointProperty

/-- Application of `fixed-point-property-implies-hfpp`. -/
@[nolint unusedArguments]
theorem imp0555 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.HomeoGroups.fixedPointProperty_hfpp

/-- Application of `construction_induced.subsingleton-characterisation.countable-tightness.True`. -/
@[nolint unusedArguments]
theorem imp0556 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountablyTightSpace X := by
  have s1 : TopologyByExample.CountablyTightSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → SequentialSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Empty)
    have v_sequential : SequentialSpace Empty := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Empty) → TopologyByExample.CountablyTightSpace Empty := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.sequential_countablyTight : TopologyByExample.CountablyTightSpace Empty)
    have v_countable_tightness : TopologyByExample.CountablyTightSpace Empty := (i_2 v_sequential)
    exact v_countable_tightness
  have s2 : TopologyByExample.CountablyTightSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → SequentialSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Unit)
    have v_sequential : SequentialSpace Unit := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Unit) → TopologyByExample.CountablyTightSpace Unit := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.sequential_countablyTight : TopologyByExample.CountablyTightSpace Unit)
    have v_countable_tightness : TopologyByExample.CountablyTightSpace Unit := (i_2 v_sequential)
    exact v_countable_tightness
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countablyTightSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countablyTightSpace_iff h.some).2 s2

/-- Application of `normal-p-space-implies-dim-at-most-one`. -/
@[nolint unusedArguments]
theorem imp0557 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.dimAtMostOne_of_normal_pSpace

/-- Application of `normal-finite-dimensional-implies-weakly-infinite-dimensional`. -/
@[nolint unusedArguments]
theorem imp0558 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.FiniteDimensionalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
    TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_of_normal_finiteDimensional

/-- Application of `biconnected-implies-connected`. -/
@[nolint unusedArguments]
theorem imp0559 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance

/-- Application of `scattered-no-isolated-implies-not-dispersion-point`. -/
@[nolint unusedArguments]
theorem imp0560 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.HasDispersionPoint X) :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_not_hasDispersionPoint h2

/-- Application of `t0-has-dispersion-point-implies-sober`. -/
@[nolint unusedArguments]
theorem imp0561 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.t0_hasDispersionPoint_soberSpace

/-- Application of `sober-hyperconnected-implies-baire`. -/
@[nolint unusedArguments]
theorem imp0562 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [PreirreducibleSpace X] :
    BaireSpace X :=
    TopologyByExample.SpecializationContractions.sober_hyperconnected_baire

/-- Application of `path-dispersion-not-hyperconnected-implies-ultraconnected`. -/
@[nolint unusedArguments]
theorem imp0563 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.HasDispersionPoint X] (h3 : ¬(PreirreducibleSpace X)) :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnectedSpace_of_path_dispersion_not_preirreducible h3

/-- Application of `ultraconnected-implies-normal`. -/
@[nolint unusedArguments]
theorem imp0564 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    NormalSpace X :=
    inferInstance

/-- Application of `t0-normal-dispersion-point-locally-connected-implies-scattered`. -/
@[nolint unusedArguments]
theorem imp0565 (X : Type u) [TopologicalSpace X] [T0Space X] [NormalSpace X] [TopologyByExample.HasDispersionPoint X] [LocallyConnectedSpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.scatteredSpace_of_t0_normal_hasDispersionPoint_locallyConnected

/-- Application of `zero-dimensional-lindelof-implies-dim-at-most-one`. -/
@[nolint unusedArguments]
theorem imp0566 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.zeroDimensional_lindelof_dimAtMostOne

/-- Application of `countable-endomorphisms-implies-countable`. -/
@[nolint unusedArguments]
theorem imp0567 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] :
    Countable X :=
    TopologyByExample.countable_of_countableEndomorphisms

/-- Application of `perfectly-normal-implies-countably-paracompact`. -/
@[nolint unusedArguments]
theorem imp0568 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace

/-- Application of `construction_induced.subsingleton-characterisation.cardinality-less-than-2-to-c.True`. -/
@[nolint unusedArguments]
theorem imp0569 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Cardinal.mk X < 2 ^ Cardinal.continuum := by
  have s1 : Cardinal.mk Empty < 2 ^ Cardinal.continuum := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_2 : (TopologyByExample.RigidSpace Empty) → T0Space Empty := by
      intro h1
      exact (TopologyByExample.rigid_t0Space : T0Space Empty)
    have v_t0 : T0Space Empty := (i_2 v_rigid)
    have i_3 : (SecondCountableTopology Empty) → (T0Space Empty) → Cardinal.mk Empty ≤ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum : Cardinal.mk Empty ≤ Cardinal.continuum)
    have v_cardinality_at_most_c : Cardinal.mk Empty ≤ Cardinal.continuum := (i_3 v_second_countable v_t0)
    have i_4 : (Cardinal.mk Empty ≤ Cardinal.continuum) → Cardinal.mk Empty < 2 ^ Cardinal.continuum := by
      intro h1
      exact (TopologyByExample.ltPowerContinuum_of_le_continuum h1 : Cardinal.mk Empty < 2 ^ Cardinal.continuum)
    have v_cardinality_less_than_2_to_c : Cardinal.mk Empty < 2 ^ Cardinal.continuum := (i_4 v_cardinality_at_most_c)
    exact v_cardinality_less_than_2_to_c
  have s2 : Cardinal.mk Unit < 2 ^ Cardinal.continuum := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_2 : (TopologyByExample.FixedPointProperty Unit) → T0Space Unit := by
      intro h1
      exact (TopologyByExample.fixedPointProperty_t0Space : T0Space Unit)
    have v_t0 : T0Space Unit := (i_2 v_fixed_point_property)
    have i_3 : (SecondCountableTopology Unit) → (T0Space Unit) → Cardinal.mk Unit ≤ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum : Cardinal.mk Unit ≤ Cardinal.continuum)
    have v_cardinality_at_most_c : Cardinal.mk Unit ≤ Cardinal.continuum := (i_3 v_second_countable v_t0)
    have i_4 : (Cardinal.mk Unit ≤ Cardinal.continuum) → Cardinal.mk Unit < 2 ^ Cardinal.continuum := by
      intro h1
      exact (TopologyByExample.ltPowerContinuum_of_le_continuum h1 : Cardinal.mk Unit < 2 ^ Cardinal.continuum)
    have v_cardinality_less_than_2_to_c : Cardinal.mk Unit < 2 ^ Cardinal.continuum := (i_4 v_cardinality_at_most_c)
    exact v_cardinality_less_than_2_to_c
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.ltPowerContinuum_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.ltPowerContinuum_iff h.some).2 s2

/-- Application of `first-countable-implies-weakly-first-countable`. -/
@[nolint unusedArguments]
theorem imp0570 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.RadialMore.Weak X :=
    TopologyByExample.RadialMore.weak_first

/-- Application of `countable-first-countable-implies-second-countable`. -/
@[nolint unusedArguments]
theorem imp0571 (X : Type u) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] :
    SecondCountableTopology X :=
    inferInstance

/-- Application of `second-countable-implies-countable-pi-weight`. -/
@[nolint unusedArguments]
theorem imp0572 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.CountablePiWeight X :=
    TopologyByExample.CountablePiWeight.of_second

/-- Application of `t2-implies-semi-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0573 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.SemiHausdorffSpace X :=
    TopologyByExample.SemiHausdorffSpace.of_t2

/-- Application of `shrinking-implies-normal`. -/
@[nolint unusedArguments]
theorem imp0574 (X : Type u) [TopologicalSpace X] [TopologyByExample.ShrinkingSpace X] :
    NormalSpace X :=
    TopologyByExample.normal_of_shrinking

/-- Application of `indiscrete-implies-ultraconnected`. -/
@[nolint unusedArguments]
theorem imp0575 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.UltraconnectedSpace X :=
    inferInstance

/-- Application of `locally-arc-connected-t2-implies-locally-embedded-arc-connected`. -/
@[nolint unusedArguments]
theorem imp0576 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] [T2Space X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.of_local_arc

/-- Application of `slh-implies-open-orbits`. -/
@[nolint unusedArguments]
theorem imp0577 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
    TopologyByExample.HomeoGroups.slh_openOrbits

/-- Application of `totally-disconnected-implies-countable-dispersion-set`. -/
@[nolint unusedArguments]
theorem imp0578 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    inferInstance

/-- Application of `linearly-orderable-implies-go-space`. -/
@[nolint unusedArguments]
theorem imp0579 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.GeneralizedOrderedSpace X :=
    TopologyByExample.generalizedOrdered_of_orderable h1

/-- Application of `stone-space-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0580 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    CompactSpace X :=
    TopologyByExample.PropertyCombinations.StoneSpace.toCompact h1

/-- Application of `construction_induced.subsingleton-characterisation.hereditarily-realcompact.True`. -/
@[nolint unusedArguments]
theorem imp0581 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HereditarilyRealcompactSpace X := by
  have s1 : TopologyByExample.HereditarilyRealcompactSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → HereditarilyLindelofSpace Empty := by
      intro h1
      exact (inferInstance : HereditarilyLindelofSpace Empty)
    have v_hereditarily_lindelof : HereditarilyLindelofSpace Empty := (i_2 v_second_countable)
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_3 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_3 v_embeddable_in_real_line v_nowhere_locally_compact)
    have i_4 : (ZeroDimensionalSpace Empty) → CompletelyRegularSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyRegularSpace Empty)
    have v_completely_regular : CompletelyRegularSpace Empty := (i_4 v_zero_dimensional)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_5 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_5 v_cw_complex)
    have i_6 : (CompletelyRegularSpace Empty) → (T2Space Empty) → CompletelyRegularSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.Tychonoff.intro : CompletelyRegularSpace Empty ∧ T2Space Empty)
    have v_tychonoff_space : CompletelyRegularSpace Empty ∧ T2Space Empty := (i_6 v_completely_regular v_t2)
    have i_7 : (HereditarilyLindelofSpace Empty) → (CompletelyRegularSpace Empty ∧ T2Space Empty) → TopologyByExample.HereditarilyRealcompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.hereditarilyRealcompact_of_lindelof h2 : TopologyByExample.HereditarilyRealcompactSpace Empty)
    have v_hereditarily_realcompact : TopologyByExample.HereditarilyRealcompactSpace Empty := (i_7 v_hereditarily_lindelof v_tychonoff_space)
    exact v_hereditarily_realcompact
  have s2 : TopologyByExample.HereditarilyRealcompactSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → HereditarilyLindelofSpace Unit := by
      intro h1
      exact (inferInstance : HereditarilyLindelofSpace Unit)
    have v_hereditarily_lindelof : HereditarilyLindelofSpace Unit := (i_2 v_second_countable)
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_3 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_3 v_admits_topological_group_structure)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_4 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_4 v_cw_complex)
    have i_5 : (CompletelyRegularSpace Unit) → (T2Space Unit) → CompletelyRegularSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.Tychonoff.intro : CompletelyRegularSpace Unit ∧ T2Space Unit)
    have v_tychonoff_space : CompletelyRegularSpace Unit ∧ T2Space Unit := (i_5 v_completely_regular v_t2)
    have i_6 : (HereditarilyLindelofSpace Unit) → (CompletelyRegularSpace Unit ∧ T2Space Unit) → TopologyByExample.HereditarilyRealcompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.hereditarilyRealcompact_of_lindelof h2 : TopologyByExample.HereditarilyRealcompactSpace Unit)
    have v_hereditarily_realcompact : TopologyByExample.HereditarilyRealcompactSpace Unit := (i_6 v_hereditarily_lindelof v_tychonoff_space)
    exact v_hereditarily_realcompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hereditaryRealcompact_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hereditaryRealcompact_iff h.some).2 s2

/-- Application of `condition.nonempty.~connected`. -/
@[nolint unusedArguments]
theorem imp0582 (X : Type u) [TopologicalSpace X] :
    (¬(PreconnectedSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h

/-- Application of `compact-admits-group-implies-ccc`. -/
@[nolint unusedArguments]
theorem imp0583 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.compact_admitsGroup_implies_ccc

/-- Application of `linearly-orderable-ccc-implies-hereditarily-lindelof`. -/
@[nolint unusedArguments]
theorem imp0584 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_linearlyOrderable_of_ccc h1 h2

/-- Application of `stone-space-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0585 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.StoneSpace.toT2 h1

/-- Application of `hereditarily-lindelof-tychonoff-space-implies-hereditarily-realcompact`. -/
@[nolint unusedArguments]
theorem imp0586 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] (h2 : CompletelyRegularSpace X ∧ T2Space X) :
    TopologyByExample.HereditarilyRealcompactSpace X :=
    TopologyByExample.hereditarilyRealcompact_of_lindelof h2

/-- Application of `locally-embedded-arc-connected-implies-locally-arc-connected`. -/
@[nolint unusedArguments]
theorem imp0587 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.local_arc

/-- Application of `locally-arc-connected-implies-locally-path-connected`. -/
@[nolint unusedArguments]
theorem imp0588 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    inferInstance

/-- Application of `metrizable-implies-hereditarily-paracompact`. -/
@[nolint unusedArguments]
theorem imp0589 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.metrizable_hereditarilyParacompact

/-- Application of `construction_induced.subsingleton-characterisation.countable-chain-condition.True`. -/
@[nolint unusedArguments]
theorem imp0590 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have s1 : ∀ S : Set (Set Empty), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologicalSpace.SeparableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Empty)
    have v_separable : TopologicalSpace.SeparableSpace Empty := (i_2 v_second_countable)
    have i_3 : (TopologicalSpace.SeparableSpace Empty) → ∀ S : Set (Set Empty), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
      intro h1
      exact (TopologyByExample.countableChainCondition_of_separableSpace : ∀ S : Set (Set Empty), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
    have v_countable_chain_condition : ∀ S : Set (Set Empty), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (i_3 v_separable)
    exact v_countable_chain_condition
  have s2 : ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_2 : (CompactSpace Unit) → (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
      intro h1 h2
      exact (TopologyByExample.compact_admitsGroup_implies_ccc : ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
    have v_countable_chain_condition : ∀ S : Set (Set Unit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := (i_2 v_compact v_admits_topological_group_structure)
    exact v_countable_chain_condition
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableChainCondition_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableChainCondition_iff h.some).2 s2

/-- Application of `kc-implies-coherent`. -/
@[nolint unusedArguments]
theorem imp0591 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.coherentSpace_of_kcSpace

/-- Application of `t1-first-countable-coherent-baire-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0592 (X : Type u) [TopologicalSpace X] [T1Space X] [FirstCountableTopology X] [TopologyByExample.CoherentSpace X] [BaireSpace X] :
    T2Space X :=
    TopologyByExample.t2Space_of_t1_firstCountable_coherent_baire

/-- Application of `sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible`. -/
@[nolint unusedArguments]
theorem imp0593 (X : Type u) [TopologicalSpace X] [T2Space X] [BaireSpace X] [SigmaCompactSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(ContractibleSpace X) :=
    TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_not_contractible

/-- Application of `has-isolated-point-implies-not-nowhere-locally-compact`. -/
@[nolint unusedArguments]
theorem imp0594 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasIsolatedPoint X] :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
    TopologyByExample.PolishSpaces.hasIsolatedPoint_not_nowhereLocallyCompact

/-- Application of `subsingleton-acyclic-implies-contractible`. -/
@[nolint unusedArguments]
theorem imp0595 (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.AcyclicSpace X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.subsingleton_acyclic_contractible

/-- Application of `k1-hausdorff-implies-k2-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0596 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.CompactTests.KTwoHausdorff X :=
    TopologyByExample.CompactTests.k1h_k2h

/-- Application of `construction_induced.subsingleton-characterisation.cardinality-c.False`. -/
@[nolint unusedArguments]
theorem imp0597 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ¬(Cardinal.mk X = Cardinal.continuum) := by
  have s1 : ¬(Cardinal.mk Empty = Cardinal.continuum) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → Cardinal.mk Empty < Cardinal.continuum := by
      intro h1
      exact (TopologyByExample.countable_cardinalityLessThanContinuum : Cardinal.mk Empty < Cardinal.continuum)
    have v_cardinality_less_than_c : Cardinal.mk Empty < Cardinal.continuum := (i_3 v_countable)
    have i_4 : (Cardinal.mk Empty = Cardinal.continuum) → ¬(Cardinal.mk Empty < Cardinal.continuum) := by
      intro h1
      exact (TopologyByExample.cardinalityContinuum_not_less h1 : ¬(Cardinal.mk Empty < Cardinal.continuum))
    have v_cardinality_c : ¬(Cardinal.mk Empty = Cardinal.continuum) := fun hj ↦ (i_4 hj) v_cardinality_less_than_c
    exact v_cardinality_c
  have s2 : ¬(Cardinal.mk Unit = Cardinal.continuum) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → Cardinal.mk Unit < Cardinal.continuum := by
      intro h1
      exact (TopologyByExample.countable_cardinalityLessThanContinuum : Cardinal.mk Unit < Cardinal.continuum)
    have v_cardinality_less_than_c : Cardinal.mk Unit < Cardinal.continuum := (i_3 v_countable)
    have i_4 : (Cardinal.mk Unit = Cardinal.continuum) → ¬(Cardinal.mk Unit < Cardinal.continuum) := by
      intro h1
      exact (TopologyByExample.cardinalityContinuum_not_less h1 : ¬(Cardinal.mk Unit < Cardinal.continuum))
    have v_cardinality_c : ¬(Cardinal.mk Unit = Cardinal.continuum) := fun hj ↦ (i_4 hj) v_cardinality_less_than_c
    exact v_cardinality_c
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact fun hx ↦ s1 ((TopologyByExample.cardinalityContinuum_iff h.some).1 hx)
  · exact fun hx ↦ s2 ((TopologyByExample.cardinalityContinuum_iff h.some).1 hx)

/-- Application of `indiscrete-implies-strongly-2-homogeneous`. -/
@[nolint unusedArguments]
theorem imp0598 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
    TopologyByExample.indiscrete_stronglyTwoHomogeneous

/-- Application of `construction_induced.subsingleton-characterisation.collectionwise-normal.True`. -/
@[nolint unusedArguments]
theorem imp0599 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CollectionwiseNormalSpace X := by
  have s1 : TopologyByExample.CollectionwiseNormalSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.MonotonicallyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace Empty)
    have v_monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Empty := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.MonotonicallyNormalSpace Empty) → TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty)
    have v_hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := (i_3 v_monotonically_normal)
    have i_4 : (TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty) → TopologyByExample.CollectionwiseNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.collectionwise_of_hereditary : TopologyByExample.CollectionwiseNormalSpace Empty)
    have v_collectionwise_normal : TopologyByExample.CollectionwiseNormalSpace Empty := (i_4 v_hereditarily_collectionwise_normal)
    exact v_collectionwise_normal
  have s2 : TopologyByExample.CollectionwiseNormalSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.MonotonicallyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace Unit)
    have v_monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Unit := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.MonotonicallyNormalSpace Unit) → TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit)
    have v_hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := (i_3 v_monotonically_normal)
    have i_4 : (TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit) → TopologyByExample.CollectionwiseNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.collectionwise_of_hereditary : TopologyByExample.CollectionwiseNormalSpace Unit)
    have v_collectionwise_normal : TopologyByExample.CollectionwiseNormalSpace Unit := (i_4 v_hereditarily_collectionwise_normal)
    exact v_collectionwise_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.collectionwiseNormal_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.collectionwiseNormal_iff h.some).2 s2

/-- Application of `gdelta-diagonal-implies-gdelta-points`. -/
@[nolint unusedArguments]
theorem imp0600 (X : Type u) [TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_gdeltaDiagonal h1

/-- Application of `gdelta-points-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0601 (X : Type u) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) :
    T1Space X :=
    TopologyByExample.t1Space_of_gdeltaPoints h1

/-- Application of `construction_induced.subsingleton-characterisation.ultraconnected.True`. -/
@[nolint unusedArguments]
theorem imp0602 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.UltraconnectedSpace X := by
  have s1 : TopologyByExample.UltraconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → TopologyByExample.UltraconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.UltraconnectedSpace Empty)
    have v_ultraconnected : TopologyByExample.UltraconnectedSpace Empty := (i_2 v_indiscrete)
    exact v_ultraconnected
  have s2 : TopologyByExample.UltraconnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → IndiscreteTopology Unit := by
      intro h1
      exact (inferInstance : IndiscreteTopology Unit)
    have v_indiscrete : IndiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Unit) → TopologyByExample.UltraconnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.UltraconnectedSpace Unit)
    have v_ultraconnected : TopologyByExample.UltraconnectedSpace Unit := (i_2 v_indiscrete)
    exact v_ultraconnected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.ultraconnectedSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.ultraconnectedSpace_iff h.some).2 s2

/-- Application of `t0-has-dispersion-point-implies-has-closed-point`. -/
@[nolint unusedArguments]
theorem imp0603 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.SampleTrivialResolutions.hasClosedPoint_of_t0_hasDispersionPoint

/-- Application of `ultraconnected-closed-point-d-space-implies-fixed-point-property`. -/
@[nolint unusedArguments]
theorem imp0604 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] [TopologyByExample.DSpace X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.SpecializationContractions.ultraconnected_closedPoint_fixedPoint

/-- Application of `lc-implies-semilocally-contractible`. -/
@[nolint unusedArguments]
theorem imp0605 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocalHomotopy.SemiContractible (X) :=
    TopologyByExample.LocalHomotopy.semi_of_lc h1

/-- Application of `gdelta-space-implies-countably-metacompact`. -/
@[nolint unusedArguments]
theorem imp0606 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    TopologyByExample.GDeltaSpace.countablyMetacompact

/-- Application of `lindelof-countably-metacompact-implies-metacompact`. -/
@[nolint unusedArguments]
theorem imp0607 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.metacompactSpace_of_lindelofSpace_of_countablyMetacompactSpace

/-- Application of `dieudonne-complete-implies-completely-regular`. -/
@[nolint unusedArguments]
theorem imp0608 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegular_of_dieudonneComplete

/-- Application of `functionally-hausdorff-cardinality-less-than-c-implies-totally-separated`. -/
@[nolint unusedArguments]
theorem imp0609 (X : Type u) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TotallySeparatedSpace X :=
    TopologyByExample.totallySeparatedSpace_of_mk_lt_continuum h2

/-- Application of `discrete-implies-door`. -/
@[nolint unusedArguments]
theorem imp0610 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.DoorSpace X :=
    TopologyByExample.DoorSpace.of_discrete

/-- Application of `lindelof-weakly-locally-compact-implies-sigma-compact`. -/
@[nolint unusedArguments]
theorem imp0611 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace

/-- Application of `finite-implies-not-has-nontrivial-convergent-sequence`. -/
@[nolint unusedArguments]
theorem imp0612 (X : Type u) [TopologicalSpace X] [Finite X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.finite_not_hasNontrivialConvergentSequence

/-- Application of `strongly-connected-implies-connected`. -/
@[nolint unusedArguments]
theorem imp0613 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance

/-- Application of `condition.nonempty.~totally-disconnected`. -/
@[nolint unusedArguments]
theorem imp0614 (X : Type u) [TopologicalSpace X] :
    (¬(TotallyDisconnectedSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h

/-- Application of `compact-ultraconnected-nonempty-implies-contractible`. -/
@[nolint unusedArguments]
theorem imp0615 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.SpecializationContractions.compact_ultraconnected_contractible

/-- Application of `contractible-implies-simply-connected`. -/
@[nolint unusedArguments]
theorem imp0616 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    SimplyConnectedSpace X :=
    TopologyByExample.CWComplexes.contractible_simplyConnected

/-- Application of `simply-connected-implies-unique-path-class`. -/
@[nolint unusedArguments]
theorem imp0617 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    TopologyByExample.uniquePathClass_of_simplyConnectedSpace

/-- Application of `discrete-implies-sigma-locally-finite-base`. -/
@[nolint unusedArguments]
theorem imp0618 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    inferInstance

/-- Application of `construction_induced.subsingleton-characterisation.weakly-locally-compact.True`. -/
@[nolint unusedArguments]
theorem imp0619 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    WeaklyLocallyCompactSpace X := by
  have s1 : WeaklyLocallyCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → WeaklyLocallyCompactSpace Empty := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Empty)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Empty := (i_2 v_discrete)
    exact v_weakly_locally_compact
  have s2 : WeaklyLocallyCompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → WeaklyLocallyCompactSpace Unit := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Unit)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Unit := (i_2 v_compact)
    exact v_weakly_locally_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.weaklyLocallyCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.weaklyLocallyCompactSpace_iff h.some).2 s2

/-- Application of `separable-metrizable-implies-second-countable`. -/
@[nolint unusedArguments]
theorem imp0620 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
    letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; UniformSpace.secondCountable_of_separable X

/-- Application of `compact-open-basis-regular-implies-zero-dimensional`. -/
@[nolint unusedArguments]
theorem imp0621 (X : Type u) [TopologicalSpace X] [PrespectralSpace X] [RegularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.SampleTrivialResolutions.zeroDimensional_of_prespectral_regular

/-- Application of `zero-dimensional-second-countable-t1-implies-linearly-orderable`. -/
@[nolint unusedArguments]
theorem imp0622 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.PolishSpaces.zeroDimensional_secondCountable_t1_linearlyOrderable

/-- Application of `countable-implies-lindelof`. -/
@[nolint unusedArguments]
theorem imp0623 (X : Type u) [TopologicalSpace X] [Countable X] :
    LindelofSpace X :=
    inferInstance

/-- Application of `markov-menger-implies-2-markov-menger`. -/
@[nolint unusedArguments]
theorem imp0624 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    TopologyByExample.CoverGames.Wins .point .fin .two X :=
    TopologyByExample.CoverGames.Wins.two h1

/-- Application of `not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete`. -/
@[nolint unusedArguments]
theorem imp0625 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete h2

/-- Application of `corson-compact-implies-embeds-in-w-group`. -/
@[nolint unusedArguments]
theorem imp0626 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    TopologyByExample.PointGames.corson_group

/-- Application of `regular-hereditarily-lindelof-implies-perfectly-normal`. -/
@[nolint unusedArguments]
theorem imp0627 (X : Type u) [TopologicalSpace X] [RegularSpace X] [HereditarilyLindelofSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

/-- Application of `has-cofinite-topology-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0628 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    T1Space X :=
    TopologyByExample.HasCofiniteTopology.t1

/-- Application of `has-cofinite-topology-implies-noetherian`. -/
@[nolint unusedArguments]
theorem imp0629 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.HasCofiniteTopology.noetherian

/-- Application of `rationally-acyclic-torsion-free-homology-implies-acyclic`. -/
@[nolint unusedArguments]
theorem imp0630 (X : Type u) [TopologicalSpace X] [TopologyByExample.RationallyAcyclicSpace X] [TopologyByExample.TorsionFreeHomologySpace X] :
    TopologyByExample.AcyclicSpace X :=
    TopologyByExample.CWComplexes.rationallyAcyclic_torsionFreeHomology_acyclic

/-- Application of `completely-normal-hausdorff-implies-completely-normal`. -/
@[nolint unusedArguments]
theorem imp0631 (X : Type u) [TopologicalSpace X] (h1 : CompletelyNormalSpace X ∧ T2Space X) :
    CompletelyNormalSpace X :=
    TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.toCompletelyNormal h1

/-- Application of `contractible-implies-path-connected`. -/
@[nolint unusedArguments]
theorem imp0632 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.PolishSpaces.contractible_pathPreconnected

/-- Application of `biconnected-path-connected-implies-strongly-connected`. -/
@[nolint unusedArguments]
theorem imp0633 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_of_biconnectedSpace

/-- Application of `pseudometrizable-implies-proximal`. -/
@[nolint unusedArguments]
theorem imp0634 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.ProximalSpace X :=
    TopologyByExample.ProximalSpace.of_pseudometrizable

/-- Application of `dyadic-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0635 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    CompactSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_compact

/-- Application of `arc-connected-t2-implies-embedded-arc-connected`. -/
@[nolint unusedArguments]
theorem imp0636 (X : Type u) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] [T2Space X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.of_arc

/-- Application of `metrizable-implies-submetrizable`. -/
@[nolint unusedArguments]
theorem imp0637 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.SubmetrizableSpace.of_metrizableSpace

/-- Application of `b-space-implies-compact-open-basis`. -/
@[nolint unusedArguments]
theorem imp0638 (X : Type u) [TopologicalSpace X] [TopologyByExample.BSpace X] :
    PrespectralSpace X :=
    TopologyByExample.prespectralSpace_of_bSpace

/-- Application of `discrete-implies-weakly-locally-compact`. -/
@[nolint unusedArguments]
theorem imp0639 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance

/-- Application of `conditions-imply-regular-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0640 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.RegularHausdorff.intro

/-- Application of `construction_induced.subsingleton-characterisation.tychonoff-space.True`. -/
@[nolint unusedArguments]
theorem imp0641 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompletelyRegularSpace X ∧ T2Space X := by
  have s1 : CompletelyRegularSpace Empty ∧ T2Space Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_1 v_embeddable_in_real_line v_nowhere_locally_compact)
    have i_2 : (ZeroDimensionalSpace Empty) → CompletelyRegularSpace Empty := by
      intro h1
      exact (inferInstance : CompletelyRegularSpace Empty)
    have v_completely_regular : CompletelyRegularSpace Empty := (i_2 v_zero_dimensional)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (CompletelyRegularSpace Empty) → (T2Space Empty) → CompletelyRegularSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.Tychonoff.intro : CompletelyRegularSpace Empty ∧ T2Space Empty)
    have v_tychonoff_space : CompletelyRegularSpace Empty ∧ T2Space Empty := (i_4 v_completely_regular v_t2)
    exact v_tychonoff_space
  have s2 : CompletelyRegularSpace Unit ∧ T2Space Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompletelyRegularSpace Unit) → (T2Space Unit) → CompletelyRegularSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.Tychonoff.intro : CompletelyRegularSpace Unit ∧ T2Space Unit)
    have v_tychonoff_space : CompletelyRegularSpace Unit ∧ T2Space Unit := (i_3 v_completely_regular v_t2)
    exact v_tychonoff_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.Tychonoff.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.Tychonoff.invariant h.some).2 s2

/-- Application of `compact-first-countable-t1-implies-cardinality-at-most-c`. -/
@[nolint unusedArguments]
theorem imp0642 (X : Type u) [TopologicalSpace X] [CompactSpace X] [FirstCountableTopology X] [T1Space X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.OpenProblemTheorems.gryzlov_compact_firstCountable_t1_card_le_continuum

/-- Application of `omega-bounded-implies-countably-compact`. -/
@[nolint unusedArguments]
theorem imp0643 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_omegaBounded h1

/-- Application of `polish-implies-completely-metrizable`. -/
@[nolint unusedArguments]
theorem imp0644 (X : Type u) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.toCompletelyMetrizable h1

/-- Application of `polish-implies-separable`. -/
@[nolint unusedArguments]
theorem imp0645 (X : Type u) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.toSeparable h1

/-- Application of `has-generic-point-implies-separable`. -/
@[nolint unusedArguments]
theorem imp0646 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.HasGenericPoint.separable

/-- Application of `separable-omega-bounded-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0647 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_separableSpace_of_omegaBounded h2

/-- Application of `hereditarily-collectionwise-normal-implies-completely-normal`. -/
@[nolint unusedArguments]
theorem imp0648 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormal_of_hereditaryCollectionwise

/-- Application of `sigma-relatively-compact-implies-markov-menger`. -/
@[nolint unusedArguments]
theorem imp0649 (X : Type u) [TopologicalSpace X] [TopologyByExample.CoverGames.SigmaRelative X] :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    TopologyByExample.CoverGames.markov_of_sigmaRelative

/-- Application of `second-countable-implies-hereditarily-separable`. -/
@[nolint unusedArguments]
theorem imp0650 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable

/-- Application of `hereditarily-separable-implies-countable-extent`. -/
@[nolint unusedArguments]
theorem imp0651 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.SizeTwoGapResolutions.countableExtent_of_hereditarilySeparable

/-- Application of `construction_induced.subsingleton-characterisation.alpha-3.True`. -/
@[nolint unusedArguments]
theorem imp0652 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.Alpha.Space .three X := by
  have s1 : TopologyByExample.Alpha.Space .three Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → TopologyByExample.Alpha.Space .one Empty := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Empty)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Empty := (i_3 v_first_countable)
    have i_4 : (TopologyByExample.Alpha.Space .one Empty) → TopologyByExample.Alpha.Space .half Empty := by
      intro h1
      exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half Empty)
    have v_alpha_1_5 : TopologyByExample.Alpha.Space .half Empty := (i_4 v_alpha_1)
    have i_5 : (TopologyByExample.Alpha.Space .half Empty) → TopologyByExample.Alpha.Space .two Empty := by
      intro h1
      exact (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two Empty)
    have v_alpha_2 : TopologyByExample.Alpha.Space .two Empty := (i_5 v_alpha_1_5)
    have i_6 : (TopologyByExample.Alpha.Space .two Empty) → TopologyByExample.Alpha.Space .three Empty := by
      intro h1
      exact (TopologyByExample.Alpha.two_three h1 : TopologyByExample.Alpha.Space .three Empty)
    have v_alpha_3 : TopologyByExample.Alpha.Space .three Empty := (i_6 v_alpha_2)
    exact v_alpha_3
  have s2 : TopologyByExample.Alpha.Space .three Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → TopologyByExample.Alpha.Space .one Unit := by
      intro h1
      exact (TopologyByExample.Alpha.firstCountable : TopologyByExample.Alpha.Space .one Unit)
    have v_alpha_1 : TopologyByExample.Alpha.Space .one Unit := (i_3 v_first_countable)
    have i_4 : (TopologyByExample.Alpha.Space .one Unit) → TopologyByExample.Alpha.Space .half Unit := by
      intro h1
      exact (TopologyByExample.Alpha.one_half h1 : TopologyByExample.Alpha.Space .half Unit)
    have v_alpha_1_5 : TopologyByExample.Alpha.Space .half Unit := (i_4 v_alpha_1)
    have i_5 : (TopologyByExample.Alpha.Space .half Unit) → TopologyByExample.Alpha.Space .two Unit := by
      intro h1
      exact (TopologyByExample.Alpha.half_two h1 : TopologyByExample.Alpha.Space .two Unit)
    have v_alpha_2 : TopologyByExample.Alpha.Space .two Unit := (i_5 v_alpha_1_5)
    have i_6 : (TopologyByExample.Alpha.Space .two Unit) → TopologyByExample.Alpha.Space .three Unit := by
      intro h1
      exact (TopologyByExample.Alpha.two_three h1 : TopologyByExample.Alpha.Space .three Unit)
    have v_alpha_3 : TopologyByExample.Alpha.Space .three Unit := (i_6 v_alpha_2)
    exact v_alpha_3
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s1
  · exact (TopologyByExample.Alpha.space_iff h.some).2 s2

/-- Application of `anticompact-implies-well-filtered`. -/
@[nolint unusedArguments]
theorem imp0653 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.anticompact_wellFilteredSpace

/-- Application of `construction_induced.subsingleton-characterisation.subparacompact.True`. -/
@[nolint unusedArguments]
theorem imp0654 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SubparacompactSpace X := by
  have s1 : TopologyByExample.SubparacompactSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have v_nowhere_locally_compact : TopologyByExample.NowhereLocallyCompactSpace Empty := TopologyByExample.PolishSpaces.nowhereLocallyCompact_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → (TopologyByExample.NowhereLocallyCompactSpace Empty) → ZeroDimensionalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional : ZeroDimensionalSpace Empty)
    have v_zero_dimensional : ZeroDimensionalSpace Empty := (i_1 v_embeddable_in_real_line v_nowhere_locally_compact)
    have i_2 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_2 v_embeddable_in_real_line)
    have i_3 : (SecondCountableTopology Empty) → LindelofSpace Empty := by
      intro h1
      exact (inferInstance : LindelofSpace Empty)
    have v_lindelof : LindelofSpace Empty := (i_3 v_second_countable)
    have i_4 : (ZeroDimensionalSpace Empty) → (LindelofSpace Empty) → TopologyByExample.UltraparacompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.ultra_of_zero_lindelof : TopologyByExample.UltraparacompactSpace Empty)
    have v_ultraparacompact : TopologyByExample.UltraparacompactSpace Empty := (i_4 v_zero_dimensional v_lindelof)
    have i_5 : (TopologyByExample.UltraparacompactSpace Empty) → TopologyByExample.SubparacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.subpara_of_ultra : TopologyByExample.SubparacompactSpace Empty)
    have v_subparacompact : TopologyByExample.SubparacompactSpace Empty := (i_5 v_ultraparacompact)
    exact v_subparacompact
  have s2 : TopologyByExample.SubparacompactSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ZeroDimensionalSpace Unit := by
      intro h1
      exact (inferInstance : ZeroDimensionalSpace Unit)
    have v_zero_dimensional : ZeroDimensionalSpace Unit := (i_2 v_discrete)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_3 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_3 v_embeddable_in_real_line)
    have i_4 : (SecondCountableTopology Unit) → LindelofSpace Unit := by
      intro h1
      exact (inferInstance : LindelofSpace Unit)
    have v_lindelof : LindelofSpace Unit := (i_4 v_second_countable)
    have i_5 : (ZeroDimensionalSpace Unit) → (LindelofSpace Unit) → TopologyByExample.UltraparacompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.ultra_of_zero_lindelof : TopologyByExample.UltraparacompactSpace Unit)
    have v_ultraparacompact : TopologyByExample.UltraparacompactSpace Unit := (i_5 v_zero_dimensional v_lindelof)
    have i_6 : (TopologyByExample.UltraparacompactSpace Unit) → TopologyByExample.SubparacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.subpara_of_ultra : TopologyByExample.SubparacompactSpace Unit)
    have v_subparacompact : TopologyByExample.SubparacompactSpace Unit := (i_6 v_ultraparacompact)
    exact v_subparacompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.subpara_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.subpara_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.k2-space.True`. -/
@[nolint unusedArguments]
theorem imp0655 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompactlyGeneratedSpace X := by
  have s1 : CompactlyGeneratedSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → SequentialSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Empty)
    have v_sequential : SequentialSpace Empty := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Empty) → CompactlyGeneratedSpace Empty := by
      intro h1
      exact (TopologyByExample.compactlyGenerated_of_sequential : CompactlyGeneratedSpace Empty)
    have v_k2_space : CompactlyGeneratedSpace Empty := (i_2 v_sequential)
    exact v_k2_space
  have s2 : CompactlyGeneratedSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → SequentialSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Unit)
    have v_sequential : SequentialSpace Unit := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Unit) → CompactlyGeneratedSpace Unit := by
      intro h1
      exact (TopologyByExample.compactlyGenerated_of_sequential : CompactlyGeneratedSpace Unit)
    have v_k2_space : CompactlyGeneratedSpace Unit := (i_2 v_sequential)
    exact v_k2_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.compactlyGenerated_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.compactlyGenerated_iff h.some).2 s2

/-- Application of `sequential-implies-k2-space`. -/
@[nolint unusedArguments]
theorem imp0656 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    CompactlyGeneratedSpace X :=
    TopologyByExample.compactlyGenerated_of_sequential

/-- Application of `locally-finite-implies-quasi-sober`. -/
@[nolint unusedArguments]
theorem imp0657 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    QuasiSober X :=
    TopologyByExample.LocallyFiniteSpace.quasiSober

/-- Application of `ultraconnected-countably-metacompact-implies-countably-compact`. -/
@[nolint unusedArguments]
theorem imp0658 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_ultraconnectedSpace_of_countablyMetacompactSpace

/-- Application of `subparacompact-implies-submetacompact`. -/
@[nolint unusedArguments]
theorem imp0659 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubparacompactSpace X] :
    TopologyByExample.SubmetacompactSpace X :=
    TopologyByExample.submeta_of_subpara

/-- Application of `countably-compact-submetacompact-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0660 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.SubmetacompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_submeta

/-- Application of `construction_induced.subsingleton-characterisation.para-lindelof.True`. -/
@[nolint unusedArguments]
theorem imp0661 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ParaLindelofSpace X := by
  have s1 : TopologyByExample.ParaLindelofSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (ParacompactSpace Empty) → TopologyByExample.ParaLindelofSpace Empty := by
      intro h1
      exact (TopologyByExample.para_of_paracompact : TopologyByExample.ParaLindelofSpace Empty)
    have v_para_lindelof : TopologyByExample.ParaLindelofSpace Empty := (i_2 v_paracompact)
    exact v_para_lindelof
  have s2 : TopologyByExample.ParaLindelofSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → ParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Unit)
    have v_paracompact : ParacompactSpace Unit := (i_1 v_cw_complex)
    have i_2 : (ParacompactSpace Unit) → TopologyByExample.ParaLindelofSpace Unit := by
      intro h1
      exact (TopologyByExample.para_of_paracompact : TopologyByExample.ParaLindelofSpace Unit)
    have v_para_lindelof : TopologyByExample.ParaLindelofSpace Unit := (i_2 v_paracompact)
    exact v_para_lindelof
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.para_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.para_iff h.some).2 s2

/-- Application of `at-least-three-points-implies-nontrivial`. -/
@[nolint unusedArguments]
theorem imp0662 (X : Type u) [TopologicalSpace X] (h1 : 3 ≤ Cardinal.mk X) :
    ¬(Subsingleton X) :=
    TopologyByExample.SmallCardinalities.not_subsingleton h1

/-- Application of `connected-embeddable-in-real-line-implies-locally-compact`. -/
@[nolint unusedArguments]
theorem imp0663 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    LocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.connected_embeddableInRealLine_locallyCompact

/-- Application of `embeddable-in-real-line-implies-metrizable`. -/
@[nolint unusedArguments]
theorem imp0664 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.embeddableInRealLine_metrizable

/-- Application of `construction_induced.subsingleton-characterisation.coherent.True`. -/
@[nolint unusedArguments]
theorem imp0665 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoherentSpace X := by
  have s1 : TopologyByExample.CoherentSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_2 v_metrizable)
    have i_3 : (RegularSpace Empty) → TopologyByExample.CoherentSpace Empty := by
      intro h1
      exact (TopologyByExample.SizeTwoGapResolutions.coherentSpace_of_regular : TopologyByExample.CoherentSpace Empty)
    have v_coherent : TopologyByExample.CoherentSpace Empty := (i_3 v_regular)
    exact v_coherent
  have s2 : TopologyByExample.CoherentSpace Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (CompletelyRegularSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_2 v_completely_regular)
    have i_3 : (RegularSpace Unit) → TopologyByExample.CoherentSpace Unit := by
      intro h1
      exact (TopologyByExample.SizeTwoGapResolutions.coherentSpace_of_regular : TopologyByExample.CoherentSpace Unit)
    have v_coherent : TopologyByExample.CoherentSpace Unit := (i_3 v_regular)
    exact v_coherent
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.coherentSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.coherentSpace_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.weakly-lindelof.True`. -/
@[nolint unusedArguments]
theorem imp0666 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.WeaklyLindelofSpace X := by
  have s1 : TopologyByExample.WeaklyLindelofSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → LindelofSpace Empty := by
      intro h1
      exact (inferInstance : LindelofSpace Empty)
    have v_lindelof : LindelofSpace Empty := (i_2 v_second_countable)
    have i_3 : (LindelofSpace Empty) → TopologyByExample.WeaklyLindelofSpace Empty := by
      intro h1
      exact (TopologyByExample.WeaklyLindelofSpace.of_lindelof : TopologyByExample.WeaklyLindelofSpace Empty)
    have v_weakly_lindelof : TopologyByExample.WeaklyLindelofSpace Empty := (i_3 v_lindelof)
    exact v_weakly_lindelof
  have s2 : TopologyByExample.WeaklyLindelofSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → LindelofSpace Unit := by
      intro h1
      exact (inferInstance : LindelofSpace Unit)
    have v_lindelof : LindelofSpace Unit := (i_2 v_second_countable)
    have i_3 : (LindelofSpace Unit) → TopologyByExample.WeaklyLindelofSpace Unit := by
      intro h1
      exact (TopologyByExample.WeaklyLindelofSpace.of_lindelof : TopologyByExample.WeaklyLindelofSpace Unit)
    have v_weakly_lindelof : TopologyByExample.WeaklyLindelofSpace Unit := (i_3 v_lindelof)
    exact v_weakly_lindelof
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.WeaklyLindelofSpace.invariant h.some).2 s1
  · exact (TopologyByExample.WeaklyLindelofSpace.invariant h.some).2 s2

/-- Application of `first-countable-implies-frechet-urysohn`. -/
@[nolint unusedArguments]
theorem imp0667 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    FrechetUrysohnSpace X :=
    inferInstance

/-- Application of `frechet-urysohn-implies-radial`. -/
@[nolint unusedArguments]
theorem imp0668 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial

/-- Application of `discrete-connected-implies-subsingleton`. -/
@[nolint unusedArguments]
theorem imp0669 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [PreconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_discreteTopology_of_preconnectedSpace

/-- Application of `finite-t0-implies-scattered`. -/
@[nolint unusedArguments]
theorem imp0670 (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] :
    TopologyByExample.ScatteredSpace X :=
    inferInstance

/-- Application of `t1-isolated-implies-h-space`. -/
@[nolint unusedArguments]
theorem imp0671 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.admitsHSpace_of_t1_isolated

/-- Application of `cw-abelian-aspherical-not-contractible-implies-euler-zero`. -/
@[nolint unusedArguments]
theorem imp0672 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [TopologyByExample.AsphericalSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] (h6 : ¬(ContractibleSpace X)) :
    TopologyByExample.EulerCharacteristicZeroSpace X :=
    TopologyByExample.CWComplexes.cw_abelian_aspherical_eulerZero h6

/-- Application of `discrete-uniquely-homogeneous-implies-finite`. -/
@[nolint unusedArguments]
theorem imp0673 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    Finite X :=
    TopologyByExample.HomeoGroups.discrete_uniquelyHomogeneous_finite

/-- Application of `regular-implies-r1`. -/
@[nolint unusedArguments]
theorem imp0674 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    R1Space X :=
    inferInstance

/-- Application of `r1-t0-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0675 (X : Type u) [TopologicalSpace X] [R1Space X] [T0Space X] :
    T2Space X :=
    TopologyByExample.t2_of_r1_t0

/-- Application of `proximal-implies-w-space`. -/
@[nolint unusedArguments]
theorem imp0676 (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.ProximalSpace.wSpace

/-- Application of `w-space-implies-frechet-urysohn`. -/
@[nolint unusedArguments]
theorem imp0677 (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.WSpace.frechet

/-- Application of `discrete-countable-homeo-implies-finite`. -/
@[nolint unusedArguments]
theorem imp0678 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.discrete_countableHomeo_finite

/-- Application of `semimetrizable-implies-symmetrizable`. -/
@[nolint unusedArguments]
theorem imp0679 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    TopologyByExample.Develop.Symmetrizable X :=
    TopologyByExample.Develop.symm

/-- Application of `dyadic-infinite-implies-has-nontrivial-convergent-sequence`. -/
@[nolint unusedArguments]
theorem imp0680 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] (h2 : ¬(Finite X)) :
    TopologyByExample.HasNontrivialConvergentSequence X :=
    TopologyByExample.CompactHausdorff.dyadic_infinite_hasNontrivialConvergentSequence h2

/-- Application of `construction_induced.subsingleton-characterisation.baire.True`. -/
@[nolint unusedArguments]
theorem imp0681 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    BaireSpace X := by
  have s1 : BaireSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → BaireSpace Empty := by
      intro h1
      exact (TopologyByExample.SizeTwoGapResolutions.baireSpace_of_finite : BaireSpace Empty)
    have v_baire : BaireSpace Empty := (i_2 v_finite)
    exact v_baire
  have s2 : BaireSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → BaireSpace Unit := by
      intro h1
      exact (TopologyByExample.SizeTwoGapResolutions.baireSpace_of_finite : BaireSpace Unit)
    have v_baire : BaireSpace Unit := (i_2 v_finite)
    exact v_baire
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.baireSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.baireSpace_iff h.some).2 s2

/-- Application of `open-sets-meet-locally-connected`. -/
@[nolint unusedArguments]
theorem imp0682 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_preirreducibleSpace

/-- Application of `sigma-compact-regular-t1-cds-implies-dim-at-most-one`. -/
@[nolint unusedArguments]
theorem imp0683 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [RegularSpace X] [T1Space X] [TopologyByExample.HasCountableDispersionSet X] :
    TopologyByExample.DimAtMostOneSpace X :=
    TopologyByExample.PolishSpaces.sigmaCompact_regular_t1_hasCountableDispersionSet_dimAtMostOne

/-- Application of `separable-regular-implies-weight-at-most-c`. -/
@[nolint unusedArguments]
theorem imp0684 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [RegularSpace X] :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.separable_regular_weightAtMostContinuum

/-- Application of `construction_induced.subsingleton-characterisation.core-compact.True`. -/
@[nolint unusedArguments]
theorem imp0685 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoreCompactSpace X := by
  have s1 : TopologyByExample.CoreCompactSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_1 v_cw_complex)
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_2 : (LocallyConnectedSpace Empty) → (TopologyByExample.EmbeddableInRealLine Empty) → LocallyCompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.locallyConnected_embeddableInRealLine_locallyCompact : LocallyCompactSpace Empty)
    have v_locally_compact : LocallyCompactSpace Empty := (i_2 v_locally_connected v_embeddable_in_real_line)
    have i_3 : (LocallyCompactSpace Empty) → TopologyByExample.CoreCompactSpace Empty := by
      intro h1
      exact (TopologyByExample.coreCompactSpace_of_locallyCompactSpace : TopologyByExample.CoreCompactSpace Empty)
    have v_core_compact : TopologyByExample.CoreCompactSpace Empty := (i_3 v_locally_compact)
    exact v_core_compact
  have s2 : TopologyByExample.CoreCompactSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → (CompactSpace Unit) → LocallyCompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.CWComplexes.cw_compact_locallyCompact : LocallyCompactSpace Unit)
    have v_locally_compact : LocallyCompactSpace Unit := (i_2 v_cw_complex v_compact)
    have i_3 : (LocallyCompactSpace Unit) → TopologyByExample.CoreCompactSpace Unit := by
      intro h1
      exact (TopologyByExample.coreCompactSpace_of_locallyCompactSpace : TopologyByExample.CoreCompactSpace Unit)
    have v_core_compact : TopologyByExample.CoreCompactSpace Unit := (i_3 v_locally_compact)
    exact v_core_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.coreCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.coreCompactSpace_iff h.some).2 s2

/-- Application of `cardinality-less-than-c-implies-cardinality-at-most-2-to-c`. -/
@[nolint unusedArguments]
theorem imp0686 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityLessThanContinuum_atMost h1

/-- Application of `simply-connected-implies-connected`. -/
@[nolint unusedArguments]
theorem imp0687 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.CWComplexes.simplyConnected_connected

/-- Application of `subsingleton-simply-connected-implies-contractible`. -/
@[nolint unusedArguments]
theorem imp0688 (X : Type u) [TopologicalSpace X] [Subsingleton X] [SimplyConnectedSpace X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.subsingleton_simplyConnected_contractible

/-- Application of `cw-compact-connected-dim1-contractible-implies-fpp`. -/
@[nolint unusedArguments]
theorem imp0689 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [ContractibleSpace X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_contractible_fixedPointProperty

/-- Application of `anticompact-sigma-compact-implies-countable`. -/
@[nolint unusedArguments]
theorem imp0690 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SigmaCompactSpace X] :
    Countable X :=
    TopologyByExample.AnticompactSpace.countable

/-- Application of `countable-implies-hereditarily-separable`. -/
@[nolint unusedArguments]
theorem imp0691 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.countable_hereditarilySeparable

/-- Application of `finitely-many-orbits-rigid-implies-finite`. -/
@[nolint unusedArguments]
theorem imp0692 (X : Type u) [TopologicalSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] [TopologyByExample.RigidSpace X] :
    Finite X :=
    TopologyByExample.HomeoGroups.finitelyManyOrbits_rigid_finite

/-- Application of `finite-implies-second-countable`. -/
@[nolint unusedArguments]
theorem imp0693 (X : Type u) [TopologicalSpace X] [Finite X] :
    SecondCountableTopology X :=
    inferInstance

/-- Application of `rigid-implies-t0`. -/
@[nolint unusedArguments]
theorem imp0694 (X : Type u) [TopologicalSpace X] [TopologyByExample.RigidSpace X] :
    T0Space X :=
    TopologyByExample.rigid_t0Space

/-- Application of `second-countable-t0-implies-cardinality-at-most-c`. -/
@[nolint unusedArguments]
theorem imp0695 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [T0Space X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum

/-- Application of `construction_induced.subsingleton-characterisation.countable-dense-homogeneous.True`. -/
@[nolint unusedArguments]
theorem imp0696 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableDenseHomogeneousSpace X := by
  have s1 : TopologyByExample.CountableDenseHomogeneousSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.CountableDenseHomogeneousSpace Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete : TopologyByExample.CountableDenseHomogeneousSpace Empty)
    have v_countable_dense_homogeneous : TopologyByExample.CountableDenseHomogeneousSpace Empty := (i_2 v_discrete)
    exact v_countable_dense_homogeneous
  have s2 : TopologyByExample.CountableDenseHomogeneousSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.CountableDenseHomogeneousSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete : TopologyByExample.CountableDenseHomogeneousSpace Unit)
    have v_countable_dense_homogeneous : TopologyByExample.CountableDenseHomogeneousSpace Unit := (i_2 v_discrete)
    exact v_countable_dense_homogeneous
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableDenseHomogeneousSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableDenseHomogeneousSpace_iff h.some).2 s2

/-- Application of `linearly-orderable-countable-tightness-implies-first-countable`. -/
@[nolint unusedArguments]
theorem imp0697 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.CountablyTightSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.CompactHausdorff.linearlyOrderable_countablyTight_firstCountable h1

/-- Application of `construction_induced.subsingleton-characterisation.punctiform.True`. -/
@[nolint unusedArguments]
theorem imp0698 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.PunctiformSpace X := by
  have s1 : TopologyByExample.PunctiformSpace Empty := by
    have v_punctiform : TopologyByExample.PunctiformSpace Empty := TopologyByExample.PolishSpaces.punctiform_of_isEmpty
    exact v_punctiform
  have s2 : TopologyByExample.PunctiformSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have v_rigid : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → (¬(TopologyByExample.PunctiformSpace Unit)) → ¬(TopologyByExample.RigidSpace Unit) := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_not_punctiform_not_rigid h2 : ¬(TopologyByExample.RigidSpace Unit))
    have v_punctiform : TopologyByExample.PunctiformSpace Unit := Classical.byContradiction fun hj ↦ (i_1 v_embeddable_in_real_line hj) v_rigid
    exact v_punctiform
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.punctiformSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.punctiformSpace_iff h.some).2 s2

/-- Application of `crowded-punctiform-abelian-homeo-implies-nowhere-locally-compact`. -/
@[nolint unusedArguments]
theorem imp0699 (X : Type u) [TopologicalSpace X] [TopologyByExample.PunctiformSpace X] [T2Space X] [SecondCountableTopology X] [TopologyByExample.AbelianHomeomorphismGroup X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
    TopologyByExample.HomeoGroups.punctiform_abelian_nowhere h5

/-- Application of `construction_induced.subsingleton-characterisation.countably-metacompact.True`. -/
@[nolint unusedArguments]
theorem imp0700 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountablyMetacompactSpace X := by
  have s1 : TopologyByExample.CountablyMetacompactSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Empty) → TopologyByExample.CountablyParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace : TopologyByExample.CountablyParacompactSpace Empty)
    have v_countably_paracompact : TopologyByExample.CountablyParacompactSpace Empty := (i_2 v_perfectly_normal)
    have i_3 : (TopologyByExample.CountablyParacompactSpace Empty) → TopologyByExample.CountablyMetacompactSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.CountablyMetacompactSpace Empty)
    have v_countably_metacompact : TopologyByExample.CountablyMetacompactSpace Empty := (i_3 v_countably_paracompact)
    exact v_countably_metacompact
  have s2 : TopologyByExample.CountablyMetacompactSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Unit) → TopologyByExample.CountablyParacompactSpace Unit := by
      intro h1
      exact (TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace : TopologyByExample.CountablyParacompactSpace Unit)
    have v_countably_paracompact : TopologyByExample.CountablyParacompactSpace Unit := (i_2 v_perfectly_normal)
    have i_3 : (TopologyByExample.CountablyParacompactSpace Unit) → TopologyByExample.CountablyMetacompactSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.CountablyMetacompactSpace Unit)
    have v_countably_metacompact : TopologyByExample.CountablyMetacompactSpace Unit := (i_3 v_countably_paracompact)
    exact v_countably_metacompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countablyMetacompactSpace_iff h.some).2 s2

/-- Application of `countable-extent-t1-gdelta-space-implies-countable-spread`. -/
@[nolint unusedArguments]
theorem imp0701 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) [T1Space X] [TopologyByExample.GDeltaSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.GDeltaSpace.countableSpread h1

/-- Application of `countable-spread-implies-countable-chain-condition`. -/
@[nolint unusedArguments]
theorem imp0702 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.ccc_of_countableSpread

/-- Application of `countably-compact-perfectly-normal-implies-first-countable`. -/
@[nolint unusedArguments]
theorem imp0703 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- Application of `first-countable-ccc-hausdorff-cardinality`. -/
@[nolint unusedArguments]
theorem imp0704 (X : Type u) [TopologicalSpace X] [T2Space X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.HarvestedImplications.cardinal_le_continuum_of_ccc_firstCountable h2

/-- Application of `lindelof-implies-weakly-lindelof`. -/
@[nolint unusedArguments]
theorem imp0705 (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.of_lindelof

/-- Application of `t2-implies-closed-retracts`. -/
@[nolint unusedArguments]
theorem imp0706 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.ClosedRetracts X :=
    TopologyByExample.closedRetracts_of_t2

/-- Application of `anticompact-t1-implies-kc-square`. -/
@[nolint unusedArguments]
theorem imp0707 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.KCSquare X :=
    TopologyByExample.kcSquare_of_t1Space_of_anticompactSpace

/-- Application of `locally-connected-zero-dimensional-lindelof-implies-second-countable`. -/
@[nolint unusedArguments]
theorem imp0708 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.HarvestedImplications.secondCountable_of_locallyConnected_zeroDimensional_lindelof

/-- Application of `countable-implies-separable`. -/
@[nolint unusedArguments]
theorem imp0709 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologicalSpace.SeparableSpace X :=
    inferInstance

/-- Application of `p-space-sequentially-discrete`. -/
@[nolint unusedArguments]
theorem imp0710 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.PSpace.sequentiallyDiscreteSpace

/-- Application of `sequentially-discrete-implies-unique-sequential-limits`. -/
@[nolint unusedArguments]
theorem imp0711 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

/-- Application of `construction_induced.subsingleton-characterisation.strongly-kc.True`. -/
@[nolint unusedArguments]
theorem imp0712 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyKCSpace X := by
  have s1 : TopologyByExample.StronglyKCSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.SubmetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.SubmetrizableSpace.of_metrizableSpace : TopologyByExample.SubmetrizableSpace Empty)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Empty := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.SubmetrizableSpace Empty) → TopologyByExample.StronglyKCSpace Empty := by
      intro h1
      exact (TopologyByExample.stronglyKC_of_submetrizable : TopologyByExample.StronglyKCSpace Empty)
    have v_strongly_kc : TopologyByExample.StronglyKCSpace Empty := (i_3 v_submetrizable)
    exact v_strongly_kc
  have s2 : TopologyByExample.StronglyKCSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.SubmetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.SubmetrizableSpace.of_metrizableSpace : TopologyByExample.SubmetrizableSpace Unit)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Unit := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.SubmetrizableSpace Unit) → TopologyByExample.StronglyKCSpace Unit := by
      intro h1
      exact (TopologyByExample.stronglyKC_of_submetrizable : TopologyByExample.StronglyKCSpace Unit)
    have v_strongly_kc : TopologyByExample.StronglyKCSpace Unit := (i_3 v_submetrizable)
    exact v_strongly_kc
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.stronglyKCSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.stronglyKCSpace_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.go-space.True`. -/
@[nolint unusedArguments]
theorem imp0713 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.GeneralizedOrderedSpace X := by
  have s1 : TopologyByExample.GeneralizedOrderedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := by
      intro h1
      exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder)
    have v_linearly_orderable : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := (i_2 v_discrete)
    have i_3 : (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) → TopologyByExample.GeneralizedOrderedSpace Empty := by
      intro h1
      exact (TopologyByExample.generalizedOrdered_of_orderable h1 : TopologyByExample.GeneralizedOrderedSpace Empty)
    have v_go_space : TopologyByExample.GeneralizedOrderedSpace Empty := (i_3 v_linearly_orderable)
    exact v_go_space
  have s2 : TopologyByExample.GeneralizedOrderedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
      intro h1
      exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have v_linearly_orderable : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := (i_2 v_discrete)
    have i_3 : (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) → TopologyByExample.GeneralizedOrderedSpace Unit := by
      intro h1
      exact (TopologyByExample.generalizedOrdered_of_orderable h1 : TopologyByExample.GeneralizedOrderedSpace Unit)
    have v_go_space : TopologyByExample.GeneralizedOrderedSpace Unit := (i_3 v_linearly_orderable)
    exact v_go_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.generalizedOrdered_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.generalizedOrdered_iff h.some).2 s2

/-- Application of `indiscrete-implies-noetherian`. -/
@[nolint unusedArguments]
theorem imp0714 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.indiscrete_noetherianSpace

/-- Application of `noetherian-implies-hereditarily-paracompact`. -/
@[nolint unusedArguments]
theorem imp0715 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.hereditarilyParacompactSpace_of_noetherianSpace

/-- Application of `noetherian-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0716 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    CompactSpace X :=
    inferInstance

/-- Application of `cw-compact-implies-finitely-generated-homology`. -/
@[nolint unusedArguments]
theorem imp0717 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologyByExample.FinitelyGeneratedHomologySpace X :=
    TopologyByExample.CWComplexes.cw_compact_finitelyGeneratedHomology

/-- Application of `construction_induced.subsingleton-characterisation.k2-hausdorff.True`. -/
@[nolint unusedArguments]
theorem imp0718 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactTests.KTwoHausdorff X := by
  have s1 : TopologyByExample.CompactTests.KTwoHausdorff Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → TopologyByExample.CompactTests.KOneHausdorff Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff Empty)
    have v_k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff Empty := (i_2 v_t2)
    have i_3 : (TopologyByExample.CompactTests.KOneHausdorff Empty) → TopologyByExample.CompactTests.KTwoHausdorff Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.k1h_k2h : TopologyByExample.CompactTests.KTwoHausdorff Empty)
    have v_k2_hausdorff : TopologyByExample.CompactTests.KTwoHausdorff Empty := (i_3 v_k1_hausdorff)
    exact v_k2_hausdorff
  have s2 : TopologyByExample.CompactTests.KTwoHausdorff Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → TopologyByExample.CompactTests.KOneHausdorff Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.t2_k1h : TopologyByExample.CompactTests.KOneHausdorff Unit)
    have v_k1_hausdorff : TopologyByExample.CompactTests.KOneHausdorff Unit := (i_2 v_t2)
    have i_3 : (TopologyByExample.CompactTests.KOneHausdorff Unit) → TopologyByExample.CompactTests.KTwoHausdorff Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.k1h_k2h : TopologyByExample.CompactTests.KTwoHausdorff Unit)
    have v_k2_hausdorff : TopologyByExample.CompactTests.KTwoHausdorff Unit := (i_3 v_k1_hausdorff)
    exact v_k2_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CompactTests.k2h_iff h.some).2 s1
  · exact (TopologyByExample.CompactTests.k2h_iff h.some).2 s2

/-- Application of `condition.nonempty.~path-connected`. -/
@[nolint unusedArguments]
theorem imp0719 (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.PathPreconnectedSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h

/-- Application of `t0-admits-group-implies-t2`. -/
@[nolint unusedArguments]
theorem imp0720 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    T2Space X :=
    TopologyByExample.HomeoGroups.t0_admitsGroup_t2

/-- Application of `cardinality-c-implies-not-cardinality-less-than-c`. -/
@[nolint unusedArguments]
theorem imp0721 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    ¬(Cardinal.mk X < Cardinal.continuum) :=
    TopologyByExample.cardinalityContinuum_not_less h1

/-- Application of `hyperconnected-t2-implies-subsingleton`. -/
@[nolint unusedArguments]
theorem imp0722 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [T2Space X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_preirreducibleSpace_of_t2Space

/-- Application of `construction_induced.subsingleton-characterisation.homogeneous.True`. -/
@[nolint unusedArguments]
theorem imp0723 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HomogeneousSpace X := by
  have s1 : TopologyByExample.HomogeneousSpace Empty := by
    have v_homogeneous : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
    exact v_homogeneous
  have s2 : TopologyByExample.HomogeneousSpace Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → TopologyByExample.BihomogeneousSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous : TopologyByExample.BihomogeneousSpace Unit)
    have v_bihomogeneous : TopologyByExample.BihomogeneousSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (TopologyByExample.BihomogeneousSpace Unit) → TopologyByExample.HomogeneousSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.bihomogeneous_homogeneous : TopologyByExample.HomogeneousSpace Unit)
    have v_homogeneous : TopologyByExample.HomogeneousSpace Unit := (i_2 v_bihomogeneous)
    exact v_homogeneous
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.homogeneousSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.homogeneousSpace_iff h.some).2 s2

/-- Application of `condition.nonempty.~hyperconnected`. -/
@[nolint unusedArguments]
theorem imp0724 (X : Type u) [TopologicalSpace X] :
    (¬(PreirreducibleSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h

/-- Application of `admits-topological-group-structure-implies-bihomogeneous`. -/
@[nolint unusedArguments]
theorem imp0725 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

/-- Application of `fixed-point-property-implies-connected`. -/
@[nolint unusedArguments]
theorem imp0726 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    PreconnectedSpace X :=
    TopologyByExample.PolishSpaces.fixedPointProperty_preconnected

/-- Application of `construction_induced.subsingleton-characterisation.gdelta-points.True`. -/
@[nolint unusedArguments]
theorem imp0727 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ∀ x : X, IsGδ ({x} : Set X) := by
  have s1 : ∀ x : Empty, IsGδ ({x} : Set Empty) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_3 v_t2)
    have i_4 : (PerfectlyNormalSpace Empty) → (T1Space Empty) → ∀ x : Empty, IsGδ ({x} : Set Empty) := by
      intro h1 h2
      exact (TopologyByExample.gdeltaPoints_of_perfectlyNormal : ∀ x : Empty, IsGδ ({x} : Set Empty))
    have v_gdelta_points : ∀ x : Empty, IsGδ ({x} : Set Empty) := (i_4 v_perfectly_normal v_t1)
    exact v_gdelta_points
  have s2 : ∀ x : Unit, IsGδ ({x} : Set Unit) := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_3 v_t2)
    have i_4 : (PerfectlyNormalSpace Unit) → (T1Space Unit) → ∀ x : Unit, IsGδ ({x} : Set Unit) := by
      intro h1 h2
      exact (TopologyByExample.gdeltaPoints_of_perfectlyNormal : ∀ x : Unit, IsGδ ({x} : Set Unit))
    have v_gdelta_points : ∀ x : Unit, IsGδ ({x} : Set Unit) := (i_4 v_perfectly_normal v_t1)
    exact v_gdelta_points
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.gdeltaPoints_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.gdeltaPoints_iff h.some).2 s2

/-- Application of `submetrizable-lindelof-implies-separable-compression`. -/
@[nolint unusedArguments]
theorem imp0728 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [LindelofSpace X] :
    TopologyByExample.SeparableCompression X :=
    TopologyByExample.SeparableCompression.of_lindelof

/-- Application of `connected-less-than-continuum-implies-strongly-connected`. -/
@[nolint unusedArguments]
theorem imp0729 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_of_cardinalityLessThanContinuum h2

/-- Application of `regular-weakly-locally-compact-implies-completely-regular`. -/
@[nolint unusedArguments]
theorem imp0730 (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace

/-- Application of `construction_induced.subsingleton-characterisation.door.True`. -/
@[nolint unusedArguments]
theorem imp0731 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.DoorSpace X := by
  have s1 : TopologyByExample.DoorSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.DoorSpace Empty := by
      intro h1
      exact (TopologyByExample.DoorSpace.of_discrete : TopologyByExample.DoorSpace Empty)
    have v_door : TopologyByExample.DoorSpace Empty := (i_2 v_discrete)
    exact v_door
  have s2 : TopologyByExample.DoorSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.DoorSpace Unit := by
      intro h1
      exact (TopologyByExample.DoorSpace.of_discrete : TopologyByExample.DoorSpace Unit)
    have v_door : TopologyByExample.DoorSpace Unit := (i_2 v_discrete)
    exact v_door
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.DoorSpace.invariant h.some).2 s1
  · exact (TopologyByExample.DoorSpace.invariant h.some).2 s2

/-- Application of `lindelof-implies-countable-extent`. -/
@[nolint unusedArguments]
theorem imp0732 (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_lindelofSpace

/-- Application of `cw-complex-countable-extent-implies-separable`. -/
@[nolint unusedArguments]
theorem imp0733 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CWComplexes.cw_countableExtent_separable h2

/-- Application of `t2-sequential-weight-at-most-c-implies-cardinality-at-most-c`. -/
@[nolint unusedArguments]
theorem imp0734 (X : Type u) [TopologicalSpace X] [T2Space X] [SequentialSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.t2_sequential_weightAtMostContinuum_cardAtMostContinuum

/-- Application of `construction_induced.subsingleton-characterisation.2-markov-menger.True`. -/
@[nolint unusedArguments]
theorem imp0735 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoverGames.Wins .point .fin .two X := by
  have s1 : TopologyByExample.CoverGames.Wins .point .fin .two Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Countable Empty := by
      intro h1
      exact (inferInstance : Countable Empty)
    have v_countable : Countable Empty := (i_2 v_finite)
    have i_3 : (Countable Empty) → TopologyByExample.CoverGames.Wins .point .one .current Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Empty)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Empty := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Empty) → TopologyByExample.CoverGames.Wins .point .fin .current Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .point .fin .current Empty)
    have v_markov_menger : TopologyByExample.CoverGames.Wins .point .fin .current Empty := (i_4 v_markov_rothberger)
    have i_5 : (TopologyByExample.CoverGames.Wins .point .fin .current Empty) → TopologyByExample.CoverGames.Wins .point .fin .two Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.two h1 : TopologyByExample.CoverGames.Wins .point .fin .two Empty)
    have v_2_markov_menger : TopologyByExample.CoverGames.Wins .point .fin .two Empty := (i_5 v_markov_menger)
    exact v_2_markov_menger
  have s2 : TopologyByExample.CoverGames.Wins .point .fin .two Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Countable Unit := by
      intro h1
      exact (inferInstance : Countable Unit)
    have v_countable : Countable Unit := (i_2 v_finite)
    have i_3 : (Countable Unit) → TopologyByExample.CoverGames.Wins .point .one .current Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.markov_of_countable : TopologyByExample.CoverGames.Wins .point .one .current Unit)
    have v_markov_rothberger : TopologyByExample.CoverGames.Wins .point .one .current Unit := (i_3 v_countable)
    have i_4 : (TopologyByExample.CoverGames.Wins .point .one .current Unit) → TopologyByExample.CoverGames.Wins .point .fin .current Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.finite h1 : TopologyByExample.CoverGames.Wins .point .fin .current Unit)
    have v_markov_menger : TopologyByExample.CoverGames.Wins .point .fin .current Unit := (i_4 v_markov_rothberger)
    have i_5 : (TopologyByExample.CoverGames.Wins .point .fin .current Unit) → TopologyByExample.CoverGames.Wins .point .fin .two Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.Wins.two h1 : TopologyByExample.CoverGames.Wins .point .fin .two Unit)
    have v_2_markov_menger : TopologyByExample.CoverGames.Wins .point .fin .two Unit := (i_5 v_markov_menger)
    exact v_2_markov_menger
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s1
  · exact (TopologyByExample.CoverGames.wins_iff h.some).2 s2

/-- Application of `countable-implies-countable-network`. -/
@[nolint unusedArguments]
theorem imp0736 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.CountableNetwork.of_countable

/-- Application of `countable-network-implies-sigma-locally-finite-network`. -/
@[nolint unusedArguments]
theorem imp0737 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.SigmaLocallyFiniteNetwork.of_countable

/-- Application of `anticompact-sigma-locally-finite-network-implies-sigma-locally-finite-k-network`. -/
@[nolint unusedArguments]
theorem imp0738 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.of_anticompact

/-- Application of `anticompact-implies-no-injective-convergent-sequence`. -/
@[nolint unusedArguments]
theorem imp0739 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.not_hasNontrivialConvergentSequence_of_anticompactSpace

/-- Application of `first-countable-not-has-nontrivial-convergent-sequence-implies-alexandrov`. -/
@[nolint unusedArguments]
theorem imp0740 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov h2

/-- Application of `pseudometrizable-implies-paracompact`. -/
@[nolint unusedArguments]
theorem imp0741 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace

/-- Application of `sigma-locally-finite-k-network-lindelof-implies-countable-k-network`. -/
@[nolint unusedArguments]
theorem imp0742 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteKNetwork X] [LindelofSpace X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.countable_of_lindelof

/-- Application of `basically-disconnected-implies-zero-set-f-space`. -/
@[nolint unusedArguments]
theorem imp0743 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.ZeroSetFSpace X :=
    TopologyByExample.basicallyDisconnected_zeroSetF

/-- Application of `monotonically-normal-implies-hereditarily-collectionwise-normal`. -/
@[nolint unusedArguments]
theorem imp0744 (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwise_of_monotoneNormal

/-- Application of `hereditarily-collectionwise-normal-implies-collectionwise-normal`. -/
@[nolint unusedArguments]
theorem imp0745 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    TopologyByExample.collectionwise_of_hereditary

/-- Application of `corson-compact-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0746 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_compact

/-- Application of `conditions-imply-continuum-space`. -/
@[nolint unusedArguments]
theorem imp0747 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [PreconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.intro

/-- Application of `completely-regular-less-than-continuum-implies-zero-dimensional`. -/
@[nolint unusedArguments]
theorem imp0748 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.zeroDimensional_of_completelyRegular_small h2

/-- Application of `condition.nonempty.~completely-regular`. -/
@[nolint unusedArguments]
theorem imp0749 (X : Type u) [TopologicalSpace X] :
    (¬(CompletelyRegularSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h

/-- Application of `indiscrete-nonempty-implies-admits-topological-group-structure`. -/
@[nolint unusedArguments]
theorem imp0750 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.indiscrete_nonempty_admitsTopologicalGroupStructure

/-- Application of `indiscrete-implies-partition-topology`. -/
@[nolint unusedArguments]
theorem imp0751 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.PartitionTopologySpace.of_indiscrete

/-- Application of `countable-implies-markov-rothberger`. -/
@[nolint unusedArguments]
theorem imp0752 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CoverGames.Wins .point .one .current X :=
    TopologyByExample.CoverGames.markov_of_countable

/-- Application of `markov-rothberger-implies-markov-menger`. -/
@[nolint unusedArguments]
theorem imp0753 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- Application of `p-space-connected-strongly-connected`. -/
@[nolint unusedArguments]
theorem imp0754 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [PreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.PSpace.stronglyConnectedSpace

/-- Application of `totally-disconnected-implies-sober`. -/
@[nolint unusedArguments]
theorem imp0755 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.SizeTwoGapResolutions.soberSpace_of_totallyDisconnected

/-- Application of `construction_induced.subsingleton-characterisation.regular-hausdorff.True`. -/
@[nolint unusedArguments]
theorem imp0756 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    RegularSpace X ∧ T2Space X := by
  have s1 : RegularSpace Empty ∧ T2Space Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_2 v_metrizable)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Empty) → (T2Space Empty) → RegularSpace Empty ∧ T2Space Empty := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Empty ∧ T2Space Empty)
    have v_regular_hausdorff : RegularSpace Empty ∧ T2Space Empty := (i_4 v_regular v_t2)
    exact v_regular_hausdorff
  have s2 : RegularSpace Unit ∧ T2Space Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (CompletelyRegularSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_2 v_completely_regular)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (RegularSpace Unit) → (T2Space Unit) → RegularSpace Unit ∧ T2Space Unit := by
      intro h1 h2
      exact (TopologyByExample.PropertyCombinations.RegularHausdorff.intro : RegularSpace Unit ∧ T2Space Unit)
    have v_regular_hausdorff : RegularSpace Unit ∧ T2Space Unit := (i_4 v_regular v_t2)
    exact v_regular_hausdorff
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.RegularHausdorff.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.RegularHausdorff.invariant h.some).2 s2

/-- Application of `closed-retracts-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0757 (X : Type u) [TopologicalSpace X] [TopologyByExample.ClosedRetracts X] :
    T1Space X :=
    TopologyByExample.t1_of_closedRetracts

/-- Application of `conditions-imply-tychonoff`. -/
@[nolint unusedArguments]
theorem imp0758 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T2Space X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.Tychonoff.intro

/-- Application of `semimetrizable-implies-first-countable`. -/
@[nolint unusedArguments]
theorem imp0759 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    FirstCountableTopology X :=
    TopologyByExample.Develop.semi_first

/-- Application of `compact-implies-locally-relatively-compact`. -/
@[nolint unusedArguments]
theorem imp0760 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    inferInstance

/-- Application of `completely-metrizable-implies-dieudonne-complete`. -/
@[nolint unusedArguments]
theorem imp0761 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.dieudonneComplete_of_completelyMetrizable

/-- Application of `countably-compact-implies-limit-point-compact`. -/
@[nolint unusedArguments]
theorem imp0762 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_countablyCompactSpace

/-- Application of `finite-cantor-bendixson-rank-countable-extent-implies-lindelof`. -/
@[nolint unusedArguments]
theorem imp0763 (X : Type u) [TopologicalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_finiteRank_countableExtent h2

/-- Application of `hyperconnected-implies-strongly-connected`. -/
@[nolint unusedArguments]
theorem imp0764 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    inferInstance

/-- Application of `paracompact-t2-scattered-implies-zero-dimensional`. -/
@[nolint unusedArguments]
theorem imp0765 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace

/-- Application of `almost-discrete-implies-completely-normal`. -/
@[nolint unusedArguments]
theorem imp0766 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.AlmostDiscreteSpace.completelyNormalSpace

/-- Application of `regular-weakly-locally-compact-implies-baire`. -/
@[nolint unusedArguments]
theorem imp0767 (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace

/-- Application of `contains-beta-nat-implies-not-p-space`. -/
@[nolint unusedArguments]
theorem imp0768 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.PSpace X) :=
    TopologyByExample.containsBetaNat_not_pSpace

/-- Application of `normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional`. -/
@[nolint unusedArguments]
theorem imp0769 (X : Type u) [TopologicalSpace X] [NormalSpace X] [T2Space X] [SigmaCompactSpace X] [TotallyDisconnectedSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace

/-- Application of `t1-biconnected-implies-totally-path-disconnected`. -/
@[nolint unusedArguments]
theorem imp0770 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_t1Space_of_biconnectedSpace

/-- Application of `construction_induced.subsingleton-characterisation.quasi-sober.True`. -/
@[nolint unusedArguments]
theorem imp0771 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    QuasiSober X := by
  have s1 : QuasiSober Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.LocallyFiniteSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyFiniteSpace.of_discrete : TopologyByExample.LocallyFiniteSpace Empty)
    have v_locally_finite : TopologyByExample.LocallyFiniteSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologyByExample.LocallyFiniteSpace Empty) → QuasiSober Empty := by
      intro h1
      exact (TopologyByExample.LocallyFiniteSpace.quasiSober : QuasiSober Empty)
    have v_quasi_sober : QuasiSober Empty := (i_3 v_locally_finite)
    exact v_quasi_sober
  have s2 : QuasiSober Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.LocallyFiniteSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyFiniteSpace.of_discrete : TopologyByExample.LocallyFiniteSpace Unit)
    have v_locally_finite : TopologyByExample.LocallyFiniteSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologyByExample.LocallyFiniteSpace Unit) → QuasiSober Unit := by
      intro h1
      exact (TopologyByExample.LocallyFiniteSpace.quasiSober : QuasiSober Unit)
    have v_quasi_sober : QuasiSober Unit := (i_3 v_locally_finite)
    exact v_quasi_sober
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.quasiSober_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.quasiSober_iff h.some).2 s2

/-- Application of `finite-implies-locally-finite`. -/
@[nolint unusedArguments]
theorem imp0772 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.LocallyFiniteSpace.of_finite

/-- Application of `sober-implies-quasi-sober`. -/
@[nolint unusedArguments]
theorem imp0773 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    QuasiSober X :=
    inferInstance

/-- Application of `construction_induced.subsingleton-characterisation.k1-space.True`. -/
@[nolint unusedArguments]
theorem imp0774 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompactlyCoherentSpace X := by
  have s1 : CompactlyCoherentSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → SequentialSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_sequential : SequentialSpace Empty)
    have v_sequential : SequentialSpace Empty := (i_1 v_cw_complex)
    have i_2 : (SequentialSpace Empty) → CompactlyGeneratedSpace Empty := by
      intro h1
      exact (TopologyByExample.compactlyGenerated_of_sequential : CompactlyGeneratedSpace Empty)
    have v_k2_space : CompactlyGeneratedSpace Empty := (i_2 v_sequential)
    have i_3 : (CompactlyGeneratedSpace Empty) → CompactlyCoherentSpace Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.two_one : CompactlyCoherentSpace Empty)
    have v_k1_space : CompactlyCoherentSpace Empty := (i_3 v_k2_space)
    exact v_k1_space
  have s2 : CompactlyCoherentSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → TopologyByExample.CompactTests.KOmega false Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false Unit)
    have v_k_omega_1_space : TopologyByExample.CompactTests.KOmega false Unit := (i_2 v_compact)
    have i_3 : (TopologyByExample.CompactTests.KOmega false Unit) → CompactlyCoherentSpace Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.omega_one h1 : CompactlyCoherentSpace Unit)
    have v_k1_space : CompactlyCoherentSpace Unit := (i_3 v_k_omega_1_space)
    exact v_k1_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CompactTests.coherent_iff h.some).2 s1
  · exact (TopologyByExample.CompactTests.coherent_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.radial.True`. -/
@[nolint unusedArguments]
theorem imp0775 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RadialSpace X := by
  have s1 : TopologyByExample.RadialSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := by
      intro h1
      exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder)
    have v_linearly_orderable : ∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder := (i_2 v_discrete)
    have i_3 : (∃ o : LinearOrder Empty, @OrderTopology Empty _ o.toPreorder) → TopologyByExample.RadialSpace Empty := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.linearlyOrderable_radial h1 : TopologyByExample.RadialSpace Empty)
    have v_radial : TopologyByExample.RadialSpace Empty := (i_3 v_linearly_orderable)
    exact v_radial
  have s2 : TopologyByExample.RadialSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := by
      intro h1
      exact (TopologyByExample.discrete_linearlyOrderable : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder)
    have v_linearly_orderable : ∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder := (i_2 v_discrete)
    have i_3 : (∃ o : LinearOrder Unit, @OrderTopology Unit _ o.toPreorder) → TopologyByExample.RadialSpace Unit := by
      intro h1
      exact (TopologyByExample.CompactHausdorff.linearlyOrderable_radial h1 : TopologyByExample.RadialSpace Unit)
    have v_radial : TopologyByExample.RadialSpace Unit := (i_3 v_linearly_orderable)
    exact v_radial
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.radialSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.radialSpace_iff h.some).2 s2

/-- Application of `countable-homeo-open-orbits-implies-finitely-many-orbits`. -/
@[nolint unusedArguments]
theorem imp0776 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [TopologyByExample.OpenOrbitsSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.finitelyManyOrbits_of_countableHomeo_openOrbits

/-- Application of `countable-homeo-finitely-many-orbits-implies-countable`. -/
@[nolint unusedArguments]
theorem imp0777 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableHomeomorphismGroup X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    Countable X :=
    TopologyByExample.HomeoGroups.countableHomeo_finitelyManyOrbits_countable

/-- Application of `uniquely-homogeneous-implies-homogeneous`. -/
@[nolint unusedArguments]
theorem imp0778 (X : Type u) [TopologicalSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.HomeoGroups.uniquelyHomogeneous_homogeneous

/-- Application of `homogeneous-has-isolated-point-implies-discrete`. -/
@[nolint unusedArguments]
theorem imp0779 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasIsolatedPoint X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.homogeneous_hasIsolatedPoint_discrete

/-- Application of `scattered-second-countable-implies-sigma-compact`. -/
@[nolint unusedArguments]
theorem imp0780 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.ScatteredSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.PolishSpaces.scattered_secondCountable_sigmaCompact

/-- Application of `homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact`. -/
@[nolint unusedArguments]
theorem imp0781 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] (h2 : ¬(WeaklyLocallyCompactSpace X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
    TopologyByExample.homogeneous_not_weaklyLocallyCompact_nowhereLocallyCompact h2

/-- Application of `completely-normal-connected-scattered-implies-strongly-connected`. -/
@[nolint unusedArguments]
theorem imp0782 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [PreconnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_completelyNormalSpace_preconnectedSpace_scatteredSpace

/-- Application of `condition.nonempty.almost-discrete`. -/
@[nolint unusedArguments]
theorem imp0783 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h

/-- Application of `door-implies-has-closed-point`. -/
@[nolint unusedArguments]
theorem imp0784 (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.DoorSpace.hasClosedPoint

/-- Application of `ultraconnected-has-closed-point-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0785 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_ultraconnectedSpace_of_hasClosedPoint

/-- Application of `subsingleton-hfpp-implies-admits-group`. -/
@[nolint unusedArguments]
theorem imp0786 (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.HomeoGroups.subsingleton_hfpp_admitsGroup

/-- Application of `admits-group-implies-h-space`. -/
@[nolint unusedArguments]
theorem imp0787 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure

/-- Application of `embeds-in-w-group-implies-w-space`. -/
@[nolint unusedArguments]
theorem imp0788 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.EmbedsInWGroup.wSpace

/-- Application of `construction_induced.subsingleton-characterisation.sober.True`. -/
@[nolint unusedArguments]
theorem imp0789 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SoberSpace X := by
  have s1 : TopologyByExample.SoberSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → TopologyByExample.SoberSpace Empty := by
      intro h1
      exact (TopologyByExample.soberSpace_of_t2Space : TopologyByExample.SoberSpace Empty)
    have v_sober : TopologyByExample.SoberSpace Empty := (i_2 v_t2)
    exact v_sober
  have s2 : TopologyByExample.SoberSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → TopologyByExample.SoberSpace Unit := by
      intro h1
      exact (TopologyByExample.soberSpace_of_t2Space : TopologyByExample.SoberSpace Unit)
    have v_sober : TopologyByExample.SoberSpace Unit := (i_2 v_t2)
    exact v_sober
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.soberSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.soberSpace_iff h.some).2 s2

/-- Application of `sober-implies-well-filtered`. -/
@[nolint unusedArguments]
theorem imp0790 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.wellFilteredSpace_of_soberSpace

/-- Application of `spectral-implies-coherent`. -/
@[nolint unusedArguments]
theorem imp0791 (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.Spectral.coherent

/-- Application of `first-countable-t1-well-filtered-coherent-implies-kc`. -/
@[nolint unusedArguments]
theorem imp0792 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoherentSpace X] [FirstCountableTopology X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5145.kcSpace_of_t1_wellFiltered_coherent_firstCountable

/-- Application of `spectral-implies-compact-open-basis`. -/
@[nolint unusedArguments]
theorem imp0793 (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    PrespectralSpace X :=
    TopologyByExample.Spectral.prespectral

/-- Application of `kc-compact-open-basis-implies-zero-dimensional`. -/
@[nolint unusedArguments]
theorem imp0794 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] [PrespectralSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_kcSpace_of_prespectral

/-- Application of `indiscrete-implies-locally-path-connected`. -/
@[nolint unusedArguments]
theorem imp0795 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    LocallyPathConnectedSpace X :=
    inferInstance

/-- Application of `countable-implies-weight-at-most-c`. -/
@[nolint unusedArguments]
theorem imp0796 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.countable_weightAtMostContinuum

/-- Application of `k1-space-hemicompact-implies-k-omega-1-space`. -/
@[nolint unusedArguments]
theorem imp0797 (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    TopologyByExample.CompactTests.KOmega false X :=
    TopologyByExample.CompactTests.one_hemi_omega

/-- Application of `normal-gdelta-space-implies-perfectly-normal`. -/
@[nolint unusedArguments]
theorem imp0798 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.GDeltaSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.GDeltaSpace.perfectlyNormal

/-- Application of `construction_induced.subsingleton-characterisation.limit-point-compact.True`. -/
@[nolint unusedArguments]
theorem imp0799 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  have s1 : ∀ s : Set Empty, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → IndiscreteTopology Empty := by
      intro h1
      exact (inferInstance : IndiscreteTopology Empty)
    have v_indiscrete : IndiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (IndiscreteTopology Empty) → TopologyByExample.UltraconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.UltraconnectedSpace Empty)
    have v_ultraconnected : TopologyByExample.UltraconnectedSpace Empty := (i_2 v_indiscrete)
    have i_3 : (TopologyByExample.UltraconnectedSpace Empty) → ∀ s : Set Empty, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
      intro h1
      exact (TopologyByExample.limitPointCompact_of_ultraconnectedSpace : ∀ s : Set Empty, s.Infinite → ∃ x, AccPt x (𝓟 s))
    have v_limit_point_compact : ∀ s : Set Empty, s.Infinite → ∃ x, AccPt x (𝓟 s) := (i_3 v_ultraconnected)
    exact v_limit_point_compact
  have s2 : ∀ s : Set Unit, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → CountablyCompactSpace Unit := by
      intro h1
      exact (inferInstance : CountablyCompactSpace Unit)
    have v_countably_compact : CountablyCompactSpace Unit := (i_2 v_compact)
    have i_3 : (CountablyCompactSpace Unit) → ∀ s : Set Unit, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
      intro h1
      exact (TopologyByExample.limitPointCompact_of_countablyCompactSpace : ∀ s : Set Unit, s.Infinite → ∃ x, AccPt x (𝓟 s))
    have v_limit_point_compact : ∀ s : Set Unit, s.Infinite → ∃ x, AccPt x (𝓟 s) := (i_3 v_countably_compact)
    exact v_limit_point_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.limitPointCompact_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.limitPointCompact_iff h.some).2 s2

/-- Application of `countable-pi-weight-implies-separable`. -/
@[nolint unusedArguments]
theorem imp0800 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CountablePiWeight.separable

/-- Application of `construction_induced.subsingleton-characterisation.cardinality-at-most-c.True`. -/
@[nolint unusedArguments]
theorem imp0801 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Cardinal.mk X ≤ Cardinal.continuum := by
  have s1 : Cardinal.mk Empty ≤ Cardinal.continuum := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have v_rigid : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
    have i_2 : (TopologyByExample.RigidSpace Empty) → T0Space Empty := by
      intro h1
      exact (TopologyByExample.rigid_t0Space : T0Space Empty)
    have v_t0 : T0Space Empty := (i_2 v_rigid)
    have i_3 : (SecondCountableTopology Empty) → (T0Space Empty) → Cardinal.mk Empty ≤ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum : Cardinal.mk Empty ≤ Cardinal.continuum)
    have v_cardinality_at_most_c : Cardinal.mk Empty ≤ Cardinal.continuum := (i_3 v_second_countable v_t0)
    exact v_cardinality_at_most_c
  have s2 : Cardinal.mk Unit ≤ Cardinal.continuum := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have i_2 : (TopologyByExample.FixedPointProperty Unit) → T0Space Unit := by
      intro h1
      exact (TopologyByExample.fixedPointProperty_t0Space : T0Space Unit)
    have v_t0 : T0Space Unit := (i_2 v_fixed_point_property)
    have i_3 : (SecondCountableTopology Unit) → (T0Space Unit) → Cardinal.mk Unit ≤ Cardinal.continuum := by
      intro h1 h2
      exact (TopologyByExample.CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum : Cardinal.mk Unit ≤ Cardinal.continuum)
    have v_cardinality_at_most_c : Cardinal.mk Unit ≤ Cardinal.continuum := (i_3 v_second_countable v_t0)
    exact v_cardinality_at_most_c
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.cardinalityAtMostContinuum_iff h.some).2 s1
  · exact (TopologyByExample.cardinalityAtMostContinuum_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.locally-embedded-arc-connected.True`. -/
@[nolint unusedArguments]
theorem imp0802 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyArcConnectedSpace X := by
  have s1 : TopologyByExample.LocallyArcConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty)
    have v_locally_arc_connected : TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty := (i_2 v_discrete)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace Empty) → (T2Space Empty) → TopologyByExample.LocallyArcConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.EmbeddedArcs.of_local_arc : TopologyByExample.LocallyArcConnectedSpace Empty)
    have v_locally_embedded_arc_connected : TopologyByExample.LocallyArcConnectedSpace Empty := (i_4 v_locally_arc_connected v_t2)
    exact v_locally_embedded_arc_connected
  have s2 : TopologyByExample.LocallyArcConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit)
    have v_locally_arc_connected : TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit := (i_2 v_discrete)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (TopologyByExample.LocallyInjectivelyPathConnectedSpace Unit) → (T2Space Unit) → TopologyByExample.LocallyArcConnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.EmbeddedArcs.of_local_arc : TopologyByExample.LocallyArcConnectedSpace Unit)
    have v_locally_embedded_arc_connected : TopologyByExample.LocallyArcConnectedSpace Unit := (i_4 v_locally_arc_connected v_t2)
    exact v_locally_embedded_arc_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.EmbeddedArcs.local_iff h.some).2 s1
  · exact (TopologyByExample.EmbeddedArcs.local_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.countable-spread.True`. -/
@[nolint unusedArguments]
theorem imp0803 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableSpread X := by
  have s1 : TopologyByExample.CountableSpread Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → HereditarilyLindelofSpace Empty := by
      intro h1
      exact (inferInstance : HereditarilyLindelofSpace Empty)
    have v_hereditarily_lindelof : HereditarilyLindelofSpace Empty := (i_2 v_second_countable)
    have i_3 : (HereditarilyLindelofSpace Empty) → TopologyByExample.CountableSpread Empty := by
      intro h1
      exact (TopologyByExample.countableSpread_of_hereditarilyLindelof : TopologyByExample.CountableSpread Empty)
    have v_countable_spread : TopologyByExample.CountableSpread Empty := (i_3 v_hereditarily_lindelof)
    exact v_countable_spread
  have s2 : TopologyByExample.CountableSpread Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → HereditarilyLindelofSpace Unit := by
      intro h1
      exact (inferInstance : HereditarilyLindelofSpace Unit)
    have v_hereditarily_lindelof : HereditarilyLindelofSpace Unit := (i_2 v_second_countable)
    have i_3 : (HereditarilyLindelofSpace Unit) → TopologyByExample.CountableSpread Unit := by
      intro h1
      exact (TopologyByExample.countableSpread_of_hereditarilyLindelof : TopologyByExample.CountableSpread Unit)
    have v_countable_spread : TopologyByExample.CountableSpread Unit := (i_3 v_hereditarily_lindelof)
    exact v_countable_spread
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.countableSpread_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.countableSpread_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.unique-sequential-limits.True`. -/
@[nolint unusedArguments]
theorem imp0804 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.UniqueSequentialLimitsSpace X := by
  have s1 : TopologyByExample.UniqueSequentialLimitsSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → TopologyByExample.KCSpace Empty := by
      intro h1
      exact (TopologyByExample.kcSpace_of_t2Space : TopologyByExample.KCSpace Empty)
    have v_kc_space : TopologyByExample.KCSpace Empty := (i_2 v_t2)
    have i_3 : (TopologyByExample.KCSpace Empty) → TopologyByExample.UniqueSequentialLimitsSpace Empty := by
      intro h1
      exact (TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace : TopologyByExample.UniqueSequentialLimitsSpace Empty)
    have v_unique_sequential_limits : TopologyByExample.UniqueSequentialLimitsSpace Empty := (i_3 v_kc_space)
    exact v_unique_sequential_limits
  have s2 : TopologyByExample.UniqueSequentialLimitsSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → TopologyByExample.KCSpace Unit := by
      intro h1
      exact (TopologyByExample.kcSpace_of_t2Space : TopologyByExample.KCSpace Unit)
    have v_kc_space : TopologyByExample.KCSpace Unit := (i_2 v_t2)
    have i_3 : (TopologyByExample.KCSpace Unit) → TopologyByExample.UniqueSequentialLimitsSpace Unit := by
      intro h1
      exact (TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace : TopologyByExample.UniqueSequentialLimitsSpace Unit)
    have v_unique_sequential_limits : TopologyByExample.UniqueSequentialLimitsSpace Unit := (i_3 v_kc_space)
    exact v_unique_sequential_limits
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.uniqueSequentialLimitsSpace_iff h.some).2 s2

/-- Application of `locally-orderable-implies-locally-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0805 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyOrderableSpace.locally_hausdorff

/-- Application of `strongly-connected-implies-f-space`. -/
@[nolint unusedArguments]
theorem imp0806 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.FSpace X :=
    TopologyByExample.stronglyConnected_fSpace

/-- Application of `k-omega-3-space-implies-k1-hausdorff`. -/
@[nolint unusedArguments]
theorem imp0807 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    TopologyByExample.CompactTests.omega_k1h h1

/-- Application of `construction_induced.subsingleton-characterisation.sigma-locally-finite-k-network.True`. -/
@[nolint unusedArguments]
theorem imp0808 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X := by
  have s1 : TopologyByExample.SigmaLocallyFiniteKNetwork Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologyByExample.SigmaLocallyFiniteBase Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.SigmaLocallyFiniteBase Empty)
    have v_sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase Empty := (i_2 v_second_countable)
    have i_3 : (TopologyByExample.SigmaLocallyFiniteBase Empty) → TopologyByExample.SigmaLocallyFiniteKNetwork Empty := by
      intro h1
      exact (TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis : TopologyByExample.SigmaLocallyFiniteKNetwork Empty)
    have v_sigma_locally_finite_k_network : TopologyByExample.SigmaLocallyFiniteKNetwork Empty := (i_3 v_sigma_locally_finite_base)
    exact v_sigma_locally_finite_k_network
  have s2 : TopologyByExample.SigmaLocallyFiniteKNetwork Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → TopologyByExample.SigmaLocallyFiniteBase Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.SigmaLocallyFiniteBase Unit)
    have v_sigma_locally_finite_base : TopologyByExample.SigmaLocallyFiniteBase Unit := (i_2 v_second_countable)
    have i_3 : (TopologyByExample.SigmaLocallyFiniteBase Unit) → TopologyByExample.SigmaLocallyFiniteKNetwork Unit := by
      intro h1
      exact (TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis : TopologyByExample.SigmaLocallyFiniteKNetwork Unit)
    have v_sigma_locally_finite_k_network : TopologyByExample.SigmaLocallyFiniteKNetwork Unit := (i_3 v_sigma_locally_finite_base)
    exact v_sigma_locally_finite_k_network
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.SigmaLocallyFiniteKNetwork.invariant h.some).2 s1
  · exact (TopologyByExample.SigmaLocallyFiniteKNetwork.invariant h.some).2 s2

/-- Application of `arhangelskii-first-countable-compact-t2-cardinality`. -/
@[nolint unusedArguments]
theorem imp0809 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FirstCountableTopology X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2

/-- Application of `completely-regular-t0-lindelof-implies-realcompact`. -/
@[nolint unusedArguments]
theorem imp0810 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] [LindelofSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompactSpace_of_lindelofSpace

/-- Application of `construction_induced.subsingleton-characterisation.realcompact.True`. -/
@[nolint unusedArguments]
theorem imp0811 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RealcompactSpace X := by
  have s1 : TopologyByExample.RealcompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (CompactSpace Empty) → (T2Space Empty) → TopologyByExample.RealcompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.RealcompactSpace.of_compactSpace : TopologyByExample.RealcompactSpace Empty)
    have v_realcompact : TopologyByExample.RealcompactSpace Empty := (i_4 v_compact v_t2)
    exact v_realcompact
  have s2 : TopologyByExample.RealcompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → TopologyByExample.RealcompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.RealcompactSpace.of_compactSpace : TopologyByExample.RealcompactSpace Unit)
    have v_realcompact : TopologyByExample.RealcompactSpace Unit := (i_3 v_compact v_t2)
    exact v_realcompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.realcompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.realcompactSpace_iff h.some).2 s2

/-- Application of `connected-totally-disconnected-implies-discrete`. -/
@[nolint unusedArguments]
theorem imp0812 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_preconnectedSpace

/-- Application of `totally-disconnected-implies-punctiform`. -/
@[nolint unusedArguments]
theorem imp0813 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.PunctiformSpace X :=
    TopologyByExample.PolishSpaces.totallyDisconnected_punctiform

/-- Application of `conditions-imply-stone-space`. -/
@[nolint unusedArguments]
theorem imp0814 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X :=
    TopologyByExample.PropertyCombinations.StoneSpace.intro

/-- Application of `stone-space-implies-spectral`. -/
@[nolint unusedArguments]
theorem imp0815 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    SpectralSpace X :=
    TopologyByExample.Spectral.of_stone h1

/-- Application of `sigma-locally-compact-implies-sigma-compact`. -/
@[nolint unusedArguments]
theorem imp0816 (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_sigmaLocallyCompact h1

/-- Application of `sigma-locally-compact-implies-weakly-locally-compact`. -/
@[nolint unusedArguments]
theorem imp0817 (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_sigmaLocallyCompact h1

/-- Application of `weakly-locally-compact-perfectly-normal-implies-first-countable`. -/
@[nolint unusedArguments]
theorem imp0818 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace

/-- Application of `paracompact-countably-compact-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0819 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- Application of `weakly-locally-compact-t2-biconnected-implies-subsingleton`. -/
@[nolint unusedArguments]
theorem imp0820 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_weaklyLocallyCompactSpace_of_t2Space_of_biconnectedSpace

/-- Application of `construction_induced.subsingleton-characterisation.zero-set-f-space.True`. -/
@[nolint unusedArguments]
theorem imp0821 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ZeroSetFSpace X := by
  have s1 : TopologyByExample.ZeroSetFSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → ParacompactSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_paracompact : ParacompactSpace Empty)
    have v_paracompact : ParacompactSpace Empty := (i_1 v_cw_complex)
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (ParacompactSpace Empty) → (T2Space Empty) → NormalSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space : NormalSpace Empty)
    have v_normal : NormalSpace Empty := (i_3 v_paracompact v_t2)
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_4 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_4 v_subsingleton)
    have i_5 : (Finite Empty) → TopologyByExample.FSpace Empty := by
      intro h1
      exact (TopologyByExample.finite_fSpace : TopologyByExample.FSpace Empty)
    have v_f_space : TopologyByExample.FSpace Empty := (i_5 v_finite)
    have i_6 : (NormalSpace Empty) → (TopologyByExample.FSpace Empty) → TopologyByExample.ZeroSetFSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.normal_fSpace_zeroSetF : TopologyByExample.ZeroSetFSpace Empty)
    have v_zero_set_f_space : TopologyByExample.ZeroSetFSpace Empty := (i_6 v_normal v_f_space)
    exact v_zero_set_f_space
  have s2 : TopologyByExample.ZeroSetFSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (CompactSpace Unit) → (T2Space Unit) → NormalSpace Unit := by
      intro h1 h2
      exact (inferInstance : NormalSpace Unit)
    have v_normal : NormalSpace Unit := (i_3 v_compact v_t2)
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_4 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_4 v_subsingleton)
    have i_5 : (Finite Unit) → TopologyByExample.FSpace Unit := by
      intro h1
      exact (TopologyByExample.finite_fSpace : TopologyByExample.FSpace Unit)
    have v_f_space : TopologyByExample.FSpace Unit := (i_5 v_finite)
    have i_6 : (NormalSpace Unit) → (TopologyByExample.FSpace Unit) → TopologyByExample.ZeroSetFSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.normal_fSpace_zeroSetF : TopologyByExample.ZeroSetFSpace Unit)
    have v_zero_set_f_space : TopologyByExample.ZeroSetFSpace Unit := (i_6 v_normal v_f_space)
    exact v_zero_set_f_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.zeroSetFSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.zeroSetFSpace_iff h.some).2 s2

/-- Application of `subsingleton-implies-strongly-locally-homogeneous`. -/
@[nolint unusedArguments]
theorem imp0822 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.HomeoGroups.subsingleton_stronglyLocallyHomogeneousSpace

/-- Application of `cardinality-aleph-one-implies-uncountable`. -/
@[nolint unusedArguments]
theorem imp0823 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) :
    ¬(Countable X) :=
    TopologyByExample.CardinalityAlephOne.not_countable h1

/-- Application of `countable-functionally-hausdorff-implies-submetrizable`. -/
@[nolint unusedArguments]
theorem imp0824 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.submetrizableSpace_of_countable_of_functionallyHausdorffSpace

/-- Application of `simply-connected-implies-nonempty`. -/
@[nolint unusedArguments]
theorem imp0825 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    ¬(IsEmpty X) :=
    TopologyByExample.not_isEmpty_of_simplyConnectedSpace

/-- Application of `construction_induced.subsingleton-characterisation.sigma-compact.True`. -/
@[nolint unusedArguments]
theorem imp0826 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    SigmaCompactSpace X := by
  have s1 : SigmaCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → SigmaCompactSpace Empty := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Empty)
    have v_sigma_compact : SigmaCompactSpace Empty := (i_3 v_compact)
    exact v_sigma_compact
  have s2 : SigmaCompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → SigmaCompactSpace Unit := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Unit)
    have v_sigma_compact : SigmaCompactSpace Unit := (i_2 v_compact)
    exact v_sigma_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.sigmaCompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.sigmaCompactSpace_iff h.some).2 s2

/-- Application of `first-countable-implies-countable-pi-character`. -/
@[nolint unusedArguments]
theorem imp0827 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.CountablePiCharacter.of_first

/-- Application of `construction_induced.subsingleton-characterisation.countable-pi-weight.True`. -/
@[nolint unusedArguments]
theorem imp0828 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountablePiWeight X := by
  have s1 : TopologyByExample.CountablePiWeight Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → TopologyByExample.CountablePiWeight Empty := by
      intro h1
      exact (TopologyByExample.CountablePiWeight.of_second : TopologyByExample.CountablePiWeight Empty)
    have v_countable_pi_weight : TopologyByExample.CountablePiWeight Empty := (i_2 v_second_countable)
    exact v_countable_pi_weight
  have s2 : TopologyByExample.CountablePiWeight Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → TopologyByExample.CountablePiWeight Unit := by
      intro h1
      exact (TopologyByExample.CountablePiWeight.of_second : TopologyByExample.CountablePiWeight Unit)
    have v_countable_pi_weight : TopologyByExample.CountablePiWeight Unit := (i_2 v_second_countable)
    exact v_countable_pi_weight
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CountablePiWeight.congr h.some).2 s1
  · exact (TopologyByExample.CountablePiWeight.congr h.some).2 s2

/-- Application of `second-countable-implies-hereditarily-lindelof`. -/
@[nolint unusedArguments]
theorem imp0829 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    HereditarilyLindelofSpace X :=
    inferInstance

/-- Application of `first-countable-t2-countably-compact-implies-regular`. -/
@[nolint unusedArguments]
theorem imp0830 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T2Space X] [CountablyCompactSpace X] :
    RegularSpace X :=
    TopologyByExample.regularSpace_of_firstCountableTopology_of_countablyCompactSpace

/-- Application of `regular-t2-second-countable-implies-metrizable`. -/
@[nolint unusedArguments]
theorem imp0831 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] [SecondCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance

/-- Application of `condition.nonempty.~semiregular`. -/
@[nolint unusedArguments]
theorem imp0832 (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.SemiregularSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h

/-- Application of `quasi-sober-t0-implies-sober`. -/
@[nolint unusedArguments]
theorem imp0833 (X : Type u) [TopologicalSpace X] [QuasiSober X] [T0Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.sober_of_quasiSober

/-- Application of `hyperconnected-t1-sober-implies-subsingleton`. -/
@[nolint unusedArguments]
theorem imp0834 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [T1Space X] [TopologyByExample.SoberSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_hyperconnected_t1_sober

/-- Application of `construction_induced.subsingleton-characterisation.semiregular.True`. -/
@[nolint unusedArguments]
theorem imp0835 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SemiregularSpace X := by
  have s1 : TopologyByExample.SemiregularSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → RegularSpace Empty := by
      intro h1
      exact (inferInstance : RegularSpace Empty)
    have v_regular : RegularSpace Empty := (i_2 v_metrizable)
    have i_3 : (RegularSpace Empty) → TopologyByExample.SemiregularSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.SemiregularSpace Empty)
    have v_semiregular : TopologyByExample.SemiregularSpace Empty := (i_3 v_regular)
    exact v_semiregular
  have s2 : TopologyByExample.SemiregularSpace Unit := by
    have v_admits_topological_group_structure : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
    have i_1 : (TopologyByExample.AdmitsTopologicalGroupStructure Unit) → CompletelyRegularSpace Unit := by
      intro h1
      exact (TopologyByExample.completelyRegularSpace_of_admitsGroup : CompletelyRegularSpace Unit)
    have v_completely_regular : CompletelyRegularSpace Unit := (i_1 v_admits_topological_group_structure)
    have i_2 : (CompletelyRegularSpace Unit) → RegularSpace Unit := by
      intro h1
      exact (inferInstance : RegularSpace Unit)
    have v_regular : RegularSpace Unit := (i_2 v_completely_regular)
    have i_3 : (RegularSpace Unit) → TopologyByExample.SemiregularSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.SemiregularSpace Unit)
    have v_semiregular : TopologyByExample.SemiregularSpace Unit := (i_3 v_regular)
    exact v_semiregular
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.semiregularSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.semiregularSpace_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.t2.True`. -/
@[nolint unusedArguments]
theorem imp0836 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    T2Space X := by
  have s1 : T2Space Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    exact v_t2
  have s2 : T2Space Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    exact v_t2
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.t2Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.t2Space_iff h.some).2 s2

/-- Application of `open-orbits-connected-implies-homogeneous`. -/
@[nolint unusedArguments]
theorem imp0837 (X : Type u) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [PreconnectedSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.HomeoGroups.openOrbits_connected_homogeneous

/-- Application of `subsingleton-implies-finitely-many-orbits`. -/
@[nolint unusedArguments]
theorem imp0838 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
    TopologyByExample.HomeoGroups.subsingleton_finitelyManyOrbitsSpace

/-- Application of `condition.nonempty.~zero-dimensional`. -/
@[nolint unusedArguments]
theorem imp0839 (X : Type u) [TopologicalSpace X] :
    (¬(ZeroDimensionalSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h

/-- Application of `t1-nonempty-implies-has-closed-point`. -/
@[nolint unusedArguments]
theorem imp0840 (X : Type u) [TopologicalSpace X] [T1Space X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.hasClosedPoint_of_t1Space

/-- Application of `condition.nonempty.~second-countable`. -/
@[nolint unusedArguments]
theorem imp0841 (X : Type u) [TopologicalSpace X] :
    (¬(SecondCountableTopology X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h

/-- Application of `condition.nonempty.~locally-path-connected`. -/
@[nolint unusedArguments]
theorem imp0842 (X : Type u) [TopologicalSpace X] :
    (¬(LocallyPathConnectedSpace X)) → (Nonempty X) :=
    fun h ↦ by nonempty_of_literal h

/-- Application of `weakly-locally-compact-r1-implies-strongly-choquet`. -/
@[nolint unusedArguments]
theorem imp0843 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [R1Space X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.weak

/-- Application of `strongly-choquet-implies-baire`. -/
@[nolint unusedArguments]
theorem imp0844 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyChoquetSpace X] :
    BaireSpace X :=
    TopologyByExample.StronglyChoquetSpace.baire

/-- Application of `countable-t2-baire-countable-homeo-implies-finite`. -/
@[nolint unusedArguments]
theorem imp0845 (X : Type u) [TopologicalSpace X] [Countable X] [T2Space X] [BaireSpace X] [TopologyByExample.CountableHomeomorphismGroup X] :
    Finite X :=
    TopologyByExample.HomeoGroups.countable_baire_countableHomeo_finite

/-- Application of `discrete-countable-extent-implies-countable`. -/
@[nolint unusedArguments]
theorem imp0846 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    Countable X :=
    TopologyByExample.countable_of_countableExtent h2

/-- Application of `construction_induced.subsingleton-characterisation.sequentially-discrete.True`. -/
@[nolint unusedArguments]
theorem imp0847 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SequentiallyDiscreteSpace X := by
  have s1 : TopologyByExample.SequentiallyDiscreteSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → TopologyByExample.AnticompactSpace Empty := by
      intro h1
      exact (TopologyByExample.AnticompactSpace.of_finite : TopologyByExample.AnticompactSpace Empty)
    have v_anticompact : TopologyByExample.AnticompactSpace Empty := (i_2 v_finite)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_4 v_t2)
    have i_5 : (TopologyByExample.AnticompactSpace Empty) → (T1Space Empty) → TopologyByExample.SequentiallyDiscreteSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace : TopologyByExample.SequentiallyDiscreteSpace Empty)
    have v_sequentially_discrete : TopologyByExample.SequentiallyDiscreteSpace Empty := (i_5 v_anticompact v_t1)
    exact v_sequentially_discrete
  have s2 : TopologyByExample.SequentiallyDiscreteSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → TopologyByExample.AnticompactSpace Unit := by
      intro h1
      exact (TopologyByExample.AnticompactSpace.of_finite : TopologyByExample.AnticompactSpace Unit)
    have v_anticompact : TopologyByExample.AnticompactSpace Unit := (i_2 v_finite)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_3 v_cw_complex)
    have i_4 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_4 v_t2)
    have i_5 : (TopologyByExample.AnticompactSpace Unit) → (T1Space Unit) → TopologyByExample.SequentiallyDiscreteSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace : TopologyByExample.SequentiallyDiscreteSpace Unit)
    have v_sequentially_discrete : TopologyByExample.SequentiallyDiscreteSpace Unit := (i_5 v_anticompact v_t1)
    exact v_sequentially_discrete
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.t1.True`. -/
@[nolint unusedArguments]
theorem imp0848 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    T1Space X := by
  have s1 : T1Space Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_1 v_cw_complex)
    have i_2 : (T2Space Empty) → T1Space Empty := by
      intro h1
      exact (inferInstance : T1Space Empty)
    have v_t1 : T1Space Empty := (i_2 v_t2)
    exact v_t1
  have s2 : T1Space Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_1 v_cw_complex)
    have i_2 : (T2Space Unit) → T1Space Unit := by
      intro h1
      exact (inferInstance : T1Space Unit)
    have v_t1 : T1Space Unit := (i_2 v_t2)
    exact v_t1
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.t1Space_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.t1Space_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.strongly-choquet.True`. -/
@[nolint unusedArguments]
theorem imp0849 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyChoquetSpace X := by
  have s1 : TopologyByExample.StronglyChoquetSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.LocallyFiniteSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyFiniteSpace.of_discrete : TopologyByExample.LocallyFiniteSpace Empty)
    have v_locally_finite : TopologyByExample.LocallyFiniteSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologyByExample.LocallyFiniteSpace Empty) → TopologyByExample.StronglyChoquetSpace Empty := by
      intro h1
      exact (TopologyByExample.StronglyChoquetSpace.locally_finite : TopologyByExample.StronglyChoquetSpace Empty)
    have v_strongly_choquet : TopologyByExample.StronglyChoquetSpace Empty := (i_3 v_locally_finite)
    exact v_strongly_choquet
  have s2 : TopologyByExample.StronglyChoquetSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.LocallyFiniteSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyFiniteSpace.of_discrete : TopologyByExample.LocallyFiniteSpace Unit)
    have v_locally_finite : TopologyByExample.LocallyFiniteSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologyByExample.LocallyFiniteSpace Unit) → TopologyByExample.StronglyChoquetSpace Unit := by
      intro h1
      exact (TopologyByExample.StronglyChoquetSpace.locally_finite : TopologyByExample.StronglyChoquetSpace Unit)
    have v_strongly_choquet : TopologyByExample.StronglyChoquetSpace Unit := (i_3 v_locally_finite)
    exact v_strongly_choquet
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.StronglyChoquetSpace.invariant h.some).2 s1
  · exact (TopologyByExample.StronglyChoquetSpace.invariant h.some).2 s2

/-- Application of `not-subsingleton-implies-nondegenerate`. -/
@[nolint unusedArguments]
theorem imp0850 (X : Type u) [TopologicalSpace X] (h1 : ¬(Subsingleton X)) :
    Nontrivial X :=
    not_subsingleton_iff_nontrivial.1 ‹¬ Subsingleton X›

/-- Application of `has-cofinite-topology-not-countable-implies-strongly-choquet`. -/
@[nolint unusedArguments]
theorem imp0851 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] (h2 : ¬(Countable X)) :
    TopologyByExample.StronglyChoquetSpace X :=
    @TopologyByExample.StronglyChoquetSpace.cofinite X _ ⟨h2⟩ inferInstance

/-- Application of `pseudocompact-countably-paracompact-countably-compact`. -/
@[nolint unusedArguments]
theorem imp0852 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.PseudocompactSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_pseudocompact_of_countablyParacompact

/-- Application of `metacompact-countably-compact-implies-compact`. -/
@[nolint unusedArguments]
theorem imp0853 (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_metacompactSpace_of_countablyCompactSpace

/-- Application of `construction_induced.subsingleton-characterisation.second-countable.True`. -/
@[nolint unusedArguments]
theorem imp0854 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    SecondCountableTopology X := by
  have s1 : SecondCountableTopology Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    exact v_second_countable
  have s2 : SecondCountableTopology Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    exact v_second_countable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.secondCountableTopology_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.secondCountableTopology_iff h.some).2 s2

/-- Application of `cw-compact-connected-dim1-euler-zero-implies-not-simply-connected`. -/
@[nolint unusedArguments]
theorem imp0855 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [TopologyByExample.EulerCharacteristicZeroSpace X] :
    ¬(SimplyConnectedSpace X) :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_eulerZero_not_simplyConnected

/-- Application of `t0-bihomogeneous-implies-t1`. -/
@[nolint unusedArguments]
theorem imp0856 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.BihomogeneousSpace X] :
    T1Space X :=
    TopologyByExample.t0_bihomogeneous_t1

/-- Application of `homogeneous-has-dispersion-point-t1-implies-subsingleton`. -/
@[nolint unusedArguments]
theorem imp0857 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasDispersionPoint X] [T1Space X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.homogeneous_hasDispersionPoint_t1_subsingleton

/-- Application of `k1-hausdorff-implies-kc-space`. -/
@[nolint unusedArguments]
theorem imp0858 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.CompactTests.k1h_kc

/-- Application of `noetherian-implies-compact-open-basis`. -/
@[nolint unusedArguments]
theorem imp0859 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    PrespectralSpace X :=
    inferInstance

/-- Application of `noetherian-implies-hereditarily-lindelof`. -/
@[nolint unusedArguments]
theorem imp0860 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.SizeTwoGapResolutions.hereditarilyLindelofSpace_of_noetherian

/-- Application of `compact-kc-space-implies-closed-retracts`. -/
@[nolint unusedArguments]
theorem imp0861 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.ClosedRetracts X :=
    TopologyByExample.compact_kc_closedRetracts

/-- Application of `locally-connected-zero-dimensional-implies-locally-path-connected`. -/
@[nolint unusedArguments]
theorem imp0862 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace

/-- Application of `construction_induced.subsingleton-characterisation.sigma-locally-compact.True`. -/
@[nolint unusedArguments]
theorem imp0863 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X := by
  have s1 : SigmaCompactSpace Empty ∧ WeaklyLocallyCompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → SigmaCompactSpace Empty := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Empty)
    have v_sigma_compact : SigmaCompactSpace Empty := (i_3 v_compact)
    have i_4 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_4 v_subsingleton)
    have i_5 : (DiscreteTopology Empty) → WeaklyLocallyCompactSpace Empty := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Empty)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Empty := (i_5 v_discrete)
    have i_6 : (SigmaCompactSpace Empty) → (WeaklyLocallyCompactSpace Empty) → SigmaCompactSpace Empty ∧ WeaklyLocallyCompactSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace : SigmaCompactSpace Empty ∧ WeaklyLocallyCompactSpace Empty)
    have v_sigma_locally_compact : SigmaCompactSpace Empty ∧ WeaklyLocallyCompactSpace Empty := (i_6 v_sigma_compact v_weakly_locally_compact)
    exact v_sigma_locally_compact
  have s2 : SigmaCompactSpace Unit ∧ WeaklyLocallyCompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → SigmaCompactSpace Unit := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Unit)
    have v_sigma_compact : SigmaCompactSpace Unit := (i_2 v_compact)
    have i_3 : (CompactSpace Unit) → WeaklyLocallyCompactSpace Unit := by
      intro h1
      exact (inferInstance : WeaklyLocallyCompactSpace Unit)
    have v_weakly_locally_compact : WeaklyLocallyCompactSpace Unit := (i_3 v_compact)
    have i_4 : (SigmaCompactSpace Unit) → (WeaklyLocallyCompactSpace Unit) → SigmaCompactSpace Unit ∧ WeaklyLocallyCompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace : SigmaCompactSpace Unit ∧ WeaklyLocallyCompactSpace Unit)
    have v_sigma_locally_compact : SigmaCompactSpace Unit ∧ WeaklyLocallyCompactSpace Unit := (i_4 v_sigma_compact v_weakly_locally_compact)
    exact v_sigma_locally_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.sigmaLocallyCompact_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.sigmaLocallyCompact_iff h.some).2 s2

/-- Application of `hereditarily-connected-biconnected-implies-finite`. -/
@[nolint unusedArguments]
theorem imp0864 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] [TopologyByExample.BiconnectedSpace X] :
    Finite X :=
    TopologyByExample.finite_of_hereditarilyConnected_biconnected

/-- Application of `hereditarily-lindelof-implies-countable-chain-condition`. -/
@[nolint unusedArguments]
theorem imp0865 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_hereditarilyLindelofSpace

/-- Application of `extremally-disconnected-t2-implies-totally-separated`. -/
@[nolint unusedArguments]
theorem imp0866 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] :
    TotallySeparatedSpace X :=
    TopologyByExample.ExtremallyDisconnected.totallySeparatedSpace

/-- Application of `construction_induced.subsingleton-characterisation.has-countable-dispersion-set.True`. -/
@[nolint unusedArguments]
theorem imp0867 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HasCountableDispersionSet X := by
  have s1 : TopologyByExample.HasCountableDispersionSet Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologyByExample.HasCountableDispersionSet Empty := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet : TopologyByExample.HasCountableDispersionSet Empty)
    have v_has_countable_dispersion_set : TopologyByExample.HasCountableDispersionSet Empty := (i_1 v_embeddable_in_real_line)
    exact v_has_countable_dispersion_set
  have s2 : TopologyByExample.HasCountableDispersionSet Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologyByExample.HasCountableDispersionSet Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet : TopologyByExample.HasCountableDispersionSet Unit)
    have v_has_countable_dispersion_set : TopologyByExample.HasCountableDispersionSet Unit := (i_1 v_embeddable_in_real_line)
    exact v_has_countable_dispersion_set
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hasCountableDispersionSet_iff h.some).2 s2

/-- Application of `compact-t2-implies-normal`. -/
@[nolint unusedArguments]
theorem imp0868 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance

/-- Application of `countable-t1-normal-implies-perfectly-normal`. -/
@[nolint unusedArguments]
theorem imp0869 (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] [NormalSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_countable

/-- Application of `cech-complete-perfectly-normal-implies-first-countable`. -/
@[nolint unusedArguments]
theorem imp0870 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_cech_perfectlyNormal

/-- Application of `discrete-implies-ultrametrizable`. -/
@[nolint unusedArguments]
theorem imp0871 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.UltrametrizableSpace X :=
    TopologyByExample.ultrametrizable_of_discrete

/-- Application of `biconnected-scattered-implies-strongly-connected`. -/
@[nolint unusedArguments]
theorem imp0872 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_biconnectedSpace_of_scatteredSpace

/-- Application of `lindelof-separable-locally-metrizable-implies-second-countable`. -/
@[nolint unusedArguments]
theorem imp0873 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.LocalMore.second_of_local

/-- Application of `construction_induced.subsingleton-characterisation.hereditarily-collectionwise-normal.True`. -/
@[nolint unusedArguments]
theorem imp0874 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X := by
  have s1 : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.MonotonicallyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace Empty)
    have v_monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Empty := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.MonotonicallyNormalSpace Empty) → TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty)
    have v_hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Empty := (i_3 v_monotonically_normal)
    exact v_hereditarily_collectionwise_normal
  have s2 : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.MonotonicallyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.monotoneNormal_of_metrizable : TopologyByExample.MonotonicallyNormalSpace Unit)
    have v_monotonically_normal : TopologyByExample.MonotonicallyNormalSpace Unit := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.MonotonicallyNormalSpace Unit) → TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.hereditaryCollectionwise_of_monotoneNormal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit)
    have v_hereditarily_collectionwise_normal : TopologyByExample.HereditarilyCollectionwiseNormalSpace Unit := (i_3 v_monotonically_normal)
    exact v_hereditarily_collectionwise_normal
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.hereditaryCollectionwise_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.hereditaryCollectionwise_iff h.some).2 s2

/-- Application of `countable-implies-countable-dispersion-set`. -/
@[nolint unusedArguments]
theorem imp0875 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HasCountableDispersionSet X :=
    inferInstance

/-- Application of `subsingleton-implies-arc-connected`. -/
@[nolint unusedArguments]
theorem imp0876 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    inferInstance

/-- Application of `scattered-metrizable-implies-zero-dimensional`. -/
@[nolint unusedArguments]
theorem imp0877 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.MetrizableSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_scatteredSpace_of_metrizableSpace

/-- Application of `ultraconnected-r0-implies-indiscrete`. -/
@[nolint unusedArguments]
theorem imp0878 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [R0Space X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_ultraconnectedSpace_of_r0Space

/-- Application of `construction_induced.subsingleton-characterisation.locally-pseudometrizable.True`. -/
@[nolint unusedArguments]
theorem imp0879 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X := by
  have s1 : TopologyByExample.LocallyPseudoMetrizableSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.LocallyMetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyMetrizableSpace.of_metrizable : TopologyByExample.LocallyMetrizableSpace Empty)
    have v_locally_metrizable : TopologyByExample.LocallyMetrizableSpace Empty := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.LocallyMetrizableSpace Empty) → TopologyByExample.LocallyPseudoMetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable : TopologyByExample.LocallyPseudoMetrizableSpace Empty)
    have v_locally_pseudometrizable : TopologyByExample.LocallyPseudoMetrizableSpace Empty := (i_3 v_locally_metrizable)
    exact v_locally_pseudometrizable
  have s2 : TopologyByExample.LocallyPseudoMetrizableSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.LocallyMetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyMetrizableSpace.of_metrizable : TopologyByExample.LocallyMetrizableSpace Unit)
    have v_locally_metrizable : TopologyByExample.LocallyMetrizableSpace Unit := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.LocallyMetrizableSpace Unit) → TopologyByExample.LocallyPseudoMetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable : TopologyByExample.LocallyPseudoMetrizableSpace Unit)
    have v_locally_pseudometrizable : TopologyByExample.LocallyPseudoMetrizableSpace Unit := (i_3 v_locally_metrizable)
    exact v_locally_pseudometrizable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.locallyPseudoMetrizable_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.locallyPseudoMetrizable_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.separable-compression.True`. -/
@[nolint unusedArguments]
theorem imp0880 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.SeparableCompression X := by
  have s1 : TopologyByExample.SeparableCompression Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.SubmetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.SubmetrizableSpace.of_metrizableSpace : TopologyByExample.SubmetrizableSpace Empty)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Empty := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_3 v_embeddable_in_real_line)
    have i_4 : (SecondCountableTopology Empty) → TopologicalSpace.SeparableSpace Empty := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Empty)
    have v_separable : TopologicalSpace.SeparableSpace Empty := (i_4 v_second_countable)
    have i_5 : (TopologyByExample.SubmetrizableSpace Empty) → (TopologicalSpace.SeparableSpace Empty) → TopologyByExample.SeparableCompression Empty := by
      intro h1 h2
      exact (TopologyByExample.SeparableCompression.of_separable : TopologyByExample.SeparableCompression Empty)
    have v_separable_compression : TopologyByExample.SeparableCompression Empty := (i_5 v_submetrizable v_separable)
    exact v_separable_compression
  have s2 : TopologyByExample.SeparableCompression Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.SubmetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.SubmetrizableSpace.of_metrizableSpace : TopologyByExample.SubmetrizableSpace Unit)
    have v_submetrizable : TopologyByExample.SubmetrizableSpace Unit := (i_2 v_metrizable)
    have i_3 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_3 v_embeddable_in_real_line)
    have i_4 : (SecondCountableTopology Unit) → TopologicalSpace.SeparableSpace Unit := by
      intro h1
      exact (inferInstance : TopologicalSpace.SeparableSpace Unit)
    have v_separable : TopologicalSpace.SeparableSpace Unit := (i_4 v_second_countable)
    have i_5 : (TopologyByExample.SubmetrizableSpace Unit) → (TopologicalSpace.SeparableSpace Unit) → TopologyByExample.SeparableCompression Unit := by
      intro h1 h2
      exact (TopologyByExample.SeparableCompression.of_separable : TopologyByExample.SeparableCompression Unit)
    have v_separable_compression : TopologyByExample.SeparableCompression Unit := (i_5 v_submetrizable v_separable)
    exact v_separable_compression
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.separableCompression_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.separableCompression_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.developable.True`. -/
@[nolint unusedArguments]
theorem imp0881 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.Develop.Developable X := by
  have s1 : TopologyByExample.Develop.Developable Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → TopologicalSpace.MetrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Empty)
    have v_metrizable : TopologicalSpace.MetrizableSpace Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Empty) → TopologyByExample.Develop.Developable Empty := by
      intro h1
      exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable Empty)
    have v_developable : TopologyByExample.Develop.Developable Empty := (i_2 v_metrizable)
    exact v_developable
  have s2 : TopologyByExample.Develop.Developable Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → TopologicalSpace.MetrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_metrizable : TopologicalSpace.MetrizableSpace Unit)
    have v_metrizable : TopologicalSpace.MetrizableSpace Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (TopologicalSpace.MetrizableSpace Unit) → TopologyByExample.Develop.Developable Unit := by
      intro h1
      exact (TopologyByExample.Develop.metric : TopologyByExample.Develop.Developable Unit)
    have v_developable : TopologyByExample.Develop.Developable Unit := (i_2 v_metrizable)
    exact v_developable
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Develop.dev_iff h.some).2 s1
  · exact (TopologyByExample.Develop.dev_iff h.some).2 s2

/-- Application of `arc-connected-no-nontrivial-convergent-sequence-implies-subsingleton`. -/
@[nolint unusedArguments]
theorem imp0882 (X : Type u) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    Subsingleton X :=
    TopologyByExample.injectivelyPathConnected_not_hasNontrivialConvergentSequence_subsingleton h2

/-- Application of `t0-regular-implies-urysohn`. -/
@[nolint unusedArguments]
theorem imp0883 (X : Type u) [TopologicalSpace X] [T0Space X] [RegularSpace X] :
    T25Space X :=
    TopologyByExample.t25Space_of_t0Space_of_regularSpace

/-- Application of `construction_induced.subsingleton-characterisation.gdelta-space.True`. -/
@[nolint unusedArguments]
theorem imp0884 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.GDeltaSpace X := by
  have s1 : TopologyByExample.GDeltaSpace Empty := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Empty) → PerfectlyNormalSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Empty)
    have v_perfectly_normal : PerfectlyNormalSpace Empty := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Empty) → TopologyByExample.GDeltaSpace Empty := by
      intro h1
      exact (TopologyByExample.GDeltaSpace.of_perfectlyNormal : TopologyByExample.GDeltaSpace Empty)
    have v_gdelta_space : TopologyByExample.GDeltaSpace Empty := (i_2 v_perfectly_normal)
    exact v_gdelta_space
  have s2 : TopologyByExample.GDeltaSpace Unit := by
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_1 : (TopologyByExample.CWComplexSpace Unit) → PerfectlyNormalSpace Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_perfectlyNormal : PerfectlyNormalSpace Unit)
    have v_perfectly_normal : PerfectlyNormalSpace Unit := (i_1 v_cw_complex)
    have i_2 : (PerfectlyNormalSpace Unit) → TopologyByExample.GDeltaSpace Unit := by
      intro h1
      exact (TopologyByExample.GDeltaSpace.of_perfectlyNormal : TopologyByExample.GDeltaSpace Unit)
    have v_gdelta_space : TopologyByExample.GDeltaSpace Unit := (i_2 v_perfectly_normal)
    exact v_gdelta_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.GDeltaSpace.invariant h.some).2 s1
  · exact (TopologyByExample.GDeltaSpace.invariant h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.strongly-zero-dimensional.True`. -/
@[nolint unusedArguments]
theorem imp0885 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.StronglyZeroDimensionalSpace X := by
  have s1 : TopologyByExample.StronglyZeroDimensionalSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → DiscreteTopology Empty := by
      intro h1
      exact (inferInstance : DiscreteTopology Empty)
    have v_discrete : DiscreteTopology Empty := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Empty) → TopologyByExample.UltrametrizableSpace Empty := by
      intro h1
      exact (TopologyByExample.ultrametrizable_of_discrete : TopologyByExample.UltrametrizableSpace Empty)
    have v_ultrametrizable : TopologyByExample.UltrametrizableSpace Empty := (i_2 v_discrete)
    have i_3 : (TopologyByExample.UltrametrizableSpace Empty) → TopologyByExample.UltranormalSpace Empty := by
      intro h1
      exact (TopologyByExample.ultranormal_of_ultrametrizable : TopologyByExample.UltranormalSpace Empty)
    have v_ultranormal : TopologyByExample.UltranormalSpace Empty := (i_3 v_ultrametrizable)
    have i_4 : (TopologyByExample.UltranormalSpace Empty) → TopologyByExample.StronglyZeroDimensionalSpace Empty := by
      intro h1
      exact (TopologyByExample.strong_of_ultranormal : TopologyByExample.StronglyZeroDimensionalSpace Empty)
    have v_strongly_zero_dimensional : TopologyByExample.StronglyZeroDimensionalSpace Empty := (i_4 v_ultranormal)
    exact v_strongly_zero_dimensional
  have s2 : TopologyByExample.StronglyZeroDimensionalSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → DiscreteTopology Unit := by
      intro h1
      exact (inferInstance : DiscreteTopology Unit)
    have v_discrete : DiscreteTopology Unit := (i_1 v_subsingleton)
    have i_2 : (DiscreteTopology Unit) → TopologyByExample.UltrametrizableSpace Unit := by
      intro h1
      exact (TopologyByExample.ultrametrizable_of_discrete : TopologyByExample.UltrametrizableSpace Unit)
    have v_ultrametrizable : TopologyByExample.UltrametrizableSpace Unit := (i_2 v_discrete)
    have i_3 : (TopologyByExample.UltrametrizableSpace Unit) → TopologyByExample.UltranormalSpace Unit := by
      intro h1
      exact (TopologyByExample.ultranormal_of_ultrametrizable : TopologyByExample.UltranormalSpace Unit)
    have v_ultranormal : TopologyByExample.UltranormalSpace Unit := (i_3 v_ultrametrizable)
    have i_4 : (TopologyByExample.UltranormalSpace Unit) → TopologyByExample.StronglyZeroDimensionalSpace Unit := by
      intro h1
      exact (TopologyByExample.strong_of_ultranormal : TopologyByExample.StronglyZeroDimensionalSpace Unit)
    have v_strongly_zero_dimensional : TopologyByExample.StronglyZeroDimensionalSpace Unit := (i_4 v_ultranormal)
    exact v_strongly_zero_dimensional
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.stronglyZeroDimensional_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.stronglyZeroDimensional_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.embedded-arc-connected.True`. -/
@[nolint unusedArguments]
theorem imp0886 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ArcConnectedSpace X := by
  have s1 : TopologyByExample.ArcConnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.InjectivelyPathConnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.InjectivelyPathConnectedSpace Empty)
    have v_arc_connected : TopologyByExample.InjectivelyPathConnectedSpace Empty := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.InjectivelyPathConnectedSpace Empty) → (T2Space Empty) → TopologyByExample.ArcConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.EmbeddedArcs.of_arc : TopologyByExample.ArcConnectedSpace Empty)
    have v_embedded_arc_connected : TopologyByExample.ArcConnectedSpace Empty := (i_3 v_arc_connected v_t2)
    exact v_embedded_arc_connected
  have s2 : TopologyByExample.ArcConnectedSpace Unit := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → TopologyByExample.InjectivelyPathConnectedSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.InjectivelyPathConnectedSpace Unit)
    have v_arc_connected : TopologyByExample.InjectivelyPathConnectedSpace Unit := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.InjectivelyPathConnectedSpace Unit) → (T2Space Unit) → TopologyByExample.ArcConnectedSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.EmbeddedArcs.of_arc : TopologyByExample.ArcConnectedSpace Unit)
    have v_embedded_arc_connected : TopologyByExample.ArcConnectedSpace Unit := (i_3 v_arc_connected v_t2)
    exact v_embedded_arc_connected
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.EmbeddedArcs.connected_iff h.some).2 s1
  · exact (TopologyByExample.EmbeddedArcs.connected_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.well-based.True`. -/
@[nolint unusedArguments]
theorem imp0887 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RadialMore.WellBased X := by
  have s1 : TopologyByExample.RadialMore.WellBased Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → TopologyByExample.RadialMore.WellBased Empty := by
      intro h1
      exact (TopologyByExample.RadialMore.first : TopologyByExample.RadialMore.WellBased Empty)
    have v_well_based : TopologyByExample.RadialMore.WellBased Empty := (i_3 v_first_countable)
    exact v_well_based
  have s2 : TopologyByExample.RadialMore.WellBased Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → TopologyByExample.RadialMore.WellBased Unit := by
      intro h1
      exact (TopologyByExample.RadialMore.first : TopologyByExample.RadialMore.WellBased Unit)
    have v_well_based : TopologyByExample.RadialMore.WellBased Unit := (i_3 v_first_countable)
    exact v_well_based
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.RadialMore.well_iff h.some).2 s1
  · exact (TopologyByExample.RadialMore.well_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.finitely-many-open-sets.True`. -/
@[nolint unusedArguments]
theorem imp0888 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Finite (TopologicalSpace.Opens X) := by
  have s1 : Finite (TopologicalSpace.Opens Empty) := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → Finite (TopologicalSpace.Opens Empty) := by
      intro h1
      exact (TopologyByExample.FiniteOpens.of_finite : Finite (TopologicalSpace.Opens Empty))
    have v_finitely_many_open_sets : Finite (TopologicalSpace.Opens Empty) := (i_2 v_finite)
    exact v_finitely_many_open_sets
  have s2 : Finite (TopologicalSpace.Opens Unit) := by
    have v_subsingleton : Subsingleton Unit := inferInstance
    have i_1 : (Subsingleton Unit) → Finite Unit := by
      intro h1
      exact (inferInstance : Finite Unit)
    have v_finite : Finite Unit := (i_1 v_subsingleton)
    have i_2 : (Finite Unit) → Finite (TopologicalSpace.Opens Unit) := by
      intro h1
      exact (TopologyByExample.FiniteOpens.of_finite : Finite (TopologicalSpace.Opens Unit))
    have v_finitely_many_open_sets : Finite (TopologicalSpace.Opens Unit) := (i_2 v_finite)
    exact v_finitely_many_open_sets
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.FiniteOpens.invariant h.some).2 s1
  · exact (TopologyByExample.FiniteOpens.invariant h.some).2 s2

/-- Application of `rigid-implies-finite-homeomorphism-group`. -/
@[nolint unusedArguments]
theorem imp0889 (X : Type u) [TopologicalSpace X] [TopologyByExample.RigidSpace X] :
    TopologyByExample.FiniteHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.rigid_finiteHomeomorphismGroup

/-- Application of `construction_induced.subsingleton-characterisation.w-space.True`. -/
@[nolint unusedArguments]
theorem imp0890 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.WSpace X := by
  have s1 : TopologyByExample.WSpace Empty := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
    have i_1 : (TopologyByExample.EmbeddableInRealLine Empty) → SecondCountableTopology Empty := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Empty)
    have v_second_countable : SecondCountableTopology Empty := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Empty) → FirstCountableTopology Empty := by
      intro h1
      exact (inferInstance : FirstCountableTopology Empty)
    have v_first_countable : FirstCountableTopology Empty := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Empty) → TopologyByExample.WSpace Empty := by
      intro h1
      exact (TopologyByExample.WSpace.of_first : TopologyByExample.WSpace Empty)
    have v_w_space : TopologyByExample.WSpace Empty := (i_3 v_first_countable)
    exact v_w_space
  have s2 : TopologyByExample.WSpace Unit := by
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.EmbeddableInRealLine Unit) → SecondCountableTopology Unit := by
      intro h1
      exact (TopologyByExample.embeddableInRealLine_secondCountable : SecondCountableTopology Unit)
    have v_second_countable : SecondCountableTopology Unit := (i_1 v_embeddable_in_real_line)
    have i_2 : (SecondCountableTopology Unit) → FirstCountableTopology Unit := by
      intro h1
      exact (inferInstance : FirstCountableTopology Unit)
    have v_first_countable : FirstCountableTopology Unit := (i_2 v_second_countable)
    have i_3 : (FirstCountableTopology Unit) → TopologyByExample.WSpace Unit := by
      intro h1
      exact (TopologyByExample.WSpace.of_first : TopologyByExample.WSpace Unit)
    have v_w_space : TopologyByExample.WSpace Unit := (i_3 v_first_countable)
    exact v_w_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.WSpace.invariant h.some).2 s1
  · exact (TopologyByExample.WSpace.invariant h.some).2 s2

/-- Application of `compact-t2-scattered-first-countable-implies-countable`. -/
@[nolint unusedArguments]
theorem imp0891 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] [FirstCountableTopology X] :
    Countable X :=
    TopologyByExample.CompactHausdorff.compact_t2_scattered_firstCountable_countable

/-- Application of `construction_induced.subsingleton-characterisation.pseudocompact.True`. -/
@[nolint unusedArguments]
theorem imp0892 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.PseudocompactSpace X := by
  have s1 : TopologyByExample.PseudocompactSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_1 v_subsingleton)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Empty) → LocallyConnectedSpace Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_locallyConnected : LocallyConnectedSpace Empty)
    have v_locally_connected : LocallyConnectedSpace Empty := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.BiconnectedSpace Empty) → (LocallyConnectedSpace Empty) → TopologyByExample.StronglyConnectedSpace Empty := by
      intro h1 h2
      exact (TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace : TopologyByExample.StronglyConnectedSpace Empty)
    have v_strongly_connected : TopologyByExample.StronglyConnectedSpace Empty := (i_3 v_biconnected v_locally_connected)
    have i_4 : (TopologyByExample.StronglyConnectedSpace Empty) → TopologyByExample.PseudocompactSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.PseudocompactSpace Empty)
    have v_pseudocompact : TopologyByExample.PseudocompactSpace Empty := (i_4 v_strongly_connected)
    exact v_pseudocompact
  have s2 : TopologyByExample.PseudocompactSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → CountablyCompactSpace Unit := by
      intro h1
      exact (inferInstance : CountablyCompactSpace Unit)
    have v_countably_compact : CountablyCompactSpace Unit := (i_2 v_compact)
    have i_3 : (CountablyCompactSpace Unit) → TopologyByExample.PseudocompactSpace Unit := by
      intro h1
      exact (inferInstance : TopologyByExample.PseudocompactSpace Unit)
    have v_pseudocompact : TopologyByExample.PseudocompactSpace Unit := (i_3 v_countably_compact)
    exact v_pseudocompact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.Homeomorph.pseudocompactSpace_iff h.some).2 s1
  · exact (TopologyByExample.Homeomorph.pseudocompactSpace_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.continuum-space.True`. -/
@[nolint unusedArguments]
theorem imp0893 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X := by
  have s1 : CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have v_cw_complex : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
    have i_3 : (TopologyByExample.CWComplexSpace Empty) → T2Space Empty := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Empty)
    have v_t2 : T2Space Empty := (i_3 v_cw_complex)
    have i_4 : (Subsingleton Empty) → TopologyByExample.BiconnectedSpace Empty := by
      intro h1
      exact (inferInstance : TopologyByExample.BiconnectedSpace Empty)
    have v_biconnected : TopologyByExample.BiconnectedSpace Empty := (i_4 v_subsingleton)
    have i_5 : (TopologyByExample.BiconnectedSpace Empty) → PreconnectedSpace Empty := by
      intro h1
      exact (inferInstance : PreconnectedSpace Empty)
    have v_connected : PreconnectedSpace Empty := (i_5 v_biconnected)
    have i_6 : (CompactSpace Empty) → (T2Space Empty) → (PreconnectedSpace Empty) → CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty := by
      intro h1 h2 h3
      exact (TopologyByExample.PropertyCombinations.ContinuumSpace.intro : CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty)
    have v_continuum_space : CompactSpace Empty ∧ T2Space Empty ∧ PreconnectedSpace Empty := (i_6 v_compact v_t2 v_connected)
    exact v_continuum_space
  have s2 : CompactSpace Unit ∧ T2Space Unit ∧ PreconnectedSpace Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have v_cw_complex : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
    have i_2 : (TopologyByExample.CWComplexSpace Unit) → T2Space Unit := by
      intro h1
      exact (TopologyByExample.CWComplexes.cw_t2 : T2Space Unit)
    have v_t2 : T2Space Unit := (i_2 v_cw_complex)
    have i_3 : (TopologyByExample.FixedPointProperty Unit) → PreconnectedSpace Unit := by
      intro h1
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_preconnected : PreconnectedSpace Unit)
    have v_connected : PreconnectedSpace Unit := (i_3 v_fixed_point_property)
    have i_4 : (CompactSpace Unit) → (T2Space Unit) → (PreconnectedSpace Unit) → CompactSpace Unit ∧ T2Space Unit ∧ PreconnectedSpace Unit := by
      intro h1 h2 h3
      exact (TopologyByExample.PropertyCombinations.ContinuumSpace.intro : CompactSpace Unit ∧ T2Space Unit ∧ PreconnectedSpace Unit)
    have v_continuum_space : CompactSpace Unit ∧ T2Space Unit ∧ PreconnectedSpace Unit := (i_4 v_compact v_t2 v_connected)
    exact v_continuum_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.PropertyCombinations.ContinuumSpace.invariant h.some).2 s1
  · exact (TopologyByExample.PropertyCombinations.ContinuumSpace.invariant h.some).2 s2

/-- Application of `has-generic-point-implies-contractible`. -/
@[nolint unusedArguments]
theorem imp0894 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    ContractibleSpace X :=
    TopologyByExample.HasGenericPoint.contractible

/-- Application of `acyclic-implies-connected`. -/
@[nolint unusedArguments]
theorem imp0895 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.CWComplexes.acyclic_connected

/-- Application of `has-generic-point-homogeneous-implies-indiscrete`. -/
@[nolint unusedArguments]
theorem imp0896 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [TopologyByExample.HomogeneousSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.HasGenericPoint.indiscrete_of_homogeneous

/-- Application of `compact-t2-implies-compact-open-homeo-group`. -/
@[nolint unusedArguments]
theorem imp0897 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
    TopologyByExample.HomeoGroups.compact_t2_compactOpenHomeoGroup

/-- Application of `construction_induced.subsingleton-characterisation.k-omega-1-space.True`. -/
@[nolint unusedArguments]
theorem imp0898 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactTests.KOmega false X := by
  have s1 : TopologyByExample.CompactTests.KOmega false Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → TopologyByExample.CompactTests.KOmega false Empty := by
      intro h1
      exact (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false Empty)
    have v_k_omega_1_space : TopologyByExample.CompactTests.KOmega false Empty := (i_3 v_compact)
    exact v_k_omega_1_space
  have s2 : TopologyByExample.CompactTests.KOmega false Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → TopologyByExample.CompactTests.KOmega false Unit := by
      intro h1
      exact (TopologyByExample.CompactTests.compact_omega : TopologyByExample.CompactTests.KOmega false Unit)
    have v_k_omega_1_space : TopologyByExample.CompactTests.KOmega false Unit := (i_2 v_compact)
    exact v_k_omega_1_space
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 s1
  · exact (TopologyByExample.CompactTests.omega_iff h.some).2 s2

/-- Application of `construction_induced.subsingleton-characterisation.sigma-relatively-compact.True`. -/
@[nolint unusedArguments]
theorem imp0899 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CoverGames.SigmaRelative X := by
  have s1 : TopologyByExample.CoverGames.SigmaRelative Empty := by
    have v_subsingleton : Subsingleton Empty := inferInstance
    have i_1 : (Subsingleton Empty) → Finite Empty := by
      intro h1
      exact (inferInstance : Finite Empty)
    have v_finite : Finite Empty := (i_1 v_subsingleton)
    have i_2 : (Finite Empty) → CompactSpace Empty := by
      intro h1
      exact (Finite.compactSpace : CompactSpace Empty)
    have v_compact : CompactSpace Empty := (i_2 v_finite)
    have i_3 : (CompactSpace Empty) → SigmaCompactSpace Empty := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Empty)
    have v_sigma_compact : SigmaCompactSpace Empty := (i_3 v_compact)
    have i_4 : (SigmaCompactSpace Empty) → TopologyByExample.CoverGames.SigmaRelative Empty := by
      intro h1
      exact (TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact : TopologyByExample.CoverGames.SigmaRelative Empty)
    have v_sigma_relatively_compact : TopologyByExample.CoverGames.SigmaRelative Empty := (i_4 v_sigma_compact)
    exact v_sigma_relatively_compact
  have s2 : TopologyByExample.CoverGames.SigmaRelative Unit := by
    have v_fixed_point_property : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
    have v_embeddable_in_real_line : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
    have i_1 : (TopologyByExample.FixedPointProperty Unit) → (TopologyByExample.EmbeddableInRealLine Unit) → CompactSpace Unit := by
      intro h1 h2
      exact (TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact : CompactSpace Unit)
    have v_compact : CompactSpace Unit := (i_1 v_fixed_point_property v_embeddable_in_real_line)
    have i_2 : (CompactSpace Unit) → SigmaCompactSpace Unit := by
      intro h1
      exact (inferInstance : SigmaCompactSpace Unit)
    have v_sigma_compact : SigmaCompactSpace Unit := (i_2 v_compact)
    have i_3 : (SigmaCompactSpace Unit) → TopologyByExample.CoverGames.SigmaRelative Unit := by
      intro h1
      exact (TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact : TopologyByExample.CoverGames.SigmaRelative Unit)
    have v_sigma_relatively_compact : TopologyByExample.CoverGames.SigmaRelative Unit := (i_3 v_sigma_compact)
    exact v_sigma_relatively_compact
  rcases TopologyByExample.nonempty_homeomorph_empty_or_unit_of_subsingleton (X := X) with h | h
  · exact (TopologyByExample.CoverGames.sigmaRelative_iff h.some).2 s1
  · exact (TopologyByExample.CoverGames.sigmaRelative_iff h.some).2 s2

/-- Application of `countable-r0-implies-gdelta-space`. -/
@[nolint unusedArguments]
theorem imp0900 (X : Type u) [TopologicalSpace X] [Countable X] [R0Space X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.GDeltaSpace.of_countable

/-- Application of `countable-pi-weight-implies-countable-pi-character`. -/
@[nolint unusedArguments]
theorem imp0901 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.CountablePiWeight.character

end TopologyByExample.ForbiddenTriples
