/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Cardinals.StandardQualitative
import TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.ForbiddenTriples.GamesCompact
import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
import TopologyByExample.ForbiddenTriples.LocalPaths
import TopologyByExample.ForbiddenTriples.Separation
import TopologyByExample.ForbiddenTriples.SeparationRadial
import TopologyByExample.ForbiddenTriples.SeparationTransitive
import TopologyByExample.ForbiddenTriples.SeparationUniform
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CocountableRefinement
import TopologyByExample.Operators.CoreDuplicateTransfers
import TopologyByExample.Operators.CoreExtensionTransfers
import TopologyByExample.Operators.CoreOnePointTransfers
import TopologyByExample.Operators.CorePowerTransfers
import TopologyByExample.Operators.CoreProductTransfers
import TopologyByExample.Operators.CoreSumTransfers
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.DomainPowers
import TopologyByExample.Operators.DuplicateTransfers
import TopologyByExample.Operators.GapTransfers
import TopologyByExample.Operators.HedgehogCone
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointBlowUp
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
import TopologyByExample.Operators.WedgeBlowUpCovering
import TopologyByExample.Spaces.BaseLevels
import TopologyByExample.Spaces.ColumnLimitProfile
public import TopologyByExample.Spaces.ConcentricCircles
import TopologyByExample.Spaces.EulerComponents
import TopologyByExample.Spaces.FixedPointPseudocircle
import TopologyByExample.Spaces.StarMetrization
import TopologyByExample.Theorems.AlexandrovLocallyArcConnected
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.AnticompactCoherent
import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcScattered
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.ArtinianHomology
import TopologyByExample.Theorems.AuxiliaryStudyTheorems
import TopologyByExample.Theorems.BiconnectedObstructions
import TopologyByExample.Theorems.BiconnectedSmallNormal
import TopologyByExample.Theorems.BiconnectedStrong
import TopologyByExample.Theorems.BlockPermutations
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWNormal
import TopologyByExample.Theorems.CWSubmetrizable
public import TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.CardinalityAlephOne
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
import TopologyByExample.Theorems.ChainBases
import TopologyByExample.Theorems.ChainFullNormality
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.ClopenExamples
import TopologyByExample.Theorems.ClosedDiscreteContinuum
import TopologyByExample.Theorems.ClosedExtensionObstructions
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentBaire
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
import TopologyByExample.Theorems.CompactBiconnectedObstructions
import TopologyByExample.Theorems.CompactCountablyCompact
import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.CompactInterior
import TopologyByExample.Theorems.CompactOrbitCounts
import TopologyByExample.Theorems.CompactParacompactTransfers
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactRadialSeqCompact
import TopologyByExample.Theorems.CompactScatteredAndT1Biconnected
public import TopologyByExample.Theorems.CompactTests
import TopologyByExample.Theorems.CompactUniqueEffros
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CompatibleGroupSeparation
import TopologyByExample.Theorems.CompleteLocallyConnected
public import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.CompletelyNormalConnectedScattered
import TopologyByExample.Theorems.CompletelyNormalDSpaceSober
import TopologyByExample.Theorems.CompletelyRegularPseudocompactBaire
import TopologyByExample.Theorems.ConeIntegers
import TopologyByExample.Theorems.ConnectedUltranormal
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.Consolidated.AffineRotations
import TopologyByExample.Theorems.Consolidated.CantorOrbit
import TopologyByExample.Theorems.Consolidated.Dimension
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import TopologyByExample.Theorems.Consolidated.FreeBoolean
import TopologyByExample.Theorems.Consolidated.FreeGroups
import TopologyByExample.Theorems.Consolidated.HomogeneousED
import TopologyByExample.Theorems.Consolidated.OcaTrivial
import TopologyByExample.Theorems.Consolidated.OkunevProduct
import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability
import TopologyByExample.Theorems.Consolidated.SobolewskiContinuum
import TopologyByExample.Theorems.Consolidated.TbeOp0172
import TopologyByExample.Theorems.Consolidated.TbeOp0221
import TopologyByExample.Theorems.Consolidated.TbeOp0322
import TopologyByExample.Theorems.Consolidated.TbeOp0838
import TopologyByExample.Theorems.Consolidated.TbeOp0932
import TopologyByExample.Theorems.Consolidated.TbeOp1003
import TopologyByExample.Theorems.Consolidated.TbeOp3236
import TopologyByExample.Theorems.Consolidated.TbeOp3311
import TopologyByExample.Theorems.Consolidated.TbeOp4000
import TopologyByExample.Theorems.Consolidated.TbeOp4204
import TopologyByExample.Theorems.Consolidated.TreeLike
import TopologyByExample.Theorems.Consolidated.TreeLikePart02
import TopologyByExample.Theorems.Consolidated.WijsmanBaire
import TopologyByExample.Theorems.ContractibleOrder
import TopologyByExample.Theorems.CoreCompactNormal
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CountableCompactBasis
import TopologyByExample.Theorems.CountableDimension
import TopologyByExample.Theorems.CountableDimensionExtensions
import TopologyByExample.Theorems.CountableDimensionObstructions
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CountableT1Metacompact
import TopologyByExample.Theorems.CountablyCompactFullNormality
import TopologyByExample.Theorems.CountablyCompactRegular
import TopologyByExample.Theorems.CountablyCompactSeqCompact
import TopologyByExample.Theorems.CountablyMetacompactProducts
import TopologyByExample.Theorems.CountablyParacompactSubmetrizable
import TopologyByExample.Theorems.CoverBounds
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CozeroTransfers
import TopologyByExample.Theorems.CozeroWedge
import TopologyByExample.Theorems.CuratedHundredResolutions
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.CuratedPruningPass3
import TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.DieudonneRealcompact
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DispersionCriteria
import TopologyByExample.Theorems.DispersionHomotopy
import TopologyByExample.Theorems.DispersionLocallyConnectedObstructions
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainProducts
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.DoubleUltrafilterWeakHausdorff
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.DowkerCompactProduct
import TopologyByExample.Theorems.DuplicateCovering
import TopologyByExample.Theorems.Effros
import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
import TopologyByExample.Theorems.FactorTransfers
import TopologyByExample.Theorems.FewerThanContinuum
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FiniteDimensionalSobriety
import TopologyByExample.Theorems.FiniteNeighbourhoods
import TopologyByExample.Theorems.FiniteOrbitsRank
import TopologyByExample.Theorems.FiniteRankCover
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormalCountableParacompact
import TopologyByExample.Theorems.FullNormalSeparable
public import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
import TopologyByExample.Theorems.GenericPairs
public import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HalfLineCharts
import TopologyByExample.Theorems.HarvestedImplications
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.HyperconnectedSobriety
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.InseparableActions
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.K3Pairs
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.KCSquareLocal
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.KatetovSequence
import TopologyByExample.Theorems.Lawrence.PressingDown
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
import TopologyByExample.Theorems.LocalArcCardinality
import TopologyByExample.Theorems.LocalBaseBounds
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.LocallyCompactGroup
import TopologyByExample.Theorems.LocallyConnectedZeroDimensional
import TopologyByExample.Theorems.LocallyOneEuclideanConnected
import TopologyByExample.Theorems.LocallyPseudometrizableBaire
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.MetricSigmaBasis
import TopologyByExample.Theorems.MonotoneCover
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.NagataSmirnov
import TopologyByExample.Theorems.NetworkPairs
public import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.NoetherianParacompact
import TopologyByExample.Theorems.NoetherianSemiregular
import TopologyByExample.Theorems.NoetherianValues
import TopologyByExample.Theorems.NoetherianWellFiltered
import TopologyByExample.Theorems.NormalArcObstruction
import TopologyByExample.Theorems.NormalCountablyMetacompact
import TopologyByExample.Theorems.NormalDimension
import TopologyByExample.Theorems.OmegaBounded
import TopologyByExample.Theorems.OnePointCompactification
import TopologyByExample.Theorems.OnePointCompletelyNormal
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenExtensionArcObstruction
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.OpenProblemTheorems
import TopologyByExample.Theorems.OrderConnectedIntervals
import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.OrderPairs
import TopologyByExample.Theorems.OrderScott
import TopologyByExample.Theorems.OrderTopology
import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.OrdinalPerfectNormality
import TopologyByExample.Theorems.PSpaceAnticompact
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.PairLoops
import TopologyByExample.Theorems.PairVectors
import TopologyByExample.Theorems.ParaDirected
import TopologyByExample.Theorems.ParacompactScattered
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PathlessCone
import TopologyByExample.Theorems.PathlessConeConnected
import TopologyByExample.Theorems.PathlessConeDowker
import TopologyByExample.Theorems.PathlessConeLocal
import TopologyByExample.Theorems.PathlessConeTransfers
import TopologyByExample.Theorems.PathsWithoutSequences
import TopologyByExample.Theorems.PerfectShrinking
import TopologyByExample.Theorems.PerfectlyNormalSigmaBasis
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PointStrategies
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCompactDim
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.PolishSpacesExclusionsV3
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesSmallStrata
import TopologyByExample.Theorems.PolishSpacesZeroDimChar
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.ProductTransfersExtra
import TopologyByExample.Theorems.PropertyCombinations
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.RealEmbeddings
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.RegularOpenAlgebra
import TopologyByExample.Theorems.RegularSigmaBasis
import TopologyByExample.Theorems.SampleTrivialResolutions
import TopologyByExample.Theorems.ScatteredMetricGDelta
import TopologyByExample.Theorems.ScatteredObstructions
import TopologyByExample.Theorems.ScatteredZeroDimensional
import TopologyByExample.Theorems.ScottPairs
import TopologyByExample.Theorems.SecondCountableSubmetrizable
public import TopologyByExample.Theorems.SeparableCompression
import TopologyByExample.Theorems.SeparablePSpaceLocallyConnected
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SeparationPairs
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationQuotientProduct
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaBasisProduct
import TopologyByExample.Theorems.SigmaCompactMetacompact
import TopologyByExample.Theorems.SigmaCompactSubmetrizable
import TopologyByExample.Theorems.SigmaCompactZeroDimensional
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteNormal
import TopologyByExample.Theorems.SigmaRelativelyCompact
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SizeThreeGapResolutions
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.StronglyConnectedCovering
import TopologyByExample.Theorems.StronglyConnectedHomology
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SumCountablyMetacompact
import TopologyByExample.Theorems.SumOpenPathComponents
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy
import TopologyByExample.Theorems.TriageBatch10Theorems
import TopologyByExample.Theorems.TriageBatch2Theorems
import TopologyByExample.Theorems.TriageBatch3Theorems
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.TriageBatch5Theorems
import TopologyByExample.Theorems.TriageBatch6Theorems
import TopologyByExample.Theorems.TripleCuts
import TopologyByExample.Theorems.TripleSpheres
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UltranormalAndRealcompact
public import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.UniformConeCompact
import TopologyByExample.Theorems.UniformConeCovering
import TopologyByExample.Theorems.UniformConeLocalProperties
import TopologyByExample.Theorems.UniformConeMetacompact
import TopologyByExample.Theorems.UniformConeTransfers
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UniqueSequentialPaths
public import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared definitions, propositional schemas and deduction templates for study witnesses.

The generator was written by Codex (OpenAI's AI model) and Gemini (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
-- Per-command style linters for hand-written source are a large share of these modules' cost.
set_option linter.dupNamespace false
set_option linter.unnecessarySeqFocus false
set_option linter.style.docString false
set_option linter.style.nameCheck false
set_option linter.internalConstructors false
set_option linter.tacticAnalysis false
set_option linter.overlappingInstances false
set_option linter.concreteInstances false
set_option linter.unusedDecidableInType false
set_option linter.unusedFintypeInType false
set_option linter.style.whitespace false
open Set Filter Topology Cardinal
set_option maxRecDepth 20000
@[expose] public section
namespace TopologyByExample.Slices.OtherProperties.Witnesses.Core
universe u
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The topological proposition at each coordinate of the ordered study. -/
def studyProperty (X : Type u) [TopologicalSpace X] (i : Fin 26) : Prop := (if i.val < 13 then (if i.val < 6 then (if i.val < 3 then (if i.val < 1 then (T0Space X) else (if i.val < 2 then (T1Space X) else (T2Space X))) else (if i.val < 4 then (T25Space X) else (if i.val < 5 then (RegularSpace X) else (CompletelyRegularSpace X)))) else (if i.val < 9 then (if i.val < 7 then (NormalSpace X) else (if i.val < 8 then (CompletelyNormalSpace X) else (PerfectlyNormalSpace X))) else (if i.val < 11 then (if i.val < 10 then (PreconnectedSpace X) else (TopologyByExample.PathPreconnectedSpace X)) else (if i.val < 12 then (LocallyConnectedSpace X) else (LocallyPathConnectedSpace X))))) else (if i.val < 19 then (if i.val < 16 then (if i.val < 14 then (TotallyDisconnectedSpace X) else (if i.val < 15 then (TotallySeparatedSpace X) else (ZeroDimensionalSpace X))) else (if i.val < 17 then (FirstCountableTopology X) else (if i.val < 18 then (SecondCountableTopology X) else (TopologicalSpace.SeparableSpace X)))) else (if i.val < 22 then (if i.val < 20 then (LindelofSpace X) else (if i.val < 21 then (TopologicalSpace.MetrizableSpace X) else (CompactSpace X))) else (if i.val < 24 then (if i.val < 23 then (SigmaCompactSpace X) else (CountablyCompactSpace X)) else (if i.val < 25 then (SeqCompactSpace X) else (WeaklyLocallyCompactSpace X))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
/-- The truth values of the ordered study properties on a topological space. -/
noncomputable def studyRow (X : Type u) [TopologicalSpace X] : Fin 26 → Bool := fun i ↦ @decide (studyProperty X i) (Classical.propDecidable _)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem dec_true {p : Prop} (h : p) : @decide p (Classical.propDecidable _) = true :=
  (@decide_eq_true_eq p (Classical.propDecidable _)).mpr h
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem dec_false {p : Prop} (h : ¬p) : @decide p (Classical.propDecidable _) = false :=
  (@decide_eq_false_iff_not p (Classical.propDecidable _)).mpr h
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem mk_realises {X : Type u} [TopologicalSpace X] (w : Nat) (h0 : @decide (T0Space X) (Classical.propDecidable _) = w.testBit 0) (h1 : @decide (T1Space X) (Classical.propDecidable _) = w.testBit 1) (h2 : @decide (T2Space X) (Classical.propDecidable _) = w.testBit 2) (h3 : @decide (T25Space X) (Classical.propDecidable _) = w.testBit 3) (h4 : @decide (RegularSpace X) (Classical.propDecidable _) = w.testBit 4) (h5 : @decide (CompletelyRegularSpace X) (Classical.propDecidable _) = w.testBit 5) (h6 : @decide (NormalSpace X) (Classical.propDecidable _) = w.testBit 6) (h7 : @decide (CompletelyNormalSpace X) (Classical.propDecidable _) = w.testBit 7) (h8 : @decide (PerfectlyNormalSpace X) (Classical.propDecidable _) = w.testBit 8) (h9 : @decide (PreconnectedSpace X) (Classical.propDecidable _) = w.testBit 9) (h10 : @decide (TopologyByExample.PathPreconnectedSpace X) (Classical.propDecidable _) = w.testBit 10) (h11 : @decide (LocallyConnectedSpace X) (Classical.propDecidable _) = w.testBit 11) (h12 : @decide (LocallyPathConnectedSpace X) (Classical.propDecidable _) = w.testBit 12) (h13 : @decide (TotallyDisconnectedSpace X) (Classical.propDecidable _) = w.testBit 13) (h14 : @decide (TotallySeparatedSpace X) (Classical.propDecidable _) = w.testBit 14) (h15 : @decide (ZeroDimensionalSpace X) (Classical.propDecidable _) = w.testBit 15) (h16 : @decide (FirstCountableTopology X) (Classical.propDecidable _) = w.testBit 16) (h17 : @decide (SecondCountableTopology X) (Classical.propDecidable _) = w.testBit 17) (h18 : @decide (TopologicalSpace.SeparableSpace X) (Classical.propDecidable _) = w.testBit 18) (h19 : @decide (LindelofSpace X) (Classical.propDecidable _) = w.testBit 19) (h20 : @decide (TopologicalSpace.MetrizableSpace X) (Classical.propDecidable _) = w.testBit 20) (h21 : @decide (CompactSpace X) (Classical.propDecidable _) = w.testBit 21) (h22 : @decide (SigmaCompactSpace X) (Classical.propDecidable _) = w.testBit 22) (h23 : @decide (CountablyCompactSpace X) (Classical.propDecidable _) = w.testBit 23) (h24 : @decide (SeqCompactSpace X) (Classical.propDecidable _) = w.testBit 24) (h25 : @decide (WeaklyLocallyCompactSpace X) (Classical.propDecidable _) = w.testBit 25) :
    studyRow X = (fun i : Fin 26 ↦ w.testBit i.val) := by
  funext i
  fin_cases i <;> assumption
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicR6E4PL2BOPDS (P1 : Prop) : ((((P1) → False))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicQ2XXCAEDUIB6 (P1 : Prop) : ((((P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicH7TRD26YR7U4 (P1 P2 : Prop) : (P1) → ((((P1) → (P2) → False))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicXF5Z6M3SUT5D (P1 P2 : Prop) : (P1) → ((((P1) → (P2)) ∧ ((P1) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicSJJIIGOIWS2F (P1 P2 : Prop) : (P1) → ((((P1) → (P2)) ∧ ((P2) → (P1)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDA662PRTXB2T (P1 P2 : Prop) : (P1) → ((((P1) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicLDO37SWA2XSL (P1 P2 : Prop) : (P1) → ((((P2) → (P1)) ∧ ((P1) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4PMWLDHUWOJX (P1 P2 : Prop) : (P1) → (((P2) ↔ (P1))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2ONNXVYZFURY (P1 P2 : Prop) : (P1) → ((P1) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5WFBFOOQH3TN (P1 P2 : Prop) : (P1) → ((P1) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicMWKKQGY7A2YT (P1 P2 : Prop) : (P1) → ((P2) → (¬(P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicY4TS5ZRCONYK (P1 P2 : Prop) : (P1) → (P1) → (((P2) ↔ (P1) ∧ (P1))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic42THJ6MRAORO (P1 P2 : Prop) : (P1) → (P1) → ((P1) → (P1) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEPFZJR3ZG3VE (P1 P2 : Prop) : (P2) → ((((P1) → (P2)) ∧ ((P2) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicQA3ETDHLA3MO (P1 P2 : Prop) : (P2) → ((((P2) → (P1) → False))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicSEI325XUY5XD (P1 P2 : Prop) : (P2) → ((((P2) → (P1)) ∧ ((P1) → (P2)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCYG3L5H462JU (P1 P2 : Prop) : (P2) → ((((P2) → (P1)) ∧ ((P2) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicQM2ZADIZB74N (P1 P2 : Prop) : (P2) → ((((P2) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicKYWSBY647C7G (P1 P2 : Prop) : (P2) → (((P1) ↔ (P2))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2LID34P6SCUI (P1 P2 : Prop) : (P2) → ((P1) → (¬(P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicOVQ5B3QYRHE2 (P1 P2 : Prop) : (P2) → ((P2) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic27A7SAUGIGCQ (P1 P2 : Prop) : (P2) → ((P2) → (¬(P1))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicX3MB5SXUIVIZ (P1 P2 : Prop) : (P2) → (P2) → (((P1) ↔ (P2) ∧ (P2))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4Q5CNDSGR3JZ (P1 P2 : Prop) : (P2) → (P2) → ((P2) → (P2) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicSJZDL4U7BEWE (P1 P2 : Prop) : (¬(P1)) → ((((P1) → (P2)) ∧ ((P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5ZRIUPBRTMDM (P1 P2 : Prop) : (¬(P1)) → ((((P2) → (P1)) ∧ ((P1) → (P2)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicAHLBXSEGHYIE (P1 P2 : Prop) : (¬(P1)) → ((((P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZ3UQKDYSAYKN (P1 P2 : Prop) : (¬(P1)) → (((P2) ↔ (P1) ∧ (P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNKU4AAMQSKQG (P1 P2 : Prop) : (¬(P1)) → (((P2) ↔ (P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicBTI3WTX5LYSO (P1 P2 : Prop) : (¬(P1)) → ((P2) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4SX2UIMPHRR6 (P1 P2 : Prop) : (¬(P1)) → ((¬(P2)) → (P1)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicQVVFWS6YJUX6 (P1 P2 : Prop) : (¬(P2)) → ((((P1) → (P2)) ∧ ((P2) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFMFBO3QBI4TO (P1 P2 : Prop) : (¬(P2)) → ((((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicG455BV54XJ3S (P1 P2 : Prop) : (¬(P2)) → ((((P2) → (P1)) ∧ ((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic7PWUW42FGD5U (P1 P2 : Prop) : (¬(P2)) → (((P1) ↔ (P2) ∧ (P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic65OWCPMFE6TS (P1 P2 : Prop) : (¬(P2)) → (((P1) ↔ (P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicHSOW4744KAQM (P1 P2 : Prop) : (¬(P2)) → ((P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDK4AZQL7P6IZ (P1 P2 : Prop) : (¬(P2)) → ((¬(P1)) → (P2)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCMPIRBUYC3IY (P1 P2 : Prop) : (¬(P2)) → ((¬(P2)) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFB2KH5IHWZ4I (P1 P2 P3 : Prop) : (P1) → ((((P1) → (P2)) ∧ ((P3) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2QHP5H3TZWGL (P1 P2 P3 : Prop) : (P1) → ((((P2) → (P3)) ∧ ((P1) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicG34TWKKYAQ42 (P1 P2 P3 : Prop) : (P1) → ((((P3) → (P2)) ∧ ((P1) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicX7EGJFB2ERZ6 (P1 P2 P3 : Prop) : (P1) → (P2) → ((((P1) → (P2) → (P3)) ∧ ((P1) → (P3) → (P2)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6UEUJWFMZNZJ (P1 P2 P3 : Prop) : (P1) → (P2) → ((((P1) → (P2) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicVXPYTCAQVOBL (P1 P2 P3 : Prop) : (P1) → (P2) → ((P1) → (P2) → (P3)) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicU7MOJM6DGJGB (P1 P2 P3 : Prop) : (P1) → (P2) → ((P3) → (P1) → (¬(P2))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4OFN7ABRPNTA (P1 P2 P3 : Prop) : (P1) → (P3) → ((((P1) → (P3) → (P2)) ∧ ((P1) → (P2) → (P3)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6ZNVR5L35SKU (P1 P2 P3 : Prop) : (P1) → (P3) → ((((P1) → (P3) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4NZA7YELCZNG (P1 P2 P3 : Prop) : (P1) → (P3) → ((((P2) → (P1)) ∧ ((P2) → (P3)) ∧ ((P1) → (P3) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4GFYSCWDXXXJ (P1 P2 P3 : Prop) : (P1) → (P3) → ((((P3) → (P1) → (P2)) ∧ ((P1) → (P3) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDQ53D6FEWALC (P1 P2 P3 : Prop) : (P1) → (P3) → (((P2) ↔ (P1) ∧ (P3))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicB6XQEAJICZUX (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicAMRZNMI74BUA (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (P3) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFAPPPUOKIOFK (P1 P2 P3 : Prop) : (P1) → (P3) → ((P1) → (¬(P2)) → (¬(P3))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicJWLSDYAZJ74T (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((((P1) → (P2) → (P3)) ∧ ((P1) → (P3) → (P2)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic35ABAMOZBBM3 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFCOXKBBFLC53 (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P1) → (¬(P3)) → (P2)) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCEAWPNL42FWE (P1 P2 P3 : Prop) : (P1) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCBRXN5RBVDRF (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((((P1) → (P3) → (P2)) ∧ ((P1) → (P2) → (P3)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZZGHTQPGM6GV (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicL24EAP73GNCN (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (¬(P2)) → (P3)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicM2RSJAKNBKPA (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P1) → (¬(P3)) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicYBXLQPAK6EFF (P1 P2 P3 : Prop) : (P1) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicVQRFM6QVM4GF (P1 P2 P3 : Prop) : (P2) → ((((P2) → (P1)) ∧ ((P3) → (P1)) ∧ ((P1) → (P2) ∨ (P3)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicAEAR3JOLIVIF (P1 P2 P3 : Prop) : (P2) → ((((P2) → (P1)) ∧ ((P3) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6P3EG57EVBE5 (P1 P2 P3 : Prop) : (P2) → ((((P2) → (P3)) ∧ ((P1) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZFEE2RHE6WBL (P1 P2 P3 : Prop) : (P2) → ((((P3) → (P1)) ∧ ((P2) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicHJ7NRQ5DKLIA (P1 P2 P3 : Prop) : (P2) → (P1) → ((((P2) → (P1) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicSKMTQBF5QEOJ (P1 P2 P3 : Prop) : (P2) → (P1) → ((((P3) → (P2)) ∧ ((P3) → (P1)) ∧ ((P2) → (P1) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4VMYNYUZUSO5 (P1 P2 P3 : Prop) : (P2) → (P1) → (((P3) ↔ (P2) ∧ (P1))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicIRMZMUXRMMDI (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (P1) → (P3)) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicKPHPOYNN3IM2 (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (P3) → (¬(P1))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicLLVWTUDTSYOY (P1 P2 P3 : Prop) : (P2) → (P1) → ((P2) → (¬(P3)) → (¬(P1))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEKXBWKHCEO2D (P1 P2 P3 : Prop) : (P2) → (P3) → ((((P1) → (P2)) ∧ ((P1) → (P3)) ∧ ((P2) → (P3) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEZ2KJRZJYXM4 (P1 P2 P3 : Prop) : (P2) → (P3) → (((P1) ↔ (P2) ∧ (P3))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNA4FZDH3CX7X (P1 P2 P3 : Prop) : (P2) → (P3) → ((P2) → (P3) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicHXGCY2TARWSJ (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5YCGARLOECJA (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P2) → (¬(P1)) → (P3)) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4Y7JZ2XRXGXJ (P1 P2 P3 : Prop) : (P2) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicPO62FX7M2V75 (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P1) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNXLAYIACK4BU (P1 P2 P3 : Prop) : (P2) → (¬(P3)) → ((P2) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicY3XRDSUXSVQL (P1 P2 P3 : Prop) : (P3) → ((((P1) → (P2) ∨ (P3)) ∧ ((P2) → (P1)) ∧ ((P3) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicPSP3AOIJH6WI (P1 P2 P3 : Prop) : (P3) → ((((P1) → (P2)) ∧ ((P3) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicJR4QND6NOFSR (P1 P2 P3 : Prop) : (P3) → ((((P2) → (P1)) ∧ ((P3) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2ATYLR7IBCWS (P1 P2 P3 : Prop) : (P3) → ((((P3) → (P1)) ∧ ((P2) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicHE4LGGIGW7CL (P1 P2 P3 : Prop) : (P3) → ((((P3) → (P2)) ∧ ((P1) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6RLDBZNO3LSF (P1 P2 P3 : Prop) : (P3) → (P1) → ((((P2) → (P3)) ∧ ((P2) → (P1)) ∧ ((P3) → (P1) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZF4HGXHHD7OD (P1 P2 P3 : Prop) : (P3) → (P1) → ((((P3) → (P1) → (P2)) ∧ ((P3) → (P2) → (P1)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicVSDGXN4GWEPC (P1 P2 P3 : Prop) : (P3) → (P1) → ((((P3) → (P1) → (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicKINAS5AIREAH (P1 P2 P3 : Prop) : (P3) → (P1) → (((P2) ↔ (P3) ∧ (P1))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCORQXK33LNME (P1 P2 P3 : Prop) : (P3) → (P1) → ((P2) → (P3) → (¬(P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicILAKSUV5ZV37 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicMCO6OSH4VP54 (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (P1) → (¬(P2))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicOVDERZ3OLIMO (P1 P2 P3 : Prop) : (P3) → (P1) → ((P3) → (¬(P2)) → (¬(P1))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicBSCFMXXAWFVF (P1 P2 P3 : Prop) : (P3) → (P2) → ((((P1) → (P2)) ∧ ((P3) → (P2) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicO42LYDPA36XR (P1 P2 P3 : Prop) : (P3) → (P2) → ((((P3) → (P2) → (P1)) ∧ ((P3) → (P1) → (P2)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicWZFWVUAVDWQS (P1 P2 P3 : Prop) : (P3) → (P2) → (((P1) ↔ (P3) ∧ (P2))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZ5QG5UVBVFQI (P1 P2 P3 : Prop) : (P3) → (P2) → ((P3) → (P2) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicYLCJD2M3SVOD (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((((P3) → (P1) → (P2)) ∧ ((P3) → (P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4UB2S7LKD7V7 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic7P4VMALEVM6E (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (P2) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFEAQZA76HAL6 (P1 P2 P3 : Prop) : (P3) → (¬(P1)) → ((P3) → (¬(P1)) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDEOGV5B3Z3EP (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((((P1) → (P3) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicTEVUGE4BC52B (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((((P3) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicTNWLQHQCYHKG (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((((P3) → (P2) → (P1)) ∧ ((P3) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicT6Q6UI2ZKA6R (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P1) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNDFIW4KYMVYV (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic64LFZQ3K5FAQ (P1 P2 P3 : Prop) : (P3) → (¬(P2)) → ((P3) → (¬(P1)) → (P2)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicIBBLHP4BUOTA (P1 P2 P3 : Prop) : (¬(P1)) → ((((P2) → (P1)) ∧ ((P2) → (P3)) ∧ ((P1) → (P3) → (P2)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicGLM7WZDV2DA5 (P1 P2 P3 : Prop) : (¬(P1)) → ((((P2) → (P1)) ∧ ((P2) → (P3)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicJMRY2EAP4NAE (P1 P2 P3 : Prop) : (¬(P1)) → ((((P2) → (P3)) ∧ ((P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicT2NUDEUJ2DD7 (P1 P2 P3 : Prop) : (¬(P1)) → ((((P3) → (P2)) ∧ ((P3) → (P1)) ∧ ((P2) → (P1) → (P3)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5AHXCUDKUIYD (P1 P2 P3 : Prop) : (¬(P1)) → (((P2) ↔ (P1) ∧ (P3))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicAHF5TYLWUN4T (P1 P2 P3 : Prop) : (¬(P1)) → (((P2) ↔ (P3) ∧ (P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic7WTFSRG6QWBW (P1 P2 P3 : Prop) : (¬(P1)) → (((P3) ↔ (P2) ∧ (P1))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCKJA4JJI635J (P1 P2 P3 : Prop) : (¬(P1)) → (P3) → ((((P3) → (P1) ∨ (P2)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicHFT7VIK6DIKV (P1 P2 P3 : Prop) : (¬(P1)) → (¬(P3)) → ((((P2) → (P1) ∨ (P3)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicYFONIEFLNX4A (P1 P2 P3 : Prop) : (¬(P1)) → (¬(P3)) → ((P2) → (¬(P1)) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNACS6WE5I6RT (P1 P2 P3 : Prop) : (¬(P2)) → ((((P1) → (P2)) ∧ ((P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFBZTHO7HZHWT (P1 P2 P3 : Prop) : (¬(P2)) → ((((P1) → (P2)) ∧ ((P3) → (P2) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicYVBQRYXDBRBZ (P1 P2 P3 : Prop) : (¬(P2)) → ((((P1) → (P3)) ∧ ((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicVSZOQKSYJEAT (P1 P2 P3 : Prop) : (¬(P2)) → ((((P3) → (P2)) ∧ ((P3) → (P1)) ∧ ((P2) → (P1) → (P3)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6X4LPGK4BAIJ (P1 P2 P3 : Prop) : (¬(P2)) → (((P1) ↔ (P2) ∧ (P3))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEORSNBC7IGRK (P1 P2 P3 : Prop) : (¬(P2)) → (((P1) ↔ (P3) ∧ (P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicLPSBYM6D73SM (P1 P2 P3 : Prop) : (¬(P2)) → (((P3) ↔ (P2) ∧ (P1))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicBG5G355GBDRN (P1 P2 P3 : Prop) : (¬(P3)) → ((((P1) → (P2)) ∧ ((P1) → (P3)) ∧ ((P2) → (P3) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicJTINVRQPEKBV (P1 P2 P3 : Prop) : (¬(P3)) → ((((P1) → (P2)) ∧ ((P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicAQEP42RROULG (P1 P2 P3 : Prop) : (¬(P3)) → ((((P1) → (P3)) ∧ ((P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5Q76PBUOZFX5 (P1 P2 P3 : Prop) : (¬(P3)) → ((((P2) → (P1)) ∧ ((P2) → (P3)) ∧ ((P1) → (P3) → (P2)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFV2LFWBCLOWO (P1 P2 P3 : Prop) : (¬(P3)) → (((P1) ↔ (P2) ∧ (P3))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6LDRQV7FJAA5 (P1 P2 P3 : Prop) : (¬(P3)) → (((P1) ↔ (P3) ∧ (P2))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicOANGXDX5MQHV (P1 P2 P3 : Prop) : (¬(P3)) → (((P2) ↔ (P1) ∧ (P3))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicWFCSY5LTMVY4 (P1 P2 P3 : Prop) : (¬(P3)) → (((P2) ↔ (P3) ∧ (P1))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicMOXRQAPASZVF (P1 P2 P3 : Prop) : (¬(P3)) → (¬(P1)) → ((P2) → (¬(P3)) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNBUBIG26CRZ5 (P1 P2 P3 : Prop) : (¬(P3)) → (¬(P2)) → ((P1) → (¬(P3)) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicQKUOGBVUO4YN (P1 P2 P3 P4 : Prop) : (P1) → (P2) → (P3) → ((P1) → (P2) → (P3) → (P4)) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicOQGMDT7DCAUK (P1 P2 P3 P4 : Prop) : (P1) → (P2) → (P3) → ((P4) → (P1) → (P2) → (¬(P3))) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicHCJW77YT22FH (P1 P2 P3 P4 : Prop) : (P1) → (P2) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicW6TVNTFGHH6I (P1 P2 P3 P4 : Prop) : (P1) → (P2) → (¬(P4)) → ((P1) → (P2) → (P3) → (P4)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDPJCKFJ5PK3S (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (P2) → ((P1) → (P3) → (P2) → (P4)) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicTEYAXXKZ7HJ4 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P2)) → ((P1) → (P3) → (P4) → (P2)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5KWLIOTEXS7A (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P2)) → ((P1) → (P4) → (P3) → (P2)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicBZFEFFKS7WWS (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P2)) → ((P4) → (P1) → (P3) → (P2)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicQ2XM2R4GORBT (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P4)) → ((P1) → (P2) → (P3) → (P4)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2VY7WH4Z3PC5 (P1 P2 P3 P4 : Prop) : (P1) → (P3) → (¬(P4)) → ((P1) → (P3) → (P2) → (P4)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicXGS5HABBK3YX (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P2) → ((P1) → (P4) → (P2) → (P3)) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDNML6GFQF5Z4 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (P3) → ((P1) → (P4) → (P3) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicIKPKEEQQCJIO (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P2)) → ((P1) → (P3) → (P4) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicJ54KLJ3CLPXU (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P2)) → ((P1) → (P4) → (P3) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFWRLLQ4LAOT4 (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicD64B6PB763CN (P1 P2 P3 P4 : Prop) : (P1) → (P4) → (¬(P3)) → ((P2) → (P1) → (P4) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicLZFW2EXM5DJO (P1 P2 P3 P4 : Prop) : (P2) → (P1) → (¬(P3)) → ((P2) → (P4) → (P1) → (P3)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicBGUP6M4WPUTN (P1 P2 P3 P4 : Prop) : (P2) → (P1) → (¬(P4)) → ((P2) → (P3) → (P1) → (P4)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZ5XGN2NQFVB3 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (P4) → ((((P2) → (P3) → (P4) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicUNCZWYDJPNVJ (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (¬(P1)) → ((P2) → (P3) → (P4) → (P1)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicUUQU4HMOJRAE (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (¬(P1)) → ((P4) → (P2) → (P3) → (P1)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicVDM227JSYIR7 (P1 P2 P3 P4 : Prop) : (P2) → (P3) → (¬(P4)) → ((P1) → (P2) → (P3) → (P4)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCZQ7DWUSXZQ7 (P1 P2 P3 P4 : Prop) : (P2) → (P4) → (P3) → ((P2) → (P4) → (P3) → (P1)) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDDLLHAHM7F4X (P1 P2 P3 P4 : Prop) : (P2) → (P4) → (¬(P1)) → ((P2) → (P3) → (P4) → (P1)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicYIQJGPURAYZR (P1 P2 P3 P4 : Prop) : (P2) → (P4) → (¬(P3)) → ((P2) → (P4) → (P1) → (P3)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicE2H5SYUSYDSF (P1 P2 P3 P4 : Prop) : (P2) → (¬(P4)) → ((((P2) → (P1) → (P3)) ∧ ((P2) → (P1) → (P4)) ∧ ((P3) → (P4) → (P1)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicKNLGKLLYKSOO (P1 P2 P3 P4 : Prop) : (P3) → (P1) → (P4) → ((P3) → (P1) → (P4) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicVRXQJ3DJSTRX (P1 P2 P3 P4 : Prop) : (P3) → (P1) → (¬(P2)) → ((P4) → (P3) → (P1) → (P2)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicXNMFIWURJSDA (P1 P2 P3 P4 : Prop) : (P3) → (P4) → ((((P2) → (P1) → (P3)) ∧ ((P2) → (P1) → (P4)) ∧ ((P3) → (P4) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2I2ZZXXGPT5M (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P1)) → ((P3) → (P2) → (P4) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDYFBLI66A5FD (P1 P2 P3 P4 : Prop) : (P3) → (P4) → (¬(P2)) → ((P3) → (P4) → (P1) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicQA6PLVWN7TXU (P1 P2 P3 P4 : Prop) : (P4) → (P1) → (P3) → ((P4) → (P1) → (P3) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5BCOJZKOQKEX (P1 P2 P3 P4 : Prop) : (P4) → (P1) → (¬(P2)) → ((P4) → (P3) → (P1) → (P2)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicIC6WYX7FFY7B (P1 P2 P3 P4 : Prop) : (P4) → (P1) → (¬(P3)) → ((P2) → (P4) → (P1) → (P3)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDNNTJSQ5YEJS (P1 P2 P3 P4 : Prop) : (P4) → (P2) → (P3) → ((((P4) → (P2) → (P3) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDJLSPIFNL3YJ (P1 P2 P3 P4 : Prop) : (P4) → (P2) → (¬(P3)) → ((P1) → (P4) → (P2) → (P3)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicIXJWZKROLHTW (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (P2) → ((((P4) → (P3) → (P2) → (P1)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDRNRPNYXGKFJ (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P1)) → ((P2) → (P4) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicQIXLOE244LTL (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P1)) → ((P4) → (P2) → (P3) → (P1)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicYUWVSCAYAYTS (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P2)) → ((P1) → (P4) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicK5XH5WZINRTU (P1 P2 P3 P4 : Prop) : (P4) → (P3) → (¬(P2)) → ((P4) → (P1) → (P3) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicASQALFPYHPXT (P1 P2 P3 P4 : Prop) : (¬(P2)) → (P1) → (P4) → ((P3) → (¬(P2)) → (P1) → (¬(P4))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicWMX6BNZH3T7U (P1 P2 P3 P4 P5 : Prop) : (P1) → (P2) → (P3) → (P4) → ((((P1) → (P2) → (P3) → (P4) → (P5)) ∧ ((P1) → (P2) → (P5) → (P3)) ∧ ((P1) → (P2) → (P5) → (P4)))) → (P5) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6VE3T535C3BS (P1 P2 P3 P4 P5 : Prop) : (P1) → (P2) → (P3) → (P5) → ((((P1) → (P2) → (P3) → (P5) → (P4)) ∧ ((P1) → (P2) → (P4) → (P3)) ∧ ((P1) → (P2) → (P4) → (P5)))) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicO7CHVQ2DCDCU (P1 P2 P3 P4 P5 : Prop) : (P1) → (P2) → (P4) → (P5) → ((((P1) → (P2) → (P4) → (P5) → (P3)) ∧ ((P1) → (P2) → (P3) → (P4)) ∧ ((P1) → (P2) → (P3) → (P5)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicJ3KGMVOWZ77V (P1 P2 P3 P4 P5 : Prop) : (P1) → (P2) → (¬(P3)) → ((((P1) → (P2) → (P3) → (P4) → (P5)) ∧ ((P1) → (P2) → (P5) → (P3)) ∧ ((P1) → (P2) → (P5) → (P4)))) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCOMKXTUXAOLK (P1 P2 P3 P4 P5 : Prop) : (P1) → (P2) → (¬(P3)) → ((((P1) → (P2) → (P3) → (P5) → (P4)) ∧ ((P1) → (P2) → (P4) → (P3)) ∧ ((P1) → (P2) → (P4) → (P5)))) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic55CZL3WZFGAB (P1 P2 P3 P4 P5 : Prop) : (P1) → (P2) → (¬(P4)) → ((((P1) → (P2) → (P3) → (P4) → (P5)) ∧ ((P1) → (P2) → (P5) → (P3)) ∧ ((P1) → (P2) → (P5) → (P4)))) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicEVT3ASG3S7OF (P1 P2 P3 P4 P5 : Prop) : (P1) → (P2) → (¬(P4)) → ((((P1) → (P2) → (P4) → (P5) → (P3)) ∧ ((P1) → (P2) → (P3) → (P4)) ∧ ((P1) → (P2) → (P3) → (P5)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicSKHQXGJ5MYBB (P1 P2 P3 P4 P5 : Prop) : (P1) → (P2) → (¬(P5)) → ((((P1) → (P2) → (P3) → (P5) → (P4)) ∧ ((P1) → (P2) → (P4) → (P3)) ∧ ((P1) → (P2) → (P4) → (P5)))) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicMCLWPFQYMM7N (P1 P2 P3 P4 P5 : Prop) : (P1) → (P2) → (¬(P5)) → ((((P1) → (P2) → (P4) → (P5) → (P3)) ∧ ((P1) → (P2) → (P3) → (P4)) ∧ ((P1) → (P2) → (P3) → (P5)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic7UR3H3SK73W3 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P3) → (P2) → (¬(P5)) → ((P1) → (P3) → (P2) → (P4) → (P5)) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicECFLC7Y7R4XN (P1 P2 P3 P4 P5 : Prop) : (P1) → (P4) → (P3) → (¬(P2)) → ((P1) → (P5) → (P4) → (P3) → (P2)) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicGVEEFQOYCGS7 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P5) → ((((P4) → (P2) → (P3)) ∧ ((P1) → (P5) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicVWKSLQRFF7X5 (P1 P2 P3 P4 P5 : Prop) : (P1) → (P5) → (P3) → (¬(P4)) → ((P1) → (P5) → (P3) → (¬(P2)) → (P4)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicJTYMEBWDRCVK (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (P3) → (P5) → ((P2) → (P1) → (P3) → (P5) → (P4)) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicXQTCX32V6PWO (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (P4) → (P3) → ((((P2) → (P1) → (P4) → (P3) → (P5)) ∧ ((P2) → (P1) → (P5) → (P4)) ∧ ((P2) → (P1) → (P5) → (P3)))) → (P5) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicWCOUL6QGTS24 (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (P5) → (P3) → ((((P2) → (P1) → (P5) → (P3) → (P4)) ∧ ((P2) → (P1) → (P4) → (P5)) ∧ ((P2) → (P1) → (P4) → (P3)))) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicMARAV6SXHC4R (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (P5) → (P4) → ((((P2) → (P1) → (P5) → (P4) → (P3)) ∧ ((P2) → (P1) → (P3) → (P5)) ∧ ((P2) → (P1) → (P3) → (P4)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicO7CKX74O6DUB (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (P5) → (¬(P4)) → ((P2) → (P1) → (P3) → (P5) → (P4)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic5PBIA5MK556Y (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (¬(P3)) → ((((P2) → (P1) → (P4) → (P3) → (P5)) ∧ ((P2) → (P1) → (P5) → (P4)) ∧ ((P2) → (P1) → (P5) → (P3)))) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicDQWBWCXTILRU (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (¬(P3)) → ((((P2) → (P1) → (P5) → (P3) → (P4)) ∧ ((P2) → (P1) → (P4) → (P5)) ∧ ((P2) → (P1) → (P4) → (P3)))) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicKSGARZLMLK3P (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (¬(P4)) → ((((P2) → (P1) → (P4) → (P3) → (P5)) ∧ ((P2) → (P1) → (P5) → (P4)) ∧ ((P2) → (P1) → (P5) → (P3)))) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicWLSQJ2RNPE6Z (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (¬(P4)) → ((((P2) → (P1) → (P5) → (P4) → (P3)) ∧ ((P2) → (P1) → (P3) → (P5)) ∧ ((P2) → (P1) → (P3) → (P4)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicAWYAJSLNZPFD (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (¬(P5)) → ((((P2) → (P1) → (P5) → (P3) → (P4)) ∧ ((P2) → (P1) → (P4) → (P5)) ∧ ((P2) → (P1) → (P4) → (P3)))) → (¬(P4)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2ZOTYS5NKFXK (P1 P2 P3 P4 P5 : Prop) : (P2) → (P1) → (¬(P5)) → ((((P2) → (P1) → (P5) → (P4) → (P3)) ∧ ((P2) → (P1) → (P3) → (P5)) ∧ ((P2) → (P1) → (P3) → (P4)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicU6EVYMBV3KZM (P1 P2 P3 P4 P5 : Prop) : (P2) → (P3) → ((((P5) → (P1) → (P4)) ∧ ((P2) → (P3) → (P4)))) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicSVG3VOMXIFLB (P1 P2 P3 P4 P5 : Prop) : (P2) → (P3) → (P1) → (¬(P4)) → ((P2) → (P3) → (P5) → (P1) → (P4)) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicSPIDRE3GIRWV (P1 P2 P3 P4 P5 : Prop) : (P2) → (P4) → ((((P5) → (P1) → (P3)) ∧ ((P2) → (P4) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicW22LHGFPTENF (P1 P2 P3 P4 P5 : Prop) : (P2) → (P4) → (P1) → (¬(P5)) → ((P3) → (P2) → (P4) → (P1) → (P5)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicGNMDZKDMK7SW (P1 P2 P3 P4 P5 : Prop) : (P3) → (P1) → (P5) → (¬(P4)) → ((P3) → (P1) → (P5) → (¬(P4)) → (P2)) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCRX7DUHNNY7V (P1 P2 P3 P4 P5 : Prop) : (P3) → (P2) → ((((P3) → (P2) → (P4)) ∧ ((P1) → (P5) → (P4)))) → (P4) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicTXII5HIIW2DW (P1 P2 P3 P4 P5 : Prop) : (P3) → (P2) → (P4) → (¬(P5)) → ((P1) → (P3) → (P2) → (P4) → (P5)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicCUWE2WCPDQDY (P1 P2 P3 P4 P5 : Prop) : (P3) → (P2) → (P5) → (¬(P4)) → ((P1) → (P3) → (P2) → (P5) → (P4)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic3IB6Y4VOEJAJ (P1 P2 P3 P4 P5 : Prop) : (P4) → (P1) → ((((P4) → (P1) → (P5)) ∧ ((P2) → (P3) → (P5)))) → (P5) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicFATC3AMDCWF5 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P2) → ((((P4) → (P2) → (P3)) ∧ ((P1) → (P5) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicKSMNQEQP2VJF (P1 P2 P3 P4 P5 : Prop) : (P4) → (P2) → (P1) → (¬(P5)) → ((P4) → (P3) → (P2) → (P1) → (P5)) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicGTVX2UKRLHSY (P1 P2 P3 P4 P5 : Prop) : (P4) → (P3) → (P1) → (¬(P5)) → ((P4) → (P3) → (P2) → (P1) → (P5)) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicHPAYE4L2TDH5 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P3) → (P2) → (P1) → ((P4) → (P3) → (P2) → (P1) → (P5)) → (P5) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicLBNUS3INCX6L (P1 P2 P3 P4 P5 : Prop) : (P4) → (P3) → (P5) → (¬(P2)) → ((P4) → (P1) → (P3) → (P5) → (P2)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicV5B42L6I7FPY (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (P1) → (P2) → ((((P4) → (P5) → (P1) → (P2) → (P3)) ∧ ((P4) → (P5) → (P3) → (P1)) ∧ ((P4) → (P5) → (P3) → (P2)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6QYYBAVIYYYO (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (P1) → (P3) → ((((P4) → (P5) → (P1) → (P3) → (P2)) ∧ ((P4) → (P5) → (P2) → (P1)) ∧ ((P4) → (P5) → (P2) → (P3)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicE6IMU72RJ7XM (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (P2) → (P3) → ((((P4) → (P5) → (P2) → (P3) → (P1)) ∧ ((P4) → (P5) → (P1) → (P2)) ∧ ((P4) → (P5) → (P1) → (P3)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicRAXNDLFLVSOV (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (¬(P1)) → ((((P4) → (P5) → (P1) → (P2) → (P3)) ∧ ((P4) → (P5) → (P3) → (P1)) ∧ ((P4) → (P5) → (P3) → (P2)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic756L63QYE452 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (¬(P1)) → ((((P4) → (P5) → (P1) → (P3) → (P2)) ∧ ((P4) → (P5) → (P2) → (P1)) ∧ ((P4) → (P5) → (P2) → (P3)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicK6LX43LYJ4IG (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (¬(P2)) → ((((P4) → (P5) → (P1) → (P2) → (P3)) ∧ ((P4) → (P5) → (P3) → (P1)) ∧ ((P4) → (P5) → (P3) → (P2)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicWUR73UHCHVX7 (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (¬(P2)) → ((((P4) → (P5) → (P2) → (P3) → (P1)) ∧ ((P4) → (P5) → (P1) → (P2)) ∧ ((P4) → (P5) → (P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicP5P7ALPFNFJU (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (¬(P3)) → ((((P4) → (P5) → (P1) → (P3) → (P2)) ∧ ((P4) → (P5) → (P2) → (P1)) ∧ ((P4) → (P5) → (P2) → (P3)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNQLZIYIIQOQL (P1 P2 P3 P4 P5 : Prop) : (P4) → (P5) → (¬(P3)) → ((((P4) → (P5) → (P2) → (P3) → (P1)) ∧ ((P4) → (P5) → (P1) → (P2)) ∧ ((P4) → (P5) → (P1) → (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicZZZQ3VNYSQ3F (P1 P2 P3 P4 P5 : Prop) : (P5) → (P1) → ((((P5) → (P1) → (P3)) ∧ ((P2) → (P4) → (P3)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicOOVH3KWX4NDS (P1 P2 P3 P4 P5 : Prop) : (P5) → (P2) → (¬(P3)) → (¬(P4)) → ((P5) → (P2) → (P1) → (¬(P3)) → (P4)) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicIA4P6ESHTOJ2 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (P2) → (P1) → ((((P5) → (P4) → (P2) → (P1) → (P3)) ∧ ((P5) → (P4) → (P3) → (P2)) ∧ ((P5) → (P4) → (P3) → (P1)))) → (P3) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic46PKNTAQLXCM (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (P3) → (P1) → ((((P5) → (P4) → (P3) → (P1) → (P2)) ∧ ((P5) → (P4) → (P2) → (P3)) ∧ ((P5) → (P4) → (P2) → (P1)))) → (P2) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicRYRCZ6S7WQIX (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (P3) → (P2) → ((((P5) → (P4) → (P3) → (P2) → (P1)) ∧ ((P5) → (P4) → (P1) → (P3)) ∧ ((P5) → (P4) → (P1) → (P2)))) → (P1) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4SW4PMRDDE3W (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (¬(P1)) → ((((P5) → (P4) → (P2) → (P1) → (P3)) ∧ ((P5) → (P4) → (P3) → (P2)) ∧ ((P5) → (P4) → (P3) → (P1)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6FZYLLB2UDBC (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (¬(P1)) → ((((P5) → (P4) → (P3) → (P1) → (P2)) ∧ ((P5) → (P4) → (P2) → (P3)) ∧ ((P5) → (P4) → (P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic2CDXCYX5YMVP (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (¬(P2)) → ((((P5) → (P4) → (P2) → (P1) → (P3)) ∧ ((P5) → (P4) → (P3) → (P2)) ∧ ((P5) → (P4) → (P3) → (P1)))) → (¬(P3)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicND7UIFLPMVEB (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (¬(P2)) → ((((P5) → (P4) → (P3) → (P2) → (P1)) ∧ ((P5) → (P4) → (P1) → (P3)) ∧ ((P5) → (P4) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicGBQ5FYZVU3G2 (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (¬(P3)) → ((((P5) → (P4) → (P3) → (P1) → (P2)) ∧ ((P5) → (P4) → (P2) → (P3)) ∧ ((P5) → (P4) → (P2) → (P1)))) → (¬(P2)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6GPTSBCZLQNZ (P1 P2 P3 P4 P5 : Prop) : (P5) → (P4) → (¬(P3)) → ((((P5) → (P4) → (P3) → (P2) → (P1)) ∧ ((P5) → (P4) → (P1) → (P3)) ∧ ((P5) → (P4) → (P1) → (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicIEN7F4XGOQ2R (P1 P2 P3 P4 P5 : Prop) : (¬(P4)) → (P5) → (P3) → (¬(P2)) → ((((P5) → (P3) → (P1) → (P4) ∨ (P2)) ∧ ((P5) → (P3) → (P1) → (P4) ∨ (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic6MCVFZMEVICZ (P1 P2 P3 P4 P5 P6 : Prop) : (P1) → (P4) → (P5) → (¬(P3)) → (¬(P2)) → ((P1) → (P6) → (P4) → (P5) → (¬(P3)) → (P2)) → (¬(P6)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicI3FNVZ2OOK5D (P1 P2 P3 P4 P5 P6 : Prop) : (P2) → (P6) → (P4) → (¬(P1)) → (P3) → ((P2) → (P6) → (P4) → (P5) → (¬(P1)) → (¬(P3))) → (¬(P5)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicQVZ43UGTFQBG (P1 P2 P3 P4 P5 P6 P7 P8 P9 : Prop) : (¬(P6)) → (P9) → (P5) → (¬(P3)) → ((((P8) → (P4) → (P1) → (P7) ∨ (P2)) ∧ ((P9) → (P5) → (P1) → (P6) ∨ (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicILIYUMPCGUUS (P1 P2 P3 P4 P5 P6 P7 P8 P9 : Prop) : (¬(P6)) → (P9) → (P5) → (¬(P3)) → ((((P9) → (P5) → (P1) → (P6) ∨ (P3)) ∧ ((P8) → (P4) → (P1) → (P7) ∨ (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicMDA6VEVDFBBE (P1 P2 P3 P4 P5 P6 P7 P8 P9 : Prop) : (¬(P7)) → (P8) → (P4) → (¬(P2)) → ((((P8) → (P4) → (P1) → (P7) ∨ (P2)) ∧ ((P9) → (P5) → (P1) → (P6) ∨ (P3)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogic4KF7HVAP6TY3 (P1 P2 P3 P4 P5 P6 P7 P8 P9 : Prop) : (¬(P7)) → (P8) → (P4) → (¬(P2)) → ((((P9) → (P5) → (P1) → (P6) ∨ (P3)) ∧ ((P8) → (P4) → (P1) → (P7) ∨ (P2)))) → (¬(P1)) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicM2NSNRRKUWYA (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P1) → (P8) → (P10) → (P7) → (P4) → ((((P6) → (P3) → (P2) → (P9) → (P11) → (P5)) ∧ ((P1) → (P8) → (P10) → (P7) → (P4) → (P5)))) → (P5) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicNQ73LD5ZZJJP (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P2) → (P9) → (P11) → (P5) → (P3) → ((((P7) → (P4) → (P1) → (P8) → (P10) → (P6)) ∧ ((P2) → (P9) → (P11) → (P5) → (P3) → (P6)))) → (P6) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicPMY47UV3FY42 (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P2) → (P9) → (P11) → (P6) → (P3) → ((((P7) → (P4) → (P1) → (P8) → (P10) → (P5)) ∧ ((P2) → (P9) → (P11) → (P6) → (P3) → (P5)))) → (P5) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicL4UAGYJQ6GWY (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P6) → (P3) → (P2) → (P9) → (P11) → ((((P6) → (P3) → (P2) → (P9) → (P11) → (P5)) ∧ ((P1) → (P8) → (P10) → (P7) → (P4) → (P5)))) → (P5) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicPPL7OMC3NRCL (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P6) → (P4) → (P1) → (P8) → (P10) → ((((P6) → (P4) → (P1) → (P8) → (P10) → (P7)) ∧ ((P2) → (P9) → (P11) → (P5) → (P3) → (P7)))) → (P7) := by
  classical
  tauto
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem propLogicLNIDYH4LL73E (P1 P2 P3 P4 P5 P6 P7 P8 P9 P10 P11 : Prop) : (P7) → (P4) → (P1) → (P8) → (P10) → ((((P7) → (P4) → (P1) → (P8) → (P10) → (P5)) ∧ ((P2) → (P9) → (P11) → (P6) → (P3) → (P5)))) → (P5) := by
  classical
  tauto

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.admits-group-implies-completely-regular» (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    CompletelyRegularSpace X :=
  TopologyByExample.completelyRegularSpace_of_admitsGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.admits-group-structure-sigma-compact-weakly-locally-compact-implies-countable-chain-condition» (X : Type _) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [SigmaCompactSpace X] [WeaklyLocallyCompactSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  by obtain ⟨g, hg⟩ := (inferInstance : TopologyByExample.AdmitsTopologicalGroupStructure X).out; exact fun S hSo hSdisj => TopologyByExample.countable_pairwiseDisjoint_open_of_sigmaCompact_locallyCompact_group S hSo hSdisj

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-compact» (X : Type _) [TopologicalSpace X] :
    (CompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (CompactSpace X) :=
  TopologyByExample.AlexandroffDuplicate.compactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-completely-normal» (X : Type _) [TopologicalSpace X] :
    (CompletelyNormalSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (CompletelyNormalSpace X) :=
  TopologyByExample.AlexandroffDuplicate.completelyNormalSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-completely-regular» (X : Type _) [TopologicalSpace X] :
    (CompletelyRegularSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (CompletelyRegularSpace X) :=
  TopologyByExample.AlexandroffDuplicate.completelyRegularSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-connected» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((PreconnectedSpace (TopologyByExample.AlexandroffDuplicate X)) → False) :=
  TopologyByExample.AlexandroffDuplicate.not_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-countable-chain-condition» (X : Type _) [TopologicalSpace X] :
    ((∀ S : Set (Set (TopologyByExample.AlexandroffDuplicate X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (Countable X)) :=
  fun h ↦ Classical.byContradiction (fun hn ↦ TopologyByExample.AlexandroffDuplicate.not_countableChainCondition hn h)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-countably-compact» (X : Type _) [TopologicalSpace X] :
    (CountablyCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (CountablyCompactSpace X) :=
  TopologyByExample.AlexandroffDuplicate.countablyCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-countably-paracompact» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CountablyParacompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TopologyByExample.CountablyParacompactSpace X) :=
  TopologyByExample.AlexandroffDuplicate.countablyParacompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-discrete» (X : Type _) [TopologicalSpace X] :
    (DiscreteTopology (TopologyByExample.AlexandroffDuplicate X)) ↔ (DiscreteTopology X) :=
  TopologyByExample.AlexandroffDuplicate.discreteTopology_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-first-countable» (X : Type _) [TopologicalSpace X] :
    ((FirstCountableTopology (TopologyByExample.AlexandroffDuplicate X)) → (FirstCountableTopology X)) ∧ ((T1Space X) → (FirstCountableTopology X) → (FirstCountableTopology (TopologyByExample.AlexandroffDuplicate X))) :=
  ⟨TopologyByExample.AlexandroffDuplicate.reflectFirstCountableTopology, fun _ _ ↦ TopologyByExample.AlexandroffDuplicate.firstCountableTopology⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-has-closed-point» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.AlexandroffDuplicate X))) :=
  TopologyByExample.AlexandroffDuplicate.hasClosedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-lindelof» (X : Type _) [TopologicalSpace X] :
    (LindelofSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (LindelofSpace X) :=
  TopologyByExample.AlexandroffDuplicate.lindelofSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-locally-connected» (X : Type _) [TopologicalSpace X] :
    ((LocallyConnectedSpace (TopologyByExample.AlexandroffDuplicate X)) → (LocallyConnectedSpace X)) :=
  TopologyByExample.AlexandroffDuplicate.locallyConnectedSpace_of_duplicate

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-locally-path-connected» (X : Type _) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (TopologyByExample.AlexandroffDuplicate X)) → (LocallyPathConnectedSpace X)) :=
  TopologyByExample.AlexandroffDuplicate.locallyPathConnectedSpace_of_duplicate

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-metrizable» (X : Type _) [TopologicalSpace X] :
    ((TopologicalSpace.MetrizableSpace (TopologyByExample.AlexandroffDuplicate X)) → (TopologicalSpace.MetrizableSpace X)) :=
  TopologyByExample.AlexandroffDuplicate.metrizableSpace_of_duplicate

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-normal» (X : Type _) [TopologicalSpace X] :
    (NormalSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (NormalSpace X) :=
  TopologyByExample.AlexandroffDuplicate.normalSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-perfectly-normal» (X : Type _) [TopologicalSpace X] :
    ((PerfectlyNormalSpace (TopologyByExample.AlexandroffDuplicate X)) → (PerfectlyNormalSpace X)) :=
  TopologyByExample.AlexandroffDuplicate.perfectlyNormalSpace_of_duplicate

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-regular» (X : Type _) [TopologicalSpace X] :
    (RegularSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (RegularSpace X) :=
  TopologyByExample.AlexandroffDuplicate.regularSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-sequentially-compact» (X : Type _) [TopologicalSpace X] :
    (SeqCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (SeqCompactSpace X) :=
  TopologyByExample.AlexandroffDuplicate.seqCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-sigma-compact» (X : Type _) [TopologicalSpace X] :
    (SigmaCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (SigmaCompactSpace X) :=
  TopologyByExample.AlexandroffDuplicate.sigmaCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-sigma-locally-finite-base» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.AlexandroffDuplicate X)) → (TopologyByExample.SigmaLocallyFiniteBase X)) :=
  TopologyByExample.AlexandroffDuplicate.sigmaLocallyFiniteBase_of_duplicate

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-t0» (X : Type _) [TopologicalSpace X] :
    (T0Space (TopologyByExample.AlexandroffDuplicate X)) ↔ (T0Space X) :=
  TopologyByExample.AlexandroffDuplicate.t0Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-t1» (X : Type _) [TopologicalSpace X] :
    (T1Space (TopologyByExample.AlexandroffDuplicate X)) ↔ (T1Space X) :=
  TopologyByExample.AlexandroffDuplicate.t1Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-t2» (X : Type _) [TopologicalSpace X] :
    (T2Space (TopologyByExample.AlexandroffDuplicate X)) ↔ (T2Space X) :=
  TopologyByExample.AlexandroffDuplicate.t2Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-totally-disconnected» (X : Type _) [TopologicalSpace X] :
    (TotallyDisconnectedSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TotallyDisconnectedSpace X) :=
  TopologyByExample.AlexandroffDuplicate.totallyDisconnectedSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-totally-separated» (X : Type _) [TopologicalSpace X] :
    (TotallySeparatedSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (TotallySeparatedSpace X) :=
  TopologyByExample.AlexandroffDuplicate.totallySeparatedSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-ultraconnected» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.UltraconnectedSpace (TopologyByExample.AlexandroffDuplicate X)) → False) :=
  TopologyByExample.AlexandroffDuplicate.not_ultraconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-urysohn» (X : Type _) [TopologicalSpace X] :
    (T25Space (TopologyByExample.AlexandroffDuplicate X)) ↔ (T25Space X) :=
  TopologyByExample.AlexandroffDuplicate.t25Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-weakly-locally-compact» (X : Type _) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (WeaklyLocallyCompactSpace X) :=
  TopologyByExample.AlexandroffDuplicate.weaklyLocallyCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandroff-duplicate-zero-dimensional» (X : Type _) [TopologicalSpace X] :
    (ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate X)) ↔ (ZeroDimensionalSpace X) :=
  TopologyByExample.AlexandroffDuplicate.zeroDimensionalSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-arc-connected-implies-locally-arc-connected» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
  TopologyByExample.locallyInjectivelyPathConnectedSpace_of_alexandrovDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-implies-first-countable» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    FirstCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-implies-locally-compact» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyPathConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-implies-p-space» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.PSpace X :=
  TopologyByExample.alexandrov_pSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-quasi-sober-implies-scott» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] [QuasiSober X] :
    TopologyByExample.ScottTopologySpace X :=
  TopologyByExample.scott_of_alexandrov_quasiSober

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-t1-implies-discrete» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alexandrov-ultraconnected-nonempty-implies-weakly-contractible» (X : Type _) [TopologicalSpace X] [AlexandrovDiscrete X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] :
    TopologyByExample.LocalHomotopy.WeakContractible (X) :=
  TopologyByExample.LocalHomotopy.weak_of_ultraconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Countable X :=
  TopologyByExample.AlmostDiscreteSpace.countable h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-completely-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    CompletelyNormalSpace X :=
  TopologyByExample.AlmostDiscreteSpace.completelyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-door» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.DoorSpace X :=
  TopologyByExample.DoorSpace.of_almostDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.FinitelyManyOrbitsSpace X :=
  TopologyByExample.HomeoGroups.finite_orbits_of_almostDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
  TopologyByExample.SizeTwoGapResolutions.hereditarilyParacompactSpace_of_almostDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-not-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    ¬(DiscreteTopology X) :=
  TopologyByExample.AlmostDiscreteSpace.not_discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-scattered» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.ScatteredSpace X :=
  TopologyByExample.SampleTrivialResolutions.scattered_of_almostDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-implies-ultraparacompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
  TopologyByExample.AlmostDiscreteSpace.ultraparacompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.almost-discrete-t1-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [T1Space X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.zeroDimensional_of_almostDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.alpha-3-implies-alpha-4» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .three X) :
    TopologyByExample.Alpha.Space .four X :=
  TopologyByExample.Alpha.three_four h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-arc-connected-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    DiscreteTopology X :=
  TopologyByExample.SizeThreeGapResolutions.discreteTopology_of_anticompact_injectivelyPathConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-compact-implies-finite» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [CompactSpace X] :
    Finite X :=
  TopologyByExample.AnticompactSpace.finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-implies-coherent» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.CoherentSpace X :=
  TopologyByExample.coherentSpace_of_anticompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
  TopologyByExample.not_hasNontrivialConvergentSequence_of_anticompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-locally-arc-connected-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    DiscreteTopology X :=
  TopologyByExample.SizeThreeGapResolutions.discreteTopology_of_anticompact_locallyInjectivelyPathConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-sequentially-compact-implies-finite» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SeqCompactSpace X] :
    Finite X :=
  TopologyByExample.finite_of_anticompactSpace_of_seqCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-sigma-compact-implies-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SigmaCompactSpace X] :
    Countable X :=
  TopologyByExample.AnticompactSpace.countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-t1-implies-kc-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    TopologyByExample.KCSpace X :=
  TopologyByExample.kcSpace_of_anticompactSpace_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-t1-implies-kc-square» (X : Type _) [TopologicalSpace X] [T1Space X] [TopologyByExample.AnticompactSpace X] :
    TopologyByExample.KCSquare X :=
  TopologyByExample.kcSquare_of_t1Space_of_anticompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
  TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] [WeaklyLocallyCompactSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_anticompactSpace_of_t1Space_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.anticompact-weakly-locally-compact-implies-alexandrov» (X : Type _) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [WeaklyLocallyCompactSpace X] :
    AlexandrovDiscrete X :=
  TopologyByExample.alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.arc-connected-implies-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.arc-connected-scattered-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_injectivelyPathConnectedSpace_of_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.artinian-implies-finite-dimensional» (X : Type _) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
  TopologyByExample.ArtinianSpace.finiteDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.artinian-t1-implies-finite» (X : Type _) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [T1Space X] :
    Finite X :=
  TopologyByExample.ArtinianSpace.finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.baire-hyperconnected-countable-dimensional-implies-separable» (X : Type _) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDimensionalSpace X] :
    TopologicalSpace.SeparableSpace X :=
  TopologyByExample.separable_of_baire_preirreducible_countableDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.baire-hyperconnected-countable-dimensional-t1-implies-subsingleton» (X : Type _) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDimensionalSpace X] [T1Space X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_baire_preirreducible_t1_countableDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.baire-nonempty-implies-second-category» (X : Type _) [TopologicalSpace X] [BaireSpace X] [Nonempty X] :
    ¬ IsMeagre (Set.univ : Set X) :=
  TopologyByExample.not_isMeagre_univ_of_baireSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.baire-not-second-category-implies-subsingleton» (X : Type _) [TopologicalSpace X] [BaireSpace X] (h2 : ¬(¬ IsMeagre (Set.univ : Set X))) :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_baireSpace_of_isMeagre_univ (not_not.mp h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.basically-disconnected-completely-regular-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [CompletelyRegularSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.SatC.zeroDimensional_of_basicallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.basically-disconnected-connected-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] [PreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  TopologyByExample.SatH.stronglyConnected_of_basicallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.basically-disconnected-dowker-implies-totally-separated» (X : Type _) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.DowkerSpace (X)) :
    TotallySeparatedSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T062 _ _ inferInstance h2 hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.BiconnectedSpace.subsingleton_of_injectivelyPathConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.biconnected-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    PreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    DiscreteTopology X :=
  TopologyByExample.BiconnectedSpace.discreteTopology_of_locallyInjectivelyPathConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.biconnected-not-t0-implies-completely-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(T0Space X)) :
    CompletelyNormalSpace X :=
  TopologyByExample.completelyNormalSpace_of_biconnected_not_t0 h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_of_biconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.biconnected-t2-implies-punctiform» (X : Type _) [TopologicalSpace X] [T2Space X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.PunctiformSpace X :=
  TopologyByExample.PolishSpaces.biconnected_t2_punctiform

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [T2Space X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
  TopologyByExample.BiconnectedSpace.totallyPathDisconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [T2Space X] [LocallyConnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.BiconnectedSpace.subsingleton_of_locallyConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.c-space-implies-lc» (X : Type _) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    LocallyContractibleSpace (X) :=
  TopologyByExample.LocalHomotopy.lc_of_cSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cardinality-aleph-one-implies-uncountable» (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) :
    ¬(Countable X) :=
  TopologyByExample.CardinalityAlephOne.not_countable h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cardinality-at-most-c-implies-cardinality-at-most-2-to-c» (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_le_two_to_c h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X : Type _) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    Cardinal.mk X = Cardinal.continuum :=
  TopologyByExample.CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-discrete-continuum-implies-has-closed-point» (X : Type _) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    TopologyByExample.HasClosedPoint X :=
  TopologyByExample.SizeTwoGapResolutions.hasClosedPoint_of_closedDiscreteContinuum h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X : Type _) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  TopologyByExample.not_countableExtent_of_exists_closed_discrete_continuum_le h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-closed-discrete-continuum» (X : Type _) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ∃ s : Set (TopologyByExample.ClosedExtension X), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
  TopologyByExample.GapTransfers.closedDiscreteContinuum_closedExtension h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-compact» (X : Type _) [TopologicalSpace X] :
    (CompactSpace (TopologyByExample.ClosedExtension X)) ↔ (CompactSpace X) :=
  TopologyByExample.ClosedExtension.compactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-contains-beta-nat» (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    TopologyByExample.ContainsBetaNat (TopologyByExample.ClosedExtension X) :=
  TopologyByExample.GapTransfers.containsBetaNat_closedExtension

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-countable-dimensional» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CountableDimensionalSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.CountableDimensionalSpace X) :=
  TopologyByExample.ClosedExtension.countableDimensional_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-countably-compact» (X : Type _) [TopologicalSpace X] :
    (CountablyCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (CountablyCompactSpace X) :=
  TopologyByExample.ClosedExtension.countablyCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-countably-paracompact» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension X)) → (CountablyCompactSpace X)) ∧ ((CountablyCompactSpace X) → (TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension X))) :=
  ⟨TopologyByExample.ClosedExtension.countablyParacompactSpace_iff.1, TopologyByExample.ClosedExtension.countablyParacompactSpace_iff.2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-finite-cantor-bendixson-rank» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.FiniteCantorBendixsonRankSpace X) :=
  TopologyByExample.ClosedExtension.rank_transfer

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-first-countable» (X : Type _) [TopologicalSpace X] :
    (FirstCountableTopology (TopologyByExample.ClosedExtension X)) ↔ (FirstCountableTopology X) :=
  TopologyByExample.ClosedExtension.firstCountableTopology_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-has-closed-point» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasClosedPoint X] :
    TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension X) :=
  TopologyByExample.hasClosedPoint_closedExtension

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-has-countable-dispersion-set-reflection» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasCountableDispersionSet (TopologyByExample.ClosedExtension X)) → (TopologyByExample.HasCountableDispersionSet X)) :=
  TopologyByExample.ClosedExtension.dispersion_transfer

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-hereditarily-connected» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.HereditarilyConnectedSpace X) :=
  TopologyByExample.ClosedExtension.hereditarilyConnectedSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-hereditarily-lindelof» (X : Type _) [TopologicalSpace X] :
    (HereditarilyLindelofSpace (TopologyByExample.ClosedExtension X)) ↔ (HereditarilyLindelofSpace X) :=
  TopologyByExample.ClosedExtension.lindelof_transfer

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-hyperconnected» (X : Type _) [TopologicalSpace X] :
    ((PreirreducibleSpace (TopologyByExample.ClosedExtension X))) :=
  TopologyByExample.ClosedExtension.instPreirreducibleSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-lindelof» (X : Type _) [TopologicalSpace X] :
    (LindelofSpace (TopologyByExample.ClosedExtension X)) ↔ (LindelofSpace X) :=
  TopologyByExample.ClosedExtension.lindelofSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-locally-compact» (X : Type _) [TopologicalSpace X] :
    (LocallyCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (LocallyCompactSpace X) :=
  TopologyByExample.ClosedExtension.locallyCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-locally-path-connected» (X : Type _) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (TopologyByExample.ClosedExtension X))) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.ClosedExtension X)) → (TopologyByExample.TotallyPathDisconnectedSpace X)) :=
  fun h ↦ by
  by_contra hX
  exact TopologyByExample.ClosedExtension.not_injectivelyPathConnectedSpace_of_not_totallyPathDisconnected hX h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-arc-connected» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.ClosedExtension.not_injectivelyPathConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-normal» (X : Type _) [TopologicalSpace X] [Nontrivial X] :
    ((T1Space X) → (NormalSpace (TopologyByExample.ClosedExtension X)) → False) :=
  fun _ ↦ TopologyByExample.ClosedExtension.not_normalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-perfectly-normal» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((PerfectlyNormalSpace (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.ClosedExtension.not_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-regular» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((RegularSpace (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.ClosedExtension.not_regularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-t1» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((T1Space (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.ClosedExtension.not_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-t2» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((T2Space (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.ClosedExtension.not_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-totally-disconnected» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TotallyDisconnectedSpace (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.ClosedExtension.not_totallyDisconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-totally-separated» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TotallySeparatedSpace (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.ClosedExtension.not_totallySeparatedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-not-zero-dimensional» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((ZeroDimensionalSpace (TopologyByExample.ClosedExtension X)) → False) :=
  TopologyByExample.ClosedExtension.not_zeroDimensionalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-paracompact» (X : Type _) [TopologicalSpace X] :
    ((ParacompactSpace (TopologyByExample.ClosedExtension X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (ParacompactSpace (TopologyByExample.ClosedExtension X))) :=
  ⟨TopologyByExample.ClosedExtension.paracompactSpace_iff.1, TopologyByExample.ClosedExtension.paracompactSpace_iff.2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-path-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension X))) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-scattered» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.ScatteredSpace X) :=
  TopologyByExample.ClosedExtension.scatteredSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-second-countable» (X : Type _) [TopologicalSpace X] :
    (SecondCountableTopology (TopologyByExample.ClosedExtension X)) ↔ (SecondCountableTopology X) :=
  TopologyByExample.ClosedExtension.secondCountableTopology_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-separable» (X : Type _) [TopologicalSpace X] :
    ((TopologicalSpace.SeparableSpace (TopologyByExample.ClosedExtension X))) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-sequentially-compact» (X : Type _) [TopologicalSpace X] :
    (SeqCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (SeqCompactSpace X) :=
  TopologyByExample.ClosedExtension.seqCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-sigma-compact» (X : Type _) [TopologicalSpace X] :
    (SigmaCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (SigmaCompactSpace X) :=
  TopologyByExample.ClosedExtension.sigmaCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-sigma-locally-finite-base» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.ClosedExtension X)) → (SecondCountableTopology X)) ∧ ((SecondCountableTopology X) → (TopologyByExample.SigmaLocallyFiniteBase (TopologyByExample.ClosedExtension X))) :=
  ⟨TopologyByExample.ClosedExtension.sigmaLocallyFiniteBase_iff.1, TopologyByExample.ClosedExtension.sigmaLocallyFiniteBase_iff.2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-t0» (X : Type _) [TopologicalSpace X] :
    (T0Space (TopologyByExample.ClosedExtension X)) ↔ (T0Space X) :=
  TopologyByExample.ClosedExtension.t0Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-ultraconnected» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension X)) ↔ (TopologyByExample.UltraconnectedSpace X) :=
  TopologyByExample.ClosedExtension.ultraconnectedSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.closed-extension-weakly-locally-compact» (X : Type _) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace (TopologyByExample.ClosedExtension X)) ↔ (WeaklyLocallyCompactSpace X) :=
  TopologyByExample.ClosedExtension.weaklyLocallyCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.coherent-totally-disconnected-implies-unique-sequential-limits» (X : Type _) [TopologicalSpace X] [TopologyByExample.CoherentSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
  TopologyByExample.CoherentTotallyDisconnected.uniqueSequentialLimitsSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-countable-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] [Countable X] :
    SeqCompactSpace X :=
  TopologyByExample.seqCompactSpace_of_compactSpace_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TotallyDisconnectedSpace X :=
  TopologyByExample.PolishSpaces.compact_embeddableInRealLine_cdh_totallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X : Type _) [TopologicalSpace X] [CompactSpace X] [FirstCountableTopology X] [T1Space X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
  TopologyByExample.OpenProblemTheorems.gryzlov_compact_firstCountable_t1_card_le_continuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-hausdorff-countable-network-second-countable» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.CountableNetwork X] :
    SecondCountableTopology X :=
  TopologyByExample.Cardinals.Standard.secondCountable_of_compact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-hausdorff-implies-realcompact» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.RealcompactSpace X :=
  TopologyByExample.RealcompactSpace.of_compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-countably-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-k-omega-1-space» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    TopologyByExample.CompactTests.KOmega false X :=
  TopologyByExample.CompactTests.compact_omega

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-locally-relatively-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-paracompact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
  TopologyByExample.paracompactSpace_of_compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-sigma-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] [CompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [FirstCountableTopology X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
  TopologyByExample.CompactHausdorff.compact_linearlyOrderable_firstCountable_hereditarilyParacompact h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-metrizable-implies-dyadic» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.DyadicSpace X :=
  TopologyByExample.CompactHausdorff.compact_metrizable_dyadic

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] [TopologyByExample.UniquelyHomogeneousSpace X] :
    DiscreteTopology X :=
  TopologyByExample.HomeoGroups.compact_metrizable_uniquelyHomogeneous_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-normal-biconnected-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [CompactSpace X] [NormalSpace X] [TopologyByExample.BiconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  TopologyByExample.stronglyConnectedSpace_of_compactSpace_of_normalSpace_of_biconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-open-basis-implies-locally-compact» (X : Type _) [TopologicalSpace X] [PrespectralSpace X] :
    LocallyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-punctiform-implies-totally-disconnected» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.PunctiformSpace X] :
    TotallyDisconnectedSpace X :=
  TopologyByExample.compact_punctiform_totallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-radial-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.RadialSpace X] :
    SeqCompactSpace X :=
  TopologyByExample.CompactRadialSeqCompact.seqCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-scattered-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.ScatteredSpace X] :
    SeqCompactSpace X :=
  TopologyByExample.OpenProblemTheorems.seqCompactSpace_of_compact_scattered

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T0Space X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
  TopologyByExample.hasClosedPoint_of_compactSpace_t0Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-hereditarily-paracompact-implies-frechet-urysohn» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    FrechetUrysohnSpace X :=
  TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.HomeoGroups.compact_t2_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-implies-connected-quasicomponents» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.ConnectedQuasicomponents X :=
  TopologyByExample.ConnectedQuasicomponents.of_compact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-implies-normal» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] [FirstCountableTopology X] :
    Countable X :=
  TopologyByExample.CompactHausdorff.compact_t2_scattered_firstCountable_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] :
    SeqCompactSpace X :=
  TopologyByExample.seqCompactSpace_of_compactSpace_of_ultraconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X : Type _) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] :
    ContractibleSpace X :=
  TopologyByExample.SpecializationContractions.compact_ultraconnected_contractible

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X : Type _) [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] (h5 : ¬(TopologyByExample.HasIsolatedPoint X)) [Nonempty X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
  TopologyByExample.PolishSpaces.compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous h5

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.complete-linearly-orderable-implies-compact» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :
    CompactSpace X :=
  TopologyByExample.compactSpace_of_exists_completeLinearOrder h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  TopologyByExample.exists_linearOrder_of_exists_completeLinearOrder h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-metrizable-implies-baire» (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    BaireSpace X :=
  TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologyByExample.DieudonneCompleteSpace X :=
  TopologyByExample.dieudonneComplete_of_completelyMetrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-metrizable-implies-metrizable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
  TopologyByExample.metrizableSpace_of_isCompletelyMetrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X] :
    LocallyPathConnectedSpace X :=
  TopologyByExample.locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
  TopologyByExample.HarvestedImplications.cdh_of_completelyMetrizable_stronglyLocallyHomogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-metrizable-ultraparacompact-implies-totally-disconnected» (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TotallyDisconnectedSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T503 _ _ inferInstance hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-normal-connected-scattered-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [CompletelyNormalSpace X] [PreconnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  TopologyByExample.stronglyConnectedSpace_of_completelyNormalSpace_preconnectedSpace_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-normal-d-space-implies-sober» (X : Type _) [TopologicalSpace X] [CompletelyNormalSpace X] [TopologyByExample.DSpace X] :
    TopologyByExample.SoberSpace X :=
  TopologyByExample.CompletelyNormalDSpaceSober.soberSpace_of_completelyNormal_dSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-normal-implies-coherent» (X : Type _) [TopologicalSpace X] [CompletelyNormalSpace X] :
    TopologyByExample.CoherentSpace X :=
  TopologyByExample.CompletelyNormalSpace.coherentSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-normal-implies-normal» (X : Type _) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-implies-regular» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-k-omega-1-space-implies-shrinking» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.ShrinkingSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T121 _ _ inferInstance h2 hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-pseudocompact-implies-baire» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.PseudocompactSpace X] :
    BaireSpace X :=
  TopologyByExample.PseudocompactSpace.baireSpace_of_completelyRegular

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-strongly-zero-dimensional-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.zeroDimensional_of_completelyRegular_strong

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.completely-regular-t0-lindelof-implies-realcompact» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] [LindelofSpace X] :
    TopologyByExample.RealcompactSpace X :=
  TopologyByExample.realcompactSpace_of_lindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.conditions-imply-normal-hausdorff» (X : Type _) [TopologicalSpace X] [NormalSpace X] [T2Space X] :
    NormalSpace X ∧ T2Space X :=
  TopologyByExample.PropertyCombinations.NormalHausdorff.intro

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.conditions-imply-perfectly-normal-t1» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] [T1Space X] :
    PerfectlyNormalSpace X ∧ T1Space X :=
  TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.conditions-imply-polish» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
  TopologyByExample.PropertyCombinations.Polish.intro

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-complete-linearly-orderable-implies-fixed-point-property» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :
    TopologyByExample.FixedPointProperty X :=
  TopologyByExample.fixedPointProperty_of_connected_completeLinearlyOrderable h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-countable-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [Countable X] :
    TopologyByExample.StronglyConnectedSpace X :=
  TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-embeddable-in-real-line-implies-locally-connected» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    LocallyConnectedSpace X :=
  TopologyByExample.PolishSpaces.connected_embeddableInRealLine_locallyConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-implies-open-components» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
  TopologyByExample.LocalHomotopy.components_of_connected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [LocallyCompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    SigmaCompactSpace X :=
  TopologyByExample.connected_locallyCompact_metrizable_sigmaCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-locally-connected-scattered-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [LocallyConnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  TopologyByExample.stronglyConnectedSpace_of_preconnectedSpace_locallyConnectedSpace_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-locally-path-connected-implies-path-connected» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
  TopologyByExample.pathPreconnectedSpace_of_locallyPathConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [T1Space X] [TopologyByExample.HasIsolatedPoint X] :
    Subsingleton X :=
  TopologyByExample.PolishSpaces.connected_t1_hasIsolatedPoint_subsingleton

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-t2-punctiform-not-nlc-implies-subsingleton» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [T2Space X] [TopologyByExample.PunctiformSpace X] (h4 : ¬(TopologyByExample.NowhereLocallyCompactSpace X)) :
    Subsingleton X :=
  TopologyByExample.PolishSpaces.connected_t2_punctiform_not_nowhereLocallyCompact_subsingleton h4

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-totally-disconnected-implies-discrete» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    Subsingleton X :=
  subsingleton_of_preconnected_totallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-ultranormal-implies-ultraconnected» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
  TopologyByExample.ultraconnected_of_connected_ultranormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [ZeroDimensionalSpace X] :
    IndiscreteTopology X :=
  TopologyByExample.indiscreteTopology_of_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
  TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] [T2Space X] :
    ¬(SeqCompactSpace X) :=
  TopologyByExample.CompactHausdorff.containsBetaNat_t2_not_seqCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.contractible-implies-path-connected» (X : Type _) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
  TopologyByExample.PolishSpaces.contractible_pathPreconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.contractible-implies-weakly-contractible» (X : Type _) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.LocalHomotopy.WeakContractible (X) :=
  TopologyByExample.LocalHomotopy.weakContractible_of_contractible

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.core-compact-lindelof-implies-sigma-relatively-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CoreCompactSpace X] [LindelofSpace X] :
    TopologyByExample.CoverGames.SigmaRelative X :=
  TopologyByExample.SatE.coreCompact_lindelof_sigmaRelative

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.core-compact-shrinking-implies-locally-relatively-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.ShrinkingSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
  TopologyByExample.SatQ.locallyRelativelyCompact_of_shrinking

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-implies-proximal» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.ProximalSpace X :=
  TopologyByExample.PointGames.corson_proximal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.corson-compact-ultraparacompact-implies-totally-separated» (X : Type _) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T308 _ _ inferInstance hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-arc-connected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_countable_of_injectivelyPathConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-chain-condition-discrete-implies-countable» (X : Type _) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [DiscreteTopology X] :
    Countable X :=
  TopologyByExample.countable_of_ccc_of_discreteTopology h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-chain-condition-sigma-locally-finite-base-implies-second-countable» (X : Type _) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
  TopologyByExample.secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-coherent-core-compact-d-space-implies-compact-open-basis» (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.CoherentSpace X] [TopologyByExample.CoreCompactSpace X] [TopologyByExample.DSpace X] :
    PrespectralSpace X :=
  TopologyByExample.CountableCoherentCore.prespectralSpace_of_dSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [Countable X] [CompletelyRegularSpace X] :
    ZeroDimensionalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-first-countable-implies-second-countable» (X : Type _) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] :
    SecondCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-cardinality-less-than-c» (X : Type _) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
  TopologyByExample.countable_cardinalityLessThanContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-countable-dimensional» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CountableDimensionalSpace X :=
  TopologyByExample.countableDimensionalSpace_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-countable-network» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CountableNetwork X :=
  TopologyByExample.CountableNetwork.of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-hereditarily-lindelof» (X : Type _) [TopologicalSpace X] [Countable X] :
    HereditarilyLindelofSpace X :=
  TopologyByExample.hereditarilyLindelofSpace_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-lindelof» (X : Type _) [TopologicalSpace X] [Countable X] :
    LindelofSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-markov-rothberger» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CoverGames.Wins .point .one .current X :=
  TopologyByExample.CoverGames.markov_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-separable» (X : Type _) [TopologicalSpace X] [Countable X] :
    TopologicalSpace.SeparableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-implies-sigma-compact» (X : Type _) [TopologicalSpace X] [Countable X] :
    SigmaCompactSpace X :=
  TopologyByExample.sigmaCompactSpace_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-locally-compact-t2-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [Countable X] [LocallyCompactSpace X] [T2Space X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.zeroDimensionalSpace_of_countable_of_locallyCompact_of_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-compact» (X : Type _) [TopologicalSpace X] :
    (CompactSpace (ℕ → X)) ↔ (CompactSpace X) :=
  TopologyByExample.compactSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-completely-normal» (X : Type _) [TopologicalSpace X] :
    ((CompletelyNormalSpace (ℕ → X)) → (CompletelyNormalSpace X)) :=
  fun _ ↦ TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_pi_nat

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-completely-regular» (X : Type _) [TopologicalSpace X] :
    (CompletelyRegularSpace (ℕ → X)) ↔ (CompletelyRegularSpace X) :=
  TopologyByExample.completelyRegularSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-connected» (X : Type _) [TopologicalSpace X] :
    (PreconnectedSpace (ℕ → X)) ↔ (PreconnectedSpace X) :=
  TopologyByExample.preconnectedSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-countably-compact» (X : Type _) [TopologicalSpace X] :
    ((CountablyCompactSpace (ℕ → X)) → (CountablyCompactSpace X)) :=
  fun _ ↦ TopologyByExample.countablyCompactSpace_of_countablyCompactSpace_pi_nat

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-discrete» (X : Type _) [TopologicalSpace X] :
    ((DiscreteTopology (ℕ → X)) → (Subsingleton X)) ∧ ((Subsingleton X) → (DiscreteTopology (ℕ → X))) :=
  ⟨TopologyByExample.discreteTopology_pi_nat_iff.1, TopologyByExample.discreteTopology_pi_nat_iff.2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-extremally-disconnected» (X : Type _) [TopologicalSpace X] :
    ((ExtremallyDisconnected (ℕ → X)) → (PreirreducibleSpace X)) ∧ ((PreirreducibleSpace X) → (ExtremallyDisconnected (ℕ → X))) :=
  ⟨TopologyByExample.extremallyDisconnected_countablePower_iff.mp, TopologyByExample.extremallyDisconnected_countablePower_iff.mpr⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-first-countable» (X : Type _) [TopologicalSpace X] :
    (FirstCountableTopology (ℕ → X)) ↔ (FirstCountableTopology X) :=
  TopologyByExample.firstCountableTopology_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-has-closed-point» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.HasClosedPoint (ℕ → X)) ↔ (TopologyByExample.HasClosedPoint X) :=
  TopologyByExample.GapTransfers.hasClosedPoint_power_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-hereditarily-connected-reflects» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HereditarilyConnectedSpace (ℕ → X)) → (TopologyByExample.HereditarilyConnectedSpace X)) :=
  fun h ↦ (let _ := h; TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_power)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-hyperconnected» (X : Type _) [TopologicalSpace X] :
    (PreirreducibleSpace (ℕ → X)) ↔ (PreirreducibleSpace X) :=
  TopologyByExample.preirreducibleSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-lindelof» (X : Type _) [TopologicalSpace X] :
    ((LindelofSpace (ℕ → X)) → (LindelofSpace X)) :=
  fun _ ↦ TopologyByExample.lindelofSpace_of_lindelofSpace_pi_nat

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-locally-connected» (X : Type _) [TopologicalSpace X] :
    ((LocallyConnectedSpace (ℕ → X)) → (LocallyConnectedSpace X)) ∧ ((LocallyConnectedSpace (ℕ → X)) → (PreconnectedSpace X)) ∧ ((LocallyConnectedSpace X) → (PreconnectedSpace X) → (LocallyConnectedSpace (ℕ → X))) :=
  ⟨fun h ↦ (TopologyByExample.locallyConnectedSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyConnectedSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyConnectedSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-locally-path-connected» (X : Type _) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (ℕ → X)) → (LocallyPathConnectedSpace X)) ∧ ((LocallyPathConnectedSpace (ℕ → X)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((LocallyPathConnectedSpace X) → (TopologyByExample.PathPreconnectedSpace X) → (LocallyPathConnectedSpace (ℕ → X))) :=
  ⟨fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).1, fun h ↦ (TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.locallyPathConnectedSpace_pi_nat_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-metrizable» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace (ℕ → X)) ↔ (TopologicalSpace.MetrizableSpace X) :=
  TopologyByExample.metrizableSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-normal» (X : Type _) [TopologicalSpace X] :
    ((NormalSpace (ℕ → X)) → (NormalSpace X)) :=
  fun _ ↦ TopologyByExample.normalSpace_of_normalSpace_pi_nat

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-path-connected» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.PathPreconnectedSpace (ℕ → X)) ↔ (TopologyByExample.PathPreconnectedSpace X) :=
  TopologyByExample.pathPreconnectedSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-perfectly-normal» (X : Type _) [TopologicalSpace X] :
    ((PerfectlyNormalSpace (ℕ → X)) → (PerfectlyNormalSpace X)) :=
  fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_pi_nat

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-regular» (X : Type _) [TopologicalSpace X] :
    (RegularSpace (ℕ → X)) ↔ (RegularSpace X) :=
  TopologyByExample.regularSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-second-countable» (X : Type _) [TopologicalSpace X] :
    (SecondCountableTopology (ℕ → X)) ↔ (SecondCountableTopology X) :=
  TopologyByExample.secondCountableTopology_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-separable» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (ℕ → X)) ↔ (TopologicalSpace.SeparableSpace X) :=
  TopologyByExample.separableSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-sequentially-compact» (X : Type _) [TopologicalSpace X] :
    (SeqCompactSpace (ℕ → X)) ↔ (SeqCompactSpace X) :=
  TopologyByExample.seqCompactSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-sigma-compact» (X : Type _) [TopologicalSpace X] :
    ((SigmaCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (SigmaCompactSpace (ℕ → X))) :=
  ⟨TopologyByExample.sigmaCompactSpace_pi_nat_iff.1, TopologyByExample.sigmaCompactSpace_pi_nat_iff.2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-sigma-locally-finite-base» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteBase (ℕ → X)) ↔ (TopologyByExample.SigmaLocallyFiniteBase X) :=
  TopologyByExample.CorePowerTransfers.sigmaLocallyFiniteBase_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-sober» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.SoberSpace (ℕ → X)) ↔ (TopologyByExample.SoberSpace X) :=
  TopologyByExample.soberSpace_countablePower_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-strongly-connected» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.StronglyConnectedSpace (ℕ → X)) ↔ (TopologyByExample.StronglyConnectedSpace X) :=
  TopologyByExample.stronglyConnectedSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-t0» (X : Type _) [TopologicalSpace X] :
    (T0Space (ℕ → X)) ↔ (T0Space X) :=
  TopologyByExample.t0Space_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-t1» (X : Type _) [TopologicalSpace X] :
    (T1Space (ℕ → X)) ↔ (T1Space X) :=
  TopologyByExample.t1Space_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-t2» (X : Type _) [TopologicalSpace X] :
    (T2Space (ℕ → X)) ↔ (T2Space X) :=
  TopologyByExample.t2Space_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-totally-disconnected» (X : Type _) [TopologicalSpace X] :
    (TotallyDisconnectedSpace (ℕ → X)) ↔ (TotallyDisconnectedSpace X) :=
  TopologyByExample.totallyDisconnectedSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-totally-path-disconnected» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.TotallyPathDisconnectedSpace (ℕ → X)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  TopologyByExample.totallyPathDisconnectedSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-totally-separated» (X : Type _) [TopologicalSpace X] :
    (TotallySeparatedSpace (ℕ → X)) ↔ (TotallySeparatedSpace X) :=
  TopologyByExample.totallySeparatedSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-ultraconnected» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace (ℕ → X)) ↔ (TopologyByExample.UltraconnectedSpace X) :=
  TopologyByExample.ultraconnectedSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-urysohn» (X : Type _) [TopologicalSpace X] :
    (T25Space (ℕ → X)) ↔ (T25Space X) :=
  TopologyByExample.t25Space_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-weakly-locally-compact» (X : Type _) [TopologicalSpace X] :
    ((WeaklyLocallyCompactSpace (ℕ → X)) → (CompactSpace X)) ∧ ((CompactSpace X) → (WeaklyLocallyCompactSpace (ℕ → X))) :=
  ⟨TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff.1, TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff.2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-power-zero-dimensional» (X : Type _) [TopologicalSpace X] :
    (ZeroDimensionalSpace (ℕ → X)) ↔ (ZeroDimensionalSpace X) :=
  TopologyByExample.zeroDimensionalSpace_pi_nat_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-sets-closed-implies-sequentially-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r6_1 _ _ inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-sets-closed-not-has-closed-point-implies-lc-one» (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] (h2 : ¬(TopologyByExample.HasClosedPoint X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T697 _ _ inferInstance h2 hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-spread-implies-countable-chain-condition» (X : Type _) [TopologicalSpace X] [TopologyByExample.CountableSpread X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.ccc_of_countableSpread

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-t1-implies-metacompact» (X : Type _) [TopologicalSpace X] [Countable X] [T1Space X] :
    TopologyByExample.MetacompactSpace X :=
  TopologyByExample.metacompactSpace_of_countable_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-t1-implies-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [Countable X] [T1Space X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [Countable X] [T1Space X] [NormalSpace X] :
    PerfectlyNormalSpace X :=
  TopologyByExample.perfectlyNormalSpace_of_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-well-filtered-locally-compact-implies-first-countable» (X : Type _) [TopologicalSpace X] [Countable X] [TopologyByExample.WellFilteredSpace X] [LocallyCompactSpace X] :
    FirstCountableTopology X :=
  TopologyByExample.OpenProblemTheorems.firstCountableTopology_of_countable_wellFiltered_locallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countable-zero-dimensional-implies-ultranormal» (X : Type _) [TopologicalSpace X] [Countable X] [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T786 _ _ inferInstance hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-dieudonne-complete-implies-compact» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.DieudonneCompleteSpace X] :
    CompactSpace X :=
  TopologyByExample.SatV2.compactSpace_of_countablyCompact_dieudonneComplete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-fully-t4-implies-compact» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.FullyT4Space X] :
    CompactSpace X :=
  TopologyByExample.compactSpace_of_countablyCompactSpace_of_fullyT4Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-implies-limit-point-compact» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  TopologyByExample.limitPointCompact_of_countablyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-implies-pseudocompact» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.PseudocompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
  TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-radial-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.RadialSpace X] :
    SeqCompactSpace X :=
  TopologyByExample.seqCompactSpace_of_countablyCompactSpace_of_radialSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-compact-regular-implies-baire» (X : Type _) [TopologicalSpace X] [CountablyCompactSpace X] [RegularSpace X] :
    BaireSpace X :=
  TopologyByExample.baireSpace_of_countablyCompactSpace_of_regularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] [PreirreducibleSpace X] :
    CountablyCompactSpace X :=
  TopologyByExample.countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-paracompact-implies-countably-metacompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.countably-paracompact-submetrizable-implies-regular» (X : Type _) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] [TopologyByExample.SubmetrizableSpace X] :
    RegularSpace X :=
  TopologyByExample.regularSpace_of_countablyParacompactSpace_of_submetrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cut-point-space-implies-has-closed-point» (X : Type _) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    TopologyByExample.HasClosedPoint X :=
  TopologyByExample.CutPointSpace.closedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cut-point-space-implies-not-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    ¬(CompactSpace X) :=
  TopologyByExample.CutPointSpace.not_compact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cut-point-space-implies-not-hyperconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    ¬(PreirreducibleSpace X) :=
  TopologyByExample.CutPointSpace.not_preirreducible

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cut-point-space-implies-t0» (X : Type _) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    T0Space X :=
  TopologyByExample.ForbiddenTriples.t0Space_of_cutPointSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-compact-implies-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    LocallyCompactSpace X :=
  TopologyByExample.CWComplexes.cw_compact_locallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-compact-implies-separable» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] :
    TopologicalSpace.SeparableSpace X :=
  TopologyByExample.CWComplexes.cw_compact_separable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-implies-locally-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.CWComplexes.cw_locallyConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    LocallyPathConnectedSpace X :=
  TopologyByExample.CWComplexes.cw_locallyPathConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-implies-paracompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    ParacompactSpace X :=
  TopologyByExample.CWComplexes.cw_paracompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    PerfectlyNormalSpace X :=
  TopologyByExample.CWComplexes.cw_perfectlyNormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-implies-sequential» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    SequentialSpace X :=
  TopologyByExample.CWComplexes.cw_sequential

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-implies-submetrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
  TopologyByExample.cw_submetrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-implies-t2» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    T2Space X :=
  TopologyByExample.CWComplexes.cw_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.cw-complex-ultraparacompact-implies-homogeneous» (X : Type _) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.HomogeneousSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T596 _ _ inferInstance hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.d-space-implies-t0» (X : Type _) [TopologicalSpace X] [TopologyByExample.DSpace X] :
    T0Space X :=
  TopologyByExample.t0Space_of_dSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dieudonne-complete-implies-completely-regular» (X : Type _) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] :
    CompletelyRegularSpace X :=
  TopologyByExample.completelyRegular_of_dieudonneComplete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dieudonne-complete-pseudocompact-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    CompactSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f9_1 _ _ inferInstance inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X : Type _) [TopologicalSpace X] [TopologyByExample.DimAtMostOneSpace X] :
    TopologyByExample.FiniteDimensionalSpace X :=
  TopologyByExample.PolishSpaces.dimAtMostOne_finiteDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-compact-implies-finite» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [CompactSpace X] :
    Finite X :=
  finite_of_compact_of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-connected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [PreconnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_discreteTopology_of_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-countable-extent-implies-countable» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    Countable X :=
  TopologyByExample.countable_of_countableExtent h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [Finite X] :
    TopologyByExample.HasCofiniteTopology X :=
  TopologyByExample.HasCofiniteTopology.of_finite_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.HomeoGroups.discrete_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-countable-dense-homogeneous» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
  TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-door» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.DoorSpace X :=
  TopologyByExample.DoorSpace.of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-extremally-disconnected» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    ExtremallyDisconnected X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X :=
  TopologyByExample.finiteCantorBendixsonRankSpace_of_discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-fully-t4» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.FullyT4Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-linearly-orderable» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  TopologyByExample.discrete_linearlyOrderable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-locally-arc-connected» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-locally-connected» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    LocallyConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-locally-finite» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocallyFiniteSpace X :=
  TopologyByExample.LocallyFiniteSpace.of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-metrizable» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.MetrizableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-p-space» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.PSpace X :=
  TopologyByExample.DiscreteTopology.pSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-scattered» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.ScatteredSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-sigma-locally-finite-base» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-strongly-2-homogeneous» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.StronglyTwoHomogeneousSpace X :=
  TopologyByExample.HomeoGroups.discrete_stronglyTwoHomogeneous

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-toronto» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.TorontoSpace X :=
  TopologyByExample.TorontoSpace.of_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-van-douwen-d-space» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.VanDouwenDSpace (X) :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_4 _ _ inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    WeaklyLocallyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] :
    ZeroDimensionalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-indiscrete-implies-subsingleton» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [IndiscreteTopology X] :
    Subsingleton X :=
  subsingleton_iff_discrete_and_indiscrete.2 ⟨inferInstance, inferInstance⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.discrete-nonempty-implies-admits-topological-group-structure» (X : Type _) [TopologicalSpace X] [DiscreteTopology X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
  TopologyByExample.discrete_nonempty_admitsTopologicalGroupStructure

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dispersion-point-at-least-three-implies-has-cut-point» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : 3 ≤ Cardinal.mk X) :
    TopologyByExample.HasCutPoint X :=
  TopologyByExample.HasDispersionPoint.hasCutPoint h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dispersion-point-implies-biconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.BiconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.HasCountableDispersionSet X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] [LocallyConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
  TopologyByExample.pathConnectedSpace_of_hasDispersionPoint_locallyConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dispersion-point-locally-connected-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] [LocallyConnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  TopologyByExample.stronglyConnectedSpace_of_hasDispersionPoint_locallyConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.door-implies-has-closed-point» (X : Type _) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
  TopologyByExample.DoorSpace.hasClosedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dyadic-implies-ccc» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.CompactHausdorff.dyadic_ccc

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dyadic-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    CompactSpace X :=
  TopologyByExample.CompactHausdorff.dyadic_compact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.dyadic-implies-t2» (X : Type _) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    T2Space X :=
  TopologyByExample.CompactHausdorff.dyadic_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] :
    SecondCountableTopology X :=
  TopologyByExample.EuclideanEmbeddable.second_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.embeddable-in-real-line-implies-go-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.GeneralizedOrderedSpace X :=
  TopologyByExample.go_of_real_embedding

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.HasCountableDispersionSet X :=
  TopologyByExample.PolishSpaces.embeddableInRealLine_hasCountableDispersionSet

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.embeddable-in-real-line-implies-metrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologicalSpace.MetrizableSpace X :=
  TopologyByExample.embeddableInRealLine_metrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.embeddable-in-real-line-implies-second-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    SecondCountableTopology X :=
  TopologyByExample.embeddableInRealLine_secondCountable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] (h2 : ¬(TopologyByExample.PunctiformSpace X)) :
    ¬(TopologyByExample.RigidSpace X) :=
  TopologyByExample.PolishSpaces.embeddableInRealLine_not_punctiform_not_rigid h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.embeds-in-w-group-implies-completely-regular» (X : Type _) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] :
    CompletelyRegularSpace X :=
  TopologyByExample.EmbedsInWGroup.completelyRegular

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.extremally-disconnected-connected-implies-hyperconnected» (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [PreconnectedSpace X] :
    PreirreducibleSpace X :=
  TopologyByExample.preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.extremally-disconnected-implies-basically-disconnected» (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
  TopologyByExample.extremallyDisconnected_basicallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.extremally-disconnected-semiregular-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [TopologyByExample.SemiregularSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.zeroDimensionalSpace_of_extremallyDisconnected_of_semiregularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
  TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.extremally-disconnected-t2-implies-totally-separated» (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] :
    TotallySeparatedSpace X :=
  TopologyByExample.ExtremallyDisconnected.totallySeparatedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.extremally-disconnected-weakly-infinite-dimensional-implies-ultranormal» (X : Type _) [TopologicalSpace X] [ExtremallyDisconnected X] [TopologyByExample.WeaklyInfiniteDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T110 _ _ inferInstance hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X : Type _) [TopologicalSpace X] [TopologyByExample.FSpace X] [CompactSpace X] [T2Space X] (h4 : ¬(Finite X)) :
    TopologyByExample.ContainsBetaNat X :=
  TopologyByExample.CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat h4

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.f-space-path-connected-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.FSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  TopologyByExample.SatH.stronglyConnected_of_fSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.f-space-perfectly-normal-t1-implies-has-countable-dispersion-set» (X : Type _) [TopologicalSpace X] [TopologyByExample.FSpace X] (h2 : PerfectlyNormalSpace X ∧ T1Space X) :
    TopologyByExample.HasCountableDispersionSet X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T326 _ _ inferInstance hn h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-alexandrov» (X : Type _) [TopologicalSpace X] [Finite X] :
    AlexandrovDiscrete X :=
  Finite.toAlexandrovDiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-anticompact» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.AnticompactSpace X :=
  TopologyByExample.AnticompactSpace.of_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-compact» (X : Type _) [TopologicalSpace X] [Finite X] :
    CompactSpace X :=
  Finite.compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.finite_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-countable» (X : Type _) [TopologicalSpace X] [Finite X] :
    Countable X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-countable-endomorphisms» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.CountableEndomorphisms X :=
  TopologyByExample.countableEndomorphisms_of_finite

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-f-space» (X : Type _) [TopologicalSpace X] [Finite X] :
    TopologyByExample.FSpace X :=
  TopologyByExample.finite_fSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X : Type _) [TopologicalSpace X] [Finite X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
  TopologyByExample.CompactHausdorff.finite_not_hasNontrivialConvergentSequence

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-implies-second-countable» (X : Type _) [TopologicalSpace X] [Finite X] :
    SecondCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finite-t0-implies-finite-cantor-bendixson-rank» (X : Type _) [TopologicalSpace X] [Finite X] [T0Space X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X :=
  TopologyByExample.finiteCantorBendixsonRankSpace_of_finite_of_t0Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.finitely-many-open-sets-implies-alexandrov» (X : Type _) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    AlexandrovDiscrete X :=
  TopologyByExample.FiniteOpens.alexandrovDiscrete h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-implies-countable-pi-character» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.CountablePiCharacter X :=
  TopologyByExample.CountablePiCharacter.of_first

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-implies-frechet-urysohn» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] :
    FrechetUrysohnSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-locally-connected-t1-biconnected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [LocallyConnectedSpace X] [T1Space X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_firstCountable_locallyConnected_t1_biconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-alexandrov» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
  TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-t1-implies-gdelta-points» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
  TopologyByExample.gdeltaPoints_of_firstCountable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [T2Space X] [CountablyCompactSpace X] :
    RegularSpace X :=
  TopologyByExample.regularSpace_of_firstCountableTopology_of_countablyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X : Type _) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    T2Space X :=
  TopologyByExample.t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] [TopologyByExample.EmbeddableInRealLine X] :
    CompactSpace X :=
  TopologyByExample.PolishSpaces.fixedPointProperty_embeddableInRealLine_compact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.fixed-point-property-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    PreconnectedSpace X :=
  TopologyByExample.PolishSpaces.fixedPointProperty_preconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.fixed-point-property-implies-has-closed-point» (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    TopologyByExample.HasClosedPoint X :=
  TopologyByExample.FixedPointProperty.hasClosedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.fixed-point-property-implies-hfpp» (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
  TopologyByExample.HomeoGroups.fixedPointProperty_hfpp

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.fixed-point-property-implies-t0» (X : Type _) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    T0Space X :=
  TopologyByExample.fixedPointProperty_t0Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.frechet-urysohn-implies-radial» (X : Type _) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
  TopologyByExample.CompactHausdorff.frechetUrysohn_radial

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.frechet-urysohn-implies-sequential» (X : Type _) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.fully-t4-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    TopologyByExample.CountablyParacompactSpace X :=
  TopologyByExample.FullyT4Space.countablyParacompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.fully-t4-implies-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    NormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.functionally-hausdorff-cardinality-less-than-c-implies-totally-separated» (X : Type _) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TotallySeparatedSpace X :=
  TopologyByExample.totallySeparatedSpace_of_mk_lt_continuum h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.functionally-hausdorff-implies-urysohn» (X : Type _) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.functionally-hausdorff-second-countable-implies-submetrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] [SecondCountableTopology X] :
    TopologyByExample.SubmetrizableSpace X :=
  TopologyByExample.submetrizableSpace_of_secondCountableTopology_of_functionallyHausdorffSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X : Type _) [TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) :
    ∀ x : X, IsGδ ({x} : Set X) :=
  TopologyByExample.gdeltaPoints_of_gdeltaDiagonal h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.gdelta-points-implies-t1» (X : Type _) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) :
    T1Space X :=
  TopologyByExample.t1Space_of_gdeltaPoints h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.gdelta-space-k-omega-1-space-implies-countable-spread» (X : Type _) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] (h2 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CountableSpread X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T122 _ _ hn inferInstance h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.go-space-implies-countably-metacompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
  TopologyByExample.countablyMetacompact_go

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.has-cofinite-topology-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    T1Space X :=
  TopologyByExample.HasCofiniteTopology.t1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.has-cut-point-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] :
    PreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.has-cut-point-pseudometrizable-implies-not-f-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] [TopologicalSpace.PseudoMetrizableSpace X] :
    ¬(TopologyByExample.FSpace X) :=
  (fun hn ↦ @TopologyByExample.ForbiddenTriples.T223 _ _ hn inferInstance inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.has-focal-point-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    CompactSpace X :=
  TopologyByExample.HasFocalPoint.compact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X : Type _) [TopologicalSpace X] [T2Space X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
  TopologyByExample.locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X : Type _) [TopologicalSpace X] [T2Space X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
  TopologyByExample.injectivelyPathConnectedSpace_of_t2_pathPreconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hemicompact-zero-dimensional-implies-ultranormal» (X : Type _) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T298 _ _ inferInstance hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-connected-fully-t4-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] [TopologyByExample.FullyT4Space X] :
    CompactSpace X :=
  TopologyByExample.compactSpace_of_hereditarilyConnectedSpace_of_fullyT4Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-connected-implies-c-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.CSpace X :=
  TopologyByExample.HereditarilyConnectedSpace.cSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-connected-implies-completely-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    CompletelyNormalSpace X :=
  TopologyByExample.HereditarilyConnectedSpace.completelyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-connected-implies-hyperconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    PreirreducibleSpace X :=
  TopologyByExample.HereditarilyConnectedSpace.preirreducibleSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    LocallyPathConnectedSpace X :=
  TopologyByExample.HereditarilyConnectedSpace.locallyPathConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-connected-implies-no-cut-point» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    ¬(TopologyByExample.HasCutPoint X) :=
  TopologyByExample.HereditarilyConnectedSpace.not_hasCutPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-connected-implies-ultraconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
  TopologyByExample.HereditarilyConnectedSpace.ultraconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.countableChainCondition_of_hereditarilyLindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-lindelof-implies-countable-spread» (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    TopologyByExample.CountableSpread X :=
  TopologyByExample.countableSpread_of_hereditarilyLindelof

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-lindelof-implies-lindelof» (X : Type _) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    LindelofSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) [NormalSpace X] [T1Space X] :
    PerfectlyNormalSpace X :=
  TopologyByExample.CompactHausdorff.hereditarilyParacompact_ccc_normal_t1_perfectlyNormal h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-paracompact-implies-paracompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    ParacompactSpace X :=
  TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [T2Space X] :
    CompletelyNormalSpace X :=
  TopologyByExample.CompactHausdorff.hereditarilyParacompact_t2_completelyNormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-has-closed-point-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasClosedPoint X] :
    T1Space X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s7_1 _ _ inferInstance inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.homogeneous-hfpp-implies-t0» (X : Type _) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    T0Space X :=
  TopologyByExample.HomeoGroups.t0_of_homogeneous_hfpp

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [CompletelyNormalSpace X] :
    TopologyByExample.HereditarilyConnectedSpace X :=
  TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-implies-countable-chain-condition» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.countableChainCondition_of_preirreducibleSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-implies-extremally-disconnected» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] :
    ExtremallyDisconnected X :=
  TopologyByExample.extremallyDisconnected_of_preirreducibleSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-isolated-point-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    LocallyPathConnectedSpace X :=
  TopologyByExample.locallyPathConnectedSpace_of_preirreducibleSpace_of_hasIsolatedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-locally-relatively-compact-implies-compact» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    CompactSpace X :=
  TopologyByExample.compactSpace_of_preirreducibleSpace_of_locallyRelativelyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-not-has-focal-point-has-closed-point-implies-not-pseudonormal» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] (h2 : ¬(TopologyByExample.HasFocalPoint X)) [TopologyByExample.HasClosedPoint X] :
    ¬(TopologyByExample.PseudonormalSpace X) :=
  TopologyByExample.PseudonormalSpace.not_of_hyperconnected h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-regular-implies-indiscrete» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [RegularSpace X] :
    IndiscreteTopology X :=
  TopologyByExample.indiscreteTopology_of_preirreducibleSpace_of_regularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-second-category-implies-baire» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] (h2 : ¬ IsMeagre (Set.univ : Set X)) :
    BaireSpace X :=
  TopologyByExample.baireSpace_of_preirreducible_not_meagre h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-t1-sober-implies-subsingleton» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [T1Space X] [TopologyByExample.SoberSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_hyperconnected_t1_sober

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.hyperconnected-t2-implies-subsingleton» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] [T2Space X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_preirreducibleSpace_of_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-connected» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    PreconnectedSpace X :=
  TopologyByExample.IndiscreteTopology.preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-compact» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    CompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-finitely-many-open-sets» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    Finite (TopologicalSpace.Opens X) :=
  TopologyByExample.FiniteOpens.of_indiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-hyperconnected» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    PreirreducibleSpace X :=
  TopologyByExample.preirreducibleSpace_of_indiscreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    LocallyPathConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-noetherian» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologicalSpace.NoetherianSpace X :=
  TopologyByExample.indiscrete_noetherianSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-partition-topology» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.PartitionTopologySpace X :=
  TopologyByExample.PartitionTopologySpace.of_indiscrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-path-connected» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.PathPreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-second-countable» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    SecondCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    SeqCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-ultraconnected» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.UltraconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    ZeroDimensionalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-arc-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.InjectivelyPathConnectedSpace X) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (TopologyByExample.InjectivelyPathConnectedSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.injectivelyPathConnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.injectivelyPathConnectedSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-compact» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (CompactSpace X) → (CompactSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (CompactSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (CompactSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.compactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.compactSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-completely-normal» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (CompletelyNormalSpace X) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (CompletelyNormalSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.completelyNormalSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.completelyNormalSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-completely-regular» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (CompletelyRegularSpace X) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (CompletelyRegularSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.completelyRegularSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.completelyRegularSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (PreconnectedSpace X) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (PreconnectedSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.preconnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.preconnectedSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-countably-compact» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (CountablyCompactSpace X) → (CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (CountablyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (CountablyCompactSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.countablyCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.countablyCompactSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.CountablyMetacompactSpace X) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (TopologyByExample.CountablyMetacompactSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.countablyMetacompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.countablyMetacompactSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-first-countable» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (FirstCountableTopology X) → (FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp X)) → (FirstCountableTopology X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.firstCountableTopology_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.firstCountableTopology_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-has-closed-point» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp X))) :=
  TopologyByExample.IndiscreteLoopBlowUp.hasClosedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-lindelof» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (LindelofSpace X) → (LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (LindelofSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (LindelofSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.lindelofSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.lindelofSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-locally-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (LocallyConnectedSpace X) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (LocallyConnectedSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.locallyConnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.locallyConnectedSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (LocallyPathConnectedSpace X) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (LocallyPathConnectedSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.locallyPathConnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.locallyPathConnectedSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-normal» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (NormalSpace X) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (NormalSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (NormalSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.normalSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.normalSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-not-hyperconnected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (PreirreducibleSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → False) :=
  fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_preirreducibleSpace h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → False) :=
  fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_locallyInjectivelyPathConnectedSpace h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → False) :=
  fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_stronglyConnectedSpace h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-not-t0» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (T0Space (TopologyByExample.IndiscreteLoopBlowUp X)) → False) :=
  fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_t0Space h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → False) :=
  fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_totallyPathDisconnectedSpace h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → False) :=
  fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.not_zeroDimensionalSpace h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-paracompact» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (ParacompactSpace X) → (ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (ParacompactSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.paracompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.paracompactSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-path-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (TopologyByExample.PathPreconnectedSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.pathPreconnectedSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.pathPreconnectedSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (PerfectlyNormalSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.perfectlyNormalSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.perfectlyNormalSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-regular» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (RegularSpace X) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (RegularSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (RegularSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.regularSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.regularSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-second-countable» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (SecondCountableTopology X) → (SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (SecondCountableTopology (TopologyByExample.IndiscreteLoopBlowUp X)) → (SecondCountableTopology X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.secondCountableTopology_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.secondCountableTopology_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-separable» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologicalSpace.SeparableSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (TopologicalSpace.SeparableSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.separableSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.separableSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-sequentially-compact» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (SeqCompactSpace X) → (SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (SeqCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (SeqCompactSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.seqCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.seqCompactSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-sigma-compact» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (SigmaCompactSpace X) → (SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (SigmaCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (SigmaCompactSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.sigmaCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.sigmaCompactSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (WeaklyLocallyCompactSpace X) → (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X))) ∧ ((TopologyByExample.HasClosedPoint X) → (WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp X)) → (WeaklyLocallyCompactSpace X)) :=
  ⟨fun hX h1 ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.weaklyLocallyCompactSpace_iff.mpr h1, fun hX h ↦ by let := hX; exact TopologyByExample.IndiscreteLoopBlowUp.weaklyLocallyCompactSpace_iff.mp h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-perfectly-normal» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] :
    PerfectlyNormalSpace X :=
  TopologyByExample.IndiscreteTopology.perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.indiscrete-t0-implies-subsingleton» (X : Type _) [TopologicalSpace X] [IndiscreteTopology X] [T0Space X] :
    Subsingleton X :=
  subsingleton_iff_indiscreteTopology.2 inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(TopologyByExample.CountablyParacompactSpace X) :=
  TopologyByExample.not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.jones-lemma-implies-not-normal» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(NormalSpace X) :=
  TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.k-omega-1-space-kc-square-implies-semiregular» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.KCSquare X] :
    TopologyByExample.SemiregularSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T054 _ _ h1 inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.k-omega-1-space-t2-implies-functionally-hausdorff» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [T2Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T310 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.k-omega-1-space-zero-dimensional-implies-subparacompact» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [ZeroDimensionalSpace X] :
    TopologyByExample.SubparacompactSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T073 _ _ h1 hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.kc-implies-unique-sequential-limits» (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
  TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.kc-implies-well-filtered» (X : Type _) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.wellFilteredSpace_of_kcSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lc-one-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) :
    LocallyPathConnectedSpace X :=
  TopologyByExample.LocalHomotopy.local_of_one h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lc-zero-dimensional-implies-locally-pseudometrizable» (X : Type _) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T296 _ _ h1 hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.limit-point-compact-implies-countable-extent» (X : Type _) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  TopologyByExample.countableExtent_of_limitPointCompact h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-countably-compact-implies-compact» (X : Type _) [TopologicalSpace X] [LindelofSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
  LindelofSpace.compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-countably-metacompact-implies-metacompact» (X : Type _) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
  TopologyByExample.metacompactSpace_of_lindelofSpace_of_countablyMetacompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X : Type _) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
  TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-implies-countable-extent» (X : Type _) [TopologicalSpace X] [LindelofSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  TopologyByExample.countableExtent_of_lindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-implies-weakly-lindelof» (X : Type _) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
  TopologyByExample.WeaklyLindelofSpace.of_lindelof

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-metrizable-implies-separable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [LindelofSpace X] :
    TopologicalSpace.SeparableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X : Type _) [TopologicalSpace X] [LindelofSpace X] [PerfectlyNormalSpace X] :
    HereditarilyLindelofSpace X :=
  TopologyByExample.hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X : Type _) [TopologicalSpace X] [LindelofSpace X] [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X :=
  TopologyByExample.sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-ccc-implies-first-countable» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    FirstCountableTopology X :=
  TopologyByExample.firstCountableTopology_of_linearlyOrderable_of_ccc h1 h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-connected-implies-locally-connected» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [PreconnectedSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.locallyConnectedSpace_of_exists_linearOrder h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-connected-separable-implies-second-countable» (X : Type _) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    SecondCountableTopology X :=
  TopologyByExample.secondCountableTopology_of_linearlyOrderable_of_preconnected_of_separable h3

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-implies-completely-normal» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    CompletelyNormalSpace X :=
  by obtain ⟨o, h⟩ := h1; exact @OrderTopology.completelyNormalSpace X o _ h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.CountablyParacompactSpace X :=
  by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.OrderTopology.countablyParacompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-implies-radial» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.RadialSpace X :=
  TopologyByExample.CompactHausdorff.linearlyOrderable_radial h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-implies-t2» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    T2Space X :=
  TopologyByExample.t2Space_of_exists_linearOrder h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-perfectly-normal-implies-first-countable» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X :=
  TopologyByExample.firstCountable_of_linearlyOrderable_perfectlyNormal h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.linearly-orderable-totally-disconnected-implies-totally-separated» (X : Type _) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TotallyDisconnectedSpace X] :
    TotallySeparatedSpace X :=
  by obtain ⟨o, h⟩ := h1; have : OrderTopology X := h; exact TopologyByExample.totallySeparatedSpace_of_orderTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    LocallyPathConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_cardinalityLessThanContinuum h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-arc-connected-zero-dimensional-implies-ultranormal» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T299 _ _ inferInstance hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-compact-implies-core-compact» (X : Type _) [TopologicalSpace X] [LocallyCompactSpace X] :
    TopologyByExample.CoreCompactSpace X :=
  TopologyByExample.coreCompactSpace_of_locallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-compact-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [LocallyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
  TopologyByExample.weaklyLocallyCompactSpace_of_locallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-completely-metrizable-totally-path-disconnected-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    DiscreteTopology X :=
  TopologyByExample.PolishSpaces.locallyConnected_completelyMetrizable_totallyPathDisconnected_discrete

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-embeddable-in-real-line-cdh-no-iso-implies-homogeneous» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.CountableDenseHomogeneousSpace X] (h4 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.HomogeneousSpace X :=
  TopologyByExample.PolishSpaces.locallyConnected_embeddableInRealLine_cdh_noIsolatedPoint_homogeneous h4

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-implies-open-components» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
  TopologyByExample.LocalHomotopy.components_of_local

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
  TopologyByExample.discreteTopology_of_locallyConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    AlexandrovDiscrete X :=
  TopologyByExample.alexandrovDiscrete_of_locallyConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-extremally-disconnected» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    ExtremallyDisconnected X :=
  TopologyByExample.LocalBaseBounds.extremallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    LocallyPathConnectedSpace X :=
  TopologyByExample.locallyPathConnectedSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    ParacompactSpace X :=
  TopologyByExample.paracompactSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    PerfectlyNormalSpace X :=
  TopologyByExample.perfectlyNormalSpace_of_locallyConnected_zeroDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-implies-sigma-locally-finite-base» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
  TopologyByExample.LocalBaseBounds.sigmaLocallyFiniteBase

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
  TopologyByExample.HarvestedImplications.secondCountable_of_locallyConnected_zeroDimensional_separable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-finite-implies-locally-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.LocallyCountableSpace X :=
  TopologyByExample.LocallyFiniteSpace.locally_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-half-line-implies-not-has-isolated-point» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    ¬(TopologyByExample.HasIsolatedPoint X) :=
  TopologyByExample.LocalModels.half_no_isolated h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-half-line-t2-implies-functionally-hausdorff» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) [T2Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T620 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-hausdorff-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    T1Space X :=
  TopologyByExample.LocallyHausdorffSpace.t1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-metrizable-implies-locally-hausdorff» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
  TopologyByExample.LocallyMetrizableSpace.locally_hausdorff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-metrizable-implies-locally-pseudometrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
  TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-metrizable-ultraparacompact-implies-urysohn» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] [TopologyByExample.UltraparacompactSpace X] :
    T25Space X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T157 _ _ inferInstance inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-one-euclidean-implies-locally-connected» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    LocallyConnectedSpace X :=
  TopologyByExample.locallyConnectedSpace_of_charts h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-one-euclidean-implies-locally-half-line» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) :=
  TopologyByExample.halfLineCharts_of_line h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-one-euclidean-second-countable-implies-sigma-compact» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) [SecondCountableTopology X] :
    SigmaCompactSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T478 _ _ h1 inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-orderable-implies-locally-hausdorff» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
  TopologyByExample.LocallyOrderableSpace.locally_hausdorff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-orderable-implies-radial» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] :
    TopologyByExample.RadialSpace X :=
  TopologyByExample.radial_local_order

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-path-connected-implies-locally-connected» (X : Type _) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    LocallyConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-path-connected-implies-open-path-components» (X : Type _) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
  TopologyByExample.LocalHomotopy.paths_of_local

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-pseudometrizable-implies-quasi-sober» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    QuasiSober X :=
  TopologyByExample.LocallyPseudoMetrizableSpace.quasiSober

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-pseudometrizable-implies-r0» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    R0Space X :=
  TopologyByExample.LocallyPseudoMetrizableSpace.r0

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-pseudometrizable-weakly-locally-compact-implies-baire» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    BaireSpace X :=
  TopologyByExample.SatK.baireSpace_of_locallyPseudoMetrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-relatively-compact-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.locally-relatively-compact-ultraconnected-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] [TopologyByExample.UltraconnectedSpace X] :
    CompactSpace X :=
  TopologyByExample.SizeThreeGapResolutions.compactSpace_of_locallyRelativelyCompact_ultraconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.markov-rothberger-implies-sigma-compact» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    SigmaCompactSpace X :=
  TopologyByExample.CoverGames.sigmaCompact_of_markovRothberger h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.markov-rothberger-implies-strategically-rothberger» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .point .one .history X :=
  TopologyByExample.CoverGames.Wins.strategic h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X : Type _) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  TopologyByExample.CompactHausdorff.mazurkiewicz_sierpinski_countable_compact_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metacompact-implies-countably-metacompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metacompact-implies-meta-lindelof» (X : Type _) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.MetaLindelofSpace X :=
  TopologyByExample.meta_of_metacompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-developable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.Develop.Developable X :=
  TopologyByExample.Develop.metric

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-first-countable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    FirstCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
  TopologyByExample.CompactHausdorff.metrizable_hereditarilyParacompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-locally-metrizable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.LocallyMetrizableSpace X :=
  TopologyByExample.LocallyMetrizableSpace.of_metrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-monotonically-normal» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
  TopologyByExample.monotoneNormal_of_metrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-paracompact» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    ParacompactSpace X :=
  TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    PerfectlyNormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-pseudometrizable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-regular» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
  TopologyByExample.sigmaLocallyFiniteBase_of_metrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-submetrizable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
  TopologyByExample.SubmetrizableSpace.of_metrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-implies-t2» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    T2Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-sequentially-compact-implies-compact» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [SeqCompactSpace X] :
    CompactSpace X :=
  letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; compactSpace_iff_seqCompactSpace.mpr inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-strategically-rothberger-implies-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T677 _ _ inferInstance h2 hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
  TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.monotonically-normal-implies-countably-metacompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
  TopologyByExample.MonotonicallyNormalSpace.countablyMetacompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.monotonically-normal-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    T1Space X :=
  TopologyByExample.t1_of_monotoneNormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.no-closed-point-implies-limit-point-compact» (X : Type _) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasClosedPoint X)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  TopologyByExample.limitPointCompact_of_no_closedPoint h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-implies-hereditarily-paracompact» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
  TopologyByExample.hereditarilyParacompactSpace_of_noetherianSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-implies-locally-connected» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.SizeTwoGapResolutions.locallyConnectedSpace_of_noetherian

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    SeqCompactSpace X :=
  TopologyByExample.NoetherianValues.sequentiallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.noetherian-quasi-sober-implies-separable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [QuasiSober X] :
    TopologicalSpace.SeparableSpace X :=
  TopologyByExample.noetherian_quasiSober_separable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X : Type _) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.HasDispersionPoint X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X : Type _) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.FixedPointProperty X :=
  TopologyByExample.PolishSpaces.nonempty_subsingleton_fixedPointProperty

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X : Type _) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.HasIsolatedPoint X :=
  TopologyByExample.PolishSpaces.nonempty_subsingleton_hasIsolatedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [Nonempty X] :
    ¬(TopologyByExample.NowhereLocallyCompactSpace X) :=
  TopologyByExample.not_nowhere_of_weaklyLocallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.nonempty-zero-dimensional-implies-not-euler-characteristic-zero» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [Nonempty X] :
    ¬(TopologyByExample.EulerCharacteristicZeroSpace X) :=
  TopologyByExample.LocalHomotopy.noEulerZero_of_zeroDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.normal-connected-locally-arc-connected-implies-arc-connected» (X : Type _) [TopologicalSpace X] [NormalSpace X] [PreconnectedSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
  TopologyByExample.injectivelyPathConnectedSpace_of_normal_preconnected_locally

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
  TopologyByExample.countablyParacompactSpace_of_normal_countablyMetacompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.normal-finite-cantor-bendixson-rank-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.FiniteCantorBendixsonRankSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
  TopologyByExample.countablyParacompact_of_normal_finiteRank

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X : Type _) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.FiniteDimensionalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
  TopologyByExample.PolishSpaces.weaklyInfiniteDimensional_of_normal_finiteDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.normal-hausdorff-not-countably-paracompact-implies-dowker» (X : Type _) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) (h2 : ¬(TopologyByExample.CountablyParacompactSpace X)) :
    TopologyByExample.DowkerSpace (X) :=
  TopologyByExample.DowkerSpace.of_normal h1 h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [NormalSpace X] [T2Space X] [SigmaCompactSpace X] [TotallyDisconnectedSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.normal-implies-pseudonormal» (X : Type _) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
  TopologyByExample.PseudonormalSpace.of_normal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.normal-paracompact-implies-fully-t4» (X : Type _) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
  TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.normal-paracompact-implies-subparacompact» (X : Type _) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.SubparacompactSpace X :=
  TopologyByExample.NetworkPairs.subpara_normal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X : Type _) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.PseudocompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  TopologyByExample.limitPointCompact_of_normalSpace_of_pseudocompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.normal-r0-implies-completely-regular» (X : Type _) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X : Type _) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
  TopologyByExample.ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.normal-strongly-connected-implies-ultranormal» (X : Type _) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltranormalSpace X :=
  TopologyByExample.SatM.ultranormalSpace_of_normal_stronglyConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X : Type _) [TopologicalSpace X] (h1 : ¬(TopologicalSpace.SeparableSpace X)) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
  TopologyByExample.not_separable_countableDenseHomogeneous h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.not-subsingleton-implies-nondegenerate» (X : Type _) [TopologicalSpace X] (h1 : ¬(Subsingleton X)) :
    Nontrivial X :=
  not_subsingleton_iff_nontrivial.1 ‹¬ Subsingleton X›

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.omega-bounded-implies-countably-compact» (X : Type _) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    CountablyCompactSpace X :=
  TopologyByExample.countablyCompactSpace_of_omegaBounded h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-compact» (X : Type _) [TopologicalSpace X] :
    ((CompactSpace (OnePoint X))) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-completely-normal-of-t2» (X : Type _) [TopologicalSpace X] :
    ((CompletelyNormalSpace X) → (T2Space X) → (WeaklyLocallyCompactSpace X) → (CompletelyNormalSpace (OnePoint X))) :=
  fun _ _ _ ↦ TopologyByExample.completelyNormalSpace_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-completely-regular» (X : Type _) [TopologicalSpace X] :
    ((CompletelyRegularSpace (OnePoint X)) → (CompletelyRegularSpace X)) :=
  fun _ ↦ TopologyByExample.completelyRegularSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-completely-regular-iff» (X : Type _) [TopologicalSpace X] :
    ((T1Space X) → (CompletelyRegularSpace (OnePoint X)) → (T2Space X)) ∧ ((T1Space X) → (CompletelyRegularSpace (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (CompletelyRegularSpace (OnePoint X))) :=
  ⟨fun _ h ↦ (TopologyByExample.completelyRegularSpace_onePoint_iff.1 h).1, fun _ h ↦ (TopologyByExample.completelyRegularSpace_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.completelyRegularSpace_onePoint_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-connected» (X : Type _) [TopologicalSpace X] :
    ((PreconnectedSpace X) → (CompactSpace X) ∨ (PreconnectedSpace (OnePoint X))) :=
  fun _ ↦ TopologyByExample.compactSpace_or_preconnectedSpace_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-countable-chain-condition» (X : Type _) [TopologicalSpace X] :
    (∀ S : Set (Set (OnePoint X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ↔ (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  TopologyByExample.ccc_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X : Type _) [TopologicalSpace X] :
    ((Countable X) → (DiscreteTopology X) → (∃ o : LinearOrder (OnePoint X), @OrderTopology (OnePoint X) _ o.toPreorder)) :=
  fun _ _ ↦ TopologyByExample.CompactHausdorff.onePoint_countable_discrete_linearlyOrderable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-first-countable» (X : Type _) [TopologicalSpace X] :
    ((FirstCountableTopology (OnePoint X)) → (FirstCountableTopology X)) :=
  fun _ ↦ TopologyByExample.firstCountableTopology_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-first-countable-sequentially-compact» (X : Type _) [TopologicalSpace X] :
    ((FirstCountableTopology X) → (SeqCompactSpace (OnePoint X))) :=
  fun _ ↦ TopologyByExample.seqCompactSpace_onePoint_of_firstCountableTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-has-closed-point» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint (OnePoint X))) :=
  TopologyByExample.onePoint_hasClosedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-locally-connected» (X : Type _) [TopologicalSpace X] :
    ((LocallyConnectedSpace (OnePoint X)) → (LocallyConnectedSpace X)) :=
  fun _ ↦ TopologyByExample.locallyConnectedSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-locally-path-connected» (X : Type _) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (OnePoint X)) → (LocallyPathConnectedSpace X)) :=
  fun _ ↦ TopologyByExample.locallyPathConnectedSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-normal» (X : Type _) [TopologicalSpace X] :
    ((T1Space X) → (NormalSpace (OnePoint X)) → (T2Space X)) ∧ ((T1Space X) → (NormalSpace (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (NormalSpace (OnePoint X))) :=
  ⟨fun _ h ↦ (TopologyByExample.normalSpace_onePoint_iff.1 h).1, fun _ h ↦ (TopologyByExample.normalSpace_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.normalSpace_onePoint_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-not-completely-normal» (X : Type _) [TopologicalSpace X] :
    ((CompletelyNormalSpace (OnePoint X)) → (NormalSpace X)) :=
  fun h ↦ by_contra fun hn ↦ TopologyByExample.not_completelyNormalSpace_onePoint hn h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-not-discrete» (X : Type _) [TopologicalSpace X] :
    ((DiscreteTopology (OnePoint X)) → (CompactSpace X)) :=
  fun h ↦ by_contra fun hc ↦ TopologyByExample.not_discreteTopology_onePoint_of_not_compactSpace hc h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-not-first-countable» (X : Type _) [TopologicalSpace X] :
    ((T1Space X) → (FirstCountableTopology (OnePoint X)) → (LindelofSpace X)) :=
  fun _ hfc ↦ by_contra fun hnl ↦ TopologyByExample.CompactHausdorff.onePoint_not_firstCountable_of_not_lindelof hnl hfc

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-perfectly-normal» (X : Type _) [TopologicalSpace X] :
    ((PerfectlyNormalSpace (OnePoint X)) → (PerfectlyNormalSpace X)) :=
  fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-regular-iff» (X : Type _) [TopologicalSpace X] :
    ((T1Space X) → (RegularSpace (OnePoint X)) → (T2Space X)) ∧ ((T1Space X) → (RegularSpace (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (RegularSpace (OnePoint X))) :=
  ⟨fun _ h ↦ (TopologyByExample.regularSpace_onePoint_iff.1 h).1, fun _ h ↦ (TopologyByExample.regularSpace_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.regularSpace_onePoint_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-scattered» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (OnePoint X)) ↔ (TopologyByExample.ScatteredSpace X) :=
  TopologyByExample.scatteredSpace_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-second-countable» (X : Type _) [TopologicalSpace X] :
    ((SecondCountableTopology (OnePoint X)) → (SecondCountableTopology X)) :=
  fun _ ↦ TopologyByExample.secondCountableTopology_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-separable» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (OnePoint X)) ↔ (TopologicalSpace.SeparableSpace X) :=
  TopologyByExample.separableSpace_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-t0» (X : Type _) [TopologicalSpace X] :
    (T0Space (OnePoint X)) ↔ (T0Space X) :=
  TopologyByExample.t0Space_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-t1» (X : Type _) [TopologicalSpace X] :
    (T1Space (OnePoint X)) ↔ (T1Space X) :=
  TopologyByExample.t1Space_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-t2» (X : Type _) [TopologicalSpace X] :
    ((T2Space (OnePoint X)) → (T2Space X)) ∧ ((T2Space (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (T2Space (OnePoint X))) :=
  ⟨fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).1, fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.t2Space_onePoint_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-totally-disconnected» (X : Type _) [TopologicalSpace X] :
    ((TotallyDisconnectedSpace (OnePoint X)) → (TotallyDisconnectedSpace X)) :=
  fun _ ↦ TopologyByExample.totallyDisconnectedSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-totally-path-disconnected» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.TotallyPathDisconnectedSpace (OnePoint X)) ↔ (TopologyByExample.TotallyPathDisconnectedSpace X) :=
  TopologyByExample.CoreOnePointTransfers.totallyPathDisconnectedSpace_onePoint_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-totally-separated» (X : Type _) [TopologicalSpace X] :
    ((TotallySeparatedSpace (OnePoint X)) → (TotallySeparatedSpace X)) :=
  fun _ ↦ TopologyByExample.totallySeparatedSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-urysohn» (X : Type _) [TopologicalSpace X] :
    ((T25Space (OnePoint X)) → (T2Space X)) ∧ ((T25Space (OnePoint X)) → (WeaklyLocallyCompactSpace X)) ∧ ((T2Space X) → (WeaklyLocallyCompactSpace X) → (T25Space (OnePoint X))) :=
  ⟨fun h ↦ (TopologyByExample.t25Space_onePoint_iff.1 h).1, fun h ↦ (TopologyByExample.t25Space_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.t25Space_onePoint_iff.2 ⟨h₁, h₂⟩⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-zero-dimensional» (X : Type _) [TopologicalSpace X] :
    ((ZeroDimensionalSpace (OnePoint X)) → (ZeroDimensionalSpace X)) :=
  fun _ ↦ TopologyByExample.zeroDimensionalSpace_of_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X : Type _) [TopologicalSpace X] :
    ((ZeroDimensionalSpace X) → (WeaklyLocallyCompactSpace X) → (ZeroDimensionalSpace (OnePoint X))) :=
  fun _ _ ↦ TopologyByExample.zeroDimensionalSpace_onePoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-components-totally-separated-implies-locally-compact» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) [TotallySeparatedSpace X] :
    LocallyCompactSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T869 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-baire» (X : Type _) [TopologicalSpace X] :
    (BaireSpace (TopologyByExample.OpenExtension X)) ↔ (BaireSpace X) :=
  TopologyByExample.OpenExtension.baireSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-compact» (X : Type _) [TopologicalSpace X] :
    ((CompactSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.instCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-completely-normal» (X : Type _) [TopologicalSpace X] :
    (CompletelyNormalSpace (TopologyByExample.OpenExtension X)) ↔ (CompletelyNormalSpace X) :=
  TopologyByExample.OpenExtension.completelyNormalSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-connected» (X : Type _) [TopologicalSpace X] :
    ((PreconnectedSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.preconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-countable-dimensional» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.CountableDimensionalSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.CountableDimensionalSpace X) :=
  TopologyByExample.OpenExtension.countableDimensional_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-countably-compact» (X : Type _) [TopologicalSpace X] :
    ((CountablyCompactSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.countablyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-countably-paracompact» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.countablyParacompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-extremally-disconnected» (X : Type _) [TopologicalSpace X] :
    ((ExtremallyDisconnected (TopologyByExample.OpenExtension X)) → (PreirreducibleSpace X)) ∧ ((PreirreducibleSpace X) → (ExtremallyDisconnected (TopologyByExample.OpenExtension X))) :=
  ⟨TopologyByExample.OpenExtension.extremallyDisconnected_iff.1, TopologyByExample.OpenExtension.extremallyDisconnected_iff.2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-first-countable» (X : Type _) [TopologicalSpace X] :
    (FirstCountableTopology (TopologyByExample.OpenExtension X)) ↔ (FirstCountableTopology X) :=
  TopologyByExample.OpenExtension.firstCountableTopology_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-has-closed-point» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.hasClosedPoint_openExtension

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-has-countable-dispersion-set» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.HasCountableDispersionSet (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.HasCountableDispersionSet X) :=
  TopologyByExample.OpenExtension.dispersion_transfer

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-hereditarily-connected» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.HereditarilyConnectedSpace X) :=
  TopologyByExample.OpenExtension.hereditarilyConnectedSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-hereditarily-lindelof» (X : Type _) [TopologicalSpace X] :
    (HereditarilyLindelofSpace (TopologyByExample.OpenExtension X)) ↔ (HereditarilyLindelofSpace X) :=
  TopologyByExample.OpenExtension.lindelof_transfer

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-lindelof» (X : Type _) [TopologicalSpace X] :
    ((LindelofSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.lindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-locally-compact» (X : Type _) [TopologicalSpace X] :
    (LocallyCompactSpace (TopologyByExample.OpenExtension X)) ↔ (LocallyCompactSpace X) :=
  TopologyByExample.OpenExtension.locallyCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-locally-connected» (X : Type _) [TopologicalSpace X] :
    (LocallyConnectedSpace (TopologyByExample.OpenExtension X)) ↔ (LocallyConnectedSpace X) :=
  TopologyByExample.OpenExtension.locallyConnectedSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-locally-path-connected» (X : Type _) [TopologicalSpace X] :
    (LocallyPathConnectedSpace (TopologyByExample.OpenExtension X)) ↔ (LocallyPathConnectedSpace X) :=
  TopologyByExample.OpenExtension.locallyPathConnectedSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-normal» (X : Type _) [TopologicalSpace X] :
    ((NormalSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.normalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.TotallyPathDisconnectedSpace X) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.OpenExtension X)) → False) :=
  fun _ ↦ TopologyByExample.OpenExtension.not_injectivelyPathConnectedSpace_of_totallyPathDisconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-completely-regular» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((CompletelyRegularSpace (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_completelyRegularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-metrizable» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_metrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-perfectly-normal» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((PerfectlyNormalSpace (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-regular» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((RegularSpace (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_regularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-t1» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((T1Space (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-t2» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((T2Space (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-totally-disconnected» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TotallyDisconnectedSpace (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_totallyDisconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_totallyPathDisconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-totally-separated» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((TotallySeparatedSpace (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_totallySeparatedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-urysohn» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((T25Space (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_t25Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-not-zero-dimensional» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((ZeroDimensionalSpace (TopologyByExample.OpenExtension X)) → False) :=
  TopologyByExample.OpenExtension.not_zeroDimensionalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-path-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.pathPreconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-scattered» (X : Type _) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension X)) ↔ (TopologyByExample.ScatteredSpace X) :=
  TopologyByExample.OpenExtension.scatteredSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-second-countable» (X : Type _) [TopologicalSpace X] :
    (SecondCountableTopology (TopologyByExample.OpenExtension X)) ↔ (SecondCountableTopology X) :=
  TopologyByExample.OpenExtension.secondCountableTopology_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-separable» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (TopologyByExample.OpenExtension X)) ↔ (TopologicalSpace.SeparableSpace X) :=
  TopologyByExample.OpenExtension.separableSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-sequentially-compact» (X : Type _) [TopologicalSpace X] :
    ((SeqCompactSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.seqCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-sigma-compact» (X : Type _) [TopologicalSpace X] :
    ((SigmaCompactSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.sigmaCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-strongly-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.stronglyConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-t0» (X : Type _) [TopologicalSpace X] :
    (T0Space (TopologyByExample.OpenExtension X)) ↔ (T0Space X) :=
  TopologyByExample.OpenExtension.t0Space_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-ultraconnected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.instUltraconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-extension-weakly-locally-compact» (X : Type _) [TopologicalSpace X] :
    ((WeaklyLocallyCompactSpace (TopologyByExample.OpenExtension X))) :=
  TopologyByExample.OpenExtension.weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-path-components-sequentially-discrete-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.SequentiallyDiscreteSpace X] :
    WeaklyLocallyCompactSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T460 _ _ h1 inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-path-components-totally-path-disconnected-implies-alpha-3» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.Alpha.Space .three X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T776 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-path-components-totally-path-disconnected-implies-discrete» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TopologyByExample.TotallyPathDisconnectedSpace X] :
    DiscreteTopology X :=
  Classical.byContradiction (@TopologyByExample.ForbiddenTriples.a2_1 _ _ h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-path-components-totally-separated-implies-alpha-3» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.Alpha.Space .three X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T189 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-path-components-totally-separated-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T215 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-path-components-totally-separated-implies-countable-dense-homogeneous» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T566 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-path-components-totally-separated-implies-cozero-complemented» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T184 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-path-components-totally-separated-implies-not-almost-discrete» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    ¬(TopologyByExample.AlmostDiscreteSpace X) :=
  (fun hn ↦ @TopologyByExample.ForbiddenTriples.T703 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-path-components-totally-separated-implies-regular-hausdorff» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    RegularSpace X ∧ T2Space X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T330 _ _ h1 hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-path-components-totally-separated-implies-scott» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.ScottTopologySpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T780 _ _ h1 hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.open-sets-meet-locally-connected» (X : Type _) [TopologicalSpace X] [PreirreducibleSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.locallyConnectedSpace_of_preirreducibleSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ordinal-space-implies-scattered» (X : Type _) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.ScatteredSpace X :=
  TopologyByExample.scattered_of_ordinal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-countably-compact-finite» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] [CountablyCompactSpace X] :
    Finite X :=
  TopologyByExample.PSpace.finite_of_countablyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-first-countable-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [FirstCountableTopology X] [T1Space X] :
    DiscreteTopology X :=
  TopologyByExample.PSpace.discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-implies-basically-disconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
  TopologyByExample.pSpace_basicallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-lindelof-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T2Space X] [LindelofSpace X] :
    NormalSpace X :=
  TopologyByExample.PSpace.normalSpace_of_lindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-lindelof-product» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.PSpace X) → (LindelofSpace X) → (LindelofSpace Y) → (LindelofSpace (X × Y))) :=
  fun _ _ _ ↦ TopologyByExample.PSpace.lindelofSpace_prod

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-lindelof-regular» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T2Space X] [LindelofSpace X] :
    RegularSpace X :=
  TopologyByExample.PSpace.regularSpace_of_lindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-regular-zero-dimensional» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [RegularSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.PSpace.zeroDimensionalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-separable-implies-locally-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [TopologicalSpace.SeparableSpace X] :
    LocallyConnectedSpace X :=
  TopologyByExample.SeparablePSpaceLocallyConnected.locallyConnectedSpace_of_pSpace_of_separable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-sequentially-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
  TopologyByExample.PSpace.sequentiallyDiscreteSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-t1-implies-anticompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] :
    TopologyByExample.AnticompactSpace X :=
  TopologyByExample.anticompactSpace_of_pSpace_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.p-space-weakly-locally-compact-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.PSpace X] [T1Space X] [WeaklyLocallyCompactSpace X] :
    DiscreteTopology X :=
  TopologyByExample.PSpace.discreteTopology_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-countable-chain-condition-implies-lindelof» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    LindelofSpace X :=
  TopologyByExample.lindelofSpace_of_paracompactSpace_of_ccc h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-countably-compact-implies-compact» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
  TopologyByExample.compactSpace_of_paracompactSpace_of_countablyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-hyperconnected-implies-compact» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [PreirreducibleSpace X] :
    CompactSpace X :=
  TopologyByExample.compactSpace_of_paracompact_hyperconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-implies-metacompact» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-regular-implies-normal» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [RegularSpace X] :
    NormalSpace X :=
  TopologyByExample.normalSpace_of_paracompactSpace_of_regularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-t2-implies-dieudonne-complete» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    TopologyByExample.DieudonneCompleteSpace X :=
  TopologyByExample.SatC.dieudonneComplete_of_paracompact_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-t2-implies-normal» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
  TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.partition-topology-implies-pseudometrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
  TopologyByExample.PartitionTopologySpace.pseudoMetrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.path-connected-abelian-fundamental-group-trivial-first-homology-implies-simply-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.AbelianFundamentalGroupSpace X] [TopologyByExample.TrivialFirstHomologySpace X] [Nonempty X] :
    SimplyConnectedSpace X :=
  TopologyByExample.simple_of_path_abelian_h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.path-connected-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    PreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.path-connected-implies-open-path-components» (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
  TopologyByExample.LocalHomotopy.paths_of_connected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.path-connected-implies-sigma-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.RadialMore.SigmaConnected X :=
  TopologyByExample.RadialMore.path

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.path-connected-linearly-orderable-implies-first-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X :=
  by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.firstCountableTopology_of_pathPreconnected_orderTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.path-connected-not-has-nontrivial-convergent-sequence-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] (h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.StronglyConnectedSpace X :=
  TopologyByExample.stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.path-connected-scattered-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  TopologyByExample.stronglyConnectedSpace_of_pathPreconnectedSpace_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-compact» (X : Type _) [TopologicalSpace X] :
    (CompactSpace (TopologyByExample.PathlessCone X)) ↔ (CompactSpace X) :=
  TopologyByExample.PathlessCone.compactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-completely-normal-reflection» (X : Type _) [TopologicalSpace X] :
    ((CompletelyNormalSpace (TopologyByExample.PathlessCone X)) → (CompletelyNormalSpace X)) :=
  fun _ ↦ TopologyByExample.PathlessCone.completelyNormalSpace_of

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-completely-regular» (X : Type _) [TopologicalSpace X] [CompletelyRegularSpace X] :
    CompletelyRegularSpace (TopologyByExample.PathlessCone X) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-connected» (X : Type _) [TopologicalSpace X] :
    ((PreconnectedSpace (TopologyByExample.PathlessCone X))) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-first-countable-reflection» (X : Type _) [TopologicalSpace X] :
    ((FirstCountableTopology (TopologyByExample.PathlessCone X)) → (FirstCountableTopology X)) :=
  fun h ↦ by let := h; exact TopologyByExample.PathlessCone.firstCountableTopology_of

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-has-closed-point» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone X))) :=
  TopologyByExample.hasClosedPoint_pathlessCone

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-locally-connected-reflection» (X : Type _) [TopologicalSpace X] :
    ((LocallyConnectedSpace (TopologyByExample.PathlessCone X)) → (LocallyConnectedSpace X)) :=
  fun h ↦ by let := h; exact TopologyByExample.PathlessCone.locallyConnectedSpace_of

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-normal-reflection» (X : Type _) [TopologicalSpace X] :
    ((NormalSpace (TopologyByExample.PathlessCone X)) → (TopologyByExample.CountablyParacompactSpace X)) :=
  fun h ↦ by let := h; exact TopologyByExample.PathlessCone.countablyParacompactSpace_of_normalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-not-biconnected» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((T2Space X) → (TopologyByExample.BiconnectedSpace (TopologyByExample.PathlessCone X)) → False) :=
  fun h hb ↦ by let := h; exact TopologyByExample.PathlessCone.not_biconnectedSpace hb

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-not-countable-chain-condition» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((∀ S : Set (Set (TopologyByExample.PathlessCone X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → False) :=
  TopologyByExample.PathlessCone.not_countableChainCondition

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-paths» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone X) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-perfectly-normal-reflection» (X : Type _) [TopologicalSpace X] :
    ((PerfectlyNormalSpace (TopologyByExample.PathlessCone X)) → (PerfectlyNormalSpace X)) :=
  fun _ ↦ TopologyByExample.PathlessCone.perfectlyNormalSpace_of

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-pseudocompact-reflection» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.PseudocompactSpace (TopologyByExample.PathlessCone X)) → (TopologyByExample.PseudocompactSpace X)) :=
  fun h ↦ by let := h; exact TopologyByExample.PathlessCone.pseudocompactSpace_of

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-regular» (X : Type _) [TopologicalSpace X] :
    ((RegularSpace X) → (RegularSpace (TopologyByExample.PathlessCone X))) ∧ ((RegularSpace (TopologyByExample.PathlessCone X)) → (RegularSpace X)) :=
  ⟨fun _ ↦ TopologyByExample.PathlessCone.regularSpace, fun _ ↦ TopologyByExample.PathlessCone.regularSpace_of⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-t0» (X : Type _) [TopologicalSpace X] :
    ((T0Space X) → (T0Space (TopologyByExample.PathlessCone X))) ∧ ((T0Space (TopologyByExample.PathlessCone X)) → (T0Space X)) :=
  ⟨fun _ ↦ TopologyByExample.PathlessCone.t0Space, fun _ ↦ TopologyByExample.PathlessCone.t0Space_of⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-t1» (X : Type _) [TopologicalSpace X] :
    ((T1Space X) → (T1Space (TopologyByExample.PathlessCone X))) ∧ ((T1Space (TopologyByExample.PathlessCone X)) → (T1Space X)) :=
  ⟨fun _ ↦ TopologyByExample.PathlessCone.t1Space, fun _ ↦ TopologyByExample.PathlessCone.t1Space_of⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-t2» (X : Type _) [TopologicalSpace X] [T2Space X] :
    T2Space (TopologyByExample.PathlessCone X) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-urysohn» (X : Type _) [TopologicalSpace X] :
    ((T25Space X) → (T25Space (TopologyByExample.PathlessCone X))) ∧ ((T25Space (TopologyByExample.PathlessCone X)) → (T25Space X)) :=
  ⟨fun _ ↦ TopologyByExample.PathlessCone.t25Space, fun _ ↦ TopologyByExample.PathlessCone.t25Space_of⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pathless-cone-weakly-locally-compact-reflection» (X : Type _) [TopologicalSpace X] :
    ((WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone X)) → (CompactSpace X)) :=
  fun h ↦ by let := h; exact TopologyByExample.PathlessCone.compactSpace_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-implies-completely-normal» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
  TopologyByExample.countablyParacompactSpace_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-implies-cozero-complemented» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
  TopologyByExample.perfectlyNormal_cozeroComplemented

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-implies-gdelta-space» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.GDeltaSpace X :=
  TopologyByExample.GDeltaSpace.of_perfectlyNormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-implies-r0» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
  TopologyByExample.r0Space_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.perfectly-normal-implies-shrinking» (X : Type _) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.ShrinkingSpace X :=
  TopologyByExample.shrinking_of_perfectlyNormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.polish-locally-compact-locally-connected-noncompact-implies-not-fpp» (X : Type _) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [TopologicalSpace.SeparableSpace X] [LocallyCompactSpace X] [LocallyConnectedSpace X] (h5 : ¬(CompactSpace X)) :
    ¬(TopologyByExample.FixedPointProperty X) :=
  TopologyByExample.PolishSpaces.not_fixedPointProperty_of_locallyCompact_locallyConnected_noncompact h5

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.polish-zero-dimensional-implies-ultranormal» (X : Type _) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T340 _ _ h1 hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (CompactSpace (X × Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y) :=
  TopologyByExample.compactSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-compact.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [CompactSpace Y] :
    CompactSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-compact-paracompact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CompactSpace X) → (ParacompactSpace Y) → (ParacompactSpace (X × Y))) :=
  fun _ _ ↦ TopologyByExample.paracompactSpace_prod_of_compactSpace_left

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-completely-normal-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace X)) :=
  fun _ ↦ TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-completely-normal-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace Y)) :=
  fun _ ↦ TopologyByExample.completelyNormalSpace_of_completelyNormalSpace_prod_right (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-completely-regular» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (CompletelyRegularSpace (X × Y)) ↔ (CompletelyRegularSpace X) ∧ (CompletelyRegularSpace Y) :=
  TopologyByExample.completelyRegularSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-completely-regular.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [CompletelyRegularSpace X] [CompletelyRegularSpace Y] :
    CompletelyRegularSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (PreconnectedSpace (X × Y)) ↔ (PreconnectedSpace X) ∧ (PreconnectedSpace Y) :=
  TopologyByExample.preconnectedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-connected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [PreconnectedSpace X] [PreconnectedSpace Y] :
    PreconnectedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-contains-beta-nat» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.ContainsBetaNat X) → (TopologyByExample.ContainsBetaNat (X × Y))) ∧ ((TopologyByExample.ContainsBetaNat Y) → (TopologyByExample.ContainsBetaNat (X × Y))) :=
  ⟨fun _ ↦ TopologyByExample.CompactHausdorff.containsBetaNat_prod_left, fun _ ↦ TopologyByExample.CompactHausdorff.containsBetaNat_prod_right⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-countable-dimensional-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.CountableDimensionalSpace (X × Y)) → (TopologyByExample.CountableDimensionalSpace X)) ∧ ((TopologyByExample.CountableDimensionalSpace (X × Y)) → (TopologyByExample.CountableDimensionalSpace Y)) :=
  ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_countableDimensional_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_countableDimensional_of_right hY h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-countably-compact-compact-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((CountablyCompactSpace X) → (CompactSpace Y) → (CountablyCompactSpace (X × Y))) ∧ ((CompactSpace X) → (CountablyCompactSpace Y) → (CountablyCompactSpace (X × Y))) :=
  ⟨fun _ _ ↦ TopologyByExample.countablyCompactSpace_prod_of_compact_right, fun _ _ ↦ TopologyByExample.countablyCompactSpace_prod_of_compact_left⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-countably-compact-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((CountablyCompactSpace (X × Y)) → (CountablyCompactSpace X)) :=
  fun _ ↦ TopologyByExample.countablyCompactSpace_of_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-countably-compact-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((CountablyCompactSpace (X × Y)) → (CountablyCompactSpace Y)) :=
  fun _ ↦ TopologyByExample.countablyCompactSpace_of_prod_right (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-countably-metacompact-compact-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.CountablyMetacompactSpace X) → (CompactSpace Y) → (TopologyByExample.CountablyMetacompactSpace (X × Y))) ∧ ((CompactSpace X) → (TopologyByExample.CountablyMetacompactSpace Y) → (TopologyByExample.CountablyMetacompactSpace (X × Y))) :=
  ⟨fun _ _ ↦ TopologyByExample.countablyMetacompactSpace_prod_compact, fun _ _ ↦ TopologyByExample.countablyMetacompactSpace_compact_prod⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-cozero-complemented-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologyByExample.CozeroComplementedSpace (X × Y)) → (TopologicalSpace.SeparableSpace X) → (TopologyByExample.CozeroComplementedSpace Y)) :=
  fun h _ ↦ TopologyByExample.CozeroComplementedSpace.snd h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-discrete-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology (X × Y)) → (DiscreteTopology X)) :=
  fun _ ↦ TopologyByExample.discreteTopology_of_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-discrete-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology (X × Y)) → (DiscreteTopology Y)) :=
  fun _ ↦ TopologyByExample.discreteTopology_of_prod_right (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-first-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [FirstCountableTopology X] [FirstCountableTopology Y] :
    FirstCountableTopology (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-first-countable-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((FirstCountableTopology (X × Y)) → (FirstCountableTopology X)) :=
  fun _ ↦ TopologyByExample.firstCountableTopology_of_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-first-countable-not-completely-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((T1Space Y) → (FirstCountableTopology Y) → (CompletelyNormalSpace (X × Y)) → (PerfectlyNormalSpace X) ∨ (DiscreteTopology Y)) ∧ ((T1Space X) → (FirstCountableTopology X) → (CompletelyNormalSpace (X × Y)) → (PerfectlyNormalSpace Y) ∨ (DiscreteTopology X)) :=
  ⟨fun _ _ h ↦ by
  by_contra! hbad
  exact TopologyByExample.not_completelyNormalSpace_prod_of_firstCountable hbad.1 hbad.2 h,
 fun _ _ h ↦ by
  by_contra! hbad
  exact TopologyByExample.not_completelyNormalSpace_prod_of_firstCountable_left hbad.1 hbad.2 h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-first-countable-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((FirstCountableTopology (X × Y)) → (FirstCountableTopology Y)) :=
  fun _ ↦ TopologyByExample.firstCountableTopology_of_prod_right (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-has-closed-point» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.HasClosedPoint X] [TopologyByExample.HasClosedPoint Y] :
    TopologyByExample.HasClosedPoint (X × Y) :=
  TopologyByExample.hasClosedPoint_prod

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-has-countable-dispersion-set-factors» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HasCountableDispersionSet (X × Y)) → (TopologyByExample.HasCountableDispersionSet X)) ∧ ((TopologyByExample.HasCountableDispersionSet (X × Y)) → (TopologyByExample.HasCountableDispersionSet Y)) :=
  ⟨fun h ↦ @TopologyByExample.CoreProductTransfers.hasCountableDispersionSet_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.CoreProductTransfers.hasCountableDispersionSet_of_prod_right X Y _ _ _ h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-hereditarily-connected-reflects» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HereditarilyConnectedSpace (X × Y)) → (TopologyByExample.HereditarilyConnectedSpace X)) ∧ ((TopologyByExample.HereditarilyConnectedSpace (X × Y)) → (TopologyByExample.HereditarilyConnectedSpace Y)) :=
  ⟨fun h ↦ (let _ := h; (TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_prod (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_prod (X := X) (Y := Y)).2)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-hereditarily-lindelof-reflection» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((HereditarilyLindelofSpace (X × Y)) → (HereditarilyLindelofSpace X)) ∧ ((HereditarilyLindelofSpace (X × Y)) → (HereditarilyLindelofSpace Y)) :=
  ⟨fun _ ↦ (TopologyByExample.Factors.Product.lindelof (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.lindelof (X := X) (Y := Y)).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-hyperconnected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (PreirreducibleSpace (X × Y)) ↔ (PreirreducibleSpace X) ∧ (PreirreducibleSpace Y) :=
  TopologyByExample.preirreducibleSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-hyperconnected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [PreirreducibleSpace X] [PreirreducibleSpace Y] :
    PreirreducibleSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-indiscrete-completely-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (CompletelyNormalSpace X) → (CompletelyNormalSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace X)) :=
  ⟨fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology.1⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-indiscrete-countably-paracompact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (TopologyByExample.CountablyParacompactSpace X) → (TopologyByExample.CountablyParacompactSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (TopologyByExample.CountablyParacompactSpace (X × Y)) → (TopologyByExample.CountablyParacompactSpace X)) :=
  ⟨fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_indiscreteTopology.1⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-indiscrete-left-completely-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((IndiscreteTopology X) → (CompletelyNormalSpace Y) → (CompletelyNormalSpace (X × Y))) ∧ ((IndiscreteTopology X) → (CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace Y)) :=
  ⟨fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology_left.2, fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_indiscreteTopology_left.1⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-indiscrete-left-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((IndiscreteTopology X) → (NormalSpace Y) → (NormalSpace (X × Y))) ∧ ((IndiscreteTopology X) → (NormalSpace (X × Y)) → (NormalSpace Y)) :=
  ⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology_left.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology_left.1⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-indiscrete-left-perfectly-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((IndiscreteTopology X) → (PerfectlyNormalSpace Y) → (PerfectlyNormalSpace (X × Y))) ∧ ((IndiscreteTopology X) → (PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace Y)) :=
  ⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology_left.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology_left.1⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-indiscrete-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (NormalSpace X) → (NormalSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (NormalSpace (X × Y)) → (NormalSpace X)) :=
  ⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_indiscreteTopology.1⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-indiscrete-perfectly-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((IndiscreteTopology Y) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace (X × Y))) ∧ ((IndiscreteTopology Y) → (PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace X)) :=
  ⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_indiscreteTopology.1⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-lindelof-compact-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((LindelofSpace X) → (CompactSpace Y) → (LindelofSpace (X × Y))) ∧ ((CompactSpace X) → (LindelofSpace Y) → (LindelofSpace (X × Y))) :=
  ⟨fun _ _ ↦ TopologyByExample.lindelofSpace_prod_of_compactSpace, fun _ _ ↦ TopologyByExample.lindelofSpace_prod_of_compactSpace_left⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-lindelof-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((LindelofSpace (X × Y)) → (LindelofSpace X)) :=
  fun _ ↦ TopologyByExample.lindelofSpace_of_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-lindelof-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((LindelofSpace (X × Y)) → (LindelofSpace Y)) :=
  fun _ ↦ TopologyByExample.lindelofSpace_of_prod_right (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-locally-compact-factors» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((LocallyCompactSpace (X × Y)) → (LocallyCompactSpace X)) ∧ ((LocallyCompactSpace (X × Y)) → (LocallyCompactSpace Y)) :=
  ⟨fun h ↦ (TopologyByExample.locallyCompactSpace_prod_iff.1 h).1, fun h ↦ (TopologyByExample.locallyCompactSpace_prod_iff.1 h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-locally-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (LocallyConnectedSpace (X × Y)) ↔ (LocallyConnectedSpace X) ∧ (LocallyConnectedSpace Y) :=
  TopologyByExample.locallyConnectedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-locally-connected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [LocallyConnectedSpace X] [LocallyConnectedSpace Y] :
    LocallyConnectedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-locally-path-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (LocallyPathConnectedSpace (X × Y)) ↔ (LocallyPathConnectedSpace X) ∧ (LocallyPathConnectedSpace Y) :=
  TopologyByExample.locallyPathConnectedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-locally-path-connected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [LocallyPathConnectedSpace X] [LocallyPathConnectedSpace Y] :
    LocallyPathConnectedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-metrizable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologicalSpace.MetrizableSpace (X × Y)) ↔ (TopologicalSpace.MetrizableSpace X) ∧ (TopologicalSpace.MetrizableSpace Y) :=
  TopologyByExample.metrizableSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-metrizable.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.MetrizableSpace Y] :
    TopologicalSpace.MetrizableSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-normal-compact-regular-second-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((NormalSpace X) → (TopologyByExample.CountablyParacompactSpace X) → (CompactSpace Y) → (RegularSpace Y) → (SecondCountableTopology Y) → (NormalSpace (X × Y))) ∧ ((CompactSpace X) → (RegularSpace X) → (SecondCountableTopology X) → (NormalSpace Y) → (TopologyByExample.CountablyParacompactSpace Y) → (NormalSpace (X × Y))) :=
  ⟨fun _ _ _ _ _ ↦ TopologyByExample.normalSpace_prod_of_countablyParacompactSpace, fun _ _ _ _ _ ↦ TopologyByExample.normalSpace_prod_of_compact_regular_secondCountable_left⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-normal-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((NormalSpace (X × Y)) → (NormalSpace X)) :=
  fun _ ↦ TopologyByExample.normalSpace_of_normalSpace_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-normal-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((NormalSpace (X × Y)) → (NormalSpace Y)) :=
  fun _ ↦ TopologyByExample.normalSpace_of_normalSpace_prod_right (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-not-has-countable-dispersion-set-left» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasCountableDispersionSet (X × Y)) → (Countable X) ∨ (TotallyDisconnectedSpace Y)) :=
  fun h ↦ Classical.byContradiction fun h' ↦ TopologyByExample.SizeThreeGapResolutions.not_hasCountableDispersionSet_prod_left (not_or.mp h').1 (not_or.mp h').2 h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-open-path-components» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.LocalHomotopy.OpenPathComponents ((X × Y))) ↔ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (Y)) :=
  TopologyByExample.EulerComponents.paths_product_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-p-space» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.PSpace X] [TopologyByExample.PSpace Y] :
    TopologyByExample.PSpace (X × Y) :=
  TopologyByExample.PSpace.prod

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-paracompact-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((ParacompactSpace X) → (CompactSpace Y) → (ParacompactSpace (X × Y))) :=
  fun _ _ ↦ TopologyByExample.paracompactSpace_prod_of_compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-path-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.PathPreconnectedSpace (X × Y)) ↔ (TopologyByExample.PathPreconnectedSpace X) ∧ (TopologyByExample.PathPreconnectedSpace Y) :=
  TopologyByExample.pathPreconnectedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-path-connected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.PathPreconnectedSpace Y] :
    TopologyByExample.PathPreconnectedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-perfectly-normal-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace X)) :=
  fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-perfectly-normal-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace Y)) :=
  fun _ ↦ TopologyByExample.perfectlyNormalSpace_of_perfectlyNormalSpace_prod_right (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-pseudometrizable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologicalSpace.PseudoMetrizableSpace (X × Y)) ↔ (TopologicalSpace.PseudoMetrizableSpace X) ∧ (TopologicalSpace.PseudoMetrizableSpace Y) :=
  TopologyByExample.pseudoMetrizable_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-pseudometrizable.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.PseudoMetrizableSpace X] [TopologicalSpace.PseudoMetrizableSpace Y] :
    TopologicalSpace.PseudoMetrizableSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-regular» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (RegularSpace (X × Y)) ↔ (RegularSpace X) ∧ (RegularSpace Y) :=
  TopologyByExample.regularSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-regular.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [RegularSpace X] [RegularSpace Y] :
    RegularSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-second-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [SecondCountableTopology X] [SecondCountableTopology Y] :
    SecondCountableTopology (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-second-countable-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((SecondCountableTopology (X × Y)) → (SecondCountableTopology X)) :=
  fun _ ↦ TopologyByExample.secondCountableTopology_of_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-second-countable-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((SecondCountableTopology (X × Y)) → (SecondCountableTopology Y)) :=
  fun _ ↦ TopologyByExample.secondCountableTopology_of_prod_right (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-separable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace.SeparableSpace X] [TopologicalSpace.SeparableSpace Y] :
    TopologicalSpace.SeparableSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-separable-first-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((TopologicalSpace.SeparableSpace (X × Y)) → (TopologicalSpace.SeparableSpace X)) :=
  fun _ ↦ TopologyByExample.separableSpace_of_prod_left (Y := Y)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-separable-second-factor» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((TopologicalSpace.SeparableSpace (X × Y)) → (TopologicalSpace.SeparableSpace Y)) :=
  fun _ ↦ TopologyByExample.separableSpace_of_prod_right (X := X)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-sequentially-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (SeqCompactSpace (X × Y)) ↔ (SeqCompactSpace X) ∧ (SeqCompactSpace Y) :=
  TopologyByExample.CoreProductTransfers.seqCompactSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-sequentially-compact.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [SeqCompactSpace X] [SeqCompactSpace Y] :
    SeqCompactSpace (X × Y) :=
  TopologyByExample.instSeqCompactSpaceProd

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-sigma-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (SigmaCompactSpace (X × Y)) ↔ (SigmaCompactSpace X) ∧ (SigmaCompactSpace Y) :=
  TopologyByExample.sigmaCompactSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-sigma-compact.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [SigmaCompactSpace X] [SigmaCompactSpace Y] :
    SigmaCompactSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-sigma-locally-finite-base» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.SigmaLocallyFiniteBase (X × Y)) ↔ (TopologyByExample.SigmaLocallyFiniteBase X) ∧ (TopologyByExample.SigmaLocallyFiniteBase Y) :=
  TopologyByExample.sigmaLocallyFiniteBase_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-sigma-locally-finite-base.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.SigmaLocallyFiniteBase X] [TopologyByExample.SigmaLocallyFiniteBase Y] :
    TopologyByExample.SigmaLocallyFiniteBase (X × Y) :=
  TopologyByExample.sigmaLocallyFiniteBase_prod

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-sober» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.SoberSpace (X × Y)) ↔ (TopologyByExample.SoberSpace X) ∧ (TopologyByExample.SoberSpace Y) :=
  TopologyByExample.soberSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-sober.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.SoberSpace X] [TopologyByExample.SoberSpace Y] :
    TopologyByExample.SoberSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-strongly-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.StronglyConnectedSpace (X × Y)) ↔ (TopologyByExample.StronglyConnectedSpace X) ∧ (TopologyByExample.StronglyConnectedSpace Y) :=
  TopologyByExample.stronglyConnectedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-strongly-connected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.StronglyConnectedSpace Y] :
    TopologyByExample.StronglyConnectedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t0» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T0Space (X × Y)) ↔ (T0Space X) ∧ (T0Space Y) :=
  TopologyByExample.t0Space_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t0.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [T0Space X] [T0Space Y] :
    T0Space (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t1» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T1Space (X × Y)) ↔ (T1Space X) ∧ (T1Space Y) :=
  TopologyByExample.t1Space_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t1.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [T1Space X] [T1Space Y] :
    T1Space (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t2» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T2Space (X × Y)) ↔ (T2Space X) ∧ (T2Space Y) :=
  TopologyByExample.t2Space_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-t2.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y] :
    T2Space (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-totally-disconnected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TotallyDisconnectedSpace (X × Y)) ↔ (TotallyDisconnectedSpace X) ∧ (TotallyDisconnectedSpace Y) :=
  TopologyByExample.totallyDisconnectedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-totally-disconnected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TotallyDisconnectedSpace X] [TotallyDisconnectedSpace Y] :
    TotallyDisconnectedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-totally-separated» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TotallySeparatedSpace (X × Y)) ↔ (TotallySeparatedSpace X) ∧ (TotallySeparatedSpace Y) :=
  TopologyByExample.totallySeparatedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-totally-separated.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TotallySeparatedSpace X] [TotallySeparatedSpace Y] :
    TotallySeparatedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-ultraconnected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (TopologyByExample.UltraconnectedSpace (X × Y)) ↔ (TopologyByExample.UltraconnectedSpace X) ∧ (TopologyByExample.UltraconnectedSpace Y) :=
  TopologyByExample.ultraconnectedSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-ultraconnected.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.UltraconnectedSpace Y] :
    TopologyByExample.UltraconnectedSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-urysohn» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (T25Space (X × Y)) ↔ (T25Space X) ∧ (T25Space Y) :=
  TopologyByExample.t25Space_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-urysohn.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [T25Space X] [T25Space Y] :
    T25Space (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-weakly-locally-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (WeaklyLocallyCompactSpace (X × Y)) ↔ (WeaklyLocallyCompactSpace X) ∧ (WeaklyLocallyCompactSpace Y) :=
  TopologyByExample.weaklyLocallyCompactSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-weakly-locally-compact.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [WeaklyLocallyCompactSpace X] [WeaklyLocallyCompactSpace Y] :
    WeaklyLocallyCompactSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-with-discrete-first-factor-completely-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (CompletelyNormalSpace Y) → (CompletelyNormalSpace (X × Y))) ∧ ((DiscreteTopology X) → (CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace Y)) :=
  ⟨fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_left.1⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-with-discrete-first-factor-countably-paracompact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (TopologyByExample.CountablyParacompactSpace Y) → (TopologyByExample.CountablyParacompactSpace (X × Y))) ∧ ((DiscreteTopology X) → (TopologyByExample.CountablyParacompactSpace (X × Y)) → (TopologyByExample.CountablyParacompactSpace Y)) :=
  ⟨fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_left.1⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-with-discrete-first-factor-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (NormalSpace Y) → (NormalSpace (X × Y))) ∧ ((DiscreteTopology X) → (NormalSpace (X × Y)) → (NormalSpace Y)) :=
  ⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_left.1⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-with-discrete-first-factor-perfectly-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] :
    ((DiscreteTopology X) → (PerfectlyNormalSpace Y) → (PerfectlyNormalSpace (X × Y))) ∧ ((DiscreteTopology X) → (PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace Y)) :=
  ⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_left.1⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-with-discrete-second-factor-completely-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (CompletelyNormalSpace X) → (CompletelyNormalSpace (X × Y))) ∧ ((DiscreteTopology Y) → (CompletelyNormalSpace (X × Y)) → (CompletelyNormalSpace X)) :=
  ⟨fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_right.1⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-with-discrete-second-factor-countably-paracompact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (TopologyByExample.CountablyParacompactSpace X) → (TopologyByExample.CountablyParacompactSpace (X × Y))) ∧ ((DiscreteTopology Y) → (TopologyByExample.CountablyParacompactSpace (X × Y)) → (TopologyByExample.CountablyParacompactSpace X)) :=
  ⟨fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_right.1⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-with-discrete-second-factor-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (NormalSpace X) → (NormalSpace (X × Y))) ∧ ((DiscreteTopology Y) → (NormalSpace (X × Y)) → (NormalSpace X)) :=
  ⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_right.1⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-with-discrete-second-factor-paracompact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (ParacompactSpace X) → (ParacompactSpace (X × Y))) ∧ ((DiscreteTopology Y) → (ParacompactSpace (X × Y)) → (ParacompactSpace X)) :=
  ⟨fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.paracompactSpace_prod_iff_of_discreteTopology_right.1⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-with-discrete-second-factor-perfectly-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y] :
    ((DiscreteTopology Y) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace (X × Y))) ∧ ((DiscreteTopology Y) → (PerfectlyNormalSpace (X × Y)) → (PerfectlyNormalSpace X)) :=
  ⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_right.1⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-zero-dimensional» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    (ZeroDimensionalSpace (X × Y)) ↔ (ZeroDimensionalSpace X) ∧ (ZeroDimensionalSpace Y) :=
  TopologyByExample.zeroDimensionalSpace_prod_iff
-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.product-zero-dimensional.forward» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] :
    ZeroDimensionalSpace (X × Y) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.proximal-separable-implies-second-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
  TopologyByExample.ProximalSpace.second_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.pseudometrizable-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    PerfectlyNormalSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f11_1 _ _ inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.r0-t0-implies-t1» (X : Type _) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.r1-t0-implies-t2» (X : Type _) [TopologicalSpace X] [R1Space X] [T0Space X] :
    T2Space X :=
  TopologyByExample.t2_of_r1_t0

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.r1-ultraparacompact-implies-completely-regular» (X : Type _) [TopologicalSpace X] [R1Space X] [TopologyByExample.UltraparacompactSpace X] :
    CompletelyRegularSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T633 _ _ hn inferInstance inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.realcompact-implies-completely-regular» (X : Type _) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    CompletelyRegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.realcompact-implies-hausdorff» (X : Type _) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    T2Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.realcompact-pseudocompact-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] [TopologyByExample.PseudocompactSpace X] :
    CompactSpace X :=
  TopologyByExample.RealcompactSpace.compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-hausdorff-implies-regular» (X : Type _) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) :
    RegularSpace X :=
  TopologyByExample.PropertyCombinations.RegularHausdorff.toRegular h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [RegularSpace X] [HereditarilyLindelofSpace X] :
    PerfectlyNormalSpace X :=
  TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-implies-coherent» (X : Type _) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.CoherentSpace X :=
  TopologyByExample.SizeTwoGapResolutions.coherentSpace_of_regular

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-implies-r0» (X : Type _) [TopologicalSpace X] [RegularSpace X] :
    R0Space X :=
  TopologyByExample.r0Space_of_regularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-implies-r1» (X : Type _) [TopologicalSpace X] [RegularSpace X] :
    R1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-implies-semiregular» (X : Type _) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.SemiregularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-implies-well-filtered» (X : Type _) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.regular_wellFilteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-lindelof-implies-normal» (X : Type _) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    NormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-lindelof-implies-paracompact» (X : Type _) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    ParacompactSpace X :=
  TopologyByExample.paracompactSpace_of_regularSpace_of_lindelofSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-normal-sigma-locally-finite-base-implies-perfectly-normal» (X : Type _) [TopologicalSpace X] [RegularSpace X] [NormalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    PerfectlyNormalSpace X :=
  TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_normalSpace_of_sigmaLocallyFiniteBase

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X : Type _) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.CountablyParacompactSpace X :=
  TopologyByExample.countablyParacompactSpace_of_regularSpace_of_sigmaLocallyFiniteBase

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X : Type _) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    NormalSpace X :=
  TopologyByExample.normalSpace_of_sigmaLocallyFiniteBase

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-sigma-locally-finite-base-implies-pseudometrizable» (X : Type _) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
  TopologyByExample.pseudoMetrizableSpace_of_sigmaLocallyFiniteBase

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-t0-sigma-locally-finite-base-implies-metrizable» (X : Type _) [TopologicalSpace X] [RegularSpace X] [T0Space X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologicalSpace.MetrizableSpace X :=
  TopologyByExample.metrizableSpace_of_sigmaLocallyFiniteBase

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-t2-second-countable-implies-metrizable» (X : Type _) [TopologicalSpace X] [RegularSpace X] [T2Space X] [SecondCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-weakly-locally-compact-implies-baire» (X : Type _) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    BaireSpace X :=
  TopologyByExample.baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X : Type _) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    CompletelyRegularSpace X :=
  TopologyByExample.completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X : Type _) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    LocallyCompactSpace X :=
  TopologyByExample.locallyCompactSpace_of_regularSpace_of_weaklyLocallyCompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.regular-weakly-locally-compact-implies-locally-relatively-compact» (X : Type _) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
  TopologyByExample.LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-ccc-implies-separable» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologicalSpace.SeparableSpace X :=
  TopologyByExample.CompactHausdorff.scattered_ccc_separable h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.FinitelyManyOrbitsSpace X] :
    TopologyByExample.FiniteCantorBendixsonRankSpace X :=
  TopologyByExample.finiteCantorBendixsonRankSpace_of_scattered_finitelyManyOrbits

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-implies-baire» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    BaireSpace X :=
  TopologyByExample.baireSpace_of_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-implies-t0» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
  TopologyByExample.isCompletelyMetrizableSpace_of_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologicalSpace.MetrizableSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.zeroDimensionalSpace_of_scatteredSpace_of_metrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-no-isolated-implies-not-contractible» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(ContractibleSpace X) :=
  TopologyByExample.PolishSpaces.scattered_no_isolated_not_contractible h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
  TopologyByExample.PolishSpaces.scattered_no_isolated_nowhereLocallyCompact h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_scatteredSpace_of_not_hasIsolatedPoint h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-second-countable-implies-countable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
  TopologyByExample.PolishSpaces.scattered_secondCountable_countable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-second-countable-implies-sigma-compact» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] [TopologyByExample.ScatteredSpace X] :
    SigmaCompactSpace X :=
  TopologyByExample.PolishSpaces.scattered_secondCountable_sigmaCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-t0-implies-sober» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T0Space X] :
    TopologyByExample.SoberSpace X :=
  TopologyByExample.soberSpace_of_scatteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scattered-t1-implies-totally-disconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] :
    TotallyDisconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.scott-implies-locally-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.ScottTopologySpace X] :
    LocallyPathConnectedSpace X :=
  TopologyByExample.ScottTopologySpace.locallyPathConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-countable-pi-weight» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.CountablePiWeight X :=
  TopologyByExample.CountablePiWeight.of_second

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-first-countable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    FirstCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-hereditarily-lindelof» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    HereditarilyLindelofSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-hereditarily-separable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.HereditarilySeparableSpace X :=
  TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-lindelof» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-separable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologicalSpace.SeparableSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.second-countable-implies-weight-at-most-c» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.WeightAtMostContinuum X :=
  TopologyByExample.CompactHausdorff.secondCountable_weightAtMostContinuum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.semi-hausdorff-ultraparacompact-implies-urysohn» (X : Type _) [TopologicalSpace X] [TopologyByExample.SemiHausdorffSpace X] [TopologyByExample.UltraparacompactSpace X] :
    T25Space X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T138 _ _ inferInstance inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.semimetrizable-implies-symmetrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    TopologyByExample.Develop.Symmetrizable X :=
  TopologyByExample.Develop.symm

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.semimetrizable-ultraparacompact-implies-has-countable-dispersion-set» (X : Type _) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T588 _ _ hn inferInstance inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-cdh-implies-t0» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    T0Space X :=
  TopologyByExample.separable_cdh_t0Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-compression-implies-submetrizable» (X : Type _) [TopologicalSpace X] [TopologyByExample.SeparableCompression X] :
    TopologyByExample.SubmetrizableSpace X :=
  TopologyByExample.SeparableCompression.submetrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-countable-sets-closed-implies-countable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableSetsClosed X] :
    Countable X :=
  TopologyByExample.countable_of_separable_countableSetsClosed

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-fully-t4-implies-lindelof» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
  TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-implies-countable-chain-condition» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  TopologyByExample.countableChainCondition_of_separableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-metacompact-implies-lindelof» (X : Type _) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.MetacompactSpace X] :
    LindelofSpace X :=
  TopologyByExample.lindelofSpace_of_separableSpace_of_metacompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.separable-metrizable-implies-second-countable» (X : Type _) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    SecondCountableTopology X :=
  letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; UniformSpace.secondCountable_of_separable X

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X : Type _) [TopologicalSpace X] [SequentialSpace X] [CountablyCompactSpace X] :
    SeqCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sequential-implies-countable-tightness» (X : Type _) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
  TopologyByExample.CompactHausdorff.sequential_countablyTight

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sequentially-compact-implies-countably-compact» (X : Type _) [TopologicalSpace X] [SeqCompactSpace X] :
    CountablyCompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
  TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.shrinking-implies-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.ShrinkingSpace X] :
    NormalSpace X :=
  TopologyByExample.normal_of_shrinking

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.shrinking-strongly-connected-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.ShrinkingSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    CompactSpace X :=
  TopologyByExample.SatM.compactSpace_of_shrinking_stronglyConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-compact-implies-lindelof» (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-compact-implies-sigma-relatively-compact» (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CoverGames.SigmaRelative X :=
  TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-compact-kc-nowhere-locally-compact-implies-first-category» (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.KCSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(¬ IsMeagre (Set.univ : Set X)) :=
  not_not_intro TopologyByExample.meagre_of_sigmaCompact_kc_nowhere

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] [RegularSpace X] [T1Space X] [TopologyByExample.PunctiformSpace X] :
    ZeroDimensionalSpace X :=
  TopologyByExample.PolishSpaces.sigmaCompact_regular_t1_punctiform_zeroDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-compact-submetrizable-implies-separable» (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologicalSpace.SeparableSpace X :=
  TopologyByExample.separableSpace_of_sigmaCompactSpace_of_submetrizableSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-compact-t2-implies-metacompact» (X : Type _) [TopologicalSpace X] [SigmaCompactSpace X] [T2Space X] :
    TopologyByExample.MetacompactSpace X :=
  TopologyByExample.metacompactSpace_of_sigmaCompactSpace_of_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-connected-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialMore.SigmaConnected X] :
    PreconnectedSpace X :=
  TopologyByExample.RadialMore.connected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-connected-zero-dimensional-implies-omega-lindelof» (X : Type _) [TopologicalSpace X] [TopologyByExample.RadialMore.SigmaConnected X] [ZeroDimensionalSpace X] :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T094 _ _ hn inferInstance inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X : Type _) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    SigmaCompactSpace X :=
  TopologyByExample.sigmaCompactSpace_of_sigmaLocallyCompact h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    WeaklyLocallyCompactSpace X :=
  TopologyByExample.weaklyLocallyCompactSpace_of_sigmaLocallyCompact h1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-locally-finite-base-implies-first-countable» (X : Type _) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    FirstCountableTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-locally-finite-base-implies-meta-lindelof» (X : Type _) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.MetaLindelofSpace X :=
  TopologyByExample.SigmaLocallyFiniteBase.metaLindelof

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sigma-locally-finite-base-implies-sigma-locally-finite-k-network» (X : Type _) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
  TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.simply-connected-aspherical-implies-weakly-contractible» (X : Type _) [TopologicalSpace X] [SimplyConnectedSpace X] [TopologyByExample.AsphericalSpace X] :
    TopologyByExample.LocalHomotopy.WeakContractible (X) :=
  TopologyByExample.ForbiddenTriples.weakContractible_of_simplyConnected_aspherical

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.simply-connected-implies-connected» (X : Type _) [TopologicalSpace X] [SimplyConnectedSpace X] :
    PreconnectedSpace X :=
  TopologyByExample.CWComplexes.simplyConnected_connected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sober-hyperconnected-implies-baire» (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [PreirreducibleSpace X] :
    BaireSpace X :=
  TopologyByExample.SpecializationContractions.sober_hyperconnected_baire

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sober-implies-quasi-sober» (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    QuasiSober X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sober-implies-well-filtered» (X : Type _) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    TopologyByExample.WellFilteredSpace X :=
  TopologyByExample.wellFilteredSpace_of_soberSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(PreconnectedSpace X)) :
    TotallySeparatedSpace X :=
  TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_not_connected_totallySeparated h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-2-homogeneous-not-t1-implies-not-has-closed-point» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : ¬(T1Space X)) :
    ¬(TopologyByExample.HasClosedPoint X) :=
  (fun hn ↦ @TopologyByExample.ForbiddenTriples.T719 _ _ hn inferInstance h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-2-homogeneous-van-douwen-d-space-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyTwoHomogeneousSpace X] (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    T1Space X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T724 _ _ inferInstance hn h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [CompletelyRegularSpace X] :
    IndiscreteTopology X :=
  TopologyByExample.indiscreteTopology_of_stronglyConnectedSpace_of_completelyRegularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-connected-implies-basically-disconnected» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
  TopologyByExample.stronglyConnected_basicallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-connected-implies-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    PreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-connected-implies-f-space» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.FSpace X :=
  TopologyByExample.stronglyConnected_fSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-connected-implies-pseudocompact» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.PseudocompactSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.strongly-connected-ultraparacompact-implies-weakly-locally-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.UltraparacompactSpace X] :
    WeaklyLocallyCompactSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T616 _ _ inferInstance inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.submetrizable-implies-functionally-hausdorff» (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
  TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.submetrizable-implies-gdelta-diagonal» (X : Type _) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    IsGδ (Set.diagonal X) :=
  TopologyByExample.gdeltaDiagonal_of_submetrizable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
  TopologyByExample.HomeoGroups.subsingleton_abelianHomeomorphismGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-arc-connected» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-biconnected» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.BiconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CompactOpenHomeoGroup X :=
  TopologyByExample.HomeoGroups.subsingleton_compactOpenHomeoGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.CountableHomeomorphismGroup X :=
  TopologyByExample.HomeoGroups.subsingleton_countableHomeomorphismGroup

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-discrete» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    DiscreteTopology X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-finite» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    Finite X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.subsingleton-implies-rigid» (X : Type _) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.RigidSpace X :=
  TopologyByExample.subsingleton_rigidSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-baire» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (BaireSpace (X ⊕ Y)) ↔ (BaireSpace X) ∧ (BaireSpace Y) :=
  TopologyByExample.baireSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (CompactSpace (X ⊕ Y)) ↔ (CompactSpace X) ∧ (CompactSpace Y) :=
  TopologyByExample.compactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-completely-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (CompletelyNormalSpace (X ⊕ Y)) ↔ (CompletelyNormalSpace X) ∧ (CompletelyNormalSpace Y) :=
  TopologyByExample.completelyNormalSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-completely-regular» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (CompletelyRegularSpace (X ⊕ Y)) ↔ (CompletelyRegularSpace X) ∧ (CompletelyRegularSpace Y) :=
  TopologyByExample.completelyRegularSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (Countable (X ⊕ Y)) ↔ (Countable X) ∧ (Countable Y) :=
  TopologyByExample.countable_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-countably-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (CountablyCompactSpace (X ⊕ Y)) ↔ (CountablyCompactSpace X) ∧ (CountablyCompactSpace Y) :=
  TopologyByExample.countablyCompactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-countably-metacompact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CountablyMetacompactSpace (X ⊕ Y)) ↔ (TopologyByExample.CountablyMetacompactSpace X) ∧ (TopologyByExample.CountablyMetacompactSpace Y) :=
  TopologyByExample.countablyMetacompactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-countably-paracompact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.CountablyParacompactSpace (X ⊕ Y)) ↔ (TopologyByExample.CountablyParacompactSpace X) ∧ (TopologyByExample.CountablyParacompactSpace Y) :=
  TopologyByExample.countablyParacompactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-discrete» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (DiscreteTopology (X ⊕ Y)) ↔ (DiscreteTopology X) ∧ (DiscreteTopology Y) :=
  TopologyByExample.discreteTopology_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-extremally-disconnected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (ExtremallyDisconnected (X ⊕ Y)) ↔ (ExtremallyDisconnected X) ∧ (ExtremallyDisconnected Y) :=
  TopologyByExample.extremallyDisconnected_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-f-space» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.FSpace (X ⊕ Y)) ↔ (TopologyByExample.FSpace X) ∧ (TopologyByExample.FSpace Y) :=
  TopologyByExample.CompactHausdorff.fSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-first-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (FirstCountableTopology (X ⊕ Y)) ↔ (FirstCountableTopology X) ∧ (FirstCountableTopology Y) :=
  TopologyByExample.firstCountableTopology_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-has-closed-point» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint (X ⊕ Y))) ∧ ((TopologyByExample.HasClosedPoint Y) → (TopologyByExample.HasClosedPoint (X ⊕ Y))) :=
  ⟨fun h ↦ by let := h; exact TopologyByExample.hasClosedPoint_sum_left, fun h ↦ by let := h; exact TopologyByExample.hasClosedPoint_sum_right⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-has-isolated-point-clauses» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasIsolatedPoint X) → (TopologyByExample.HasIsolatedPoint (X ⊕ Y))) ∧ ((TopologyByExample.HasIsolatedPoint Y) → (TopologyByExample.HasIsolatedPoint (X ⊕ Y))) ∧ ((TopologyByExample.HasIsolatedPoint (X ⊕ Y)) → (TopologyByExample.HasIsolatedPoint X) ∨ (TopologyByExample.HasIsolatedPoint Y)) :=
  ⟨fun h ↦ TopologyByExample.PolishSpaces.sum_hasIsolatedPoint_iff.2 (Or.inl h), fun h ↦ TopologyByExample.PolishSpaces.sum_hasIsolatedPoint_iff.2 (Or.inr h), fun h ↦ TopologyByExample.PolishSpaces.sum_hasIsolatedPoint_iff.1 h⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-hyperconnected-summands» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((PreirreducibleSpace (X ⊕ Y)) → (PreirreducibleSpace X)) ∧ ((PreirreducibleSpace (X ⊕ Y)) → (PreirreducibleSpace Y)) :=
  ⟨fun _ ↦ TopologyByExample.preirreducibleSpace_of_sum_left (Y := Y), fun _ ↦ TopologyByExample.preirreducibleSpace_of_sum_right (X := X)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-lindelof» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (LindelofSpace (X ⊕ Y)) ↔ (LindelofSpace X) ∧ (LindelofSpace Y) :=
  TopologyByExample.lindelofSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-locally-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (LocallyConnectedSpace (X ⊕ Y)) ↔ (LocallyConnectedSpace X) ∧ (LocallyConnectedSpace Y) :=
  TopologyByExample.locallyConnectedSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-locally-path-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (LocallyPathConnectedSpace (X ⊕ Y)) ↔ (LocallyPathConnectedSpace X) ∧ (LocallyPathConnectedSpace Y) :=
  TopologyByExample.locallyPathConnectedSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-metrizable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologicalSpace.MetrizableSpace (X ⊕ Y)) ↔ (TopologicalSpace.MetrizableSpace X) ∧ (TopologicalSpace.MetrizableSpace Y) :=
  TopologyByExample.metrizableSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (NormalSpace (X ⊕ Y)) ↔ (NormalSpace X) ∧ (NormalSpace Y) :=
  TopologyByExample.normalSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-not-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((PreconnectedSpace (X ⊕ Y)) → False) :=
  TopologyByExample.not_preconnectedSpace_sum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-not-hereditarily-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.HereditarilyConnectedSpace (X ⊕ Y)) → False) :=
  TopologyByExample.GapTransfers.not_hereditarilyConnectedSpace_sum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-not-hyperconnected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((PreirreducibleSpace (X ⊕ Y)) → False) :=
  TopologyByExample.not_preirreducibleSpace_sum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-not-path-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.PathPreconnectedSpace (X ⊕ Y)) → False) :=
  TopologyByExample.not_pathPreconnectedSpace_sum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-not-strongly-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.StronglyConnectedSpace (X ⊕ Y)) → False) :=
  TopologyByExample.not_stronglyConnectedSpace_sum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-not-ultraconnected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ((TopologyByExample.UltraconnectedSpace (X ⊕ Y)) → False) :=
  TopologyByExample.not_ultraconnectedSpace_sum

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-open-path-components» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.LocalHomotopy.OpenPathComponents ((X ⊕ Y))) ↔ (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) ∧ (TopologyByExample.LocalHomotopy.OpenPathComponents (Y)) :=
  TopologyByExample.SatX2.openPathComponents_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-paracompact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (ParacompactSpace (X ⊕ Y)) ↔ (ParacompactSpace X) ∧ (ParacompactSpace Y) :=
  TopologyByExample.paracompactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-perfectly-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (PerfectlyNormalSpace (X ⊕ Y)) ↔ (PerfectlyNormalSpace X) ∧ (PerfectlyNormalSpace Y) :=
  TopologyByExample.perfectlyNormalSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-regular» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (RegularSpace (X ⊕ Y)) ↔ (RegularSpace X) ∧ (RegularSpace Y) :=
  TopologyByExample.regularSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-scattered» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.ScatteredSpace (X ⊕ Y)) ↔ (TopologyByExample.ScatteredSpace X) ∧ (TopologyByExample.ScatteredSpace Y) :=
  TopologyByExample.scatteredSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-second-category» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((¬ IsMeagre (Set.univ : Set (X ⊕ Y))) → (¬ IsMeagre (Set.univ : Set X)) ∨ (¬ IsMeagre (Set.univ : Set Y))) ∧ ((¬ IsMeagre (Set.univ : Set X)) → (¬ IsMeagre (Set.univ : Set (X ⊕ Y)))) ∧ ((¬ IsMeagre (Set.univ : Set Y)) → (¬ IsMeagre (Set.univ : Set (X ⊕ Y)))) :=
  ⟨fun h ↦ TopologyByExample.not_isMeagre_univ_sum_iff.1 h, fun h ↦ TopologyByExample.not_isMeagre_univ_sum_iff.2 (Or.inl h), fun h ↦ TopologyByExample.not_isMeagre_univ_sum_iff.2 (Or.inr h)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-second-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (SecondCountableTopology (X ⊕ Y)) ↔ (SecondCountableTopology X) ∧ (SecondCountableTopology Y) :=
  TopologyByExample.secondCountableTopology_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-separable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologicalSpace.SeparableSpace (X ⊕ Y)) ↔ (TopologicalSpace.SeparableSpace X) ∧ (TopologicalSpace.SeparableSpace Y) :=
  TopologicalSpace.separableSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-sequentially-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (SeqCompactSpace (X ⊕ Y)) ↔ (SeqCompactSpace X) ∧ (SeqCompactSpace Y) :=
  TopologyByExample.seqCompactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-sigma-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (SigmaCompactSpace (X ⊕ Y)) ↔ (SigmaCompactSpace X) ∧ (SigmaCompactSpace Y) :=
  TopologyByExample.sigmaCompactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-sigma-locally-finite-base» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.SigmaLocallyFiniteBase (X ⊕ Y)) ↔ (TopologyByExample.SigmaLocallyFiniteBase X) ∧ (TopologyByExample.SigmaLocallyFiniteBase Y) :=
  TopologyByExample.CoreSumTransfers.sigmaLocallyFiniteBase_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-strongly-connected-summands» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.StronglyConnectedSpace (X ⊕ Y)) → (TopologyByExample.StronglyConnectedSpace X)) ∧ ((TopologyByExample.StronglyConnectedSpace (X ⊕ Y)) → (TopologyByExample.StronglyConnectedSpace Y)) :=
  ⟨fun _ ↦ TopologyByExample.stronglyConnectedSpace_of_sum_left (Y := Y), fun _ ↦ TopologyByExample.stronglyConnectedSpace_of_sum_right (X := X)⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-t0» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (T0Space (X ⊕ Y)) ↔ (T0Space X) ∧ (T0Space Y) :=
  TopologyByExample.t0Space_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-t1» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (T1Space (X ⊕ Y)) ↔ (T1Space X) ∧ (T1Space Y) :=
  TopologyByExample.t1Space_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-t2» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (T2Space (X ⊕ Y)) ↔ (T2Space X) ∧ (T2Space Y) :=
  TopologyByExample.t2Space_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-totally-disconnected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TotallyDisconnectedSpace (X ⊕ Y)) ↔ (TotallyDisconnectedSpace X) ∧ (TotallyDisconnectedSpace Y) :=
  TopologyByExample.totallyDisconnectedSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-totally-separated» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TotallySeparatedSpace (X ⊕ Y)) ↔ (TotallySeparatedSpace X) ∧ (TotallySeparatedSpace Y) :=
  TopologyByExample.totallySeparatedSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-urysohn» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (T25Space (X ⊕ Y)) ↔ (T25Space X) ∧ (T25Space Y) :=
  TopologyByExample.t25Space_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-weakly-infinite-dimensional» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (TopologyByExample.WeaklyInfiniteDimensionalSpace (X ⊕ Y)) ↔ (TopologyByExample.WeaklyInfiniteDimensionalSpace X) ∧ (TopologyByExample.WeaklyInfiniteDimensionalSpace Y) :=
  TopologyByExample.PolishSpaces.sum_weaklyInfiniteDimensional_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-weakly-locally-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (WeaklyLocallyCompactSpace (X ⊕ Y)) ↔ (WeaklyLocallyCompactSpace X) ∧ (WeaklyLocallyCompactSpace Y) :=
  TopologyByExample.weaklyLocallyCompactSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.sum-zero-dimensional» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    (ZeroDimensionalSpace (X ⊕ Y)) ↔ (ZeroDimensionalSpace X) ∧ (ZeroDimensionalSpace Y) :=
  TopologyByExample.zeroDimensionalSpace_sum_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.symmetrizable-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    T1Space X :=
  TopologyByExample.Develop.t1

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X : Type _) [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X] [SecondCountableTopology X] :
    Countable X :=
  TopologyByExample.countable_of_alexandrovDiscrete_of_secondCountableTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t0-countable-dimensional-hereditarily-connected-implies-countable» (X : Type _) [TopologicalSpace X] [T0Space X] [TopologyByExample.CountableDimensionalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    Countable X :=
  TopologyByExample.countable_of_countableDimensional_hereditarilyConnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t0-regular-implies-urysohn» (X : Type _) [TopologicalSpace X] [T0Space X] [RegularSpace X] :
    T25Space X :=
  TopologyByExample.t25Space_of_t0Space_of_regularSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [T1Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
  TopologyByExample.totallyPathDisconnectedSpace_of_t1Space_of_hasDispersionPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X : Type _) [TopologicalSpace X] [T1Space X] [FirstCountableTopology X] [TopologyByExample.CoherentSpace X] [BaireSpace X] :
    T2Space X :=
  TopologyByExample.t2Space_of_t1_firstCountable_coherent_baire

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-implies-d-space» (X : Type _) [TopologicalSpace X] [T1Space X] :
    TopologyByExample.DSpace X :=
  TopologyByExample.dSpace_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-implies-r0» (X : Type _) [TopologicalSpace X] [T1Space X] :
    R0Space X :=
  TopologyByExample.r0Space_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-implies-t0» (X : Type _) [TopologicalSpace X] [T1Space X] :
    T0Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X : Type _) [TopologicalSpace X] [T1Space X] (h2 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    CountablyCompactSpace X :=
  TopologyByExample.countablyCompactSpace_of_limitPointCompact h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X : Type _) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X] [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
  TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-markov-rothberger-implies-countable» (X : Type _) [TopologicalSpace X] [T1Space X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    Countable X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k10_1 _ _ inferInstance h2 hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-nonempty-implies-has-closed-point» (X : Type _) [TopologicalSpace X] [T1Space X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
  TopologyByExample.hasClosedPoint_of_t1Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t1-pseudonormal-implies-regular» (X : Type _) [TopologicalSpace X] [T1Space X] [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
  TopologyByExample.PseudonormalSpace.regular

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-cardinality-less-than-c-implies-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [T2Space X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
  TopologyByExample.totallyPathDisconnectedSpace_of_mk_lt_continuum h2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-closed-retracts» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.ClosedRetracts X :=
  TopologyByExample.closedRetracts_of_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-kc» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.KCSpace X :=
  TopologyByExample.kcSpace_of_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-kc-square» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.KCSquare X :=
  TopologyByExample.kcSquare_of_t2Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-locally-hausdorff» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.LocallyHausdorffSpace X :=
  TopologyByExample.LocallyHausdorffSpace.of_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-r1» (X : Type _) [TopologicalSpace X] [T2Space X] :
    R1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-semi-hausdorff» (X : Type _) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.SemiHausdorffSpace X :=
  TopologyByExample.SemiHausdorffSpace.of_t2

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-implies-t1» (X : Type _) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-locally-countable-implies-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [T2Space X] [TopologyByExample.LocallyCountableSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a6_1 _ _ inferInstance inferInstance hn)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X : Type _) [TopologicalSpace X] [T2Space X] [TotallyDisconnectedSpace X] [WeaklyLocallyCompactSpace X] :
    ZeroDimensionalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.t2-weakly-locally-compact-implies-regular» (X : Type _) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-connected-quasicomponents-implies-totally-separated» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] [TopologyByExample.ConnectedQuasicomponents X] :
    TotallySeparatedSpace X :=
  TopologyByExample.ConnectedQuasicomponents.totallySeparated

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-implies-punctiform» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.PunctiformSpace X :=
  TopologyByExample.PolishSpaces.totallyDisconnected_punctiform

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-implies-sober» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.SoberSpace X :=
  TopologyByExample.SizeTwoGapResolutions.soberSpace_of_totallyDisconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-implies-t1» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    T1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-disconnected-weakly-contractible-implies-countably-metacompact» (X : Type _) [TopologicalSpace X] [TotallyDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    TopologyByExample.CountablyMetacompactSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T412 _ _ hn inferInstance h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-path-disconnected-implies-abelian-fundamental-group» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
  TopologyByExample.TotallyPathDisconnectedSpace.abelianFundamentalGroupSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-path-disconnected-implies-t1» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    T1Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [LocallyPathConnectedSpace X] :
    DiscreteTopology X :=
  TopologyByExample.TotallyPathDisconnectedSpace.discreteTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.TotallyPathDisconnectedSpace.subsingleton

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-separated-implies-connected-quasicomponents» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
  TopologyByExample.ConnectedQuasicomponents.of_totallySeparated

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-separated-implies-functionally-hausdorff» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-separated-implies-t2» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T2Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-separated-implies-totally-disconnected» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TotallyDisconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-separated-implies-urysohn» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] :
    T25Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.totally-separated-weakly-contractible-implies-not-nondegenerate» (X : Type _) [TopologicalSpace X] [TotallySeparatedSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(Nontrivial X) :=
  (fun hn ↦ @TopologyByExample.ForbiddenTriples.T197 _ _ hn inferInstance h2)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-closed-point-d-space-implies-fixed-point-property» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] [TopologyByExample.DSpace X] :
    TopologyByExample.FixedPointProperty X :=
  TopologyByExample.SpecializationContractions.ultraconnected_closedPoint_fixedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] :
    CompactSpace X :=
  TopologyByExample.compactSpace_of_ultraconnectedSpace_of_hasClosedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-implies-limit-point-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  TopologyByExample.limitPointCompact_of_ultraconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-implies-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    NormalSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-implies-path-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-implies-strongly-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-metacompact-implies-compact» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.MetacompactSpace X] :
    CompactSpace X :=
  TopologyByExample.compactSpace_of_ultraconnectedSpace_of_metacompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraconnected-r0-implies-indiscrete» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [R0Space X] :
    IndiscreteTopology X :=
  TopologyByExample.indiscreteTopology_of_ultraconnectedSpace_of_r0Space

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultranormal-implies-normal» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    NormalSpace X :=
  TopologyByExample.normal_of_ultranormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultranormal-implies-strongly-zero-dimensional» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
  TopologyByExample.strong_of_ultranormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultranormal-implies-weakly-infinite-dimensional» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.WeaklyInfiniteDimensionalSpace X :=
  TopologyByExample.SatV3.weaklyInfiniteDimensional_of_ultranormal

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.ultraparacompact-connected-t1-implies-subsingleton» (X : Type _) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] [PreconnectedSpace X] [T1Space X] :
    Subsingleton X :=
  TopologyByExample.SatV1.subsingleton_of_ultraparacompact_preconnected

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-compact» (X : Type _) [TopologicalSpace X] [Nonempty X] [CompactSpace X] :
    CompactSpace (TopologyByExample.UniformCone X) :=
  TopologyByExample.UniformCone.compactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-compact-reflection» (X : Type _) [TopologicalSpace X] :
    ((CompactSpace (TopologyByExample.UniformCone X)) → (CompactSpace X)) :=
  fun h ↦ TopologyByExample.UniformCone.compactSpace_iff.mp h

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-completely-normal-reflection» (X : Type _) [TopologicalSpace X] :
    ((CompletelyNormalSpace (TopologyByExample.UniformCone X)) → (CompletelyNormalSpace X)) :=
  fun _ ↦ TopologyByExample.UniformCone.completelyNormalSpace_of

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-completely-regular» (X : Type _) [TopologicalSpace X] :
    ((CompletelyRegularSpace X) → (CompletelyRegularSpace (TopologyByExample.UniformCone X))) ∧ ((CompletelyRegularSpace (TopologyByExample.UniformCone X)) → (CompletelyRegularSpace X)) :=
  ⟨fun _ ↦ TopologyByExample.UniformCone.completelyRegularSpace, fun _ ↦ TopologyByExample.UniformCone.completelyRegularSpace_of⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-countably-compact» (X : Type _) [TopologicalSpace X] :
    (CountablyCompactSpace (TopologyByExample.UniformCone X)) ↔ (CountablyCompactSpace X) :=
  TopologyByExample.UniformCone.countablyCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-countably-metacompact» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.CountablyMetacompactSpace X) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone X))) ∧ ((TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.CountablyMetacompactSpace X)) :=
  ⟨fun _ ↦ TopologyByExample.UniformCone.countablyMetacompactSpace, fun _ ↦ TopologyByExample.UniformCone.countablyMetacompactSpace_of⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-cozero-complemented» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.CozeroComplementedSpace (TopologyByExample.UniformCone X)) → (TopologyByExample.CozeroComplementedSpace X)) :=
  TopologyByExample.UniformCone.cozero_base

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-first-countable» (X : Type _) [TopologicalSpace X] :
    (FirstCountableTopology (TopologyByExample.UniformCone X)) ↔ (FirstCountableTopology X) :=
  TopologyByExample.UniformCone.firstCountableTopology_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-has-closed-point» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone X))) :=
  TopologyByExample.hasClosedPoint_uniformCone

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-lindelof» (X : Type _) [TopologicalSpace X] :
    (LindelofSpace (TopologyByExample.UniformCone X)) ↔ (LindelofSpace X) :=
  TopologyByExample.UniformCone.lindelofSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-locally-connected» (X : Type _) [TopologicalSpace X] [LocallyConnectedSpace X] :
    LocallyConnectedSpace (TopologyByExample.UniformCone X) :=
  TopologyByExample.UniformCone.locallyConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-locally-connected-reflection» (X : Type _) [TopologicalSpace X] :
    ((LocallyConnectedSpace (TopologyByExample.UniformCone X)) → (LocallyConnectedSpace X)) :=
  fun _ ↦ TopologyByExample.UniformCone.locallyConnectedSpace_of

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-locally-path-connected» (X : Type _) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace X) → (LocallyPathConnectedSpace (TopologyByExample.UniformCone X))) :=
  fun _ ↦ TopologyByExample.UniformCone.locallyPathConnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-locally-path-connected-reflection» (X : Type _) [TopologicalSpace X] :
    ((LocallyPathConnectedSpace (TopologyByExample.UniformCone X)) → (LocallyPathConnectedSpace X)) :=
  fun h ↦ by let := h; exact TopologyByExample.UniformCone.locallyPathConnectedSpace_of

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-metrizable-reflection» (X : Type _) [TopologicalSpace X] :
    ((TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone X)) → (TopologicalSpace.MetrizableSpace X)) :=
  fun _ ↦ TopologyByExample.UniformCone.metrizableSpace_of

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-normal-countably-paracompact» (X : Type _) [TopologicalSpace X] :
    ((NormalSpace X) → (TopologyByExample.CountablyParacompactSpace X) → (NormalSpace (TopologyByExample.UniformCone X))) :=
  fun _ _ ↦ TopologyByExample.UniformCone.normalSpace_of_countablyParacompactSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-normal-reflection» (X : Type _) [TopologicalSpace X] :
    ((NormalSpace (TopologyByExample.UniformCone X)) → (NormalSpace X)) :=
  fun _ ↦ TopologyByExample.UniformCone.normalSpace_of

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-not-zero-dimensional» (X : Type _) [TopologicalSpace X] [Nonempty X] :
    ((ZeroDimensionalSpace (TopologyByExample.UniformCone X)) → False) :=
  TopologyByExample.CompactHausdorff.uniformCone_not_zeroDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-paracompact» (X : Type _) [TopologicalSpace X] :
    (ParacompactSpace (TopologyByExample.UniformCone X)) ↔ (ParacompactSpace X) :=
  TopologyByExample.UniformCone.paracompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-path-connected» (X : Type _) [TopologicalSpace X] :
    ((TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone X))) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-perfectly-normal» (X : Type _) [TopologicalSpace X] :
    (PerfectlyNormalSpace (TopologyByExample.UniformCone X)) ↔ (PerfectlyNormalSpace X) :=
  TopologyByExample.UniformCone.perfectlyNormalSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-regular» (X : Type _) [TopologicalSpace X] [RegularSpace X] :
    RegularSpace (TopologyByExample.UniformCone X) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-regular-reflection» (X : Type _) [TopologicalSpace X] :
    ((RegularSpace (TopologyByExample.UniformCone X)) → (RegularSpace X)) :=
  fun _ ↦ TopologyByExample.UniformCone.regularSpace_of

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-second-countable» (X : Type _) [TopologicalSpace X] [SecondCountableTopology X] :
    SecondCountableTopology (TopologyByExample.UniformCone X) :=
  TopologyByExample.UniformCone.secondCountableTopology

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-second-countable-reflection» (X : Type _) [TopologicalSpace X] :
    ((SecondCountableTopology (TopologyByExample.UniformCone X)) → (SecondCountableTopology X)) :=
  fun _ ↦ TopologyByExample.UniformCone.secondCountableTopology_of_uniformCone

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-separable» (X : Type _) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace (TopologyByExample.UniformCone X)) ↔ (TopologicalSpace.SeparableSpace X) :=
  TopologyByExample.UniformCone.separableSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-sequentially-compact» (X : Type _) [TopologicalSpace X] :
    (SeqCompactSpace (TopologyByExample.UniformCone X)) ↔ (SeqCompactSpace X) :=
  TopologyByExample.UniformCone.seqCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-sigma-compact» (X : Type _) [TopologicalSpace X] :
    (SigmaCompactSpace (TopologyByExample.UniformCone X)) ↔ (SigmaCompactSpace X) :=
  TopologyByExample.UniformCone.sigmaCompactSpace_iff

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-t0» (X : Type _) [TopologicalSpace X] :
    ((T0Space X) → (T0Space (TopologyByExample.UniformCone X))) ∧ ((T0Space (TopologyByExample.UniformCone X)) → (T0Space X)) :=
  ⟨fun _ ↦ TopologyByExample.UniformCone.t0Space, fun _ ↦ TopologyByExample.UniformCone.t0Space_of⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-t1» (X : Type _) [TopologicalSpace X] :
    ((T1Space X) → (T1Space (TopologyByExample.UniformCone X))) ∧ ((T1Space (TopologyByExample.UniformCone X)) → (T1Space X)) :=
  ⟨fun _ ↦ TopologyByExample.UniformCone.t1Space, fun _ ↦ TopologyByExample.UniformCone.t1Space_of⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-t2» (X : Type _) [TopologicalSpace X] [T2Space X] :
    T2Space (TopologyByExample.UniformCone X) :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-t2-reflection» (X : Type _) [TopologicalSpace X] :
    ((T2Space (TopologyByExample.UniformCone X)) → (T2Space X)) :=
  fun _ ↦ TopologyByExample.UniformCone.t2Space_of

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-urysohn» (X : Type _) [TopologicalSpace X] :
    ((T25Space X) → (T25Space (TopologyByExample.UniformCone X))) ∧ ((T25Space (TopologyByExample.UniformCone X)) → (T25Space X)) :=
  ⟨fun _ ↦ TopologyByExample.UniformCone.t25Space, fun _ ↦ TopologyByExample.UniformCone.t25Space_of⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.uniform-cone-weakly-locally-compact» (X : Type _) [TopologicalSpace X] :
    ((CompactSpace X) → (WeaklyLocallyCompactSpace (TopologyByExample.UniformCone X))) ∧ ((WeaklyLocallyCompactSpace (TopologyByExample.UniformCone X)) → (CompactSpace X)) :=
  ⟨TopologyByExample.UniformCone.weaklyLocallyCompactSpace_iff.mpr, TopologyByExample.UniformCone.weaklyLocallyCompactSpace_iff.mp⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.unique-sequential-limits-path-connected-implies-arc-connected» (X : Type _) [TopologicalSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
  TopologyByExample.injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.urysohn-implies-t2» (X : Type _) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-contractible-zero-dimensional-implies-baire» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    BaireSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T232 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-contractible-zero-dimensional-implies-countable-extent» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T354 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-contractible-zero-dimensional-implies-countably-metacompact» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T252 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-contractible-zero-dimensional-implies-homogeneous» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.HomogeneousSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T276 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-contractible-zero-dimensional-implies-normal» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    NormalSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T262 _ _ hn h1 inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-contractible-zero-dimensional-implies-weakly-lindelof» (X : Type _) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) [ZeroDimensionalSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
  Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T214 _ _ h1 hn inferInstance)

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-locally-compact-kc-implies-locally-relatively-compact» (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
  TopologyByExample.SizeThreeGapResolutions.locallyRelativelyCompactSpace_of_weaklyLocallyCompact_kc

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-locally-compact-kc-square-implies-t2» (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [TopologyByExample.KCSquare X] :
    T2Space X :=
  TopologyByExample.t2Space_of_weaklyLocallyCompactSpace_of_kcSquare

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
  TopologyByExample.firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-locally-compact-sigma-compact-implies-hemicompact» (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CompactTests.Hemicompact X :=
  TopologyByExample.CompactTests.weak_sigma_hemi

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X : Type _) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
  TopologyByExample.subsingleton_of_weaklyLocallyCompactSpace_of_t2Space_of_biconnectedSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-arc-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.InjectivelyPathConnectedSpace X) → (TopologyByExample.InjectivelyPathConnectedSpace Y) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.InjectivelyPathConnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.InjectivelyPathConnectedSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.injectivelyPathConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.injectivelyPathConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.injectivelyPathConnectedSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompactSpace X) → (CompactSpace Y) → (CompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (CompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (CompactSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.compactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.compactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.compactSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-completely-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompletelyNormalSpace X) → (CompletelyNormalSpace Y) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (CompletelyNormalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompletelyNormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (CompletelyNormalSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.completelyNormalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.completelyNormalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.completelyNormalSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-completely-regular» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompletelyRegularSpace X) → (CompletelyRegularSpace Y) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge X Y)) → (CompletelyRegularSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CompletelyRegularSpace (TopologyByExample.ClosedPointWedge X Y)) → (CompletelyRegularSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.completelyRegularSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.completelyRegularSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.completelyRegularSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PreconnectedSpace X) → (PreconnectedSpace Y) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (PreconnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PreconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (PreconnectedSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.preconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.preconnectedSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-countably-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CountablyCompactSpace X) → (CountablyCompactSpace Y) → (CountablyCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CountablyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (CountablyCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (CountablyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (CountablyCompactSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.countablyCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyCompactSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-countably-metacompact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyMetacompactSpace X) → (TopologyByExample.CountablyMetacompactSpace Y) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CountablyMetacompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.CountablyMetacompactSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.countablyMetacompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyMetacompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.countablyMetacompactSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-first-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FirstCountableTopology X) → (FirstCountableTopology Y) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge X Y)) → (FirstCountableTopology X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (FirstCountableTopology (TopologyByExample.ClosedPointWedge X Y)) → (FirstCountableTopology Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.firstCountableTopology_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.firstCountableTopology_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.firstCountableTopology_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-has-closed-point» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge X Y))) :=
  TopologyByExample.ClosedPointWedge.hasClosedPoint

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-lindelof» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LindelofSpace X) → (LindelofSpace Y) → (LindelofSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LindelofSpace (TopologyByExample.ClosedPointWedge X Y)) → (LindelofSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LindelofSpace (TopologyByExample.ClosedPointWedge X Y)) → (LindelofSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.lindelofSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.lindelofSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.lindelofSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-locally-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyConnectedSpace X) → (LocallyConnectedSpace Y) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (LocallyConnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (LocallyConnectedSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.locallyConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyConnectedSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-locally-path-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyPathConnectedSpace X) → (LocallyPathConnectedSpace Y) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (LocallyPathConnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (LocallyPathConnectedSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.locallyPathConnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyPathConnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.locallyPathConnectedSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-metrizable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.MetrizableSpace X) → (TopologicalSpace.MetrizableSpace Y) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.MetrizableSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.MetrizableSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.metrizableSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.metrizableSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.metrizableSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (NormalSpace X) → (NormalSpace Y) → (NormalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (NormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (NormalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (NormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (NormalSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.normalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.normalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.normalSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-paracompact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ParacompactSpace X) → (ParacompactSpace Y) → (ParacompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ParacompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (ParacompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ParacompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (ParacompactSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.paracompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.paracompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.paracompactSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-path-connected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.PathPreconnectedSpace Y) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.PathPreconnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologyByExample.PathPreconnectedSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.pathPreconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.pathPreconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.pathPreconnectedSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-perfectly-normal» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace Y) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (PerfectlyNormalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge X Y)) → (PerfectlyNormalSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.perfectlyNormalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.perfectlyNormalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.perfectlyNormalSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-regular» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (RegularSpace X) → (RegularSpace Y) → (RegularSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (RegularSpace (TopologyByExample.ClosedPointWedge X Y)) → (RegularSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (RegularSpace (TopologyByExample.ClosedPointWedge X Y)) → (RegularSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.regularSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.regularSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.regularSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-second-countable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SecondCountableTopology X) → (SecondCountableTopology Y) → (SecondCountableTopology (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SecondCountableTopology (TopologyByExample.ClosedPointWedge X Y)) → (SecondCountableTopology X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SecondCountableTopology (TopologyByExample.ClosedPointWedge X Y)) → (SecondCountableTopology Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.secondCountableTopology_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.secondCountableTopology_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.secondCountableTopology_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-separable» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.SeparableSpace X) → (TopologicalSpace.SeparableSpace Y) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.SeparableSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TopologicalSpace.SeparableSpace (TopologyByExample.ClosedPointWedge X Y)) → (TopologicalSpace.SeparableSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.separableSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.separableSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.separableSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-sequentially-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SeqCompactSpace X) → (SeqCompactSpace Y) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (SeqCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SeqCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (SeqCompactSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.seqCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.seqCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.seqCompactSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-sigma-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SigmaCompactSpace X) → (SigmaCompactSpace Y) → (SigmaCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SigmaCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (SigmaCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (SigmaCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (SigmaCompactSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.sigmaCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.sigmaCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.sigmaCompactSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-t0» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T0Space X) → (T0Space Y) → (T0Space (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T0Space (TopologyByExample.ClosedPointWedge X Y)) → (T0Space X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T0Space (TopologyByExample.ClosedPointWedge X Y)) → (T0Space Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t0Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t0Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t0Space_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-t1» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T1Space X) → (T1Space Y) → (T1Space (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T1Space (TopologyByExample.ClosedPointWedge X Y)) → (T1Space X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T1Space (TopologyByExample.ClosedPointWedge X Y)) → (T1Space Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t1Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t1Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t1Space_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-t2» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space X) → (T2Space Y) → (T2Space (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space (TopologyByExample.ClosedPointWedge X Y)) → (T2Space X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T2Space (TopologyByExample.ClosedPointWedge X Y)) → (T2Space Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t2Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t2Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t2Space_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-totally-disconnected» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallyDisconnectedSpace X) → (TotallyDisconnectedSpace Y) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TotallyDisconnectedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallyDisconnectedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TotallyDisconnectedSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.totallyDisconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallyDisconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallyDisconnectedSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-totally-separated» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallySeparatedSpace X) → (TotallySeparatedSpace Y) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TotallySeparatedSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (TotallySeparatedSpace (TopologyByExample.ClosedPointWedge X Y)) → (TotallySeparatedSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.totallySeparatedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallySeparatedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallySeparatedSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-urysohn» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T25Space X) → (T25Space Y) → (T25Space (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T25Space (TopologyByExample.ClosedPointWedge X Y)) → (T25Space X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (T25Space (TopologyByExample.ClosedPointWedge X Y)) → (T25Space Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t25Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t25Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t25Space_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-weakly-locally-compact» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (WeaklyLocallyCompactSpace X) → (WeaklyLocallyCompactSpace Y) → (WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (WeaklyLocallyCompactSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (WeaklyLocallyCompactSpace (TopologyByExample.ClosedPointWedge X Y)) → (WeaklyLocallyCompactSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.weaklyLocallyCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.weaklyLocallyCompactSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.weaklyLocallyCompactSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.wedge-zero-dimensional» (X : Type _) (Y : Type _) [TopologicalSpace X] [TopologicalSpace Y] :
    ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ZeroDimensionalSpace X) → (ZeroDimensionalSpace Y) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge X Y))) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (ZeroDimensionalSpace X)) ∧ ((TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasClosedPoint Y) → (ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge X Y)) → (ZeroDimensionalSpace Y)) :=
  ⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.zeroDimensionalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.zeroDimensionalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.zeroDimensionalSpace_iff.mp h).2⟩

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.well-filtered-t0-implies-d-space» (X : Type _) [TopologicalSpace X] [T0Space X] [TopologyByExample.WellFilteredSpace X] :
    TopologyByExample.DSpace X :=
  TopologyByExample.dSpace_of_wellFilteredSpace

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-implies-abelian-fundamental-group» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.AbelianFundamentalGroupSpace X :=
  TopologyByExample.LocalHomotopy.abelian_of_zeroDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-implies-aspherical» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.AsphericalSpace X :=
  TopologyByExample.LocalHomotopy.aspherical_of_zeroDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-implies-completely-regular» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    CompletelyRegularSpace X :=
  inferInstance

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-implies-connected-quasicomponents» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
  TopologyByExample.ConnectedQuasicomponents.of_zeroDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-implies-countable-dimensional» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.CountableDimensionalSpace X :=
  TopologyByExample.PolishSpaces.zeroDimensional_countableDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-implies-trivial-first-homology» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.TrivialFirstHomologySpace X :=
  TopologyByExample.LocalHomotopy.trivialFirst_of_zeroDimensional

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X : Type _) [TopologicalSpace X] [LindelofSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.DimAtMostOneSpace X :=
  TopologyByExample.PolishSpaces.zeroDimensional_lindelof_dimAtMostOne

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-lindelof-implies-ultraparacompact» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
  TopologyByExample.ultra_of_zero_lindelof

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [LocallyCompactSpace X] :
    PrespectralSpace X :=
  TopologyByExample.prespectralSpace_of_zeroDimensional_of_locallyCompact

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] :
    TopologyByExample.EmbeddableInRealLine X :=
  TopologyByExample.PolishSpaces.zeroDimensional_secondCountable_t1_embeddableInRealLine

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [SecondCountableTopology X] [T1Space X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  TopologyByExample.PolishSpaces.zeroDimensional_secondCountable_t1_linearlyOrderable

-- Retain uniform template binders, including unused topology instances for cardinality rules.
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
@[nolint unusedArguments]
theorem «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X : Type _) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] :
    TotallySeparatedSpace X :=
  inferInstance

end TopologyByExample.Slices.OtherProperties.Witnesses.Core
