/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.Qualitative
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.ForbiddenTriples.Cardinals
public import TopologyByExample.ForbiddenTriples.Games
public import TopologyByExample.ForbiddenTriples.GamesCompact
public import TopologyByExample.ForbiddenTriples.GamesFinite
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions0
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions1
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions2
public import TopologyByExample.ForbiddenTriples.Generated.Exclusions3
public import TopologyByExample.ForbiddenTriples.LocalChains
public import TopologyByExample.ForbiddenTriples.LocalCharts
public import TopologyByExample.ForbiddenTriples.LocalPaths
public import TopologyByExample.ForbiddenTriples.LocalSpheres
public import TopologyByExample.ForbiddenTriples.Orbits
public import TopologyByExample.ForbiddenTriples.Separation
public import TopologyByExample.ForbiddenTriples.SeparationExhaustion
public import TopologyByExample.ForbiddenTriples.SeparationRadial
public import TopologyByExample.ForbiddenTriples.SeparationSequences
public import TopologyByExample.ForbiddenTriples.SeparationTransitive
public import TopologyByExample.ForbiddenTriples.SeparationUniform
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.BaseLevels
public import TopologyByExample.Spaces.CocountableBouquet
public import TopologyByExample.Spaces.ColumnLimitProfile
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Theorems.AbelianOpenOrbits
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcJoining
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.BiconnectedSmallNormal
public import TopologyByExample.Theorems.BinaryCW
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWLefschetz
public import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ChaberCountablyCompact
public import TopologyByExample.Theorems.ChainBases
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ChartOrbits
public import TopologyByExample.Theorems.ChoquetPairs
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofinitePairs
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CollectionwisePairs
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
public import TopologyByExample.Theorems.CompactInterior
public import TopologyByExample.Theorems.CompactOpenBasisChoquet
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompatibleGroupSeparation
public import TopologyByExample.Theorems.CompleteLocallyConnected
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CompletelyMetrizableScatteredCard
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Consolidated.AffineRotations
public import TopologyByExample.Theorems.Consolidated.CantorOrbit
public import TopologyByExample.Theorems.Consolidated.Dimension
public import TopologyByExample.Theorems.Consolidated.DoubleMidset
public import TopologyByExample.Theorems.Consolidated.FreeBoolean
public import TopologyByExample.Theorems.Consolidated.FreeGroups
public import TopologyByExample.Theorems.Consolidated.GeneralPart03
public import TopologyByExample.Theorems.Consolidated.HomogeneousED
public import TopologyByExample.Theorems.Consolidated.OcaTrivial
public import TopologyByExample.Theorems.Consolidated.OkunevProduct
public import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability
public import TopologyByExample.Theorems.Consolidated.SobolewskiContinuum
public import TopologyByExample.Theorems.Consolidated.TbeOp0172
public import TopologyByExample.Theorems.Consolidated.TbeOp0221
public import TopologyByExample.Theorems.Consolidated.TbeOp0322
public import TopologyByExample.Theorems.Consolidated.TbeOp0838
public import TopologyByExample.Theorems.Consolidated.TbeOp0932
public import TopologyByExample.Theorems.Consolidated.TbeOp1003
public import TopologyByExample.Theorems.Consolidated.TbeOp3236
public import TopologyByExample.Theorems.Consolidated.TbeOp3311
public import TopologyByExample.Theorems.Consolidated.TbeOp4000
public import TopologyByExample.Theorems.Consolidated.TbeOp4204
public import TopologyByExample.Theorems.Consolidated.TreeLike
public import TopologyByExample.Theorems.Consolidated.TreeLikePart02
public import TopologyByExample.Theorems.Consolidated.WijsmanBaire
public import TopologyByExample.Theorems.ContractibleOrder
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountablyCompactRegular
public import TopologyByExample.Theorems.CountablyInfinite
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CuratedHundredResolutions
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.DieudonneRealcompact
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionCriteria
public import TopologyByExample.Theorems.DispersionHomotopy
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionT0
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.DoubleUltrafilterWeakHausdorff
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
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FiniteDimensionalSobriety
public import TopologyByExample.Theorems.FiniteHomotopyExamples
public import TopologyByExample.Theorems.FirstCountableGroup
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullParacompact
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GenericPairs
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HalfLineCharts
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.K3Pairs
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LindelofCharacterBound
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalArcCardinality
public import TopologyByExample.Theorems.LocalBaseBounds
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocallyPseudometrizableBaire
public import TopologyByExample.Theorems.LocallyRelativelyCompactStronglyParacompact
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NagataSmirnov
public import TopologyByExample.Theorems.NetworkPairs
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NoetherianDispersion
public import TopologyByExample.Theorems.NoetherianParacompact
public import TopologyByExample.Theorems.NoetherianSemiregular
public import TopologyByExample.Theorems.NoetherianValues
public import TopologyByExample.Theorems.NormalArcObstruction
public import TopologyByExample.Theorems.NormalCountablyMetacompact
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenOrbitDomain
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalExamples
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.PairDensity
public import TopologyByExample.Theorems.PairLoops
public import TopologyByExample.Theorems.PairVectors
public import TopologyByExample.Theorems.ParacompactSigmaLocallyFinite
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathClasses
public import TopologyByExample.Theorems.PathDispersionUltraconnected
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PiAlexandrov
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PiBounds
public import TopologyByExample.Theorems.PiCWLocal
public import TopologyByExample.Theorems.PiCech
public import TopologyByExample.Theorems.PiChains
public import TopologyByExample.Theorems.PiCharacter
public import TopologyByExample.Theorems.PiCharts
public import TopologyByExample.Theorems.PiCharts4
public import TopologyByExample.Theorems.PiChoquet
public import TopologyByExample.Theorems.PiChoquetMetric
public import TopologyByExample.Theorems.PiClass4
public import TopologyByExample.Theorems.PiClopens
public import TopologyByExample.Theorems.PiClosedPoints
public import TopologyByExample.Theorems.PiCofinite
public import TopologyByExample.Theorems.PiCollection
public import TopologyByExample.Theorems.PiCollectionMore
public import TopologyByExample.Theorems.PiCompact
public import TopologyByExample.Theorems.PiCompact4
public import TopologyByExample.Theorems.PiCompactCuts
public import TopologyByExample.Theorems.PiCompactF
public import TopologyByExample.Theorems.PiCompactHL
public import TopologyByExample.Theorems.PiCorson
public import TopologyByExample.Theorems.PiCount4
public import TopologyByExample.Theorems.PiCountable
public import TopologyByExample.Theorems.PiCut
public import TopologyByExample.Theorems.PiDevelopments
public import TopologyByExample.Theorems.PiDiagonal
public import TopologyByExample.Theorems.PiDoors
public import TopologyByExample.Theorems.PiEmbed4
public import TopologyByExample.Theorems.PiFocal
public import TopologyByExample.Theorems.PiFundamental
public import TopologyByExample.Theorems.PiGeneric
public import TopologyByExample.Theorems.PiGroupDiagonal
public import TopologyByExample.Theorems.PiGroups
public import TopologyByExample.Theorems.PiHomotopy
public import TopologyByExample.Theorems.PiKSpaces
public import TopologyByExample.Theorems.PiLarge
public import TopologyByExample.Theorems.PiLimits
public import TopologyByExample.Theorems.PiLocal
public import TopologyByExample.Theorems.PiLocalCharts
public import TopologyByExample.Theorems.PiLocalOrder
public import TopologyByExample.Theorems.PiMenger
public import TopologyByExample.Theorems.PiMonotone
public import TopologyByExample.Theorems.PiMonotoneComplete
public import TopologyByExample.Theorems.PiMonotoneShrink
public import TopologyByExample.Theorems.PiMoreOrdered
public import TopologyByExample.Theorems.PiNagami
public import TopologyByExample.Theorems.PiNetworkMetric
public import TopologyByExample.Theorems.PiOmega
public import TopologyByExample.Theorems.PiOrder4
public import TopologyByExample.Theorems.PiOrderTree
public import TopologyByExample.Theorems.PiOrdered
public import TopologyByExample.Theorems.PiOrdinalCozero
public import TopologyByExample.Theorems.PiOrdinals
public import TopologyByExample.Theorems.PiPartition
public import TopologyByExample.Theorems.PiPaths
public import TopologyByExample.Theorems.PiProx
public import TopologyByExample.Theorems.PiReal4
public import TopologyByExample.Theorems.PiRefinements
public import TopologyByExample.Theorems.PiSelection
public import TopologyByExample.Theorems.PiSeparation
public import TopologyByExample.Theorems.PiShrinking
public import TopologyByExample.Theorems.PiSmallConnected
public import TopologyByExample.Theorems.PiSmallNetworks
public import TopologyByExample.Theorems.PiSmirnov
public import TopologyByExample.Theorems.PiStar
public import TopologyByExample.Theorems.PiToronto
public import TopologyByExample.Theorems.PiUltra
public import TopologyByExample.Theorems.PiVectors
public import TopologyByExample.Theorems.PiWellBased
public import TopologyByExample.Theorems.PiWhitehead
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerContinuum
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PropertyCombinations
public import TopologyByExample.Theorems.ProximalCovers
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.SampleTrivialResolutions
public import TopologyByExample.Theorems.SemimetrizableProperties
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationPairs
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationQuotientProduct
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SigmaRelativelyCompact
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SmallHomotopy
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.SpreadNormal
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.StronglyConnectedCovering
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SumOpenPathComponents
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TorontoPairs
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TripleCW
public import TopologyByExample.Theorems.TripleCuts
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraHomotopy
public import TopologyByExample.Theorems.UltraconnectedDispersion
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrametricPairs
public import TopologyByExample.Theorems.UltranormalAndRealcompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.UniqueSequentialPaths
public import TopologyByExample.Theorems.WGroupEmbeddings
public import TopologyByExample.Theorems.WeakConvergence
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# pi-Base implications in the canonical vocabulary

GENERATED by `tools/gen_content_check.py` from `content/`. Do not edit by hand: change the
content and regenerate. The Python tests fail if this file is out of date.

Every theorem and every asserted property value of a space whose verification status in
`content/` is `lean` is stated here from the content (the property expressions of
`content/properties/`, instantiated at the space's Lean type or at the operator's Lean
construction) and proved by the declaration the content names, or by instance search. The
Mathlib declarations the content cites are checked for kind and module. If the content and the
Lean drift apart, `lake build` fails.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

-- Generated lines are not wrapped.
set_option linter.style.longLine false
-- The conditions on a family's parameters are bound by name (`h_<condition>`), so that proofs can
-- refer to them, whether or not a given proof does.
set_option linter.unusedVariables false
-- This validation-only module intentionally exports no named declarations.
set_option linter.privateModule false
-- Per-command style linters for hand-written source are a large share of this module's cost.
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

universe u v

open Set Filter Topology Cardinal

namespace TopologyByExample.Generated.ContentCheck.PiBase
-- Statements adapted from pi-Base/data (CC BY 4.0). See data/sources/pi-base/NOTICE.md.
-- Replay generator by Codex (OpenAI), directed by David R. MacIver.

-- compact-implies-countably-compact
private theorem rule0 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance

/-- pi-Base T000001. -/
public theorem T000001 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (CountablyCompactSpace X) := @rule0 X _
assert_standard_axioms T000001

-- countably-compact-implies-limit-point-compact
private theorem rule1 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_countablyCompactSpace

/-- pi-Base T000002. -/
public theorem T000002 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := @rule1 X _
assert_standard_axioms T000002

-- sequentially-compact-implies-countably-compact
private theorem rule2 (X : Type u) [TopologicalSpace X] [SeqCompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance

/-- pi-Base T000003. -/
public theorem T000003 (X : Type u) [TopologicalSpace X] :
    (SeqCompactSpace X) → (CountablyCompactSpace X) := @rule2 X _
assert_standard_axioms T000003

-- countably-compact-implies-pseudocompact
private theorem rule3 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.PseudocompactSpace X :=
    inferInstance

/-- pi-Base T000004. -/
public theorem T000004 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (TopologyByExample.PseudocompactSpace X) := @rule3 X _
assert_standard_axioms T000004

-- sigma-locally-compact-implies-sigma-compact
private theorem rule4 (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_sigmaLocallyCompact h1

-- sigma-locally-compact-implies-weakly-locally-compact
private theorem rule5 (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_sigmaLocallyCompact h1

-- weakly-locally-compact-sigma-compact-implies-hemicompact
private theorem rule6 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CompactTests.weak_sigma_hemi

/-- pi-Base T000005. -/
public theorem T000005 (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) → (TopologyByExample.CompactTests.Hemicompact X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : SigmaCompactSpace X := Classical.byContradiction fun h ↦ h (@rule4 X _ h0)
  have h3 : WeaklyLocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule5 X _ h0)
  exact h1 (@rule6 X _ h3 h2)
assert_standard_axioms T000005

-- compact-implies-locally-relatively-compact
private theorem rule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    inferInstance

/-- pi-Base T000006. -/
public theorem T000006 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (TopologyByExample.LocallyRelativelyCompactSpace X) := @rule7 X _
assert_standard_axioms T000006

-- locally-relatively-compact-implies-weakly-locally-compact
private theorem rule8 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance

/-- pi-Base T000007. -/
public theorem T000007 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyRelativelyCompactSpace X) → (WeaklyLocallyCompactSpace X) := @rule8 X _
assert_standard_axioms T000007

/-- pi-Base T000008. -/
public theorem T000008 (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) → (WeaklyLocallyCompactSpace X) := @rule5 X _
assert_standard_axioms T000008

-- compact-implies-sigma-compact
private theorem rule9 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
    inferInstance

-- compact-implies-weakly-locally-compact
private theorem rule10 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance

-- sigma-compact-weakly-locally-compact-implies-sigma-locally-compact
private theorem rule11 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace

/-- pi-Base T000009. -/
public theorem T000009 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : SigmaCompactSpace X := Classical.byContradiction fun h ↦ h (@rule9 X _ h0)
  have h3 : WeaklyLocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule10 X _ h0)
  exact h1 (@rule11 X _ h2 h3)
assert_standard_axioms T000009

-- extremally-disconnected-locally-hausdorff-implies-sequentially-discrete
private theorem rule12 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [TopologyByExample.LocallyHausdorffSpace X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.seq_of_local_ed

/-- pi-Base T000010. -/
public theorem T000010 (X : Type u) [TopologicalSpace X] :
    (ExtremallyDisconnected X) → (TopologyByExample.LocallyHausdorffSpace X) → (TopologyByExample.SequentiallyDiscreteSpace X) := @rule12 X _
assert_standard_axioms T000010

-- countable-k-network-implies-countable-network
private theorem rule13 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.CountableKNetwork.network

/-- pi-Base T000011. -/
public theorem T000011 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableKNetwork X) → (TopologyByExample.CountableNetwork X) := @rule13 X _
assert_standard_axioms T000011

-- fully-t4-implies-paracompact
private theorem rule14 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    ParacompactSpace X :=
    TopologyByExample.FullyT4Space.paracompactSpace

/-- pi-Base T000012. -/
public theorem T000012 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FullyT4Space X) → (ParacompactSpace X) := @rule14 X _
assert_standard_axioms T000012

-- compact-implies-paracompact
private theorem rule15 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace

-- paracompact-weakly-locally-compact-implies-strongly-paracompact
private theorem rule16 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [WeaklyLocallyCompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.strong_of_paracompact

/-- pi-Base T000013. -/
public theorem T000013 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (TopologyByExample.StronglyParacompactSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule15 X _ h0)
  have h3 : WeaklyLocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule10 X _ h0)
  exact h1 (@rule16 X _ h2 h3)
assert_standard_axioms T000013

-- paracompact-implies-metacompact
private theorem rule17 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
    inferInstance

/-- pi-Base T000014. -/
public theorem T000014 (X : Type u) [TopologicalSpace X] :
    (ParacompactSpace X) → (TopologyByExample.MetacompactSpace X) := @rule17 X _
assert_standard_axioms T000014

-- paracompact-implies-countably-paracompact
private theorem rule18 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance

/-- pi-Base T000015. -/
public theorem T000015 (X : Type u) [TopologicalSpace X] :
    (ParacompactSpace X) → (TopologyByExample.CountablyParacompactSpace X) := @rule18 X _
assert_standard_axioms T000015

-- submetacompact-implies-countably-metacompact
private theorem rule19 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    TopologyByExample.Refinements.countablyMetacompact_of_submeta

/-- pi-Base T000016. -/
public theorem T000016 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SubmetacompactSpace X) → (TopologyByExample.CountablyMetacompactSpace X) := @rule19 X _
assert_standard_axioms T000016

-- countably-compact-implies-countably-paracompact
private theorem rule20 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance

/-- pi-Base T000017. -/
public theorem T000017 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (TopologyByExample.CountablyParacompactSpace X) := @rule20 X _
assert_standard_axioms T000017

-- countably-paracompact-implies-countably-metacompact
private theorem rule21 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    inferInstance

/-- pi-Base T000018. -/
public theorem T000018 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyParacompactSpace X) → (TopologyByExample.CountablyMetacompactSpace X) := @rule21 X _
assert_standard_axioms T000018

-- t1-limit-point-compact-implies-countably-compact
private theorem rule22 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_limitPointCompact h2

/-- pi-Base T000019. -/
public theorem T000019 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (CountablyCompactSpace X) := @rule22 X _
assert_standard_axioms T000019

-- pseudometrizable-implies-sigma-locally-finite-base
private theorem rule23 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.sigmaLocallyFiniteBase_of_pseudoMetrizableSpace

/-- pi-Base T000020. -/
public theorem T000020 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.PseudoMetrizableSpace X) → (TopologyByExample.SigmaLocallyFiniteBase X) := @rule23 X _
assert_standard_axioms T000020

-- separable-implies-countable-chain-condition
private theorem rule24 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace

/-- pi-Base T000021. -/
public theorem T000021 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := @rule24 X _
assert_standard_axioms T000021

-- anticompact-countable-network-implies-countable-k-network
private theorem rule25 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.CountableKNetwork.of_anticompact

-- countable-implies-countable-network
private theorem rule26 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.CountableNetwork.of_countable

/-- pi-Base T000022. -/
public theorem T000022 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (Countable X) → (TopologyByExample.CountableKNetwork X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(TopologyByExample.CountableNetwork X) := fun h ↦ h2 (@rule25 X _ h0 h)
  exact h3 (@rule26 X _ h1)
assert_standard_axioms T000022

-- regular-sigma-locally-finite-base-implies-pseudometrizable
private theorem rule27 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.pseudoMetrizableSpace_of_sigmaLocallyFiniteBase

/-- pi-Base T000023. -/
public theorem T000023 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (TopologyByExample.SigmaLocallyFiniteBase X) → (TopologicalSpace.PseudoMetrizableSpace X) := @rule27 X _
assert_standard_axioms T000023

-- separable-meta-lindelof-implies-lindelof
private theorem rule28 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.MetaLindelofSpace X] :
    LindelofSpace X :=
    TopologyByExample.lindelof_of_separable_metaLindelof

/-- pi-Base T000024. -/
public theorem T000024 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.MetaLindelofSpace X) → (TopologicalSpace.SeparableSpace X) → (LindelofSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule28 X _ h1 h0)
assert_standard_axioms T000024

-- topological-manifold-implies-locally-n-euclidean
private theorem rule29 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.dimension h1

/-- pi-Base T000025. -/
public theorem T000025 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Manifold false X) → (TopologyByExample.LocalModels.Fixed false X) := @rule29 X _
assert_standard_axioms T000025

-- conditions-imply-normal-hausdorff
private theorem rule30 (X : Type u) [TopologicalSpace X] [NormalSpace X] [T2Space X] :
    NormalSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.intro

-- paracompact-t2-implies-normal
private theorem rule31 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space

-- regular-lindelof-implies-paracompact
private theorem rule32 (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_regularSpace_of_lindelofSpace

-- sigma-compact-implies-lindelof
private theorem rule33 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance

-- t2-weakly-locally-compact-implies-regular
private theorem rule34 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance

/-- pi-Base T000026. -/
public theorem T000026 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) → (NormalSpace X ∧ T2Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(NormalSpace X) := fun h ↦ h2 (@rule30 X _ h h0)
  have h4 : ¬(ParacompactSpace X) := fun h ↦ h3 (@rule31 X _ h h0)
  have h5 : SigmaCompactSpace X := Classical.byContradiction fun h ↦ h (@rule4 X _ h1)
  have h6 : LindelofSpace X := Classical.byContradiction fun h ↦ h (@rule33 X _ h5)
  have h7 : ¬(RegularSpace X) := fun h ↦ h4 (@rule32 X _ h h6)
  have h8 : WeaklyLocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule5 X _ h1)
  exact h7 (@rule34 X _ h0 h8)
assert_standard_axioms T000026

-- weakly-locally-compact-r1-implies-completely-regular
private theorem rule35 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [R1Space X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegular_of_weak_r1

/-- pi-Base T000027. -/
public theorem T000027 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (R1Space X) → (CompletelyRegularSpace X) := @rule35 X _
assert_standard_axioms T000027

-- conditions-imply-regular-hausdorff
private theorem rule36 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.RegularHausdorff.intro

-- first-countable-t2-countably-compact-implies-regular
private theorem rule37 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T2Space X] [CountablyCompactSpace X] :
    RegularSpace X :=
    TopologyByExample.regularSpace_of_firstCountableTopology_of_countablyCompactSpace

/-- pi-Base T000028. -/
public theorem T000028 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (CountablyCompactSpace X) → (FirstCountableTopology X) → (RegularSpace X ∧ T2Space X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : ¬(RegularSpace X) := fun h ↦ h3 (@rule36 X _ h h0)
  exact h4 (@rule37 X _ h2 h0 h1)
assert_standard_axioms T000028

-- countable-network-implies-sigma-locally-finite-network
private theorem rule38 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.SigmaLocallyFiniteNetwork.of_countable

/-- pi-Base T000029. -/
public theorem T000029 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableNetwork X) → (TopologyByExample.SigmaLocallyFiniteNetwork X) := @rule38 X _
assert_standard_axioms T000029

-- regular-lindelof-implies-strongly-paracompact
private theorem rule39 (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.SatV1.stronglyParacompactSpace_of_regular_lindelof

/-- pi-Base T000030. -/
public theorem T000030 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (LindelofSpace X) → (TopologyByExample.StronglyParacompactSpace X) := @rule39 X _
assert_standard_axioms T000030

-- locally-n-euclidean-t2-second-countable-implies-topological-manifold
private theorem rule40 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [T2Space X] [SecondCountableTopology X] :
    TopologyByExample.LocalModels.Manifold false X :=
    TopologyByExample.LocalModels.manifold h1

/-- pi-Base T000031. -/
public theorem T000031 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Fixed false X) → (T2Space X) → (SecondCountableTopology X) → (TopologyByExample.LocalModels.Manifold false X) := @rule40 X _
assert_standard_axioms T000031

-- urysohn-implies-t2
private theorem rule41 (X : Type u) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
    inferInstance

/-- pi-Base T000032. -/
public theorem T000032 (X : Type u) [TopologicalSpace X] :
    (T25Space X) → (T2Space X) := @rule41 X _
assert_standard_axioms T000032

-- closed-retracts-implies-t1
private theorem rule42 (X : Type u) [TopologicalSpace X] [TopologyByExample.ClosedRetracts X] :
    T1Space X :=
    TopologyByExample.t1_of_closedRetracts

-- d-space-implies-t0
private theorem rule43 (X : Type u) [TopologicalSpace X] [TopologyByExample.DSpace X] :
    T0Space X :=
    TopologyByExample.t0Space_of_dSpace

-- regular-hausdorff-implies-regular
private theorem rule44 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) :
    RegularSpace X :=
    TopologyByExample.PropertyCombinations.RegularHausdorff.toRegular h1

-- regular-hausdorff-implies-t2
private theorem rule45 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.RegularHausdorff.toT2 h1

-- t0-regular-implies-urysohn
private theorem rule46 (X : Type u) [TopologicalSpace X] [T0Space X] [RegularSpace X] :
    T25Space X :=
    TopologyByExample.t25Space_of_t0Space_of_regularSpace

-- t1-implies-d-space
private theorem rule47 (X : Type u) [TopologicalSpace X] [T1Space X] :
    TopologyByExample.DSpace X :=
    TopologyByExample.dSpace_of_t1Space

-- t2-implies-closed-retracts
private theorem rule48 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.ClosedRetracts X :=
    TopologyByExample.closedRetracts_of_t2

/-- pi-Base T000033. -/
public theorem T000033 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X ∧ T2Space X) → (T25Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule44 X _ h0)
  have h3 : T2Space X := Classical.byContradiction fun h ↦ h (@rule45 X _ h0)
  have h4 : ¬(T0Space X) := fun h ↦ h1 (@rule46 X _ h h2)
  have h5 : ¬(TopologyByExample.DSpace X) := fun h ↦ h4 (@rule43 X _ h)
  have h6 : ¬(T1Space X) := fun h ↦ h5 (@rule47 X _ h)
  have h7 : ¬(TopologyByExample.ClosedRetracts X) := fun h ↦ h6 (@rule42 X _ h)
  exact h7 (@rule48 X _ h3)
assert_standard_axioms T000033

-- sigma-locally-finite-k-network-implies-sigma-locally-finite-network
private theorem rule49 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteKNetwork X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.network

/-- pi-Base T000034. -/
public theorem T000034 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteKNetwork X) → (TopologyByExample.SigmaLocallyFiniteNetwork X) := @rule49 X _
assert_standard_axioms T000034

-- completely-regular-implies-regular
private theorem rule50 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance

/-- pi-Base T000035. -/
public theorem T000035 (X : Type u) [TopologicalSpace X] :
    (CompletelyRegularSpace X) → (RegularSpace X) := @rule50 X _
assert_standard_axioms T000035

-- completely-normal-implies-normal
private theorem rule51 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance

/-- pi-Base T000036. -/
public theorem T000036 (X : Type u) [TopologicalSpace X] :
    (CompletelyNormalSpace X) → (NormalSpace X) := @rule51 X _
assert_standard_axioms T000036

-- normal-r0-implies-completely-regular
private theorem rule52 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance

/-- pi-Base T000037. -/
public theorem T000037 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X) → (R0Space X) → (CompletelyRegularSpace X) := @rule52 X _
assert_standard_axioms T000037

-- ultraconnected-implies-path-connected
private theorem rule53 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    inferInstance

/-- pi-Base T000038. -/
public theorem T000038 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.PathPreconnectedSpace X) := @rule53 X _
assert_standard_axioms T000038

-- arc-connected-implies-path-connected
private theorem rule54 (X : Type u) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    inferInstance

/-- pi-Base T000039. -/
public theorem T000039 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.InjectivelyPathConnectedSpace X) → (TopologyByExample.PathPreconnectedSpace X) := @rule54 X _
assert_standard_axioms T000039

-- path-connected-implies-connected
private theorem rule55 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance

/-- pi-Base T000040. -/
public theorem T000040 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PathPreconnectedSpace X) → (PreconnectedSpace X) := @rule55 X _
assert_standard_axioms T000040

-- alexandrov-implies-b-space
private theorem rule56 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.BSpace X :=
    TopologyByExample.bSpace_of_alexandrovDiscrete

-- anticompact-locally-hausdorff-implies-k1-hausdorff
private theorem rule57 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T425 _ _ inferInstance hn inferInstance)

-- at-least-four-points-implies-at-least-three-points
private theorem rule58 (X : Type u) (h1 : 4 ≤ Cardinal.mk X) :
    3 ≤ Cardinal.mk X :=
    TopologyByExample.SmallCardinalities.three_of_four h1

-- at-least-three-points-implies-nontrivial
private theorem rule59 (X : Type u) (h1 : 3 ≤ Cardinal.mk X) :
    ¬(Subsingleton X) :=
    TopologyByExample.SmallCardinalities.not_subsingleton h1

-- b-space-implies-c-space
private theorem rule60 (X : Type u) [TopologicalSpace X] [TopologyByExample.BSpace X] :
    TopologyByExample.CSpace X :=
    TopologyByExample.cSpace_of_bSpace

-- c-space-implies-lc
private theorem rule61 (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    LocallyContractibleSpace (X) :=
    TopologyByExample.LocalHomotopy.lc_of_cSpace

-- compact-implies-k-omega-1-space
private theorem rule62 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    TopologyByExample.CompactTests.KOmega false X :=
    TopologyByExample.CompactTests.compact_omega

-- countable-t1-second-category-implies-isolated-point
private theorem rule63 (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] (h3 : ¬ IsMeagre (Set.univ : Set X)) :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.hasIsolatedPoint_of_countable_of_not_isMeagre_univ h3

-- empty-implies-locally-half-line
private theorem rule64 (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) :=
    TopologyByExample.LocalModels.charts_empty

-- empty-implies-subsingleton
private theorem rule65 (X : Type u) [IsEmpty X] :
    Subsingleton X :=
    inferInstance

-- finite-implies-alexandrov
private theorem rule66 (X : Type u) [TopologicalSpace X] [Finite X] :
    AlexandrovDiscrete X :=
    Finite.toAlexandrovDiscrete

-- finite-implies-anticompact
private theorem rule67 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.AnticompactSpace.of_finite

-- finite-implies-compact
private theorem rule68 (X : Type u) [TopologicalSpace X] [Finite X] :
    CompactSpace X :=
    Finite.compactSpace

-- finite-implies-countable
private theorem rule69 (X : Type u) [Finite X] :
    Countable X :=
    inferInstance

-- has-dispersion-point-lc-implies-second-category
private theorem rule70 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : LocallyContractibleSpace (X)) :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T248 _ _ inferInstance h2 hn)

-- infinite-implies-at-least-four-points
private theorem rule71 (X : Type u) (h1 : ¬(Finite X)) :
    4 ≤ Cardinal.mk X :=
    TopologyByExample.SmallCardinalities.four_of_not_finite h1

-- k-omega-1-space-k1-hausdorff-implies-closed-retracts
private theorem rule72 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T699 _ _ hn h1 inferInstance)

-- locally-euclidean-half-space-implies-locally-metrizable
private theorem rule73 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocalModels.Variable.local_metric_space h1

-- locally-half-line-implies-locally-n-euclidean-half-space
private theorem rule74 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.half_fixed h1

-- locally-half-line-implies-not-has-isolated-point
private theorem rule75 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    ¬(TopologyByExample.HasIsolatedPoint X) :=
    TopologyByExample.LocalModels.charts_no_isolated h1

-- locally-metrizable-implies-locally-hausdorff
private theorem rule76 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyMetrizableSpace.locally_hausdorff

-- locally-n-euclidean-half-space-implies-locally-euclidean-half-space
private theorem rule77 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) :
    TopologyByExample.LocalModels.Variable true X :=
    TopologyByExample.LocalModels.Fixed.variable h1

/-- pi-Base T000041. -/
public theorem T000041 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasDispersionPoint X) → (¬(IsEmpty X)) := by
  intro h0 h1
  have h2 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) := Classical.byContradiction fun h ↦ h (@rule64 X _ h1)
  have h3 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule65 X h1)
  have h4 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule59 X h h3
  have h5 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h4 (@rule58 X h)
  have h6 : Finite X := Classical.byContradiction fun h ↦ h5 (@rule71 X h)
  have h7 : AlexandrovDiscrete X := Classical.byContradiction fun h ↦ h (@rule66 X _ h6)
  have h8 : TopologyByExample.BSpace X := Classical.byContradiction fun h ↦ h (@rule56 X _ h7)
  have h9 : TopologyByExample.CSpace X := Classical.byContradiction fun h ↦ h (@rule60 X _ h8)
  have h10 : LocallyContractibleSpace (X) := Classical.byContradiction fun h ↦ h (@rule61 X _ h9)
  have h11 : TopologyByExample.AnticompactSpace X := Classical.byContradiction fun h ↦ h (@rule67 X _ h6)
  have h12 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule68 X _ h6)
  have h13 : TopologyByExample.CompactTests.KOmega false X := Classical.byContradiction fun h ↦ h (@rule62 X _ h12)
  have h14 : Countable X := Classical.byContradiction fun h ↦ h (@rule69 X h6)
  have h15 : ¬ IsMeagre (Set.univ : Set X) := Classical.byContradiction fun h ↦ h (@rule70 X _ h0 h10)
  have h16 : TopologyByExample.LocalModels.Fixed true X := Classical.byContradiction fun h ↦ h (@rule74 X _ h2)
  have h17 : ¬(TopologyByExample.HasIsolatedPoint X) := fun h ↦ @rule75 X _ h2 h
  have h18 : ¬(T1Space X) := fun h ↦ h17 (@rule63 X _ h14 h h15)
  have h19 : ¬(TopologyByExample.ClosedRetracts X) := fun h ↦ h18 (@rule42 X _ h)
  have h20 : ¬(TopologyByExample.CompactTests.KOneHausdorff X) := fun h ↦ h19 (@rule72 X _ h13 h)
  have h21 : ¬(TopologyByExample.LocallyHausdorffSpace X) := fun h ↦ h20 (@rule57 X _ h11 h)
  have h22 : ¬(TopologyByExample.LocallyMetrizableSpace X) := fun h ↦ h21 (@rule76 X _ h)
  have h23 : ¬(TopologyByExample.LocalModels.Variable true X) := fun h ↦ h22 (@rule73 X _ h)
  exact h23 (@rule77 X _ h16)
assert_standard_axioms T000041

-- admits-topological-group-structure-implies-bihomogeneous
private theorem rule78 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

-- bihomogeneous-implies-homogeneous
private theorem rule79 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous

-- cech-complete-countable-network-implies-gdelta-diagonal
private theorem rule80 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [TopologyByExample.CountableNetwork X] :
    IsGδ (Set.diagonal X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T343 _ _ inferInstance inferInstance hn)

-- completely-metrizable-implies-cech-complete
private theorem rule81 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologyByExample.CechCompleteSpace X :=
    TopologyByExample.CechCompleteSpace.of_completelyMetrizable

-- discrete-implies-completely-metrizable
private theorem rule82 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology

-- discrete-implies-van-douwen-d-space
private theorem rule83 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_4 _ _ inferInstance hn)

-- discrete-nonempty-implies-admits-topological-group-structure
private theorem rule84 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.discrete_nonempty_admitsTopologicalGroupStructure

-- gdelta-diagonal-implies-gdelta-points
private theorem rule85 (X : Type u) [TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_gdeltaDiagonal h1

-- gdelta-points-implies-t1
private theorem rule86 (X : Type u) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) :
    T1Space X :=
    TopologyByExample.t1Space_of_gdeltaPoints h1

-- homogeneous-van-douwen-d-space-implies-t1
private theorem rule87 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    T1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_2 _ _ inferInstance h2 hn)

/-- pi-Base T000042. -/
public theorem T000042 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (T1Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologicalSpace.IsCompletelyMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule82 X _ h0)
  have h3 : TopologyByExample.CechCompleteSpace X := Classical.byContradiction fun h ↦ h (@rule81 X _ h2)
  have h4 : TopologyByExample.VanDouwenDSpace (X) := Classical.byContradiction fun h ↦ h (@rule83 X _ h0)
  have h5 : ¬(∀ x : X, IsGδ ({x} : Set X)) := fun h ↦ h1 (@rule86 X _ h)
  have h6 : ¬(IsGδ (Set.diagonal X)) := fun h ↦ h5 (@rule85 X _ h)
  have h7 : ¬(TopologyByExample.CountableNetwork X) := fun h ↦ h6 (@rule80 X _ h3 h)
  have h8 : ¬(Countable X) := fun h ↦ h7 (@rule26 X _ h)
  have h9 : ¬(Finite X) := fun h ↦ h8 (@rule69 X h)
  have h10 : ¬(TopologyByExample.HomogeneousSpace X) := fun h ↦ h1 (@rule87 X _ h h4)
  have h11 : ¬(TopologyByExample.BihomogeneousSpace X) := fun h ↦ h10 (@rule79 X _ h)
  have h12 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := fun h ↦ h11 (@rule78 X _ h)
  have h13 : IsEmpty X := Classical.byContradiction fun h ↦ h12 (@rule84 X _ h0 (not_isEmpty_iff.mp h))
  have h14 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule65 X h13)
  have h15 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule59 X h h14
  have h16 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h15 (@rule58 X h)
  exact h16 (@rule71 X h9)
assert_standard_axioms T000042

-- scattered-t1-implies-totally-disconnected
private theorem rule88 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] :
    TotallyDisconnectedSpace X :=
    inferInstance

/-- pi-Base T000043. -/
public theorem T000043 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (TopologyByExample.ScatteredSpace X) → (TotallyDisconnectedSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule88 X _ h1 h0)
assert_standard_axioms T000043

-- alexandrov-implies-locally-path-connected
private theorem rule89 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyPathConnectedSpace X :=
    inferInstance

-- alexandrov-r0-implies-zero-dimensional
private theorem rule90 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [R0Space X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensional_of_alexandrov_r0

-- developable-implies-r0
private theorem rule91 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] :
    R0Space X :=
    TopologyByExample.Develop.r0

-- locally-connected-zero-dimensional-implies-extremally-disconnected
private theorem rule92 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    ExtremallyDisconnected X :=
    TopologyByExample.LocalBaseBounds.extremallyDisconnected

-- locally-path-connected-implies-locally-connected
private theorem rule93 (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    LocallyConnectedSpace X :=
    inferInstance

-- partition-topology-implies-alexandrov
private theorem rule94 (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.PartitionTopologySpace.alexandrov

-- partition-topology-implies-pseudometrizable
private theorem rule95 (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.PartitionTopologySpace.pseudoMetrizable

-- pseudometrizable-implies-developable
private theorem rule96 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.pseudometric

/-- pi-Base T000044. -/
public theorem T000044 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PartitionTopologySpace X) → (ExtremallyDisconnected X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : AlexandrovDiscrete X := Classical.byContradiction fun h ↦ h (@rule94 X _ h0)
  have h3 : LocallyPathConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule89 X _ h2)
  have h4 : LocallyConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule93 X _ h3)
  have h5 : ¬(ZeroDimensionalSpace X) := fun h ↦ h1 (@rule92 X _ h4 h)
  have h6 : ¬(R0Space X) := fun h ↦ h5 (@rule90 X _ h2 h)
  have h7 : ¬(TopologyByExample.Develop.Developable X) := fun h ↦ h6 (@rule91 X _ h)
  have h8 : TopologicalSpace.PseudoMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule95 X _ h0)
  exact h7 (@rule96 X _ h8)
assert_standard_axioms T000044

-- extremally-disconnected-t2-implies-totally-separated
private theorem rule97 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] :
    TotallySeparatedSpace X :=
    TopologyByExample.ExtremallyDisconnected.totallySeparatedSpace

/-- pi-Base T000045. -/
public theorem T000045 (X : Type u) [TopologicalSpace X] :
    (ExtremallyDisconnected X) → (T2Space X) → (TotallySeparatedSpace X) := @rule97 X _
assert_standard_axioms T000045

-- totally-separated-implies-totally-disconnected
private theorem rule98 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TotallyDisconnectedSpace X :=
    inferInstance

/-- pi-Base T000046. -/
public theorem T000046 (X : Type u) [TopologicalSpace X] :
    (TotallySeparatedSpace X) → (TotallyDisconnectedSpace X) := @rule98 X _
assert_standard_axioms T000046

-- totally-disconnected-implies-totally-path-disconnected
private theorem rule99 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    inferInstance

/-- pi-Base T000047. -/
public theorem T000047 (X : Type u) [TopologicalSpace X] :
    (TotallyDisconnectedSpace X) → (TopologyByExample.TotallyPathDisconnectedSpace X) := @rule99 X _
assert_standard_axioms T000047

-- totally-separated-implies-functionally-hausdorff
private theorem rule100 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance

/-- pi-Base T000048. -/
public theorem T000048 (X : Type u) [TopologicalSpace X] :
    (TotallySeparatedSpace X) → (TopologyByExample.FunctionallyHausdorffSpace X) := @rule100 X _
assert_standard_axioms T000048

-- totally-path-disconnected-implies-t1
private theorem rule101 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    T1Space X :=
    inferInstance

/-- pi-Base T000049. -/
public theorem T000049 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TotallyPathDisconnectedSpace X) → (T1Space X) := @rule101 X _
assert_standard_axioms T000049

-- separable-t2-implies-cardinality-at-most-2-to-c
private theorem rule102 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [T2Space X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_of_separable_t2

/-- pi-Base T000050. -/
public theorem T000050 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (TopologicalSpace.SeparableSpace X) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule102 X _ h1 h0)
assert_standard_axioms T000050

-- open-sets-meet-locally-connected
private theorem rule103 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_preirreducibleSpace

/-- pi-Base T000051. -/
public theorem T000051 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (LocallyConnectedSpace X) := @rule103 X _
assert_standard_axioms T000051

-- connected-totally-disconnected-implies-subsingleton
private theorem rule104 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    Subsingleton X :=
    subsingleton_of_preconnected_totallyDisconnected

/-- pi-Base T000052. -/
public theorem T000052 (X : Type u) [TopologicalSpace X] :
    (TotallyDisconnectedSpace X) → (¬(Subsingleton X)) → (¬(PreconnectedSpace X)) := by
  intro h0 h1 h2
  exact h1 (@rule104 X _ h2 h0)
assert_standard_axioms T000052

-- lindelof-weakly-locally-compact-implies-sigma-compact
private theorem rule105 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace

/-- pi-Base T000053. -/
public theorem T000053 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (WeaklyLocallyCompactSpace X) → (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : SigmaCompactSpace X := Classical.byContradiction fun h ↦ h (@rule105 X _ h0 h1)
  exact h2 (@rule11 X _ h3 h1)
assert_standard_axioms T000053

-- zero-dimensional-implies-completely-regular
private theorem rule106 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    CompletelyRegularSpace X :=
    inferInstance

/-- pi-Base T000054. -/
public theorem T000054 (X : Type u) [TopologicalSpace X] :
    (ZeroDimensionalSpace X) → (CompletelyRegularSpace X) := @rule106 X _
assert_standard_axioms T000054

-- cosmic-implies-countable-network
private theorem rule107 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.Networks.Cosmic.network h1

/-- pi-Base T000055. -/
public theorem T000055 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) → (TopologyByExample.CountableNetwork X) := @rule107 X _
assert_standard_axioms T000055

-- embeds-in-w-group-implies-completely-regular
private theorem rule108 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] :
    CompletelyRegularSpace X :=
    TopologyByExample.EmbedsInWGroup.completelyRegular

-- hereditarily-paracompact-implies-paracompact
private theorem rule109 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact

-- normal-paracompact-implies-fully-t4
private theorem rule110 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace

-- paracompact-regular-implies-normal
private theorem rule111 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [RegularSpace X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_regularSpace

-- pseudometrizable-implies-embeds-in-w-group
private theorem rule112 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    TopologyByExample.PointGames.pseudometrizable_group

-- pseudometrizable-implies-hereditarily-paracompact
private theorem rule113 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f11_3 _ _ inferInstance hn)

/-- pi-Base T000056. -/
public theorem T000056 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.PseudoMetrizableSpace X) → (TopologyByExample.FullyT4Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.EmbedsInWGroup X := Classical.byContradiction fun h ↦ h (@rule112 X _ h0)
  have h3 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule108 X _ h2)
  have h4 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule50 X _ h3)
  have h5 : TopologyByExample.HereditarilyParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule113 X _ h0)
  have h6 : ParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule109 X _ h5)
  have h7 : ¬(NormalSpace X) := fun h ↦ h1 (@rule110 X _ h h6)
  exact h7 (@rule111 X _ h6 h4)
assert_standard_axioms T000056

-- locally-pseudometrizable-implies-first-countable
private theorem rule114 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.firstCountable

/-- pi-Base T000057. -/
public theorem T000057 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyPseudoMetrizableSpace X) → (FirstCountableTopology X) := @rule114 X _
assert_standard_axioms T000057

-- weakly-locally-compact-implies-k1-space
private theorem rule115 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] :
    CompactlyCoherentSpace X :=
    inferInstance

/-- pi-Base T000058. -/
public theorem T000058 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (CompactlyCoherentSpace X) := @rule115 X _
assert_standard_axioms T000058

-- sequential-implies-k2-space
private theorem rule116 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    CompactlyGeneratedSpace X :=
    TopologyByExample.compactlyGenerated_of_sequential

/-- pi-Base T000059. -/
public theorem T000059 (X : Type u) [TopologicalSpace X] :
    (SequentialSpace X) → (CompactlyGeneratedSpace X) := @rule116 X _
assert_standard_axioms T000059

-- k1-space-k1-hausdorff-implies-k3-space
private theorem rule117 (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.one_three

/-- pi-Base T000060. -/
public theorem T000060 (X : Type u) [TopologicalSpace X] :
    (CompactlyCoherentSpace X) → (TopologyByExample.CompactTests.KOneHausdorff X) → (TopologyByExample.CompactTests.KThree X) := @rule117 X _
assert_standard_axioms T000060

-- regular-hausdorff-countable-network-implies-cosmic
private theorem rule118 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.CountableNetwork X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X :=
    TopologyByExample.Networks.Cosmic.intro h1

/-- pi-Base T000061. -/
public theorem T000061 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableNetwork X) → (RegularSpace X ∧ T2Space X) → ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule118 X _ h1 h0)
assert_standard_axioms T000061

-- weakly-lindelof-sigma-locally-finite-base-implies-second-countable
private theorem rule119 (X : Type u) [TopologicalSpace X] [TopologyByExample.WeaklyLindelofSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
    TopologyByExample.WeaklyLindelofSpace.second_countable

/-- pi-Base T000062. -/
public theorem T000062 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteBase X) → (TopologyByExample.WeaklyLindelofSpace X) → (SecondCountableTopology X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule119 X _ h1 h0)
assert_standard_axioms T000062

-- locally-arc-connected-implies-locally-path-connected
private theorem rule120 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    inferInstance

/-- pi-Base T000063. -/
public theorem T000063 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyInjectivelyPathConnectedSpace X) → (LocallyPathConnectedSpace X) := @rule120 X _
assert_standard_axioms T000063

/-- pi-Base T000064. -/
public theorem T000064 (X : Type u) [TopologicalSpace X] :
    (LocallyPathConnectedSpace X) → (LocallyConnectedSpace X) := @rule93 X _
assert_standard_axioms T000064

-- metrizable-weakly-locally-compact-implies-completely-metrizable
private theorem rule121 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace

/-- pi-Base T000065. -/
public theorem T000065 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (TopologicalSpace.MetrizableSpace X) → (TopologicalSpace.IsCompletelyMetrizableSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule121 X _ h1 h0)
assert_standard_axioms T000065

-- linearly-orderable-implies-go-space
private theorem rule122 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.GeneralizedOrderedSpace X :=
    TopologyByExample.generalizedOrdered_of_orderable h1

/-- pi-Base T000066. -/
public theorem T000066 (X : Type u) [TopologicalSpace X] :
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (TopologyByExample.GeneralizedOrderedSpace X) := @rule122 X _
assert_standard_axioms T000066

-- countable-implies-cardinality-less-than-c
private theorem rule123 (X : Type u) [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum

/-- pi-Base T000067. -/
public theorem T000067 (X : Type u) :
    (Countable X) → (Cardinal.mk X < Cardinal.continuum) := @rule123 X
assert_standard_axioms T000067

-- cardinality-less-than-c-implies-cardinality-at-most-c
private theorem rule124 (X : Type u) (h1 : Cardinal.mk X < Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityLessThanContinuum_le h1

/-- pi-Base T000068. -/
public theorem T000068 (X : Type u) :
    (Cardinal.mk X < Cardinal.continuum) → (Cardinal.mk X ≤ Cardinal.continuum) := @rule124 X
assert_standard_axioms T000068

-- cgwh-implies-k3-space
private theorem rule125 (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.cgwh_three h1

/-- pi-Base T000069. -/
public theorem T000069 (X : Type u) [TopologicalSpace X] :
    (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) → (TopologyByExample.CompactTests.KThree X) := @rule125 X _
assert_standard_axioms T000069

-- k3-space-implies-t1
private theorem rule126 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KThree X] :
    T1Space X :=
    TopologyByExample.CompactTests.three_t1

/-- pi-Base T000070. -/
public theorem T000070 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KThree X) → (T1Space X) := @rule126 X _
assert_standard_axioms T000070

-- hyperconnected-implies-strongly-connected
private theorem rule127 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    inferInstance

/-- pi-Base T000071. -/
public theorem T000071 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (TopologyByExample.StronglyConnectedSpace X) := @rule127 X _
assert_standard_axioms T000071

-- strongly-collectionwise-normal-implies-collectionwise-normal
private theorem rule128 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyCollectionwiseNormalSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    TopologyByExample.collectionwise_of_strongCollectionwise

-- ultraconnected-implies-strongly-collectionwise-normal
private theorem rule129 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    TopologyByExample.SatV3.stronglyCollectionwiseNormalSpace_of_ultraconnected

/-- pi-Base T000072. -/
public theorem T000072 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.CollectionwiseNormalSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(TopologyByExample.StronglyCollectionwiseNormalSpace X) := fun h ↦ h1 (@rule128 X _ h)
  exact h2 (@rule129 X _ h0)
assert_standard_axioms T000072

-- zero-dimensional-t0-implies-totally-separated
private theorem rule130 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] :
    TotallySeparatedSpace X :=
    inferInstance

/-- pi-Base T000073. -/
public theorem T000073 (X : Type u) [TopologicalSpace X] :
    (ZeroDimensionalSpace X) → (T0Space X) → (TotallySeparatedSpace X) := @rule130 X _
assert_standard_axioms T000073

-- countable-implies-sigma-compact
private theorem rule131 (X : Type u) [TopologicalSpace X] [Countable X] :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_countable

/-- pi-Base T000074. -/
public theorem T000074 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (SigmaCompactSpace X) := @rule131 X _
assert_standard_axioms T000074

-- arc-connected-less-than-continuum-implies-subsingleton
private theorem rule132 (X : Type u) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_injectivelyPathConnectedSpace_of_cardinalityLessThanContinuum h2

/-- pi-Base T000075. -/
public theorem T000075 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.InjectivelyPathConnectedSpace X) → (¬(Subsingleton X)) → (¬(Cardinal.mk X < Cardinal.continuum)) := by
  intro h0 h1 h2
  exact h1 (@rule132 X _ h0 h2)
assert_standard_axioms T000075

-- strongly-connected-implies-pseudocompact
private theorem rule133 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.PseudocompactSpace X :=
    inferInstance

/-- pi-Base T000076. -/
public theorem T000076 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyConnectedSpace X) → (TopologyByExample.PseudocompactSpace X) := @rule133 X _
assert_standard_axioms T000076

-- completely-metrizable-implies-metrizable
private theorem rule134 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_isCompletelyMetrizableSpace

/-- pi-Base T000077. -/
public theorem T000077 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologicalSpace.MetrizableSpace X) := @rule134 X _
assert_standard_axioms T000077

-- biconnected-implies-connected
private theorem rule135 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance

/-- pi-Base T000078. -/
public theorem T000078 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.BiconnectedSpace X) → (PreconnectedSpace X) := @rule135 X _
assert_standard_axioms T000078

-- strongly-connected-implies-connected
private theorem rule136 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance

/-- pi-Base T000079. -/
public theorem T000079 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyConnectedSpace X) → (PreconnectedSpace X) := @rule136 X _
assert_standard_axioms T000079

-- strongly-connected-functionally-hausdorff-implies-subsingleton
private theorem rule137 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace

/-- pi-Base T000080. -/
public theorem T000080 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FunctionallyHausdorffSpace X) → (¬(Subsingleton X)) → (¬(TopologyByExample.StronglyConnectedSpace X)) := by
  intro h0 h1 h2
  exact h1 (@rule137 X _ h2 h0)
assert_standard_axioms T000080

-- weakly-locally-compact-kc-implies-locally-relatively-compact
private theorem rule138 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.SizeThreeGapResolutions.locallyRelativelyCompactSpace_of_weaklyLocallyCompact_kc

/-- pi-Base T000081. -/
public theorem T000081 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (TopologyByExample.KCSpace X) → (TopologyByExample.LocallyRelativelyCompactSpace X) := @rule138 X _
assert_standard_axioms T000081

-- lc-implies-locally-path-connected
private theorem rule139 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) :
    LocallyPathConnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_2 _ _ h1 hn)

-- locally-contractible-implies-lc
private theorem rule140 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    LocallyContractibleSpace (X) :=
    TopologyByExample.LocalHomotopy.lc_of_local h1

-- locally-euclidean-half-space-implies-locally-contractible
private theorem rule141 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_1 _ _ h1 hn)

-- locally-path-connected-locally-hausdorff-implies-locally-embedded-arc-connected
private theorem rule142 (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    TopologyByExample.local_embedded

/-- pi-Base T000082. -/
public theorem T000082 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Variable true X) → (TopologyByExample.LocallyArcConnectedSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.LocalHomotopy.LocalContractible (X) := Classical.byContradiction fun h ↦ h (@rule141 X _ h0)
  have h3 : LocallyContractibleSpace (X) := Classical.byContradiction fun h ↦ h (@rule140 X _ h2)
  have h4 : LocallyPathConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule139 X _ h3)
  have h5 : TopologyByExample.LocallyMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule73 X _ h0)
  have h6 : ¬(TopologyByExample.LocallyHausdorffSpace X) := fun h ↦ h1 (@rule142 X _ h4 h)
  exact h6 (@rule76 X _ h5)
assert_standard_axioms T000082

-- locally-arc-connected-less-than-continuum-implies-discrete
private theorem rule143 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_cardinalityLessThanContinuum h2

/-- pi-Base T000083. -/
public theorem T000083 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyInjectivelyPathConnectedSpace X) → (¬(DiscreteTopology X)) → (¬(Cardinal.mk X < Cardinal.continuum)) := by
  intro h0 h1 h2
  exact h1 (@rule143 X _ h0 h2)
assert_standard_axioms T000083

-- sigma-space-implies-regular-hausdorff
private theorem rule144 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Sigma.regularHausdorff h1

/-- pi-Base T000084. -/
public theorem T000084 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) → (RegularSpace X ∧ T2Space X) := @rule144 X _
assert_standard_axioms T000084

/-- pi-Base T000085. -/
public theorem T000085 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (TopologicalSpace.IsCompletelyMetrizableSpace X) := @rule82 X _
assert_standard_axioms T000085

-- functionally-hausdorff-implies-urysohn
private theorem rule145 (X : Type u) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance

/-- pi-Base T000086. -/
public theorem T000086 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FunctionallyHausdorffSpace X) → (T25Space X) := @rule145 X _
assert_standard_axioms T000086

-- normal-strongly-connected-implies-ultranormal
private theorem rule146 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.SatM.ultranormalSpace_of_normal_stronglyConnected

-- ultraconnected-implies-normal
private theorem rule147 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    NormalSpace X :=
    inferInstance

-- ultraconnected-implies-strongly-connected
private theorem rule148 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    inferInstance

/-- pi-Base T000087. -/
public theorem T000087 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.UltranormalSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule147 X _ h0)
  have h3 : ¬(TopologyByExample.StronglyConnectedSpace X) := fun h ↦ h1 (@rule146 X _ h2 h)
  exact h3 (@rule148 X _ h0)
assert_standard_axioms T000087

-- totally-path-disconnected-path-connected-implies-subsingleton
private theorem rule149 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.TotallyPathDisconnectedSpace.subsingleton

/-- pi-Base T000088. -/
public theorem T000088 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PathPreconnectedSpace X) → (¬(Subsingleton X)) → (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  intro h0 h1 h2
  exact h1 (@rule149 X _ h2 h0)
assert_standard_axioms T000088

-- totally-path-disconnected-open-path-components-implies-discrete
private theorem rule150 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :
    DiscreteTopology X :=
    TopologyByExample.SatX2.discreteTopology_of_openPathComponents h2

/-- pi-Base T000089. -/
public theorem T000089 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) → (TopologyByExample.TotallyPathDisconnectedSpace X) → (DiscreteTopology X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule150 X _ h1 h0)
assert_standard_axioms T000089

-- second-countable-implies-sigma-locally-finite-base
private theorem rule151 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    inferInstance

/-- pi-Base T000090. -/
public theorem T000090 (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology X) → (TopologyByExample.SigmaLocallyFiniteBase X) := @rule151 X _
assert_standard_axioms T000090

-- normal-strongly-connected-implies-ultraconnected
private theorem rule152 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace

/-- pi-Base T000091. -/
public theorem T000091 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (NormalSpace X) → (TopologyByExample.UltraconnectedSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.StronglyConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule127 X _ h0)
  exact h2 (@rule152 X _ h1 h3)
assert_standard_axioms T000091

-- dispersion-point-implies-biconnected
private theorem rule153 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance

/-- pi-Base T000092. -/
public theorem T000092 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasDispersionPoint X) → (TopologyByExample.BiconnectedSpace X) := @rule153 X _
assert_standard_axioms T000092

-- countable-network-implies-hereditarily-separable
private theorem rule154 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CountableNetwork.hereditarilySeparable

/-- pi-Base T000093. -/
public theorem T000093 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableNetwork X) → (TopologyByExample.HereditarilySeparableSpace X) := @rule154 X _
assert_standard_axioms T000093

-- biconnected-arc-connected-implies-subsingleton
private theorem rule155 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.BiconnectedSpace.subsingleton_of_injectivelyPathConnectedSpace

/-- pi-Base T000094. -/
public theorem T000094 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.InjectivelyPathConnectedSpace X) → (¬(Subsingleton X)) → (¬(TopologyByExample.BiconnectedSpace X)) := by
  intro h0 h1 h2
  exact h1 (@rule155 X _ h2 h0)
assert_standard_axioms T000094

-- open-path-components-connected-implies-path-connected
private theorem rule156 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [PreconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_3 _ _ h1 inferInstance hn)

/-- pi-Base T000095. -/
public theorem T000095 (X : Type u) [TopologicalSpace X] :
    (PreconnectedSpace X) → (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) → (TopologyByExample.PathPreconnectedSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule156 X _ h1 h0)
assert_standard_axioms T000095

-- hyperconnected-implies-extremally-disconnected
private theorem rule157 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    ExtremallyDisconnected X :=
    TopologyByExample.extremallyDisconnected_of_preirreducibleSpace

/-- pi-Base T000096. -/
public theorem T000096 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (ExtremallyDisconnected X) := @rule157 X _
assert_standard_axioms T000096

-- extremally-disconnected-connected-implies-hyperconnected
private theorem rule158 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [PreconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace

/-- pi-Base T000097. -/
public theorem T000097 (X : Type u) [TopologicalSpace X] :
    (ExtremallyDisconnected X) → (PreconnectedSpace X) → (PreirreducibleSpace X) := @rule158 X _
assert_standard_axioms T000097

-- normal-hausdorff-implies-t2
private theorem rule159 (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.toT2 h1

/-- pi-Base T000098. -/
public theorem T000098 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X ∧ T2Space X) → (T1Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(TopologyByExample.ClosedRetracts X) := fun h ↦ h1 (@rule42 X _ h)
  have h3 : T2Space X := Classical.byContradiction fun h ↦ h (@rule159 X _ h0)
  exact h2 (@rule48 X _ h3)
assert_standard_axioms T000098

-- r1-t0-implies-t2
private theorem rule160 (X : Type u) [TopologicalSpace X] [R1Space X] [T0Space X] :
    T2Space X :=
    TopologyByExample.t2_of_r1_t0

-- regular-implies-r1
private theorem rule161 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    R1Space X :=
    inferInstance

-- t1-implies-r0
private theorem rule162 (X : Type u) [TopologicalSpace X] [T1Space X] :
    R0Space X :=
    TopologyByExample.r0Space_of_t1Space

/-- pi-Base T000099. -/
public theorem T000099 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (NormalSpace X) → (NormalSpace X ∧ T2Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(T2Space X) := fun h ↦ h2 (@rule30 X _ h1 h)
  have h4 : TopologyByExample.DSpace X := Classical.byContradiction fun h ↦ h (@rule47 X _ h0)
  have h5 : T0Space X := Classical.byContradiction fun h ↦ h (@rule43 X _ h4)
  have h6 : ¬(R1Space X) := fun h ↦ h3 (@rule160 X _ h h5)
  have h7 : ¬(RegularSpace X) := fun h ↦ h6 (@rule161 X _ h)
  have h8 : ¬(CompletelyRegularSpace X) := fun h ↦ h7 (@rule50 X _ h)
  have h9 : ¬(R0Space X) := fun h ↦ h8 (@rule52 X _ h1 h)
  exact h9 (@rule162 X _ h0)
assert_standard_axioms T000099

-- completely-normal-hausdorff-implies-t2
private theorem rule163 (X : Type u) [TopologicalSpace X] (h1 : CompletelyNormalSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.toT2 h1

/-- pi-Base T000100. -/
public theorem T000100 (X : Type u) [TopologicalSpace X] :
    (CompletelyNormalSpace X ∧ T2Space X) → (T1Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(TopologyByExample.ClosedRetracts X) := fun h ↦ h1 (@rule42 X _ h)
  have h3 : T2Space X := Classical.byContradiction fun h ↦ h (@rule163 X _ h0)
  exact h2 (@rule48 X _ h3)
assert_standard_axioms T000100

-- conditions-imply-completely-normal-hausdorff
private theorem rule164 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [T2Space X] :
    CompletelyNormalSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.intro

/-- pi-Base T000101. -/
public theorem T000101 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (CompletelyNormalSpace X) → (CompletelyNormalSpace X ∧ T2Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule51 X _ h1)
  have h4 : ¬(T2Space X) := fun h ↦ h2 (@rule164 X _ h1 h)
  have h5 : TopologyByExample.DSpace X := Classical.byContradiction fun h ↦ h (@rule47 X _ h0)
  have h6 : T0Space X := Classical.byContradiction fun h ↦ h (@rule43 X _ h5)
  have h7 : ¬(R1Space X) := fun h ↦ h4 (@rule160 X _ h h6)
  have h8 : ¬(RegularSpace X) := fun h ↦ h7 (@rule161 X _ h)
  have h9 : ¬(CompletelyRegularSpace X) := fun h ↦ h8 (@rule50 X _ h)
  have h10 : ¬(R0Space X) := fun h ↦ h9 (@rule52 X _ h3 h)
  exact h10 (@rule162 X _ h0)
assert_standard_axioms T000101

-- first-countable-implies-well-based
private theorem rule165 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.RadialMore.WellBased X :=
    TopologyByExample.RadialMore.first

/-- pi-Base T000102. -/
public theorem T000102 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (TopologyByExample.RadialMore.WellBased X) := @rule165 X _
assert_standard_axioms T000102

-- well-based-implies-radial
private theorem rule166 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.WellBased X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.RadialMore.radial

/-- pi-Base T000103. -/
public theorem T000103 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialMore.WellBased X) → (TopologyByExample.RadialSpace X) := @rule166 X _
assert_standard_axioms T000103

-- fully-normal-implies-t1
private theorem rule167 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    T1Space X :=
    TopologyByExample.t1Space_of_fullyNormalSpace h1

/-- pi-Base T000104. -/
public theorem T000104 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FullyT4Space X ∧ T1Space X) → (T1Space X) := @rule167 X _
assert_standard_axioms T000104

-- fully-t4-t1-implies-fully-normal
private theorem rule168 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] [T1Space X] :
    TopologyByExample.FullyT4Space X ∧ T1Space X :=
    TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space

/-- pi-Base T000105. -/
public theorem T000105 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (TopologyByExample.FullyT4Space X) → (TopologyByExample.FullyT4Space X ∧ T1Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule168 X _ h1 h0)
assert_standard_axioms T000105

-- lindelof-countably-compact-implies-compact
private theorem rule169 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
    LindelofSpace.compactSpace

/-- pi-Base T000106. -/
public theorem T000106 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (CountablyCompactSpace X) → (CompactSpace X) := @rule169 X _
assert_standard_axioms T000106

-- countably-compact-meta-lindelof-implies-compact
private theorem rule170 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.MetaLindelofSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_meta

/-- pi-Base T000107. -/
public theorem T000107 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (TopologyByExample.MetaLindelofSpace X) → (CompactSpace X) := @rule170 X _
assert_standard_axioms T000107

-- open-components-totally-disconnected-implies-discrete
private theorem rule171 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_2 _ _ h1 inferInstance hn)

/-- pi-Base T000108. -/
public theorem T000108 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.OpenComponents (X)) → (TotallyDisconnectedSpace X) → (DiscreteTopology X) := @rule171 X _
assert_standard_axioms T000108

-- ultraconnected-r0-implies-indiscrete
private theorem rule172 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [R0Space X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_ultraconnectedSpace_of_r0Space

/-- pi-Base T000109. -/
public theorem T000109 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (R0Space X) → (IndiscreteTopology X) := @rule172 X _
assert_standard_axioms T000109

-- normal-pseudocompact-implies-limit-point-compact
private theorem rule173 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.PseudocompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_normalSpace_of_pseudocompactSpace

/-- pi-Base T000110. -/
public theorem T000110 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X) → (TopologyByExample.PseudocompactSpace X) → (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := @rule173 X _
assert_standard_axioms T000110

-- biconnected-at-least-four-points-implies-t0
private theorem rule174 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : 4 ≤ Cardinal.mk X) :
    T0Space X :=
    TopologyByExample.SmallCardinalities.kolmogorov h2

/-- pi-Base T000111. -/
public theorem T000111 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.BiconnectedSpace X) → (4 ≤ Cardinal.mk X) → (T0Space X) := @rule174 X _
assert_standard_axioms T000111

-- completely-normal-hausdorff-implies-completely-normal
private theorem rule175 (X : Type u) [TopologicalSpace X] (h1 : CompletelyNormalSpace X ∧ T2Space X) :
    CompletelyNormalSpace X :=
    TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.toCompletelyNormal h1

/-- pi-Base T000112. -/
public theorem T000112 (X : Type u) [TopologicalSpace X] :
    (CompletelyNormalSpace X ∧ T2Space X) → (NormalSpace X ∧ T2Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompletelyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule175 X _ h0)
  have h3 : T2Space X := Classical.byContradiction fun h ↦ h (@rule163 X _ h0)
  have h4 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule51 X _ h2)
  exact h1 (@rule30 X _ h4 h3)
assert_standard_axioms T000112

-- conditions-imply-tychonoff
private theorem rule176 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T2Space X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.Tychonoff.intro

-- normal-hausdorff-implies-normal
private theorem rule177 (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) :
    NormalSpace X :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.toNormal h1

/-- pi-Base T000113. -/
public theorem T000113 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X ∧ T2Space X) → (CompletelyRegularSpace X ∧ T2Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule177 X _ h0)
  have h3 : T2Space X := Classical.byContradiction fun h ↦ h (@rule159 X _ h0)
  have h4 : ¬(CompletelyRegularSpace X) := fun h ↦ h1 (@rule176 X _ h h3)
  have h5 : ¬(R0Space X) := fun h ↦ h4 (@rule52 X _ h2 h)
  have h6 : ¬(T1Space X) := fun h ↦ h5 (@rule162 X _ h)
  have h7 : ¬(TopologyByExample.ClosedRetracts X) := fun h ↦ h6 (@rule42 X _ h)
  exact h7 (@rule48 X _ h3)
assert_standard_axioms T000113

-- completely-regular-t0-implies-functionally-hausdorff
private theorem rule178 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance

-- t1-implies-t0
private theorem rule179 (X : Type u) [TopologicalSpace X] [T1Space X] :
    T0Space X :=
    inferInstance

-- t2-implies-t1
private theorem rule180 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance

-- tychonoff-implies-completely-regular
private theorem rule181 (X : Type u) [TopologicalSpace X] (h1 : CompletelyRegularSpace X ∧ T2Space X) :
    CompletelyRegularSpace X :=
    TopologyByExample.PropertyCombinations.Tychonoff.toCompletelyRegular h1

-- tychonoff-implies-t2
private theorem rule182 (X : Type u) [TopologicalSpace X] (h1 : CompletelyRegularSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.Tychonoff.toT2 h1

/-- pi-Base T000114. -/
public theorem T000114 (X : Type u) [TopologicalSpace X] :
    (CompletelyRegularSpace X ∧ T2Space X) → (TopologyByExample.FunctionallyHausdorffSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule181 X _ h0)
  have h3 : ¬(T0Space X) := fun h ↦ h1 (@rule178 X _ h2 h)
  have h4 : ¬(T1Space X) := fun h ↦ h3 (@rule179 X _ h)
  have h5 : ¬(T2Space X) := fun h ↦ h4 (@rule180 X _ h)
  exact h5 (@rule182 X _ h0)
assert_standard_axioms T000114

/-- pi-Base T000115. -/
public theorem T000115 (X : Type u) [TopologicalSpace X] :
    (CompletelyRegularSpace X ∧ T2Space X) → (RegularSpace X ∧ T2Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule181 X _ h0)
  have h3 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule50 X _ h2)
  have h4 : ¬(T2Space X) := fun h ↦ h1 (@rule36 X _ h3 h)
  exact h4 (@rule182 X _ h0)
assert_standard_axioms T000115

-- aleph-zero-space-implies-countable-k-network
private theorem rule183 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.Networks.AlephZero.network h1

/-- pi-Base T000116. -/
public theorem T000116 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) → (TopologyByExample.CountableKNetwork X) := @rule183 X _
assert_standard_axioms T000116

-- regular-hausdorff-countable-k-network-implies-aleph-zero-space
private theorem rule184 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.CountableKNetwork X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X :=
    TopologyByExample.Networks.AlephZero.intro h1

/-- pi-Base T000117. -/
public theorem T000117 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableKNetwork X) → (RegularSpace X ∧ T2Space X) → ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule184 X _ h1 h0)
assert_standard_axioms T000117

/-- pi-Base T000118. -/
public theorem T000118 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (T1Space X) := @rule180 X _
assert_standard_axioms T000118

/-- pi-Base T000119. -/
public theorem T000119 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (T0Space X) := @rule179 X _
assert_standard_axioms T000119

-- embeddable-in-real-line-implies-go-space
private theorem rule185 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.GeneralizedOrderedSpace X :=
    TopologyByExample.GeneralizedOrderedSpace.of_real_embedding

/-- pi-Base T000120. -/
public theorem T000120 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EmbeddableInRealLine X) → (TopologyByExample.GeneralizedOrderedSpace X) := @rule185 X _
assert_standard_axioms T000120

/-- pi-Base T000121. -/
public theorem T000121 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (SigmaCompactSpace X) := @rule9 X _
assert_standard_axioms T000121

/-- pi-Base T000122. -/
public theorem T000122 (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace X) → (LindelofSpace X) := @rule33 X _
assert_standard_axioms T000122

-- lindelof-countably-paracompact-implies-paracompact
private theorem rule186 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace

/-- pi-Base T000123. -/
public theorem T000123 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (TopologyByExample.CountablyParacompactSpace X) → (ParacompactSpace X) := @rule186 X _
assert_standard_axioms T000123

-- lindelof-countably-metacompact-implies-metacompact
private theorem rule187 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.metacompactSpace_of_lindelofSpace_of_countablyMetacompactSpace

/-- pi-Base T000124. -/
public theorem T000124 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (TopologyByExample.CountablyMetacompactSpace X) → (TopologyByExample.MetacompactSpace X) := @rule187 X _
assert_standard_axioms T000124

-- go-space-compact-implies-linearly-orderable
private theorem rule188 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [CompactSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.GeneralizedOrderedSpace.orderable_of_compact

/-- pi-Base T000125. -/
public theorem T000125 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (CompactSpace X) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) := @rule188 X _
assert_standard_axioms T000125

-- conditions-imply-stonean
private theorem rule189 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [ExtremallyDisconnected X] :
    CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X :=
    TopologyByExample.PropertyCombinations.Stonean.intro

/-- pi-Base T000126. -/
public theorem T000126 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (T2Space X) → (ExtremallyDisconnected X) → (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) := @rule189 X _
assert_standard_axioms T000126

-- homogeneous-lindelof-locally-hausdorff-baire-implies-t2
private theorem rule190 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [LindelofSpace X] [TopologyByExample.LocallyHausdorffSpace X] [BaireSpace X] :
    T2Space X :=
    TopologyByExample.LocalCharts.hausdorff

/-- pi-Base T000127. -/
public theorem T000127 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HomogeneousSpace X) → (LindelofSpace X) → (TopologyByExample.LocallyHausdorffSpace X) → (BaireSpace X) → (T2Space X) := @rule190 X _
assert_standard_axioms T000127

-- lindelof-implies-weakly-lindelof
private theorem rule191 (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.of_lindelof

/-- pi-Base T000128. -/
public theorem T000128 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (TopologyByExample.WeaklyLindelofSpace X) := @rule191 X _
assert_standard_axioms T000128

-- countable-chain-condition-implies-weakly-lindelof
private theorem rule192 (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeaklyLindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.of_ccc h1

/-- pi-Base T000129. -/
public theorem T000129 (X : Type u) [TopologicalSpace X] :
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (TopologyByExample.WeaklyLindelofSpace X) := @rule192 X _
assert_standard_axioms T000129

-- sigma-locally-finite-base-implies-first-countable
private theorem rule193 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    FirstCountableTopology X :=
    inferInstance

/-- pi-Base T000130. -/
public theorem T000130 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteBase X) → (FirstCountableTopology X) := @rule193 X _
assert_standard_axioms T000130

-- go-space-connected-implies-linearly-orderable
private theorem rule194 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [PreconnectedSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.GeneralizedOrderedSpace.orderable_of_connected

/-- pi-Base T000131. -/
public theorem T000131 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (PreconnectedSpace X) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) := @rule194 X _
assert_standard_axioms T000131

-- metrizable-strongly-choquet-implies-completely-metrizable
private theorem rule195 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologyByExample.StronglyChoquetSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.StronglyChoquetSpace.completeMetric

/-- pi-Base T000132. -/
public theorem T000132 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace X) → (TopologyByExample.StronglyChoquetSpace X) → (TopologicalSpace.IsCompletelyMetrizableSpace X) := @rule195 X _
assert_standard_axioms T000132

/-- pi-Base T000133. -/
public theorem T000133 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologyByExample.CechCompleteSpace X) := @rule81 X _
assert_standard_axioms T000133

-- baire-nonempty-implies-second-category
private theorem rule196 (X : Type u) [TopologicalSpace X] [BaireSpace X] [Nonempty X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    TopologyByExample.not_isMeagre_univ_of_baireSpace

/-- pi-Base T000134. -/
public theorem T000134 (X : Type u) [TopologicalSpace X] :
    (BaireSpace X) → (¬(IsEmpty X)) → (¬ IsMeagre (Set.univ : Set X)) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule196 X _ h0 (not_isEmpty_iff.mp h1))
assert_standard_axioms T000134

-- strongly-choquet-implies-baire
private theorem rule197 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyChoquetSpace X] :
    BaireSpace X :=
    TopologyByExample.StronglyChoquetSpace.baire

/-- pi-Base T000135. -/
public theorem T000135 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyChoquetSpace X) → (BaireSpace X) := @rule197 X _
assert_standard_axioms T000135

-- regular-weakly-locally-compact-implies-baire
private theorem rule198 (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace

/-- pi-Base T000136. -/
public theorem T000136 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (RegularSpace X) → (BaireSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule198 X _ h1 h0)
assert_standard_axioms T000136

-- sigma-locally-finite-base-implies-sigma-locally-finite-k-network
private theorem rule199 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis

/-- pi-Base T000137. -/
public theorem T000137 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteBase X) → (TopologyByExample.SigmaLocallyFiniteKNetwork X) := @rule199 X _
assert_standard_axioms T000137

-- cardinality-c-implies-not-cardinality-less-than-c
private theorem rule200 (X : Type u) (h1 : Cardinal.mk X = Cardinal.continuum) :
    ¬(Cardinal.mk X < Cardinal.continuum) :=
    TopologyByExample.cardinalityContinuum_not_less h1

/-- pi-Base T000138. -/
public theorem T000138 (X : Type u) :
    (Cardinal.mk X = Cardinal.continuum) → (¬(Cardinal.mk X < Cardinal.continuum)) := @rule200 X
assert_standard_axioms T000138

-- cardinality-c-implies-cardinality-at-most-c
private theorem rule201 (X : Type u) (h1 : Cardinal.mk X = Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityContinuum_le h1

/-- pi-Base T000139. -/
public theorem T000139 (X : Type u) :
    (Cardinal.mk X = Cardinal.continuum) → (Cardinal.mk X ≤ Cardinal.continuum) := @rule201 X
assert_standard_axioms T000139

-- menger-implies-lindelof
private theorem rule202 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) :
    LindelofSpace X :=
    TopologyByExample.CoverGames.menger_lindelof h1

/-- pi-Base T000140. -/
public theorem T000140 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .sequence X) → (LindelofSpace X) := @rule202 X _
assert_standard_axioms T000140

-- sigma-compact-implies-sigma-relatively-compact
private theorem rule203 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CoverGames.SigmaRelative X :=
    TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact

-- sigma-relatively-compact-implies-markov-menger
private theorem rule204 (X : Type u) [TopologicalSpace X] [TopologyByExample.CoverGames.SigmaRelative X] :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    TopologyByExample.CoverGames.markov_of_sigmaRelative

/-- pi-Base T000141. -/
public theorem T000141 (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace X) → (TopologyByExample.CoverGames.Wins .point .fin .current X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.CoverGames.SigmaRelative X := Classical.byContradiction fun h ↦ h (@rule203 X _ h0)
  exact h1 (@rule204 X _ h2)
assert_standard_axioms T000141

-- completely-regular-countable-chain-condition-implies-cozero-complemented
private theorem rule205 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.completelyRegular_ccc_cozeroComplemented h2

/-- pi-Base T000142. -/
public theorem T000142 (X : Type u) [TopologicalSpace X] :
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (CompletelyRegularSpace X) → (TopologyByExample.CozeroComplementedSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule205 X _ h1 h0)
assert_standard_axioms T000142

-- door-implies-t0
private theorem rule206 (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] :
    T0Space X :=
    TopologyByExample.DoorSpace.t0

/-- pi-Base T000143. -/
public theorem T000143 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DoorSpace X) → (T0Space X) := @rule206 X _
assert_standard_axioms T000143

-- discrete-implies-door
private theorem rule207 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.DoorSpace X :=
    TopologyByExample.DoorSpace.of_discrete

/-- pi-Base T000144. -/
public theorem T000144 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (TopologyByExample.DoorSpace X) := @rule207 X _
assert_standard_axioms T000144

-- almost-discrete-implies-scattered
private theorem rule208 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.SampleTrivialResolutions.scattered_of_almostDiscrete

-- discrete-implies-scattered
private theorem rule209 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.ScatteredSpace X :=
    inferInstance

-- door-t2-not-discrete-implies-almost-discrete
private theorem rule210 (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [T2Space X] (h3 : ¬(DiscreteTopology X)) :
    TopologyByExample.AlmostDiscreteSpace X :=
    TopologyByExample.DoorSpace.almostDiscrete h3

/-- pi-Base T000145. -/
public theorem T000145 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DoorSpace X) → (T2Space X) → (TopologyByExample.ScatteredSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(TopologyByExample.AlmostDiscreteSpace X) := fun h ↦ h2 (@rule208 X _ h)
  have h4 : ¬(DiscreteTopology X) := fun h ↦ h2 (@rule209 X _ h)
  exact h3 (@rule210 X _ h0 h1 h4)
assert_standard_axioms T000145

/-- pi-Base T000146. -/
public theorem T000146 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X ∧ T2Space X) → (RegularSpace X) := @rule44 X _
assert_standard_axioms T000146

-- sigma-space-implies-sigma-locally-finite-network
private theorem rule211 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.Networks.Sigma.network h1

/-- pi-Base T000147. -/
public theorem T000147 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) → (TopologyByExample.SigmaLocallyFiniteNetwork X) := @rule211 X _
assert_standard_axioms T000147

/-- pi-Base T000148. -/
public theorem T000148 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (T0Space X) → (RegularSpace X ∧ T2Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(T2Space X) := fun h ↦ h2 (@rule36 X _ h0 h)
  have h4 : ¬(R1Space X) := fun h ↦ h3 (@rule160 X _ h h1)
  exact h4 (@rule161 X _ h0)
assert_standard_axioms T000148

/-- pi-Base T000149. -/
public theorem T000149 (X : Type u) [TopologicalSpace X] :
    (CompletelyRegularSpace X ∧ T2Space X) → (CompletelyRegularSpace X) := @rule181 X _
assert_standard_axioms T000149

-- regular-hausdorff-sigma-locally-finite-network-implies-sigma-space
private theorem rule212 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.Networks.Sigma.intro h1

/-- pi-Base T000150. -/
public theorem T000150 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteNetwork X) → (RegularSpace X ∧ T2Space X) → ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule212 X _ h1 h0)
assert_standard_axioms T000150

/-- pi-Base T000151. -/
public theorem T000151 (X : Type u) [TopologicalSpace X] :
    (CompletelyRegularSpace X) → (T0Space X) → (CompletelyRegularSpace X ∧ T2Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule50 X _ h0)
  have h4 : ¬(T2Space X) := fun h ↦ h2 (@rule176 X _ h0 h)
  have h5 : ¬(R1Space X) := fun h ↦ h4 (@rule160 X _ h h1)
  exact h5 (@rule161 X _ h3)
assert_standard_axioms T000151

-- perfectly-normal-t1-implies-t1
private theorem rule213 (X : Type u) [TopologicalSpace X] (h1 : PerfectlyNormalSpace X ∧ T1Space X) :
    T1Space X :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.toT1 h1

/-- pi-Base T000152. -/
public theorem T000152 (X : Type u) [TopologicalSpace X] :
    (PerfectlyNormalSpace X ∧ T1Space X) → (T1Space X) := @rule213 X _
assert_standard_axioms T000152

-- conditions-imply-perfectly-normal-t1
private theorem rule214 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] [T1Space X] :
    PerfectlyNormalSpace X ∧ T1Space X :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro

/-- pi-Base T000153. -/
public theorem T000153 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace X ∧ T1Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule214 X _ h1 h0)
assert_standard_axioms T000153

-- perfectly-normal-implies-completely-normal
private theorem rule215 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance

-- perfectly-normal-implies-r0
private theorem rule216 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace

-- perfectly-normal-t1-implies-perfectly-normal
private theorem rule217 (X : Type u) [TopologicalSpace X] (h1 : PerfectlyNormalSpace X ∧ T1Space X) :
    PerfectlyNormalSpace X :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.toPerfectlyNormal h1

/-- pi-Base T000154. -/
public theorem T000154 (X : Type u) [TopologicalSpace X] :
    (PerfectlyNormalSpace X ∧ T1Space X) → (CompletelyNormalSpace X ∧ T2Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : PerfectlyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule217 X _ h0)
  have h3 : CompletelyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule215 X _ h2)
  have h4 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule51 X _ h3)
  have h5 : ¬(T2Space X) := fun h ↦ h1 (@rule164 X _ h3 h)
  have h6 : R0Space X := Classical.byContradiction fun h ↦ h (@rule216 X _ h2)
  have h7 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule52 X _ h4 h6)
  have h8 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule50 X _ h7)
  have h9 : T1Space X := Classical.byContradiction fun h ↦ h (@rule213 X _ h0)
  have h10 : R1Space X := Classical.byContradiction fun h ↦ h (@rule161 X _ h8)
  have h11 : ¬(T0Space X) := fun h ↦ h5 (@rule160 X _ h10 h)
  have h12 : ¬(TopologyByExample.DSpace X) := fun h ↦ h11 (@rule43 X _ h)
  exact h12 (@rule47 X _ h9)
assert_standard_axioms T000154

-- regular-implies-semiregular
private theorem rule218 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.SemiregularSpace X :=
    inferInstance

/-- pi-Base T000155. -/
public theorem T000155 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (TopologyByExample.SemiregularSpace X) := @rule218 X _
assert_standard_axioms T000155

/-- pi-Base T000156. -/
public theorem T000156 (X : Type u) [TopologicalSpace X] :
    (PerfectlyNormalSpace X) → (CompletelyNormalSpace X) := @rule215 X _
assert_standard_axioms T000156

-- dowker-implies-normal-hausdorff
private theorem rule219 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.DowkerSpace (X)) :
    NormalSpace X ∧ T2Space X :=
    TopologyByExample.DowkerSpace.normal h1

/-- pi-Base T000157. -/
public theorem T000157 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DowkerSpace (X)) → (NormalSpace X ∧ T2Space X) := @rule219 X _
assert_standard_axioms T000157

-- dowker-implies-not-countably-paracompact
private theorem rule220 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.DowkerSpace (X)) :
    ¬(TopologyByExample.CountablyParacompactSpace X) :=
    TopologyByExample.DowkerSpace.not_countablyParacompact h1

/-- pi-Base T000158. -/
public theorem T000158 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DowkerSpace (X)) → (¬(TopologyByExample.CountablyParacompactSpace X)) := @rule220 X _
assert_standard_axioms T000158

-- normal-hausdorff-not-countably-paracompact-implies-dowker
private theorem rule221 (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) (h2 : ¬(TopologyByExample.CountablyParacompactSpace X)) :
    TopologyByExample.DowkerSpace (X) :=
    TopologyByExample.DowkerSpace.of_normal h1 h2

/-- pi-Base T000159. -/
public theorem T000159 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X ∧ T2Space X) → (¬(TopologyByExample.CountablyParacompactSpace X)) → (TopologyByExample.DowkerSpace (X)) := @rule221 X _
assert_standard_axioms T000159

-- rothberger-implies-menger
private theorem rule222 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- pi-Base T000160. -/
public theorem T000160 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .one .sequence X) → (TopologyByExample.CoverGames.Wins .point .fin .sequence X) := @rule222 X _
assert_standard_axioms T000160

-- strategically-menger-implies-menger
private theorem rule223 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1

/-- pi-Base T000161. -/
public theorem T000161 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .history X) → (TopologyByExample.CoverGames.Wins .point .fin .sequence X) := @rule223 X _
assert_standard_axioms T000161

-- markov-menger-implies-2-markov-menger
private theorem rule224 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    TopologyByExample.CoverGames.Wins .point .fin .two X :=
    TopologyByExample.CoverGames.Wins.two h1

/-- pi-Base T000162. -/
public theorem T000162 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .current X) → (TopologyByExample.CoverGames.Wins .point .fin .two X) := @rule224 X _
assert_standard_axioms T000162

/-- pi-Base T000163. -/
public theorem T000163 (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace X) → (TopologyByExample.CoverGames.SigmaRelative X) := @rule203 X _
assert_standard_axioms T000163

-- regular-sigma-relatively-compact-implies-sigma-compact
private theorem rule225 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.CoverGames.SigmaRelative X] :
    SigmaCompactSpace X :=
    TopologyByExample.SatE.regular_sigmaRelative_sigmaCompact

/-- pi-Base T000164. -/
public theorem T000164 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (TopologyByExample.CoverGames.SigmaRelative X) → (SigmaCompactSpace X) := @rule225 X _
assert_standard_axioms T000164

-- markov-menger-implies-sigma-relatively-compact
private theorem rule226 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    TopologyByExample.CoverGames.SigmaRelative X :=
    TopologyByExample.CoverGames.sigmaRelative_of_markov h1

/-- pi-Base T000165. -/
public theorem T000165 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .current X) → (TopologyByExample.CoverGames.SigmaRelative X) := @rule226 X _
assert_standard_axioms T000165

/-- pi-Base T000166. -/
public theorem T000166 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.SigmaRelative X) → (TopologyByExample.CoverGames.Wins .point .fin .current X) := @rule204 X _
assert_standard_axioms T000166

-- second-countable-strategically-menger-implies-markov-menger
private theorem rule227 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] (h2 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    TopologyByExample.CoverGames.markov_of_second_strategic h2

/-- pi-Base T000167. -/
public theorem T000167 (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology X) → (TopologyByExample.CoverGames.Wins .point .fin .history X) → (TopologyByExample.CoverGames.Wins .point .fin .current X) := @rule227 X _
assert_standard_axioms T000167

-- 2-markov-menger-implies-strategically-menger
private theorem rule228 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .two X) :
    TopologyByExample.CoverGames.Wins .point .fin .history X :=
    TopologyByExample.CoverGames.Wins.history h1

/-- pi-Base T000168. -/
public theorem T000168 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .two X) → (TopologyByExample.CoverGames.Wins .point .fin .history X) := @rule228 X _
assert_standard_axioms T000168

-- scattered-implies-t0
private theorem rule229 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance

/-- pi-Base T000169. -/
public theorem T000169 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace X) → (T0Space X) := @rule229 X _
assert_standard_axioms T000169

-- r1-paracompact-implies-fully-t4
private theorem rule230 (X : Type u) [TopologicalSpace X] [R1Space X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4_of_r1_paracompact

/-- pi-Base T000170. -/
public theorem T000170 (X : Type u) [TopologicalSpace X] :
    (R1Space X) → (ParacompactSpace X) → (TopologyByExample.FullyT4Space X) := @rule230 X _
assert_standard_axioms T000170

-- baire-hyperconnected-gdelta-points-implies-subsingleton
private theorem rule231 (X : Type u) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_baire_of_preirreducible_of_gdeltaPoints h3

-- first-countable-t1-implies-gdelta-points
private theorem rule232 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_firstCountable

-- locally-compact-implies-weakly-locally-compact
private theorem rule233 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_locallyCompactSpace

-- locally-euclidean-half-space-implies-locally-compact
private theorem rule234 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) :
    LocallyCompactSpace X :=
    TopologyByExample.LocalModels.Variable.locally_compact h1

-- locally-hausdorff-implies-t1
private theorem rule235 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    T1Space X :=
    TopologyByExample.LocallyHausdorffSpace.t1

-- locally-metrizable-implies-first-countable
private theorem rule236 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.LocallyMetrizableSpace.first_countable

-- locally-metrizable-implies-locally-pseudometrizable
private theorem rule237 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable

-- locally-pseudometrizable-weakly-locally-compact-implies-baire
private theorem rule238 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    BaireSpace X :=
    TopologyByExample.SatK.baireSpace_of_locallyPseudoMetrizable

/-- pi-Base T000171. -/
public theorem T000171 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Variable true X) → (¬(Subsingleton X)) → (¬(PreirreducibleSpace X)) := by
  intro h0 h1 h2
  have h3 : LocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule234 X _ h0)
  have h4 : WeaklyLocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule233 X _ h3)
  have h5 : TopologyByExample.LocallyMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule73 X _ h0)
  have h6 : FirstCountableTopology X := Classical.byContradiction fun h ↦ h (@rule236 X _ h5)
  have h7 : TopologyByExample.LocallyHausdorffSpace X := Classical.byContradiction fun h ↦ h (@rule76 X _ h5)
  have h8 : T1Space X := Classical.byContradiction fun h ↦ h (@rule235 X _ h7)
  have h9 : ∀ x : X, IsGδ ({x} : Set X) := Classical.byContradiction fun h ↦ h (@rule232 X _ h6 h8)
  have h10 : ¬(BaireSpace X) := fun h ↦ h1 (@rule231 X _ h h2 h9)
  have h11 : TopologyByExample.LocallyPseudoMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule237 X _ h5)
  exact h10 (@rule238 X _ h11 h4)
assert_standard_axioms T000171

-- locally-compact-locally-hausdorff-implies-strongly-choquet
private theorem rule239 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.local_hausdorff

/-- pi-Base T000172. -/
public theorem T000172 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Variable true X) → (TopologyByExample.StronglyChoquetSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : LocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule234 X _ h0)
  have h3 : ¬(TopologyByExample.LocallyHausdorffSpace X) := fun h ↦ h1 (@rule239 X _ h2 h)
  have h4 : TopologyByExample.LocallyMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule73 X _ h0)
  exact h3 (@rule76 X _ h4)
assert_standard_axioms T000172

-- locally-hausdorff-implies-quasi-sober
private theorem rule240 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    QuasiSober X :=
    TopologyByExample.LocallyHausdorffSpace.quasiSober

-- quasi-sober-t0-implies-sober
private theorem rule241 (X : Type u) [TopologicalSpace X] [QuasiSober X] [T0Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.sober_of_quasiSober

/-- pi-Base T000173. -/
public theorem T000173 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyHausdorffSpace X) → (TopologyByExample.SoberSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : QuasiSober X := Classical.byContradiction fun h ↦ h (@rule240 X _ h0)
  have h3 : T1Space X := Classical.byContradiction fun h ↦ h (@rule235 X _ h0)
  have h4 : ¬(T0Space X) := fun h ↦ h1 (@rule241 X _ h2 h)
  have h5 : ¬(TopologyByExample.DSpace X) := fun h ↦ h4 (@rule43 X _ h)
  exact h5 (@rule47 X _ h3)
assert_standard_axioms T000173

-- sober-implies-t0
private theorem rule242 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    T0Space X :=
    inferInstance

/-- pi-Base T000174. -/
public theorem T000174 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SoberSpace X) → (T0Space X) := @rule242 X _
assert_standard_axioms T000174

-- locally-euclidean-half-space-lindelof-implies-second-countable
private theorem rule243 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) [LindelofSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.LocalModels.Variable.second_countable h1

/-- pi-Base T000175. -/
public theorem T000175 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Variable true X) → (LindelofSpace X) → (SecondCountableTopology X) := @rule243 X _
assert_standard_axioms T000175

-- spectral-implies-sober
private theorem rule244 (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.Spectral.sober

/-- pi-Base T000176. -/
public theorem T000176 (X : Type u) [TopologicalSpace X] :
    (SpectralSpace X) → (TopologyByExample.SoberSpace X) := @rule244 X _
assert_standard_axioms T000176

-- pseudometrizable-implies-proximal
private theorem rule245 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.ProximalSpace X :=
    TopologyByExample.ProximalSpace.of_pseudometrizable

/-- pi-Base T000177. -/
public theorem T000177 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.PseudoMetrizableSpace X) → (TopologyByExample.ProximalSpace X) := @rule245 X _
assert_standard_axioms T000177

-- corson-compact-implies-proximal
private theorem rule246 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.ProximalSpace X :=
    TopologyByExample.PointGames.corson_proximal

/-- pi-Base T000178. -/
public theorem T000178 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CorsonCompactSpace X) → (TopologyByExample.ProximalSpace X) := @rule246 X _
assert_standard_axioms T000178

-- t2-compact-proximal-implies-corson-compact
private theorem rule247 (X : Type u) [TopologicalSpace X] [T2Space X] [CompactSpace X] [TopologyByExample.ProximalSpace X] :
    TopologyByExample.CorsonCompactSpace X :=
    TopologyByExample.CorsonGames.proximal

/-- pi-Base T000179. -/
public theorem T000179 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (CompactSpace X) → (TopologyByExample.ProximalSpace X) → (TopologyByExample.CorsonCompactSpace X) := @rule247 X _
assert_standard_axioms T000179

-- perfectly-normal-implies-cozero-complemented
private theorem rule248 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.perfectlyNormal_cozeroComplemented

/-- pi-Base T000180. -/
public theorem T000180 (X : Type u) [TopologicalSpace X] :
    (PerfectlyNormalSpace X) → (TopologyByExample.CozeroComplementedSpace X) := @rule248 X _
assert_standard_axioms T000180

-- metrizable-implies-locally-metrizable
private theorem rule249 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocallyMetrizableSpace.of_metrizable

/-- pi-Base T000181. -/
public theorem T000181 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace X) → (TopologyByExample.LocallyMetrizableSpace X) := @rule249 X _
assert_standard_axioms T000181

-- aleph-space-implies-sigma-locally-finite-k-network
private theorem rule250 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.Networks.Aleph.network h1

/-- pi-Base T000182. -/
public theorem T000182 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) → (TopologyByExample.SigmaLocallyFiniteKNetwork X) := @rule250 X _
assert_standard_axioms T000182

-- first-countable-implies-frechet-urysohn
private theorem rule251 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    FrechetUrysohnSpace X :=
    inferInstance

/-- pi-Base T000183. -/
public theorem T000183 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (FrechetUrysohnSpace X) := @rule251 X _
assert_standard_axioms T000183

-- frechet-urysohn-implies-sequential
private theorem rule252 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance

/-- pi-Base T000184. -/
public theorem T000184 (X : Type u) [TopologicalSpace X] :
    (FrechetUrysohnSpace X) → (SequentialSpace X) := @rule252 X _
assert_standard_axioms T000184

-- sequential-implies-countable-tightness
private theorem rule253 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.sequential_countablyTight

/-- pi-Base T000185. -/
public theorem T000185 (X : Type u) [TopologicalSpace X] :
    (SequentialSpace X) → (TopologyByExample.CountablyTightSpace X) := @rule253 X _
assert_standard_axioms T000185

-- locally-countable-implies-countable-tightness
private theorem rule254 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.LocallyCountableSpace.countablyTightSpace

/-- pi-Base T000186. -/
public theorem T000186 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyCountableSpace X) → (TopologyByExample.CountablyTightSpace X) := @rule254 X _
assert_standard_axioms T000186

/-- pi-Base T000187. -/
public theorem T000187 (X : Type u) :
    (Finite X) → (Countable X) := @rule69 X
assert_standard_axioms T000187

-- sequentially-discrete-sequentially-compact-implies-finite
private theorem rule255 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [SeqCompactSpace X] :
    Finite X :=
    TopologyByExample.SequentiallyDiscreteSpace.finite

/-- pi-Base T000188. -/
public theorem T000188 (X : Type u) [TopologicalSpace X] :
    (SeqCompactSpace X) → (TopologyByExample.SequentiallyDiscreteSpace X) → (Finite X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule255 X _ h1 h0)
assert_standard_axioms T000188

-- finite-implies-finitely-many-open-sets
private theorem rule256 (X : Type u) [TopologicalSpace X] [Finite X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologyByExample.FiniteOpens.of_finite

/-- pi-Base T000189. -/
public theorem T000189 (X : Type u) [TopologicalSpace X] :
    (Finite X) → (Finite (TopologicalSpace.Opens X)) := @rule256 X _
assert_standard_axioms T000189

-- cardinality-aleph-one-implies-cardinality-at-most-c
private theorem rule257 (X : Type u) (h1 : Cardinal.mk X = Cardinal.aleph 1) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CardinalityAlephOne.atMostContinuum h1

/-- pi-Base T000190. -/
public theorem T000190 (X : Type u) :
    (Cardinal.mk X = Cardinal.aleph 1) → (Cardinal.mk X ≤ Cardinal.continuum) := @rule257 X
assert_standard_axioms T000190

-- cardinality-aleph-one-implies-uncountable
private theorem rule258 (X : Type u) (h1 : Cardinal.mk X = Cardinal.aleph 1) :
    ¬(Countable X) :=
    TopologyByExample.CardinalityAlephOne.not_countable h1

/-- pi-Base T000191. -/
public theorem T000191 (X : Type u) :
    (Cardinal.mk X = Cardinal.aleph 1) → (¬(Countable X)) := @rule258 X
assert_standard_axioms T000191

-- k2-space-k2-hausdorff-implies-cgwh
private theorem rule259 (X : Type u) [TopologicalSpace X] [CompactlyGeneratedSpace X] [TopologyByExample.CompactTests.KTwoHausdorff X] :
    CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X :=
    TopologyByExample.CompactTests.two_k2h_cgwh

/-- pi-Base T000192. -/
public theorem T000192 (X : Type u) [TopologicalSpace X] :
    (CompactlyGeneratedSpace X) → (TopologyByExample.CompactTests.KTwoHausdorff X) → (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) := @rule259 X _
assert_standard_axioms T000192

-- t2-implies-locally-hausdorff
private theorem rule260 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyHausdorffSpace.of_t2

/-- pi-Base T000193. -/
public theorem T000193 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (TopologyByExample.LocallyHausdorffSpace X) := @rule260 X _
assert_standard_axioms T000193

-- cgwh-implies-kc-space
private theorem rule261 (X : Type u) [TopologicalSpace X] (h1 : CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) :
    TopologyByExample.KCSpace X :=
    TopologyByExample.CompactTests.cgwh_kc h1

/-- pi-Base T000194. -/
public theorem T000194 (X : Type u) [TopologicalSpace X] :
    (CompactlyGeneratedSpace X ∧ TopologyByExample.WeakHausdorffSpace X) → (TopologyByExample.KCSpace X) := @rule261 X _
assert_standard_axioms T000194

/-- pi-Base T000195. -/
public theorem T000195 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyHausdorffSpace X) → (T1Space X) := @rule235 X _
assert_standard_axioms T000195

-- weakly-locally-compact-t2-implies-cech-complete
private theorem rule262 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] :
    TopologyByExample.CechCompleteSpace X :=
    TopologyByExample.CechCompleteSpace.of_weaklyLocallyCompact

/-- pi-Base T000196. -/
public theorem T000196 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (T2Space X) → (TopologyByExample.CechCompleteSpace X) := @rule262 X _
assert_standard_axioms T000196

-- regular-hausdorff-sigma-locally-finite-k-network-implies-aleph-space
private theorem rule263 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.SigmaLocallyFiniteKNetwork X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.Networks.Aleph.intro h1

/-- pi-Base T000197. -/
public theorem T000197 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteKNetwork X) → (RegularSpace X ∧ T2Space X) → ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule263 X _ h1 h0)
assert_standard_axioms T000197

-- finitely-many-open-sets-implies-noetherian
private theorem rule264 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.FiniteOpens.noetherian h1

/-- pi-Base T000198. -/
public theorem T000198 (X : Type u) [TopologicalSpace X] :
    (Finite (TopologicalSpace.Opens X)) → (TopologicalSpace.NoetherianSpace X) := @rule264 X _
assert_standard_axioms T000198

-- polish-implies-separable
private theorem rule265 (X : Type u) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.toSeparable h1

/-- pi-Base T000199. -/
public theorem T000199 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologicalSpace.SeparableSpace X) := @rule265 X _
assert_standard_axioms T000199

-- polish-implies-completely-metrizable
private theorem rule266 (X : Type u) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.toCompletelyMetrizable h1

/-- pi-Base T000200. -/
public theorem T000200 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologicalSpace.IsCompletelyMetrizableSpace X) := @rule266 X _
assert_standard_axioms T000200

-- conditions-imply-polish
private theorem rule267 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.intro

/-- pi-Base T000201. -/
public theorem T000201 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) := @rule267 X _
assert_standard_axioms T000201

-- locally-pseudometrizable-r1-paracompact-implies-pseudometrizable
private theorem rule268 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] [R1Space X] [ParacompactSpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.Smirnov.pseudo

/-- pi-Base T000202. -/
public theorem T000202 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyPseudoMetrizableSpace X) → (R1Space X) → (ParacompactSpace X) → (TopologicalSpace.PseudoMetrizableSpace X) := @rule268 X _
assert_standard_axioms T000202

-- go-space-locally-connected-implies-weakly-locally-compact
private theorem rule269 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [LocallyConnectedSpace X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.LocallyOrderableSpace.weak

/-- pi-Base T000203. -/
public theorem T000203 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (LocallyConnectedSpace X) → (WeaklyLocallyCompactSpace X) := @rule269 X _
assert_standard_axioms T000203

-- cofinite-implies-omega-rothberger
private theorem rule270 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    TopologyByExample.HasCofiniteTopology.omegaRothberger

-- cw-complex-omega-rothberger-implies-homogeneous
private theorem rule271 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.HomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T441 _ _ inferInstance hn h2)

-- discrete-finite-implies-has-cofinite-topology
private theorem rule272 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [Finite X] :
    TopologyByExample.HasCofiniteTopology X :=
    TopologyByExample.HasCofiniteTopology.of_finite_discrete

-- discrete-implies-cw-complex
private theorem rule273 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CWComplexSpace X :=
    TopologyByExample.CWComplexes.discrete_cwComplexSpace

/-- pi-Base T000204. -/
public theorem T000204 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (TopologyByExample.HomogeneousSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(TopologyByExample.BihomogeneousSpace X) := fun h ↦ h1 (@rule79 X _ h)
  have h3 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := fun h ↦ h2 (@rule78 X _ h)
  have h4 : TopologyByExample.CWComplexSpace X := Classical.byContradiction fun h ↦ h (@rule273 X _ h0)
  have h5 : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) := fun h ↦ h1 (@rule271 X _ h4 h)
  have h6 : ¬(TopologyByExample.HasCofiniteTopology X) := fun h ↦ h5 (@rule270 X _ h)
  have h7 : ¬(Finite X) := fun h ↦ h6 (@rule272 X _ h0 h)
  have h8 : IsEmpty X := Classical.byContradiction fun h ↦ h3 (@rule84 X _ h0 (not_isEmpty_iff.mp h))
  have h9 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule65 X h8)
  have h10 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule59 X h h9
  have h11 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h10 (@rule58 X h)
  exact h11 (@rule71 X h7)
assert_standard_axioms T000204

-- radial-implies-pseudoradial
private theorem rule274 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] :
    TopologyByExample.RadialMore.Pseudo X :=
    TopologyByExample.RadialMore.pseudo_radial

/-- pi-Base T000205. -/
public theorem T000205 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialSpace X) → (TopologyByExample.RadialMore.Pseudo X) := @rule274 X _
assert_standard_axioms T000205

-- frechet-urysohn-implies-radial
private theorem rule275 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial

/-- pi-Base T000206. -/
public theorem T000206 (X : Type u) [TopologicalSpace X] :
    (FrechetUrysohnSpace X) → (TopologyByExample.RadialSpace X) := @rule275 X _
assert_standard_axioms T000206

-- sequential-implies-pseudoradial
private theorem rule276 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.RadialMore.Pseudo X :=
    TopologyByExample.RadialMore.pseudo_seq

/-- pi-Base T000207. -/
public theorem T000207 (X : Type u) [TopologicalSpace X] :
    (SequentialSpace X) → (TopologyByExample.RadialMore.Pseudo X) := @rule276 X _
assert_standard_axioms T000207

-- discrete-indiscrete-implies-subsingleton
private theorem rule277 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [IndiscreteTopology X] :
    Subsingleton X :=
    subsingleton_iff_discrete_and_indiscrete.2 ⟨inferInstance, inferInstance⟩

-- homogeneous-has-isolated-point-implies-discrete
private theorem rule278 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasIsolatedPoint X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.homogeneous_hasIsolatedPoint_discrete

-- indiscrete-nonempty-implies-admits-topological-group-structure
private theorem rule279 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.indiscrete_nonempty_admitsTopologicalGroupStructure

/-- pi-Base T000208. -/
public theorem T000208 (X : Type u) [TopologicalSpace X] :
    (IndiscreteTopology X) → (¬(Subsingleton X)) → (¬(TopologyByExample.HasIsolatedPoint X)) := by
  intro h0 h1 h2
  have h3 : ¬(DiscreteTopology X) := fun h ↦ h1 (@rule277 X _ h h0)
  have h4 : ¬(IsEmpty X) := fun h ↦ h1 (@rule65 X h)
  have h5 : ¬(TopologyByExample.HomogeneousSpace X) := fun h ↦ h3 (@rule278 X _ h h2)
  have h6 : ¬(TopologyByExample.BihomogeneousSpace X) := fun h ↦ h5 (@rule79 X _ h)
  have h7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := fun h ↦ h6 (@rule78 X _ h)
  exact h7 (@rule279 X _ h0 (not_isEmpty_iff.mp h4))
assert_standard_axioms T000208

/-- pi-Base T000209. -/
public theorem T000209 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasIsolatedPoint X) → (TopologyByExample.HomogeneousSpace X) → (DiscreteTopology X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule278 X _ h1 h0)
assert_standard_axioms T000209

-- locally-countable-pseudoradial-implies-sequential
private theorem rule280 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [TopologyByExample.RadialMore.Pseudo X] :
    SequentialSpace X :=
    TopologyByExample.SequenceLimits.sequential

/-- pi-Base T000210. -/
public theorem T000210 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyCountableSpace X) → (TopologyByExample.RadialMore.Pseudo X) → (SequentialSpace X) := @rule280 X _
assert_standard_axioms T000210

-- radial-countable-tightness-implies-frechet-urysohn
private theorem rule281 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [TopologyByExample.CountablyTightSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.radial_countablyTight_frechetUrysohn

/-- pi-Base T000211. -/
public theorem T000211 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.RadialSpace X) → (FrechetUrysohnSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule281 X _ h1 h0)
assert_standard_axioms T000211

-- countable-first-countable-implies-second-countable
private theorem rule282 (X : Type u) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] :
    SecondCountableTopology X :=
    inferInstance

/-- pi-Base T000212. -/
public theorem T000212 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (FirstCountableTopology X) → (SecondCountableTopology X) := @rule282 X _
assert_standard_axioms T000212

-- collectionwise-normal-implies-normal
private theorem rule283 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] :
    NormalSpace X :=
    inferInstance

/-- pi-Base T000213. -/
public theorem T000213 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CollectionwiseNormalSpace X) → (NormalSpace X) := @rule283 X _
assert_standard_axioms T000213

-- fully-t4-implies-strongly-collectionwise-normal
private theorem rule284 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    TopologyByExample.strongCollectionwise_of_fullyT4

/-- pi-Base T000214. -/
public theorem T000214 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FullyT4Space X) → (TopologyByExample.StronglyCollectionwiseNormalSpace X) := @rule284 X _
assert_standard_axioms T000214

-- corson-compact-implies-frechet-urysohn
private theorem rule285 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_frechetUrysohn

/-- pi-Base T000215. -/
public theorem T000215 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CorsonCompactSpace X) → (FrechetUrysohnSpace X) := @rule285 X _
assert_standard_axioms T000215

-- go-space-implies-radial
private theorem rule286 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.GeneralizedOrderedSpace.radial

/-- pi-Base T000216. -/
public theorem T000216 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (TopologyByExample.RadialSpace X) := @rule286 X _
assert_standard_axioms T000216

-- well-based-countable-tightness-implies-first-countable
private theorem rule287 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.WellBased X] [TopologyByExample.CountablyTightSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.RadialMore.tight

/-- pi-Base T000217. -/
public theorem T000217 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.RadialMore.WellBased X) → (FirstCountableTopology X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule287 X _ h1 h0)
assert_standard_axioms T000217

-- discrete-implies-locally-finite
private theorem rule288 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.LocallyFiniteSpace.of_discrete

/-- pi-Base T000218. -/
public theorem T000218 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (TopologyByExample.LocallyFiniteSpace X) := @rule288 X _
assert_standard_axioms T000218

-- compact-metrizable-implies-eberlein-compact
private theorem rule289 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.EberleinCompactSpace X :=
    TopologyByExample.CompactHausdorff.compact_metrizable_eberleinCompact

/-- pi-Base T000219. -/
public theorem T000219 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace X) → (CompactSpace X) → (TopologyByExample.EberleinCompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule289 X _ h1 h0)
assert_standard_axioms T000219

-- eberlein-compact-implies-corson-compact
private theorem rule290 (X : Type u) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] :
    TopologyByExample.CorsonCompactSpace X :=
    TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact

/-- pi-Base T000220. -/
public theorem T000220 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EberleinCompactSpace X) → (TopologyByExample.CorsonCompactSpace X) := @rule290 X _
assert_standard_axioms T000220

-- countable-sets-closed-implies-sequentially-discrete
private theorem rule291 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r6_1 _ _ inferInstance hn)

-- sequentially-discrete-implies-totally-path-disconnected
private theorem rule292 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace

/-- pi-Base T000221. -/
public theorem T000221 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSetsClosed X) → (T1Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.SequentiallyDiscreteSpace X := Classical.byContradiction fun h ↦ h (@rule291 X _ h0)
  have h3 : TopologyByExample.TotallyPathDisconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule292 X _ h2)
  exact h1 (@rule101 X _ h3)
assert_standard_axioms T000221

-- countable-sets-closed-implies-anticompact
private theorem rule293 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.CountableSetsClosed.anticompact

/-- pi-Base T000222. -/
public theorem T000222 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSetsClosed X) → (TopologyByExample.AnticompactSpace X) := @rule293 X _
assert_standard_axioms T000222

-- sequential-countably-compact-implies-sequentially-compact
private theorem rule294 (X : Type u) [TopologicalSpace X] [SequentialSpace X] [CountablyCompactSpace X] :
    SeqCompactSpace X :=
    inferInstance

/-- pi-Base T000223. -/
public theorem T000223 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (SequentialSpace X) → (SeqCompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule294 X _ h1 h0)
assert_standard_axioms T000223

-- regular-weakly-locally-compact-implies-locally-relatively-compact
private theorem rule295 (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace

/-- pi-Base T000224. -/
public theorem T000224 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (RegularSpace X) → (TopologyByExample.LocallyRelativelyCompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule295 X _ h1 h0)
assert_standard_axioms T000224

-- first-countable-p-space-implies-alexandrov
private theorem rule296 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.PSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_pSpace_alexandrovDiscrete

/-- pi-Base T000225. -/
public theorem T000225 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (TopologyByExample.PSpace X) → (AlexandrovDiscrete X) := @rule296 X _
assert_standard_axioms T000225

-- unique-sequential-limits-implies-t1
private theorem rule297 (X : Type u) [TopologicalSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    T1Space X :=
    TopologyByExample.t1Space_of_uniqueSequentialLimitsSpace

/-- pi-Base T000226. -/
public theorem T000226 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UniqueSequentialLimitsSpace X) → (T1Space X) := @rule297 X _
assert_standard_axioms T000226

-- kc-space-implies-weak-hausdorff
private theorem rule298 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.WeakHausdorffSpace X :=
    TopologyByExample.weakHausdorff_of_kc

/-- pi-Base T000227. -/
public theorem T000227 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.KCSpace X) → (TopologyByExample.WeakHausdorffSpace X) := @rule298 X _
assert_standard_axioms T000227

-- t2-implies-k1-hausdorff
private theorem rule299 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    TopologyByExample.CompactTests.t2_k1h

/-- pi-Base T000228. -/
public theorem T000228 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (TopologyByExample.CompactTests.KOneHausdorff X) := @rule299 X _
assert_standard_axioms T000228

-- weak-hausdorff-implies-k2-hausdorff
private theorem rule300 (X : Type u) [TopologicalSpace X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.CompactTests.KTwoHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f15_1 _ _ inferInstance hn)

/-- pi-Base T000229. -/
public theorem T000229 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WeakHausdorffSpace X) → (TopologyByExample.CompactTests.KTwoHausdorff X) := @rule300 X _
assert_standard_axioms T000229

-- first-countable-unique-sequential-limits-implies-t2
private theorem rule301 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    T2Space X :=
    TopologyByExample.t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace

/-- pi-Base T000230. -/
public theorem T000230 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (TopologyByExample.UniqueSequentialLimitsSpace X) → (T2Space X) := @rule301 X _
assert_standard_axioms T000230

-- embeddable-in-real-line-implies-embeddable-in-euclidean-space
private theorem rule302 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.EuclideanEmbeddable X :=
    TopologyByExample.EuclideanEmbeddable.of_real_line

/-- pi-Base T000231. -/
public theorem T000231 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EmbeddableInRealLine X) → (TopologyByExample.EuclideanEmbeddable X) := @rule302 X _
assert_standard_axioms T000231

-- embeddable-in-real-line-tpd-implies-zero-dim
private theorem rule303 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_totallyPathDisconnected_zeroDimensional

/-- pi-Base T000232. -/
public theorem T000232 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TotallyPathDisconnectedSpace X) → (TopologyByExample.EmbeddableInRealLine X) → (ZeroDimensionalSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule303 X _ h1 h0)
assert_standard_axioms T000232

-- biconnected-t2-implies-totally-path-disconnected
private theorem rule304 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [T2Space X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.BiconnectedSpace.totallyPathDisconnectedSpace

-- completely-metrizable-locally-connected-implies-locally-path-connected
private theorem rule305 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected

-- connected-embeddable-in-real-line-implies-linearly-orderable
private theorem rule306 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.PolishSpaces.connected_embeddableInRealLine_linearlyOrderable

-- connected-embeddable-in-real-line-implies-locally-connected
private theorem rule307 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.connected_embeddableInRealLine_locallyConnected

-- connected-nonempty-embeddable-in-real-line-implies-contractible
private theorem rule308 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.PolishSpaces.connected_nonempty_embeddableInRealLine_contractible

-- connected-not-at-least-four-points-implies-biconnected
private theorem rule309 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ¬(4 ≤ Cardinal.mk X)) :
    TopologyByExample.BiconnectedSpace X :=
    TopologyByExample.SmallCardinalities.biconnected h2

-- connected-totally-disconnected-implies-discrete
private theorem rule310 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_preconnectedSpace

-- contractible-linearly-orderable-implies-completely-metrizable
private theorem rule311 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.isCompletelyMetrizableSpace_of_contractibleSpace_orderTopology

-- embeddable-in-real-line-tpd-implies-td
private theorem rule312 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TotallyDisconnectedSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_totallyPathDisconnected_totallyDisconnected

-- go-space-implies-t2
private theorem rule313 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    T2Space X :=
    TopologyByExample.t2_of_go

/-- pi-Base T000233. -/
public theorem T000233 (X : Type u) [TopologicalSpace X] :
    (PreconnectedSpace X) → (TopologyByExample.EmbeddableInRealLine X) → (LocallyPathConnectedSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := Classical.byContradiction fun h ↦ h (@rule306 X _ h0 h1)
  have h4 : LocallyConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule307 X _ h0 h1)
  have h5 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) := fun h ↦ h2 (@rule305 X _ h h4)
  have h6 : ¬(ContractibleSpace X) := fun h ↦ h5 (@rule311 X _ h h3)
  have h7 : IsEmpty X := Classical.byContradiction fun h ↦ h6 (@rule308 X _ h0 h1 (not_isEmpty_iff.mp h))
  have h8 : ¬(DiscreteTopology X) := fun h ↦ h5 (@rule82 X _ h)
  have h9 : ¬(TotallyDisconnectedSpace X) := fun h ↦ h8 (@rule310 X _ h0 h)
  have h10 : TopologyByExample.GeneralizedOrderedSpace X := Classical.byContradiction fun h ↦ h (@rule185 X _ h1)
  have h11 : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) := fun h ↦ h9 (@rule312 X _ h1 h)
  have h12 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule65 X h7)
  have h13 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule59 X h h12
  have h14 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h13 (@rule58 X h)
  have h15 : TopologyByExample.BiconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule309 X _ h0 h14)
  have h16 : ¬(T2Space X) := fun h ↦ h11 (@rule304 X _ h15 h)
  exact h16 (@rule313 X _ h10)
assert_standard_axioms T000233

-- strongly-kc-implies-kc-space
private theorem rule314 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyKCSpace X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kc_of_stronglyKC

/-- pi-Base T000234. -/
public theorem T000234 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyKCSpace X) → (TopologyByExample.KCSpace X) := @rule314 X _
assert_standard_axioms T000234

-- sequential-unique-sequential-limits-implies-strongly-kc
private theorem rule315 (X : Type u) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.SequenceLimits.stronglyKC

/-- pi-Base T000235. -/
public theorem T000235 (X : Type u) [TopologicalSpace X] :
    (SequentialSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace X) → (TopologyByExample.StronglyKCSpace X) := @rule315 X _
assert_standard_axioms T000235

-- go-space-countable-tightness-implies-first-countable
private theorem rule316 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [TopologyByExample.CountablyTightSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.GeneralizedOrderedSpace.first_of_tight

/-- pi-Base T000236. -/
public theorem T000236 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (TopologyByExample.CountablyTightSpace X) → (FirstCountableTopology X) := @rule316 X _
assert_standard_axioms T000236

-- hemicompact-implies-sigma-compact
private theorem rule317 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    SigmaCompactSpace X :=
    TopologyByExample.CompactTests.hemi_sigma

/-- pi-Base T000237. -/
public theorem T000237 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.Hemicompact X) → (SigmaCompactSpace X) := @rule317 X _
assert_standard_axioms T000237

-- countable-implies-locally-countable
private theorem rule318 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.LocallyCountableSpace X :=
    TopologyByExample.LocallyCountableSpace.of_countable

/-- pi-Base T000238. -/
public theorem T000238 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (TopologyByExample.LocallyCountableSpace X) := @rule318 X _
assert_standard_axioms T000238

-- compact-metrizable-implies-dyadic
private theorem rule319 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.DyadicSpace X :=
    TopologyByExample.CompactHausdorff.compact_metrizable_dyadic

-- compact-t2-cardinality-at-most-c-implies-weight-at-most-c
private theorem rule320 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] (h3 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight h3

-- compact-t2-frechet-urysohn-ccc-implies-cardinality-at-most-c
private theorem rule321 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [FrechetUrysohnSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.compact_t2_frechetUrysohn_ccc_cardAtMostContinuum h4

-- connected-locally-arc-connected-hausdorff-implies-arc-connected
private theorem rule322 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] [T2Space X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.injectivelyPathConnectedSpace_of_preconnected_locally

-- corson-compact-implies-embeds-in-w-group
private theorem rule323 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    TopologyByExample.PointGames.corson_group

-- dyadic-implies-ccc
private theorem rule324 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.CompactHausdorff.dyadic_ccc

-- dyadic-implies-t2
private theorem rule325 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    T2Space X :=
    TopologyByExample.CompactHausdorff.dyadic_t2

-- dyadic-weight-at-most-c-implies-separable
private theorem rule326 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] [TopologyByExample.WeightAtMostContinuum X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_weightAtMostContinuum_separable

-- embeds-in-w-group-separable-implies-pseudometrizable
private theorem rule327 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] [TopologicalSpace.SeparableSpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.SatD.embedsInWGroup_separable_pseudoMetrizable

-- hausdorff-locally-path-connected-implies-locally-arc-connected
private theorem rule328 (X : Type u) [TopologicalSpace X] [T2Space X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    TopologyByExample.locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

-- hemicompact-implies-markov-k-rothberger
private theorem rule329 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    TopologyByExample.CoverGames.Wins .compact .one .current X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k1_1 _ _ inferInstance hn)

-- k-omega-1-space-implies-hemicompact
private theorem rule330 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CompactTests.omega_hemi_of_arbitrary h1

-- markov-k-menger-pseudometrizable-implies-locally-compact
private theorem rule331 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) [TopologicalSpace.PseudoMetrizableSpace X] :
    LocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T287 _ _ hn h1 inferInstance)

-- markov-k-rothberger-implies-markov-k-menger
private theorem rule332 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CoverGames.Wins .compact .fin .current X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- pi-Base T000239. -/
public theorem T000239 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (PreconnectedSpace X) → (LocallyConnectedSpace X) → (TopologicalSpace.MetrizableSpace X) → (TopologyByExample.InjectivelyPathConnectedSpace X) := by
  intro h0 h1 h2 h3
  apply Classical.byContradiction
  intro h4
  have h5 : TopologyByExample.CompactTests.KOmega false X := Classical.byContradiction fun h ↦ h (@rule62 X _ h0)
  have h6 : TopologyByExample.DyadicSpace X := Classical.byContradiction fun h ↦ h (@rule319 X _ h0 h3)
  have h7 : TopologyByExample.EberleinCompactSpace X := Classical.byContradiction fun h ↦ h (@rule289 X _ h0 h3)
  have h8 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := Classical.byContradiction fun h ↦ h (@rule324 X _ h6)
  have h9 : T2Space X := Classical.byContradiction fun h ↦ h (@rule325 X _ h6)
  have h10 : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X) := fun h ↦ h4 (@rule322 X _ h1 h h9)
  have h11 : TopologyByExample.CorsonCompactSpace X := Classical.byContradiction fun h ↦ h (@rule290 X _ h7)
  have h12 : TopologyByExample.EmbedsInWGroup X := Classical.byContradiction fun h ↦ h (@rule323 X _ h11)
  have h13 : FrechetUrysohnSpace X := Classical.byContradiction fun h ↦ h (@rule285 X _ h11)
  have h14 : Cardinal.mk X ≤ Cardinal.continuum := Classical.byContradiction fun h ↦ h (@rule321 X _ h0 h9 h13 h8)
  have h15 : TopologyByExample.WeightAtMostContinuum X := Classical.byContradiction fun h ↦ h (@rule320 X _ h0 h9 h14)
  have h16 : TopologicalSpace.SeparableSpace X := Classical.byContradiction fun h ↦ h (@rule326 X _ h6 h15)
  have h17 : TopologicalSpace.PseudoMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule327 X _ h12 h16)
  have h18 : ¬(LocallyPathConnectedSpace X) := fun h ↦ h10 (@rule328 X _ h9 h)
  have h19 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) := fun h ↦ h18 (@rule305 X _ h h2)
  have h20 : TopologyByExample.CompactTests.Hemicompact X := Classical.byContradiction fun h ↦ h (@rule330 X _ h5)
  have h21 : TopologyByExample.CoverGames.Wins .compact .one .current X := Classical.byContradiction fun h ↦ h (@rule329 X _ h20)
  have h22 : TopologyByExample.CoverGames.Wins .compact .fin .current X := Classical.byContradiction fun h ↦ h (@rule332 X _ h21)
  have h23 : LocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule331 X _ h22 h17)
  have h24 : TopologyByExample.LocallyMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule249 X _ h3)
  have h25 : TopologyByExample.LocallyHausdorffSpace X := Classical.byContradiction fun h ↦ h (@rule76 X _ h24)
  have h26 : TopologyByExample.StronglyChoquetSpace X := Classical.byContradiction fun h ↦ h (@rule239 X _ h23 h25)
  exact h19 (@rule195 X _ h3 h26)
assert_standard_axioms T000239

-- path-connected-weak-hausdorff-implies-embedded-arc-connected
private theorem rule333 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.embedded_of_weak

/-- pi-Base T000240. -/
public theorem T000240 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.WeakHausdorffSpace X) → (TopologyByExample.ArcConnectedSpace X) := @rule333 X _
assert_standard_axioms T000240

-- aleph-zero-space-implies-regular-hausdorff
private theorem rule334 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.AlephZero.regularHausdorff h1

/-- pi-Base T000241. -/
public theorem T000241 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) → ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.CountableKNetwork X := Classical.byContradiction fun h ↦ h (@rule183 X _ h0)
  have h3 : RegularSpace X ∧ T2Space X := Classical.byContradiction fun h ↦ h (@rule334 X _ h0)
  have h4 : TopologyByExample.CountableNetwork X := Classical.byContradiction fun h ↦ h (@rule13 X _ h2)
  exact h1 (@rule118 X _ h3 h4)
assert_standard_axioms T000241

-- cosmic-implies-regular-hausdorff
private theorem rule335 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Cosmic.regularHausdorff h1

/-- pi-Base T000242. -/
public theorem T000242 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) → ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.CountableNetwork X := Classical.byContradiction fun h ↦ h (@rule107 X _ h0)
  have h3 : RegularSpace X ∧ T2Space X := Classical.byContradiction fun h ↦ h (@rule335 X _ h0)
  have h4 : TopologyByExample.SigmaLocallyFiniteNetwork X := Classical.byContradiction fun h ↦ h (@rule38 X _ h2)
  exact h1 (@rule212 X _ h3 h4)
assert_standard_axioms T000242

-- countable-k-network-implies-sigma-locally-finite-k-network
private theorem rule336 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.of_countable

/-- pi-Base T000243. -/
public theorem T000243 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) → ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.CountableKNetwork X := Classical.byContradiction fun h ↦ h (@rule183 X _ h0)
  have h3 : RegularSpace X ∧ T2Space X := Classical.byContradiction fun h ↦ h (@rule334 X _ h0)
  have h4 : TopologyByExample.SigmaLocallyFiniteKNetwork X := Classical.byContradiction fun h ↦ h (@rule336 X _ h2)
  exact h1 (@rule263 X _ h3 h4)
assert_standard_axioms T000243

-- aleph-space-implies-regular-hausdorff
private theorem rule337 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Aleph.regularHausdorff h1

/-- pi-Base T000244. -/
public theorem T000244 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) → ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : RegularSpace X ∧ T2Space X := Classical.byContradiction fun h ↦ h (@rule337 X _ h0)
  have h3 : TopologyByExample.SigmaLocallyFiniteKNetwork X := Classical.byContradiction fun h ↦ h (@rule250 X _ h0)
  have h4 : ¬(TopologyByExample.SigmaLocallyFiniteNetwork X) := fun h ↦ h1 (@rule212 X _ h2 h)
  exact h4 (@rule49 X _ h3)
assert_standard_axioms T000244

/-- pi-Base T000245. -/
public theorem T000245 (X : Type u) [TopologicalSpace X] :
    (LocallyCompactSpace X) → (WeaklyLocallyCompactSpace X) := @rule233 X _
assert_standard_axioms T000245

-- regular-weakly-locally-compact-implies-locally-compact
private theorem rule338 (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_regularSpace_of_weaklyLocallyCompactSpace

/-- pi-Base T000246. -/
public theorem T000246 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (RegularSpace X) → (LocallyCompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule338 X _ h1 h0)
assert_standard_axioms T000246

/-- pi-Base T000247. -/
public theorem T000247 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (IndiscreteTopology X) → (Subsingleton X) := @rule277 X _
assert_standard_axioms T000247

-- subsingleton-implies-discrete
private theorem rule339 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    DiscreteTopology X :=
    inferInstance

/-- pi-Base T000248. -/
public theorem T000248 (X : Type u) [TopologicalSpace X] :
    (Subsingleton X) → (DiscreteTopology X) := @rule339 X _
assert_standard_axioms T000248

-- subsingleton-implies-indiscrete
private theorem rule340 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    IndiscreteTopology X :=
    inferInstance

/-- pi-Base T000249. -/
public theorem T000249 (X : Type u) [TopologicalSpace X] :
    (Subsingleton X) → (IndiscreteTopology X) := @rule340 X _
assert_standard_axioms T000249

-- subsingleton-implies-finite
private theorem rule341 (X : Type u) [Subsingleton X] :
    Finite X :=
    inferInstance

/-- pi-Base T000250. -/
public theorem T000250 (X : Type u) :
    (¬(Finite X)) → (¬(Subsingleton X)) := by
  intro h0 h1
  exact h0 (@rule341 X h1)
assert_standard_axioms T000250

-- indiscrete-implies-finitely-many-open-sets
private theorem rule342 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologyByExample.FiniteOpens.of_indiscrete

/-- pi-Base T000251. -/
public theorem T000251 (X : Type u) [TopologicalSpace X] :
    (IndiscreteTopology X) → (Finite (TopologicalSpace.Opens X)) := @rule342 X _
assert_standard_axioms T000251

/-- pi-Base T000252. -/
public theorem T000252 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PartitionTopologySpace X) → (TopologicalSpace.PseudoMetrizableSpace X) := @rule95 X _
assert_standard_axioms T000252

-- indiscrete-t0-implies-subsingleton
private theorem rule343 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [T0Space X] :
    Subsingleton X :=
    subsingleton_iff_indiscreteTopology.2 inferInstance

/-- pi-Base T000253. -/
public theorem T000253 (X : Type u) [TopologicalSpace X] :
    (¬(Subsingleton X)) → (T0Space X) → (¬(IndiscreteTopology X)) := by
  intro h0 h1 h2
  exact h0 (@rule343 X _ h2 h1)
assert_standard_axioms T000253

-- hereditarily-lindelof-implies-lindelof
private theorem rule344 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    LindelofSpace X :=
    inferInstance

/-- pi-Base T000254. -/
public theorem T000254 (X : Type u) [TopologicalSpace X] :
    (HereditarilyLindelofSpace X) → (LindelofSpace X) := @rule344 X _
assert_standard_axioms T000254

-- gdelta-space-lindelof-implies-hereditarily-lindelof
private theorem rule345 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] [LindelofSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.GDeltaSpace.hereditarilyLindelof

/-- pi-Base T000255. -/
public theorem T000255 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (TopologyByExample.GDeltaSpace X) → (HereditarilyLindelofSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule345 X _ h1 h0)
assert_standard_axioms T000255

-- perfectly-normal-implies-gdelta-space
private theorem rule346 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.GDeltaSpace.of_perfectlyNormal

/-- pi-Base T000256. -/
public theorem T000256 (X : Type u) [TopologicalSpace X] :
    (PerfectlyNormalSpace X) → (TopologyByExample.GDeltaSpace X) := @rule346 X _
assert_standard_axioms T000256

-- normal-gdelta-space-implies-perfectly-normal
private theorem rule347 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.GDeltaSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.GDeltaSpace.perfectlyNormal

/-- pi-Base T000257. -/
public theorem T000257 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X) → (TopologyByExample.GDeltaSpace X) → (PerfectlyNormalSpace X) := @rule347 X _
assert_standard_axioms T000257

-- regular-hereditarily-lindelof-implies-perfectly-normal
private theorem rule348 (X : Type u) [TopologicalSpace X] [RegularSpace X] [HereditarilyLindelofSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

/-- pi-Base T000258. -/
public theorem T000258 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (HereditarilyLindelofSpace X) → (PerfectlyNormalSpace X) := @rule348 X _
assert_standard_axioms T000258

/-- pi-Base T000259. -/
public theorem T000259 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (TopologyByExample.CountableNetwork X) := @rule26 X _
assert_standard_axioms T000259

-- countable-network-implies-hereditarily-lindelof
private theorem rule349 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.CountableNetwork.hereditarilyLindelof

/-- pi-Base T000260. -/
public theorem T000260 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableNetwork X) → (HereditarilyLindelofSpace X) := @rule349 X _
assert_standard_axioms T000260

-- countable-r0-implies-gdelta-space
private theorem rule350 (X : Type u) [TopologicalSpace X] [Countable X] [R0Space X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.GDeltaSpace.of_countable

/-- pi-Base T000261. -/
public theorem T000261 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (R0Space X) → (TopologyByExample.GDeltaSpace X) := @rule350 X _
assert_standard_axioms T000261

-- r1-hyperconnected-implies-indiscrete
private theorem rule351 (X : Type u) [TopologicalSpace X] [R1Space X] [PreirreducibleSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscrete_of_r1_preirreducible

/-- pi-Base T000262. -/
public theorem T000262 (X : Type u) [TopologicalSpace X] :
    (R1Space X) → (PreirreducibleSpace X) → (IndiscreteTopology X) := @rule351 X _
assert_standard_axioms T000262

-- hereditarily-lindelof-scattered-implies-countable
private theorem rule352 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
    TopologyByExample.ScatteredSpace.countable

/-- pi-Base T000263. -/
public theorem T000263 (X : Type u) [TopologicalSpace X] :
    (HereditarilyLindelofSpace X) → (TopologyByExample.ScatteredSpace X) → (Countable X) := @rule352 X _
assert_standard_axioms T000263

-- metrizable-implies-pseudometrizable
private theorem rule353 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    inferInstance

/-- pi-Base T000264. -/
public theorem T000264 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace X) → (TopologicalSpace.PseudoMetrizableSpace X) := @rule353 X _
assert_standard_axioms T000264

-- pseudometrizable-t0-implies-metrizable
private theorem rule354 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] [T0Space X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance

/-- pi-Base T000265. -/
public theorem T000265 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.PseudoMetrizableSpace X) → (T0Space X) → (TopologicalSpace.MetrizableSpace X) := @rule354 X _
assert_standard_axioms T000265

-- finite-implies-locally-finite
private theorem rule355 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.LocallyFiniteSpace.of_finite

/-- pi-Base T000266. -/
public theorem T000266 (X : Type u) [TopologicalSpace X] :
    (Finite X) → (TopologyByExample.LocallyFiniteSpace X) := @rule355 X _
assert_standard_axioms T000266

-- alexandrov-t1-implies-discrete
private theorem rule356 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance

/-- pi-Base T000267. -/
public theorem T000267 (X : Type u) [TopologicalSpace X] :
    (AlexandrovDiscrete X) → (T1Space X) → (DiscreteTopology X) := @rule356 X _
assert_standard_axioms T000267

-- pseudometrizable-implies-perfectly-normal
private theorem rule357 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    PerfectlyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f11_1 _ _ inferInstance hn)

/-- pi-Base T000268. -/
public theorem T000268 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.PseudoMetrizableSpace X) → (PerfectlyNormalSpace X) := @rule357 X _
assert_standard_axioms T000268

-- t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional
private theorem rule358 (X : Type u) [TopologicalSpace X] [T2Space X] [TotallyDisconnectedSpace X] [WeaklyLocallyCompactSpace X] :
    ZeroDimensionalSpace X :=
    inferInstance

/-- pi-Base T000269. -/
public theorem T000269 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (T2Space X) → (TotallyDisconnectedSpace X) → (ZeroDimensionalSpace X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  exact h3 (@rule358 X _ h1 h2 h0)
assert_standard_axioms T000269

-- second-countable-implies-first-countable
private theorem rule359 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    FirstCountableTopology X :=
    inferInstance

/-- pi-Base T000270. -/
public theorem T000270 (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology X) → (FirstCountableTopology X) := @rule359 X _
assert_standard_axioms T000270

-- second-countable-implies-countable-k-network
private theorem rule360 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.CountableKNetwork.of_secondCountable

/-- pi-Base T000271. -/
public theorem T000271 (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology X) → (TopologyByExample.CountableKNetwork X) := @rule360 X _
assert_standard_axioms T000271

-- second-countable-implies-k-lindelof
private theorem rule361 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k4_1 _ _ inferInstance hn)

/-- pi-Base T000272. -/
public theorem T000272 (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology X) → (TopologyByExample.CoverGames.CountableSubcover .compact X) := @rule361 X _
assert_standard_axioms T000272

-- go-space-implies-monotonically-normal
private theorem rule362 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    TopologyByExample.SatV2.monotonicallyNormal_of_generalizedOrdered

-- hereditarily-collectionwise-normal-implies-completely-normal
private theorem rule363 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormal_of_hereditaryCollectionwise

-- monotonically-normal-implies-hereditarily-collectionwise-normal
private theorem rule364 (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwise_of_monotoneNormal

/-- pi-Base T000273. -/
public theorem T000273 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (CompletelyNormalSpace X ∧ T2Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.MonotonicallyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule362 X _ h0)
  have h3 : T2Space X := Classical.byContradiction fun h ↦ h (@rule313 X _ h0)
  have h4 : ¬(CompletelyNormalSpace X) := fun h ↦ h1 (@rule164 X _ h h3)
  have h5 : ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace X) := fun h ↦ h4 (@rule363 X _ h)
  exact h5 (@rule364 X _ h2)
assert_standard_axioms T000273

-- discrete-implies-linearly-orderable
private theorem rule365 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.discrete_linearlyOrderable

/-- pi-Base T000274. -/
public theorem T000274 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) := @rule365 X _
assert_standard_axioms T000274

-- linearly-orderable-connected-separable-implies-second-countable
private theorem rule366 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_linearlyOrderable_of_preconnected_of_separable h3

/-- pi-Base T000275. -/
public theorem T000275 (X : Type u) [TopologicalSpace X] :
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (PreconnectedSpace X) → (TopologicalSpace.SeparableSpace X) → (SecondCountableTopology X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  exact h3 (@rule366 X _ h1 h2 h0)
assert_standard_axioms T000275

-- hereditarily-lindelof-implies-countable-spread
private theorem rule367 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilyLindelof

/-- pi-Base T000276. -/
public theorem T000276 (X : Type u) [TopologicalSpace X] :
    (HereditarilyLindelofSpace X) → (TopologyByExample.CountableSpread X) := @rule367 X _
assert_standard_axioms T000276

-- go-space-countable-chain-condition-implies-hereditarily-lindelof
private theorem rule368 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    HereditarilyLindelofSpace X :=
    TopologyByExample.GeneralizedOrderedSpace.hereditarilyLindelof h2

/-- pi-Base T000277. -/
public theorem T000277 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (HereditarilyLindelofSpace X) := @rule368 X _
assert_standard_axioms T000277

-- go-space-countable-chain-condition-implies-first-countable
private theorem rule369 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    FirstCountableTopology X :=
    TopologyByExample.GeneralizedOrderedSpace.first_of_ccc h2

/-- pi-Base T000278. -/
public theorem T000278 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology X) := @rule369 X _
assert_standard_axioms T000278

-- first-countable-hemicompact-implies-weakly-locally-compact
private theorem rule370 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.CompactTests.Hemicompact X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.CompactTests.first_hemi

/-- pi-Base T000279. -/
public theorem T000279 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.Hemicompact X) → (FirstCountableTopology X) → (WeaklyLocallyCompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule370 X _ h1 h0)
assert_standard_axioms T000279

-- locally-countable-t1-implies-totally-path-disconnected
private theorem rule371 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [T1Space X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.no_paths_locally_countable

/-- pi-Base T000280. -/
public theorem T000280 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyCountableSpace X) → (T1Space X) → (TopologyByExample.TotallyPathDisconnectedSpace X) := @rule371 X _
assert_standard_axioms T000280

-- t2-implies-r1
private theorem rule372 (X : Type u) [TopologicalSpace X] [T2Space X] :
    R1Space X :=
    inferInstance

/-- pi-Base T000281. -/
public theorem T000281 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (R1Space X) := @rule372 X _
assert_standard_axioms T000281

/-- pi-Base T000282. -/
public theorem T000282 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (R1Space X) := @rule161 X _
assert_standard_axioms T000282

/-- pi-Base T000283. -/
public theorem T000283 (X : Type u) [TopologicalSpace X] :
    (R1Space X) → (T0Space X) → (T2Space X) := @rule160 X _
assert_standard_axioms T000283

-- alexandrov-implies-locally-compact
private theorem rule373 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyCompactSpace X :=
    inferInstance

/-- pi-Base T000284. -/
public theorem T000284 (X : Type u) [TopologicalSpace X] :
    (AlexandrovDiscrete X) → (LocallyCompactSpace X) := @rule373 X _
assert_standard_axioms T000284

-- alexandrov-implies-first-countable
private theorem rule374 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    FirstCountableTopology X :=
    inferInstance

/-- pi-Base T000285. -/
public theorem T000285 (X : Type u) [TopologicalSpace X] :
    (AlexandrovDiscrete X) → (FirstCountableTopology X) := @rule374 X _
assert_standard_axioms T000285

-- r1-implies-r0
private theorem rule375 (X : Type u) [TopologicalSpace X] [R1Space X] :
    R0Space X :=
    inferInstance

/-- pi-Base T000286. -/
public theorem T000286 (X : Type u) [TopologicalSpace X] :
    (R1Space X) → (R0Space X) := @rule375 X _
assert_standard_axioms T000286

/-- pi-Base T000287. -/
public theorem T000287 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (R0Space X) := @rule162 X _
assert_standard_axioms T000287

-- r0-t0-implies-t1
private theorem rule376 (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance

/-- pi-Base T000288. -/
public theorem T000288 (X : Type u) [TopologicalSpace X] :
    (R0Space X) → (T0Space X) → (T1Space X) := @rule376 X _
assert_standard_axioms T000288

-- gdelta-space-implies-r0
private theorem rule377 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] :
    R0Space X :=
    TopologyByExample.GDeltaSpace.r0

/-- pi-Base T000289. -/
public theorem T000289 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GDeltaSpace X) → (R0Space X) := @rule377 X _
assert_standard_axioms T000289

-- topological-manifold-with-boundary-implies-locally-n-euclidean-half-space
private theorem rule378 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.dimension h1

/-- pi-Base T000290. -/
public theorem T000290 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Manifold true X) → (TopologyByExample.LocalModels.Fixed true X) := @rule378 X _
assert_standard_axioms T000290

-- anticompact-countable-implies-hemicompact
private theorem rule379 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [Countable X] :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.AnticompactSpace.hemicompact

/-- pi-Base T000291. -/
public theorem T000291 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (Countable X) → (TopologyByExample.CompactTests.Hemicompact X) := @rule379 X _
assert_standard_axioms T000291

-- anticompact-k1-space-implies-locally-finite
private theorem rule380 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [CompactlyCoherentSpace X] :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.AnticompactSpace.locallyFinite

/-- pi-Base T000292. -/
public theorem T000292 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (CompactlyCoherentSpace X) → (TopologyByExample.LocallyFiniteSpace X) := @rule380 X _
assert_standard_axioms T000292

-- locally-finite-implies-anticompact
private theorem rule381 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.LocallyFiniteSpace.anticompact

/-- pi-Base T000293. -/
public theorem T000293 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyFiniteSpace X) → (TopologyByExample.AnticompactSpace X) := @rule381 X _
assert_standard_axioms T000293

-- go-space-separable-implies-hereditarily-separable
private theorem rule382 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.GeneralizedOrderedSpace.hereditarilySeparable

/-- pi-Base T000294. -/
public theorem T000294 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (TopologicalSpace.SeparableSpace X) → (TopologyByExample.HereditarilySeparableSpace X) := @rule382 X _
assert_standard_axioms T000294

/-- pi-Base T000295. -/
public theorem T000295 (X : Type u) :
    (¬(Subsingleton X)) → (¬(IsEmpty X)) := by
  intro h0 h1
  exact h0 (@rule65 X h1)
assert_standard_axioms T000295

-- hyperconnected-completely-normal-implies-hereditarily-connected
private theorem rule383 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [CompletelyNormalSpace X] :
    TopologyByExample.HereditarilyConnectedSpace X :=
    TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace

-- indiscrete-implies-hyperconnected
private theorem rule384 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_indiscreteTopology

-- indiscrete-perfectly-normal
private theorem rule385 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.IndiscreteTopology.perfectlyNormalSpace

/-- pi-Base T000296. -/
public theorem T000296 (X : Type u) [TopologicalSpace X] :
    (IndiscreteTopology X) → (TopologyByExample.HereditarilyConnectedSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : PreirreducibleSpace X := Classical.byContradiction fun h ↦ h (@rule384 X _ h0)
  have h3 : ¬(CompletelyNormalSpace X) := fun h ↦ h1 (@rule383 X _ h2 h)
  have h4 : PerfectlyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule385 X _ h0)
  exact h3 (@rule215 X _ h4)
assert_standard_axioms T000296

-- countable-endomorphisms-implies-countable
private theorem rule386 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] :
    Countable X :=
    TopologyByExample.countable_of_countableEndomorphisms

/-- pi-Base T000297. -/
public theorem T000297 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableEndomorphisms X) → (Countable X) := @rule386 X _
assert_standard_axioms T000297

-- countable-endomorphisms-regular-implies-finite
private theorem rule387 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] [RegularSpace X] :
    Finite X :=
    TopologyByExample.CountableEndomorphisms.regular

/-- pi-Base T000298. -/
public theorem T000298 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableEndomorphisms X) → (RegularSpace X) → (Finite X) := @rule387 X _
assert_standard_axioms T000298

-- finite-implies-countable-endomorphisms
private theorem rule388 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.CountableEndomorphisms X :=
    TopologyByExample.countableEndomorphisms_of_finite

/-- pi-Base T000299. -/
public theorem T000299 (X : Type u) [TopologicalSpace X] :
    (Finite X) → (TopologyByExample.CountableEndomorphisms X) := @rule388 X _
assert_standard_axioms T000299

-- cardinality-less-than-c-implies-strongly-zero-dimensional
private theorem rule389 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    TopologyByExample.strong_zero_of_small h1

/-- pi-Base T000300. -/
public theorem T000300 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X < Cardinal.continuum) → (TopologyByExample.StronglyZeroDimensionalSpace X) := @rule389 X _
assert_standard_axioms T000300

-- countable-endomorphisms-alexandrov-implies-finite
private theorem rule390 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] [AlexandrovDiscrete X] :
    Finite X :=
    TopologyByExample.CountableEndomorphisms.alexandrov

/-- pi-Base T000301. -/
public theorem T000301 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableEndomorphisms X) → (AlexandrovDiscrete X) → (Finite X) := @rule390 X _
assert_standard_axioms T000301

-- collectionwise-normal-developable-implies-sigma-locally-finite-base
private theorem rule391 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] [TopologyByExample.Develop.Developable X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.SatK.sigmaLocallyFiniteBase_of_developable

-- countable-implies-hereditarily-lindelof
private theorem rule392 (X : Type u) [TopologicalSpace X] [Countable X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.hereditarilyLindelofSpace_of_countable

-- normal-countable-spread-implies-collectionwise-normal
private theorem rule393 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.CountableSpread X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    TopologyByExample.collectionwiseNormal_of_spread

-- countably-compact-perfectly-normal-implies-first-countable
private theorem rule394 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

-- fully-t4-implies-normal
private theorem rule395 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    NormalSpace X :=
    inferInstance

-- second-countable-countable-r0-implies-developable
private theorem rule396 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] [Countable X] [R0Space X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.developable_of_countable

/-- pi-Base T000302. -/
public theorem T000302 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (CompactSpace X) → (R1Space X) → (TopologicalSpace.PseudoMetrizableSpace X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : CountablyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule0 X _ h1)
  have h5 : ParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule15 X _ h1)
  have h6 : HereditarilyLindelofSpace X := Classical.byContradiction fun h ↦ h (@rule392 X _ h0)
  have h7 : TopologyByExample.CountableSpread X := Classical.byContradiction fun h ↦ h (@rule367 X _ h6)
  have h8 : R0Space X := Classical.byContradiction fun h ↦ h (@rule375 X _ h2)
  have h9 : TopologyByExample.GDeltaSpace X := Classical.byContradiction fun h ↦ h (@rule350 X _ h0 h8)
  have h10 : TopologyByExample.FullyT4Space X := Classical.byContradiction fun h ↦ h (@rule230 X _ h2 h5)
  have h11 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule395 X _ h10)
  have h12 : TopologyByExample.CollectionwiseNormalSpace X := Classical.byContradiction fun h ↦ h (@rule393 X _ h11 h7)
  have h13 : PerfectlyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule347 X _ h11 h9)
  have h14 : FirstCountableTopology X := Classical.byContradiction fun h ↦ h (@rule394 X _ h4 h13)
  have h15 : SecondCountableTopology X := Classical.byContradiction fun h ↦ h (@rule282 X _ h0 h14)
  have h16 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule52 X _ h11 h8)
  have h17 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule50 X _ h16)
  have h18 : ¬(TopologyByExample.SigmaLocallyFiniteBase X) := fun h ↦ h3 (@rule27 X _ h17 h)
  have h19 : ¬(TopologyByExample.Develop.Developable X) := fun h ↦ h18 (@rule391 X _ h12 h)
  exact h19 (@rule396 X _ h15 h0 h8)
assert_standard_axioms T000302

-- anticompact-compact-implies-finite
private theorem rule397 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [CompactSpace X] :
    Finite X :=
    TopologyByExample.AnticompactSpace.finite

/-- pi-Base T000303. -/
public theorem T000303 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (CompactSpace X) → (Finite X) := @rule397 X _
assert_standard_axioms T000303

-- anticompact-sigma-compact-implies-countable
private theorem rule398 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SigmaCompactSpace X] :
    Countable X :=
    TopologyByExample.AnticompactSpace.countable

/-- pi-Base T000304. -/
public theorem T000304 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (SigmaCompactSpace X) → (Countable X) := @rule398 X _
assert_standard_axioms T000304

/-- pi-Base T000305. -/
public theorem T000305 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SequentiallyDiscreteSpace X) → (TopologyByExample.TotallyPathDisconnectedSpace X) := @rule292 X _
assert_standard_axioms T000305

-- nonempty-subsingleton-implies-has-isolated-point
private theorem rule399 (X : Type u) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.PolishSpaces.nonempty_subsingleton_hasIsolatedPoint

-- scattered-no-isolated-point-implies-subsingleton
private theorem rule400 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_scatteredSpace_of_not_hasIsolatedPoint h2

/-- pi-Base T000306. -/
public theorem T000306 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace X) → (¬(IsEmpty X)) → (TopologyByExample.HasIsolatedPoint X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(Subsingleton X) := fun h ↦ h2 (@rule399 X _ h (not_isEmpty_iff.mp h1))
  exact h3 (@rule400 X _ h0 h2)
assert_standard_axioms T000306

-- locally-finite-t0-implies-scattered
private theorem rule401 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] [T0Space X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.LocallyFiniteSpace.scattered

/-- pi-Base T000307. -/
public theorem T000307 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyFiniteSpace X) → (T0Space X) → (TopologyByExample.ScatteredSpace X) := @rule401 X _
assert_standard_axioms T000307

-- r0-has-isolated-point-connected-implies-subsingleton
private theorem rule402 (X : Type u) [TopologicalSpace X] [R0Space X] [TopologyByExample.HasIsolatedPoint X] [PreconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_r0_isolated_preconnected

/-- pi-Base T000308. -/
public theorem T000308 (X : Type u) [TopologicalSpace X] :
    (R0Space X) → (TopologyByExample.HasIsolatedPoint X) → (¬(Subsingleton X)) → (¬(PreconnectedSpace X)) := by
  intro h0 h1 h2 h3
  exact h2 (@rule402 X _ h0 h1 h3)
assert_standard_axioms T000308

-- first-countable-implies-weakly-first-countable
private theorem rule403 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.RadialMore.Weak X :=
    TopologyByExample.RadialMore.weak_first

/-- pi-Base T000309. -/
public theorem T000309 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (TopologyByExample.RadialMore.Weak X) := @rule403 X _
assert_standard_axioms T000309

/-- pi-Base T000310. -/
public theorem T000310 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (TopologyByExample.ClosedRetracts X) := @rule48 X _
assert_standard_axioms T000310

/-- pi-Base T000311. -/
public theorem T000311 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ClosedRetracts X) → (T1Space X) := @rule42 X _
assert_standard_axioms T000311

-- k1-space-kc-space-implies-closed-retracts
private theorem rule404 (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.ClosedRetracts X :=
    TopologyByExample.CompactTests.one_kc_closedRetracts

/-- pi-Base T000312. -/
public theorem T000312 (X : Type u) [TopologicalSpace X] :
    (CompactlyCoherentSpace X) → (TopologyByExample.KCSpace X) → (TopologyByExample.ClosedRetracts X) := @rule404 X _
assert_standard_axioms T000312

-- hyperconnected-implies-countable-chain-condition
private theorem rule405 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_preirreducibleSpace

/-- pi-Base T000313. -/
public theorem T000313 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := @rule405 X _
assert_standard_axioms T000313

-- isolated-point-implies-second-category
private theorem rule406 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasIsolatedPoint X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    TopologyByExample.not_isMeagre_univ_of_hasIsolatedPoint

/-- pi-Base T000314. -/
public theorem T000314 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasIsolatedPoint X) → (¬ IsMeagre (Set.univ : Set X)) := @rule406 X _
assert_standard_axioms T000314

-- k-omega-1-space-implies-k1-space
private theorem rule407 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) :
    CompactlyCoherentSpace X :=
    TopologyByExample.CompactTests.omega_one h1

-- k1-hausdorff-k1-space-implies-closed-retracts
private theorem rule408 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] [CompactlyCoherentSpace X] :
    TopologyByExample.ClosedRetracts X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f18_1 _ _ inferInstance inferInstance hn)

/-- pi-Base T000315. -/
public theorem T000315 (X : Type u) [TopologicalSpace X] :
    (IsEmpty X) → (¬(¬ IsMeagre (Set.univ : Set X))) := by
  intro h0 h1
  have h2 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) := Classical.byContradiction fun h ↦ h (@rule64 X _ h0)
  have h3 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule65 X h0)
  have h4 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule59 X h h3
  have h5 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h4 (@rule58 X h)
  have h6 : Finite X := Classical.byContradiction fun h ↦ h5 (@rule71 X h)
  have h7 : TopologyByExample.AnticompactSpace X := Classical.byContradiction fun h ↦ h (@rule67 X _ h6)
  have h8 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule68 X _ h6)
  have h9 : TopologyByExample.CompactTests.KOmega false X := Classical.byContradiction fun h ↦ h (@rule62 X _ h8)
  have h10 : Countable X := Classical.byContradiction fun h ↦ h (@rule69 X h6)
  have h11 : CompactlyCoherentSpace X := Classical.byContradiction fun h ↦ h (@rule407 X _ h9)
  have h12 : TopologyByExample.LocalModels.Fixed true X := Classical.byContradiction fun h ↦ h (@rule74 X _ h2)
  have h13 : ¬(TopologyByExample.HasIsolatedPoint X) := fun h ↦ @rule75 X _ h2 h
  have h14 : ¬(T1Space X) := fun h ↦ h13 (@rule63 X _ h10 h h1)
  have h15 : ¬(TopologyByExample.ClosedRetracts X) := fun h ↦ h14 (@rule42 X _ h)
  have h16 : ¬(TopologyByExample.CompactTests.KOneHausdorff X) := fun h ↦ h15 (@rule408 X _ h h11)
  have h17 : ¬(TopologyByExample.LocallyHausdorffSpace X) := fun h ↦ h16 (@rule57 X _ h7 h)
  have h18 : ¬(TopologyByExample.LocallyMetrizableSpace X) := fun h ↦ h17 (@rule76 X _ h)
  have h19 : ¬(TopologyByExample.LocalModels.Variable true X) := fun h ↦ h18 (@rule73 X _ h)
  exact h19 (@rule77 X _ h12)
assert_standard_axioms T000315

-- locally-n-euclidean-half-space-t2-second-countable-implies-topological-manifold-with-boundary
private theorem rule409 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [T2Space X] [SecondCountableTopology X] :
    TopologyByExample.LocalModels.Manifold true X :=
    TopologyByExample.LocalModels.manifold h1

/-- pi-Base T000316. -/
public theorem T000316 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Fixed true X) → (T2Space X) → (SecondCountableTopology X) → (TopologyByExample.LocalModels.Manifold true X) := @rule409 X _
assert_standard_axioms T000316

-- scattered-implies-strongly-choquet
private theorem rule410 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.scattered

/-- pi-Base T000317. -/
public theorem T000317 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace X) → (TopologyByExample.StronglyChoquetSpace X) := @rule410 X _
assert_standard_axioms T000317

-- anticompact-sequentially-discrete-implies-k1-hausdorff
private theorem rule411 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T838 _ _ inferInstance hn inferInstance)

-- anticompact-t1-implies-sequentially-discrete
private theorem rule412 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace

/-- pi-Base T000318. -/
public theorem T000318 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (T1Space X) → (TopologyByExample.CompactTests.KOneHausdorff X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(TopologyByExample.SequentiallyDiscreteSpace X) := fun h ↦ h2 (@rule411 X _ h0 h)
  exact h3 (@rule412 X _ h0 h1)
assert_standard_axioms T000318

/-- pi-Base T000319. -/
public theorem T000319 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (¬(TopologyByExample.HasIsolatedPoint X)) → (T1Space X) → (¬(¬ IsMeagre (Set.univ : Set X))) := by
  intro h0 h1 h2 h3
  exact h1 (@rule63 X _ h0 h2 h3)
assert_standard_axioms T000319

-- path-connected-implies-sigma-connected
private theorem rule413 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.RadialMore.SigmaConnected X :=
    TopologyByExample.RadialMore.path

/-- pi-Base T000320. -/
public theorem T000320 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.RadialMore.SigmaConnected X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(TopologyByExample.PathPreconnectedSpace X) := fun h ↦ h1 (@rule413 X _ h)
  exact h2 (@rule53 X _ h0)
assert_standard_axioms T000320

/-- pi-Base T000321. -/
public theorem T000321 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KOmega false X) → (TopologyByExample.CompactTests.Hemicompact X) := @rule330 X _
assert_standard_axioms T000321

/-- pi-Base T000322. -/
public theorem T000322 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KOmega false X) → (T1Space X) → (FirstCountableTopology X) → (WeaklyLocallyCompactSpace X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : ¬(TopologyByExample.CompactTests.Hemicompact X) := fun h ↦ h3 (@rule370 X _ h2 h)
  exact h4 (@rule330 X _ h0)
assert_standard_axioms T000322

/-- pi-Base T000323. -/
public theorem T000323 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KOmega false X) → (CompactlyCoherentSpace X) := @rule407 X _
assert_standard_axioms T000323

-- k3-space-implies-k2-space
private theorem rule414 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KThree X] :
    CompactlyGeneratedSpace X :=
    TopologyByExample.CompactTests.three_two

/-- pi-Base T000324. -/
public theorem T000324 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KThree X) → (CompactlyGeneratedSpace X) := @rule414 X _
assert_standard_axioms T000324

-- k2-space-implies-k1-space
private theorem rule415 (X : Type u) [TopologicalSpace X] [CompactlyGeneratedSpace X] :
    CompactlyCoherentSpace X :=
    TopologyByExample.CompactTests.two_one

/-- pi-Base T000325. -/
public theorem T000325 (X : Type u) [TopologicalSpace X] :
    (CompactlyGeneratedSpace X) → (CompactlyCoherentSpace X) := @rule415 X _
assert_standard_axioms T000325

-- pseudometrizable-implies-locally-pseudometrizable
private theorem rule416 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.of_pseudoMetrizable

/-- pi-Base T000326. -/
public theorem T000326 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.PseudoMetrizableSpace X) → (TopologyByExample.LocallyPseudoMetrizableSpace X) := @rule416 X _
assert_standard_axioms T000326

/-- pi-Base T000327. -/
public theorem T000327 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyMetrizableSpace X) → (TopologyByExample.LocallyPseudoMetrizableSpace X) := @rule237 X _
assert_standard_axioms T000327

/-- pi-Base T000328. -/
public theorem T000328 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyMetrizableSpace X) → (TopologyByExample.LocallyHausdorffSpace X) := @rule76 X _
assert_standard_axioms T000328

/-- pi-Base T000329. -/
public theorem T000329 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Variable true X) → (TopologyByExample.LocallyMetrizableSpace X) := @rule73 X _
assert_standard_axioms T000329

-- locally-pseudometrizable-implies-r0
private theorem rule417 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    R0Space X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.r0

/-- pi-Base T000330. -/
public theorem T000330 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyPseudoMetrizableSpace X) → (R0Space X) := @rule417 X _
assert_standard_axioms T000330

-- locally-pseudometrizable-t0-implies-locally-metrizable
private theorem rule418 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] [T0Space X] :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.locallyMetrizable

/-- pi-Base T000331. -/
public theorem T000331 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyPseudoMetrizableSpace X) → (T0Space X) → (TopologyByExample.LocallyMetrizableSpace X) := @rule418 X _
assert_standard_axioms T000331

/-- pi-Base T000332. -/
public theorem T000332 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Variable true X) → (LocallyCompactSpace X) := @rule234 X _
assert_standard_axioms T000332

-- topological-manifold-with-boundary-implies-t2
private theorem rule419 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    T2Space X :=
    TopologyByExample.LocalModels.hausdorff h1

/-- pi-Base T000333. -/
public theorem T000333 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Manifold true X) → (T2Space X) := @rule419 X _
assert_standard_axioms T000333

-- countable-network-t0-implies-cardinality-at-most-c
private theorem rule420 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] [T0Space X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c10_1 _ _ inferInstance inferInstance hn)

/-- pi-Base T000334. -/
public theorem T000334 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableNetwork X) → (T0Space X) → (Cardinal.mk X ≤ Cardinal.continuum) := @rule420 X _
assert_standard_axioms T000334

/-- pi-Base T000335. -/
public theorem T000335 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X ∧ T2Space X) → (NormalSpace X) := @rule177 X _
assert_standard_axioms T000335

/-- pi-Base T000336. -/
public theorem T000336 (X : Type u) [TopologicalSpace X] :
    (CompletelyNormalSpace X ∧ T2Space X) → (CompletelyNormalSpace X) := @rule175 X _
assert_standard_axioms T000336

-- fully-normal-implies-fully-t4
private theorem rule421 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_fullyNormalSpace h1

/-- pi-Base T000337. -/
public theorem T000337 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FullyT4Space X ∧ T1Space X) → (TopologyByExample.FullyT4Space X) := @rule421 X _
assert_standard_axioms T000337

/-- pi-Base T000338. -/
public theorem T000338 (X : Type u) [TopologicalSpace X] :
    (PerfectlyNormalSpace X ∧ T1Space X) → (PerfectlyNormalSpace X) := @rule217 X _
assert_standard_axioms T000338

-- spectral-implies-compact
private theorem rule422 (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    CompactSpace X :=
    TopologyByExample.Spectral.compact

/-- pi-Base T000339. -/
public theorem T000339 (X : Type u) [TopologicalSpace X] :
    (SpectralSpace X) → (CompactSpace X) := @rule422 X _
assert_standard_axioms T000339

-- topological-manifold-with-boundary-implies-second-countable
private theorem rule423 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    SecondCountableTopology X :=
    TopologyByExample.LocalModels.countable_base h1

/-- pi-Base T000340. -/
public theorem T000340 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Manifold true X) → (SecondCountableTopology X) := @rule423 X _
assert_standard_axioms T000340

-- countable-implies-markov-rothberger
private theorem rule424 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CoverGames.Wins .point .one .current X :=
    TopologyByExample.CoverGames.markov_of_countable

/-- pi-Base T000341. -/
public theorem T000341 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (TopologyByExample.CoverGames.Wins .point .one .current X) := @rule424 X _
assert_standard_axioms T000341

-- ultraparacompact-implies-strongly-paracompact
private theorem rule425 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.strong_of_ultra

/-- pi-Base T000342. -/
public theorem T000342 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraparacompactSpace X) → (TopologyByExample.StronglyParacompactSpace X) := @rule425 X _
assert_standard_axioms T000342

-- strongly-paracompact-implies-paracompact
private theorem rule426 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompact_of_strong

/-- pi-Base T000343. -/
public theorem T000343 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyParacompactSpace X) → (ParacompactSpace X) := @rule426 X _
assert_standard_axioms T000343

-- zero-dimensional-lindelof-implies-ultraparacompact
private theorem rule427 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.ultra_of_zero_lindelof

/-- pi-Base T000344. -/
public theorem T000344 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (ZeroDimensionalSpace X) → (TopologyByExample.UltraparacompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule427 X _ h1 h0)
assert_standard_axioms T000344

-- admits-group-implies-completely-regular
private theorem rule428 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegularSpace_of_admitsGroup

/-- pi-Base T000345. -/
public theorem T000345 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) → (CompletelyRegularSpace X) := @rule428 X _
assert_standard_axioms T000345

-- b-space-implies-compact-open-basis
private theorem rule429 (X : Type u) [TopologicalSpace X] [TopologyByExample.BSpace X] :
    PrespectralSpace X :=
    TopologyByExample.prespectralSpace_of_bSpace

-- compact-open-basis-quasi-sober-implies-strongly-choquet
private theorem rule430 (X : Type u) [TopologicalSpace X] [PrespectralSpace X] [QuasiSober X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.SatM.stronglyChoquetSpace_of_prespectral_quasiSober

-- countable-strongly-choquet-t1-implies-scattered
private theorem rule431 (X : Type u) [TopologicalSpace X] [Countable X] [TopologyByExample.StronglyChoquetSpace X] [T1Space X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.StronglyChoquetSpace.scattered_of_countable

-- finite-implies-well-filtered
private theorem rule432 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.finite_wellFilteredSpace

-- first-countable-well-filtered-implies-quasi-sober
private theorem rule433 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.WellFilteredSpace X] :
    QuasiSober X :=
    TopologyByExample.OpenProblems.Solutions.TbeOp4890.quasiSober_of_firstCountable_of_wellFiltered

-- scattered-no-isolated-implies-not-group
private theorem rule434 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_not_admitsTopologicalGroupStructure h2

/-- pi-Base T000346. -/
public theorem T000346 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) → (¬(IsEmpty X)) := by
  intro h0 h1
  have h2 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) := Classical.byContradiction fun h ↦ h (@rule64 X _ h1)
  have h3 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule65 X h1)
  have h4 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule59 X h h3
  have h5 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h4 (@rule58 X h)
  have h6 : Finite X := Classical.byContradiction fun h ↦ h5 (@rule71 X h)
  have h7 : AlexandrovDiscrete X := Classical.byContradiction fun h ↦ h (@rule66 X _ h6)
  have h8 : TopologyByExample.BSpace X := Classical.byContradiction fun h ↦ h (@rule56 X _ h7)
  have h9 : FirstCountableTopology X := Classical.byContradiction fun h ↦ h (@rule374 X _ h7)
  have h10 : PrespectralSpace X := Classical.byContradiction fun h ↦ h (@rule429 X _ h8)
  have h11 : Countable X := Classical.byContradiction fun h ↦ h (@rule69 X h6)
  have h12 : TopologyByExample.WellFilteredSpace X := Classical.byContradiction fun h ↦ h (@rule432 X _ h6)
  have h13 : QuasiSober X := Classical.byContradiction fun h ↦ h (@rule433 X _ h9 h12)
  have h14 : TopologyByExample.StronglyChoquetSpace X := Classical.byContradiction fun h ↦ h (@rule430 X _ h10 h13)
  have h15 : TopologyByExample.LocalModels.Fixed true X := Classical.byContradiction fun h ↦ h (@rule74 X _ h2)
  have h16 : ¬(TopologyByExample.HasIsolatedPoint X) := fun h ↦ @rule75 X _ h2 h
  have h17 : TopologyByExample.LocalModels.Variable true X := Classical.byContradiction fun h ↦ h (@rule77 X _ h15)
  have h18 : TopologyByExample.LocallyMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule73 X _ h17)
  have h19 : TopologyByExample.LocallyHausdorffSpace X := Classical.byContradiction fun h ↦ h (@rule76 X _ h18)
  have h20 : T1Space X := Classical.byContradiction fun h ↦ h (@rule235 X _ h19)
  have h21 : TopologyByExample.ScatteredSpace X := Classical.byContradiction fun h ↦ h (@rule431 X _ h11 h14 h20)
  exact @rule434 X _ h21 h16 h0
assert_standard_axioms T000346

/-- pi-Base T000347. -/
public theorem T000347 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) → (TopologyByExample.HomogeneousSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.BihomogeneousSpace X := Classical.byContradiction fun h ↦ h (@rule78 X _ h0)
  exact h1 (@rule79 X _ h2)
assert_standard_axioms T000347

-- first-countable-admits-group-structure-implies-pseudometrizable
private theorem rule435 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [FirstCountableTopology X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    by obtain ⟨g, hg⟩ := (inferInstance : TopologyByExample.AdmitsTopologicalGroupStructure X).out; exact TopologyByExample.pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable (G := X)

/-- pi-Base T000348. -/
public theorem T000348 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) → (FirstCountableTopology X) → (TopologicalSpace.PseudoMetrizableSpace X) := @rule435 X _
assert_standard_axioms T000348

-- connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous
private theorem rule436 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [BaireSpace X] [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.connected_secondCountable_baire_countableDenseHomogeneous_homogeneous

-- discrete-implies-countable-dense-homogeneous
private theorem rule437 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    TopologyByExample.PolishSpaces.countableDenseHomogeneous_of_discrete

-- finitely-many-open-sets-implies-alexandrov
private theorem rule438 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.FiniteOpens.alexandrovDiscrete h1

-- finitely-many-open-sets-implies-baire
private theorem rule439 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    BaireSpace X :=
    TopologyByExample.FiniteOpens.baireSpace h1

-- finitely-many-open-sets-implies-second-countable
private theorem rule440 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    SecondCountableTopology X :=
    TopologyByExample.FiniteOpens.secondCountable h1

-- indiscrete-connected
private theorem rule441 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PreconnectedSpace X :=
    TopologyByExample.IndiscreteTopology.preconnectedSpace

-- indiscrete-implies-compact
private theorem rule442 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    CompactSpace X :=
    inferInstance

/-- pi-Base T000349. -/
public theorem T000349 (X : Type u) [TopologicalSpace X] :
    (IndiscreteTopology X) → (TopologyByExample.HomogeneousSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(TopologyByExample.BihomogeneousSpace X) := fun h ↦ h1 (@rule79 X _ h)
  have h3 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := fun h ↦ h2 (@rule78 X _ h)
  have h4 : PreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule441 X _ h0)
  have h5 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule442 X _ h0)
  have h6 : TopologyByExample.CompactTests.KOmega false X := Classical.byContradiction fun h ↦ h (@rule62 X _ h5)
  have h7 : Finite (TopologicalSpace.Opens X) := Classical.byContradiction fun h ↦ h (@rule342 X _ h0)
  have h8 : AlexandrovDiscrete X := Classical.byContradiction fun h ↦ h (@rule438 X _ h7)
  have h9 : BaireSpace X := Classical.byContradiction fun h ↦ h (@rule439 X _ h7)
  have h10 : SecondCountableTopology X := Classical.byContradiction fun h ↦ h (@rule440 X _ h7)
  have h11 : ¬(TopologyByExample.CountableDenseHomogeneousSpace X) := fun h ↦ h1 (@rule436 X _ h4 h10 h9 h)
  have h12 : ¬(DiscreteTopology X) := fun h ↦ h11 (@rule437 X _ h)
  have h13 : ¬(T1Space X) := fun h ↦ h12 (@rule356 X _ h8 h)
  have h14 : ¬(TopologyByExample.ClosedRetracts X) := fun h ↦ h13 (@rule42 X _ h)
  have h15 : IsEmpty X := Classical.byContradiction fun h ↦ h3 (@rule279 X _ h0 (not_isEmpty_iff.mp h))
  have h16 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) := Classical.byContradiction fun h ↦ h (@rule64 X _ h15)
  have h17 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule65 X h15)
  have h18 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule59 X h h17
  have h19 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h18 (@rule58 X h)
  have h20 : Finite X := Classical.byContradiction fun h ↦ h19 (@rule71 X h)
  have h21 : TopologyByExample.AnticompactSpace X := Classical.byContradiction fun h ↦ h (@rule67 X _ h20)
  have h22 : ¬(TopologyByExample.CompactTests.KOneHausdorff X) := fun h ↦ h14 (@rule72 X _ h6 h)
  have h23 : ¬(TopologyByExample.LocallyHausdorffSpace X) := fun h ↦ h22 (@rule57 X _ h21 h)
  have h24 : TopologyByExample.LocalModels.Fixed true X := Classical.byContradiction fun h ↦ h (@rule74 X _ h16)
  have h25 : ¬(TopologyByExample.LocallyMetrizableSpace X) := fun h ↦ h23 (@rule76 X _ h)
  have h26 : ¬(TopologyByExample.LocalModels.Variable true X) := fun h ↦ h25 (@rule73 X _ h)
  exact h26 (@rule77 X _ h24)
assert_standard_axioms T000349

-- alexandrov-implies-p-space
private theorem rule443 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.PSpace X :=
    TopologyByExample.alexandrov_pSpace

/-- pi-Base T000350. -/
public theorem T000350 (X : Type u) [TopologicalSpace X] :
    (AlexandrovDiscrete X) → (TopologyByExample.PSpace X) := @rule443 X _
assert_standard_axioms T000350

-- p-space-regular-zero-dimensional
private theorem rule444 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [RegularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PSpace.zeroDimensionalSpace

/-- pi-Base T000351. -/
public theorem T000351 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (TopologyByExample.PSpace X) → (ZeroDimensionalSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule444 X _ h1 h0)
assert_standard_axioms T000351

/-- pi-Base T000352. -/
public theorem T000352 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableKNetwork X) → (TopologyByExample.SigmaLocallyFiniteKNetwork X) := @rule336 X _
assert_standard_axioms T000352

-- strategically-menger-implies-omega-menger
private theorem rule445 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    TopologyByExample.CoverGames.omegaMenger_of_strategic h1

/-- pi-Base T000353. -/
public theorem T000353 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .history X) → (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) := @rule445 X _
assert_standard_axioms T000353

-- markov-rothberger-implies-strategically-rothberger
private theorem rule446 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .point .one .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1

/-- pi-Base T000354. -/
public theorem T000354 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .one .current X) → (TopologyByExample.CoverGames.Wins .point .one .history X) := @rule446 X _
assert_standard_axioms T000354

-- strategically-rothberger-implies-omega-rothberger
private theorem rule447 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    TopologyByExample.CoverGames.omegaRothberger_of_strategic h1

/-- pi-Base T000355. -/
public theorem T000355 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .one .history X) → (TopologyByExample.CoverGames.Wins .omega .one .sequence X) := @rule447 X _
assert_standard_axioms T000355

-- omega-menger-implies-omega-lindelof
private theorem rule448 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    TopologyByExample.CoverGames.Wins.countable h1

/-- pi-Base T000356. -/
public theorem T000356 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) → (TopologyByExample.CoverGames.CountableSubcover .omega X) := @rule448 X _
assert_standard_axioms T000356

-- markov-rothberger-implies-markov-menger
private theorem rule449 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- pi-Base T000357. -/
public theorem T000357 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .one .current X) → (TopologyByExample.CoverGames.Wins .point .fin .current X) := @rule449 X _
assert_standard_axioms T000357

-- strategically-rothberger-implies-strategically-menger
private theorem rule450 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.CoverGames.Wins .point .fin .history X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- pi-Base T000358. -/
public theorem T000358 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .one .history X) → (TopologyByExample.CoverGames.Wins .point .fin .history X) := @rule450 X _
assert_standard_axioms T000358

-- omega-rothberger-implies-omega-menger
private theorem rule451 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- pi-Base T000359. -/
public theorem T000359 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .omega .one .sequence X) → (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) := @rule451 X _
assert_standard_axioms T000359

-- omega-lindelof-implies-lindelof
private theorem rule452 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.CountableSubcover .omega X) :
    LindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k2_2 _ _ h1 hn)

/-- pi-Base T000360. -/
public theorem T000360 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.CountableSubcover .omega X) → (LindelofSpace X) := @rule452 X _
assert_standard_axioms T000360

-- omega-rothberger-implies-rothberger
private theorem rule453 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CoverGames.Wins .point .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_4 _ _ h1 hn)

/-- pi-Base T000361. -/
public theorem T000361 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .omega .one .sequence X) → (TopologyByExample.CoverGames.Wins .point .one .sequence X) := @rule453 X _
assert_standard_axioms T000361

-- omega-menger-implies-menger
private theorem rule454 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X :=
    TopologyByExample.CoverGames.menger_of_omega h1

/-- pi-Base T000362. -/
public theorem T000362 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) → (TopologyByExample.CoverGames.Wins .point .fin .sequence X) := @rule454 X _
assert_standard_axioms T000362

-- t1-markov-rothberger-implies-countable
private theorem rule455 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k10_1 _ _ inferInstance h2 hn)

/-- pi-Base T000363. -/
public theorem T000363 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (TopologyByExample.CoverGames.Wins .point .one .current X) → (Countable X) := @rule455 X _
assert_standard_axioms T000363

-- k-lindelof-implies-omega-lindelof
private theorem rule456 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.CountableSubcover .compact X) :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    TopologyByExample.CoverGames.omegaLindelof_of_k h1

/-- pi-Base T000364. -/
public theorem T000364 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.CountableSubcover .compact X) → (TopologyByExample.CoverGames.CountableSubcover .omega X) := @rule456 X _
assert_standard_axioms T000364

-- markov-k-rothberger-implies-strategically-k-rothberger
private theorem rule457 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CoverGames.Wins .compact .one .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1

/-- pi-Base T000365. -/
public theorem T000365 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .one .current X) → (TopologyByExample.CoverGames.Wins .compact .one .history X) := @rule457 X _
assert_standard_axioms T000365

-- strategically-k-rothberger-implies-k-rothberger
private theorem rule458 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1

/-- pi-Base T000366. -/
public theorem T000366 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .one .history X) → (TopologyByExample.CoverGames.Wins .compact .one .sequence X) := @rule458 X _
assert_standard_axioms T000366

-- markov-k-menger-implies-strategically-k-menger
private theorem rule459 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1

/-- pi-Base T000367. -/
public theorem T000367 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .fin .current X) → (TopologyByExample.CoverGames.Wins .compact .fin .history X) := @rule459 X _
assert_standard_axioms T000367

-- strategically-k-menger-implies-k-menger
private theorem rule460 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .history X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1

/-- pi-Base T000368. -/
public theorem T000368 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .fin .history X) → (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) := @rule460 X _
assert_standard_axioms T000368

-- k-menger-implies-k-lindelof
private theorem rule461 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    TopologyByExample.CoverGames.Wins.countable h1

/-- pi-Base T000369. -/
public theorem T000369 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) → (TopologyByExample.CoverGames.CountableSubcover .compact X) := @rule461 X _
assert_standard_axioms T000369

-- k-rothberger-implies-k-menger
private theorem rule462 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- pi-Base T000370. -/
public theorem T000370 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .one .sequence X) → (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) := @rule462 X _
assert_standard_axioms T000370

-- strategically-k-rothberger-implies-strategically-k-menger
private theorem rule463 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- pi-Base T000371. -/
public theorem T000371 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .one .history X) → (TopologyByExample.CoverGames.Wins .compact .fin .history X) := @rule463 X _
assert_standard_axioms T000371

/-- pi-Base T000372. -/
public theorem T000372 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .one .current X) → (TopologyByExample.CoverGames.Wins .compact .fin .current X) := @rule332 X _
assert_standard_axioms T000372

/-- pi-Base T000373. -/
public theorem T000373 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.Hemicompact X) → (TopologyByExample.CoverGames.Wins .compact .one .current X) := @rule329 X _
assert_standard_axioms T000373

-- t1-first-countable-k-menger-implies-hemicompact
private theorem rule464 (X : Type u) [TopologicalSpace X] [T1Space X] [FirstCountableTopology X] (h3 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CoverGames.hemi_of_first_kMenger h3

/-- pi-Base T000374. -/
public theorem T000374 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (FirstCountableTopology X) → (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) → (TopologyByExample.CompactTests.Hemicompact X) := @rule464 X _
assert_standard_axioms T000374

-- k-menger-implies-omega-menger
private theorem rule465 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k14_1 _ _ h1 hn)

/-- pi-Base T000375. -/
public theorem T000375 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) → (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) := @rule465 X _
assert_standard_axioms T000375

-- sigma-locally-finite-network-lindelof-implies-countable-network
private theorem rule466 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] [LindelofSpace X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_lindelof

/-- pi-Base T000376. -/
public theorem T000376 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteNetwork X) → (LindelofSpace X) → (TopologyByExample.CountableNetwork X) := @rule466 X _
assert_standard_axioms T000376

-- anticompact-omega-lindelof-implies-k-lindelof
private theorem rule467 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.CountableSubcover .omega X) :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    TopologyByExample.CoverGames.kLindelof_of_anticompact h2

/-- pi-Base T000377. -/
public theorem T000377 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (TopologyByExample.CoverGames.CountableSubcover .omega X) → (TopologyByExample.CoverGames.CountableSubcover .compact X) := @rule467 X _
assert_standard_axioms T000377

-- anticompact-omega-menger-implies-k-menger
private theorem rule468 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_1 _ _ inferInstance h2 hn)

/-- pi-Base T000378. -/
public theorem T000378 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) → (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) := @rule468 X _
assert_standard_axioms T000378

-- anticompact-strategically-rothberger-implies-strategically-k-rothberger
private theorem rule469 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.CoverGames.Wins .compact .one .history X :=
    TopologyByExample.CoverGames.strategicK_of_anticompact h2

/-- pi-Base T000379. -/
public theorem T000379 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (TopologyByExample.CoverGames.Wins .point .one .history X) → (TopologyByExample.CoverGames.Wins .compact .one .history X) := @rule469 X _
assert_standard_axioms T000379

-- anticompact-omega-rothberger-implies-k-rothberger
private theorem rule470 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_2 _ _ inferInstance h2 hn)

/-- pi-Base T000380. -/
public theorem T000380 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (TopologyByExample.CoverGames.Wins .omega .one .sequence X) → (TopologyByExample.CoverGames.Wins .compact .one .sequence X) := @rule470 X _
assert_standard_axioms T000380

-- markov-k-rothberger-implies-hemicompact
private theorem rule471 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k1_2 _ _ h1 hn)

/-- pi-Base T000381. -/
public theorem T000381 (X : Type u) [TopologicalSpace X] :
    (R0Space X) → (TopologyByExample.CoverGames.Wins .compact .one .current X) → (TopologyByExample.CompactTests.Hemicompact X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule471 X _ h1)
assert_standard_axioms T000381

-- normal-hausdorff-submetacompact-below-measurable-implies-realcompact
private theorem rule472 (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) [TopologyByExample.SubmetacompactSpace X] [TopologyByExample.BelowMeasurable X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.PiReal4.real_of_submeta h1

/-- pi-Base T000382. -/
public theorem T000382 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X ∧ T2Space X) → (TopologyByExample.SubmetacompactSpace X) → (TopologyByExample.BelowMeasurable X) → (TopologyByExample.RealcompactSpace X) := @rule472 X _
assert_standard_axioms T000382

-- cardinality-at-most-2-to-c-implies-below-measurable
private theorem rule473 (X : Type u) (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :
    TopologyByExample.BelowMeasurable X :=
    TopologyByExample.BelowMeasurable.two_continuum h1

/-- pi-Base T000383. -/
public theorem T000383 (X : Type u) :
    (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) → (TopologyByExample.BelowMeasurable X) := @rule473 X
assert_standard_axioms T000383

-- completely-regular-t0-lindelof-implies-realcompact
private theorem rule474 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] [LindelofSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompactSpace_of_lindelofSpace

-- regular-implies-r0
private theorem rule475 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_regularSpace

-- regular-lindelof-implies-normal
private theorem rule476 (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    NormalSpace X :=
    inferInstance

/-- pi-Base T000384. -/
public theorem T000384 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X ∧ T2Space X) → (LindelofSpace X) → (TopologyByExample.RealcompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule44 X _ h0)
  have h4 : T2Space X := Classical.byContradiction fun h ↦ h (@rule45 X _ h0)
  have h5 : R0Space X := Classical.byContradiction fun h ↦ h (@rule475 X _ h3)
  have h6 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule476 X _ h3 h1)
  have h7 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule52 X _ h6 h5)
  have h8 : ¬(T0Space X) := fun h ↦ h2 (@rule474 X _ h7 h h1)
  have h9 : ¬(TopologyByExample.DSpace X) := fun h ↦ h8 (@rule43 X _ h)
  have h10 : ¬(T1Space X) := fun h ↦ h9 (@rule47 X _ h)
  have h11 : ¬(TopologyByExample.ClosedRetracts X) := fun h ↦ h10 (@rule42 X _ h)
  exact h11 (@rule48 X _ h4)
assert_standard_axioms T000384

-- realcompact-implies-completely-regular
private theorem rule477 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    CompletelyRegularSpace X :=
    inferInstance

-- realcompact-implies-hausdorff
private theorem rule478 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    T2Space X :=
    inferInstance

/-- pi-Base T000385. -/
public theorem T000385 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RealcompactSpace X) → (CompletelyRegularSpace X ∧ T2Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule477 X _ h0)
  have h3 : ¬(T2Space X) := fun h ↦ h1 (@rule176 X _ h2 h)
  exact h3 (@rule478 X _ h0)
assert_standard_axioms T000385

-- dieudonne-complete-pseudocompact-implies-compact
private theorem rule479 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f9_1 _ _ inferInstance inferInstance hn)

/-- pi-Base T000386. -/
public theorem T000386 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PseudocompactSpace X) → (TopologyByExample.DieudonneCompleteSpace X) → (CompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule479 X _ h1 h0)
assert_standard_axioms T000386

-- sigma-locally-finite-k-network-lindelof-implies-countable-k-network
private theorem rule480 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteKNetwork X] [LindelofSpace X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.countable_of_lindelof

/-- pi-Base T000387. -/
public theorem T000387 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteKNetwork X) → (LindelofSpace X) → (TopologyByExample.CountableKNetwork X) := @rule480 X _
assert_standard_axioms T000387

-- gdelta-space-implies-countably-metacompact
private theorem rule481 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    TopologyByExample.GDeltaSpace.countablyMetacompact

/-- pi-Base T000388. -/
public theorem T000388 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GDeltaSpace X) → (TopologyByExample.CountablyMetacompactSpace X) := @rule481 X _
assert_standard_axioms T000388

-- normal-countably-metacompact-implies-countably-paracompact
private theorem rule482 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.countablyParacompactSpace_of_normal_countablyMetacompact

/-- pi-Base T000389. -/
public theorem T000389 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyMetacompactSpace X) → (NormalSpace X) → (TopologyByExample.CountablyParacompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule482 X _ h1 h0)
assert_standard_axioms T000389

-- at-most-c-implies-less-than-2-to-c
private theorem rule483 (X : Type u) (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    TopologyByExample.ltPowerContinuum_of_le_continuum h1

/-- pi-Base T000390. -/
public theorem T000390 (X : Type u) :
    (Cardinal.mk X ≤ Cardinal.continuum) → (Cardinal.mk X < 2 ^ Cardinal.continuum) := @rule483 X
assert_standard_axioms T000390

-- cardinality-at-most-c-not-less-implies-cardinality-c
private theorem rule484 (X : Type u) (h1 : Cardinal.mk X ≤ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    Cardinal.mk X = Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2

/-- pi-Base T000391. -/
public theorem T000391 (X : Type u) :
    (Cardinal.mk X ≤ Cardinal.continuum) → (¬(Cardinal.mk X < Cardinal.continuum)) → (Cardinal.mk X = Cardinal.continuum) := @rule484 X
assert_standard_axioms T000391

-- regular-markov-k-menger-implies-hemicompact
private theorem rule485 (X : Type u) [TopologicalSpace X] [RegularSpace X] (h2 : TopologyByExample.CoverGames.Wins .compact .fin .current X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CoverGames.hemi_of_regular_markovK h2

/-- pi-Base T000392. -/
public theorem T000392 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (TopologyByExample.CoverGames.Wins .compact .fin .current X) → (TopologyByExample.CompactTests.Hemicompact X) := @rule485 X _
assert_standard_axioms T000392

-- extremally-disconnected-semiregular-implies-zero-dimensional
private theorem rule486 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [TopologyByExample.SemiregularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_extremallyDisconnected_of_semiregularSpace

/-- pi-Base T000393. -/
public theorem T000393 (X : Type u) [TopologicalSpace X] :
    (ExtremallyDisconnected X) → (TopologyByExample.SemiregularSpace X) → (ZeroDimensionalSpace X) := @rule486 X _
assert_standard_axioms T000393

-- metrizable-realcompact-implies-below-measurable
private theorem rule487 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologyByExample.RealcompactSpace X] :
    TopologyByExample.BelowMeasurable X :=
    TopologyByExample.PiReal4.metric_small

/-- pi-Base T000394. -/
public theorem T000394 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace X) → (TopologyByExample.RealcompactSpace X) → (TopologyByExample.BelowMeasurable X) := @rule487 X _
assert_standard_axioms T000394

-- p-space-lindelof-normal
private theorem rule488 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T2Space X] [LindelofSpace X] :
    NormalSpace X :=
    TopologyByExample.PSpace.normalSpace_of_lindelofSpace

/-- pi-Base T000395. -/
public theorem T000395 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PSpace X) → (LindelofSpace X) → (T2Space X) → (NormalSpace X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  exact h3 (@rule488 X _ h0 h2 h1)
assert_standard_axioms T000395

-- p-space-functionally-hausdorff-totally-separated
private theorem rule489 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    TotallySeparatedSpace X :=
    TopologyByExample.PSpace.totallySeparatedSpace

/-- pi-Base T000396. -/
public theorem T000396 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PSpace X) → (TopologyByExample.FunctionallyHausdorffSpace X) → (TotallySeparatedSpace X) := @rule489 X _
assert_standard_axioms T000396

-- countable-sets-closed-countably-compact-implies-finite
private theorem rule490 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [CountablyCompactSpace X] :
    Finite X :=
    TopologyByExample.CountableSetsClosed.finite_space

/-- pi-Base T000397. -/
public theorem T000397 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSetsClosed X) → (CountablyCompactSpace X) → (Finite X) := @rule490 X _
assert_standard_axioms T000397

-- p-space-regular-hausdorff-pseudocompact-implies-finite
private theorem rule491 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] (h2 : RegularSpace X ∧ T2Space X) [TopologyByExample.PseudocompactSpace X] :
    Finite X :=
    TopologyByExample.finite_of_pseudo_p h2

/-- pi-Base T000398. -/
public theorem T000398 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PSpace X) → (RegularSpace X ∧ T2Space X) → (TopologyByExample.PseudocompactSpace X) → (Finite X) := @rule491 X _
assert_standard_axioms T000398

-- ordinal-space-implies-cozero-complemented
private theorem rule492 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.OrdinalTopologySpace.cozeroComplemented

/-- pi-Base T000399. -/
public theorem T000399 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.OrdinalTopologySpace X) → (TopologyByExample.CozeroComplementedSpace X) := @rule492 X _
assert_standard_axioms T000399

-- connected-strongly-zero-dimensional-implies-strongly-connected
private theorem rule493 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnected_of_strong_zero

/-- pi-Base T000400. -/
public theorem T000400 (X : Type u) [TopologicalSpace X] :
    (PreconnectedSpace X) → (TopologyByExample.StronglyZeroDimensionalSpace X) → (TopologyByExample.StronglyConnectedSpace X) := @rule493 X _
assert_standard_axioms T000400

-- normal-implies-pseudonormal
private theorem rule494 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal

/-- pi-Base T000401. -/
public theorem T000401 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X) → (TopologyByExample.PseudonormalSpace X) := @rule494 X _
assert_standard_axioms T000401

-- t1-pseudonormal-implies-regular
private theorem rule495 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular

/-- pi-Base T000402. -/
public theorem T000402 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (TopologyByExample.PseudonormalSpace X) → (RegularSpace X) := @rule495 X _
assert_standard_axioms T000402

-- regular-p-space-implies-pseudonormal
private theorem rule496 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_regular_pSpace

/-- pi-Base T000403. -/
public theorem T000403 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (TopologyByExample.PSpace X) → (TopologyByExample.PseudonormalSpace X) := @rule496 X _
assert_standard_axioms T000403

-- sequential-unique-sequential-limits-density-at-most-c-implies-cardinality-at-most-c
private theorem rule497 (X : Type u) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] (h3 : TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.PiBounds.sequential h3

/-- pi-Base T000404. -/
public theorem T000404 (X : Type u) [TopologicalSpace X] :
    (SequentialSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace X) → (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) → (Cardinal.mk X ≤ Cardinal.continuum) := @rule497 X _
assert_standard_axioms T000404

-- first-countable-lindelof-cardinality
private theorem rule498 (X : Type u) [TopologicalSpace X] [T2Space X] [FirstCountableTopology X] [LindelofSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof

/-- pi-Base T000405. -/
public theorem T000405 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (LindelofSpace X) → (FirstCountableTopology X) → (Cardinal.mk X ≤ Cardinal.continuum) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  exact h3 (@rule498 X _ h0 h2 h1)
assert_standard_axioms T000405

-- pseudonormal-countable-implies-normal
private theorem rule499 (X : Type u) [TopologicalSpace X] [TopologyByExample.PseudonormalSpace X] [Countable X] :
    NormalSpace X :=
    TopologyByExample.PseudonormalSpace.normal

/-- pi-Base T000406. -/
public theorem T000406 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PseudonormalSpace X) → (Countable X) → (NormalSpace X) := @rule499 X _
assert_standard_axioms T000406

-- metrizable-implies-submetrizable
private theorem rule500 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.SubmetrizableSpace.of_metrizableSpace

/-- pi-Base T000407. -/
public theorem T000407 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace X) → (TopologyByExample.SubmetrizableSpace X) := @rule500 X _
assert_standard_axioms T000407

-- submetrizable-implies-functionally-hausdorff
private theorem rule501 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace

/-- pi-Base T000408. -/
public theorem T000408 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SubmetrizableSpace X) → (TopologyByExample.FunctionallyHausdorffSpace X) := @rule501 X _
assert_standard_axioms T000408

-- submetrizable-separable-implies-separable-compression
private theorem rule502 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.SeparableCompression X :=
    TopologyByExample.SeparableCompression.of_separable

/-- pi-Base T000409. -/
public theorem T000409 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (TopologyByExample.SubmetrizableSpace X) → (TopologyByExample.SeparableCompression X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule502 X _ h1 h0)
assert_standard_axioms T000409

-- separable-compression-implies-submetrizable
private theorem rule503 (X : Type u) [TopologicalSpace X] [TopologyByExample.SeparableCompression X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.SeparableCompression.submetrizable

/-- pi-Base T000410. -/
public theorem T000410 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SeparableCompression X) → (TopologyByExample.SubmetrizableSpace X) := @rule503 X _
assert_standard_axioms T000410

-- discrete-cardinality-at-most-c-implies-separable-compression
private theorem rule504 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.SeparableCompression X :=
    TopologyByExample.SeparableCompression.discrete h2

/-- pi-Base T000411. -/
public theorem T000411 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (Cardinal.mk X ≤ Cardinal.continuum) → (TopologyByExample.SeparableCompression X) := @rule504 X _
assert_standard_axioms T000411

-- separable-compression-implies-cardinality-at-most-c
private theorem rule505 (X : Type u) [TopologicalSpace X] [TopologyByExample.SeparableCompression X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.SeparableCompression.cardinality

/-- pi-Base T000412. -/
public theorem T000412 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SeparableCompression X) → (Cardinal.mk X ≤ Cardinal.continuum) := @rule505 X _
assert_standard_axioms T000412

/-- pi-Base T000413. -/
public theorem T000413 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (T1Space X) → (TopologyByExample.SequentiallyDiscreteSpace X) := @rule412 X _
assert_standard_axioms T000413

-- sequentially-discrete-implies-unique-sequential-limits
private theorem rule506 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

/-- pi-Base T000414. -/
public theorem T000414 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SequentiallyDiscreteSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace X) := @rule506 X _
assert_standard_axioms T000414

-- t1-p-space-implies-countable-sets-closed
private theorem rule507 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.PSpace X] :
    TopologyByExample.CountableSetsClosed X :=
    TopologyByExample.countableSetsClosed_of_t1_pSpace

/-- pi-Base T000415. -/
public theorem T000415 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PSpace X) → (T1Space X) → (TopologyByExample.CountableSetsClosed X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule507 X _ h1 h0)
assert_standard_axioms T000415

-- sequential-sequentially-discrete-implies-discrete
private theorem rule508 (X : Type u) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace

/-- pi-Base T000416. -/
public theorem T000416 (X : Type u) [TopologicalSpace X] :
    (SequentialSpace X) → (TopologyByExample.SequentiallyDiscreteSpace X) → (DiscreteTopology X) := @rule508 X _
assert_standard_axioms T000416

-- separable-countable-sets-closed-implies-countable
private theorem rule509 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableSetsClosed X] :
    Countable X :=
    TopologyByExample.CountableSetsClosed.countable

/-- pi-Base T000417. -/
public theorem T000417 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (TopologyByExample.CountableSetsClosed X) → (Countable X) := @rule509 X _
assert_standard_axioms T000417

-- t1-countable-sets-closed-countable-tightness-implies-discrete
private theorem rule510 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.CountablyTightSpace X] :
    DiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f14_1 _ _ inferInstance inferInstance inferInstance hn)

/-- pi-Base T000418. -/
public theorem T000418 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountableSetsClosed X) → (DiscreteTopology X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.SequentiallyDiscreteSpace X := Classical.byContradiction fun h ↦ h (@rule291 X _ h1)
  have h4 : TopologyByExample.TotallyPathDisconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule292 X _ h3)
  have h5 : ¬(T1Space X) := fun h ↦ h2 (@rule510 X _ h h1 h0)
  exact h5 (@rule101 X _ h4)
assert_standard_axioms T000418

-- semi-hausdorff-implies-t1
private theorem rule511 (X : Type u) [TopologicalSpace X] [TopologyByExample.SemiHausdorffSpace X] :
    T1Space X :=
    TopologyByExample.SemiHausdorffSpace.t1

/-- pi-Base T000419. -/
public theorem T000419 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SemiHausdorffSpace X) → (T1Space X) := @rule511 X _
assert_standard_axioms T000419

-- t2-implies-semi-hausdorff
private theorem rule512 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.SemiHausdorffSpace X :=
    TopologyByExample.SemiHausdorffSpace.of_t2

/-- pi-Base T000420. -/
public theorem T000420 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (TopologyByExample.SemiHausdorffSpace X) := @rule512 X _
assert_standard_axioms T000420

-- t1-semiregular-implies-semi-hausdorff
private theorem rule513 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.SemiregularSpace X] :
    TopologyByExample.SemiHausdorffSpace X :=
    TopologyByExample.SemiHausdorffSpace.of_semiregular

/-- pi-Base T000421. -/
public theorem T000421 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (TopologyByExample.SemiregularSpace X) → (TopologyByExample.SemiHausdorffSpace X) := @rule513 X _
assert_standard_axioms T000421

-- semi-hausdorff-not-subsingleton-implies-not-hyperconnected
private theorem rule514 (X : Type u) [TopologicalSpace X] [TopologyByExample.SemiHausdorffSpace X] (h2 : ¬(Subsingleton X)) :
    ¬(PreirreducibleSpace X) :=
    TopologyByExample.SemiHausdorffSpace.not_hyperconnected h2

/-- pi-Base T000422. -/
public theorem T000422 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SemiHausdorffSpace X) → (¬(Subsingleton X)) → (¬(PreirreducibleSpace X)) := @rule514 X _
assert_standard_axioms T000422

-- weakly-locally-compact-k1-hausdorff-implies-t2
private theorem rule515 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    T2Space X :=
    TopologyByExample.CompactTests.weak_k1h_t2

/-- pi-Base T000423. -/
public theorem T000423 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (TopologyByExample.CompactTests.KOneHausdorff X) → (T2Space X) := @rule515 X _
assert_standard_axioms T000423

-- k1-hausdorff-implies-kc-space
private theorem rule516 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.CompactTests.k1h_kc

/-- pi-Base T000424. -/
public theorem T000424 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KOneHausdorff X) → (TopologyByExample.KCSpace X) := @rule516 X _
assert_standard_axioms T000424

-- k2-hausdorff-implies-unique-sequential-limits
private theorem rule517 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KTwoHausdorff X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.CompactTests.k2h_us

/-- pi-Base T000425. -/
public theorem T000425 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KTwoHausdorff X) → (TopologyByExample.UniqueSequentialLimitsSpace X) := @rule517 X _
assert_standard_axioms T000425

-- t1-dispersion-point-implies-totally-path-disconnected
private theorem rule518 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_t1Space_of_hasDispersionPoint

/-- pi-Base T000426. -/
public theorem T000426 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (TopologyByExample.HasDispersionPoint X) → (TopologyByExample.TotallyPathDisconnectedSpace X) := @rule518 X _
assert_standard_axioms T000426

-- lindelof-locally-relatively-compact-implies-strongly-paracompact
private theorem rule519 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.SatJ.stronglyParacompact_of_lindelof_lrc

/-- pi-Base T000427. -/
public theorem T000427 (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) → (TopologyByExample.KCSpace X) → (ParacompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : SigmaCompactSpace X := Classical.byContradiction fun h ↦ h (@rule4 X _ h0)
  have h4 : LindelofSpace X := Classical.byContradiction fun h ↦ h (@rule33 X _ h3)
  have h5 : WeaklyLocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule5 X _ h0)
  have h6 : ¬(TopologyByExample.StronglyParacompactSpace X) := fun h ↦ h2 (@rule426 X _ h)
  have h7 : ¬(TopologyByExample.LocallyRelativelyCompactSpace X) := fun h ↦ h6 (@rule519 X _ h4 h)
  exact h7 (@rule138 X _ h5 h1)
assert_standard_axioms T000427

/-- pi-Base T000428. -/
public theorem T000428 (X : Type u) :
    (3 ≤ Cardinal.mk X) → (¬(Subsingleton X)) := @rule59 X
assert_standard_axioms T000428

-- connected-not-at-least-three-points-not-empty-space-property-implies-has-dispersion-point
private theorem rule520 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ¬(3 ≤ Cardinal.mk X)) (h3 : ¬(IsEmpty X)) :
    TopologyByExample.HasDispersionPoint X :=
    TopologyByExample.SmallCardinalities.dispersion h2 h3

/-- pi-Base T000429. -/
public theorem T000429 (X : Type u) [TopologicalSpace X] :
    (PreconnectedSpace X) → (¬(3 ≤ Cardinal.mk X)) → (¬(IsEmpty X)) → (TopologyByExample.HasDispersionPoint X) := @rule520 X _
assert_standard_axioms T000429

/-- pi-Base T000430. -/
public theorem T000430 (X : Type u) :
    (4 ≤ Cardinal.mk X) → (3 ≤ Cardinal.mk X) := @rule58 X
assert_standard_axioms T000430

/-- pi-Base T000431. -/
public theorem T000431 (X : Type u) :
    (¬(Finite X)) → (4 ≤ Cardinal.mk X) := @rule71 X
assert_standard_axioms T000431

-- biconnected-alexandrov-at-least-four-points-implies-has-dispersion-point
private theorem rule521 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [AlexandrovDiscrete X] (h3 : 4 ≤ Cardinal.mk X) :
    TopologyByExample.HasDispersionPoint X :=
    TopologyByExample.SmallCardinalities.alexandrov_dispersion h3

/-- pi-Base T000432. -/
public theorem T000432 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.BiconnectedSpace X) → (AlexandrovDiscrete X) → (4 ≤ Cardinal.mk X) → (TopologyByExample.HasDispersionPoint X) := @rule521 X _
assert_standard_axioms T000432

/-- pi-Base T000433. -/
public theorem T000433 (X : Type u) [TopologicalSpace X] :
    (PreconnectedSpace X) → (¬(4 ≤ Cardinal.mk X)) → (TopologyByExample.BiconnectedSpace X) := @rule309 X _
assert_standard_axioms T000433

-- k1-space-hemicompact-implies-k-omega-1-space
private theorem rule522 (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    TopologyByExample.CompactTests.KOmega false X :=
    TopologyByExample.CompactTests.one_hemi_omega

/-- pi-Base T000434. -/
public theorem T000434 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.Hemicompact X) → (CompactlyCoherentSpace X) → (TopologyByExample.CompactTests.KOmega false X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule522 X _ h1 h0)
assert_standard_axioms T000434

-- locally-hausdorff-locally-compact-implies-k3-space
private theorem rule523 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] [LocallyCompactSpace X] :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.locallyHausdorff_three

/-- pi-Base T000435. -/
public theorem T000435 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyHausdorffSpace X) → (LocallyCompactSpace X) → (TopologyByExample.CompactTests.KThree X) := @rule523 X _
assert_standard_axioms T000435

-- locally-hausdorff-k2-space-implies-k3-space
private theorem rule524 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] [CompactlyGeneratedSpace X] :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.locallyHausdorff_two_three

/-- pi-Base T000436. -/
public theorem T000436 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyHausdorffSpace X) → (CompactlyGeneratedSpace X) → (TopologyByExample.CompactTests.KThree X) := @rule524 X _
assert_standard_axioms T000436

-- discrete-implies-locally-n-euclidean
private theorem rule525 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.fixed_zero

/-- pi-Base T000437. -/
public theorem T000437 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (TopologyByExample.LocalModels.Fixed false X) := @rule525 X _
assert_standard_axioms T000437

-- locally-n-euclidean-half-space-isolated-implies-discrete
private theorem rule526 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [TopologyByExample.HasIsolatedPoint X] :
    DiscreteTopology X :=
    TopologyByExample.LocalModels.discrete_of_isolated h1

/-- pi-Base T000438. -/
public theorem T000438 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Fixed true X) → (TopologyByExample.HasIsolatedPoint X) → (DiscreteTopology X) := @rule526 X _
assert_standard_axioms T000438

-- compact-countable-implies-sequentially-compact
private theorem rule527 (X : Type u) [TopologicalSpace X] [CompactSpace X] [Countable X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_compactSpace_of_countable

/-- pi-Base T000439. -/
public theorem T000439 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (Countable X) → (SeqCompactSpace X) := @rule527 X _
assert_standard_axioms T000439

-- hereditarily-separable-implies-separable
private theorem rule528 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable

/-- pi-Base T000440. -/
public theorem T000440 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilySeparableSpace X) → (TopologicalSpace.SeparableSpace X) := @rule528 X _
assert_standard_axioms T000440

-- hereditarily-separable-implies-countable-tightness
private theorem rule529 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight

/-- pi-Base T000441. -/
public theorem T000441 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilySeparableSpace X) → (TopologyByExample.CountablyTightSpace X) := @rule529 X _
assert_standard_axioms T000441

-- sigma-compact-kc-implies-metacompact
private theorem rule530 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.SizeThreeGapResolutions.metacompactSpace_of_sigmaCompact_kc

/-- pi-Base T000442. -/
public theorem T000442 (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace X) → (TopologyByExample.KCSpace X) → (TopologyByExample.MetacompactSpace X) := @rule530 X _
assert_standard_axioms T000442

-- fixed-point-property-implies-connected
private theorem rule531 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    PreconnectedSpace X :=
    TopologyByExample.PolishSpaces.fixedPointProperty_preconnected

/-- pi-Base T000443. -/
public theorem T000443 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FixedPointProperty X) → (PreconnectedSpace X) := @rule531 X _
assert_standard_axioms T000443

-- admits-topological-group-structure-fixed-point-property-implies-subsingleton
private theorem rule532 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.FixedPointProperty X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_fixedPointProperty_subsingleton

/-- pi-Base T000444. -/
public theorem T000444 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) → (¬(Subsingleton X)) → (¬(TopologyByExample.FixedPointProperty X)) := by
  intro h0 h1 h2
  exact h1 (@rule532 X _ h0 h2)
assert_standard_axioms T000444

-- compact-linearly-orderable-implies-complete-linearly-orderable
private theorem rule533 (X : Type u) [TopologicalSpace X] [CompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [Nonempty X] :
    ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder :=
    TopologyByExample.exists_completeLinearOrder_of_compactSpace h2

-- connected-complete-linearly-orderable-implies-fixed-point-property
private theorem rule534 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.fixedPointProperty_of_connected_completeLinearlyOrderable h2

/-- pi-Base T000445. -/
public theorem T000445 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (PreconnectedSpace X) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (¬(IsEmpty X)) → (TopologyByExample.FixedPointProperty X) := by
  intro h0 h1 h2 h3
  apply Classical.byContradiction
  intro h4
  have h5 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder := Classical.byContradiction fun h ↦ h (@rule533 X _ h0 h2 (not_isEmpty_iff.mp h3))
  exact h4 (@rule534 X _ h1 h5)
assert_standard_axioms T000445

-- abelian-homeo-open-orbits-hfpp-implies-has-isolated-point
private theorem rule535 (X : Type u) [TopologicalSpace X] [TopologyByExample.AbelianHomeomorphismGroup X] [TopologyByExample.OpenOrbitsSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.HomeoGroups.hasIsolatedPoint_of_abelian_openOrbits_hfpp

-- biconnected-k-omega-3-space-implies-abelian-homeomorphism-group
private theorem rule536 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T201 _ _ hn inferInstance h2)

-- biconnected-k-omega-3-space-implies-countable-dense-homogeneous
private theorem rule537 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CountableDenseHomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T408 _ _ inferInstance hn h2)

-- finite-implies-baire
private theorem rule538 (X : Type u) [TopologicalSpace X] [Finite X] :
    BaireSpace X :=
    TopologyByExample.SizeTwoGapResolutions.baireSpace_of_finite

-- finite-implies-second-countable
private theorem rule539 (X : Type u) [TopologicalSpace X] [Finite X] :
    SecondCountableTopology X :=
    inferInstance

-- fixed-point-property-implies-hfpp
private theorem rule540 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.HomeoGroups.fixedPointProperty_hfpp

-- homogeneous-implies-open-orbits
private theorem rule541 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
    TopologyByExample.HomeoGroups.homogeneous_openOrbits

-- k-omega-1-space-k1-hausdorff-implies-k-omega-3-space
private theorem rule542 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.CompactTests.KOmega true X :=
    TopologyByExample.CompactTests.omega_strong h1

/-- pi-Base T000446. -/
public theorem T000446 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FixedPointProperty X) → (¬(IsEmpty X)) := by
  intro h0 h1
  have h2 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) := Classical.byContradiction fun h ↦ h (@rule64 X _ h1)
  have h3 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule65 X h1)
  have h4 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule59 X h h3
  have h5 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h4 (@rule58 X h)
  have h6 : PreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule531 X _ h0)
  have h7 : TopologyByExample.BiconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule309 X _ h6 h5)
  have h8 : TopologyByExample.HomeomorphismFixedPointProperty X := Classical.byContradiction fun h ↦ h (@rule540 X _ h0)
  have h9 : Finite X := Classical.byContradiction fun h ↦ h5 (@rule71 X h)
  have h10 : TopologyByExample.AnticompactSpace X := Classical.byContradiction fun h ↦ h (@rule67 X _ h9)
  have h11 : BaireSpace X := Classical.byContradiction fun h ↦ h (@rule538 X _ h9)
  have h12 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule68 X _ h9)
  have h13 : TopologyByExample.CompactTests.KOmega false X := Classical.byContradiction fun h ↦ h (@rule62 X _ h12)
  have h14 : SecondCountableTopology X := Classical.byContradiction fun h ↦ h (@rule539 X _ h9)
  have h15 : TopologyByExample.LocalModels.Fixed true X := Classical.byContradiction fun h ↦ h (@rule74 X _ h2)
  have h16 : ¬(TopologyByExample.HasIsolatedPoint X) := fun h ↦ @rule75 X _ h2 h
  have h17 : TopologyByExample.LocalModels.Variable true X := Classical.byContradiction fun h ↦ h (@rule77 X _ h15)
  have h18 : TopologyByExample.LocallyMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule73 X _ h17)
  have h19 : TopologyByExample.LocallyHausdorffSpace X := Classical.byContradiction fun h ↦ h (@rule76 X _ h18)
  have h20 : TopologyByExample.CompactTests.KOneHausdorff X := Classical.byContradiction fun h ↦ h (@rule57 X _ h10 h19)
  have h21 : TopologyByExample.CompactTests.KOmega true X := Classical.byContradiction fun h ↦ h (@rule542 X _ h13 h20)
  have h22 : TopologyByExample.AbelianHomeomorphismGroup X := Classical.byContradiction fun h ↦ h (@rule536 X _ h7 h21)
  have h23 : ¬(TopologyByExample.OpenOrbitsSpace X) := fun h ↦ h16 (@rule535 X _ h22 h h8)
  have h24 : TopologyByExample.CountableDenseHomogeneousSpace X := Classical.byContradiction fun h ↦ h (@rule537 X _ h7 h21)
  have h25 : TopologyByExample.HomogeneousSpace X := Classical.byContradiction fun h ↦ h (@rule436 X _ h6 h14 h11 h24)
  exact h23 (@rule541 X _ h25)
assert_standard_axioms T000446

-- fixed-point-property-implies-t0
private theorem rule543 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    T0Space X :=
    TopologyByExample.fixedPointProperty_t0Space

/-- pi-Base T000447. -/
public theorem T000447 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FixedPointProperty X) → (T0Space X) := @rule543 X _
assert_standard_axioms T000447

-- indiscrete-implies-partition-topology
private theorem rule544 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.PartitionTopologySpace.of_indiscrete

/-- pi-Base T000448. -/
public theorem T000448 (X : Type u) [TopologicalSpace X] :
    (IndiscreteTopology X) → (TopologyByExample.PartitionTopologySpace X) := @rule544 X _
assert_standard_axioms T000448

-- biconnected-not-t0-implies-completely-normal
private theorem rule545 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(T0Space X)) :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_biconnected_not_t0 h2

-- has-dispersion-point-at-least-three-points-implies-has-cut-point
private theorem rule546 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : 3 ≤ Cardinal.mk X) :
    TopologyByExample.HasCutPoint X :=
    TopologyByExample.HasDispersionPoint.hasCutPoint h2

-- dispersion-point-not-t0-implies-indiscrete
private theorem rule547 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : ¬(T0Space X)) :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_hasDispersionPoint_not_t0 h2

-- hereditarily-connected-implies-no-cut-point
private theorem rule548 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    ¬(TopologyByExample.HasCutPoint X) :=
    TopologyByExample.HereditarilyConnectedSpace.not_hasCutPoint

/-- pi-Base T000449. -/
public theorem T000449 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasDispersionPoint X) → (3 ≤ Cardinal.mk X) → (T0Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.HasCutPoint X := Classical.byContradiction fun h ↦ h (@rule546 X _ h0 h1)
  have h4 : TopologyByExample.BiconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule153 X _ h0)
  have h5 : CompletelyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule545 X _ h4 h2)
  have h6 : IndiscreteTopology X := Classical.byContradiction fun h ↦ h (@rule547 X _ h0 h2)
  have h7 : ¬(TopologyByExample.HereditarilyConnectedSpace X) := fun h ↦ @rule548 X _ h h3
  have h8 : ¬(PreirreducibleSpace X) := fun h ↦ h7 (@rule383 X _ h h5)
  exact h8 (@rule384 X _ h6)
assert_standard_axioms T000449

/-- pi-Base T000450. -/
public theorem T000450 (X : Type u) [TopologicalSpace X] :
    (Finite (TopologicalSpace.Opens X)) → (SecondCountableTopology X) := @rule440 X _
assert_standard_axioms T000450

-- indiscrete-not-cardinality-less-than-c-implies-locally-arc-connected
private theorem rule549 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    TopologyByExample.locallyArcConnectedSpace_of_large_indiscrete h2

/-- pi-Base T000451. -/
public theorem T000451 (X : Type u) [TopologicalSpace X] :
    (IndiscreteTopology X) → (¬(Cardinal.mk X < Cardinal.continuum)) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace X) := @rule549 X _
assert_standard_axioms T000451

-- has-cut-point-implies-connected
private theorem rule550 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] :
    PreconnectedSpace X :=
    inferInstance

/-- pi-Base T000452. -/
public theorem T000452 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCutPoint X) → (PreconnectedSpace X) := @rule550 X _
assert_standard_axioms T000452

/-- pi-Base T000453. -/
public theorem T000453 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X) → (ParacompactSpace X) → (TopologyByExample.FullyT4Space X) := @rule110 X _
assert_standard_axioms T000453

-- countably-infinite-implies-countable
private theorem rule551 (X : Type u) (h1 : Cardinal.mk X = Cardinal.aleph0) :
    Countable X :=
    TopologyByExample.countable_of_cardinalityAleph0 h1

/-- pi-Base T000454. -/
public theorem T000454 (X : Type u) :
    (Cardinal.mk X = Cardinal.aleph0) → (Countable X) := @rule551 X
assert_standard_axioms T000454

-- countably-infinite-implies-infinite
private theorem rule552 (X : Type u) (h1 : Cardinal.mk X = Cardinal.aleph0) :
    ¬(Finite X) :=
    TopologyByExample.not_finite_of_cardinalityAleph0 h1

/-- pi-Base T000455. -/
public theorem T000455 (X : Type u) :
    (Cardinal.mk X = Cardinal.aleph0) → (¬(Finite X)) := @rule552 X
assert_standard_axioms T000455

-- countable-infinite-implies-countably-infinite
private theorem rule553 (X : Type u) [Countable X] (h2 : ¬(Finite X)) :
    Cardinal.mk X = Cardinal.aleph0 :=
    TopologyByExample.cardinalityAleph0_of_countable_not_finite h2

/-- pi-Base T000456. -/
public theorem T000456 (X : Type u) :
    (Countable X) → (¬(Finite X)) → (Cardinal.mk X = Cardinal.aleph0) := @rule553 X
assert_standard_axioms T000456

-- corson-compact-implies-compact
private theorem rule554 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_compact

/-- pi-Base T000457. -/
public theorem T000457 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CorsonCompactSpace X) → (CompactSpace X) := @rule554 X _
assert_standard_axioms T000457

-- corson-compact-implies-t2
private theorem rule555 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    T2Space X :=
    TopologyByExample.CompactHausdorff.corsonCompact_t2

/-- pi-Base T000458. -/
public theorem T000458 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CorsonCompactSpace X) → (T2Space X) := @rule555 X _
assert_standard_axioms T000458

-- embeddable-in-euclidean-space-implies-second-countable
private theorem rule556 (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] :
    SecondCountableTopology X :=
    TopologyByExample.EuclideanEmbeddable.second_countable

/-- pi-Base T000459. -/
public theorem T000459 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EuclideanEmbeddable X) → (SecondCountableTopology X) := @rule556 X _
assert_standard_axioms T000459

-- embeddable-in-euclidean-space-implies-metrizable
private theorem rule557 (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.EuclideanEmbeddable.metrizable

/-- pi-Base T000460. -/
public theorem T000460 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EuclideanEmbeddable X) → (TopologicalSpace.MetrizableSpace X) := @rule557 X _
assert_standard_axioms T000460

-- topological-manifold-implies-embeddable-in-euclidean-space
private theorem rule558 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.EuclideanEmbeddable X :=
    TopologyByExample.LocalModels.Manifold.euclideanEmbeddable h1

/-- pi-Base T000461. -/
public theorem T000461 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Manifold false X) → (TopologyByExample.EuclideanEmbeddable X) := @rule558 X _
assert_standard_axioms T000461

-- ultraparacompact-metrizable-implies-linearly-orderable
private theorem rule559 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.OrderedPartition.orderable

/-- pi-Base T000462. -/
public theorem T000462 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraparacompactSpace X) → (TopologicalSpace.MetrizableSpace X) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) := @rule559 X _
assert_standard_axioms T000462

-- go-space-second-countable-implies-embeddable-in-real-line
private theorem rule560 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [SecondCountableTopology X] :
    TopologyByExample.EmbeddableInRealLine X :=
    TopologyByExample.GeneralizedOrderedSpace.embedsReal

/-- pi-Base T000463. -/
public theorem T000463 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (SecondCountableTopology X) → (TopologyByExample.EmbeddableInRealLine X) := @rule560 X _
assert_standard_axioms T000463

-- completely-regular-strongly-zero-dimensional-implies-zero-dimensional
private theorem rule561 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensional_of_completelyRegular_strong

/-- pi-Base T000464. -/
public theorem T000464 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyZeroDimensionalSpace X) → (CompletelyRegularSpace X) → (ZeroDimensionalSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule561 X _ h1 h0)
assert_standard_axioms T000464

-- go-space-totally-disconnected-implies-ultranormal
private theorem rule562 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.GeneralizedOrderedSpace.ultranormal

/-- pi-Base T000465. -/
public theorem T000465 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (TotallyDisconnectedSpace X) → (TopologyByExample.UltranormalSpace X) := @rule562 X _
assert_standard_axioms T000465

-- alexandrov-r0-implies-partition-topology
private theorem rule563 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [R0Space X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.PartitionTopologySpace.of_alexandrov_r0

/-- pi-Base T000466. -/
public theorem T000466 (X : Type u) [TopologicalSpace X] :
    (AlexandrovDiscrete X) → (R0Space X) → (TopologyByExample.PartitionTopologySpace X) := @rule563 X _
assert_standard_axioms T000466

/-- pi-Base T000467. -/
public theorem T000467 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PartitionTopologySpace X) → (AlexandrovDiscrete X) := @rule94 X _
assert_standard_axioms T000467

-- connected-zero-dimensional-implies-indiscrete
private theorem rule564 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [ZeroDimensionalSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_preconnectedSpace

/-- pi-Base T000468. -/
public theorem T000468 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PartitionTopologySpace X) → (PreconnectedSpace X) → (IndiscreteTopology X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(ZeroDimensionalSpace X) := fun h ↦ h2 (@rule564 X _ h1 h)
  have h4 : AlexandrovDiscrete X := Classical.byContradiction fun h ↦ h (@rule94 X _ h0)
  have h5 : ¬(R0Space X) := fun h ↦ h3 (@rule90 X _ h4 h)
  have h6 : ¬(TopologyByExample.Develop.Developable X) := fun h ↦ h5 (@rule91 X _ h)
  have h7 : TopologicalSpace.PseudoMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule95 X _ h0)
  exact h6 (@rule96 X _ h7)
assert_standard_axioms T000468

-- partition-topology-implies-ultraparacompact
private theorem rule565 (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.PartitionTopologySpace.ultraparacompact

/-- pi-Base T000469. -/
public theorem T000469 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PartitionTopologySpace X) → (TopologyByExample.UltraparacompactSpace X) := @rule565 X _
assert_standard_axioms T000469

-- partition-topology-homogeneous-not-empty-space-property-implies-admits-topological-group-structure
private theorem rule566 (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] [TopologyByExample.HomogeneousSpace X] (h3 : ¬(IsEmpty X)) :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.group_of_partition h3

/-- pi-Base T000470. -/
public theorem T000470 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PartitionTopologySpace X) → (TopologyByExample.HomogeneousSpace X) → (¬(IsEmpty X)) → (TopologyByExample.AdmitsTopologicalGroupStructure X) := @rule566 X _
assert_standard_axioms T000470

-- admits-topological-group-structure-w-space-implies-embeds-in-w-group
private theorem rule567 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.WSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    TopologyByExample.EmbedsInWGroup.self

/-- pi-Base T000471. -/
public theorem T000471 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) → (TopologyByExample.WSpace X) → (TopologyByExample.EmbedsInWGroup X) := @rule567 X _
assert_standard_axioms T000471

/-- pi-Base T000472. -/
public theorem T000472 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (TopologicalSpace.MetrizableSpace X) → (TopologyByExample.EmbedsInWGroup X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologicalSpace.PseudoMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule353 X _ h1)
  exact h2 (@rule112 X _ h3)
assert_standard_axioms T000472

-- first-countable-implies-w-space
private theorem rule568 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.WSpace.of_first

/-- pi-Base T000473. -/
public theorem T000473 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (TopologyByExample.WSpace X) := @rule568 X _
assert_standard_axioms T000473

-- w-space-implies-frechet-urysohn
private theorem rule569 (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.WSpace.frechet

/-- pi-Base T000474. -/
public theorem T000474 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WSpace X) → (FrechetUrysohnSpace X) := @rule569 X _
assert_standard_axioms T000474

-- proximal-implies-w-space
private theorem rule570 (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.ProximalSpace.wSpace

/-- pi-Base T000475. -/
public theorem T000475 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ProximalSpace X) → (TopologyByExample.WSpace X) := @rule570 X _
assert_standard_axioms T000475

-- t2-compact-embeds-in-w-group-implies-corson-compact
private theorem rule571 (X : Type u) [TopologicalSpace X] [T2Space X] [CompactSpace X] [TopologyByExample.EmbedsInWGroup X] :
    TopologyByExample.CorsonCompactSpace X :=
    TopologyByExample.CorsonGames.group

/-- pi-Base T000476. -/
public theorem T000476 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (CompactSpace X) → (TopologyByExample.EmbedsInWGroup X) → (TopologyByExample.CorsonCompactSpace X) := @rule571 X _
assert_standard_axioms T000476

/-- pi-Base T000477. -/
public theorem T000477 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CorsonCompactSpace X) → (TopologyByExample.EmbedsInWGroup X) := @rule323 X _
assert_standard_axioms T000477

/-- pi-Base T000478. -/
public theorem T000478 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EmbedsInWGroup X) → (CompletelyRegularSpace X) := @rule108 X _
assert_standard_axioms T000478

-- embeds-in-w-group-implies-w-space
private theorem rule572 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.EmbedsInWGroup.wSpace

/-- pi-Base T000479. -/
public theorem T000479 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EmbedsInWGroup X) → (TopologyByExample.WSpace X) := @rule572 X _
assert_standard_axioms T000479

-- conditions-imply-continuum-space
private theorem rule573 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [PreconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.intro

/-- pi-Base T000480. -/
public theorem T000480 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (PreconnectedSpace X) → (T2Space X) → (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  exact h3 (@rule573 X _ h0 h2 h1)
assert_standard_axioms T000480

-- continuum-space-implies-t2
private theorem rule574 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.toT2 h1

/-- pi-Base T000481. -/
public theorem T000481 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) → (T2Space X) := @rule574 X _
assert_standard_axioms T000481

-- continuum-space-implies-compact
private theorem rule575 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    CompactSpace X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.toCompact h1

/-- pi-Base T000482. -/
public theorem T000482 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) → (CompactSpace X) := @rule575 X _
assert_standard_axioms T000482

-- continuum-space-implies-connected
private theorem rule576 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    PreconnectedSpace X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.toConnected h1

/-- pi-Base T000483. -/
public theorem T000483 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) → (PreconnectedSpace X) := @rule576 X _
assert_standard_axioms T000483

-- sigma-connected-implies-connected
private theorem rule577 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.SigmaConnected X] :
    PreconnectedSpace X :=
    TopologyByExample.RadialMore.connected

/-- pi-Base T000484. -/
public theorem T000484 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialMore.SigmaConnected X) → (PreconnectedSpace X) := @rule577 X _
assert_standard_axioms T000484

-- compact-connected-t2-implies-sigma-connected
private theorem rule578 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [T2Space X] :
    TopologyByExample.RadialMore.SigmaConnected X :=
    TopologyByExample.RadialMore.compact

/-- pi-Base T000485. -/
public theorem T000485 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) → (TopologyByExample.RadialMore.SigmaConnected X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule575 X _ h0)
  have h3 : PreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule576 X _ h0)
  have h4 : ¬(T2Space X) := fun h ↦ h1 (@rule578 X _ h2 h3 h)
  exact h4 (@rule574 X _ h0)
assert_standard_axioms T000485

-- weakly-locally-compact-connected-locally-connected-t2-implies-sigma-connected
private theorem rule579 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [PreconnectedSpace X] [LocallyConnectedSpace X] [T2Space X] :
    TopologyByExample.RadialMore.SigmaConnected X :=
    TopologyByExample.LocalCharts.sigma

/-- pi-Base T000486. -/
public theorem T000486 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (PreconnectedSpace X) → (LocallyConnectedSpace X) → (T2Space X) → (TopologyByExample.RadialMore.SigmaConnected X) := @rule579 X _
assert_standard_axioms T000486

-- countable-r0-not-indiscrete-implies-not-sigma-connected
private theorem rule580 (X : Type u) [TopologicalSpace X] [Countable X] [R0Space X] (h3 : ¬(IndiscreteTopology X)) :
    ¬(TopologyByExample.RadialMore.SigmaConnected X) :=
    TopologyByExample.not_sigma_of_countable h3

/-- pi-Base T000487. -/
public theorem T000487 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (R0Space X) → (¬(IndiscreteTopology X)) → (¬(TopologyByExample.RadialMore.SigmaConnected X)) := @rule580 X _
assert_standard_axioms T000487

-- go-space-countably-compact-implies-sequentially-compact
private theorem rule581 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [CountablyCompactSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.GeneralizedOrderedSpace.sequentiallyCompact

/-- pi-Base T000488. -/
public theorem T000488 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (CountablyCompactSpace X) → (SeqCompactSpace X) := @rule581 X _
assert_standard_axioms T000488

-- ordinal-space-implies-linearly-orderable
private theorem rule582 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.orderable_of_ordinal

/-- pi-Base T000489. -/
public theorem T000489 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.OrdinalTopologySpace X) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) := @rule582 X _
assert_standard_axioms T000489

-- ordinal-space-implies-weakly-locally-compact
private theorem rule583 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.OrdinalTopologySpace.weak

/-- pi-Base T000490. -/
public theorem T000490 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.OrdinalTopologySpace X) → (WeaklyLocallyCompactSpace X) := @rule583 X _
assert_standard_axioms T000490

-- ordinal-space-implies-scattered
private theorem rule584 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.scattered_of_ordinal

/-- pi-Base T000491. -/
public theorem T000491 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.OrdinalTopologySpace X) → (TopologyByExample.ScatteredSpace X) := @rule584 X _
assert_standard_axioms T000491

-- ordinal-space-implies-well-based
private theorem rule585 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.RadialMore.WellBased X :=
    TopologyByExample.OrdinalTopologySpace.wellBased

/-- pi-Base T000492. -/
public theorem T000492 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.OrdinalTopologySpace X) → (TopologyByExample.RadialMore.WellBased X) := @rule585 X _
assert_standard_axioms T000492

-- countable-discrete-implies-ordinal-space
private theorem rule586 (X : Type u) [TopologicalSpace X] [Countable X] [DiscreteTopology X] :
    TopologyByExample.OrdinalTopologySpace X :=
    TopologyByExample.OrdinalTopologySpace.of_discrete

/-- pi-Base T000493. -/
public theorem T000493 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (DiscreteTopology X) → (TopologyByExample.OrdinalTopologySpace X) := @rule586 X _
assert_standard_axioms T000493

-- ordinal-space-sequentially-discrete-implies-discrete
private theorem rule587 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    DiscreteTopology X :=
    TopologyByExample.OrdinalTopologySpace.discrete

/-- pi-Base T000494. -/
public theorem T000494 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.OrdinalTopologySpace X) → (TopologyByExample.SequentiallyDiscreteSpace X) → (DiscreteTopology X) := @rule587 X _
assert_standard_axioms T000494

-- ordinal-space-gdelta-space-implies-countable
private theorem rule588 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] [TopologyByExample.GDeltaSpace X] :
    Countable X :=
    TopologyByExample.OrdinalTopologySpace.countable_gdelta

/-- pi-Base T000495. -/
public theorem T000495 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.OrdinalTopologySpace X) → (TopologyByExample.GDeltaSpace X) → (Countable X) := @rule588 X _
assert_standard_axioms T000495

-- regular-sigma-locally-finite-network-implies-gdelta-space
private theorem rule589 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.GDeltaSpace.of_network

/-- pi-Base T000496. -/
public theorem T000496 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteNetwork X) → (RegularSpace X) → (TopologyByExample.GDeltaSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule589 X _ h1 h0)
assert_standard_axioms T000496

-- kc-implies-coherent
private theorem rule590 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.coherentSpace_of_kcSpace

-- kc-implies-unique-sequential-limits
private theorem rule591 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace

-- kc-implies-well-filtered
private theorem rule592 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.wellFilteredSpace_of_kcSpace

-- regular-weakly-locally-compact-implies-completely-regular
private theorem rule593 (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace

-- t1-well-filtered-coherent-locally-compact-implies-t2
private theorem rule594 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoherentSpace X] [LocallyCompactSpace X] :
    T2Space X :=
    TopologyByExample.t2Space_of_t1_of_wellFiltered_of_coherent_of_locallyCompact

/-- pi-Base T000497. -/
public theorem T000497 (X : Type u) [TopologicalSpace X] :
    (LocallyCompactSpace X) → (TopologyByExample.KCSpace X) → (CompletelyRegularSpace X ∧ T2Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.CoherentSpace X := Classical.byContradiction fun h ↦ h (@rule590 X _ h1)
  have h4 : TopologyByExample.UniqueSequentialLimitsSpace X := Classical.byContradiction fun h ↦ h (@rule591 X _ h1)
  have h5 : TopologyByExample.WellFilteredSpace X := Classical.byContradiction fun h ↦ h (@rule592 X _ h1)
  have h6 : WeaklyLocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule233 X _ h0)
  have h7 : T1Space X := Classical.byContradiction fun h ↦ h (@rule297 X _ h4)
  have h8 : T2Space X := Classical.byContradiction fun h ↦ h (@rule594 X _ h7 h5 h3 h0)
  have h9 : ¬(CompletelyRegularSpace X) := fun h ↦ h2 (@rule176 X _ h h8)
  have h10 : ¬(RegularSpace X) := fun h ↦ h9 (@rule593 X _ h h6)
  exact h10 (@rule34 X _ h8 h6)
assert_standard_axioms T000497

-- hyperconnected-locally-relatively-compact-implies-compact
private theorem rule595 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_preirreducibleSpace_of_locallyRelativelyCompactSpace

/-- pi-Base T000498. -/
public theorem T000498 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (TopologyByExample.LocallyRelativelyCompactSpace X) → (CompactSpace X) := @rule595 X _
assert_standard_axioms T000498

-- locally-countable-lindelof-implies-countable
private theorem rule596 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [LindelofSpace X] :
    Countable X :=
    TopologyByExample.LocallyCountableSpace.countable

/-- pi-Base T000499. -/
public theorem T000499 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyCountableSpace X) → (LindelofSpace X) → (Countable X) := @rule596 X _
assert_standard_axioms T000499

/-- pi-Base T000500. -/
public theorem T000500 (X : Type u) [TopologicalSpace X] :
    (∀ x : X, IsGδ ({x} : Set X)) → (T1Space X) := @rule86 X _
assert_standard_axioms T000500

/-- pi-Base T000501. -/
public theorem T000501 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (T1Space X) → (∀ x : X, IsGδ ({x} : Set X)) := @rule232 X _
assert_standard_axioms T000501

-- gdelta-space-t1-implies-gdelta-points
private theorem rule597 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.GDeltaSpace.points

/-- pi-Base T000502. -/
public theorem T000502 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GDeltaSpace X) → (T1Space X) → (∀ x : X, IsGδ ({x} : Set X)) := @rule597 X _
assert_standard_axioms T000502

-- weakly-locally-compact-t2-gdelta-points-implies-first-countable
private theorem rule598 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints h3

/-- pi-Base T000503. -/
public theorem T000503 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (T2Space X) → (∀ x : X, IsGδ ({x} : Set X)) → (FirstCountableTopology X) := @rule598 X _
assert_standard_axioms T000503

-- k-omega-3-space-implies-k-omega-1-space
private theorem rule599 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CompactTests.KOmega false X :=
    TopologyByExample.CompactTests.omega_weaken h1

/-- pi-Base T000504. -/
public theorem T000504 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KOmega true X) → (TopologyByExample.CompactTests.KOmega false X) := @rule599 X _
assert_standard_axioms T000504

/-- pi-Base T000505. -/
public theorem T000505 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KOmega false X) → (TopologyByExample.CompactTests.KOneHausdorff X) → (TopologyByExample.CompactTests.KOmega true X) := @rule542 X _
assert_standard_axioms T000505

-- k-omega-3-space-implies-k3-space
private theorem rule600 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.omega_three h1

/-- pi-Base T000506. -/
public theorem T000506 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KOmega true X) → (TopologyByExample.CompactTests.KThree X) := @rule600 X _
assert_standard_axioms T000506

-- k-omega-3-space-implies-normal-hausdorff
private theorem rule601 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    NormalSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f20_1 _ _ h1 hn)

/-- pi-Base T000507. -/
public theorem T000507 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KOmega true X) → (NormalSpace X ∧ T2Space X) := @rule601 X _
assert_standard_axioms T000507

-- regular-lindelof-scattered-gdelta-points-implies-countable
private theorem rule602 (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] [TopologyByExample.ScatteredSpace X] (h4 : ∀ x : X, IsGδ ({x} : Set X)) :
    Countable X :=
    TopologyByExample.countable_of_scattered_gdelta h4

/-- pi-Base T000508. -/
public theorem T000508 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (LindelofSpace X) → (TopologyByExample.ScatteredSpace X) → (∀ x : X, IsGδ ({x} : Set X)) → (Countable X) := @rule602 X _
assert_standard_axioms T000508

-- functionally-hausdorff-countable-network-implies-submetrizable
private theorem rule603 (X : Type u) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.submetrizable_of_network

/-- pi-Base T000509. -/
public theorem T000509 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FunctionallyHausdorffSpace X) → (TopologyByExample.CountableNetwork X) → (TopologyByExample.SubmetrizableSpace X) := @rule603 X _
assert_standard_axioms T000509

-- p-space-gdelta-points-implies-discrete
private theorem rule604 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] (h2 : ∀ x : X, IsGδ ({x} : Set X)) :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_pSpace_of_gdeltaPoints h2

/-- pi-Base T000510. -/
public theorem T000510 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PSpace X) → (∀ x : X, IsGδ ({x} : Set X)) → (DiscreteTopology X) := @rule604 X _
assert_standard_axioms T000510

-- sober-implies-quasi-sober
private theorem rule605 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    QuasiSober X :=
    inferInstance

/-- pi-Base T000511. -/
public theorem T000511 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SoberSpace X) → (QuasiSober X) := @rule605 X _
assert_standard_axioms T000511

/-- pi-Base T000512. -/
public theorem T000512 (X : Type u) [TopologicalSpace X] :
    (QuasiSober X) → (T0Space X) → (TopologyByExample.SoberSpace X) := @rule241 X _
assert_standard_axioms T000512

-- locally-finite-implies-quasi-sober
private theorem rule606 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    QuasiSober X :=
    TopologyByExample.LocallyFiniteSpace.quasiSober

/-- pi-Base T000513. -/
public theorem T000513 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyFiniteSpace X) → (QuasiSober X) := @rule606 X _
assert_standard_axioms T000513

-- quasi-sober-hyperconnected-r0-implies-indiscrete
private theorem rule607 (X : Type u) [TopologicalSpace X] [QuasiSober X] [PreirreducibleSpace X] [R0Space X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscrete_of_quasiSober_preirreducible_r0

/-- pi-Base T000514. -/
public theorem T000514 (X : Type u) [TopologicalSpace X] :
    (QuasiSober X) → (PreirreducibleSpace X) → (R0Space X) → (IndiscreteTopology X) := @rule607 X _
assert_standard_axioms T000514

-- gdelta-space-p-space-implies-partition-topology
private theorem rule608 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.GDeltaSpace.partition

/-- pi-Base T000515. -/
public theorem T000515 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GDeltaSpace X) → (TopologyByExample.PSpace X) → (TopologyByExample.PartitionTopologySpace X) := @rule608 X _
assert_standard_axioms T000515

-- regular-t2-second-countable-implies-metrizable
private theorem rule609 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] [SecondCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance

/-- pi-Base T000516. -/
public theorem T000516 (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology X) → (RegularSpace X ∧ T2Space X) → (TopologicalSpace.MetrizableSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule44 X _ h1)
  have h4 : T2Space X := Classical.byContradiction fun h ↦ h (@rule45 X _ h1)
  exact h2 (@rule609 X _ h3 h4 h0)
assert_standard_axioms T000516

-- weakly-locally-compact-r1-gdelta-space-implies-first-countable
private theorem rule610 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [R1Space X] [TopologyByExample.GDeltaSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.first_of_weak_r1_gdelta

/-- pi-Base T000517. -/
public theorem T000517 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (R1Space X) → (TopologyByExample.GDeltaSpace X) → (FirstCountableTopology X) := @rule610 X _
assert_standard_axioms T000517

-- well-based-gdelta-points-implies-first-countable
private theorem rule611 (X : Type u) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) [TopologyByExample.RadialMore.WellBased X] :
    FirstCountableTopology X :=
    TopologyByExample.SatD.wellBased_gdeltaPoints_firstCountable h1

/-- pi-Base T000518. -/
public theorem T000518 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialMore.WellBased X) → (∀ x : X, IsGδ ({x} : Set X)) → (FirstCountableTopology X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule611 X _ h1 h0)
assert_standard_axioms T000518

-- r1-implies-quasi-sober
private theorem rule612 (X : Type u) [TopologicalSpace X] [R1Space X] :
    QuasiSober X :=
    inferInstance

/-- pi-Base T000519. -/
public theorem T000519 (X : Type u) [TopologicalSpace X] :
    (R1Space X) → (QuasiSober X) := @rule612 X _
assert_standard_axioms T000519

-- submetrizable-implies-gdelta-diagonal
private theorem rule613 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    IsGδ (Set.diagonal X) :=
    TopologyByExample.gdeltaDiagonal_of_submetrizable

/-- pi-Base T000520. -/
public theorem T000520 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SubmetrizableSpace X) → (IsGδ (Set.diagonal X)) := @rule613 X _
assert_standard_axioms T000520

-- locally-pseudometrizable-implies-quasi-sober
private theorem rule614 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    QuasiSober X :=
    TopologyByExample.quasiSober_of_local_pseudo

/-- pi-Base T000521. -/
public theorem T000521 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyPseudoMetrizableSpace X) → (QuasiSober X) := @rule614 X _
assert_standard_axioms T000521

-- linearly-orderable-connected-implies-locally-connected
private theorem rule615 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [PreconnectedSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_exists_linearOrder h1

/-- pi-Base T000522. -/
public theorem T000522 (X : Type u) [TopologicalSpace X] :
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (PreconnectedSpace X) → (LocallyConnectedSpace X) := @rule615 X _
assert_standard_axioms T000522

-- linearly-orderable-path-connected-implies-locally-path-connected
private theorem rule616 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.PathPreconnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_exists_linearOrder h1

/-- pi-Base T000523. -/
public theorem T000523 (X : Type u) [TopologicalSpace X] :
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace X) → (LocallyPathConnectedSpace X) := @rule616 X _
assert_standard_axioms T000523

-- cech-complete-implies-k3-space
private theorem rule617 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.three_of_cech

-- completely-metrizable-implies-baire
private theorem rule618 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace

-- completely-metrizable-not-scattered-implies-not-cardinality-less-than-c
private theorem rule619 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] (h2 : ¬(TopologyByExample.ScatteredSpace X)) :
    ¬(Cardinal.mk X < Cardinal.continuum) :=
    not_lt.mpr (TopologyByExample.continuum_le_cardinal_of_completelyMetrizable_not_scattered h2)

/-- pi-Base T000524. -/
public theorem T000524 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.IsCompletelyMetrizableSpace X) → (¬(TopologyByExample.HasIsolatedPoint X)) → (¬(IsEmpty X)) → (¬(Cardinal.mk X < Cardinal.continuum)) := by
  intro h0 h1 h2 h3
  have h4 : BaireSpace X := Classical.byContradiction fun h ↦ h (@rule618 X _ h0)
  have h5 : ¬ IsMeagre (Set.univ : Set X) := Classical.byContradiction fun h ↦ h (@rule196 X _ h4 (not_isEmpty_iff.mp h2))
  have h6 : TopologyByExample.CechCompleteSpace X := Classical.byContradiction fun h ↦ h (@rule81 X _ h0)
  have h7 : TopologyByExample.CompactTests.KThree X := Classical.byContradiction fun h ↦ h (@rule617 X _ h6)
  have h8 : TopologyByExample.ScatteredSpace X := Classical.byContradiction fun h ↦ @rule619 X _ h0 h h3
  have h9 : T1Space X := Classical.byContradiction fun h ↦ h (@rule126 X _ h7)
  have h10 : ¬(Countable X) := fun h ↦ h1 (@rule63 X _ h h9 h5)
  have h11 : ¬(Finite X) := fun h ↦ h10 (@rule69 X h)
  have h12 : 4 ≤ Cardinal.mk X := Classical.byContradiction fun h ↦ h (@rule71 X h11)
  have h13 : 3 ≤ Cardinal.mk X := Classical.byContradiction fun h ↦ h (@rule58 X h12)
  have h14 : ¬(Subsingleton X) := fun h ↦ @rule59 X h13 h
  exact h14 (@rule400 X _ h8 h1)
assert_standard_axioms T000524

-- corson-compact-separable-implies-metrizable
private theorem rule620 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_separable_metrizable

/-- pi-Base T000525. -/
public theorem T000525 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (TopologyByExample.CorsonCompactSpace X) → (TopologicalSpace.MetrizableSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule620 X _ h1 h0)
assert_standard_axioms T000525

/-- pi-Base T000526. -/
public theorem T000526 (X : Type u) [TopologicalSpace X] :
    (LocallyPathConnectedSpace X) → (TopologyByExample.LocallyHausdorffSpace X) → (TopologyByExample.LocallyArcConnectedSpace X) := @rule142 X _
assert_standard_axioms T000526

-- compact-open-basis-implies-locally-compact
private theorem rule621 (X : Type u) [TopologicalSpace X] [PrespectralSpace X] :
    LocallyCompactSpace X :=
    inferInstance

-- spectral-implies-compact-open-basis
private theorem rule622 (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    PrespectralSpace X :=
    TopologyByExample.Spectral.prespectral

/-- pi-Base T000527. -/
public theorem T000527 (X : Type u) [TopologicalSpace X] :
    (SpectralSpace X) → (LocallyCompactSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(PrespectralSpace X) := fun h ↦ h1 (@rule621 X _ h)
  exact h2 (@rule622 X _ h0)
assert_standard_axioms T000527

-- compact-sober-coherent-compact-open-basis-implies-spectral
private theorem rule623 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.SoberSpace X] [TopologyByExample.CoherentSpace X] [PrespectralSpace X] :
    SpectralSpace X :=
    TopologyByExample.Spectral.of_coherent

-- noetherian-implies-coherent
private theorem rule624 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.coherentSpace_of_noetherianSpace

-- noetherian-implies-compact
private theorem rule625 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    CompactSpace X :=
    inferInstance

-- noetherian-implies-compact-open-basis
private theorem rule626 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    PrespectralSpace X :=
    inferInstance

/-- pi-Base T000528. -/
public theorem T000528 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (TopologyByExample.SoberSpace X) → (SpectralSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.CoherentSpace X := Classical.byContradiction fun h ↦ h (@rule624 X _ h0)
  have h4 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule625 X _ h0)
  have h5 : ¬(PrespectralSpace X) := fun h ↦ h2 (@rule623 X _ h4 h1 h3 h)
  exact h5 (@rule626 X _ h0)
assert_standard_axioms T000528

-- conditions-imply-stone-space
private theorem rule627 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X :=
    TopologyByExample.PropertyCombinations.StoneSpace.intro

/-- pi-Base T000529. -/
public theorem T000529 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (T2Space X) → (TotallyDisconnectedSpace X) → (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) := @rule627 X _
assert_standard_axioms T000529

-- compact-open-basis-regular-implies-zero-dimensional
private theorem rule628 (X : Type u) [TopologicalSpace X] [PrespectralSpace X] [RegularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.SampleTrivialResolutions.zeroDimensional_of_prespectral_regular

-- dieudonne-complete-implies-completely-regular
private theorem rule629 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegular_of_dieudonneComplete

-- k-omega-1-space-zero-dimensional-implies-ultranormal
private theorem rule630 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [ZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T055 _ _ h1 hn inferInstance)

-- k-omega-3-space-ultraparacompact-implies-totally-separated
private theorem rule631 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T815 _ _ h1 hn inferInstance)

-- paracompact-t2-implies-dieudonne-complete
private theorem rule632 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.SatC.dieudonneComplete_of_paracompact_t2

-- paracompact-ultranormal-implies-ultraparacompact
private theorem rule633 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.ultraparacompact_of_ultranormal

-- sober-implies-well-filtered
private theorem rule634 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.wellFilteredSpace_of_soberSpace

-- spectral-implies-coherent
private theorem rule635 (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.Spectral.coherent

/-- pi-Base T000530. -/
public theorem T000530 (X : Type u) [TopologicalSpace X] :
    (SpectralSpace X) → (T1Space X) → (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.CoherentSpace X := Classical.byContradiction fun h ↦ h (@rule635 X _ h0)
  have h4 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule422 X _ h0)
  have h5 : TopologyByExample.CompactTests.KOmega false X := Classical.byContradiction fun h ↦ h (@rule62 X _ h4)
  have h6 : ParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule15 X _ h4)
  have h7 : PrespectralSpace X := Classical.byContradiction fun h ↦ h (@rule622 X _ h0)
  have h8 : LocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule621 X _ h7)
  have h9 : TopologyByExample.SoberSpace X := Classical.byContradiction fun h ↦ h (@rule244 X _ h0)
  have h10 : TopologyByExample.WellFilteredSpace X := Classical.byContradiction fun h ↦ h (@rule634 X _ h9)
  have h11 : T2Space X := Classical.byContradiction fun h ↦ h (@rule594 X _ h1 h10 h3 h8)
  have h12 : ¬(TotallyDisconnectedSpace X) := fun h ↦ h2 (@rule627 X _ h4 h11 h)
  have h13 : TopologyByExample.DieudonneCompleteSpace X := Classical.byContradiction fun h ↦ h (@rule632 X _ h6 h11)
  have h14 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule629 X _ h13)
  have h15 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule50 X _ h14)
  have h16 : ZeroDimensionalSpace X := Classical.byContradiction fun h ↦ h (@rule628 X _ h7 h15)
  have h17 : TopologyByExample.UltranormalSpace X := Classical.byContradiction fun h ↦ h (@rule630 X _ h5 h16)
  have h18 : TopologyByExample.UltraparacompactSpace X := Classical.byContradiction fun h ↦ h (@rule633 X _ h6 h17)
  have h19 : TopologyByExample.CompactTests.KOneHausdorff X := Classical.byContradiction fun h ↦ h (@rule299 X _ h11)
  have h20 : TopologyByExample.CompactTests.KOmega true X := Classical.byContradiction fun h ↦ h (@rule542 X _ h5 h19)
  have h21 : TotallySeparatedSpace X := Classical.byContradiction fun h ↦ h (@rule631 X _ h20 h18)
  exact h12 (@rule98 X _ h21)
assert_standard_axioms T000530

-- stone-space-implies-spectral
private theorem rule636 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    SpectralSpace X :=
    TopologyByExample.Spectral.of_stone h1

/-- pi-Base T000531. -/
public theorem T000531 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) → (SpectralSpace X) := @rule636 X _
assert_standard_axioms T000531

-- stone-space-implies-compact
private theorem rule637 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    CompactSpace X :=
    TopologyByExample.PropertyCombinations.StoneSpace.toCompact h1

-- stone-space-implies-t2
private theorem rule638 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.StoneSpace.toT2 h1

/-- pi-Base T000532. -/
public theorem T000532 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) → (TotallySeparatedSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule637 X _ h0)
  have h3 : TopologyByExample.CompactTests.KOmega false X := Classical.byContradiction fun h ↦ h (@rule62 X _ h2)
  have h4 : ParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule15 X _ h2)
  have h5 : SpectralSpace X := Classical.byContradiction fun h ↦ h (@rule636 X _ h0)
  have h6 : PrespectralSpace X := Classical.byContradiction fun h ↦ h (@rule622 X _ h5)
  have h7 : T2Space X := Classical.byContradiction fun h ↦ h (@rule638 X _ h0)
  have h8 : TopologyByExample.DieudonneCompleteSpace X := Classical.byContradiction fun h ↦ h (@rule632 X _ h4 h7)
  have h9 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule629 X _ h8)
  have h10 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule50 X _ h9)
  have h11 : ZeroDimensionalSpace X := Classical.byContradiction fun h ↦ h (@rule628 X _ h6 h10)
  have h12 : TopologyByExample.UltranormalSpace X := Classical.byContradiction fun h ↦ h (@rule630 X _ h3 h11)
  have h13 : TopologyByExample.UltraparacompactSpace X := Classical.byContradiction fun h ↦ h (@rule633 X _ h4 h12)
  have h14 : ¬(TopologyByExample.CompactTests.KOmega true X) := fun h ↦ h1 (@rule631 X _ h h13)
  have h15 : ¬(TopologyByExample.CompactTests.KOneHausdorff X) := fun h ↦ h14 (@rule542 X _ h3 h)
  exact h15 (@rule299 X _ h7)
assert_standard_axioms T000532

-- aleph-zero-space-core-compact-implies-polish
private theorem rule639 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) [TopologyByExample.CoreCompactSpace X] :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T106 _ _ h1 inferInstance hn)

-- hemicompact-submetrizable-implies-countable-k-network
private theorem rule640 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.CountableKNetwork.of_hemicompact_submetrizable

-- lindelof-developable-implies-second-countable
private theorem rule641 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.Develop.Developable X] :
    SecondCountableTopology X :=
    TopologyByExample.Develop.second_countable

-- locally-compact-implies-core-compact
private theorem rule642 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] :
    TopologyByExample.CoreCompactSpace X :=
    TopologyByExample.coreCompactSpace_of_locallyCompactSpace

-- metrizable-implies-developable
private theorem rule643 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.metric

-- regular-t0-countable-network-implies-separable-compression
private theorem rule644 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T0Space X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.SeparableCompression X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c7_1 _ _ inferInstance inferInstance inferInstance hn)

-- t2-hereditarily-lindelof-implies-gdelta-points
private theorem rule645 (X : Type u) [TopologicalSpace X] [T2Space X] [HereditarilyLindelofSpace X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.Cardinals.gdelta_points_of_hereditarilyLindelof

/-- pi-Base T000533. -/
public theorem T000533 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableNetwork X) → (WeaklyLocallyCompactSpace X) → (T2Space X) → (SecondCountableTopology X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : HereditarilyLindelofSpace X := Classical.byContradiction fun h ↦ h (@rule349 X _ h0)
  have h5 : LindelofSpace X := Classical.byContradiction fun h ↦ h (@rule344 X _ h4)
  have h6 : ¬(TopologyByExample.Develop.Developable X) := fun h ↦ h3 (@rule641 X _ h5 h)
  have h7 : SigmaCompactSpace X := Classical.byContradiction fun h ↦ h (@rule105 X _ h5 h1)
  have h8 : ¬(TopologicalSpace.MetrizableSpace X) := fun h ↦ h6 (@rule643 X _ h)
  have h9 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) := fun h ↦ h8 (@rule134 X _ h)
  have h10 : ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) := fun h ↦ h9 (@rule266 X _ h)
  have h11 : ∀ x : X, IsGδ ({x} : Set X) := Classical.byContradiction fun h ↦ h (@rule645 X _ h2 h4)
  have h12 : T1Space X := Classical.byContradiction fun h ↦ h (@rule86 X _ h11)
  have h13 : T0Space X := Classical.byContradiction fun h ↦ h (@rule179 X _ h12)
  have h14 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule34 X _ h2 h1)
  have h15 : RegularSpace X ∧ T2Space X := Classical.byContradiction fun h ↦ h (@rule36 X _ h14 h2)
  have h16 : TopologyByExample.SeparableCompression X := Classical.byContradiction fun h ↦ h (@rule644 X _ h14 h13 h0)
  have h17 : LocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule338 X _ h14 h1)
  have h18 : TopologyByExample.CoreCompactSpace X := Classical.byContradiction fun h ↦ h (@rule642 X _ h17)
  have h19 : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) := fun h ↦ h10 (@rule639 X _ h h18)
  have h20 : ¬(TopologyByExample.CountableKNetwork X) := fun h ↦ h19 (@rule184 X _ h15 h)
  have h21 : TopologyByExample.SubmetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule503 X _ h16)
  have h22 : ¬(TopologyByExample.CompactTests.Hemicompact X) := fun h ↦ h20 (@rule640 X _ h h21)
  exact h22 (@rule6 X _ h1 h7)
assert_standard_axioms T000533

-- submetrizable-countably-compact-implies-metrizable
private theorem rule646 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [CountablyCompactSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace

/-- pi-Base T000534. -/
public theorem T000534 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (TopologyByExample.SubmetrizableSpace X) → (TopologicalSpace.MetrizableSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule646 X _ h1 h0)
assert_standard_axioms T000534

-- locally-n-euclidean-implies-locally-euclidean
private theorem rule647 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) :
    TopologyByExample.LocalModels.Variable false X :=
    TopologyByExample.LocalModels.Fixed.variable h1

/-- pi-Base T000535. -/
public theorem T000535 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Fixed false X) → (TopologyByExample.LocalModels.Variable false X) := @rule647 X _
assert_standard_axioms T000535

-- locally-euclidean-connected-implies-locally-n-euclidean
private theorem rule648 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) [PreconnectedSpace X] :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.fixedConnected h1

/-- pi-Base T000536. -/
public theorem T000536 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Variable false X) → (PreconnectedSpace X) → (TopologyByExample.LocalModels.Fixed false X) := @rule648 X _
assert_standard_axioms T000536

-- locally-euclidean-half-space-homogeneous-implies-locally-n-euclidean
private theorem rule649 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.Variable.fixed_of_homogeneous h1

/-- pi-Base T000537. -/
public theorem T000537 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Variable true X) → (TopologyByExample.HomogeneousSpace X) → (TopologyByExample.LocalModels.Fixed false X) := @rule649 X _
assert_standard_axioms T000537

-- pseudoradial-sequentially-discrete-implies-p-space
private theorem rule650 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Pseudo X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.PSpace X :=
    TopologyByExample.SequenceLimits.pspace

/-- pi-Base T000538. -/
public theorem T000538 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialMore.Pseudo X) → (TopologyByExample.SequentiallyDiscreteSpace X) → (TopologyByExample.PSpace X) := @rule650 X _
assert_standard_axioms T000538

-- go-space-extremally-disconnected-implies-discrete
private theorem rule651 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] [ExtremallyDisconnected X] :
    DiscreteTopology X :=
    TopologyByExample.GeneralizedOrderedSpace.discrete_of_extremallyDisconnected

/-- pi-Base T000539. -/
public theorem T000539 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (ExtremallyDisconnected X) → (DiscreteTopology X) := @rule651 X _
assert_standard_axioms T000539

/-- pi-Base T000540. -/
public theorem T000540 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (HereditarilyLindelofSpace X) → (∀ x : X, IsGδ ({x} : Set X)) := @rule645 X _
assert_standard_axioms T000540

/-- pi-Base T000541. -/
public theorem T000541 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.RadialMore.SigmaConnected X) := @rule413 X _
assert_standard_axioms T000541

-- shrinking-implies-normal
private theorem rule652 (X : Type u) [TopologicalSpace X] [TopologyByExample.ShrinkingSpace X] :
    NormalSpace X :=
    TopologyByExample.normal_of_shrinking

/-- pi-Base T000542. -/
public theorem T000542 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ShrinkingSpace X) → (NormalSpace X) := @rule652 X _
assert_standard_axioms T000542

-- shrinking-implies-countably-paracompact
private theorem rule653 (X : Type u) [TopologicalSpace X] [TopologyByExample.ShrinkingSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.countably_paracompact_of_shrinking

/-- pi-Base T000543. -/
public theorem T000543 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ShrinkingSpace X) → (TopologyByExample.CountablyParacompactSpace X) := @rule653 X _
assert_standard_axioms T000543

-- metacompact-implies-submetacompact
private theorem rule654 (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.SubmetacompactSpace X :=
    TopologyByExample.submeta_of_metacompact

/-- pi-Base T000544. -/
public theorem T000544 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.MetacompactSpace X) → (TopologyByExample.SubmetacompactSpace X) := @rule654 X _
assert_standard_axioms T000544

-- submetacompact-normal-implies-shrinking
private theorem rule655 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetacompactSpace X] [NormalSpace X] :
    TopologyByExample.ShrinkingSpace X :=
    TopologyByExample.PiShrink.shrinking

/-- pi-Base T000545. -/
public theorem T000545 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SubmetacompactSpace X) → (NormalSpace X) → (TopologyByExample.ShrinkingSpace X) := @rule655 X _
assert_standard_axioms T000545

-- hereditarily-connected-implies-hyperconnected
private theorem rule656 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.preirreducibleSpace

/-- pi-Base T000546. -/
public theorem T000546 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (PreirreducibleSpace X) := @rule656 X _
assert_standard_axioms T000546

-- hereditarily-connected-implies-completely-normal
private theorem rule657 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.completelyNormalSpace

/-- pi-Base T000547. -/
public theorem T000547 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (CompletelyNormalSpace X) := @rule657 X _
assert_standard_axioms T000547

/-- pi-Base T000548. -/
public theorem T000548 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (CompletelyNormalSpace X) → (TopologyByExample.HereditarilyConnectedSpace X) := @rule383 X _
assert_standard_axioms T000548

-- hereditarily-connected-implies-well-based
private theorem rule658 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.RadialMore.WellBased X :=
    TopologyByExample.HereditarilyConnectedSpace.wellBased

/-- pi-Base T000549. -/
public theorem T000549 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (TopologyByExample.RadialMore.WellBased X) := @rule658 X _
assert_standard_axioms T000549

-- shrinking-hyperconnected-implies-ultraparacompact
private theorem rule659 (X : Type u) [TopologicalSpace X] [TopologyByExample.ShrinkingSpace X] [PreirreducibleSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.HasFocalPoint.ultra_of_shrinking_hyperconnected

/-- pi-Base T000550. -/
public theorem T000550 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ShrinkingSpace X) → (PreirreducibleSpace X) → (TopologyByExample.UltraparacompactSpace X) := @rule659 X _
assert_standard_axioms T000550

-- hereditarily-connected-locally-countable-not-countable-implies-cardinality-aleph-one
private theorem rule660 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] [TopologyByExample.LocallyCountableSpace X] (h3 : ¬(Countable X)) :
    Cardinal.mk X = Cardinal.aleph 1 :=
    TopologyByExample.HereditarilyConnectedSpace.alephOne_of_locallyCountable h3

/-- pi-Base T000551. -/
public theorem T000551 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (TopologyByExample.LocallyCountableSpace X) → (¬(Countable X)) → (Cardinal.mk X = Cardinal.aleph 1) := @rule660 X _
assert_standard_axioms T000551

-- has-focal-point-homogeneous-implies-indiscrete
private theorem rule661 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] [TopologyByExample.HomogeneousSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.HasFocalPoint.indiscrete_of_homogeneous

/-- pi-Base T000552. -/
public theorem T000552 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasFocalPoint X) → (TopologyByExample.HomogeneousSpace X) → (IndiscreteTopology X) := @rule661 X _
assert_standard_axioms T000552

-- hereditarily-connected-implies-locally-contractible
private theorem rule662 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a8_3 _ _ inferInstance hn)

/-- pi-Base T000553. -/
public theorem T000553 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (TopologyByExample.LocalHomotopy.LocalContractible (X)) := @rule662 X _
assert_standard_axioms T000553

-- completely-normal-implies-coherent
private theorem rule663 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.CompletelyNormalSpace.coherentSpace

/-- pi-Base T000554. -/
public theorem T000554 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (CompactSpace X) → (TopologyByExample.SoberSpace X) → (AlexandrovDiscrete X) → (SpectralSpace X) := by
  intro h0 h1 h2 h3
  apply Classical.byContradiction
  intro h4
  have h5 : TopologyByExample.BSpace X := Classical.byContradiction fun h ↦ h (@rule56 X _ h3)
  have h6 : PrespectralSpace X := Classical.byContradiction fun h ↦ h (@rule429 X _ h5)
  have h7 : ¬(TopologyByExample.CoherentSpace X) := fun h ↦ h4 (@rule623 X _ h1 h2 h h6)
  have h8 : ¬(CompletelyNormalSpace X) := fun h ↦ h7 (@rule663 X _ h)
  exact h8 (@rule657 X _ h0)
assert_standard_axioms T000554

-- hyperconnected-ultraconnected-at-least-four-points-implies-not-biconnected
private theorem rule664 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.UltraconnectedSpace X] (h3 : 4 ≤ Cardinal.mk X) :
    ¬(TopologyByExample.BiconnectedSpace X) :=
    TopologyByExample.SmallCardinalities.extremes h3

/-- pi-Base T000555. -/
public theorem T000555 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (TopologyByExample.UltraconnectedSpace X) → (4 ≤ Cardinal.mk X) → (¬(TopologyByExample.BiconnectedSpace X)) := @rule664 X _
assert_standard_axioms T000555

-- ultraparacompact-connected-nonempty-implies-has-focal-point
private theorem rule665 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] [PreconnectedSpace X] (h3 : ¬(IsEmpty X)) :
    TopologyByExample.HasFocalPoint X :=
    TopologyByExample.HasFocalPoint.of_ultraparacompact_connected h3

/-- pi-Base T000556. -/
public theorem T000556 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraparacompactSpace X) → (PreconnectedSpace X) → (¬(IsEmpty X)) → (TopologyByExample.HasFocalPoint X) := @rule665 X _
assert_standard_axioms T000556

-- t0-alexandrov-second-countable-implies-countable
private theorem rule666 (X : Type u) [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X] [SecondCountableTopology X] :
    Countable X :=
    TopologyByExample.countable_of_alexandrovDiscrete_of_secondCountableTopology

/-- pi-Base T000557. -/
public theorem T000557 (X : Type u) [TopologicalSpace X] :
    (T0Space X) → (AlexandrovDiscrete X) → (SecondCountableTopology X) → (Countable X) := @rule666 X _
assert_standard_axioms T000557

-- has-cut-point-implies-at-least-three-points
private theorem rule667 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] :
    3 ≤ Cardinal.mk X :=
    TopologyByExample.SmallCardinalities.three_of_hasCutPoint

/-- pi-Base T000558. -/
public theorem T000558 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCutPoint X) → (3 ≤ Cardinal.mk X) := @rule667 X _
assert_standard_axioms T000558

-- discrete-countable-extent-implies-countable
private theorem rule668 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    Countable X :=
    TopologyByExample.countable_of_countableExtent h2

/-- pi-Base T000559. -/
public theorem T000559 (X : Type u) [TopologicalSpace X] :
    (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (DiscreteTopology X) → (Countable X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule668 X _ h1 h0)
assert_standard_axioms T000559

-- hereditarily-separable-implies-countable-spread
private theorem rule669 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilySeparable

/-- pi-Base T000560. -/
public theorem T000560 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilySeparableSpace X) → (TopologyByExample.CountableSpread X) := @rule669 X _
assert_standard_axioms T000560

-- countable-spread-implies-countable-extent
private theorem rule670 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_countableSpread

/-- pi-Base T000561. -/
public theorem T000561 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSpread X) → (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := @rule670 X _
assert_standard_axioms T000561

-- lindelof-implies-countable-extent
private theorem rule671 (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_lindelofSpace

/-- pi-Base T000562. -/
public theorem T000562 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := @rule671 X _
assert_standard_axioms T000562

-- countable-spread-implies-countable-chain-condition
private theorem rule672 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.ccc_of_countableSpread

/-- pi-Base T000563. -/
public theorem T000563 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSpread X) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := @rule672 X _
assert_standard_axioms T000563

-- locally-finite-implies-locally-countable
private theorem rule673 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.LocallyCountableSpace X :=
    TopologyByExample.LocallyFiniteSpace.locally_countable

/-- pi-Base T000564. -/
public theorem T000564 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyFiniteSpace X) → (TopologyByExample.LocallyCountableSpace X) := @rule673 X _
assert_standard_axioms T000564

-- locally-finite-implies-alexandrov
private theorem rule674 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.LocallyFiniteSpace.alexandrov

/-- pi-Base T000565. -/
public theorem T000565 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyFiniteSpace X) → (AlexandrovDiscrete X) := @rule674 X _
assert_standard_axioms T000565

-- hereditarily-connected-implies-countable-spread
private theorem rule675 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilyConnected

/-- pi-Base T000566. -/
public theorem T000566 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (TopologyByExample.CountableSpread X) := @rule675 X _
assert_standard_axioms T000566

-- hereditarily-connected-locally-finite-implies-countable
private theorem rule676 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    Countable X :=
    TopologyByExample.HereditarilyConnectedSpace.countable_of_locallyFinite

/-- pi-Base T000567. -/
public theorem T000567 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (TopologyByExample.LocallyFiniteSpace X) → (Countable X) := @rule676 X _
assert_standard_axioms T000567

-- door-hyperconnected-implies-anticompact
private theorem rule677 (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [PreirreducibleSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.DoorSpace.anticompact_of_preirreducible

/-- pi-Base T000568. -/
public theorem T000568 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DoorSpace X) → (PreirreducibleSpace X) → (TopologyByExample.AnticompactSpace X) := @rule677 X _
assert_standard_axioms T000568

-- limit-point-compact-implies-countable-extent
private theorem rule678 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_limitPointCompact h1

/-- pi-Base T000569. -/
public theorem T000569 (X : Type u) [TopologicalSpace X] :
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := @rule678 X _
assert_standard_axioms T000569

-- proximal-implies-completely-regular
private theorem rule679 (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.ProximalSpace.completelyRegular

/-- pi-Base T000570. -/
public theorem T000570 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ProximalSpace X) → (CompletelyRegularSpace X) := @rule679 X _
assert_standard_axioms T000570

-- almost-discrete-implies-not-discrete
private theorem rule680 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    ¬(DiscreteTopology X) :=
    TopologyByExample.AlmostDiscreteSpace.not_discreteTopology

/-- pi-Base T000571. -/
public theorem T000571 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (¬(DiscreteTopology X)) := @rule680 X _
assert_standard_axioms T000571

-- almost-discrete-implies-door
private theorem rule681 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.DoorSpace X :=
    TopologyByExample.DoorSpace.of_almostDiscrete

/-- pi-Base T000572. -/
public theorem T000572 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.DoorSpace X) := @rule681 X _
assert_standard_axioms T000572

/-- pi-Base T000573. -/
public theorem T000573 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.ScatteredSpace X) := @rule208 X _
assert_standard_axioms T000573

-- almost-discrete-implies-ultraparacompact
private theorem rule682 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.AlmostDiscreteSpace.ultraparacompact

/-- pi-Base T000574. -/
public theorem T000574 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.UltraparacompactSpace X) := @rule682 X _
assert_standard_axioms T000574

-- almost-discrete-implies-hereditarily-collectionwise-normal
private theorem rule683 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwise_of_almostDiscrete

/-- pi-Base T000575. -/
public theorem T000575 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) := @rule683 X _
assert_standard_axioms T000575

-- door-ultraconnected-not-subsingleton-implies-almost-discrete
private theorem rule684 (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [TopologyByExample.UltraconnectedSpace X] (h3 : ¬(Subsingleton X)) :
    TopologyByExample.AlmostDiscreteSpace X :=
    TopologyByExample.DoorSpace.almostDiscrete_of_ultraconnected h3

/-- pi-Base T000576. -/
public theorem T000576 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DoorSpace X) → (TopologyByExample.UltraconnectedSpace X) → (¬(Subsingleton X)) → (TopologyByExample.AlmostDiscreteSpace X) := @rule684 X _
assert_standard_axioms T000576

/-- pi-Base T000577. -/
public theorem T000577 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DoorSpace X) → (T2Space X) → (¬(DiscreteTopology X)) → (TopologyByExample.AlmostDiscreteSpace X) := @rule210 X _
assert_standard_axioms T000577

-- almost-discrete-connected-implies-has-dispersion-point
private theorem rule685 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [PreconnectedSpace X] :
    TopologyByExample.HasDispersionPoint X :=
    TopologyByExample.AlmostDiscreteSpace.dispersion

/-- pi-Base T000578. -/
public theorem T000578 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (PreconnectedSpace X) → (TopologyByExample.HasDispersionPoint X) := @rule685 X _
assert_standard_axioms T000578

/-- pi-Base T000579. -/
public theorem T000579 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasDispersionPoint X) → (3 ≤ Cardinal.mk X) → (TopologyByExample.HasCutPoint X) := @rule546 X _
assert_standard_axioms T000579

-- w-space-locally-countable-implies-first-countable
private theorem rule686 (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] [TopologyByExample.LocallyCountableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.WSpace.of_locally_countable

/-- pi-Base T000580. -/
public theorem T000580 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WSpace X) → (TopologyByExample.LocallyCountableSpace X) → (FirstCountableTopology X) := @rule686 X _
assert_standard_axioms T000580

-- w-space-regular-separable-implies-first-countable
private theorem rule687 (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] [RegularSpace X] [TopologicalSpace.SeparableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.SequenceLimits.first

/-- pi-Base T000581. -/
public theorem T000581 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WSpace X) → (RegularSpace X) → (TopologicalSpace.SeparableSpace X) → (FirstCountableTopology X) := @rule687 X _
assert_standard_axioms T000581

-- w-space-t2-countable-spread-implies-gdelta-points
private theorem rule688 (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] [T2Space X] [TopologyByExample.CountableSpread X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.WSpace.gdelta_of_spread

/-- pi-Base T000582. -/
public theorem T000582 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WSpace X) → (T2Space X) → (TopologyByExample.CountableSpread X) → (∀ x : X, IsGδ ({x} : Set X)) := @rule688 X _
assert_standard_axioms T000582

-- contractible-implies-simply-connected
private theorem rule689 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    SimplyConnectedSpace X :=
    TopologyByExample.CWComplexes.contractible_simplyConnected

-- simply-connected-implies-unique-path-class
private theorem rule690 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    TopologyByExample.uniquePathClass_of_simplyConnectedSpace

/-- pi-Base T000583. -/
public theorem T000583 (X : Type u) [TopologicalSpace X] :
    (ContractibleSpace X) → (IsEmpty X ∨ SimplyConnectedSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : SimplyConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule689 X _ h0)
  exact h1 (@rule690 X _ h2)
assert_standard_axioms T000583

-- acyclic-implies-connected
private theorem rule691 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.CWComplexes.acyclic_connected

-- basically-disconnected-k-omega-3-space-implies-dim-at-most-one
private theorem rule692 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.DimAtMostOneSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T250 _ _ inferInstance hn h2)

-- c-space-implies-basically-disconnected
private theorem rule693 (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.SatF.basicallyDisconnected_of_cSpace

-- contractible-implies-acyclic
private theorem rule694 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.AcyclicSpace X :=
    TopologyByExample.CWComplexes.contractible_acyclic

-- cw-compact-connected-dim1-contractible-implies-fpp
private theorem rule695 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [PreconnectedSpace X] [CompactSpace X] [TopologyByExample.DimAtMostOneSpace X] [ContractibleSpace X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_contractible_fixedPointProperty

/-- pi-Base T000584. -/
public theorem T000584 (X : Type u) [TopologicalSpace X] :
    (ContractibleSpace X) → (¬(IsEmpty X)) := by
  intro h0 h1
  have h2 : TopologyByExample.AcyclicSpace X := Classical.byContradiction fun h ↦ h (@rule694 X _ h0)
  have h3 : PreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule691 X _ h2)
  have h4 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) := Classical.byContradiction fun h ↦ h (@rule64 X _ h1)
  have h5 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule65 X h1)
  have h6 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule59 X h h5
  have h7 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h6 (@rule58 X h)
  have h8 : TopologyByExample.BiconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule309 X _ h3 h7)
  have h9 : Finite X := Classical.byContradiction fun h ↦ h7 (@rule71 X h)
  have h10 : AlexandrovDiscrete X := Classical.byContradiction fun h ↦ h (@rule66 X _ h9)
  have h11 : TopologyByExample.BSpace X := Classical.byContradiction fun h ↦ h (@rule56 X _ h10)
  have h12 : TopologyByExample.CSpace X := Classical.byContradiction fun h ↦ h (@rule60 X _ h11)
  have h13 : TopologyByExample.BasicallyDisconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule693 X _ h12)
  have h14 : TopologyByExample.AnticompactSpace X := Classical.byContradiction fun h ↦ h (@rule67 X _ h9)
  have h15 : BaireSpace X := Classical.byContradiction fun h ↦ h (@rule538 X _ h9)
  have h16 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule68 X _ h9)
  have h17 : TopologyByExample.CompactTests.KOmega false X := Classical.byContradiction fun h ↦ h (@rule62 X _ h16)
  have h18 : SecondCountableTopology X := Classical.byContradiction fun h ↦ h (@rule539 X _ h9)
  have h19 : TopologyByExample.LocalModels.Fixed true X := Classical.byContradiction fun h ↦ h (@rule74 X _ h4)
  have h20 : ¬(TopologyByExample.HasIsolatedPoint X) := fun h ↦ @rule75 X _ h4 h
  have h21 : TopologyByExample.LocalModels.Variable true X := Classical.byContradiction fun h ↦ h (@rule77 X _ h19)
  have h22 : TopologyByExample.LocallyMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule73 X _ h21)
  have h23 : TopologyByExample.LocallyHausdorffSpace X := Classical.byContradiction fun h ↦ h (@rule76 X _ h22)
  have h24 : TopologyByExample.CompactTests.KOneHausdorff X := Classical.byContradiction fun h ↦ h (@rule57 X _ h14 h23)
  have h25 : TopologyByExample.CompactTests.KOmega true X := Classical.byContradiction fun h ↦ h (@rule542 X _ h17 h24)
  have h26 : TopologyByExample.DimAtMostOneSpace X := Classical.byContradiction fun h ↦ h (@rule692 X _ h13 h25)
  have h27 : TopologyByExample.AbelianHomeomorphismGroup X := Classical.byContradiction fun h ↦ h (@rule536 X _ h8 h25)
  have h28 : TopologyByExample.CountableDenseHomogeneousSpace X := Classical.byContradiction fun h ↦ h (@rule537 X _ h8 h25)
  have h29 : TopologyByExample.HomogeneousSpace X := Classical.byContradiction fun h ↦ h (@rule436 X _ h3 h18 h15 h28)
  have h30 : TopologyByExample.OpenOrbitsSpace X := Classical.byContradiction fun h ↦ h (@rule541 X _ h29)
  have h31 : ¬(TopologyByExample.HomeomorphismFixedPointProperty X) := fun h ↦ h20 (@rule535 X _ h27 h30 h)
  have h32 : ¬(TopologyByExample.FixedPointProperty X) := fun h ↦ h31 (@rule540 X _ h)
  have h33 : ¬(TopologyByExample.CWComplexSpace X) := fun h ↦ h32 (@rule695 X _ h h3 h16 h26 h0)
  have h34 : ¬(DiscreteTopology X) := fun h ↦ h33 (@rule273 X _ h)
  have h35 : ¬(T1Space X) := fun h ↦ h34 (@rule356 X _ h10 h)
  exact h35 (@rule235 X _ h23)
assert_standard_axioms T000584

-- hereditarily-connected-not-empty-space-property-implies-contractible
private theorem rule696 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] (h2 : ¬(IsEmpty X)) :
    ContractibleSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a8_1 _ _ inferInstance h2 hn)

/-- pi-Base T000585. -/
public theorem T000585 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (¬(IsEmpty X)) → (ContractibleSpace X) := @rule696 X _
assert_standard_axioms T000585

-- metacompact-implies-meta-lindelof
private theorem rule697 (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.MetaLindelofSpace X :=
    TopologyByExample.meta_of_metacompact

/-- pi-Base T000586. -/
public theorem T000586 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.MetacompactSpace X) → (TopologyByExample.MetaLindelofSpace X) := @rule697 X _
assert_standard_axioms T000586

-- rothberger-weak-hausdorff-implies-totally-path-disconnected
private theorem rule698 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.no_paths_rothberger h1

/-- pi-Base T000587. -/
public theorem T000587 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .one .sequence X) → (TopologyByExample.WeakHausdorffSpace X) → (TopologyByExample.TotallyPathDisconnectedSpace X) := @rule698 X _
assert_standard_axioms T000587

-- connected-linearly-orderable-has-cut-point
private theorem rule699 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ¬(Subsingleton X)) (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.HasCutPoint X :=
    TopologyByExample.hasCutPoint_of_linearlyOrderable h2 h3

/-- pi-Base T000588. -/
public theorem T000588 (X : Type u) [TopologicalSpace X] :
    (PreconnectedSpace X) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (3 ≤ Cardinal.mk X) → (TopologyByExample.HasCutPoint X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : ¬(Subsingleton X) := fun h ↦ @rule59 X h2 h
  exact h3 (@rule699 X _ h0 h4 h1)
assert_standard_axioms T000588

-- baire-hyperconnected-countable-dimensional-nonempty-implies-contractible
private theorem rule700 (X : Type u) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] [TopologyByExample.CountableDimensionalSpace X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.contractible_of_baire_preirreducible_countableDimensional

-- empty-implies-unique-path-class
private theorem rule701 (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    TopologyByExample.uniquePathClass_of_isEmpty

-- finitely-many-open-sets-implies-countable-dimensional
private theorem rule702 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    TopologyByExample.CountableDimensionalSpace X :=
    TopologyByExample.FiniteOpens.countableDimensional h1

/-- pi-Base T000589. -/
public theorem T000589 (X : Type u) [TopologicalSpace X] :
    (IndiscreteTopology X) → (IsEmpty X ∨ SimplyConnectedSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(IsEmpty X) := fun h ↦ h1 (@rule701 X _ h)
  have h3 : Finite (TopologicalSpace.Opens X) := Classical.byContradiction fun h ↦ h (@rule342 X _ h0)
  have h4 : BaireSpace X := Classical.byContradiction fun h ↦ h (@rule439 X _ h3)
  have h5 : TopologyByExample.CountableDimensionalSpace X := Classical.byContradiction fun h ↦ h (@rule702 X _ h3)
  have h6 : PreirreducibleSpace X := Classical.byContradiction fun h ↦ h (@rule384 X _ h0)
  have h7 : ContractibleSpace X := Classical.byContradiction fun h ↦ h (@rule700 X _ h4 h6 h5 (not_isEmpty_iff.mp h2))
  have h8 : SimplyConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule689 X _ h7)
  exact h1 (@rule690 X _ h8)
assert_standard_axioms T000589

-- unique-path-class-implies-path-connected
private theorem rule703 (X : Type u) [TopologicalSpace X] (h1 : IsEmpty X ∨ SimplyConnectedSpace X) :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathPreconnectedSpace_of_uniquePathClass h1

/-- pi-Base T000590. -/
public theorem T000590 (X : Type u) [TopologicalSpace X] :
    (IsEmpty X ∨ SimplyConnectedSpace X) → (TopologyByExample.PathPreconnectedSpace X) := @rule703 X _
assert_standard_axioms T000590

-- has-generic-point-implies-contractible
private theorem rule704 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    ContractibleSpace X :=
    TopologyByExample.HasGenericPoint.contractible

/-- pi-Base T000591. -/
public theorem T000591 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasGenericPoint X) → (ContractibleSpace X) := @rule704 X _
assert_standard_axioms T000591

-- has-generic-point-implies-separable
private theorem rule705 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.HasGenericPoint.separable

/-- pi-Base T000592. -/
public theorem T000592 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasGenericPoint X) → (TopologicalSpace.SeparableSpace X) := @rule705 X _
assert_standard_axioms T000592

-- has-generic-point-implies-hyperconnected
private theorem rule706 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    PreirreducibleSpace X :=
    TopologyByExample.HasGenericPoint.hyperconnected

/-- pi-Base T000593. -/
public theorem T000593 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasGenericPoint X) → (PreirreducibleSpace X) := @rule706 X _
assert_standard_axioms T000593

-- quasi-sober-hyperconnected-implies-has-generic-point
private theorem rule707 (X : Type u) [TopologicalSpace X] [QuasiSober X] [PreirreducibleSpace X] [Nonempty X] :
    TopologyByExample.HasGenericPoint X :=
    TopologyByExample.HasGenericPoint.of_quasi_sober

/-- pi-Base T000594. -/
public theorem T000594 (X : Type u) [TopologicalSpace X] :
    (QuasiSober X) → (PreirreducibleSpace X) → (¬(IsEmpty X)) → (TopologyByExample.HasGenericPoint X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  exact h3 (@rule707 X _ h0 h1 (not_isEmpty_iff.mp h2))
assert_standard_axioms T000594

-- has-generic-point-r0-implies-indiscrete
private theorem rule708 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [R0Space X] :
    IndiscreteTopology X :=
    TopologyByExample.HasGenericPoint.indiscrete

/-- pi-Base T000595. -/
public theorem T000595 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasGenericPoint X) → (R0Space X) → (IndiscreteTopology X) := @rule708 X _
assert_standard_axioms T000595

-- has-generic-point-homogeneous-implies-indiscrete
private theorem rule709 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [TopologyByExample.HomogeneousSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.HasGenericPoint.indiscrete_of_homogeneous

/-- pi-Base T000596. -/
public theorem T000596 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasGenericPoint X) → (TopologyByExample.HomogeneousSpace X) → (IndiscreteTopology X) := @rule709 X _
assert_standard_axioms T000596

-- hyperconnected-has-isolated-point-implies-has-generic-point
private theorem rule710 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.HasGenericPoint X :=
    TopologyByExample.HasGenericPoint.of_isolated

/-- pi-Base T000597. -/
public theorem T000597 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (TopologyByExample.HasIsolatedPoint X) → (TopologyByExample.HasGenericPoint X) := @rule710 X _
assert_standard_axioms T000597

-- has-focal-point-implies-ultraconnected
private theorem rule711 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.HasFocalPoint.ultraconnected

/-- pi-Base T000598. -/
public theorem T000598 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasFocalPoint X) → (TopologyByExample.UltraconnectedSpace X) := @rule711 X _
assert_standard_axioms T000598

-- has-focal-point-implies-ultraparacompact
private theorem rule712 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.HasFocalPoint.ultraparacompact

/-- pi-Base T000599. -/
public theorem T000599 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasFocalPoint X) → (TopologyByExample.UltraparacompactSpace X) := @rule712 X _
assert_standard_axioms T000599

-- compact-ultraconnected-implies-sequentially-compact
private theorem rule713 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_compactSpace_of_ultraconnectedSpace

-- has-focal-point-implies-compact
private theorem rule714 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    CompactSpace X :=
    TopologyByExample.HasFocalPoint.compact

/-- pi-Base T000600. -/
public theorem T000600 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasFocalPoint X) → (SeqCompactSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule714 X _ h0)
  have h3 : ¬(TopologyByExample.UltraconnectedSpace X) := fun h ↦ h1 (@rule713 X _ h2 h)
  exact h3 (@rule711 X _ h0)
assert_standard_axioms T000600

-- has-focal-point-implies-contractible
private theorem rule715 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    ContractibleSpace X :=
    TopologyByExample.HasFocalPoint.contractible

/-- pi-Base T000601. -/
public theorem T000601 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasFocalPoint X) → (ContractibleSpace X) := @rule715 X _
assert_standard_axioms T000601

-- biconnected-not-quasi-sober-implies-not-weakly-contractible
private theorem rule716 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(QuasiSober X)) :
    ¬(TopologyByExample.LocalHomotopy.WeakContractible (X)) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.T532 _ _ inferInstance h2 hn)

-- compact-ultraconnected-implies-has-focal-point
private theorem rule717 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] :
    TopologyByExample.HasFocalPoint X :=
    TopologyByExample.HasFocalPoint.of_compact

-- contractible-implies-weakly-contractible
private theorem rule718 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.LocalHomotopy.WeakContractible (X) :=
    TopologyByExample.LocalHomotopy.weakContractible_of_contractible

-- door-connected-not-almost-discrete-implies-hyperconnected
private theorem rule719 (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [PreconnectedSpace X] (h3 : ¬(TopologyByExample.AlmostDiscreteSpace X)) :
    PreirreducibleSpace X :=
    TopologyByExample.DoorSpace.preirreducible_of_connected_not_almostDiscrete h3

-- nonempty-path-connected-biconnected-implies-contractible
private theorem rule720 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.BiconnectedSpace X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.BiconnectedSpace.contractible

-- path-dispersion-not-hyperconnected-implies-ultraconnected
private theorem rule721 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.HasDispersionPoint X] (h3 : ¬(PreirreducibleSpace X)) :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnectedSpace_of_path_dispersion_not_preirreducible h3

-- scattered-no-isolated-implies-not-dispersion-point
private theorem rule722 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.HasDispersionPoint X) :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_not_hasDispersionPoint h2

-- small-nondiscrete-implies-has-focal-point
private theorem rule723 (X : Type u) [TopologicalSpace X] (h1 : ¬(3 ≤ Cardinal.mk X)) (h2 : ¬(DiscreteTopology X)) :
    TopologyByExample.HasFocalPoint X :=
    TopologyByExample.NetworkPairs.focal_small h1 h2

-- ultraconnected-dispersion-implies-compact
private theorem rule724 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasDispersionPoint X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_ultraconnectedSpace_of_hasDispersionPoint

/-- pi-Base T000602. -/
public theorem T000602 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.HasDispersionPoint X) → (¬(TopologyByExample.HasGenericPoint X)) → (TopologyByExample.HasFocalPoint X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : TopologyByExample.BiconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule153 X _ h1)
  have h5 : PreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule135 X _ h4)
  by_cases h6 : TopologyByExample.AlmostDiscreteSpace X
  · have h7 : ¬(DiscreteTopology X) := fun h ↦ @rule680 X _ h6 h
    have h8 : 3 ≤ Cardinal.mk X := Classical.byContradiction fun h ↦ h3 (@rule723 X _ h h7)
    have h9 : ¬(Subsingleton X) := fun h ↦ @rule59 X h8 h
    have h10 : ¬(IsEmpty X) := fun h ↦ h9 (@rule65 X h)
    have h11 : ContractibleSpace X := Classical.byContradiction fun h ↦ h (@rule720 X _ h0 h4 (not_isEmpty_iff.mp h10))
    have h12 : TopologyByExample.LocalHomotopy.WeakContractible (X) := Classical.byContradiction fun h ↦ h (@rule718 X _ h11)
    have h13 : QuasiSober X := Classical.byContradiction fun h ↦ @rule716 X _ h4 h h12
    have h14 : ¬(PreirreducibleSpace X) := fun h ↦ h2 (@rule707 X _ h13 h (not_isEmpty_iff.mp h10))
    have h15 : TopologyByExample.UltraconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule721 X _ h0 h1 h14)
    have h16 : ¬(CompactSpace X) := fun h ↦ h3 (@rule717 X _ h h15 (not_isEmpty_iff.mp h10))
    exact h16 (@rule724 X _ h15 h1)
  · by_cases h7 : 3 ≤ Cardinal.mk X
    · have h8 : ¬(Subsingleton X) := fun h ↦ @rule59 X h7 h
      have h9 : ¬(IsEmpty X) := fun h ↦ h8 (@rule65 X h)
      have h10 : ContractibleSpace X := Classical.byContradiction fun h ↦ h (@rule720 X _ h0 h4 (not_isEmpty_iff.mp h9))
      have h11 : TopologyByExample.LocalHomotopy.WeakContractible (X) := Classical.byContradiction fun h ↦ h (@rule718 X _ h10)
      have h12 : QuasiSober X := Classical.byContradiction fun h ↦ @rule716 X _ h4 h h11
      have h13 : ¬(PreirreducibleSpace X) := fun h ↦ h2 (@rule707 X _ h12 h (not_isEmpty_iff.mp h9))
      have h14 : ¬(TopologyByExample.DoorSpace X) := fun h ↦ h13 (@rule719 X _ h h5 h6)
      have h15 : ¬(DiscreteTopology X) := fun h ↦ h14 (@rule207 X _ h)
      have h16 : TopologyByExample.UltraconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule721 X _ h0 h1 h13)
      have h17 : ¬(CompactSpace X) := fun h ↦ h3 (@rule717 X _ h h16 (not_isEmpty_iff.mp h9))
      exact h17 (@rule724 X _ h16 h1)
    · have h8 : DiscreteTopology X := Classical.byContradiction fun h ↦ h3 (@rule723 X _ h7 h)
      have h9 : TopologyByExample.DoorSpace X := Classical.byContradiction fun h ↦ h (@rule207 X _ h8)
      have h10 : TopologyByExample.ScatteredSpace X := Classical.byContradiction fun h ↦ h (@rule209 X _ h8)
      have h11 : PreirreducibleSpace X := Classical.byContradiction fun h ↦ h (@rule719 X _ h9 h5 h6)
      have h12 : ¬(TopologyByExample.HasIsolatedPoint X) := fun h ↦ h2 (@rule710 X _ h11 h)
      exact @rule722 X _ h10 h12 h1
assert_standard_axioms T000602

-- separable-implies-density-at-most-c
private theorem rule725 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum :=
    TopologyByExample.SmallDensity.of_separable

/-- pi-Base T000603. -/
public theorem T000603 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) := @rule725 X _
assert_standard_axioms T000603

-- cardinality-at-most-c-implies-density-at-most-c
private theorem rule726 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum :=
    TopologyByExample.SmallDensity.of_card h1

/-- pi-Base T000604. -/
public theorem T000604 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X ≤ Cardinal.continuum) → (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) := @rule726 X _
assert_standard_axioms T000604

-- scattered-t0-implies-sober
private theorem rule727 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T0Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_scatteredSpace

/-- pi-Base T000605. -/
public theorem T000605 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.SoberSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.DoorSpace X := Classical.byContradiction fun h ↦ h (@rule681 X _ h0)
  have h3 : TopologyByExample.ScatteredSpace X := Classical.byContradiction fun h ↦ h (@rule208 X _ h0)
  have h4 : T0Space X := Classical.byContradiction fun h ↦ h (@rule206 X _ h2)
  exact h1 (@rule727 X _ h3 h4)
assert_standard_axioms T000605

-- almost-discrete-compact-implies-spectral
private theorem rule728 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [CompactSpace X] :
    SpectralSpace X :=
    TopologyByExample.AlmostDiscreteSpace.spectral

/-- pi-Base T000606. -/
public theorem T000606 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (CompactSpace X) → (SpectralSpace X) := @rule728 X _
assert_standard_axioms T000606

-- almost-discrete-t1-implies-strongly-kc
private theorem rule729 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [T1Space X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_almostDiscrete_t1

/-- pi-Base T000607. -/
public theorem T000607 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (T1Space X) → (TopologyByExample.StronglyKCSpace X) := @rule729 X _
assert_standard_axioms T000607

-- totally-disconnected-implies-sober
private theorem rule730 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.SizeTwoGapResolutions.soberSpace_of_totallyDisconnected

/-- pi-Base T000608. -/
public theorem T000608 (X : Type u) [TopologicalSpace X] :
    (TotallyDisconnectedSpace X) → (TopologyByExample.SoberSpace X) := @rule730 X _
assert_standard_axioms T000608

-- has-generic-point-t0-alexandrov-implies-has-isolated-point
private theorem rule731 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [T0Space X] [AlexandrovDiscrete X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.HasGenericPoint.isolated_of_t0_alexandrov

/-- pi-Base T000609. -/
public theorem T000609 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasGenericPoint X) → (T0Space X) → (AlexandrovDiscrete X) → (TopologyByExample.HasIsolatedPoint X) := @rule731 X _
assert_standard_axioms T000609

-- cech-complete-implies-tychonoff-space
private theorem rule732 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    TopologyByExample.tychonoff_of_cech

/-- pi-Base T000610. -/
public theorem T000610 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CechCompleteSpace X) → (CompletelyRegularSpace X ∧ T2Space X) := @rule732 X _
assert_standard_axioms T000610

/-- pi-Base T000611. -/
public theorem T000611 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EmbeddableInRealLine X) → (PreconnectedSpace X) → (¬(IsEmpty X)) → (ContractibleSpace X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  exact h3 (@rule308 X _ h1 h0 (not_isEmpty_iff.mp h2))
assert_standard_axioms T000611

-- alexandrov-lindelof-implies-markov-rothberger
private theorem rule733 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [LindelofSpace X] :
    TopologyByExample.CoverGames.Wins .point .one .current X :=
    TopologyByExample.CoverGames.markov_of_alexandrov_lindelof

/-- pi-Base T000612. -/
public theorem T000612 (X : Type u) [TopologicalSpace X] :
    (AlexandrovDiscrete X) → (LindelofSpace X) → (TopologyByExample.CoverGames.Wins .point .one .current X) := @rule733 X _
assert_standard_axioms T000612

-- has-focal-point-implies-markov-rothberger
private theorem rule734 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    TopologyByExample.CoverGames.Wins .point .one .current X :=
    TopologyByExample.HasFocalPoint.markovRothberger

/-- pi-Base T000613. -/
public theorem T000613 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasFocalPoint X) → (TopologyByExample.CoverGames.Wins .point .one .current X) := @rule734 X _
assert_standard_axioms T000613

-- pseudoradial-gdelta-points-implies-sequential
private theorem rule735 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Pseudo X] (h2 : ∀ x : X, IsGδ ({x} : Set X)) :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r5_1 _ _ inferInstance h2 hn)

/-- pi-Base T000614. -/
public theorem T000614 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialSpace X) → (∀ x : X, IsGδ ({x} : Set X)) → (FrechetUrysohnSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(TopologyByExample.CountablyTightSpace X) := fun h ↦ h2 (@rule281 X _ h0 h)
  have h4 : TopologyByExample.RadialMore.Pseudo X := Classical.byContradiction fun h ↦ h (@rule274 X _ h0)
  have h5 : SequentialSpace X := Classical.byContradiction fun h ↦ h (@rule735 X _ h4 h1)
  exact h3 (@rule253 X _ h5)
assert_standard_axioms T000614

-- developable-t0-implies-gdelta-diagonal
private theorem rule736 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] [T0Space X] :
    IsGδ (Set.diagonal X) :=
    TopologyByExample.Develop.diagonal

-- developable-t1-implies-semimetrizable
private theorem rule737 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] [T1Space X] :
    TopologyByExample.Develop.Semi X :=
    TopologyByExample.Develop.semi

/-- pi-Base T000615. -/
public theorem T000615 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Developable X) → (T0Space X) → (TopologyByExample.Develop.Semi X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : IsGδ (Set.diagonal X) := Classical.byContradiction fun h ↦ h (@rule736 X _ h0 h1)
  have h4 : ¬(T1Space X) := fun h ↦ h2 (@rule737 X _ h0 h)
  have h5 : ∀ x : X, IsGδ ({x} : Set X) := Classical.byContradiction fun h ↦ h (@rule85 X _ h3)
  exact h4 (@rule86 X _ h5)
assert_standard_axioms T000615

-- semimetrizable-implies-first-countable
private theorem rule738 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    FirstCountableTopology X :=
    TopologyByExample.Develop.semi_first

/-- pi-Base T000616. -/
public theorem T000616 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Semi X) → (FirstCountableTopology X) := @rule738 X _
assert_standard_axioms T000616

-- has-generic-point-implies-strongly-choquet
private theorem rule739 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.generic

/-- pi-Base T000617. -/
public theorem T000617 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasGenericPoint X) → (TopologyByExample.StronglyChoquetSpace X) := @rule739 X _
assert_standard_axioms T000617

-- ultraconnected-has-cut-point-implies-has-closed-point
private theorem rule740 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasCutPoint X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.HasCutPoint.closed_of_ultraconnected

/-- pi-Base T000618. -/
public theorem T000618 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.HasCutPoint X) → (TopologyByExample.HasClosedPoint X) := @rule740 X _
assert_standard_axioms T000618

-- hyperconnected-has-cut-point-implies-has-isolated-point
private theorem rule741 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasCutPoint X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.HasCutPoint.isolated_of_hyperconnected

/-- pi-Base T000619. -/
public theorem T000619 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (TopologyByExample.HasCutPoint X) → (TopologyByExample.HasIsolatedPoint X) := @rule741 X _
assert_standard_axioms T000619

/-- pi-Base T000620. -/
public theorem T000620 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (¬(TopologyByExample.HasCutPoint X)) := @rule548 X _
assert_standard_axioms T000620

-- acyclic-countable-sets-closed-implies-second-category
private theorem rule742 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] [TopologyByExample.CountableSetsClosed X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T410 _ _ inferInstance inferInstance hn)

-- arc-connected-countable-sets-closed-implies-indiscrete
private theorem rule743 (X : Type u) [TopologicalSpace X] [TopologyByExample.InjectivelyPathConnectedSpace X] [TopologyByExample.CountableSetsClosed X] :
    IndiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T237 _ _ inferInstance inferInstance hn)

-- basically-disconnected-k-omega-3-space-implies-totally-separated
private theorem rule744 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T057 _ _ inferInstance h2 hn)

-- c-space-implies-open-path-components
private theorem rule745 (X : Type u) [TopologicalSpace X] [TopologyByExample.CSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.SatM.openPathComponents_of_cSpace

-- hyperconnected-not-has-focal-point-has-closed-point-implies-not-pseudonormal
private theorem rule746 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] (h2 : ¬(TopologyByExample.HasFocalPoint X)) [TopologyByExample.HasClosedPoint X] :
    ¬(TopologyByExample.PseudonormalSpace X) :=
    TopologyByExample.PseudonormalSpace.not_of_hyperconnected h2

-- k-omega-1-space-totally-separated-implies-pseudonormal
private theorem rule747 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TotallySeparatedSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T769 _ _ h1 hn inferInstance)

-- open-path-components-totally-separated-implies-pseudoradial
private theorem rule748 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [TotallySeparatedSpace X] :
    TopologyByExample.RadialMore.Pseudo X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T541 _ _ h1 hn inferInstance)

-- pseudoradial-sequentially-discrete-implies-countable-sets-closed
private theorem rule749 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Pseudo X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CountableSetsClosed X :=
    TopologyByExample.countableSetsClosed_of_pseudo

-- subsingleton-implies-arc-connected
private theorem rule750 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    inferInstance

/-- pi-Base T000621. -/
public theorem T000621 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasClosedPoint X) → (¬(IsEmpty X)) := by
  intro h0 h1
  have h2 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) := Classical.byContradiction fun h ↦ h (@rule64 X _ h1)
  have h3 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule65 X h1)
  have h4 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule59 X h h3
  have h5 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h4 (@rule58 X h)
  have h6 : Finite X := Classical.byContradiction fun h ↦ h5 (@rule71 X h)
  have h7 : AlexandrovDiscrete X := Classical.byContradiction fun h ↦ h (@rule66 X _ h6)
  have h8 : TopologyByExample.BSpace X := Classical.byContradiction fun h ↦ h (@rule56 X _ h7)
  have h9 : TopologyByExample.CSpace X := Classical.byContradiction fun h ↦ h (@rule60 X _ h8)
  have h10 : TopologyByExample.BasicallyDisconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule693 X _ h9)
  have h11 : TopologyByExample.LocalHomotopy.OpenPathComponents (X) := Classical.byContradiction fun h ↦ h (@rule745 X _ h9)
  have h12 : TopologyByExample.AnticompactSpace X := Classical.byContradiction fun h ↦ h (@rule67 X _ h6)
  have h13 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule68 X _ h6)
  have h14 : TopologyByExample.CompactTests.KOmega false X := Classical.byContradiction fun h ↦ h (@rule62 X _ h13)
  have h15 : Countable X := Classical.byContradiction fun h ↦ h (@rule69 X h6)
  have h16 : TopologyByExample.LocalModels.Fixed true X := Classical.byContradiction fun h ↦ h (@rule74 X _ h2)
  have h17 : ¬(TopologyByExample.HasIsolatedPoint X) := fun h ↦ @rule75 X _ h2 h
  have h18 : TopologyByExample.LocalModels.Variable true X := Classical.byContradiction fun h ↦ h (@rule77 X _ h16)
  have h19 : TopologyByExample.LocallyMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule73 X _ h18)
  have h20 : TopologyByExample.LocallyHausdorffSpace X := Classical.byContradiction fun h ↦ h (@rule76 X _ h19)
  have h21 : TopologyByExample.CompactTests.KOneHausdorff X := Classical.byContradiction fun h ↦ h (@rule57 X _ h12 h20)
  have h22 : TopologyByExample.CompactTests.KOmega true X := Classical.byContradiction fun h ↦ h (@rule542 X _ h14 h21)
  have h23 : TotallySeparatedSpace X := Classical.byContradiction fun h ↦ h (@rule744 X _ h10 h22)
  have h24 : TopologyByExample.PseudonormalSpace X := Classical.byContradiction fun h ↦ h (@rule747 X _ h14 h23)
  have h25 : T1Space X := Classical.byContradiction fun h ↦ h (@rule235 X _ h20)
  have h26 : TopologyByExample.SequentiallyDiscreteSpace X := Classical.byContradiction fun h ↦ h (@rule412 X _ h12 h25)
  have h27 : ¬(¬ IsMeagre (Set.univ : Set X)) := fun h ↦ h17 (@rule63 X _ h15 h25 h)
  have h28 : TopologyByExample.RadialMore.Pseudo X := Classical.byContradiction fun h ↦ h (@rule748 X _ h11 h23)
  have h29 : TopologyByExample.CountableSetsClosed X := Classical.byContradiction fun h ↦ h (@rule749 X _ h28 h26)
  have h30 : ¬(TopologyByExample.AcyclicSpace X) := fun h ↦ h27 (@rule742 X _ h h29)
  have h31 : ¬(ContractibleSpace X) := fun h ↦ h30 (@rule694 X _ h)
  have h32 : ¬(TopologyByExample.HasFocalPoint X) := fun h ↦ h31 (@rule715 X _ h)
  have h33 : ¬(PreirreducibleSpace X) := fun h ↦ @rule746 X _ h h32 h0 h24
  have h34 : ¬(IndiscreteTopology X) := fun h ↦ h33 (@rule384 X _ h)
  have h35 : ¬(TopologyByExample.InjectivelyPathConnectedSpace X) := fun h ↦ h34 (@rule743 X _ h h29)
  exact h35 (@rule750 X _ h3)
assert_standard_axioms T000621

-- ultraconnected-shrinking-nonempty-implies-has-focal-point
private theorem rule751 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.ShrinkingSpace X] (h3 : ¬(IsEmpty X)) :
    TopologyByExample.HasFocalPoint X :=
    TopologyByExample.HasFocalPoint.of_ultraconnected_shrinking h3

/-- pi-Base T000622. -/
public theorem T000622 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.ShrinkingSpace X) → (¬(IsEmpty X)) → (TopologyByExample.HasFocalPoint X) := @rule751 X _
assert_standard_axioms T000622

-- cech-complete-implies-k1-space
private theorem rule752 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] :
    CompactlyCoherentSpace X :=
    TopologyByExample.CechCompleteSpace.coherent

/-- pi-Base T000623. -/
public theorem T000623 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CechCompleteSpace X) → (CompactlyCoherentSpace X) := @rule752 X _
assert_standard_axioms T000623

-- semimetrizable-implies-symmetrizable
private theorem rule753 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    TopologyByExample.Develop.Symmetrizable X :=
    TopologyByExample.Develop.symm

/-- pi-Base T000624. -/
public theorem T000624 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Semi X) → (TopologyByExample.Develop.Symmetrizable X) := @rule753 X _
assert_standard_axioms T000624

-- symmetrizable-implies-t1
private theorem rule754 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    T1Space X :=
    TopologyByExample.Develop.t1

/-- pi-Base T000625. -/
public theorem T000625 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Symmetrizable X) → (T1Space X) := @rule754 X _
assert_standard_axioms T000625

-- symmetrizable-implies-weakly-first-countable
private theorem rule755 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.RadialMore.Weak X :=
    TopologyByExample.RadialMore.weak_symm

/-- pi-Base T000626. -/
public theorem T000626 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Symmetrizable X) → (TopologyByExample.RadialMore.Weak X) := @rule755 X _
assert_standard_axioms T000626

-- symmetrizable-countable-extent-implies-hereditarily-lindelof
private theorem rule756 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    HereditarilyLindelofSpace X :=
    TopologyByExample.Develop.hereditary_of_symm_extent h2

/-- pi-Base T000627. -/
public theorem T000627 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Symmetrizable X) → (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (HereditarilyLindelofSpace X) := @rule756 X _
assert_standard_axioms T000627

-- frechet-urysohn-symmetrizable-t2-implies-semimetrizable
private theorem rule757 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] [TopologyByExample.Develop.Symmetrizable X] [T2Space X] :
    TopologyByExample.Develop.Semi X :=
    TopologyByExample.SatD.frechet_t2_symmetrizable_semi

-- sequential-unique-sequential-limits-implies-closed-retracts
private theorem rule758 (X : Type u) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.ClosedRetracts X :=
    TopologyByExample.sequential_us_closedRetracts

-- t1-weakly-first-countable-frechet-urysohn-unique-sequential-limits-implies-first-countable
private theorem rule759 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.RadialMore.Weak X] [FrechetUrysohnSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    FirstCountableTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r3_1 _ _ inferInstance inferInstance inferInstance inferInstance hn)

/-- pi-Base T000628. -/
public theorem T000628 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Symmetrizable X) → (FrechetUrysohnSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace X) → (TopologyByExample.Develop.Semi X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : SequentialSpace X := Classical.byContradiction fun h ↦ h (@rule252 X _ h1)
  have h5 : ¬(T2Space X) := fun h ↦ h3 (@rule757 X _ h1 h0 h)
  have h6 : ¬(FirstCountableTopology X) := fun h ↦ h5 (@rule301 X _ h h2)
  have h7 : TopologyByExample.ClosedRetracts X := Classical.byContradiction fun h ↦ h (@rule758 X _ h4 h2)
  have h8 : T1Space X := Classical.byContradiction fun h ↦ h (@rule42 X _ h7)
  have h9 : TopologyByExample.RadialMore.Weak X := Classical.byContradiction fun h ↦ h (@rule755 X _ h0)
  exact h6 (@rule759 X _ h8 h9 h1 h2)
assert_standard_axioms T000628

/-- pi-Base T000629. -/
public theorem T000629 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (TopologyByExample.MonotonicallyNormalSpace X) := @rule362 X _
assert_standard_axioms T000629

-- t1-nonempty-implies-has-closed-point
private theorem rule760 (X : Type u) [TopologicalSpace X] [T1Space X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.hasClosedPoint_of_t1Space

/-- pi-Base T000630. -/
public theorem T000630 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (¬(IsEmpty X)) → (TopologyByExample.HasClosedPoint X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule760 X _ h0 (not_isEmpty_iff.mp h1))
assert_standard_axioms T000630

-- has-cut-point-not-has-closed-point-implies-has-isolated-point
private theorem rule761 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] (h2 : ¬(TopologyByExample.HasClosedPoint X)) :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.HasCutPoint.hasIsolatedPoint h2

/-- pi-Base T000631. -/
public theorem T000631 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCutPoint X) → (¬(TopologyByExample.HasClosedPoint X)) → (TopologyByExample.HasIsolatedPoint X) := @rule761 X _
assert_standard_axioms T000631

-- ultraconnected-has-closed-point-implies-has-focal-point
private theorem rule762 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] :
    TopologyByExample.HasFocalPoint X :=
    TopologyByExample.HasFocalPoint.of_ultraconnected_closed

/-- pi-Base T000632. -/
public theorem T000632 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasFocalPoint X) := @rule762 X _
assert_standard_axioms T000632

-- homogeneous-has-closed-point-implies-t1
private theorem rule763 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasClosedPoint X] :
    T1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s7_1 _ _ inferInstance inferInstance hn)

/-- pi-Base T000633. -/
public theorem T000633 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HomogeneousSpace X) → (TopologyByExample.HasClosedPoint X) → (T1Space X) := @rule763 X _
assert_standard_axioms T000633

-- almost-discrete-implies-completely-normal
private theorem rule764 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.AlmostDiscreteSpace.completelyNormalSpace

-- coherent-totally-disconnected-implies-unique-sequential-limits
private theorem rule765 (X : Type u) [TopologicalSpace X] [TopologyByExample.CoherentSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.CoherentTotallyDisconnected.uniqueSequentialLimitsSpace

-- countable-t2-toronto-implies-discrete
private theorem rule766 (X : Type u) [TopologicalSpace X] [Countable X] [T2Space X] [TopologyByExample.TorontoSpace X] :
    DiscreteTopology X :=
    TopologyByExample.TorontoSpace.discrete_of_countable

-- door-implies-has-closed-point
private theorem rule767 (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.DoorSpace.hasClosedPoint

-- finite-implies-toronto
private theorem rule768 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.TorontoSpace.of_finite

-- locally-euclidean-half-space-ultraparacompact-implies-totally-disconnected
private theorem rule769 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) [TopologyByExample.UltraparacompactSpace X] :
    TotallyDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T515 _ _ h1 hn inferInstance)

/-- pi-Base T000634. -/
public theorem T000634 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.HasClosedPoint X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompletelyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule764 X _ h0)
  have h3 : TopologyByExample.DoorSpace X := Classical.byContradiction fun h ↦ h (@rule681 X _ h0)
  have h4 : ¬(DiscreteTopology X) := fun h ↦ @rule680 X _ h0 h
  have h5 : TopologyByExample.UltraparacompactSpace X := Classical.byContradiction fun h ↦ h (@rule682 X _ h0)
  have h6 : TopologyByExample.CoherentSpace X := Classical.byContradiction fun h ↦ h (@rule663 X _ h2)
  have h7 : IsEmpty X := Classical.byContradiction fun h ↦ h1 (@rule767 X _ h3 (not_isEmpty_iff.mp h))
  have h8 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) := Classical.byContradiction fun h ↦ h (@rule64 X _ h7)
  have h9 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule65 X h7)
  have h10 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule59 X h h9
  have h11 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h10 (@rule58 X h)
  have h12 : Finite X := Classical.byContradiction fun h ↦ h11 (@rule71 X h)
  have h13 : AlexandrovDiscrete X := Classical.byContradiction fun h ↦ h (@rule66 X _ h12)
  have h14 : FirstCountableTopology X := Classical.byContradiction fun h ↦ h (@rule374 X _ h13)
  have h15 : Countable X := Classical.byContradiction fun h ↦ h (@rule69 X h12)
  have h16 : TopologyByExample.TorontoSpace X := Classical.byContradiction fun h ↦ h (@rule768 X _ h12)
  have h17 : ¬(T2Space X) := fun h ↦ h4 (@rule766 X _ h15 h h16)
  have h18 : ¬(TopologyByExample.UniqueSequentialLimitsSpace X) := fun h ↦ h17 (@rule301 X _ h14 h)
  have h19 : ¬(TotallyDisconnectedSpace X) := fun h ↦ h18 (@rule765 X _ h6 h)
  have h20 : ¬(TopologyByExample.LocalModels.Variable true X) := fun h ↦ h19 (@rule769 X _ h h5)
  have h21 : TopologyByExample.LocalModels.Fixed true X := Classical.byContradiction fun h ↦ h (@rule74 X _ h8)
  exact h20 (@rule77 X _ h21)
assert_standard_axioms T000634

-- cut-point-space-implies-has-cut-point
private theorem rule770 (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    TopologyByExample.HasCutPoint X :=
    TopologyByExample.CutPointSpace.hasCutPoint

/-- pi-Base T000635. -/
public theorem T000635 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CutPointSpace X) → (TopologyByExample.HasCutPoint X) := @rule770 X _
assert_standard_axioms T000635

-- homogeneous-has-cut-point-implies-cut-point-space
private theorem rule771 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasCutPoint X] :
    TopologyByExample.CutPointSpace X :=
    TopologyByExample.HasCutPoint.cutPointSpace

/-- pi-Base T000636. -/
public theorem T000636 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCutPoint X) → (TopologyByExample.HomogeneousSpace X) → (TopologyByExample.CutPointSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule771 X _ h1 h0)
assert_standard_axioms T000636

-- cut-point-space-implies-t0
private theorem rule772 (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    T0Space X :=
    TopologyByExample.ForbiddenTriples.t0Space_of_cutPointSpace

/-- pi-Base T000637. -/
public theorem T000637 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CutPointSpace X) → (T0Space X) := @rule772 X _
assert_standard_axioms T000637

-- cut-point-space-implies-not-compact
private theorem rule773 (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    ¬(CompactSpace X) :=
    TopologyByExample.ForbiddenTriples.not_compact_of_cutPointSpace

/-- pi-Base T000638. -/
public theorem T000638 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CutPointSpace X) → (¬(CompactSpace X)) := @rule773 X _
assert_standard_axioms T000638

-- cut-point-space-implies-has-closed-point
private theorem rule774 (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.CutPointSpace.hasClosedPoint

/-- pi-Base T000639. -/
public theorem T000639 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CutPointSpace X) → (TopologyByExample.HasClosedPoint X) := @rule774 X _
assert_standard_axioms T000639

-- para-lindelof-weakly-lindelof-implies-lindelof
private theorem rule775 (X : Type u) [TopologicalSpace X] [TopologyByExample.ParaLindelofSpace X] [TopologyByExample.WeaklyLindelofSpace X] :
    LindelofSpace X :=
    TopologyByExample.Refinements.lindelof_of_para_weak

/-- pi-Base T000640. -/
public theorem T000640 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ParaLindelofSpace X) → (TopologyByExample.WeaklyLindelofSpace X) → (LindelofSpace X) := @rule775 X _
assert_standard_axioms T000640

-- locally-relatively-compact-t0-not-empty-space-property-implies-has-closed-point
private theorem rule776 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] [T0Space X] (h3 : ¬(IsEmpty X)) :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.hasClosedPoint_of_locallyRelativelyCompact h3

/-- pi-Base T000641. -/
public theorem T000641 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyRelativelyCompactSpace X) → (T0Space X) → (¬(IsEmpty X)) → (TopologyByExample.HasClosedPoint X) := @rule776 X _
assert_standard_axioms T000641

-- nonempty-cech-complete-rothberger-implies-has-isolated-point
private theorem rule777 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .one .sequence X) (h3 : ¬(IsEmpty X)) :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.CechCompleteSpace.isolated h2 h3

/-- pi-Base T000642. -/
public theorem T000642 (X : Type u) [TopologicalSpace X] :
    (¬(IsEmpty X)) → (TopologyByExample.CechCompleteSpace X) → (¬(TopologyByExample.HasIsolatedPoint X)) → (¬(TopologyByExample.CoverGames.Wins .point .one .sequence X)) := by
  intro h0 h1 h2 h3
  exact h2 (@rule777 X _ h1 h3 h0)
assert_standard_axioms T000642

-- t1-first-countable-almost-discrete-implies-completely-metrizable
private theorem rule778 (X : Type u) [TopologicalSpace X] [T1Space X] [FirstCountableTopology X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_almostDiscreteSpace

/-- pi-Base T000643. -/
public theorem T000643 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (FirstCountableTopology X) → (TopologyByExample.AlmostDiscreteSpace X) → (TopologicalSpace.IsCompletelyMetrizableSpace X) := @rule778 X _
assert_standard_axioms T000643

-- almost-discrete-implies-strongly-choquet
private theorem rule779 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.almost_discrete

/-- pi-Base T000644. -/
public theorem T000644 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.StronglyChoquetSpace X) := @rule779 X _
assert_standard_axioms T000644

-- cech-complete-implies-strongly-choquet
private theorem rule780 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.cech

/-- pi-Base T000645. -/
public theorem T000645 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CechCompleteSpace X) → (TopologyByExample.StronglyChoquetSpace X) := @rule780 X _
assert_standard_axioms T000645

-- hereditarily-connected-not-separable-implies-strongly-choquet
private theorem rule781 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] (h2 : ¬(TopologicalSpace.SeparableSpace X)) :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.chain h2

/-- pi-Base T000646. -/
public theorem T000646 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (¬(TopologicalSpace.SeparableSpace X)) → (TopologyByExample.StronglyChoquetSpace X) := @rule781 X _
assert_standard_axioms T000646

-- locally-finite-implies-strongly-choquet
private theorem rule782 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.locally_finite

/-- pi-Base T000647. -/
public theorem T000647 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyFiniteSpace X) → (TopologyByExample.StronglyChoquetSpace X) := @rule782 X _
assert_standard_axioms T000647

/-- pi-Base T000648. -/
public theorem T000648 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyCollectionwiseNormalSpace X) → (TopologyByExample.CollectionwiseNormalSpace X) := @rule128 X _
assert_standard_axioms T000648

/-- pi-Base T000649. -/
public theorem T000649 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DoorSpace X) → (¬(IsEmpty X)) → (TopologyByExample.HasClosedPoint X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule767 X _ h0 (not_isEmpty_iff.mp h1))
assert_standard_axioms T000649

/-- pi-Base T000650. -/
public theorem T000650 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (CompactSpace X) := @rule625 X _
assert_standard_axioms T000650

-- noetherian-implies-locally-connected
private theorem rule783 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.SizeTwoGapResolutions.locallyConnectedSpace_of_noetherian

/-- pi-Base T000651. -/
public theorem T000651 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (LocallyConnectedSpace X) := @rule783 X _
assert_standard_axioms T000651

/-- pi-Base T000652. -/
public theorem T000652 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (LocallyCompactSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(PrespectralSpace X) := fun h ↦ h1 (@rule621 X _ h)
  exact h2 (@rule626 X _ h0)
assert_standard_axioms T000652

-- paracompact-implies-para-lindelof
private theorem rule784 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    TopologyByExample.para_of_paracompact

/-- pi-Base T000653. -/
public theorem T000653 (X : Type u) [TopologicalSpace X] :
    (ParacompactSpace X) → (TopologyByExample.ParaLindelofSpace X) := @rule784 X _
assert_standard_axioms T000653

-- lindelof-implies-para-lindelof
private theorem rule785 (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    TopologyByExample.para_of_lindelof

/-- pi-Base T000654. -/
public theorem T000654 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (TopologyByExample.ParaLindelofSpace X) := @rule785 X _
assert_standard_axioms T000654

-- para-lindelof-implies-meta-lindelof
private theorem rule786 (X : Type u) [TopologicalSpace X] [TopologyByExample.ParaLindelofSpace X] :
    TopologyByExample.MetaLindelofSpace X :=
    TopologyByExample.meta_of_para

/-- pi-Base T000655. -/
public theorem T000655 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ParaLindelofSpace X) → (TopologyByExample.MetaLindelofSpace X) := @rule786 X _
assert_standard_axioms T000655

/-- pi-Base T000656. -/
public theorem T000656 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.StronglyCollectionwiseNormalSpace X) := @rule129 X _
assert_standard_axioms T000656

-- noetherian-implies-hereditarily-lindelof
private theorem rule787 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.SizeTwoGapResolutions.hereditarilyLindelofSpace_of_noetherian

/-- pi-Base T000657. -/
public theorem T000657 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (HereditarilyLindelofSpace X) := @rule787 X _
assert_standard_axioms T000657

-- compact-partition-topology-implies-finitely-many-open-sets
private theorem rule788 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.PartitionTopologySpace X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologyByExample.PartitionTopologySpace.finite_opens

/-- pi-Base T000658. -/
public theorem T000658 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (TopologyByExample.PartitionTopologySpace X) → (Finite (TopologicalSpace.Opens X)) := @rule788 X _
assert_standard_axioms T000658

-- noetherian-r1-implies-partition-topology
private theorem rule789 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [R1Space X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.PartitionTopologySpace.of_noetherian_r1

/-- pi-Base T000659. -/
public theorem T000659 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (R1Space X) → (TopologyByExample.PartitionTopologySpace X) := @rule789 X _
assert_standard_axioms T000659

-- noetherian-scattered-implies-finite
private theorem rule790 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.ScatteredSpace X] :
    Finite X :=
    TopologyByExample.NoetherianValues.finite_of_scattered

/-- pi-Base T000660. -/
public theorem T000660 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologicalSpace.NoetherianSpace X) → (Finite X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.ScatteredSpace X := Classical.byContradiction fun h ↦ h (@rule208 X _ h0)
  exact h2 (@rule790 X _ h1 h3)
assert_standard_axioms T000660

/-- pi-Base T000661. -/
public theorem T000661 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSpread X) → (NormalSpace X) → (TopologyByExample.CollectionwiseNormalSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule393 X _ h1 h0)
assert_standard_axioms T000661

-- countable-extent-normal-hausdorff-implies-collectionwise-normal
private theorem rule791 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (h2 : NormalSpace X ∧ T2Space X) :
    TopologyByExample.CollectionwiseNormalSpace X :=
    TopologyByExample.collectionwiseNormal_of_countableExtent h1 h2

/-- pi-Base T000662. -/
public theorem T000662 (X : Type u) [TopologicalSpace X] :
    (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (NormalSpace X ∧ T2Space X) → (TopologyByExample.CollectionwiseNormalSpace X) := @rule791 X _
assert_standard_axioms T000662

-- countable-spread-completely-normal-implies-hereditarily-collectionwise-normal
private theorem rule792 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] [CompletelyNormalSpace X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwiseNormal_of_countableSpread

/-- pi-Base T000663. -/
public theorem T000663 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSpread X) → (CompletelyNormalSpace X) → (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) := @rule792 X _
assert_standard_axioms T000663

-- monotonically-normal-implies-countably-paracompact
private theorem rule793 (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.MonotoneCover.countablyParacompact

/-- pi-Base T000664. -/
public theorem T000664 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.MonotonicallyNormalSpace X) → (TopologyByExample.CountablyParacompactSpace X) := @rule793 X _
assert_standard_axioms T000664

-- hereditarily-collectionwise-normal-implies-collectionwise-normal
private theorem rule794 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    TopologyByExample.collectionwise_of_hereditary

/-- pi-Base T000665. -/
public theorem T000665 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) → (TopologyByExample.CollectionwiseNormalSpace X) := @rule794 X _
assert_standard_axioms T000665

/-- pi-Base T000666. -/
public theorem T000666 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) → (CompletelyNormalSpace X) := @rule363 X _
assert_standard_axioms T000666

-- collectionwise-hausdorff-t1-implies-t2
private theorem rule795 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseHausdorffSpace X] [T1Space X] :
    T2Space X :=
    TopologyByExample.CollectionwiseHausdorffSpace.t2Space

-- collectionwise-normal-implies-collectionwise-hausdorff
private theorem rule796 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    TopologyByExample.collectionwiseHausdorff_of_collectionwise

-- monotonically-normal-implies-t1
private theorem rule797 (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    T1Space X :=
    TopologyByExample.t1_of_monotoneNormal

/-- pi-Base T000667. -/
public theorem T000667 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.MonotonicallyNormalSpace X) → (CompletelyNormalSpace X ∧ T2Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.HereditarilyCollectionwiseNormalSpace X := Classical.byContradiction fun h ↦ h (@rule364 X _ h0)
  have h3 : TopologyByExample.CollectionwiseNormalSpace X := Classical.byContradiction fun h ↦ h (@rule794 X _ h2)
  have h4 : TopologyByExample.CollectionwiseHausdorffSpace X := Classical.byContradiction fun h ↦ h (@rule796 X _ h3)
  have h5 : CompletelyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule363 X _ h2)
  have h6 : ¬(T2Space X) := fun h ↦ h1 (@rule164 X _ h5 h)
  have h7 : ¬(T1Space X) := fun h ↦ h6 (@rule795 X _ h4 h)
  exact h7 (@rule797 X _ h0)
assert_standard_axioms T000667

/-- pi-Base T000668. -/
public theorem T000668 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.MonotonicallyNormalSpace X) → (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) := @rule364 X _
assert_standard_axioms T000668

-- metrizable-implies-monotonically-normal
private theorem rule798 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    TopologyByExample.monotoneNormal_of_metrizable

/-- pi-Base T000669. -/
public theorem T000669 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace X) → (TopologyByExample.MonotonicallyNormalSpace X) := @rule798 X _
assert_standard_axioms T000669

-- countably-paracompact-hyperconnected-implies-countably-compact
private theorem rule799 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] [PreirreducibleSpace X] :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace

/-- pi-Base T000670. -/
public theorem T000670 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyParacompactSpace X) → (PreirreducibleSpace X) → (CountablyCompactSpace X) := @rule799 X _
assert_standard_axioms T000670

-- almost-discrete-not-semiregular-implies-extremally-disconnected
private theorem rule800 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ¬(TopologyByExample.SemiregularSpace X)) :
    ExtremallyDisconnected X :=
    TopologyByExample.extremallyDisconnected_of_almostDiscreteSpace_of_not_semiregularSpace h2

/-- pi-Base T000671. -/
public theorem T000671 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (¬(TopologyByExample.SemiregularSpace X)) → (ExtremallyDisconnected X) := @rule800 X _
assert_standard_axioms T000671

-- almost-discrete-not-semiregular-implies-locally-finite
private theorem rule801 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ¬(TopologyByExample.SemiregularSpace X)) :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.AlmostDiscreteSpace.locallyFinite_of_not_semiregular h2

/-- pi-Base T000672. -/
public theorem T000672 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (¬(TopologyByExample.SemiregularSpace X)) → (TopologyByExample.LocallyFiniteSpace X) := @rule801 X _
assert_standard_axioms T000672

-- basically-disconnected-implies-cozero-complemented
private theorem rule802 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.basicallyDisconnected_cozeroComplemented

/-- pi-Base T000673. -/
public theorem T000673 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.BasicallyDisconnectedSpace X) → (TopologyByExample.CozeroComplementedSpace X) := @rule802 X _
assert_standard_axioms T000673

-- almost-discrete-t1-implies-monotonically-normal
private theorem rule803 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [T1Space X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    TopologyByExample.AlmostDiscreteSpace.monotonicallyNormal

/-- pi-Base T000674. -/
public theorem T000674 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (T1Space X) → (TopologyByExample.MonotonicallyNormalSpace X) := @rule803 X _
assert_standard_axioms T000674

-- hereditarily-connected-compact-sober-cardinality-less-than-c-implies-spectral
private theorem rule804 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] [CompactSpace X] [TopologyByExample.SoberSpace X] (h4 : Cardinal.mk X < Cardinal.continuum) :
    SpectralSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.spectral_of_small h4

/-- pi-Base T000675. -/
public theorem T000675 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (CompactSpace X) → (TopologyByExample.SoberSpace X) → (Cardinal.mk X < Cardinal.continuum) → (SpectralSpace X) := @rule804 X _
assert_standard_axioms T000675

-- normal-connected-locally-arc-connected-implies-arc-connected
private theorem rule805 (X : Type u) [TopologicalSpace X] [NormalSpace X] [PreconnectedSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.injectivelyPathConnectedSpace_of_normal_preconnected_locally

/-- pi-Base T000676. -/
public theorem T000676 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasFocalPoint X) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace X) → (TopologyByExample.InjectivelyPathConnectedSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ContractibleSpace X := Classical.byContradiction fun h ↦ h (@rule715 X _ h0)
  have h4 : TopologyByExample.AcyclicSpace X := Classical.byContradiction fun h ↦ h (@rule694 X _ h3)
  have h5 : PreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule691 X _ h4)
  have h6 : TopologyByExample.UltraconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule711 X _ h0)
  have h7 : ¬(NormalSpace X) := fun h ↦ h2 (@rule805 X _ h h5 h1)
  exact h7 (@rule147 X _ h6)
assert_standard_axioms T000676

-- locally-finite-implies-sigma-locally-finite-network
private theorem rule806 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.LocallyFiniteSpace.network

/-- pi-Base T000677. -/
public theorem T000677 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyFiniteSpace X) → (TopologyByExample.SigmaLocallyFiniteNetwork X) := @rule806 X _
assert_standard_axioms T000677

-- anticompact-sigma-locally-finite-network-implies-sigma-locally-finite-k-network
private theorem rule807 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.of_anticompact

/-- pi-Base T000678. -/
public theorem T000678 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (TopologyByExample.SigmaLocallyFiniteNetwork X) → (TopologyByExample.SigmaLocallyFiniteKNetwork X) := @rule807 X _
assert_standard_axioms T000678

/-- pi-Base T000679. -/
public theorem T000679 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (¬(TopologyByExample.HasFocalPoint X)) → (TopologyByExample.HasClosedPoint X) → (¬(TopologyByExample.PseudonormalSpace X)) := @rule746 X _
assert_standard_axioms T000679

-- weakly-locally-compact-r1-implies-strongly-choquet
private theorem rule808 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [R1Space X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.weak

/-- pi-Base T000680. -/
public theorem T000680 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (R1Space X) → (TopologyByExample.StronglyChoquetSpace X) := @rule808 X _
assert_standard_axioms T000680

-- ultranormal-implies-normal
private theorem rule809 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    NormalSpace X :=
    TopologyByExample.normal_of_ultranormal

-- ultraparacompact-implies-ultranormal
private theorem rule810 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f7_1 _ _ inferInstance hn)

/-- pi-Base T000681. -/
public theorem T000681 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraparacompactSpace X) → (TopologyByExample.FullyT4Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.StronglyParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule425 X _ h0)
  have h3 : ParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule426 X _ h2)
  have h4 : ¬(NormalSpace X) := fun h ↦ h1 (@rule110 X _ h h3)
  have h5 : ¬(TopologyByExample.UltranormalSpace X) := fun h ↦ h4 (@rule809 X _ h)
  exact h5 (@rule810 X _ h0)
assert_standard_axioms T000681

-- noetherian-has-generic-point-t0-implies-fixed-point-property
private theorem rule811 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.HasGenericPoint X] [T0Space X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.fixedPoint_of_noetherian_generic

/-- pi-Base T000682. -/
public theorem T000682 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (TopologyByExample.HasGenericPoint X) → (T0Space X) → (TopologyByExample.FixedPointProperty X) := @rule811 X _
assert_standard_axioms T000682

-- pseudoradial-almost-discrete-implies-radial
private theorem rule812 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Pseudo X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.RadialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r5_3 _ _ inferInstance inferInstance hn)

/-- pi-Base T000683. -/
public theorem T000683 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (SequentialSpace X) → (FrechetUrysohnSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.CountablyTightSpace X := Classical.byContradiction fun h ↦ h (@rule253 X _ h1)
  have h4 : ¬(TopologyByExample.RadialSpace X) := fun h ↦ h2 (@rule281 X _ h h3)
  have h5 : ¬(TopologyByExample.RadialMore.Pseudo X) := fun h ↦ h4 (@rule812 X _ h h0)
  exact h5 (@rule276 X _ h1)
assert_standard_axioms T000683

-- locally-n-euclidean-connected-t2-implies-homogeneous
private theorem rule813 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [PreconnectedSpace X] [T2Space X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.LocalModels.homogeneous h1

/-- pi-Base T000684. -/
public theorem T000684 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Fixed false X) → (PreconnectedSpace X) → (T2Space X) → (TopologyByExample.HomogeneousSpace X) := @rule813 X _
assert_standard_axioms T000684

-- topological-manifold-compact-not-subsingleton-implies-not-contractible
private theorem rule814 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) [CompactSpace X] (h3 : ¬(Subsingleton X)) :
    ¬(ContractibleSpace X) :=
    TopologyByExample.LocalModels.Manifold.not_contractible h1 h3

/-- pi-Base T000685. -/
public theorem T000685 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Manifold false X) → (CompactSpace X) → (¬(Subsingleton X)) → (¬(ContractibleSpace X)) := @rule814 X _
assert_standard_axioms T000685

-- metacompact-collectionwise-normal-regular-implies-paracompact
private theorem rule815 (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] [TopologyByExample.CollectionwiseNormalSpace X] [RegularSpace X] :
    ParacompactSpace X :=
    TopologyByExample.Nagami.paracompact

/-- pi-Base T000686. -/
public theorem T000686 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.MetacompactSpace X) → (TopologyByExample.CollectionwiseNormalSpace X) → (RegularSpace X) → (ParacompactSpace X) := @rule815 X _
assert_standard_axioms T000686

-- noetherian-countable-k-network-implies-second-countable
private theorem rule816 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.CountableKNetwork X] :
    SecondCountableTopology X :=
    TopologyByExample.secondCountable_of_noetherian_network

/-- pi-Base T000687. -/
public theorem T000687 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (TopologyByExample.CountableKNetwork X) → (SecondCountableTopology X) := @rule816 X _
assert_standard_axioms T000687

-- homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact
private theorem rule817 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] (h2 : ¬(WeaklyLocallyCompactSpace X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
    TopologyByExample.homogeneous_not_weaklyLocallyCompact_nowhereLocallyCompact h2

-- sigma-compact-kc-nowhere-locally-compact-implies-first-category
private theorem rule818 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.KCSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(¬ IsMeagre (Set.univ : Set X)) :=
    not_not_intro TopologyByExample.meagre_of_sigmaCompact_kc_nowhere

/-- pi-Base T000688. -/
public theorem T000688 (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace X) → (TopologyByExample.HomogeneousSpace X) → (TopologyByExample.KCSpace X) → (¬ IsMeagre (Set.univ : Set X)) → (WeaklyLocallyCompactSpace X) := by
  intro h0 h1 h2 h3
  apply Classical.byContradiction
  intro h4
  have h5 : TopologyByExample.NowhereLocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule817 X _ h1 h4)
  exact @rule818 X _ h0 h2 h5 h3
assert_standard_axioms T000688

-- locally-countable-locally-pseudometrizable-locally-connected-implies-partition-topology
private theorem rule819 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] [LocallyConnectedSpace X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.partition_of_local_countable_pseudo

/-- pi-Base T000689. -/
public theorem T000689 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyCountableSpace X) → (TopologyByExample.LocallyPseudoMetrizableSpace X) → (LocallyConnectedSpace X) → (TopologyByExample.PartitionTopologySpace X) := @rule819 X _
assert_standard_axioms T000689

-- kc-space-hereditarily-lindelof-implies-strongly-kc
private theorem rule820 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] [HereditarilyLindelofSpace X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_kc_hereditarilyLindelof

/-- pi-Base T000690. -/
public theorem T000690 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.KCSpace X) → (HereditarilyLindelofSpace X) → (TopologyByExample.StronglyKCSpace X) := @rule820 X _
assert_standard_axioms T000690

-- t2-extremally-disconnected-p-space-below-measurable-implies-discrete
private theorem rule821 (X : Type u) [TopologicalSpace X] [T2Space X] [ExtremallyDisconnected X] [TopologyByExample.PSpace X] [TopologyByExample.BelowMeasurable X] :
    DiscreteTopology X :=
    TopologyByExample.PiReal4.extremal_discrete

/-- pi-Base T000691. -/
public theorem T000691 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (ExtremallyDisconnected X) → (TopologyByExample.PSpace X) → (TopologyByExample.BelowMeasurable X) → (DiscreteTopology X) := @rule821 X _
assert_standard_axioms T000691

-- connected-strongly-paracompact-implies-lindelof
private theorem rule822 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.StronglyParacompactSpace X] :
    LindelofSpace X :=
    TopologyByExample.SatM.lindelofSpace_of_preconnected_stronglyParacompact

/-- pi-Base T000692. -/
public theorem T000692 (X : Type u) [TopologicalSpace X] :
    (PreconnectedSpace X) → (TopologyByExample.StronglyParacompactSpace X) → (LindelofSpace X) := @rule822 X _
assert_standard_axioms T000692

-- extremally-disconnected-implies-basically-disconnected
private theorem rule823 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.extremallyDisconnected_basicallyDisconnected

/-- pi-Base T000693. -/
public theorem T000693 (X : Type u) [TopologicalSpace X] :
    (ExtremallyDisconnected X) → (TopologyByExample.BasicallyDisconnectedSpace X) := @rule823 X _
assert_standard_axioms T000693

-- f-space-perfectly-normal-implies-extremally-disconnected
private theorem rule824 (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] [PerfectlyNormalSpace X] :
    ExtremallyDisconnected X :=
    TopologyByExample.extremal_of_perfect_f

/-- pi-Base T000694. -/
public theorem T000694 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FSpace X) → (PerfectlyNormalSpace X) → (ExtremallyDisconnected X) := @rule824 X _
assert_standard_axioms T000694

-- p-space-implies-basically-disconnected
private theorem rule825 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.pSpace_basicallyDisconnected

/-- pi-Base T000695. -/
public theorem T000695 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PSpace X) → (TopologyByExample.BasicallyDisconnectedSpace X) := @rule825 X _
assert_standard_axioms T000695

-- strongly-connected-implies-basically-disconnected
private theorem rule826 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.stronglyConnected_basicallyDisconnected

/-- pi-Base T000696. -/
public theorem T000696 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyConnectedSpace X) → (TopologyByExample.BasicallyDisconnectedSpace X) := @rule826 X _
assert_standard_axioms T000696

-- basically-disconnected-implies-strongly-zero-dimensional
private theorem rule827 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f2_1 _ _ inferInstance hn)

/-- pi-Base T000697. -/
public theorem T000697 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.BasicallyDisconnectedSpace X) → (TopologyByExample.StronglyZeroDimensionalSpace X) := @rule827 X _
assert_standard_axioms T000697

-- weakly-locally-compact-para-lindelof-connected-implies-lindelof
private theorem rule828 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [TopologyByExample.ParaLindelofSpace X] [PreconnectedSpace X] :
    LindelofSpace X :=
    TopologyByExample.CompactHausdorff.lindelof_of_para_connected

/-- pi-Base T000698. -/
public theorem T000698 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (TopologyByExample.ParaLindelofSpace X) → (PreconnectedSpace X) → (LindelofSpace X) := @rule828 X _
assert_standard_axioms T000698

-- semimetrizable-implies-gdelta-space
private theorem rule829 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.SatD.semi_gdeltaSpace

/-- pi-Base T000699. -/
public theorem T000699 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Semi X) → (TopologyByExample.GDeltaSpace X) := @rule829 X _
assert_standard_axioms T000699

-- door-not-anticompact-implies-almost-discrete
private theorem rule830 (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] (h2 : ¬(TopologyByExample.AnticompactSpace X)) :
    TopologyByExample.AlmostDiscreteSpace X :=
    TopologyByExample.DoorSpace.almostDiscrete_of_not_anticompact h2

/-- pi-Base T000700. -/
public theorem T000700 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DoorSpace X) → (¬(TopologyByExample.AnticompactSpace X)) → (TopologyByExample.AlmostDiscreteSpace X) := @rule830 X _
assert_standard_axioms T000700

/-- pi-Base T000701. -/
public theorem T000701 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DoorSpace X) → (PreconnectedSpace X) → (¬(TopologyByExample.AlmostDiscreteSpace X)) → (PreirreducibleSpace X) := @rule719 X _
assert_standard_axioms T000701

-- biconnected-locally-arc-connected-implies-discrete
private theorem rule831 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.BiconnectedSpace.discreteTopology_of_locallyInjectivelyPathConnectedSpace

/-- pi-Base T000702. -/
public theorem T000702 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyInjectivelyPathConnectedSpace X) → (¬(DiscreteTopology X)) → (¬(TopologyByExample.BiconnectedSpace X)) := by
  intro h0 h1 h2
  exact h1 (@rule831 X _ h2 h0)
assert_standard_axioms T000702

-- embedded-arc-connected-implies-arc-connected
private theorem rule832 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.arc

/-- pi-Base T000703. -/
public theorem T000703 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArcConnectedSpace X) → (TopologyByExample.InjectivelyPathConnectedSpace X) := @rule832 X _
assert_standard_axioms T000703

-- locally-embedded-arc-connected-implies-locally-arc-connected
private theorem rule833 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.local_arc

/-- pi-Base T000704. -/
public theorem T000704 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyArcConnectedSpace X) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace X) := @rule833 X _
assert_standard_axioms T000704

-- embedded-arc-connected-implies-t1
private theorem rule834 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] :
    T1Space X :=
    TopologyByExample.EmbeddedArcs.t1

/-- pi-Base T000705. -/
public theorem T000705 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArcConnectedSpace X) → (T1Space X) := @rule834 X _
assert_standard_axioms T000705

-- locally-embedded-arc-connected-implies-t1
private theorem rule835 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    T1Space X :=
    TopologyByExample.EmbeddedArcs.local_t1

/-- pi-Base T000706. -/
public theorem T000706 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyArcConnectedSpace X) → (T1Space X) := @rule835 X _
assert_standard_axioms T000706

-- proximal-implies-collectionwise-normal
private theorem rule836 (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    TopologyByExample.ProximalSpace.collectionwise

/-- pi-Base T000707. -/
public theorem T000707 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ProximalSpace X) → (TopologyByExample.CollectionwiseNormalSpace X) := @rule836 X _
assert_standard_axioms T000707

-- proximal-implies-countably-paracompact
private theorem rule837 (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.ProximalSpace.countablyParacompact

/-- pi-Base T000708. -/
public theorem T000708 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ProximalSpace X) → (TopologyByExample.CountablyParacompactSpace X) := @rule837 X _
assert_standard_axioms T000708

-- unique-sequential-limits-path-connected-implies-arc-connected
private theorem rule838 (X : Type u) [TopologicalSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

/-- pi-Base T000709. -/
public theorem T000709 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace X) → (TopologyByExample.InjectivelyPathConnectedSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule838 X _ h1 h0)
assert_standard_axioms T000709

-- developable-implies-first-countable
private theorem rule839 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] :
    FirstCountableTopology X :=
    TopologyByExample.Develop.first

/-- pi-Base T000710. -/
public theorem T000710 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Developable X) → (FirstCountableTopology X) := @rule839 X _
assert_standard_axioms T000710

/-- pi-Base T000711. -/
public theorem T000711 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Developable X) → (R0Space X) := @rule91 X _
assert_standard_axioms T000711

/-- pi-Base T000712. -/
public theorem T000712 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.PseudoMetrizableSpace X) → (TopologyByExample.Develop.Developable X) := @rule96 X _
assert_standard_axioms T000712

-- countably-paracompact-sigma-locally-finite-base-implies-paracompact
private theorem rule840 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    ParacompactSpace X :=
    TopologyByExample.ParacompactSigmaLocallyFinite.paracompactSpace_of_sigmaLocallyFiniteBase

-- developable-implies-gdelta-space
private theorem rule841 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.Develop.gDelta

-- fully-t4-r0-implies-dieudonne-complete
private theorem rule842 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] [R0Space X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.SatC.dieudonneComplete_of_fullyT4_r0

/-- pi-Base T000713. -/
public theorem T000713 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CollectionwiseNormalSpace X) → (TopologyByExample.Develop.Developable X) → (TopologicalSpace.PseudoMetrizableSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.SigmaLocallyFiniteBase X := Classical.byContradiction fun h ↦ h (@rule391 X _ h0 h1)
  have h4 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule283 X _ h0)
  have h5 : TopologyByExample.GDeltaSpace X := Classical.byContradiction fun h ↦ h (@rule841 X _ h1)
  have h6 : R0Space X := Classical.byContradiction fun h ↦ h (@rule91 X _ h1)
  have h7 : TopologyByExample.CountablyMetacompactSpace X := Classical.byContradiction fun h ↦ h (@rule481 X _ h5)
  have h8 : TopologyByExample.CountablyParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule482 X _ h4 h7)
  have h9 : ParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule840 X _ h8 h3)
  have h10 : TopologyByExample.FullyT4Space X := Classical.byContradiction fun h ↦ h (@rule110 X _ h4 h9)
  have h11 : TopologyByExample.DieudonneCompleteSpace X := Classical.byContradiction fun h ↦ h (@rule842 X _ h10 h6)
  have h12 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule629 X _ h11)
  have h13 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule50 X _ h12)
  exact h2 (@rule27 X _ h13 h3)
assert_standard_axioms T000713

/-- pi-Base T000714. -/
public theorem T000714 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (TopologyByExample.Develop.Developable X) → (SecondCountableTopology X) := @rule641 X _
assert_standard_axioms T000714

-- moore-space-implies-developable
private theorem rule843 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Moore X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.developable

/-- pi-Base T000715. -/
public theorem T000715 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Moore X) → (TopologyByExample.Develop.Developable X) := @rule843 X _
assert_standard_axioms T000715

-- moore-space-implies-regular-hausdorff
private theorem rule844 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Moore X] :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Develop.regular

/-- pi-Base T000716. -/
public theorem T000716 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Moore X) → (RegularSpace X ∧ T2Space X) := @rule844 X _
assert_standard_axioms T000716

-- regular-hausdorff-developable-implies-moore-space
private theorem rule845 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.Develop.Developable X] :
    TopologyByExample.Develop.Moore X :=
    TopologyByExample.Develop.moore h1

/-- pi-Base T000717. -/
public theorem T000717 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Developable X) → (RegularSpace X ∧ T2Space X) → (TopologyByExample.Develop.Moore X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule845 X _ h1 h0)
assert_standard_axioms T000717

-- countable-t1-implies-gdelta-diagonal
private theorem rule846 (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] :
    IsGδ (Set.diagonal X) :=
    TopologyByExample.gdeltaDiagonal_of_countable

/-- pi-Base T000718. -/
public theorem T000718 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (T1Space X) → (IsGδ (Set.diagonal X)) := @rule846 X _
assert_standard_axioms T000718

/-- pi-Base T000719. -/
public theorem T000719 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Developable X) → (T0Space X) → (IsGδ (Set.diagonal X)) := @rule736 X _
assert_standard_axioms T000719

/-- pi-Base T000720. -/
public theorem T000720 (X : Type u) [TopologicalSpace X] :
    (IsGδ (Set.diagonal X)) → (∀ x : X, IsGδ ({x} : Set X)) := @rule85 X _
assert_standard_axioms T000720

-- linearly-orderable-gdelta-diagonal-implies-metrizable
private theorem rule847 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (h2 : IsGδ (Set.diagonal X)) :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.LocallyOrderableSpace.metricDiagonal h1 h2

/-- pi-Base T000721. -/
public theorem T000721 (X : Type u) [TopologicalSpace X] :
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (IsGδ (Set.diagonal X)) → (TopologicalSpace.MetrizableSpace X) := @rule847 X _
assert_standard_axioms T000721

-- biconnected-t2-locally-connected-implies-subsingleton
private theorem rule848 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [T2Space X] [LocallyConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.BiconnectedSpace.subsingleton_of_locallyConnectedSpace

/-- pi-Base T000722. -/
public theorem T000722 (X : Type u) [TopologicalSpace X] :
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (¬(Subsingleton X)) → (¬(TopologyByExample.BiconnectedSpace X)) := by
  intro h0 h1 h2
  have h3 : PreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule135 X _ h2)
  have h4 : LocallyConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule615 X _ h0 h3)
  have h5 : ¬(T2Space X) := fun h ↦ h1 (@rule848 X _ h2 h h4)
  have h6 : ¬(TopologyByExample.GeneralizedOrderedSpace X) := fun h ↦ h5 (@rule313 X _ h)
  exact h6 (@rule122 X _ h0)
assert_standard_axioms T000722

-- biconnected-unique-sequential-limits-implies-totally-path-disconnected
private theorem rule849 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_biconnectedSpace_of_uniqueSequentialLimitsSpace

/-- pi-Base T000723. -/
public theorem T000723 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.BiconnectedSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace X) → (TopologyByExample.TotallyPathDisconnectedSpace X) := @rule849 X _
assert_standard_axioms T000723

-- paracompact-t2-scattered-implies-ultranormal
private theorem rule850 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.ultra_of_scattered

/-- pi-Base T000724. -/
public theorem T000724 (X : Type u) [TopologicalSpace X] :
    (ParacompactSpace X) → (T2Space X) → (TopologyByExample.ScatteredSpace X) → (TopologyByExample.UltraparacompactSpace X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : TopologyByExample.UltranormalSpace X := Classical.byContradiction fun h ↦ h (@rule850 X _ h0 h1 h2)
  exact h3 (@rule633 X _ h0 h4)
assert_standard_axioms T000724

/-- pi-Base T000725. -/
public theorem T000725 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialMore.Pseudo X) → (∀ x : X, IsGδ ({x} : Set X)) → (SequentialSpace X) := @rule735 X _
assert_standard_axioms T000725

-- anticompact-markov-menger-implies-markov-k-menger
private theorem rule851 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    TopologyByExample.CoverGames.Wins .compact .fin .current X :=
    TopologyByExample.CoverGames.markovK_of_anticompact h2

/-- pi-Base T000726. -/
public theorem T000726 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (TopologyByExample.CoverGames.Wins .point .fin .current X) → (TopologyByExample.CoverGames.Wins .compact .fin .current X) := @rule851 X _
assert_standard_axioms T000726

-- markov-k-menger-implies-markov-menger
private theorem rule852 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    TopologyByExample.CoverGames.markovMenger_of_markovK h1

/-- pi-Base T000727. -/
public theorem T000727 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .fin .current X) → (TopologyByExample.CoverGames.Wins .point .fin .current X) := @rule852 X _
assert_standard_axioms T000727

-- subparacompact-implies-submetacompact
private theorem rule853 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubparacompactSpace X] :
    TopologyByExample.SubmetacompactSpace X :=
    TopologyByExample.submeta_of_subpara

/-- pi-Base T000728. -/
public theorem T000728 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SubparacompactSpace X) → (TopologyByExample.SubmetacompactSpace X) := @rule853 X _
assert_standard_axioms T000728

-- fully-t4-implies-subparacompact
private theorem rule854 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    TopologyByExample.SubparacompactSpace X :=
    TopologyByExample.Refinements.subpara_of_fully_t4

/-- pi-Base T000729. -/
public theorem T000729 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FullyT4Space X) → (TopologyByExample.SubparacompactSpace X) := @rule854 X _
assert_standard_axioms T000729

-- developable-implies-subparacompact
private theorem rule855 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] :
    TopologyByExample.SubparacompactSpace X :=
    TopologyByExample.Develop.subparacompact

/-- pi-Base T000730. -/
public theorem T000730 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Developable X) → (TopologyByExample.SubparacompactSpace X) := @rule855 X _
assert_standard_axioms T000730

-- countable-r0-implies-subparacompact
private theorem rule856 (X : Type u) [TopologicalSpace X] [Countable X] [R0Space X] :
    TopologyByExample.SubparacompactSpace X :=
    TopologyByExample.Refinements.subpara_of_countable_r0

/-- pi-Base T000731. -/
public theorem T000731 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (R0Space X) → (TopologyByExample.SubparacompactSpace X) := @rule856 X _
assert_standard_axioms T000731

-- alexandrov-connected-subparacompact-implies-ultraconnected
private theorem rule857 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [PreconnectedSpace X] [TopologyByExample.SubparacompactSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.Refinements.ultraconnected_of_alexandrov_subpara

/-- pi-Base T000732. -/
public theorem T000732 (X : Type u) [TopologicalSpace X] :
    (AlexandrovDiscrete X) → (PreconnectedSpace X) → (TopologyByExample.SubparacompactSpace X) → (TopologyByExample.UltraconnectedSpace X) := @rule857 X _
assert_standard_axioms T000732

-- alpha-1-implies-alpha-1-5
private theorem rule858 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .one X) :
    TopologyByExample.Alpha.Space .half X :=
    TopologyByExample.Alpha.one_half h1

/-- pi-Base T000733. -/
public theorem T000733 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Alpha.Space .one X) → (TopologyByExample.Alpha.Space .half X) := @rule858 X _
assert_standard_axioms T000733

-- alpha-1-5-implies-alpha-2
private theorem rule859 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .half X) :
    TopologyByExample.Alpha.Space .two X :=
    TopologyByExample.Alpha.half_two h1

/-- pi-Base T000734. -/
public theorem T000734 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Alpha.Space .half X) → (TopologyByExample.Alpha.Space .two X) := @rule859 X _
assert_standard_axioms T000734

-- alpha-2-implies-alpha-3
private theorem rule860 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .two X) :
    TopologyByExample.Alpha.Space .three X :=
    TopologyByExample.Alpha.two_three h1

/-- pi-Base T000735. -/
public theorem T000735 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Alpha.Space .two X) → (TopologyByExample.Alpha.Space .three X) := @rule860 X _
assert_standard_axioms T000735

-- alpha-3-implies-alpha-4
private theorem rule861 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .three X) :
    TopologyByExample.Alpha.Space .four X :=
    TopologyByExample.Alpha.three_four h1

/-- pi-Base T000736. -/
public theorem T000736 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Alpha.Space .three X) → (TopologyByExample.Alpha.Space .four X) := @rule861 X _
assert_standard_axioms T000736

-- completely-normal-hausdorff-admits-topological-group-structure-not-sequentially-discrete-implies-gdelta-diagonal
private theorem rule862 (X : Type u) [TopologicalSpace X] (h1 : CompletelyNormalSpace X ∧ T2Space X) [TopologyByExample.AdmitsTopologicalGroupStructure X] (h3 : ¬(TopologyByExample.SequentiallyDiscreteSpace X)) :
    IsGδ (Set.diagonal X) :=
    TopologyByExample.GroupDiagonal.diagonal h1 h3

/-- pi-Base T000737. -/
public theorem T000737 (X : Type u) [TopologicalSpace X] :
    (CompletelyNormalSpace X ∧ T2Space X) → (TopologyByExample.AdmitsTopologicalGroupStructure X) → (¬(TopologyByExample.SequentiallyDiscreteSpace X)) → (IsGδ (Set.diagonal X)) := @rule862 X _
assert_standard_axioms T000737

-- countably-compact-gdelta-diagonal-implies-compact
private theorem rule863 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] (h2 : IsGδ (Set.diagonal X)) :
    CompactSpace X :=
    TopologyByExample.SatG.compact_of_countablyCompact_gdelta_diagonal h2

/-- pi-Base T000738. -/
public theorem T000738 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (IsGδ (Set.diagonal X)) → (CompactSpace X) := @rule863 X _
assert_standard_axioms T000738

-- strongly-collectionwise-normal-gdelta-diagonal-implies-submetrizable
private theorem rule864 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyCollectionwiseNormalSpace X] (h2 : IsGδ (Set.diagonal X)) :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.DiagonalMetric.submetrizable h2

/-- pi-Base T000739. -/
public theorem T000739 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyCollectionwiseNormalSpace X) → (IsGδ (Set.diagonal X)) → (TopologyByExample.SubmetrizableSpace X) := @rule864 X _
assert_standard_axioms T000739

-- hereditarily-realcompact-implies-realcompact
private theorem rule865 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyRealcompactSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompact_of_hereditary

/-- pi-Base T000740. -/
public theorem T000740 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyRealcompactSpace X) → (TopologyByExample.RealcompactSpace X) := @rule865 X _
assert_standard_axioms T000740

-- gdelta-points-countable-spread-implies-cardinality-at-most-c
private theorem rule866 (X : Type u) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) [TopologyByExample.CountableSpread X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.PiBounds.spread h1

/-- pi-Base T000741. -/
public theorem T000741 (X : Type u) [TopologicalSpace X] :
    (∀ x : X, IsGδ ({x} : Set X)) → (TopologyByExample.CountableSpread X) → (Cardinal.mk X ≤ Cardinal.continuum) := @rule866 X _
assert_standard_axioms T000741

-- submetrizable-below-measurable-tychonoff-space-implies-hereditarily-realcompact
private theorem rule867 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [TopologyByExample.BelowMeasurable X] (h3 : CompletelyRegularSpace X ∧ T2Space X) :
    TopologyByExample.HereditarilyRealcompactSpace X :=
    TopologyByExample.PiReal4.submetric_real h3

/-- pi-Base T000742. -/
public theorem T000742 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SubmetrizableSpace X) → (TopologyByExample.BelowMeasurable X) → (CompletelyRegularSpace X ∧ T2Space X) → (TopologyByExample.HereditarilyRealcompactSpace X) := @rule867 X _
assert_standard_axioms T000742

-- hereditarily-paracompact-t2-below-measurable-implies-hereditarily-realcompact
private theorem rule868 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [T2Space X] [TopologyByExample.BelowMeasurable X] :
    TopologyByExample.HereditarilyRealcompactSpace X :=
    TopologyByExample.PiReal4.para_real

/-- pi-Base T000743. -/
public theorem T000743 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyParacompactSpace X) → (T2Space X) → (TopologyByExample.BelowMeasurable X) → (TopologyByExample.HereditarilyRealcompactSpace X) := @rule868 X _
assert_standard_axioms T000743

/-- pi-Base T000744. -/
public theorem T000744 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyParacompactSpace X) → (ParacompactSpace X) := @rule109 X _
assert_standard_axioms T000744

-- paracompact-perfectly-normal-implies-hereditarily-paracompact
private theorem rule869 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.hereditarilyParacompact_of_paracompact_perfectlyNormal

/-- pi-Base T000745. -/
public theorem T000745 (X : Type u) [TopologicalSpace X] :
    (ParacompactSpace X) → (PerfectlyNormalSpace X) → (TopologyByExample.HereditarilyParacompactSpace X) := @rule869 X _
assert_standard_axioms T000745

-- r1-hereditarily-paracompact-implies-hereditarily-collectionwise-normal
private theorem rule870 (X : Type u) [TopologicalSpace X] [R1Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwise_of_r1_hereditaryParacompact

/-- pi-Base T000746. -/
public theorem T000746 (X : Type u) [TopologicalSpace X] :
    (R1Space X) → (TopologyByExample.HereditarilyParacompactSpace X) → (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) := @rule870 X _
assert_standard_axioms T000746

-- noetherian-implies-hereditarily-paracompact
private theorem rule871 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.hereditarilyParacompactSpace_of_noetherianSpace

/-- pi-Base T000747. -/
public theorem T000747 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (TopologyByExample.HereditarilyParacompactSpace X) := @rule871 X _
assert_standard_axioms T000747

-- first-countable-implies-alpha-1
private theorem rule872 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.Alpha.firstCountable

/-- pi-Base T000748. -/
public theorem T000748 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (TopologyByExample.Alpha.Space .one X) := @rule872 X _
assert_standard_axioms T000748

-- has-generic-point-not-has-focal-point-implies-not-subparacompact
private theorem rule873 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] (h2 : ¬(TopologyByExample.HasFocalPoint X)) :
    ¬(TopologyByExample.SubparacompactSpace X) :=
    TopologyByExample.Refinements.not_subpara_of_generic_no_focal h2

/-- pi-Base T000749. -/
public theorem T000749 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasGenericPoint X) → (¬(TopologyByExample.HasFocalPoint X)) → (¬(TopologyByExample.SubparacompactSpace X)) := @rule873 X _
assert_standard_axioms T000749

-- linearly-orderable-implies-locally-orderable
private theorem rule874 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.LocallyOrderableSpace X :=
    TopologyByExample.LocallyOrderableSpace.of_orderable h1

/-- pi-Base T000750. -/
public theorem T000750 (X : Type u) [TopologicalSpace X] :
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace X) := @rule874 X _
assert_standard_axioms T000750

-- locally-orderable-implies-locally-hausdorff
private theorem rule875 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyOrderableSpace.locally_hausdorff

/-- pi-Base T000751. -/
public theorem T000751 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyOrderableSpace X) → (TopologyByExample.LocallyHausdorffSpace X) := @rule875 X _
assert_standard_axioms T000751

-- locally-orderable-regular-implies-tychonoff-space
private theorem rule876 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] [RegularSpace X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    TopologyByExample.LocallyOrderableSpace.tychonoff

/-- pi-Base T000752. -/
public theorem T000752 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyOrderableSpace X) → (RegularSpace X) → (CompletelyRegularSpace X ∧ T2Space X) := @rule876 X _
assert_standard_axioms T000752

-- locally-orderable-t2-paracompact-implies-completely-normal-hausdorff
private theorem rule877 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] [T2Space X] [ParacompactSpace X] :
    CompletelyNormalSpace X ∧ T2Space X :=
    TopologyByExample.LocallyOrderableSpace.completelyNormal

/-- pi-Base T000753. -/
public theorem T000753 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyOrderableSpace X) → (T2Space X) → (ParacompactSpace X) → (CompletelyNormalSpace X ∧ T2Space X) := @rule877 X _
assert_standard_axioms T000753

-- locally-orderable-locally-connected-implies-locally-compact
private theorem rule878 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] [LocallyConnectedSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.LocallyOrderableSpace.localCompact

/-- pi-Base T000754. -/
public theorem T000754 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyOrderableSpace X) → (LocallyConnectedSpace X) → (LocallyCompactSpace X) := @rule878 X _
assert_standard_axioms T000754

-- locally-orderable-regular-connected-implies-locally-connected
private theorem rule879 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] [RegularSpace X] [PreconnectedSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.LocallyOrderableSpace.connectedLocal

/-- pi-Base T000755. -/
public theorem T000755 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyOrderableSpace X) → (RegularSpace X) → (PreconnectedSpace X) → (LocallyConnectedSpace X) := @rule879 X _
assert_standard_axioms T000755

-- locally-orderable-gdelta-diagonal-implies-locally-metrizable
private theorem rule880 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] (h2 : IsGδ (Set.diagonal X)) :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocallyOrderableSpace.localMetricDiagonal h2

/-- pi-Base T000756. -/
public theorem T000756 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyOrderableSpace X) → (IsGδ (Set.diagonal X)) → (TopologyByExample.LocallyMetrizableSpace X) := @rule880 X _
assert_standard_axioms T000756

-- empty-space-property-implies-locally-one-euclidean
private theorem rule881 (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    TopologyByExample.LocalModels.Charts X ℝ :=
    TopologyByExample.LocalModels.empty_charts

/-- pi-Base T000757. -/
public theorem T000757 (X : Type u) [TopologicalSpace X] :
    (IsEmpty X) → (TopologyByExample.LocalModels.Charts X ℝ) := @rule881 X _
assert_standard_axioms T000757

-- compact-t2-countable-implies-ordinal-space
private theorem rule882 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Countable X] :
    TopologyByExample.OrdinalTopologySpace X :=
    TopologyByExample.OrdinalTopologySpace.countableCompact

/-- pi-Base T000758. -/
public theorem T000758 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (T2Space X) → (Countable X) → (TopologyByExample.OrdinalTopologySpace X) := @rule882 X _
assert_standard_axioms T000758

-- locally-one-euclidean-implies-locally-n-euclidean
private theorem rule883 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.real_fixed h1

/-- pi-Base T000759. -/
public theorem T000759 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Charts X ℝ) → (TopologyByExample.LocalModels.Fixed false X) := @rule883 X _
assert_standard_axioms T000759

-- locally-half-line-implies-locally-orderable
private theorem rule884 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    TopologyByExample.LocallyOrderableSpace X :=
    TopologyByExample.LocallyOrderableSpace.halfLine h1

/-- pi-Base T000760. -/
public theorem T000760 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) → (TopologyByExample.LocallyOrderableSpace X) := @rule884 X _
assert_standard_axioms T000760

-- locally-n-euclidean-has-cut-point-implies-locally-one-euclidean
private theorem rule885 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [TopologyByExample.HasCutPoint X] :
    TopologyByExample.LocalModels.Charts X ℝ :=
    TopologyByExample.LocalModels.cutOne h1

/-- pi-Base T000761. -/
public theorem T000761 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Fixed false X) → (TopologyByExample.HasCutPoint X) → (TopologyByExample.LocalModels.Charts X ℝ) := @rule885 X _
assert_standard_axioms T000761

/-- pi-Base T000762. -/
public theorem T000762 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) → (¬(TopologyByExample.HasIsolatedPoint X)) := @rule75 X _
assert_standard_axioms T000762

-- ultranormal-implies-strongly-zero-dimensional
private theorem rule886 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    TopologyByExample.strong_of_ultranormal

/-- pi-Base T000763. -/
public theorem T000763 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltranormalSpace X) → (TopologyByExample.StronglyZeroDimensionalSpace X) := @rule886 X _
assert_standard_axioms T000763

/-- pi-Base T000764. -/
public theorem T000764 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraparacompactSpace X) → (TopologyByExample.UltranormalSpace X) := @rule810 X _
assert_standard_axioms T000764

/-- pi-Base T000765. -/
public theorem T000765 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltranormalSpace X) → (NormalSpace X) := @rule809 X _
assert_standard_axioms T000765

-- normal-strongly-zero-dimensional-implies-ultranormal
private theorem rule887 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.ultra_of_normal_strong

/-- pi-Base T000766. -/
public theorem T000766 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X) → (TopologyByExample.StronglyZeroDimensionalSpace X) → (TopologyByExample.UltranormalSpace X) := @rule887 X _
assert_standard_axioms T000766

/-- pi-Base T000767. -/
public theorem T000767 (X : Type u) [TopologicalSpace X] :
    (ParacompactSpace X) → (TopologyByExample.UltranormalSpace X) → (TopologyByExample.UltraparacompactSpace X) := @rule633 X _
assert_standard_axioms T000767

-- functionally-hausdorff-strongly-zero-dimensional-implies-totally-separated
private theorem rule888 (X : Type u) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] :
    TotallySeparatedSpace X :=
    TopologyByExample.totallySeparated_of_functional_strong

/-- pi-Base T000768. -/
public theorem T000768 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FunctionallyHausdorffSpace X) → (TopologyByExample.StronglyZeroDimensionalSpace X) → (TotallySeparatedSpace X) := @rule888 X _
assert_standard_axioms T000768

-- connected-ultranormal-implies-ultraconnected
private theorem rule889 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnected_of_ultranormal

/-- pi-Base T000769. -/
public theorem T000769 (X : Type u) [TopologicalSpace X] :
    (PreconnectedSpace X) → (TopologyByExample.UltranormalSpace X) → (TopologyByExample.UltraconnectedSpace X) := @rule889 X _
assert_standard_axioms T000769

-- ultrametrizable-implies-metrizable
private theorem rule890 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltrametrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizable_of_ultrametrizable

/-- pi-Base T000770. -/
public theorem T000770 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltrametrizableSpace X) → (TopologicalSpace.MetrizableSpace X) := @rule890 X _
assert_standard_axioms T000770

-- ultrametrizable-implies-ultraparacompact
private theorem rule891 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltrametrizableSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.UltrametrizableSpace.ultraparacompact

/-- pi-Base T000771. -/
public theorem T000771 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltrametrizableSpace X) → (TopologyByExample.UltraparacompactSpace X) := @rule891 X _
assert_standard_axioms T000771

-- metrizable-ultraparacompact-implies-ultrametrizable
private theorem rule892 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.UltrametrizableSpace X :=
    TopologyByExample.ultrametrizable_of_ultraparacompact

/-- pi-Base T000772. -/
public theorem T000772 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace X) → (TopologyByExample.UltraparacompactSpace X) → (TopologyByExample.UltrametrizableSpace X) := @rule892 X _
assert_standard_axioms T000772

-- locally-countable-locally-metrizable-implies-locally-orderable
private theorem rule893 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyOrderableSpace X :=
    TopologyByExample.LocallyOrderableSpace.of_countable_metrizable

/-- pi-Base T000773. -/
public theorem T000773 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyMetrizableSpace X) → (TopologyByExample.LocallyCountableSpace X) → (TopologyByExample.LocallyOrderableSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule893 X _ h1 h0)
assert_standard_axioms T000773

-- locally-euclidean-implies-locally-euclidean-half-space
private theorem rule894 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable false X) :
    TopologyByExample.LocalModels.Variable true X :=
    TopologyByExample.LocalModels.Variable.withBoundary h1

/-- pi-Base T000774. -/
public theorem T000774 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Variable false X) → (TopologyByExample.LocalModels.Variable true X) := @rule894 X _
assert_standard_axioms T000774

-- locally-n-euclidean-implies-locally-n-euclidean-half-space
private theorem rule895 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.Fixed.withBoundary h1

/-- pi-Base T000775. -/
public theorem T000775 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Fixed false X) → (TopologyByExample.LocalModels.Fixed true X) := @rule895 X _
assert_standard_axioms T000775

/-- pi-Base T000776. -/
public theorem T000776 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Fixed true X) → (TopologyByExample.LocalModels.Variable true X) := @rule77 X _
assert_standard_axioms T000776

-- topological-manifold-implies-topological-manifold-with-boundary
private theorem rule896 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.LocalModels.Manifold true X :=
    TopologyByExample.LocalModels.Manifold.withBoundary h1

/-- pi-Base T000777. -/
public theorem T000777 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Manifold false X) → (TopologyByExample.LocalModels.Manifold true X) := @rule896 X _
assert_standard_axioms T000777

-- almost-discrete-implies-hereditarily-paracompact
private theorem rule897 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.SizeTwoGapResolutions.hereditarilyParacompactSpace_of_almostDiscrete

/-- pi-Base T000778. -/
public theorem T000778 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.HereditarilyParacompactSpace X) := @rule897 X _
assert_standard_axioms T000778

-- has-cofinite-topology-implies-t1
private theorem rule898 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    T1Space X :=
    TopologyByExample.HasCofiniteTopology.t1

/-- pi-Base T000779. -/
public theorem T000779 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (T1Space X) := @rule898 X _
assert_standard_axioms T000779

-- has-cofinite-topology-implies-homogeneous
private theorem rule899 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.HasCofiniteTopology.homogeneous

/-- pi-Base T000780. -/
public theorem T000780 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (TopologyByExample.HomogeneousSpace X) := @rule899 X _
assert_standard_axioms T000780

-- has-cofinite-topology-not-finite-implies-not-closed-retracts
private theorem rule900 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] (h2 : ¬(Finite X)) :
    ¬(TopologyByExample.ClosedRetracts X) :=
    TopologyByExample.HasCofiniteTopology.not_closed_retracts h2

/-- pi-Base T000781. -/
public theorem T000781 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (¬(Finite X)) → (¬(TopologyByExample.ClosedRetracts X)) := @rule900 X _
assert_standard_axioms T000781

/-- pi-Base T000782. -/
public theorem T000782 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (Finite X) → (TopologyByExample.HasCofiniteTopology X) := @rule272 X _
assert_standard_axioms T000782

-- has-cofinite-topology-not-finite-implies-hyperconnected
private theorem rule901 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] (h2 : ¬(Finite X)) :
    PreirreducibleSpace X :=
    TopologyByExample.HasCofiniteTopology.hyperconnected h2

/-- pi-Base T000783. -/
public theorem T000783 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (¬(Finite X)) → (PreirreducibleSpace X) := @rule901 X _
assert_standard_axioms T000783

-- not-has-nontrivial-convergent-sequence-implies-alpha-1
private theorem rule902 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.Alpha.of_no_sequence h1

-- sequentially-discrete-implies-not-has-nontrivial-convergent-sequence
private theorem rule903 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence

/-- pi-Base T000784. -/
public theorem T000784 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SequentiallyDiscreteSpace X) → (TopologyByExample.Alpha.Space .one X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.HasNontrivialConvergentSequence X := Classical.byContradiction fun h ↦ h1 (@rule902 X _ h)
  exact @rule903 X _ h0 h2
assert_standard_axioms T000784

-- anticompact-implies-no-injective-convergent-sequence
private theorem rule904 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.not_hasNontrivialConvergentSequence_of_anticompactSpace

/-- pi-Base T000785. -/
public theorem T000785 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (TopologyByExample.Alpha.Space .one X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X) := fun h ↦ @rule904 X _ h0 h
  exact h1 (@rule902 X _ h2)
assert_standard_axioms T000785

-- hereditarily-paracompact-hyperconnected-implies-noetherian
private theorem rule905 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [PreirreducibleSpace X] :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.noetherianSpace_of_hereditarilyParacompactSpace_of_preirreducibleSpace

/-- pi-Base T000786. -/
public theorem T000786 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyParacompactSpace X) → (PreirreducibleSpace X) → (TopologicalSpace.NoetherianSpace X) := @rule905 X _
assert_standard_axioms T000786

-- functionally-hausdorff-f-space-implies-sequentially-discrete
private theorem rule906 (X : Type u) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] [TopologyByExample.FSpace X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f1_1 _ _ inferInstance inferInstance hn)

/-- pi-Base T000787. -/
public theorem T000787 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FSpace X) → (TopologyByExample.FunctionallyHausdorffSpace X) → (TopologyByExample.SequentiallyDiscreteSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule906 X _ h1 h0)
assert_standard_axioms T000787

-- developable-implies-sigma-locally-finite-network
private theorem rule907 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.Develop.network

/-- pi-Base T000788. -/
public theorem T000788 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Developable X) → (TopologyByExample.SigmaLocallyFiniteNetwork X) := @rule907 X _
assert_standard_axioms T000788

-- not-has-closed-point-implies-limit-point-compact
private theorem rule908 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasClosedPoint X)) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_no_closed_point h1

/-- pi-Base T000789. -/
public theorem T000789 (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.HasClosedPoint X)) → (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := @rule908 X _
assert_standard_axioms T000789

-- locally-countable-t1-implies-gdelta-points
private theorem rule909 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_locallyCountable

/-- pi-Base T000790. -/
public theorem T000790 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyCountableSpace X) → (T1Space X) → (∀ x : X, IsGδ ({x} : Set X)) := @rule909 X _
assert_standard_axioms T000790

-- countably-compact-regular-gdelta-points-implies-first-countable
private theorem rule910 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [RegularSpace X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_countablyCompact_of_gdeltaPoints h3

/-- pi-Base T000791. -/
public theorem T000791 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (RegularSpace X ∧ T2Space X) → (∀ x : X, IsGδ ({x} : Set X)) → (FirstCountableTopology X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : ¬(RegularSpace X) := fun h ↦ h3 (@rule910 X _ h0 h h2)
  exact h4 (@rule44 X _ h1)
assert_standard_axioms T000791

-- countable-extent-t1-gdelta-space-implies-countable-spread
private theorem rule911 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) [T1Space X] [TopologyByExample.GDeltaSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.GDeltaSpace.countableSpread h1

/-- pi-Base T000792. -/
public theorem T000792 (X : Type u) [TopologicalSpace X] :
    (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (T1Space X) → (TopologyByExample.GDeltaSpace X) → (TopologyByExample.CountableSpread X) := @rule911 X _
assert_standard_axioms T000792

-- countable-sets-closed-implies-strongly-kc
private theorem rule912 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_countableSetsClosed

/-- pi-Base T000793. -/
public theorem T000793 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSetsClosed X) → (TopologyByExample.StronglyKCSpace X) := @rule912 X _
assert_standard_axioms T000793

-- locally-orderable-totally-disconnected-regular-implies-zero-dimensional
private theorem rule913 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] [TotallyDisconnectedSpace X] [RegularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.LocallyOrderableSpace.zeroDimensional

/-- pi-Base T000794. -/
public theorem T000794 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyOrderableSpace X) → (TotallyDisconnectedSpace X) → (RegularSpace X) → (ZeroDimensionalSpace X) := @rule913 X _
assert_standard_axioms T000794

-- has-cofinite-topology-implies-noetherian
private theorem rule914 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.HasCofiniteTopology.noetherian

/-- pi-Base T000795. -/
public theorem T000795 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (TopologicalSpace.NoetherianSpace X) := @rule914 X _
assert_standard_axioms T000795

-- homeomorphism-fixed-point-property-has-cofinite-topology-implies-not-nondegenerate
private theorem rule915 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] [TopologyByExample.HasCofiniteTopology X] :
    ¬(Nontrivial X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.s11_1 _ _ inferInstance inferInstance hn)

-- not-subsingleton-implies-nondegenerate
private theorem rule916 (X : Type u) (h1 : ¬(Subsingleton X)) :
    Nontrivial X :=
    not_subsingleton_iff_nontrivial.1 ‹¬ Subsingleton X›

/-- pi-Base T000796. -/
public theorem T000796 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (¬(Subsingleton X)) → (¬(TopologyByExample.FixedPointProperty X)) := by
  intro h0 h1 h2
  have h3 : TopologyByExample.HomeomorphismFixedPointProperty X := Classical.byContradiction fun h ↦ h (@rule540 X _ h2)
  have h4 : ¬(Nontrivial X) := fun h ↦ @rule915 X _ h3 h0 h
  exact h4 (@rule916 X h1)
assert_standard_axioms T000796

-- k3-space-has-cofinite-topology-implies-finite
private theorem rule917 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KThree X] [TopologyByExample.HasCofiniteTopology X] :
    Finite X :=
    TopologyByExample.CompactTests.finite_of_three_cofinite

/-- pi-Base T000797. -/
public theorem T000797 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (¬(Finite X)) → (¬(TopologyByExample.CompactTests.KThree X)) := by
  intro h0 h1 h2
  exact h1 (@rule917 X _ h2 h0)
assert_standard_axioms T000797

-- has-cofinite-topology-implies-w-space
private theorem rule918 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.WSpace.cofinite

/-- pi-Base T000798. -/
public theorem T000798 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (TopologyByExample.WSpace X) := @rule918 X _
assert_standard_axioms T000798

-- subparacompact-has-cofinite-topology-implies-countable
private theorem rule919 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] [TopologyByExample.SubparacompactSpace X] :
    Countable X :=
    TopologyByExample.NetworkPairs.countable_cofinite

/-- pi-Base T000799. -/
public theorem T000799 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (TopologyByExample.SubparacompactSpace X) → (Countable X) := @rule919 X _
assert_standard_axioms T000799

-- w-space-implies-alpha-1
private theorem rule920 (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.WSpace.alpha

/-- pi-Base T000800. -/
public theorem T000800 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (TopologyByExample.Alpha.Space .one X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.WSpace X := Classical.byContradiction fun h ↦ h (@rule918 X _ h0)
  exact h1 (@rule920 X _ h2)
assert_standard_axioms T000800

/-- pi-Base T000801. -/
public theorem T000801 (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology X) → (Countable X) → (R0Space X) → (TopologyByExample.Develop.Developable X) := @rule396 X _
assert_standard_axioms T000801

-- basically-disconnected-normal-hausdorff-implies-punctiform
private theorem rule921 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : NormalSpace X ∧ T2Space X) :
    TopologyByExample.PunctiformSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T632 _ _ inferInstance h2 hn)

-- compact-punctiform-implies-totally-disconnected
private theorem rule922 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.PunctiformSpace X] :
    TotallyDisconnectedSpace X :=
    TopologyByExample.compact_punctiform_totallyDisconnected

-- compact-t2-implies-normal
private theorem rule923 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance

-- stonean-implies-compact
private theorem rule924 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    CompactSpace X :=
    TopologyByExample.PropertyCombinations.Stonean.toCompact h1

-- stonean-implies-extremally-disconnected
private theorem rule925 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    ExtremallyDisconnected X :=
    TopologyByExample.PropertyCombinations.Stonean.toExtremallyDisconnected h1

-- stonean-implies-t2
private theorem rule926 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.Stonean.toT2 h1

/-- pi-Base T000802. -/
public theorem T000802 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) → (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule924 X _ h0)
  have h3 : ExtremallyDisconnected X := Classical.byContradiction fun h ↦ h (@rule925 X _ h0)
  have h4 : TopologyByExample.BasicallyDisconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule823 X _ h3)
  have h5 : T2Space X := Classical.byContradiction fun h ↦ h (@rule926 X _ h0)
  have h6 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule923 X _ h2 h5)
  have h7 : NormalSpace X ∧ T2Space X := Classical.byContradiction fun h ↦ h (@rule30 X _ h6 h5)
  have h8 : TopologyByExample.PunctiformSpace X := Classical.byContradiction fun h ↦ h (@rule921 X _ h4 h7)
  have h9 : TotallyDisconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule922 X _ h2 h8)
  exact h1 (@rule627 X _ h2 h5 h9)
assert_standard_axioms T000802

/-- pi-Base T000803. -/
public theorem T000803 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) → (ExtremallyDisconnected X) := @rule925 X _
assert_standard_axioms T000803

-- weakly-locally-compact-regular-countable-spread-implies-countable-tightness
private theorem rule927 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [RegularSpace X] [TopologyByExample.CountableSpread X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CountableSpread.tight

/-- pi-Base T000804. -/
public theorem T000804 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (RegularSpace X) → (TopologyByExample.CountableSpread X) → (TopologyByExample.CountablyTightSpace X) := @rule927 X _
assert_standard_axioms T000804

-- monotonically-normal-implies-shrinking
private theorem rule928 (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    TopologyByExample.ShrinkingSpace X :=
    TopologyByExample.MonotoneCover.shrinking

/-- pi-Base T000805. -/
public theorem T000805 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.MonotonicallyNormalSpace X) → (TopologyByExample.ShrinkingSpace X) := @rule928 X _
assert_standard_axioms T000805

-- compact-hereditarily-lindelof-implies-sequentially-compact
private theorem rule929 (X : Type u) [TopologicalSpace X] [CompactSpace X] [HereditarilyLindelofSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.SequenceLimits.compactHL

/-- pi-Base T000806. -/
public theorem T000806 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (HereditarilyLindelofSpace X) → (SeqCompactSpace X) := @rule929 X _
assert_standard_axioms T000806

-- ordinal-space-hereditarily-paracompact-implies-countable
private theorem rule930 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    Countable X :=
    TopologyByExample.OrdinalTopologySpace.countable_paracompact

/-- pi-Base T000807. -/
public theorem T000807 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.OrdinalTopologySpace X) → (TopologyByExample.HereditarilyParacompactSpace X) → (Countable X) := @rule930 X _
assert_standard_axioms T000807

-- locally-orderable-implies-alpha-1
private theorem rule931 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.LocallyOrderableSpace.alphaOne

/-- pi-Base T000808. -/
public theorem T000808 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyOrderableSpace X) → (TopologyByExample.Alpha.Space .one X) := @rule931 X _
assert_standard_axioms T000808

-- go-space-implies-alpha-1
private theorem rule932 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.GeneralizedOrderedSpace.alphaOne

/-- pi-Base T000809. -/
public theorem T000809 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (TopologyByExample.Alpha.Space .one X) := @rule932 X _
assert_standard_axioms T000809

-- ordinal-space-hereditarily-realcompact-implies-countable
private theorem rule933 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] [TopologyByExample.HereditarilyRealcompactSpace X] :
    Countable X :=
    TopologyByExample.OrdinalTopologySpace.countable_realcompact

/-- pi-Base T000810. -/
public theorem T000810 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.OrdinalTopologySpace X) → (TopologyByExample.HereditarilyRealcompactSpace X) → (Countable X) := @rule933 X _
assert_standard_axioms T000810

-- noetherian-biconnected-implies-finite
private theorem rule934 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.BiconnectedSpace X] :
    Finite X :=
    TopologyByExample.BiconnectedSpace.finite_of_noetherianSpace

/-- pi-Base T000811. -/
public theorem T000811 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (¬(Finite X)) → (¬(TopologyByExample.BiconnectedSpace X)) := by
  intro h0 h1 h2
  exact h1 (@rule934 X _ h0 h2)
assert_standard_axioms T000811

-- weakly-locally-compact-para-lindelof-regular-implies-strongly-paracompact
private theorem rule935 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [TopologyByExample.ParaLindelofSpace X] [RegularSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.CompactHausdorff.strong_of_para_regular

/-- pi-Base T000812. -/
public theorem T000812 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (TopologyByExample.ParaLindelofSpace X) → (RegularSpace X) → (TopologyByExample.StronglyParacompactSpace X) := @rule935 X _
assert_standard_axioms T000812

-- sequentially-discrete-scattered-implies-anticompact
private theorem rule936 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace

/-- pi-Base T000813. -/
public theorem T000813 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SequentiallyDiscreteSpace X) → (TopologyByExample.ScatteredSpace X) → (TopologyByExample.CompactTests.KOneHausdorff X) → (TopologyByExample.AnticompactSpace X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  exact h3 (@rule936 X _ h0 h1)
assert_standard_axioms T000813

-- indiscrete-implies-toronto
private theorem rule937 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.TorontoSpace.of_indiscrete

/-- pi-Base T000814. -/
public theorem T000814 (X : Type u) [TopologicalSpace X] :
    (IndiscreteTopology X) → (TopologyByExample.TorontoSpace X) := @rule937 X _
assert_standard_axioms T000814

-- toronto-not-finite-implies-not-has-cut-point
private theorem rule938 (X : Type u) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] (h2 : ¬(Finite X)) :
    ¬(TopologyByExample.HasCutPoint X) :=
    TopologyByExample.TorontoSpace.no_cut_point h2

/-- pi-Base T000815. -/
public theorem T000815 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TorontoSpace X) → (¬(Finite X)) → (¬(TopologyByExample.HasCutPoint X)) := @rule938 X _
assert_standard_axioms T000815

-- has-cofinite-topology-implies-toronto
private theorem rule939 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.HasCofiniteTopology.toronto

/-- pi-Base T000816. -/
public theorem T000816 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (TopologyByExample.TorontoSpace X) := @rule939 X _
assert_standard_axioms T000816

-- discrete-implies-toronto
private theorem rule940 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.TorontoSpace.of_discrete

/-- pi-Base T000817. -/
public theorem T000817 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (TopologyByExample.TorontoSpace X) := @rule940 X _
assert_standard_axioms T000817

/-- pi-Base T000818. -/
public theorem T000818 (X : Type u) [TopologicalSpace X] :
    (Finite X) → (TopologyByExample.TorontoSpace X) := @rule768 X _
assert_standard_axioms T000818

-- toronto-not-t1-not-finite-implies-hereditarily-connected
private theorem rule941 (X : Type u) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] (h2 : ¬(T1Space X)) (h3 : ¬(Finite X)) :
    TopologyByExample.HereditarilyConnectedSpace X :=
    TopologyByExample.TorontoSpace.hereditarilyConnected_of_not_t1 h2 h3

/-- pi-Base T000819. -/
public theorem T000819 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TorontoSpace X) → (¬(T1Space X)) → (¬(Finite X)) → (TopologyByExample.HereditarilyConnectedSpace X) := @rule941 X _
assert_standard_axioms T000819

-- regular-first-countable-sigma-locally-finite-k-network-implies-pseudometrizable
private theorem rule942 (X : Type u) [TopologicalSpace X] [RegularSpace X] [FirstCountableTopology X] [TopologyByExample.SigmaLocallyFiniteKNetwork X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.NetworkMetric.pseudo

/-- pi-Base T000820. -/
public theorem T000820 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (FirstCountableTopology X) → (TopologyByExample.SigmaLocallyFiniteKNetwork X) → (TopologicalSpace.PseudoMetrizableSpace X) := @rule942 X _
assert_standard_axioms T000820

-- ordinal-space-fully-t4-implies-sigma-compact
private theorem rule943 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] [TopologyByExample.FullyT4Space X] :
    SigmaCompactSpace X :=
    TopologyByExample.OrdinalTopologySpace.sigmaCompact

/-- pi-Base T000821. -/
public theorem T000821 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.OrdinalTopologySpace X) → (TopologyByExample.FullyT4Space X) → (SigmaCompactSpace X) := @rule943 X _
assert_standard_axioms T000821

-- go-space-implies-strongly-collectionwise-normal
private theorem rule944 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    TopologyByExample.LocallyOrderableSpace.strongCollectionwise

/-- pi-Base T000822. -/
public theorem T000822 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (TopologyByExample.StronglyCollectionwiseNormalSpace X) := @rule944 X _
assert_standard_axioms T000822

-- finitely-many-open-sets-t0-implies-finite
private theorem rule945 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) [T0Space X] :
    Finite X :=
    TopologyByExample.FiniteOpens.finite h1

/-- pi-Base T000823. -/
public theorem T000823 (X : Type u) [TopologicalSpace X] :
    (Finite (TopologicalSpace.Opens X)) → (T0Space X) → (Finite X) := @rule945 X _
assert_standard_axioms T000823

-- artinian-t1-implies-finite
private theorem rule946 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [T1Space X] :
    Finite X :=
    TopologyByExample.ArtinianSpace.finite

/-- pi-Base T000824. -/
public theorem T000824 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (T1Space X) → (Finite X) := @rule946 X _
assert_standard_axioms T000824

-- finitely-many-open-sets-implies-artinian
private theorem rule947 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    TopologyByExample.ArtinianSpace X :=
    TopologyByExample.FiniteOpens.artinian h1

/-- pi-Base T000825. -/
public theorem T000825 (X : Type u) [TopologicalSpace X] :
    (Finite (TopologicalSpace.Opens X)) → (TopologyByExample.ArtinianSpace X) := @rule947 X _
assert_standard_axioms T000825

-- artinian-implies-alexandrov
private theorem rule948 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.ArtinianSpace.alexandrov

/-- pi-Base T000826. -/
public theorem T000826 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (AlexandrovDiscrete X) := @rule948 X _
assert_standard_axioms T000826

-- artinian-almost-discrete-implies-finite
private theorem rule949 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    Finite X :=
    TopologyByExample.ArtinianSpace.finite_of_almostDiscrete

/-- pi-Base T000827. -/
public theorem T000827 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (TopologyByExample.AlmostDiscreteSpace X) → (Finite X) := @rule949 X _
assert_standard_axioms T000827

-- artinian-implies-limit-point-compact
private theorem rule950 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.ArtinianSpace.limitPointCompact

/-- pi-Base T000828. -/
public theorem T000828 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := @rule950 X _
assert_standard_axioms T000828

-- artinian-has-dispersion-point-implies-finite
private theorem rule951 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [TopologyByExample.HasDispersionPoint X] :
    Finite X :=
    TopologyByExample.ArtinianSpace.finite_of_dispersion

/-- pi-Base T000829. -/
public theorem T000829 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (TopologyByExample.HasDispersionPoint X) → (Finite X) := @rule951 X _
assert_standard_axioms T000829

-- artinian-partition-topology-implies-compact
private theorem rule952 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [TopologyByExample.PartitionTopologySpace X] :
    CompactSpace X :=
    TopologyByExample.PartitionTopologySpace.compact_of_artinian

/-- pi-Base T000830. -/
public theorem T000830 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (TopologyByExample.PartitionTopologySpace X) → (CompactSpace X) := @rule952 X _
assert_standard_axioms T000830

-- artinian-t0-implies-scattered
private theorem rule953 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [T0Space X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.ArtinianSpace.scattered

/-- pi-Base T000831. -/
public theorem T000831 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (T0Space X) → (TopologyByExample.ScatteredSpace X) := @rule953 X _
assert_standard_axioms T000831

-- artinian-implies-hereditarily-separable
private theorem rule954 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.ArtinianSpace.hereditarilySeparable

/-- pi-Base T000832. -/
public theorem T000832 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (TopologyByExample.HereditarilySeparableSpace X) := @rule954 X _
assert_standard_axioms T000832

-- closed-discrete-continuum-implies-not-countable-extent
private theorem rule955 (X : Type u) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.not_countableExtent_of_exists_closed_discrete_continuum_le h1

/-- pi-Base T000833. -/
public theorem T000833 (X : Type u) [TopologicalSpace X] :
    (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) := @rule955 X _
assert_standard_axioms T000833

-- cardinality-less-than-c-implies-not-closed-discrete-continuum
private theorem rule956 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    TopologyByExample.SizeTwoGapResolutions.not_closedDiscreteContinuum_of_cardinalityLessThanContinuum h1

/-- pi-Base T000834. -/
public theorem T000834 (X : Type u) [TopologicalSpace X] :
    (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (¬(Cardinal.mk X < Cardinal.continuum)) := by
  intro h0 h1
  exact @rule956 X _ h1 h0
assert_standard_axioms T000834

-- discrete-not-cardinality-less-than-c-implies-closed-discrete-continuum
private theorem rule957 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.closedDiscreteContinuum_of_large_discrete h2

/-- pi-Base T000835. -/
public theorem T000835 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (¬(Cardinal.mk X < Cardinal.continuum)) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) := @rule957 X _
assert_standard_axioms T000835

-- jones-lemma-implies-not-normal
private theorem rule958 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(NormalSpace X) :=
    TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le h2

/-- pi-Base T000836. -/
public theorem T000836 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (¬(NormalSpace X)) := @rule958 X _
assert_standard_axioms T000836

-- artinian-implies-quasi-sober
private theorem rule959 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    QuasiSober X :=
    TopologyByExample.ArtinianSpace.quasiSober

-- compact-t0-nonempty-implies-has-closed-point
private theorem rule960 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T0Space X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.hasClosedPoint_of_compactSpace_t0Space

-- contractible-implies-rationally-acyclic
private theorem rule961 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.RationallyAcyclicSpace X :=
    TopologyByExample.CWComplexes.contractible_rationallyAcyclic

-- cw-compact-rationally-acyclic-implies-fixed-point-property
private theorem rule962 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] [CompactSpace X] [TopologyByExample.RationallyAcyclicSpace X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.CWComplexes.cw_compact_rationallyAcyclic_fixedPointProperty

-- quasi-sober-implies-well-filtered
private theorem rule963 (X : Type u) [TopologicalSpace X] [QuasiSober X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.SatF.wellFilteredSpace_of_quasiSober

-- ultraconnected-closed-point-d-space-implies-fixed-point-property
private theorem rule964 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] [TopologyByExample.DSpace X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.SpecializationContractions.ultraconnected_closedPoint_fixedPoint

-- well-filtered-t0-implies-d-space
private theorem rule965 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.WellFilteredSpace X] :
    TopologyByExample.DSpace X :=
    TopologyByExample.dSpace_of_wellFilteredSpace

/-- pi-Base T000837. -/
public theorem T000837 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (TopologyByExample.HasFocalPoint X) → (T0Space X) → (TopologyByExample.FixedPointProperty X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : QuasiSober X := Classical.byContradiction fun h ↦ h (@rule959 X _ h0)
  have h5 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule714 X _ h1)
  have h6 : ContractibleSpace X := Classical.byContradiction fun h ↦ h (@rule715 X _ h1)
  have h7 : TopologyByExample.AcyclicSpace X := Classical.byContradiction fun h ↦ h (@rule694 X _ h6)
  have h8 : PreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule691 X _ h7)
  have h9 : TopologyByExample.RationallyAcyclicSpace X := Classical.byContradiction fun h ↦ h (@rule961 X _ h6)
  have h10 : ¬(TopologyByExample.CWComplexSpace X) := fun h ↦ h3 (@rule962 X _ h h5 h9)
  have h11 : ¬(DiscreteTopology X) := fun h ↦ h10 (@rule273 X _ h)
  have h12 : ¬(TotallyDisconnectedSpace X) := fun h ↦ h11 (@rule310 X _ h8 h)
  have h13 : TopologyByExample.UltraconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule711 X _ h1)
  have h14 : TopologyByExample.UltraparacompactSpace X := Classical.byContradiction fun h ↦ h (@rule712 X _ h1)
  have h15 : ¬(TopologyByExample.LocalModels.Variable true X) := fun h ↦ h12 (@rule769 X _ h h14)
  have h16 : ¬(TopologyByExample.LocalModels.Fixed true X) := fun h ↦ h15 (@rule77 X _ h)
  have h17 : ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) := fun h ↦ h16 (@rule74 X _ h)
  have h18 : ¬(IsEmpty X) := fun h ↦ h17 (@rule64 X _ h)
  have h19 : TopologyByExample.HasClosedPoint X := Classical.byContradiction fun h ↦ h (@rule960 X _ h5 h2 (not_isEmpty_iff.mp h18))
  have h20 : TopologyByExample.WellFilteredSpace X := Classical.byContradiction fun h ↦ h (@rule963 X _ h4)
  have h21 : ¬(TopologyByExample.DSpace X) := fun h ↦ h3 (@rule964 X _ h13 h19 h)
  exact h21 (@rule965 X _ h2 h20)
assert_standard_axioms T000837

-- jones-lemma-implies-not-countably-paracompact
private theorem rule966 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(TopologyByExample.CountablyParacompactSpace X) :=
    TopologyByExample.not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le h2

/-- pi-Base T000838. -/
public theorem T000838 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (¬(TopologyByExample.CountablyParacompactSpace X)) := @rule966 X _
assert_standard_axioms T000838

-- locally-orderable-implies-radial
private theorem rule967 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.LocallyOrderableSpace.radial

/-- pi-Base T000839. -/
public theorem T000839 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyOrderableSpace X) → (TopologyByExample.RadialSpace X) := @rule967 X _
assert_standard_axioms T000839

-- weakly-first-countable-implies-sequential
private theorem rule968 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Weak X] :
    SequentialSpace X :=
    TopologyByExample.RadialMore.sequential

/-- pi-Base T000840. -/
public theorem T000840 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialMore.Weak X) → (SequentialSpace X) := @rule968 X _
assert_standard_axioms T000840

-- toronto-closed-discrete-continuum-cardinality-c-implies-discrete
private theorem rule969 (X : Type u) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) (h3 : Cardinal.mk X = Cardinal.continuum) :
    DiscreteTopology X :=
    TopologyByExample.TorontoSpace.discrete_of_continuum h2 h3

/-- pi-Base T000841. -/
public theorem T000841 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TorontoSpace X) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (Cardinal.mk X = Cardinal.continuum) → (DiscreteTopology X) := @rule969 X _
assert_standard_axioms T000841

-- locally-euclidean-half-space-connected-implies-locally-n-euclidean-half-space
private theorem rule970 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) [PreconnectedSpace X] :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.fixedConnectedBoundary h1

/-- pi-Base T000842. -/
public theorem T000842 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Variable true X) → (PreconnectedSpace X) → (TopologyByExample.LocalModels.Fixed true X) := @rule970 X _
assert_standard_axioms T000842

-- toronto-not-countable-spread-cardinality-aleph-one-implies-discrete
private theorem rule971 (X : Type u) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] (h2 : ¬(TopologyByExample.CountableSpread X)) (h3 : Cardinal.mk X = Cardinal.aleph 1) :
    DiscreteTopology X :=
    TopologyByExample.TorontoSpace.discrete_of_uncountable_spread h2 h3

/-- pi-Base T000843. -/
public theorem T000843 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TorontoSpace X) → (¬(TopologyByExample.CountableSpread X)) → (Cardinal.mk X = Cardinal.aleph 1) → (DiscreteTopology X) := @rule971 X _
assert_standard_axioms T000843

-- toronto-almost-discrete-implies-finite
private theorem rule972 (X : Type u) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    Finite X :=
    TopologyByExample.TorontoSpace.finite_of_almostDiscrete

/-- pi-Base T000844. -/
public theorem T000844 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TorontoSpace X) → (TopologyByExample.AlmostDiscreteSpace X) → (Finite X) := @rule972 X _
assert_standard_axioms T000844

/-- pi-Base T000845. -/
public theorem T000845 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialMore.Weak X) → (FrechetUrysohnSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace X) → (FirstCountableTopology X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : SequentialSpace X := Classical.byContradiction fun h ↦ h (@rule252 X _ h1)
  have h5 : TopologyByExample.ClosedRetracts X := Classical.byContradiction fun h ↦ h (@rule758 X _ h4 h2)
  have h6 : T1Space X := Classical.byContradiction fun h ↦ h (@rule42 X _ h5)
  exact h3 (@rule759 X _ h6 h0 h1 h2)
assert_standard_axioms T000845

-- locally-orderable-locally-path-connected-not-has-isolated-point-implies-locally-half-line
private theorem rule973 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] [LocallyPathConnectedSpace X] (h3 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) :=
    TopologyByExample.LocallyOrderableSpace.pathHalfLine h3

/-- pi-Base T000846. -/
public theorem T000846 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyOrderableSpace X) → (LocallyPathConnectedSpace X) → (¬(TopologyByExample.HasIsolatedPoint X)) → (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) := @rule973 X _
assert_standard_axioms T000846

/-- pi-Base T000847. -/
public theorem T000847 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Variable true X) → (TopologyByExample.LocalHomotopy.LocalContractible (X)) := @rule141 X _
assert_standard_axioms T000847

-- alexandrov-implies-locally-contractible
private theorem rule974 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    TopologyByExample.LocalHomotopy.local_of_alexandrov

/-- pi-Base T000848. -/
public theorem T000848 (X : Type u) [TopologicalSpace X] :
    (AlexandrovDiscrete X) → (TopologyByExample.LocalHomotopy.LocalContractible (X)) := @rule974 X _
assert_standard_axioms T000848

-- totally-path-disconnected-implies-semilocally-simply-connected
private theorem rule975 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_disconnected

/-- pi-Base T000849. -/
public theorem T000849 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TotallyPathDisconnectedSpace X) → (TopologyByExample.LocalHomotopy.SemiSimple (X)) := @rule975 X _
assert_standard_axioms T000849

-- linearly-orderable-path-connected-implies-unique-path-class
private theorem rule976 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.PathPreconnectedSpace X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    TopologyByExample.LocallyOrderableSpace.unique h1

/-- pi-Base T000850. -/
public theorem T000850 (X : Type u) [TopologicalSpace X] :
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace X) → (IsEmpty X ∨ SimplyConnectedSpace X) := @rule976 X _
assert_standard_axioms T000850

-- locally-orderable-implies-semilocally-simply-connected
private theorem rule977 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocallyOrderableSpace.semi

/-- pi-Base T000851. -/
public theorem T000851 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyOrderableSpace X) → (TopologyByExample.LocalHomotopy.SemiSimple (X)) := @rule977 X _
assert_standard_axioms T000851

-- go-space-implies-semilocally-simply-connected
private theorem rule978 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocallyOrderableSpace.semiGO

/-- pi-Base T000852. -/
public theorem T000852 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (TopologyByExample.LocalHomotopy.SemiSimple (X)) := @rule978 X _
assert_standard_axioms T000852

-- locally-simply-connected-implies-weakly-locally-simply-connected
private theorem rule979 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalSimple (X)) :
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X) :=
    TopologyByExample.LocalHomotopy.weak_of_localSimple h1

/-- pi-Base T000853. -/
public theorem T000853 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.LocalSimple (X)) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := @rule979 X _
assert_standard_axioms T000853

-- locally-simply-connected-implies-lc-one
private theorem rule980 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalSimple (X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    TopologyByExample.LocalHomotopy.one_of_simple h1

/-- pi-Base T000854. -/
public theorem T000854 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.LocalSimple (X)) → (TopologyByExample.LocalHomotopy.LCOne (X)) := @rule980 X _
assert_standard_axioms T000854

-- weakly-locally-simply-connected-implies-semilocally-simply-connected
private theorem rule981 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_weak h1

/-- pi-Base T000855. -/
public theorem T000855 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) → (TopologyByExample.LocalHomotopy.SemiSimple (X)) := @rule981 X _
assert_standard_axioms T000855

-- lc-one-implies-semilocally-simply-connected
private theorem rule982 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_one h1

/-- pi-Base T000856. -/
public theorem T000856 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.LCOne (X)) → (TopologyByExample.LocalHomotopy.SemiSimple (X)) := @rule982 X _
assert_standard_axioms T000856

-- lc-one-implies-locally-path-connected
private theorem rule983 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) :
    LocallyPathConnectedSpace X :=
    TopologyByExample.LocalHomotopy.local_of_one h1

/-- pi-Base T000857. -/
public theorem T000857 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.LCOne (X)) → (LocallyPathConnectedSpace X) := @rule983 X _
assert_standard_axioms T000857

-- locally-contractible-implies-locally-simply-connected
private theorem rule984 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    TopologyByExample.LocalHomotopy.simple_of_local h1

-- nonempty-unique-path-class-implies-simply-connected
private theorem rule985 (X : Type u) [TopologicalSpace X] (h1 : IsEmpty X ∨ SimplyConnectedSpace X) (h2 : ¬(IsEmpty X)) :
    SimplyConnectedSpace X :=
    TopologyByExample.simplyConnectedSpace_of_uniquePathClass h1 h2

-- simply-connected-implies-weakly-locally-simply-connected
private theorem rule986 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X) :=
    TopologyByExample.LocalHomotopy.weak_of_simple

/-- pi-Base T000858. -/
public theorem T000858 (X : Type u) [TopologicalSpace X] :
    (IsEmpty X ∨ SimplyConnectedSpace X) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (X)) := fun h ↦ h1 (@rule979 X _ h)
  have h3 : ¬(TopologyByExample.LocalHomotopy.LocalContractible (X)) := fun h ↦ h2 (@rule984 X _ h)
  have h4 : ¬(TopologyByExample.LocalModels.Variable true X) := fun h ↦ h3 (@rule141 X _ h)
  have h5 : ¬(TopologyByExample.LocalModels.Fixed true X) := fun h ↦ h4 (@rule77 X _ h)
  have h6 : ¬(TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) := fun h ↦ h5 (@rule74 X _ h)
  have h7 : ¬(IsEmpty X) := fun h ↦ h6 (@rule64 X _ h)
  have h8 : SimplyConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule985 X _ h0 h7)
  exact h1 (@rule986 X _ h8)
assert_standard_axioms T000858

-- weakly-locally-simply-connected-implies-open-path-components
private theorem rule987 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.LocalHomotopy.paths_of_weak h1

/-- pi-Base T000859. -/
public theorem T000859 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) → (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := @rule987 X _
assert_standard_axioms T000859

-- path-connected-implies-open-path-components
private theorem rule988 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.LocalHomotopy.paths_of_connected

/-- pi-Base T000860. -/
public theorem T000860 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := @rule988 X _
assert_standard_axioms T000860

-- locally-path-connected-implies-open-path-components
private theorem rule989 (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.LocalHomotopy.paths_of_local

/-- pi-Base T000861. -/
public theorem T000861 (X : Type u) [TopologicalSpace X] :
    (LocallyPathConnectedSpace X) → (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := @rule989 X _
assert_standard_axioms T000861

-- open-path-components-implies-open-components
private theorem rule990 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.LocalHomotopy.components_of_paths h1

/-- pi-Base T000862. -/
public theorem T000862 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) → (TopologyByExample.LocalHomotopy.OpenComponents (X)) := @rule990 X _
assert_standard_axioms T000862

-- locally-connected-implies-open-components
private theorem rule991 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.LocalHomotopy.components_of_local

/-- pi-Base T000863. -/
public theorem T000863 (X : Type u) [TopologicalSpace X] :
    (LocallyConnectedSpace X) → (TopologyByExample.LocalHomotopy.OpenComponents (X)) := @rule991 X _
assert_standard_axioms T000863

-- connected-implies-open-components
private theorem rule992 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.LocalHomotopy.components_of_connected

/-- pi-Base T000864. -/
public theorem T000864 (X : Type u) [TopologicalSpace X] :
    (PreconnectedSpace X) → (TopologyByExample.LocalHomotopy.OpenComponents (X)) := @rule992 X _
assert_standard_axioms T000864

/-- pi-Base T000865. -/
public theorem T000865 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace X) → (TopologyByExample.SoberSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : T0Space X := Classical.byContradiction fun h ↦ h (@rule229 X _ h0)
  exact h1 (@rule727 X _ h0 h2)
assert_standard_axioms T000865

/-- pi-Base T000866. -/
public theorem T000866 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (QuasiSober X) := @rule959 X _
assert_standard_axioms T000866

-- locally-contractible-implies-weakly-locally-contractible
private theorem rule993 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    TopologyByExample.LocalHomotopy.WeakLocalContractible (X) :=
    TopologyByExample.LocalHomotopy.weak_of_local h1

/-- pi-Base T000867. -/
public theorem T000867 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.LocalContractible (X)) → (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := @rule993 X _
assert_standard_axioms T000867

/-- pi-Base T000868. -/
public theorem T000868 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.LocalContractible (X)) → (LocallyContractibleSpace (X)) := @rule140 X _
assert_standard_axioms T000868

/-- pi-Base T000869. -/
public theorem T000869 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.LocalContractible (X)) → (TopologyByExample.LocalHomotopy.LocalSimple (X)) := @rule984 X _
assert_standard_axioms T000869

-- weakly-locally-contractible-implies-weakly-locally-simply-connected
private theorem rule994 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X) :=
    TopologyByExample.LocalHomotopy.simple_of_weak h1

/-- pi-Base T000870. -/
public theorem T000870 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := @rule994 X _
assert_standard_axioms T000870

-- lc-implies-lc-one
private theorem rule995 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_3 _ _ h1 hn)

/-- pi-Base T000871. -/
public theorem T000871 (X : Type u) [TopologicalSpace X] :
    (LocallyContractibleSpace (X)) → (TopologyByExample.LocalHomotopy.LCOne (X)) := @rule995 X _
assert_standard_axioms T000871

-- contractible-implies-weakly-locally-contractible
private theorem rule996 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.LocalHomotopy.WeakLocalContractible (X) :=
    TopologyByExample.LocalHomotopy.weak_of_contractible

/-- pi-Base T000872. -/
public theorem T000872 (X : Type u) [TopologicalSpace X] :
    (ContractibleSpace X) → (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := @rule996 X _
assert_standard_axioms T000872

-- semilocally-contractible-implies-open-path-components
private theorem rule997 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_4 _ _ h1 hn)

/-- pi-Base T000873. -/
public theorem T000873 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.SemiContractible (X)) → (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := @rule997 X _
assert_standard_axioms T000873

-- semilocally-contractible-implies-semilocally-simply-connected
private theorem rule998 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semi_simple h1

/-- pi-Base T000874. -/
public theorem T000874 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.SemiContractible (X)) → (TopologyByExample.LocalHomotopy.SemiSimple (X)) := @rule998 X _
assert_standard_axioms T000874

-- weakly-locally-contractible-implies-semilocally-contractible
private theorem rule999 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.LocalHomotopy.SemiContractible (X) :=
    TopologyByExample.LocalHomotopy.semi_of_weak h1

/-- pi-Base T000875. -/
public theorem T000875 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) → (TopologyByExample.LocalHomotopy.SemiContractible (X)) := @rule999 X _
assert_standard_axioms T000875

-- lc-implies-semilocally-contractible
private theorem rule1000 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocalHomotopy.SemiContractible (X) :=
    TopologyByExample.LocalHomotopy.semi_of_lc h1

/-- pi-Base T000876. -/
public theorem T000876 (X : Type u) [TopologicalSpace X] :
    (LocallyContractibleSpace (X)) → (TopologyByExample.LocalHomotopy.SemiContractible (X)) := @rule1000 X _
assert_standard_axioms T000876

-- real-tvs-topology-implies-arc-connected
private theorem rule1001 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.InjectivelyPathConnectedSpace X :=
    TopologyByExample.injectivelyPathConnected_of_vector

/-- pi-Base T000877. -/
public theorem T000877 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RealVectorTopologySpace X) → (¬(Subsingleton X)) → (¬(Cardinal.mk X < Cardinal.continuum)) := by
  intro h0 h1 h2
  have h3 : ¬(TopologyByExample.InjectivelyPathConnectedSpace X) := fun h ↦ h1 (@rule132 X _ h h2)
  exact h3 (@rule1001 X _ h0)
assert_standard_axioms T000877

-- real-tvs-topology-implies-admits-topological-group-structure
private theorem rule1002 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.group_of_vector

/-- pi-Base T000878. -/
public theorem T000878 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RealVectorTopologySpace X) → (TopologyByExample.AdmitsTopologicalGroupStructure X) := @rule1002 X _
assert_standard_axioms T000878

-- real-tvs-topology-implies-contractible
private theorem rule1003 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    ContractibleSpace X :=
    TopologyByExample.contractible_of_vector

/-- pi-Base T000879. -/
public theorem T000879 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RealVectorTopologySpace X) → (ContractibleSpace X) := @rule1003 X _
assert_standard_axioms T000879

-- real-tvs-topology-implies-locally-contractible
private theorem rule1004 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    TopologyByExample.RealVectorTopologySpace.local_contractible

/-- pi-Base T000880. -/
public theorem T000880 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RealVectorTopologySpace X) → (TopologyByExample.LocalHomotopy.LocalContractible (X)) := @rule1004 X _
assert_standard_axioms T000880

-- not-cardinality-less-than-c-indiscrete-implies-real-tvs-topology
private theorem rule1005 (X : Type u) [TopologicalSpace X] (h1 : ¬(Cardinal.mk X < Cardinal.continuum)) [IndiscreteTopology X] :
    TopologyByExample.RealVectorTopologySpace X :=
    TopologyByExample.RealVectorTopologySpace.of_large h1

/-- pi-Base T000881. -/
public theorem T000881 (X : Type u) [TopologicalSpace X] :
    (¬(Cardinal.mk X < Cardinal.continuum)) → (IndiscreteTopology X) → (TopologyByExample.RealVectorTopologySpace X) := @rule1005 X _
assert_standard_axioms T000881

-- subsingleton-not-empty-space-property-implies-real-tvs-topology
private theorem rule1006 (X : Type u) [TopologicalSpace X] [Subsingleton X] (h2 : ¬(IsEmpty X)) :
    TopologyByExample.RealVectorTopologySpace X :=
    TopologyByExample.RealVectorTopologySpace.of_singleton h2

/-- pi-Base T000882. -/
public theorem T000882 (X : Type u) [TopologicalSpace X] :
    (Subsingleton X) → (¬(IsEmpty X)) → (TopologyByExample.RealVectorTopologySpace X) := @rule1006 X _
assert_standard_axioms T000882

-- cw-complex-implies-locally-path-connected
private theorem rule1007 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_locallyPathConnected

-- cw-complex-implies-perfectly-normal
private theorem rule1008 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.CWComplexes.cw_perfectlyNormal

-- cw-complex-implies-t2
private theorem rule1009 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    T2Space X :=
    TopologyByExample.CWComplexes.cw_t2

-- locally-arc-connected-t2-implies-locally-embedded-arc-connected
private theorem rule1010 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyInjectivelyPathConnectedSpace X] [T2Space X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.of_local_arc

/-- pi-Base T000883. -/
public theorem T000883 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CWComplexSpace X) → (PerfectlyNormalSpace X ∧ T1Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : LocallyPathConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule1007 X _ h0)
  have h3 : PerfectlyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule1008 X _ h0)
  have h4 : ¬(T1Space X) := fun h ↦ h1 (@rule214 X _ h3 h)
  have h5 : T2Space X := Classical.byContradiction fun h ↦ h (@rule1009 X _ h0)
  have h6 : TopologyByExample.LocallyInjectivelyPathConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule328 X _ h5 h2)
  have h7 : TopologyByExample.LocallyArcConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule1010 X _ h6 h5)
  exact h4 (@rule835 X _ h7)
assert_standard_axioms T000883

-- cw-complex-implies-locally-contractible
private theorem rule1011 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    TopologyByExample.CWComplexes.Local.localContractible

/-- pi-Base T000884. -/
public theorem T000884 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CWComplexSpace X) → (TopologyByExample.LocalHomotopy.LocalContractible (X)) := @rule1011 X _
assert_standard_axioms T000884

-- cw-complex-implies-paracompact
private theorem rule1012 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    ParacompactSpace X :=
    TopologyByExample.CWComplexes.cw_paracompact

/-- pi-Base T000885. -/
public theorem T000885 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CWComplexSpace X) → (ParacompactSpace X) := @rule1012 X _
assert_standard_axioms T000885

-- cw-complex-implies-sequential
private theorem rule1013 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    SequentialSpace X :=
    TopologyByExample.CWComplexes.cw_sequential

/-- pi-Base T000886. -/
public theorem T000886 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CWComplexSpace X) → (SequentialSpace X) := @rule1013 X _
assert_standard_axioms T000886

-- locally-one-euclidean-implies-locally-half-line
private theorem rule1014 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ)) :=
    TopologyByExample.LocalModels.charts_ray h1

/-- pi-Base T000887. -/
public theorem T000887 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Charts X ℝ) → (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) := @rule1014 X _
assert_standard_axioms T000887

/-- pi-Base T000888. -/
public theorem T000888 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) → (TopologyByExample.LocalModels.Fixed true X) := @rule74 X _
assert_standard_axioms T000888

/-- pi-Base T000889. -/
public theorem T000889 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (TopologyByExample.CWComplexSpace X) := @rule273 X _
assert_standard_axioms T000889

-- weakly-contractible-implies-unique-path-class
private theorem rule1015 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    TopologyByExample.LocalHomotopy.unique_paths h1

/-- pi-Base T000890. -/
public theorem T000890 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.WeakContractible (X)) → (IsEmpty X ∨ SimplyConnectedSpace X) := @rule1015 X _
assert_standard_axioms T000890

-- weakly-contractible-implies-not-empty-space-property
private theorem rule1016 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(IsEmpty X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.a12_2 _ _ h1 hn)

/-- pi-Base T000891. -/
public theorem T000891 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.WeakContractible (X)) → (¬(IsEmpty X)) := @rule1016 X _
assert_standard_axioms T000891

/-- pi-Base T000892. -/
public theorem T000892 (X : Type u) [TopologicalSpace X] :
    (ContractibleSpace X) → (TopologyByExample.LocalHomotopy.WeakContractible (X)) := @rule718 X _
assert_standard_axioms T000892

-- cw-complex-weakly-contractible-implies-contractible
private theorem rule1017 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ContractibleSpace X :=
    TopologyByExample.WeakCW.contractible h2

/-- pi-Base T000893. -/
public theorem T000893 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CWComplexSpace X) → (TopologyByExample.LocalHomotopy.WeakContractible (X)) → (ContractibleSpace X) := @rule1017 X _
assert_standard_axioms T000893

-- locally-countable-p-space-implies-alexandrov
private theorem rule1018 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [TopologyByExample.PSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.LocallyCountableSpace.alexandrovDiscrete

/-- pi-Base T000894. -/
public theorem T000894 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyCountableSpace X) → (TopologyByExample.PSpace X) → (AlexandrovDiscrete X) := @rule1018 X _
assert_standard_axioms T000894

-- well-based-implies-alpha-1
private theorem rule1019 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.WellBased X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.RadialMore.WellBased.alphaOne

/-- pi-Base T000895. -/
public theorem T000895 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialMore.WellBased X) → (TopologyByExample.Alpha.Space .one X) := @rule1019 X _
assert_standard_axioms T000895

-- p-space-implies-alpha-1
private theorem rule1020 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.PSpace.alphaOne

/-- pi-Base T000896. -/
public theorem T000896 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PSpace X) → (TopologyByExample.Alpha.Space .one X) := @rule1020 X _
assert_standard_axioms T000896

/-- pi-Base T000897. -/
public theorem T000897 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WSpace X) → (TopologyByExample.Alpha.Space .one X) := @rule920 X _
assert_standard_axioms T000897

-- toronto-not-hyperconnected-not-finite-implies-has-isolated-point
private theorem rule1021 (X : Type u) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] (h2 : ¬(PreirreducibleSpace X)) (h3 : ¬(Finite X)) :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.TorontoSpace.isolated_of_not_hyperconnected h2 h3

/-- pi-Base T000898. -/
public theorem T000898 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TorontoSpace X) → (¬(PreirreducibleSpace X)) → (¬(Finite X)) → (TopologyByExample.HasIsolatedPoint X) := @rule1021 X _
assert_standard_axioms T000898

-- countable-pi-weight-implies-countable-pi-character
private theorem rule1022 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.CountablePiWeight.character

/-- pi-Base T000899. -/
public theorem T000899 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablePiWeight X) → (TopologyByExample.CountablePiCharacter X) := @rule1022 X _
assert_standard_axioms T000899

-- countable-pi-weight-implies-separable
private theorem rule1023 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CountablePiWeight.separable

/-- pi-Base T000900. -/
public theorem T000900 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablePiWeight X) → (TopologicalSpace.SeparableSpace X) := @rule1023 X _
assert_standard_axioms T000900

-- first-countable-implies-countable-pi-character
private theorem rule1024 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.CountablePiCharacter.of_first

/-- pi-Base T000901. -/
public theorem T000901 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (TopologyByExample.CountablePiCharacter X) := @rule1024 X _
assert_standard_axioms T000901

-- separable-countable-pi-character-implies-countable-pi-weight
private theorem rule1025 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountablePiCharacter X] :
    TopologyByExample.CountablePiWeight X :=
    TopologyByExample.Cardinals.countablePiWeight_of_separable

/-- pi-Base T000902. -/
public theorem T000902 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablePiCharacter X) → (TopologicalSpace.SeparableSpace X) → (TopologyByExample.CountablePiWeight X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule1025 X _ h1 h0)
assert_standard_axioms T000902

-- regular-countable-chain-condition-gdelta-points-countable-pi-character-implies-cardinality-at-most-c
private theorem rule1026 (X : Type u) [TopologicalSpace X] [RegularSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (h3 : ∀ x : X, IsGδ ({x} : Set X)) [TopologyByExample.CountablePiCharacter X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.PiBounds.piCharacter h2 h3

/-- pi-Base T000903. -/
public theorem T000903 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ x : X, IsGδ ({x} : Set X)) → (TopologyByExample.CountablePiCharacter X) → (Cardinal.mk X ≤ Cardinal.continuum) := @rule1026 X _
assert_standard_axioms T000903

-- group-countable-pi-character-implies-first-countable
private theorem rule1027 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.CountablePiCharacter X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_group_piCharacter

/-- pi-Base T000904. -/
public theorem T000904 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) → (TopologyByExample.CountablePiCharacter X) → (FirstCountableTopology X) := @rule1027 X _
assert_standard_axioms T000904

-- r1-compact-countable-tightness-implies-countable-pi-character
private theorem rule1028 (X : Type u) [TopologicalSpace X] [R1Space X] [CompactSpace X] [TopologyByExample.CountablyTightSpace X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.pi_of_compact_r1

/-- pi-Base T000905. -/
public theorem T000905 (X : Type u) [TopologicalSpace X] :
    (R1Space X) → (CompactSpace X) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablePiCharacter X) := @rule1028 X _
assert_standard_axioms T000905

-- collectionwise-normal-t1-developable-implies-metrizable
private theorem rule1029 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] [T1Space X] [TopologyByExample.Develop.Developable X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizable_of_collectionwise_developable

-- regular-t2-sigma-locally-finite-network-implies-gdelta-diagonal
private theorem rule1030 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    IsGδ (Set.diagonal X) :=
    TopologyByExample.NetworkPairs.diagonal

/-- pi-Base T000906. -/
public theorem T000906 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) → (FirstCountableTopology X) → (TopologicalSpace.MetrizableSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : RegularSpace X ∧ T2Space X := Classical.byContradiction fun h ↦ h (@rule337 X _ h0)
  have h4 : TopologyByExample.SigmaLocallyFiniteKNetwork X := Classical.byContradiction fun h ↦ h (@rule250 X _ h0)
  have h5 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule44 X _ h3)
  have h6 : TopologicalSpace.PseudoMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule942 X _ h5 h1 h4)
  have h7 : TopologyByExample.Develop.Developable X := Classical.byContradiction fun h ↦ h (@rule96 X _ h6)
  have h8 : TopologyByExample.SigmaLocallyFiniteNetwork X := Classical.byContradiction fun h ↦ h (@rule907 X _ h7)
  have h9 : TopologyByExample.ProximalSpace X := Classical.byContradiction fun h ↦ h (@rule245 X _ h6)
  have h10 : TopologyByExample.CollectionwiseNormalSpace X := Classical.byContradiction fun h ↦ h (@rule836 X _ h9)
  have h11 : ¬(T1Space X) := fun h ↦ h2 (@rule1029 X _ h10 h h7)
  have h12 : ¬(∀ x : X, IsGδ ({x} : Set X)) := fun h ↦ h11 (@rule86 X _ h)
  have h13 : ¬(IsGδ (Set.diagonal X)) := fun h ↦ h12 (@rule85 X _ h)
  have h14 : T2Space X := Classical.byContradiction fun h ↦ h (@rule45 X _ h3)
  exact h13 (@rule1030 X _ h5 h14 h8)
assert_standard_axioms T000906

-- ordinal-space-toronto-implies-discrete
private theorem rule1031 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] [TopologyByExample.TorontoSpace X] :
    DiscreteTopology X :=
    TopologyByExample.TorontoSpace.discrete_of_ordinal

/-- pi-Base T000907. -/
public theorem T000907 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.OrdinalTopologySpace X) → (TopologyByExample.TorontoSpace X) → (DiscreteTopology X) := @rule1031 X _
assert_standard_axioms T000907

-- almost-discrete-countable-chain-condition-implies-countable
private theorem rule1032 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Countable X :=
    TopologyByExample.AlmostDiscreteSpace.countable h2

/-- pi-Base T000908. -/
public theorem T000908 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (Countable X) := @rule1032 X _
assert_standard_axioms T000908

-- well-based-countable-pi-character-r0-implies-first-countable
private theorem rule1033 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.WellBased X] [TopologyByExample.CountablePiCharacter X] [R0Space X] :
    FirstCountableTopology X :=
    TopologyByExample.RadialMore.WellBased.firstCountable

/-- pi-Base T000909. -/
public theorem T000909 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialMore.WellBased X) → (TopologyByExample.CountablePiCharacter X) → (R0Space X) → (FirstCountableTopology X) := @rule1033 X _
assert_standard_axioms T000909

-- has-cofinite-topology-countable-pi-character-implies-countable
private theorem rule1034 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] [TopologyByExample.CountablePiCharacter X] :
    Countable X :=
    TopologyByExample.HasCofiniteTopology.countable_of_pi

/-- pi-Base T000910. -/
public theorem T000910 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (TopologyByExample.CountablePiCharacter X) → (Countable X) := @rule1034 X _
assert_standard_axioms T000910

-- scattered-tightness-pi-character
private theorem rule1035 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.CountablyTightSpace X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.Cardinals.Standard.countablePiCharacter_of_scattered

/-- pi-Base T000911. -/
public theorem T000911 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablePiCharacter X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.ScatteredSpace X := Classical.byContradiction fun h ↦ h (@rule208 X _ h0)
  exact h2 (@rule1035 X _ h3 h1)
assert_standard_axioms T000911

-- almost-discrete-not-sequentially-discrete-implies-countable-pi-character
private theorem rule1036 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ¬(TopologyByExample.SequentiallyDiscreteSpace X)) :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.AlmostDiscreteSpace.piCharacter h2

/-- pi-Base T000912. -/
public theorem T000912 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (¬(TopologyByExample.SequentiallyDiscreteSpace X)) → (TopologyByExample.CountablePiCharacter X) := @rule1036 X _
assert_standard_axioms T000912

-- countable-sets-closed-countable-pi-character-implies-discrete
private theorem rule1037 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.CountablePiCharacter X] :
    DiscreteTopology X :=
    TopologyByExample.CountableSetsClosed.discreteTopology_of_countablePiCharacter

/-- pi-Base T000913. -/
public theorem T000913 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSetsClosed X) → (¬(DiscreteTopology X)) → (¬(TopologyByExample.CountablePiCharacter X)) := by
  intro h0 h1 h2
  exact h1 (@rule1037 X _ h0 h2)
assert_standard_axioms T000913

/-- pi-Base T000914. -/
public theorem T000914 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DieudonneCompleteSpace X) → (CompletelyRegularSpace X) := @rule629 X _
assert_standard_axioms T000914

-- realcompact-implies-dieudonne-complete
private theorem rule1038 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.dieudonneComplete_of_realcompact

/-- pi-Base T000915. -/
public theorem T000915 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RealcompactSpace X) → (TopologyByExample.DieudonneCompleteSpace X) := @rule1038 X _
assert_standard_axioms T000915

-- t0-below-measurable-dieudonne-complete-implies-realcompact
private theorem rule1039 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.BelowMeasurable X] [TopologyByExample.DieudonneCompleteSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.PiReal4.real_of_complete

/-- pi-Base T000916. -/
public theorem T000916 (X : Type u) [TopologicalSpace X] :
    (T0Space X) → (TopologyByExample.BelowMeasurable X) → (TopologyByExample.DieudonneCompleteSpace X) → (TopologyByExample.RealcompactSpace X) := @rule1039 X _
assert_standard_axioms T000916

/-- pi-Base T000917. -/
public theorem T000917 (X : Type u) [TopologicalSpace X] :
    (R1Space X) → (ParacompactSpace X) → (TopologyByExample.DieudonneCompleteSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : R0Space X := Classical.byContradiction fun h ↦ h (@rule375 X _ h0)
  have h4 : ¬(TopologyByExample.FullyT4Space X) := fun h ↦ h2 (@rule842 X _ h h3)
  exact h4 (@rule230 X _ h0 h1)
assert_standard_axioms T000917

/-- pi-Base T000918. -/
public theorem T000918 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CollectionwiseNormalSpace X) → (TopologyByExample.CollectionwiseHausdorffSpace X) := @rule796 X _
assert_standard_axioms T000918

/-- pi-Base T000919. -/
public theorem T000919 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CollectionwiseHausdorffSpace X) → (T1Space X) → (T2Space X) := @rule795 X _
assert_standard_axioms T000919

-- collectionwise-hausdorff-countable-chain-condition-implies-countable-extent
private theorem rule1040 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseHausdorffSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_collectionwiseHausdorff h2

/-- pi-Base T000920. -/
public theorem T000920 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CollectionwiseHausdorffSpace X) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := @rule1040 X _
assert_standard_axioms T000920

-- countably-compact-t2-implies-collectionwise-hausdorff
private theorem rule1041 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [T2Space X] :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    TopologyByExample.collectionwiseHausdorff_of_countablyCompact

/-- pi-Base T000921. -/
public theorem T000921 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (T2Space X) → (TopologyByExample.CollectionwiseHausdorffSpace X) := @rule1041 X _
assert_standard_axioms T000921

-- not-has-closed-point-implies-collectionwise-hausdorff
private theorem rule1042 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasClosedPoint X)) :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    TopologyByExample.CollectionwiseHausdorffSpace.of_noClosedPoint h1

/-- pi-Base T000922. -/
public theorem T000922 (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.HasClosedPoint X)) → (TopologyByExample.CollectionwiseHausdorffSpace X) := @rule1042 X _
assert_standard_axioms T000922

-- submetrizable-tychonoff-space-implies-dieudonne-complete
private theorem rule1043 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] (h2 : CompletelyRegularSpace X ∧ T2Space X) :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.PiReal4.submetric_dieudonne h2

/-- pi-Base T000923. -/
public theorem T000923 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SubmetrizableSpace X) → (CompletelyRegularSpace X ∧ T2Space X) → (TopologyByExample.DieudonneCompleteSpace X) := @rule1043 X _
assert_standard_axioms T000923

-- monotonically-normal-dieudonne-complete-implies-paracompact
private theorem rule1044 (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] [TopologyByExample.DieudonneCompleteSpace X] :
    ParacompactSpace X :=
    TopologyByExample.MonotoneCover.paracompact

/-- pi-Base T000924. -/
public theorem T000924 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.MonotonicallyNormalSpace X) → (TopologyByExample.DieudonneCompleteSpace X) → (ParacompactSpace X) := @rule1044 X _
assert_standard_axioms T000924

/-- pi-Base T000925. -/
public theorem T000925 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RealVectorTopologySpace X) → (TopologyByExample.InjectivelyPathConnectedSpace X) := @rule1001 X _
assert_standard_axioms T000925

-- real-tvs-topology-implies-locally-arc-connected
private theorem rule1045 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X :=
    TopologyByExample.RealVectorTopologySpace.local_arc

/-- pi-Base T000926. -/
public theorem T000926 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RealVectorTopologySpace X) → (TopologyByExample.LocallyInjectivelyPathConnectedSpace X) := @rule1045 X _
assert_standard_axioms T000926

-- collectionwise-hausdorff-locally-relatively-compact-alexandrov-t0-implies-normal
private theorem rule1046 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseHausdorffSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] [AlexandrovDiscrete X] [T0Space X] :
    NormalSpace X :=
    TopologyByExample.normal_of_collectionwise_alexandrov

/-- pi-Base T000927. -/
public theorem T000927 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CollectionwiseHausdorffSpace X) → (TopologyByExample.LocallyRelativelyCompactSpace X) → (AlexandrovDiscrete X) → (T0Space X) → (NormalSpace X) := @rule1046 X _
assert_standard_axioms T000927

-- has-dispersion-point-implies-not-cut-point-space
private theorem rule1047 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    ¬(TopologyByExample.CutPointSpace X) :=
    TopologyByExample.HasDispersionPoint.not_cutPointSpace

/-- pi-Base T000928. -/
public theorem T000928 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasDispersionPoint X) → (¬(TopologyByExample.CutPointSpace X)) := @rule1047 X _
assert_standard_axioms T000928

-- sober-alexandrov-implies-scattered
private theorem rule1048 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.scattered_of_sober_alexandrov

/-- pi-Base T000929. -/
public theorem T000929 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SoberSpace X) → (AlexandrovDiscrete X) → (TopologyByExample.ScatteredSpace X) := @rule1048 X _
assert_standard_axioms T000929

/-- pi-Base T000930. -/
public theorem T000930 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace X) → (TopologicalSpace.NoetherianSpace X) → (Finite X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule790 X _ h1 h0)
assert_standard_axioms T000930

-- quasi-sober-alexandrov-noetherian-implies-finitely-many-open-sets
private theorem rule1049 (X : Type u) [TopologicalSpace X] [QuasiSober X] [AlexandrovDiscrete X] [TopologicalSpace.NoetherianSpace X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologyByExample.finite_opens_of_quasiSober_alexandrov_noetherian

/-- pi-Base T000931. -/
public theorem T000931 (X : Type u) [TopologicalSpace X] :
    (QuasiSober X) → (AlexandrovDiscrete X) → (TopologicalSpace.NoetherianSpace X) → (Finite (TopologicalSpace.Opens X)) := @rule1049 X _
assert_standard_axioms T000931

-- open-components-implies-connected-quasicomponents
private theorem rule1050 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_openComponents h1

/-- pi-Base T000932. -/
public theorem T000932 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.OpenComponents (X)) → (TopologyByExample.ConnectedQuasicomponents X) := @rule1050 X _
assert_standard_axioms T000932

-- compact-t2-implies-connected-quasicomponents
private theorem rule1051 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_compact

/-- pi-Base T000933. -/
public theorem T000933 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (T2Space X) → (TopologyByExample.ConnectedQuasicomponents X) := @rule1051 X _
assert_standard_axioms T000933

-- totally-separated-implies-connected-quasicomponents
private theorem rule1052 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_totallySeparated

/-- pi-Base T000934. -/
public theorem T000934 (X : Type u) [TopologicalSpace X] :
    (TotallySeparatedSpace X) → (TopologyByExample.ConnectedQuasicomponents X) := @rule1052 X _
assert_standard_axioms T000934

-- zero-dimensional-implies-connected-quasicomponents
private theorem rule1053 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_zeroDimensional

/-- pi-Base T000935. -/
public theorem T000935 (X : Type u) [TopologicalSpace X] :
    (ZeroDimensionalSpace X) → (TopologyByExample.ConnectedQuasicomponents X) := @rule1053 X _
assert_standard_axioms T000935

-- totally-disconnected-connected-quasicomponents-implies-totally-separated
private theorem rule1054 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] [TopologyByExample.ConnectedQuasicomponents X] :
    TotallySeparatedSpace X :=
    TopologyByExample.ConnectedQuasicomponents.totallySeparated

/-- pi-Base T000936. -/
public theorem T000936 (X : Type u) [TopologicalSpace X] :
    (TotallyDisconnectedSpace X) → (TopologyByExample.ConnectedQuasicomponents X) → (TotallySeparatedSpace X) := @rule1054 X _
assert_standard_axioms T000936

-- basically-disconnected-implies-zero-set-f-space
private theorem rule1055 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.ZeroSetFSpace X :=
    TopologyByExample.basicallyDisconnected_zeroSetF

/-- pi-Base T000937. -/
public theorem T000937 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.BasicallyDisconnectedSpace X) → (TopologyByExample.ZeroSetFSpace X) := @rule1055 X _
assert_standard_axioms T000937

-- f-space-cozero-complemented-implies-basically-disconnected
private theorem rule1056 (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] [TopologyByExample.CozeroComplementedSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.fSpace_cozeroComplemented_basicallyDisconnected

/-- pi-Base T000938. -/
public theorem T000938 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FSpace X) → (TopologyByExample.CozeroComplementedSpace X) → (TopologyByExample.BasicallyDisconnectedSpace X) := @rule1056 X _
assert_standard_axioms T000938

-- zero-set-f-space-implies-f-space
private theorem rule1057 (X : Type u) [TopologicalSpace X] [TopologyByExample.ZeroSetFSpace X] :
    TopologyByExample.FSpace X :=
    TopologyByExample.zeroSetF_fSpace

/-- pi-Base T000939. -/
public theorem T000939 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ZeroSetFSpace X) → (TopologyByExample.FSpace X) := @rule1057 X _
assert_standard_axioms T000939

-- contains-beta-nat-implies-not-countable-tightness
private theorem rule1058 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_countablyTight

-- f-space-compact-t2-infinite-implies-contains-beta-nat
private theorem rule1059 (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] [CompactSpace X] [T2Space X] (h4 : ¬(Finite X)) :
    TopologyByExample.ContainsBetaNat X :=
    TopologyByExample.CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat h4

/-- pi-Base T000940. -/
public theorem T000940 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (T2Space X) → (TopologyByExample.ZeroSetFSpace X) → (¬(Finite X)) → (¬(TopologyByExample.CountablyTightSpace X)) := by
  intro h0 h1 h2 h3 h4
  have h5 : ¬(TopologyByExample.ContainsBetaNat X) := fun h ↦ @rule1058 X _ h h4
  have h6 : ¬(TopologyByExample.FSpace X) := fun h ↦ h5 (@rule1059 X _ h h0 h1 h3)
  exact h6 (@rule1057 X _ h2)
assert_standard_axioms T000940

-- compact-t2-zero-set-f-space-not-finite-implies-not-homogeneous
private theorem rule1060 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ZeroSetFSpace X] (h4 : ¬(Finite X)) :
    ¬(TopologyByExample.HomogeneousSpace X) :=
    TopologyByExample.ZeroSetFSpace.not_homogeneous h4

/-- pi-Base T000941. -/
public theorem T000941 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (T2Space X) → (TopologyByExample.ZeroSetFSpace X) → (¬(Finite X)) → (¬(TopologyByExample.HomogeneousSpace X)) := @rule1060 X _
assert_standard_axioms T000941

-- compact-t2-zero-set-f-space-not-finite-implies-not-cardinality-less-than-2-to-c
private theorem rule1061 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ZeroSetFSpace X] (h4 : ¬(Finite X)) :
    ¬(Cardinal.mk X < 2 ^ Cardinal.continuum) :=
    TopologyByExample.ZeroSetFSpace.large h4

/-- pi-Base T000942. -/
public theorem T000942 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (T2Space X) → (TopologyByExample.ZeroSetFSpace X) → (¬(Finite X)) → (¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) := @rule1061 X _
assert_standard_axioms T000942

-- contains-beta-nat-implies-not-completely-normal
private theorem rule1062 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal

/-- pi-Base T000943. -/
public theorem T000943 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (T2Space X) → (TopologyByExample.ZeroSetFSpace X) → (¬(Finite X)) → (¬(CompletelyNormalSpace X ∧ T2Space X)) := by
  intro h0 h1 h2 h3 h4
  have h5 : CompletelyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule175 X _ h4)
  have h6 : ¬(TopologyByExample.ContainsBetaNat X) := fun h ↦ @rule1062 X _ h h5
  have h7 : ¬(TopologyByExample.FSpace X) := fun h ↦ h6 (@rule1059 X _ h h0 h1 h3)
  exact h7 (@rule1057 X _ h2)
assert_standard_axioms T000943

-- compact-t2-zero-set-f-space-not-finite-implies-not-hereditarily-realcompact
private theorem rule1063 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ZeroSetFSpace X] (h4 : ¬(Finite X)) :
    ¬(TopologyByExample.HereditarilyRealcompactSpace X) :=
    TopologyByExample.ZeroSetFSpace.not_hereditarilyRealcompact h4

/-- pi-Base T000944. -/
public theorem T000944 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (T2Space X) → (TopologyByExample.ZeroSetFSpace X) → (¬(Finite X)) → (¬(TopologyByExample.HereditarilyRealcompactSpace X)) := @rule1063 X _
assert_standard_axioms T000944

-- cardinality-less-than-2-to-c-implies-cardinality-at-most-2-to-c
private theorem rule1064 (X : Type u) (h1 : Cardinal.mk X < 2 ^ Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_4 _ h1 hn)

/-- pi-Base T000945. -/
public theorem T000945 (X : Type u) :
    (Cardinal.mk X < 2 ^ Cardinal.continuum) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) := @rule1064 X
assert_standard_axioms T000945

-- cardinality-2-to-c-implies-cardinality-at-most-2-to-c
private theorem rule1065 (X : Type u) (h1 : Cardinal.mk X = 2 ^ Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_2 _ h1 hn)

/-- pi-Base T000946. -/
public theorem T000946 (X : Type u) :
    (Cardinal.mk X = 2 ^ Cardinal.continuum) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) := @rule1065 X
assert_standard_axioms T000946

-- cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c
private theorem rule1066 (X : Type u) (h1 : Cardinal.mk X = 2 ^ Cardinal.continuum) :
    ¬(Cardinal.mk X < 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_3 _ h1 hn)

/-- pi-Base T000947. -/
public theorem T000947 (X : Type u) :
    (Cardinal.mk X = 2 ^ Cardinal.continuum) → (¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) := @rule1066 X
assert_standard_axioms T000947

-- cardinality-at-most-2-to-c-not-less-implies-cardinality-2-to-c
private theorem rule1067 (X : Type u) (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) :
    Cardinal.mk X = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.power_eq_of_le_not_lt h1 h2

/-- pi-Base T000948. -/
public theorem T000948 (X : Type u) :
    (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) → (¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) → (Cardinal.mk X = 2 ^ Cardinal.continuum) := @rule1067 X
assert_standard_axioms T000948

end TopologyByExample.Generated.ContentCheck.PiBase
