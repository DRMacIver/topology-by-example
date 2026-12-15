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
public import TopologyByExample.Spaces.ColumnLimitProfile
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.StarMetrization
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
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.CardinalityAlephOne
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ChaberCountablyCompact
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ClopenFixedOrbit
public import TopologyByExample.Theorems.ClosedDiscreteContinuum
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactGroupCcc
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactInterior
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
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.CuratedPruningPass2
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
public import TopologyByExample.Theorems.FirstCountableGroup
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullParacompact
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GoSpaceMonotonicallyNormal
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.InseparableActions
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KOmegaSeparation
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
public import TopologyByExample.Theorems.LocalMoreObstructions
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
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NoetherianDispersion
public import TopologyByExample.Theorems.NoetherianParacompact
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
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathClasses
public import TopologyByExample.Theorems.PathDispersionUltraconnected
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PiCharacter
public import TopologyByExample.Theorems.PiCollection
public import TopologyByExample.Theorems.PiCollectionMore
public import TopologyByExample.Theorems.PiCompact
public import TopologyByExample.Theorems.PiCountable
public import TopologyByExample.Theorems.PiCut
public import TopologyByExample.Theorems.PiDevelopments
public import TopologyByExample.Theorems.PiFocal
public import TopologyByExample.Theorems.PiGeneric
public import TopologyByExample.Theorems.PiPartition
public import TopologyByExample.Theorems.PiSeparation
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerContinuum
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PropertyCombinations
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
public import TopologyByExample.Theorems.SeparationQuotient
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
public import TopologyByExample.Theorems.SpecializationContractions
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
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch3Theorems
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TriageBatch6Theorems
public import TopologyByExample.Theorems.TriageBatch9Theorems
public import TopologyByExample.Theorems.TripleCW
public import TopologyByExample.Theorems.TripleCuts
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltranormalAndRealcompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeakConvergence
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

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

-- countably-compact-implies-limit-point-compact
private theorem rule1 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_countablyCompactSpace

/-- pi-Base T000002. -/
public theorem T000002 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := @rule1 X _

-- sequentially-compact-implies-countably-compact
private theorem rule2 (X : Type u) [TopologicalSpace X] [SeqCompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance

/-- pi-Base T000003. -/
public theorem T000003 (X : Type u) [TopologicalSpace X] :
    (SeqCompactSpace X) → (CountablyCompactSpace X) := @rule2 X _

-- countably-compact-implies-pseudocompact
private theorem rule3 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.PseudocompactSpace X :=
    inferInstance

/-- pi-Base T000004. -/
public theorem T000004 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (TopologyByExample.PseudocompactSpace X) := @rule3 X _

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

-- compact-implies-locally-relatively-compact
private theorem rule7 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    inferInstance

/-- pi-Base T000006. -/
public theorem T000006 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (TopologyByExample.LocallyRelativelyCompactSpace X) := @rule7 X _

-- locally-relatively-compact-implies-weakly-locally-compact
private theorem rule8 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance

/-- pi-Base T000007. -/
public theorem T000007 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyRelativelyCompactSpace X) → (WeaklyLocallyCompactSpace X) := @rule8 X _

/-- pi-Base T000008. -/
public theorem T000008 (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) → (WeaklyLocallyCompactSpace X) := @rule5 X _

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

-- countable-k-network-implies-countable-network
private theorem rule12 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.CountableKNetwork.network

/-- pi-Base T000011. -/
public theorem T000011 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableKNetwork X) → (TopologyByExample.CountableNetwork X) := @rule12 X _

-- fully-t4-implies-paracompact
private theorem rule13 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    ParacompactSpace X :=
    TopologyByExample.FullyT4Space.paracompactSpace

/-- pi-Base T000012. -/
public theorem T000012 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FullyT4Space X) → (ParacompactSpace X) := @rule13 X _

-- compact-implies-paracompact
private theorem rule14 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_compactSpace

-- paracompact-weakly-locally-compact-implies-strongly-paracompact
private theorem rule15 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [WeaklyLocallyCompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.strong_of_paracompact

/-- pi-Base T000013. -/
public theorem T000013 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (TopologyByExample.StronglyParacompactSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule14 X _ h0)
  have h3 : WeaklyLocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule10 X _ h0)
  exact h1 (@rule15 X _ h2 h3)

-- paracompact-implies-metacompact
private theorem rule16 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
    inferInstance

/-- pi-Base T000014. -/
public theorem T000014 (X : Type u) [TopologicalSpace X] :
    (ParacompactSpace X) → (TopologyByExample.MetacompactSpace X) := @rule16 X _

-- paracompact-implies-countably-paracompact
private theorem rule17 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance

/-- pi-Base T000015. -/
public theorem T000015 (X : Type u) [TopologicalSpace X] :
    (ParacompactSpace X) → (TopologyByExample.CountablyParacompactSpace X) := @rule17 X _

-- countably-compact-implies-countably-paracompact
private theorem rule18 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    inferInstance

/-- pi-Base T000017. -/
public theorem T000017 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (TopologyByExample.CountablyParacompactSpace X) := @rule18 X _

-- countably-paracompact-implies-countably-metacompact
private theorem rule19 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    inferInstance

/-- pi-Base T000018. -/
public theorem T000018 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyParacompactSpace X) → (TopologyByExample.CountablyMetacompactSpace X) := @rule19 X _

-- t1-limit-point-compact-implies-countably-compact
private theorem rule20 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_limitPointCompact h2

/-- pi-Base T000019. -/
public theorem T000019 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (CountablyCompactSpace X) := @rule20 X _

-- pseudometrizable-implies-sigma-locally-finite-base
private theorem rule21 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.sigmaLocallyFiniteBase_of_pseudoMetrizableSpace

/-- pi-Base T000020. -/
public theorem T000020 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.PseudoMetrizableSpace X) → (TopologyByExample.SigmaLocallyFiniteBase X) := @rule21 X _

-- separable-implies-countable-chain-condition
private theorem rule22 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace

/-- pi-Base T000021. -/
public theorem T000021 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := @rule22 X _

-- anticompact-countable-network-implies-countable-k-network
private theorem rule23 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.CountableKNetwork.of_anticompact

-- countable-implies-countable-network
private theorem rule24 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.CountableNetwork.of_countable

/-- pi-Base T000022. -/
public theorem T000022 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (Countable X) → (TopologyByExample.CountableKNetwork X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(TopologyByExample.CountableNetwork X) := fun h ↦ h2 (@rule23 X _ h0 h)
  exact h3 (@rule24 X _ h1)

-- regular-sigma-locally-finite-base-implies-pseudometrizable
private theorem rule25 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.pseudoMetrizableSpace_of_sigmaLocallyFiniteBase

/-- pi-Base T000023. -/
public theorem T000023 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (TopologyByExample.SigmaLocallyFiniteBase X) → (TopologicalSpace.PseudoMetrizableSpace X) := @rule25 X _

-- topological-manifold-implies-locally-n-euclidean
private theorem rule26 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold false X) :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.dimension h1

/-- pi-Base T000025. -/
public theorem T000025 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Manifold false X) → (TopologyByExample.LocalModels.Fixed false X) := @rule26 X _

-- conditions-imply-normal-hausdorff
private theorem rule27 (X : Type u) [TopologicalSpace X] [NormalSpace X] [T2Space X] :
    NormalSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.intro

-- paracompact-t2-implies-normal
private theorem rule28 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space

-- regular-lindelof-implies-paracompact
private theorem rule29 (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_regularSpace_of_lindelofSpace

-- sigma-compact-implies-lindelof
private theorem rule30 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance

-- t2-weakly-locally-compact-implies-regular
private theorem rule31 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    RegularSpace X :=
    inferInstance

/-- pi-Base T000026. -/
public theorem T000026 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) → (NormalSpace X ∧ T2Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(NormalSpace X) := fun h ↦ h2 (@rule27 X _ h h0)
  have h4 : ¬(ParacompactSpace X) := fun h ↦ h3 (@rule28 X _ h h0)
  have h5 : SigmaCompactSpace X := Classical.byContradiction fun h ↦ h (@rule4 X _ h1)
  have h6 : LindelofSpace X := Classical.byContradiction fun h ↦ h (@rule30 X _ h5)
  have h7 : ¬(RegularSpace X) := fun h ↦ h4 (@rule29 X _ h h6)
  have h8 : WeaklyLocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule5 X _ h1)
  exact h7 (@rule31 X _ h0 h8)

-- conditions-imply-regular-hausdorff
private theorem rule32 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.RegularHausdorff.intro

-- first-countable-t2-countably-compact-implies-regular
private theorem rule33 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T2Space X] [CountablyCompactSpace X] :
    RegularSpace X :=
    TopologyByExample.regularSpace_of_firstCountableTopology_of_countablyCompactSpace

/-- pi-Base T000028. -/
public theorem T000028 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (CountablyCompactSpace X) → (FirstCountableTopology X) → (RegularSpace X ∧ T2Space X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : ¬(RegularSpace X) := fun h ↦ h3 (@rule32 X _ h h0)
  exact h4 (@rule33 X _ h2 h0 h1)

-- countable-network-implies-sigma-locally-finite-network
private theorem rule34 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.SigmaLocallyFiniteNetwork.of_countable

/-- pi-Base T000029. -/
public theorem T000029 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableNetwork X) → (TopologyByExample.SigmaLocallyFiniteNetwork X) := @rule34 X _

-- regular-lindelof-implies-strongly-paracompact
private theorem rule35 (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.SatV1.stronglyParacompactSpace_of_regular_lindelof

/-- pi-Base T000030. -/
public theorem T000030 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (LindelofSpace X) → (TopologyByExample.StronglyParacompactSpace X) := @rule35 X _

-- locally-n-euclidean-t2-second-countable-implies-topological-manifold
private theorem rule36 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) [T2Space X] [SecondCountableTopology X] :
    TopologyByExample.LocalModels.Manifold false X :=
    TopologyByExample.LocalModels.manifold h1

/-- pi-Base T000031. -/
public theorem T000031 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Fixed false X) → (T2Space X) → (SecondCountableTopology X) → (TopologyByExample.LocalModels.Manifold false X) := @rule36 X _

-- urysohn-implies-t2
private theorem rule37 (X : Type u) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
    inferInstance

/-- pi-Base T000032. -/
public theorem T000032 (X : Type u) [TopologicalSpace X] :
    (T25Space X) → (T2Space X) := @rule37 X _

-- closed-retracts-implies-t1
private theorem rule38 (X : Type u) [TopologicalSpace X] [TopologyByExample.ClosedRetracts X] :
    T1Space X :=
    TopologyByExample.t1_of_closedRetracts

-- d-space-implies-t0
private theorem rule39 (X : Type u) [TopologicalSpace X] [TopologyByExample.DSpace X] :
    T0Space X :=
    TopologyByExample.t0Space_of_dSpace

-- regular-hausdorff-implies-regular
private theorem rule40 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) :
    RegularSpace X :=
    TopologyByExample.PropertyCombinations.RegularHausdorff.toRegular h1

-- regular-hausdorff-implies-t2
private theorem rule41 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.RegularHausdorff.toT2 h1

-- t0-regular-implies-urysohn
private theorem rule42 (X : Type u) [TopologicalSpace X] [T0Space X] [RegularSpace X] :
    T25Space X :=
    TopologyByExample.t25Space_of_t0Space_of_regularSpace

-- t1-implies-d-space
private theorem rule43 (X : Type u) [TopologicalSpace X] [T1Space X] :
    TopologyByExample.DSpace X :=
    TopologyByExample.dSpace_of_t1Space

-- t2-implies-closed-retracts
private theorem rule44 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.ClosedRetracts X :=
    TopologyByExample.closedRetracts_of_t2

/-- pi-Base T000033. -/
public theorem T000033 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X ∧ T2Space X) → (T25Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule40 X _ h0)
  have h3 : T2Space X := Classical.byContradiction fun h ↦ h (@rule41 X _ h0)
  have h4 : ¬(T0Space X) := fun h ↦ h1 (@rule42 X _ h h2)
  have h5 : ¬(TopologyByExample.DSpace X) := fun h ↦ h4 (@rule39 X _ h)
  have h6 : ¬(T1Space X) := fun h ↦ h5 (@rule43 X _ h)
  have h7 : ¬(TopologyByExample.ClosedRetracts X) := fun h ↦ h6 (@rule38 X _ h)
  exact h7 (@rule44 X _ h3)

-- sigma-locally-finite-k-network-implies-sigma-locally-finite-network
private theorem rule45 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteKNetwork X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.network

/-- pi-Base T000034. -/
public theorem T000034 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteKNetwork X) → (TopologyByExample.SigmaLocallyFiniteNetwork X) := @rule45 X _

-- completely-regular-implies-regular
private theorem rule46 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance

/-- pi-Base T000035. -/
public theorem T000035 (X : Type u) [TopologicalSpace X] :
    (CompletelyRegularSpace X) → (RegularSpace X) := @rule46 X _

-- completely-normal-implies-normal
private theorem rule47 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance

/-- pi-Base T000036. -/
public theorem T000036 (X : Type u) [TopologicalSpace X] :
    (CompletelyNormalSpace X) → (NormalSpace X) := @rule47 X _

-- normal-r0-implies-completely-regular
private theorem rule48 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance

/-- pi-Base T000037. -/
public theorem T000037 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X) → (R0Space X) → (CompletelyRegularSpace X) := @rule48 X _

-- ultraconnected-implies-path-connected
private theorem rule49 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    inferInstance

/-- pi-Base T000038. -/
public theorem T000038 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.PathPreconnectedSpace X) := @rule49 X _

-- arc-connected-implies-path-connected
private theorem rule50 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    inferInstance

/-- pi-Base T000039. -/
public theorem T000039 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArcConnectedSpace X) → (TopologyByExample.PathPreconnectedSpace X) := @rule50 X _

-- path-connected-implies-connected
private theorem rule51 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance

/-- pi-Base T000040. -/
public theorem T000040 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PathPreconnectedSpace X) → (PreconnectedSpace X) := @rule51 X _

-- admits-group-implies-h-space
private theorem rule52 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.AdmitsHSpaceStructure X :=
    TopologyByExample.CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure

-- alexandrov-implies-p-space
private theorem rule53 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.PSpace X :=
    TopologyByExample.alexandrov_pSpace

-- anticompact-arc-connected-implies-discrete
private theorem rule54 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.ArcConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SizeThreeGapResolutions.discreteTopology_of_anticompact_arcConnected

-- anticompact-k2-hausdorff-implies-k1-hausdorff
private theorem rule55 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.CompactTests.KTwoHausdorff X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T595 _ _ inferInstance hn inferInstance)

-- at-least-four-points-implies-at-least-three-points
private theorem rule56 (X : Type u) [TopologicalSpace X] (h1 : 4 ≤ Cardinal.mk X) :
    3 ≤ Cardinal.mk X :=
    TopologyByExample.SmallCardinalities.three_of_four h1

-- at-least-three-points-implies-nontrivial
private theorem rule57 (X : Type u) [TopologicalSpace X] (h1 : 3 ≤ Cardinal.mk X) :
    ¬(Subsingleton X) :=
    TopologyByExample.SmallCardinalities.not_subsingleton h1

-- cardinality-less-than-c-implies-cardinality-at-most-c
private theorem rule58 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityLessThanContinuum_le h1

-- compact-implies-k-omega-1-space
private theorem rule59 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    TopologyByExample.CompactTests.KOmega false X :=
    TopologyByExample.CompactTests.compact_omega

-- contractible-implies-simply-connected
private theorem rule60 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    SimplyConnectedSpace X :=
    TopologyByExample.CWComplexes.contractible_simplyConnected

-- countable-implies-cardinality-less-than-c
private theorem rule61 (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum

-- countable-implies-omega-rothberger
private theorem rule62 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CoverGames.Wins .omega .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k3_1 _ _ inferInstance hn)

-- discrete-cardinality-at-most-c-implies-separable-compression
private theorem rule63 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.SeparableCompression X :=
    TopologyByExample.SeparableCompression.discrete h2

-- empty-implies-subsingleton
private theorem rule64 (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    Subsingleton X :=
    inferInstance

-- finite-implies-alexandrov
private theorem rule65 (X : Type u) [TopologicalSpace X] [Finite X] :
    AlexandrovDiscrete X :=
    Finite.toAlexandrovDiscrete

-- finite-implies-anticompact
private theorem rule66 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.AnticompactSpace.of_finite

-- finite-implies-compact
private theorem rule67 (X : Type u) [TopologicalSpace X] [Finite X] :
    CompactSpace X :=
    Finite.compactSpace

-- finite-implies-countable
private theorem rule68 (X : Type u) [TopologicalSpace X] [Finite X] :
    Countable X :=
    inferInstance

-- fixed-point-property-implies-hfpp
private theorem rule69 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.HomeoGroups.fixedPointProperty_hfpp

-- has-dispersion-point-k-omega-3-space-implies-fixed-point-property
private theorem rule70 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.FixedPointProperty X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T280 _ _ hn inferInstance h2)

-- infinite-implies-at-least-four-points
private theorem rule71 (X : Type u) [TopologicalSpace X] (h1 : ¬(Finite X)) :
    4 ≤ Cardinal.mk X :=
    TopologyByExample.SmallCardinalities.four_of_not_finite h1

-- k-omega-1-space-k1-hausdorff-implies-k-omega-3-space
private theorem rule72 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.CompactTests.KOmega true X :=
    TopologyByExample.CompactTests.omega_strong h1

-- omega-rothberger-separable-compression-implies-totally-path-disconnected
private theorem rule73 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) [TopologyByExample.SeparableCompression X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T635 _ _ h1 inferInstance hn)

-- p-space-totally-path-disconnected-implies-k2-hausdorff
private theorem rule74 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.CompactTests.KTwoHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T133 _ _ hn inferInstance inferInstance)

-- simply-connected-implies-nonempty
private theorem rule75 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    ¬(IsEmpty X) :=
    TopologyByExample.not_isEmpty_of_simplyConnectedSpace

-- subsingleton-h-space-implies-contractible
private theorem rule76 (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.AdmitsHSpaceStructure X] :
    ContractibleSpace X :=
    TopologyByExample.CWComplexes.subsingleton_admitsHSpaceStructure_contractible

-- subsingleton-hfpp-implies-admits-group
private theorem rule77 (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.HomeoGroups.subsingleton_hfpp_admitsGroup

-- subsingleton-implies-arc-connected
private theorem rule78 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.ArcConnectedSpace X :=
    inferInstance

/-- pi-Base T000041. -/
public theorem T000041 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasDispersionPoint X) → (¬(IsEmpty X)) := by
  intro h0 h1
  have h2 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule64 X _ h1)
  have h3 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule57 X _ h h2
  have h4 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h3 (@rule56 X _ h)
  have h5 : Finite X := Classical.byContradiction fun h ↦ h4 (@rule71 X _ h)
  have h6 : AlexandrovDiscrete X := Classical.byContradiction fun h ↦ h (@rule65 X _ h5)
  have h7 : TopologyByExample.PSpace X := Classical.byContradiction fun h ↦ h (@rule53 X _ h6)
  have h8 : TopologyByExample.AnticompactSpace X := Classical.byContradiction fun h ↦ h (@rule66 X _ h5)
  have h9 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule67 X _ h5)
  have h10 : TopologyByExample.CompactTests.KOmega false X := Classical.byContradiction fun h ↦ h (@rule59 X _ h9)
  have h11 : Countable X := Classical.byContradiction fun h ↦ h (@rule68 X _ h5)
  have h12 : Cardinal.mk X < Cardinal.continuum := Classical.byContradiction fun h ↦ h (@rule61 X _ h11)
  have h13 : Cardinal.mk X ≤ Cardinal.continuum := Classical.byContradiction fun h ↦ h (@rule58 X _ h12)
  have h14 : TopologyByExample.CoverGames.Wins .omega .one .sequence X := Classical.byContradiction fun h ↦ h (@rule62 X _ h11)
  have h15 : ¬(SimplyConnectedSpace X) := fun h ↦ @rule75 X _ h h1
  have h16 : ¬(ContractibleSpace X) := fun h ↦ h15 (@rule60 X _ h)
  have h17 : ¬(TopologyByExample.AdmitsHSpaceStructure X) := fun h ↦ h16 (@rule76 X _ h2 h)
  have h18 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := fun h ↦ h17 (@rule52 X _ h)
  have h19 : ¬(TopologyByExample.HomeomorphismFixedPointProperty X) := fun h ↦ h18 (@rule77 X _ h2 h)
  have h20 : ¬(TopologyByExample.FixedPointProperty X) := fun h ↦ h19 (@rule69 X _ h)
  have h21 : ¬(TopologyByExample.CompactTests.KOmega true X) := fun h ↦ h20 (@rule70 X _ h0 h)
  have h22 : ¬(TopologyByExample.CompactTests.KOneHausdorff X) := fun h ↦ h21 (@rule72 X _ h10 h)
  have h23 : ¬(TopologyByExample.CompactTests.KTwoHausdorff X) := fun h ↦ h22 (@rule55 X _ h8 h)
  have h24 : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) := fun h ↦ h23 (@rule74 X _ h7 h)
  have h25 : ¬(TopologyByExample.SeparableCompression X) := fun h ↦ h24 (@rule73 X _ h14 h)
  have h26 : ¬(DiscreteTopology X) := fun h ↦ h25 (@rule63 X _ h h13)
  have h27 : ¬(TopologyByExample.ArcConnectedSpace X) := fun h ↦ h26 (@rule54 X _ h8 h)
  exact h27 (@rule78 X _ h2)

-- admits-topological-group-structure-implies-bihomogeneous
private theorem rule79 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.BihomogeneousSpace X :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

-- bihomogeneous-implies-homogeneous
private theorem rule80 (X : Type u) [TopologicalSpace X] [TopologyByExample.BihomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.PolishSpaces.bihomogeneous_homogeneous

-- cech-complete-countable-network-implies-gdelta-diagonal
private theorem rule81 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [TopologyByExample.CountableNetwork X] :
    IsGδ (Set.diagonal X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T343 _ _ inferInstance inferInstance hn)

-- completely-metrizable-implies-cech-complete
private theorem rule82 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologyByExample.CechCompleteSpace X :=
    TopologyByExample.CechCompleteSpace.of_completelyMetrizable

-- discrete-implies-completely-metrizable
private theorem rule83 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_discreteTopology

-- discrete-implies-van-douwen-d-space
private theorem rule84 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.VanDouwenDSpace (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_4 _ _ inferInstance hn)

-- discrete-nonempty-implies-admits-topological-group-structure
private theorem rule85 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.discrete_nonempty_admitsTopologicalGroupStructure

-- gdelta-diagonal-implies-gdelta-points
private theorem rule86 (X : Type u) [TopologicalSpace X] (h1 : IsGδ (Set.diagonal X)) :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_gdeltaDiagonal h1

-- gdelta-points-implies-t1
private theorem rule87 (X : Type u) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) :
    T1Space X :=
    TopologyByExample.t1Space_of_gdeltaPoints h1

-- homogeneous-van-douwen-d-space-implies-t1
private theorem rule88 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] (h2 : TopologyByExample.VanDouwenDSpace (X)) :
    T1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_2 _ _ inferInstance h2 hn)

/-- pi-Base T000042. -/
public theorem T000042 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (T1Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologicalSpace.IsCompletelyMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule83 X _ h0)
  have h3 : TopologyByExample.CechCompleteSpace X := Classical.byContradiction fun h ↦ h (@rule82 X _ h2)
  have h4 : TopologyByExample.VanDouwenDSpace (X) := Classical.byContradiction fun h ↦ h (@rule84 X _ h0)
  have h5 : ¬(∀ x : X, IsGδ ({x} : Set X)) := fun h ↦ h1 (@rule87 X _ h)
  have h6 : ¬(IsGδ (Set.diagonal X)) := fun h ↦ h5 (@rule86 X _ h)
  have h7 : ¬(TopologyByExample.CountableNetwork X) := fun h ↦ h6 (@rule81 X _ h3 h)
  have h8 : ¬(Countable X) := fun h ↦ h7 (@rule24 X _ h)
  have h9 : ¬(Finite X) := fun h ↦ h8 (@rule68 X _ h)
  have h10 : ¬(TopologyByExample.HomogeneousSpace X) := fun h ↦ h1 (@rule88 X _ h h4)
  have h11 : ¬(TopologyByExample.BihomogeneousSpace X) := fun h ↦ h10 (@rule80 X _ h)
  have h12 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := fun h ↦ h11 (@rule79 X _ h)
  have h13 : IsEmpty X := Classical.byContradiction fun h ↦ h12 (@rule85 X _ h0 (not_isEmpty_iff.mp h))
  have h14 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule64 X _ h13)
  have h15 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule57 X _ h h14
  have h16 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h15 (@rule56 X _ h)
  exact h16 (@rule71 X _ h9)

-- scattered-t1-implies-totally-disconnected
private theorem rule89 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T1Space X] :
    TotallyDisconnectedSpace X :=
    inferInstance

/-- pi-Base T000043. -/
public theorem T000043 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (TopologyByExample.ScatteredSpace X) → (TotallyDisconnectedSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule89 X _ h1 h0)

-- alexandrov-implies-locally-path-connected
private theorem rule90 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyPathConnectedSpace X :=
    inferInstance

-- alexandrov-r0-implies-zero-dimensional
private theorem rule91 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [R0Space X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensional_of_alexandrov_r0

-- developable-implies-r0
private theorem rule92 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] :
    R0Space X :=
    TopologyByExample.Develop.r0

-- locally-connected-zero-dimensional-implies-extremally-disconnected
private theorem rule93 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X] :
    ExtremallyDisconnected X :=
    TopologyByExample.LocalBaseBounds.extremallyDisconnected

-- locally-path-connected-implies-locally-connected
private theorem rule94 (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    LocallyConnectedSpace X :=
    inferInstance

-- partition-topology-implies-alexandrov
private theorem rule95 (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.PartitionTopologySpace.alexandrov

-- partition-topology-implies-pseudometrizable
private theorem rule96 (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.PartitionTopologySpace.pseudoMetrizable

-- pseudometrizable-implies-developable
private theorem rule97 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.pseudometric

/-- pi-Base T000044. -/
public theorem T000044 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PartitionTopologySpace X) → (ExtremallyDisconnected X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : AlexandrovDiscrete X := Classical.byContradiction fun h ↦ h (@rule95 X _ h0)
  have h3 : LocallyPathConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule90 X _ h2)
  have h4 : LocallyConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule94 X _ h3)
  have h5 : ¬(ZeroDimensionalSpace X) := fun h ↦ h1 (@rule93 X _ h4 h)
  have h6 : ¬(R0Space X) := fun h ↦ h5 (@rule91 X _ h2 h)
  have h7 : ¬(TopologyByExample.Develop.Developable X) := fun h ↦ h6 (@rule92 X _ h)
  have h8 : TopologicalSpace.PseudoMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule96 X _ h0)
  exact h7 (@rule97 X _ h8)

-- extremally-disconnected-t2-implies-totally-separated
private theorem rule98 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [T2Space X] :
    TotallySeparatedSpace X :=
    TopologyByExample.ExtremallyDisconnected.totallySeparatedSpace

/-- pi-Base T000045. -/
public theorem T000045 (X : Type u) [TopologicalSpace X] :
    (ExtremallyDisconnected X) → (T2Space X) → (TotallySeparatedSpace X) := @rule98 X _

-- totally-separated-implies-totally-disconnected
private theorem rule99 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TotallyDisconnectedSpace X :=
    inferInstance

/-- pi-Base T000046. -/
public theorem T000046 (X : Type u) [TopologicalSpace X] :
    (TotallySeparatedSpace X) → (TotallyDisconnectedSpace X) := @rule99 X _

-- totally-disconnected-implies-totally-path-disconnected
private theorem rule100 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    inferInstance

/-- pi-Base T000047. -/
public theorem T000047 (X : Type u) [TopologicalSpace X] :
    (TotallyDisconnectedSpace X) → (TopologyByExample.TotallyPathDisconnectedSpace X) := @rule100 X _

-- totally-separated-implies-functionally-hausdorff
private theorem rule101 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance

/-- pi-Base T000048. -/
public theorem T000048 (X : Type u) [TopologicalSpace X] :
    (TotallySeparatedSpace X) → (TopologyByExample.FunctionallyHausdorffSpace X) := @rule101 X _

-- totally-path-disconnected-implies-t1
private theorem rule102 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    T1Space X :=
    inferInstance

/-- pi-Base T000049. -/
public theorem T000049 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TotallyPathDisconnectedSpace X) → (T1Space X) := @rule102 X _

-- separable-t2-implies-cardinality-at-most-2-to-c
private theorem rule103 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [T2Space X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.cardinalityAtMostTwoToContinuum_of_separable_t2

/-- pi-Base T000050. -/
public theorem T000050 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (TopologicalSpace.SeparableSpace X) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule103 X _ h1 h0)

-- open-sets-meet-locally-connected
private theorem rule104 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_preirreducibleSpace

/-- pi-Base T000051. -/
public theorem T000051 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (LocallyConnectedSpace X) := @rule104 X _

-- connected-totally-disconnected-implies-subsingleton
private theorem rule105 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TotallyDisconnectedSpace X] :
    Subsingleton X :=
    subsingleton_of_preconnected_totallyDisconnected

/-- pi-Base T000052. -/
public theorem T000052 (X : Type u) [TopologicalSpace X] :
    (TotallyDisconnectedSpace X) → (¬(Subsingleton X)) → (¬(PreconnectedSpace X)) := by
  intro h0 h1 h2
  exact h1 (@rule105 X _ h2 h0)

-- lindelof-weakly-locally-compact-implies-sigma-compact
private theorem rule106 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_lindelofSpace_of_weaklyLocallyCompactSpace

/-- pi-Base T000053. -/
public theorem T000053 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (WeaklyLocallyCompactSpace X) → (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : SigmaCompactSpace X := Classical.byContradiction fun h ↦ h (@rule106 X _ h0 h1)
  exact h2 (@rule11 X _ h3 h1)

-- zero-dimensional-implies-completely-regular
private theorem rule107 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    CompletelyRegularSpace X :=
    inferInstance

/-- pi-Base T000054. -/
public theorem T000054 (X : Type u) [TopologicalSpace X] :
    (ZeroDimensionalSpace X) → (CompletelyRegularSpace X) := @rule107 X _

-- cosmic-implies-countable-network
private theorem rule108 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.Networks.Cosmic.network h1

/-- pi-Base T000055. -/
public theorem T000055 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) → (TopologyByExample.CountableNetwork X) := @rule108 X _

-- embeds-in-w-group-implies-completely-regular
private theorem rule109 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] :
    CompletelyRegularSpace X :=
    TopologyByExample.EmbedsInWGroup.completelyRegular

-- hereditarily-paracompact-implies-paracompact
private theorem rule110 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact

-- normal-paracompact-implies-fully-t4
private theorem rule111 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace

-- paracompact-regular-implies-normal
private theorem rule112 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [RegularSpace X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_regularSpace

-- pseudometrizable-implies-embeds-in-w-group
private theorem rule113 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    TopologyByExample.PointGames.pseudometrizable_group

-- pseudometrizable-implies-hereditarily-paracompact
private theorem rule114 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f11_3 _ _ inferInstance hn)

/-- pi-Base T000056. -/
public theorem T000056 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.PseudoMetrizableSpace X) → (TopologyByExample.FullyT4Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.EmbedsInWGroup X := Classical.byContradiction fun h ↦ h (@rule113 X _ h0)
  have h3 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule109 X _ h2)
  have h4 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule46 X _ h3)
  have h5 : TopologyByExample.HereditarilyParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule114 X _ h0)
  have h6 : ParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule110 X _ h5)
  have h7 : ¬(NormalSpace X) := fun h ↦ h1 (@rule111 X _ h h6)
  exact h7 (@rule112 X _ h6 h4)

-- locally-pseudometrizable-implies-first-countable
private theorem rule115 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.firstCountable

/-- pi-Base T000057. -/
public theorem T000057 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyPseudoMetrizableSpace X) → (FirstCountableTopology X) := @rule115 X _

-- sequential-implies-k2-space
private theorem rule116 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    CompactlyGeneratedSpace X :=
    TopologyByExample.compactlyGenerated_of_sequential

/-- pi-Base T000059. -/
public theorem T000059 (X : Type u) [TopologicalSpace X] :
    (SequentialSpace X) → (CompactlyGeneratedSpace X) := @rule116 X _

-- k1-space-k1-hausdorff-implies-k3-space
private theorem rule117 (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.one_three

/-- pi-Base T000060. -/
public theorem T000060 (X : Type u) [TopologicalSpace X] :
    (CompactlyCoherentSpace X) → (TopologyByExample.CompactTests.KOneHausdorff X) → (TopologyByExample.CompactTests.KThree X) := @rule117 X _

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

-- locally-arc-connected-implies-locally-path-connected
private theorem rule120 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    inferInstance

/-- pi-Base T000063. -/
public theorem T000063 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyArcConnectedSpace X) → (LocallyPathConnectedSpace X) := @rule120 X _

/-- pi-Base T000064. -/
public theorem T000064 (X : Type u) [TopologicalSpace X] :
    (LocallyPathConnectedSpace X) → (LocallyConnectedSpace X) := @rule94 X _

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

-- linearly-orderable-implies-go-space
private theorem rule122 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.GeneralizedOrderedSpace X :=
    TopologyByExample.generalizedOrdered_of_orderable h1

/-- pi-Base T000066. -/
public theorem T000066 (X : Type u) [TopologicalSpace X] :
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (TopologyByExample.GeneralizedOrderedSpace X) := @rule122 X _

/-- pi-Base T000067. -/
public theorem T000067 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (Cardinal.mk X < Cardinal.continuum) := @rule61 X _

/-- pi-Base T000068. -/
public theorem T000068 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X < Cardinal.continuum) → (Cardinal.mk X ≤ Cardinal.continuum) := @rule58 X _

-- hyperconnected-implies-strongly-connected
private theorem rule123 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    inferInstance

/-- pi-Base T000071. -/
public theorem T000071 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (TopologyByExample.StronglyConnectedSpace X) := @rule123 X _

-- strongly-collectionwise-normal-implies-collectionwise-normal
private theorem rule124 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyCollectionwiseNormalSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    TopologyByExample.collectionwise_of_strongCollectionwise

-- ultraconnected-implies-strongly-collectionwise-normal
private theorem rule125 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    TopologyByExample.SatV3.stronglyCollectionwiseNormalSpace_of_ultraconnected

/-- pi-Base T000072. -/
public theorem T000072 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.CollectionwiseNormalSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(TopologyByExample.StronglyCollectionwiseNormalSpace X) := fun h ↦ h1 (@rule124 X _ h)
  exact h2 (@rule125 X _ h0)

-- zero-dimensional-t0-implies-totally-separated
private theorem rule126 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] :
    TotallySeparatedSpace X :=
    inferInstance

/-- pi-Base T000073. -/
public theorem T000073 (X : Type u) [TopologicalSpace X] :
    (ZeroDimensionalSpace X) → (T0Space X) → (TotallySeparatedSpace X) := @rule126 X _

-- countable-implies-sigma-compact
private theorem rule127 (X : Type u) [TopologicalSpace X] [Countable X] :
    SigmaCompactSpace X :=
    TopologyByExample.sigmaCompactSpace_of_countable

/-- pi-Base T000074. -/
public theorem T000074 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (SigmaCompactSpace X) := @rule127 X _

-- arc-connected-less-than-continuum-implies-subsingleton
private theorem rule128 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArcConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_arcConnectedSpace_of_cardinalityLessThanContinuum h2

/-- pi-Base T000075. -/
public theorem T000075 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArcConnectedSpace X) → (¬(Subsingleton X)) → (¬(Cardinal.mk X < Cardinal.continuum)) := by
  intro h0 h1 h2
  exact h1 (@rule128 X _ h0 h2)

-- strongly-connected-implies-pseudocompact
private theorem rule129 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.PseudocompactSpace X :=
    inferInstance

/-- pi-Base T000076. -/
public theorem T000076 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyConnectedSpace X) → (TopologyByExample.PseudocompactSpace X) := @rule129 X _

-- completely-metrizable-implies-metrizable
private theorem rule130 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_isCompletelyMetrizableSpace

/-- pi-Base T000077. -/
public theorem T000077 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologicalSpace.MetrizableSpace X) := @rule130 X _

-- biconnected-implies-connected
private theorem rule131 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance

/-- pi-Base T000078. -/
public theorem T000078 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.BiconnectedSpace X) → (PreconnectedSpace X) := @rule131 X _

-- strongly-connected-implies-connected
private theorem rule132 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    PreconnectedSpace X :=
    inferInstance

/-- pi-Base T000079. -/
public theorem T000079 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyConnectedSpace X) → (PreconnectedSpace X) := @rule132 X _

-- strongly-connected-functionally-hausdorff-implies-subsingleton
private theorem rule133 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace

/-- pi-Base T000080. -/
public theorem T000080 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FunctionallyHausdorffSpace X) → (¬(Subsingleton X)) → (¬(TopologyByExample.StronglyConnectedSpace X)) := by
  intro h0 h1 h2
  exact h1 (@rule133 X _ h2 h0)

-- weakly-locally-compact-kc-implies-locally-relatively-compact
private theorem rule134 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.SizeThreeGapResolutions.locallyRelativelyCompactSpace_of_weaklyLocallyCompact_kc

/-- pi-Base T000081. -/
public theorem T000081 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (TopologyByExample.KCSpace X) → (TopologyByExample.LocallyRelativelyCompactSpace X) := @rule134 X _

-- locally-arc-connected-less-than-continuum-implies-discrete
private theorem rule135 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] (h2 : Cardinal.mk X < Cardinal.continuum) :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_locallyArcConnectedSpace_of_cardinalityLessThanContinuum h2

/-- pi-Base T000083. -/
public theorem T000083 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyArcConnectedSpace X) → (¬(DiscreteTopology X)) → (¬(Cardinal.mk X < Cardinal.continuum)) := by
  intro h0 h1 h2
  exact h1 (@rule135 X _ h0 h2)

-- sigma-space-implies-regular-hausdorff
private theorem rule136 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Sigma.regularHausdorff h1

/-- pi-Base T000084. -/
public theorem T000084 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) → (RegularSpace X ∧ T2Space X) := @rule136 X _

/-- pi-Base T000085. -/
public theorem T000085 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (TopologicalSpace.IsCompletelyMetrizableSpace X) := @rule83 X _

-- functionally-hausdorff-implies-urysohn
private theorem rule137 (X : Type u) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance

/-- pi-Base T000086. -/
public theorem T000086 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FunctionallyHausdorffSpace X) → (T25Space X) := @rule137 X _

-- normal-strongly-connected-implies-ultranormal
private theorem rule138 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.SatM.ultranormalSpace_of_normal_stronglyConnected

-- ultraconnected-implies-normal
private theorem rule139 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    NormalSpace X :=
    inferInstance

-- ultraconnected-implies-strongly-connected
private theorem rule140 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    inferInstance

/-- pi-Base T000087. -/
public theorem T000087 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.UltranormalSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule139 X _ h0)
  have h3 : ¬(TopologyByExample.StronglyConnectedSpace X) := fun h ↦ h1 (@rule138 X _ h2 h)
  exact h3 (@rule140 X _ h0)

-- totally-path-disconnected-path-connected-implies-subsingleton
private theorem rule141 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.TotallyPathDisconnectedSpace.subsingleton

/-- pi-Base T000088. -/
public theorem T000088 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PathPreconnectedSpace X) → (¬(Subsingleton X)) → (¬(TopologyByExample.TotallyPathDisconnectedSpace X)) := by
  intro h0 h1 h2
  exact h1 (@rule141 X _ h2 h0)

-- totally-path-disconnected-open-path-components-implies-discrete
private theorem rule142 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] (h2 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :
    DiscreteTopology X :=
    TopologyByExample.SatX2.discreteTopology_of_openPathComponents h2

/-- pi-Base T000089. -/
public theorem T000089 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) → (TopologyByExample.TotallyPathDisconnectedSpace X) → (DiscreteTopology X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule142 X _ h1 h0)

-- second-countable-implies-sigma-locally-finite-base
private theorem rule143 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    inferInstance

/-- pi-Base T000090. -/
public theorem T000090 (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology X) → (TopologyByExample.SigmaLocallyFiniteBase X) := @rule143 X _

-- normal-strongly-connected-implies-ultraconnected
private theorem rule144 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace

/-- pi-Base T000091. -/
public theorem T000091 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (NormalSpace X) → (TopologyByExample.UltraconnectedSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.StronglyConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule123 X _ h0)
  exact h2 (@rule144 X _ h1 h3)

-- dispersion-point-implies-biconnected
private theorem rule145 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.BiconnectedSpace X :=
    inferInstance

/-- pi-Base T000092. -/
public theorem T000092 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasDispersionPoint X) → (TopologyByExample.BiconnectedSpace X) := @rule145 X _

-- countable-network-implies-hereditarily-separable
private theorem rule146 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CountableNetwork.hereditarilySeparable

/-- pi-Base T000093. -/
public theorem T000093 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableNetwork X) → (TopologyByExample.HereditarilySeparableSpace X) := @rule146 X _

-- biconnected-arc-connected-implies-subsingleton
private theorem rule147 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.ArcConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.BiconnectedSpace.subsingleton_of_arcConnectedSpace

/-- pi-Base T000094. -/
public theorem T000094 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArcConnectedSpace X) → (¬(Subsingleton X)) → (¬(TopologyByExample.BiconnectedSpace X)) := by
  intro h0 h1 h2
  exact h1 (@rule147 X _ h2 h0)

-- open-path-components-connected-implies-path-connected
private theorem rule148 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) [PreconnectedSpace X] :
    TopologyByExample.PathPreconnectedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_3 _ _ h1 inferInstance hn)

/-- pi-Base T000095. -/
public theorem T000095 (X : Type u) [TopologicalSpace X] :
    (PreconnectedSpace X) → (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) → (TopologyByExample.PathPreconnectedSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule148 X _ h1 h0)

-- hyperconnected-implies-extremally-disconnected
private theorem rule149 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    ExtremallyDisconnected X :=
    TopologyByExample.extremallyDisconnected_of_preirreducibleSpace

/-- pi-Base T000096. -/
public theorem T000096 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (ExtremallyDisconnected X) := @rule149 X _

-- extremally-disconnected-connected-implies-hyperconnected
private theorem rule150 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [PreconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace

/-- pi-Base T000097. -/
public theorem T000097 (X : Type u) [TopologicalSpace X] :
    (ExtremallyDisconnected X) → (PreconnectedSpace X) → (PreirreducibleSpace X) := @rule150 X _

-- normal-hausdorff-implies-t2
private theorem rule151 (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.toT2 h1

/-- pi-Base T000098. -/
public theorem T000098 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X ∧ T2Space X) → (T1Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(TopologyByExample.ClosedRetracts X) := fun h ↦ h1 (@rule38 X _ h)
  have h3 : T2Space X := Classical.byContradiction fun h ↦ h (@rule151 X _ h0)
  exact h2 (@rule44 X _ h3)

-- r1-t0-implies-t2
private theorem rule152 (X : Type u) [TopologicalSpace X] [R1Space X] [T0Space X] :
    T2Space X :=
    TopologyByExample.t2_of_r1_t0

-- regular-implies-r1
private theorem rule153 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    R1Space X :=
    inferInstance

-- t1-implies-r0
private theorem rule154 (X : Type u) [TopologicalSpace X] [T1Space X] :
    R0Space X :=
    TopologyByExample.r0Space_of_t1Space

/-- pi-Base T000099. -/
public theorem T000099 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (NormalSpace X) → (NormalSpace X ∧ T2Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(T2Space X) := fun h ↦ h2 (@rule27 X _ h1 h)
  have h4 : TopologyByExample.DSpace X := Classical.byContradiction fun h ↦ h (@rule43 X _ h0)
  have h5 : T0Space X := Classical.byContradiction fun h ↦ h (@rule39 X _ h4)
  have h6 : ¬(R1Space X) := fun h ↦ h3 (@rule152 X _ h h5)
  have h7 : ¬(RegularSpace X) := fun h ↦ h6 (@rule153 X _ h)
  have h8 : ¬(CompletelyRegularSpace X) := fun h ↦ h7 (@rule46 X _ h)
  have h9 : ¬(R0Space X) := fun h ↦ h8 (@rule48 X _ h1 h)
  exact h9 (@rule154 X _ h0)

-- completely-normal-hausdorff-implies-t2
private theorem rule155 (X : Type u) [TopologicalSpace X] (h1 : CompletelyNormalSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.toT2 h1

/-- pi-Base T000100. -/
public theorem T000100 (X : Type u) [TopologicalSpace X] :
    (CompletelyNormalSpace X ∧ T2Space X) → (T1Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(TopologyByExample.ClosedRetracts X) := fun h ↦ h1 (@rule38 X _ h)
  have h3 : T2Space X := Classical.byContradiction fun h ↦ h (@rule155 X _ h0)
  exact h2 (@rule44 X _ h3)

-- conditions-imply-completely-normal-hausdorff
private theorem rule156 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] [T2Space X] :
    CompletelyNormalSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.intro

/-- pi-Base T000101. -/
public theorem T000101 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (CompletelyNormalSpace X) → (CompletelyNormalSpace X ∧ T2Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule47 X _ h1)
  have h4 : ¬(T2Space X) := fun h ↦ h2 (@rule156 X _ h1 h)
  have h5 : TopologyByExample.DSpace X := Classical.byContradiction fun h ↦ h (@rule43 X _ h0)
  have h6 : T0Space X := Classical.byContradiction fun h ↦ h (@rule39 X _ h5)
  have h7 : ¬(R1Space X) := fun h ↦ h4 (@rule152 X _ h h6)
  have h8 : ¬(RegularSpace X) := fun h ↦ h7 (@rule153 X _ h)
  have h9 : ¬(CompletelyRegularSpace X) := fun h ↦ h8 (@rule46 X _ h)
  have h10 : ¬(R0Space X) := fun h ↦ h9 (@rule48 X _ h3 h)
  exact h10 (@rule154 X _ h0)

-- first-countable-implies-well-based
private theorem rule157 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.RadialMore.WellBased X :=
    TopologyByExample.RadialMore.first

/-- pi-Base T000102. -/
public theorem T000102 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (TopologyByExample.RadialMore.WellBased X) := @rule157 X _

-- well-based-implies-radial
private theorem rule158 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.WellBased X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.RadialMore.radial

/-- pi-Base T000103. -/
public theorem T000103 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialMore.WellBased X) → (TopologyByExample.RadialSpace X) := @rule158 X _

-- fully-normal-implies-t1
private theorem rule159 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    T1Space X :=
    TopologyByExample.t1Space_of_fullyNormalSpace h1

/-- pi-Base T000104. -/
public theorem T000104 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FullyT4Space X ∧ T1Space X) → (T1Space X) := @rule159 X _

-- fully-t4-t1-implies-fully-normal
private theorem rule160 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] [T1Space X] :
    TopologyByExample.FullyT4Space X ∧ T1Space X :=
    TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space

/-- pi-Base T000105. -/
public theorem T000105 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (TopologyByExample.FullyT4Space X) → (TopologyByExample.FullyT4Space X ∧ T1Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule160 X _ h1 h0)

-- lindelof-countably-compact-implies-compact
private theorem rule161 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [CountablyCompactSpace X] :
    CompactSpace X :=
    LindelofSpace.compactSpace

/-- pi-Base T000106. -/
public theorem T000106 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (CountablyCompactSpace X) → (CompactSpace X) := @rule161 X _

-- countably-compact-meta-lindelof-implies-compact
private theorem rule162 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [TopologyByExample.MetaLindelofSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_meta

/-- pi-Base T000107. -/
public theorem T000107 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (TopologyByExample.MetaLindelofSpace X) → (CompactSpace X) := @rule162 X _

-- open-components-totally-disconnected-implies-discrete
private theorem rule163 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) [TotallyDisconnectedSpace X] :
    DiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_2 _ _ h1 inferInstance hn)

/-- pi-Base T000108. -/
public theorem T000108 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.OpenComponents (X)) → (TotallyDisconnectedSpace X) → (DiscreteTopology X) := @rule163 X _

-- ultraconnected-r0-implies-indiscrete
private theorem rule164 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [R0Space X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_ultraconnectedSpace_of_r0Space

/-- pi-Base T000109. -/
public theorem T000109 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (R0Space X) → (IndiscreteTopology X) := @rule164 X _

-- normal-pseudocompact-implies-limit-point-compact
private theorem rule165 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.PseudocompactSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.limitPointCompact_of_normalSpace_of_pseudocompactSpace

/-- pi-Base T000110. -/
public theorem T000110 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X) → (TopologyByExample.PseudocompactSpace X) → (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := @rule165 X _

-- completely-normal-hausdorff-implies-completely-normal
private theorem rule166 (X : Type u) [TopologicalSpace X] (h1 : CompletelyNormalSpace X ∧ T2Space X) :
    CompletelyNormalSpace X :=
    TopologyByExample.PropertyCombinations.CompletelyNormalHausdorff.toCompletelyNormal h1

/-- pi-Base T000112. -/
public theorem T000112 (X : Type u) [TopologicalSpace X] :
    (CompletelyNormalSpace X ∧ T2Space X) → (NormalSpace X ∧ T2Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompletelyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule166 X _ h0)
  have h3 : T2Space X := Classical.byContradiction fun h ↦ h (@rule155 X _ h0)
  have h4 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule47 X _ h2)
  exact h1 (@rule27 X _ h4 h3)

-- conditions-imply-tychonoff
private theorem rule167 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T2Space X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    TopologyByExample.PropertyCombinations.Tychonoff.intro

-- normal-hausdorff-implies-normal
private theorem rule168 (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) :
    NormalSpace X :=
    TopologyByExample.PropertyCombinations.NormalHausdorff.toNormal h1

/-- pi-Base T000113. -/
public theorem T000113 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X ∧ T2Space X) → (CompletelyRegularSpace X ∧ T2Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule168 X _ h0)
  have h3 : T2Space X := Classical.byContradiction fun h ↦ h (@rule151 X _ h0)
  have h4 : ¬(CompletelyRegularSpace X) := fun h ↦ h1 (@rule167 X _ h h3)
  have h5 : ¬(R0Space X) := fun h ↦ h4 (@rule48 X _ h2 h)
  have h6 : ¬(T1Space X) := fun h ↦ h5 (@rule154 X _ h)
  have h7 : ¬(TopologyByExample.ClosedRetracts X) := fun h ↦ h6 (@rule38 X _ h)
  exact h7 (@rule44 X _ h3)

-- completely-regular-t0-implies-functionally-hausdorff
private theorem rule169 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance

-- sober-implies-t0
private theorem rule170 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    T0Space X :=
    inferInstance

-- t2-implies-sober
private theorem rule171 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_t2Space

-- tychonoff-implies-completely-regular
private theorem rule172 (X : Type u) [TopologicalSpace X] (h1 : CompletelyRegularSpace X ∧ T2Space X) :
    CompletelyRegularSpace X :=
    TopologyByExample.PropertyCombinations.Tychonoff.toCompletelyRegular h1

-- tychonoff-implies-t2
private theorem rule173 (X : Type u) [TopologicalSpace X] (h1 : CompletelyRegularSpace X ∧ T2Space X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.Tychonoff.toT2 h1

/-- pi-Base T000114. -/
public theorem T000114 (X : Type u) [TopologicalSpace X] :
    (CompletelyRegularSpace X ∧ T2Space X) → (TopologyByExample.FunctionallyHausdorffSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule172 X _ h0)
  have h3 : ¬(T0Space X) := fun h ↦ h1 (@rule169 X _ h2 h)
  have h4 : ¬(TopologyByExample.SoberSpace X) := fun h ↦ h3 (@rule170 X _ h)
  have h5 : ¬(T2Space X) := fun h ↦ h4 (@rule171 X _ h)
  exact h5 (@rule173 X _ h0)

/-- pi-Base T000115. -/
public theorem T000115 (X : Type u) [TopologicalSpace X] :
    (CompletelyRegularSpace X ∧ T2Space X) → (RegularSpace X ∧ T2Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule172 X _ h0)
  have h3 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule46 X _ h2)
  have h4 : ¬(T2Space X) := fun h ↦ h1 (@rule32 X _ h3 h)
  exact h4 (@rule173 X _ h0)

-- aleph-zero-space-implies-countable-k-network
private theorem rule174 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.Networks.AlephZero.network h1

/-- pi-Base T000116. -/
public theorem T000116 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) → (TopologyByExample.CountableKNetwork X) := @rule174 X _

-- regular-hausdorff-countable-k-network-implies-aleph-zero-space
private theorem rule175 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.CountableKNetwork X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X :=
    TopologyByExample.Networks.AlephZero.intro h1

/-- pi-Base T000117. -/
public theorem T000117 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableKNetwork X) → (RegularSpace X ∧ T2Space X) → ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule175 X _ h1 h0)

-- t2-implies-t1
private theorem rule176 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance

/-- pi-Base T000118. -/
public theorem T000118 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (T1Space X) := @rule176 X _

-- t1-implies-t0
private theorem rule177 (X : Type u) [TopologicalSpace X] [T1Space X] :
    T0Space X :=
    inferInstance

/-- pi-Base T000119. -/
public theorem T000119 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (T0Space X) := @rule177 X _

/-- pi-Base T000121. -/
public theorem T000121 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (SigmaCompactSpace X) := @rule9 X _

/-- pi-Base T000122. -/
public theorem T000122 (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace X) → (LindelofSpace X) := @rule30 X _

-- lindelof-countably-paracompact-implies-paracompact
private theorem rule178 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace

/-- pi-Base T000123. -/
public theorem T000123 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (TopologyByExample.CountablyParacompactSpace X) → (ParacompactSpace X) := @rule178 X _

-- lindelof-countably-metacompact-implies-metacompact
private theorem rule179 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.metacompactSpace_of_lindelofSpace_of_countablyMetacompactSpace

/-- pi-Base T000124. -/
public theorem T000124 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (TopologyByExample.CountablyMetacompactSpace X) → (TopologyByExample.MetacompactSpace X) := @rule179 X _

-- conditions-imply-stonean
private theorem rule180 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [ExtremallyDisconnected X] :
    CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X :=
    TopologyByExample.PropertyCombinations.Stonean.intro

/-- pi-Base T000126. -/
public theorem T000126 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (T2Space X) → (ExtremallyDisconnected X) → (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) := @rule180 X _

-- lindelof-implies-weakly-lindelof
private theorem rule181 (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.WeaklyLindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.of_lindelof

/-- pi-Base T000128. -/
public theorem T000128 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (TopologyByExample.WeaklyLindelofSpace X) := @rule181 X _

-- countable-chain-condition-implies-weakly-lindelof
private theorem rule182 (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeaklyLindelofSpace X :=
    TopologyByExample.WeaklyLindelofSpace.of_ccc h1

/-- pi-Base T000129. -/
public theorem T000129 (X : Type u) [TopologicalSpace X] :
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (TopologyByExample.WeaklyLindelofSpace X) := @rule182 X _

-- sigma-locally-finite-base-implies-first-countable
private theorem rule183 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    FirstCountableTopology X :=
    inferInstance

/-- pi-Base T000130. -/
public theorem T000130 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteBase X) → (FirstCountableTopology X) := @rule183 X _

/-- pi-Base T000133. -/
public theorem T000133 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologyByExample.CechCompleteSpace X) := @rule82 X _

-- baire-nonempty-implies-second-category
private theorem rule184 (X : Type u) [TopologicalSpace X] [BaireSpace X] [Nonempty X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    TopologyByExample.not_isMeagre_univ_of_baireSpace

/-- pi-Base T000134. -/
public theorem T000134 (X : Type u) [TopologicalSpace X] :
    (BaireSpace X) → (¬(IsEmpty X)) → (¬ IsMeagre (Set.univ : Set X)) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule184 X _ h0 (not_isEmpty_iff.mp h1))

-- strongly-choquet-implies-baire
private theorem rule185 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyChoquetSpace X] :
    BaireSpace X :=
    TopologyByExample.StronglyChoquetSpace.baire

/-- pi-Base T000135. -/
public theorem T000135 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyChoquetSpace X) → (BaireSpace X) := @rule185 X _

-- regular-weakly-locally-compact-implies-baire
private theorem rule186 (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_regularSpace_of_weaklyLocallyCompactSpace

/-- pi-Base T000136. -/
public theorem T000136 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (RegularSpace X) → (BaireSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule186 X _ h1 h0)

-- sigma-locally-finite-base-implies-sigma-locally-finite-k-network
private theorem rule187 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.of_basis

/-- pi-Base T000137. -/
public theorem T000137 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteBase X) → (TopologyByExample.SigmaLocallyFiniteKNetwork X) := @rule187 X _

-- cardinality-c-implies-not-cardinality-less-than-c
private theorem rule188 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    ¬(Cardinal.mk X < Cardinal.continuum) :=
    TopologyByExample.cardinalityContinuum_not_less h1

/-- pi-Base T000138. -/
public theorem T000138 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X = Cardinal.continuum) → (¬(Cardinal.mk X < Cardinal.continuum)) := @rule188 X _

-- cardinality-c-implies-cardinality-at-most-c
private theorem rule189 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.continuum) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityContinuum_le h1

/-- pi-Base T000139. -/
public theorem T000139 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X = Cardinal.continuum) → (Cardinal.mk X ≤ Cardinal.continuum) := @rule189 X _

-- menger-implies-lindelof
private theorem rule190 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .sequence X) :
    LindelofSpace X :=
    TopologyByExample.CoverGames.menger_lindelof h1

/-- pi-Base T000140. -/
public theorem T000140 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .sequence X) → (LindelofSpace X) := @rule190 X _

-- sigma-compact-implies-sigma-relatively-compact
private theorem rule191 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    TopologyByExample.CoverGames.SigmaRelative X :=
    TopologyByExample.CoverGames.sigmaRelative_of_sigmaCompact

-- sigma-relatively-compact-implies-markov-menger
private theorem rule192 (X : Type u) [TopologicalSpace X] [TopologyByExample.CoverGames.SigmaRelative X] :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    TopologyByExample.CoverGames.markov_of_sigmaRelative

/-- pi-Base T000141. -/
public theorem T000141 (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace X) → (TopologyByExample.CoverGames.Wins .point .fin .current X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.CoverGames.SigmaRelative X := Classical.byContradiction fun h ↦ h (@rule191 X _ h0)
  exact h1 (@rule192 X _ h2)

-- completely-regular-countable-chain-condition-implies-cozero-complemented
private theorem rule193 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.completelyRegular_ccc_cozeroComplemented h2

/-- pi-Base T000142. -/
public theorem T000142 (X : Type u) [TopologicalSpace X] :
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (CompletelyRegularSpace X) → (TopologyByExample.CozeroComplementedSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule193 X _ h1 h0)

-- door-implies-t0
private theorem rule194 (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] :
    T0Space X :=
    TopologyByExample.DoorSpace.t0

/-- pi-Base T000143. -/
public theorem T000143 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DoorSpace X) → (T0Space X) := @rule194 X _

-- discrete-implies-door
private theorem rule195 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.DoorSpace X :=
    TopologyByExample.DoorSpace.of_discrete

/-- pi-Base T000144. -/
public theorem T000144 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (TopologyByExample.DoorSpace X) := @rule195 X _

-- almost-discrete-implies-scattered
private theorem rule196 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.SampleTrivialResolutions.scattered_of_almostDiscrete

-- discrete-implies-scattered
private theorem rule197 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.ScatteredSpace X :=
    inferInstance

-- door-t2-not-discrete-implies-almost-discrete
private theorem rule198 (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [T2Space X] (h3 : ¬(DiscreteTopology X)) :
    TopologyByExample.AlmostDiscreteSpace X :=
    TopologyByExample.DoorSpace.almostDiscrete h3

/-- pi-Base T000145. -/
public theorem T000145 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DoorSpace X) → (T2Space X) → (TopologyByExample.ScatteredSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(TopologyByExample.AlmostDiscreteSpace X) := fun h ↦ h2 (@rule196 X _ h)
  have h4 : ¬(DiscreteTopology X) := fun h ↦ h2 (@rule197 X _ h)
  exact h3 (@rule198 X _ h0 h1 h4)

/-- pi-Base T000146. -/
public theorem T000146 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X ∧ T2Space X) → (RegularSpace X) := @rule40 X _

-- sigma-space-implies-sigma-locally-finite-network
private theorem rule199 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.Networks.Sigma.network h1

/-- pi-Base T000147. -/
public theorem T000147 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) → (TopologyByExample.SigmaLocallyFiniteNetwork X) := @rule199 X _

/-- pi-Base T000148. -/
public theorem T000148 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (T0Space X) → (RegularSpace X ∧ T2Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(T2Space X) := fun h ↦ h2 (@rule32 X _ h0 h)
  have h4 : ¬(R1Space X) := fun h ↦ h3 (@rule152 X _ h h1)
  exact h4 (@rule153 X _ h0)

/-- pi-Base T000149. -/
public theorem T000149 (X : Type u) [TopologicalSpace X] :
    (CompletelyRegularSpace X ∧ T2Space X) → (CompletelyRegularSpace X) := @rule172 X _

-- regular-hausdorff-sigma-locally-finite-network-implies-sigma-space
private theorem rule200 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.Networks.Sigma.intro h1

/-- pi-Base T000150. -/
public theorem T000150 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteNetwork X) → (RegularSpace X ∧ T2Space X) → ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule200 X _ h1 h0)

/-- pi-Base T000151. -/
public theorem T000151 (X : Type u) [TopologicalSpace X] :
    (CompletelyRegularSpace X) → (T0Space X) → (CompletelyRegularSpace X ∧ T2Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule46 X _ h0)
  have h4 : ¬(T2Space X) := fun h ↦ h2 (@rule167 X _ h0 h)
  have h5 : ¬(R1Space X) := fun h ↦ h4 (@rule152 X _ h h1)
  exact h5 (@rule153 X _ h3)

-- perfectly-normal-t1-implies-t1
private theorem rule201 (X : Type u) [TopologicalSpace X] (h1 : PerfectlyNormalSpace X ∧ T1Space X) :
    T1Space X :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.toT1 h1

/-- pi-Base T000152. -/
public theorem T000152 (X : Type u) [TopologicalSpace X] :
    (PerfectlyNormalSpace X ∧ T1Space X) → (T1Space X) := @rule201 X _

-- conditions-imply-perfectly-normal-t1
private theorem rule202 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] [T1Space X] :
    PerfectlyNormalSpace X ∧ T1Space X :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.intro

/-- pi-Base T000153. -/
public theorem T000153 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (PerfectlyNormalSpace X) → (PerfectlyNormalSpace X ∧ T1Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule202 X _ h1 h0)

-- perfectly-normal-implies-completely-normal
private theorem rule203 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance

-- perfectly-normal-implies-r0
private theorem rule204 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace

-- perfectly-normal-t1-implies-perfectly-normal
private theorem rule205 (X : Type u) [TopologicalSpace X] (h1 : PerfectlyNormalSpace X ∧ T1Space X) :
    PerfectlyNormalSpace X :=
    TopologyByExample.PropertyCombinations.PerfectlyNormalT1.toPerfectlyNormal h1

/-- pi-Base T000154. -/
public theorem T000154 (X : Type u) [TopologicalSpace X] :
    (PerfectlyNormalSpace X ∧ T1Space X) → (CompletelyNormalSpace X ∧ T2Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : PerfectlyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule205 X _ h0)
  have h3 : CompletelyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule203 X _ h2)
  have h4 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule47 X _ h3)
  have h5 : ¬(T2Space X) := fun h ↦ h1 (@rule156 X _ h3 h)
  have h6 : R0Space X := Classical.byContradiction fun h ↦ h (@rule204 X _ h2)
  have h7 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule48 X _ h4 h6)
  have h8 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule46 X _ h7)
  have h9 : T1Space X := Classical.byContradiction fun h ↦ h (@rule201 X _ h0)
  have h10 : R1Space X := Classical.byContradiction fun h ↦ h (@rule153 X _ h8)
  have h11 : ¬(T0Space X) := fun h ↦ h5 (@rule152 X _ h10 h)
  have h12 : ¬(TopologyByExample.DSpace X) := fun h ↦ h11 (@rule39 X _ h)
  exact h12 (@rule43 X _ h9)

-- regular-implies-semiregular
private theorem rule206 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.SemiregularSpace X :=
    inferInstance

/-- pi-Base T000155. -/
public theorem T000155 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (TopologyByExample.SemiregularSpace X) := @rule206 X _

/-- pi-Base T000156. -/
public theorem T000156 (X : Type u) [TopologicalSpace X] :
    (PerfectlyNormalSpace X) → (CompletelyNormalSpace X) := @rule203 X _

-- dowker-implies-normal-hausdorff
private theorem rule207 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.DowkerSpace (X)) :
    NormalSpace X ∧ T2Space X :=
    TopologyByExample.DowkerSpace.normal h1

/-- pi-Base T000157. -/
public theorem T000157 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DowkerSpace (X)) → (NormalSpace X ∧ T2Space X) := @rule207 X _

-- dowker-implies-not-countably-paracompact
private theorem rule208 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.DowkerSpace (X)) :
    ¬(TopologyByExample.CountablyParacompactSpace X) :=
    TopologyByExample.DowkerSpace.not_countablyParacompact h1

/-- pi-Base T000158. -/
public theorem T000158 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DowkerSpace (X)) → (¬(TopologyByExample.CountablyParacompactSpace X)) := @rule208 X _

-- normal-hausdorff-not-countably-paracompact-implies-dowker
private theorem rule209 (X : Type u) [TopologicalSpace X] (h1 : NormalSpace X ∧ T2Space X) (h2 : ¬(TopologyByExample.CountablyParacompactSpace X)) :
    TopologyByExample.DowkerSpace (X) :=
    TopologyByExample.DowkerSpace.of_normal h1 h2

/-- pi-Base T000159. -/
public theorem T000159 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X ∧ T2Space X) → (¬(TopologyByExample.CountablyParacompactSpace X)) → (TopologyByExample.DowkerSpace (X)) := @rule209 X _

-- rothberger-implies-menger
private theorem rule210 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .sequence X) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- pi-Base T000160. -/
public theorem T000160 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .one .sequence X) → (TopologyByExample.CoverGames.Wins .point .fin .sequence X) := @rule210 X _

-- strategically-menger-implies-menger
private theorem rule211 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .history X) :
    TopologyByExample.CoverGames.Wins .point .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1

/-- pi-Base T000161. -/
public theorem T000161 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .history X) → (TopologyByExample.CoverGames.Wins .point .fin .sequence X) := @rule211 X _

-- markov-menger-implies-2-markov-menger
private theorem rule212 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    TopologyByExample.CoverGames.Wins .point .fin .two X :=
    TopologyByExample.CoverGames.Wins.two h1

/-- pi-Base T000162. -/
public theorem T000162 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .current X) → (TopologyByExample.CoverGames.Wins .point .fin .two X) := @rule212 X _

/-- pi-Base T000163. -/
public theorem T000163 (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace X) → (TopologyByExample.CoverGames.SigmaRelative X) := @rule191 X _

-- regular-sigma-relatively-compact-implies-sigma-compact
private theorem rule213 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.CoverGames.SigmaRelative X] :
    SigmaCompactSpace X :=
    TopologyByExample.SatE.regular_sigmaRelative_sigmaCompact

/-- pi-Base T000164. -/
public theorem T000164 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (TopologyByExample.CoverGames.SigmaRelative X) → (SigmaCompactSpace X) := @rule213 X _

-- markov-menger-implies-sigma-relatively-compact
private theorem rule214 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .current X) :
    TopologyByExample.CoverGames.SigmaRelative X :=
    TopologyByExample.CoverGames.sigmaRelative_of_markov h1

/-- pi-Base T000165. -/
public theorem T000165 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .current X) → (TopologyByExample.CoverGames.SigmaRelative X) := @rule214 X _

/-- pi-Base T000166. -/
public theorem T000166 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.SigmaRelative X) → (TopologyByExample.CoverGames.Wins .point .fin .current X) := @rule192 X _

-- 2-markov-menger-implies-strategically-menger
private theorem rule215 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .fin .two X) :
    TopologyByExample.CoverGames.Wins .point .fin .history X :=
    TopologyByExample.CoverGames.Wins.history h1

/-- pi-Base T000168. -/
public theorem T000168 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .fin .two X) → (TopologyByExample.CoverGames.Wins .point .fin .history X) := @rule215 X _

-- scattered-implies-t0
private theorem rule216 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance

/-- pi-Base T000169. -/
public theorem T000169 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace X) → (T0Space X) := @rule216 X _

-- r1-paracompact-implies-fully-t4
private theorem rule217 (X : Type u) [TopologicalSpace X] [R1Space X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4_of_r1_paracompact

/-- pi-Base T000170. -/
public theorem T000170 (X : Type u) [TopologicalSpace X] :
    (R1Space X) → (ParacompactSpace X) → (TopologyByExample.FullyT4Space X) := @rule217 X _

-- baire-hyperconnected-gdelta-points-implies-subsingleton
private theorem rule218 (X : Type u) [TopologicalSpace X] [BaireSpace X] [PreirreducibleSpace X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_baire_of_preirreducible_of_gdeltaPoints h3

-- first-countable-t1-implies-gdelta-points
private theorem rule219 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_firstCountable

-- locally-euclidean-half-space-implies-locally-metrizable
private theorem rule220 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocalModels.Variable.local_metric_space h1

-- locally-euclidean-half-space-implies-weakly-locally-compact
private theorem rule221 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) :
    WeaklyLocallyCompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_2 _ _ h1 hn)

-- locally-hausdorff-implies-t1
private theorem rule222 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    T1Space X :=
    TopologyByExample.LocallyHausdorffSpace.t1

-- locally-metrizable-implies-first-countable
private theorem rule223 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.LocallyMetrizableSpace.first_countable

-- locally-metrizable-implies-locally-hausdorff
private theorem rule224 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyMetrizableSpace.locally_hausdorff

-- locally-metrizable-implies-locally-pseudometrizable
private theorem rule225 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.of_locallyMetrizable

-- locally-pseudometrizable-weakly-locally-compact-implies-baire
private theorem rule226 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] [WeaklyLocallyCompactSpace X] :
    BaireSpace X :=
    TopologyByExample.SatK.baireSpace_of_locallyPseudoMetrizable

/-- pi-Base T000171. -/
public theorem T000171 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Variable true X) → (¬(Subsingleton X)) → (¬(PreirreducibleSpace X)) := by
  intro h0 h1 h2
  have h3 : TopologyByExample.LocallyMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule220 X _ h0)
  have h4 : WeaklyLocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule221 X _ h0)
  have h5 : FirstCountableTopology X := Classical.byContradiction fun h ↦ h (@rule223 X _ h3)
  have h6 : TopologyByExample.LocallyHausdorffSpace X := Classical.byContradiction fun h ↦ h (@rule224 X _ h3)
  have h7 : T1Space X := Classical.byContradiction fun h ↦ h (@rule222 X _ h6)
  have h8 : ∀ x : X, IsGδ ({x} : Set X) := Classical.byContradiction fun h ↦ h (@rule219 X _ h5 h7)
  have h9 : ¬(BaireSpace X) := fun h ↦ h1 (@rule218 X _ h h2 h8)
  have h10 : TopologyByExample.LocallyPseudoMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule225 X _ h3)
  exact h9 (@rule226 X _ h10 h4)

-- locally-hausdorff-implies-quasi-sober
private theorem rule227 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyHausdorffSpace X] :
    QuasiSober X :=
    TopologyByExample.LocallyHausdorffSpace.quasiSober

-- quasi-sober-t0-implies-sober
private theorem rule228 (X : Type u) [TopologicalSpace X] [QuasiSober X] [T0Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.sober_of_quasiSober

/-- pi-Base T000173. -/
public theorem T000173 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyHausdorffSpace X) → (TopologyByExample.SoberSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : QuasiSober X := Classical.byContradiction fun h ↦ h (@rule227 X _ h0)
  have h3 : T1Space X := Classical.byContradiction fun h ↦ h (@rule222 X _ h0)
  have h4 : ¬(T0Space X) := fun h ↦ h1 (@rule228 X _ h2 h)
  have h5 : ¬(TopologyByExample.DSpace X) := fun h ↦ h4 (@rule39 X _ h)
  exact h5 (@rule43 X _ h3)

/-- pi-Base T000174. -/
public theorem T000174 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SoberSpace X) → (T0Space X) := @rule170 X _

-- spectral-implies-sober
private theorem rule229 (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.Spectral.sober

/-- pi-Base T000176. -/
public theorem T000176 (X : Type u) [TopologicalSpace X] :
    (SpectralSpace X) → (TopologyByExample.SoberSpace X) := @rule229 X _

-- pseudometrizable-implies-proximal
private theorem rule230 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.ProximalSpace X :=
    TopologyByExample.ProximalSpace.of_pseudometrizable

/-- pi-Base T000177. -/
public theorem T000177 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.PseudoMetrizableSpace X) → (TopologyByExample.ProximalSpace X) := @rule230 X _

-- corson-compact-implies-proximal
private theorem rule231 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.ProximalSpace X :=
    TopologyByExample.PointGames.corson_proximal

/-- pi-Base T000178. -/
public theorem T000178 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CorsonCompactSpace X) → (TopologyByExample.ProximalSpace X) := @rule231 X _

-- perfectly-normal-implies-cozero-complemented
private theorem rule232 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.perfectlyNormal_cozeroComplemented

/-- pi-Base T000180. -/
public theorem T000180 (X : Type u) [TopologicalSpace X] :
    (PerfectlyNormalSpace X) → (TopologyByExample.CozeroComplementedSpace X) := @rule232 X _

-- metrizable-implies-locally-metrizable
private theorem rule233 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocallyMetrizableSpace.of_metrizable

/-- pi-Base T000181. -/
public theorem T000181 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace X) → (TopologyByExample.LocallyMetrizableSpace X) := @rule233 X _

-- aleph-space-implies-sigma-locally-finite-k-network
private theorem rule234 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.Networks.Aleph.network h1

/-- pi-Base T000182. -/
public theorem T000182 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) → (TopologyByExample.SigmaLocallyFiniteKNetwork X) := @rule234 X _

-- first-countable-implies-frechet-urysohn
private theorem rule235 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    FrechetUrysohnSpace X :=
    inferInstance

/-- pi-Base T000183. -/
public theorem T000183 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (FrechetUrysohnSpace X) := @rule235 X _

-- frechet-urysohn-implies-sequential
private theorem rule236 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance

/-- pi-Base T000184. -/
public theorem T000184 (X : Type u) [TopologicalSpace X] :
    (FrechetUrysohnSpace X) → (SequentialSpace X) := @rule236 X _

-- sequential-implies-countable-tightness
private theorem rule237 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.sequential_countablyTight

/-- pi-Base T000185. -/
public theorem T000185 (X : Type u) [TopologicalSpace X] :
    (SequentialSpace X) → (TopologyByExample.CountablyTightSpace X) := @rule237 X _

-- locally-countable-implies-countable-tightness
private theorem rule238 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.LocallyCountableSpace.countablyTightSpace

/-- pi-Base T000186. -/
public theorem T000186 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyCountableSpace X) → (TopologyByExample.CountablyTightSpace X) := @rule238 X _

/-- pi-Base T000187. -/
public theorem T000187 (X : Type u) [TopologicalSpace X] :
    (Finite X) → (Countable X) := @rule68 X _

-- sequentially-discrete-sequentially-compact-implies-finite
private theorem rule239 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [SeqCompactSpace X] :
    Finite X :=
    TopologyByExample.SequentiallyDiscreteSpace.finite

/-- pi-Base T000188. -/
public theorem T000188 (X : Type u) [TopologicalSpace X] :
    (SeqCompactSpace X) → (TopologyByExample.SequentiallyDiscreteSpace X) → (Finite X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule239 X _ h1 h0)

-- finite-implies-finitely-many-open-sets
private theorem rule240 (X : Type u) [TopologicalSpace X] [Finite X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologyByExample.FiniteOpens.of_finite

/-- pi-Base T000189. -/
public theorem T000189 (X : Type u) [TopologicalSpace X] :
    (Finite X) → (Finite (TopologicalSpace.Opens X)) := @rule240 X _

-- cardinality-aleph-one-implies-cardinality-at-most-c
private theorem rule241 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CardinalityAlephOne.atMostContinuum h1

/-- pi-Base T000190. -/
public theorem T000190 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X = Cardinal.aleph 1) → (Cardinal.mk X ≤ Cardinal.continuum) := @rule241 X _

-- cardinality-aleph-one-implies-uncountable
private theorem rule242 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph 1) :
    ¬(Countable X) :=
    TopologyByExample.CardinalityAlephOne.not_countable h1

/-- pi-Base T000191. -/
public theorem T000191 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X = Cardinal.aleph 1) → (¬(Countable X)) := @rule242 X _

-- t2-implies-locally-hausdorff
private theorem rule243 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyHausdorffSpace.of_t2

/-- pi-Base T000193. -/
public theorem T000193 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (TopologyByExample.LocallyHausdorffSpace X) := @rule243 X _

/-- pi-Base T000195. -/
public theorem T000195 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyHausdorffSpace X) → (T1Space X) := @rule222 X _

-- weakly-locally-compact-t2-implies-cech-complete
private theorem rule244 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] :
    TopologyByExample.CechCompleteSpace X :=
    TopologyByExample.CechCompleteSpace.of_weaklyLocallyCompact

/-- pi-Base T000196. -/
public theorem T000196 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (T2Space X) → (TopologyByExample.CechCompleteSpace X) := @rule244 X _

-- regular-hausdorff-sigma-locally-finite-k-network-implies-aleph-space
private theorem rule245 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.SigmaLocallyFiniteKNetwork X] :
    (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.Networks.Aleph.intro h1

/-- pi-Base T000197. -/
public theorem T000197 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteKNetwork X) → (RegularSpace X ∧ T2Space X) → ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule245 X _ h1 h0)

-- finitely-many-open-sets-implies-noetherian
private theorem rule246 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.FiniteOpens.noetherian h1

/-- pi-Base T000198. -/
public theorem T000198 (X : Type u) [TopologicalSpace X] :
    (Finite (TopologicalSpace.Opens X)) → (TopologicalSpace.NoetherianSpace X) := @rule246 X _

-- polish-implies-separable
private theorem rule247 (X : Type u) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.toSeparable h1

/-- pi-Base T000199. -/
public theorem T000199 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologicalSpace.SeparableSpace X) := @rule247 X _

-- polish-implies-completely-metrizable
private theorem rule248 (X : Type u) [TopologicalSpace X] (h1 : TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.toCompletelyMetrizable h1

/-- pi-Base T000200. -/
public theorem T000200 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologicalSpace.IsCompletelyMetrizableSpace X) := @rule248 X _

-- conditions-imply-polish
private theorem rule249 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.PropertyCombinations.Polish.intro

/-- pi-Base T000201. -/
public theorem T000201 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (TopologicalSpace.IsCompletelyMetrizableSpace X) → (TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) := @rule249 X _

-- cech-complete-perfectly-normal-implies-first-countable
private theorem rule250 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_cech_perfectlyNormal

-- compact-t2-scattered-first-countable-implies-countable
private theorem rule251 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologyByExample.ScatteredSpace X] [FirstCountableTopology X] :
    Countable X :=
    TopologyByExample.CompactHausdorff.compact_t2_scattered_firstCountable_countable

-- cw-complex-implies-perfectly-normal
private theorem rule252 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.CWComplexes.cw_perfectlyNormal

-- cw-complex-implies-t2
private theorem rule253 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    T2Space X :=
    TopologyByExample.CWComplexes.cw_t2

-- cw-complex-omega-rothberger-implies-homogeneous
private theorem rule254 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.HomogeneousSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T441 _ _ inferInstance hn h2)

-- discrete-implies-cw-complex
private theorem rule255 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.CWComplexSpace X :=
    TopologyByExample.CWComplexes.discrete_cwComplexSpace

/-- pi-Base T000204. -/
public theorem T000204 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (TopologyByExample.HomogeneousSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(TopologyByExample.BihomogeneousSpace X) := fun h ↦ h1 (@rule80 X _ h)
  have h3 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := fun h ↦ h2 (@rule79 X _ h)
  have h4 : TopologicalSpace.IsCompletelyMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule83 X _ h0)
  have h5 : TopologyByExample.CechCompleteSpace X := Classical.byContradiction fun h ↦ h (@rule82 X _ h4)
  have h6 : TopologyByExample.CWComplexSpace X := Classical.byContradiction fun h ↦ h (@rule255 X _ h0)
  have h7 : PerfectlyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule252 X _ h6)
  have h8 : FirstCountableTopology X := Classical.byContradiction fun h ↦ h (@rule250 X _ h5 h7)
  have h9 : T2Space X := Classical.byContradiction fun h ↦ h (@rule253 X _ h6)
  have h10 : ¬(TopologyByExample.CoverGames.Wins .omega .one .sequence X) := fun h ↦ h1 (@rule254 X _ h6 h)
  have h11 : ¬(Countable X) := fun h ↦ h10 (@rule62 X _ h)
  have h12 : TopologyByExample.ScatteredSpace X := Classical.byContradiction fun h ↦ h (@rule197 X _ h0)
  have h13 : ¬(CompactSpace X) := fun h ↦ h11 (@rule251 X _ h h9 h12 h8)
  have h14 : IsEmpty X := Classical.byContradiction fun h ↦ h3 (@rule85 X _ h0 (not_isEmpty_iff.mp h))
  have h15 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule64 X _ h14)
  have h16 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule57 X _ h h15
  have h17 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h16 (@rule56 X _ h)
  have h18 : ¬(Finite X) := fun h ↦ h13 (@rule67 X _ h)
  exact h17 (@rule71 X _ h18)

-- radial-implies-pseudoradial
private theorem rule256 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] :
    TopologyByExample.RadialMore.Pseudo X :=
    TopologyByExample.RadialMore.pseudo_radial

/-- pi-Base T000205. -/
public theorem T000205 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialSpace X) → (TopologyByExample.RadialMore.Pseudo X) := @rule256 X _

-- frechet-urysohn-implies-radial
private theorem rule257 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial

/-- pi-Base T000206. -/
public theorem T000206 (X : Type u) [TopologicalSpace X] :
    (FrechetUrysohnSpace X) → (TopologyByExample.RadialSpace X) := @rule257 X _

-- sequential-implies-pseudoradial
private theorem rule258 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.RadialMore.Pseudo X :=
    TopologyByExample.RadialMore.pseudo_seq

/-- pi-Base T000207. -/
public theorem T000207 (X : Type u) [TopologicalSpace X] :
    (SequentialSpace X) → (TopologyByExample.RadialMore.Pseudo X) := @rule258 X _

-- discrete-indiscrete-implies-subsingleton
private theorem rule259 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [IndiscreteTopology X] :
    Subsingleton X :=
    subsingleton_iff_discrete_and_indiscrete.2 ⟨inferInstance, inferInstance⟩

-- homogeneous-has-isolated-point-implies-discrete
private theorem rule260 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasIsolatedPoint X] :
    DiscreteTopology X :=
    TopologyByExample.PolishSpaces.homogeneous_hasIsolatedPoint_discrete

-- indiscrete-nonempty-implies-admits-topological-group-structure
private theorem rule261 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [Nonempty X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.indiscrete_nonempty_admitsTopologicalGroupStructure

/-- pi-Base T000208. -/
public theorem T000208 (X : Type u) [TopologicalSpace X] :
    (IndiscreteTopology X) → (¬(Subsingleton X)) → (¬(TopologyByExample.HasIsolatedPoint X)) := by
  intro h0 h1 h2
  have h3 : ¬(DiscreteTopology X) := fun h ↦ h1 (@rule259 X _ h h0)
  have h4 : ¬(IsEmpty X) := fun h ↦ h1 (@rule64 X _ h)
  have h5 : ¬(TopologyByExample.HomogeneousSpace X) := fun h ↦ h3 (@rule260 X _ h h2)
  have h6 : ¬(TopologyByExample.BihomogeneousSpace X) := fun h ↦ h5 (@rule80 X _ h)
  have h7 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := fun h ↦ h6 (@rule79 X _ h)
  exact h7 (@rule261 X _ h0 (not_isEmpty_iff.mp h4))

/-- pi-Base T000209. -/
public theorem T000209 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasIsolatedPoint X) → (TopologyByExample.HomogeneousSpace X) → (DiscreteTopology X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule260 X _ h1 h0)

-- radial-countable-tightness-implies-frechet-urysohn
private theorem rule262 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X] [TopologyByExample.CountablyTightSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.radial_countablyTight_frechetUrysohn

/-- pi-Base T000211. -/
public theorem T000211 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.RadialSpace X) → (FrechetUrysohnSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule262 X _ h1 h0)

-- countable-first-countable-implies-second-countable
private theorem rule263 (X : Type u) [TopologicalSpace X] [Countable X] [FirstCountableTopology X] :
    SecondCountableTopology X :=
    inferInstance

/-- pi-Base T000212. -/
public theorem T000212 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (FirstCountableTopology X) → (SecondCountableTopology X) := @rule263 X _

-- collectionwise-normal-implies-normal
private theorem rule264 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] :
    NormalSpace X :=
    inferInstance

/-- pi-Base T000213. -/
public theorem T000213 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CollectionwiseNormalSpace X) → (NormalSpace X) := @rule264 X _

-- fully-t4-implies-strongly-collectionwise-normal
private theorem rule265 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    TopologyByExample.StronglyCollectionwiseNormalSpace X :=
    TopologyByExample.strongCollectionwise_of_fullyT4

/-- pi-Base T000214. -/
public theorem T000214 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FullyT4Space X) → (TopologyByExample.StronglyCollectionwiseNormalSpace X) := @rule265 X _

-- corson-compact-implies-frechet-urysohn
private theorem rule266 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_frechetUrysohn

/-- pi-Base T000215. -/
public theorem T000215 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CorsonCompactSpace X) → (FrechetUrysohnSpace X) := @rule266 X _

-- well-based-countable-tightness-implies-first-countable
private theorem rule267 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.WellBased X] [TopologyByExample.CountablyTightSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.RadialMore.tight

/-- pi-Base T000217. -/
public theorem T000217 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.RadialMore.WellBased X) → (FirstCountableTopology X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule267 X _ h1 h0)

-- discrete-implies-locally-finite
private theorem rule268 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.LocallyFiniteSpace.of_discrete

/-- pi-Base T000218. -/
public theorem T000218 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (TopologyByExample.LocallyFiniteSpace X) := @rule268 X _

-- compact-metrizable-implies-eberlein-compact
private theorem rule269 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.EberleinCompactSpace X :=
    TopologyByExample.CompactHausdorff.compact_metrizable_eberleinCompact

/-- pi-Base T000219. -/
public theorem T000219 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace X) → (CompactSpace X) → (TopologyByExample.EberleinCompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule269 X _ h1 h0)

-- eberlein-compact-implies-corson-compact
private theorem rule270 (X : Type u) [TopologicalSpace X] [TopologyByExample.EberleinCompactSpace X] :
    TopologyByExample.CorsonCompactSpace X :=
    TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact

/-- pi-Base T000220. -/
public theorem T000220 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EberleinCompactSpace X) → (TopologyByExample.CorsonCompactSpace X) := @rule270 X _

-- countable-sets-closed-implies-sequentially-discrete
private theorem rule271 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r6_1 _ _ inferInstance hn)

-- sequentially-discrete-implies-totally-path-disconnected
private theorem rule272 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.totallyPathDisconnectedSpace

/-- pi-Base T000221. -/
public theorem T000221 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSetsClosed X) → (T1Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.SequentiallyDiscreteSpace X := Classical.byContradiction fun h ↦ h (@rule271 X _ h0)
  have h3 : TopologyByExample.TotallyPathDisconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule272 X _ h2)
  exact h1 (@rule102 X _ h3)

-- countable-sets-closed-implies-anticompact
private theorem rule273 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.CountableSetsClosed.anticompact

/-- pi-Base T000222. -/
public theorem T000222 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSetsClosed X) → (TopologyByExample.AnticompactSpace X) := @rule273 X _

-- sequential-countably-compact-implies-sequentially-compact
private theorem rule274 (X : Type u) [TopologicalSpace X] [SequentialSpace X] [CountablyCompactSpace X] :
    SeqCompactSpace X :=
    inferInstance

/-- pi-Base T000223. -/
public theorem T000223 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (SequentialSpace X) → (SeqCompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule274 X _ h1 h0)

-- regular-weakly-locally-compact-implies-locally-relatively-compact
private theorem rule275 (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    TopologyByExample.LocallyRelativelyCompactSpace X :=
    TopologyByExample.LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_regularSpace

/-- pi-Base T000224. -/
public theorem T000224 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (RegularSpace X) → (TopologyByExample.LocallyRelativelyCompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule275 X _ h1 h0)

-- first-countable-p-space-implies-alexandrov
private theorem rule276 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.PSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_pSpace_alexandrovDiscrete

/-- pi-Base T000225. -/
public theorem T000225 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (TopologyByExample.PSpace X) → (AlexandrovDiscrete X) := @rule276 X _

-- unique-sequential-limits-implies-t1
private theorem rule277 (X : Type u) [TopologicalSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    T1Space X :=
    TopologyByExample.t1Space_of_uniqueSequentialLimitsSpace

/-- pi-Base T000226. -/
public theorem T000226 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UniqueSequentialLimitsSpace X) → (T1Space X) := @rule277 X _

-- kc-space-implies-weak-hausdorff
private theorem rule278 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.WeakHausdorffSpace X :=
    TopologyByExample.weakHausdorff_of_kc

/-- pi-Base T000227. -/
public theorem T000227 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.KCSpace X) → (TopologyByExample.WeakHausdorffSpace X) := @rule278 X _

-- t2-implies-k1-hausdorff
private theorem rule279 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    TopologyByExample.CompactTests.t2_k1h

/-- pi-Base T000228. -/
public theorem T000228 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (TopologyByExample.CompactTests.KOneHausdorff X) := @rule279 X _

-- weak-hausdorff-implies-k2-hausdorff
private theorem rule280 (X : Type u) [TopologicalSpace X] [TopologyByExample.WeakHausdorffSpace X] :
    TopologyByExample.CompactTests.KTwoHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f15_1 _ _ inferInstance hn)

/-- pi-Base T000229. -/
public theorem T000229 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WeakHausdorffSpace X) → (TopologyByExample.CompactTests.KTwoHausdorff X) := @rule280 X _

-- first-countable-unique-sequential-limits-implies-t2
private theorem rule281 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    T2Space X :=
    TopologyByExample.t2Space_of_firstCountableTopology_of_uniqueSequentialLimitsSpace

/-- pi-Base T000230. -/
public theorem T000230 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (TopologyByExample.UniqueSequentialLimitsSpace X) → (T2Space X) := @rule281 X _

-- embeddable-in-real-line-implies-embeddable-in-euclidean-space
private theorem rule282 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    TopologyByExample.EuclideanEmbeddable X :=
    TopologyByExample.EuclideanEmbeddable.of_real_line

/-- pi-Base T000231. -/
public theorem T000231 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EmbeddableInRealLine X) → (TopologyByExample.EuclideanEmbeddable X) := @rule282 X _

-- embeddable-in-real-line-tpd-implies-zero-dim
private theorem rule283 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddableInRealLine X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PolishSpaces.embeddableInRealLine_totallyPathDisconnected_zeroDimensional

/-- pi-Base T000232. -/
public theorem T000232 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TotallyPathDisconnectedSpace X) → (TopologyByExample.EmbeddableInRealLine X) → (ZeroDimensionalSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule283 X _ h1 h0)

-- completely-metrizable-locally-connected-implies-locally-path-connected
private theorem rule284 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] [LocallyConnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected

-- connected-embeddable-in-real-line-implies-linearly-orderable
private theorem rule285 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.PolishSpaces.connected_embeddableInRealLine_linearlyOrderable

-- connected-embeddable-in-real-line-implies-locally-connected
private theorem rule286 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] :
    LocallyConnectedSpace X :=
    TopologyByExample.PolishSpaces.connected_embeddableInRealLine_locallyConnected

-- connected-nonempty-embeddable-in-real-line-implies-contractible
private theorem rule287 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.EmbeddableInRealLine X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.PolishSpaces.connected_nonempty_embeddableInRealLine_contractible

-- contractible-linearly-orderable-implies-completely-metrizable
private theorem rule288 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.isCompletelyMetrizableSpace_of_contractibleSpace_orderTopology

/-- pi-Base T000233. -/
public theorem T000233 (X : Type u) [TopologicalSpace X] :
    (PreconnectedSpace X) → (TopologyByExample.EmbeddableInRealLine X) → (LocallyPathConnectedSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(AlexandrovDiscrete X) := fun h ↦ h2 (@rule90 X _ h)
  have h4 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := Classical.byContradiction fun h ↦ h (@rule285 X _ h0 h1)
  have h5 : LocallyConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule286 X _ h0 h1)
  have h6 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) := fun h ↦ h2 (@rule284 X _ h h5)
  have h7 : ¬(ContractibleSpace X) := fun h ↦ h6 (@rule288 X _ h h4)
  have h8 : IsEmpty X := Classical.byContradiction fun h ↦ h7 (@rule287 X _ h0 h1 (not_isEmpty_iff.mp h))
  have h9 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule64 X _ h8)
  have h10 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule57 X _ h h9
  have h11 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h10 (@rule56 X _ h)
  have h12 : ¬(Finite X) := fun h ↦ h3 (@rule65 X _ h)
  exact h11 (@rule71 X _ h12)

-- strongly-kc-implies-kc-space
private theorem rule289 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyKCSpace X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.kc_of_stronglyKC

/-- pi-Base T000234. -/
public theorem T000234 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyKCSpace X) → (TopologyByExample.KCSpace X) := @rule289 X _

-- hemicompact-implies-sigma-compact
private theorem rule290 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    SigmaCompactSpace X :=
    TopologyByExample.CompactTests.hemi_sigma

/-- pi-Base T000237. -/
public theorem T000237 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.Hemicompact X) → (SigmaCompactSpace X) := @rule290 X _

-- countable-implies-locally-countable
private theorem rule291 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.LocallyCountableSpace X :=
    TopologyByExample.LocallyCountableSpace.of_countable

/-- pi-Base T000238. -/
public theorem T000238 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (TopologyByExample.LocallyCountableSpace X) := @rule291 X _

-- compact-metrizable-implies-dyadic
private theorem rule292 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.DyadicSpace X :=
    TopologyByExample.CompactHausdorff.compact_metrizable_dyadic

-- connected-locally-arc-connected-hausdorff-implies-arc-connected
private theorem rule293 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.LocallyArcConnectedSpace X] [T2Space X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnectedSpace_of_preconnected_locallyArcConnected

-- dyadic-implies-t2
private theorem rule294 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X] :
    T2Space X :=
    TopologyByExample.CompactHausdorff.dyadic_t2

-- hausdorff-locally-path-connected-implies-locally-arc-connected
private theorem rule295 (X : Type u) [TopologicalSpace X] [T2Space X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    TopologyByExample.locallyArcConnectedSpace_of_t2_locallyPathConnected

/-- pi-Base T000239. -/
public theorem T000239 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (PreconnectedSpace X) → (LocallyConnectedSpace X) → (TopologicalSpace.MetrizableSpace X) → (TopologyByExample.ArcConnectedSpace X) := by
  intro h0 h1 h2 h3
  apply Classical.byContradiction
  intro h4
  have h5 : WeaklyLocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule10 X _ h0)
  have h6 : TopologyByExample.DyadicSpace X := Classical.byContradiction fun h ↦ h (@rule292 X _ h0 h3)
  have h7 : T2Space X := Classical.byContradiction fun h ↦ h (@rule294 X _ h6)
  have h8 : ¬(TopologyByExample.LocallyArcConnectedSpace X) := fun h ↦ h4 (@rule293 X _ h1 h h7)
  have h9 : ¬(LocallyPathConnectedSpace X) := fun h ↦ h8 (@rule295 X _ h7 h)
  have h10 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) := fun h ↦ h9 (@rule284 X _ h h2)
  exact h10 (@rule121 X _ h3 h5)

-- aleph-zero-space-implies-regular-hausdorff
private theorem rule296 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.AlephZero.regularHausdorff h1

/-- pi-Base T000241. -/
public theorem T000241 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) → ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.CountableKNetwork X := Classical.byContradiction fun h ↦ h (@rule174 X _ h0)
  have h3 : RegularSpace X ∧ T2Space X := Classical.byContradiction fun h ↦ h (@rule296 X _ h0)
  have h4 : TopologyByExample.CountableNetwork X := Classical.byContradiction fun h ↦ h (@rule12 X _ h2)
  exact h1 (@rule118 X _ h3 h4)

-- cosmic-implies-regular-hausdorff
private theorem rule297 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Cosmic.regularHausdorff h1

/-- pi-Base T000242. -/
public theorem T000242 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableNetwork X) → ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.CountableNetwork X := Classical.byContradiction fun h ↦ h (@rule108 X _ h0)
  have h3 : RegularSpace X ∧ T2Space X := Classical.byContradiction fun h ↦ h (@rule297 X _ h0)
  have h4 : TopologyByExample.SigmaLocallyFiniteNetwork X := Classical.byContradiction fun h ↦ h (@rule34 X _ h2)
  exact h1 (@rule200 X _ h3 h4)

-- countable-k-network-implies-sigma-locally-finite-k-network
private theorem rule298 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableKNetwork X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.of_countable

/-- pi-Base T000243. -/
public theorem T000243 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) → ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.CountableKNetwork X := Classical.byContradiction fun h ↦ h (@rule174 X _ h0)
  have h3 : RegularSpace X ∧ T2Space X := Classical.byContradiction fun h ↦ h (@rule296 X _ h0)
  have h4 : TopologyByExample.SigmaLocallyFiniteKNetwork X := Classical.byContradiction fun h ↦ h (@rule298 X _ h2)
  exact h1 (@rule245 X _ h3 h4)

-- aleph-space-implies-regular-hausdorff
private theorem rule299 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Networks.Aleph.regularHausdorff h1

/-- pi-Base T000244. -/
public theorem T000244 (X : Type u) [TopologicalSpace X] :
    ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteKNetwork X) → ((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.SigmaLocallyFiniteNetwork X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : RegularSpace X ∧ T2Space X := Classical.byContradiction fun h ↦ h (@rule299 X _ h0)
  have h3 : TopologyByExample.SigmaLocallyFiniteKNetwork X := Classical.byContradiction fun h ↦ h (@rule234 X _ h0)
  have h4 : ¬(TopologyByExample.SigmaLocallyFiniteNetwork X) := fun h ↦ h1 (@rule200 X _ h2 h)
  exact h4 (@rule45 X _ h3)

-- locally-compact-implies-weakly-locally-compact
private theorem rule300 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_locallyCompactSpace

/-- pi-Base T000245. -/
public theorem T000245 (X : Type u) [TopologicalSpace X] :
    (LocallyCompactSpace X) → (WeaklyLocallyCompactSpace X) := @rule300 X _

-- regular-weakly-locally-compact-implies-locally-compact
private theorem rule301 (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    LocallyCompactSpace X :=
    TopologyByExample.locallyCompactSpace_of_regularSpace_of_weaklyLocallyCompactSpace

/-- pi-Base T000246. -/
public theorem T000246 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (RegularSpace X) → (LocallyCompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule301 X _ h1 h0)

/-- pi-Base T000247. -/
public theorem T000247 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (IndiscreteTopology X) → (Subsingleton X) := @rule259 X _

-- subsingleton-implies-discrete
private theorem rule302 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    DiscreteTopology X :=
    inferInstance

/-- pi-Base T000248. -/
public theorem T000248 (X : Type u) [TopologicalSpace X] :
    (Subsingleton X) → (DiscreteTopology X) := @rule302 X _

-- subsingleton-implies-indiscrete
private theorem rule303 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    IndiscreteTopology X :=
    inferInstance

/-- pi-Base T000249. -/
public theorem T000249 (X : Type u) [TopologicalSpace X] :
    (Subsingleton X) → (IndiscreteTopology X) := @rule303 X _

-- subsingleton-implies-finite
private theorem rule304 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    Finite X :=
    inferInstance

/-- pi-Base T000250. -/
public theorem T000250 (X : Type u) [TopologicalSpace X] :
    (¬(Finite X)) → (¬(Subsingleton X)) := by
  intro h0 h1
  exact h0 (@rule304 X _ h1)

-- indiscrete-implies-finitely-many-open-sets
private theorem rule305 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologyByExample.FiniteOpens.of_indiscrete

/-- pi-Base T000251. -/
public theorem T000251 (X : Type u) [TopologicalSpace X] :
    (IndiscreteTopology X) → (Finite (TopologicalSpace.Opens X)) := @rule305 X _

/-- pi-Base T000252. -/
public theorem T000252 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PartitionTopologySpace X) → (TopologicalSpace.PseudoMetrizableSpace X) := @rule96 X _

-- indiscrete-t0-implies-subsingleton
private theorem rule306 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] [T0Space X] :
    Subsingleton X :=
    subsingleton_iff_indiscreteTopology.2 inferInstance

/-- pi-Base T000253. -/
public theorem T000253 (X : Type u) [TopologicalSpace X] :
    (¬(Subsingleton X)) → (T0Space X) → (¬(IndiscreteTopology X)) := by
  intro h0 h1 h2
  exact h0 (@rule306 X _ h2 h1)

-- hereditarily-lindelof-implies-lindelof
private theorem rule307 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    LindelofSpace X :=
    inferInstance

/-- pi-Base T000254. -/
public theorem T000254 (X : Type u) [TopologicalSpace X] :
    (HereditarilyLindelofSpace X) → (LindelofSpace X) := @rule307 X _

-- gdelta-space-lindelof-implies-hereditarily-lindelof
private theorem rule308 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] [LindelofSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.GDeltaSpace.hereditarilyLindelof

/-- pi-Base T000255. -/
public theorem T000255 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (TopologyByExample.GDeltaSpace X) → (HereditarilyLindelofSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule308 X _ h1 h0)

-- perfectly-normal-implies-gdelta-space
private theorem rule309 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.GDeltaSpace.of_perfectlyNormal

/-- pi-Base T000256. -/
public theorem T000256 (X : Type u) [TopologicalSpace X] :
    (PerfectlyNormalSpace X) → (TopologyByExample.GDeltaSpace X) := @rule309 X _

-- normal-gdelta-space-implies-perfectly-normal
private theorem rule310 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.GDeltaSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.GDeltaSpace.perfectlyNormal

/-- pi-Base T000257. -/
public theorem T000257 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X) → (TopologyByExample.GDeltaSpace X) → (PerfectlyNormalSpace X) := @rule310 X _

-- regular-hereditarily-lindelof-implies-perfectly-normal
private theorem rule311 (X : Type u) [TopologicalSpace X] [RegularSpace X] [HereditarilyLindelofSpace X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

/-- pi-Base T000258. -/
public theorem T000258 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (HereditarilyLindelofSpace X) → (PerfectlyNormalSpace X) := @rule311 X _

/-- pi-Base T000259. -/
public theorem T000259 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (TopologyByExample.CountableNetwork X) := @rule24 X _

-- countable-network-implies-hereditarily-lindelof
private theorem rule312 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.CountableNetwork.hereditarilyLindelof

/-- pi-Base T000260. -/
public theorem T000260 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableNetwork X) → (HereditarilyLindelofSpace X) := @rule312 X _

-- countable-r0-implies-gdelta-space
private theorem rule313 (X : Type u) [TopologicalSpace X] [Countable X] [R0Space X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.GDeltaSpace.of_countable

/-- pi-Base T000261. -/
public theorem T000261 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (R0Space X) → (TopologyByExample.GDeltaSpace X) := @rule313 X _

-- r1-hyperconnected-implies-indiscrete
private theorem rule314 (X : Type u) [TopologicalSpace X] [R1Space X] [PreirreducibleSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscrete_of_r1_preirreducible

/-- pi-Base T000262. -/
public theorem T000262 (X : Type u) [TopologicalSpace X] :
    (R1Space X) → (PreirreducibleSpace X) → (IndiscreteTopology X) := @rule314 X _

-- hereditarily-lindelof-scattered-implies-countable
private theorem rule315 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] [TopologyByExample.ScatteredSpace X] :
    Countable X :=
    TopologyByExample.ScatteredSpace.countable

/-- pi-Base T000263. -/
public theorem T000263 (X : Type u) [TopologicalSpace X] :
    (HereditarilyLindelofSpace X) → (TopologyByExample.ScatteredSpace X) → (Countable X) := @rule315 X _

-- metrizable-implies-pseudometrizable
private theorem rule316 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    inferInstance

/-- pi-Base T000264. -/
public theorem T000264 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace X) → (TopologicalSpace.PseudoMetrizableSpace X) := @rule316 X _

-- pseudometrizable-t0-implies-metrizable
private theorem rule317 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] [T0Space X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance

/-- pi-Base T000265. -/
public theorem T000265 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.PseudoMetrizableSpace X) → (T0Space X) → (TopologicalSpace.MetrizableSpace X) := @rule317 X _

-- finite-implies-locally-finite
private theorem rule318 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.LocallyFiniteSpace.of_finite

/-- pi-Base T000266. -/
public theorem T000266 (X : Type u) [TopologicalSpace X] :
    (Finite X) → (TopologyByExample.LocallyFiniteSpace X) := @rule318 X _

-- alexandrov-t1-implies-discrete
private theorem rule319 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance

/-- pi-Base T000267. -/
public theorem T000267 (X : Type u) [TopologicalSpace X] :
    (AlexandrovDiscrete X) → (T1Space X) → (DiscreteTopology X) := @rule319 X _

-- pseudometrizable-implies-perfectly-normal
private theorem rule320 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    PerfectlyNormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f11_1 _ _ inferInstance hn)

/-- pi-Base T000268. -/
public theorem T000268 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.PseudoMetrizableSpace X) → (PerfectlyNormalSpace X) := @rule320 X _

-- t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional
private theorem rule321 (X : Type u) [TopologicalSpace X] [T2Space X] [TotallyDisconnectedSpace X] [WeaklyLocallyCompactSpace X] :
    ZeroDimensionalSpace X :=
    inferInstance

/-- pi-Base T000269. -/
public theorem T000269 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (T2Space X) → (TotallyDisconnectedSpace X) → (ZeroDimensionalSpace X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  exact h3 (@rule321 X _ h1 h2 h0)

-- second-countable-implies-first-countable
private theorem rule322 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    FirstCountableTopology X :=
    inferInstance

/-- pi-Base T000270. -/
public theorem T000270 (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology X) → (FirstCountableTopology X) := @rule322 X _

-- second-countable-implies-countable-k-network
private theorem rule323 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.CountableKNetwork.of_secondCountable

/-- pi-Base T000271. -/
public theorem T000271 (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology X) → (TopologyByExample.CountableKNetwork X) := @rule323 X _

-- second-countable-implies-k-lindelof
private theorem rule324 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k4_1 _ _ inferInstance hn)

/-- pi-Base T000272. -/
public theorem T000272 (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology X) → (TopologyByExample.CoverGames.CountableSubcover .compact X) := @rule324 X _

-- go-space-implies-monotonically-normal
private theorem rule325 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    TopologyByExample.SatV2.monotonicallyNormal_of_generalizedOrdered

-- go-space-implies-t2
private theorem rule326 (X : Type u) [TopologicalSpace X] [TopologyByExample.GeneralizedOrderedSpace X] :
    T2Space X :=
    TopologyByExample.t2_of_go

-- hereditarily-collectionwise-normal-implies-completely-normal
private theorem rule327 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormal_of_hereditaryCollectionwise

-- monotonically-normal-implies-hereditarily-collectionwise-normal
private theorem rule328 (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwise_of_monotoneNormal

/-- pi-Base T000273. -/
public theorem T000273 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (CompletelyNormalSpace X ∧ T2Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.MonotonicallyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule325 X _ h0)
  have h3 : T2Space X := Classical.byContradiction fun h ↦ h (@rule326 X _ h0)
  have h4 : ¬(CompletelyNormalSpace X) := fun h ↦ h1 (@rule156 X _ h h3)
  have h5 : ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace X) := fun h ↦ h4 (@rule327 X _ h)
  exact h5 (@rule328 X _ h2)

-- discrete-implies-linearly-orderable
private theorem rule329 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.discrete_linearlyOrderable

/-- pi-Base T000274. -/
public theorem T000274 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) := @rule329 X _

-- linearly-orderable-connected-separable-implies-second-countable
private theorem rule330 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologicalSpace.SeparableSpace X] (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_linearlyOrderable_of_preconnected_of_separable h3

/-- pi-Base T000275. -/
public theorem T000275 (X : Type u) [TopologicalSpace X] :
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (PreconnectedSpace X) → (TopologicalSpace.SeparableSpace X) → (SecondCountableTopology X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  exact h3 (@rule330 X _ h1 h2 h0)

-- hereditarily-lindelof-implies-countable-spread
private theorem rule331 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilyLindelof

/-- pi-Base T000276. -/
public theorem T000276 (X : Type u) [TopologicalSpace X] :
    (HereditarilyLindelofSpace X) → (TopologyByExample.CountableSpread X) := @rule331 X _

-- first-countable-hemicompact-implies-weakly-locally-compact
private theorem rule332 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] [TopologyByExample.CompactTests.Hemicompact X] :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.CompactTests.first_hemi

/-- pi-Base T000279. -/
public theorem T000279 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.Hemicompact X) → (FirstCountableTopology X) → (WeaklyLocallyCompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule332 X _ h1 h0)

-- t2-implies-r1
private theorem rule333 (X : Type u) [TopologicalSpace X] [T2Space X] :
    R1Space X :=
    inferInstance

/-- pi-Base T000281. -/
public theorem T000281 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (R1Space X) := @rule333 X _

/-- pi-Base T000282. -/
public theorem T000282 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (R1Space X) := @rule153 X _

/-- pi-Base T000283. -/
public theorem T000283 (X : Type u) [TopologicalSpace X] :
    (R1Space X) → (T0Space X) → (T2Space X) := @rule152 X _

-- alexandrov-implies-locally-compact
private theorem rule334 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    LocallyCompactSpace X :=
    inferInstance

/-- pi-Base T000284. -/
public theorem T000284 (X : Type u) [TopologicalSpace X] :
    (AlexandrovDiscrete X) → (LocallyCompactSpace X) := @rule334 X _

-- alexandrov-implies-first-countable
private theorem rule335 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    FirstCountableTopology X :=
    inferInstance

/-- pi-Base T000285. -/
public theorem T000285 (X : Type u) [TopologicalSpace X] :
    (AlexandrovDiscrete X) → (FirstCountableTopology X) := @rule335 X _

-- r1-implies-r0
private theorem rule336 (X : Type u) [TopologicalSpace X] [R1Space X] :
    R0Space X :=
    inferInstance

/-- pi-Base T000286. -/
public theorem T000286 (X : Type u) [TopologicalSpace X] :
    (R1Space X) → (R0Space X) := @rule336 X _

/-- pi-Base T000287. -/
public theorem T000287 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (R0Space X) := @rule154 X _

-- r0-t0-implies-t1
private theorem rule337 (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance

/-- pi-Base T000288. -/
public theorem T000288 (X : Type u) [TopologicalSpace X] :
    (R0Space X) → (T0Space X) → (T1Space X) := @rule337 X _

-- gdelta-space-implies-r0
private theorem rule338 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] :
    R0Space X :=
    TopologyByExample.GDeltaSpace.r0

/-- pi-Base T000289. -/
public theorem T000289 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GDeltaSpace X) → (R0Space X) := @rule338 X _

-- topological-manifold-with-boundary-implies-locally-n-euclidean-half-space
private theorem rule339 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.dimension h1

/-- pi-Base T000290. -/
public theorem T000290 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Manifold true X) → (TopologyByExample.LocalModels.Fixed true X) := @rule339 X _

-- anticompact-countable-implies-hemicompact
private theorem rule340 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [Countable X] :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.AnticompactSpace.hemicompact

/-- pi-Base T000291. -/
public theorem T000291 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (Countable X) → (TopologyByExample.CompactTests.Hemicompact X) := @rule340 X _

-- anticompact-k1-space-implies-locally-finite
private theorem rule341 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [CompactlyCoherentSpace X] :
    TopologyByExample.LocallyFiniteSpace X :=
    TopologyByExample.AnticompactSpace.locallyFinite

/-- pi-Base T000292. -/
public theorem T000292 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (CompactlyCoherentSpace X) → (TopologyByExample.LocallyFiniteSpace X) := @rule341 X _

-- locally-finite-implies-anticompact
private theorem rule342 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.LocallyFiniteSpace.anticompact

/-- pi-Base T000293. -/
public theorem T000293 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyFiniteSpace X) → (TopologyByExample.AnticompactSpace X) := @rule342 X _

/-- pi-Base T000295. -/
public theorem T000295 (X : Type u) [TopologicalSpace X] :
    (¬(Subsingleton X)) → (¬(IsEmpty X)) := by
  intro h0 h1
  exact h0 (@rule64 X _ h1)

-- hyperconnected-completely-normal-implies-hereditarily-connected
private theorem rule343 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [CompletelyNormalSpace X] :
    TopologyByExample.HereditarilyConnectedSpace X :=
    TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace

-- indiscrete-implies-hyperconnected
private theorem rule344 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_indiscreteTopology

-- indiscrete-perfectly-normal
private theorem rule345 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PerfectlyNormalSpace X :=
    TopologyByExample.IndiscreteTopology.perfectlyNormalSpace

/-- pi-Base T000296. -/
public theorem T000296 (X : Type u) [TopologicalSpace X] :
    (IndiscreteTopology X) → (TopologyByExample.HereditarilyConnectedSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : PreirreducibleSpace X := Classical.byContradiction fun h ↦ h (@rule344 X _ h0)
  have h3 : ¬(CompletelyNormalSpace X) := fun h ↦ h1 (@rule343 X _ h2 h)
  have h4 : PerfectlyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule345 X _ h0)
  exact h3 (@rule203 X _ h4)

-- countable-endomorphisms-implies-countable
private theorem rule346 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableEndomorphisms X] :
    Countable X :=
    TopologyByExample.countable_of_countableEndomorphisms

/-- pi-Base T000297. -/
public theorem T000297 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableEndomorphisms X) → (Countable X) := @rule346 X _

-- finite-implies-countable-endomorphisms
private theorem rule347 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.CountableEndomorphisms X :=
    TopologyByExample.countableEndomorphisms_of_finite

/-- pi-Base T000299. -/
public theorem T000299 (X : Type u) [TopologicalSpace X] :
    (Finite X) → (TopologyByExample.CountableEndomorphisms X) := @rule347 X _

-- countably-compact-perfectly-normal-implies-first-countable
private theorem rule348 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [PerfectlyNormalSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

-- fully-t4-implies-normal
private theorem rule349 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    NormalSpace X :=
    inferInstance

/-- pi-Base T000302. -/
public theorem T000302 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (CompactSpace X) → (R1Space X) → (TopologicalSpace.PseudoMetrizableSpace X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : CountablyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule0 X _ h1)
  have h5 : ParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule14 X _ h1)
  have h6 : R0Space X := Classical.byContradiction fun h ↦ h (@rule336 X _ h2)
  have h7 : TopologyByExample.GDeltaSpace X := Classical.byContradiction fun h ↦ h (@rule313 X _ h0 h6)
  have h8 : TopologyByExample.FullyT4Space X := Classical.byContradiction fun h ↦ h (@rule217 X _ h2 h5)
  have h9 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule349 X _ h8)
  have h10 : PerfectlyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule310 X _ h9 h7)
  have h11 : FirstCountableTopology X := Classical.byContradiction fun h ↦ h (@rule348 X _ h4 h10)
  have h12 : SecondCountableTopology X := Classical.byContradiction fun h ↦ h (@rule263 X _ h0 h11)
  have h13 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule48 X _ h9 h6)
  have h14 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule46 X _ h13)
  have h15 : ¬(TopologyByExample.SigmaLocallyFiniteBase X) := fun h ↦ h3 (@rule25 X _ h14 h)
  exact h15 (@rule143 X _ h12)

-- anticompact-compact-implies-finite
private theorem rule350 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [CompactSpace X] :
    Finite X :=
    TopologyByExample.AnticompactSpace.finite

/-- pi-Base T000303. -/
public theorem T000303 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (CompactSpace X) → (Finite X) := @rule350 X _

-- anticompact-sigma-compact-implies-countable
private theorem rule351 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [SigmaCompactSpace X] :
    Countable X :=
    TopologyByExample.AnticompactSpace.countable

/-- pi-Base T000304. -/
public theorem T000304 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (SigmaCompactSpace X) → (Countable X) := @rule351 X _

/-- pi-Base T000305. -/
public theorem T000305 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SequentiallyDiscreteSpace X) → (TopologyByExample.TotallyPathDisconnectedSpace X) := @rule272 X _

-- nonempty-subsingleton-implies-has-isolated-point
private theorem rule352 (X : Type u) [TopologicalSpace X] [Subsingleton X] [Nonempty X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.PolishSpaces.nonempty_subsingleton_hasIsolatedPoint

-- scattered-no-isolated-point-implies-subsingleton
private theorem rule353 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_scatteredSpace_of_not_hasIsolatedPoint h2

/-- pi-Base T000306. -/
public theorem T000306 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace X) → (¬(IsEmpty X)) → (TopologyByExample.HasIsolatedPoint X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(Subsingleton X) := fun h ↦ h2 (@rule352 X _ h (not_isEmpty_iff.mp h1))
  exact h3 (@rule353 X _ h0 h2)

-- r0-has-isolated-point-connected-implies-subsingleton
private theorem rule354 (X : Type u) [TopologicalSpace X] [R0Space X] [TopologyByExample.HasIsolatedPoint X] [PreconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_r0_isolated_preconnected

/-- pi-Base T000308. -/
public theorem T000308 (X : Type u) [TopologicalSpace X] :
    (R0Space X) → (TopologyByExample.HasIsolatedPoint X) → (¬(Subsingleton X)) → (¬(PreconnectedSpace X)) := by
  intro h0 h1 h2 h3
  exact h2 (@rule354 X _ h0 h1 h3)

-- first-countable-implies-weakly-first-countable
private theorem rule355 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.RadialMore.Weak X :=
    TopologyByExample.RadialMore.weak_first

/-- pi-Base T000309. -/
public theorem T000309 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (TopologyByExample.RadialMore.Weak X) := @rule355 X _

/-- pi-Base T000310. -/
public theorem T000310 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (TopologyByExample.ClosedRetracts X) := @rule44 X _

/-- pi-Base T000311. -/
public theorem T000311 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ClosedRetracts X) → (T1Space X) := @rule38 X _

-- hyperconnected-implies-countable-chain-condition
private theorem rule356 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_preirreducibleSpace

/-- pi-Base T000313. -/
public theorem T000313 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := @rule356 X _

-- isolated-point-implies-second-category
private theorem rule357 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasIsolatedPoint X] :
    ¬ IsMeagre (Set.univ : Set X) :=
    TopologyByExample.not_isMeagre_univ_of_hasIsolatedPoint

/-- pi-Base T000314. -/
public theorem T000314 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasIsolatedPoint X) → (¬ IsMeagre (Set.univ : Set X)) := @rule357 X _

-- connected-discrete-isolated-implies-contractible
private theorem rule358 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [DiscreteTopology X] [TopologyByExample.HasIsolatedPoint X] :
    ContractibleSpace X :=
    TopologyByExample.PolishSpaces.connected_discrete_isolated_contractible

-- k1-hausdorff-implies-kc-space
private theorem rule359 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KOneHausdorff X] :
    TopologyByExample.KCSpace X :=
    TopologyByExample.CompactTests.k1h_kc

-- scattered-no-isolated-implies-nowhere-locally-compact
private theorem rule360 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_nowhereLocallyCompact h2

-- sigma-compact-kc-nowhere-locally-compact-implies-first-category
private theorem rule361 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.KCSpace X] [TopologyByExample.NowhereLocallyCompactSpace X] :
    ¬(¬ IsMeagre (Set.univ : Set X)) :=
    not_not_intro TopologyByExample.meagre_of_sigmaCompact_kc_nowhere

/-- pi-Base T000315. -/
public theorem T000315 (X : Type u) [TopologicalSpace X] :
    (IsEmpty X) → (¬(¬ IsMeagre (Set.univ : Set X))) := by
  intro h0 h1
  have h2 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule64 X _ h0)
  have h3 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule57 X _ h h2
  have h4 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h3 (@rule56 X _ h)
  have h5 : Finite X := Classical.byContradiction fun h ↦ h4 (@rule71 X _ h)
  have h6 : AlexandrovDiscrete X := Classical.byContradiction fun h ↦ h (@rule65 X _ h5)
  have h7 : TopologyByExample.PSpace X := Classical.byContradiction fun h ↦ h (@rule53 X _ h6)
  have h8 : TopologyByExample.AnticompactSpace X := Classical.byContradiction fun h ↦ h (@rule66 X _ h5)
  have h9 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule67 X _ h5)
  have h10 : SigmaCompactSpace X := Classical.byContradiction fun h ↦ h (@rule9 X _ h9)
  have h11 : Countable X := Classical.byContradiction fun h ↦ h (@rule68 X _ h5)
  have h12 : Cardinal.mk X < Cardinal.continuum := Classical.byContradiction fun h ↦ h (@rule61 X _ h11)
  have h13 : Cardinal.mk X ≤ Cardinal.continuum := Classical.byContradiction fun h ↦ h (@rule58 X _ h12)
  have h14 : TopologyByExample.CoverGames.Wins .omega .one .sequence X := Classical.byContradiction fun h ↦ h (@rule62 X _ h11)
  have h15 : ¬(SimplyConnectedSpace X) := fun h ↦ @rule75 X _ h h0
  have h16 : ¬(ContractibleSpace X) := fun h ↦ h15 (@rule60 X _ h)
  have h17 : TopologyByExample.ArcConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule78 X _ h2)
  have h18 : DiscreteTopology X := Classical.byContradiction fun h ↦ h (@rule54 X _ h8 h17)
  have h19 : TopologyByExample.PathPreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule50 X _ h17)
  have h20 : TopologyByExample.SeparableCompression X := Classical.byContradiction fun h ↦ h (@rule63 X _ h18 h13)
  have h21 : TopologyByExample.ScatteredSpace X := Classical.byContradiction fun h ↦ h (@rule197 X _ h18)
  have h22 : TopologyByExample.TotallyPathDisconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule73 X _ h14 h20)
  have h23 : TopologyByExample.CompactTests.KTwoHausdorff X := Classical.byContradiction fun h ↦ h (@rule74 X _ h7 h22)
  have h24 : TopologyByExample.CompactTests.KOneHausdorff X := Classical.byContradiction fun h ↦ h (@rule55 X _ h8 h23)
  have h25 : TopologyByExample.KCSpace X := Classical.byContradiction fun h ↦ h (@rule359 X _ h24)
  have h26 : PreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule51 X _ h19)
  have h27 : ¬(TopologyByExample.HasIsolatedPoint X) := fun h ↦ h16 (@rule358 X _ h26 h18 h)
  have h28 : TopologyByExample.NowhereLocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule360 X _ h21 h27)
  exact @rule361 X _ h10 h25 h28 h1

-- locally-n-euclidean-half-space-t2-second-countable-implies-topological-manifold-with-boundary
private theorem rule362 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) [T2Space X] [SecondCountableTopology X] :
    TopologyByExample.LocalModels.Manifold true X :=
    TopologyByExample.LocalModels.manifold h1

/-- pi-Base T000316. -/
public theorem T000316 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Fixed true X) → (T2Space X) → (SecondCountableTopology X) → (TopologyByExample.LocalModels.Manifold true X) := @rule362 X _

-- anticompact-sequentially-discrete-implies-k1-hausdorff
private theorem rule363 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.CompactTests.KOneHausdorff X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T838 _ _ inferInstance hn inferInstance)

-- anticompact-t1-implies-sequentially-discrete
private theorem rule364 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [T1Space X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.AnticompactSpace.sequentiallyDiscreteSpace

/-- pi-Base T000318. -/
public theorem T000318 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (T1Space X) → (TopologyByExample.CompactTests.KOneHausdorff X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(TopologyByExample.SequentiallyDiscreteSpace X) := fun h ↦ h2 (@rule363 X _ h0 h)
  exact h3 (@rule364 X _ h0 h1)

-- countable-t1-second-category-implies-isolated-point
private theorem rule365 (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] (h3 : ¬ IsMeagre (Set.univ : Set X)) :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.hasIsolatedPoint_of_countable_of_not_isMeagre_univ h3

/-- pi-Base T000319. -/
public theorem T000319 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (¬(TopologyByExample.HasIsolatedPoint X)) → (T1Space X) → (¬(¬ IsMeagre (Set.univ : Set X))) := by
  intro h0 h1 h2 h3
  exact h1 (@rule365 X _ h0 h2 h3)

-- path-connected-implies-sigma-connected
private theorem rule366 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.RadialMore.SigmaConnected X :=
    TopologyByExample.RadialMore.path

/-- pi-Base T000320. -/
public theorem T000320 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.RadialMore.SigmaConnected X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(TopologyByExample.PathPreconnectedSpace X) := fun h ↦ h1 (@rule366 X _ h)
  exact h2 (@rule49 X _ h0)

-- k-omega-1-space-t1-implies-hemicompact
private theorem rule367 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) [T1Space X] :
    TopologyByExample.CompactTests.Hemicompact X :=
    TopologyByExample.CompactTests.omega_hemi h1

/-- pi-Base T000322. -/
public theorem T000322 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KOmega false X) → (T1Space X) → (FirstCountableTopology X) → (WeaklyLocallyCompactSpace X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : ¬(TopologyByExample.CompactTests.Hemicompact X) := fun h ↦ h3 (@rule332 X _ h2 h)
  exact h4 (@rule367 X _ h0 h1)

-- k-omega-1-space-implies-k1-space
private theorem rule368 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega false X) :
    CompactlyCoherentSpace X :=
    TopologyByExample.CompactTests.omega_one h1

/-- pi-Base T000323. -/
public theorem T000323 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KOmega false X) → (CompactlyCoherentSpace X) := @rule368 X _

-- k3-space-implies-k2-space
private theorem rule369 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KThree X] :
    CompactlyGeneratedSpace X :=
    TopologyByExample.CompactTests.three_two

/-- pi-Base T000324. -/
public theorem T000324 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KThree X) → (CompactlyGeneratedSpace X) := @rule369 X _

-- k2-space-implies-k1-space
private theorem rule370 (X : Type u) [TopologicalSpace X] [CompactlyGeneratedSpace X] :
    CompactlyCoherentSpace X :=
    TopologyByExample.CompactTests.two_one

/-- pi-Base T000325. -/
public theorem T000325 (X : Type u) [TopologicalSpace X] :
    (CompactlyGeneratedSpace X) → (CompactlyCoherentSpace X) := @rule370 X _

-- pseudometrizable-implies-locally-pseudometrizable
private theorem rule371 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.of_pseudoMetrizable

/-- pi-Base T000326. -/
public theorem T000326 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.PseudoMetrizableSpace X) → (TopologyByExample.LocallyPseudoMetrizableSpace X) := @rule371 X _

/-- pi-Base T000327. -/
public theorem T000327 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyMetrizableSpace X) → (TopologyByExample.LocallyPseudoMetrizableSpace X) := @rule225 X _

/-- pi-Base T000328. -/
public theorem T000328 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyMetrizableSpace X) → (TopologyByExample.LocallyHausdorffSpace X) := @rule224 X _

/-- pi-Base T000329. -/
public theorem T000329 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Variable true X) → (TopologyByExample.LocallyMetrizableSpace X) := @rule220 X _

-- locally-pseudometrizable-implies-r0
private theorem rule372 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    R0Space X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.r0

/-- pi-Base T000330. -/
public theorem T000330 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyPseudoMetrizableSpace X) → (R0Space X) := @rule372 X _

-- locally-pseudometrizable-t0-implies-locally-metrizable
private theorem rule373 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyPseudoMetrizableSpace X] [T0Space X] :
    TopologyByExample.LocallyMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.locallyMetrizable

/-- pi-Base T000331. -/
public theorem T000331 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyPseudoMetrizableSpace X) → (T0Space X) → (TopologyByExample.LocallyMetrizableSpace X) := @rule373 X _

-- topological-manifold-with-boundary-implies-t2
private theorem rule374 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    T2Space X :=
    TopologyByExample.LocalModels.hausdorff h1

/-- pi-Base T000333. -/
public theorem T000333 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Manifold true X) → (T2Space X) := @rule374 X _

-- countable-network-t0-implies-cardinality-at-most-c
private theorem rule375 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableNetwork X] [T0Space X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c10_1 _ _ inferInstance inferInstance hn)

/-- pi-Base T000334. -/
public theorem T000334 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableNetwork X) → (T0Space X) → (Cardinal.mk X ≤ Cardinal.continuum) := @rule375 X _

/-- pi-Base T000335. -/
public theorem T000335 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X ∧ T2Space X) → (NormalSpace X) := @rule168 X _

/-- pi-Base T000336. -/
public theorem T000336 (X : Type u) [TopologicalSpace X] :
    (CompletelyNormalSpace X ∧ T2Space X) → (CompletelyNormalSpace X) := @rule166 X _

-- fully-normal-implies-fully-t4
private theorem rule376 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧ T1Space X) :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_fullyNormalSpace h1

/-- pi-Base T000337. -/
public theorem T000337 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FullyT4Space X ∧ T1Space X) → (TopologyByExample.FullyT4Space X) := @rule376 X _

/-- pi-Base T000338. -/
public theorem T000338 (X : Type u) [TopologicalSpace X] :
    (PerfectlyNormalSpace X ∧ T1Space X) → (PerfectlyNormalSpace X) := @rule205 X _

-- spectral-implies-compact
private theorem rule377 (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    CompactSpace X :=
    TopologyByExample.Spectral.compact

/-- pi-Base T000339. -/
public theorem T000339 (X : Type u) [TopologicalSpace X] :
    (SpectralSpace X) → (CompactSpace X) := @rule377 X _

-- topological-manifold-with-boundary-implies-second-countable
private theorem rule378 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Manifold true X) :
    SecondCountableTopology X :=
    TopologyByExample.LocalModels.countable_base h1

/-- pi-Base T000340. -/
public theorem T000340 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Manifold true X) → (SecondCountableTopology X) := @rule378 X _

-- countable-implies-markov-rothberger
private theorem rule379 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.CoverGames.Wins .point .one .current X :=
    TopologyByExample.CoverGames.markov_of_countable

/-- pi-Base T000341. -/
public theorem T000341 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (TopologyByExample.CoverGames.Wins .point .one .current X) := @rule379 X _

-- ultraparacompact-implies-strongly-paracompact
private theorem rule380 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.strong_of_ultra

/-- pi-Base T000342. -/
public theorem T000342 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraparacompactSpace X) → (TopologyByExample.StronglyParacompactSpace X) := @rule380 X _

-- strongly-paracompact-implies-paracompact
private theorem rule381 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompact_of_strong

/-- pi-Base T000343. -/
public theorem T000343 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyParacompactSpace X) → (ParacompactSpace X) := @rule381 X _

-- zero-dimensional-lindelof-implies-ultraparacompact
private theorem rule382 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [LindelofSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.ultra_of_zero_lindelof

/-- pi-Base T000344. -/
public theorem T000344 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (ZeroDimensionalSpace X) → (TopologyByExample.UltraparacompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule382 X _ h1 h0)

-- admits-group-implies-completely-regular
private theorem rule383 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegularSpace_of_admitsGroup

/-- pi-Base T000345. -/
public theorem T000345 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) → (CompletelyRegularSpace X) := @rule383 X _

-- compact-admits-group-implies-ccc
private theorem rule384 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.compact_admitsGroup_implies_ccc

-- compact-homogeneous-hfpp-implies-connected
private theorem rule385 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] [TopologyByExample.HomogeneousSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.HomeoGroups.preconnectedSpace_of_compact_homogeneous_homeomorphismFixedPointProperty

-- completely-regular-f-space-ccc-implies-extremally-disconnected
private theorem rule386 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.FSpace X] (h3 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ExtremallyDisconnected X :=
    TopologyByExample.CompactHausdorff.completelyRegular_fSpace_ccc_extremallyDisconnected h3

-- finite-implies-f-space
private theorem rule387 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.FSpace X :=
    TopologyByExample.finite_fSpace

-- finite-t0-implies-scattered
private theorem rule388 (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] :
    TopologyByExample.ScatteredSpace X :=
    inferInstance

-- homogeneous-hfpp-implies-t0
private theorem rule389 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] :
    T0Space X :=
    TopologyByExample.HomeoGroups.t0_of_homogeneous_hfpp

-- hyperconnected-isolated-point-implies-contractible
private theorem rule390 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    ContractibleSpace X :=
    TopologyByExample.SpecializationContractions.hyperconnected_isolated_contractible

-- scattered-no-isolated-implies-not-group
private theorem rule391 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_not_admitsTopologicalGroupStructure h2

-- subsingleton-admits-group-implies-hfpp
private theorem rule392 (X : Type u) [TopologicalSpace X] [Subsingleton X] [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.HomeoGroups.subsingleton_admitsGroup_hfpp

/-- pi-Base T000346. -/
public theorem T000346 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) → (¬(IsEmpty X)) := by
  intro h0 h1
  have h2 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule383 X _ h0)
  have h3 : TopologyByExample.BihomogeneousSpace X := Classical.byContradiction fun h ↦ h (@rule79 X _ h0)
  have h4 : TopologyByExample.HomogeneousSpace X := Classical.byContradiction fun h ↦ h (@rule80 X _ h3)
  have h5 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule64 X _ h1)
  have h6 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule57 X _ h h5
  have h7 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h6 (@rule56 X _ h)
  have h8 : Finite X := Classical.byContradiction fun h ↦ h7 (@rule71 X _ h)
  have h9 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule67 X _ h8)
  have h10 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := Classical.byContradiction fun h ↦ h (@rule384 X _ h9 h0)
  have h11 : TopologyByExample.FSpace X := Classical.byContradiction fun h ↦ h (@rule387 X _ h8)
  have h12 : ExtremallyDisconnected X := Classical.byContradiction fun h ↦ h (@rule386 X _ h2 h11 h10)
  have h13 : ¬(SimplyConnectedSpace X) := fun h ↦ @rule75 X _ h h1
  have h14 : ¬(ContractibleSpace X) := fun h ↦ h13 (@rule60 X _ h)
  have h15 : TopologyByExample.HomeomorphismFixedPointProperty X := Classical.byContradiction fun h ↦ h (@rule392 X _ h5 h0)
  have h16 : PreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule385 X _ h9 h15 h4)
  have h17 : PreirreducibleSpace X := Classical.byContradiction fun h ↦ h (@rule150 X _ h12 h16)
  have h18 : T0Space X := Classical.byContradiction fun h ↦ h (@rule389 X _ h4 h15)
  have h19 : TopologyByExample.ScatteredSpace X := Classical.byContradiction fun h ↦ h (@rule388 X _ h8 h18)
  have h20 : ¬(TopologyByExample.HasIsolatedPoint X) := fun h ↦ h14 (@rule390 X _ h17 h)
  exact @rule391 X _ h19 h20 h0

/-- pi-Base T000347. -/
public theorem T000347 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) → (TopologyByExample.HomogeneousSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.BihomogeneousSpace X := Classical.byContradiction fun h ↦ h (@rule79 X _ h0)
  exact h1 (@rule80 X _ h2)

-- first-countable-admits-group-structure-implies-pseudometrizable
private theorem rule393 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [FirstCountableTopology X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    by obtain ⟨g, hg⟩ := (inferInstance : TopologyByExample.AdmitsTopologicalGroupStructure X).out; exact TopologyByExample.pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable (G := X)

/-- pi-Base T000348. -/
public theorem T000348 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) → (FirstCountableTopology X) → (TopologicalSpace.PseudoMetrizableSpace X) := @rule393 X _

-- indiscrete-connected
private theorem rule394 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    PreconnectedSpace X :=
    TopologyByExample.IndiscreteTopology.preconnectedSpace

-- indiscrete-implies-strongly-locally-homogeneous
private theorem rule395 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.StronglyLocallyHomogeneousSpace X :=
    TopologyByExample.indiscrete_stronglyLocallyHomogeneous

-- open-orbits-connected-implies-homogeneous
private theorem rule396 (X : Type u) [TopologicalSpace X] [TopologyByExample.OpenOrbitsSpace X] [PreconnectedSpace X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.HomeoGroups.openOrbits_connected_homogeneous

-- slh-implies-open-orbits
private theorem rule397 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyLocallyHomogeneousSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
    TopologyByExample.HomeoGroups.slh_openOrbits

/-- pi-Base T000349. -/
public theorem T000349 (X : Type u) [TopologicalSpace X] :
    (IndiscreteTopology X) → (TopologyByExample.HomogeneousSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : PreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule394 X _ h0)
  have h3 : TopologyByExample.StronglyLocallyHomogeneousSpace X := Classical.byContradiction fun h ↦ h (@rule395 X _ h0)
  have h4 : ¬(TopologyByExample.OpenOrbitsSpace X) := fun h ↦ h1 (@rule396 X _ h h2)
  exact h4 (@rule397 X _ h3)

/-- pi-Base T000350. -/
public theorem T000350 (X : Type u) [TopologicalSpace X] :
    (AlexandrovDiscrete X) → (TopologyByExample.PSpace X) := @rule53 X _

-- p-space-regular-zero-dimensional
private theorem rule398 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [RegularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.PSpace.zeroDimensionalSpace

/-- pi-Base T000351. -/
public theorem T000351 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (TopologyByExample.PSpace X) → (ZeroDimensionalSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule398 X _ h1 h0)

/-- pi-Base T000352. -/
public theorem T000352 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableKNetwork X) → (TopologyByExample.SigmaLocallyFiniteKNetwork X) := @rule298 X _

-- markov-rothberger-implies-strategically-rothberger
private theorem rule399 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .point .one .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1

/-- pi-Base T000354. -/
public theorem T000354 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .one .current X) → (TopologyByExample.CoverGames.Wins .point .one .history X) := @rule399 X _

-- omega-menger-implies-omega-lindelof
private theorem rule400 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.CountableSubcover .omega X :=
    TopologyByExample.CoverGames.Wins.countable h1

/-- pi-Base T000356. -/
public theorem T000356 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) → (TopologyByExample.CoverGames.CountableSubcover .omega X) := @rule400 X _

-- markov-rothberger-implies-markov-menger
private theorem rule401 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    TopologyByExample.CoverGames.Wins .point .fin .current X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- pi-Base T000357. -/
public theorem T000357 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .one .current X) → (TopologyByExample.CoverGames.Wins .point .fin .current X) := @rule401 X _

-- strategically-rothberger-implies-strategically-menger
private theorem rule402 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .point .one .history X) :
    TopologyByExample.CoverGames.Wins .point .fin .history X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- pi-Base T000358. -/
public theorem T000358 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .point .one .history X) → (TopologyByExample.CoverGames.Wins .point .fin .history X) := @rule402 X _

-- omega-rothberger-implies-omega-menger
private theorem rule403 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- pi-Base T000359. -/
public theorem T000359 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .omega .one .sequence X) → (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) := @rule403 X _

-- omega-lindelof-implies-lindelof
private theorem rule404 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.CountableSubcover .omega X) :
    LindelofSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k2_2 _ _ h1 hn)

/-- pi-Base T000360. -/
public theorem T000360 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.CountableSubcover .omega X) → (LindelofSpace X) := @rule404 X _

-- omega-rothberger-implies-rothberger
private theorem rule405 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CoverGames.Wins .point .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_4 _ _ h1 hn)

/-- pi-Base T000361. -/
public theorem T000361 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .omega .one .sequence X) → (TopologyByExample.CoverGames.Wins .point .one .sequence X) := @rule405 X _

-- t1-markov-rothberger-implies-countable
private theorem rule406 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 : TopologyByExample.CoverGames.Wins .point .one .current X) :
    Countable X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k10_1 _ _ inferInstance h2 hn)

/-- pi-Base T000363. -/
public theorem T000363 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (TopologyByExample.CoverGames.Wins .point .one .current X) → (Countable X) := @rule406 X _

-- markov-k-rothberger-implies-strategically-k-rothberger
private theorem rule407 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CoverGames.Wins .compact .one .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1

/-- pi-Base T000365. -/
public theorem T000365 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .one .current X) → (TopologyByExample.CoverGames.Wins .compact .one .history X) := @rule407 X _

-- strategically-k-rothberger-implies-k-rothberger
private theorem rule408 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1

/-- pi-Base T000366. -/
public theorem T000366 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .one .history X) → (TopologyByExample.CoverGames.Wins .compact .one .sequence X) := @rule408 X _

-- markov-k-menger-implies-strategically-k-menger
private theorem rule409 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .current X) :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    TopologyByExample.CoverGames.Wins.strategic h1

/-- pi-Base T000367. -/
public theorem T000367 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .fin .current X) → (TopologyByExample.CoverGames.Wins .compact .fin .history X) := @rule409 X _

-- strategically-k-menger-implies-k-menger
private theorem rule410 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .history X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.selection h1

/-- pi-Base T000368. -/
public theorem T000368 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .fin .history X) → (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) := @rule410 X _

-- k-menger-implies-k-lindelof
private theorem rule411 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    TopologyByExample.CoverGames.CountableSubcover .compact X :=
    TopologyByExample.CoverGames.Wins.countable h1

/-- pi-Base T000369. -/
public theorem T000369 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) → (TopologyByExample.CoverGames.CountableSubcover .compact X) := @rule411 X _

-- k-rothberger-implies-k-menger
private theorem rule412 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- pi-Base T000370. -/
public theorem T000370 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .one .sequence X) → (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) := @rule412 X _

-- strategically-k-rothberger-implies-strategically-k-menger
private theorem rule413 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .history X) :
    TopologyByExample.CoverGames.Wins .compact .fin .history X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- pi-Base T000371. -/
public theorem T000371 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .one .history X) → (TopologyByExample.CoverGames.Wins .compact .fin .history X) := @rule413 X _

-- markov-k-rothberger-implies-markov-k-menger
private theorem rule414 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CoverGames.Wins .compact .fin .current X :=
    TopologyByExample.CoverGames.Wins.finite h1

/-- pi-Base T000372. -/
public theorem T000372 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .one .current X) → (TopologyByExample.CoverGames.Wins .compact .fin .current X) := @rule414 X _

-- hemicompact-implies-markov-k-rothberger
private theorem rule415 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    TopologyByExample.CoverGames.Wins .compact .one .current X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k1_1 _ _ inferInstance hn)

/-- pi-Base T000373. -/
public theorem T000373 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.Hemicompact X) → (TopologyByExample.CoverGames.Wins .compact .one .current X) := @rule415 X _

-- k-menger-implies-omega-menger
private theorem rule416 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k14_1 _ _ h1 hn)

/-- pi-Base T000375. -/
public theorem T000375 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) → (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) := @rule416 X _

-- sigma-locally-finite-network-lindelof-implies-countable-network
private theorem rule417 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] [LindelofSpace X] :
    TopologyByExample.CountableNetwork X :=
    TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_lindelof

/-- pi-Base T000376. -/
public theorem T000376 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteNetwork X) → (LindelofSpace X) → (TopologyByExample.CountableNetwork X) := @rule417 X _

-- anticompact-omega-menger-implies-k-menger
private theorem rule418 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .fin .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_1 _ _ inferInstance h2 hn)

/-- pi-Base T000378. -/
public theorem T000378 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (TopologyByExample.CoverGames.Wins .omega .fin .sequence X) → (TopologyByExample.CoverGames.Wins .compact .fin .sequence X) := @rule418 X _

-- anticompact-omega-rothberger-implies-k-rothberger
private theorem rule419 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] (h2 : TopologyByExample.CoverGames.Wins .omega .one .sequence X) :
    TopologyByExample.CoverGames.Wins .compact .one .sequence X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k13_2 _ _ inferInstance h2 hn)

/-- pi-Base T000380. -/
public theorem T000380 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (TopologyByExample.CoverGames.Wins .omega .one .sequence X) → (TopologyByExample.CoverGames.Wins .compact .one .sequence X) := @rule419 X _

-- markov-k-rothberger-implies-hemicompact
private theorem rule420 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CoverGames.Wins .compact .one .current X) :
    TopologyByExample.CompactTests.Hemicompact X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k1_2 _ _ h1 hn)

/-- pi-Base T000381. -/
public theorem T000381 (X : Type u) [TopologicalSpace X] :
    (R0Space X) → (TopologyByExample.CoverGames.Wins .compact .one .current X) → (TopologyByExample.CompactTests.Hemicompact X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule420 X _ h1)

-- cardinality-at-most-2-to-c-implies-below-measurable
private theorem rule421 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) :
    TopologyByExample.BelowMeasurable X :=
    TopologyByExample.BelowMeasurable.two_continuum h1

/-- pi-Base T000383. -/
public theorem T000383 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) → (TopologyByExample.BelowMeasurable X) := @rule421 X _

-- completely-regular-t0-lindelof-implies-realcompact
private theorem rule422 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] [LindelofSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompactSpace_of_lindelofSpace

-- regular-implies-r0
private theorem rule423 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_regularSpace

-- regular-lindelof-implies-normal
private theorem rule424 (X : Type u) [TopologicalSpace X] [RegularSpace X] [LindelofSpace X] :
    NormalSpace X :=
    inferInstance

/-- pi-Base T000384. -/
public theorem T000384 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X ∧ T2Space X) → (LindelofSpace X) → (TopologyByExample.RealcompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule40 X _ h0)
  have h4 : T2Space X := Classical.byContradiction fun h ↦ h (@rule41 X _ h0)
  have h5 : R0Space X := Classical.byContradiction fun h ↦ h (@rule423 X _ h3)
  have h6 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule424 X _ h3 h1)
  have h7 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule48 X _ h6 h5)
  have h8 : ¬(T0Space X) := fun h ↦ h2 (@rule422 X _ h7 h h1)
  have h9 : ¬(TopologyByExample.DSpace X) := fun h ↦ h8 (@rule39 X _ h)
  have h10 : ¬(T1Space X) := fun h ↦ h9 (@rule43 X _ h)
  have h11 : ¬(TopologyByExample.ClosedRetracts X) := fun h ↦ h10 (@rule38 X _ h)
  exact h11 (@rule44 X _ h4)

-- realcompact-implies-completely-regular
private theorem rule425 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    CompletelyRegularSpace X :=
    inferInstance

-- realcompact-implies-hausdorff
private theorem rule426 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    T2Space X :=
    inferInstance

/-- pi-Base T000385. -/
public theorem T000385 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RealcompactSpace X) → (CompletelyRegularSpace X ∧ T2Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule425 X _ h0)
  have h3 : ¬(T2Space X) := fun h ↦ h1 (@rule167 X _ h2 h)
  exact h3 (@rule426 X _ h0)

-- dieudonne-complete-pseudocompact-implies-compact
private theorem rule427 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] [TopologyByExample.PseudocompactSpace X] :
    CompactSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f9_1 _ _ inferInstance inferInstance hn)

/-- pi-Base T000386. -/
public theorem T000386 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PseudocompactSpace X) → (TopologyByExample.DieudonneCompleteSpace X) → (CompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule427 X _ h1 h0)

-- sigma-locally-finite-k-network-lindelof-implies-countable-k-network
private theorem rule428 (X : Type u) [TopologicalSpace X] [TopologyByExample.SigmaLocallyFiniteKNetwork X] [LindelofSpace X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.countable_of_lindelof

/-- pi-Base T000387. -/
public theorem T000387 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteKNetwork X) → (LindelofSpace X) → (TopologyByExample.CountableKNetwork X) := @rule428 X _

-- gdelta-space-implies-countably-metacompact
private theorem rule429 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] :
    TopologyByExample.CountablyMetacompactSpace X :=
    TopologyByExample.GDeltaSpace.countablyMetacompact

/-- pi-Base T000388. -/
public theorem T000388 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GDeltaSpace X) → (TopologyByExample.CountablyMetacompactSpace X) := @rule429 X _

-- normal-countably-metacompact-implies-countably-paracompact
private theorem rule430 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.CountablyMetacompactSpace X] :
    TopologyByExample.CountablyParacompactSpace X :=
    TopologyByExample.countablyParacompactSpace_of_normal_countablyMetacompact

/-- pi-Base T000389. -/
public theorem T000389 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyMetacompactSpace X) → (NormalSpace X) → (TopologyByExample.CountablyParacompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule430 X _ h1 h0)

-- at-most-c-implies-less-than-2-to-c
private theorem rule431 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    Cardinal.mk X < 2 ^ Cardinal.continuum :=
    TopologyByExample.ltPowerContinuum_of_le_continuum h1

/-- pi-Base T000390. -/
public theorem T000390 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X ≤ Cardinal.continuum) → (Cardinal.mk X < 2 ^ Cardinal.continuum) := @rule431 X _

-- cardinality-at-most-c-not-less-implies-cardinality-c
private theorem rule432 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < Cardinal.continuum)) :
    Cardinal.mk X = Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityContinuum_of_le_of_not_lt h1 h2

/-- pi-Base T000391. -/
public theorem T000391 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X ≤ Cardinal.continuum) → (¬(Cardinal.mk X < Cardinal.continuum)) → (Cardinal.mk X = Cardinal.continuum) := @rule432 X _

-- extremally-disconnected-semiregular-implies-zero-dimensional
private theorem rule433 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] [TopologyByExample.SemiregularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_extremallyDisconnected_of_semiregularSpace

/-- pi-Base T000393. -/
public theorem T000393 (X : Type u) [TopologicalSpace X] :
    (ExtremallyDisconnected X) → (TopologyByExample.SemiregularSpace X) → (ZeroDimensionalSpace X) := @rule433 X _

-- p-space-lindelof-normal
private theorem rule434 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [T2Space X] [LindelofSpace X] :
    NormalSpace X :=
    TopologyByExample.PSpace.normalSpace_of_lindelofSpace

/-- pi-Base T000395. -/
public theorem T000395 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PSpace X) → (LindelofSpace X) → (T2Space X) → (NormalSpace X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  exact h3 (@rule434 X _ h0 h2 h1)

-- p-space-functionally-hausdorff-totally-separated
private theorem rule435 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] :
    TotallySeparatedSpace X :=
    TopologyByExample.PSpace.totallySeparatedSpace

/-- pi-Base T000396. -/
public theorem T000396 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PSpace X) → (TopologyByExample.FunctionallyHausdorffSpace X) → (TotallySeparatedSpace X) := @rule435 X _

-- countable-sets-closed-countably-compact-implies-finite
private theorem rule436 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [CountablyCompactSpace X] :
    Finite X :=
    TopologyByExample.CountableSetsClosed.finite_space

/-- pi-Base T000397. -/
public theorem T000397 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSetsClosed X) → (CountablyCompactSpace X) → (Finite X) := @rule436 X _

-- normal-implies-pseudonormal
private theorem rule437 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal

/-- pi-Base T000401. -/
public theorem T000401 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X) → (TopologyByExample.PseudonormalSpace X) := @rule437 X _

-- t1-pseudonormal-implies-regular
private theorem rule438 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular

/-- pi-Base T000402. -/
public theorem T000402 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (TopologyByExample.PseudonormalSpace X) → (RegularSpace X) := @rule438 X _

-- regular-p-space-implies-pseudonormal
private theorem rule439 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_regular_pSpace

/-- pi-Base T000403. -/
public theorem T000403 (X : Type u) [TopologicalSpace X] :
    (RegularSpace X) → (TopologyByExample.PSpace X) → (TopologyByExample.PseudonormalSpace X) := @rule439 X _

-- first-countable-lindelof-cardinality
private theorem rule440 (X : Type u) [TopologicalSpace X] [T2Space X] [FirstCountableTopology X] [LindelofSpace X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof

/-- pi-Base T000405. -/
public theorem T000405 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (LindelofSpace X) → (FirstCountableTopology X) → (Cardinal.mk X ≤ Cardinal.continuum) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  exact h3 (@rule440 X _ h0 h2 h1)

-- pseudonormal-countable-implies-normal
private theorem rule441 (X : Type u) [TopologicalSpace X] [TopologyByExample.PseudonormalSpace X] [Countable X] :
    NormalSpace X :=
    TopologyByExample.PseudonormalSpace.normal

/-- pi-Base T000406. -/
public theorem T000406 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PseudonormalSpace X) → (Countable X) → (NormalSpace X) := @rule441 X _

-- metrizable-implies-submetrizable
private theorem rule442 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.SubmetrizableSpace.of_metrizableSpace

/-- pi-Base T000407. -/
public theorem T000407 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace X) → (TopologyByExample.SubmetrizableSpace X) := @rule442 X _

-- submetrizable-implies-functionally-hausdorff
private theorem rule443 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace

/-- pi-Base T000408. -/
public theorem T000408 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SubmetrizableSpace X) → (TopologyByExample.FunctionallyHausdorffSpace X) := @rule443 X _

-- submetrizable-separable-implies-separable-compression
private theorem rule444 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.SeparableCompression X :=
    TopologyByExample.SeparableCompression.of_separable

/-- pi-Base T000409. -/
public theorem T000409 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (TopologyByExample.SubmetrizableSpace X) → (TopologyByExample.SeparableCompression X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule444 X _ h1 h0)

-- separable-compression-implies-submetrizable
private theorem rule445 (X : Type u) [TopologicalSpace X] [TopologyByExample.SeparableCompression X] :
    TopologyByExample.SubmetrizableSpace X :=
    TopologyByExample.SeparableCompression.submetrizable

/-- pi-Base T000410. -/
public theorem T000410 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SeparableCompression X) → (TopologyByExample.SubmetrizableSpace X) := @rule445 X _

/-- pi-Base T000411. -/
public theorem T000411 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (Cardinal.mk X ≤ Cardinal.continuum) → (TopologyByExample.SeparableCompression X) := @rule63 X _

-- separable-compression-implies-cardinality-at-most-c
private theorem rule446 (X : Type u) [TopologicalSpace X] [TopologyByExample.SeparableCompression X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.SeparableCompression.cardinality

/-- pi-Base T000412. -/
public theorem T000412 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SeparableCompression X) → (Cardinal.mk X ≤ Cardinal.continuum) := @rule446 X _

/-- pi-Base T000413. -/
public theorem T000413 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (T1Space X) → (TopologyByExample.SequentiallyDiscreteSpace X) := @rule364 X _

-- sequentially-discrete-implies-unique-sequential-limits
private theorem rule447 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

/-- pi-Base T000414. -/
public theorem T000414 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SequentiallyDiscreteSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace X) := @rule447 X _

-- t1-p-space-implies-countable-sets-closed
private theorem rule448 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.PSpace X] :
    TopologyByExample.CountableSetsClosed X :=
    TopologyByExample.countableSetsClosed_of_t1_pSpace

/-- pi-Base T000415. -/
public theorem T000415 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PSpace X) → (T1Space X) → (TopologyByExample.CountableSetsClosed X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule448 X _ h1 h0)

-- sequential-sequentially-discrete-implies-discrete
private theorem rule449 (X : Type u) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_sequentialSpace_of_sequentiallyDiscreteSpace

/-- pi-Base T000416. -/
public theorem T000416 (X : Type u) [TopologicalSpace X] :
    (SequentialSpace X) → (TopologyByExample.SequentiallyDiscreteSpace X) → (DiscreteTopology X) := @rule449 X _

-- separable-countable-sets-closed-implies-countable
private theorem rule450 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountableSetsClosed X] :
    Countable X :=
    TopologyByExample.CountableSetsClosed.countable

/-- pi-Base T000417. -/
public theorem T000417 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (TopologyByExample.CountableSetsClosed X) → (Countable X) := @rule450 X _

-- t1-countable-sets-closed-countable-tightness-implies-discrete
private theorem rule451 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.CountablyTightSpace X] :
    DiscreteTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f14_1 _ _ inferInstance inferInstance inferInstance hn)

/-- pi-Base T000418. -/
public theorem T000418 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountableSetsClosed X) → (DiscreteTopology X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.SequentiallyDiscreteSpace X := Classical.byContradiction fun h ↦ h (@rule271 X _ h1)
  have h4 : TopologyByExample.TotallyPathDisconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule272 X _ h3)
  have h5 : ¬(T1Space X) := fun h ↦ h2 (@rule451 X _ h h1 h0)
  exact h5 (@rule102 X _ h4)

-- semi-hausdorff-implies-t1
private theorem rule452 (X : Type u) [TopologicalSpace X] [TopologyByExample.SemiHausdorffSpace X] :
    T1Space X :=
    TopologyByExample.SemiHausdorffSpace.t1

/-- pi-Base T000419. -/
public theorem T000419 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SemiHausdorffSpace X) → (T1Space X) := @rule452 X _

-- t2-implies-semi-hausdorff
private theorem rule453 (X : Type u) [TopologicalSpace X] [T2Space X] :
    TopologyByExample.SemiHausdorffSpace X :=
    TopologyByExample.SemiHausdorffSpace.of_t2

/-- pi-Base T000420. -/
public theorem T000420 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (TopologyByExample.SemiHausdorffSpace X) := @rule453 X _

-- t1-semiregular-implies-semi-hausdorff
private theorem rule454 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.SemiregularSpace X] :
    TopologyByExample.SemiHausdorffSpace X :=
    TopologyByExample.SemiHausdorffSpace.of_semiregular

/-- pi-Base T000421. -/
public theorem T000421 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (TopologyByExample.SemiregularSpace X) → (TopologyByExample.SemiHausdorffSpace X) := @rule454 X _

-- semi-hausdorff-not-subsingleton-implies-not-hyperconnected
private theorem rule455 (X : Type u) [TopologicalSpace X] [TopologyByExample.SemiHausdorffSpace X] (h2 : ¬(Subsingleton X)) :
    ¬(PreirreducibleSpace X) :=
    TopologyByExample.SemiHausdorffSpace.not_hyperconnected h2

/-- pi-Base T000422. -/
public theorem T000422 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SemiHausdorffSpace X) → (¬(Subsingleton X)) → (¬(PreirreducibleSpace X)) := @rule455 X _

/-- pi-Base T000424. -/
public theorem T000424 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KOneHausdorff X) → (TopologyByExample.KCSpace X) := @rule359 X _

-- k2-hausdorff-implies-unique-sequential-limits
private theorem rule456 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.KTwoHausdorff X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.CompactTests.k2h_us

/-- pi-Base T000425. -/
public theorem T000425 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KTwoHausdorff X) → (TopologyByExample.UniqueSequentialLimitsSpace X) := @rule456 X _

-- t1-dispersion-point-implies-totally-path-disconnected
private theorem rule457 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_t1Space_of_hasDispersionPoint

/-- pi-Base T000426. -/
public theorem T000426 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (TopologyByExample.HasDispersionPoint X) → (TopologyByExample.TotallyPathDisconnectedSpace X) := @rule457 X _

-- lindelof-locally-relatively-compact-implies-strongly-paracompact
private theorem rule458 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    TopologyByExample.StronglyParacompactSpace X :=
    TopologyByExample.SatJ.stronglyParacompact_of_lindelof_lrc

/-- pi-Base T000427. -/
public theorem T000427 (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) → (TopologyByExample.KCSpace X) → (ParacompactSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : SigmaCompactSpace X := Classical.byContradiction fun h ↦ h (@rule4 X _ h0)
  have h4 : LindelofSpace X := Classical.byContradiction fun h ↦ h (@rule30 X _ h3)
  have h5 : WeaklyLocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule5 X _ h0)
  have h6 : ¬(TopologyByExample.StronglyParacompactSpace X) := fun h ↦ h2 (@rule381 X _ h)
  have h7 : ¬(TopologyByExample.LocallyRelativelyCompactSpace X) := fun h ↦ h6 (@rule458 X _ h4 h)
  exact h7 (@rule134 X _ h5 h1)

/-- pi-Base T000428. -/
public theorem T000428 (X : Type u) [TopologicalSpace X] :
    (3 ≤ Cardinal.mk X) → (¬(Subsingleton X)) := @rule57 X _

/-- pi-Base T000430. -/
public theorem T000430 (X : Type u) [TopologicalSpace X] :
    (4 ≤ Cardinal.mk X) → (3 ≤ Cardinal.mk X) := @rule56 X _

/-- pi-Base T000431. -/
public theorem T000431 (X : Type u) [TopologicalSpace X] :
    (¬(Finite X)) → (4 ≤ Cardinal.mk X) := @rule71 X _

-- k1-space-hemicompact-implies-k-omega-1-space
private theorem rule459 (X : Type u) [TopologicalSpace X] [CompactlyCoherentSpace X] [TopologyByExample.CompactTests.Hemicompact X] :
    TopologyByExample.CompactTests.KOmega false X :=
    TopologyByExample.CompactTests.one_hemi_omega

/-- pi-Base T000434. -/
public theorem T000434 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.Hemicompact X) → (CompactlyCoherentSpace X) → (TopologyByExample.CompactTests.KOmega false X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule459 X _ h1 h0)

-- compact-countable-implies-sequentially-compact
private theorem rule460 (X : Type u) [TopologicalSpace X] [CompactSpace X] [Countable X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_compactSpace_of_countable

/-- pi-Base T000439. -/
public theorem T000439 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (Countable X) → (SeqCompactSpace X) := @rule460 X _

-- hereditarily-separable-implies-separable
private theorem rule461 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_separable

/-- pi-Base T000440. -/
public theorem T000440 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilySeparableSpace X) → (TopologicalSpace.SeparableSpace X) := @rule461 X _

-- hereditarily-separable-implies-countable-tightness
private theorem rule462 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight

/-- pi-Base T000441. -/
public theorem T000441 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilySeparableSpace X) → (TopologyByExample.CountablyTightSpace X) := @rule462 X _

-- sigma-compact-kc-implies-metacompact
private theorem rule463 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.MetacompactSpace X :=
    TopologyByExample.SizeThreeGapResolutions.metacompactSpace_of_sigmaCompact_kc

/-- pi-Base T000442. -/
public theorem T000442 (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace X) → (TopologyByExample.KCSpace X) → (TopologyByExample.MetacompactSpace X) := @rule463 X _

-- fixed-point-property-implies-connected
private theorem rule464 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    PreconnectedSpace X :=
    TopologyByExample.PolishSpaces.fixedPointProperty_preconnected

/-- pi-Base T000443. -/
public theorem T000443 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FixedPointProperty X) → (PreconnectedSpace X) := @rule464 X _

-- admits-topological-group-structure-fixed-point-property-implies-subsingleton
private theorem rule465 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.FixedPointProperty X] :
    Subsingleton X :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_fixedPointProperty_subsingleton

/-- pi-Base T000444. -/
public theorem T000444 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) → (¬(Subsingleton X)) → (¬(TopologyByExample.FixedPointProperty X)) := by
  intro h0 h1 h2
  exact h1 (@rule465 X _ h0 h2)

-- compact-linearly-orderable-implies-complete-linearly-orderable
private theorem rule466 (X : Type u) [TopologicalSpace X] [CompactSpace X] (h2 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [Nonempty X] :
    ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder :=
    TopologyByExample.exists_completeLinearOrder_of_compactSpace h2

-- connected-complete-linearly-orderable-implies-fixed-point-property
private theorem rule467 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder) :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.fixedPointProperty_of_connected_completeLinearlyOrderable h2

/-- pi-Base T000445. -/
public theorem T000445 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (PreconnectedSpace X) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (¬(IsEmpty X)) → (TopologyByExample.FixedPointProperty X) := by
  intro h0 h1 h2 h3
  apply Classical.byContradiction
  intro h4
  have h5 : ∃ o : CompleteLinearOrder X, @OrderTopology X inferInstance o.toLinearOrder.toPartialOrder.toPreorder := Classical.byContradiction fun h ↦ h (@rule466 X _ h0 h2 (not_isEmpty_iff.mp h3))
  exact h4 (@rule467 X _ h1 h5)

-- finite-t0-homogeneous-implies-discrete
private theorem rule468 (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X] [TopologyByExample.HomogeneousSpace X] :
    DiscreteTopology X :=
    TopologyByExample.HomeoGroups.finite_t0_homogeneous_discrete

-- fixed-point-property-implies-t0
private theorem rule469 (X : Type u) [TopologicalSpace X] [TopologyByExample.FixedPointProperty X] :
    T0Space X :=
    TopologyByExample.fixedPointProperty_t0Space

-- scattered-no-isolated-implies-not-fpp
private theorem rule470 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.FixedPointProperty X) :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_not_fixedPointProperty h2

/-- pi-Base T000446. -/
public theorem T000446 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FixedPointProperty X) → (¬(IsEmpty X)) := by
  intro h0 h1
  have h2 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule64 X _ h1)
  have h3 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule57 X _ h h2
  have h4 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h3 (@rule56 X _ h)
  have h5 : PreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule464 X _ h0)
  have h6 : TopologyByExample.HomeomorphismFixedPointProperty X := Classical.byContradiction fun h ↦ h (@rule69 X _ h0)
  have h7 : T0Space X := Classical.byContradiction fun h ↦ h (@rule469 X _ h0)
  have h8 : Finite X := Classical.byContradiction fun h ↦ h4 (@rule71 X _ h)
  have h9 : TopologyByExample.ScatteredSpace X := Classical.byContradiction fun h ↦ h (@rule388 X _ h8 h7)
  have h10 : TopologyByExample.HasIsolatedPoint X := Classical.byContradiction fun h ↦ @rule470 X _ h9 h h0
  have h11 : ¬(SimplyConnectedSpace X) := fun h ↦ @rule75 X _ h h1
  have h12 : ¬(ContractibleSpace X) := fun h ↦ h11 (@rule60 X _ h)
  have h13 : ¬(DiscreteTopology X) := fun h ↦ h12 (@rule358 X _ h5 h h10)
  have h14 : ¬(TopologyByExample.HomogeneousSpace X) := fun h ↦ h13 (@rule468 X _ h8 h7 h)
  have h15 : ¬(TopologyByExample.BihomogeneousSpace X) := fun h ↦ h14 (@rule80 X _ h)
  have h16 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := fun h ↦ h15 (@rule79 X _ h)
  exact h16 (@rule77 X _ h2 h6)

/-- pi-Base T000447. -/
public theorem T000447 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FixedPointProperty X) → (T0Space X) := @rule469 X _

-- indiscrete-implies-partition-topology
private theorem rule471 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.PartitionTopologySpace.of_indiscrete

/-- pi-Base T000448. -/
public theorem T000448 (X : Type u) [TopologicalSpace X] :
    (IndiscreteTopology X) → (TopologyByExample.PartitionTopologySpace X) := @rule471 X _

-- biconnected-not-t0-implies-completely-normal
private theorem rule472 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] (h2 : ¬(T0Space X)) :
    CompletelyNormalSpace X :=
    TopologyByExample.completelyNormalSpace_of_biconnected_not_t0 h2

-- dispersion-point-not-t0-implies-indiscrete
private theorem rule473 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : ¬(T0Space X)) :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_hasDispersionPoint_not_t0 h2

-- has-dispersion-point-at-least-three-points-implies-has-cut-point
private theorem rule474 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] (h2 : 3 ≤ Cardinal.mk X) :
    TopologyByExample.HasCutPoint X :=
    TopologyByExample.HasDispersionPoint.hasCutPoint h2

-- hereditarily-connected-implies-no-cut-point
private theorem rule475 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    ¬(TopologyByExample.HasCutPoint X) :=
    TopologyByExample.HereditarilyConnectedSpace.not_hasCutPoint

/-- pi-Base T000449. -/
public theorem T000449 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasDispersionPoint X) → (3 ≤ Cardinal.mk X) → (T0Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.BiconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule145 X _ h0)
  have h4 : CompletelyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule472 X _ h3 h2)
  have h5 : IndiscreteTopology X := Classical.byContradiction fun h ↦ h (@rule473 X _ h0 h2)
  have h6 : TopologyByExample.HasCutPoint X := Classical.byContradiction fun h ↦ h (@rule474 X _ h0 h1)
  have h7 : ¬(TopologyByExample.HereditarilyConnectedSpace X) := fun h ↦ @rule475 X _ h h6
  have h8 : ¬(PreirreducibleSpace X) := fun h ↦ h7 (@rule343 X _ h h4)
  exact h8 (@rule344 X _ h5)

-- finitely-many-open-sets-implies-second-countable
private theorem rule476 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    SecondCountableTopology X :=
    TopologyByExample.FiniteOpens.secondCountable h1

/-- pi-Base T000450. -/
public theorem T000450 (X : Type u) [TopologicalSpace X] :
    (Finite (TopologicalSpace.Opens X)) → (SecondCountableTopology X) := @rule476 X _

-- has-cut-point-implies-connected
private theorem rule477 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] :
    PreconnectedSpace X :=
    inferInstance

/-- pi-Base T000452. -/
public theorem T000452 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCutPoint X) → (PreconnectedSpace X) := @rule477 X _

/-- pi-Base T000453. -/
public theorem T000453 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X) → (ParacompactSpace X) → (TopologyByExample.FullyT4Space X) := @rule111 X _

-- countably-infinite-implies-countable
private theorem rule478 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) :
    Countable X :=
    TopologyByExample.countable_of_cardinalityAleph0 h1

/-- pi-Base T000454. -/
public theorem T000454 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X = Cardinal.aleph0) → (Countable X) := @rule478 X _

-- countably-infinite-implies-infinite
private theorem rule479 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = Cardinal.aleph0) :
    ¬(Finite X) :=
    TopologyByExample.not_finite_of_cardinalityAleph0 h1

/-- pi-Base T000455. -/
public theorem T000455 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X = Cardinal.aleph0) → (¬(Finite X)) := @rule479 X _

-- countable-infinite-implies-countably-infinite
private theorem rule480 (X : Type u) [TopologicalSpace X] [Countable X] (h2 : ¬(Finite X)) :
    Cardinal.mk X = Cardinal.aleph0 :=
    TopologyByExample.cardinalityAleph0_of_countable_not_finite h2

/-- pi-Base T000456. -/
public theorem T000456 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (¬(Finite X)) → (Cardinal.mk X = Cardinal.aleph0) := @rule480 X _

-- corson-compact-implies-compact
private theorem rule481 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_compact

/-- pi-Base T000457. -/
public theorem T000457 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CorsonCompactSpace X) → (CompactSpace X) := @rule481 X _

-- corson-compact-implies-t2
private theorem rule482 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    T2Space X :=
    TopologyByExample.CompactHausdorff.corsonCompact_t2

/-- pi-Base T000458. -/
public theorem T000458 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CorsonCompactSpace X) → (T2Space X) := @rule482 X _

-- embeddable-in-euclidean-space-implies-second-countable
private theorem rule483 (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] :
    SecondCountableTopology X :=
    TopologyByExample.EuclideanEmbeddable.second_countable

/-- pi-Base T000459. -/
public theorem T000459 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EuclideanEmbeddable X) → (SecondCountableTopology X) := @rule483 X _

-- embeddable-in-euclidean-space-implies-metrizable
private theorem rule484 (X : Type u) [TopologicalSpace X] [TopologyByExample.EuclideanEmbeddable X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.EuclideanEmbeddable.metrizable

/-- pi-Base T000460. -/
public theorem T000460 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EuclideanEmbeddable X) → (TopologicalSpace.MetrizableSpace X) := @rule484 X _

-- completely-regular-strongly-zero-dimensional-implies-zero-dimensional
private theorem rule485 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensional_of_completelyRegular_strong

/-- pi-Base T000464. -/
public theorem T000464 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyZeroDimensionalSpace X) → (CompletelyRegularSpace X) → (ZeroDimensionalSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule485 X _ h1 h0)

-- alexandrov-r0-implies-partition-topology
private theorem rule486 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [R0Space X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.PartitionTopologySpace.of_alexandrov_r0

/-- pi-Base T000466. -/
public theorem T000466 (X : Type u) [TopologicalSpace X] :
    (AlexandrovDiscrete X) → (R0Space X) → (TopologyByExample.PartitionTopologySpace X) := @rule486 X _

/-- pi-Base T000467. -/
public theorem T000467 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PartitionTopologySpace X) → (AlexandrovDiscrete X) := @rule95 X _

-- connected-zero-dimensional-implies-indiscrete
private theorem rule487 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [ZeroDimensionalSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_preconnectedSpace

/-- pi-Base T000468. -/
public theorem T000468 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PartitionTopologySpace X) → (PreconnectedSpace X) → (IndiscreteTopology X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(ZeroDimensionalSpace X) := fun h ↦ h2 (@rule487 X _ h1 h)
  have h4 : AlexandrovDiscrete X := Classical.byContradiction fun h ↦ h (@rule95 X _ h0)
  have h5 : ¬(R0Space X) := fun h ↦ h3 (@rule91 X _ h4 h)
  have h6 : ¬(TopologyByExample.Develop.Developable X) := fun h ↦ h5 (@rule92 X _ h)
  have h7 : TopologicalSpace.PseudoMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule96 X _ h0)
  exact h6 (@rule97 X _ h7)

-- partition-topology-implies-ultraparacompact
private theorem rule488 (X : Type u) [TopologicalSpace X] [TopologyByExample.PartitionTopologySpace X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.PartitionTopologySpace.ultraparacompact

/-- pi-Base T000469. -/
public theorem T000469 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PartitionTopologySpace X) → (TopologyByExample.UltraparacompactSpace X) := @rule488 X _

-- admits-topological-group-structure-w-space-implies-embeds-in-w-group
private theorem rule489 (X : Type u) [TopologicalSpace X] [TopologyByExample.AdmitsTopologicalGroupStructure X] [TopologyByExample.WSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    TopologyByExample.EmbedsInWGroup.self

/-- pi-Base T000471. -/
public theorem T000471 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) → (TopologyByExample.WSpace X) → (TopologyByExample.EmbedsInWGroup X) := @rule489 X _

/-- pi-Base T000472. -/
public theorem T000472 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (TopologicalSpace.MetrizableSpace X) → (TopologyByExample.EmbedsInWGroup X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologicalSpace.PseudoMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule316 X _ h1)
  exact h2 (@rule113 X _ h3)

-- first-countable-implies-w-space
private theorem rule490 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.WSpace.of_first

/-- pi-Base T000473. -/
public theorem T000473 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (TopologyByExample.WSpace X) := @rule490 X _

-- w-space-implies-frechet-urysohn
private theorem rule491 (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.WSpace.frechet

/-- pi-Base T000474. -/
public theorem T000474 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WSpace X) → (FrechetUrysohnSpace X) := @rule491 X _

-- proximal-implies-w-space
private theorem rule492 (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.ProximalSpace.wSpace

/-- pi-Base T000475. -/
public theorem T000475 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ProximalSpace X) → (TopologyByExample.WSpace X) := @rule492 X _

-- corson-compact-implies-embeds-in-w-group
private theorem rule493 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    TopologyByExample.EmbedsInWGroup X :=
    TopologyByExample.PointGames.corson_group

/-- pi-Base T000477. -/
public theorem T000477 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CorsonCompactSpace X) → (TopologyByExample.EmbedsInWGroup X) := @rule493 X _

/-- pi-Base T000478. -/
public theorem T000478 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EmbedsInWGroup X) → (CompletelyRegularSpace X) := @rule109 X _

-- embeds-in-w-group-implies-w-space
private theorem rule494 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbedsInWGroup X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.EmbedsInWGroup.wSpace

/-- pi-Base T000479. -/
public theorem T000479 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EmbedsInWGroup X) → (TopologyByExample.WSpace X) := @rule494 X _

-- conditions-imply-continuum-space
private theorem rule495 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [PreconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.intro

/-- pi-Base T000480. -/
public theorem T000480 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (PreconnectedSpace X) → (T2Space X) → (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  exact h3 (@rule495 X _ h0 h2 h1)

-- continuum-space-implies-t2
private theorem rule496 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.toT2 h1

/-- pi-Base T000481. -/
public theorem T000481 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) → (T2Space X) := @rule496 X _

-- continuum-space-implies-compact
private theorem rule497 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    CompactSpace X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.toCompact h1

/-- pi-Base T000482. -/
public theorem T000482 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) → (CompactSpace X) := @rule497 X _

-- continuum-space-implies-connected
private theorem rule498 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) :
    PreconnectedSpace X :=
    TopologyByExample.PropertyCombinations.ContinuumSpace.toConnected h1

/-- pi-Base T000483. -/
public theorem T000483 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) → (PreconnectedSpace X) := @rule498 X _

-- sigma-connected-implies-connected
private theorem rule499 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.SigmaConnected X] :
    PreconnectedSpace X :=
    TopologyByExample.RadialMore.connected

/-- pi-Base T000484. -/
public theorem T000484 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialMore.SigmaConnected X) → (PreconnectedSpace X) := @rule499 X _

-- compact-connected-t2-implies-sigma-connected
private theorem rule500 (X : Type u) [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [T2Space X] :
    TopologyByExample.RadialMore.SigmaConnected X :=
    TopologyByExample.RadialMore.compact

/-- pi-Base T000485. -/
public theorem T000485 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X ∧ T2Space X ∧ PreconnectedSpace X) → (TopologyByExample.RadialMore.SigmaConnected X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule497 X _ h0)
  have h3 : PreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule498 X _ h0)
  have h4 : ¬(T2Space X) := fun h ↦ h1 (@rule500 X _ h2 h3 h)
  exact h4 (@rule496 X _ h0)

-- ordinal-space-implies-linearly-orderable
private theorem rule501 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    TopologyByExample.orderable_of_ordinal

/-- pi-Base T000489. -/
public theorem T000489 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.OrdinalTopologySpace X) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) := @rule501 X _

-- ordinal-space-implies-scattered
private theorem rule502 (X : Type u) [TopologicalSpace X] [TopologyByExample.OrdinalTopologySpace X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.scattered_of_ordinal

/-- pi-Base T000491. -/
public theorem T000491 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.OrdinalTopologySpace X) → (TopologyByExample.ScatteredSpace X) := @rule502 X _

-- regular-sigma-locally-finite-network-implies-gdelta-space
private theorem rule503 (X : Type u) [TopologicalSpace X] [RegularSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.GDeltaSpace.of_network

/-- pi-Base T000496. -/
public theorem T000496 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SigmaLocallyFiniteNetwork X) → (RegularSpace X) → (TopologyByExample.GDeltaSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule503 X _ h1 h0)

-- kc-implies-coherent
private theorem rule504 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.coherentSpace_of_kcSpace

-- kc-implies-unique-sequential-limits
private theorem rule505 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.UniqueSequentialLimitsSpace X :=
    TopologyByExample.uniqueSequentialLimitsSpace_of_kcSpace

-- kc-implies-well-filtered
private theorem rule506 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.wellFilteredSpace_of_kcSpace

-- regular-weakly-locally-compact-implies-completely-regular
private theorem rule507 (X : Type u) [TopologicalSpace X] [RegularSpace X] [WeaklyLocallyCompactSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace

-- t1-well-filtered-coherent-locally-compact-implies-t2
private theorem rule508 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.WellFilteredSpace X] [TopologyByExample.CoherentSpace X] [LocallyCompactSpace X] :
    T2Space X :=
    TopologyByExample.t2Space_of_t1_of_wellFiltered_of_coherent_of_locallyCompact

/-- pi-Base T000497. -/
public theorem T000497 (X : Type u) [TopologicalSpace X] :
    (LocallyCompactSpace X) → (TopologyByExample.KCSpace X) → (CompletelyRegularSpace X ∧ T2Space X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.CoherentSpace X := Classical.byContradiction fun h ↦ h (@rule504 X _ h1)
  have h4 : TopologyByExample.UniqueSequentialLimitsSpace X := Classical.byContradiction fun h ↦ h (@rule505 X _ h1)
  have h5 : TopologyByExample.WellFilteredSpace X := Classical.byContradiction fun h ↦ h (@rule506 X _ h1)
  have h6 : WeaklyLocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule300 X _ h0)
  have h7 : T1Space X := Classical.byContradiction fun h ↦ h (@rule277 X _ h4)
  have h8 : T2Space X := Classical.byContradiction fun h ↦ h (@rule508 X _ h7 h5 h3 h0)
  have h9 : ¬(CompletelyRegularSpace X) := fun h ↦ h2 (@rule167 X _ h h8)
  have h10 : ¬(RegularSpace X) := fun h ↦ h9 (@rule507 X _ h h6)
  exact h10 (@rule31 X _ h8 h6)

-- hyperconnected-locally-relatively-compact-implies-compact
private theorem rule509 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.compactSpace_of_preirreducibleSpace_of_locallyRelativelyCompactSpace

/-- pi-Base T000498. -/
public theorem T000498 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (TopologyByExample.LocallyRelativelyCompactSpace X) → (CompactSpace X) := @rule509 X _

-- locally-countable-lindelof-implies-countable
private theorem rule510 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [LindelofSpace X] :
    Countable X :=
    TopologyByExample.LocallyCountableSpace.countable

/-- pi-Base T000499. -/
public theorem T000499 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyCountableSpace X) → (LindelofSpace X) → (Countable X) := @rule510 X _

/-- pi-Base T000500. -/
public theorem T000500 (X : Type u) [TopologicalSpace X] :
    (∀ x : X, IsGδ ({x} : Set X)) → (T1Space X) := @rule87 X _

/-- pi-Base T000501. -/
public theorem T000501 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (T1Space X) → (∀ x : X, IsGδ ({x} : Set X)) := @rule219 X _

-- gdelta-space-t1-implies-gdelta-points
private theorem rule511 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.GDeltaSpace.points

/-- pi-Base T000502. -/
public theorem T000502 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GDeltaSpace X) → (T1Space X) → (∀ x : X, IsGδ ({x} : Set X)) := @rule511 X _

-- weakly-locally-compact-t2-gdelta-points-implies-first-countable
private theorem rule512 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [T2Space X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints h3

/-- pi-Base T000503. -/
public theorem T000503 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (T2Space X) → (∀ x : X, IsGδ ({x} : Set X)) → (FirstCountableTopology X) := @rule512 X _

-- k-omega-3-space-implies-k-omega-1-space
private theorem rule513 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CompactTests.KOmega false X :=
    TopologyByExample.CompactTests.omega_weaken h1

/-- pi-Base T000504. -/
public theorem T000504 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KOmega true X) → (TopologyByExample.CompactTests.KOmega false X) := @rule513 X _

/-- pi-Base T000505. -/
public theorem T000505 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KOmega false X) → (TopologyByExample.CompactTests.KOneHausdorff X) → (TopologyByExample.CompactTests.KOmega true X) := @rule72 X _

-- k-omega-3-space-implies-k3-space
private theorem rule514 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    TopologyByExample.CompactTests.KThree X :=
    TopologyByExample.CompactTests.omega_three h1

/-- pi-Base T000506. -/
public theorem T000506 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KOmega true X) → (TopologyByExample.CompactTests.KThree X) := @rule514 X _

-- k-omega-3-space-implies-normal-hausdorff
private theorem rule515 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    NormalSpace X ∧ T2Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f20_1 _ _ h1 hn)

/-- pi-Base T000507. -/
public theorem T000507 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CompactTests.KOmega true X) → (NormalSpace X ∧ T2Space X) := @rule515 X _

-- p-space-gdelta-points-implies-discrete
private theorem rule516 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] (h2 : ∀ x : X, IsGδ ({x} : Set X)) :
    DiscreteTopology X :=
    TopologyByExample.discreteTopology_of_pSpace_of_gdeltaPoints h2

/-- pi-Base T000510. -/
public theorem T000510 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PSpace X) → (∀ x : X, IsGδ ({x} : Set X)) → (DiscreteTopology X) := @rule516 X _

-- sober-implies-quasi-sober
private theorem rule517 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    QuasiSober X :=
    inferInstance

/-- pi-Base T000511. -/
public theorem T000511 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SoberSpace X) → (QuasiSober X) := @rule517 X _

/-- pi-Base T000512. -/
public theorem T000512 (X : Type u) [TopologicalSpace X] :
    (QuasiSober X) → (T0Space X) → (TopologyByExample.SoberSpace X) := @rule228 X _

-- locally-finite-implies-quasi-sober
private theorem rule518 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    QuasiSober X :=
    TopologyByExample.LocallyFiniteSpace.quasiSober

/-- pi-Base T000513. -/
public theorem T000513 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyFiniteSpace X) → (QuasiSober X) := @rule518 X _

-- quasi-sober-hyperconnected-r0-implies-indiscrete
private theorem rule519 (X : Type u) [TopologicalSpace X] [QuasiSober X] [PreirreducibleSpace X] [R0Space X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscrete_of_quasiSober_preirreducible_r0

/-- pi-Base T000514. -/
public theorem T000514 (X : Type u) [TopologicalSpace X] :
    (QuasiSober X) → (PreirreducibleSpace X) → (R0Space X) → (IndiscreteTopology X) := @rule519 X _

-- gdelta-space-p-space-implies-partition-topology
private theorem rule520 (X : Type u) [TopologicalSpace X] [TopologyByExample.GDeltaSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.GDeltaSpace.partition

/-- pi-Base T000515. -/
public theorem T000515 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GDeltaSpace X) → (TopologyByExample.PSpace X) → (TopologyByExample.PartitionTopologySpace X) := @rule520 X _

-- regular-t2-second-countable-implies-metrizable
private theorem rule521 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X] [SecondCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance

/-- pi-Base T000516. -/
public theorem T000516 (X : Type u) [TopologicalSpace X] :
    (SecondCountableTopology X) → (RegularSpace X ∧ T2Space X) → (TopologicalSpace.MetrizableSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule40 X _ h1)
  have h4 : T2Space X := Classical.byContradiction fun h ↦ h (@rule41 X _ h1)
  exact h2 (@rule521 X _ h3 h4 h0)

-- well-based-gdelta-points-implies-first-countable
private theorem rule522 (X : Type u) [TopologicalSpace X] (h1 : ∀ x : X, IsGδ ({x} : Set X)) [TopologyByExample.RadialMore.WellBased X] :
    FirstCountableTopology X :=
    TopologyByExample.SatD.wellBased_gdeltaPoints_firstCountable h1

/-- pi-Base T000518. -/
public theorem T000518 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialMore.WellBased X) → (∀ x : X, IsGδ ({x} : Set X)) → (FirstCountableTopology X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule522 X _ h1 h0)

-- r1-implies-quasi-sober
private theorem rule523 (X : Type u) [TopologicalSpace X] [R1Space X] :
    QuasiSober X :=
    inferInstance

/-- pi-Base T000519. -/
public theorem T000519 (X : Type u) [TopologicalSpace X] :
    (R1Space X) → (QuasiSober X) := @rule523 X _

-- submetrizable-implies-gdelta-diagonal
private theorem rule524 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    IsGδ (Set.diagonal X) :=
    TopologyByExample.gdeltaDiagonal_of_submetrizable

/-- pi-Base T000520. -/
public theorem T000520 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SubmetrizableSpace X) → (IsGδ (Set.diagonal X)) := @rule524 X _

-- linearly-orderable-connected-implies-locally-connected
private theorem rule525 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [PreconnectedSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.locallyConnectedSpace_of_exists_linearOrder h1

/-- pi-Base T000522. -/
public theorem T000522 (X : Type u) [TopologicalSpace X] :
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (PreconnectedSpace X) → (LocallyConnectedSpace X) := @rule525 X _

-- linearly-orderable-path-connected-implies-locally-path-connected
private theorem rule526 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) [TopologyByExample.PathPreconnectedSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.locallyPathConnectedSpace_of_exists_linearOrder h1

/-- pi-Base T000523. -/
public theorem T000523 (X : Type u) [TopologicalSpace X] :
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (TopologyByExample.PathPreconnectedSpace X) → (LocallyPathConnectedSpace X) := @rule526 X _

-- completely-metrizable-implies-baire
private theorem rule527 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    BaireSpace X :=
    TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace

-- completely-metrizable-not-scattered-implies-not-cardinality-less-than-c
private theorem rule528 (X : Type u) [TopologicalSpace X] [TopologicalSpace.IsCompletelyMetrizableSpace X] (h2 : ¬(TopologyByExample.ScatteredSpace X)) :
    ¬(Cardinal.mk X < Cardinal.continuum) :=
    not_lt.mpr (TopologyByExample.continuum_le_cardinal_of_completelyMetrizable_not_scattered h2)

/-- pi-Base T000524. -/
public theorem T000524 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.IsCompletelyMetrizableSpace X) → (¬(TopologyByExample.HasIsolatedPoint X)) → (¬(IsEmpty X)) → (¬(Cardinal.mk X < Cardinal.continuum)) := by
  intro h0 h1 h2 h3
  have h4 : BaireSpace X := Classical.byContradiction fun h ↦ h (@rule527 X _ h0)
  have h5 : ¬ IsMeagre (Set.univ : Set X) := Classical.byContradiction fun h ↦ h (@rule184 X _ h4 (not_isEmpty_iff.mp h2))
  have h6 : TopologicalSpace.MetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule130 X _ h0)
  have h7 : TopologyByExample.ScatteredSpace X := Classical.byContradiction fun h ↦ @rule528 X _ h0 h h3
  have h8 : TopologyByExample.LocallyMetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule233 X _ h6)
  have h9 : TopologyByExample.LocallyHausdorffSpace X := Classical.byContradiction fun h ↦ h (@rule224 X _ h8)
  have h10 : T1Space X := Classical.byContradiction fun h ↦ h (@rule222 X _ h9)
  have h11 : ¬(Countable X) := fun h ↦ h1 (@rule365 X _ h h10 h5)
  have h12 : ¬(Finite X) := fun h ↦ h11 (@rule68 X _ h)
  have h13 : 4 ≤ Cardinal.mk X := Classical.byContradiction fun h ↦ h (@rule71 X _ h12)
  have h14 : 3 ≤ Cardinal.mk X := Classical.byContradiction fun h ↦ h (@rule56 X _ h13)
  have h15 : ¬(Subsingleton X) := fun h ↦ @rule57 X _ h14 h
  exact h15 (@rule353 X _ h7 h1)

-- corson-compact-separable-implies-metrizable
private theorem rule529 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_separable_metrizable

/-- pi-Base T000525. -/
public theorem T000525 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (TopologyByExample.CorsonCompactSpace X) → (TopologicalSpace.MetrizableSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule529 X _ h1 h0)

-- compact-open-basis-implies-locally-compact
private theorem rule530 (X : Type u) [TopologicalSpace X] [PrespectralSpace X] :
    LocallyCompactSpace X :=
    inferInstance

-- spectral-implies-compact-open-basis
private theorem rule531 (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    PrespectralSpace X :=
    TopologyByExample.Spectral.prespectral

/-- pi-Base T000527. -/
public theorem T000527 (X : Type u) [TopologicalSpace X] :
    (SpectralSpace X) → (LocallyCompactSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(PrespectralSpace X) := fun h ↦ h1 (@rule530 X _ h)
  exact h2 (@rule531 X _ h0)

-- compact-sober-coherent-compact-open-basis-implies-spectral
private theorem rule532 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.SoberSpace X] [TopologyByExample.CoherentSpace X] [PrespectralSpace X] :
    SpectralSpace X :=
    TopologyByExample.Spectral.of_coherent

-- noetherian-implies-coherent
private theorem rule533 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.coherentSpace_of_noetherianSpace

-- noetherian-implies-compact
private theorem rule534 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    CompactSpace X :=
    inferInstance

-- noetherian-implies-compact-open-basis
private theorem rule535 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    PrespectralSpace X :=
    inferInstance

/-- pi-Base T000528. -/
public theorem T000528 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (TopologyByExample.SoberSpace X) → (SpectralSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.CoherentSpace X := Classical.byContradiction fun h ↦ h (@rule533 X _ h0)
  have h4 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule534 X _ h0)
  have h5 : ¬(PrespectralSpace X) := fun h ↦ h2 (@rule532 X _ h4 h1 h3 h)
  exact h5 (@rule535 X _ h0)

-- conditions-imply-stone-space
private theorem rule536 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] [TotallyDisconnectedSpace X] :
    CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X :=
    TopologyByExample.PropertyCombinations.StoneSpace.intro

/-- pi-Base T000529. -/
public theorem T000529 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (T2Space X) → (TotallyDisconnectedSpace X) → (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) := @rule536 X _

-- compact-open-basis-regular-implies-zero-dimensional
private theorem rule537 (X : Type u) [TopologicalSpace X] [PrespectralSpace X] [RegularSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.SampleTrivialResolutions.zeroDimensional_of_prespectral_regular

-- dieudonne-complete-implies-completely-regular
private theorem rule538 (X : Type u) [TopologicalSpace X] [TopologyByExample.DieudonneCompleteSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegular_of_dieudonneComplete

-- k-omega-3-space-ultraparacompact-implies-totally-separated
private theorem rule539 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologyByExample.UltraparacompactSpace X] :
    TotallySeparatedSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T815 _ _ h1 hn inferInstance)

-- paracompact-t2-implies-dieudonne-complete
private theorem rule540 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.SatC.dieudonneComplete_of_paracompact_t2

-- sober-implies-well-filtered
private theorem rule541 (X : Type u) [TopologicalSpace X] [TopologyByExample.SoberSpace X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.wellFilteredSpace_of_soberSpace

-- spectral-implies-coherent
private theorem rule542 (X : Type u) [TopologicalSpace X] [SpectralSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.Spectral.coherent

/-- pi-Base T000530. -/
public theorem T000530 (X : Type u) [TopologicalSpace X] :
    (SpectralSpace X) → (T1Space X) → (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.CoherentSpace X := Classical.byContradiction fun h ↦ h (@rule542 X _ h0)
  have h4 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule377 X _ h0)
  have h5 : TopologyByExample.CompactTests.KOmega false X := Classical.byContradiction fun h ↦ h (@rule59 X _ h4)
  have h6 : ParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule14 X _ h4)
  have h7 : SigmaCompactSpace X := Classical.byContradiction fun h ↦ h (@rule9 X _ h4)
  have h8 : LindelofSpace X := Classical.byContradiction fun h ↦ h (@rule30 X _ h7)
  have h9 : PrespectralSpace X := Classical.byContradiction fun h ↦ h (@rule531 X _ h0)
  have h10 : LocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule530 X _ h9)
  have h11 : TopologyByExample.SoberSpace X := Classical.byContradiction fun h ↦ h (@rule229 X _ h0)
  have h12 : TopologyByExample.WellFilteredSpace X := Classical.byContradiction fun h ↦ h (@rule541 X _ h11)
  have h13 : T2Space X := Classical.byContradiction fun h ↦ h (@rule508 X _ h1 h12 h3 h10)
  have h14 : ¬(TotallyDisconnectedSpace X) := fun h ↦ h2 (@rule536 X _ h4 h13 h)
  have h15 : TopologyByExample.DieudonneCompleteSpace X := Classical.byContradiction fun h ↦ h (@rule540 X _ h6 h13)
  have h16 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule538 X _ h15)
  have h17 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule46 X _ h16)
  have h18 : ZeroDimensionalSpace X := Classical.byContradiction fun h ↦ h (@rule537 X _ h9 h17)
  have h19 : TopologyByExample.CompactTests.KOneHausdorff X := Classical.byContradiction fun h ↦ h (@rule279 X _ h13)
  have h20 : TopologyByExample.CompactTests.KOmega true X := Classical.byContradiction fun h ↦ h (@rule72 X _ h5 h19)
  have h21 : ¬(TotallySeparatedSpace X) := fun h ↦ h14 (@rule99 X _ h)
  have h22 : ¬(TopologyByExample.UltraparacompactSpace X) := fun h ↦ h21 (@rule539 X _ h20 h)
  exact h22 (@rule382 X _ h18 h8)

-- stone-space-implies-spectral
private theorem rule543 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    SpectralSpace X :=
    TopologyByExample.Spectral.of_stone h1

/-- pi-Base T000531. -/
public theorem T000531 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) → (SpectralSpace X) := @rule543 X _

-- compact-t2-implies-connected-quasicomponents
private theorem rule544 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_compact

-- stone-space-implies-compact
private theorem rule545 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    CompactSpace X :=
    TopologyByExample.PropertyCombinations.StoneSpace.toCompact h1

-- stone-space-implies-t2
private theorem rule546 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.StoneSpace.toT2 h1

-- stone-space-implies-totally-disconnected
private theorem rule547 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    TotallyDisconnectedSpace X :=
    TopologyByExample.PropertyCombinations.StoneSpace.toTotallyDisconnected h1

-- totally-disconnected-connected-quasicomponents-implies-totally-separated
private theorem rule548 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] [TopologyByExample.ConnectedQuasicomponents X] :
    TotallySeparatedSpace X :=
    TopologyByExample.ConnectedQuasicomponents.totallySeparated

/-- pi-Base T000532. -/
public theorem T000532 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) → (TotallySeparatedSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule545 X _ h0)
  have h3 : T2Space X := Classical.byContradiction fun h ↦ h (@rule546 X _ h0)
  have h4 : TopologyByExample.ConnectedQuasicomponents X := Classical.byContradiction fun h ↦ h (@rule544 X _ h2 h3)
  have h5 : TotallyDisconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule547 X _ h0)
  exact h1 (@rule548 X _ h5 h4)

-- aleph-zero-space-core-compact-implies-polish
private theorem rule549 (X : Type u) [TopologicalSpace X] (h1 : (RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) [TopologyByExample.CoreCompactSpace X] :
    TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T106 _ _ h1 inferInstance hn)

-- hemicompact-submetrizable-implies-countable-k-network
private theorem rule550 (X : Type u) [TopologicalSpace X] [TopologyByExample.CompactTests.Hemicompact X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.CountableKNetwork X :=
    TopologyByExample.CountableKNetwork.of_hemicompact_submetrizable

-- lindelof-separable-locally-metrizable-implies-second-countable
private theorem rule551 (X : Type u) [TopologicalSpace X] [LindelofSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    SecondCountableTopology X :=
    TopologyByExample.LocalMore.second_of_local

-- locally-compact-implies-core-compact
private theorem rule552 (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] :
    TopologyByExample.CoreCompactSpace X :=
    TopologyByExample.coreCompactSpace_of_locallyCompactSpace

-- regular-t0-countable-network-implies-separable-compression
private theorem rule553 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T0Space X] [TopologyByExample.CountableNetwork X] :
    TopologyByExample.SeparableCompression X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c7_1 _ _ inferInstance inferInstance inferInstance hn)

-- t2-hereditarily-lindelof-implies-gdelta-points
private theorem rule554 (X : Type u) [TopologicalSpace X] [T2Space X] [HereditarilyLindelofSpace X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.Cardinals.gdelta_points_of_hereditarilyLindelof

/-- pi-Base T000533. -/
public theorem T000533 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableNetwork X) → (WeaklyLocallyCompactSpace X) → (T2Space X) → (SecondCountableTopology X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : HereditarilyLindelofSpace X := Classical.byContradiction fun h ↦ h (@rule312 X _ h0)
  have h5 : TopologyByExample.HereditarilySeparableSpace X := Classical.byContradiction fun h ↦ h (@rule146 X _ h0)
  have h6 : LindelofSpace X := Classical.byContradiction fun h ↦ h (@rule307 X _ h4)
  have h7 : TopologicalSpace.SeparableSpace X := Classical.byContradiction fun h ↦ h (@rule461 X _ h5)
  have h8 : ¬(TopologyByExample.LocallyMetrizableSpace X) := fun h ↦ h3 (@rule551 X _ h6 h7 h)
  have h9 : SigmaCompactSpace X := Classical.byContradiction fun h ↦ h (@rule106 X _ h6 h1)
  have h10 : ¬(TopologicalSpace.MetrizableSpace X) := fun h ↦ h8 (@rule233 X _ h)
  have h11 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) := fun h ↦ h10 (@rule130 X _ h)
  have h12 : ¬(TopologicalSpace.SeparableSpace X ∧ TopologicalSpace.IsCompletelyMetrizableSpace X) := fun h ↦ h11 (@rule248 X _ h)
  have h13 : ∀ x : X, IsGδ ({x} : Set X) := Classical.byContradiction fun h ↦ h (@rule554 X _ h2 h4)
  have h14 : T1Space X := Classical.byContradiction fun h ↦ h (@rule87 X _ h13)
  have h15 : T0Space X := Classical.byContradiction fun h ↦ h (@rule177 X _ h14)
  have h16 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule31 X _ h2 h1)
  have h17 : RegularSpace X ∧ T2Space X := Classical.byContradiction fun h ↦ h (@rule32 X _ h16 h2)
  have h18 : TopologyByExample.SeparableCompression X := Classical.byContradiction fun h ↦ h (@rule553 X _ h16 h15 h0)
  have h19 : LocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule301 X _ h16 h1)
  have h20 : TopologyByExample.CoreCompactSpace X := Classical.byContradiction fun h ↦ h (@rule552 X _ h19)
  have h21 : ¬((RegularSpace X ∧ T2Space X) ∧ TopologyByExample.CountableKNetwork X) := fun h ↦ h12 (@rule549 X _ h h20)
  have h22 : ¬(TopologyByExample.CountableKNetwork X) := fun h ↦ h21 (@rule175 X _ h17 h)
  have h23 : TopologyByExample.SubmetrizableSpace X := Classical.byContradiction fun h ↦ h (@rule445 X _ h18)
  have h24 : ¬(TopologyByExample.CompactTests.Hemicompact X) := fun h ↦ h22 (@rule550 X _ h h23)
  exact h24 (@rule6 X _ h1 h9)

-- submetrizable-countably-compact-implies-metrizable
private theorem rule555 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] [CountablyCompactSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace

/-- pi-Base T000534. -/
public theorem T000534 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (TopologyByExample.SubmetrizableSpace X) → (TopologicalSpace.MetrizableSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule555 X _ h1 h0)

-- locally-n-euclidean-implies-locally-euclidean
private theorem rule556 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed false X) :
    TopologyByExample.LocalModels.Variable false X :=
    TopologyByExample.LocalModels.Fixed.variable h1

/-- pi-Base T000535. -/
public theorem T000535 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Fixed false X) → (TopologyByExample.LocalModels.Variable false X) := @rule556 X _

/-- pi-Base T000540. -/
public theorem T000540 (X : Type u) [TopologicalSpace X] :
    (T2Space X) → (HereditarilyLindelofSpace X) → (∀ x : X, IsGδ ({x} : Set X)) := @rule554 X _

/-- pi-Base T000541. -/
public theorem T000541 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.RadialMore.SigmaConnected X) := @rule366 X _

-- shrinking-implies-normal
private theorem rule557 (X : Type u) [TopologicalSpace X] [TopologyByExample.ShrinkingSpace X] :
    NormalSpace X :=
    TopologyByExample.normal_of_shrinking

/-- pi-Base T000542. -/
public theorem T000542 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ShrinkingSpace X) → (NormalSpace X) := @rule557 X _

-- metacompact-implies-submetacompact
private theorem rule558 (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.SubmetacompactSpace X :=
    TopologyByExample.submeta_of_metacompact

/-- pi-Base T000544. -/
public theorem T000544 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.MetacompactSpace X) → (TopologyByExample.SubmetacompactSpace X) := @rule558 X _

-- hereditarily-connected-implies-hyperconnected
private theorem rule559 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.preirreducibleSpace

/-- pi-Base T000546. -/
public theorem T000546 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (PreirreducibleSpace X) := @rule559 X _

-- hereditarily-connected-implies-completely-normal
private theorem rule560 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    CompletelyNormalSpace X :=
    TopologyByExample.HereditarilyConnectedSpace.completelyNormalSpace

/-- pi-Base T000547. -/
public theorem T000547 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (CompletelyNormalSpace X) := @rule560 X _

/-- pi-Base T000548. -/
public theorem T000548 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (CompletelyNormalSpace X) → (TopologyByExample.HereditarilyConnectedSpace X) := @rule343 X _

-- shrinking-hyperconnected-implies-ultraparacompact
private theorem rule561 (X : Type u) [TopologicalSpace X] [TopologyByExample.ShrinkingSpace X] [PreirreducibleSpace X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.HasFocalPoint.ultra_of_shrinking_hyperconnected

/-- pi-Base T000550. -/
public theorem T000550 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ShrinkingSpace X) → (PreirreducibleSpace X) → (TopologyByExample.UltraparacompactSpace X) := @rule561 X _

-- has-focal-point-homogeneous-implies-indiscrete
private theorem rule562 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] [TopologyByExample.HomogeneousSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.HasFocalPoint.indiscrete_of_homogeneous

/-- pi-Base T000552. -/
public theorem T000552 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasFocalPoint X) → (TopologyByExample.HomogeneousSpace X) → (IndiscreteTopology X) := @rule562 X _

-- hereditarily-connected-implies-locally-contractible
private theorem rule563 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a8_3 _ _ inferInstance hn)

/-- pi-Base T000553. -/
public theorem T000553 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (TopologyByExample.LocalHomotopy.LocalContractible (X)) := @rule563 X _

-- alexandrov-implies-b-space
private theorem rule564 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] :
    TopologyByExample.BSpace X :=
    TopologyByExample.bSpace_of_alexandrovDiscrete

-- b-space-implies-compact-open-basis
private theorem rule565 (X : Type u) [TopologicalSpace X] [TopologyByExample.BSpace X] :
    PrespectralSpace X :=
    TopologyByExample.prespectralSpace_of_bSpace

-- completely-normal-implies-coherent
private theorem rule566 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    TopologyByExample.CoherentSpace X :=
    TopologyByExample.CompletelyNormalSpace.coherentSpace

/-- pi-Base T000554. -/
public theorem T000554 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (CompactSpace X) → (TopologyByExample.SoberSpace X) → (AlexandrovDiscrete X) → (SpectralSpace X) := by
  intro h0 h1 h2 h3
  apply Classical.byContradiction
  intro h4
  have h5 : TopologyByExample.BSpace X := Classical.byContradiction fun h ↦ h (@rule564 X _ h3)
  have h6 : PrespectralSpace X := Classical.byContradiction fun h ↦ h (@rule565 X _ h5)
  have h7 : ¬(TopologyByExample.CoherentSpace X) := fun h ↦ h4 (@rule532 X _ h1 h2 h h6)
  have h8 : ¬(CompletelyNormalSpace X) := fun h ↦ h7 (@rule566 X _ h)
  exact h8 (@rule560 X _ h0)

-- ultraparacompact-connected-nonempty-implies-has-focal-point
private theorem rule567 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] [PreconnectedSpace X] (h3 : ¬(IsEmpty X)) :
    TopologyByExample.HasFocalPoint X :=
    TopologyByExample.HasFocalPoint.of_ultraparacompact_connected h3

/-- pi-Base T000556. -/
public theorem T000556 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraparacompactSpace X) → (PreconnectedSpace X) → (¬(IsEmpty X)) → (TopologyByExample.HasFocalPoint X) := @rule567 X _

-- t0-alexandrov-second-countable-implies-countable
private theorem rule568 (X : Type u) [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X] [SecondCountableTopology X] :
    Countable X :=
    TopologyByExample.countable_of_alexandrovDiscrete_of_secondCountableTopology

/-- pi-Base T000557. -/
public theorem T000557 (X : Type u) [TopologicalSpace X] :
    (T0Space X) → (AlexandrovDiscrete X) → (SecondCountableTopology X) → (Countable X) := @rule568 X _

-- has-cut-point-implies-at-least-three-points
private theorem rule569 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] :
    3 ≤ Cardinal.mk X :=
    TopologyByExample.SmallCardinalities.three_of_hasCutPoint

/-- pi-Base T000558. -/
public theorem T000558 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCutPoint X) → (3 ≤ Cardinal.mk X) := @rule569 X _

-- discrete-countable-extent-implies-countable
private theorem rule570 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] (h2 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    Countable X :=
    TopologyByExample.countable_of_countableExtent h2

/-- pi-Base T000559. -/
public theorem T000559 (X : Type u) [TopologicalSpace X] :
    (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (DiscreteTopology X) → (Countable X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule570 X _ h1 h0)

-- hereditarily-separable-implies-countable-spread
private theorem rule571 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilySeparable

/-- pi-Base T000560. -/
public theorem T000560 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilySeparableSpace X) → (TopologyByExample.CountableSpread X) := @rule571 X _

-- countable-spread-implies-countable-extent
private theorem rule572 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_countableSpread

/-- pi-Base T000561. -/
public theorem T000561 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSpread X) → (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := @rule572 X _

-- lindelof-implies-countable-extent
private theorem rule573 (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_lindelofSpace

/-- pi-Base T000562. -/
public theorem T000562 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := @rule573 X _

-- countable-spread-implies-countable-chain-condition
private theorem rule574 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.ccc_of_countableSpread

/-- pi-Base T000563. -/
public theorem T000563 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSpread X) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := @rule574 X _

-- locally-finite-implies-locally-countable
private theorem rule575 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.LocallyCountableSpace X :=
    TopologyByExample.LocallyFiniteSpace.locally_countable

/-- pi-Base T000564. -/
public theorem T000564 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyFiniteSpace X) → (TopologyByExample.LocallyCountableSpace X) := @rule575 X _

-- locally-finite-implies-alexandrov
private theorem rule576 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.LocallyFiniteSpace.alexandrov

/-- pi-Base T000565. -/
public theorem T000565 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyFiniteSpace X) → (AlexandrovDiscrete X) := @rule576 X _

-- hereditarily-connected-implies-countable-spread
private theorem rule577 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.countableSpread_of_hereditarilyConnected

/-- pi-Base T000566. -/
public theorem T000566 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (TopologyByExample.CountableSpread X) := @rule577 X _

-- limit-point-compact-implies-countable-extent
private theorem rule578 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_limitPointCompact h1

/-- pi-Base T000569. -/
public theorem T000569 (X : Type u) [TopologicalSpace X] :
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) → (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := @rule578 X _

-- proximal-implies-completely-regular
private theorem rule579 (X : Type u) [TopologicalSpace X] [TopologyByExample.ProximalSpace X] :
    CompletelyRegularSpace X :=
    TopologyByExample.ProximalSpace.completelyRegular

/-- pi-Base T000570. -/
public theorem T000570 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ProximalSpace X) → (CompletelyRegularSpace X) := @rule579 X _

-- almost-discrete-implies-not-discrete
private theorem rule580 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    ¬(DiscreteTopology X) :=
    TopologyByExample.AlmostDiscreteSpace.not_discreteTopology

/-- pi-Base T000571. -/
public theorem T000571 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (¬(DiscreteTopology X)) := @rule580 X _

-- almost-discrete-implies-door
private theorem rule581 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.DoorSpace X :=
    TopologyByExample.DoorSpace.of_almostDiscrete

/-- pi-Base T000572. -/
public theorem T000572 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.DoorSpace X) := @rule581 X _

/-- pi-Base T000573. -/
public theorem T000573 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.ScatteredSpace X) := @rule196 X _

-- almost-discrete-implies-hereditarily-collectionwise-normal
private theorem rule582 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwise_of_almostDiscrete

/-- pi-Base T000575. -/
public theorem T000575 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) := @rule582 X _

/-- pi-Base T000577. -/
public theorem T000577 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DoorSpace X) → (T2Space X) → (¬(DiscreteTopology X)) → (TopologyByExample.AlmostDiscreteSpace X) := @rule198 X _

/-- pi-Base T000579. -/
public theorem T000579 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasDispersionPoint X) → (3 ≤ Cardinal.mk X) → (TopologyByExample.HasCutPoint X) := @rule474 X _

-- w-space-locally-countable-implies-first-countable
private theorem rule583 (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] [TopologyByExample.LocallyCountableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.WSpace.of_locally_countable

/-- pi-Base T000580. -/
public theorem T000580 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WSpace X) → (TopologyByExample.LocallyCountableSpace X) → (FirstCountableTopology X) := @rule583 X _

-- simply-connected-implies-unique-path-class
private theorem rule584 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    TopologyByExample.uniquePathClass_of_simplyConnectedSpace

/-- pi-Base T000583. -/
public theorem T000583 (X : Type u) [TopologicalSpace X] :
    (ContractibleSpace X) → (IsEmpty X ∨ SimplyConnectedSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : SimplyConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule60 X _ h0)
  exact h1 (@rule584 X _ h2)

/-- pi-Base T000584. -/
public theorem T000584 (X : Type u) [TopologicalSpace X] :
    (ContractibleSpace X) → (¬(IsEmpty X)) := by
  intro h0 h1
  have h2 : SimplyConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule60 X _ h0)
  exact @rule75 X _ h2 h1

-- hereditarily-connected-not-empty-space-property-implies-contractible
private theorem rule585 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] (h2 : ¬(IsEmpty X)) :
    ContractibleSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a8_1 _ _ inferInstance h2 hn)

/-- pi-Base T000585. -/
public theorem T000585 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (¬(IsEmpty X)) → (ContractibleSpace X) := @rule585 X _

-- metacompact-implies-meta-lindelof
private theorem rule586 (X : Type u) [TopologicalSpace X] [TopologyByExample.MetacompactSpace X] :
    TopologyByExample.MetaLindelofSpace X :=
    TopologyByExample.meta_of_metacompact

/-- pi-Base T000586. -/
public theorem T000586 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.MetacompactSpace X) → (TopologyByExample.MetaLindelofSpace X) := @rule586 X _

-- connected-linearly-orderable-has-cut-point
private theorem rule587 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] (h2 : ¬(Subsingleton X)) (h3 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.HasCutPoint X :=
    TopologyByExample.hasCutPoint_of_linearlyOrderable h2 h3

/-- pi-Base T000588. -/
public theorem T000588 (X : Type u) [TopologicalSpace X] :
    (PreconnectedSpace X) → (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (3 ≤ Cardinal.mk X) → (TopologyByExample.HasCutPoint X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : ¬(Subsingleton X) := fun h ↦ @rule57 X _ h2 h
  exact h3 (@rule587 X _ h0 h4 h1)

-- compact-ultraconnected-nonempty-implies-contractible
private theorem rule588 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] [Nonempty X] :
    ContractibleSpace X :=
    TopologyByExample.SpecializationContractions.compact_ultraconnected_contractible

-- empty-implies-unique-path-class
private theorem rule589 (X : Type u) [TopologicalSpace X] [IsEmpty X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
    TopologyByExample.uniquePathClass_of_isEmpty

-- indiscrete-implies-compact
private theorem rule590 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    CompactSpace X :=
    inferInstance

-- indiscrete-implies-ultraconnected
private theorem rule591 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.UltraconnectedSpace X :=
    inferInstance

/-- pi-Base T000589. -/
public theorem T000589 (X : Type u) [TopologicalSpace X] :
    (IndiscreteTopology X) → (IsEmpty X ∨ SimplyConnectedSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(IsEmpty X) := fun h ↦ h1 (@rule589 X _ h)
  have h3 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule590 X _ h0)
  have h4 : TopologyByExample.UltraconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule591 X _ h0)
  have h5 : ContractibleSpace X := Classical.byContradiction fun h ↦ h (@rule588 X _ h3 h4 (not_isEmpty_iff.mp h2))
  have h6 : SimplyConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule60 X _ h5)
  exact h1 (@rule584 X _ h6)

-- unique-path-class-implies-path-connected
private theorem rule592 (X : Type u) [TopologicalSpace X] (h1 : IsEmpty X ∨ SimplyConnectedSpace X) :
    TopologyByExample.PathPreconnectedSpace X :=
    TopologyByExample.pathPreconnectedSpace_of_uniquePathClass h1

/-- pi-Base T000590. -/
public theorem T000590 (X : Type u) [TopologicalSpace X] :
    (IsEmpty X ∨ SimplyConnectedSpace X) → (TopologyByExample.PathPreconnectedSpace X) := @rule592 X _

-- has-generic-point-implies-contractible
private theorem rule593 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    ContractibleSpace X :=
    TopologyByExample.HasGenericPoint.contractible

/-- pi-Base T000591. -/
public theorem T000591 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasGenericPoint X) → (ContractibleSpace X) := @rule593 X _

-- has-generic-point-implies-separable
private theorem rule594 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.HasGenericPoint.separable

/-- pi-Base T000592. -/
public theorem T000592 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasGenericPoint X) → (TopologicalSpace.SeparableSpace X) := @rule594 X _

-- has-generic-point-implies-hyperconnected
private theorem rule595 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    PreirreducibleSpace X :=
    TopologyByExample.HasGenericPoint.hyperconnected

/-- pi-Base T000593. -/
public theorem T000593 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasGenericPoint X) → (PreirreducibleSpace X) := @rule595 X _

-- quasi-sober-hyperconnected-implies-has-generic-point
private theorem rule596 (X : Type u) [TopologicalSpace X] [QuasiSober X] [PreirreducibleSpace X] [Nonempty X] :
    TopologyByExample.HasGenericPoint X :=
    TopologyByExample.HasGenericPoint.of_quasi_sober

/-- pi-Base T000594. -/
public theorem T000594 (X : Type u) [TopologicalSpace X] :
    (QuasiSober X) → (PreirreducibleSpace X) → (¬(IsEmpty X)) → (TopologyByExample.HasGenericPoint X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  exact h3 (@rule596 X _ h0 h1 (not_isEmpty_iff.mp h2))

-- has-generic-point-r0-implies-indiscrete
private theorem rule597 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [R0Space X] :
    IndiscreteTopology X :=
    TopologyByExample.HasGenericPoint.indiscrete

/-- pi-Base T000595. -/
public theorem T000595 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasGenericPoint X) → (R0Space X) → (IndiscreteTopology X) := @rule597 X _

-- has-generic-point-homogeneous-implies-indiscrete
private theorem rule598 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [TopologyByExample.HomogeneousSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.HasGenericPoint.indiscrete_of_homogeneous

/-- pi-Base T000596. -/
public theorem T000596 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasGenericPoint X) → (TopologyByExample.HomogeneousSpace X) → (IndiscreteTopology X) := @rule598 X _

-- hyperconnected-has-isolated-point-implies-has-generic-point
private theorem rule599 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasIsolatedPoint X] :
    TopologyByExample.HasGenericPoint X :=
    TopologyByExample.HasGenericPoint.of_isolated

/-- pi-Base T000597. -/
public theorem T000597 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (TopologyByExample.HasIsolatedPoint X) → (TopologyByExample.HasGenericPoint X) := @rule599 X _

-- has-focal-point-implies-ultraconnected
private theorem rule600 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.HasFocalPoint.ultraconnected

/-- pi-Base T000598. -/
public theorem T000598 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasFocalPoint X) → (TopologyByExample.UltraconnectedSpace X) := @rule600 X _

-- has-focal-point-implies-ultraparacompact
private theorem rule601 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    TopologyByExample.UltraparacompactSpace X :=
    TopologyByExample.HasFocalPoint.ultraparacompact

/-- pi-Base T000599. -/
public theorem T000599 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasFocalPoint X) → (TopologyByExample.UltraparacompactSpace X) := @rule601 X _

-- compact-ultraconnected-implies-sequentially-compact
private theorem rule602 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.UltraconnectedSpace X] :
    SeqCompactSpace X :=
    TopologyByExample.seqCompactSpace_of_compactSpace_of_ultraconnectedSpace

-- has-focal-point-implies-compact
private theorem rule603 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    CompactSpace X :=
    TopologyByExample.HasFocalPoint.compact

/-- pi-Base T000600. -/
public theorem T000600 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasFocalPoint X) → (SeqCompactSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule603 X _ h0)
  have h3 : ¬(TopologyByExample.UltraconnectedSpace X) := fun h ↦ h1 (@rule602 X _ h2 h)
  exact h3 (@rule600 X _ h0)

-- has-focal-point-implies-contractible
private theorem rule604 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    ContractibleSpace X :=
    TopologyByExample.HasFocalPoint.contractible

/-- pi-Base T000601. -/
public theorem T000601 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasFocalPoint X) → (ContractibleSpace X) := @rule604 X _

-- path-dispersion-not-hyperconnected-implies-ultraconnected
private theorem rule605 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] [TopologyByExample.HasDispersionPoint X] (h3 : ¬(PreirreducibleSpace X)) :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnectedSpace_of_path_dispersion_not_preirreducible h3

-- scattered-no-isolated-implies-not-dispersion-point
private theorem rule606 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] (h2 : ¬(TopologyByExample.HasIsolatedPoint X)) :
    ¬(TopologyByExample.HasDispersionPoint X) :=
    TopologyByExample.PolishSpaces.scattered_no_isolated_not_hasDispersionPoint h2

-- t0-has-dispersion-point-implies-has-closed-point
private theorem rule607 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.SampleTrivialResolutions.hasClosedPoint_of_t0_hasDispersionPoint

-- t0-has-dispersion-point-implies-sober
private theorem rule608 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.HasDispersionPoint X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.t0_hasDispersionPoint_soberSpace

-- ultraconnected-has-closed-point-implies-has-focal-point
private theorem rule609 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] :
    TopologyByExample.HasFocalPoint X :=
    TopologyByExample.HasFocalPoint.of_ultraconnected_closed

/-- pi-Base T000602. -/
public theorem T000602 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.HasDispersionPoint X) → (¬(TopologyByExample.HasGenericPoint X)) → (TopologyByExample.HasFocalPoint X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : TopologyByExample.BiconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule145 X _ h1)
  have h5 : PreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule131 X _ h4)
  by_cases h6 : ContractibleSpace X
  · have h7 : SimplyConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule60 X _ h6)
    have h8 : ¬(IsEmpty X) := fun h ↦ @rule75 X _ h7 h
    have h9 : ¬(TopologyByExample.UltraparacompactSpace X) := fun h ↦ h3 (@rule567 X _ h h5 h8)
    have h10 : ¬(TopologyByExample.PartitionTopologySpace X) := fun h ↦ h9 (@rule488 X _ h)
    have h11 : ¬(IndiscreteTopology X) := fun h ↦ h10 (@rule471 X _ h)
    have h12 : T0Space X := Classical.byContradiction fun h ↦ h11 (@rule473 X _ h1 h)
    have h13 : TopologyByExample.HasClosedPoint X := Classical.byContradiction fun h ↦ h (@rule607 X _ h12 h1)
    have h14 : TopologyByExample.SoberSpace X := Classical.byContradiction fun h ↦ h (@rule608 X _ h12 h1)
    have h15 : QuasiSober X := Classical.byContradiction fun h ↦ h (@rule517 X _ h14)
    have h16 : ¬(PreirreducibleSpace X) := fun h ↦ h2 (@rule596 X _ h15 h (not_isEmpty_iff.mp h8))
    have h17 : TopologyByExample.UltraconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule605 X _ h0 h1 h16)
    exact h3 (@rule609 X _ h17 h13)
  · by_cases h7 : DiscreteTopology X
    · have h8 : ¬(TopologyByExample.HasIsolatedPoint X) := fun h ↦ h6 (@rule358 X _ h5 h7 h)
      have h9 : TopologyByExample.ScatteredSpace X := Classical.byContradiction fun h ↦ h (@rule197 X _ h7)
      exact @rule606 X _ h9 h8 h1
    · have h8 : ¬(Subsingleton X) := fun h ↦ h7 (@rule302 X _ h)
      have h9 : ¬(IsEmpty X) := fun h ↦ h8 (@rule64 X _ h)
      have h10 : ¬(TopologyByExample.UltraparacompactSpace X) := fun h ↦ h3 (@rule567 X _ h h5 h9)
      have h11 : ¬(TopologyByExample.PartitionTopologySpace X) := fun h ↦ h10 (@rule488 X _ h)
      have h12 : ¬(IndiscreteTopology X) := fun h ↦ h11 (@rule471 X _ h)
      have h13 : T0Space X := Classical.byContradiction fun h ↦ h12 (@rule473 X _ h1 h)
      have h14 : TopologyByExample.HasClosedPoint X := Classical.byContradiction fun h ↦ h (@rule607 X _ h13 h1)
      have h15 : TopologyByExample.SoberSpace X := Classical.byContradiction fun h ↦ h (@rule608 X _ h13 h1)
      have h16 : QuasiSober X := Classical.byContradiction fun h ↦ h (@rule517 X _ h15)
      have h17 : ¬(PreirreducibleSpace X) := fun h ↦ h2 (@rule596 X _ h16 h (not_isEmpty_iff.mp h9))
      have h18 : TopologyByExample.UltraconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule605 X _ h0 h1 h17)
      exact h3 (@rule609 X _ h18 h14)

-- separable-implies-density-at-most-c
private theorem rule610 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum :=
    TopologyByExample.SmallDensity.of_separable

/-- pi-Base T000603. -/
public theorem T000603 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) := @rule610 X _

-- cardinality-at-most-c-implies-density-at-most-c
private theorem rule611 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    TopologyByExample.Cardinals.density X ≤ Cardinal.continuum :=
    TopologyByExample.SmallDensity.of_card h1

/-- pi-Base T000604. -/
public theorem T000604 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X ≤ Cardinal.continuum) → (TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) := @rule611 X _

-- scattered-t0-implies-sober
private theorem rule612 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [T0Space X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.soberSpace_of_scatteredSpace

/-- pi-Base T000605. -/
public theorem T000605 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.SoberSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.DoorSpace X := Classical.byContradiction fun h ↦ h (@rule581 X _ h0)
  have h3 : TopologyByExample.ScatteredSpace X := Classical.byContradiction fun h ↦ h (@rule196 X _ h0)
  have h4 : T0Space X := Classical.byContradiction fun h ↦ h (@rule194 X _ h2)
  exact h1 (@rule612 X _ h3 h4)

-- almost-discrete-t1-implies-strongly-kc
private theorem rule613 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] [T1Space X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_almostDiscrete_t1

/-- pi-Base T000607. -/
public theorem T000607 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (T1Space X) → (TopologyByExample.StronglyKCSpace X) := @rule613 X _

-- totally-disconnected-implies-sober
private theorem rule614 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.SoberSpace X :=
    TopologyByExample.SizeTwoGapResolutions.soberSpace_of_totallyDisconnected

/-- pi-Base T000608. -/
public theorem T000608 (X : Type u) [TopologicalSpace X] :
    (TotallyDisconnectedSpace X) → (TopologyByExample.SoberSpace X) := @rule614 X _

-- has-generic-point-t0-alexandrov-implies-has-isolated-point
private theorem rule615 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] [T0Space X] [AlexandrovDiscrete X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.HasGenericPoint.isolated_of_t0_alexandrov

/-- pi-Base T000609. -/
public theorem T000609 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasGenericPoint X) → (T0Space X) → (AlexandrovDiscrete X) → (TopologyByExample.HasIsolatedPoint X) := @rule615 X _

-- cech-complete-implies-tychonoff-space
private theorem rule616 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    TopologyByExample.tychonoff_of_cech

/-- pi-Base T000610. -/
public theorem T000610 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CechCompleteSpace X) → (CompletelyRegularSpace X ∧ T2Space X) := @rule616 X _

/-- pi-Base T000611. -/
public theorem T000611 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EmbeddableInRealLine X) → (PreconnectedSpace X) → (¬(IsEmpty X)) → (ContractibleSpace X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  exact h3 (@rule287 X _ h1 h0 (not_isEmpty_iff.mp h2))

-- has-focal-point-implies-markov-rothberger
private theorem rule617 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasFocalPoint X] :
    TopologyByExample.CoverGames.Wins .point .one .current X :=
    TopologyByExample.HasFocalPoint.markovRothberger

/-- pi-Base T000613. -/
public theorem T000613 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasFocalPoint X) → (TopologyByExample.CoverGames.Wins .point .one .current X) := @rule617 X _

-- pseudoradial-gdelta-points-implies-sequential
private theorem rule618 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Pseudo X] (h2 : ∀ x : X, IsGδ ({x} : Set X)) :
    SequentialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r5_1 _ _ inferInstance h2 hn)

/-- pi-Base T000614. -/
public theorem T000614 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialSpace X) → (∀ x : X, IsGδ ({x} : Set X)) → (FrechetUrysohnSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ¬(TopologyByExample.CountablyTightSpace X) := fun h ↦ h2 (@rule262 X _ h0 h)
  have h4 : TopologyByExample.RadialMore.Pseudo X := Classical.byContradiction fun h ↦ h (@rule256 X _ h0)
  have h5 : SequentialSpace X := Classical.byContradiction fun h ↦ h (@rule618 X _ h4 h1)
  exact h3 (@rule237 X _ h5)

-- developable-t0-implies-gdelta-diagonal
private theorem rule619 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] [T0Space X] :
    IsGδ (Set.diagonal X) :=
    TopologyByExample.Develop.diagonal

-- developable-t1-implies-semimetrizable
private theorem rule620 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] [T1Space X] :
    TopologyByExample.Develop.Semi X :=
    TopologyByExample.Develop.semi

/-- pi-Base T000615. -/
public theorem T000615 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Developable X) → (T0Space X) → (TopologyByExample.Develop.Semi X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : IsGδ (Set.diagonal X) := Classical.byContradiction fun h ↦ h (@rule619 X _ h0 h1)
  have h4 : ¬(T1Space X) := fun h ↦ h2 (@rule620 X _ h0 h)
  have h5 : ∀ x : X, IsGδ ({x} : Set X) := Classical.byContradiction fun h ↦ h (@rule86 X _ h3)
  exact h4 (@rule87 X _ h5)

-- semimetrizable-implies-first-countable
private theorem rule621 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    FirstCountableTopology X :=
    TopologyByExample.Develop.semi_first

/-- pi-Base T000616. -/
public theorem T000616 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Semi X) → (FirstCountableTopology X) := @rule621 X _

-- has-generic-point-implies-strongly-choquet
private theorem rule622 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasGenericPoint X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.generic

/-- pi-Base T000617. -/
public theorem T000617 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasGenericPoint X) → (TopologyByExample.StronglyChoquetSpace X) := @rule622 X _

-- ultraconnected-has-cut-point-implies-has-closed-point
private theorem rule623 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasCutPoint X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.HasCutPoint.closed_of_ultraconnected

/-- pi-Base T000618. -/
public theorem T000618 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.HasCutPoint X) → (TopologyByExample.HasClosedPoint X) := @rule623 X _

-- hyperconnected-has-cut-point-implies-has-isolated-point
private theorem rule624 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [TopologyByExample.HasCutPoint X] :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.HasCutPoint.isolated_of_hyperconnected

/-- pi-Base T000619. -/
public theorem T000619 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (TopologyByExample.HasCutPoint X) → (TopologyByExample.HasIsolatedPoint X) := @rule624 X _

/-- pi-Base T000620. -/
public theorem T000620 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (¬(TopologyByExample.HasCutPoint X)) := @rule475 X _

-- discrete-implies-extremally-disconnected
private theorem rule625 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    ExtremallyDisconnected X :=
    inferInstance

-- hyperconnected-not-has-focal-point-has-closed-point-implies-not-pseudonormal
private theorem rule626 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] (h2 : ¬(TopologyByExample.HasFocalPoint X)) [TopologyByExample.HasClosedPoint X] :
    ¬(TopologyByExample.PseudonormalSpace X) :=
    TopologyByExample.PseudonormalSpace.not_of_hyperconnected h2

-- k-omega-3-space-implies-normal
private theorem rule627 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) :
    NormalSpace X :=
    TopologyByExample.SatA.omega_normal h1

/-- pi-Base T000621. -/
public theorem T000621 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasClosedPoint X) → (¬(IsEmpty X)) := by
  intro h0 h1
  have h2 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule64 X _ h1)
  have h3 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule57 X _ h h2
  have h4 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h3 (@rule56 X _ h)
  have h5 : Finite X := Classical.byContradiction fun h ↦ h4 (@rule71 X _ h)
  have h6 : AlexandrovDiscrete X := Classical.byContradiction fun h ↦ h (@rule65 X _ h5)
  have h7 : TopologyByExample.PSpace X := Classical.byContradiction fun h ↦ h (@rule53 X _ h6)
  have h8 : TopologyByExample.AnticompactSpace X := Classical.byContradiction fun h ↦ h (@rule66 X _ h5)
  have h9 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule67 X _ h5)
  have h10 : TopologyByExample.CompactTests.KOmega false X := Classical.byContradiction fun h ↦ h (@rule59 X _ h9)
  have h11 : Countable X := Classical.byContradiction fun h ↦ h (@rule68 X _ h5)
  have h12 : Cardinal.mk X < Cardinal.continuum := Classical.byContradiction fun h ↦ h (@rule61 X _ h11)
  have h13 : Cardinal.mk X ≤ Cardinal.continuum := Classical.byContradiction fun h ↦ h (@rule58 X _ h12)
  have h14 : TopologyByExample.CoverGames.Wins .omega .one .sequence X := Classical.byContradiction fun h ↦ h (@rule62 X _ h11)
  have h15 : ¬(SimplyConnectedSpace X) := fun h ↦ @rule75 X _ h h1
  have h16 : ¬(ContractibleSpace X) := fun h ↦ h15 (@rule60 X _ h)
  have h17 : ¬(TopologyByExample.HasFocalPoint X) := fun h ↦ h16 (@rule604 X _ h)
  have h18 : TopologyByExample.ArcConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule78 X _ h2)
  have h19 : DiscreteTopology X := Classical.byContradiction fun h ↦ h (@rule54 X _ h8 h18)
  have h20 : TopologyByExample.PathPreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule50 X _ h18)
  have h21 : TopologyByExample.SeparableCompression X := Classical.byContradiction fun h ↦ h (@rule63 X _ h19 h13)
  have h22 : ExtremallyDisconnected X := Classical.byContradiction fun h ↦ h (@rule625 X _ h19)
  have h23 : TopologyByExample.TotallyPathDisconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule73 X _ h14 h21)
  have h24 : TopologyByExample.CompactTests.KTwoHausdorff X := Classical.byContradiction fun h ↦ h (@rule74 X _ h7 h23)
  have h25 : TopologyByExample.CompactTests.KOneHausdorff X := Classical.byContradiction fun h ↦ h (@rule55 X _ h8 h24)
  have h26 : TopologyByExample.CompactTests.KOmega true X := Classical.byContradiction fun h ↦ h (@rule72 X _ h10 h25)
  have h27 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule627 X _ h26)
  have h28 : TopologyByExample.PseudonormalSpace X := Classical.byContradiction fun h ↦ h (@rule437 X _ h27)
  have h29 : ¬(PreirreducibleSpace X) := fun h ↦ @rule626 X _ h h17 h0 h28
  have h30 : ¬(PreconnectedSpace X) := fun h ↦ h29 (@rule150 X _ h22 h)
  exact h30 (@rule51 X _ h20)

-- ultraconnected-shrinking-nonempty-implies-has-focal-point
private theorem rule628 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.ShrinkingSpace X] (h3 : ¬(IsEmpty X)) :
    TopologyByExample.HasFocalPoint X :=
    TopologyByExample.HasFocalPoint.of_ultraconnected_shrinking h3

/-- pi-Base T000622. -/
public theorem T000622 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.ShrinkingSpace X) → (¬(IsEmpty X)) → (TopologyByExample.HasFocalPoint X) := @rule628 X _

-- semimetrizable-implies-symmetrizable
private theorem rule629 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    TopologyByExample.Develop.Symmetrizable X :=
    TopologyByExample.Develop.symm

/-- pi-Base T000624. -/
public theorem T000624 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Semi X) → (TopologyByExample.Develop.Symmetrizable X) := @rule629 X _

-- symmetrizable-implies-t1
private theorem rule630 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    T1Space X :=
    TopologyByExample.Develop.t1

/-- pi-Base T000625. -/
public theorem T000625 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Symmetrizable X) → (T1Space X) := @rule630 X _

-- symmetrizable-implies-weakly-first-countable
private theorem rule631 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Symmetrizable X] :
    TopologyByExample.RadialMore.Weak X :=
    TopologyByExample.RadialMore.weak_symm

/-- pi-Base T000626. -/
public theorem T000626 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Symmetrizable X) → (TopologyByExample.RadialMore.Weak X) := @rule631 X _

-- frechet-urysohn-symmetrizable-t2-implies-semimetrizable
private theorem rule632 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] [TopologyByExample.Develop.Symmetrizable X] [T2Space X] :
    TopologyByExample.Develop.Semi X :=
    TopologyByExample.SatD.frechet_t2_symmetrizable_semi

-- sequential-unique-sequential-limits-implies-closed-retracts
private theorem rule633 (X : Type u) [TopologicalSpace X] [SequentialSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.ClosedRetracts X :=
    TopologyByExample.sequential_us_closedRetracts

-- t1-weakly-first-countable-frechet-urysohn-unique-sequential-limits-implies-first-countable
private theorem rule634 (X : Type u) [TopologicalSpace X] [T1Space X] [TopologyByExample.RadialMore.Weak X] [FrechetUrysohnSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    FirstCountableTopology X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r3_1 _ _ inferInstance inferInstance inferInstance inferInstance hn)

/-- pi-Base T000628. -/
public theorem T000628 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Symmetrizable X) → (FrechetUrysohnSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace X) → (TopologyByExample.Develop.Semi X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : SequentialSpace X := Classical.byContradiction fun h ↦ h (@rule236 X _ h1)
  have h5 : ¬(T2Space X) := fun h ↦ h3 (@rule632 X _ h1 h0 h)
  have h6 : ¬(FirstCountableTopology X) := fun h ↦ h5 (@rule281 X _ h h2)
  have h7 : TopologyByExample.ClosedRetracts X := Classical.byContradiction fun h ↦ h (@rule633 X _ h4 h2)
  have h8 : T1Space X := Classical.byContradiction fun h ↦ h (@rule38 X _ h7)
  have h9 : TopologyByExample.RadialMore.Weak X := Classical.byContradiction fun h ↦ h (@rule631 X _ h0)
  exact h6 (@rule634 X _ h8 h9 h1 h2)

/-- pi-Base T000629. -/
public theorem T000629 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.GeneralizedOrderedSpace X) → (TopologyByExample.MonotonicallyNormalSpace X) := @rule325 X _

-- t1-nonempty-implies-has-closed-point
private theorem rule635 (X : Type u) [TopologicalSpace X] [T1Space X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.hasClosedPoint_of_t1Space

/-- pi-Base T000630. -/
public theorem T000630 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (¬(IsEmpty X)) → (TopologyByExample.HasClosedPoint X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule635 X _ h0 (not_isEmpty_iff.mp h1))

-- has-cut-point-not-has-closed-point-implies-has-isolated-point
private theorem rule636 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCutPoint X] (h2 : ¬(TopologyByExample.HasClosedPoint X)) :
    TopologyByExample.HasIsolatedPoint X :=
    TopologyByExample.HasCutPoint.hasIsolatedPoint h2

/-- pi-Base T000631. -/
public theorem T000631 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCutPoint X) → (¬(TopologyByExample.HasClosedPoint X)) → (TopologyByExample.HasIsolatedPoint X) := @rule636 X _

/-- pi-Base T000632. -/
public theorem T000632 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.HasClosedPoint X) → (TopologyByExample.HasFocalPoint X) := @rule609 X _

-- homogeneous-has-closed-point-implies-t1
private theorem rule637 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasClosedPoint X] :
    T1Space X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.s7_1 _ _ inferInstance inferInstance hn)

/-- pi-Base T000633. -/
public theorem T000633 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HomogeneousSpace X) → (TopologyByExample.HasClosedPoint X) → (T1Space X) := @rule637 X _

-- almost-discrete-implies-hfpp
private theorem rule638 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.HomeomorphismFixedPointProperty X :=
    TopologyByExample.almostDiscrete_hfpp

-- almost-discrete-implies-not-open-orbits
private theorem rule639 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    ¬(TopologyByExample.OpenOrbitsSpace X) :=
    TopologyByExample.almostDiscrete_not_openOrbits

-- door-implies-has-closed-point
private theorem rule640 (X : Type u) [TopologicalSpace X] [TopologyByExample.DoorSpace X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.DoorSpace.hasClosedPoint

-- homogeneous-implies-open-orbits
private theorem rule641 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] :
    TopologyByExample.OpenOrbitsSpace X :=
    TopologyByExample.HomeoGroups.homogeneous_openOrbits

/-- pi-Base T000634. -/
public theorem T000634 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.HasClosedPoint X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.DoorSpace X := Classical.byContradiction fun h ↦ h (@rule581 X _ h0)
  have h3 : TopologyByExample.HomeomorphismFixedPointProperty X := Classical.byContradiction fun h ↦ h (@rule638 X _ h0)
  have h4 : ¬(TopologyByExample.OpenOrbitsSpace X) := fun h ↦ @rule639 X _ h0 h
  have h5 : IsEmpty X := Classical.byContradiction fun h ↦ h1 (@rule640 X _ h2 (not_isEmpty_iff.mp h))
  have h6 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule64 X _ h5)
  have h7 : ¬(TopologyByExample.HomogeneousSpace X) := fun h ↦ h4 (@rule641 X _ h)
  have h8 : ¬(TopologyByExample.BihomogeneousSpace X) := fun h ↦ h7 (@rule80 X _ h)
  have h9 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure X) := fun h ↦ h8 (@rule79 X _ h)
  exact h9 (@rule77 X _ h6 h3)

-- cut-point-space-implies-has-cut-point
private theorem rule642 (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    TopologyByExample.HasCutPoint X :=
    TopologyByExample.CutPointSpace.hasCutPoint

/-- pi-Base T000635. -/
public theorem T000635 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CutPointSpace X) → (TopologyByExample.HasCutPoint X) := @rule642 X _

-- homogeneous-has-cut-point-implies-cut-point-space
private theorem rule643 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] [TopologyByExample.HasCutPoint X] :
    TopologyByExample.CutPointSpace X :=
    TopologyByExample.HasCutPoint.cutPointSpace

/-- pi-Base T000636. -/
public theorem T000636 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCutPoint X) → (TopologyByExample.HomogeneousSpace X) → (TopologyByExample.CutPointSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule643 X _ h1 h0)

-- cut-point-space-implies-t0
private theorem rule644 (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    T0Space X :=
    TopologyByExample.ForbiddenTriples.t0Space_of_cutPointSpace

/-- pi-Base T000637. -/
public theorem T000637 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CutPointSpace X) → (T0Space X) := @rule644 X _

-- cut-point-space-implies-has-closed-point
private theorem rule645 (X : Type u) [TopologicalSpace X] [TopologyByExample.CutPointSpace X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.CutPointSpace.hasClosedPoint

/-- pi-Base T000639. -/
public theorem T000639 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CutPointSpace X) → (TopologyByExample.HasClosedPoint X) := @rule645 X _

-- t1-first-countable-almost-discrete-implies-completely-metrizable
private theorem rule646 (X : Type u) [TopologicalSpace X] [T1Space X] [FirstCountableTopology X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologicalSpace.IsCompletelyMetrizableSpace X :=
    TopologyByExample.isCompletelyMetrizableSpace_of_almostDiscreteSpace

/-- pi-Base T000643. -/
public theorem T000643 (X : Type u) [TopologicalSpace X] :
    (T1Space X) → (FirstCountableTopology X) → (TopologyByExample.AlmostDiscreteSpace X) → (TopologicalSpace.IsCompletelyMetrizableSpace X) := @rule646 X _

-- almost-discrete-implies-strongly-choquet
private theorem rule647 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.almost_discrete

/-- pi-Base T000644. -/
public theorem T000644 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.StronglyChoquetSpace X) := @rule647 X _

-- cech-complete-implies-strongly-choquet
private theorem rule648 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.cech

/-- pi-Base T000645. -/
public theorem T000645 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CechCompleteSpace X) → (TopologyByExample.StronglyChoquetSpace X) := @rule648 X _

-- hereditarily-connected-not-separable-implies-strongly-choquet
private theorem rule649 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyConnectedSpace X] (h2 : ¬(TopologicalSpace.SeparableSpace X)) :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.chain h2

/-- pi-Base T000646. -/
public theorem T000646 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyConnectedSpace X) → (¬(TopologicalSpace.SeparableSpace X)) → (TopologyByExample.StronglyChoquetSpace X) := @rule649 X _

-- locally-finite-implies-strongly-choquet
private theorem rule650 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyFiniteSpace X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.locally_finite

/-- pi-Base T000647. -/
public theorem T000647 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyFiniteSpace X) → (TopologyByExample.StronglyChoquetSpace X) := @rule650 X _

/-- pi-Base T000648. -/
public theorem T000648 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyCollectionwiseNormalSpace X) → (TopologyByExample.CollectionwiseNormalSpace X) := @rule124 X _

/-- pi-Base T000649. -/
public theorem T000649 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DoorSpace X) → (¬(IsEmpty X)) → (TopologyByExample.HasClosedPoint X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule640 X _ h0 (not_isEmpty_iff.mp h1))

/-- pi-Base T000650. -/
public theorem T000650 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (CompactSpace X) := @rule534 X _

-- noetherian-implies-locally-connected
private theorem rule651 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    LocallyConnectedSpace X :=
    TopologyByExample.SizeTwoGapResolutions.locallyConnectedSpace_of_noetherian

/-- pi-Base T000651. -/
public theorem T000651 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (LocallyConnectedSpace X) := @rule651 X _

/-- pi-Base T000652. -/
public theorem T000652 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (LocallyCompactSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(PrespectralSpace X) := fun h ↦ h1 (@rule530 X _ h)
  exact h2 (@rule535 X _ h0)

-- paracompact-implies-para-lindelof
private theorem rule652 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    TopologyByExample.para_of_paracompact

/-- pi-Base T000653. -/
public theorem T000653 (X : Type u) [TopologicalSpace X] :
    (ParacompactSpace X) → (TopologyByExample.ParaLindelofSpace X) := @rule652 X _

-- lindelof-implies-para-lindelof
private theorem rule653 (X : Type u) [TopologicalSpace X] [LindelofSpace X] :
    TopologyByExample.ParaLindelofSpace X :=
    TopologyByExample.para_of_lindelof

/-- pi-Base T000654. -/
public theorem T000654 (X : Type u) [TopologicalSpace X] :
    (LindelofSpace X) → (TopologyByExample.ParaLindelofSpace X) := @rule653 X _

-- para-lindelof-implies-meta-lindelof
private theorem rule654 (X : Type u) [TopologicalSpace X] [TopologyByExample.ParaLindelofSpace X] :
    TopologyByExample.MetaLindelofSpace X :=
    TopologyByExample.meta_of_para

/-- pi-Base T000655. -/
public theorem T000655 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ParaLindelofSpace X) → (TopologyByExample.MetaLindelofSpace X) := @rule654 X _

/-- pi-Base T000656. -/
public theorem T000656 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraconnectedSpace X) → (TopologyByExample.StronglyCollectionwiseNormalSpace X) := @rule125 X _

-- noetherian-implies-hereditarily-lindelof
private theorem rule655 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.SizeTwoGapResolutions.hereditarilyLindelofSpace_of_noetherian

/-- pi-Base T000657. -/
public theorem T000657 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (HereditarilyLindelofSpace X) := @rule655 X _

-- compact-partition-topology-implies-finitely-many-open-sets
private theorem rule656 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.PartitionTopologySpace X] :
    Finite (TopologicalSpace.Opens X) :=
    TopologyByExample.PartitionTopologySpace.finite_opens

/-- pi-Base T000658. -/
public theorem T000658 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (TopologyByExample.PartitionTopologySpace X) → (Finite (TopologicalSpace.Opens X)) := @rule656 X _

-- noetherian-r1-implies-partition-topology
private theorem rule657 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [R1Space X] :
    TopologyByExample.PartitionTopologySpace X :=
    TopologyByExample.PartitionTopologySpace.of_noetherian_r1

/-- pi-Base T000659. -/
public theorem T000659 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (R1Space X) → (TopologyByExample.PartitionTopologySpace X) := @rule657 X _

-- noetherian-scattered-implies-finite
private theorem rule658 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.ScatteredSpace X] :
    Finite X :=
    TopologyByExample.NoetherianValues.finite_of_scattered

/-- pi-Base T000660. -/
public theorem T000660 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologicalSpace.NoetherianSpace X) → (Finite X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.ScatteredSpace X := Classical.byContradiction fun h ↦ h (@rule196 X _ h0)
  exact h2 (@rule658 X _ h1 h3)

-- countable-spread-normal-implies-collectionwise-normal
private theorem rule659 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] [NormalSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    TopologyByExample.collectionwiseNormal_of_countableSpread

/-- pi-Base T000661. -/
public theorem T000661 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSpread X) → (NormalSpace X) → (TopologyByExample.CollectionwiseNormalSpace X) := @rule659 X _

-- countable-extent-normal-hausdorff-implies-collectionwise-normal
private theorem rule660 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (h2 : NormalSpace X ∧ T2Space X) :
    TopologyByExample.CollectionwiseNormalSpace X :=
    TopologyByExample.collectionwiseNormal_of_countableExtent h1 h2

/-- pi-Base T000662. -/
public theorem T000662 (X : Type u) [TopologicalSpace X] :
    (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (NormalSpace X ∧ T2Space X) → (TopologyByExample.CollectionwiseNormalSpace X) := @rule660 X _

-- countable-spread-completely-normal-implies-hereditarily-collectionwise-normal
private theorem rule661 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSpread X] [CompletelyNormalSpace X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwiseNormal_of_countableSpread

/-- pi-Base T000663. -/
public theorem T000663 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSpread X) → (CompletelyNormalSpace X) → (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) := @rule661 X _

-- hereditarily-collectionwise-normal-implies-collectionwise-normal
private theorem rule662 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyCollectionwiseNormalSpace X] :
    TopologyByExample.CollectionwiseNormalSpace X :=
    TopologyByExample.collectionwise_of_hereditary

/-- pi-Base T000665. -/
public theorem T000665 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) → (TopologyByExample.CollectionwiseNormalSpace X) := @rule662 X _

/-- pi-Base T000666. -/
public theorem T000666 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) → (CompletelyNormalSpace X) := @rule327 X _

-- collectionwise-hausdorff-t1-implies-t2
private theorem rule663 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseHausdorffSpace X] [T1Space X] :
    T2Space X :=
    TopologyByExample.CollectionwiseHausdorffSpace.t2Space

-- collectionwise-normal-implies-collectionwise-hausdorff
private theorem rule664 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    TopologyByExample.collectionwiseHausdorff_of_collectionwise

-- monotonically-normal-implies-t1
private theorem rule665 (X : Type u) [TopologicalSpace X] [TopologyByExample.MonotonicallyNormalSpace X] :
    T1Space X :=
    TopologyByExample.t1_of_monotoneNormal

/-- pi-Base T000667. -/
public theorem T000667 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.MonotonicallyNormalSpace X) → (CompletelyNormalSpace X ∧ T2Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.HereditarilyCollectionwiseNormalSpace X := Classical.byContradiction fun h ↦ h (@rule328 X _ h0)
  have h3 : TopologyByExample.CollectionwiseNormalSpace X := Classical.byContradiction fun h ↦ h (@rule662 X _ h2)
  have h4 : TopologyByExample.CollectionwiseHausdorffSpace X := Classical.byContradiction fun h ↦ h (@rule664 X _ h3)
  have h5 : CompletelyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule327 X _ h2)
  have h6 : ¬(T2Space X) := fun h ↦ h1 (@rule156 X _ h5 h)
  have h7 : ¬(T1Space X) := fun h ↦ h6 (@rule663 X _ h4 h)
  exact h7 (@rule665 X _ h0)

/-- pi-Base T000668. -/
public theorem T000668 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.MonotonicallyNormalSpace X) → (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) := @rule328 X _

-- metrizable-implies-monotonically-normal
private theorem rule666 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    TopologyByExample.MonotonicallyNormalSpace X :=
    TopologyByExample.monotoneNormal_of_metrizable

/-- pi-Base T000669. -/
public theorem T000669 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.MetrizableSpace X) → (TopologyByExample.MonotonicallyNormalSpace X) := @rule666 X _

-- countably-paracompact-hyperconnected-implies-countably-compact
private theorem rule667 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablyParacompactSpace X] [PreirreducibleSpace X] :
    CountablyCompactSpace X :=
    TopologyByExample.countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace

/-- pi-Base T000670. -/
public theorem T000670 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablyParacompactSpace X) → (PreirreducibleSpace X) → (CountablyCompactSpace X) := @rule667 X _

-- almost-discrete-not-semiregular-implies-extremally-disconnected
private theorem rule668 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ¬(TopologyByExample.SemiregularSpace X)) :
    ExtremallyDisconnected X :=
    TopologyByExample.extremallyDisconnected_of_almostDiscreteSpace_of_not_semiregularSpace h2

/-- pi-Base T000671. -/
public theorem T000671 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (¬(TopologyByExample.SemiregularSpace X)) → (ExtremallyDisconnected X) := @rule668 X _

-- basically-disconnected-implies-cozero-complemented
private theorem rule669 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.CozeroComplementedSpace X :=
    TopologyByExample.basicallyDisconnected_cozeroComplemented

/-- pi-Base T000673. -/
public theorem T000673 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.BasicallyDisconnectedSpace X) → (TopologyByExample.CozeroComplementedSpace X) := @rule669 X _

-- acyclic-implies-connected
private theorem rule670 (X : Type u) [TopologicalSpace X] [TopologyByExample.AcyclicSpace X] :
    PreconnectedSpace X :=
    TopologyByExample.CWComplexes.acyclic_connected

-- contractible-implies-acyclic
private theorem rule671 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.AcyclicSpace X :=
    TopologyByExample.CWComplexes.contractible_acyclic

-- normal-connected-locally-arc-connected-implies-arc-connected
private theorem rule672 (X : Type u) [TopologicalSpace X] [NormalSpace X] [PreconnectedSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnectedSpace_of_normal_preconnected_locallyArcConnected

/-- pi-Base T000676. -/
public theorem T000676 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasFocalPoint X) → (TopologyByExample.LocallyArcConnectedSpace X) → (TopologyByExample.ArcConnectedSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : ContractibleSpace X := Classical.byContradiction fun h ↦ h (@rule604 X _ h0)
  have h4 : TopologyByExample.AcyclicSpace X := Classical.byContradiction fun h ↦ h (@rule671 X _ h3)
  have h5 : PreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule670 X _ h4)
  have h6 : TopologyByExample.UltraconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule600 X _ h0)
  have h7 : ¬(NormalSpace X) := fun h ↦ h2 (@rule672 X _ h h5 h1)
  exact h7 (@rule139 X _ h6)

-- anticompact-sigma-locally-finite-network-implies-sigma-locally-finite-k-network
private theorem rule673 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] [TopologyByExample.SigmaLocallyFiniteNetwork X] :
    TopologyByExample.SigmaLocallyFiniteKNetwork X :=
    TopologyByExample.SigmaLocallyFiniteKNetwork.of_anticompact

/-- pi-Base T000678. -/
public theorem T000678 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (TopologyByExample.SigmaLocallyFiniteNetwork X) → (TopologyByExample.SigmaLocallyFiniteKNetwork X) := @rule673 X _

/-- pi-Base T000679. -/
public theorem T000679 (X : Type u) [TopologicalSpace X] :
    (PreirreducibleSpace X) → (¬(TopologyByExample.HasFocalPoint X)) → (TopologyByExample.HasClosedPoint X) → (¬(TopologyByExample.PseudonormalSpace X)) := @rule626 X _

-- weakly-locally-compact-r1-implies-strongly-choquet
private theorem rule674 (X : Type u) [TopologicalSpace X] [WeaklyLocallyCompactSpace X] [R1Space X] :
    TopologyByExample.StronglyChoquetSpace X :=
    TopologyByExample.StronglyChoquetSpace.weak

/-- pi-Base T000680. -/
public theorem T000680 (X : Type u) [TopologicalSpace X] :
    (WeaklyLocallyCompactSpace X) → (R1Space X) → (TopologyByExample.StronglyChoquetSpace X) := @rule674 X _

-- ultranormal-implies-normal
private theorem rule675 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    NormalSpace X :=
    TopologyByExample.normal_of_ultranormal

-- ultraparacompact-implies-ultranormal
private theorem rule676 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraparacompactSpace X] :
    TopologyByExample.UltranormalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f7_1 _ _ inferInstance hn)

/-- pi-Base T000681. -/
public theorem T000681 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraparacompactSpace X) → (TopologyByExample.FullyT4Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.StronglyParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule380 X _ h0)
  have h3 : ParacompactSpace X := Classical.byContradiction fun h ↦ h (@rule381 X _ h2)
  have h4 : ¬(NormalSpace X) := fun h ↦ h1 (@rule111 X _ h h3)
  have h5 : ¬(TopologyByExample.UltranormalSpace X) := fun h ↦ h4 (@rule675 X _ h)
  exact h5 (@rule676 X _ h0)

-- pseudoradial-almost-discrete-implies-radial
private theorem rule677 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Pseudo X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.RadialSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r5_3 _ _ inferInstance inferInstance hn)

/-- pi-Base T000683. -/
public theorem T000683 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (SequentialSpace X) → (FrechetUrysohnSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.CountablyTightSpace X := Classical.byContradiction fun h ↦ h (@rule237 X _ h1)
  have h4 : ¬(TopologyByExample.RadialSpace X) := fun h ↦ h2 (@rule262 X _ h h3)
  have h5 : ¬(TopologyByExample.RadialMore.Pseudo X) := fun h ↦ h4 (@rule677 X _ h h0)
  exact h5 (@rule258 X _ h1)

-- homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact
private theorem rule678 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomogeneousSpace X] (h2 : ¬(WeaklyLocallyCompactSpace X)) :
    TopologyByExample.NowhereLocallyCompactSpace X :=
    TopologyByExample.homogeneous_not_weaklyLocallyCompact_nowhereLocallyCompact h2

/-- pi-Base T000688. -/
public theorem T000688 (X : Type u) [TopologicalSpace X] :
    (SigmaCompactSpace X) → (TopologyByExample.HomogeneousSpace X) → (TopologyByExample.KCSpace X) → (¬ IsMeagre (Set.univ : Set X)) → (WeaklyLocallyCompactSpace X) := by
  intro h0 h1 h2 h3
  apply Classical.byContradiction
  intro h4
  have h5 : TopologyByExample.NowhereLocallyCompactSpace X := Classical.byContradiction fun h ↦ h (@rule678 X _ h1 h4)
  exact @rule361 X _ h0 h2 h5 h3

-- kc-space-hereditarily-lindelof-implies-strongly-kc
private theorem rule679 (X : Type u) [TopologicalSpace X] [TopologyByExample.KCSpace X] [HereditarilyLindelofSpace X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_kc_hereditarilyLindelof

/-- pi-Base T000690. -/
public theorem T000690 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.KCSpace X) → (HereditarilyLindelofSpace X) → (TopologyByExample.StronglyKCSpace X) := @rule679 X _

-- connected-strongly-paracompact-implies-lindelof
private theorem rule680 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] [TopologyByExample.StronglyParacompactSpace X] :
    LindelofSpace X :=
    TopologyByExample.SatM.lindelofSpace_of_preconnected_stronglyParacompact

/-- pi-Base T000692. -/
public theorem T000692 (X : Type u) [TopologicalSpace X] :
    (PreconnectedSpace X) → (TopologyByExample.StronglyParacompactSpace X) → (LindelofSpace X) := @rule680 X _

-- extremally-disconnected-implies-basically-disconnected
private theorem rule681 (X : Type u) [TopologicalSpace X] [ExtremallyDisconnected X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.extremallyDisconnected_basicallyDisconnected

/-- pi-Base T000693. -/
public theorem T000693 (X : Type u) [TopologicalSpace X] :
    (ExtremallyDisconnected X) → (TopologyByExample.BasicallyDisconnectedSpace X) := @rule681 X _

-- p-space-implies-basically-disconnected
private theorem rule682 (X : Type u) [TopologicalSpace X] [TopologyByExample.PSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.pSpace_basicallyDisconnected

/-- pi-Base T000695. -/
public theorem T000695 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PSpace X) → (TopologyByExample.BasicallyDisconnectedSpace X) := @rule682 X _

-- strongly-connected-implies-basically-disconnected
private theorem rule683 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.stronglyConnected_basicallyDisconnected

/-- pi-Base T000696. -/
public theorem T000696 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.StronglyConnectedSpace X) → (TopologyByExample.BasicallyDisconnectedSpace X) := @rule683 X _

-- basically-disconnected-implies-strongly-zero-dimensional
private theorem rule684 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f2_1 _ _ inferInstance hn)

/-- pi-Base T000697. -/
public theorem T000697 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.BasicallyDisconnectedSpace X) → (TopologyByExample.StronglyZeroDimensionalSpace X) := @rule684 X _

-- semimetrizable-implies-gdelta-space
private theorem rule685 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Semi X] :
    TopologyByExample.GDeltaSpace X :=
    TopologyByExample.SatD.semi_gdeltaSpace

/-- pi-Base T000699. -/
public theorem T000699 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Semi X) → (TopologyByExample.GDeltaSpace X) := @rule685 X _

-- biconnected-locally-arc-connected-implies-discrete
private theorem rule686 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.LocallyArcConnectedSpace X] :
    DiscreteTopology X :=
    TopologyByExample.BiconnectedSpace.discreteTopology_of_locallyArcConnectedSpace

/-- pi-Base T000702. -/
public theorem T000702 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyArcConnectedSpace X) → (¬(DiscreteTopology X)) → (¬(TopologyByExample.BiconnectedSpace X)) := by
  intro h0 h1 h2
  exact h1 (@rule686 X _ h2 h0)

-- embedded-arc-connected-implies-arc-connected
private theorem rule687 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.arc

/-- pi-Base T000703. -/
public theorem T000703 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EmbeddedArcs.Connected X) → (TopologyByExample.ArcConnectedSpace X) := @rule687 X _

-- locally-embedded-arc-connected-implies-locally-arc-connected
private theorem rule688 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Local X] :
    TopologyByExample.LocallyArcConnectedSpace X :=
    TopologyByExample.EmbeddedArcs.local_arc

/-- pi-Base T000704. -/
public theorem T000704 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EmbeddedArcs.Local X) → (TopologyByExample.LocallyArcConnectedSpace X) := @rule688 X _

-- embedded-arc-connected-implies-t1
private theorem rule689 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Connected X] :
    T1Space X :=
    TopologyByExample.EmbeddedArcs.t1

/-- pi-Base T000705. -/
public theorem T000705 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EmbeddedArcs.Connected X) → (T1Space X) := @rule689 X _

-- locally-embedded-arc-connected-implies-t1
private theorem rule690 (X : Type u) [TopologicalSpace X] [TopologyByExample.EmbeddedArcs.Local X] :
    T1Space X :=
    TopologyByExample.EmbeddedArcs.local_t1

/-- pi-Base T000706. -/
public theorem T000706 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.EmbeddedArcs.Local X) → (T1Space X) := @rule690 X _

-- developable-implies-first-countable
private theorem rule691 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] :
    FirstCountableTopology X :=
    TopologyByExample.Develop.first

/-- pi-Base T000710. -/
public theorem T000710 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Developable X) → (FirstCountableTopology X) := @rule691 X _

/-- pi-Base T000711. -/
public theorem T000711 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Developable X) → (R0Space X) := @rule92 X _

/-- pi-Base T000712. -/
public theorem T000712 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.PseudoMetrizableSpace X) → (TopologyByExample.Develop.Developable X) := @rule97 X _

-- collectionwise-normal-developable-implies-sigma-locally-finite-base
private theorem rule692 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseNormalSpace X] [TopologyByExample.Develop.Developable X] :
    TopologyByExample.SigmaLocallyFiniteBase X :=
    TopologyByExample.SatK.sigmaLocallyFiniteBase_of_developable

/-- pi-Base T000713. -/
public theorem T000713 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CollectionwiseNormalSpace X) → (TopologyByExample.Develop.Developable X) → (TopologicalSpace.PseudoMetrizableSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.SigmaLocallyFiniteBase X := Classical.byContradiction fun h ↦ h (@rule692 X _ h0 h1)
  have h4 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule264 X _ h0)
  have h5 : R0Space X := Classical.byContradiction fun h ↦ h (@rule92 X _ h1)
  have h6 : CompletelyRegularSpace X := Classical.byContradiction fun h ↦ h (@rule48 X _ h4 h5)
  have h7 : RegularSpace X := Classical.byContradiction fun h ↦ h (@rule46 X _ h6)
  exact h2 (@rule25 X _ h7 h3)

-- moore-space-implies-developable
private theorem rule693 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Moore X] :
    TopologyByExample.Develop.Developable X :=
    TopologyByExample.Develop.developable

/-- pi-Base T000715. -/
public theorem T000715 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Moore X) → (TopologyByExample.Develop.Developable X) := @rule693 X _

-- moore-space-implies-regular-hausdorff
private theorem rule694 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Moore X] :
    RegularSpace X ∧ T2Space X :=
    TopologyByExample.Develop.regular

/-- pi-Base T000716. -/
public theorem T000716 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Moore X) → (RegularSpace X ∧ T2Space X) := @rule694 X _

-- regular-hausdorff-developable-implies-moore-space
private theorem rule695 (X : Type u) [TopologicalSpace X] (h1 : RegularSpace X ∧ T2Space X) [TopologyByExample.Develop.Developable X] :
    TopologyByExample.Develop.Moore X :=
    TopologyByExample.Develop.moore h1

/-- pi-Base T000717. -/
public theorem T000717 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Developable X) → (RegularSpace X ∧ T2Space X) → (TopologyByExample.Develop.Moore X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule695 X _ h1 h0)

-- countable-t1-implies-gdelta-diagonal
private theorem rule696 (X : Type u) [TopologicalSpace X] [Countable X] [T1Space X] :
    IsGδ (Set.diagonal X) :=
    TopologyByExample.gdeltaDiagonal_of_countable

/-- pi-Base T000718. -/
public theorem T000718 (X : Type u) [TopologicalSpace X] :
    (Countable X) → (T1Space X) → (IsGδ (Set.diagonal X)) := @rule696 X _

/-- pi-Base T000719. -/
public theorem T000719 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Developable X) → (T0Space X) → (IsGδ (Set.diagonal X)) := @rule619 X _

/-- pi-Base T000720. -/
public theorem T000720 (X : Type u) [TopologicalSpace X] :
    (IsGδ (Set.diagonal X)) → (∀ x : X, IsGδ ({x} : Set X)) := @rule86 X _

-- biconnected-t2-locally-connected-implies-subsingleton
private theorem rule697 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [T2Space X] [LocallyConnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.BiconnectedSpace.subsingleton_of_locallyConnectedSpace

/-- pi-Base T000722. -/
public theorem T000722 (X : Type u) [TopologicalSpace X] :
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (¬(Subsingleton X)) → (¬(TopologyByExample.BiconnectedSpace X)) := by
  intro h0 h1 h2
  have h3 : PreconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule131 X _ h2)
  have h4 : LocallyConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule525 X _ h0 h3)
  have h5 : ¬(T2Space X) := fun h ↦ h1 (@rule697 X _ h2 h h4)
  have h6 : ¬(TopologyByExample.GeneralizedOrderedSpace X) := fun h ↦ h5 (@rule326 X _ h)
  exact h6 (@rule122 X _ h0)

-- biconnected-unique-sequential-limits-implies-totally-path-disconnected
private theorem rule698 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X] [TopologyByExample.UniqueSequentialLimitsSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    TopologyByExample.totallyPathDisconnectedSpace_of_biconnectedSpace_of_uniqueSequentialLimitsSpace

/-- pi-Base T000723. -/
public theorem T000723 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.BiconnectedSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace X) → (TopologyByExample.TotallyPathDisconnectedSpace X) := @rule698 X _

/-- pi-Base T000725. -/
public theorem T000725 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialMore.Pseudo X) → (∀ x : X, IsGδ ({x} : Set X)) → (SequentialSpace X) := @rule618 X _

-- subparacompact-implies-submetacompact
private theorem rule699 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubparacompactSpace X] :
    TopologyByExample.SubmetacompactSpace X :=
    TopologyByExample.submeta_of_subpara

/-- pi-Base T000728. -/
public theorem T000728 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SubparacompactSpace X) → (TopologyByExample.SubmetacompactSpace X) := @rule699 X _

-- developable-implies-subparacompact
private theorem rule700 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] :
    TopologyByExample.SubparacompactSpace X :=
    TopologyByExample.Develop.subparacompact

/-- pi-Base T000730. -/
public theorem T000730 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Developable X) → (TopologyByExample.SubparacompactSpace X) := @rule700 X _

-- alpha-1-implies-alpha-1-5
private theorem rule701 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .one X) :
    TopologyByExample.Alpha.Space .half X :=
    TopologyByExample.Alpha.one_half h1

/-- pi-Base T000733. -/
public theorem T000733 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Alpha.Space .one X) → (TopologyByExample.Alpha.Space .half X) := @rule701 X _

-- alpha-1-5-implies-alpha-2
private theorem rule702 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .half X) :
    TopologyByExample.Alpha.Space .two X :=
    TopologyByExample.Alpha.half_two h1

/-- pi-Base T000734. -/
public theorem T000734 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Alpha.Space .half X) → (TopologyByExample.Alpha.Space .two X) := @rule702 X _

-- alpha-2-implies-alpha-3
private theorem rule703 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .two X) :
    TopologyByExample.Alpha.Space .three X :=
    TopologyByExample.Alpha.two_three h1

/-- pi-Base T000735. -/
public theorem T000735 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Alpha.Space .two X) → (TopologyByExample.Alpha.Space .three X) := @rule703 X _

-- alpha-3-implies-alpha-4
private theorem rule704 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.Alpha.Space .three X) :
    TopologyByExample.Alpha.Space .four X :=
    TopologyByExample.Alpha.three_four h1

/-- pi-Base T000736. -/
public theorem T000736 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Alpha.Space .three X) → (TopologyByExample.Alpha.Space .four X) := @rule704 X _

-- countably-compact-gdelta-diagonal-implies-compact
private theorem rule705 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] (h2 : IsGδ (Set.diagonal X)) :
    CompactSpace X :=
    TopologyByExample.SatG.compact_of_countablyCompact_gdelta_diagonal h2

/-- pi-Base T000738. -/
public theorem T000738 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (IsGδ (Set.diagonal X)) → (CompactSpace X) := @rule705 X _

-- hereditarily-realcompact-implies-realcompact
private theorem rule706 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyRealcompactSpace X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.realcompact_of_hereditary

/-- pi-Base T000740. -/
public theorem T000740 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyRealcompactSpace X) → (TopologyByExample.RealcompactSpace X) := @rule706 X _

/-- pi-Base T000744. -/
public theorem T000744 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyParacompactSpace X) → (ParacompactSpace X) := @rule110 X _

-- paracompact-perfectly-normal-implies-hereditarily-paracompact
private theorem rule707 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [PerfectlyNormalSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.hereditarilyParacompact_of_paracompact_perfectlyNormal

/-- pi-Base T000745. -/
public theorem T000745 (X : Type u) [TopologicalSpace X] :
    (ParacompactSpace X) → (PerfectlyNormalSpace X) → (TopologyByExample.HereditarilyParacompactSpace X) := @rule707 X _

-- r1-hereditarily-paracompact-implies-hereditarily-collectionwise-normal
private theorem rule708 (X : Type u) [TopologicalSpace X] [R1Space X] [TopologyByExample.HereditarilyParacompactSpace X] :
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X :=
    TopologyByExample.hereditaryCollectionwise_of_r1_hereditaryParacompact

/-- pi-Base T000746. -/
public theorem T000746 (X : Type u) [TopologicalSpace X] :
    (R1Space X) → (TopologyByExample.HereditarilyParacompactSpace X) → (TopologyByExample.HereditarilyCollectionwiseNormalSpace X) := @rule708 X _

-- noetherian-implies-hereditarily-paracompact
private theorem rule709 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.hereditarilyParacompactSpace_of_noetherianSpace

/-- pi-Base T000747. -/
public theorem T000747 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (TopologyByExample.HereditarilyParacompactSpace X) := @rule709 X _

-- first-countable-implies-alpha-1
private theorem rule710 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.Alpha.firstCountable

/-- pi-Base T000748. -/
public theorem T000748 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (TopologyByExample.Alpha.Space .one X) := @rule710 X _

-- linearly-orderable-implies-locally-orderable
private theorem rule711 (X : Type u) [TopologicalSpace X] (h1 : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TopologyByExample.LocallyOrderableSpace X :=
    TopologyByExample.LocallyOrderableSpace.of_orderable h1

/-- pi-Base T000750. -/
public theorem T000750 (X : Type u) [TopologicalSpace X] :
    (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) → (TopologyByExample.LocallyOrderableSpace X) := @rule711 X _

-- locally-orderable-implies-locally-hausdorff
private theorem rule712 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyOrderableSpace X] :
    TopologyByExample.LocallyHausdorffSpace X :=
    TopologyByExample.LocallyOrderableSpace.locally_hausdorff

/-- pi-Base T000751. -/
public theorem T000751 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyOrderableSpace X) → (TopologyByExample.LocallyHausdorffSpace X) := @rule712 X _

-- locally-one-euclidean-implies-locally-n-euclidean
private theorem rule713 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X ℝ) :
    TopologyByExample.LocalModels.Fixed false X :=
    TopologyByExample.LocalModels.real_fixed h1

/-- pi-Base T000759. -/
public theorem T000759 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Charts X ℝ) → (TopologyByExample.LocalModels.Fixed false X) := @rule713 X _

-- ultranormal-implies-strongly-zero-dimensional
private theorem rule714 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltranormalSpace X] :
    TopologyByExample.StronglyZeroDimensionalSpace X :=
    TopologyByExample.strong_of_ultranormal

/-- pi-Base T000763. -/
public theorem T000763 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltranormalSpace X) → (TopologyByExample.StronglyZeroDimensionalSpace X) := @rule714 X _

/-- pi-Base T000764. -/
public theorem T000764 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltraparacompactSpace X) → (TopologyByExample.UltranormalSpace X) := @rule676 X _

/-- pi-Base T000765. -/
public theorem T000765 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltranormalSpace X) → (NormalSpace X) := @rule675 X _

-- normal-strongly-zero-dimensional-implies-ultranormal
private theorem rule715 (X : Type u) [TopologicalSpace X] [NormalSpace X] [TopologyByExample.StronglyZeroDimensionalSpace X] :
    TopologyByExample.UltranormalSpace X :=
    TopologyByExample.ultra_of_normal_strong

/-- pi-Base T000766. -/
public theorem T000766 (X : Type u) [TopologicalSpace X] :
    (NormalSpace X) → (TopologyByExample.StronglyZeroDimensionalSpace X) → (TopologyByExample.UltranormalSpace X) := @rule715 X _

-- ultrametrizable-implies-metrizable
private theorem rule716 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltrametrizableSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizable_of_ultrametrizable

/-- pi-Base T000770. -/
public theorem T000770 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.UltrametrizableSpace X) → (TopologicalSpace.MetrizableSpace X) := @rule716 X _

-- locally-countable-locally-metrizable-implies-locally-orderable
private theorem rule717 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [TopologyByExample.LocallyMetrizableSpace X] :
    TopologyByExample.LocallyOrderableSpace X :=
    TopologyByExample.LocallyOrderableSpace.of_countable_metrizable

/-- pi-Base T000773. -/
public theorem T000773 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyMetrizableSpace X) → (TopologyByExample.LocallyCountableSpace X) → (TopologyByExample.LocallyOrderableSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule717 X _ h1 h0)

-- locally-n-euclidean-half-space-implies-locally-euclidean-half-space
private theorem rule718 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Fixed true X) :
    TopologyByExample.LocalModels.Variable true X :=
    TopologyByExample.LocalModels.Fixed.variable h1

/-- pi-Base T000776. -/
public theorem T000776 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Fixed true X) → (TopologyByExample.LocalModels.Variable true X) := @rule718 X _

-- almost-discrete-implies-hereditarily-paracompact
private theorem rule719 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.SizeTwoGapResolutions.hereditarilyParacompactSpace_of_almostDiscrete

/-- pi-Base T000778. -/
public theorem T000778 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.HereditarilyParacompactSpace X) := @rule719 X _

-- has-cofinite-topology-implies-t1
private theorem rule720 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    T1Space X :=
    TopologyByExample.HasCofiniteTopology.t1

/-- pi-Base T000779. -/
public theorem T000779 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (T1Space X) := @rule720 X _

-- has-cofinite-topology-implies-homogeneous
private theorem rule721 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.HomogeneousSpace X :=
    TopologyByExample.HasCofiniteTopology.homogeneous

/-- pi-Base T000780. -/
public theorem T000780 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (TopologyByExample.HomogeneousSpace X) := @rule721 X _

-- discrete-finite-implies-has-cofinite-topology
private theorem rule722 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [Finite X] :
    TopologyByExample.HasCofiniteTopology X :=
    TopologyByExample.HasCofiniteTopology.of_finite_discrete

/-- pi-Base T000782. -/
public theorem T000782 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (Finite X) → (TopologyByExample.HasCofiniteTopology X) := @rule722 X _

-- has-cofinite-topology-not-finite-implies-hyperconnected
private theorem rule723 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] (h2 : ¬(Finite X)) :
    PreirreducibleSpace X :=
    TopologyByExample.HasCofiniteTopology.hyperconnected h2

/-- pi-Base T000783. -/
public theorem T000783 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (¬(Finite X)) → (PreirreducibleSpace X) := @rule723 X _

-- not-has-nontrivial-convergent-sequence-implies-alpha-1
private theorem rule724 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.Alpha.of_no_sequence h1

-- sequentially-discrete-implies-not-has-nontrivial-convergent-sequence
private theorem rule725 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence

/-- pi-Base T000784. -/
public theorem T000784 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SequentiallyDiscreteSpace X) → (TopologyByExample.Alpha.Space .one X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.HasNontrivialConvergentSequence X := Classical.byContradiction fun h ↦ h1 (@rule724 X _ h)
  exact @rule725 X _ h0 h2

-- anticompact-implies-no-injective-convergent-sequence
private theorem rule726 (X : Type u) [TopologicalSpace X] [TopologyByExample.AnticompactSpace X] :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X) :=
    TopologyByExample.not_hasNontrivialConvergentSequence_of_anticompactSpace

/-- pi-Base T000785. -/
public theorem T000785 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AnticompactSpace X) → (TopologyByExample.Alpha.Space .one X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(TopologyByExample.HasNontrivialConvergentSequence X) := fun h ↦ @rule726 X _ h0 h
  exact h1 (@rule724 X _ h2)

-- hereditarily-paracompact-hyperconnected-implies-noetherian
private theorem rule727 (X : Type u) [TopologicalSpace X] [TopologyByExample.HereditarilyParacompactSpace X] [PreirreducibleSpace X] :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.noetherianSpace_of_hereditarilyParacompactSpace_of_preirreducibleSpace

/-- pi-Base T000786. -/
public theorem T000786 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HereditarilyParacompactSpace X) → (PreirreducibleSpace X) → (TopologicalSpace.NoetherianSpace X) := @rule727 X _

-- functionally-hausdorff-f-space-implies-sequentially-discrete
private theorem rule728 (X : Type u) [TopologicalSpace X] [TopologyByExample.FunctionallyHausdorffSpace X] [TopologyByExample.FSpace X] :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.f1_1 _ _ inferInstance inferInstance hn)

/-- pi-Base T000787. -/
public theorem T000787 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FSpace X) → (TopologyByExample.FunctionallyHausdorffSpace X) → (TopologyByExample.SequentiallyDiscreteSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule728 X _ h1 h0)

-- developable-implies-sigma-locally-finite-network
private theorem rule729 (X : Type u) [TopologicalSpace X] [TopologyByExample.Develop.Developable X] :
    TopologyByExample.SigmaLocallyFiniteNetwork X :=
    TopologyByExample.Develop.network

/-- pi-Base T000788. -/
public theorem T000788 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.Develop.Developable X) → (TopologyByExample.SigmaLocallyFiniteNetwork X) := @rule729 X _

-- locally-countable-t1-implies-gdelta-points
private theorem rule730 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [T1Space X] :
    ∀ x : X, IsGδ ({x} : Set X) :=
    TopologyByExample.gdeltaPoints_of_locallyCountable

/-- pi-Base T000790. -/
public theorem T000790 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyCountableSpace X) → (T1Space X) → (∀ x : X, IsGδ ({x} : Set X)) := @rule730 X _

-- countably-compact-regular-gdelta-points-implies-first-countable
private theorem rule731 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [RegularSpace X] (h3 : ∀ x : X, IsGδ ({x} : Set X)) :
    FirstCountableTopology X :=
    TopologyByExample.firstCountable_of_countablyCompact_of_gdeltaPoints h3

/-- pi-Base T000791. -/
public theorem T000791 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (RegularSpace X ∧ T2Space X) → (∀ x : X, IsGδ ({x} : Set X)) → (FirstCountableTopology X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : ¬(RegularSpace X) := fun h ↦ h3 (@rule731 X _ h0 h h2)
  exact h4 (@rule40 X _ h1)

-- countable-extent-t1-gdelta-space-implies-countable-spread
private theorem rule732 (X : Type u) [TopologicalSpace X] (h1 : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) [T1Space X] [TopologyByExample.GDeltaSpace X] :
    TopologyByExample.CountableSpread X :=
    TopologyByExample.GDeltaSpace.countableSpread h1

/-- pi-Base T000792. -/
public theorem T000792 (X : Type u) [TopologicalSpace X] :
    (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) → (T1Space X) → (TopologyByExample.GDeltaSpace X) → (TopologyByExample.CountableSpread X) := @rule732 X _

-- countable-sets-closed-implies-strongly-kc
private theorem rule733 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] :
    TopologyByExample.StronglyKCSpace X :=
    TopologyByExample.stronglyKC_of_countableSetsClosed

/-- pi-Base T000793. -/
public theorem T000793 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSetsClosed X) → (TopologyByExample.StronglyKCSpace X) := @rule733 X _

-- has-cofinite-topology-implies-noetherian
private theorem rule734 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.HasCofiniteTopology.noetherian

/-- pi-Base T000795. -/
public theorem T000795 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (TopologicalSpace.NoetherianSpace X) := @rule734 X _

-- homeomorphism-fixed-point-property-has-cofinite-topology-implies-not-nondegenerate
private theorem rule735 (X : Type u) [TopologicalSpace X] [TopologyByExample.HomeomorphismFixedPointProperty X] [TopologyByExample.HasCofiniteTopology X] :
    ¬(Nontrivial X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.s11_1 _ _ inferInstance inferInstance hn)

-- not-subsingleton-implies-nondegenerate
private theorem rule736 (X : Type u) [TopologicalSpace X] (h1 : ¬(Subsingleton X)) :
    Nontrivial X :=
    not_subsingleton_iff_nontrivial.1 ‹¬ Subsingleton X›

/-- pi-Base T000796. -/
public theorem T000796 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (¬(Subsingleton X)) → (¬(TopologyByExample.FixedPointProperty X)) := by
  intro h0 h1 h2
  have h3 : TopologyByExample.HomeomorphismFixedPointProperty X := Classical.byContradiction fun h ↦ h (@rule69 X _ h2)
  have h4 : ¬(Nontrivial X) := fun h ↦ @rule735 X _ h3 h0 h
  exact h4 (@rule736 X _ h1)

-- has-cofinite-topology-implies-w-space
private theorem rule737 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.WSpace X :=
    TopologyByExample.WSpace.cofinite

/-- pi-Base T000798. -/
public theorem T000798 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (TopologyByExample.WSpace X) := @rule737 X _

-- w-space-implies-alpha-1
private theorem rule738 (X : Type u) [TopologicalSpace X] [TopologyByExample.WSpace X] :
    TopologyByExample.Alpha.Space .one X :=
    TopologyByExample.WSpace.alpha

/-- pi-Base T000800. -/
public theorem T000800 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (TopologyByExample.Alpha.Space .one X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : TopologyByExample.WSpace X := Classical.byContradiction fun h ↦ h (@rule737 X _ h0)
  exact h1 (@rule738 X _ h2)

-- basically-disconnected-normal-hausdorff-implies-punctiform
private theorem rule739 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] (h2 : NormalSpace X ∧ T2Space X) :
    TopologyByExample.PunctiformSpace X :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T632 _ _ inferInstance h2 hn)

-- compact-punctiform-implies-totally-disconnected
private theorem rule740 (X : Type u) [TopologicalSpace X] [CompactSpace X] [TopologyByExample.PunctiformSpace X] :
    TotallyDisconnectedSpace X :=
    TopologyByExample.compact_punctiform_totallyDisconnected

-- compact-t2-implies-normal
private theorem rule741 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    NormalSpace X :=
    inferInstance

-- stonean-implies-compact
private theorem rule742 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    CompactSpace X :=
    TopologyByExample.PropertyCombinations.Stonean.toCompact h1

-- stonean-implies-extremally-disconnected
private theorem rule743 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    ExtremallyDisconnected X :=
    TopologyByExample.PropertyCombinations.Stonean.toExtremallyDisconnected h1

-- stonean-implies-t2
private theorem rule744 (X : Type u) [TopologicalSpace X] (h1 : CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) :
    T2Space X :=
    TopologyByExample.PropertyCombinations.Stonean.toT2 h1

/-- pi-Base T000802. -/
public theorem T000802 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) → (CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule742 X _ h0)
  have h3 : ExtremallyDisconnected X := Classical.byContradiction fun h ↦ h (@rule743 X _ h0)
  have h4 : TopologyByExample.BasicallyDisconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule681 X _ h3)
  have h5 : T2Space X := Classical.byContradiction fun h ↦ h (@rule744 X _ h0)
  have h6 : NormalSpace X := Classical.byContradiction fun h ↦ h (@rule741 X _ h2 h5)
  have h7 : NormalSpace X ∧ T2Space X := Classical.byContradiction fun h ↦ h (@rule27 X _ h6 h5)
  have h8 : TopologyByExample.PunctiformSpace X := Classical.byContradiction fun h ↦ h (@rule739 X _ h4 h7)
  have h9 : TotallyDisconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule740 X _ h2 h8)
  exact h1 (@rule536 X _ h2 h5 h9)

/-- pi-Base T000803. -/
public theorem T000803 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X) → (ExtremallyDisconnected X) := @rule743 X _

-- noetherian-biconnected-implies-finite
private theorem rule745 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] [TopologyByExample.BiconnectedSpace X] :
    Finite X :=
    TopologyByExample.BiconnectedSpace.finite_of_noetherianSpace

/-- pi-Base T000811. -/
public theorem T000811 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.NoetherianSpace X) → (¬(Finite X)) → (¬(TopologyByExample.BiconnectedSpace X)) := by
  intro h0 h1 h2
  exact h1 (@rule745 X _ h0 h2)

-- sequentially-discrete-scattered-implies-anticompact
private theorem rule746 (X : Type u) [TopologicalSpace X] [TopologyByExample.SequentiallyDiscreteSpace X] [TopologyByExample.ScatteredSpace X] :
    TopologyByExample.AnticompactSpace X :=
    TopologyByExample.SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace

/-- pi-Base T000813. -/
public theorem T000813 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.SequentiallyDiscreteSpace X) → (TopologyByExample.ScatteredSpace X) → (TopologyByExample.CompactTests.KOneHausdorff X) → (TopologyByExample.AnticompactSpace X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  exact h3 (@rule746 X _ h0 h1)

-- indiscrete-implies-toronto
private theorem rule747 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.TorontoSpace.of_indiscrete

/-- pi-Base T000814. -/
public theorem T000814 (X : Type u) [TopologicalSpace X] :
    (IndiscreteTopology X) → (TopologyByExample.TorontoSpace X) := @rule747 X _

-- has-cofinite-topology-implies-toronto
private theorem rule748 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasCofiniteTopology X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.HasCofiniteTopology.toronto

/-- pi-Base T000816. -/
public theorem T000816 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasCofiniteTopology X) → (TopologyByExample.TorontoSpace X) := @rule748 X _

-- discrete-implies-toronto
private theorem rule749 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.TorontoSpace.of_discrete

/-- pi-Base T000817. -/
public theorem T000817 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (TopologyByExample.TorontoSpace X) := @rule749 X _

-- finite-implies-toronto
private theorem rule750 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologyByExample.TorontoSpace X :=
    TopologyByExample.TorontoSpace.of_finite

/-- pi-Base T000818. -/
public theorem T000818 (X : Type u) [TopologicalSpace X] :
    (Finite X) → (TopologyByExample.TorontoSpace X) := @rule750 X _

-- finitely-many-open-sets-t0-implies-finite
private theorem rule751 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) [T0Space X] :
    Finite X :=
    TopologyByExample.FiniteOpens.finite h1

/-- pi-Base T000823. -/
public theorem T000823 (X : Type u) [TopologicalSpace X] :
    (Finite (TopologicalSpace.Opens X)) → (T0Space X) → (Finite X) := @rule751 X _

-- artinian-t1-implies-finite
private theorem rule752 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [T1Space X] :
    Finite X :=
    TopologyByExample.ArtinianSpace.finite

/-- pi-Base T000824. -/
public theorem T000824 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (T1Space X) → (Finite X) := @rule752 X _

-- finitely-many-open-sets-implies-artinian
private theorem rule753 (X : Type u) [TopologicalSpace X] (h1 : Finite (TopologicalSpace.Opens X)) :
    TopologyByExample.ArtinianSpace X :=
    TopologyByExample.FiniteOpens.artinian h1

/-- pi-Base T000825. -/
public theorem T000825 (X : Type u) [TopologicalSpace X] :
    (Finite (TopologicalSpace.Opens X)) → (TopologyByExample.ArtinianSpace X) := @rule753 X _

-- artinian-implies-alexandrov
private theorem rule754 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.ArtinianSpace.alexandrov

/-- pi-Base T000826. -/
public theorem T000826 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (AlexandrovDiscrete X) := @rule754 X _

-- artinian-almost-discrete-implies-finite
private theorem rule755 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    Finite X :=
    TopologyByExample.ArtinianSpace.finite_of_almostDiscrete

/-- pi-Base T000827. -/
public theorem T000827 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (TopologyByExample.AlmostDiscreteSpace X) → (Finite X) := @rule755 X _

-- artinian-implies-limit-point-compact
private theorem rule756 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.ArtinianSpace.limitPointCompact

/-- pi-Base T000828. -/
public theorem T000828 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := @rule756 X _

-- artinian-partition-topology-implies-compact
private theorem rule757 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [TopologyByExample.PartitionTopologySpace X] :
    CompactSpace X :=
    TopologyByExample.PartitionTopologySpace.compact_of_artinian

/-- pi-Base T000830. -/
public theorem T000830 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (TopologyByExample.PartitionTopologySpace X) → (CompactSpace X) := @rule757 X _

-- artinian-t0-implies-scattered
private theorem rule758 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] [T0Space X] :
    TopologyByExample.ScatteredSpace X :=
    TopologyByExample.ArtinianSpace.scattered

/-- pi-Base T000831. -/
public theorem T000831 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (T0Space X) → (TopologyByExample.ScatteredSpace X) := @rule758 X _

-- artinian-implies-hereditarily-separable
private theorem rule759 (X : Type u) [TopologicalSpace X] [TopologyByExample.ArtinianSpace X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.ArtinianSpace.hereditarilySeparable

/-- pi-Base T000832. -/
public theorem T000832 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (TopologyByExample.HereditarilySeparableSpace X) := @rule759 X _

-- closed-discrete-continuum-implies-not-countable-extent
private theorem rule760 (X : Type u) [TopologicalSpace X] (h1 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.not_countableExtent_of_exists_closed_discrete_continuum_le h1

/-- pi-Base T000833. -/
public theorem T000833 (X : Type u) [TopologicalSpace X] :
    (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) := @rule760 X _

-- cardinality-less-than-c-implies-not-closed-discrete-continuum
private theorem rule761 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < Cardinal.continuum) :
    ¬(∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :=
    TopologyByExample.SizeTwoGapResolutions.not_closedDiscreteContinuum_of_cardinalityLessThanContinuum h1

/-- pi-Base T000834. -/
public theorem T000834 (X : Type u) [TopologicalSpace X] :
    (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (¬(Cardinal.mk X < Cardinal.continuum)) := by
  intro h0 h1
  exact @rule761 X _ h1 h0

-- jones-lemma-implies-not-normal
private theorem rule762 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(NormalSpace X) :=
    TopologyByExample.not_normalSpace_of_exists_closed_discrete_continuum_le h2

/-- pi-Base T000836. -/
public theorem T000836 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (¬(NormalSpace X)) := @rule762 X _

-- compact-t0-nonempty-implies-has-closed-point
private theorem rule763 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T0Space X] [Nonempty X] :
    TopologyByExample.HasClosedPoint X :=
    TopologyByExample.hasClosedPoint_of_compactSpace_t0Space

-- quasi-sober-implies-well-filtered
private theorem rule764 (X : Type u) [TopologicalSpace X] [QuasiSober X] :
    TopologyByExample.WellFilteredSpace X :=
    TopologyByExample.SatF.wellFilteredSpace_of_quasiSober

-- ultraconnected-closed-point-d-space-implies-fixed-point-property
private theorem rule765 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X] [TopologyByExample.HasClosedPoint X] [TopologyByExample.DSpace X] :
    TopologyByExample.FixedPointProperty X :=
    TopologyByExample.SpecializationContractions.ultraconnected_closedPoint_fixedPoint

-- well-filtered-t0-implies-d-space
private theorem rule766 (X : Type u) [TopologicalSpace X] [T0Space X] [TopologyByExample.WellFilteredSpace X] :
    TopologyByExample.DSpace X :=
    TopologyByExample.dSpace_of_wellFilteredSpace

/-- pi-Base T000837. -/
public theorem T000837 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ArtinianSpace X) → (TopologyByExample.HasFocalPoint X) → (T0Space X) → (TopologyByExample.FixedPointProperty X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : TopologyByExample.ScatteredSpace X := Classical.byContradiction fun h ↦ h (@rule758 X _ h0 h2)
  have h5 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule603 X _ h1)
  have h6 : ContractibleSpace X := Classical.byContradiction fun h ↦ h (@rule604 X _ h1)
  have h7 : SimplyConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule60 X _ h6)
  have h8 : TopologyByExample.UltraconnectedSpace X := Classical.byContradiction fun h ↦ h (@rule600 X _ h1)
  have h9 : TopologyByExample.SoberSpace X := Classical.byContradiction fun h ↦ h (@rule612 X _ h4 h2)
  have h10 : ¬(IsEmpty X) := fun h ↦ @rule75 X _ h7 h
  have h11 : TopologyByExample.HasClosedPoint X := Classical.byContradiction fun h ↦ h (@rule763 X _ h5 h2 (not_isEmpty_iff.mp h10))
  have h12 : QuasiSober X := Classical.byContradiction fun h ↦ h (@rule517 X _ h9)
  have h13 : TopologyByExample.WellFilteredSpace X := Classical.byContradiction fun h ↦ h (@rule764 X _ h12)
  have h14 : ¬(TopologyByExample.DSpace X) := fun h ↦ h3 (@rule765 X _ h8 h11 h)
  exact h14 (@rule766 X _ h2 h13)

-- jones-lemma-implies-not-countably-paracompact
private theorem rule767 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] (h2 : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) :
    ¬(TopologyByExample.CountablyParacompactSpace X) :=
    TopologyByExample.not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le h2

/-- pi-Base T000838. -/
public theorem T000838 (X : Type u) [TopologicalSpace X] :
    (TopologicalSpace.SeparableSpace X) → (∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s) → (¬(TopologyByExample.CountablyParacompactSpace X)) := @rule767 X _

-- weakly-first-countable-implies-sequential
private theorem rule768 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialMore.Weak X] :
    SequentialSpace X :=
    TopologyByExample.RadialMore.sequential

/-- pi-Base T000840. -/
public theorem T000840 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialMore.Weak X) → (SequentialSpace X) := @rule768 X _

-- toronto-almost-discrete-implies-finite
private theorem rule769 (X : Type u) [TopologicalSpace X] [TopologyByExample.TorontoSpace X] [TopologyByExample.AlmostDiscreteSpace X] :
    Finite X :=
    TopologyByExample.TorontoSpace.finite_of_almostDiscrete

/-- pi-Base T000844. -/
public theorem T000844 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TorontoSpace X) → (TopologyByExample.AlmostDiscreteSpace X) → (Finite X) := @rule769 X _

/-- pi-Base T000845. -/
public theorem T000845 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RadialMore.Weak X) → (FrechetUrysohnSpace X) → (TopologyByExample.UniqueSequentialLimitsSpace X) → (FirstCountableTopology X) := by
  intro h0 h1 h2
  apply Classical.byContradiction
  intro h3
  have h4 : SequentialSpace X := Classical.byContradiction fun h ↦ h (@rule236 X _ h1)
  have h5 : TopologyByExample.ClosedRetracts X := Classical.byContradiction fun h ↦ h (@rule633 X _ h4 h2)
  have h6 : T1Space X := Classical.byContradiction fun h ↦ h (@rule38 X _ h5)
  exact h3 (@rule634 X _ h6 h0 h1 h2)

-- locally-euclidean-half-space-implies-locally-contractible
private theorem rule770 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Variable true X) :
    TopologyByExample.LocalHomotopy.LocalContractible (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_1 _ _ h1 hn)

/-- pi-Base T000847. -/
public theorem T000847 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Variable true X) → (TopologyByExample.LocalHomotopy.LocalContractible (X)) := @rule770 X _

-- totally-path-disconnected-implies-semilocally-simply-connected
private theorem rule771 (X : Type u) [TopologicalSpace X] [TopologyByExample.TotallyPathDisconnectedSpace X] :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_disconnected

/-- pi-Base T000849. -/
public theorem T000849 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.TotallyPathDisconnectedSpace X) → (TopologyByExample.LocalHomotopy.SemiSimple (X)) := @rule771 X _

-- locally-simply-connected-implies-weakly-locally-simply-connected
private theorem rule772 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalSimple (X)) :
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X) :=
    TopologyByExample.LocalHomotopy.weak_of_localSimple h1

/-- pi-Base T000853. -/
public theorem T000853 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.LocalSimple (X)) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := @rule772 X _

-- locally-simply-connected-implies-lc-one
private theorem rule773 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalSimple (X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    TopologyByExample.LocalHomotopy.one_of_simple h1

/-- pi-Base T000854. -/
public theorem T000854 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.LocalSimple (X)) → (TopologyByExample.LocalHomotopy.LCOne (X)) := @rule773 X _

-- weakly-locally-simply-connected-implies-semilocally-simply-connected
private theorem rule774 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_weak h1

/-- pi-Base T000855. -/
public theorem T000855 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) → (TopologyByExample.LocalHomotopy.SemiSimple (X)) := @rule774 X _

-- lc-one-implies-semilocally-simply-connected
private theorem rule775 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) :
    TopologyByExample.LocalHomotopy.SemiSimple (X) :=
    TopologyByExample.LocalHomotopy.semiSimple_of_one h1

/-- pi-Base T000856. -/
public theorem T000856 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.LCOne (X)) → (TopologyByExample.LocalHomotopy.SemiSimple (X)) := @rule775 X _

-- lc-one-implies-locally-path-connected
private theorem rule776 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LCOne (X)) :
    LocallyPathConnectedSpace X :=
    TopologyByExample.LocalHomotopy.local_of_one h1

/-- pi-Base T000857. -/
public theorem T000857 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.LCOne (X)) → (LocallyPathConnectedSpace X) := @rule776 X _

-- finite-implies-noetherian
private theorem rule777 (X : Type u) [TopologicalSpace X] [Finite X] :
    TopologicalSpace.NoetherianSpace X :=
    inferInstance

-- k-omega-3-space-noetherian-implies-locally-simply-connected
private theorem rule778 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.CompactTests.KOmega true X) [TopologicalSpace.NoetherianSpace X] :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T738 _ _ h1 hn inferInstance)

-- nonempty-unique-path-class-implies-simply-connected
private theorem rule779 (X : Type u) [TopologicalSpace X] (h1 : IsEmpty X ∨ SimplyConnectedSpace X) (h2 : ¬(IsEmpty X)) :
    SimplyConnectedSpace X :=
    TopologyByExample.simplyConnectedSpace_of_uniquePathClass h1 h2

-- simply-connected-implies-weakly-locally-simply-connected
private theorem rule780 (X : Type u) [TopologicalSpace X] [SimplyConnectedSpace X] :
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X) :=
    TopologyByExample.LocalHomotopy.weak_of_simple

/-- pi-Base T000858. -/
public theorem T000858 (X : Type u) [TopologicalSpace X] :
    (IsEmpty X ∨ SimplyConnectedSpace X) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : ¬(TopologyByExample.LocalHomotopy.LocalSimple (X)) := fun h ↦ h1 (@rule772 X _ h)
  have h3 : ¬(SimplyConnectedSpace X) := fun h ↦ h1 (@rule780 X _ h)
  have h4 : IsEmpty X := Classical.byContradiction fun h ↦ h3 (@rule779 X _ h0 h)
  have h5 : Subsingleton X := Classical.byContradiction fun h ↦ h (@rule64 X _ h4)
  have h6 : ¬(3 ≤ Cardinal.mk X) := fun h ↦ @rule57 X _ h h5
  have h7 : ¬(4 ≤ Cardinal.mk X) := fun h ↦ h6 (@rule56 X _ h)
  have h8 : Finite X := Classical.byContradiction fun h ↦ h7 (@rule71 X _ h)
  have h9 : AlexandrovDiscrete X := Classical.byContradiction fun h ↦ h (@rule65 X _ h8)
  have h10 : TopologyByExample.PSpace X := Classical.byContradiction fun h ↦ h (@rule53 X _ h9)
  have h11 : TopologyByExample.AnticompactSpace X := Classical.byContradiction fun h ↦ h (@rule66 X _ h8)
  have h12 : CompactSpace X := Classical.byContradiction fun h ↦ h (@rule67 X _ h8)
  have h13 : TopologyByExample.CompactTests.KOmega false X := Classical.byContradiction fun h ↦ h (@rule59 X _ h12)
  have h14 : Countable X := Classical.byContradiction fun h ↦ h (@rule68 X _ h8)
  have h15 : Cardinal.mk X < Cardinal.continuum := Classical.byContradiction fun h ↦ h (@rule61 X _ h14)
  have h16 : Cardinal.mk X ≤ Cardinal.continuum := Classical.byContradiction fun h ↦ h (@rule58 X _ h15)
  have h17 : TopologyByExample.CoverGames.Wins .omega .one .sequence X := Classical.byContradiction fun h ↦ h (@rule62 X _ h14)
  have h18 : TopologicalSpace.NoetherianSpace X := Classical.byContradiction fun h ↦ h (@rule777 X _ h8)
  have h19 : ¬(TopologyByExample.CompactTests.KOmega true X) := fun h ↦ h2 (@rule778 X _ h h18)
  have h20 : ¬(TopologyByExample.CompactTests.KOneHausdorff X) := fun h ↦ h19 (@rule72 X _ h13 h)
  have h21 : ¬(TopologyByExample.CompactTests.KTwoHausdorff X) := fun h ↦ h20 (@rule55 X _ h11 h)
  have h22 : ¬(TopologyByExample.TotallyPathDisconnectedSpace X) := fun h ↦ h21 (@rule74 X _ h10 h)
  have h23 : ¬(TopologyByExample.SeparableCompression X) := fun h ↦ h22 (@rule73 X _ h17 h)
  have h24 : ¬(DiscreteTopology X) := fun h ↦ h23 (@rule63 X _ h h16)
  have h25 : ¬(TopologyByExample.ArcConnectedSpace X) := fun h ↦ h24 (@rule54 X _ h11 h)
  exact h25 (@rule78 X _ h5)

-- weakly-locally-simply-connected-implies-open-path-components
private theorem rule781 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.LocalHomotopy.paths_of_weak h1

/-- pi-Base T000859. -/
public theorem T000859 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) → (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := @rule781 X _

-- path-connected-implies-open-path-components
private theorem rule782 (X : Type u) [TopologicalSpace X] [TopologyByExample.PathPreconnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.LocalHomotopy.paths_of_connected

/-- pi-Base T000860. -/
public theorem T000860 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.PathPreconnectedSpace X) → (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := @rule782 X _

-- locally-path-connected-implies-open-path-components
private theorem rule783 (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    TopologyByExample.LocalHomotopy.paths_of_local

/-- pi-Base T000861. -/
public theorem T000861 (X : Type u) [TopologicalSpace X] :
    (LocallyPathConnectedSpace X) → (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := @rule783 X _

-- open-path-components-implies-open-components
private theorem rule784 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenPathComponents (X)) :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.LocalHomotopy.components_of_paths h1

/-- pi-Base T000862. -/
public theorem T000862 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) → (TopologyByExample.LocalHomotopy.OpenComponents (X)) := @rule784 X _

-- locally-connected-implies-open-components
private theorem rule785 (X : Type u) [TopologicalSpace X] [LocallyConnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.LocalHomotopy.components_of_local

/-- pi-Base T000863. -/
public theorem T000863 (X : Type u) [TopologicalSpace X] :
    (LocallyConnectedSpace X) → (TopologyByExample.LocalHomotopy.OpenComponents (X)) := @rule785 X _

-- connected-implies-open-components
private theorem rule786 (X : Type u) [TopologicalSpace X] [PreconnectedSpace X] :
    TopologyByExample.LocalHomotopy.OpenComponents (X) :=
    TopologyByExample.LocalHomotopy.components_of_connected

/-- pi-Base T000864. -/
public theorem T000864 (X : Type u) [TopologicalSpace X] :
    (PreconnectedSpace X) → (TopologyByExample.LocalHomotopy.OpenComponents (X)) := @rule786 X _

/-- pi-Base T000865. -/
public theorem T000865 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace X) → (TopologyByExample.SoberSpace X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : T0Space X := Classical.byContradiction fun h ↦ h (@rule216 X _ h0)
  exact h1 (@rule612 X _ h0 h2)

-- locally-contractible-implies-weakly-locally-contractible
private theorem rule787 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    TopologyByExample.LocalHomotopy.WeakLocalContractible (X) :=
    TopologyByExample.LocalHomotopy.weak_of_local h1

/-- pi-Base T000867. -/
public theorem T000867 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.LocalContractible (X)) → (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := @rule787 X _

-- locally-contractible-implies-lc
private theorem rule788 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    LocallyContractibleSpace (X) :=
    TopologyByExample.LocalHomotopy.lc_of_local h1

/-- pi-Base T000868. -/
public theorem T000868 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.LocalContractible (X)) → (LocallyContractibleSpace (X)) := @rule788 X _

-- locally-contractible-implies-locally-simply-connected
private theorem rule789 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.LocalContractible (X)) :
    TopologyByExample.LocalHomotopy.LocalSimple (X) :=
    TopologyByExample.LocalHomotopy.simple_of_local h1

/-- pi-Base T000869. -/
public theorem T000869 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.LocalContractible (X)) → (TopologyByExample.LocalHomotopy.LocalSimple (X)) := @rule789 X _

-- weakly-locally-contractible-implies-weakly-locally-simply-connected
private theorem rule790 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X) :=
    TopologyByExample.LocalHomotopy.simple_of_weak h1

/-- pi-Base T000870. -/
public theorem T000870 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) → (TopologyByExample.LocalHomotopy.WeakLocalSimple (X)) := @rule790 X _

-- lc-implies-lc-one
private theorem rule791 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocalHomotopy.LCOne (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a5_3 _ _ h1 hn)

/-- pi-Base T000871. -/
public theorem T000871 (X : Type u) [TopologicalSpace X] :
    (LocallyContractibleSpace (X)) → (TopologyByExample.LocalHomotopy.LCOne (X)) := @rule791 X _

-- contractible-implies-weakly-locally-contractible
private theorem rule792 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.LocalHomotopy.WeakLocalContractible (X) :=
    TopologyByExample.LocalHomotopy.weak_of_contractible

/-- pi-Base T000872. -/
public theorem T000872 (X : Type u) [TopologicalSpace X] :
    (ContractibleSpace X) → (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) := @rule792 X _

-- semilocally-contractible-implies-open-path-components
private theorem rule793 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.SemiContractible (X)) :
    TopologyByExample.LocalHomotopy.OpenPathComponents (X) :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a2_4 _ _ h1 hn)

/-- pi-Base T000873. -/
public theorem T000873 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.SemiContractible (X)) → (TopologyByExample.LocalHomotopy.OpenPathComponents (X)) := @rule793 X _

-- weakly-locally-contractible-implies-semilocally-contractible
private theorem rule794 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) :
    TopologyByExample.LocalHomotopy.SemiContractible (X) :=
    TopologyByExample.LocalHomotopy.semi_of_weak h1

/-- pi-Base T000875. -/
public theorem T000875 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.WeakLocalContractible (X)) → (TopologyByExample.LocalHomotopy.SemiContractible (X)) := @rule794 X _

-- lc-implies-semilocally-contractible
private theorem rule795 (X : Type u) [TopologicalSpace X] (h1 : LocallyContractibleSpace (X)) :
    TopologyByExample.LocalHomotopy.SemiContractible (X) :=
    TopologyByExample.LocalHomotopy.semi_of_lc h1

/-- pi-Base T000876. -/
public theorem T000876 (X : Type u) [TopologicalSpace X] :
    (LocallyContractibleSpace (X)) → (TopologyByExample.LocalHomotopy.SemiContractible (X)) := @rule795 X _

-- real-tvs-topology-implies-arc-connected
private theorem rule796 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.ArcConnectedSpace X :=
    TopologyByExample.arcConnected_of_vector

/-- pi-Base T000877. -/
public theorem T000877 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RealVectorTopologySpace X) → (¬(Subsingleton X)) → (¬(Cardinal.mk X < Cardinal.continuum)) := by
  intro h0 h1 h2
  have h3 : ¬(TopologyByExample.ArcConnectedSpace X) := fun h ↦ h1 (@rule128 X _ h h2)
  exact h3 (@rule796 X _ h0)

-- real-tvs-topology-implies-admits-topological-group-structure
private theorem rule797 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    TopologyByExample.AdmitsTopologicalGroupStructure X :=
    TopologyByExample.group_of_vector

/-- pi-Base T000878. -/
public theorem T000878 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RealVectorTopologySpace X) → (TopologyByExample.AdmitsTopologicalGroupStructure X) := @rule797 X _

-- real-tvs-topology-implies-contractible
private theorem rule798 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealVectorTopologySpace X] :
    ContractibleSpace X :=
    TopologyByExample.contractible_of_vector

/-- pi-Base T000879. -/
public theorem T000879 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RealVectorTopologySpace X) → (ContractibleSpace X) := @rule798 X _

-- cw-complex-implies-locally-path-connected
private theorem rule799 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    LocallyPathConnectedSpace X :=
    TopologyByExample.CWComplexes.cw_locallyPathConnected

-- locally-arc-connected-t2-implies-locally-embedded-arc-connected
private theorem rule800 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyArcConnectedSpace X] [T2Space X] :
    TopologyByExample.EmbeddedArcs.Local X :=
    TopologyByExample.EmbeddedArcs.of_local_arc

/-- pi-Base T000883. -/
public theorem T000883 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CWComplexSpace X) → (PerfectlyNormalSpace X ∧ T1Space X) := by
  intro h0
  apply Classical.byContradiction
  intro h1
  have h2 : LocallyPathConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule799 X _ h0)
  have h3 : PerfectlyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule252 X _ h0)
  have h4 : ¬(T1Space X) := fun h ↦ h1 (@rule202 X _ h3 h)
  have h5 : T2Space X := Classical.byContradiction fun h ↦ h (@rule253 X _ h0)
  have h6 : TopologyByExample.LocallyArcConnectedSpace X := Classical.byContradiction fun h ↦ h (@rule295 X _ h5 h2)
  have h7 : TopologyByExample.EmbeddedArcs.Local X := Classical.byContradiction fun h ↦ h (@rule800 X _ h6 h5)
  exact h4 (@rule690 X _ h7)

-- cw-complex-implies-paracompact
private theorem rule801 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    ParacompactSpace X :=
    TopologyByExample.CWComplexes.cw_paracompact

/-- pi-Base T000885. -/
public theorem T000885 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CWComplexSpace X) → (ParacompactSpace X) := @rule801 X _

-- cw-complex-implies-sequential
private theorem rule802 (X : Type u) [TopologicalSpace X] [TopologyByExample.CWComplexSpace X] :
    SequentialSpace X :=
    TopologyByExample.CWComplexes.cw_sequential

/-- pi-Base T000886. -/
public theorem T000886 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CWComplexSpace X) → (SequentialSpace X) := @rule802 X _

-- locally-half-line-implies-locally-n-euclidean-half-space
private theorem rule803 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    TopologyByExample.LocalModels.Fixed true X :=
    TopologyByExample.LocalModels.half_fixed h1

/-- pi-Base T000888. -/
public theorem T000888 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalModels.Charts X (Set.Ici (0 : ℝ))) → (TopologyByExample.LocalModels.Fixed true X) := @rule803 X _

/-- pi-Base T000889. -/
public theorem T000889 (X : Type u) [TopologicalSpace X] :
    (DiscreteTopology X) → (TopologyByExample.CWComplexSpace X) := @rule255 X _

-- weakly-contractible-implies-not-empty-space-property
private theorem rule804 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.WeakContractible (X)) :
    ¬(IsEmpty X) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.a12_2 _ _ h1 hn)

/-- pi-Base T000891. -/
public theorem T000891 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.WeakContractible (X)) → (¬(IsEmpty X)) := @rule804 X _

-- contractible-implies-weakly-contractible
private theorem rule805 (X : Type u) [TopologicalSpace X] [ContractibleSpace X] :
    TopologyByExample.LocalHomotopy.WeakContractible (X) :=
    TopologyByExample.LocalHomotopy.weakContractible_of_contractible

/-- pi-Base T000892. -/
public theorem T000892 (X : Type u) [TopologicalSpace X] :
    (ContractibleSpace X) → (TopologyByExample.LocalHomotopy.WeakContractible (X)) := @rule805 X _

-- locally-countable-p-space-implies-alexandrov
private theorem rule806 (X : Type u) [TopologicalSpace X] [TopologyByExample.LocallyCountableSpace X] [TopologyByExample.PSpace X] :
    AlexandrovDiscrete X :=
    TopologyByExample.LocallyCountableSpace.alexandrovDiscrete

/-- pi-Base T000894. -/
public theorem T000894 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocallyCountableSpace X) → (TopologyByExample.PSpace X) → (AlexandrovDiscrete X) := @rule806 X _

/-- pi-Base T000897. -/
public theorem T000897 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.WSpace X) → (TopologyByExample.Alpha.Space .one X) := @rule738 X _

-- countable-pi-weight-implies-countable-pi-character
private theorem rule807 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.CountablePiWeight.character

/-- pi-Base T000899. -/
public theorem T000899 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablePiWeight X) → (TopologyByExample.CountablePiCharacter X) := @rule807 X _

-- countable-pi-weight-implies-separable
private theorem rule808 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountablePiWeight X] :
    TopologicalSpace.SeparableSpace X :=
    TopologyByExample.CountablePiWeight.separable

/-- pi-Base T000900. -/
public theorem T000900 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablePiWeight X) → (TopologicalSpace.SeparableSpace X) := @rule808 X _

-- first-countable-implies-countable-pi-character
private theorem rule809 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.CountablePiCharacter.of_first

/-- pi-Base T000901. -/
public theorem T000901 (X : Type u) [TopologicalSpace X] :
    (FirstCountableTopology X) → (TopologyByExample.CountablePiCharacter X) := @rule809 X _

-- separable-countable-pi-character-implies-countable-pi-weight
private theorem rule810 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] [TopologyByExample.CountablePiCharacter X] :
    TopologyByExample.CountablePiWeight X :=
    TopologyByExample.Cardinals.countablePiWeight_of_separable

/-- pi-Base T000902. -/
public theorem T000902 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountablePiCharacter X) → (TopologicalSpace.SeparableSpace X) → (TopologyByExample.CountablePiWeight X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule810 X _ h1 h0)

-- almost-discrete-countable-chain-condition-implies-countable
private theorem rule811 (X : Type u) [TopologicalSpace X] [TopologyByExample.AlmostDiscreteSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    Countable X :=
    TopologyByExample.AlmostDiscreteSpace.countable h2

/-- pi-Base T000908. -/
public theorem T000908 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (Countable X) := @rule811 X _

-- scattered-tightness-pi-character
private theorem rule812 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] [TopologyByExample.CountablyTightSpace X] :
    TopologyByExample.CountablePiCharacter X :=
    TopologyByExample.Cardinals.Standard.countablePiCharacter_of_scattered

/-- pi-Base T000911. -/
public theorem T000911 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.AlmostDiscreteSpace X) → (TopologyByExample.CountablyTightSpace X) → (TopologyByExample.CountablePiCharacter X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : TopologyByExample.ScatteredSpace X := Classical.byContradiction fun h ↦ h (@rule196 X _ h0)
  exact h2 (@rule812 X _ h3 h1)

-- countable-sets-closed-countable-pi-character-implies-discrete
private theorem rule813 (X : Type u) [TopologicalSpace X] [TopologyByExample.CountableSetsClosed X] [TopologyByExample.CountablePiCharacter X] :
    DiscreteTopology X :=
    TopologyByExample.CountableSetsClosed.discreteTopology_of_countablePiCharacter

/-- pi-Base T000913. -/
public theorem T000913 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CountableSetsClosed X) → (¬(DiscreteTopology X)) → (¬(TopologyByExample.CountablePiCharacter X)) := by
  intro h0 h1 h2
  exact h1 (@rule813 X _ h0 h2)

/-- pi-Base T000914. -/
public theorem T000914 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.DieudonneCompleteSpace X) → (CompletelyRegularSpace X) := @rule538 X _

-- realcompact-implies-dieudonne-complete
private theorem rule814 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.dieudonneComplete_of_realcompact

/-- pi-Base T000915. -/
public theorem T000915 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RealcompactSpace X) → (TopologyByExample.DieudonneCompleteSpace X) := @rule814 X _

-- fully-t4-r0-implies-dieudonne-complete
private theorem rule815 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] [R0Space X] :
    TopologyByExample.DieudonneCompleteSpace X :=
    TopologyByExample.SatC.dieudonneComplete_of_fullyT4_r0

/-- pi-Base T000917. -/
public theorem T000917 (X : Type u) [TopologicalSpace X] :
    (R1Space X) → (ParacompactSpace X) → (TopologyByExample.DieudonneCompleteSpace X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  have h3 : R0Space X := Classical.byContradiction fun h ↦ h (@rule336 X _ h0)
  have h4 : ¬(TopologyByExample.FullyT4Space X) := fun h ↦ h2 (@rule815 X _ h h3)
  exact h4 (@rule217 X _ h0 h1)

/-- pi-Base T000918. -/
public theorem T000918 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CollectionwiseNormalSpace X) → (TopologyByExample.CollectionwiseHausdorffSpace X) := @rule664 X _

/-- pi-Base T000919. -/
public theorem T000919 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CollectionwiseHausdorffSpace X) → (T1Space X) → (T2Space X) := @rule663 X _

-- collectionwise-hausdorff-countable-chain-condition-implies-countable-extent
private theorem rule816 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseHausdorffSpace X] (h2 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.countableExtent_of_collectionwiseHausdorff h2

/-- pi-Base T000920. -/
public theorem T000920 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CollectionwiseHausdorffSpace X) → (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := @rule816 X _

-- countably-compact-t2-implies-collectionwise-hausdorff
private theorem rule817 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] [T2Space X] :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    TopologyByExample.collectionwiseHausdorff_of_countablyCompact

/-- pi-Base T000921. -/
public theorem T000921 (X : Type u) [TopologicalSpace X] :
    (CountablyCompactSpace X) → (T2Space X) → (TopologyByExample.CollectionwiseHausdorffSpace X) := @rule817 X _

-- no-closed-point-implies-collectionwise-hausdorff
private theorem rule818 (X : Type u) [TopologicalSpace X] (h1 : ¬(TopologyByExample.HasClosedPoint X)) :
    TopologyByExample.CollectionwiseHausdorffSpace X :=
    TopologyByExample.collectionwiseHausdorff_of_no_closed_point h1

/-- pi-Base T000922. -/
public theorem T000922 (X : Type u) [TopologicalSpace X] :
    (¬(TopologyByExample.HasClosedPoint X)) → (TopologyByExample.CollectionwiseHausdorffSpace X) := @rule818 X _

/-- pi-Base T000925. -/
public theorem T000925 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.RealVectorTopologySpace X) → (TopologyByExample.ArcConnectedSpace X) := @rule796 X _

-- collectionwise-hausdorff-locally-relatively-compact-alexandrov-t0-implies-normal
private theorem rule819 (X : Type u) [TopologicalSpace X] [TopologyByExample.CollectionwiseHausdorffSpace X] [TopologyByExample.LocallyRelativelyCompactSpace X] [AlexandrovDiscrete X] [T0Space X] :
    NormalSpace X :=
    TopologyByExample.normal_of_collectionwise_alexandrov

/-- pi-Base T000927. -/
public theorem T000927 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.CollectionwiseHausdorffSpace X) → (TopologyByExample.LocallyRelativelyCompactSpace X) → (AlexandrovDiscrete X) → (T0Space X) → (NormalSpace X) := @rule819 X _

-- has-dispersion-point-implies-not-cut-point-space
private theorem rule820 (X : Type u) [TopologicalSpace X] [TopologyByExample.HasDispersionPoint X] :
    ¬(TopologyByExample.CutPointSpace X) :=
    TopologyByExample.HasDispersionPoint.not_cutPointSpace

/-- pi-Base T000928. -/
public theorem T000928 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.HasDispersionPoint X) → (¬(TopologyByExample.CutPointSpace X)) := @rule820 X _

/-- pi-Base T000930. -/
public theorem T000930 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ScatteredSpace X) → (TopologicalSpace.NoetherianSpace X) → (Finite X) := by
  intro h0 h1
  apply Classical.byContradiction
  intro h2
  exact h2 (@rule658 X _ h1 h0)

-- open-components-implies-connected-quasicomponents
private theorem rule821 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.LocalHomotopy.OpenComponents (X)) :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_openComponents h1

/-- pi-Base T000932. -/
public theorem T000932 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.LocalHomotopy.OpenComponents (X)) → (TopologyByExample.ConnectedQuasicomponents X) := @rule821 X _

/-- pi-Base T000933. -/
public theorem T000933 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (T2Space X) → (TopologyByExample.ConnectedQuasicomponents X) := @rule544 X _

-- totally-separated-implies-connected-quasicomponents
private theorem rule822 (X : Type u) [TopologicalSpace X] [TotallySeparatedSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_totallySeparated

/-- pi-Base T000934. -/
public theorem T000934 (X : Type u) [TopologicalSpace X] :
    (TotallySeparatedSpace X) → (TopologyByExample.ConnectedQuasicomponents X) := @rule822 X _

-- zero-dimensional-implies-connected-quasicomponents
private theorem rule823 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    TopologyByExample.ConnectedQuasicomponents X :=
    TopologyByExample.ConnectedQuasicomponents.of_zeroDimensional

/-- pi-Base T000935. -/
public theorem T000935 (X : Type u) [TopologicalSpace X] :
    (ZeroDimensionalSpace X) → (TopologyByExample.ConnectedQuasicomponents X) := @rule823 X _

/-- pi-Base T000936. -/
public theorem T000936 (X : Type u) [TopologicalSpace X] :
    (TotallyDisconnectedSpace X) → (TopologyByExample.ConnectedQuasicomponents X) → (TotallySeparatedSpace X) := @rule548 X _

-- basically-disconnected-implies-zero-set-f-space
private theorem rule824 (X : Type u) [TopologicalSpace X] [TopologyByExample.BasicallyDisconnectedSpace X] :
    TopologyByExample.ZeroSetFSpace X :=
    TopologyByExample.basicallyDisconnected_zeroSetF

/-- pi-Base T000937. -/
public theorem T000937 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.BasicallyDisconnectedSpace X) → (TopologyByExample.ZeroSetFSpace X) := @rule824 X _

-- f-space-cozero-complemented-implies-basically-disconnected
private theorem rule825 (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] [TopologyByExample.CozeroComplementedSpace X] :
    TopologyByExample.BasicallyDisconnectedSpace X :=
    TopologyByExample.fSpace_cozeroComplemented_basicallyDisconnected

/-- pi-Base T000938. -/
public theorem T000938 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.FSpace X) → (TopologyByExample.CozeroComplementedSpace X) → (TopologyByExample.BasicallyDisconnectedSpace X) := @rule825 X _

-- zero-set-f-space-implies-f-space
private theorem rule826 (X : Type u) [TopologicalSpace X] [TopologyByExample.ZeroSetFSpace X] :
    TopologyByExample.FSpace X :=
    TopologyByExample.zeroSetF_fSpace

/-- pi-Base T000939. -/
public theorem T000939 (X : Type u) [TopologicalSpace X] :
    (TopologyByExample.ZeroSetFSpace X) → (TopologyByExample.FSpace X) := @rule826 X _

-- contains-beta-nat-implies-not-countable-tightness
private theorem rule827 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(TopologyByExample.CountablyTightSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_countablyTight

-- f-space-compact-t2-infinite-implies-contains-beta-nat
private theorem rule828 (X : Type u) [TopologicalSpace X] [TopologyByExample.FSpace X] [CompactSpace X] [T2Space X] (h4 : ¬(Finite X)) :
    TopologyByExample.ContainsBetaNat X :=
    TopologyByExample.CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat h4

/-- pi-Base T000940. -/
public theorem T000940 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (T2Space X) → (TopologyByExample.ZeroSetFSpace X) → (¬(Finite X)) → (¬(TopologyByExample.CountablyTightSpace X)) := by
  intro h0 h1 h2 h3 h4
  have h5 : ¬(TopologyByExample.ContainsBetaNat X) := fun h ↦ @rule827 X _ h h4
  have h6 : ¬(TopologyByExample.FSpace X) := fun h ↦ h5 (@rule828 X _ h h0 h1 h3)
  exact h6 (@rule826 X _ h2)

-- contains-beta-nat-implies-not-completely-normal
private theorem rule829 (X : Type u) [TopologicalSpace X] [TopologyByExample.ContainsBetaNat X] :
    ¬(CompletelyNormalSpace X) :=
    TopologyByExample.CompactHausdorff.containsBetaNat_not_completelyNormal

/-- pi-Base T000943. -/
public theorem T000943 (X : Type u) [TopologicalSpace X] :
    (CompactSpace X) → (T2Space X) → (TopologyByExample.ZeroSetFSpace X) → (¬(Finite X)) → (¬(CompletelyNormalSpace X ∧ T2Space X)) := by
  intro h0 h1 h2 h3 h4
  have h5 : CompletelyNormalSpace X := Classical.byContradiction fun h ↦ h (@rule166 X _ h4)
  have h6 : ¬(TopologyByExample.ContainsBetaNat X) := fun h ↦ @rule829 X _ h h5
  have h7 : ¬(TopologyByExample.FSpace X) := fun h ↦ h6 (@rule828 X _ h h0 h1 h3)
  exact h7 (@rule826 X _ h2)

-- cardinality-less-than-2-to-c-implies-cardinality-at-most-2-to-c
private theorem rule830 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X < 2 ^ Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_4 _ h1 hn)

/-- pi-Base T000945. -/
public theorem T000945 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X < 2 ^ Cardinal.continuum) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) := @rule830 X _

-- cardinality-2-to-c-implies-cardinality-at-most-2-to-c
private theorem rule831 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = 2 ^ Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_2 _ h1 hn)

/-- pi-Base T000946. -/
public theorem T000946 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X = 2 ^ Cardinal.continuum) → (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) := @rule831 X _

-- cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c
private theorem rule832 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X = 2 ^ Cardinal.continuum) :
    ¬(Cardinal.mk X < 2 ^ Cardinal.continuum) :=
    (fun hn ↦ @TopologyByExample.ForbiddenTriples.c1_3 _ h1 hn)

/-- pi-Base T000947. -/
public theorem T000947 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X = 2 ^ Cardinal.continuum) → (¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) := @rule832 X _

-- cardinality-at-most-2-to-c-not-less-implies-cardinality-2-to-c
private theorem rule833 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ 2 ^ Cardinal.continuum) (h2 : ¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) :
    Cardinal.mk X = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.power_eq_of_le_not_lt h1 h2

/-- pi-Base T000948. -/
public theorem T000948 (X : Type u) [TopologicalSpace X] :
    (Cardinal.mk X ≤ 2 ^ Cardinal.continuum) → (¬(Cardinal.mk X < 2 ^ Cardinal.continuum)) → (Cardinal.mk X = 2 ^ Cardinal.continuum) := @rule833 X _

end TopologyByExample.Generated.ContentCheck.PiBase
