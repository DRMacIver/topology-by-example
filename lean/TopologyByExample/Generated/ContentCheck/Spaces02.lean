/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Axioms.ClubGuessingStar
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.Bridges
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.CountableSpread
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Cardinals.StandardLong
public import TopologyByExample.Cardinals.StandardMoreOrdinals
public import TopologyByExample.Cardinals.StandardNovakTail
public import TopologyByExample.Cardinals.StandardOmegaArens
public import TopologyByExample.Cardinals.StandardOmegaArensValues
public import TopologyByExample.Cardinals.StandardOnePoint
public import TopologyByExample.Cardinals.StandardStoneHalf
public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Cardinals.StandardStoneSplit
public import TopologyByExample.Cardinals.StandardStoneValues
public import TopologyByExample.Cardinals.StandardTail
public import TopologyByExample.Cardinals.StandardTailExamples
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CoreOnePointTransfers
public import TopologyByExample.Operators.CorePowerTransfers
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
public import TopologyByExample.Spaces.AlteredLongRay
public import TopologyByExample.Spaces.BetaNWithOpenPointOverTwoUltrafilters
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BranchingChains
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWKleinAttachments
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWTheta
public import TopologyByExample.Spaces.CWThetaProducts
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.CWWildProfiles
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementClosure
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CoarseSeparation
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
public import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
public import TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77
public import TopologyByExample.Spaces.CompactT1HomogeneousInt.Basic
public import TopologyByExample.Spaces.CountableMetricHedgehog
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Spaces.DeletedIntegerContinuum
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.ExtensionCardinality
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.GoodManifoldPart05
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HewittNeighbourhoods
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.KModifiedHewittBernsteinTPD
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KnasterDeletedPlankBouquet
public import TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.MarkerSeparation
public import TopologyByExample.Spaces.MillerAttachmentSpaces
public import TopologyByExample.Spaces.MillerBiconnectedSet
public import TopologyByExample.Spaces.MillerNyikosBlowUpSpaces
public import TopologyByExample.Spaces.MillerPowerBlowUps
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.OrderedRigidity
public import TopologyByExample.Spaces.OrderedTree
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealLayeredSpace
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Spaces.ScatteredDoubleSolomon
public import TopologyByExample.Spaces.SequenceLinePreimageInBetaD
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SmallFedorchuk
public import TopologyByExample.Spaces.SolomonCovering
public import TopologyByExample.Spaces.SolomonFamilies
public import TopologyByExample.Spaces.SolomonMaximality
public import TopologyByExample.Spaces.SolomonScattered
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StrongParallelLine
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.SwingleProfiles
public import TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace
public import TopologyByExample.Spaces.TorsionNormal
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.TychonoffCorkscrew
public import TopologyByExample.Spaces.UniformCorkscrewCone
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.UniversalDendrite
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.BouquetClassicalProfiles
public import TopologyByExample.Theorems.BridgeClassical
public import TopologyByExample.Theorems.BridgeClassicalProfiles
public import TopologyByExample.Theorems.BridgeTreeHomeoFixed
public import TopologyByExample.Theorems.BridgeTreeLiphamProfiles
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWPunctures
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CardinalityTransfers
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactParacompactProfiles
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CorkscrewMillerMainClosures
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverMore
public import TopologyByExample.Theorems.CoverMorePara
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.DimensionOrigins
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionFedorchukMainClosures
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.DomainTheoryMainClosures
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedDoubleLimits
public import TopologyByExample.Theorems.EndomorphismMore
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FamilyMainClosures
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedFree
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomotopyMoreCross
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedComposition
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalMoreObstructions
public import TopologyByExample.Theorems.LocalMoreRays
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocalSeparation
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.ManyOriginsCardinality
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster4MainClosures
public import TopologyByExample.Theorems.MediumCluster6MainClosures
public import TopologyByExample.Theorems.MediumCluster7MainClosures
public import TopologyByExample.Theorems.MediumCluster8MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.MengerIntervals
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricOpenExtensionMetacompact
public import TopologyByExample.Theorems.MetricOrbitCounts
public import TopologyByExample.Theorems.MillerLiphamProfile
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleOriginArcs
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NoetherianValues
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.OpenProblemSpacesMainClosures
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderMoreCozero
public import TopologyByExample.Theorems.OrderedTreeProperties
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OriginsMetacompact
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaClosures
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealLineIllustrations
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderOmegaOneTailBounded
public import TopologyByExample.Theorems.RightOrderOmegaOneTailClosures
public import TopologyByExample.Theorems.ScatteredGaps
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SineCurveArcs
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
public import TopologyByExample.Theorems.SplittingNumber
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechHomeoFixed
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.SwingleMillerMainClosures
public import TopologyByExample.Theorems.TailActions
public import TopologyByExample.Theorems.TailCleanupMainClosures
public import TopologyByExample.Theorems.TailCompactness
public import TopologyByExample.Theorems.TailHomeoFixed
public import TopologyByExample.Theorems.TightMore
public import TopologyByExample.Theorems.TightMoreOrdinals
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.UniversalDendriteNonRigid
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical spaces, families, and values (shard 02)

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
-- Some shards contain only anonymous checks.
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

namespace TopologyByExample.Generated.ContentCheck.Spaces02

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- discrete-spaces: Discrete spaces
noncomputable example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] : TopologicalSpace (X) := inferInstance
-- Implication in discrete-spaces: uncountable implies infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] : Infinite X :=
    inferInstance
-- Family value discrete-spaces/countable: countable = true when countable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] :
    Countable X :=
    inferInstance
-- Family value discrete-spaces/discrete: discrete = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    DiscreteTopology X :=
    inferInstance
-- Family value discrete-spaces/finite: finite = true when finite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] :
    Finite X :=
    inferInstance
-- Family value discrete-spaces/infinite: finite = false when infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_infinite : Infinite X] :
    ¬(Finite X) :=
    Infinite.not_finite
-- Family value discrete-spaces/nonempty-nontrivial: nonempty = true when nontrivial
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_nontrivial : Nontrivial X] :
    Nonempty X :=
    inferInstance
-- Family value discrete-spaces/nonempty: nonempty = true when infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_infinite : Infinite X] :
    Nonempty X :=
    inferInstance
-- Family value discrete-spaces/nontrivial: subsingleton = false when nontrivial
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton X) :=
    not_subsingleton X
-- Family value discrete-spaces/uncountable: countable = false when uncountable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Countable X) :=
    not_countable
-- lines-with-origins: Lines with several origins
noncomputable example (I : Type u) : TopologicalSpace (TopologyByExample.LineWithOrigins I) := inferInstance
-- Implication in lines-with-origins: nontrivial implies nonempty
example (I : Type u) [h_nontrivial : Nontrivial I] : Nonempty I :=
    inferInstance
-- Implication in lines-with-origins: finite implies countable
example (I : Type u) [h_finite : Finite I] : Countable I :=
    inferInstance
-- Implication in lines-with-origins: infinite implies nontrivial
example (I : Type u) [h_infinite : Infinite I] : Nontrivial I :=
    inferInstance
-- Implication in lines-with-origins: uncountable implies infinite
example (I : Type u) [h_uncountable : Uncountable I] : Infinite I :=
    inferInstance
-- Family value lines-with-origins/baire: baire = true
example (I : Type u) :
    BaireSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.baireSpace
-- Family value lines-with-origins/countable-dimensional: countable-dimensional = true
example (I : Type u) :
    TopologyByExample.CountableDimensionalSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.countableDimensional
-- Family value lines-with-origins/countably-metacompact: countably-metacompact = true
example (I : Type u) :
    TopologyByExample.CountablyMetacompactSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.countablyMetacompactSpace
-- Family value lines-with-origins/cozero-complemented: cozero-complemented = true when nonempty
example (I : Type u) [h_nonempty : Nonempty I] :
    TopologyByExample.CozeroComplementedSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.CozeroMore.lines
-- Family value lines-with-origins/developable: developable = true
example (I : Type u) :
    TopologyByExample.Develop.Developable (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.Develop.lines
-- Family value lines-with-origins/finite-dimensional: finite-dimensional = true when finite, nonempty
example (I : Type u) [h_finite : Finite I] [h_nonempty : Nonempty I] :
    TopologyByExample.FiniteDimensionalSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.finiteDimensional
-- Family value lines-with-origins/first-countable: first-countable = true
example (I : Type u) :
    FirstCountableTopology (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.firstCountableTopology
-- Family value lines-with-origins/fixed-point-property: fixed-point-property = false when nonempty
example (I : Type u) [h_nonempty : Nonempty I] :
    ¬(TopologyByExample.FixedPointProperty (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.LineWithOrigins.not_fixedPointProperty
-- Family value lines-with-origins/has-countable-dispersion-set: has-countable-dispersion-set = true
example (I : Type u) :
    TopologyByExample.HasCountableDispersionSet (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.FamilyMainClosures.lineWithOrigins_hasCountableDispersionSet
-- Family value lines-with-origins/has-cut-point: has-cut-point = true when nonempty
example (I : Type u) [h_nonempty : Nonempty I] :
    TopologyByExample.HasCutPoint (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.CutMore.origins
-- Family value lines-with-origins/hereditarily-paracompact: hereditarily-paracompact = true when finite
example (I : Type u) [h_finite : Finite I] :
    TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.CoverMore.lines
-- Family value lines-with-origins/locally-arc-connected: locally-arc-connected = true
example (I : Type u) :
    TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.locallyArcConnectedSpace_lineWithOrigins
-- Family value lines-with-origins/locally-compact: locally-compact = true
example (I : Type u) :
    LocallyCompactSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.locallyCompactSpace
-- Family value lines-with-origins/locally-one-euclidean: locally-one-euclidean = true
example (I : Type u) :
    TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins I) ℝ :=
    TopologyByExample.LocalModels.line_origins
-- Family value lines-with-origins/locally-relatively-compact: locally-relatively-compact = true when finite
example (I : Type u) [h_finite : Finite I] :
    TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.locallyRelativelyCompactSpace
-- Family value lines-with-origins/nonempty: nonempty = true when nonempty
example (I : Type u) [h_nonempty : Nonempty I] :
    Nonempty (TopologyByExample.LineWithOrigins I) :=
    inferInstance
-- Family value lines-with-origins/not-arc-connected: arc-connected = false when nontrivial
example (I : Type u) [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.not_arcConnectedSpace_lineWithOrigins
-- Family value lines-with-origins/not-closed-retracts: closed-retracts = false when nontrivial
example (I : Type u) [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.ClosedRetracts (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.WithOrigins.not_closedRetracts
-- Family value lines-with-origins/not-countable-extent: countable-extent = false when uncountable
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(∀ s : Set (TopologyByExample.LineWithOrigins I), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.LineWithOrigins.not_countableExtent
-- Family value lines-with-origins/not-countably-paracompact: countably-paracompact = false when infinite
example (I : Type u) [h_infinite : Infinite I] :
    ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.LineWithOrigins.not_countablyParacompactSpace
-- Family value lines-with-origins/not-cut-point-space: cut-point-space = false when nontrivial
example (I : Type u) [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.CutPointSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.CutMore.not_origins
-- Family value lines-with-origins/not-finite-dimensional: finite-dimensional = false when infinite
example (I : Type u) [h_infinite : Infinite I] :
    ¬(TopologyByExample.FiniteDimensionalSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.LineWithOrigins.not_finiteDimensional
-- Family value lines-with-origins/not-locally-relatively-compact: locally-relatively-compact = false when infinite
example (I : Type u) [h_infinite : Infinite I] :
    ¬(TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.LineWithOrigins.not_locallyRelativelyCompactSpace
-- Family value lines-with-origins/not-pseudocompact: pseudocompact = false when nonempty
example (I : Type u) [h_nonempty : Nonempty I] :
    ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.LineWithOrigins.not_pseudocompactSpace
-- Family value lines-with-origins/not-semi-hausdorff: semi-hausdorff = false when nontrivial
example (I : Type u) [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.SemiHausdorffSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.LineWithOrigins.not_semiHausdorff
-- Family value lines-with-origins/not-semiregular: semiregular = false when nontrivial
example (I : Type u) [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.SemiregularSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.LineWithOrigins.not_semiregularSpace
-- Family value lines-with-origins/not-simply-connected: simply-connected = false when nontrivial
example (I : Type u) [h_nontrivial : Nontrivial I] :
    ¬(SimplyConnectedSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.HomotopyMore.lines
-- Family value lines-with-origins/paracompact: paracompact = true when finite
example (I : Type u) [h_finite : Finite I] :
    ParacompactSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.paracompactSpace
-- Family value lines-with-origins/path-connected: path-connected = true
example (I : Type u) :
    TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.pathPreconnectedSpace
-- Family value lines-with-origins/second-countable: second-countable = true when countable
example (I : Type u) [h_countable : Countable I] :
    SecondCountableTopology (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.secondCountableTopology
-- Family value lines-with-origins/separable: separable = true
example (I : Type u) :
    TopologicalSpace.SeparableSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.separableSpace
-- Family value lines-with-origins/sigma-locally-finite-k-network: sigma-locally-finite-k-network = true when uncountable
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.SigmaLocallyFiniteKNetwork (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.sigmaLocallyFiniteKNetwork
-- Family value lines-with-origins/t1: t1 = true
example (I : Type u) :
    T1Space (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.LineWithOrigins.t1Space
-- Result lines-with-origins/neighbourhoods-of-origins-meet: Neighbourhoods of two origins meet
noncomputable example := @TopologyByExample.LineWithOrigins.inter_nonempty_of_mem_nhds
assert_standard_axioms TopologyByExample.LineWithOrigins.inter_nonempty_of_mem_nhds
-- Result lines-with-origins/closure-contains-all-origins: The closure of a neighbourhood of an origin contains every origin
noncomputable example := @TopologyByExample.LineWithOrigins.origin_mem_closure
assert_standard_axioms TopologyByExample.LineWithOrigins.origin_mem_closure
-- Result lines-with-origins/regular-open-sets-contain-every-origin: A regular open set containing one origin contains them all
noncomputable example := @TopologyByExample.LineWithOrigins.origin_mem_of_isRegularOpen
assert_standard_axioms TopologyByExample.LineWithOrigins.origin_mem_of_isRegularOpen
-- Result lines-with-origins/locally-homeomorphic-to-the-line: Locally homeomorphic to the real line
noncomputable example := @TopologyByExample.LineWithOrigins.exists_isOpen_homeomorph_real
assert_standard_axioms TopologyByExample.LineWithOrigins.exists_isOpen_homeomorph_real
-- Result lines-with-origins/compact-sets-contain-finitely-many-origins: A compact set contains only finitely many origins
noncomputable example := @TopologyByExample.LineWithOrigins.finite_setOf_origin_mem
assert_standard_axioms TopologyByExample.LineWithOrigins.finite_setOf_origin_mem
-- Result lines-with-origins/origins-closed-discrete: The origins form a closed set without accumulation points
noncomputable example := @TopologyByExample.LineWithOrigins.isClosed_range_origin_and_not_accPt
assert_standard_axioms TopologyByExample.LineWithOrigins.isClosed_range_origin_and_not_accPt
-- Result lines-with-origins/removing-all-but-one-origin: Removing all origins but one leaves the real line
noncomputable example := @TopologyByExample.LineWithOrigins.isOpen_and_nonempty_homeomorph_real
assert_standard_axioms TopologyByExample.LineWithOrigins.isOpen_and_nonempty_homeomorph_real
-- altered-long-ray
noncomputable example : TopologicalSpace TopologyByExample.AlteredLongRay := inferInstance
-- altered-long-ray: baire = true
public theorem certd6e0cdf0a780d642 : BaireSpace TopologyByExample.AlteredLongRay :=
    TopologyByExample.AlteredLongRay.baireSpace
-- altered-long-ray: cardinality-c = true
public theorem cert316bbf6ddea738d1 : Cardinal.mk TopologyByExample.AlteredLongRay = Cardinal.continuum :=
    TopologyByExample.LongSpaceCardinalities.alteredLongRay
-- altered-long-ray: connected = true
public theorem cert19be489deabaf508 : PreconnectedSpace TopologyByExample.AlteredLongRay :=
    TopologyByExample.AlteredLongRay.preconnectedSpace
-- altered-long-ray: countable-chain-condition = false
public theorem cert164746d7a6b5a90a : ¬(∀ S : Set (Set TopologyByExample.AlteredLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.AlteredLongRay.not_countableChainCondition
-- altered-long-ray: countable-tightness = false
public theorem cert34451ef1542ace53 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.AlteredLongRay) :=
    TopologyByExample.AlteredLongRay.not_tight
-- altered-long-ray: cut-point-space = false
public theorem certc196a2833e955835 : ¬(TopologyByExample.CutPointSpace TopologyByExample.AlteredLongRay) :=
    TopologyByExample.CutMore.alteredEnd
-- altered-long-ray: functionally-hausdorff = true
public theorem certf75b04ad4459c026 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.AlteredLongRay :=
    TopologyByExample.AlteredLongRay.functionallyHausdorffSpace
-- altered-long-ray: has-countable-dispersion-set = false
public theorem cert6bdb88ae53651798 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.AlteredLongRay) :=
    TopologyByExample.TailCleanupMainClosures.alteredLongRay_not_hasCountableDispersionSet
-- altered-long-ray: has-cut-point = true
public theorem cert77a3b7e3f1160377 : TopologyByExample.HasCutPoint TopologyByExample.AlteredLongRay :=
    TopologyByExample.CutMore.altered
-- altered-long-ray: locally-connected = false
public theorem certba41b4d0e9f01280 : ¬(LocallyConnectedSpace TopologyByExample.AlteredLongRay) :=
    TopologyByExample.AlteredLongRay.not_locallyConnectedSpace
-- altered-long-ray: locally-orderable = true
public theorem certf530062f853f8e14 : TopologyByExample.LocallyOrderableSpace TopologyByExample.AlteredLongRay :=
    TopologyByExample.LocalMore.altered
-- altered-long-ray: path-connected = false
public theorem certfaa33f665532e183 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AlteredLongRay) :=
    TopologyByExample.AlteredLongRay.not_pathPreconnectedSpace
-- altered-long-ray: semiregular = false
public theorem certd2df97c08a6b0d77 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.AlteredLongRay) :=
    TopologyByExample.AlteredLongRay.not_semiregularSpace
-- altered-long-ray: sequentially-compact = true
public theorem certfe653b2e913b0fb2 : SeqCompactSpace TopologyByExample.AlteredLongRay :=
    TopologyByExample.AlteredLongRay.seqCompactSpace
-- altered-long-ray: totally-path-disconnected = false
public theorem cert506dac3b2b2b32cb : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlteredLongRay) :=
    TopologyByExample.AlteredLongRay.not_totallyPathDisconnectedSpace
-- altered-long-ray: weakly-lindelof = true
public theorem certfdb51bdecd42b879 : TopologyByExample.WeaklyLindelofSpace TopologyByExample.AlteredLongRay :=
    TopologyByExample.AlteredLongRay.weaklyLindelof
-- altered-long-ray: weight-at-most-c = true
public theorem certad7a137faa8d408f : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlteredLongRay :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_alteredLongRay.trans Cardinal.aleph_one_le_continuum)
-- altered-long-ray: countable-pi-character = false
public theorem cert8cff6c5615df318b : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.AlteredLongRay) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_alteredLongRay))
-- altered-long-ray: gdelta-points = false
public theorem cert678bfec73acb433f : ¬(∀ x : TopologyByExample.AlteredLongRay, IsGδ ({x} : Set TopologyByExample.AlteredLongRay)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.pseudocharacter_alteredLongRay)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- Result altered-long-ray/not-regular-at-infinity: Not regular at the added point
noncomputable example := @TopologyByExample.AlteredLongRay.not_regular_at_infty
assert_standard_axioms TopologyByExample.AlteredLongRay.not_regular_at_infty
-- Condition nonempty of altered-long-ray
public theorem cert91a9f235381fe7e0 : Nonempty TopologyByExample.AlteredLongRay :=
    inferInstance
-- beta-n-with-open-point-over-two-ultrafilters
noncomputable example : TopologicalSpace TopologyByExample.BetaNWithOpenPoint := inferInstance
-- beta-n-with-open-point-over-two-ultrafilters: compact = true
public theorem certf71bf36828128428 : CompactSpace TopologyByExample.BetaNWithOpenPoint :=
    TopologyByExample.BetaNWithOpenPoint.compactSpace
-- beta-n-with-open-point-over-two-ultrafilters: f-space = true
public theorem certa1333b84779551e3 : TopologyByExample.FSpace TopologyByExample.BetaNWithOpenPoint :=
    TopologyByExample.BetaNWithOpenPoint.fSpace
-- beta-n-with-open-point-over-two-ultrafilters: t0 = true
public theorem certc8489c80efb6d7ab : T0Space TopologyByExample.BetaNWithOpenPoint :=
    TopologyByExample.BetaNWithOpenPoint.t0Space
-- beta-n-with-open-point-over-two-ultrafilters: t1 = false
public theorem certcba0c8db2823cd26 : ¬(T1Space TopologyByExample.BetaNWithOpenPoint) :=
    TopologyByExample.BetaNWithOpenPoint.not_t1Space
-- beta-n-with-open-point-over-two-ultrafilters: zero-set-f-space = false
public theorem certd631c328960bb515 : ¬(TopologyByExample.ZeroSetFSpace TopologyByExample.BetaNWithOpenPoint) :=
    TopologyByExample.BetaNWithOpenPoint.not_zeroSetFSpace
-- beta-n-with-open-point-over-two-ultrafilters: countable-spread = false
public theorem certbbec649490e380d4 : ¬(TopologyByExample.CountableSpread TopologyByExample.BetaNWithOpenPoint) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.betaOpen_spread))
-- beta-n-with-open-point-over-two-ultrafilters: countable-tightness = false
public theorem cert7336e0001ec431ea : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNWithOpenPoint) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.betaOpen_tightness))
-- beta-n-with-open-point-over-two-ultrafilters: countable-pi-weight = true
public theorem cert613e84dda4f06d04 : TopologyByExample.CountablePiWeight TopologyByExample.BetaNWithOpenPoint :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.betaOpen_piWeight (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- beta-n-with-open-point-over-two-ultrafilters: cardinality-2-to-c = true
public theorem cert2dcea089a2f4b63e : Cardinal.mk TopologyByExample.BetaNWithOpenPoint = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.betaOpen_size
-- beta-n-with-open-point-over-two-ultrafilters: weight-at-most-c = true
public theorem cert8bb5f9b4371bce2d : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNWithOpenPoint :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.betaOpen_weight)
-- Condition nonempty of beta-n-with-open-point-over-two-ultrafilters
public theorem cert3602102def53a203 : Nonempty TopologyByExample.BetaNWithOpenPoint :=
    inferInstance
-- Condition nontrivial of beta-n-with-open-point-over-two-ultrafilters
public theorem certd9869c45b90070a1 : Nontrivial TopologyByExample.BetaNWithOpenPoint :=
    inferInstance
-- branching-chains-scott
noncomputable example : TopologicalSpace TopologyByExample.BranchingChains.Point := inferInstance
-- branching-chains-scott: baire = false
public theorem cert35a6bb839d4a26a8 : ¬(BaireSpace TopologyByExample.BranchingChains.Point) :=
    TopologyByExample.BranchingChains.not_baire
-- branching-chains-scott: coherent = true
public theorem cert9133a3b251391804 : TopologyByExample.CoherentSpace TopologyByExample.BranchingChains.Point :=
    inferInstance
-- branching-chains-scott: compact = false
public theorem cert2a82fded5201715a : ¬(CompactSpace TopologyByExample.BranchingChains.Point) :=
    TopologyByExample.BranchingChains.not_compact
-- branching-chains-scott: core-compact = false
public theorem certbfbdb9c32aa395ea : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.BranchingChains.Point) :=
    TopologyByExample.BranchingChains.not_coreCompact
-- branching-chains-scott: countable = true
public theorem certa06309042830579c : Countable TopologyByExample.BranchingChains.Point :=
    inferInstance
-- branching-chains-scott: countably-metacompact = true
public theorem cert667ee519e0302cea : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BranchingChains.Point :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_countablyMetacompactSpace
-- branching-chains-scott: countably-paracompact = false
public theorem cert2c3ddab644a9f5e4 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.BranchingChains.Point) :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_not_countablyParacompactSpace
-- branching-chains-scott: frechet-urysohn = false
public theorem cert5aed1e801ecfd086 : ¬(FrechetUrysohnSpace TopologyByExample.BranchingChains.Point) :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_not_frechetUrysohnSpace
-- branching-chains-scott: limit-point-compact = false
public theorem certc0ef868c800b77c3 : ¬(∀ s : Set TopologyByExample.BranchingChains.Point, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_not_limitPointCompact
-- branching-chains-scott: locally-path-connected = true
public theorem cert2021db0011a1b325 : LocallyPathConnectedSpace TopologyByExample.BranchingChains.Point :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_locallyPathConnectedSpace
-- branching-chains-scott: paracompact = false
public theorem cert437856a42915a433 : ¬(ParacompactSpace TopologyByExample.BranchingChains.Point) :=
    TopologyByExample.BranchingChains.not_paracompactSpace
-- branching-chains-scott: path-connected = true
public theorem cert934b2facb4e20bf3 : TopologyByExample.PathPreconnectedSpace TopologyByExample.BranchingChains.Point :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_pathPreconnectedSpace
-- branching-chains-scott: scott = true
public theorem certd512eabd499313af : TopologyByExample.ScottTopologySpace TopologyByExample.BranchingChains.Point :=
    inferInstance
-- branching-chains-scott: second-category = false
public theorem cert61fe0479bad9812f : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BranchingChains.Point)) :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_not_secondCategory
-- branching-chains-scott: semiregular = false
public theorem cert59148a85f5599668 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.BranchingChains.Point) :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_not_semiregularSpace
-- branching-chains-scott: sober = true
public theorem certc3db340377fbf529 : TopologyByExample.SoberSpace TopologyByExample.BranchingChains.Point :=
    inferInstance
-- branching-chains-scott: weakly-locally-compact = false
public theorem cert495870491ad24f53 : ¬(WeaklyLocallyCompactSpace TopologyByExample.BranchingChains.Point) :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_not_weaklyLocallyCompactSpace
-- Result branching-chains-scott/separating-tips: Separating the tips
noncomputable example := @TopologyByExample.BranchingChains.separate_tips
assert_standard_axioms TopologyByExample.BranchingChains.separate_tips
-- Condition nonempty of branching-chains-scott
public theorem certef7f2c8ccbc9d649 : Nonempty TopologyByExample.BranchingChains.Point :=
    inferInstance
-- Condition nontrivial of branching-chains-scott
public theorem certb3ec03c5b849945b : Nontrivial TopologyByExample.BranchingChains.Point :=
    inferInstance
-- bridge-tree-balogh
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.BaloghOnly := inferInstance
-- bridge-tree-balogh: biconnected = true
public theorem certf035768858e7b49a : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.BaloghOnly :=
    TopologyByExample.BridgeProfiles.BaloghOnly.biconnectedSpace
-- bridge-tree-balogh: cardinality-c = true
public theorem cert1b623fc071698b05 : Cardinal.mk TopologyByExample.BridgeProfiles.BaloghOnly = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.BaloghOnly.treeCard
-- bridge-tree-balogh: closed-discrete-continuum = true
public theorem cert0a2b73f0ea2aebc5 : ∃ s : Set TopologyByExample.BridgeProfiles.BaloghOnly, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-balogh: completely-normal = true
public theorem cert3123bf415561c233 : CompletelyNormalSpace TopologyByExample.BridgeProfiles.BaloghOnly :=
    TopologyByExample.BridgeProfiles.BaloghOnly.completelyNormalSpace
-- bridge-tree-balogh: countable-chain-condition = false
public theorem certc0bc08c9bb396ddd : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.BaloghOnly), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-balogh: countably-metacompact = false
public theorem certc74c53be2c1d6047 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
    TopologyByExample.BridgeProfiles.BaloghOnly.not_countablyMetacompactSpace
-- bridge-tree-balogh: has-countable-dispersion-set = true
public theorem cert320dbaf67d1c9f4d : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.BaloghOnly :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-balogh: has-dispersion-point = false
public theorem cert167bdef6012fea85 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.BaloghOnly) :=
    TopologyByExample.BridgeProfiles.BaloghOnly.not_hasDispersionPoint
-- bridge-tree-balogh: has-nontrivial-convergent-sequence = true
public theorem certd96a94c2d97ee901 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.BaloghOnly :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-balogh: homeomorphism-fixed-point-property = true
public theorem cert844a9d0354ac2dca : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.BaloghOnly :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-balogh: radial = false
public theorem certa515607ae4362531 : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-balogh: second-category = false
public theorem cert241795b7c85d9d50 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.BaloghOnly)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-balogh: sequential = false
public theorem certb9d75dad17870425 : ¬(SequentialSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
    TopologyByExample.BiconnectedBridgeTree.not_sequential
-- bridge-tree-balogh: sequentially-discrete = false
public theorem certd78e400826a2bcca : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
    TopologyByExample.BridgeProfiles.BaloghOnly.not_sequentiallyDiscreteSpace
-- bridge-tree-balogh: t2 = true
public theorem certb2e0874c9b00da88 : T2Space TopologyByExample.BridgeProfiles.BaloghOnly :=
    TopologyByExample.BridgeProfiles.BaloghOnly.t2Space
-- Condition nonempty of bridge-tree-balogh
public theorem certe75efd2d0194b147 : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly :=
    inferInstance
-- Condition nontrivial of bridge-tree-balogh
public theorem cert23f290699ebaf79d : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly :=
    inferInstance
-- bridge-tree-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.Corkscrew := inferInstance
-- bridge-tree-corkscrew: baire = false
public theorem certc4695ebb7f91f099 : ¬(BaireSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_baireSpace
-- bridge-tree-corkscrew: biconnected = true
public theorem certff12c989146a6cec : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.Corkscrew :=
    TopologyByExample.BridgeProfiles.Corkscrew.biconnectedSpace
-- bridge-tree-corkscrew: cardinality-c = true
public theorem certae461e1e6926418f : Cardinal.mk TopologyByExample.BridgeProfiles.Corkscrew = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.Corkscrew.treeCard
-- bridge-tree-corkscrew: closed-discrete-continuum = true
public theorem cert27b23628e79170a5 : ∃ s : Set TopologyByExample.BridgeProfiles.Corkscrew, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-corkscrew: countable-chain-condition = false
public theorem cert8bcbadfe6f05e236 : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.Corkscrew), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-corkscrew: countable-tightness = false
public theorem certc64e1ae8b8c102f2 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_tightness
-- bridge-tree-corkscrew: countably-metacompact = true
public theorem cert749e2159638e13d7 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.Corkscrew :=
    TopologyByExample.BridgeProfiles.Corkscrew.countablyMetacompactSpace
-- bridge-tree-corkscrew: countably-paracompact = false
public theorem cert74c2a9c17a837e6a : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_countablyParacompactSpace
-- bridge-tree-corkscrew: first-countable = false
public theorem cert1bff559bb7423e5d : ¬(FirstCountableTopology TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_firstCountableTopology
-- bridge-tree-corkscrew: functionally-hausdorff = false
public theorem certa7f77093ca3f03d7 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_functionallyHausdorffSpace
-- bridge-tree-corkscrew: has-countable-dispersion-set = true
public theorem certbda5b520c4993bda : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.Corkscrew :=
    TopologyByExample.BridgeProfiles.Corkscrew.dispersion
-- bridge-tree-corkscrew: has-dispersion-point = false
public theorem cert7fc3e8f28d2809e3 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_hasDispersionPoint
-- bridge-tree-corkscrew: has-nontrivial-convergent-sequence = true
public theorem cert1973221620fad211 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.Corkscrew :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-corkscrew: homeomorphism-fixed-point-property = true
public theorem cert00e80db510414397 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.Corkscrew :=
    TopologyByExample.BridgeProfiles.Corkscrew.homeomorphismFixedPointProperty
-- bridge-tree-corkscrew: homogeneous = false
public theorem cert43f2d0f2270cb9ea : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_homogeneousSpace
-- bridge-tree-corkscrew: metacompact = false
public theorem cert5ba7e1e9af7f25a7 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_metacompactSpace
-- bridge-tree-corkscrew: pseudocompact = false
public theorem cert4c185ecd888e1bf5 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_pseudocompactSpace
-- bridge-tree-corkscrew: radial = false
public theorem certb2f020d1080e3f31 : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-corkscrew: regular = true
public theorem cert1c9c37c08a84f9f2 : RegularSpace TopologyByExample.BridgeProfiles.Corkscrew :=
    TopologyByExample.BridgeProfiles.Corkscrew.regularSpace
-- bridge-tree-corkscrew: second-category = false
public theorem cert470d5c47eb0e7e55 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.Corkscrew)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-corkscrew: separable = false
public theorem certd8aa1d8a111abe75 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_separableSpace
-- bridge-tree-corkscrew: sequentially-discrete = false
public theorem cert799fcea65dc5cc2d : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_sequentiallyDiscreteSpace
-- bridge-tree-corkscrew: strongly-connected = false
public theorem cert8ebc705cf539b1c6 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_stronglyConnectedSpace
-- bridge-tree-corkscrew: t2 = true
public theorem cert8aecc70a469758f6 : T2Space TopologyByExample.BridgeProfiles.Corkscrew :=
    TopologyByExample.BridgeProfiles.Corkscrew.t2Space
-- Condition nonempty of bridge-tree-corkscrew
public theorem cert7e2a1a2c1e8e8020 : Nonempty TopologyByExample.BridgeProfiles.Corkscrew :=
    inferInstance
-- Condition nontrivial of bridge-tree-corkscrew
public theorem certf4256312d9e2f3e1 : Nontrivial TopologyByExample.BridgeProfiles.Corkscrew :=
    inferInstance
-- circle-cross-real-projective-plane-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WTubeP := inferInstance
-- circle-cross-real-projective-plane-oscillating-wedge: abelian-fundamental-group = true
public theorem cert84a74393210ea29c : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTubeP :=
    TopologyByExample.Wild.WTubeP.abelian
-- circle-cross-real-projective-plane-oscillating-wedge: aspherical = false
public theorem cert35748a0d0934bd45 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTubeP) :=
    TopologyByExample.Wild.WTubeP.asph
-- circle-cross-real-projective-plane-oscillating-wedge: compact = true
public theorem cert0971e15eea25988f : CompactSpace TopologyByExample.Wild.WTubeP :=
    TopologyByExample.Wild.WTubeP.compact
-- circle-cross-real-projective-plane-oscillating-wedge: connected = true
public theorem cert1a0cf5b1de5bc801 : PreconnectedSpace TopologyByExample.Wild.WTubeP :=
    TopologyByExample.Wild.WTubeP.connected
-- circle-cross-real-projective-plane-oscillating-wedge: cw-complex = true
public theorem cert9e52036744e7b78e : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTubeP :=
    TopologyByExample.Wild.WTubeP.cw
-- circle-cross-real-projective-plane-oscillating-wedge: euler-characteristic-zero = true
public theorem cert1ad4ed2c53663dfb : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTubeP :=
    TopologyByExample.Wild.WTubeP.euler
-- circle-cross-real-projective-plane-oscillating-wedge: finite-fundamental-group = false
public theorem certb6688ba33cf0d9c3 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTubeP) :=
    TopologyByExample.Wild.WTubeP.finite
-- circle-cross-real-projective-plane-oscillating-wedge: finitely-many-orbits = false
public theorem cert4c0d260649a2b3eb : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTubeP) :=
    TopologyByExample.Wild.WTubeP.orbits
-- circle-cross-real-projective-plane-oscillating-wedge: fixed-point-property = false
public theorem cert1a99ee3403bc02b0 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTubeP) :=
    TopologyByExample.Wild.WTubeP.fpp
-- circle-cross-real-projective-plane-oscillating-wedge: h-space = false
public theorem cert4602888af6efb650 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTubeP) :=
    TopologyByExample.Wild.WTubeP.hspace
-- circle-cross-real-projective-plane-oscillating-wedge: homeomorphism-fixed-point-property = true
public theorem certb2fa4dedb2c8b3dc : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTubeP :=
    TopologyByExample.Wild.WTubeP.hfpp
-- circle-cross-real-projective-plane-oscillating-wedge: torsion-free-fundamental-group = false
public theorem certc7a000b4d4839a2b : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTubeP) :=
    TopologyByExample.Wild.WTubeP.torsion
-- Condition nonempty of circle-cross-real-projective-plane-oscillating-wedge
public theorem certbca4ea0ede129329 : Nonempty TopologyByExample.Wild.WTubeP :=
    inferInstance
-- circle-cross-rp3
noncomputable example : TopologicalSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) := inferInstance
-- circle-cross-rp3: euler-characteristic-zero = true
public theorem certf6862f2c59c104e6 : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.circleCrossRP3_eulerCharacteristicZero
-- circle-cross-rp3: rationally-acyclic = false
public theorem certbc294c7107e72c2f : ¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
    TopologyByExample.circleCrossRP3_not_rationallyAcyclic
-- circle-cross-rp3-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WTubeP3 := inferInstance
-- circle-cross-rp3-oscillating-wedge: aspherical = false
public theorem cert3cfe5ea90610b11c : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTubeP3) :=
    TopologyByExample.Wild.WTubeP3.asph
-- circle-cross-rp3-oscillating-wedge: compact = true
public theorem cert7c44f3acea52a0b6 : CompactSpace TopologyByExample.Wild.WTubeP3 :=
    TopologyByExample.Wild.WTubeP3.compact
-- circle-cross-rp3-oscillating-wedge: connected = true
public theorem certbe525391c0239cd6 : PreconnectedSpace TopologyByExample.Wild.WTubeP3 :=
    TopologyByExample.Wild.WTubeP3.connected
-- circle-cross-rp3-oscillating-wedge: cw-complex = true
public theorem certca1d997bb3ac2b7b : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTubeP3 :=
    TopologyByExample.Wild.WTubeP3.cw
-- circle-cross-rp3-oscillating-wedge: euler-characteristic-zero = true
public theorem cert68447143a5b8f449 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTubeP3 :=
    TopologyByExample.Wild.WTubeP3.euler
-- circle-cross-rp3-oscillating-wedge: finite-fundamental-group = false
public theorem certb96ee8c1e821e85f : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTubeP3) :=
    TopologyByExample.Wild.WTubeP3.finite
-- circle-cross-rp3-oscillating-wedge: finitely-many-orbits = false
public theorem certeb74faed17dce1a9 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTubeP3) :=
    TopologyByExample.Wild.WTubeP3.orbits
-- circle-cross-rp3-oscillating-wedge: fixed-point-property = false
public theorem cert6ecda5b2b2e76983 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTubeP3) :=
    TopologyByExample.Wild.WTubeP3.fpp
-- circle-cross-rp3-oscillating-wedge: h-space = true
public theorem certca220356a1efb967 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTubeP3 :=
    TopologyByExample.Wild.WTubeP3.hspace
-- circle-cross-rp3-oscillating-wedge: homeomorphism-fixed-point-property = true
public theorem cert58511ad845e9325d : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTubeP3 :=
    TopologyByExample.Wild.WTubeP3.hfpp
-- circle-cross-rp3-oscillating-wedge: torsion-free-fundamental-group = false
public theorem cert376fce41d13f94f0 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTubeP3) :=
    TopologyByExample.Wild.WTubeP3.torsion
-- Condition nonempty of circle-cross-rp3-oscillating-wedge
public theorem cert316c01efee9e49eb : Nonempty TopologyByExample.Wild.WTubeP3 :=
    inferInstance
-- circle-cross-sphere-stick
noncomputable example : TopologicalSpace TopologyByExample.CircleSphereStick := inferInstance
-- circle-cross-sphere-stick: abelian-fundamental-group = true
public theorem cert0c0c635f04cb226e : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.abelian
-- circle-cross-sphere-stick: aspherical = false
public theorem cert729546906ee187cd : ¬(TopologyByExample.AsphericalSpace TopologyByExample.CircleSphereStick) :=
    TopologyByExample.CircleSphereStick.notAspherical
-- circle-cross-sphere-stick: compact = true
public theorem cert276b38abcdf9f5cb : CompactSpace TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.compact
-- circle-cross-sphere-stick: connected = true
public theorem cert75f886cff328dec7 : PreconnectedSpace TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.connected
-- circle-cross-sphere-stick: cw-complex = true
public theorem cert7067f0a6e697bb0d : TopologyByExample.CWComplexSpace TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.cw
-- circle-cross-sphere-stick: dim-at-most-one = false
public theorem cert72db50d3f981951c : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CircleSphereStick) :=
    TopologyByExample.CircleSphereStick.dimension
-- circle-cross-sphere-stick: euler-characteristic-zero = true
public theorem certb9592bd3a07df782 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.euler
-- circle-cross-sphere-stick: finite-fundamental-group = false
public theorem cert7ee0766dbc458f08 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CircleSphereStick) :=
    TopologyByExample.CircleSphereStick.infiniteGroup
-- circle-cross-sphere-stick: finitely-many-orbits = true
public theorem cert01edf0f30a38ca3e : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.finitelyManyOrbits
-- circle-cross-sphere-stick: fixed-point-property = false
public theorem certabdd40adf1108b94 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleSphereStick) :=
    TopologyByExample.CircleSphereStick.noFpp
-- circle-cross-sphere-stick: h-space = false
public theorem cert63d6b12d021c5d31 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CircleSphereStick) :=
    TopologyByExample.CircleSphereStick.noHSpace
-- circle-cross-sphere-stick: homeomorphism-fixed-point-property = true
public theorem cert9b7480e45cf98dd0 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.hfpp
-- circle-cross-sphere-stick: homogeneous = false
public theorem cert179f81f55f89a412 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CircleSphereStick) :=
    TopologyByExample.CircleSphereStick.nonhomogeneous
-- circle-cross-sphere-stick: torsion-free-fundamental-group = true
public theorem certfc8c5419c8dd7808 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.torsionFreeGroup
-- circle-cross-sphere-stick: torsion-free-homology = true
public theorem cert00b647527614afda : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.torsionFree
-- Condition nonempty of circle-cross-sphere-stick
public theorem certacdea8323c18c263 : Nonempty TopologyByExample.CircleSphereStick :=
    inferInstance
-- closure-fourteen-set-example
noncomputable example : TopologicalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := inferInstance
-- closure-fourteen-set-example: cardinality-c = true
public theorem certe8e7683383fbd179 : Cardinal.mk TopologyByExample.ClosureComplementSubsets.ClosureSpace = Cardinal.continuum :=
    TopologyByExample.ClosureComplementSubsets.cardinality_closure
-- closure-fourteen-set-example: compact = true
public theorem cert4cf5648fd1401a6b : CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
    TopologyByExample.ClosureComplementSubsets.compact_closure
-- closure-fourteen-set-example: connected = false
public theorem cert283d2d21df612719 : ¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_preconnected_closure
-- closure-fourteen-set-example: finitely-many-orbits = true
public theorem certd782850a4f49dc2a : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
    TopologyByExample.HomeoGroups.closureFourteen_finitelyManyOrbits
-- closure-fourteen-set-example: has-isolated-point = true
public theorem certa95dec85afe1146d : TopologyByExample.HasIsolatedPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
    TopologyByExample.PolishSpaces.closureFourteenSet_hasIsolatedPoint
-- closure-fourteen-set-example: linearly-orderable = true
public theorem cert22b8ccd278231468 : ∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder :=
    TopologyByExample.CompactHausdorff.closureFourteenSetExample_linearlyOrderable
-- closure-fourteen-set-example: locally-connected = false
public theorem cert521ea0b89d59d4d8 : ¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_locallyConnected_closure
-- closure-fourteen-set-example: metrizable = true
public theorem cert1a4b7729e9e5defb : TopologicalSpace.MetrizableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
    TopologyByExample.ClosureComplementSubsets.metrizable_closure
-- closure-fourteen-set-example: totally-path-disconnected = false
public theorem certb70d17bc86a01b4d : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_totallyPathDisconnected_closure
-- Condition nonempty of closure-fourteen-set-example
public theorem cert4bfbc6eb488b4f38 : Nonempty TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
    TopologyByExample.ClosureComplementSubsets.nonempty_closure
-- collapsed-bernstein-set
noncomputable example : TopologicalSpace TopologyByExample.CollapsedBernstein.Space := inferInstance
-- collapsed-bernstein-set: compact = false
public theorem cert1cf5c0a14adee195 : ¬(CompactSpace TopologyByExample.CollapsedBernstein.Space) :=
    TopologyByExample.CollapsedBernstein.not_compactSpace
-- collapsed-bernstein-set: connected = true
public theorem certfb037ecaa973f100 : PreconnectedSpace TopologyByExample.CollapsedBernstein.Space :=
    inferInstance
-- collapsed-bernstein-set: first-countable = false
public theorem certebf59fef18fd23a2 : ¬(FirstCountableTopology TopologyByExample.CollapsedBernstein.Space) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedBernstein.not_firstCountableTopology
-- collapsed-bernstein-set: frechet-urysohn = true
public theorem cert6eea8b1755356d5c : FrechetUrysohnSpace TopologyByExample.CollapsedBernstein.Space :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedBernstein.frechetUrysohnSpace
-- collapsed-bernstein-set: has-countable-dispersion-set = false
public theorem cert98380c0dfa97d880 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CollapsedBernstein.Space) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedBernstein.not_hasCountableDispersionSet
-- collapsed-bernstein-set: lindelof = true
public theorem cert55e0728cfa46489b : LindelofSpace TopologyByExample.CollapsedBernstein.Space :=
    TopologyByExample.CollapsedBernstein.lindelofSpace
-- collapsed-bernstein-set: locally-connected = true
public theorem cert681d6b4cd94991df : LocallyConnectedSpace TopologyByExample.CollapsedBernstein.Space :=
    inferInstance
-- collapsed-bernstein-set: metrizable = false
public theorem cert8267eee82db3fd4a : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CollapsedBernstein.Space) :=
    TopologyByExample.CollapsedBernstein.not_metrizableSpace
-- collapsed-bernstein-set: perfectly-normal = true
public theorem certac0691f8c14d005d : PerfectlyNormalSpace TopologyByExample.CollapsedBernstein.Space :=
    inferInstance
-- collapsed-bernstein-set: second-category = false
public theorem certf5693751b60c62ff : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CollapsedBernstein.Space)) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedBernstein.not_secondCategory
-- collapsed-bernstein-set: separable = true
public theorem cert3dd7de6fbdc49724 : TopologicalSpace.SeparableSpace TopologyByExample.CollapsedBernstein.Space :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedBernstein.separableSpace
-- collapsed-bernstein-set: sigma-compact = false
public theorem certbcf3143495af4667 : ¬(SigmaCompactSpace TopologyByExample.CollapsedBernstein.Space) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedBernstein.not_sigmaCompactSpace
-- collapsed-bernstein-set: t1 = true
public theorem cert72d1eb18b05b44ba : T1Space TopologyByExample.CollapsedBernstein.Space :=
    inferInstance
-- collapsed-bernstein-set: totally-path-disconnected = true
public theorem cert333030cfbb5e96fd : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CollapsedBernstein.Space :=
    inferInstance
-- Condition nonempty of collapsed-bernstein-set
public theorem cert2990aa4dfd1824bf : Nonempty TopologyByExample.CollapsedBernstein.Space :=
    inferInstance
-- compact-t1-homogeneous-non-bihomogeneous-int
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt := inferInstance
-- compact-t1-homogeneous-non-bihomogeneous-int: biconnected = false
public theorem cert6d7050c015f5aab8 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt) :=
    TopologyByExample.OpenProblemSpacesMainClosures.compactT1Homogeneous_not_biconnected
-- compact-t1-homogeneous-non-bihomogeneous-int: bihomogeneous = false
public theorem cert6482bedecd66b095 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt) :=
    TopologyByExample.OpenProblemFrontierSpaces.compactT1HomogeneousNonBihomogeneousInt_not_bihomogeneous
-- compact-t1-homogeneous-non-bihomogeneous-int: coherent = true
public theorem certad9dde08168f0122 : TopologyByExample.CoherentSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    TopologyByExample.OpenProblemSpacesMainClosures.compactT1Homogeneous_coherent
-- compact-t1-homogeneous-non-bihomogeneous-int: compact = true
public theorem cert1361d3cec5f0499b : CompactSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    inferInstance
-- compact-t1-homogeneous-non-bihomogeneous-int: countable = true
public theorem cert6df90dc7a6e5f8d3 : Countable TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    TopologyByExample.OpenProblems.Solutions.TbeOp4927.countable
-- compact-t1-homogeneous-non-bihomogeneous-int: finite = false
public theorem certc1d70b46a370b532 : ¬(Finite TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt) :=
    TopologyByExample.OpenProblems.Solutions.TbeOp4927.not_finite
-- compact-t1-homogeneous-non-bihomogeneous-int: homogeneous = true
public theorem cert4d11811e883f06b4 : TopologyByExample.HomogeneousSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    inferInstance
-- compact-t1-homogeneous-non-bihomogeneous-int: hyperconnected = true
public theorem certd8c4c0f6d740f725 : PreirreducibleSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    TopologyByExample.OpenProblems.Solutions.TbeOp4927.preirreducibleSpace
-- compact-t1-homogeneous-non-bihomogeneous-int: locally-compact = true
public theorem cert09183126a7e388d4 : LocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    TopologyByExample.OpenProblemSpacesMainClosures.compactT1Homogeneous_locallyCompact
-- compact-t1-homogeneous-non-bihomogeneous-int: noetherian = true
public theorem certf600dad4d2a42cd5 : TopologicalSpace.NoetherianSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    TopologyByExample.NoetherianValues.integers
-- compact-t1-homogeneous-non-bihomogeneous-int: second-countable = true
public theorem certbd96755b4a83b2e5 : SecondCountableTopology TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    TopologyByExample.OpenProblemSpacesMainClosures.compactT1Homogeneous_secondCountable
-- compact-t1-homogeneous-non-bihomogeneous-int: t1 = true
public theorem cert2d160b8371483438 : T1Space TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    inferInstance
-- Condition nonempty of compact-t1-homogeneous-non-bihomogeneous-int
public theorem cert5ba19a3cab46239b : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4927.pt 0⟩
-- connected-fedorchuk-compactum
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) := inferInstance
-- connected-fedorchuk-compactum: cardinality-at-most-c = false
public theorem cert2e91554e3d66623b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.ConnectedFedorchuk.not_cardinalityAtMostContinuum
-- connected-fedorchuk-compactum: compact = true
public theorem cert6da2545030d2e16e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchuk.compactSpace
-- connected-fedorchuk-compactum: completely-normal = true
public theorem cert336a1d5bf53191c1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchuk.completelyNormalSpace
-- connected-fedorchuk-compactum: connected = true
public theorem cert641e93a2afe76f76 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchuk.preconnectedSpace
-- connected-fedorchuk-compactum: has-nontrivial-convergent-sequence = false
public theorem cert1dfc34c6587055f0 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchuk.not_hasNontrivialConvergentSequence
-- connected-fedorchuk-compactum: hereditarily-separable = true
public theorem cert65fe1b90e471b669 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchuk.hereditarilySeparableSpace
-- connected-fedorchuk-compactum: t2 = true
public theorem certaf04a7015cc683ae (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchuk.t2Space
-- connected-fedorchuk-compactum: weight-at-most-c = true
public theorem cert60c320d0b4f051f4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchuk.weightAtMostContinuum
-- connected-fedorchuk-compactum: zero-dimensional = false
public theorem cert3d41aefc66ca8992 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchuk.not_zeroDimensionalSpace
-- Condition nonempty of connected-fedorchuk-compactum
public theorem cert9a34547ba00c7cb2 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of connected-fedorchuk-compactum
public theorem certbe3246655e640d43 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) :=
    inferInstance
-- connected-fedorchuk-duplicate
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond) := inferInstance
-- connected-fedorchuk-duplicate: cardinality-at-most-c = false
public theorem cert6bfb591264f432fa (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.ConnectedFedorchukDuplicate.not_cardinalityAtMostContinuum
-- connected-fedorchuk-duplicate: compact = true
public theorem certaa34138328e4ff9a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukDuplicate.compactSpace
-- connected-fedorchuk-duplicate: completely-normal = true
public theorem cert39b4ada49c872ce1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukDuplicate.completelyNormalSpace
-- connected-fedorchuk-duplicate: connected = false
public theorem certe2e20e3982320927 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchukDuplicate.not_preconnectedSpace
-- connected-fedorchuk-duplicate: countable-chain-condition = false
public theorem certa18913da17ed936c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ConnectedFedorchukDuplicate.not_ccc
-- connected-fedorchuk-duplicate: countable-tightness = true
public theorem cert6472d61bf94696aa (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukDuplicate.countablyTightSpace
-- connected-fedorchuk-duplicate: has-nontrivial-convergent-sequence = false
public theorem cert0585615b556a7d12 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchukDuplicate.not_hasNontrivialConvergentSequence
-- connected-fedorchuk-duplicate: t2 = true
public theorem cert202dfd7bfb1d8f2c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukDuplicate.t2Space
-- connected-fedorchuk-duplicate: weight-at-most-c = false
public theorem cert94ac880b060b247b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchukDuplicate.not_weightAtMostContinuum
-- connected-fedorchuk-duplicate: zero-dimensional = false
public theorem cert5f8dddbc76a40606 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchukDuplicate.not_zeroDimensionalSpace
-- Condition nonempty of connected-fedorchuk-duplicate
public theorem certc8caf9974d4973ad (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of connected-fedorchuk-duplicate
public theorem cert2b861494271921f1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond) :=
    inferInstance
-- countable-metric-hedgehog
noncomputable example : TopologicalSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog := inferInstance
-- countable-metric-hedgehog: compact = false
public theorem cert21d52fe240ac5243 : ¬(CompactSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog) :=
    TopologyByExample.Spaces.CountableMetricHedgehog.not_compact
-- countable-metric-hedgehog: completely-metrizable = true
public theorem cert711efb8ff965b1a5 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog :=
    TopologyByExample.Spaces.CountableMetricHedgehog.isCompletelyMetrizableSpace
-- countable-metric-hedgehog: fixed-point-property = true
public theorem certb0ab21355c5a0795 : TopologyByExample.FixedPointProperty TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog :=
    TopologyByExample.Spaces.CountableMetricHedgehog.fpp
-- countable-metric-hedgehog: has-countable-dispersion-set = true
public theorem certb8bd5731827d4ffc : TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.countableMetricHedgehog_hasCountableDispersionSet
-- countable-metric-hedgehog: locally-connected = true
public theorem cert44353f488c8a47ee : LocallyConnectedSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog :=
    TopologyByExample.Spaces.CountableMetricHedgehog.locallyConnected
-- countable-metric-hedgehog: separable = true
public theorem certc5db154c73a2d73f : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog :=
    TopologyByExample.Spaces.CountableMetricHedgehog.separable
-- countable-metric-hedgehog: sigma-compact = true
public theorem cert925ec6fca58d58f9 : SigmaCompactSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog :=
    TopologyByExample.Spaces.CountableMetricHedgehog.sigmaCompactSpace
-- Condition nonempty of countable-metric-hedgehog
public theorem certc36af3359eb9be57 : Nonempty TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog :=
    by nonempty_of_literal (TopologyByExample.Spaces.CountableMetricHedgehog.not_compact)
-- countable-power-indiscrete-pair
noncomputable example : TopologicalSpace (ℕ → WithTopology Bool ⊤) := inferInstance
-- countable-power-indiscrete-pair: locally-arc-connected = true
public theorem cert09364940beb3061b : TopologyByExample.LocallyArcConnectedSpace (ℕ → WithTopology Bool ⊤) :=
    TopologyByExample.CorePowerTransfers.locallyArcConnectedSpace_pi_nat_indiscretePair
-- Condition nonempty of countable-power-indiscrete-pair
public theorem cert5c439c2660f720db : Nonempty (ℕ → WithTopology Bool ⊤) :=
    inferInstance
-- deleted-integer
noncomputable example : TopologicalSpace TopologyByExample.DeletedIntegerContinuum.Space := inferInstance
-- Result deleted-integer/deleted-integer-presentation: The deleted integer presentation
noncomputable example := @TopologyByExample.DeletedIntegerContinuum.presentationHomeomorph
assert_standard_axioms TopologyByExample.DeletedIntegerContinuum.presentationHomeomorph
-- discrete-naturals
noncomputable example : TopologicalSpace ℕ := inferInstance
-- member discrete-naturals of discrete-spaces: hypothesis countable, infinite; witness X := ℕ
noncomputable example : TopologicalSpace ℕ := inferInstance
noncomputable example : DiscreteTopology ℕ := inferInstance
example : Countable ℕ :=
    inferInstance
example : Infinite ℕ :=
    inferInstance
-- discrete-naturals: countable = true, from discrete-spaces/countable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    Countable X := by
  exact inferInstance
-- discrete-naturals: discrete = true, from discrete-spaces/discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    DiscreteTopology X := by
  exact inferInstance
-- discrete-naturals: finite = false, from discrete-spaces/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(Finite X) := by
  exact Infinite.not_finite
-- discrete-naturals: nonempty = true, from discrete-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    Nonempty X := by
  exact inferInstance
-- discrete-naturals: admits-topological-group-structure = true
public theorem cert96643d26d74b301d : TopologyByExample.AdmitsTopologicalGroupStructure ℕ :=
    TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
-- discrete-naturals: embeddable-in-real-line = true
public theorem cert78dae08f185ef0be : TopologyByExample.EmbeddableInRealLine ℕ :=
    TopologyByExample.PolishSpaces.nat_embeddableInRealLine
-- Result discrete-naturals/reciprocal-cauchy-sequence: An incomplete inherited metric on a discrete subspace
noncomputable example := @TopologyByExample.BookIllustrations.reciprocal_sequence
assert_standard_axioms TopologyByExample.BookIllustrations.reciprocal_sequence
-- Result discrete-naturals/reciprocal-metric: Complete and incomplete metrics with the same discrete topology
noncomputable example := @TopologyByExample.BookIllustrations.reciprocal_metric
assert_standard_axioms TopologyByExample.BookIllustrations.reciprocal_metric
-- discrete-naturals-times-opc-discrete-naturals
noncomputable example : TopologicalSpace (ℕ × OnePoint ℕ) := inferInstance
-- discrete-naturals-times-opc-discrete-naturals: compact-open-homeo-group = false
public theorem certb1aca15ed65759ca : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ)) :=
    TopologyByExample.OpenProblemSpaceProperties.nat_prod_onePointNat_not_compactOpenHomeoGroup
-- discrete-naturals-times-opc-discrete-naturals: finitely-many-orbits = true
public theorem certc7562417e6fc56ab : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ) :=
    TopologyByExample.SpaceProperties.NatProdOpcHomeo.finitelyManyOrbitsSpace
-- discrete-naturals-times-opc-discrete-naturals: open-orbits = false
public theorem certddbdca82b93b3cad : ¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ)) :=
    TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_openOrbitsSpace
-- discrete-naturals-times-opc-discrete-naturals: strongly-locally-homogeneous = false
public theorem cert8f381e5ae65cae22 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ)) :=
    TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_stronglyLocallyHomogeneousSpace
-- discrete-ordinal-limit-successors
noncomputable example : TopologicalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := inferInstance
-- member discrete-ordinal-limit-successors of discrete-spaces: hypothesis uncountable; witness X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
noncomputable example : TopologicalSpace TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := inferInstance
noncomputable example : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := inferInstance
example : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
-- discrete-ordinal-limit-successors: discrete = true, from discrete-spaces/discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    DiscreteTopology X := by
  exact inferInstance
-- discrete-ordinal-limit-successors: finite = false, from discrete-spaces/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Finite X) := by
  have h_infinite : Infinite X := inferInstance
  exact Infinite.not_finite
-- discrete-ordinal-limit-successors: nonempty = true, from discrete-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    Nonempty X := by
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- discrete-ordinal-limit-successors: countable = false, from discrete-spaces/uncountable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Countable X) := by
  exact not_countable
-- discrete-ordinal-limit-successors: cardinality-at-most-2-to-c = true
public theorem cert7ce444298fa6d076 : Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_atMost
-- discrete-ordinal-limit-successors: cardinality-at-most-c = true
public theorem cert8982b78264cac406 : Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_cardinal
-- Case 1 of discrete-ordinal-limit-successors/cardinality-c: ch → cardinality-c = true
public theorem cert68a291949443c255 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace = Cardinal.continuum) :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_continuum_of_ch
-- Case 2 of discrete-ordinal-limit-successors/cardinality-c: ~ch → cardinality-c = false
public theorem cert25136ab1f7f56fd5 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace = Cardinal.continuum)) :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_not_continuum_of_not_ch
-- Case 1 of discrete-ordinal-limit-successors/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certaed6d87507b4f966 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace < Cardinal.continuum)) :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_not_less_of_ch
-- Case 2 of discrete-ordinal-limit-successors/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certca9c22ab4321b24f : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace < Cardinal.continuum) :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_less_of_not_ch
-- discrete-ordinal-limit-successors: cardinality-aleph-one = true
public theorem cert8a76d275bebf996e : Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace = Cardinal.aleph 1 :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_cardinal
-- Result discrete-ordinal-limit-successors/cardinality: Cardinality of the ordinal subspace
noncomputable example := @TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_cardinal
assert_standard_axioms TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_cardinal
-- discrete-power-set-reals
noncomputable example : TopologicalSpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := inferInstance
-- member discrete-power-set-reals of discrete-spaces: hypothesis uncountable; witness X := TopologyByExample.DiscreteSourceCardinalities.PowerSetReals
noncomputable example : TopologicalSpace TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := inferInstance
noncomputable example : DiscreteTopology TopologyByExample.DiscreteSourceCardinalities.PowerSetReals := inferInstance
example : Uncountable TopologyByExample.DiscreteSourceCardinalities.PowerSetReals :=
    TopologyByExample.DiscreteSourceCardinalities.powerSetReals_uncountable
-- discrete-power-set-reals: discrete = true, from discrete-spaces/discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    DiscreteTopology X := by
  exact inferInstance
-- discrete-power-set-reals: finite = false, from discrete-spaces/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Finite X) := by
  have h_infinite : Infinite X := inferInstance
  exact Infinite.not_finite
-- discrete-power-set-reals: nonempty = true, from discrete-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    Nonempty X := by
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- discrete-power-set-reals: countable = false, from discrete-spaces/uncountable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Countable X) := by
  exact not_countable
-- discrete-power-set-reals: cardinality-2-to-c = true
public theorem cert28ec5009d97435c5 : Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.PowerSetReals = 2 ^ Cardinal.continuum :=
    TopologyByExample.DiscreteSourceCardinalities.powerSetReals_cardinal
-- discrete-power-set-reals: cardinality-at-most-2-to-c = true
public theorem cert06c29d7a159a4718 : Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.PowerSetReals ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.DiscreteSourceCardinalities.powerSetReals_atMost
-- discrete-power-set-reals: cardinality-c = false
public theorem cert856f15c2960d50a1 : ¬(Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.PowerSetReals = Cardinal.continuum) :=
    TopologyByExample.DiscreteSourceCardinalities.powerSetReals_not_continuum
-- discrete-power-set-reals: cardinality-less-than-c = false
public theorem certc7421162d6b999d4 : ¬(Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.PowerSetReals < Cardinal.continuum) :=
    TopologyByExample.DiscreteSourceCardinalities.powerSetReals_not_less
-- discrete-rational-extension
noncomputable example : TopologicalSpace TopologyByExample.DiscreteRationalExtension := inferInstance
-- discrete-rational-extension: cardinality-c = true
public theorem cert7a729a1e9b60b0e5 : Cardinal.mk TopologyByExample.DiscreteRationalExtension = Cardinal.continuum :=
    Cardinal.mk_real
-- discrete-rational-extension: compact-open-homeo-group = false
public theorem cert81b5455c2f475e5b : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.HomeoGroups.discreteRationalExtension_not_compactOpenHomeoGroup
-- discrete-rational-extension: completely-metrizable = true
public theorem cert63171c6747903d14 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DiscreteRationalExtension :=
    TopologyByExample.DiscreteRationalExtension.isCompletelyMetrizableSpace
-- discrete-rational-extension: countable-dense-homogeneous = false
public theorem certee1d0b4ee2143f08 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.PolishSpaces.discreteRationalExtension_not_countableDenseHomogeneous
-- discrete-rational-extension: has-isolated-point = true
public theorem cert38e46ab3d5038eb5 : TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension :=
    TopologyByExample.PolishSpaces.discreteRationalExtension_hasIsolatedPoint
-- discrete-rational-extension: homogeneous = false
public theorem certe35d960428c53f72 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.PolishSpaces.discreteRationalExtension_not_homogeneous
-- discrete-rational-extension: locally-compact = false
public theorem cert05af2516b9676733 : ¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.PolishSpaces.discreteRationalExtension_not_locallyCompact
-- discrete-rational-extension: menger = false
public theorem cert304684b375e463b2 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.MengerMore.discrete_rational
-- discrete-rational-extension: nowhere-locally-compact = false
public theorem cert9fc210a7415b770f : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.PolishSpaces.discreteRationalExtension_not_nowhereLocallyCompact
-- discrete-rational-extension: rigid = false
public theorem certdd989a411b0ed71f : ¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.PolishSpaces.discreteRationalExtension_not_rigid
-- discrete-rational-extension: second-countable = true
public theorem cert7345afbe7d4d6703 : SecondCountableTopology TopologyByExample.DiscreteRationalExtension :=
    TopologyByExample.DiscreteRationalExtension.secondCountableTopology
-- discrete-rational-extension: sigma-compact = false
public theorem cert28fea89f989fb56d : ¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.DiscreteRationalExtension.not_sigmaCompactSpace
-- discrete-rational-extension: zero-dimensional = true
public theorem cert3a8f2657c616c2a5 : ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
    TopologyByExample.DiscreteRationalExtension.zeroDimensionalSpace
-- Result discrete-rational-extension/closed-embedding: A closed embedding into $\mathbb{R} \times \mathbb{R}^{\mathbb{Q}}$
noncomputable example := @TopologyByExample.DiscreteRationalExtension.isClosedEmbedding_embedding
assert_standard_axioms TopologyByExample.DiscreteRationalExtension.isClosedEmbedding_embedding
-- Condition nonempty of discrete-rational-extension
public theorem cert12a36c0c13636e4d : Nonempty TopologyByExample.DiscreteRationalExtension :=
    inferInstance
-- discrete-reals
noncomputable example : TopologicalSpace (WithDiscreteTopology ℝ) := inferInstance
-- member discrete-reals of discrete-spaces: hypothesis uncountable; witness X := WithDiscreteTopology ℝ
noncomputable example : TopologicalSpace (WithDiscreteTopology ℝ) := inferInstance
noncomputable example : DiscreteTopology (WithDiscreteTopology ℝ) := inferInstance
example : Uncountable (WithDiscreteTopology ℝ) :=
    ⟨TopologyByExample.DiscreteReals.not_countable⟩
-- discrete-reals: discrete = true, from discrete-spaces/discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    DiscreteTopology X := by
  exact inferInstance
-- discrete-reals: finite = false, from discrete-spaces/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Finite X) := by
  have h_infinite : Infinite X := inferInstance
  exact Infinite.not_finite
-- discrete-reals: nonempty = true, from discrete-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    Nonempty X := by
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- discrete-reals: countable = false, from discrete-spaces/uncountable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Countable X) := by
  exact not_countable
-- discrete-reals: admits-topological-group-structure = true
public theorem cert27b245f215578bf2 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) :=
    TopologyByExample.HomeoGroups.discreteReals_admitsGroup
-- discrete-reals: cardinality-c = true
public theorem cert098615bce101f572 : Cardinal.mk (WithDiscreteTopology ℝ) = Cardinal.continuum :=
    TopologyByExample.discreteReals_cardinalityContinuum
-- discrete-reals: closed-discrete-continuum = true
public theorem cert4de319d10a3b3325 : ∃ s : Set (WithDiscreteTopology ℝ), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.SizeTwoGapResolutions.discreteReals_closedDiscreteContinuum
-- Condition nontrivial of discrete-reals
public theorem certcd66657389c39137 : Nontrivial (WithDiscreteTopology ℝ) :=
    inferInstance
-- discrete-supercontinuum
noncomputable example : TopologicalSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum := inferInstance
-- member discrete-supercontinuum of discrete-spaces: hypothesis uncountable; witness X := TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum
noncomputable example : TopologicalSpace TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum := inferInstance
noncomputable example : DiscreteTopology TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum := inferInstance
example : Uncountable TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum :=
    TopologyByExample.SizeTwoGapResolutions.discreteSuperContinuum_uncountable
-- discrete-supercontinuum: discrete = true, from discrete-spaces/discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    DiscreteTopology X := by
  exact inferInstance
-- discrete-supercontinuum: finite = false, from discrete-spaces/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Finite X) := by
  have h_infinite : Infinite X := inferInstance
  exact Infinite.not_finite
-- discrete-supercontinuum: nonempty = true, from discrete-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    Nonempty X := by
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- discrete-supercontinuum: countable = false, from discrete-spaces/uncountable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Countable X) := by
  exact not_countable
-- discrete-supercontinuum: cardinality-at-most-2-to-c = false
public theorem certbe1ed4eed650a89a : ¬(Cardinal.mk TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.SizeTwoGapResolutions.discreteSuperContinuum_not_cardinalityAtMostTwoToContinuum
-- discrete-three
noncomputable example : TopologicalSpace (Fin 3) := inferInstance
-- member discrete-three of discrete-spaces: hypothesis finite, nontrivial; witness X := Fin 3
noncomputable example : TopologicalSpace (Fin 3) := inferInstance
noncomputable example : DiscreteTopology (Fin 3) := inferInstance
example : Finite (Fin 3) :=
    inferInstance
example : Nontrivial (Fin 3) :=
    inferInstance
-- discrete-three: discrete = true, from discrete-spaces/discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    DiscreteTopology X := by
  exact inferInstance
-- discrete-three: finite = true, from discrete-spaces/finite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    Finite X := by
  exact inferInstance
-- discrete-three: nonempty = true, from discrete-spaces/nonempty-nontrivial, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    Nonempty X := by
  exact inferInstance
-- discrete-three: subsingleton = false, from discrete-spaces/nontrivial, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton X) := by
  exact not_subsingleton X
-- discrete-three: at-least-four-points = false
public theorem cert9abd5d3d2429fadf : ¬(4 ≤ Cardinal.mk (Fin 3)) :=
    TopologyByExample.SmallCardinalities.not_four (TopologyByExample.SmallCardinalities.fin_three)
-- discrete-three: at-least-three-points = true
public theorem cert9214dce73a961b71 : 3 ≤ Cardinal.mk (Fin 3) :=
    (TopologyByExample.SmallCardinalities.fin_three).ge
-- erdos-star
noncomputable example : TopologicalSpace TopologyByExample.ErdosStar.Space := inferInstance
-- erdos-star: completely-metrizable = true
public theorem certf1f7003c5ca4fc4d : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosStar.Space :=
    TopologyByExample.ErdosStar.isCompletelyMetrizableSpace
-- erdos-star: fixed-point-property = true
public theorem certd6b5822e331c68a1 : TopologyByExample.FixedPointProperty TopologyByExample.ErdosStar.Space :=
    TopologyByExample.ErdosStar.fixedPointProperty
-- erdos-star: has-dispersion-point = true
public theorem certc370a4783494877d : TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space :=
    TopologyByExample.ErdosStar.hasDispersionPoint
-- erdos-star: rigid = false
public theorem certfff50a54d61a5202 : ¬(TopologyByExample.RigidSpace TopologyByExample.ErdosStar.Space) :=
    TopologyByExample.ErdosStar.not_rigid
-- erdos-star: separable = true
public theorem certebf657c0f0f6d978 : TopologicalSpace.SeparableSpace TopologyByExample.ErdosStar.Space :=
    TopologyByExample.ErdosStar.separableSpace
-- erdos-star: weakly-infinite-dimensional = false
public theorem cert132b1d30ba601164 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ErdosStar.Space) :=
    TopologyByExample.ErdosStar.not_weaklyInfiniteDimensional
-- Condition nonempty of erdos-star
public theorem cert1bf8fb782fca8db6 : Nonempty TopologyByExample.ErdosStar.Space :=
    ⟨TopologyByExample.ErdosStar.tip⟩
-- extended-topologists-sine-curve
noncomputable example : TopologicalSpace TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
-- extended-topologists-sine-curve: arc-connected = true
public theorem cert461ec25044cca7f6 : TopologyByExample.ArcConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
    TopologyByExample.ExtendedTopologistsSineCurve.arcConnectedSpace
-- extended-topologists-sine-curve: compact = true
public theorem certe13232a92d845b84 : CompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
    TopologyByExample.ExtendedTopologistsSineCurve.instCompactSpace
-- extended-topologists-sine-curve: completely-metrizable = true
public theorem cert998daea41e4ed4aa : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
    TopologyByExample.ExtendedTopologistsSineCurve.isCompletelyMetrizableSpace
-- extended-topologists-sine-curve: contractible = false
public theorem cert52c062683c5821bd : ¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.extendedSineCurve_not_contractible
-- extended-topologists-sine-curve: embeddable-in-euclidean-space = true
public theorem cert28a2b62a98a0ff30 : TopologyByExample.EuclideanEmbeddable TopologyByExample.ExtendedTopologistsSineCurve :=
    TopologyByExample.EuclideanEmbeddable.planar
-- extended-topologists-sine-curve: embeddable-in-real-line = false
public theorem cert08764e0642474df9 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ExtendedTopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.extendedSineCurve_not_embeddableInRealLine
-- extended-topologists-sine-curve: fixed-point-property = false
public theorem certac8b215c113870ef : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.extendedSineCurve_not_fixedPointProperty
-- extended-topologists-sine-curve: has-countable-dispersion-set = true
public theorem certce1511988fc61fcb : TopologyByExample.HasCountableDispersionSet TopologyByExample.ExtendedTopologistsSineCurve :=
    TopologyByExample.PolishSpaces.extendedSineCurve_hasCountableDispersionSet
-- extended-topologists-sine-curve: has-cut-point = true
public theorem cert4940c745649e10fa : TopologyByExample.HasCutPoint TopologyByExample.ExtendedTopologistsSineCurve :=
    TopologyByExample.CutMore.extendedSine
-- extended-topologists-sine-curve: homogeneous = false
public theorem certfc47a11e85d2ef56 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.extendedSineCurve_not_homogeneous
-- extended-topologists-sine-curve: locally-connected = false
public theorem cert2d1714228e479758 : ¬(LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
    TopologyByExample.ExtendedTopologistsSineCurve.not_locallyConnectedSpace
-- extended-topologists-sine-curve: rigid = false
public theorem cert7263c565242c1a0f : ¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.extendedSineCurve_not_rigid
-- extended-topologists-sine-curve: simply-connected = false
public theorem cert2ab0a55673f37479 : ¬(SimplyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
    TopologyByExample.HomotopyMore.extended
-- Condition nonempty of extended-topologists-sine-curve
public theorem certf805506a4f03cb60 : Nonempty TopologyByExample.ExtendedTopologistsSineCurve :=
    inferInstance
-- fedorchuk-77-sep-zd
noncomputable example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) := inferInstance
-- fedorchuk-77-sep-zd: cardinality-at-most-c = true
public theorem cert4e393747abdbc262 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) ≤ Cardinal.continuum :=
    TopologyByExample.Fedorchuk77SepZd.cardinalityAtMostContinuum required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-sep-zd: compact = true
public theorem cert2af68c687f05f6b7 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : CompactSpace (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77SepZd.compactSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-sep-zd: contains-beta-nat = false
public theorem certddef162651c41269 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77SepZd.not_containsBetaNat required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-sep-zd: countable-tightness = false
public theorem cert53e57b2c0c94aefb (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77SepZd.not_countablyTightSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-sep-zd: has-nontrivial-convergent-sequence = false
public theorem cert9b9f3bedc6f14f03 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77SepZd.not_hasNontrivialConvergentSequence required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-sep-zd: separable = true
public theorem cert40189ac18d39111d (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77SepZd.separableSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-sep-zd: t2 = true
public theorem cert63766208f4ffb3f5 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : T2Space (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77SepZd.t2Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-sep-zd: weight-at-most-c = true
public theorem certadc088eff9b4f9d7 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77SepZd.weightAtMostContinuum required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-sep-zd: zero-dimensional = true
public theorem cert756f91247d928cba (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77SepZd.zeroDimensionalSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- Condition nonempty of fedorchuk-77-sep-zd
public theorem cert54cb3869e3a25efe (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Nonempty (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77SepZd.nonempty required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- Condition nontrivial of fedorchuk-77-sep-zd
public theorem cert23b98121c11e25f1 (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Nontrivial (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77SepZd.nontrivial required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-parovicenko-cone
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) := inferInstance
-- fedorchuk-parovicenko-cone: cardinality-at-most-c = false
public theorem cert21677b2053d914b2 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.FedorchukParovicenkoCone.not_cardinalityAtMostContinuum
-- fedorchuk-parovicenko-cone: compact = true
public theorem cert15dfc1eecd15b946 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoCone.compactSpace
-- fedorchuk-parovicenko-cone: completely-normal = false
public theorem certba24a218fb924f93 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukParovicenkoCone.not_completelyNormalSpace
-- fedorchuk-parovicenko-cone: connected = true
public theorem certc3714574ecdc0668 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoCone.preconnectedSpace
-- fedorchuk-parovicenko-cone: contains-beta-nat = false
public theorem cert9597bf7d780c09d3 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukParovicenkoCone.not_containsBetaNat
-- fedorchuk-parovicenko-cone: countable-tightness = true
public theorem cert243edb8ce0ea2aa9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoCone.countablyTightSpace
-- fedorchuk-parovicenko-cone: has-nontrivial-convergent-sequence = false
public theorem cert496b89db653e3015 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukParovicenkoCone.not_hasNontrivialConvergentSequence
-- fedorchuk-parovicenko-cone: hereditarily-separable = false
public theorem cert0fffa9f61d620be0 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukParovicenkoCone.not_hereditarilySeparableSpace
-- fedorchuk-parovicenko-cone: separable = true
public theorem cert5abc558c89dacc5f (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoCone.separableSpace
-- fedorchuk-parovicenko-cone: t2 = true
public theorem cert8c1d9b94925921ed (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoCone.t2Space
-- fedorchuk-parovicenko-cone: weight-at-most-c = true
public theorem cert908e529862473d22 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoCone.weightAtMostContinuum
-- Condition nonempty of fedorchuk-parovicenko-cone
public theorem certc609328ec3e42799 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoCone.nonempty
-- Condition nontrivial of fedorchuk-parovicenko-cone
public theorem cert4d80c9f73117851a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoCone.nontrivial
-- finite-discrete
noncomputable example : TopologicalSpace Bool := inferInstance
-- member finite-discrete of discrete-spaces: hypothesis finite, nontrivial; witness X := Bool
noncomputable example : TopologicalSpace Bool := inferInstance
noncomputable example : DiscreteTopology Bool := inferInstance
example : Finite Bool :=
    inferInstance
example : Nontrivial Bool :=
    inferInstance
-- finite-discrete: discrete = true, from discrete-spaces/discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    DiscreteTopology X := by
  exact inferInstance
-- finite-discrete: finite = true, from discrete-spaces/finite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    Finite X := by
  exact inferInstance
-- finite-discrete: nonempty = true, from discrete-spaces/nonempty-nontrivial, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    Nonempty X := by
  exact inferInstance
-- finite-discrete: subsingleton = false, from discrete-spaces/nontrivial, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    ¬(Subsingleton X) := by
  exact not_subsingleton X
-- finite-discrete: abelian-homeomorphism-group = true
public theorem certde6d4265c637fd48 : TopologyByExample.AbelianHomeomorphismGroup Bool :=
    TopologyByExample.HomeoGroups.bool_abelian
-- finite-discrete: admits-topological-group-structure = true
public theorem certbb0c573af9862622 : TopologyByExample.AdmitsTopologicalGroupStructure Bool :=
    TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
-- finite-discrete: at-least-three-points = false
public theorem certac48f5a3c550f71b : ¬(3 ≤ Cardinal.mk Bool) :=
    TopologyByExample.SmallCardinalities.not_three Cardinal.mk_bool
-- finite-discrete: embeddable-in-real-line = true
public theorem certe6c644d9c80b664a : TopologyByExample.EmbeddableInRealLine Bool :=
    TopologyByExample.PolishSpaces.bool_embeddableInRealLine
-- good-dowker-manifold
noncomputable example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologicalSpace (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) := inferInstance
-- good-dowker-manifold: arc-connected = true
public theorem cert85f4dab88c7011cc (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.ArcConnectedSpace (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    inferInstance
-- good-dowker-manifold: cardinality-c = true
public theorem cert71e95ef6f5e5d924 (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : Cardinal.mk (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) = Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.goodManifold_card_eq_c required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: completely-normal = false
public theorem certc5e7a42cea5aa216 (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star)) :=
    by exact TopologyByExample.GoodManifold.not_completelyNormalSpace required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: countable-chain-condition = false
public theorem certfea13f39423e6762 (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(∀ S : Set (Set (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.goodManifold_not_ccc required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: countably-metacompact = false
public theorem cert111b5b63ba394ccc (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star)) :=
    by exact TopologyByExample.GoodManifold.not_countablyMetacompactSpace required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: first-countable = true
public theorem certddfa9a724da3eee8 (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : FirstCountableTopology (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.goodManifold_firstCountableTopology required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: has-countable-dispersion-set = false
public theorem cert7c5372c470aa05dd (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.goodManifold_not_hasCountableDispersionSet required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: locally-arc-connected = true
public theorem cert615b326a278c328c (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    inferInstance
-- good-dowker-manifold: locally-compact = true
public theorem cert0449558a7083f3f2 (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyCompactSpace (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.goodManifold_locallyCompactSpace required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: normal = true
public theorem cert155d42eac2cb138a (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    by exact TopologyByExample.GoodManifold.normalSpace required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: t2 = true
public theorem cert1522b8a07d34570e (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T2Space (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    inferInstance
-- Condition nonempty of good-dowker-manifold
public theorem certc810f11816040766 (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : Nonempty (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    inferInstance
-- Condition nontrivial of good-dowker-manifold
public theorem cert84d56ca30c90a116 (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : Nontrivial (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    inferInstance
-- half-open-interval
noncomputable example : TopologicalSpace (Set.Ico (0 : ℝ) 1) := inferInstance
-- half-open-interval: abelian-homeomorphism-group = false
public theorem certe8263a6501cc9979 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
-- half-open-interval: arc-connected = true
public theorem cert63828f8f1c951e03 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.arcConnectedSpace_halfOpenInterval
-- half-open-interval: compact-open-homeo-group = true
public theorem certb277a14c0ff2a7f7 : TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.HomeoGroups.halfOpenInterval_compactOpenHomeoGroup
-- half-open-interval: compact = false
public theorem cert53bfc02ab7cc8bf1 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.HalfOpenInterval.not_compactSpace
-- half-open-interval: countable-homeomorphism-group = false
public theorem certcca6b3cc67a98daa : ¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.HomeoGroups.halfOpenInterval_not_countableHomeo
-- half-open-interval: cut-point-space = false
public theorem certa34aed05d83ae4e8 : ¬(TopologyByExample.CutPointSpace (Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.CutMore.half
-- half-open-interval: cw-complex = true
public theorem cert8e3882014036fcf2 : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
-- half-open-interval: embeddable-in-real-line = true
public theorem certaa9031f47610e428 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
-- half-open-interval: finitely-many-orbits = true
public theorem certe254ca64728b5c8a : TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.HomeoGroups.halfOpenInterval_finitelyManyOrbits
-- half-open-interval: fixed-point-property = false
public theorem cert523ebd7ad4a74d80 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
-- half-open-interval: h-space = true
public theorem certe3df0cf3b99359d8 : TopologyByExample.AdmitsHSpaceStructure (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.CWManifolds.halfOpenInterval_admitsHSpaceStructure
-- half-open-interval: homeomorphism-fixed-point-property = true
public theorem certdf07c4cd9b0d8df4 : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
-- half-open-interval: homogeneous = false
public theorem certc277a5a58a94dff7 : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
-- half-open-interval: linearly-orderable = true
public theorem cert03d2c26c8d99be14 : ∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder :=
    TopologyByExample.PolishSpaces.halfOpenInterval_linearlyOrderable
-- half-open-interval: locally-arc-connected = true
public theorem certacd5f99ce25044df : TopologyByExample.LocallyArcConnectedSpace (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.locallyArcConnectedSpace_halfOpenInterval
-- half-open-interval: locally-half-line = true
public theorem cert1a91c27727f7993a : TopologyByExample.LocalModels.Charts (Set.Ico (0 : ℝ) 1) (Set.Ici (0 : ℝ)) :=
    TopologyByExample.LocalModels.half_open
-- half-open-interval: metrizable = true
public theorem certd750ee93af9a9c13 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.HalfOpenInterval.metrizableSpace
-- half-open-interval: sigma-locally-compact = true
public theorem certf515ccf07f21962b : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
-- half-open-interval: torsion-homeomorphism-group = false
public theorem cert7467d2167e1184be : ¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.HomeoGroups.halfOpenInterval_not_torsion
-- Result half-open-interval/homeomorphic-to-half-line: Homeomorphic to the half-line $[0, \infty)$
noncomputable example := @TopologyByExample.HalfOpenInterval.nonempty_homeomorph_Ici
assert_standard_axioms TopologyByExample.HalfOpenInterval.nonempty_homeomorph_Ici
-- Result half-open-interval/one-point-compactification: The one-point compactification is $[0, 1]$
noncomputable example := @TopologyByExample.HalfOpenInterval.nonempty_onePoint_homeomorph_Icc
assert_standard_axioms TopologyByExample.HalfOpenInterval.nonempty_onePoint_homeomorph_Icc
-- Result half-open-interval/not-homeomorphic: Not homeomorphic to the real line or to $[0, 1]$
noncomputable example := @TopologyByExample.HalfOpenInterval.not_homeomorphic
assert_standard_axioms TopologyByExample.HalfOpenInterval.not_homeomorphic
-- Condition nonempty of half-open-interval
public theorem cert16cf123f0854dcf2 : Nonempty (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.HalfOpenInterval.nonempty
-- hewitt-star-doubled-circle
noncomputable example : TopologicalSpace TopologyByExample.HewittStarDoubledCircle := inferInstance
-- hewitt-star-doubled-circle: arc-connected = true
public theorem cert1c083fa8d3971191 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarDoubledCircle :=
    TopologyByExample.HewittStarDoubledCircle.arcConnectedSpace
-- hewitt-star-doubled-circle: cardinality-c = true
public theorem cert81ef82f406acf102 : Cardinal.mk TopologyByExample.HewittStarDoubledCircle = Cardinal.continuum :=
    TopologyByExample.HewittStarDoubledCircle.cardinality_continuum
-- hewitt-star-doubled-circle: coherent = false
public theorem cert269428465e4d48d0 : ¬(TopologyByExample.CoherentSpace TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.HewittStarDoubledCircle.not_coherentSpace
-- hewitt-star-doubled-circle: countable-chain-condition = false
public theorem cert3b641daff23ba30e : ¬(∀ S : Set (Set TopologyByExample.HewittStarDoubledCircle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.HewittStarDoubledCircle.not_ccc
-- hewitt-star-doubled-circle: countably-metacompact = true
public theorem cert6d2decdf1701213f : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittStarDoubledCircle :=
    TopologyByExample.HewittStarDoubledCircle.countablyMetacompactSpace
-- hewitt-star-doubled-circle: countably-paracompact = false
public theorem cert471c2fc8a15e58ce : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.HewittStarDoubledCircle.not_countablyParacompactSpace
-- hewitt-star-doubled-circle: frechet-urysohn = false
public theorem cert3727d2137652382a : ¬(FrechetUrysohnSpace TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.HewittStarDoubledCircle.not_frechetUrysohnSpace
-- hewitt-star-doubled-circle: has-countable-dispersion-set = false
public theorem certc0332ac27e2de7b7 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.HewittStarDoubledCircle.not_hasCountableDispersionSet
-- hewitt-star-doubled-circle: locally-arc-connected = false
public theorem certc31910832895fd51 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.HewittStarDoubledCircle.not_locallyArcConnectedSpace
-- hewitt-star-doubled-circle: locally-path-connected = true
public theorem cert8f755cdc29426ee8 : LocallyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle :=
    TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
-- hewitt-star-doubled-circle: metacompact = false
public theorem certe4845d37c4bd3937 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.HewittStarDoubledCircle.not_metacompactSpace
-- hewitt-star-doubled-circle: paracompact = false
public theorem cert53bf19f60e4afdf9 : ¬(ParacompactSpace TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace
-- hewitt-star-doubled-circle: second-category = false
public theorem cert1b69b0c832e45610 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittStarDoubledCircle)) :=
    fun h => h TopologyByExample.HewittStarDoubledCircle.isMeagre_univ
-- hewitt-star-doubled-circle: sequential = true
public theorem cert009945b62becd7b2 : SequentialSpace TopologyByExample.HewittStarDoubledCircle :=
    TopologyByExample.HewittStarDoubledCircle.sequentialSpace
-- hewitt-star-doubled-circle: strongly-connected = true
public theorem cert2b73cac362543ba7 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarDoubledCircle :=
    TopologyByExample.HewittStarDoubledCircle.stronglyConnectedSpace
-- hewitt-star-doubled-circle: t1 = true
public theorem cert302a59e313872472 : T1Space TopologyByExample.HewittStarDoubledCircle :=
    TopologyByExample.HewittStarDoubledCircle.t1Space
-- hewitt-star-doubled-circle: t2 = false
public theorem cert70c59e6dc3fff7a2 : ¬(T2Space TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.HewittStarDoubledCircle.not_t2Space
-- hewitt-star-doubled-circle: unique-sequential-limits = false
public theorem certb18f27d02726841d : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.EmbeddedDoubleLimits.circle
-- hewitt-star-doubled-circle: weakly-locally-compact = false
public theorem cert4767fdd41544fd67 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.HewittStarDoubledCircle.not_weaklyLocallyCompactSpace
-- Condition nonempty of hewitt-star-doubled-circle
public theorem certcbae83a40e4630b7 : Nonempty TopologyByExample.HewittStarDoubledCircle :=
    inferInstance
-- Condition nontrivial of hewitt-star-doubled-circle
public theorem cert95359cea2dd26f52 : Nontrivial TopologyByExample.HewittStarDoubledCircle :=
    inferInstance
-- hewitt-tpd-rudin-bernstein
noncomputable example : TopologicalSpace TopologyByExample.HewittTPDRudinBernstein.Space := inferInstance
-- hewitt-tpd-rudin-bernstein: cardinality-less-than-c = false
public theorem certc3e8d3733d4fd17d : ¬(Cardinal.mk TopologyByExample.HewittTPDRudinBernstein.Space < Cardinal.continuum) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittTPDRudinBernstein_not_card_lt_continuum
-- hewitt-tpd-rudin-bernstein: countable-chain-condition = false
public theorem cert3f45684e70b4ca79 : ¬(∀ S : Set (Set TopologyByExample.HewittTPDRudinBernstein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittTPDRudinBernstein_not_ccc
-- hewitt-tpd-rudin-bernstein: countable-tightness = false
public theorem cert04872aa68e738d2f : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittTPDRudinBernstein_not_countablyTightSpace
-- hewitt-tpd-rudin-bernstein: countably-metacompact = false
public theorem certcd6257aba8aef59f : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
    TopologyByExample.HewittTPDRudinBernstein.not_countablyMetacompactSpace
-- hewitt-tpd-rudin-bernstein: has-countable-dispersion-set = false
public theorem cert075835ed0be0da4c : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittTPDRudinBernstein.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittTPDRudinBernstein_not_hasCountableDispersionSet
-- hewitt-tpd-rudin-bernstein: locally-connected = true
public theorem cert614b568ebfb4557f : LocallyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
    TopologyByExample.HewittTPDRudinBernstein.locallyConnectedSpace
-- hewitt-tpd-rudin-bernstein: regular = true
public theorem cert980b443f64c5ccb0 : RegularSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
    TopologyByExample.HewittTPDRudinBernstein.regularSpace
-- hewitt-tpd-rudin-bernstein: second-category = false
public theorem cert84798197ff08aaa5 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittTPDRudinBernstein.Space)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittTPDRudinBernstein_not_secondCategory
-- hewitt-tpd-rudin-bernstein: sequentially-discrete = false
public theorem cert7a12b153fb19061a : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittTPDRudinBernstein_not_sequentiallyDiscreteSpace
-- hewitt-tpd-rudin-bernstein: strongly-connected = true
public theorem certfc53c0aee3b2fd03 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
    TopologyByExample.HewittTPDRudinBernstein.stronglyConnectedSpace
-- hewitt-tpd-rudin-bernstein: subsingleton = false
public theorem cert4ec6f2068ffb73b4 : ¬(Subsingleton TopologyByExample.HewittTPDRudinBernstein.Space) :=
    TopologyByExample.HewittTPDRudinBernstein.not_subsingleton
-- hewitt-tpd-rudin-bernstein: totally-path-disconnected = true
public theorem certe81744a384b82e11 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
    TopologyByExample.HewittTPDRudinBernstein.totallyPathDisconnectedSpace
-- Condition nonempty of hewitt-tpd-rudin-bernstein
public theorem certa6a9d5fc4e86eb0e : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space :=
    inferInstance
-- Condition nontrivial of hewitt-tpd-rudin-bernstein
public theorem cert0c4c205f706c9bf3 : Nontrivial TopologyByExample.HewittTPDRudinBernstein.Space :=
    inferInstance
-- k-modified-hewitt-bernstein-tpd
noncomputable example : TopologicalSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space := inferInstance
-- k-modified-hewitt-bernstein-tpd: cardinality-c = true
public theorem cert2acb0d8935ab81da : Cardinal.mk TopologyByExample.KModifiedHewittBernsteinTPD.Space = Cardinal.continuum :=
    TopologyByExample.ExtensionCardinality.modified
-- k-modified-hewitt-bernstein-tpd: countable-chain-condition = false
public theorem certe14a4fb7a9c4043e : ¬(∀ S : Set (Set TopologyByExample.KModifiedHewittBernsteinTPD.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster6MainClosures.kModTPD_not_ccc
-- k-modified-hewitt-bernstein-tpd: countably-metacompact = true
public theorem certdcd99bd0a608771d : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
    TopologyByExample.KModifiedHewittBernsteinTPD.countablyMetacompactSpace
-- k-modified-hewitt-bernstein-tpd: countably-paracompact = false
public theorem cert82667e96603c8ca2 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModTPD_not_countablyParacompactSpace
-- k-modified-hewitt-bernstein-tpd: frechet-urysohn = false
public theorem certa435b9a257c1c933 : ¬(FrechetUrysohnSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModTPD_not_frechetUrysohnSpace
-- k-modified-hewitt-bernstein-tpd: has-countable-dispersion-set = false
public theorem cert7dae889327e9028f : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModTPD_not_hasCountableDispersionSet
-- k-modified-hewitt-bernstein-tpd: locally-connected = true
public theorem certcfb43e6be8e9b872 : LocallyConnectedSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
    TopologyByExample.KModifiedHewittBernsteinTPD.locallyConnectedSpace
-- k-modified-hewitt-bernstein-tpd: metacompact = false
public theorem cert85f5ae8f5ccbb27b : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModTPD_not_metacompactSpace
-- k-modified-hewitt-bernstein-tpd: regular = false
public theorem cert8cbeba6b286dd9c9 : ¬(RegularSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
    TopologyByExample.KModifiedHewittBernsteinTPD.not_regularSpace
-- k-modified-hewitt-bernstein-tpd: second-category = false
public theorem certf98e97b02514260d : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KModifiedHewittBernsteinTPD.Space)) :=
    TopologyByExample.MediumCluster6MainClosures.kModTPD_not_secondCategory
-- k-modified-hewitt-bernstein-tpd: semiregular = false
public theorem cert3f8215390da03166 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModTPD_not_semiregularSpace
-- k-modified-hewitt-bernstein-tpd: sequential = true
public theorem cert888b9eb11608b878 : SequentialSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
    TopologyByExample.MediumCluster6MainClosures.kModTPD_sequentialSpace
-- k-modified-hewitt-bernstein-tpd: strongly-connected = true
public theorem certf52ff85bc15a5000 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
    TopologyByExample.KModifiedHewittBernsteinTPD.stronglyConnectedSpace
-- k-modified-hewitt-bernstein-tpd: totally-path-disconnected = true
public theorem certb4757766c461038c : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
    TopologyByExample.KModifiedHewittBernsteinTPD.totallyPathDisconnectedSpace
-- k-modified-hewitt-bernstein-tpd: urysohn = true
public theorem certbaf3cea8583e8be7 : T25Space TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
    TopologyByExample.KModifiedHewittBernsteinTPD.t25Space
-- Condition nonempty of k-modified-hewitt-bernstein-tpd
public theorem certc670048d331e296c : Nonempty TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
    inferInstance
-- Condition nontrivial of k-modified-hewitt-bernstein-tpd
public theorem certfa9af9b58ef964e8 : Nontrivial TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
    inferInstance
-- k-modified-hewitt-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
-- k-modified-hewitt-corkscrew: cardinality-c = true
public theorem certfa474110f7c0f5f8 : Cardinal.mk TopologyByExample.KModifiedHewittCorkscrew.Space = Cardinal.continuum :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_card
-- k-modified-hewitt-corkscrew: countable-chain-condition = false
public theorem cert3f5c3c5f62a92e07 : ¬(∀ S : Set (Set TopologyByExample.KModifiedHewittCorkscrew.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_not_ccc
-- k-modified-hewitt-corkscrew: countably-metacompact = true
public theorem cert97183660a440ca37 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
    TopologyByExample.KModifiedHewittCorkscrew.countablyMetacompactSpace
-- k-modified-hewitt-corkscrew: countably-paracompact = false
public theorem certf7af6c1dfe8b8065 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_not_countablyParacompactSpace
-- k-modified-hewitt-corkscrew: frechet-urysohn = false
public theorem cert51dcaef04d5cc2ae : ¬(FrechetUrysohnSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_not_frechetUrysohnSpace
-- k-modified-hewitt-corkscrew: has-countable-dispersion-set = false
public theorem certa65e5f3590d360ba : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.KModifiedHewittCorkscrew.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_not_hasCountableDispersionSet
-- k-modified-hewitt-corkscrew: locally-path-connected = true
public theorem certa3c98f818e7377f4 : LocallyPathConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
    TopologyByExample.KModifiedHewittCorkscrew.locallyPathConnectedSpace
-- k-modified-hewitt-corkscrew: metacompact = false
public theorem cert800de0b23fc379b4 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_not_metacompactSpace
-- k-modified-hewitt-corkscrew: regular = false
public theorem certe0e9a88da16512b2 : ¬(RegularSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
    TopologyByExample.KModifiedHewittCorkscrew.not_regularSpace
-- k-modified-hewitt-corkscrew: second-category = false
public theorem certad16b03f5706c245 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_not_secondCategory
-- k-modified-hewitt-corkscrew: semiregular = false
public theorem certa0607c1a9f1131e0 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_not_semiregularSpace
-- k-modified-hewitt-corkscrew: sequential = true
public theorem cert57c40fde29a1e797 : SequentialSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_sequentialSpace
-- k-modified-hewitt-corkscrew: strongly-connected = true
public theorem certa32b12c3405ce5d8 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
    TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
-- k-modified-hewitt-corkscrew: urysohn = true
public theorem cert84b006029d3f5e87 : T25Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
    TopologyByExample.KModifiedHewittCorkscrew.t25Space
-- Condition nonempty of k-modified-hewitt-corkscrew
public theorem cert3c02a19e0b8c5fe8 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space :=
    inferInstance
-- Condition nontrivial of k-modified-hewitt-corkscrew
public theorem cert59c389b5a1359c07 : Nontrivial TopologyByExample.KModifiedHewittCorkscrew.Space :=
    inferInstance
-- k-topology
noncomputable example : TopologicalSpace TopologyByExample.KTopology := inferInstance
-- k-topology: baire = true
public theorem cert619f133cd5df4ce6 : BaireSpace TopologyByExample.KTopology :=
    TopologyByExample.KTopology.baireSpace
-- k-topology: connected = true
public theorem certa5f5e67e8a8b9887 : PreconnectedSpace TopologyByExample.KTopology :=
    TopologyByExample.KTopology.preconnectedSpace
-- k-topology: cozero-complemented = true
public theorem cert0f39aa51740e3726 : TopologyByExample.CozeroComplementedSpace TopologyByExample.KTopology :=
    TopologyByExample.CozeroMore.kLine
-- k-topology: cut-point-space = true
public theorem cert895af1a966c10aba : TopologyByExample.CutPointSpace TopologyByExample.KTopology :=
    TopologyByExample.KTopology.cutPointSpace
-- k-topology: fixed-point-property = false
public theorem cert4ed96ee883742847 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_fixedPointProperty
-- k-topology: functionally-hausdorff = true
public theorem cert54534e434eace2f6 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KTopology :=
    TopologyByExample.KTopology.functionallyHausdorffSpace
-- k-topology: has-countable-dispersion-set = true
public theorem certd474173b266d4181 : TopologyByExample.HasCountableDispersionSet TopologyByExample.KTopology :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.kTopology_hasCountableDispersionSet
-- k-topology: locally-connected = false
public theorem cert27d8d29ddc0979ee : ¬(LocallyConnectedSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_locallyConnectedSpace
-- k-topology: locally-orderable = true
public theorem cert06e5705e31f895e5 : TopologyByExample.LocallyOrderableSpace TopologyByExample.KTopology :=
    TopologyByExample.LocalOrder.kTopology
-- k-topology: path-connected = false
public theorem certf1c7b2aaa110e587 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_pathPreconnectedSpace
-- k-topology: pseudocompact = false
public theorem certbdfd82ee923b24a5 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_pseudocompactSpace
-- k-topology: regular = false
public theorem certb4767fab80c33e21 : ¬(RegularSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_regularSpace
-- k-topology: second-countable = true
public theorem certa983187b68e581a7 : SecondCountableTopology TopologyByExample.KTopology :=
    TopologyByExample.KTopology.instSecondCountableTopology
-- k-topology: semiregular = false
public theorem certbc9b71c58c5c0a69 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_semiregularSpace
-- k-topology: separable-compression = true
public theorem cert7ff94cdde0d3ae16 : TopologyByExample.SeparableCompression TopologyByExample.KTopology :=
    TopologyByExample.SeparableCompression.k
-- k-topology: sigma-compact = true
public theorem certeca7938a099b0232 : SigmaCompactSpace TopologyByExample.KTopology :=
    TopologyByExample.KTopology.instSigmaCompactSpace
-- k-topology: sigma-connected = true
public theorem cert6055109d97279ece : TopologyByExample.RadialMore.SigmaConnected TopologyByExample.KTopology :=
    TopologyByExample.RadialMore.kTopology
-- k-topology: strongly-choquet = true
public theorem cert3d5e7686a1e67517 : TopologyByExample.StronglyChoquetSpace TopologyByExample.KTopology :=
    TopologyByExample.StronglyChoquetSpace.kTopology
-- k-topology: t2 = true
public theorem cert0e120efa2ab5da99 : T2Space TopologyByExample.KTopology :=
    TopologyByExample.KTopology.instT2Space
-- k-topology: totally-path-disconnected = false
public theorem cert6f8fc2740dd1979a : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
-- k-topology: urysohn = true
public theorem cert89cb09ed968a7fb0 : T25Space TopologyByExample.KTopology :=
    TopologyByExample.KTopology.instT25Space
-- Result k-topology/zero-and-k-not-separated: The point $0$ and the set $K$ cannot be separated
noncomputable example := @TopologyByExample.KTopology.not_disjoint_nhdsSet_kSet_nhds_zero
assert_standard_axioms TopologyByExample.KTopology.not_disjoint_nhdsSet_kSet_nhds_zero
-- Result k-topology/euclidean-away-from-zero: Away from $0$ the K-topology agrees with the Euclidean topology
noncomputable example := @TopologyByExample.KTopology.continuousAt_toReal_symm
assert_standard_axioms TopologyByExample.KTopology.continuousAt_toReal_symm
-- Result k-topology/compact-sets-avoiding-zero: Euclidean compact sets not containing $0$ are compact
noncomputable example := @TopologyByExample.KTopology.isCompact_image_toReal_symm
assert_standard_axioms TopologyByExample.KTopology.isCompact_image_toReal_symm
-- Condition nonempty of k-topology
public theorem certa872512215192f7b : Nonempty TopologyByExample.KTopology :=
    inferInstance
-- klein-bottle-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.CWKleinBottle.Single := inferInstance
-- klein-bottle-oscillating-wedge: aspherical = true
public theorem cert99df92b159b20e50 : TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle.Single :=
    TopologyByExample.CWKleinBottle.Single.asph
-- klein-bottle-oscillating-wedge: compact = true
public theorem cert4869c9de87cf1240 : CompactSpace TopologyByExample.CWKleinBottle.Single :=
    TopologyByExample.CWKleinBottle.Single.compact
-- klein-bottle-oscillating-wedge: connected = true
public theorem cert61a1f1978e65ed6f : PreconnectedSpace TopologyByExample.CWKleinBottle.Single :=
    TopologyByExample.CWKleinBottle.Single.connected
-- klein-bottle-oscillating-wedge: cw-complex = true
public theorem certf5ca4aca23ddf1bf : TopologyByExample.CWComplexSpace TopologyByExample.CWKleinBottle.Single :=
    TopologyByExample.CWKleinBottle.Single.cw
-- klein-bottle-oscillating-wedge: euler-characteristic-zero = true
public theorem certa921dd3e9c324c53 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle.Single :=
    TopologyByExample.CWKleinBottle.Single.eulerZero
-- klein-bottle-oscillating-wedge: finitely-many-orbits = false
public theorem cert4fa9cfe0aa7e77c9 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CWKleinBottle.Single) :=
    TopologyByExample.CWKleinBottle.Single.orbits
-- klein-bottle-oscillating-wedge: fixed-point-property = false
public theorem cert22d7ca5f341540ee : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CWKleinBottle.Single) :=
    TopologyByExample.CWKleinBottle.Single.fpp
-- klein-bottle-oscillating-wedge: homeomorphism-fixed-point-property = true
public theorem cert0d518081c6d87e3b : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle.Single :=
    TopologyByExample.CWKleinBottle.Single.hfpp
-- klein-bottle-oscillating-wedge: torsion-free-homology = false
public theorem cert488ad0aa9ea057d1 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle.Single) :=
    TopologyByExample.CWKleinBottle.Single.homology
-- klein-bottle-oscillating-wedge: trivial-first-homology = false
public theorem certa4848025c639290e : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle.Single) :=
    TopologyByExample.CWKleinBottle.Single.first
-- Condition nonempty of klein-bottle-oscillating-wedge
public theorem cert904555e4b6c3182b : Nonempty TopologyByExample.CWKleinBottle.Single :=
    inferInstance
-- knaster-deleted-plank-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterDeletedPlankBouquet := inferInstance
-- knaster-deleted-plank-bouquet: baire = true
public theorem cert3da3bbf94dcc0f75 : BaireSpace TopologyByExample.KnasterDeletedPlankBouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-deleted-plank-bouquet: cardinality-c = true
public theorem cert09d7075c513efc0f : Cardinal.mk TopologyByExample.KnasterDeletedPlankBouquet = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.deleted_card
-- knaster-deleted-plank-bouquet: completely-regular = true
public theorem cert0585509fea0d8adf : CompletelyRegularSpace TopologyByExample.KnasterDeletedPlankBouquet :=
    TopologyByExample.KnasterDeletedPlankBouquet.completelyRegularSpace
-- knaster-deleted-plank-bouquet: countable-chain-condition = false
public theorem cert254be155e237539b : ¬(∀ S : Set (Set TopologyByExample.KnasterDeletedPlankBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.deleted_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-deleted-plank-bouquet: countable-dimensional = true
public theorem cert21cc07ce07cdf732 : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterDeletedPlankBouquet :=
    TopologyByExample.KnasterDowkerBouquet.dim_zero
-- knaster-deleted-plank-bouquet: countable-extent = false
public theorem certa1a3847b89e2b1b6 : ¬(∀ s : Set TopologyByExample.KnasterDeletedPlankBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    by have := TopologyByExample.BouquetClassical.deleted_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent
-- knaster-deleted-plank-bouquet: countable-tightness = false
public theorem cert12b018d980bff8ac : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KnasterDeletedPlankBouquet) :=
    TopologyByExample.BouquetClassical.deleted_not_tight
-- knaster-deleted-plank-bouquet: countably-metacompact = true
public theorem cert2b51d2bd93286036 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterDeletedPlankBouquet :=
    TopologyByExample.KnasterDeletedPlankBouquet.countablyMetacompactSpace
-- knaster-deleted-plank-bouquet: countably-paracompact = false
public theorem cert3c87aaca5fc5cacd : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterDeletedPlankBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedPlankBouquet.not_countablyParacompactSpace
-- knaster-deleted-plank-bouquet: has-dispersion-point = true
public theorem cert2139c1192e973b79 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterDeletedPlankBouquet :=
    TopologyByExample.KnasterDeletedPlankBouquet.hasDispersionPoint
-- knaster-deleted-plank-bouquet: has-nontrivial-convergent-sequence = true
public theorem cert0d9db9a199181264 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterDeletedPlankBouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-deleted-plank-bouquet: metacompact = false
public theorem cert8649abdb14696793 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterDeletedPlankBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedPlankBouquet.not_metacompactSpace
-- knaster-deleted-plank-bouquet: normal = false
public theorem certe939541252f2783e : ¬(NormalSpace TopologyByExample.KnasterDeletedPlankBouquet) :=
    TopologyByExample.KnasterDeletedPlankBouquet.not_normalSpace
-- knaster-deleted-plank-bouquet: pseudocompact = false
public theorem certec6ab9b544731260 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KnasterDeletedPlankBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedPlankBouquet.not_pseudocompactSpace
-- knaster-deleted-plank-bouquet: radial = false
public theorem certcdb26ddc12a8f4a9 : ¬(TopologyByExample.RadialSpace TopologyByExample.KnasterDeletedPlankBouquet) :=
    TopologyByExample.BouquetClassical.deleted_not_radial
-- knaster-deleted-plank-bouquet: second-category = true
public theorem cert4515c99caafd0bd2 : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterDeletedPlankBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedPlankBouquet.secondCategory
-- knaster-deleted-plank-bouquet: sequentially-discrete = false
public theorem certd2ea1d52ebf9a782 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterDeletedPlankBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedPlankBouquet.not_sequentiallyDiscreteSpace
-- knaster-deleted-plank-bouquet: t2 = true
public theorem cert8c2d88fd882d495b : T2Space TopologyByExample.KnasterDeletedPlankBouquet :=
    TopologyByExample.KnasterDeletedPlankBouquet.t2Space
-- Condition nonempty of knaster-deleted-plank-bouquet
public theorem cert0b221dd6cbb5978a : Nonempty TopologyByExample.KnasterDeletedPlankBouquet :=
    inferInstance
-- Condition nontrivial of knaster-deleted-plank-bouquet
public theorem cert9b6e186c917cd05a : Nontrivial TopologyByExample.KnasterDeletedPlankBouquet :=
    inferInstance
-- knaster-omega-one-tychonoff-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet := inferInstance
-- knaster-omega-one-tychonoff-bouquet: baire = true
public theorem cert9f25b25c8be22298 : BaireSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-omega-one-tychonoff-bouquet: cardinality-c = true
public theorem cert3bbbc63693e323eb : Cardinal.mk TopologyByExample.KnasterOmegaOneTychonoffBouquet = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.sum_card
-- knaster-omega-one-tychonoff-bouquet: completely-normal = false
public theorem cert20454252547fbf2c : ¬(CompletelyNormalSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.not_completelyNormalSpace
-- knaster-omega-one-tychonoff-bouquet: countable-chain-condition = false
public theorem cert01156df68537fe98 : ¬(∀ S : Set (Set TopologyByExample.KnasterOmegaOneTychonoffBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.sum_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-omega-one-tychonoff-bouquet: countable-dimensional = true
public theorem cert6624c32043f2f3b2 : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterDowkerBouquet.dim_zero
-- knaster-omega-one-tychonoff-bouquet: countable-extent = false
public theorem cert28f649942ec3f9aa : ¬(∀ s : Set TopologyByExample.KnasterOmegaOneTychonoffBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    by have := TopologyByExample.BouquetClassical.sum_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent
-- knaster-omega-one-tychonoff-bouquet: countable-tightness = false
public theorem cert35044937918dde53 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.BouquetClassical.sum_not_tight
-- knaster-omega-one-tychonoff-bouquet: countably-metacompact = true
public theorem cert6128b8c0bcb2b883 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.countablyMetacompactSpace
-- knaster-omega-one-tychonoff-bouquet: fully-t4 = false
public theorem certa225749df81eadbb : ¬(TopologyByExample.FullyT4Space TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.KnasterOmegaOneTychonoffBouquetClosures.not_fullyT4Space
-- knaster-omega-one-tychonoff-bouquet: has-dispersion-point = true
public theorem certffcb52999a37d88c : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.hasDispersionPoint
-- knaster-omega-one-tychonoff-bouquet: has-nontrivial-convergent-sequence = true
public theorem cert93c00f7559b73d9a : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-omega-one-tychonoff-bouquet: locally-connected = false
public theorem cert0dacfcb3073f9691 : ¬(LocallyConnectedSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.not_locallyConnectedSpace
-- knaster-omega-one-tychonoff-bouquet: metacompact = false
public theorem cert27800dc35c219c9c : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.KnasterOmegaOneTychonoffBouquetClosures.not_metacompactSpace
-- knaster-omega-one-tychonoff-bouquet: normal = true
public theorem certeb0394fbd950f4cc : NormalSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.normalSpace
-- knaster-omega-one-tychonoff-bouquet: paracompact = false
public theorem certbce69330a284d22a : ¬(ParacompactSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.not_paracompactSpace
-- knaster-omega-one-tychonoff-bouquet: pseudocompact = false
public theorem cert6312f7d37a60c7bc : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.KnasterOmegaOneTychonoffBouquetClosures.not_pseudocompactSpace
-- knaster-omega-one-tychonoff-bouquet: radial = false
public theorem cert110b47d6285258e2 : ¬(TopologyByExample.RadialSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.BouquetClassical.sum_not_radial
-- knaster-omega-one-tychonoff-bouquet: second-category = true
public theorem certeaed93c1a84d1b82 : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.KnasterOmegaOneTychonoffBouquetClosures.secondCategory
-- knaster-omega-one-tychonoff-bouquet: sequentially-discrete = false
public theorem cert7e8143740eb49731 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.KnasterOmegaOneTychonoffBouquetClosures.not_sequentiallyDiscreteSpace
-- knaster-omega-one-tychonoff-bouquet: strongly-connected = false
public theorem certba6b905c5bbf5927 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.not_stronglyConnectedSpace
-- knaster-omega-one-tychonoff-bouquet: t2 = true
public theorem cert2d85fac39e4f0cf4 : T2Space TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.t2Space
-- Condition nonempty of knaster-omega-one-tychonoff-bouquet
public theorem certe88de105b08d360e : Nonempty TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.nonempty
-- Condition nontrivial of knaster-omega-one-tychonoff-bouquet
public theorem certcaab8147aa0f0f9e : Nontrivial TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.nontrivial
-- line-countably-many-origins
noncomputable example : TopologicalSpace (TopologyByExample.LineWithOrigins ℕ) := inferInstance
-- member line-countably-many-origins of lines-with-origins: hypothesis countable, infinite; witness I := ℕ
example : Countable ℕ :=
    inferInstance
example : Infinite ℕ :=
    inferInstance
-- line-countably-many-origins: baire = true, from lines-with-origins/baire, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    BaireSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.baireSpace
-- line-countably-many-origins: countable-dimensional = true, from lines-with-origins/countable-dimensional, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    TopologyByExample.CountableDimensionalSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.countableDimensional
-- line-countably-many-origins: countably-metacompact = true, from lines-with-origins/countably-metacompact, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    TopologyByExample.CountablyMetacompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.countablyMetacompactSpace
-- line-countably-many-origins: cozero-complemented = true, from lines-with-origins/cozero-complemented, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    TopologyByExample.CozeroComplementedSpace (TopologyByExample.LineWithOrigins I) := by
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.CozeroMore.lines
-- line-countably-many-origins: developable = true, from lines-with-origins/developable, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    TopologyByExample.Develop.Developable (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.Develop.lines
-- line-countably-many-origins: first-countable = true, from lines-with-origins/first-countable, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    FirstCountableTopology (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.firstCountableTopology
-- line-countably-many-origins: fixed-point-property = false, from lines-with-origins/fixed-point-property, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.FixedPointProperty (TopologyByExample.LineWithOrigins I)) := by
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_fixedPointProperty
-- line-countably-many-origins: has-countable-dispersion-set = true, from lines-with-origins/has-countable-dispersion-set, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    TopologyByExample.HasCountableDispersionSet (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.FamilyMainClosures.lineWithOrigins_hasCountableDispersionSet
-- line-countably-many-origins: has-cut-point = true, from lines-with-origins/has-cut-point, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    TopologyByExample.HasCutPoint (TopologyByExample.LineWithOrigins I) := by
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.CutMore.origins
-- line-countably-many-origins: locally-arc-connected = true, from lines-with-origins/locally-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.locallyArcConnectedSpace_lineWithOrigins
-- line-countably-many-origins: locally-compact = true, from lines-with-origins/locally-compact, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    LocallyCompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.locallyCompactSpace
-- line-countably-many-origins: locally-one-euclidean = true, from lines-with-origins/locally-one-euclidean, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins I) ℝ := by
  exact TopologyByExample.LocalModels.line_origins
-- line-countably-many-origins: nonempty = true, from lines-with-origins/nonempty, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    Nonempty (TopologyByExample.LineWithOrigins I) := by
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact inferInstance
-- line-countably-many-origins: arc-connected = false, from lines-with-origins/not-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.not_arcConnectedSpace_lineWithOrigins
-- line-countably-many-origins: closed-retracts = false, from lines-with-origins/not-closed-retracts, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.ClosedRetracts (TopologyByExample.LineWithOrigins I)) := by
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.WithOrigins.not_closedRetracts
-- line-countably-many-origins: countably-paracompact = false, from lines-with-origins/not-countably-paracompact, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.LineWithOrigins.not_countablyParacompactSpace
-- line-countably-many-origins: cut-point-space = false, from lines-with-origins/not-cut-point-space, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.CutPointSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.CutMore.not_origins
-- line-countably-many-origins: finite-dimensional = false, from lines-with-origins/not-finite-dimensional, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.FiniteDimensionalSpace (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.LineWithOrigins.not_finiteDimensional
-- line-countably-many-origins: locally-relatively-compact = false, from lines-with-origins/not-locally-relatively-compact, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.LineWithOrigins.not_locallyRelativelyCompactSpace
-- line-countably-many-origins: pseudocompact = false, from lines-with-origins/not-pseudocompact, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_pseudocompactSpace
-- line-countably-many-origins: semi-hausdorff = false, from lines-with-origins/not-semi-hausdorff, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.SemiHausdorffSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_semiHausdorff
-- line-countably-many-origins: semiregular = false, from lines-with-origins/not-semiregular, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.SemiregularSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_semiregularSpace
-- line-countably-many-origins: simply-connected = false, from lines-with-origins/not-simply-connected, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(SimplyConnectedSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.HomotopyMore.lines
-- line-countably-many-origins: path-connected = true, from lines-with-origins/path-connected, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.pathPreconnectedSpace
-- line-countably-many-origins: second-countable = true, from lines-with-origins/second-countable, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    SecondCountableTopology (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.secondCountableTopology
-- line-countably-many-origins: separable = true, from lines-with-origins/separable, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    TopologicalSpace.SeparableSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.separableSpace
-- line-countably-many-origins: t1 = true, from lines-with-origins/t1, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    T1Space (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.t1Space
-- line-power-set-many-origins
noncomputable example : TopologicalSpace (TopologyByExample.LineWithOrigins (Set ℝ)) := inferInstance
-- member line-power-set-many-origins of lines-with-origins: hypothesis uncountable; witness I := Set ℝ
example : Uncountable (Set ℝ) :=
    TopologyByExample.ManyOriginsCardinality.uncountableOrigins
-- line-power-set-many-origins: baire = true, from lines-with-origins/baire, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    BaireSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.baireSpace
-- line-power-set-many-origins: countable-dimensional = true, from lines-with-origins/countable-dimensional, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.CountableDimensionalSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.countableDimensional
-- line-power-set-many-origins: countably-metacompact = true, from lines-with-origins/countably-metacompact, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.CountablyMetacompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.countablyMetacompactSpace
-- line-power-set-many-origins: cozero-complemented = true, from lines-with-origins/cozero-complemented, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.CozeroComplementedSpace (TopologyByExample.LineWithOrigins I) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.CozeroMore.lines
-- line-power-set-many-origins: developable = true, from lines-with-origins/developable, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.Develop.Developable (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.Develop.lines
-- line-power-set-many-origins: first-countable = true, from lines-with-origins/first-countable, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    FirstCountableTopology (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.firstCountableTopology
-- line-power-set-many-origins: fixed-point-property = false, from lines-with-origins/fixed-point-property, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.FixedPointProperty (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_fixedPointProperty
-- line-power-set-many-origins: has-countable-dispersion-set = true, from lines-with-origins/has-countable-dispersion-set, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.HasCountableDispersionSet (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.FamilyMainClosures.lineWithOrigins_hasCountableDispersionSet
-- line-power-set-many-origins: has-cut-point = true, from lines-with-origins/has-cut-point, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.HasCutPoint (TopologyByExample.LineWithOrigins I) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.CutMore.origins
-- line-power-set-many-origins: locally-arc-connected = true, from lines-with-origins/locally-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.locallyArcConnectedSpace_lineWithOrigins
-- line-power-set-many-origins: locally-compact = true, from lines-with-origins/locally-compact, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    LocallyCompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.locallyCompactSpace
-- line-power-set-many-origins: locally-one-euclidean = true, from lines-with-origins/locally-one-euclidean, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins I) ℝ := by
  exact TopologyByExample.LocalModels.line_origins
-- line-power-set-many-origins: nonempty = true, from lines-with-origins/nonempty, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    Nonempty (TopologyByExample.LineWithOrigins I) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact inferInstance
-- line-power-set-many-origins: arc-connected = false, from lines-with-origins/not-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.not_arcConnectedSpace_lineWithOrigins
-- line-power-set-many-origins: closed-retracts = false, from lines-with-origins/not-closed-retracts, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.ClosedRetracts (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.WithOrigins.not_closedRetracts
-- line-power-set-many-origins: countable-extent = false, from lines-with-origins/not-countable-extent, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(∀ s : Set (TopologyByExample.LineWithOrigins I), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  exact TopologyByExample.LineWithOrigins.not_countableExtent
-- line-power-set-many-origins: countably-paracompact = false, from lines-with-origins/not-countably-paracompact, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_countablyParacompactSpace
-- line-power-set-many-origins: cut-point-space = false, from lines-with-origins/not-cut-point-space, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.CutPointSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.CutMore.not_origins
-- line-power-set-many-origins: finite-dimensional = false, from lines-with-origins/not-finite-dimensional, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.FiniteDimensionalSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_finiteDimensional
-- line-power-set-many-origins: locally-relatively-compact = false, from lines-with-origins/not-locally-relatively-compact, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_locallyRelativelyCompactSpace
-- line-power-set-many-origins: pseudocompact = false, from lines-with-origins/not-pseudocompact, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_pseudocompactSpace
-- line-power-set-many-origins: semi-hausdorff = false, from lines-with-origins/not-semi-hausdorff, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.SemiHausdorffSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_semiHausdorff
-- line-power-set-many-origins: semiregular = false, from lines-with-origins/not-semiregular, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.SemiregularSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_semiregularSpace
-- line-power-set-many-origins: simply-connected = false, from lines-with-origins/not-simply-connected, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(SimplyConnectedSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.HomotopyMore.lines
-- line-power-set-many-origins: path-connected = true, from lines-with-origins/path-connected, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.pathPreconnectedSpace
-- line-power-set-many-origins: separable = true, from lines-with-origins/separable, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologicalSpace.SeparableSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.separableSpace
-- line-power-set-many-origins: sigma-locally-finite-k-network = true, from lines-with-origins/sigma-locally-finite-k-network, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.SigmaLocallyFiniteKNetwork (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.sigmaLocallyFiniteKNetwork
-- line-power-set-many-origins: t1 = true, from lines-with-origins/t1, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    T1Space (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.t1Space
-- line-power-set-many-origins: cardinality-2-to-c = true
public theorem cert08d9c996a117e2e5 : Cardinal.mk (TopologyByExample.LineWithOrigins (Set ℝ)) = 2 ^ Cardinal.continuum :=
    TopologyByExample.ManyOriginsCardinality.cardinal
-- line-power-set-many-origins: cardinality-at-most-2-to-c = true
public theorem cert699f005136bae83e : Cardinal.mk (TopologyByExample.LineWithOrigins (Set ℝ)) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.ManyOriginsCardinality.atMost
-- line-power-set-many-origins: cardinality-c = false
public theorem cert9378e2dbd179b240 : ¬(Cardinal.mk (TopologyByExample.LineWithOrigins (Set ℝ)) = Cardinal.continuum) :=
    TopologyByExample.ManyOriginsCardinality.not_continuum
-- line-power-set-many-origins: cardinality-less-than-c = false
public theorem cert5aca13a5a0bcf7b5 : ¬(Cardinal.mk (TopologyByExample.LineWithOrigins (Set ℝ)) < Cardinal.continuum) :=
    TopologyByExample.ManyOriginsCardinality.not_less
-- line-power-set-many-origins: closed-discrete-continuum = true
public theorem cert13dbcf0b33ef01ce : ∃ s : Set (TopologyByExample.LineWithOrigins (Set ℝ)), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.CoverMore.origins
-- line-power-set-many-origins: weight-at-most-c = false
public theorem cert96d0ee26770d74ae : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.LineWithOrigins (Set ℝ))) :=
    TopologyByExample.ManyOriginsCardinality.not_weightAtMostContinuum
-- Result line-power-set-many-origins/cardinality: Cardinality
noncomputable example := @TopologyByExample.ManyOriginsCardinality.cardinal
assert_standard_axioms TopologyByExample.ManyOriginsCardinality.cardinal
-- line-two-origins
noncomputable example : TopologicalSpace (TopologyByExample.LineWithOrigins Bool) := inferInstance
-- member line-two-origins of lines-with-origins: hypothesis finite, nontrivial; witness I := Bool
example : Finite Bool :=
    inferInstance
example : Nontrivial Bool :=
    inferInstance
-- line-two-origins: baire = true, from lines-with-origins/baire, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    BaireSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.baireSpace
-- line-two-origins: countable-dimensional = true, from lines-with-origins/countable-dimensional, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologyByExample.CountableDimensionalSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.countableDimensional
-- line-two-origins: countably-metacompact = true, from lines-with-origins/countably-metacompact, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologyByExample.CountablyMetacompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.countablyMetacompactSpace
-- line-two-origins: cozero-complemented = true, from lines-with-origins/cozero-complemented, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologyByExample.CozeroComplementedSpace (TopologyByExample.LineWithOrigins I) := by
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.CozeroMore.lines
-- line-two-origins: developable = true, from lines-with-origins/developable, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologyByExample.Develop.Developable (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.Develop.lines
-- line-two-origins: finite-dimensional = true, from lines-with-origins/finite-dimensional, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologyByExample.FiniteDimensionalSpace (TopologyByExample.LineWithOrigins I) := by
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.LineWithOrigins.finiteDimensional
-- line-two-origins: first-countable = true, from lines-with-origins/first-countable, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    FirstCountableTopology (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.firstCountableTopology
-- line-two-origins: fixed-point-property = false, from lines-with-origins/fixed-point-property, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.FixedPointProperty (TopologyByExample.LineWithOrigins I)) := by
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_fixedPointProperty
-- line-two-origins: has-countable-dispersion-set = true, from lines-with-origins/has-countable-dispersion-set, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologyByExample.HasCountableDispersionSet (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.FamilyMainClosures.lineWithOrigins_hasCountableDispersionSet
-- line-two-origins: has-cut-point = true, from lines-with-origins/has-cut-point, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologyByExample.HasCutPoint (TopologyByExample.LineWithOrigins I) := by
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.CutMore.origins
-- line-two-origins: hereditarily-paracompact = true, from lines-with-origins/hereditarily-paracompact, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.CoverMore.lines
-- line-two-origins: locally-arc-connected = true, from lines-with-origins/locally-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.locallyArcConnectedSpace_lineWithOrigins
-- line-two-origins: locally-compact = true, from lines-with-origins/locally-compact, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    LocallyCompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.locallyCompactSpace
-- line-two-origins: locally-one-euclidean = true, from lines-with-origins/locally-one-euclidean, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins I) ℝ := by
  exact TopologyByExample.LocalModels.line_origins
-- line-two-origins: locally-relatively-compact = true, from lines-with-origins/locally-relatively-compact, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.locallyRelativelyCompactSpace
-- line-two-origins: nonempty = true, from lines-with-origins/nonempty, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    Nonempty (TopologyByExample.LineWithOrigins I) := by
  have h_nonempty : Nonempty I := inferInstance
  exact inferInstance
-- line-two-origins: arc-connected = false, from lines-with-origins/not-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.not_arcConnectedSpace_lineWithOrigins
-- line-two-origins: closed-retracts = false, from lines-with-origins/not-closed-retracts, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.ClosedRetracts (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.WithOrigins.not_closedRetracts
-- line-two-origins: cut-point-space = false, from lines-with-origins/not-cut-point-space, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.CutPointSpace (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.CutMore.not_origins
-- line-two-origins: pseudocompact = false, from lines-with-origins/not-pseudocompact, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_pseudocompactSpace
-- line-two-origins: semi-hausdorff = false, from lines-with-origins/not-semi-hausdorff, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.SemiHausdorffSpace (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.LineWithOrigins.not_semiHausdorff
-- line-two-origins: semiregular = false, from lines-with-origins/not-semiregular, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.SemiregularSpace (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.LineWithOrigins.not_semiregularSpace
-- line-two-origins: simply-connected = false, from lines-with-origins/not-simply-connected, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    ¬(SimplyConnectedSpace (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.HomotopyMore.lines
-- line-two-origins: paracompact = true, from lines-with-origins/paracompact, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    ParacompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.paracompactSpace
-- line-two-origins: path-connected = true, from lines-with-origins/path-connected, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.pathPreconnectedSpace
-- line-two-origins: second-countable = true, from lines-with-origins/second-countable, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    SecondCountableTopology (TopologyByExample.LineWithOrigins I) := by
  have h_countable : Countable I := inferInstance
  exact TopologyByExample.LineWithOrigins.secondCountableTopology
-- line-two-origins: separable = true, from lines-with-origins/separable, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    TopologicalSpace.SeparableSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.separableSpace
-- line-two-origins: t1 = true, from lines-with-origins/t1, for every parameter of the hypothesis
example (I : Type u) [h_finite : Finite I] [h_nontrivial : Nontrivial I] :
    T1Space (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.t1Space
-- line-two-origins: coherent = false
public theorem certd094fa171c097ede : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) :=
    TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
-- line-two-origins: compact-open-basis = false
public theorem cert96b583718cc72a56 : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) :=
    TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
-- line-two-origins: sober = true
public theorem cert0c84dc9f937659d5 : TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool) :=
    TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_soberSpace
-- Condition nontrivial of line-two-origins
public theorem certf72233c7c2601006 : Nontrivial (TopologyByExample.LineWithOrigins Bool) :=
    (TopologyByExample.WithOrigins.chart_injective (p := (0 : ℝ)) false).nontrivial
-- line-uncountably-many-origins
noncomputable example : TopologicalSpace (TopologyByExample.LineWithOrigins ℝ) := inferInstance
-- member line-uncountably-many-origins of lines-with-origins: hypothesis uncountable; witness I := ℝ
example : Uncountable ℝ :=
    inferInstance
-- line-uncountably-many-origins: baire = true, from lines-with-origins/baire, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    BaireSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.baireSpace
-- line-uncountably-many-origins: countable-dimensional = true, from lines-with-origins/countable-dimensional, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.CountableDimensionalSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.countableDimensional
-- line-uncountably-many-origins: countably-metacompact = true, from lines-with-origins/countably-metacompact, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.CountablyMetacompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.countablyMetacompactSpace
-- line-uncountably-many-origins: cozero-complemented = true, from lines-with-origins/cozero-complemented, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.CozeroComplementedSpace (TopologyByExample.LineWithOrigins I) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.CozeroMore.lines
-- line-uncountably-many-origins: developable = true, from lines-with-origins/developable, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.Develop.Developable (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.Develop.lines
-- line-uncountably-many-origins: first-countable = true, from lines-with-origins/first-countable, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    FirstCountableTopology (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.firstCountableTopology
-- line-uncountably-many-origins: fixed-point-property = false, from lines-with-origins/fixed-point-property, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.FixedPointProperty (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_fixedPointProperty
-- line-uncountably-many-origins: has-countable-dispersion-set = true, from lines-with-origins/has-countable-dispersion-set, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.HasCountableDispersionSet (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.FamilyMainClosures.lineWithOrigins_hasCountableDispersionSet
-- line-uncountably-many-origins: has-cut-point = true, from lines-with-origins/has-cut-point, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.HasCutPoint (TopologyByExample.LineWithOrigins I) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.CutMore.origins
-- line-uncountably-many-origins: locally-arc-connected = true, from lines-with-origins/locally-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.locallyArcConnectedSpace_lineWithOrigins
-- line-uncountably-many-origins: locally-compact = true, from lines-with-origins/locally-compact, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    LocallyCompactSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.locallyCompactSpace
-- line-uncountably-many-origins: locally-one-euclidean = true, from lines-with-origins/locally-one-euclidean, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins I) ℝ := by
  exact TopologyByExample.LocalModels.line_origins
-- line-uncountably-many-origins: nonempty = true, from lines-with-origins/nonempty, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    Nonempty (TopologyByExample.LineWithOrigins I) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact inferInstance
-- line-uncountably-many-origins: arc-connected = false, from lines-with-origins/not-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.not_arcConnectedSpace_lineWithOrigins
-- line-uncountably-many-origins: closed-retracts = false, from lines-with-origins/not-closed-retracts, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.ClosedRetracts (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.WithOrigins.not_closedRetracts
-- line-uncountably-many-origins: countable-extent = false, from lines-with-origins/not-countable-extent, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(∀ s : Set (TopologyByExample.LineWithOrigins I), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  exact TopologyByExample.LineWithOrigins.not_countableExtent
-- line-uncountably-many-origins: countably-paracompact = false, from lines-with-origins/not-countably-paracompact, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_countablyParacompactSpace
-- line-uncountably-many-origins: cut-point-space = false, from lines-with-origins/not-cut-point-space, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.CutPointSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.CutMore.not_origins
-- line-uncountably-many-origins: finite-dimensional = false, from lines-with-origins/not-finite-dimensional, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.FiniteDimensionalSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_finiteDimensional
-- line-uncountably-many-origins: locally-relatively-compact = false, from lines-with-origins/not-locally-relatively-compact, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_locallyRelativelyCompactSpace
-- line-uncountably-many-origins: pseudocompact = false, from lines-with-origins/not-pseudocompact, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  have h_nonempty : Nonempty I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_pseudocompactSpace
-- line-uncountably-many-origins: semi-hausdorff = false, from lines-with-origins/not-semi-hausdorff, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.SemiHausdorffSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_semiHausdorff
-- line-uncountably-many-origins: semiregular = false, from lines-with-origins/not-semiregular, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.SemiregularSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_semiregularSpace
-- line-uncountably-many-origins: simply-connected = false, from lines-with-origins/not-simply-connected, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(SimplyConnectedSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.HomotopyMore.lines
-- line-uncountably-many-origins: path-connected = true, from lines-with-origins/path-connected, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.pathPreconnectedSpace
-- line-uncountably-many-origins: separable = true, from lines-with-origins/separable, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologicalSpace.SeparableSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.separableSpace
-- line-uncountably-many-origins: sigma-locally-finite-k-network = true, from lines-with-origins/sigma-locally-finite-k-network, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    TopologyByExample.SigmaLocallyFiniteKNetwork (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.sigmaLocallyFiniteKNetwork
-- line-uncountably-many-origins: t1 = true, from lines-with-origins/t1, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    T1Space (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.LineWithOrigins.t1Space
-- line-uncountably-many-origins: cardinality-c = true
public theorem cert05fafd755e484db4 : Cardinal.mk (TopologyByExample.LineWithOrigins ℝ) = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.lineContinuumOrigins
-- list-wedge-deleted-plank-bouquet
noncomputable example : TopologicalSpace TopologyByExample.ListWedge.Plank := inferInstance
-- list-wedge-deleted-plank-bouquet: cardinality-c = true
public theorem certdd0070a249d48326 : Cardinal.mk TopologyByExample.ListWedge.Plank = Cardinal.continuum :=
    TopologyByExample.ListWedge.Plank.cardinal_eq_continuum
-- list-wedge-deleted-plank-bouquet: countable-chain-condition = false
public theorem cert35d469630680b62a : ¬(∀ S : Set (Set TopologyByExample.ListWedge.Plank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ListWedge.Plank.not_ccc
-- list-wedge-deleted-plank-bouquet: fixed-point-property = false
public theorem cert322ae6d8b14c7e69 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ListWedge.Plank) :=
    TopologyByExample.ListWedge.Plank.not_fixedPointProperty
-- list-wedge-deleted-plank-bouquet: has-dispersion-point = true
public theorem cert60bfab20281a4361 : TopologyByExample.HasDispersionPoint TopologyByExample.ListWedge.Plank :=
    TopologyByExample.ListWedge.Plank.hasDispersionPoint
-- list-wedge-deleted-plank-bouquet: pseudocompact = false
public theorem cert5efc786136a8ee36 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ListWedge.Plank) :=
    TopologyByExample.ListWedge.Plank.not_pseudocompactSpace
-- list-wedge-deleted-plank-bouquet: t1 = true
public theorem cert5b6c44d29ce3246b : T1Space TopologyByExample.ListWedge.Plank :=
    inferInstance
-- Condition nonempty of list-wedge-deleted-plank-bouquet
public theorem cert07cb6048ba523344 : Nonempty TopologyByExample.ListWedge.Plank :=
    inferInstance
-- miller-biconnected-set
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.MillerBiconnectedSet := inferInstance
-- miller-biconnected-set: biconnected = true
public theorem cert45fb2d0ececf43bf (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet :=
    TopologyByExample.MillerBiconnectedSet.biconnectedSpace required_pos_ch
-- miller-biconnected-set: completely-metrizable = false
public theorem cert6141c126806c63c0 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MillerBiconnectedSet) :=
    TopologyByExample.MillerBiconnectedSet.not_isCompletelyMetrizableSpace required_pos_ch
-- miller-biconnected-set: embeddable-in-euclidean-space = true
public theorem cert8e18061b8d664271 (_required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.EuclideanEmbeddable TopologyByExample.MillerBiconnectedSet :=
    TopologyByExample.EuclideanEmbeddable.planar_subspace
-- miller-biconnected-set: has-countable-dispersion-set = true
public theorem cert129c786d11121747 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet TopologyByExample.MillerBiconnectedSet :=
    TopologyByExample.MillerBiconnectedSet.hasCountableDispersionSet required_pos_ch
-- miller-biconnected-set: has-dispersion-point = false
public theorem cert7aa0acba6e1d8eb2 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.MillerBiconnectedSet) :=
    TopologyByExample.MillerBiconnectedSet.not_hasDispersionPoint required_pos_ch
-- miller-biconnected-set: metrizable = true
public theorem certee93c0f86643a4e8 (_required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet :=
    TopologyByExample.MillerBiconnectedSet.metrizableSpace
-- miller-biconnected-set: second-countable = true
public theorem cert8b5b819da94ac550 (_required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology TopologyByExample.MillerBiconnectedSet :=
    TopologyByExample.MillerBiconnectedSet.secondCountableTopology
-- Condition nonempty of miller-biconnected-set
public theorem cert2b51c367aed7bc93 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty TopologyByExample.MillerBiconnectedSet :=
    TopologyByExample.MillerBiconnectedSet.nonempty required_pos_ch
-- Condition nontrivial of miller-biconnected-set
public theorem cert7d9447f6a4106282 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial TopologyByExample.MillerBiconnectedSet :=
    TopologyByExample.MillerBiconnectedSet.nontrivial required_pos_ch
-- miller-franklin-power-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) := inferInstance
-- miller-franklin-power-attachment: biconnected = true
public theorem certab83bfb3ccd52ed4 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerFranklinPower.biconnectedSpace required_pos_ch
-- miller-franklin-power-attachment: completely-normal = false
public theorem cert4a8e9e3b0c90f93b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerFranklinPower.not_completelyNormalSpace required_pos_ch
-- miller-franklin-power-attachment: countably-metacompact = true
public theorem certefc421929ca02d69 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerFranklinPower.countablyMetacompactSpace required_pos_ch
-- miller-franklin-power-attachment: first-countable = true
public theorem cert419566e884446718 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerFranklinPower_firstCountableTopology required_pos_ch
-- miller-franklin-power-attachment: has-countable-dispersion-set = true
public theorem cert0d5e1efbd4356013 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerFranklinPower_hasCountableDispersionSet required_pos_ch
-- miller-franklin-power-attachment: has-dispersion-point = false
public theorem certd2982f1e37140be6 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerFranklinPower.not_hasDispersionPoint required_pos_ch
-- miller-franklin-power-attachment: limit-point-compact = false
public theorem certdac9130575bc5578 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(∀ s : Set (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerFranklinPower_not_limitPointCompact required_pos_ch
-- miller-franklin-power-attachment: normal = true
public theorem certc303a818046adf10 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : NormalSpace (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerFranklinPower.normalSpace required_pos_ch
-- miller-franklin-power-attachment: paracompact = false
public theorem cert1516715451fce18f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ParacompactSpace (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch)) :=
    TopologyByExample.CompactParacompactProfiles.millerFranklinPower_not_paracompactSpace required_pos_ch
-- miller-franklin-power-attachment: separable = true
public theorem cert7d1a5d2d3b38a591 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerFranklinPower_separableSpace required_pos_ch
-- miller-franklin-power-attachment: t2 = true
public theorem cert0ab49015be7b00d8 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerFranklinPower.t2Space required_pos_ch
-- Condition nonempty of miller-franklin-power-attachment
public theorem certbcb5c96a86088d4e (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerFranklinPower.nonempty required_pos_ch
-- Condition nontrivial of miller-franklin-power-attachment
public theorem cert839d5d082c981f3a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerFranklinPower.nontrivial required_pos_ch
-- miller-nyikos-non-urysohn-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-non-urysohn-blowup: biconnected = true
public theorem cert1a4adfb4f4068a2a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosNonUrysohnBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: countably-metacompact = false
public theorem cert823e7b29cf385ebf (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosNonUrysohnBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: first-countable = true
public theorem cert240cf3b36030e5e5 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosNonUrysohnBlowUp.firstCountableTopology required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: has-countable-dispersion-set = true
public theorem certa3f94c95229c63fd (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosNonUrysohnBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: has-dispersion-point = false
public theorem certabeb086186339534 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosNonUrysohnBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: lindelof = false
public theorem certf7477ed2f964f553 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosNonUrysohnBlowUp.not_lindelofSpace required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: pseudocompact = false
public theorem cert5754e44ce18ca270 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosNonUrysohnBlowUp.not_pseudocompactSpace required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: semiregular = true
public theorem cert4c99e01718c50342 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SemiregularSpace (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosNonUrysohnBlowUp.semiregularSpace required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: separable = true
public theorem cert3141c192867c9ee7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosNonUrysohnBlowUp.separableSpace required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: strongly-connected = false
public theorem cert23f3f9ef6212e91e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosNonUrysohnBlowUp.not_stronglyConnectedSpace required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: t2 = true
public theorem cert7205994f7d9f3373 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosNonUrysohnBlowUp.t2Space required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: urysohn = false
public theorem cert7e04c0a8770dcd74 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosNonUrysohnBlowUp.not_t25Space required_pos_diamond
-- Condition nonempty of miller-nyikos-non-urysohn-blowup
public theorem certd92f9dfab1db361c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosNonUrysohnBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-non-urysohn-blowup
public theorem cert2d543e567edd53de (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosNonUrysohnBlowUp.nontrivial required_pos_diamond
-- miller-power-corkscrew-blowup
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) := inferInstance
-- miller-power-corkscrew-blowup: biconnected = true
public theorem cert1c92ff9b7835f341 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.biconnectedSpace required_pos_ch
-- miller-power-corkscrew-blowup: cardinality-c = false
public theorem certc3ebb11fe9bea50f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) = Cardinal.continuum) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.corkscrew_not_card_c required_pos_ch
-- miller-power-corkscrew-blowup: countable-tightness = false
public theorem cert6b81b484406d102a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.corkscrew_not_countablyTightSpace required_pos_ch
-- miller-power-corkscrew-blowup: countably-metacompact = false
public theorem certd68f09641c807d77 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.not_countablyMetacompactSpace required_pos_ch
-- miller-power-corkscrew-blowup: functionally-hausdorff = false
public theorem cert64e61313ddec6007 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.not_functionallyHausdorffSpace required_pos_ch
-- miller-power-corkscrew-blowup: has-countable-dispersion-set = true
public theorem cert1da1ee5eca7cc0d0 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.corkscrew_hasCountableDispersionSet required_pos_ch
-- miller-power-corkscrew-blowup: has-dispersion-point = false
public theorem certc1905a5f0c4438d6 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.not_hasDispersionPoint required_pos_ch
-- miller-power-corkscrew-blowup: pseudocompact = false
public theorem certe4f4ecc0afbfaafd (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.corkscrew_not_pseudocompactSpace required_pos_ch
-- miller-power-corkscrew-blowup: regular = true
public theorem certe837f8383ee194b8 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : RegularSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.regularSpace required_pos_ch
-- miller-power-corkscrew-blowup: separable = true
public theorem cert7c52e2a46cab0ce7 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.corkscrew_separableSpace required_pos_ch
-- miller-power-corkscrew-blowup: sequentially-discrete = false
public theorem cert315a2c9a11ae0cab (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.corkscrew_not_sequentiallyDiscreteSpace required_pos_ch
-- miller-power-corkscrew-blowup: strongly-connected = false
public theorem certeefd47b4786546c4 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.not_stronglyConnectedSpace required_pos_ch
-- miller-power-corkscrew-blowup: t2 = true
public theorem cert52402d7658786f3e (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.t2Space required_pos_ch
-- Condition nonempty of miller-power-corkscrew-blowup
public theorem cert6b55282e8b4e0a20 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.nonempty required_pos_ch
-- Condition nontrivial of miller-power-corkscrew-blowup
public theorem cert9947d29e17addab7 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.nontrivial required_pos_ch
-- omega-one-arens-fort
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneArensFort := inferInstance
-- omega-one-arens-fort: p-space = true
public theorem certbadef1af6da4ddab : TopologyByExample.PSpace TopologyByExample.OmegaOneArensFort :=
    inferInstance
-- omega-one-arens-fort: radial = false
public theorem certaa912a507e269a4f : ¬(TopologyByExample.RadialSpace TopologyByExample.OmegaOneArensFort) :=
    TopologyByExample.OmegaOneArensFort.not_radialSpace
-- omega-one-arens-fort: t2 = true
public theorem cert9743270cde1bb000 : T2Space TopologyByExample.OmegaOneArensFort :=
    inferInstance
-- omega-one-arens-fort: countable-chain-condition = false
public theorem cert96159dd474ef687a : ¬(∀ S : Set (Set TopologyByExample.OmegaOneArensFort), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.omegaArens_cellularity))
-- omega-one-arens-fort: countable-extent = false
public theorem cert04fca0a6e4a3b88c : ¬(∀ s : Set TopologyByExample.OmegaOneArensFort, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.omegaArens_extent))
-- omega-one-arens-fort: countable-pi-character = false
public theorem cert93195657619554fd : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOneArensFort) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.omegaArens_piCharacter))
-- omega-one-arens-fort: first-countable = false
public theorem certb5b75c1102fb10fb : ¬(FirstCountableTopology TopologyByExample.OmegaOneArensFort) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_trans Cardinal.aleph0_lt_aleph_one (lt_of_lt_of_le (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num)) TopologyByExample.Cardinals.Standard.aleph_two_le_dominatingOne)) TopologyByExample.Cardinals.Standard.omegaArens_character.ge))
-- omega-one-arens-fort: density-at-most-c = true
public theorem cert20d0e86116e7dab4 : TopologyByExample.Cardinals.density TopologyByExample.OmegaOneArensFort ≤ Cardinal.continuum :=
    (TopologyByExample.Cardinals.density_le_piWeight _).trans (TopologyByExample.Cardinals.Standard.omegaArens_piWeight.trans Cardinal.aleph_one_le_continuum)
-- omega-one-arens-fort: cardinality-aleph-one = true
public theorem certc7de9cf4319fb31e : Cardinal.mk TopologyByExample.OmegaOneArensFort = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.omegaArens_size
-- Condition nonempty of omega-one-arens-fort
public theorem cert69bd74e2dce2a261 : Nonempty TopologyByExample.OmegaOneArensFort :=
    TopologyByExample.OmegaOneArensFort.instNonempty
-- Condition nontrivial of omega-one-arens-fort
public theorem certd77d75500c24d7b4 : Nontrivial TopologyByExample.OmegaOneArensFort :=
    TopologyByExample.OmegaOneArensFort.instNontrivial
-- omega-one-tail-bernstein-indiscrete
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete := inferInstance
-- omega-one-tail-bernstein-indiscrete: arc-connected = false
public theorem cert5ac9a7975624547f : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.not_arcConnectedSpace
-- omega-one-tail-bernstein-indiscrete: biconnected = false
public theorem cert8dcb197b1834ab50 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.not_biconnectedSpace
-- omega-one-tail-bernstein-indiscrete: cardinality-c = true
public theorem certa0dca5045234f3c7 : Cardinal.mk TopologyByExample.OmegaOneTailBernsteinIndiscrete = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.BernsteinIndiscrete.card_c
-- omega-one-tail-bernstein-indiscrete: coherent = true
public theorem cert1ed07393c054ddeb : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.BernsteinIndiscrete.coherent
-- omega-one-tail-bernstein-indiscrete: compact = false
public theorem certe60df232a51e5055 : ¬(CompactSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.not_compactSpace
-- omega-one-tail-bernstein-indiscrete: completely-normal = true
public theorem certf0c27aa0b6781b01 : CompletelyNormalSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.completelyNormalSpace
-- omega-one-tail-bernstein-indiscrete: contractible = true
public theorem cert82955caa7bdc1691 : ContractibleSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-bernstein-indiscrete: countably-compact = true
public theorem cert5d788c27cdbae0d6 : CountablyCompactSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.countablyCompactSpace
-- omega-one-tail-bernstein-indiscrete: finitely-many-orbits = false
public theorem cert41b482f0a99bf214 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-bernstein-indiscrete: first-countable = true
public theorem cert7bd162d6f1f39054 : FirstCountableTopology TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.BernsteinIndiscrete.firstCountable
-- omega-one-tail-bernstein-indiscrete: h-space = true
public theorem cert6f7996204ffadc54 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-bernstein-indiscrete: has-countable-dispersion-set = false
public theorem cert87cdd4ac9817add8 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-bernstein-indiscrete: homeomorphism-fixed-point-property = true
public theorem certc2d0e2d9f6394c8f : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-bernstein-indiscrete: locally-compact = false
public theorem certd2030b8d25d7bc0f : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.BernsteinIndiscrete.not_locallyCompact
-- omega-one-tail-bernstein-indiscrete: locally-connected = true
public theorem certc9bf48de071579e2 : LocallyConnectedSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.locallyConnectedSpace
-- omega-one-tail-bernstein-indiscrete: locally-path-connected = false
public theorem certa3b1fb85a6ed5624 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.not_locallyPathConnectedSpace
-- omega-one-tail-bernstein-indiscrete: locally-relatively-compact = false
public theorem cert10f3a50ed6932ed8 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-bernstein-indiscrete: omega-bounded = false
public theorem cert96ce600e303c3b2f : ¬(∀ s : Set TopologyByExample.OmegaOneTailBernsteinIndiscrete, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-bernstein-indiscrete: regular = false
public theorem certee8918ea5b1ff702 : ¬(RegularSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.not_regularSpace
-- omega-one-tail-bernstein-indiscrete: second-category = true
public theorem certbdf8928b1cc601f3 : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.BernsteinIndiscrete.secondCategory
-- omega-one-tail-bernstein-indiscrete: semiregular = false
public theorem certcec513d46fde8f77 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-bernstein-indiscrete: separable = true
public theorem cert218af7b978574ca3 : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.BernsteinIndiscrete.separable
-- omega-one-tail-bernstein-indiscrete: sequentially-compact = true
public theorem certedadfd49bc63c166 : SeqCompactSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-bernstein-indiscrete: t0 = false
public theorem cert55162722d4acae2b : ¬(T0Space TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.not_t0Space
-- omega-one-tail-bernstein-indiscrete: ultraconnected = true
public theorem certb006a8ad50f0c68e : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.ultraconnectedSpace
-- omega-one-tail-bernstein-indiscrete: weakly-locally-compact = true
public theorem certf49a9212c5c38d7d : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-bernstein-indiscrete: weight-at-most-c = true
public theorem certb68392e136951a0e : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_secondCountable.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-bernstein-indiscrete: hereditarily-separable = true
public theorem certa069dde0a148d8bd : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-bernstein-indiscrete
public theorem cert7b92ce2ceaf036ff : Nonempty TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.nonempty
-- Condition nontrivial of omega-one-tail-bernstein-indiscrete
public theorem certb2e7c5648b75ea1d : Nontrivial TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.nontrivial
-- omega-one-tail-indiscrete-loop-circle
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle := inferInstance
-- omega-one-tail-indiscrete-loop-circle: arc-connected = true
public theorem certbfc72c32729d57a4 : TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.arcConnectedSpace
-- omega-one-tail-indiscrete-loop-circle: biconnected = false
public theorem cert3032858280ffdbdd : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.not_biconnectedSpace
-- omega-one-tail-indiscrete-loop-circle: cardinality-c = true
public theorem certf52af533ecb874d9 : Cardinal.mk TopologyByExample.OmegaOneTailIndiscreteLoopCircle = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscreteLoopCircle.card_c
-- omega-one-tail-indiscrete-loop-circle: coherent = true
public theorem cert311b2d9c0e859e57 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscreteLoopCircle.coherent
-- omega-one-tail-indiscrete-loop-circle: compact = false
public theorem certe93dc7c8e229556d : ¬(CompactSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.not_compactSpace
-- omega-one-tail-indiscrete-loop-circle: completely-normal = true
public theorem cert3cd7d9e08d98f105 : CompletelyNormalSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.completelyNormalSpace
-- omega-one-tail-indiscrete-loop-circle: contractible = true
public theorem cert4a9cc6ca8abeddec : ContractibleSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-indiscrete-loop-circle: countably-compact = true
public theorem cert40bdd4b67f1a3fd4 : CountablyCompactSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.countablyCompactSpace
-- omega-one-tail-indiscrete-loop-circle: extremally-disconnected = false
public theorem cert0ba641ce2b386274 : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscreteLoopCircle.not_extremallyDisconnected
-- omega-one-tail-indiscrete-loop-circle: finitely-many-orbits = false
public theorem certd3801bf5008f10af : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-indiscrete-loop-circle: first-countable = true
public theorem cert79ebeb1df17d2a09 : FirstCountableTopology TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscreteLoopCircle.firstCountable
-- omega-one-tail-indiscrete-loop-circle: h-space = true
public theorem cert275afd428428179f : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-indiscrete-loop-circle: has-countable-dispersion-set = false
public theorem cert42a971fdb9c58b41 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-indiscrete-loop-circle: homeomorphism-fixed-point-property = true
public theorem cert946b19cfbdfd22c9 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-indiscrete-loop-circle: locally-arc-connected = false
public theorem cert2023247c6e746cc5 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.not_locallyArcConnectedSpace
-- omega-one-tail-indiscrete-loop-circle: locally-compact = true
public theorem certa3c54cc98bb7d301 : LocallyCompactSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscreteLoopCircle.locallyCompact
-- omega-one-tail-indiscrete-loop-circle: locally-path-connected = true
public theorem cert0120fc7e4631d534 : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.locallyPathConnectedSpace
-- omega-one-tail-indiscrete-loop-circle: locally-relatively-compact = false
public theorem certdc4a36ba012fcde5 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-indiscrete-loop-circle: omega-bounded = false
public theorem cert4c116efe8425938c : ¬(∀ s : Set TopologyByExample.OmegaOneTailIndiscreteLoopCircle, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-indiscrete-loop-circle: regular = false
public theorem cert3f86b529789e5770 : ¬(RegularSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.not_regularSpace
-- omega-one-tail-indiscrete-loop-circle: second-category = true
public theorem certa18cdf8e08d4fdab : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscreteLoopCircle.secondCategory
-- omega-one-tail-indiscrete-loop-circle: semiregular = false
public theorem cert9db1e0e858dd17fc : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-indiscrete-loop-circle: separable = true
public theorem cert947fa4047a68c48a : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscreteLoopCircle.separable
-- omega-one-tail-indiscrete-loop-circle: sequentially-compact = true
public theorem cert0d707fceb10a633b : SeqCompactSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-indiscrete-loop-circle: t0 = false
public theorem cert3b10f6048499f34b : ¬(T0Space TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.not_t0Space
-- omega-one-tail-indiscrete-loop-circle: ultraconnected = true
public theorem cert226854c583bca6fd : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.ultraconnectedSpace
-- omega-one-tail-indiscrete-loop-circle: weakly-locally-compact = true
public theorem certb78d653d32a02fa9 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-indiscrete-loop-circle: weight-at-most-c = true
public theorem certdf094e49686aa6c1 : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_loop.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-indiscrete-loop-circle: hereditarily-separable = true
public theorem cert309f9fa7241793ca : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_loop (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-indiscrete-loop-circle
public theorem certd5325096817a456d : Nonempty TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.nonempty
-- Condition nontrivial of omega-one-tail-indiscrete-loop-circle
public theorem cert932c122f798da0f0 : Nontrivial TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.nontrivial
-- omega-one-tail-novak-indiscrete
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailNovakIndiscrete := inferInstance
-- omega-one-tail-novak-indiscrete: arc-connected = false
public theorem cert2b53a4e4a659f9a1 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.not_arcConnectedSpace
-- omega-one-tail-novak-indiscrete: biconnected = false
public theorem cert20543f964582e308 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.not_biconnectedSpace
-- omega-one-tail-novak-indiscrete: cardinality-at-most-2-to-c = true
public theorem cert2f890ed2127d5c5b : Cardinal.mk TopologyByExample.OmegaOneTailNovakIndiscrete ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.NovakIndiscrete.card_at_most_2_to_c
-- omega-one-tail-novak-indiscrete: cardinality-c = false
public theorem certe35c6953d992edb7 : ¬(Cardinal.mk TopologyByExample.OmegaOneTailNovakIndiscrete = Cardinal.continuum) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.NovakIndiscrete.not_card_c
-- omega-one-tail-novak-indiscrete: cardinality-less-than-c = false
public theorem certae412fb9efa4c269 : ¬(Cardinal.mk TopologyByExample.OmegaOneTailNovakIndiscrete < Cardinal.continuum) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.NovakIndiscrete.not_card_lt_c
-- omega-one-tail-novak-indiscrete: coherent = true
public theorem cert7a0fe54ee52cbdce : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.NovakIndiscrete.coherent
-- omega-one-tail-novak-indiscrete: compact = false
public theorem certc22d5661f74dcda8 : ¬(CompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.not_compactSpace
-- omega-one-tail-novak-indiscrete: completely-normal = false
public theorem certa7fba8a908104215 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.not_completelyNormalSpace
-- omega-one-tail-novak-indiscrete: contractible = true
public theorem certd0889751786d8fcd : ContractibleSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-novak-indiscrete: countable-tightness = false
public theorem certed45978e50a61e4a : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.NovakIndiscrete.not_countablyTight
-- omega-one-tail-novak-indiscrete: countably-compact = true
public theorem cert124a82efa3952004 : CountablyCompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.countablyCompactSpace
-- omega-one-tail-novak-indiscrete: finitely-many-orbits = false
public theorem cert91a18eeb043d59a4 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-novak-indiscrete: h-space = true
public theorem cert646f4d9b81e31b5c : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-novak-indiscrete: has-countable-dispersion-set = false
public theorem cert689d5961f35f82fb : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-novak-indiscrete: homeomorphism-fixed-point-property = true
public theorem cert12f53425f29bfb9a : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-novak-indiscrete: locally-compact = false
public theorem cert8dcc14fc3e2f4220 : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.NovakIndiscrete.not_locallyCompact
-- omega-one-tail-novak-indiscrete: locally-connected = false
public theorem cert61e01453aa520d58 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.not_locallyConnectedSpace
-- omega-one-tail-novak-indiscrete: locally-relatively-compact = false
public theorem certf0231ff5b29a3073 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-novak-indiscrete: omega-bounded = false
public theorem cert738be0ed79ff2362 : ¬(∀ s : Set TopologyByExample.OmegaOneTailNovakIndiscrete, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-novak-indiscrete: regular = false
public theorem certddf2b18054c36960 : ¬(RegularSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.not_regularSpace
-- omega-one-tail-novak-indiscrete: second-category = true
public theorem certbd22b92fda653932 : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.NovakIndiscrete.secondCategory
-- omega-one-tail-novak-indiscrete: semiregular = false
public theorem cert21668fe7afd534bf : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-novak-indiscrete: separable = true
public theorem certe97b6d00710786ef : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.NovakIndiscrete.separable
-- omega-one-tail-novak-indiscrete: sequentially-compact = true
public theorem certa772c1c11506fbc0 : SeqCompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-novak-indiscrete: t0 = false
public theorem cert257d628da01143f4 : ¬(T0Space TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.not_t0Space
-- omega-one-tail-novak-indiscrete: ultraconnected = true
public theorem certf33fcb294f1e655f : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.ultraconnectedSpace
-- omega-one-tail-novak-indiscrete: weakly-locally-compact = true
public theorem cert167f88228be7ad35 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-novak-indiscrete: lindelof = false
public theorem cert7672d6beaf03cdd1 : ¬(LindelofSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofDegree_tail.ge))
-- omega-one-tail-novak-indiscrete: cardinality-2-to-c = true
public theorem cert8b3de801af524171 : Cardinal.mk TopologyByExample.OmegaOneTailNovakIndiscrete = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_size
-- omega-one-tail-novak-indiscrete: weight-at-most-c = true
public theorem certb437848781c0d72f : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_weight)
-- omega-one-tail-novak-indiscrete: countable-spread = false
public theorem cert4332fb850fbf8ad1 : ¬(TopologyByExample.CountableSpread TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_spread))
-- omega-one-tail-novak-indiscrete: countable-pi-character = true
public theorem certc7be4fd37e680d0b : TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_piCharacter (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- Condition nonempty of omega-one-tail-novak-indiscrete
public theorem cert9719907fee4859ba : Nonempty TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.nonempty
-- Condition nontrivial of omega-one-tail-novak-indiscrete
public theorem certb54c2d3eaee66d4e : Nontrivial TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.nontrivial
-- opc-cofinite-naturals
noncomputable example : TopologicalSpace (OnePoint (CofiniteTopology ℕ)) := inferInstance
-- opc-cofinite-naturals: second-category = true
public theorem cert902690fd1ac82d96 : ¬ IsMeagre (Set.univ : Set (OnePoint (CofiniteTopology ℕ))) :=
    TopologyByExample.CoreOnePointTransfers.secondCategory_onePoint_cofiniteNat
-- opc-cofinite-naturals: first-countable = true
public theorem cert5bb1c366e05f1a3b : FirstCountableTopology (OnePoint (CofiniteTopology ℕ)) :=
    TopologyByExample.Cardinals.character_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.opc_cofinite_character)
-- Condition nonempty of opc-cofinite-naturals
public theorem cert7b402d920591176f : Nonempty (OnePoint (CofiniteTopology ℕ)) :=
    inferInstance
-- opc-rationals
noncomputable example : TopologicalSpace (OnePoint ℚ) := inferInstance
-- opc-rationals: alpha-4 = false
public theorem cert18ba4504337de1d2 : ¬(TopologyByExample.Alpha.Space .four (OnePoint ℚ)) :=
    TopologyByExample.Alpha.opcRationals
-- opc-rationals: countable-endomorphisms = false
public theorem cert6dab737cb76fe41d : ¬(TopologyByExample.CountableEndomorphisms (OnePoint ℚ)) :=
    TopologyByExample.MoreEndomorphisms.rationals
-- opc-rationals: countable-k-network = true
public theorem cert4f6bc5a0944671c9 : TopologyByExample.CountableKNetwork (OnePoint ℚ) :=
    TopologyByExample.OpcRationals.countableKNetwork
-- opc-rationals: countable = true
public theorem cert1915ca23b449dfe4 : Countable (OnePoint ℚ) :=
    TopologyByExample.OpcRationals.countable
-- opc-rationals: first-countable = false
public theorem cert2167b37cc3e5bd6a : ¬(FirstCountableTopology (OnePoint ℚ)) :=
    TopologyByExample.OpcRationals.not_firstCountableTopology
-- opc-rationals: fixed-point-property = true
public theorem cert73e0d0a3c3dbe5b1 : TopologyByExample.FixedPointProperty (OnePoint ℚ) :=
    TopologyByExample.OpcRationals.fixedPointProperty
-- opc-rationals: frechet-urysohn = true
public theorem cert12e6fad1dbcf79cd : FrechetUrysohnSpace (OnePoint ℚ) :=
    TopologyByExample.OpcRationals.frechet
-- opc-rationals: has-isolated-point = false
public theorem certc29d268472152338 : ¬(TopologyByExample.HasIsolatedPoint (OnePoint ℚ)) :=
    TopologyByExample.OpcRationals.not_hasIsolatedPoint
-- opc-rationals: hereditarily-paracompact = false
public theorem cert77a7aebe037110d1 : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint ℚ)) :=
    TopologyByExample.CoverMore.opc
-- opc-rationals: locally-hausdorff = false
public theorem cert23649061ac6733e5 : ¬(TopologyByExample.LocallyHausdorffSpace (OnePoint ℚ)) :=
    TopologyByExample.LocallyHausdorffSpace.rationals
-- opc-rationals: semi-hausdorff = false
public theorem cert7a98cb683150f412 : ¬(TopologyByExample.SemiHausdorffSpace (OnePoint ℚ)) :=
    TopologyByExample.OpcRationals.not_semiHausdorff
-- opc-rationals: semiregular = false
public theorem cert904f8d23c3364d9f : ¬(TopologyByExample.SemiregularSpace (OnePoint ℚ)) :=
    TopologyByExample.OpcRationals.not_semiregularSpace
-- opc-rationals: strongly-connected = true
public theorem cert58b81c89899ab4e0 : TopologyByExample.StronglyConnectedSpace (OnePoint ℚ) :=
    TopologyByExample.OpcRationals.stronglyConnectedSpace
-- Result opc-rationals/neighbourhoods-of-infinity-dense: Every neighbourhood of $\infty$ is dense
noncomputable example := @TopologyByExample.OpcRationals.dense_of_mem_nhds_infty
assert_standard_axioms TopologyByExample.OpcRationals.dense_of_mem_nhds_infty
-- Result opc-rationals/continuous-maps-constant: Continuous maps to Hausdorff spaces are constant
noncomputable example := @TopologyByExample.OpcRationals.apply_eq_apply
assert_standard_axioms TopologyByExample.OpcRationals.apply_eq_apply
-- Result opc-rationals/dispersion-point: The point $\infty$ is a dispersion point
noncomputable example := @TopologyByExample.OpcRationals.dispersion_point
assert_standard_axioms TopologyByExample.OpcRationals.dispersion_point
-- Condition nonempty of opc-rationals
public theorem cert4f782bb4e0c1366b : Nonempty (OnePoint ℚ) :=
    inferInstance
-- Condition nontrivial of opc-rationals
public theorem certa21b86ab2abd7ef9 : Nontrivial (OnePoint ℚ) :=
    TopologyByExample.OpcRationals.nontrivial
-- rationals-plus-point
noncomputable example : TopologicalSpace (ℚ ⊕ Unit) := inferInstance
-- real-layered-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.RealLayeredSpace.X := inferInstance
-- real-layered-space: abelian-homeomorphism-group = true
public theorem cert607576d92f6c58ad : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X :=
    TopologyByExample.Spaces.RealLayeredSpace.abelian
-- real-layered-space: alexandrov = true
public theorem cert84a202723a0be86b : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X :=
    inferInstance
-- real-layered-space: arc-connected = false
public theorem cert4d8922445b3ec876 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_arcConnectedSpace
-- real-layered-space: cardinality-c = true
public theorem certdfcd2bb379dfef3f : Cardinal.mk TopologyByExample.Spaces.RealLayeredSpace.X = Cardinal.continuum :=
    TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.cardinal_eq_continuum
-- real-layered-space: coherent = false
public theorem cert6e1f4c559dd6448d : ¬(TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_coherentSpace
-- real-layered-space: completely-normal = false
public theorem cert2247abb54e4894a6 : ¬(CompletelyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_completelyNormalSpace
-- real-layered-space: countable-homeomorphism-group = false
public theorem cert1bc4636b52d39ab7 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.Spaces.RealLayeredSpace.not_countableHomeomorphismGroup
-- real-layered-space: has-countable-dispersion-set = false
public theorem certca0905b53d41180a : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_hasCountableDispersionSet
-- real-layered-space: hyperconnected = true
public theorem certb0bff3a3c3587101 : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X :=
    TopologyByExample.Spaces.RealLayeredSpace.hyperconnected
-- real-layered-space: second-category = false
public theorem certbcbb2c2c7d31cc14 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Spaces.RealLayeredSpace.X)) :=
    TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_secondCategory
-- real-layered-space: separable = true
public theorem cert48ee001bc45269a2 : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X :=
    TopologyByExample.Spaces.RealLayeredSpace.separable
-- real-layered-space: sigma-locally-compact = true
public theorem cert381b38bb03b7eb3c : SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X ∧ WeaklyLocallyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X :=
    TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.sigmaLocallyCompactSpace
-- real-layered-space: t0 = true
public theorem cert5f9b7242773015c7 : T0Space TopologyByExample.Spaces.RealLayeredSpace.X :=
    TopologyByExample.Spaces.RealLayeredSpace.t0Space
-- real-layered-space: ultraconnected = true
public theorem cert87036ee69191c4e8 : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X :=
    TopologyByExample.Spaces.RealLayeredSpace.ultraconnected
-- real-layered-space: uniquely-homogeneous = true
public theorem certa9f18b0e1bef38ec : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X :=
    TopologyByExample.Spaces.RealLayeredSpace.unique
-- real-projective-three-space-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PRP3 := inferInstance
-- real-projective-three-space-paired-cylinders: abelian-fundamental-group = true
public theorem cert08402f4fb5153d75 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PRP3 :=
    TopologyByExample.Wild.PRP3.abelian
-- real-projective-three-space-paired-cylinders: compact = true
public theorem certb799d4540f00cd8a : CompactSpace TopologyByExample.Wild.PRP3 :=
    TopologyByExample.Wild.PRP3.compact
-- real-projective-three-space-paired-cylinders: connected = true
public theorem certec443d77a9fb3f27 : PreconnectedSpace TopologyByExample.Wild.PRP3 :=
    TopologyByExample.Wild.PRP3.connected
-- real-projective-three-space-paired-cylinders: cw-complex = true
public theorem cert19d65f7a6875a67b : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PRP3 :=
    TopologyByExample.Wild.PRP3.cw
-- real-projective-three-space-paired-cylinders: euler-characteristic-zero = true
public theorem certb6cfe059ae8a633c : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PRP3 :=
    TopologyByExample.Wild.PRP3.euler
-- real-projective-three-space-paired-cylinders: finite-fundamental-group = true
public theorem certc308c08480b32598 : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PRP3 :=
    TopologyByExample.Wild.PRP3.finite
-- real-projective-three-space-paired-cylinders: finitely-many-orbits = false
public theorem cert9bc68fed9d47146d : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PRP3) :=
    TopologyByExample.Wild.PRP3.orbits
-- real-projective-three-space-paired-cylinders: h-space = true
public theorem cert09f6da00b3469a4d : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PRP3 :=
    TopologyByExample.Wild.PRP3.hspace
-- real-projective-three-space-paired-cylinders: homeomorphism-fixed-point-property = false
public theorem certa90b35edef684d21 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PRP3) :=
    TopologyByExample.Wild.PRP3.hfpp
-- real-projective-three-space-paired-cylinders: simply-connected = false
public theorem certa4056c4d27de10ed : ¬(SimplyConnectedSpace TopologyByExample.Wild.PRP3) :=
    TopologyByExample.Wild.PRP3.simply
-- Condition nonempty of real-projective-three-space-paired-cylinders
public theorem certde9af2b419abfa4e : Nonempty TopologyByExample.Wild.PRP3 :=
    inferInstance
-- rigid-ordered-tree
noncomputable example : TopologicalSpace TopologyByExample.Spaces.OrderedTree.X := inferInstance
-- rigid-ordered-tree: baire = false
public theorem certaeb93dbef9e490b5 : ¬(BaireSpace TopologyByExample.Spaces.OrderedTree.X) :=
    TopologyByExample.Spaces.OrderedTree.notBaire
-- rigid-ordered-tree: cardinality-at-most-2-to-c = false
public theorem cert511528ca23d59d5a : ¬(Cardinal.mk TopologyByExample.Spaces.OrderedTree.X ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.Spaces.OrderedTree.not_mk_le_two_pow_continuum
-- rigid-ordered-tree: countable-chain-condition = false
public theorem cert2cf2679dbcbe002d : ¬(∀ S : Set (Set TopologyByExample.Spaces.OrderedTree.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Spaces.OrderedTree.notCCC
-- rigid-ordered-tree: countable-tightness = false
public theorem certaa1cb4fbcfc127a7 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.Spaces.OrderedTree.X) :=
    TopologyByExample.Spaces.OrderedTree.not_countablyTightSpace
-- rigid-ordered-tree: has-isolated-point = false
public theorem cert4fd33bb6868e9644 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.OrderedTree.X) :=
    TopologyByExample.Spaces.OrderedTree.not_hasIsolatedPoint
-- rigid-ordered-tree: lindelof = false
public theorem certd10b31cf3f89819a : ¬(LindelofSpace TopologyByExample.Spaces.OrderedTree.X) :=
    TopologyByExample.Spaces.OrderedTree.notLindelof
-- rigid-ordered-tree: linearly-orderable = true
public theorem cert23367226618d3f82 : ∃ o : LinearOrder TopologyByExample.Spaces.OrderedTree.X, @OrderTopology TopologyByExample.Spaces.OrderedTree.X _ o.toPreorder :=
    TopologyByExample.Spaces.OrderedTree.linearlyOrderable
-- rigid-ordered-tree: p-space = true
public theorem certb00cd2d8be3080ae : TopologyByExample.PSpace TopologyByExample.Spaces.OrderedTree.X :=
    TopologyByExample.Spaces.OrderedTree.pSpace
-- rigid-ordered-tree: rigid = true
public theorem cert0c32571550017e25 : TopologyByExample.RigidSpace TopologyByExample.Spaces.OrderedTree.X :=
    inferInstance
-- rigid-ordered-tree: separable = false
public theorem certc0ac4c497b83ac13 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Spaces.OrderedTree.X) :=
    TopologyByExample.Spaces.OrderedTree.not_separableSpace
-- rigid-ordered-tree: weight-at-most-c = false
public theorem cert817a6f4b5d02fd77 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.Spaces.OrderedTree.X) :=
    TopologyByExample.Spaces.OrderedTree.notWeight
-- sequence-line-preimage-in-beta-d
noncomputable example : TopologicalSpace TopologyByExample.SequenceLinePreimageInBetaD := inferInstance
-- sequence-line-preimage-in-beta-d: cardinality-less-than-c = false
public theorem cert6a7de6ed4080fa64 : ¬(Cardinal.mk TopologyByExample.SequenceLinePreimageInBetaD < Cardinal.continuum) :=
    TopologyByExample.SequenceLinePreimageInBetaD.not_mk_lt_continuum
-- sequence-line-preimage-in-beta-d: countably-metacompact = false
public theorem cert01a5bfab5680baa9 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SequenceLinePreimageInBetaD) :=
    TopologyByExample.SequenceLinePreimageInBetaD.not_countablyMetacompactSpace
-- sequence-line-preimage-in-beta-d: extremally-disconnected = true
public theorem cert0ff5d8bb79c96be1 : ExtremallyDisconnected TopologyByExample.SequenceLinePreimageInBetaD :=
    TopologyByExample.SequenceLinePreimageInBetaD.extremallyDisconnected
-- sequence-line-preimage-in-beta-d: locally-compact = true
public theorem certf650457cb3ba2c3e : LocallyCompactSpace TopologyByExample.SequenceLinePreimageInBetaD :=
    TopologyByExample.SequenceLinePreimageInBetaD.locallyCompactSpace
-- sequence-line-preimage-in-beta-d: pseudocompact = false
public theorem cert6f41cb9093df88d7 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SequenceLinePreimageInBetaD) :=
    TopologyByExample.SequenceLinePreimageInBetaD.not_pseudocompactSpace
-- sequence-line-preimage-in-beta-d: t2 = true
public theorem certd02995e7ab432db4 : T2Space TopologyByExample.SequenceLinePreimageInBetaD :=
    TopologyByExample.SequenceLinePreimageInBetaD.t2Space
-- Condition nonempty of sequence-line-preimage-in-beta-d
public theorem cert0f2a2c2bff60ebc2 : Nonempty TopologyByExample.SequenceLinePreimageInBetaD :=
    inferInstance
-- small-fedorchuk
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) := inferInstance
-- small-fedorchuk: anticompact = true
public theorem certa887e2faca5dcf42 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.AnticompactSpace (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.SmallFedorchuk.anticompactSpace required_pos_diamond
-- small-fedorchuk: cardinality-c = true
public theorem cert7188c94bcbe65057 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.DispersionFedorchukMainClosures.SmallFedorchukClosures.cardinality_c required_pos_diamond
-- small-fedorchuk: completely-normal = true
public theorem cert4e8b114132442eee (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DispersionFedorchukMainClosures.SmallFedorchukClosures.completelyNormalSpace required_pos_diamond
-- small-fedorchuk: countable-tightness = true
public theorem certdaf69cca16216249 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.SmallFedorchuk.countablyTightSpace required_pos_diamond
-- small-fedorchuk: countably-compact = true
public theorem certe8a994796ab9e29a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.SmallFedorchuk.countablyCompactSpace required_pos_diamond
-- small-fedorchuk: extremally-disconnected = false
public theorem cert83d0410dcaa9d630 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.SmallFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DispersionFedorchukMainClosures.SmallFedorchukClosures.not_extremallyDisconnected required_pos_diamond
-- small-fedorchuk: finite = false
public theorem certe5caad24d766b840 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.SmallFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.SmallFedorchuk.not_finite required_pos_diamond
-- small-fedorchuk: scattered = false
public theorem cert06606733a08d412e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SmallFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DispersionFedorchukMainClosures.SmallFedorchukClosures.not_scatteredSpace required_pos_diamond
-- small-fedorchuk: separable = true
public theorem cert5d89a9b968ee9014 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DispersionFedorchukMainClosures.SmallFedorchukClosures.separableSpace required_pos_diamond
-- small-fedorchuk: t2 = true
public theorem cert1074dee51b1049ca (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.SmallFedorchuk.t2Space required_pos_diamond
-- small-fedorchuk: zero-dimensional = true
public theorem cert09604521ebe958e1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DispersionFedorchukMainClosures.SmallFedorchukClosures.zeroDimensionalSpace required_pos_diamond
-- solomon-scattered
noncomputable example : TopologicalSpace TopologyByExample.SolomonScattered := inferInstance
-- solomon-scattered: cardinality-c = true
public theorem certadfee08cc16c5bef : Cardinal.mk TopologyByExample.SolomonScattered = Cardinal.continuum :=
    TopologyByExample.CoverMore.solomon
-- solomon-scattered: completely-regular = true
public theorem cert3d68fd91f5a56189 : CompletelyRegularSpace TopologyByExample.SolomonScattered :=
    TopologyByExample.SolomonScattered.completelyRegularSpace
-- solomon-scattered: countable-chain-condition = false
public theorem cert75794b2d8c4e3994 : ¬(∀ S : Set (Set TopologyByExample.SolomonScattered), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster10.solomonScattered_not_ccc
-- solomon-scattered: countable-spread = false
public theorem certcfc83789d876e454 : ¬(TopologyByExample.CountableSpread TopologyByExample.SolomonScattered) :=
    TopologyByExample.SolomonScattered.not_countableSpread
-- solomon-scattered: countably-metacompact = false
public theorem cert6db3066ce6124e40 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonScattered) :=
    TopologyByExample.SolomonScattered.not_countablyMetacompactSpace
-- solomon-scattered: first-countable = true
public theorem certe500229edfec5761 : FirstCountableTopology TopologyByExample.SolomonScattered :=
    TopologyByExample.MediumCluster10.solomonScattered_firstCountableTopology
-- solomon-scattered: normal = false
public theorem cert63cbb45050274146 : ¬(NormalSpace TopologyByExample.SolomonScattered) :=
    TopologyByExample.SolomonScattered.not_normalSpace
-- solomon-scattered: pseudocompact = false
public theorem cert774d570575ead095 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SolomonScattered) :=
    TopologyByExample.MediumCluster10.solomonScattered_not_pseudocompactSpace
-- solomon-scattered: scattered = true
public theorem certe1f074079280926a : TopologyByExample.ScatteredSpace TopologyByExample.SolomonScattered :=
    TopologyByExample.SolomonScattered.scatteredSpace
-- solomon-scattered: totally-separated = true
public theorem cert3891ab96bc156986 : TotallySeparatedSpace TopologyByExample.SolomonScattered :=
    TopologyByExample.SolomonScattered.totallySeparatedSpace
-- solomon-scattered: zero-dimensional = false
public theorem certfdb2922362fa6381 : ¬(ZeroDimensionalSpace TopologyByExample.SolomonScattered) :=
    TopologyByExample.SolomonScattered.not_zeroDimensionalSpace
-- Result solomon-scattered/middle-fibre-traces: Neighbourhoods of a whole middle fibre
noncomputable example := @TopologyByExample.Solomon.exists_deleted_interval_subset_trace
assert_standard_axioms TopologyByExample.Solomon.exists_deleted_interval_subset_trace
-- Condition nonempty of solomon-scattered
public theorem certb7c0baadb55f2bcc : Nonempty TopologyByExample.SolomonScattered :=
    inferInstance
-- Condition nontrivial of solomon-scattered
public theorem cert83c6406f49ecd90b : Nontrivial TopologyByExample.SolomonScattered :=
    inferInstance
-- stone-cech-omega-one
noncomputable example : TopologicalSpace TopologyByExample.StoneCechOmegaOne.Space := inferInstance
-- Case 1 of stone-cech-omega-one/cardinality-at-most-2-to-c: continuum-power-aleph-one → cardinality-at-most-2-to-c = true
public theorem cert72e62346f71e9152 : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (Cardinal.mk TopologyByExample.StoneCechOmegaOne.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CardinalityOnlyMainClosures.stoneCechOmegaOne_cardinalityAtMostTwoToC_of_two_pow_aleph_one
-- Case 2 of stone-cech-omega-one/cardinality-at-most-2-to-c: ch → cardinality-at-most-2-to-c = false
public theorem cert8f2fec6672650c05 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.StoneCechOmegaOne.Space ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.CardinalityOnlyMainClosures.stoneCechOmegaOne_not_cardinalityAtMostTwoToC_of_ch
-- stone-cech-omega-one: compact = true
public theorem certd5928d1d76ed347d : CompactSpace TopologyByExample.StoneCechOmegaOne.Space :=
    TopologyByExample.StoneCechOmegaOne.compactSpace
-- stone-cech-omega-one: contains-beta-nat = true
public theorem cert3f0cfe0f2e72eb72 : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechOmegaOne.Space :=
    TopologyByExample.StoneCechOmegaOne.containsBetaNat
-- stone-cech-omega-one: countable-chain-condition = false
public theorem certfd6e8541c027b73d : ¬(∀ S : Set (Set TopologyByExample.StoneCechOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.StoneCechOmegaOne.not_countableChainCondition
-- stone-cech-omega-one: extremally-disconnected = true
public theorem certeeb9d6ceafae79a9 : ExtremallyDisconnected TopologyByExample.StoneCechOmegaOne.Space :=
    TopologyByExample.StoneCechOmegaOne.extremallyDisconnected
-- stone-cech-omega-one: homeomorphism-fixed-point-property = false
public theorem certa2de44a77987557a : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.StoneCechOmegaOne.Space) :=
    TopologyByExample.HomeoGroups.ultrafilter_not_homeomorphismFixedPointProperty
-- stone-cech-omega-one: t2 = true
public theorem cert6605d5c55c9182de : T2Space TopologyByExample.StoneCechOmegaOne.Space :=
    TopologyByExample.StoneCechOmegaOne.t2Space
-- Case 1 of stone-cech-omega-one/weight-at-most-c: continuum-power-aleph-one → weight-at-most-c = true
public theorem cert7a350083cf80b8b8 : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechOmegaOne.Space) :=
    TopologyByExample.StoneCechOmegaOne.weightAtMostContinuum_of_two_pow_aleph_one
-- Case 2 of stone-cech-omega-one/weight-at-most-c: ~continuum-power-aleph-one → weight-at-most-c = false
public theorem cert459ca8c8a6757e1b : (¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) → (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechOmegaOne.Space)) :=
    TopologyByExample.StoneCechOmegaOne.not_weightAtMostContinuum_of_two_pow_aleph_one_ne
-- stone-cech-omega-one: countable-pi-character = false
public theorem cert8e7c7e55d0d40e27 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.StoneCechOmegaOne.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.beta_one_piCharacter))
-- stone-cech-omega-one: density-at-most-c = true
public theorem cert8162eb6003d947d2 : TopologyByExample.Cardinals.density TopologyByExample.StoneCechOmegaOne.Space ≤ Cardinal.continuum :=
    (TopologyByExample.Cardinals.density_le_piWeight _).trans (TopologyByExample.Cardinals.Standard.beta_one_piWeight.trans Cardinal.aleph_one_le_continuum)
-- stone-cech-omega-one: countable-spread = false
public theorem cert1cff40555c37853c : ¬(TopologyByExample.CountableSpread TopologyByExample.StoneCechOmegaOne.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.beta_one_spread))
-- stone-cech-omega-one: countable-tightness = false
public theorem cert4941a5ee6ad634d8 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechOmegaOne.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.beta_one_tightness))
-- stone-cech-omega-one: cardinality-less-than-2-to-c = false
public theorem cert8d5958401ff47a5c : ¬(Cardinal.mk TopologyByExample.StoneCechOmegaOne.Space < 2 ^ Cardinal.continuum) :=
    not_lt_of_ge ((Cardinal.power_le_power_left two_ne_zero ((Cardinal.two_power_aleph0).symm.trans_le (Cardinal.power_le_power_left two_ne_zero Cardinal.aleph0_lt_aleph_one.le))).trans_eq TopologyByExample.Cardinals.Standard.beta_one_size.symm)
-- Condition nonempty of stone-cech-omega-one
public theorem cert7252117ff4bec266 : Nonempty TopologyByExample.StoneCechOmegaOne.Space :=
    TopologyByExample.StoneCechOmegaOne.nonempty
-- Condition nontrivial of stone-cech-omega-one
public theorem cert7aadb5ec4015184f : Nontrivial TopologyByExample.StoneCechOmegaOne.Space :=
    TopologyByExample.StoneCechOmegaOne.nontrivial
-- strong-parallel-line
noncomputable example : TopologicalSpace TopologyByExample.StrongParallelLine := inferInstance
-- strong-parallel-line: baire = true
public theorem cert07ccb18c21b24c2d : BaireSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.baireSpace
-- strong-parallel-line: cardinality-c = true
public theorem cert1ec6d26fa8165e07 : Cardinal.mk TopologyByExample.StrongParallelLine = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.strongParallelLine
-- strong-parallel-line: first-countable = true
public theorem cert7530731cb271ee1b : FirstCountableTopology TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.firstCountableTopology
-- strong-parallel-line: has-isolated-point = false
public theorem cert4b09b1295e3a674a : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.StrongParallelLine) :=
    TopologyByExample.StrongParallelLine.not_hasIsolatedPoint
-- strong-parallel-line: hereditarily-lindelof = true
public theorem cert2d97cca66c3241d9 : HereditarilyLindelofSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.hereditarilyLindelofSpace
-- strong-parallel-line: locally-orderable = false
public theorem cert6268861c1e93721e : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.StrongParallelLine) :=
    TopologyByExample.LocalMore.strong_parallel
-- strong-parallel-line: metacompact = true
public theorem certaaa23d07b9e5030e : TopologyByExample.MetacompactSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.metacompactSpace
-- strong-parallel-line: pseudocompact = true
public theorem certc0fe52f77ed3a043 : TopologyByExample.PseudocompactSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.pseudocompactSpace
-- strong-parallel-line: rothberger = false
public theorem cert4ffb40b22b01f2c2 : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.StrongParallelLine) :=
    TopologyByExample.CoverGames.strong_parallel
-- strong-parallel-line: second-countable = false
public theorem cert4923f0ec24643417 : ¬(SecondCountableTopology TopologyByExample.StrongParallelLine) :=
    TopologyByExample.StrongParallelLine.not_secondCountableTopology
-- strong-parallel-line: semiregular = false
public theorem certd47c20b8cafc7b1d : ¬(TopologyByExample.SemiregularSpace TopologyByExample.StrongParallelLine) :=
    TopologyByExample.StrongParallelLine.not_semiregularSpace
-- strong-parallel-line: separable = true
public theorem cert251196413a7ad509 : TopologicalSpace.SeparableSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.separableSpace
-- strong-parallel-line: sigma-compact = false
public theorem certf9da67d0bfa31e12 : ¬(SigmaCompactSpace TopologyByExample.StrongParallelLine) :=
    TopologyByExample.StrongParallelLine.not_sigmaCompactSpace
-- strong-parallel-line: totally-separated = true
public theorem cert63cc33c644f07a98 : TotallySeparatedSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.totallySeparatedSpace
-- Result strong-parallel-line/base: A base
noncomputable example := @TopologyByExample.StrongParallelLine.isTopologicalBasis
assert_standard_axioms TopologyByExample.StrongParallelLine.isTopologicalBasis
-- Result strong-parallel-line/neighbourhoods: Neighbourhoods
noncomputable example := @TopologyByExample.StrongParallelLine.mem_nhds_iff
assert_standard_axioms TopologyByExample.StrongParallelLine.mem_nhds_iff
-- Result strong-parallel-line/finer-than-double-arrow: Comparison with the double arrow
noncomputable example := @TopologyByExample.StrongParallelLine.continuous_toDoubleArrow_and_isOpen_and_dense
assert_standard_axioms TopologyByExample.StrongParallelLine.continuous_toDoubleArrow_and_isOpen_and_dense
-- Result strong-parallel-line/compact-subsets-of-lower-line: Compact subsets of the lower line are countable
noncomputable example := @TopologyByExample.StrongParallelLine.countable_of_isCompact_of_subset_lowerLine
assert_standard_axioms TopologyByExample.StrongParallelLine.countable_of_isCompact_of_subset_lowerLine
-- Condition nonempty of strong-parallel-line
public theorem cert0070a61330e9d058 : Nonempty TopologyByExample.StrongParallelLine :=
    inferInstance
-- suslin-cantor-cone
noncomputable example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) := inferInstance
-- suslin-cantor-cone: biconnected = false
public theorem cert4e084969c6bcb0b7 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinCantorCone.Conditional.not_biconnectedSpace
-- suslin-cantor-cone: compact = true
public theorem certb9f8d29577f97338 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- suslin-cantor-cone: connected = true
public theorem cert0596392b378d5067 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- suslin-cantor-cone: corson-compact = false
public theorem certcc8a77ba6247702e (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)) :=
    by exact TopologyByExample.CompactHausdorff.suslinCantorCone_not_corsonCompact required_pos_binary_2d_souslin_2d_tree
-- suslin-cantor-cone: has-countable-dispersion-set = false
public theorem cert65e2588754ebb55d (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.suslinCantorCone_not_hasCountableDispersionSet required_pos_binary_2d_souslin_2d_tree
-- suslin-cantor-cone: locally-connected = false
public theorem certa6d734d564bbe5cd (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinCantorCone.Conditional.not_locallyConnectedSpace
-- suslin-cantor-cone: perfectly-normal = true
public theorem certeb12438fb84df5e5 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- suslin-cantor-cone: separable = false
public theorem certaff51915b82d49c5 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinCantorCone.Conditional.not_separableSpace
-- suslin-cantor-cone: totally-path-disconnected = true
public theorem cert08b48e5648a55e37 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- Result suslin-cantor-cone/sigma-locally-finite-base: No sigma-locally finite base
noncomputable example := @TopologyByExample.SuslinCantorCone.Conditional.not_sigmaLocallyFiniteBase
assert_standard_axioms TopologyByExample.SuslinCantorCone.Conditional.not_sigmaLocallyFiniteBase
-- Result suslin-cantor-cone/t2: Hausdorff separation
noncomputable example := @TopologyByExample.SuslinCantorCone.t2Space
assert_standard_axioms TopologyByExample.SuslinCantorCone.t2Space
-- Condition nonempty of suslin-cantor-cone
public theorem certb846ed32204aefe5 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- Condition nontrivial of suslin-cantor-cone
public theorem cert1e4c8de1106f543d (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nontrivial (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- swingle-arens-global
noncomputable example : TopologicalSpace TopologyByExample.SwingleArensGlobal := inferInstance
-- swingle-arens-global: anticompact = true
public theorem cert703b4e3191268363 : TopologyByExample.AnticompactSpace TopologyByExample.SwingleArensGlobal :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.anticompactSpace
-- swingle-arens-global: biconnected = true
public theorem cert9423dd62df81335d : TopologyByExample.BiconnectedSpace TopologyByExample.SwingleArensGlobal :=
    TopologyByExample.SwingleArensGlobal.biconnectedSpace
-- swingle-arens-global: cardinality-at-most-2-to-c = true
public theorem cert11bf054cc6cbad6b : Cardinal.mk TopologyByExample.SwingleArensGlobal ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.cardinalityAtMostTwoToContinuum
-- swingle-arens-global: cardinality-c = false
public theorem cert8e1ea8c57088eeab : ¬(Cardinal.mk TopologyByExample.SwingleArensGlobal = Cardinal.continuum) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.not_cardinalityContinuum
-- swingle-arens-global: countable-chain-condition = true
public theorem certcbc9812826c09d16 : ∀ S : Set (Set TopologyByExample.SwingleArensGlobal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.countableChainCondition
-- swingle-arens-global: countably-metacompact = true
public theorem cert833acebac8beae55 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SwingleArensGlobal :=
    TopologyByExample.SwingleArensGlobal.countablyMetacompactSpace
-- swingle-arens-global: countably-paracompact = false
public theorem certa506f0c1afd2ba8c : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SwingleArensGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.not_countablyParacompactSpace
-- swingle-arens-global: has-dispersion-point = false
public theorem certabd7395d876671e5 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SwingleArensGlobal) :=
    TopologyByExample.SwingleArensGlobal.not_hasDispersionPoint
-- swingle-arens-global: metacompact = false
public theorem cert4bbd7b01f1cb328e : ¬(TopologyByExample.MetacompactSpace TopologyByExample.SwingleArensGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.not_metacompactSpace
-- swingle-arens-global: pseudocompact = false
public theorem certb61e46cc5a885d0f : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SwingleArensGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.not_pseudocompactSpace
-- swingle-arens-global: second-category = false
public theorem certda06c07400e943ce : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.SwingleArensGlobal)) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.not_secondCategory
-- swingle-arens-global: semiregular = false
public theorem cert38497db0085ffffe : ¬(TopologyByExample.SemiregularSpace TopologyByExample.SwingleArensGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.not_semiregularSpace
-- swingle-arens-global: strongly-connected = false
public theorem cert979dc59b0dcafc0c : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.SwingleArensGlobal) :=
    TopologyByExample.SwingleArensGlobal.not_stronglyConnectedSpace
-- swingle-arens-global: t2 = true
public theorem cert2fa366afa11f700f : T2Space TopologyByExample.SwingleArensGlobal :=
    TopologyByExample.SwingleArensGlobal.t2Space
-- swingle-arens-global: urysohn = false
public theorem certdcffb22687e71f3c : ¬(T25Space TopologyByExample.SwingleArensGlobal) :=
    TopologyByExample.SwingleArensGlobal.not_t25Space
-- Condition nonempty of swingle-arens-global
public theorem cert7fd03ca263b6e404 : Nonempty TopologyByExample.SwingleArensGlobal :=
    TopologyByExample.SwingleArensGlobal.nonempty
-- Condition nontrivial of swingle-arens-global
public theorem certfac8e7b6f72293fe : Nontrivial TopologyByExample.SwingleArensGlobal :=
    TopologyByExample.SwingleArensGlobal.nontrivial
-- t2-torsion-non-compact-open-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point := inferInstance
-- t2-torsion-non-compact-open-space: abelian-homeomorphism-group = false
public theorem cert2090824b6bbb010b : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.not_abelianHomeomorphismGroup
-- t2-torsion-non-compact-open-space: compact-open-homeo-group = false
public theorem certa5038df7e358702a : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.not_compactOpenHomeoGroup
-- t2-torsion-non-compact-open-space: compact = false
public theorem certfde590fae420a39f : ¬(CompactSpace TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.not_compactSpace
-- t2-torsion-non-compact-open-space: connected = false
public theorem cert1f766a82f41e8ccc : ¬(PreconnectedSpace TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.not_connectedSpace
-- t2-torsion-non-compact-open-space: countable-homeomorphism-group = false
public theorem cert9cf737ac349922d9 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.not_countableHomeomorphismGroup
-- t2-torsion-non-compact-open-space: homeomorphism-fixed-point-property = true
public theorem certbe17eac9ab407424 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.homeomorphismFixedPointProperty
-- t2-torsion-non-compact-open-space: t2 = true
public theorem cert2ab47a91697abd01 : T2Space TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.t2Space
-- t2-torsion-non-compact-open-space: torsion-homeomorphism-group = true
public theorem cert6eaa12977d12a184 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.torsionHomeomorphismGroup
-- Condition nonempty of t2-torsion-non-compact-open-space
public theorem cert6e3fa8070ef97222 : Nonempty TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point :=
    inferInstance
-- Condition nontrivial of t2-torsion-non-compact-open-space
public theorem cert5d2d7c68c93ed1c0 : Nontrivial TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point :=
    inferInstance
-- theta-cylinder
noncomputable example : TopologicalSpace (TopologyByExample.ThetaGraph × unitInterval) := inferInstance
-- theta-cylinder: dim-at-most-one = false
public theorem cert12c067b2283050cc : ¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.ThetaGraph × unitInterval)) :=
    TopologyByExample.CWComplexes.theta_interval_not_dimAtMostOne
-- theta-cylinder: homogeneous = false
public theorem cert08e34b40cecd4845 : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ThetaGraph × unitInterval)) :=
    TopologyByExample.CWComplexes.theta_interval_not_homogeneous
-- theta-cylinder-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WTheta := inferInstance
-- theta-cylinder-oscillating-wedge: abelian-fundamental-group = false
public theorem cert192bbbed51b7887e : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTheta) :=
    TopologyByExample.Wild.WTheta.abelian
-- theta-cylinder-oscillating-wedge: aspherical = true
public theorem certfe730268e4cb94c6 : TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTheta :=
    TopologyByExample.Wild.WTheta.asph
-- theta-cylinder-oscillating-wedge: compact = true
public theorem cert79f0fecafdd696bb : CompactSpace TopologyByExample.Wild.WTheta :=
    TopologyByExample.Wild.WTheta.compact
-- theta-cylinder-oscillating-wedge: connected = true
public theorem cert548b4c62d96ee3f5 : PreconnectedSpace TopologyByExample.Wild.WTheta :=
    TopologyByExample.Wild.WTheta.connected
-- theta-cylinder-oscillating-wedge: cw-complex = true
public theorem certba2e3516507558df : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTheta :=
    TopologyByExample.Wild.WTheta.cw
-- theta-cylinder-oscillating-wedge: euler-characteristic-zero = false
public theorem cert14108ee4640db3b6 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTheta) :=
    TopologyByExample.Wild.WTheta.euler
-- theta-cylinder-oscillating-wedge: finitely-many-orbits = false
public theorem certdee2e80b4b0b20b8 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTheta) :=
    TopologyByExample.Wild.WTheta.orbits
-- theta-cylinder-oscillating-wedge: fixed-point-property = false
public theorem cert5f473403a3b0fc00 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTheta) :=
    TopologyByExample.Wild.WTheta.fpp
-- theta-cylinder-oscillating-wedge: homeomorphism-fixed-point-property = true
public theorem cert0afd90759a10037c : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTheta :=
    TopologyByExample.Wild.WTheta.hfpp
-- theta-cylinder-oscillating-wedge: torsion-free-fundamental-group = true
public theorem certc0c0a8f2e7ce9d42 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTheta :=
    TopologyByExample.Wild.WTheta.torsion
-- theta-cylinder-oscillating-wedge: torsion-free-homology = true
public theorem cert4f79bf38fc920b79 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTheta :=
    TopologyByExample.Wild.WTheta.hom
-- theta-cylinder-oscillating-wedge: trivial-first-homology = false
public theorem cert5227fc439943d455 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTheta) :=
    TopologyByExample.Wild.WTheta.first
-- Condition nonempty of theta-cylinder-oscillating-wedge
public theorem cert69e8cfc3feed2d50 : Nonempty TopologyByExample.Wild.WTheta :=
    inferInstance
-- theta-graph
noncomputable example : TopologicalSpace TopologyByExample.ThetaGraph := inferInstance
-- theta-graph: abelian-fundamental-group = false
public theorem certfcadb87e364cd218 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThetaGraph) :=
    TopologyByExample.ThetaGraph.not_abelianFundamentalGroupSpace
-- theta-graph: compact = true
public theorem cert16891de82ab3ff90 : CompactSpace TopologyByExample.ThetaGraph :=
    TopologyByExample.ThetaGraph.compactSpace
-- theta-graph: connected = true
public theorem cert1cc1ecbdb1b68824 : PreconnectedSpace TopologyByExample.ThetaGraph :=
    TopologyByExample.ThetaGraph.preconnectedSpace
-- theta-graph: cw-complex = true
public theorem cert6daf06ef5e6cb20a : TopologyByExample.CWComplexSpace TopologyByExample.ThetaGraph :=
    TopologyByExample.ThetaGraph.cwComplexSpace
-- theta-graph: dim-at-most-one = true
public theorem certd8dbea81f7093cbb : TopologyByExample.DimAtMostOneSpace TopologyByExample.ThetaGraph :=
    TopologyByExample.ThetaGraph.dimAtMostOneSpace
-- theta-graph: homeomorphism-fixed-point-property = false
public theorem cert271ae6c64763a3dc : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThetaGraph) :=
    TopologyByExample.ThetaGraph.not_homeomorphismFixedPointProperty
-- Condition nonempty of theta-graph
public theorem cert642e3a6fb4e1d13b : Nonempty TopologyByExample.ThetaGraph :=
    inferInstance
-- torsion-homeo-non-compact-open-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point := inferInstance
-- torsion-homeo-non-compact-open-space: biconnected = false
public theorem cert1ed2185445af6469 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.not_biconnectedSpace
-- torsion-homeo-non-compact-open-space: coherent = false
public theorem cert5de9bee3668fd9dc : ¬(TopologyByExample.CoherentSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.not_coherentSpace
-- torsion-homeo-non-compact-open-space: compact-open-homeo-group = false
public theorem certfcef850a1ddffb09 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.composition_fails
-- torsion-homeo-non-compact-open-space: compact = true
public theorem cert9ed5bc513abd2ff8 : CompactSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.compact
-- torsion-homeo-non-compact-open-space: connected = true
public theorem cert99e93d4d7e6f73d7 : PreconnectedSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.preconnectedSpace
-- torsion-homeo-non-compact-open-space: countable = true
public theorem certdd080fcca458840d : Countable TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.countable
-- torsion-homeo-non-compact-open-space: has-isolated-point = true
public theorem certf63cfc4ba557b0c2 : TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.hasIsolatedPoint
-- torsion-homeo-non-compact-open-space: hyperconnected = false
public theorem cert53ca39e478b9cac1 : ¬(PreirreducibleSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.not_preirreducibleSpace
-- torsion-homeo-non-compact-open-space: locally-compact = false
public theorem cert04dc8f53426adf59 : ¬(LocallyCompactSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.not_locallyCompactSpace
-- torsion-homeo-non-compact-open-space: locally-connected = false
public theorem certf920d789051192a3 : ¬(LocallyConnectedSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.not_locallyConnectedSpace
-- torsion-homeo-non-compact-open-space: noetherian = false
public theorem cert7143959b8c1f09c5 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.NoetherianValues.leaves
-- torsion-homeo-non-compact-open-space: normal = false
public theorem cert97a7292214fe305c : ¬(NormalSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.not_normalSpace
-- torsion-homeo-non-compact-open-space: path-connected = false
public theorem cert097f17eeb7e6dbaa : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.not_pathPreconnectedSpace
-- torsion-homeo-non-compact-open-space: scattered = false
public theorem cert2c0b79a1bbdf83d5 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.ScatteredGaps.markers
-- torsion-homeo-non-compact-open-space: second-category = true
public theorem cert27fa6fc1e9796710 : ¬ IsMeagre (Set.univ : Set TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.not_isMeagre_univ
-- torsion-homeo-non-compact-open-space: second-countable = true
public theorem cert82b9ac01b8657a84 : SecondCountableTopology TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.secondCountableTopology
-- torsion-homeo-non-compact-open-space: semiregular = false
public theorem cert5423a17a683ec520 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.not_semiregularSpace
-- torsion-homeo-non-compact-open-space: strongly-connected = true
public theorem certe1ce0cd3c51d9433 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.stronglyConnectedSpace
-- torsion-homeo-non-compact-open-space: t-d = true
public theorem cert884b0e96611488ab : TopologyByExample.TDSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.td
-- torsion-homeo-non-compact-open-space: t1 = false
public theorem cert4eb3c4b7dfaf3381 : ¬(T1Space TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.not_t1
-- torsion-homeo-non-compact-open-space: torsion-homeomorphism-group = true
public theorem cert517d5614ac6efc34 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.torsion
-- torus-stick
noncomputable example : TopologicalSpace TopologyByExample.TorusStick := inferInstance
-- torus-stick: abelian-fundamental-group = true
public theorem cert3a2a3611facdb5de : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_abelianFundamentalGroup
-- torus-stick: aspherical = true
public theorem cert7809dc09e067be68 : TopologyByExample.AsphericalSpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_aspherical
-- torus-stick: compact = true
public theorem certaf520cf04fd52f17 : CompactSpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_compactSpace
-- torus-stick: connected = true
public theorem certce4a9c01d67ed565 : PreconnectedSpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_preconnectedSpace
-- torus-stick: cw-complex = true
public theorem cert9b5482b90118debf : TopologyByExample.CWComplexSpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_cwComplexSpace
-- torus-stick: dim-at-most-one = false
public theorem cert9514c4000eaade80 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.TorusStick) :=
    TopologyByExample.torusStick_not_dimAtMostOne
-- torus-stick: euler-characteristic-zero = true
public theorem certcc0de2e8ba7212d9 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_eulerCharacteristicZero
-- torus-stick: finite-fundamental-group = false
public theorem cert481e60bb34dfa691 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.TorusStick) :=
    TopologyByExample.torusStick_not_finiteFundamentalGroup
-- torus-stick: finitely-many-orbits = true
public theorem certbd7eedfddcfe1fdb : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_finitelyManyOrbits
-- torus-stick: fixed-point-property = false
public theorem certa6fd2600674afba3 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.TorusStick) :=
    TopologyByExample.torusStick_not_fixedPointProperty
-- torus-stick: h-space = true
public theorem cert6af3e780bc4f1bec : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_admitsHSpaceStructure
-- torus-stick: homeomorphism-fixed-point-property = true
public theorem certd7bfc2e474cf6064 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_homeomorphismFixedPointProperty
-- torus-stick: homogeneous = false
public theorem certe43dbea8bed3b123 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TorusStick) :=
    TopologyByExample.torusStick_not_homogeneous
-- torus-stick: simply-connected = false
public theorem certd25c1c3521dfe76e : ¬(SimplyConnectedSpace TopologyByExample.TorusStick) :=
    TopologyByExample.torusStick_not_simplyConnected
-- torus-stick: subsingleton = false
public theorem certc9672d8c56e63f97 : ¬(Subsingleton TopologyByExample.TorusStick) :=
    TopologyByExample.torusStick_not_subsingleton
-- torus-stick: torsion-free-fundamental-group = true
public theorem cert941411143788215e : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_torsionFreeFundamentalGroup
-- torus-stick: torsion-free-homology = true
public theorem cert5b259c7aaef092de : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_torsionFreeHomology
-- torus-stick: trivial-first-homology = false
public theorem certf14e28b5bbb71520 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.TorusStick) :=
    TopologyByExample.torusStick_not_trivialFirstHomology
-- Condition nonempty of torus-stick
public theorem cert8ead1aa3427c8457 : Nonempty TopologyByExample.TorusStick :=
    inferInstance
-- two-limit-sequence
noncomputable example : TopologicalSpace TopologyByExample.TwoLimitSequence := inferInstance
-- two-limit-sequence: coherent = false
public theorem cert67fa02d61f374da6 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) :=
    TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
-- two-limit-sequence: compact-open-basis = true
public theorem certca4ece2e90ce3c68 : PrespectralSpace TopologyByExample.TwoLimitSequence :=
    TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
-- two-limit-sequence: compact = true
public theorem cert1ae4227b01df3e8c : CompactSpace TopologyByExample.TwoLimitSequence :=
    TopologyByExample.TwoLimitSequence.instCompactSpace
-- two-limit-sequence: extremally-disconnected = false
public theorem certd8c208f4656416af : ¬(ExtremallyDisconnected TopologyByExample.TwoLimitSequence) :=
    TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
-- two-limit-sequence: scattered = true
public theorem cert718c0d52cf27cd69 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence :=
    TopologyByExample.TwoLimitSequence.instScatteredSpace
-- two-limit-sequence: second-countable = true
public theorem cert0f42b0682033227f : SecondCountableTopology TopologyByExample.TwoLimitSequence :=
    TopologyByExample.TwoLimitSequence.secondCountableTopology
-- two-limit-sequence: semiregular = false
public theorem cert4f326b4c14ebdf1d : ¬(TopologyByExample.SemiregularSpace TopologyByExample.TwoLimitSequence) :=
    TopologyByExample.TwoLimitSequence.not_semiregularSpace
-- two-limit-sequence: sober = true
public theorem cert25f572e32db7be92 : TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence :=
    TopologyByExample.DomainTheorySeedValues.twoLimitSequence_soberSpace
-- two-limit-sequence: t1 = true
public theorem cert77df2d376833c14d : T1Space TopologyByExample.TwoLimitSequence :=
    TopologyByExample.TwoLimitSequence.instT1Space
-- two-limit-sequence: t2 = false
public theorem cert5b9151c86b4ca3f2 : ¬(T2Space TopologyByExample.TwoLimitSequence) :=
    TopologyByExample.TwoLimitSequence.not_t2Space
-- two-limit-sequence: totally-disconnected = true
public theorem certdad1cfb3e1f6107f : TotallyDisconnectedSpace TopologyByExample.TwoLimitSequence :=
    TopologyByExample.TwoLimitSequence.instTotallyDisconnectedSpace
-- Result two-limit-sequence/converges-to-both-limits: The sequence converges to both limits
noncomputable example := @TopologyByExample.TwoLimitSequence.tendsto_nat
assert_standard_axioms TopologyByExample.TwoLimitSequence.tendsto_nat
-- Result two-limit-sequence/limit-neighbourhoods-meet: Neighbourhoods of the two limits meet
noncomputable example := @TopologyByExample.TwoLimitSequence.nonempty_inter
assert_standard_axioms TopologyByExample.TwoLimitSequence.nonempty_inter
-- Result two-limit-sequence/maps-to-hausdorff-identify-limits: Continuous maps to Hausdorff spaces identify the limits
noncomputable example := @TopologyByExample.TwoLimitSequence.eq_of_continuous
assert_standard_axioms TopologyByExample.TwoLimitSequence.eq_of_continuous
-- Condition nonempty of two-limit-sequence
public theorem certeb59250af0ee311c : Nonempty TopologyByExample.TwoLimitSequence :=
    ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
-- two-omega-one-top-scott
noncomputable example : TopologicalSpace TopologyByExample.TwoOmegaOneTopScottSpace := inferInstance
-- two-omega-one-top-scott: arc-connected = false
public theorem cert5896bca65b6daebe : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.twoOmegaOneTopScottSpace_not_arcConnectedSpace
-- two-omega-one-top-scott: baire = true
public theorem cert9ff97ce9d2313961 : BaireSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.TwoOmegaOneTopScottSpace.instBaireSpace
-- two-omega-one-top-scott: c-space = false
public theorem cert20ce6f58d4c7d5e4 : ¬(TopologyByExample.CSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.TwoOmegaOneTopScottSpace.not_cSpace
-- two-omega-one-top-scott: cardinality-at-most-2-to-c = true
public theorem cert301493287f8f89cc : Cardinal.mk TopologyByExample.TwoOmegaOneTopScottSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.twoOmegaOneTopScottSpace_cardinality_at_most
-- Case 1 of two-omega-one-top-scott/cardinality-c: ch → cardinality-c = true
public theorem certf2f8f722a241e985 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.TwoOmegaOneTopScottSpace = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.twoOmegaOneTopScottSpace_mk
-- Case 2 of two-omega-one-top-scott/cardinality-c: ~ch → cardinality-c = false
public theorem cert64b6f2095d120f79 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.TwoOmegaOneTopScottSpace = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.twoOmegaOneTopScottSpace_mk
-- Case 1 of two-omega-one-top-scott/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certf5f9631533462be6 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.TwoOmegaOneTopScottSpace < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.twoOmegaOneTopScottSpace_mk
-- Case 2 of two-omega-one-top-scott/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certf06eccf6e2b29544 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.TwoOmegaOneTopScottSpace < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.twoOmegaOneTopScottSpace_mk
-- two-omega-one-top-scott: countable-tightness = false
public theorem certe929d13449cc1666 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.twoOmegaOneTopScottSpace_not_countablyTightSpace
-- two-omega-one-top-scott: countable = false
public theorem cert5503fce2eae06cdf : ¬(Countable TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.TwoOmegaOneTopScottSpace.not_countable
-- two-omega-one-top-scott: d-space = true
public theorem cert260b3e3b993c36a0 : TopologyByExample.DSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.TwoOmegaOneTopScottSpace.instDSpace
-- two-omega-one-top-scott: first-countable = false
public theorem certcb35d7f5ef1bb636 : ¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.TwoOmegaOneTopScottSpace.not_firstCountableTopology
-- two-omega-one-top-scott: has-countable-dispersion-set = false
public theorem cert1feb8882b11eba75 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.twoOmegaOneTopScottSpace_not_hasCountableDispersionSet
-- two-omega-one-top-scott: hyperconnected = true
public theorem certe903b844d8acd04c : PreirreducibleSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.TwoOmegaOneTopScottSpace.preirreducibleSpace
-- two-omega-one-top-scott: locally-arc-connected = false
public theorem cert2f77b02fb75f6759 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.twoOmegaOneTopScottSpace_not_locallyArcConnectedSpace
-- two-omega-one-top-scott: locally-path-connected = true
public theorem cert7400b2687d5d1d16 : LocallyPathConnectedSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.twoOmegaOneTopScottSpace_locallyPathConnectedSpace
-- two-omega-one-top-scott: noetherian = true
public theorem cert1d5fd0d30b741c8c : TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.TwoOmegaOneTopScottSpace.instNoetherianSpace
-- two-omega-one-top-scott: normal = false
public theorem certb3d2e6949f65cf18 : ¬(NormalSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.twoOmegaOneTopScottSpace_not_normalSpace
-- two-omega-one-top-scott: scattered = false
public theorem cert2586a82008d21975 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.twoOmegaOneTopScottSpace_not_scatteredSpace
-- two-omega-one-top-scott: scott = true
public theorem cert519fb08d81b32d3e : TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.TwoOmegaOneTopScottSpace.instScottTopologySpace
-- two-omega-one-top-scott: separable = true
public theorem certee8b0ed6741417bb : TopologicalSpace.SeparableSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.twoOmegaOneTopScottSpace_separableSpace
-- two-omega-one-top-scott: sequentially-compact = true
public theorem certe774af2f9917178d : SeqCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.twoOmegaOneTopScottSpace_seqCompactSpace
-- two-omega-one-top-scott: sober = true
public theorem certb0148496ecfc7d6d : TopologyByExample.SoberSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.TwoOmegaOneTopScottSpace.instSoberSpace
-- two-omega-one-top-scott: t-d = false
public theorem cert5ce5514b5181d938 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.TwoOmegaOneTopScottSpace.not_tdSpace
-- two-omega-one-top-scott: t0 = true
public theorem cert9d38b67bb0308cef : T0Space TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.TwoOmegaOneTopScottSpace.instT0Space
-- two-omega-one-top-scott: ultraconnected = false
public theorem cert5ba982d1738bc231 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.TwoOmegaOneTopScottSpace.not_ultraconnectedSpace
-- two-omega-one-top-scott: cardinality-aleph-one = true
public theorem certb00c7b7577a8af22 : Cardinal.mk TopologyByExample.TwoOmegaOneTopScottSpace = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_twoScott
-- two-omega-one-top-scott: weight-at-most-c = true
public theorem cert4e856c64e7937f0f : TopologyByExample.WeightAtMostContinuum TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_twoScott.trans Cardinal.aleph_one_le_continuum)
-- two-omega-one-top-scott: countable-pi-character = false
public theorem cert06ea2699fa3f5744 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.TwoOmegaOneTopScottSpace) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_twoScott))
-- Condition nonempty of two-omega-one-top-scott
public theorem certf20b61cb6c4f16fe : Nonempty TopologyByExample.TwoOmegaOneTopScottSpace :=
    inferInstance
-- tychonoff-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.TychonoffCorkscrew.Space := inferInstance
-- tychonoff-corkscrew: basically-disconnected = false
public theorem certa521d84d999dd4ba : ¬(TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TychonoffCorkscrew.not_basic
-- tychonoff-corkscrew: cardinality-aleph-one = true
public theorem cert8e409ec672fc828e : Cardinal.mk TopologyByExample.TychonoffCorkscrew.Space = Cardinal.aleph 1 :=
    TopologyByExample.TychonoffCorkscrew.cardinality
-- tychonoff-corkscrew: cardinality-at-most-2-to-c = true
public theorem certea550a4626123a2d : Cardinal.mk TopologyByExample.TychonoffCorkscrew.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.TychonoffCorkscrew.cardinality
-- tychonoff-corkscrew: cardinality-at-most-c = true
public theorem cert37c13b28562c9e33 : Cardinal.mk TopologyByExample.TychonoffCorkscrew.Space ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.TychonoffCorkscrew.cardinality
-- Case 1 of tychonoff-corkscrew/cardinality-c: ch → cardinality-c = true
public theorem certd76d71a975121716 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.TychonoffCorkscrew.Space = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TychonoffCorkscrew.cardinality
-- Case 2 of tychonoff-corkscrew/cardinality-c: ~ch → cardinality-c = false
public theorem cert9c71979aec640fbb : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.TychonoffCorkscrew.Space = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TychonoffCorkscrew.cardinality
-- Case 1 of tychonoff-corkscrew/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert4fc50652e0b3cca6 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.TychonoffCorkscrew.Space < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TychonoffCorkscrew.cardinality
-- Case 2 of tychonoff-corkscrew/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certe57bbbd7c05e216c : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.TychonoffCorkscrew.Space < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TychonoffCorkscrew.cardinality
-- tychonoff-corkscrew: countable-chain-condition = false
public theorem cert696be50738117c5a : ¬(∀ S : Set (Set TopologyByExample.TychonoffCorkscrew.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.TychonoffCorkscrew.not_countableChainCondition
-- tychonoff-corkscrew: countable-dimensional = true
public theorem certeeda11b4b351022c : TopologyByExample.CountableDimensionalSpace TopologyByExample.TychonoffCorkscrew.Space :=
    TopologyByExample.BouquetClassical.cork_dim
-- tychonoff-corkscrew: countable-extent = true
public theorem certa05b8788f1ebc333 : ∀ s : Set TopologyByExample.TychonoffCorkscrew.Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.CoverMore.corkscrew
-- tychonoff-corkscrew: countable-tightness = false
public theorem certbbe3ca7ae8693dff : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TailCleanupMainClosures.tychonoffCorkscrew_not_countablyTightSpace
-- tychonoff-corkscrew: countably-metacompact = true
public theorem certb7d9323e080f4f64 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.TychonoffCorkscrew.Space :=
    TopologyByExample.TychonoffCorkscrew.countablyMetacompactSpace
-- tychonoff-corkscrew: countably-paracompact = false
public theorem cert51ce1887c00630c4 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TychonoffCorkscrew.not_countablyParacompactSpace
-- tychonoff-corkscrew: first-countable = false
public theorem cert2f86e70e6c132eb7 : ¬(FirstCountableTopology TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TychonoffCorkscrew.not_firstCountableTopology
-- tychonoff-corkscrew: functionally-hausdorff = false
public theorem cert1ea903cfc62edec9 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TychonoffCorkscrew.not_functionallyHausdorffSpace
-- tychonoff-corkscrew: metacompact = false
public theorem cert5cc8f3d9446aef3f : ¬(TopologyByExample.MetacompactSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TychonoffCorkscrew.not_metacompactSpace
-- tychonoff-corkscrew: pseudocompact = true
public theorem cert1a08b81780687b21 : TopologyByExample.PseudocompactSpace TopologyByExample.TychonoffCorkscrew.Space :=
    TopologyByExample.TychonoffCorkscrew.pseudocompactSpace
-- tychonoff-corkscrew: pseudonormal = false
public theorem certe50817b1b5239a92 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TychonoffCorkscrew.not_pseudonormal
-- tychonoff-corkscrew: regular = true
public theorem certea26fe6e54afc94e : RegularSpace TopologyByExample.TychonoffCorkscrew.Space :=
    inferInstance
-- tychonoff-corkscrew: scattered = true
public theorem cert7b09d2367c4d0959 : TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCorkscrew.Space :=
    TopologyByExample.TychonoffCorkscrew.scatteredSpace
-- tychonoff-corkscrew: sequentially-discrete = false
public theorem cert5b20dea3ee8b9140 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TailCleanupMainClosures.tychonoffCorkscrew_not_sequentiallyDiscreteSpace
-- tychonoff-corkscrew: strongly-kc = false
public theorem cert4d4db97b0fbfc182 : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TychonoffCorkscrew.not_stronglyKC
-- tychonoff-corkscrew: submetacompact = false
public theorem cert86fd02a8fd8aea6e : ¬(TopologyByExample.SubmetacompactSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TychonoffCorkscrew.not_submeta
-- tychonoff-corkscrew: weakly-lindelof = true
public theorem cert546c36d33beed6fd : TopologyByExample.WeaklyLindelofSpace TopologyByExample.TychonoffCorkscrew.Space :=
    TopologyByExample.TychonoffCorkscrew.weaklyLindelof
-- tychonoff-corkscrew: well-based = true
public theorem certf5c3514a2c59c603 : TopologyByExample.RadialMore.WellBased TopologyByExample.TychonoffCorkscrew.Space :=
    TopologyByExample.RadialMore.corkscrew
-- Result tychonoff-corkscrew/closed-plank: The closed plank quadrants
noncomputable example := @TopologyByExample.TychonoffCorkscrew.closedEmbedding_chart
assert_standard_axioms TopologyByExample.TychonoffCorkscrew.closedEmbedding_chart
-- Result tychonoff-corkscrew/right-edge: A closed infinite discrete edge
noncomputable example := @TopologyByExample.TychonoffCorkscrew.closedEmbedding_rightEdge
assert_standard_axioms TopologyByExample.TychonoffCorkscrew.closedEmbedding_rightEdge
-- Result tychonoff-corkscrew/ideal-values: Continuous functions at the ends
noncomputable example := @TopologyByExample.TychonoffCorkscrew.ideal_values_eq
assert_standard_axioms TopologyByExample.TychonoffCorkscrew.ideal_values_eq
-- Result tychonoff-corkscrew/cardinality: Cardinality
noncomputable example := @TopologyByExample.TychonoffCorkscrew.cardinality
assert_standard_axioms TopologyByExample.TychonoffCorkscrew.cardinality
-- Condition nonempty of tychonoff-corkscrew
public theorem certefbbf7409d82618d : Nonempty TopologyByExample.TychonoffCorkscrew.Space :=
    inferInstance
-- Condition nontrivial of tychonoff-corkscrew
public theorem cert0335cc472b4ce316 : Nontrivial TopologyByExample.TychonoffCorkscrew.Space :=
    inferInstance
-- ultrafilter-half-compact-extension
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterHalfCompactExtension := inferInstance
-- ultrafilter-half-compact-extension: biconnected = true
public theorem cert78e72da796698d95 : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterHalfCompactExtension :=
    TopologyByExample.UltrafilterHalfCompactExtension.biconnectedSpace
-- ultrafilter-half-compact-extension: compact = false
public theorem cert4d30216121663ac6 : ¬(CompactSpace TopologyByExample.UltrafilterHalfCompactExtension) :=
    TopologyByExample.UltrafilterHalfCompactExtension.not_compactSpace
-- ultrafilter-half-compact-extension: countable = true
public theorem certfb63484d1f7bebcc : Countable TopologyByExample.UltrafilterHalfCompactExtension :=
    inferInstance
-- ultrafilter-half-compact-extension: has-dispersion-point = false
public theorem cert736b4f0abead4750 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterHalfCompactExtension) :=
    TopologyByExample.UltrafilterHalfCompactExtension.not_hasDispersionPoint
-- ultrafilter-half-compact-extension: homogeneous = false
public theorem cert6d1b0af1f088077b : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.UltrafilterHalfCompactExtension) :=
    TopologyByExample.UltrafilterHalfCompactExtension.not_homogeneousSpace
-- ultrafilter-half-compact-extension: locally-connected = true
public theorem cert4422ea8abe7fb92e : LocallyConnectedSpace TopologyByExample.UltrafilterHalfCompactExtension :=
    TopologyByExample.UltrafilterHalfCompactExtension.locallyConnectedSpace
-- ultrafilter-half-compact-extension: t1 = true
public theorem certec27ea01dc3c0db5 : T1Space TopologyByExample.UltrafilterHalfCompactExtension :=
    TopologyByExample.UltrafilterHalfCompactExtension.t1Space
-- ultrafilter-half-compact-extension: t2 = false
public theorem cert84b1f0d06cbc033f : ¬(T2Space TopologyByExample.UltrafilterHalfCompactExtension) :=
    TopologyByExample.UltrafilterHalfCompactExtension.not_t2Space
-- ultrafilter-half-compact-extension: countable-pi-character = false
public theorem certa3f21e5d377bae7c : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.UltrafilterHalfCompactExtension) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.ultraHalf_piCharacter))
-- Condition nonempty of ultrafilter-half-compact-extension
public theorem cert46b035bbe4ba05cc : Nonempty TopologyByExample.UltrafilterHalfCompactExtension :=
    inferInstance
-- Condition nontrivial of ultrafilter-half-compact-extension
public theorem certb25c1d308dfe1802 : Nontrivial TopologyByExample.UltrafilterHalfCompactExtension :=
    TopologyByExample.UltrafilterHalfCompactExtension.nontrivial
-- wazewski-universal-dendrite
noncomputable example : TopologicalSpace TopologyByExample.UniversalDendriteConstruction.Space := inferInstance
-- wazewski-universal-dendrite: arc-connected = true
public theorem certa0b9a7a1f14eb2e1 : TopologyByExample.ArcConnectedSpace TopologyByExample.UniversalDendriteConstruction.Space :=
    TopologyByExample.UniversalDendriteConstruction.arcConnectedSpace
-- wazewski-universal-dendrite: biconnected = false
public theorem cert45b3d37725aaecef : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
    TopologyByExample.UniversalDendriteConstruction.not_biconnected
-- wazewski-universal-dendrite: compact = true
public theorem certe10b321d4a997d6d : CompactSpace TopologyByExample.UniversalDendriteConstruction.Space :=
    inferInstance
-- wazewski-universal-dendrite: contractible = true
public theorem certd614a98644142075 : ContractibleSpace TopologyByExample.UniversalDendriteConstruction.Space :=
    TopologyByExample.PolishSpaces.universalDendrite_contractible
-- wazewski-universal-dendrite: countable-dense-homogeneous = false
public theorem cert44479404b68949e2 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
    TopologyByExample.PolishSpaces.universalDendrite_not_countableDenseHomogeneous
-- wazewski-universal-dendrite: cw-complex = false
public theorem cert2bfb2ea74ac55b26 : ¬(TopologyByExample.CWComplexSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
    TopologyByExample.CWComplexes.universalDendrite_not_cw
-- wazewski-universal-dendrite: dim-at-most-one = true
public theorem cert5e5043e19c922fc8 : TopologyByExample.DimAtMostOneSpace TopologyByExample.UniversalDendriteConstruction.Space :=
    TopologyByExample.PolishSpaces.universalDendrite_dimAtMostOne
-- wazewski-universal-dendrite: finite = false
public theorem certf7d43bb03ad9ef25 : ¬(Finite TopologyByExample.UniversalDendriteConstruction.Space) :=
    @Infinite.not_finite _ TopologyByExample.UniversalDendriteConstruction.infinite
-- wazewski-universal-dendrite: fixed-point-property = true
public theorem cert69eb9c81b7e1f123 : TopologyByExample.FixedPointProperty TopologyByExample.UniversalDendriteConstruction.Space :=
    TopologyByExample.PolishSpaces.universalDendrite_fixedPointProperty
-- wazewski-universal-dendrite: has-countable-dispersion-set = true
public theorem cert8590c0acf7655ba6 : TopologyByExample.HasCountableDispersionSet TopologyByExample.UniversalDendriteConstruction.Space :=
    TopologyByExample.PolishSpaces.universalDendrite_hasCountableDispersionSet
-- wazewski-universal-dendrite: homogeneous = false
public theorem cert5c774ecc89717deb : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
    TopologyByExample.PolishSpaces.universalDendrite_not_homogeneous
-- wazewski-universal-dendrite: linearly-orderable = false
public theorem cert326a694ed733f2e3 : ¬(∃ o : LinearOrder TopologyByExample.UniversalDendriteConstruction.Space, @OrderTopology TopologyByExample.UniversalDendriteConstruction.Space _ o.toPreorder) :=
    TopologyByExample.CompactHausdorff.wazewskiUniversalDendrite_not_linearlyOrderable
-- wazewski-universal-dendrite: locally-arc-connected = true
public theorem certf7772b694cfaa788 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.UniversalDendriteConstruction.Space :=
    TopologyByExample.UniversalDendriteConstruction.locallyArcConnectedSpace
-- wazewski-universal-dendrite: metrizable = true
public theorem cert47b136371ac85003 : TopologicalSpace.MetrizableSpace TopologyByExample.UniversalDendriteConstruction.Space :=
    inferInstance
-- wazewski-universal-dendrite: rigid = false
public theorem cert4e521b420776de06 : ¬(TopologyByExample.RigidSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
    TopologyByExample.UniversalDendriteConstruction.not_rigidSpace
-- Result wazewski-universal-dendrite/branch-point-order: Countably infinite neighbourhood order at branch points
noncomputable example := @TopologyByExample.UniversalDendriteConstruction.branch_neighborhood_order
assert_standard_axioms TopologyByExample.UniversalDendriteConstruction.branch_neighborhood_order
-- Result wazewski-universal-dendrite/branch-points: Exact branch-point characterization
noncomputable example := @TopologyByExample.UniversalDendriteConstruction.branch_characterization
assert_standard_axioms TopologyByExample.UniversalDendriteConstruction.branch_characterization
-- Result wazewski-universal-dendrite/branch-points-continuumwise-dense: Every nondegenerate subcontinuum contains a branch point
noncomputable example := @TopologyByExample.UniversalDendriteConstruction.subcontinuum_contains_branch
assert_standard_axioms TopologyByExample.UniversalDendriteConstruction.subcontinuum_contains_branch
-- Result wazewski-universal-dendrite/dendrite: The inverse limit is a dendrite
noncomputable example := @TopologyByExample.UniversalDendriteConstruction.nondegenerate_dendrite
assert_standard_axioms TopologyByExample.UniversalDendriteConstruction.nondegenerate_dendrite
-- Result wazewski-universal-dendrite/planar: A closed embedding in the plane
noncomputable example := @TopologyByExample.UniversalDendriteConstruction.planar
assert_standard_axioms TopologyByExample.UniversalDendriteConstruction.planar
-- Result wazewski-universal-dendrite/universal: Universality for dendrites
noncomputable example := @TopologyByExample.UniversalDendriteConstruction.universal
assert_standard_axioms TopologyByExample.UniversalDendriteConstruction.universal
-- Condition nonempty of wazewski-universal-dendrite
public theorem certb061f9a221c76e8b : Nonempty TopologyByExample.UniversalDendriteConstruction.Space :=
    inferInstance
-- Condition nontrivial of wazewski-universal-dendrite
public theorem cert602fbdb13b28a56f : Nontrivial TopologyByExample.UniversalDendriteConstruction.Space :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces02
