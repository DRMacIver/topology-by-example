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
public import TopologyByExample.Operators.CocountableRefinement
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
public import TopologyByExample.Spaces.AlphaMatrices
public import TopologyByExample.Spaces.AlphaSeparations
public import TopologyByExample.Spaces.AlteredLongRay
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.BetaNWithOpenPointOverTwoUltrafilters
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.BingPart02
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
public import TopologyByExample.Spaces.CofiniteSuspension
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
public import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
public import TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77
public import TopologyByExample.Spaces.CompactT1HomogeneousInt.Basic
public import TopologyByExample.Spaces.CountableMetricHedgehog
public import TopologyByExample.Spaces.CozeroStarTree
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Spaces.DeletedIntegerContinuum
public import TopologyByExample.Spaces.DiscreteAlephOmega
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.ExtensionCardinality
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.GoodManifoldPart05
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HewittNeighbourhoods
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IntervalFan
public import TopologyByExample.Spaces.JoinedLongRays
public import TopologyByExample.Spaces.KModifiedHewittBernsteinTPD
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KnasterDeletedPlankBouquet
public import TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.Spaces.LongSpaceCardinalities
public import TopologyByExample.Spaces.MarkedBalogh
public import TopologyByExample.Spaces.MarkerSeparation
public import TopologyByExample.Spaces.MillerAttachmentSpaces
public import TopologyByExample.Spaces.MillerBiconnectedSet
public import TopologyByExample.Spaces.MillerNyikosBlowUpSpaces
public import TopologyByExample.Spaces.MillerPowerBlowUps
public import TopologyByExample.Spaces.MooreWords
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.OrderedRigidity
public import TopologyByExample.Spaces.OrderedTree
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealLayeredSpace
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Spaces.RudinBoxHomeomorphisms
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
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
public import TopologyByExample.Spaces.ThreeColourGraph
public import TopologyByExample.Spaces.ThreeColourHomotopy
public import TopologyByExample.Spaces.ThreeColourMaps
public import TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace
public import TopologyByExample.Spaces.TorsionNormal
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.TychonoffCorkscrew
public import TopologyByExample.Spaces.UniformCorkscrewCone
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.UniversalDendrite
public import TopologyByExample.Spaces.WalledTwoEndedQuadrant
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BelowMeasurable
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
public import TopologyByExample.Theorems.CollectionwisePairs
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
public import TopologyByExample.Theorems.Consolidated.AffineRotations
public import TopologyByExample.Theorems.Consolidated.CantorOrbit
public import TopologyByExample.Theorems.Consolidated.Dimension
public import TopologyByExample.Theorems.Consolidated.DoubleMidset
public import TopologyByExample.Theorems.Consolidated.FreeBoolean
public import TopologyByExample.Theorems.Consolidated.FreeGroups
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
public import TopologyByExample.Theorems.GoodManifoldPairs
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomologyPairs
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
public import TopologyByExample.Theorems.LocalHomotopy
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
public import TopologyByExample.Theorems.PairDensity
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
public import TopologyByExample.Theorems.RealcompactFibres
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
public import TopologyByExample.Theorems.SeparationQuotientProduct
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

namespace TopologyByExample.Generated.ContentCheck.Spaces02

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- alpha-matrices: Matrix spaces for sequence amalgamation
noncomputable example (p : TopologyByExample.Alpha.Matrix.Plan) : TopologicalSpace (TopologyByExample.Alpha.Matrix.Point p) := inferInstance
-- Family value alpha-matrices/countable: countable = true
example (p : TopologyByExample.Alpha.Matrix.Plan) :
    Countable (TopologyByExample.Alpha.Matrix.Point p) :=
    inferInstance
-- Family value alpha-matrices/nonempty: nonempty = true
example (p : TopologyByExample.Alpha.Matrix.Plan) :
    Nonempty (TopologyByExample.Alpha.Matrix.Point p) :=
    inferInstance
-- Family value alpha-matrices/nontrivial: nontrivial = true
example (p : TopologyByExample.Alpha.Matrix.Plan) :
    Nontrivial (TopologyByExample.Alpha.Matrix.Point p) :=
    inferInstance
-- Result alpha-matrices/tests: Constructing the family of tests
noncomputable example := @TopologyByExample.Alpha.Matrix.exists_tests
assert_standard_axioms TopologyByExample.Alpha.Matrix.exists_tests
-- Result alpha-matrices/separation: Separation of the two amalgamation properties
noncomputable example := @TopologyByExample.Alpha.Matrix.separates
assert_standard_axioms TopologyByExample.Alpha.Matrix.separates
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
    TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins I) :=
    TopologyByExample.locallyInjectivelyPathConnectedSpace_lineWithOrigins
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
-- Family value lines-with-origins/not-abelian-fundamental-group: abelian-fundamental-group = false when infinite
example (I : Type u) [h_infinite : Infinite I] :
    ¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.LineWithOrigins.not_abelian
-- Family value lines-with-origins/not-arc-connected: arc-connected = false when nontrivial
example (I : Type u) [h_nontrivial : Nontrivial I] :
    ¬(TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.not_injectivelyPathConnectedSpace_lineWithOrigins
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
-- Family value lines-with-origins/not-finitely-generated-fundamental-group: finitely-generated-fundamental-group = false when infinite
example (I : Type u) [h_infinite : Infinite I] :
    ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.LineWithOrigins.not_fg
-- Family value lines-with-origins/not-finitely-generated-homology: finitely-generated-homology = false when infinite
example (I : Type u) [h_infinite : Infinite I] :
    ¬(TopologyByExample.FinitelyGeneratedHomologySpace (TopologyByExample.LineWithOrigins I)) :=
    TopologyByExample.LineWithOrigins.not_fgHomology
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
-- Result lines-with-origins/fundamental-group-quotients: Labelling the origins gives fundamental group quotients
noncomputable example := @TopologyByExample.LineWithOrigins.quotient_group
assert_standard_axioms TopologyByExample.LineWithOrigins.quotient_group
-- Result lines-with-origins/infinite-free-quotient: Infinitely many origins give a free quotient of infinite rank
noncomputable example := @TopologyByExample.LineWithOrigins.free_quotient
assert_standard_axioms TopologyByExample.LineWithOrigins.free_quotient
-- altered-long-ray
noncomputable example : TopologicalSpace TopologyByExample.AlteredLongRay := inferInstance
-- altered-long-ray: baire = true
example : BaireSpace TopologyByExample.AlteredLongRay :=
    TopologyByExample.AlteredLongRay.baireSpace
-- altered-long-ray: cardinality-c = true
example : Cardinal.mk TopologyByExample.AlteredLongRay = Cardinal.continuum :=
    TopologyByExample.LongSpaceCardinalities.alteredLongRay
-- altered-long-ray: connected = true
example : PreconnectedSpace TopologyByExample.AlteredLongRay :=
    TopologyByExample.AlteredLongRay.preconnectedSpace
-- altered-long-ray: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.AlteredLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.AlteredLongRay.not_countableChainCondition
-- altered-long-ray: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.AlteredLongRay) :=
    TopologyByExample.AlteredLongRay.not_tight
-- altered-long-ray: cut-point-space = false
example : ¬(TopologyByExample.CutPointSpace TopologyByExample.AlteredLongRay) :=
    TopologyByExample.CutMore.alteredEnd
-- altered-long-ray: functionally-hausdorff = true
example : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.AlteredLongRay :=
    TopologyByExample.AlteredLongRay.functionallyHausdorffSpace
-- altered-long-ray: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.AlteredLongRay) :=
    TopologyByExample.TailCleanupMainClosures.alteredLongRay_not_hasCountableDispersionSet
-- altered-long-ray: has-cut-point = true
example : TopologyByExample.HasCutPoint TopologyByExample.AlteredLongRay :=
    TopologyByExample.CutMore.altered
-- altered-long-ray: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.AlteredLongRay) :=
    TopologyByExample.AlteredLongRay.not_locallyConnectedSpace
-- altered-long-ray: locally-orderable = true
example : TopologyByExample.LocallyOrderableSpace TopologyByExample.AlteredLongRay :=
    TopologyByExample.LocalMore.altered
-- altered-long-ray: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AlteredLongRay) :=
    TopologyByExample.AlteredLongRay.not_pathPreconnectedSpace
-- altered-long-ray: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.AlteredLongRay) :=
    TopologyByExample.AlteredLongRay.not_semiregularSpace
-- altered-long-ray: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.AlteredLongRay :=
    TopologyByExample.AlteredLongRay.seqCompactSpace
-- altered-long-ray: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlteredLongRay) :=
    TopologyByExample.AlteredLongRay.not_totallyPathDisconnectedSpace
-- altered-long-ray: weakly-lindelof = true
example : TopologyByExample.WeaklyLindelofSpace TopologyByExample.AlteredLongRay :=
    TopologyByExample.AlteredLongRay.weaklyLindelof
-- altered-long-ray: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.AlteredLongRay :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_alteredLongRay.trans Cardinal.aleph_one_le_continuum)
-- altered-long-ray: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.AlteredLongRay) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_alteredLongRay))
-- altered-long-ray: gdelta-points = false
example : ¬(∀ x : TopologyByExample.AlteredLongRay, IsGδ ({x} : Set TopologyByExample.AlteredLongRay)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.pseudocharacter_alteredLongRay)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- Result altered-long-ray/not-regular-at-infinity: Not regular at the added point
noncomputable example := @TopologyByExample.AlteredLongRay.not_regular_at_infty
assert_standard_axioms TopologyByExample.AlteredLongRay.not_regular_at_infty
-- Condition nonempty of altered-long-ray
example : Nonempty TopologyByExample.AlteredLongRay :=
    inferInstance
-- beta-n-with-open-point-over-two-ultrafilters
noncomputable example : TopologicalSpace TopologyByExample.BetaNWithOpenPoint := inferInstance
-- beta-n-with-open-point-over-two-ultrafilters: compact = true
example : CompactSpace TopologyByExample.BetaNWithOpenPoint :=
    TopologyByExample.BetaNWithOpenPoint.compactSpace
-- beta-n-with-open-point-over-two-ultrafilters: f-space = true
example : TopologyByExample.FSpace TopologyByExample.BetaNWithOpenPoint :=
    TopologyByExample.BetaNWithOpenPoint.fSpace
-- beta-n-with-open-point-over-two-ultrafilters: t0 = true
example : T0Space TopologyByExample.BetaNWithOpenPoint :=
    TopologyByExample.BetaNWithOpenPoint.t0Space
-- beta-n-with-open-point-over-two-ultrafilters: t1 = false
example : ¬(T1Space TopologyByExample.BetaNWithOpenPoint) :=
    TopologyByExample.BetaNWithOpenPoint.not_t1Space
-- beta-n-with-open-point-over-two-ultrafilters: zero-set-f-space = false
example : ¬(TopologyByExample.ZeroSetFSpace TopologyByExample.BetaNWithOpenPoint) :=
    TopologyByExample.BetaNWithOpenPoint.not_zeroSetFSpace
-- beta-n-with-open-point-over-two-ultrafilters: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.BetaNWithOpenPoint) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.betaOpen_spread))
-- beta-n-with-open-point-over-two-ultrafilters: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BetaNWithOpenPoint) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.betaOpen_tightness))
-- beta-n-with-open-point-over-two-ultrafilters: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight TopologyByExample.BetaNWithOpenPoint :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.betaOpen_piWeight (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- beta-n-with-open-point-over-two-ultrafilters: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.BetaNWithOpenPoint = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.betaOpen_size
-- beta-n-with-open-point-over-two-ultrafilters: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.BetaNWithOpenPoint :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.betaOpen_weight)
-- Condition nonempty of beta-n-with-open-point-over-two-ultrafilters
example : Nonempty TopologyByExample.BetaNWithOpenPoint :=
    inferInstance
-- Condition nontrivial of beta-n-with-open-point-over-two-ultrafilters
example : Nontrivial TopologyByExample.BetaNWithOpenPoint :=
    inferInstance
-- branching-chains-scott
noncomputable example : TopologicalSpace TopologyByExample.BranchingChains.Point := inferInstance
-- branching-chains-scott: baire = false
example : ¬(BaireSpace TopologyByExample.BranchingChains.Point) :=
    TopologyByExample.BranchingChains.not_baire
-- branching-chains-scott: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.BranchingChains.Point :=
    inferInstance
-- branching-chains-scott: compact = false
example : ¬(CompactSpace TopologyByExample.BranchingChains.Point) :=
    TopologyByExample.BranchingChains.not_compact
-- branching-chains-scott: core-compact = false
example : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.BranchingChains.Point) :=
    TopologyByExample.BranchingChains.not_coreCompact
-- branching-chains-scott: countable = true
example : Countable TopologyByExample.BranchingChains.Point :=
    inferInstance
-- branching-chains-scott: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BranchingChains.Point :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_countablyMetacompactSpace
-- branching-chains-scott: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.BranchingChains.Point) :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_not_countablyParacompactSpace
-- branching-chains-scott: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.BranchingChains.Point) :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_not_frechetUrysohnSpace
-- branching-chains-scott: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.BranchingChains.Point, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_not_limitPointCompact
-- branching-chains-scott: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.BranchingChains.Point :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_locallyPathConnectedSpace
-- branching-chains-scott: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.BranchingChains.Point) :=
    TopologyByExample.BranchingChains.not_paracompactSpace
-- branching-chains-scott: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.BranchingChains.Point :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_pathPreconnectedSpace
-- branching-chains-scott: scott = true
example : TopologyByExample.ScottTopologySpace TopologyByExample.BranchingChains.Point :=
    inferInstance
-- branching-chains-scott: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BranchingChains.Point)) :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_not_secondCategory
-- branching-chains-scott: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.BranchingChains.Point) :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_not_semiregularSpace
-- branching-chains-scott: sober = true
example : TopologyByExample.SoberSpace TopologyByExample.BranchingChains.Point :=
    inferInstance
-- branching-chains-scott: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.BranchingChains.Point) :=
    TopologyByExample.MediumCluster3MainClosures.branchingChains_not_weaklyLocallyCompactSpace
-- Result branching-chains-scott/separating-tips: Separating the tips
noncomputable example := @TopologyByExample.BranchingChains.separate_tips
assert_standard_axioms TopologyByExample.BranchingChains.separate_tips
-- Condition nonempty of branching-chains-scott
example : Nonempty TopologyByExample.BranchingChains.Point :=
    inferInstance
-- Condition nontrivial of branching-chains-scott
example : Nontrivial TopologyByExample.BranchingChains.Point :=
    inferInstance
-- bridge-tree-balogh
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.BaloghOnly := inferInstance
-- bridge-tree-balogh: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.BaloghOnly :=
    TopologyByExample.BridgeProfiles.BaloghOnly.biconnectedSpace
-- bridge-tree-balogh: cardinality-c = true
example : Cardinal.mk TopologyByExample.BridgeProfiles.BaloghOnly = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.BaloghOnly.treeCard
-- bridge-tree-balogh: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BridgeProfiles.BaloghOnly, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-balogh: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.BridgeProfiles.BaloghOnly :=
    TopologyByExample.BridgeProfiles.BaloghOnly.completelyNormalSpace
-- bridge-tree-balogh: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.BaloghOnly), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-balogh: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
    TopologyByExample.BridgeProfiles.BaloghOnly.not_countablyMetacompactSpace
-- bridge-tree-balogh: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.BaloghOnly :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-balogh: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.BaloghOnly) :=
    TopologyByExample.BridgeProfiles.BaloghOnly.not_hasDispersionPoint
-- bridge-tree-balogh: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.BaloghOnly :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-balogh: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.BaloghOnly :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-balogh: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-balogh: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.BaloghOnly)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-balogh: sequential = false
example : ¬(SequentialSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
    TopologyByExample.BiconnectedBridgeTree.not_sequential
-- bridge-tree-balogh: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.BaloghOnly) :=
    TopologyByExample.BridgeProfiles.BaloghOnly.not_sequentiallyDiscreteSpace
-- bridge-tree-balogh: t2 = true
example : T2Space TopologyByExample.BridgeProfiles.BaloghOnly :=
    TopologyByExample.BridgeProfiles.BaloghOnly.t2Space
-- Condition nonempty of bridge-tree-balogh
example : Nonempty TopologyByExample.BridgeProfiles.BaloghOnly :=
    inferInstance
-- Condition nontrivial of bridge-tree-balogh
example : Nontrivial TopologyByExample.BridgeProfiles.BaloghOnly :=
    inferInstance
-- bridge-tree-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.Corkscrew := inferInstance
-- bridge-tree-corkscrew: baire = false
example : ¬(BaireSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_baireSpace
-- bridge-tree-corkscrew: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.Corkscrew :=
    TopologyByExample.BridgeProfiles.Corkscrew.biconnectedSpace
-- bridge-tree-corkscrew: cardinality-c = true
example : Cardinal.mk TopologyByExample.BridgeProfiles.Corkscrew = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.Corkscrew.treeCard
-- bridge-tree-corkscrew: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BridgeProfiles.Corkscrew, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-corkscrew: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.Corkscrew), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-corkscrew: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_tightness
-- bridge-tree-corkscrew: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.Corkscrew :=
    TopologyByExample.BridgeProfiles.Corkscrew.countablyMetacompactSpace
-- bridge-tree-corkscrew: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_countablyParacompactSpace
-- bridge-tree-corkscrew: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_firstCountableTopology
-- bridge-tree-corkscrew: functionally-hausdorff = false
example : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_functionallyHausdorffSpace
-- bridge-tree-corkscrew: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.Corkscrew :=
    TopologyByExample.BridgeProfiles.Corkscrew.dispersion
-- bridge-tree-corkscrew: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_hasDispersionPoint
-- bridge-tree-corkscrew: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.Corkscrew :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-corkscrew: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.Corkscrew :=
    TopologyByExample.BridgeProfiles.Corkscrew.homeomorphismFixedPointProperty
-- bridge-tree-corkscrew: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_homogeneousSpace
-- bridge-tree-corkscrew: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_metacompactSpace
-- bridge-tree-corkscrew: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_pseudocompactSpace
-- bridge-tree-corkscrew: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-corkscrew: regular = true
example : RegularSpace TopologyByExample.BridgeProfiles.Corkscrew :=
    TopologyByExample.BridgeProfiles.Corkscrew.regularSpace
-- bridge-tree-corkscrew: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.Corkscrew)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-corkscrew: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_separableSpace
-- bridge-tree-corkscrew: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_sequentiallyDiscreteSpace
-- bridge-tree-corkscrew: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BridgeProfiles.Corkscrew) :=
    TopologyByExample.BridgeProfiles.Corkscrew.not_stronglyConnectedSpace
-- bridge-tree-corkscrew: t2 = true
example : T2Space TopologyByExample.BridgeProfiles.Corkscrew :=
    TopologyByExample.BridgeProfiles.Corkscrew.t2Space
-- Condition nonempty of bridge-tree-corkscrew
example : Nonempty TopologyByExample.BridgeProfiles.Corkscrew :=
    inferInstance
-- Condition nontrivial of bridge-tree-corkscrew
example : Nontrivial TopologyByExample.BridgeProfiles.Corkscrew :=
    inferInstance
-- circle-cross-real-projective-plane-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WTubeP := inferInstance
-- circle-cross-real-projective-plane-oscillating-wedge: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTubeP :=
    TopologyByExample.Wild.WTubeP.abelian
-- circle-cross-real-projective-plane-oscillating-wedge: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTubeP) :=
    TopologyByExample.Wild.WTubeP.asph
-- circle-cross-real-projective-plane-oscillating-wedge: compact = true
example : CompactSpace TopologyByExample.Wild.WTubeP :=
    TopologyByExample.Wild.WTubeP.compact
-- circle-cross-real-projective-plane-oscillating-wedge: connected = true
example : PreconnectedSpace TopologyByExample.Wild.WTubeP :=
    TopologyByExample.Wild.WTubeP.connected
-- circle-cross-real-projective-plane-oscillating-wedge: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTubeP :=
    TopologyByExample.Wild.WTubeP.cw
-- circle-cross-real-projective-plane-oscillating-wedge: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTubeP :=
    TopologyByExample.Wild.WTubeP.euler
-- circle-cross-real-projective-plane-oscillating-wedge: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTubeP) :=
    TopologyByExample.Wild.WTubeP.finite
-- circle-cross-real-projective-plane-oscillating-wedge: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTubeP) :=
    TopologyByExample.Wild.WTubeP.orbits
-- circle-cross-real-projective-plane-oscillating-wedge: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTubeP) :=
    TopologyByExample.Wild.WTubeP.fpp
-- circle-cross-real-projective-plane-oscillating-wedge: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTubeP) :=
    TopologyByExample.Wild.WTubeP.hspace
-- circle-cross-real-projective-plane-oscillating-wedge: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTubeP :=
    TopologyByExample.Wild.WTubeP.hfpp
-- circle-cross-real-projective-plane-oscillating-wedge: torsion-free-fundamental-group = false
example : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTubeP) :=
    TopologyByExample.Wild.WTubeP.torsion
-- Condition nonempty of circle-cross-real-projective-plane-oscillating-wedge
example : Nonempty TopologyByExample.Wild.WTubeP :=
    inferInstance
-- circle-cross-rp3
noncomputable example : TopologicalSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) := inferInstance
-- circle-cross-rp3: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.RealProjectiveThreeSpace) :=
    TopologyByExample.circleCrossRP3_eulerCharacteristicZero
-- circle-cross-rp3: rationally-acyclic = false
example : ¬(TopologyByExample.RationallyAcyclicSpace (Circle × TopologyByExample.RealProjectiveThreeSpace)) :=
    TopologyByExample.circleCrossRP3_not_rationallyAcyclic
-- circle-cross-rp3-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WTubeP3 := inferInstance
-- circle-cross-rp3-oscillating-wedge: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTubeP3) :=
    TopologyByExample.Wild.WTubeP3.asph
-- circle-cross-rp3-oscillating-wedge: compact = true
example : CompactSpace TopologyByExample.Wild.WTubeP3 :=
    TopologyByExample.Wild.WTubeP3.compact
-- circle-cross-rp3-oscillating-wedge: connected = true
example : PreconnectedSpace TopologyByExample.Wild.WTubeP3 :=
    TopologyByExample.Wild.WTubeP3.connected
-- circle-cross-rp3-oscillating-wedge: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTubeP3 :=
    TopologyByExample.Wild.WTubeP3.cw
-- circle-cross-rp3-oscillating-wedge: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTubeP3 :=
    TopologyByExample.Wild.WTubeP3.euler
-- circle-cross-rp3-oscillating-wedge: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTubeP3) :=
    TopologyByExample.Wild.WTubeP3.finite
-- circle-cross-rp3-oscillating-wedge: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTubeP3) :=
    TopologyByExample.Wild.WTubeP3.orbits
-- circle-cross-rp3-oscillating-wedge: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTubeP3) :=
    TopologyByExample.Wild.WTubeP3.fpp
-- circle-cross-rp3-oscillating-wedge: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTubeP3 :=
    TopologyByExample.Wild.WTubeP3.hspace
-- circle-cross-rp3-oscillating-wedge: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTubeP3 :=
    TopologyByExample.Wild.WTubeP3.hfpp
-- circle-cross-rp3-oscillating-wedge: torsion-free-fundamental-group = false
example : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTubeP3) :=
    TopologyByExample.Wild.WTubeP3.torsion
-- Condition nonempty of circle-cross-rp3-oscillating-wedge
example : Nonempty TopologyByExample.Wild.WTubeP3 :=
    inferInstance
-- circle-cross-sphere-stick
noncomputable example : TopologicalSpace TopologyByExample.CircleSphereStick := inferInstance
-- circle-cross-sphere-stick: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.abelian
-- circle-cross-sphere-stick: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.CircleSphereStick) :=
    TopologyByExample.CircleSphereStick.notAspherical
-- circle-cross-sphere-stick: compact = true
example : CompactSpace TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.compact
-- circle-cross-sphere-stick: connected = true
example : PreconnectedSpace TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.connected
-- circle-cross-sphere-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.cw
-- circle-cross-sphere-stick: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CircleSphereStick) :=
    TopologyByExample.CircleSphereStick.dimension
-- circle-cross-sphere-stick: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.euler
-- circle-cross-sphere-stick: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CircleSphereStick) :=
    TopologyByExample.CircleSphereStick.infiniteGroup
-- circle-cross-sphere-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.finitelyManyOrbits
-- circle-cross-sphere-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleSphereStick) :=
    TopologyByExample.CircleSphereStick.noFpp
-- circle-cross-sphere-stick: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CircleSphereStick) :=
    TopologyByExample.CircleSphereStick.noHSpace
-- circle-cross-sphere-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.hfpp
-- circle-cross-sphere-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CircleSphereStick) :=
    TopologyByExample.CircleSphereStick.nonhomogeneous
-- circle-cross-sphere-stick: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.torsionFreeGroup
-- circle-cross-sphere-stick: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CircleSphereStick :=
    TopologyByExample.CircleSphereStick.torsionFree
-- Condition nonempty of circle-cross-sphere-stick
example : Nonempty TopologyByExample.CircleSphereStick :=
    inferInstance
-- closure-fourteen-set-example
noncomputable example : TopologicalSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace := inferInstance
-- closure-fourteen-set-example: cardinality-c = true
example : Cardinal.mk TopologyByExample.ClosureComplementSubsets.ClosureSpace = Cardinal.continuum :=
    TopologyByExample.ClosureComplementSubsets.cardinality_closure
-- closure-fourteen-set-example: compact = true
example : CompactSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
    TopologyByExample.ClosureComplementSubsets.compact_closure
-- closure-fourteen-set-example: connected = false
example : ¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_preconnected_closure
-- closure-fourteen-set-example: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
    TopologyByExample.HomeoGroups.closureFourteen_finitelyManyOrbits
-- closure-fourteen-set-example: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
    TopologyByExample.PolishSpaces.closureFourteenSet_hasIsolatedPoint
-- closure-fourteen-set-example: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.ClosureComplementSubsets.ClosureSpace, @OrderTopology TopologyByExample.ClosureComplementSubsets.ClosureSpace _ o.toPreorder :=
    TopologyByExample.CompactHausdorff.closureFourteenSetExample_linearlyOrderable
-- closure-fourteen-set-example: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_locallyConnected_closure
-- closure-fourteen-set-example: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
    TopologyByExample.ClosureComplementSubsets.metrizable_closure
-- closure-fourteen-set-example: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ClosureSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_totallyPathDisconnected_closure
-- Condition nonempty of closure-fourteen-set-example
example : Nonempty TopologyByExample.ClosureComplementSubsets.ClosureSpace :=
    TopologyByExample.ClosureComplementSubsets.nonempty_closure
-- cofinite-suspension
noncomputable example : TopologicalSpace TopologyByExample.CofiniteSuspension.Space := inferInstance
-- cofinite-suspension: countable = true
example : Countable TopologyByExample.CofiniteSuspension.Space :=
    inferInstance
-- cofinite-suspension: finite = false
example : ¬(Finite TopologyByExample.CofiniteSuspension.Space) :=
    TopologyByExample.CofiniteSuspension.notFinite
-- cofinite-suspension: finitely-generated-fundamental-group = false
example : ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.CofiniteSuspension.Space) :=
    TopologyByExample.CofiniteSuspension.not_fg_pi1
-- cofinite-suspension: finitely-generated-homology = false
example : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.CofiniteSuspension.Space) :=
    TopologyByExample.CofiniteSuspension.not_fg_homology
-- cofinite-suspension: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.CofiniteSuspension.Space :=
    TopologyByExample.CofiniteSuspension.hyperconnected
-- cofinite-suspension: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.CofiniteSuspension.Space :=
    TopologyByExample.CofiniteSuspension.noetherian
-- cofinite-suspension: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteSuspension.Space :=
    TopologyByExample.CofiniteSuspension.pathConnected
-- cofinite-suspension: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CofiniteSuspension.Space) :=
    TopologyByExample.CofiniteSuspension.not_trivial
-- Result cofinite-suspension/first-homology: Infinitely generated first homology
noncomputable example := @TopologyByExample.CofiniteSuspension.not_moduleFinite
assert_standard_axioms TopologyByExample.CofiniteSuspension.not_moduleFinite
-- Condition nonempty of cofinite-suspension
example : Nonempty TopologyByExample.CofiniteSuspension.Space :=
    inferInstance
-- Condition nontrivial of cofinite-suspension
example : Nontrivial TopologyByExample.CofiniteSuspension.Space :=
    inferInstance
-- collapsed-bernstein-set
noncomputable example : TopologicalSpace TopologyByExample.CollapsedBernstein.Space := inferInstance
-- collapsed-bernstein-set: compact = false
example : ¬(CompactSpace TopologyByExample.CollapsedBernstein.Space) :=
    TopologyByExample.CollapsedBernstein.not_compactSpace
-- collapsed-bernstein-set: connected = true
example : PreconnectedSpace TopologyByExample.CollapsedBernstein.Space :=
    inferInstance
-- collapsed-bernstein-set: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.CollapsedBernstein.Space) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedBernstein.not_firstCountableTopology
-- collapsed-bernstein-set: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.CollapsedBernstein.Space :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedBernstein.frechetUrysohnSpace
-- collapsed-bernstein-set: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CollapsedBernstein.Space) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedBernstein.not_hasCountableDispersionSet
-- collapsed-bernstein-set: lindelof = true
example : LindelofSpace TopologyByExample.CollapsedBernstein.Space :=
    TopologyByExample.CollapsedBernstein.lindelofSpace
-- collapsed-bernstein-set: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.CollapsedBernstein.Space :=
    inferInstance
-- collapsed-bernstein-set: metrizable = false
example : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CollapsedBernstein.Space) :=
    TopologyByExample.CollapsedBernstein.not_metrizableSpace
-- collapsed-bernstein-set: perfectly-normal = true
example : PerfectlyNormalSpace TopologyByExample.CollapsedBernstein.Space :=
    inferInstance
-- collapsed-bernstein-set: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CollapsedBernstein.Space)) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedBernstein.not_secondCategory
-- collapsed-bernstein-set: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.CollapsedBernstein.Space :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedBernstein.separableSpace
-- collapsed-bernstein-set: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.CollapsedBernstein.Space) :=
    TopologyByExample.MediumCluster8MainClosures.CollapsedBernstein.not_sigmaCompactSpace
-- collapsed-bernstein-set: t1 = true
example : T1Space TopologyByExample.CollapsedBernstein.Space :=
    inferInstance
-- collapsed-bernstein-set: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CollapsedBernstein.Space :=
    inferInstance
-- Condition nonempty of collapsed-bernstein-set
example : Nonempty TopologyByExample.CollapsedBernstein.Space :=
    inferInstance
-- compact-t1-homogeneous-non-bihomogeneous-int
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt := inferInstance
-- compact-t1-homogeneous-non-bihomogeneous-int: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt) :=
    TopologyByExample.OpenProblemSpacesMainClosures.compactT1Homogeneous_not_biconnected
-- compact-t1-homogeneous-non-bihomogeneous-int: bihomogeneous = false
example : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt) :=
    TopologyByExample.OpenProblemFrontierSpaces.compactT1HomogeneousNonBihomogeneousInt_not_bihomogeneous
-- compact-t1-homogeneous-non-bihomogeneous-int: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    TopologyByExample.OpenProblemSpacesMainClosures.compactT1Homogeneous_coherent
-- compact-t1-homogeneous-non-bihomogeneous-int: compact = true
example : CompactSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    inferInstance
-- compact-t1-homogeneous-non-bihomogeneous-int: countable = true
example : Countable TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    TopologyByExample.OpenProblems.Solutions.TbeOp4927.countable
-- compact-t1-homogeneous-non-bihomogeneous-int: finite = false
example : ¬(Finite TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt) :=
    TopologyByExample.OpenProblems.Solutions.TbeOp4927.not_finite
-- compact-t1-homogeneous-non-bihomogeneous-int: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    inferInstance
-- compact-t1-homogeneous-non-bihomogeneous-int: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    TopologyByExample.OpenProblems.Solutions.TbeOp4927.preirreducibleSpace
-- compact-t1-homogeneous-non-bihomogeneous-int: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    TopologyByExample.OpenProblemSpacesMainClosures.compactT1Homogeneous_locallyCompact
-- compact-t1-homogeneous-non-bihomogeneous-int: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    TopologyByExample.NoetherianValues.integers
-- compact-t1-homogeneous-non-bihomogeneous-int: second-countable = true
example : SecondCountableTopology TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    TopologyByExample.OpenProblemSpacesMainClosures.compactT1Homogeneous_secondCountable
-- compact-t1-homogeneous-non-bihomogeneous-int: t1 = true
example : T1Space TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    inferInstance
-- Condition nonempty of compact-t1-homogeneous-non-bihomogeneous-int
example : Nonempty TopologyByExample.OpenProblemFrontierSpaces.CompactT1HomogeneousNonBihomogeneousInt :=
    ⟨TopologyByExample.OpenProblems.Solutions.TbeOp4927.pt 0⟩
-- connected-fedorchuk-compactum
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) := inferInstance
-- connected-fedorchuk-compactum: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.ConnectedFedorchuk.not_cardinalityAtMostContinuum
-- connected-fedorchuk-compactum: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchuk.compactSpace
-- connected-fedorchuk-compactum: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchuk.completelyNormalSpace
-- connected-fedorchuk-compactum: connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchuk.preconnectedSpace
-- connected-fedorchuk-compactum: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchuk.not_hasNontrivialConvergentSequence
-- connected-fedorchuk-compactum: hereditarily-separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchuk.hereditarilySeparableSpace
-- connected-fedorchuk-compactum: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchuk.t2Space
-- connected-fedorchuk-compactum: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchuk.weightAtMostContinuum
-- connected-fedorchuk-compactum: zero-dimensional = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchuk.not_zeroDimensionalSpace
-- Condition nonempty of connected-fedorchuk-compactum
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of connected-fedorchuk-compactum
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.ConnectedFedorchuk.Space required_pos_diamond) :=
    inferInstance
-- connected-fedorchuk-duplicate
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond) := inferInstance
-- connected-fedorchuk-duplicate: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.ConnectedFedorchukDuplicate.not_cardinalityAtMostContinuum
-- connected-fedorchuk-duplicate: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukDuplicate.compactSpace
-- connected-fedorchuk-duplicate: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukDuplicate.completelyNormalSpace
-- connected-fedorchuk-duplicate: connected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchukDuplicate.not_preconnectedSpace
-- connected-fedorchuk-duplicate: countable-chain-condition = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ConnectedFedorchukDuplicate.not_ccc
-- connected-fedorchuk-duplicate: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukDuplicate.countablyTightSpace
-- connected-fedorchuk-duplicate: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchukDuplicate.not_hasNontrivialConvergentSequence
-- connected-fedorchuk-duplicate: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukDuplicate.t2Space
-- connected-fedorchuk-duplicate: weight-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchukDuplicate.not_weightAtMostContinuum
-- connected-fedorchuk-duplicate: zero-dimensional = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchukDuplicate.not_zeroDimensionalSpace
-- Condition nonempty of connected-fedorchuk-duplicate
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of connected-fedorchuk-duplicate
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.ConnectedFedorchukDuplicate.Space required_pos_diamond) :=
    inferInstance
-- countable-metric-hedgehog
noncomputable example : TopologicalSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog := inferInstance
-- countable-metric-hedgehog: compact = false
example : ¬(CompactSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog) :=
    TopologyByExample.Spaces.CountableMetricHedgehog.not_compact
-- countable-metric-hedgehog: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog :=
    TopologyByExample.Spaces.CountableMetricHedgehog.isCompletelyMetrizableSpace
-- countable-metric-hedgehog: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog :=
    TopologyByExample.Spaces.CountableMetricHedgehog.fpp
-- countable-metric-hedgehog: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.countableMetricHedgehog_hasCountableDispersionSet
-- countable-metric-hedgehog: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog :=
    TopologyByExample.Spaces.CountableMetricHedgehog.locallyConnected
-- countable-metric-hedgehog: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog :=
    TopologyByExample.Spaces.CountableMetricHedgehog.separable
-- countable-metric-hedgehog: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog :=
    TopologyByExample.Spaces.CountableMetricHedgehog.sigmaCompactSpace
-- Condition nonempty of countable-metric-hedgehog
example : Nonempty TopologyByExample.Spaces.CountableMetricHedgehog.Hedgehog :=
    by nonempty_of_literal (TopologyByExample.Spaces.CountableMetricHedgehog.not_compact)
-- countable-power-indiscrete-pair
noncomputable example : TopologicalSpace (ℕ → WithTopology Bool ⊤) := inferInstance
-- countable-power-indiscrete-pair: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace (ℕ → WithTopology Bool ⊤) :=
    TopologyByExample.CorePowerTransfers.locallyInjectivelyPathConnectedSpace_pi_nat_indiscretePair
-- Condition nonempty of countable-power-indiscrete-pair
example : Nonempty (ℕ → WithTopology Bool ⊤) :=
    inferInstance
-- deleted-integer
noncomputable example : TopologicalSpace TopologyByExample.DeletedIntegerContinuum.Space := inferInstance
-- Result deleted-integer/deleted-integer-presentation: The deleted integer presentation
noncomputable example := @TopologyByExample.DeletedIntegerContinuum.presentationHomeomorph
assert_standard_axioms TopologyByExample.DeletedIntegerContinuum.presentationHomeomorph
-- discrete-aleph-omega
noncomputable example : TopologicalSpace TopologyByExample.DiscreteAlephOmega.Space := inferInstance
-- member discrete-aleph-omega of discrete-spaces: hypothesis uncountable; witness X := TopologyByExample.DiscreteAlephOmega.Space
noncomputable example : TopologicalSpace TopologyByExample.DiscreteAlephOmega.Space := inferInstance
noncomputable example : DiscreteTopology TopologyByExample.DiscreteAlephOmega.Space := inferInstance
example : Uncountable TopologyByExample.DiscreteAlephOmega.Space :=
    TopologyByExample.DiscreteAlephOmega.uncountable
-- discrete-aleph-omega: discrete = true, from discrete-spaces/discrete, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    DiscreteTopology X := by
  exact inferInstance
-- discrete-aleph-omega: finite = false, from discrete-spaces/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Finite X) := by
  have h_infinite : Infinite X := inferInstance
  exact Infinite.not_finite
-- discrete-aleph-omega: nonempty = true, from discrete-spaces/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    Nonempty X := by
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- discrete-aleph-omega: countable = false, from discrete-spaces/uncountable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Countable X) := by
  exact not_countable
-- Case 1 of discrete-aleph-omega/cardinality-at-most-c: continuum-at-least-aleph-omega → cardinality-at-most-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum) :=
    TopologyByExample.DiscreteAlephOmega.le
-- Case 2 of discrete-aleph-omega/cardinality-at-most-c: ~continuum-at-least-aleph-omega → cardinality-at-most-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space ≤ Cardinal.continuum)) :=
    TopologyByExample.DiscreteAlephOmega.not_le
-- Case 1 of discrete-aleph-omega/cardinality-less-than-2-to-c: power-continuum-at-least-aleph-omega → cardinality-less-than-2-to-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space < 2 ^ Cardinal.continuum) :=
    TopologyByExample.DiscreteAlephOmega.lt_of_le
-- Case 2 of discrete-aleph-omega/cardinality-less-than-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-less-than-2-to-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.DiscreteAlephOmega.Space < 2 ^ Cardinal.continuum)) :=
    TopologyByExample.DiscreteAlephOmega.not_lt_of_not_le
-- Result discrete-aleph-omega/cardinality: Cardinality
noncomputable example := @TopologyByExample.DiscreteAlephOmega.size
assert_standard_axioms TopologyByExample.DiscreteAlephOmega.size
-- Result discrete-aleph-omega/cofinality: Comparison with the power set of the continuum
noncomputable example := @TopologyByExample.DiscreteAlephOmega.ne_power
assert_standard_axioms TopologyByExample.DiscreteAlephOmega.ne_power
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
example : TopologyByExample.AdmitsTopologicalGroupStructure ℕ :=
    TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
-- discrete-naturals: embeddable-in-real-line = true
example : TopologyByExample.EmbeddableInRealLine ℕ :=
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
example : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ)) :=
    TopologyByExample.OpenProblemSpaceProperties.nat_prod_onePointNat_not_compactOpenHomeoGroup
-- discrete-naturals-times-opc-discrete-naturals: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ) :=
    TopologyByExample.SpaceProperties.NatProdOpcHomeo.finitelyManyOrbitsSpace
-- discrete-naturals-times-opc-discrete-naturals: open-orbits = false
example : ¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ)) :=
    TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_openOrbitsSpace
-- discrete-naturals-times-opc-discrete-naturals: strongly-locally-homogeneous = false
example : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ)) :=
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
example : Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_atMost
-- discrete-ordinal-limit-successors: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_cardinal
-- Case 1 of discrete-ordinal-limit-successors/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace = Cardinal.continuum) :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_continuum_of_ch
-- Case 2 of discrete-ordinal-limit-successors/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace = Cardinal.continuum)) :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_not_continuum_of_not_ch
-- Case 1 of discrete-ordinal-limit-successors/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace < Cardinal.continuum)) :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_not_less_of_ch
-- Case 2 of discrete-ordinal-limit-successors/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace < Cardinal.continuum) :=
    TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_less_of_not_ch
-- discrete-ordinal-limit-successors: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace = Cardinal.aleph 1 :=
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
example : Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.PowerSetReals = 2 ^ Cardinal.continuum :=
    TopologyByExample.DiscreteSourceCardinalities.powerSetReals_cardinal
-- discrete-power-set-reals: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.PowerSetReals ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.DiscreteSourceCardinalities.powerSetReals_atMost
-- discrete-power-set-reals: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.PowerSetReals = Cardinal.continuum) :=
    TopologyByExample.DiscreteSourceCardinalities.powerSetReals_not_continuum
-- discrete-power-set-reals: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.DiscreteSourceCardinalities.PowerSetReals < Cardinal.continuum) :=
    TopologyByExample.DiscreteSourceCardinalities.powerSetReals_not_less
-- discrete-rational-extension
noncomputable example : TopologicalSpace TopologyByExample.DiscreteRationalExtension := inferInstance
-- discrete-rational-extension: cardinality-c = true
example : Cardinal.mk TopologyByExample.DiscreteRationalExtension = Cardinal.continuum :=
    Cardinal.mk_real
-- discrete-rational-extension: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.HomeoGroups.discreteRationalExtension_not_compactOpenHomeoGroup
-- discrete-rational-extension: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DiscreteRationalExtension :=
    TopologyByExample.DiscreteRationalExtension.isCompletelyMetrizableSpace
-- discrete-rational-extension: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.PolishSpaces.discreteRationalExtension_not_countableDenseHomogeneous
-- discrete-rational-extension: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension :=
    TopologyByExample.PolishSpaces.discreteRationalExtension_hasIsolatedPoint
-- discrete-rational-extension: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.PolishSpaces.discreteRationalExtension_not_homogeneous
-- discrete-rational-extension: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.PolishSpaces.discreteRationalExtension_not_locallyCompact
-- discrete-rational-extension: menger = false
example : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.MengerMore.discrete_rational
-- discrete-rational-extension: nowhere-locally-compact = false
example : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.PolishSpaces.discreteRationalExtension_not_nowhereLocallyCompact
-- discrete-rational-extension: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.PolishSpaces.discreteRationalExtension_not_rigid
-- discrete-rational-extension: second-countable = true
example : SecondCountableTopology TopologyByExample.DiscreteRationalExtension :=
    TopologyByExample.DiscreteRationalExtension.secondCountableTopology
-- discrete-rational-extension: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension) :=
    TopologyByExample.DiscreteRationalExtension.not_sigmaCompactSpace
-- discrete-rational-extension: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
    TopologyByExample.DiscreteRationalExtension.zeroDimensionalSpace
-- Result discrete-rational-extension/closed-embedding: A closed embedding into $\mathbb{R} \times \mathbb{R}^{\mathbb{Q}}$
noncomputable example := @TopologyByExample.DiscreteRationalExtension.isClosedEmbedding_embedding
assert_standard_axioms TopologyByExample.DiscreteRationalExtension.isClosedEmbedding_embedding
-- Condition nonempty of discrete-rational-extension
example : Nonempty TopologyByExample.DiscreteRationalExtension :=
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
example : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) :=
    TopologyByExample.HomeoGroups.discreteReals_admitsGroup
-- discrete-reals: cardinality-c = true
example : Cardinal.mk (WithDiscreteTopology ℝ) = Cardinal.continuum :=
    TopologyByExample.discreteReals_cardinalityContinuum
-- discrete-reals: closed-discrete-continuum = true
example : ∃ s : Set (WithDiscreteTopology ℝ), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.SizeTwoGapResolutions.discreteReals_closedDiscreteContinuum
-- Condition nontrivial of discrete-reals
example : Nontrivial (WithDiscreteTopology ℝ) :=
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
-- discrete-supercontinuum: below-measurable = true
example : TopologyByExample.BelowMeasurable TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum :=
    TopologyByExample.SizeTwoGapResolutions.discrete_below
-- discrete-supercontinuum: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum ≤ 2 ^ Cardinal.continuum) :=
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
example : ¬(4 ≤ Cardinal.mk (Fin 3)) :=
    TopologyByExample.SmallCardinalities.not_four (TopologyByExample.SmallCardinalities.fin_three)
-- discrete-three: at-least-three-points = true
example : 3 ≤ Cardinal.mk (Fin 3) :=
    (TopologyByExample.SmallCardinalities.fin_three).ge
-- erdos-star
noncomputable example : TopologicalSpace TopologyByExample.ErdosStar.Space := inferInstance
-- erdos-star: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosStar.Space :=
    TopologyByExample.ErdosStar.isCompletelyMetrizableSpace
-- erdos-star: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.ErdosStar.Space :=
    TopologyByExample.ErdosStar.fixedPointProperty
-- erdos-star: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.ErdosStar.Space :=
    TopologyByExample.ErdosStar.hasDispersionPoint
-- erdos-star: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.ErdosStar.Space) :=
    TopologyByExample.ErdosStar.not_rigid
-- erdos-star: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.ErdosStar.Space :=
    TopologyByExample.ErdosStar.separableSpace
-- erdos-star: weakly-infinite-dimensional = false
example : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.ErdosStar.Space) :=
    TopologyByExample.ErdosStar.not_weaklyInfiniteDimensional
-- Condition nonempty of erdos-star
example : Nonempty TopologyByExample.ErdosStar.Space :=
    ⟨TopologyByExample.ErdosStar.tip⟩
-- extended-topologists-sine-curve
noncomputable example : TopologicalSpace TopologyByExample.ExtendedTopologistsSineCurve := inferInstance
-- extended-topologists-sine-curve: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve :=
    TopologyByExample.ExtendedTopologistsSineCurve.injectivelyPathConnectedSpace
-- extended-topologists-sine-curve: compact = true
example : CompactSpace TopologyByExample.ExtendedTopologistsSineCurve :=
    TopologyByExample.ExtendedTopologistsSineCurve.instCompactSpace
-- extended-topologists-sine-curve: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ExtendedTopologistsSineCurve :=
    TopologyByExample.ExtendedTopologistsSineCurve.isCompletelyMetrizableSpace
-- extended-topologists-sine-curve: contractible = false
example : ¬(ContractibleSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.extendedSineCurve_not_contractible
-- extended-topologists-sine-curve: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.ExtendedTopologistsSineCurve :=
    TopologyByExample.EuclideanEmbeddable.planar
-- extended-topologists-sine-curve: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.ExtendedTopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.extendedSineCurve_not_embeddableInRealLine
-- extended-topologists-sine-curve: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ExtendedTopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.extendedSineCurve_not_fixedPointProperty
-- extended-topologists-sine-curve: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.ExtendedTopologistsSineCurve :=
    TopologyByExample.PolishSpaces.extendedSineCurve_hasCountableDispersionSet
-- extended-topologists-sine-curve: has-cut-point = true
example : TopologyByExample.HasCutPoint TopologyByExample.ExtendedTopologistsSineCurve :=
    TopologyByExample.CutMore.extendedSine
-- extended-topologists-sine-curve: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.extendedSineCurve_not_homogeneous
-- extended-topologists-sine-curve: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
    TopologyByExample.ExtendedTopologistsSineCurve.not_locallyConnectedSpace
-- extended-topologists-sine-curve: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.extendedSineCurve_not_rigid
-- extended-topologists-sine-curve: simply-connected = false
example : ¬(SimplyConnectedSpace TopologyByExample.ExtendedTopologistsSineCurve) :=
    TopologyByExample.HomotopyMore.extended
-- Condition nonempty of extended-topologists-sine-curve
example : Nonempty TopologyByExample.ExtendedTopologistsSineCurve :=
    inferInstance
-- fedorchuk-77-sep-zd
noncomputable example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) := inferInstance
-- fedorchuk-77-sep-zd: cardinality-at-most-c = true
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) ≤ Cardinal.continuum :=
    TopologyByExample.Fedorchuk77SepZd.cardinalityAtMostContinuum required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-sep-zd: compact = true
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : CompactSpace (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77SepZd.compactSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-sep-zd: contains-beta-nat = false
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77SepZd.not_containsBetaNat required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-sep-zd: countable-tightness = false
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77SepZd.not_countablyTightSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-sep-zd: has-nontrivial-convergent-sequence = false
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.Fedorchuk77SepZd.not_hasNontrivialConvergentSequence required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-sep-zd: separable = true
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77SepZd.separableSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-sep-zd: t2 = true
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : T2Space (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77SepZd.t2Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-sep-zd: weight-at-most-c = true
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77SepZd.weightAtMostContinuum required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-77-sep-zd: zero-dimensional = true
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77SepZd.zeroDimensionalSpace required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- Condition nonempty of fedorchuk-77-sep-zd
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Nonempty (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77SepZd.nonempty required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- Condition nontrivial of fedorchuk-77-sep-zd
example (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Nontrivial (TopologyByExample.Fedorchuk77SepZd.Space required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.Fedorchuk77SepZd.nontrivial required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- fedorchuk-parovicenko-cone
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) := inferInstance
-- fedorchuk-parovicenko-cone: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.FedorchukParovicenkoCone.not_cardinalityAtMostContinuum
-- fedorchuk-parovicenko-cone: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoCone.compactSpace
-- fedorchuk-parovicenko-cone: completely-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukParovicenkoCone.not_completelyNormalSpace
-- fedorchuk-parovicenko-cone: connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoCone.preconnectedSpace
-- fedorchuk-parovicenko-cone: contains-beta-nat = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukParovicenkoCone.not_containsBetaNat
-- fedorchuk-parovicenko-cone: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoCone.countablyTightSpace
-- fedorchuk-parovicenko-cone: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukParovicenkoCone.not_hasNontrivialConvergentSequence
-- fedorchuk-parovicenko-cone: hereditarily-separable = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond)) :=
    TopologyByExample.FedorchukParovicenkoCone.not_hereditarilySeparableSpace
-- fedorchuk-parovicenko-cone: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoCone.separableSpace
-- fedorchuk-parovicenko-cone: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoCone.t2Space
-- fedorchuk-parovicenko-cone: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoCone.weightAtMostContinuum
-- Condition nonempty of fedorchuk-parovicenko-cone
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) :=
    TopologyByExample.FedorchukParovicenkoCone.nonempty
-- Condition nontrivial of fedorchuk-parovicenko-cone
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond) :=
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
example : TopologyByExample.AbelianHomeomorphismGroup Bool :=
    TopologyByExample.HomeoGroups.bool_abelian
-- finite-discrete: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure Bool :=
    TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
-- finite-discrete: at-least-three-points = false
example : ¬(3 ≤ Cardinal.mk Bool) :=
    TopologyByExample.SmallCardinalities.not_three Cardinal.mk_bool
-- finite-discrete: embeddable-in-real-line = true
example : TopologyByExample.EmbeddableInRealLine Bool :=
    TopologyByExample.PolishSpaces.bool_embeddableInRealLine
-- good-dowker-manifold
noncomputable example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologicalSpace (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) := inferInstance
-- good-dowker-manifold: acyclic = true
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.AcyclicSpace (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    by exact TopologyByExample.GoodManifold.acyclic required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: arc-connected = true
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    inferInstance
-- good-dowker-manifold: cardinality-c = true
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : Cardinal.mk (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) = Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.goodManifold_card_eq_c required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: completely-normal = false
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(CompletelyNormalSpace (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star)) :=
    by exact TopologyByExample.GoodManifold.not_completelyNormalSpace required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: countable-chain-condition = false
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(∀ S : Set (Set (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.goodManifold_not_ccc required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: countably-metacompact = false
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star)) :=
    by exact TopologyByExample.GoodManifold.not_countablyMetacompactSpace required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: first-countable = true
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : FirstCountableTopology (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.goodManifold_firstCountableTopology required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: has-countable-dispersion-set = false
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.goodManifold_not_hasCountableDispersionSet required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: has-cut-point = false
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : ¬(TopologyByExample.HasCutPoint (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star)) :=
    by exact TopologyByExample.GoodManifold.no_cut_point required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: locally-arc-connected = true
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    inferInstance
-- good-dowker-manifold: locally-compact = true
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : LocallyCompactSpace (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.goodManifold_locallyCompactSpace required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: locally-n-euclidean = true
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocalModels.Fixed false (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    by exact TopologyByExample.GoodManifold.charts required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: normal = true
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : NormalSpace (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    by exact TopologyByExample.GoodManifold.normalSpace required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: strongly-locally-homogeneous = true
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    by exact TopologyByExample.GoodManifold.stronglyLocal required_pos_club_2d_guessing_2d_star
-- good-dowker-manifold: t2 = true
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : T2Space (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    inferInstance
-- good-dowker-manifold: weakly-contractible = true
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : TopologyByExample.LocalHomotopy.WeakContractible ((TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star)) :=
    by exact TopologyByExample.GoodManifold.weakContractible required_pos_club_2d_guessing_2d_star
-- Result good-dowker-manifold/compact-in-plane: Compact sets lie in plane stages
noncomputable example := @TopologyByExample.GoodManifold.compact_in_plane
assert_standard_axioms TopologyByExample.GoodManifold.compact_in_plane
-- Condition nonempty of good-dowker-manifold
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : Nonempty (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    inferInstance
-- Condition nontrivial of good-dowker-manifold
example (required_pos_club_2d_guessing_2d_star : TopologyByExample.OrdinalCombinatorics.ClubGuessingStar) : Nontrivial (TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star) :=
    inferInstance
-- half-open-interval
noncomputable example : TopologicalSpace (Set.Ico (0 : ℝ) 1) := inferInstance
-- half-open-interval: abelian-homeomorphism-group = false
example : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
-- half-open-interval: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.injectivelyPathConnectedSpace_halfOpenInterval
-- half-open-interval: compact-open-homeo-group = true
example : TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.HomeoGroups.halfOpenInterval_compactOpenHomeoGroup
-- half-open-interval: compact = false
example : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.HalfOpenInterval.not_compactSpace
-- half-open-interval: countable-homeomorphism-group = false
example : ¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.HomeoGroups.halfOpenInterval_not_countableHomeo
-- half-open-interval: cut-point-space = false
example : ¬(TopologyByExample.CutPointSpace (Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.CutMore.half
-- half-open-interval: cw-complex = true
example : TopologyByExample.CWComplexSpace (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.CWManifolds.halfOpenInterval_cwComplexSpace
-- half-open-interval: embeddable-in-real-line = true
example : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
-- half-open-interval: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.HomeoGroups.halfOpenInterval_finitelyManyOrbits
-- half-open-interval: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
-- half-open-interval: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.CWManifolds.halfOpenInterval_admitsHSpaceStructure
-- half-open-interval: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
-- half-open-interval: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
    TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
-- half-open-interval: linearly-orderable = true
example : ∃ o : LinearOrder (Set.Ico (0 : ℝ) 1), @OrderTopology (Set.Ico (0 : ℝ) 1) _ o.toPreorder :=
    TopologyByExample.PolishSpaces.halfOpenInterval_linearlyOrderable
-- half-open-interval: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.locallyInjectivelyPathConnectedSpace_halfOpenInterval
-- half-open-interval: locally-half-line = true
example : TopologyByExample.LocalModels.Charts (Set.Ico (0 : ℝ) 1) (Set.Ici (0 : ℝ)) :=
    TopologyByExample.LocalModels.half_open
-- half-open-interval: metrizable = true
example : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.HalfOpenInterval.metrizableSpace
-- half-open-interval: sigma-locally-compact = true
example : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
-- half-open-interval: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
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
example : Nonempty (Set.Ico (0 : ℝ) 1) :=
    TopologyByExample.HalfOpenInterval.nonempty
-- hewitt-star-doubled-circle
noncomputable example : TopologicalSpace TopologyByExample.HewittStarDoubledCircle := inferInstance
-- hewitt-star-doubled-circle: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle :=
    TopologyByExample.HewittStarDoubledCircle.injectivelyPathConnectedSpace
-- hewitt-star-doubled-circle: cardinality-c = true
example : Cardinal.mk TopologyByExample.HewittStarDoubledCircle = Cardinal.continuum :=
    TopologyByExample.HewittStarDoubledCircle.cardinality_continuum
-- hewitt-star-doubled-circle: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.HewittStarDoubledCircle.not_coherentSpace
-- hewitt-star-doubled-circle: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.HewittStarDoubledCircle), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.HewittStarDoubledCircle.not_ccc
-- hewitt-star-doubled-circle: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittStarDoubledCircle :=
    TopologyByExample.HewittStarDoubledCircle.countablyMetacompactSpace
-- hewitt-star-doubled-circle: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.HewittStarDoubledCircle.not_countablyParacompactSpace
-- hewitt-star-doubled-circle: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.HewittStarDoubledCircle.not_frechetUrysohnSpace
-- hewitt-star-doubled-circle: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.HewittStarDoubledCircle.not_hasCountableDispersionSet
-- hewitt-star-doubled-circle: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.HewittStarDoubledCircle.not_locallyInjectivelyPathConnectedSpace
-- hewitt-star-doubled-circle: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle :=
    TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
-- hewitt-star-doubled-circle: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.HewittStarDoubledCircle.not_metacompactSpace
-- hewitt-star-doubled-circle: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace
-- hewitt-star-doubled-circle: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittStarDoubledCircle)) :=
    fun h => h TopologyByExample.HewittStarDoubledCircle.isMeagre_univ
-- hewitt-star-doubled-circle: sequential = true
example : SequentialSpace TopologyByExample.HewittStarDoubledCircle :=
    TopologyByExample.HewittStarDoubledCircle.sequentialSpace
-- hewitt-star-doubled-circle: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarDoubledCircle :=
    TopologyByExample.HewittStarDoubledCircle.stronglyConnectedSpace
-- hewitt-star-doubled-circle: t1 = true
example : T1Space TopologyByExample.HewittStarDoubledCircle :=
    TopologyByExample.HewittStarDoubledCircle.t1Space
-- hewitt-star-doubled-circle: t2 = false
example : ¬(T2Space TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.HewittStarDoubledCircle.not_t2Space
-- hewitt-star-doubled-circle: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.EmbeddedDoubleLimits.circle
-- hewitt-star-doubled-circle: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittStarDoubledCircle) :=
    TopologyByExample.HewittStarDoubledCircle.not_weaklyLocallyCompactSpace
-- Condition nonempty of hewitt-star-doubled-circle
example : Nonempty TopologyByExample.HewittStarDoubledCircle :=
    inferInstance
-- Condition nontrivial of hewitt-star-doubled-circle
example : Nontrivial TopologyByExample.HewittStarDoubledCircle :=
    inferInstance
-- hewitt-tpd-rudin-bernstein
noncomputable example : TopologicalSpace TopologyByExample.HewittTPDRudinBernstein.Space := inferInstance
-- hewitt-tpd-rudin-bernstein: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.HewittTPDRudinBernstein.Space < Cardinal.continuum) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittTPDRudinBernstein_not_card_lt_continuum
-- hewitt-tpd-rudin-bernstein: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.HewittTPDRudinBernstein.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittTPDRudinBernstein_not_ccc
-- hewitt-tpd-rudin-bernstein: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittTPDRudinBernstein_not_countablyTightSpace
-- hewitt-tpd-rudin-bernstein: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
    TopologyByExample.HewittTPDRudinBernstein.not_countablyMetacompactSpace
-- hewitt-tpd-rudin-bernstein: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittTPDRudinBernstein.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittTPDRudinBernstein_not_hasCountableDispersionSet
-- hewitt-tpd-rudin-bernstein: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
    TopologyByExample.HewittTPDRudinBernstein.locallyConnectedSpace
-- hewitt-tpd-rudin-bernstein: regular = true
example : RegularSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
    TopologyByExample.HewittTPDRudinBernstein.regularSpace
-- hewitt-tpd-rudin-bernstein: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittTPDRudinBernstein.Space)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittTPDRudinBernstein_not_secondCategory
-- hewitt-tpd-rudin-bernstein: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittTPDRudinBernstein_not_sequentiallyDiscreteSpace
-- hewitt-tpd-rudin-bernstein: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
    TopologyByExample.HewittTPDRudinBernstein.stronglyConnectedSpace
-- hewitt-tpd-rudin-bernstein: subsingleton = false
example : ¬(Subsingleton TopologyByExample.HewittTPDRudinBernstein.Space) :=
    TopologyByExample.HewittTPDRudinBernstein.not_subsingleton
-- hewitt-tpd-rudin-bernstein: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
    TopologyByExample.HewittTPDRudinBernstein.totallyPathDisconnectedSpace
-- Condition nonempty of hewitt-tpd-rudin-bernstein
example : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space :=
    inferInstance
-- Condition nontrivial of hewitt-tpd-rudin-bernstein
example : Nontrivial TopologyByExample.HewittTPDRudinBernstein.Space :=
    inferInstance
-- interval-fan-marked-balogh
noncomputable example : TopologicalSpace (TopologyByExample.IntervalFan (TopologyByExample.MarkedBalogh.Space)) := inferInstance
-- Condition nonempty of interval-fan-marked-balogh
example : Nonempty (TopologyByExample.IntervalFan (TopologyByExample.MarkedBalogh.Space)) :=
    inferInstance
-- Condition nontrivial of interval-fan-marked-balogh
example : Nontrivial (TopologyByExample.IntervalFan (TopologyByExample.MarkedBalogh.Space)) :=
    inferInstance
-- joined-long-rays
noncomputable example : TopologicalSpace TopologyByExample.JoinedLongRays := inferInstance
-- joined-long-rays: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.JoinedLongRays) :=
    TopologyByExample.JoinedLongRays.not_piCharacter
-- joined-long-rays: cut-point-space = true
example : TopologyByExample.CutPointSpace TopologyByExample.JoinedLongRays :=
    TopologyByExample.JoinedLongRays.cutPointSpace
-- joined-long-rays: t2 = true
example : T2Space TopologyByExample.JoinedLongRays :=
    TopologyByExample.JoinedLongRays.hausdorff
-- Condition nonempty of joined-long-rays
example : Nonempty TopologyByExample.JoinedLongRays :=
    inferInstance
-- k-modified-hewitt-bernstein-tpd
noncomputable example : TopologicalSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space := inferInstance
-- k-modified-hewitt-bernstein-tpd: cardinality-c = true
example : Cardinal.mk TopologyByExample.KModifiedHewittBernsteinTPD.Space = Cardinal.continuum :=
    TopologyByExample.ExtensionCardinality.modified
-- k-modified-hewitt-bernstein-tpd: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.KModifiedHewittBernsteinTPD.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster6MainClosures.kModTPD_not_ccc
-- k-modified-hewitt-bernstein-tpd: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
    TopologyByExample.KModifiedHewittBernsteinTPD.countablyMetacompactSpace
-- k-modified-hewitt-bernstein-tpd: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModTPD_not_countablyParacompactSpace
-- k-modified-hewitt-bernstein-tpd: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModTPD_not_frechetUrysohnSpace
-- k-modified-hewitt-bernstein-tpd: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModTPD_not_hasCountableDispersionSet
-- k-modified-hewitt-bernstein-tpd: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
    TopologyByExample.KModifiedHewittBernsteinTPD.locallyConnectedSpace
-- k-modified-hewitt-bernstein-tpd: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModTPD_not_metacompactSpace
-- k-modified-hewitt-bernstein-tpd: regular = false
example : ¬(RegularSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
    TopologyByExample.KModifiedHewittBernsteinTPD.not_regularSpace
-- k-modified-hewitt-bernstein-tpd: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KModifiedHewittBernsteinTPD.Space)) :=
    TopologyByExample.MediumCluster6MainClosures.kModTPD_not_secondCategory
-- k-modified-hewitt-bernstein-tpd: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModTPD_not_semiregularSpace
-- k-modified-hewitt-bernstein-tpd: sequential = true
example : SequentialSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
    TopologyByExample.MediumCluster6MainClosures.kModTPD_sequentialSpace
-- k-modified-hewitt-bernstein-tpd: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
    TopologyByExample.KModifiedHewittBernsteinTPD.stronglyConnectedSpace
-- k-modified-hewitt-bernstein-tpd: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
    TopologyByExample.KModifiedHewittBernsteinTPD.totallyPathDisconnectedSpace
-- k-modified-hewitt-bernstein-tpd: urysohn = true
example : T25Space TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
    TopologyByExample.KModifiedHewittBernsteinTPD.t25Space
-- Condition nonempty of k-modified-hewitt-bernstein-tpd
example : Nonempty TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
    inferInstance
-- Condition nontrivial of k-modified-hewitt-bernstein-tpd
example : Nontrivial TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
    inferInstance
-- k-modified-hewitt-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
-- k-modified-hewitt-corkscrew: cardinality-c = true
example : Cardinal.mk TopologyByExample.KModifiedHewittCorkscrew.Space = Cardinal.continuum :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_card
-- k-modified-hewitt-corkscrew: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.KModifiedHewittCorkscrew.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_not_ccc
-- k-modified-hewitt-corkscrew: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
    TopologyByExample.KModifiedHewittCorkscrew.countablyMetacompactSpace
-- k-modified-hewitt-corkscrew: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_not_countablyParacompactSpace
-- k-modified-hewitt-corkscrew: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_not_frechetUrysohnSpace
-- k-modified-hewitt-corkscrew: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.KModifiedHewittCorkscrew.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_not_hasCountableDispersionSet
-- k-modified-hewitt-corkscrew: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
    TopologyByExample.KModifiedHewittCorkscrew.locallyPathConnectedSpace
-- k-modified-hewitt-corkscrew: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_not_metacompactSpace
-- k-modified-hewitt-corkscrew: regular = false
example : ¬(RegularSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
    TopologyByExample.KModifiedHewittCorkscrew.not_regularSpace
-- k-modified-hewitt-corkscrew: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KModifiedHewittCorkscrew.Space)) :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_not_secondCategory
-- k-modified-hewitt-corkscrew: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_not_semiregularSpace
-- k-modified-hewitt-corkscrew: sequential = true
example : SequentialSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
    TopologyByExample.MediumCluster6MainClosures.kModCork_sequentialSpace
-- k-modified-hewitt-corkscrew: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
    TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
-- k-modified-hewitt-corkscrew: urysohn = true
example : T25Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
    TopologyByExample.KModifiedHewittCorkscrew.t25Space
-- Condition nonempty of k-modified-hewitt-corkscrew
example : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space :=
    inferInstance
-- Condition nontrivial of k-modified-hewitt-corkscrew
example : Nontrivial TopologyByExample.KModifiedHewittCorkscrew.Space :=
    inferInstance
-- k-topology
noncomputable example : TopologicalSpace TopologyByExample.KTopology := inferInstance
-- k-topology: baire = true
example : BaireSpace TopologyByExample.KTopology :=
    TopologyByExample.KTopology.baireSpace
-- k-topology: connected = true
example : PreconnectedSpace TopologyByExample.KTopology :=
    TopologyByExample.KTopology.preconnectedSpace
-- k-topology: cozero-complemented = true
example : TopologyByExample.CozeroComplementedSpace TopologyByExample.KTopology :=
    TopologyByExample.CozeroMore.kLine
-- k-topology: cut-point-space = true
example : TopologyByExample.CutPointSpace TopologyByExample.KTopology :=
    TopologyByExample.KTopology.cutPointSpace
-- k-topology: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_fixedPointProperty
-- k-topology: functionally-hausdorff = true
example : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KTopology :=
    TopologyByExample.KTopology.functionallyHausdorffSpace
-- k-topology: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.KTopology :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.kTopology_hasCountableDispersionSet
-- k-topology: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_locallyConnectedSpace
-- k-topology: locally-orderable = true
example : TopologyByExample.LocallyOrderableSpace TopologyByExample.KTopology :=
    TopologyByExample.LocalOrder.kTopology
-- k-topology: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_pathPreconnectedSpace
-- k-topology: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_pseudocompactSpace
-- k-topology: regular = false
example : ¬(RegularSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_regularSpace
-- k-topology: second-countable = true
example : SecondCountableTopology TopologyByExample.KTopology :=
    TopologyByExample.KTopology.instSecondCountableTopology
-- k-topology: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_semiregularSpace
-- k-topology: separable-compression = true
example : TopologyByExample.SeparableCompression TopologyByExample.KTopology :=
    TopologyByExample.SeparableCompression.k
-- k-topology: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.KTopology :=
    TopologyByExample.KTopology.instSigmaCompactSpace
-- k-topology: sigma-connected = true
example : TopologyByExample.RadialMore.SigmaConnected TopologyByExample.KTopology :=
    TopologyByExample.RadialMore.kTopology
-- k-topology: strongly-choquet = true
example : TopologyByExample.StronglyChoquetSpace TopologyByExample.KTopology :=
    TopologyByExample.StronglyChoquetSpace.kTopology
-- k-topology: t2 = true
example : T2Space TopologyByExample.KTopology :=
    TopologyByExample.KTopology.instT2Space
-- k-topology: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) :=
    TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
-- k-topology: urysohn = true
example : T25Space TopologyByExample.KTopology :=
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
example : Nonempty TopologyByExample.KTopology :=
    inferInstance
-- klein-bottle-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.CWKleinBottle.Single := inferInstance
-- klein-bottle-oscillating-wedge: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle.Single :=
    TopologyByExample.CWKleinBottle.Single.asph
-- klein-bottle-oscillating-wedge: compact = true
example : CompactSpace TopologyByExample.CWKleinBottle.Single :=
    TopologyByExample.CWKleinBottle.Single.compact
-- klein-bottle-oscillating-wedge: connected = true
example : PreconnectedSpace TopologyByExample.CWKleinBottle.Single :=
    TopologyByExample.CWKleinBottle.Single.connected
-- klein-bottle-oscillating-wedge: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.CWKleinBottle.Single :=
    TopologyByExample.CWKleinBottle.Single.cw
-- klein-bottle-oscillating-wedge: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle.Single :=
    TopologyByExample.CWKleinBottle.Single.eulerZero
-- klein-bottle-oscillating-wedge: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CWKleinBottle.Single) :=
    TopologyByExample.CWKleinBottle.Single.orbits
-- klein-bottle-oscillating-wedge: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CWKleinBottle.Single) :=
    TopologyByExample.CWKleinBottle.Single.fpp
-- klein-bottle-oscillating-wedge: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle.Single :=
    TopologyByExample.CWKleinBottle.Single.hfpp
-- klein-bottle-oscillating-wedge: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle.Single) :=
    TopologyByExample.CWKleinBottle.Single.homology
-- klein-bottle-oscillating-wedge: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle.Single) :=
    TopologyByExample.CWKleinBottle.Single.first
-- Condition nonempty of klein-bottle-oscillating-wedge
example : Nonempty TopologyByExample.CWKleinBottle.Single :=
    inferInstance
-- knaster-deleted-plank-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterDeletedPlankBouquet := inferInstance
-- knaster-deleted-plank-bouquet: baire = true
example : BaireSpace TopologyByExample.KnasterDeletedPlankBouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-deleted-plank-bouquet: cardinality-c = true
example : Cardinal.mk TopologyByExample.KnasterDeletedPlankBouquet = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.deleted_card
-- knaster-deleted-plank-bouquet: completely-regular = true
example : CompletelyRegularSpace TopologyByExample.KnasterDeletedPlankBouquet :=
    TopologyByExample.KnasterDeletedPlankBouquet.completelyRegularSpace
-- knaster-deleted-plank-bouquet: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.KnasterDeletedPlankBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.deleted_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-deleted-plank-bouquet: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterDeletedPlankBouquet :=
    TopologyByExample.KnasterDowkerBouquet.dim_zero
-- knaster-deleted-plank-bouquet: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.KnasterDeletedPlankBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    by have := TopologyByExample.BouquetClassical.deleted_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent
-- knaster-deleted-plank-bouquet: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KnasterDeletedPlankBouquet) :=
    TopologyByExample.BouquetClassical.deleted_not_tight
-- knaster-deleted-plank-bouquet: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterDeletedPlankBouquet :=
    TopologyByExample.KnasterDeletedPlankBouquet.countablyMetacompactSpace
-- knaster-deleted-plank-bouquet: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterDeletedPlankBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedPlankBouquet.not_countablyParacompactSpace
-- knaster-deleted-plank-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterDeletedPlankBouquet :=
    TopologyByExample.KnasterDeletedPlankBouquet.hasDispersionPoint
-- knaster-deleted-plank-bouquet: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterDeletedPlankBouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-deleted-plank-bouquet: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterDeletedPlankBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedPlankBouquet.not_metacompactSpace
-- knaster-deleted-plank-bouquet: normal = false
example : ¬(NormalSpace TopologyByExample.KnasterDeletedPlankBouquet) :=
    TopologyByExample.KnasterDeletedPlankBouquet.not_normalSpace
-- knaster-deleted-plank-bouquet: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KnasterDeletedPlankBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedPlankBouquet.not_pseudocompactSpace
-- knaster-deleted-plank-bouquet: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.KnasterDeletedPlankBouquet) :=
    TopologyByExample.BouquetClassical.deleted_not_radial
-- knaster-deleted-plank-bouquet: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterDeletedPlankBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedPlankBouquet.secondCategory
-- knaster-deleted-plank-bouquet: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterDeletedPlankBouquet) :=
    TopologyByExample.MediumCluster8MainClosures.KnasterDeletedPlankBouquet.not_sequentiallyDiscreteSpace
-- knaster-deleted-plank-bouquet: t2 = true
example : T2Space TopologyByExample.KnasterDeletedPlankBouquet :=
    TopologyByExample.KnasterDeletedPlankBouquet.t2Space
-- Condition nonempty of knaster-deleted-plank-bouquet
example : Nonempty TopologyByExample.KnasterDeletedPlankBouquet :=
    inferInstance
-- Condition nontrivial of knaster-deleted-plank-bouquet
example : Nontrivial TopologyByExample.KnasterDeletedPlankBouquet :=
    inferInstance
-- knaster-omega-one-tychonoff-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet := inferInstance
-- knaster-omega-one-tychonoff-bouquet: baire = true
example : BaireSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterDowkerBouquet.baire
-- knaster-omega-one-tychonoff-bouquet: cardinality-c = true
example : Cardinal.mk TopologyByExample.KnasterOmegaOneTychonoffBouquet = Cardinal.continuum :=
    TopologyByExample.BouquetClassical.sum_card
-- knaster-omega-one-tychonoff-bouquet: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.not_completelyNormalSpace
-- knaster-omega-one-tychonoff-bouquet: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.KnasterOmegaOneTychonoffBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    by have := TopologyByExample.BouquetClassical.sum_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
-- knaster-omega-one-tychonoff-bouquet: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterDowkerBouquet.dim_zero
-- knaster-omega-one-tychonoff-bouquet: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.KnasterOmegaOneTychonoffBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    by have := TopologyByExample.BouquetClassical.sum_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent
-- knaster-omega-one-tychonoff-bouquet: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.BouquetClassical.sum_not_tight
-- knaster-omega-one-tychonoff-bouquet: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.countablyMetacompactSpace
-- knaster-omega-one-tychonoff-bouquet: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.KnasterOmegaOneTychonoffBouquetClosures.not_fullyT4Space
-- knaster-omega-one-tychonoff-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.hasDispersionPoint
-- knaster-omega-one-tychonoff-bouquet: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterDowkerBouquet.sequence
-- knaster-omega-one-tychonoff-bouquet: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.not_locallyConnectedSpace
-- knaster-omega-one-tychonoff-bouquet: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.KnasterOmegaOneTychonoffBouquetClosures.not_metacompactSpace
-- knaster-omega-one-tychonoff-bouquet: normal = true
example : NormalSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.normalSpace
-- knaster-omega-one-tychonoff-bouquet: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.not_paracompactSpace
-- knaster-omega-one-tychonoff-bouquet: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.KnasterOmegaOneTychonoffBouquetClosures.not_pseudocompactSpace
-- knaster-omega-one-tychonoff-bouquet: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.BouquetClassical.sum_not_radial
-- knaster-omega-one-tychonoff-bouquet: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.KnasterOmegaOneTychonoffBouquetClosures.secondCategory
-- knaster-omega-one-tychonoff-bouquet: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.KnasterOmegaOneTychonoffBouquetClosures.not_sequentiallyDiscreteSpace
-- knaster-omega-one-tychonoff-bouquet: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.not_stronglyConnectedSpace
-- knaster-omega-one-tychonoff-bouquet: t2 = true
example : T2Space TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.t2Space
-- Condition nonempty of knaster-omega-one-tychonoff-bouquet
example : Nonempty TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.KnasterOmegaOneTychonoffBouquet.nonempty
-- Condition nontrivial of knaster-omega-one-tychonoff-bouquet
example : Nontrivial TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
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
    TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.locallyInjectivelyPathConnectedSpace_lineWithOrigins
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
-- line-countably-many-origins: abelian-fundamental-group = false, from lines-with-origins/not-abelian-fundamental-group, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.LineWithOrigins.not_abelian
-- line-countably-many-origins: arc-connected = false, from lines-with-origins/not-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.not_injectivelyPathConnectedSpace_lineWithOrigins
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
-- line-countably-many-origins: finitely-generated-fundamental-group = false, from lines-with-origins/not-finitely-generated-fundamental-group, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.LineWithOrigins.not_fg
-- line-countably-many-origins: finitely-generated-homology = false, from lines-with-origins/not-finitely-generated-homology, for every parameter of the hypothesis
example (I : Type u) [h_countable : Countable I] [h_infinite : Infinite I] :
    ¬(TopologyByExample.FinitelyGeneratedHomologySpace (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.LineWithOrigins.not_fgHomology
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
    TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.locallyInjectivelyPathConnectedSpace_lineWithOrigins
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
-- line-power-set-many-origins: abelian-fundamental-group = false, from lines-with-origins/not-abelian-fundamental-group, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_abelian
-- line-power-set-many-origins: arc-connected = false, from lines-with-origins/not-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.not_injectivelyPathConnectedSpace_lineWithOrigins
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
-- line-power-set-many-origins: finitely-generated-fundamental-group = false, from lines-with-origins/not-finitely-generated-fundamental-group, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_fg
-- line-power-set-many-origins: finitely-generated-homology = false, from lines-with-origins/not-finitely-generated-homology, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.FinitelyGeneratedHomologySpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_fgHomology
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
example : Cardinal.mk (TopologyByExample.LineWithOrigins (Set ℝ)) = 2 ^ Cardinal.continuum :=
    TopologyByExample.ManyOriginsCardinality.cardinal
-- line-power-set-many-origins: cardinality-at-most-2-to-c = true
example : Cardinal.mk (TopologyByExample.LineWithOrigins (Set ℝ)) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.ManyOriginsCardinality.atMost
-- line-power-set-many-origins: cardinality-c = false
example : ¬(Cardinal.mk (TopologyByExample.LineWithOrigins (Set ℝ)) = Cardinal.continuum) :=
    TopologyByExample.ManyOriginsCardinality.not_continuum
-- line-power-set-many-origins: cardinality-less-than-c = false
example : ¬(Cardinal.mk (TopologyByExample.LineWithOrigins (Set ℝ)) < Cardinal.continuum) :=
    TopologyByExample.ManyOriginsCardinality.not_less
-- line-power-set-many-origins: closed-discrete-continuum = true
example : ∃ s : Set (TopologyByExample.LineWithOrigins (Set ℝ)), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.CoverMore.origins
-- line-power-set-many-origins: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.LineWithOrigins (Set ℝ))) :=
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
    TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.locallyInjectivelyPathConnectedSpace_lineWithOrigins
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
    ¬(TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins I)) := by
  exact TopologyByExample.not_injectivelyPathConnectedSpace_lineWithOrigins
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
example : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) :=
    TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
-- line-two-origins: compact-open-basis = false
example : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) :=
    TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
-- line-two-origins: sober = true
example : TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool) :=
    TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_soberSpace
-- Condition nontrivial of line-two-origins
example : Nontrivial (TopologyByExample.LineWithOrigins Bool) :=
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
    TopologyByExample.LocallyInjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins I) := by
  exact TopologyByExample.locallyInjectivelyPathConnectedSpace_lineWithOrigins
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
-- line-uncountably-many-origins: abelian-fundamental-group = false, from lines-with-origins/not-abelian-fundamental-group, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_abelian
-- line-uncountably-many-origins: arc-connected = false, from lines-with-origins/not-arc-connected, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  have h_nontrivial : Nontrivial I := inferInstance
  exact TopologyByExample.not_injectivelyPathConnectedSpace_lineWithOrigins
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
-- line-uncountably-many-origins: finitely-generated-fundamental-group = false, from lines-with-origins/not-finitely-generated-fundamental-group, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_fg
-- line-uncountably-many-origins: finitely-generated-homology = false, from lines-with-origins/not-finitely-generated-homology, for every parameter of the hypothesis
example (I : Type u) [h_uncountable : Uncountable I] :
    ¬(TopologyByExample.FinitelyGeneratedHomologySpace (TopologyByExample.LineWithOrigins I)) := by
  have h_infinite : Infinite I := inferInstance
  exact TopologyByExample.LineWithOrigins.not_fgHomology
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
example : Cardinal.mk (TopologyByExample.LineWithOrigins ℝ) = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.lineContinuumOrigins
-- list-wedge-deleted-plank-bouquet
noncomputable example : TopologicalSpace TopologyByExample.ListWedge.Plank := inferInstance
-- list-wedge-deleted-plank-bouquet: cardinality-c = true
example : Cardinal.mk TopologyByExample.ListWedge.Plank = Cardinal.continuum :=
    TopologyByExample.ListWedge.Plank.cardinal_eq_continuum
-- list-wedge-deleted-plank-bouquet: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ListWedge.Plank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ListWedge.Plank.not_ccc
-- list-wedge-deleted-plank-bouquet: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ListWedge.Plank) :=
    TopologyByExample.ListWedge.Plank.not_fixedPointProperty
-- list-wedge-deleted-plank-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.ListWedge.Plank :=
    TopologyByExample.ListWedge.Plank.hasDispersionPoint
-- list-wedge-deleted-plank-bouquet: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ListWedge.Plank) :=
    TopologyByExample.ListWedge.Plank.not_pseudocompactSpace
-- list-wedge-deleted-plank-bouquet: t1 = true
example : T1Space TopologyByExample.ListWedge.Plank :=
    inferInstance
-- Condition nonempty of list-wedge-deleted-plank-bouquet
example : Nonempty TopologyByExample.ListWedge.Plank :=
    inferInstance
-- matrix-alpha-1-5
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.Alpha.Matrix.Point TopologyByExample.Alpha.Matrix.half) := inferInstance
-- member matrix-alpha-1-5 of alpha-matrices: hypothesis half; witness p := TopologyByExample.Alpha.Matrix.half
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.Alpha.Matrix.half = TopologyByExample.Alpha.Matrix.half :=
    rfl
-- matrix-alpha-1-5: countable = true, from alpha-matrices/countable, for every parameter of the hypothesis
example (p : TopologyByExample.Alpha.Matrix.Plan) (h_half : p = TopologyByExample.Alpha.Matrix.half) :
    Countable (TopologyByExample.Alpha.Matrix.Point p) := by
  exact inferInstance
-- matrix-alpha-1-5: nonempty = true, from alpha-matrices/nonempty, for every parameter of the hypothesis
example (p : TopologyByExample.Alpha.Matrix.Plan) (h_half : p = TopologyByExample.Alpha.Matrix.half) :
    Nonempty (TopologyByExample.Alpha.Matrix.Point p) := by
  exact inferInstance
-- matrix-alpha-1-5: nontrivial = true, from alpha-matrices/nontrivial, for every parameter of the hypothesis
example (p : TopologyByExample.Alpha.Matrix.Plan) (h_half : p = TopologyByExample.Alpha.Matrix.half) :
    Nontrivial (TopologyByExample.Alpha.Matrix.Point p) := by
  exact inferInstance
-- matrix-alpha-1-5: alpha-1-5 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.Alpha.Space .half (TopologyByExample.Alpha.Matrix.Point TopologyByExample.Alpha.Matrix.half) :=
    TopologyByExample.Alpha.Matrix.half_yes required_pos_ch
-- matrix-alpha-1-5: alpha-1 = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.Alpha.Space .one (TopologyByExample.Alpha.Matrix.Point TopologyByExample.Alpha.Matrix.half)) :=
    TopologyByExample.Alpha.Matrix.half_no required_pos_ch
-- matrix-alpha-2
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.Alpha.Matrix.Point TopologyByExample.Alpha.Matrix.two) := inferInstance
-- member matrix-alpha-2 of alpha-matrices: hypothesis two; witness p := TopologyByExample.Alpha.Matrix.two
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.Alpha.Matrix.two = TopologyByExample.Alpha.Matrix.two :=
    rfl
-- matrix-alpha-2: countable = true, from alpha-matrices/countable, for every parameter of the hypothesis
example (p : TopologyByExample.Alpha.Matrix.Plan) (h_two : p = TopologyByExample.Alpha.Matrix.two) :
    Countable (TopologyByExample.Alpha.Matrix.Point p) := by
  exact inferInstance
-- matrix-alpha-2: nonempty = true, from alpha-matrices/nonempty, for every parameter of the hypothesis
example (p : TopologyByExample.Alpha.Matrix.Plan) (h_two : p = TopologyByExample.Alpha.Matrix.two) :
    Nonempty (TopologyByExample.Alpha.Matrix.Point p) := by
  exact inferInstance
-- matrix-alpha-2: nontrivial = true, from alpha-matrices/nontrivial, for every parameter of the hypothesis
example (p : TopologyByExample.Alpha.Matrix.Plan) (h_two : p = TopologyByExample.Alpha.Matrix.two) :
    Nontrivial (TopologyByExample.Alpha.Matrix.Point p) := by
  exact inferInstance
-- matrix-alpha-2: alpha-1-5 = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.Alpha.Space .half (TopologyByExample.Alpha.Matrix.Point TopologyByExample.Alpha.Matrix.two)) :=
    TopologyByExample.Alpha.Matrix.two_no required_pos_ch
-- matrix-alpha-2: alpha-2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.Alpha.Space .two (TopologyByExample.Alpha.Matrix.Point TopologyByExample.Alpha.Matrix.two) :=
    TopologyByExample.Alpha.Matrix.two_yes required_pos_ch
-- matrix-alpha-3
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.Alpha.Matrix.Point TopologyByExample.Alpha.Matrix.three) := inferInstance
-- member matrix-alpha-3 of alpha-matrices: hypothesis three; witness p := TopologyByExample.Alpha.Matrix.three
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.Alpha.Matrix.three = TopologyByExample.Alpha.Matrix.three :=
    rfl
-- matrix-alpha-3: countable = true, from alpha-matrices/countable, for every parameter of the hypothesis
example (p : TopologyByExample.Alpha.Matrix.Plan) (h_three : p = TopologyByExample.Alpha.Matrix.three) :
    Countable (TopologyByExample.Alpha.Matrix.Point p) := by
  exact inferInstance
-- matrix-alpha-3: nonempty = true, from alpha-matrices/nonempty, for every parameter of the hypothesis
example (p : TopologyByExample.Alpha.Matrix.Plan) (h_three : p = TopologyByExample.Alpha.Matrix.three) :
    Nonempty (TopologyByExample.Alpha.Matrix.Point p) := by
  exact inferInstance
-- matrix-alpha-3: nontrivial = true, from alpha-matrices/nontrivial, for every parameter of the hypothesis
example (p : TopologyByExample.Alpha.Matrix.Plan) (h_three : p = TopologyByExample.Alpha.Matrix.three) :
    Nontrivial (TopologyByExample.Alpha.Matrix.Point p) := by
  exact inferInstance
-- matrix-alpha-3: alpha-2 = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.Alpha.Space .two (TopologyByExample.Alpha.Matrix.Point TopologyByExample.Alpha.Matrix.three)) :=
    TopologyByExample.Alpha.Matrix.three_no required_pos_ch
-- matrix-alpha-3: alpha-3 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.Alpha.Space .three (TopologyByExample.Alpha.Matrix.Point TopologyByExample.Alpha.Matrix.three) :=
    TopologyByExample.Alpha.Matrix.three_yes required_pos_ch
-- matrix-alpha-4
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.Alpha.Matrix.Point TopologyByExample.Alpha.Matrix.four) := inferInstance
-- member matrix-alpha-4 of alpha-matrices: hypothesis four; witness p := TopologyByExample.Alpha.Matrix.four
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.Alpha.Matrix.four = TopologyByExample.Alpha.Matrix.four :=
    rfl
-- matrix-alpha-4: countable = true, from alpha-matrices/countable, for every parameter of the hypothesis
example (p : TopologyByExample.Alpha.Matrix.Plan) (h_four : p = TopologyByExample.Alpha.Matrix.four) :
    Countable (TopologyByExample.Alpha.Matrix.Point p) := by
  exact inferInstance
-- matrix-alpha-4: nonempty = true, from alpha-matrices/nonempty, for every parameter of the hypothesis
example (p : TopologyByExample.Alpha.Matrix.Plan) (h_four : p = TopologyByExample.Alpha.Matrix.four) :
    Nonempty (TopologyByExample.Alpha.Matrix.Point p) := by
  exact inferInstance
-- matrix-alpha-4: nontrivial = true, from alpha-matrices/nontrivial, for every parameter of the hypothesis
example (p : TopologyByExample.Alpha.Matrix.Plan) (h_four : p = TopologyByExample.Alpha.Matrix.four) :
    Nontrivial (TopologyByExample.Alpha.Matrix.Point p) := by
  exact inferInstance
-- matrix-alpha-4: alpha-3 = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.Alpha.Space .three (TopologyByExample.Alpha.Matrix.Point TopologyByExample.Alpha.Matrix.four)) :=
    TopologyByExample.Alpha.Matrix.four_no required_pos_ch
-- matrix-alpha-4: alpha-4 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.Alpha.Space .four (TopologyByExample.Alpha.Matrix.Point TopologyByExample.Alpha.Matrix.four) :=
    TopologyByExample.Alpha.Matrix.four_yes required_pos_ch
-- miller-biconnected-set
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.MillerBiconnectedSet := inferInstance
-- miller-biconnected-set: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace TopologyByExample.MillerBiconnectedSet :=
    TopologyByExample.MillerBiconnectedSet.biconnectedSpace required_pos_ch
-- miller-biconnected-set: completely-metrizable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MillerBiconnectedSet) :=
    TopologyByExample.MillerBiconnectedSet.not_isCompletelyMetrizableSpace required_pos_ch
-- miller-biconnected-set: embeddable-in-euclidean-space = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.EuclideanEmbeddable TopologyByExample.MillerBiconnectedSet :=
    TopologyByExample.EuclideanEmbeddable.planar_subspace
-- miller-biconnected-set: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet TopologyByExample.MillerBiconnectedSet :=
    TopologyByExample.MillerBiconnectedSet.hasCountableDispersionSet required_pos_ch
-- miller-biconnected-set: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.MillerBiconnectedSet) :=
    TopologyByExample.MillerBiconnectedSet.not_hasDispersionPoint required_pos_ch
-- miller-biconnected-set: metrizable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.MetrizableSpace TopologyByExample.MillerBiconnectedSet :=
    TopologyByExample.MillerBiconnectedSet.metrizableSpace
-- miller-biconnected-set: second-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology TopologyByExample.MillerBiconnectedSet :=
    TopologyByExample.MillerBiconnectedSet.secondCountableTopology
-- Condition nonempty of miller-biconnected-set
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty TopologyByExample.MillerBiconnectedSet :=
    TopologyByExample.MillerBiconnectedSet.nonempty required_pos_ch
-- Condition nontrivial of miller-biconnected-set
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial TopologyByExample.MillerBiconnectedSet :=
    TopologyByExample.MillerBiconnectedSet.nontrivial required_pos_ch
-- miller-franklin-power-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) := inferInstance
-- miller-franklin-power-attachment: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerFranklinPower.biconnectedSpace required_pos_ch
-- miller-franklin-power-attachment: completely-normal = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerFranklinPower.not_completelyNormalSpace required_pos_ch
-- miller-franklin-power-attachment: countably-metacompact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerFranklinPower.countablyMetacompactSpace required_pos_ch
-- miller-franklin-power-attachment: first-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerFranklinPower_firstCountableTopology required_pos_ch
-- miller-franklin-power-attachment: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerFranklinPower_hasCountableDispersionSet required_pos_ch
-- miller-franklin-power-attachment: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerFranklinPower.not_hasDispersionPoint required_pos_ch
-- miller-franklin-power-attachment: limit-point-compact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(∀ s : Set (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerFranklinPower_not_limitPointCompact required_pos_ch
-- miller-franklin-power-attachment: normal = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : NormalSpace (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerFranklinPower.normalSpace required_pos_ch
-- miller-franklin-power-attachment: paracompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ParacompactSpace (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch)) :=
    TopologyByExample.CompactParacompactProfiles.millerFranklinPower_not_paracompactSpace required_pos_ch
-- miller-franklin-power-attachment: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerFranklinPower_separableSpace required_pos_ch
-- miller-franklin-power-attachment: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerFranklinPower.t2Space required_pos_ch
-- Condition nonempty of miller-franklin-power-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerFranklinPower.nonempty required_pos_ch
-- Condition nontrivial of miller-franklin-power-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerFranklinPower required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerFranklinPower.nontrivial required_pos_ch
-- miller-nyikos-non-urysohn-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-non-urysohn-blowup: biconnected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosNonUrysohnBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: countably-metacompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosNonUrysohnBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: first-countable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosNonUrysohnBlowUp.firstCountableTopology required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: has-countable-dispersion-set = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosNonUrysohnBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: has-dispersion-point = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosNonUrysohnBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: lindelof = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosNonUrysohnBlowUp.not_lindelofSpace required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: pseudocompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosNonUrysohnBlowUp.not_pseudocompactSpace required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: semiregular = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SemiregularSpace (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosNonUrysohnBlowUp.semiregularSpace required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosNonUrysohnBlowUp.separableSpace required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: strongly-connected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosNonUrysohnBlowUp.not_stronglyConnectedSpace required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosNonUrysohnBlowUp.t2Space required_pos_diamond
-- miller-nyikos-non-urysohn-blowup: urysohn = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(T25Space (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosNonUrysohnBlowUp.not_t25Space required_pos_diamond
-- Condition nonempty of miller-nyikos-non-urysohn-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosNonUrysohnBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-non-urysohn-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MillerNyikosNonUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosNonUrysohnBlowUp.nontrivial required_pos_diamond
-- miller-power-corkscrew-blowup
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) := inferInstance
-- miller-power-corkscrew-blowup: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.biconnectedSpace required_pos_ch
-- miller-power-corkscrew-blowup: cardinality-c = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) = Cardinal.continuum) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.corkscrew_not_card_c required_pos_ch
-- miller-power-corkscrew-blowup: countable-tightness = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.corkscrew_not_countablyTightSpace required_pos_ch
-- miller-power-corkscrew-blowup: countably-metacompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.not_countablyMetacompactSpace required_pos_ch
-- miller-power-corkscrew-blowup: functionally-hausdorff = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.not_functionallyHausdorffSpace required_pos_ch
-- miller-power-corkscrew-blowup: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.corkscrew_hasCountableDispersionSet required_pos_ch
-- miller-power-corkscrew-blowup: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.not_hasDispersionPoint required_pos_ch
-- miller-power-corkscrew-blowup: pseudocompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.corkscrew_not_pseudocompactSpace required_pos_ch
-- miller-power-corkscrew-blowup: regular = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : RegularSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.regularSpace required_pos_ch
-- miller-power-corkscrew-blowup: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.corkscrew_separableSpace required_pos_ch
-- miller-power-corkscrew-blowup: sequentially-discrete = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.corkscrew_not_sequentiallyDiscreteSpace required_pos_ch
-- miller-power-corkscrew-blowup: strongly-connected = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.not_stronglyConnectedSpace required_pos_ch
-- miller-power-corkscrew-blowup: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.t2Space required_pos_ch
-- Condition nonempty of miller-power-corkscrew-blowup
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.nonempty required_pos_ch
-- Condition nontrivial of miller-power-corkscrew-blowup
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.MillerPowerCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerCorkscrewBlowUp.nontrivial required_pos_ch
-- moore-words
noncomputable example : TopologicalSpace TopologyByExample.MooreWords.Words := inferInstance
-- moore-words: cozero-complemented = false
example : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.MooreWords.Words) :=
    TopologyByExample.MooreWords.not_cozero
-- moore-words: moore-space = true
example : TopologyByExample.Develop.Moore TopologyByExample.MooreWords.Words :=
    TopologyByExample.MooreWords.moore
-- moore-words: sigma-locally-finite-network = true
example : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.MooreWords.Words :=
    TopologyByExample.MooreWords.network
-- Condition nonempty of moore-words
example : Nonempty TopologyByExample.MooreWords.Words :=
    inferInstance
-- Condition nontrivial of moore-words
example : Nontrivial TopologyByExample.MooreWords.Words :=
    inferInstance
-- omega-one-arens-fort
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneArensFort := inferInstance
-- omega-one-arens-fort: p-space = true
example : TopologyByExample.PSpace TopologyByExample.OmegaOneArensFort :=
    inferInstance
-- omega-one-arens-fort: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.OmegaOneArensFort) :=
    TopologyByExample.OmegaOneArensFort.not_radialSpace
-- omega-one-arens-fort: t2 = true
example : T2Space TopologyByExample.OmegaOneArensFort :=
    inferInstance
-- omega-one-arens-fort: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OmegaOneArensFort), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.omegaArens_cellularity))
-- omega-one-arens-fort: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneArensFort, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.omegaArens_extent))
-- omega-one-arens-fort: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOneArensFort) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.omegaArens_piCharacter))
-- omega-one-arens-fort: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.OmegaOneArensFort) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_trans Cardinal.aleph0_lt_aleph_one (lt_of_lt_of_le (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num)) TopologyByExample.Cardinals.Standard.aleph_two_le_dominatingOne)) TopologyByExample.Cardinals.Standard.omegaArens_character.ge))
-- omega-one-arens-fort: density-at-most-c = true
example : TopologyByExample.Cardinals.density TopologyByExample.OmegaOneArensFort ≤ Cardinal.continuum :=
    (TopologyByExample.Cardinals.density_le_piWeight _).trans (TopologyByExample.Cardinals.Standard.omegaArens_piWeight.trans Cardinal.aleph_one_le_continuum)
-- omega-one-arens-fort: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.OmegaOneArensFort = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.omegaArens_size
-- Condition nonempty of omega-one-arens-fort
example : Nonempty TopologyByExample.OmegaOneArensFort :=
    TopologyByExample.OmegaOneArensFort.instNonempty
-- Condition nontrivial of omega-one-arens-fort
example : Nontrivial TopologyByExample.OmegaOneArensFort :=
    TopologyByExample.OmegaOneArensFort.instNontrivial
-- omega-one-tail-bernstein-indiscrete
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete := inferInstance
-- omega-one-tail-bernstein-indiscrete: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.not_injectivelyPathConnectedSpace
-- omega-one-tail-bernstein-indiscrete: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.not_biconnectedSpace
-- omega-one-tail-bernstein-indiscrete: cardinality-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailBernsteinIndiscrete = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.BernsteinIndiscrete.card_c
-- omega-one-tail-bernstein-indiscrete: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.BernsteinIndiscrete.coherent
-- omega-one-tail-bernstein-indiscrete: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.not_compactSpace
-- omega-one-tail-bernstein-indiscrete: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.completelyNormalSpace
-- omega-one-tail-bernstein-indiscrete: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-bernstein-indiscrete: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.countablyCompactSpace
-- omega-one-tail-bernstein-indiscrete: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-bernstein-indiscrete: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.BernsteinIndiscrete.firstCountable
-- omega-one-tail-bernstein-indiscrete: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-bernstein-indiscrete: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-bernstein-indiscrete: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-bernstein-indiscrete: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.BernsteinIndiscrete.not_locallyCompact
-- omega-one-tail-bernstein-indiscrete: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.locallyConnectedSpace
-- omega-one-tail-bernstein-indiscrete: locally-path-connected = false
example : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.not_locallyPathConnectedSpace
-- omega-one-tail-bernstein-indiscrete: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-bernstein-indiscrete: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailBernsteinIndiscrete, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-bernstein-indiscrete: regular = false
example : ¬(RegularSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.not_regularSpace
-- omega-one-tail-bernstein-indiscrete: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.BernsteinIndiscrete.secondCategory
-- omega-one-tail-bernstein-indiscrete: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-bernstein-indiscrete: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.BernsteinIndiscrete.separable
-- omega-one-tail-bernstein-indiscrete: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-bernstein-indiscrete: t0 = false
example : ¬(T0Space TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.not_t0Space
-- omega-one-tail-bernstein-indiscrete: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.ultraconnectedSpace
-- omega-one-tail-bernstein-indiscrete: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-bernstein-indiscrete: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_secondCountable.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-bernstein-indiscrete: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-bernstein-indiscrete
example : Nonempty TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.nonempty
-- Condition nontrivial of omega-one-tail-bernstein-indiscrete
example : Nontrivial TopologyByExample.OmegaOneTailBernsteinIndiscrete :=
    TopologyByExample.OmegaOneTailBernsteinIndiscrete.nontrivial
-- omega-one-tail-indiscrete-loop-circle
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle := inferInstance
-- omega-one-tail-indiscrete-loop-circle: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.injectivelyPathConnectedSpace
-- omega-one-tail-indiscrete-loop-circle: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.not_biconnectedSpace
-- omega-one-tail-indiscrete-loop-circle: cardinality-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailIndiscreteLoopCircle = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscreteLoopCircle.card_c
-- omega-one-tail-indiscrete-loop-circle: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscreteLoopCircle.coherent
-- omega-one-tail-indiscrete-loop-circle: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.not_compactSpace
-- omega-one-tail-indiscrete-loop-circle: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.completelyNormalSpace
-- omega-one-tail-indiscrete-loop-circle: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-indiscrete-loop-circle: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.countablyCompactSpace
-- omega-one-tail-indiscrete-loop-circle: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscreteLoopCircle.not_extremallyDisconnected
-- omega-one-tail-indiscrete-loop-circle: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-indiscrete-loop-circle: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscreteLoopCircle.firstCountable
-- omega-one-tail-indiscrete-loop-circle: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-indiscrete-loop-circle: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-indiscrete-loop-circle: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-indiscrete-loop-circle: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.not_locallyInjectivelyPathConnectedSpace
-- omega-one-tail-indiscrete-loop-circle: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscreteLoopCircle.locallyCompact
-- omega-one-tail-indiscrete-loop-circle: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.locallyPathConnectedSpace
-- omega-one-tail-indiscrete-loop-circle: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-indiscrete-loop-circle: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailIndiscreteLoopCircle, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-indiscrete-loop-circle: regular = false
example : ¬(RegularSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.not_regularSpace
-- omega-one-tail-indiscrete-loop-circle: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscreteLoopCircle.secondCategory
-- omega-one-tail-indiscrete-loop-circle: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-indiscrete-loop-circle: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscreteLoopCircle.separable
-- omega-one-tail-indiscrete-loop-circle: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-indiscrete-loop-circle: t0 = false
example : ¬(T0Space TopologyByExample.OmegaOneTailIndiscreteLoopCircle) :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.not_t0Space
-- omega-one-tail-indiscrete-loop-circle: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.ultraconnectedSpace
-- omega-one-tail-indiscrete-loop-circle: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-indiscrete-loop-circle: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_loop.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-indiscrete-loop-circle: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_loop (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-indiscrete-loop-circle
example : Nonempty TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.nonempty
-- Condition nontrivial of omega-one-tail-indiscrete-loop-circle
example : Nontrivial TopologyByExample.OmegaOneTailIndiscreteLoopCircle :=
    TopologyByExample.OmegaOneTailIndiscreteLoopCircle.nontrivial
-- omega-one-tail-novak-indiscrete
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailNovakIndiscrete := inferInstance
-- omega-one-tail-novak-indiscrete: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.not_injectivelyPathConnectedSpace
-- omega-one-tail-novak-indiscrete: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.not_biconnectedSpace
-- omega-one-tail-novak-indiscrete: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailNovakIndiscrete ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.NovakIndiscrete.card_at_most_2_to_c
-- omega-one-tail-novak-indiscrete: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.OmegaOneTailNovakIndiscrete = Cardinal.continuum) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.NovakIndiscrete.not_card_c
-- omega-one-tail-novak-indiscrete: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.OmegaOneTailNovakIndiscrete < Cardinal.continuum) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.NovakIndiscrete.not_card_lt_c
-- omega-one-tail-novak-indiscrete: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.NovakIndiscrete.coherent
-- omega-one-tail-novak-indiscrete: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.not_compactSpace
-- omega-one-tail-novak-indiscrete: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.not_completelyNormalSpace
-- omega-one-tail-novak-indiscrete: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-novak-indiscrete: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.NovakIndiscrete.not_countablyTight
-- omega-one-tail-novak-indiscrete: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.countablyCompactSpace
-- omega-one-tail-novak-indiscrete: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-novak-indiscrete: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-novak-indiscrete: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-novak-indiscrete: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-novak-indiscrete: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.NovakIndiscrete.not_locallyCompact
-- omega-one-tail-novak-indiscrete: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.not_locallyConnectedSpace
-- omega-one-tail-novak-indiscrete: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-novak-indiscrete: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailNovakIndiscrete, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-novak-indiscrete: regular = false
example : ¬(RegularSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.not_regularSpace
-- omega-one-tail-novak-indiscrete: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.NovakIndiscrete.secondCategory
-- omega-one-tail-novak-indiscrete: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-novak-indiscrete: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.NovakIndiscrete.separable
-- omega-one-tail-novak-indiscrete: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-novak-indiscrete: t0 = false
example : ¬(T0Space TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.not_t0Space
-- omega-one-tail-novak-indiscrete: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.ultraconnectedSpace
-- omega-one-tail-novak-indiscrete: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-novak-indiscrete: lindelof = false
example : ¬(LindelofSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofDegree_tail.ge))
-- omega-one-tail-novak-indiscrete: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailNovakIndiscrete = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_size
-- omega-one-tail-novak-indiscrete: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_weight)
-- omega-one-tail-novak-indiscrete: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.OmegaOneTailNovakIndiscrete) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_spread))
-- omega-one-tail-novak-indiscrete: countable-pi-character = true
example : TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.tailNovakIndiscrete_piCharacter (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- Condition nonempty of omega-one-tail-novak-indiscrete
example : Nonempty TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.nonempty
-- Condition nontrivial of omega-one-tail-novak-indiscrete
example : Nontrivial TopologyByExample.OmegaOneTailNovakIndiscrete :=
    TopologyByExample.OmegaOneTailNovakIndiscrete.nontrivial
-- opc-cofinite-naturals
noncomputable example : TopologicalSpace (OnePoint (CofiniteTopology ℕ)) := inferInstance
-- opc-cofinite-naturals: second-category = true
example : ¬ IsMeagre (Set.univ : Set (OnePoint (CofiniteTopology ℕ))) :=
    TopologyByExample.CoreOnePointTransfers.secondCategory_onePoint_cofiniteNat
-- opc-cofinite-naturals: first-countable = true
example : FirstCountableTopology (OnePoint (CofiniteTopology ℕ)) :=
    TopologyByExample.Cardinals.character_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.opc_cofinite_character)
-- Condition nonempty of opc-cofinite-naturals
example : Nonempty (OnePoint (CofiniteTopology ℕ)) :=
    inferInstance
-- opc-rationals
noncomputable example : TopologicalSpace (OnePoint ℚ) := inferInstance
-- opc-rationals: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four (OnePoint ℚ)) :=
    TopologyByExample.Alpha.opcRationals
-- opc-rationals: countable-endomorphisms = false
example : ¬(TopologyByExample.CountableEndomorphisms (OnePoint ℚ)) :=
    TopologyByExample.MoreEndomorphisms.rationals
-- opc-rationals: countable-k-network = true
example : TopologyByExample.CountableKNetwork (OnePoint ℚ) :=
    TopologyByExample.OpcRationals.countableKNetwork
-- opc-rationals: countable = true
example : Countable (OnePoint ℚ) :=
    TopologyByExample.OpcRationals.countable
-- opc-rationals: first-countable = false
example : ¬(FirstCountableTopology (OnePoint ℚ)) :=
    TopologyByExample.OpcRationals.not_firstCountableTopology
-- opc-rationals: fixed-point-property = true
example : TopologyByExample.FixedPointProperty (OnePoint ℚ) :=
    TopologyByExample.OpcRationals.fixedPointProperty
-- opc-rationals: frechet-urysohn = true
example : FrechetUrysohnSpace (OnePoint ℚ) :=
    TopologyByExample.OpcRationals.frechet
-- opc-rationals: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint (OnePoint ℚ)) :=
    TopologyByExample.OpcRationals.not_hasIsolatedPoint
-- opc-rationals: hereditarily-paracompact = false
example : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint ℚ)) :=
    TopologyByExample.CoverMore.opc
-- opc-rationals: locally-hausdorff = false
example : ¬(TopologyByExample.LocallyHausdorffSpace (OnePoint ℚ)) :=
    TopologyByExample.LocallyHausdorffSpace.rationals
-- opc-rationals: semi-hausdorff = false
example : ¬(TopologyByExample.SemiHausdorffSpace (OnePoint ℚ)) :=
    TopologyByExample.OpcRationals.not_semiHausdorff
-- opc-rationals: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace (OnePoint ℚ)) :=
    TopologyByExample.OpcRationals.not_semiregularSpace
-- opc-rationals: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace (OnePoint ℚ) :=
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
example : Nonempty (OnePoint ℚ) :=
    inferInstance
-- Condition nontrivial of opc-rationals
example : Nontrivial (OnePoint ℚ) :=
    TopologyByExample.OpcRationals.nontrivial
-- paired-plane-tree
noncomputable example : TopologicalSpace TopologyByExample.PairedPlane.Stars.Example := inferInstance
-- paired-plane-tree: cozero-complemented = false
example : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.PairedPlane.Stars.Example) :=
    TopologyByExample.PairedPlane.Stars.failure
-- paired-plane-tree: uniquely-homogeneous = true
example : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.PairedPlane.Stars.Example :=
    TopologyByExample.PairedPlane.Stars.unique
-- Condition nonempty of paired-plane-tree
example : Nonempty TopologyByExample.PairedPlane.Stars.Example :=
    inferInstance
-- Condition nontrivial of paired-plane-tree
example : Nontrivial TopologyByExample.PairedPlane.Stars.Example :=
    inferInstance
-- rationals-plus-point
noncomputable example : TopologicalSpace (ℚ ⊕ Unit) := inferInstance
-- real-layered-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.RealLayeredSpace.X := inferInstance
-- real-layered-space: abelian-homeomorphism-group = true
example : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X :=
    TopologyByExample.Spaces.RealLayeredSpace.abelian
-- real-layered-space: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X :=
    inferInstance
-- real-layered-space: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_injectivelyPathConnectedSpace
-- real-layered-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.Spaces.RealLayeredSpace.X = Cardinal.continuum :=
    TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.cardinal_eq_continuum
-- real-layered-space: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_coherentSpace
-- real-layered-space: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_completelyNormalSpace
-- real-layered-space: countable-homeomorphism-group = false
example : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.Spaces.RealLayeredSpace.not_countableHomeomorphismGroup
-- real-layered-space: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.RealLayeredSpace.X) :=
    TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_hasCountableDispersionSet
-- real-layered-space: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X :=
    TopologyByExample.Spaces.RealLayeredSpace.hyperconnected
-- real-layered-space: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Spaces.RealLayeredSpace.X)) :=
    TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.not_secondCategory
-- real-layered-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X :=
    TopologyByExample.Spaces.RealLayeredSpace.separable
-- real-layered-space: sigma-locally-compact = true
example : SigmaCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X ∧ WeaklyLocallyCompactSpace TopologyByExample.Spaces.RealLayeredSpace.X :=
    TopologyByExample.MediumCluster7MainClosures.RealLayeredSpace.sigmaLocallyCompactSpace
-- real-layered-space: t0 = true
example : T0Space TopologyByExample.Spaces.RealLayeredSpace.X :=
    TopologyByExample.Spaces.RealLayeredSpace.t0Space
-- real-layered-space: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X :=
    TopologyByExample.Spaces.RealLayeredSpace.ultraconnected
-- real-layered-space: uniquely-homogeneous = true
example : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X :=
    TopologyByExample.Spaces.RealLayeredSpace.unique
-- real-projective-three-space-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PRP3 := inferInstance
-- real-projective-three-space-paired-cylinders: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.PRP3 :=
    TopologyByExample.Wild.PRP3.abelian
-- real-projective-three-space-paired-cylinders: compact = true
example : CompactSpace TopologyByExample.Wild.PRP3 :=
    TopologyByExample.Wild.PRP3.compact
-- real-projective-three-space-paired-cylinders: connected = true
example : PreconnectedSpace TopologyByExample.Wild.PRP3 :=
    TopologyByExample.Wild.PRP3.connected
-- real-projective-three-space-paired-cylinders: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PRP3 :=
    TopologyByExample.Wild.PRP3.cw
-- real-projective-three-space-paired-cylinders: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PRP3 :=
    TopologyByExample.Wild.PRP3.euler
-- real-projective-three-space-paired-cylinders: finite-fundamental-group = true
example : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PRP3 :=
    TopologyByExample.Wild.PRP3.finite
-- real-projective-three-space-paired-cylinders: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PRP3) :=
    TopologyByExample.Wild.PRP3.orbits
-- real-projective-three-space-paired-cylinders: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PRP3 :=
    TopologyByExample.Wild.PRP3.hspace
-- real-projective-three-space-paired-cylinders: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PRP3) :=
    TopologyByExample.Wild.PRP3.hfpp
-- real-projective-three-space-paired-cylinders: simply-connected = false
example : ¬(SimplyConnectedSpace TopologyByExample.Wild.PRP3) :=
    TopologyByExample.Wild.PRP3.simply
-- Condition nonempty of real-projective-three-space-paired-cylinders
example : Nonempty TopologyByExample.Wild.PRP3 :=
    inferInstance
-- rigid-ordered-tree
noncomputable example : TopologicalSpace TopologyByExample.Spaces.OrderedTree.X := inferInstance
-- rigid-ordered-tree: baire = false
example : ¬(BaireSpace TopologyByExample.Spaces.OrderedTree.X) :=
    TopologyByExample.Spaces.OrderedTree.notBaire
-- rigid-ordered-tree: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.Spaces.OrderedTree.X ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.Spaces.OrderedTree.not_mk_le_two_pow_continuum
-- rigid-ordered-tree: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.Spaces.OrderedTree.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Spaces.OrderedTree.notCCC
-- rigid-ordered-tree: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.Spaces.OrderedTree.X) :=
    TopologyByExample.Spaces.OrderedTree.not_countablyTightSpace
-- rigid-ordered-tree: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.OrderedTree.X) :=
    TopologyByExample.Spaces.OrderedTree.not_hasIsolatedPoint
-- rigid-ordered-tree: lindelof = false
example : ¬(LindelofSpace TopologyByExample.Spaces.OrderedTree.X) :=
    TopologyByExample.Spaces.OrderedTree.notLindelof
-- rigid-ordered-tree: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.Spaces.OrderedTree.X, @OrderTopology TopologyByExample.Spaces.OrderedTree.X _ o.toPreorder :=
    TopologyByExample.Spaces.OrderedTree.linearlyOrderable
-- rigid-ordered-tree: p-space = true
example : TopologyByExample.PSpace TopologyByExample.Spaces.OrderedTree.X :=
    TopologyByExample.Spaces.OrderedTree.pSpace
-- rigid-ordered-tree: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.Spaces.OrderedTree.X :=
    inferInstance
-- rigid-ordered-tree: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Spaces.OrderedTree.X) :=
    TopologyByExample.Spaces.OrderedTree.not_separableSpace
-- rigid-ordered-tree: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.Spaces.OrderedTree.X) :=
    TopologyByExample.Spaces.OrderedTree.notWeight
-- rudin-dowker-sum-bing-g
noncomputable example : TopologicalSpace (TopologyByExample.RudinDowker.Space ⊕ TopologyByExample.BingExampleG.Space) := inferInstance
-- Condition nonempty of rudin-dowker-sum-bing-g
example : Nonempty (TopologyByExample.RudinDowker.Space ⊕ TopologyByExample.BingExampleG.Space) :=
    inferInstance
-- Condition nontrivial of rudin-dowker-sum-bing-g
example : Nontrivial (TopologyByExample.RudinDowker.Space ⊕ TopologyByExample.BingExampleG.Space) :=
    inferInstance
-- sequence-line-preimage-in-beta-d
noncomputable example : TopologicalSpace TopologyByExample.SequenceLinePreimageInBetaD := inferInstance
-- sequence-line-preimage-in-beta-d: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.SequenceLinePreimageInBetaD < Cardinal.continuum) :=
    TopologyByExample.SequenceLinePreimageInBetaD.not_mk_lt_continuum
-- sequence-line-preimage-in-beta-d: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SequenceLinePreimageInBetaD) :=
    TopologyByExample.SequenceLinePreimageInBetaD.not_countablyMetacompactSpace
-- sequence-line-preimage-in-beta-d: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.SequenceLinePreimageInBetaD :=
    TopologyByExample.SequenceLinePreimageInBetaD.extremallyDisconnected
-- sequence-line-preimage-in-beta-d: locally-compact = true
example : LocallyCompactSpace TopologyByExample.SequenceLinePreimageInBetaD :=
    TopologyByExample.SequenceLinePreimageInBetaD.locallyCompactSpace
-- sequence-line-preimage-in-beta-d: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SequenceLinePreimageInBetaD) :=
    TopologyByExample.SequenceLinePreimageInBetaD.not_pseudocompactSpace
-- sequence-line-preimage-in-beta-d: t2 = true
example : T2Space TopologyByExample.SequenceLinePreimageInBetaD :=
    TopologyByExample.SequenceLinePreimageInBetaD.t2Space
-- Condition nonempty of sequence-line-preimage-in-beta-d
example : Nonempty TopologyByExample.SequenceLinePreimageInBetaD :=
    inferInstance
-- small-fedorchuk
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) := inferInstance
-- small-fedorchuk: anticompact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.AnticompactSpace (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.SmallFedorchuk.anticompactSpace required_pos_diamond
-- small-fedorchuk: cardinality-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.DispersionFedorchukMainClosures.SmallFedorchukClosures.cardinality_c required_pos_diamond
-- small-fedorchuk: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DispersionFedorchukMainClosures.SmallFedorchukClosures.completelyNormalSpace required_pos_diamond
-- small-fedorchuk: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.SmallFedorchuk.countablyTightSpace required_pos_diamond
-- small-fedorchuk: countably-compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CountablyCompactSpace (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.SmallFedorchuk.countablyCompactSpace required_pos_diamond
-- small-fedorchuk: extremally-disconnected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.SmallFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DispersionFedorchukMainClosures.SmallFedorchukClosures.not_extremallyDisconnected required_pos_diamond
-- small-fedorchuk: finite = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Finite (TopologyByExample.SmallFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.SmallFedorchuk.not_finite required_pos_diamond
-- small-fedorchuk: scattered = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SmallFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DispersionFedorchukMainClosures.SmallFedorchukClosures.not_scatteredSpace required_pos_diamond
-- small-fedorchuk: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DispersionFedorchukMainClosures.SmallFedorchukClosures.separableSpace required_pos_diamond
-- small-fedorchuk: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.SmallFedorchuk.t2Space required_pos_diamond
-- small-fedorchuk: zero-dimensional = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.SmallFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DispersionFedorchukMainClosures.SmallFedorchukClosures.zeroDimensionalSpace required_pos_diamond
-- solomon-scattered
noncomputable example : TopologicalSpace TopologyByExample.SolomonScattered := inferInstance
-- solomon-scattered: cardinality-c = true
example : Cardinal.mk TopologyByExample.SolomonScattered = Cardinal.continuum :=
    TopologyByExample.CoverMore.solomon
-- solomon-scattered: completely-regular = true
example : CompletelyRegularSpace TopologyByExample.SolomonScattered :=
    TopologyByExample.SolomonScattered.completelyRegularSpace
-- solomon-scattered: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.SolomonScattered), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster10.solomonScattered_not_ccc
-- solomon-scattered: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.SolomonScattered) :=
    TopologyByExample.SolomonScattered.not_countableSpread
-- solomon-scattered: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonScattered) :=
    TopologyByExample.SolomonScattered.not_countablyMetacompactSpace
-- solomon-scattered: first-countable = true
example : FirstCountableTopology TopologyByExample.SolomonScattered :=
    TopologyByExample.MediumCluster10.solomonScattered_firstCountableTopology
-- solomon-scattered: normal = false
example : ¬(NormalSpace TopologyByExample.SolomonScattered) :=
    TopologyByExample.SolomonScattered.not_normalSpace
-- solomon-scattered: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SolomonScattered) :=
    TopologyByExample.MediumCluster10.solomonScattered_not_pseudocompactSpace
-- solomon-scattered: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.SolomonScattered :=
    TopologyByExample.SolomonScattered.scatteredSpace
-- solomon-scattered: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.SolomonScattered :=
    TopologyByExample.SolomonScattered.totallySeparatedSpace
-- solomon-scattered: zero-dimensional = false
example : ¬(ZeroDimensionalSpace TopologyByExample.SolomonScattered) :=
    TopologyByExample.SolomonScattered.not_zeroDimensionalSpace
-- Result solomon-scattered/middle-fibre-traces: Neighbourhoods of a whole middle fibre
noncomputable example := @TopologyByExample.Solomon.exists_deleted_interval_subset_trace
assert_standard_axioms TopologyByExample.Solomon.exists_deleted_interval_subset_trace
-- Condition nonempty of solomon-scattered
example : Nonempty TopologyByExample.SolomonScattered :=
    inferInstance
-- Condition nontrivial of solomon-scattered
example : Nontrivial TopologyByExample.SolomonScattered :=
    inferInstance
-- stone-cech-omega-one
noncomputable example : TopologicalSpace TopologyByExample.StoneCechOmegaOne.Space := inferInstance
-- Case 1 of stone-cech-omega-one/cardinality-at-most-2-to-c: continuum-power-aleph-one → cardinality-at-most-2-to-c = true
example : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (Cardinal.mk TopologyByExample.StoneCechOmegaOne.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CardinalityOnlyMainClosures.stoneCechOmegaOne_cardinalityAtMostTwoToC_of_two_pow_aleph_one
-- Case 2 of stone-cech-omega-one/cardinality-at-most-2-to-c: ch → cardinality-at-most-2-to-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.StoneCechOmegaOne.Space ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.CardinalityOnlyMainClosures.stoneCechOmegaOne_not_cardinalityAtMostTwoToC_of_ch
-- stone-cech-omega-one: compact = true
example : CompactSpace TopologyByExample.StoneCechOmegaOne.Space :=
    TopologyByExample.StoneCechOmegaOne.compactSpace
-- stone-cech-omega-one: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.StoneCechOmegaOne.Space :=
    TopologyByExample.StoneCechOmegaOne.containsBetaNat
-- stone-cech-omega-one: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.StoneCechOmegaOne.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.StoneCechOmegaOne.not_countableChainCondition
-- stone-cech-omega-one: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.StoneCechOmegaOne.Space :=
    TopologyByExample.StoneCechOmegaOne.extremallyDisconnected
-- stone-cech-omega-one: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.StoneCechOmegaOne.Space) :=
    TopologyByExample.HomeoGroups.ultrafilter_not_homeomorphismFixedPointProperty
-- stone-cech-omega-one: t2 = true
example : T2Space TopologyByExample.StoneCechOmegaOne.Space :=
    TopologyByExample.StoneCechOmegaOne.t2Space
-- Case 1 of stone-cech-omega-one/weight-at-most-c: continuum-power-aleph-one → weight-at-most-c = true
example : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechOmegaOne.Space) :=
    TopologyByExample.StoneCechOmegaOne.weightAtMostContinuum_of_two_pow_aleph_one
-- Case 2 of stone-cech-omega-one/weight-at-most-c: ~continuum-power-aleph-one → weight-at-most-c = false
example : (¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) → (¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.StoneCechOmegaOne.Space)) :=
    TopologyByExample.StoneCechOmegaOne.not_weightAtMostContinuum_of_two_pow_aleph_one_ne
-- stone-cech-omega-one: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.StoneCechOmegaOne.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.beta_one_piCharacter))
-- stone-cech-omega-one: density-at-most-c = true
example : TopologyByExample.Cardinals.density TopologyByExample.StoneCechOmegaOne.Space ≤ Cardinal.continuum :=
    (TopologyByExample.Cardinals.density_le_piWeight _).trans (TopologyByExample.Cardinals.Standard.beta_one_piWeight.trans Cardinal.aleph_one_le_continuum)
-- stone-cech-omega-one: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.StoneCechOmegaOne.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.beta_one_spread))
-- stone-cech-omega-one: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.StoneCechOmegaOne.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.beta_one_tightness))
-- stone-cech-omega-one: cardinality-less-than-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.StoneCechOmegaOne.Space < 2 ^ Cardinal.continuum) :=
    not_lt_of_ge ((Cardinal.power_le_power_left two_ne_zero ((Cardinal.two_power_aleph0).symm.trans_le (Cardinal.power_le_power_left two_ne_zero Cardinal.aleph0_lt_aleph_one.le))).trans_eq TopologyByExample.Cardinals.Standard.beta_one_size.symm)
-- Condition nonempty of stone-cech-omega-one
example : Nonempty TopologyByExample.StoneCechOmegaOne.Space :=
    TopologyByExample.StoneCechOmegaOne.nonempty
-- Condition nontrivial of stone-cech-omega-one
example : Nontrivial TopologyByExample.StoneCechOmegaOne.Space :=
    TopologyByExample.StoneCechOmegaOne.nontrivial
-- strong-parallel-line
noncomputable example : TopologicalSpace TopologyByExample.StrongParallelLine := inferInstance
-- strong-parallel-line: baire = true
example : BaireSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.baireSpace
-- strong-parallel-line: cardinality-c = true
example : Cardinal.mk TopologyByExample.StrongParallelLine = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.strongParallelLine
-- strong-parallel-line: first-countable = true
example : FirstCountableTopology TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.firstCountableTopology
-- strong-parallel-line: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.StrongParallelLine) :=
    TopologyByExample.StrongParallelLine.not_hasIsolatedPoint
-- strong-parallel-line: hereditarily-lindelof = true
example : HereditarilyLindelofSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.hereditarilyLindelofSpace
-- strong-parallel-line: locally-orderable = false
example : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.StrongParallelLine) :=
    TopologyByExample.LocalMore.strong_parallel
-- strong-parallel-line: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.metacompactSpace
-- strong-parallel-line: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.pseudocompactSpace
-- strong-parallel-line: rothberger = false
example : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.StrongParallelLine) :=
    TopologyByExample.CoverGames.strong_parallel
-- strong-parallel-line: second-countable = false
example : ¬(SecondCountableTopology TopologyByExample.StrongParallelLine) :=
    TopologyByExample.StrongParallelLine.not_secondCountableTopology
-- strong-parallel-line: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.StrongParallelLine) :=
    TopologyByExample.StrongParallelLine.not_semiregularSpace
-- strong-parallel-line: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.StrongParallelLine :=
    TopologyByExample.StrongParallelLine.separableSpace
-- strong-parallel-line: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.StrongParallelLine) :=
    TopologyByExample.StrongParallelLine.not_sigmaCompactSpace
-- strong-parallel-line: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.StrongParallelLine :=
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
example : Nonempty TopologyByExample.StrongParallelLine :=
    inferInstance
-- suslin-cantor-cone
noncomputable example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) := inferInstance
-- suslin-cantor-cone: biconnected = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinCantorCone.Conditional.not_biconnectedSpace
-- suslin-cantor-cone: compact = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- suslin-cantor-cone: connected = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- suslin-cantor-cone: corson-compact = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.CorsonCompactSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)) :=
    by exact TopologyByExample.CompactHausdorff.suslinCantorCone_not_corsonCompact required_pos_binary_2d_souslin_2d_tree
-- suslin-cantor-cone: has-countable-dispersion-set = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.suslinCantorCone_not_hasCountableDispersionSet required_pos_binary_2d_souslin_2d_tree
-- suslin-cantor-cone: locally-connected = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(LocallyConnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinCantorCone.Conditional.not_locallyConnectedSpace
-- suslin-cantor-cone: perfectly-normal = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- suslin-cantor-cone: separable = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinCantorCone.Conditional.not_separableSpace
-- suslin-cantor-cone: totally-path-disconnected = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- Result suslin-cantor-cone/sigma-locally-finite-base: No sigma-locally finite base
noncomputable example := @TopologyByExample.SuslinCantorCone.Conditional.not_sigmaLocallyFiniteBase
assert_standard_axioms TopologyByExample.SuslinCantorCone.Conditional.not_sigmaLocallyFiniteBase
-- Result suslin-cantor-cone/t2: Hausdorff separation
noncomputable example := @TopologyByExample.SuslinCantorCone.t2Space
assert_standard_axioms TopologyByExample.SuslinCantorCone.t2Space
-- Condition nonempty of suslin-cantor-cone
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- Condition nontrivial of suslin-cantor-cone
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nontrivial (TopologyByExample.SuslinCantorCone.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- swingle-arens-global
noncomputable example : TopologicalSpace TopologyByExample.SwingleArensGlobal := inferInstance
-- swingle-arens-global: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.SwingleArensGlobal :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.anticompactSpace
-- swingle-arens-global: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.SwingleArensGlobal :=
    TopologyByExample.SwingleArensGlobal.biconnectedSpace
-- swingle-arens-global: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.SwingleArensGlobal ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.cardinalityAtMostTwoToContinuum
-- swingle-arens-global: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.SwingleArensGlobal = Cardinal.continuum) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.not_cardinalityContinuum
-- swingle-arens-global: countable-chain-condition = true
example : ∀ S : Set (Set TopologyByExample.SwingleArensGlobal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.countableChainCondition
-- swingle-arens-global: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SwingleArensGlobal :=
    TopologyByExample.SwingleArensGlobal.countablyMetacompactSpace
-- swingle-arens-global: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SwingleArensGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.not_countablyParacompactSpace
-- swingle-arens-global: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SwingleArensGlobal) :=
    TopologyByExample.SwingleArensGlobal.not_hasDispersionPoint
-- swingle-arens-global: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.SwingleArensGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.not_metacompactSpace
-- swingle-arens-global: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SwingleArensGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.not_pseudocompactSpace
-- swingle-arens-global: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.SwingleArensGlobal)) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.not_secondCategory
-- swingle-arens-global: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.SwingleArensGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensGlobal.not_semiregularSpace
-- swingle-arens-global: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.SwingleArensGlobal) :=
    TopologyByExample.SwingleArensGlobal.not_stronglyConnectedSpace
-- swingle-arens-global: t2 = true
example : T2Space TopologyByExample.SwingleArensGlobal :=
    TopologyByExample.SwingleArensGlobal.t2Space
-- swingle-arens-global: urysohn = false
example : ¬(T25Space TopologyByExample.SwingleArensGlobal) :=
    TopologyByExample.SwingleArensGlobal.not_t25Space
-- Condition nonempty of swingle-arens-global
example : Nonempty TopologyByExample.SwingleArensGlobal :=
    TopologyByExample.SwingleArensGlobal.nonempty
-- Condition nontrivial of swingle-arens-global
example : Nontrivial TopologyByExample.SwingleArensGlobal :=
    TopologyByExample.SwingleArensGlobal.nontrivial
-- t2-torsion-non-compact-open-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point := inferInstance
-- t2-torsion-non-compact-open-space: abelian-homeomorphism-group = false
example : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.not_abelianHomeomorphismGroup
-- t2-torsion-non-compact-open-space: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.not_compactOpenHomeoGroup
-- t2-torsion-non-compact-open-space: compact = false
example : ¬(CompactSpace TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.not_compactSpace
-- t2-torsion-non-compact-open-space: connected = false
example : ¬(PreconnectedSpace TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.not_connectedSpace
-- t2-torsion-non-compact-open-space: countable-homeomorphism-group = false
example : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.not_countableHomeomorphismGroup
-- t2-torsion-non-compact-open-space: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.homeomorphismFixedPointProperty
-- t2-torsion-non-compact-open-space: t2 = true
example : T2Space TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.t2Space
-- t2-torsion-non-compact-open-space: torsion-homeomorphism-group = true
example : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.torsionHomeomorphismGroup
-- Condition nonempty of t2-torsion-non-compact-open-space
example : Nonempty TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point :=
    inferInstance
-- Condition nontrivial of t2-torsion-non-compact-open-space
example : Nontrivial TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace.Point :=
    inferInstance
-- theta-cylinder
noncomputable example : TopologicalSpace (TopologyByExample.ThetaGraph × unitInterval) := inferInstance
-- theta-cylinder: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.ThetaGraph × unitInterval)) :=
    TopologyByExample.CWComplexes.theta_interval_not_dimAtMostOne
-- theta-cylinder: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ThetaGraph × unitInterval)) :=
    TopologyByExample.CWComplexes.theta_interval_not_homogeneous
-- theta-cylinder-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WTheta := inferInstance
-- theta-cylinder-oscillating-wedge: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.Wild.WTheta) :=
    TopologyByExample.Wild.WTheta.abelian
-- theta-cylinder-oscillating-wedge: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTheta :=
    TopologyByExample.Wild.WTheta.asph
-- theta-cylinder-oscillating-wedge: compact = true
example : CompactSpace TopologyByExample.Wild.WTheta :=
    TopologyByExample.Wild.WTheta.compact
-- theta-cylinder-oscillating-wedge: connected = true
example : PreconnectedSpace TopologyByExample.Wild.WTheta :=
    TopologyByExample.Wild.WTheta.connected
-- theta-cylinder-oscillating-wedge: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTheta :=
    TopologyByExample.Wild.WTheta.cw
-- theta-cylinder-oscillating-wedge: euler-characteristic-zero = false
example : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTheta) :=
    TopologyByExample.Wild.WTheta.euler
-- theta-cylinder-oscillating-wedge: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTheta) :=
    TopologyByExample.Wild.WTheta.orbits
-- theta-cylinder-oscillating-wedge: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTheta) :=
    TopologyByExample.Wild.WTheta.fpp
-- theta-cylinder-oscillating-wedge: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTheta :=
    TopologyByExample.Wild.WTheta.hfpp
-- theta-cylinder-oscillating-wedge: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTheta :=
    TopologyByExample.Wild.WTheta.torsion
-- theta-cylinder-oscillating-wedge: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTheta :=
    TopologyByExample.Wild.WTheta.hom
-- theta-cylinder-oscillating-wedge: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Wild.WTheta) :=
    TopologyByExample.Wild.WTheta.first
-- Condition nonempty of theta-cylinder-oscillating-wedge
example : Nonempty TopologyByExample.Wild.WTheta :=
    inferInstance
-- theta-graph
noncomputable example : TopologicalSpace TopologyByExample.ThetaGraph := inferInstance
-- theta-graph: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.ThetaGraph) :=
    TopologyByExample.ThetaGraph.not_abelianFundamentalGroupSpace
-- theta-graph: compact = true
example : CompactSpace TopologyByExample.ThetaGraph :=
    TopologyByExample.ThetaGraph.compactSpace
-- theta-graph: connected = true
example : PreconnectedSpace TopologyByExample.ThetaGraph :=
    TopologyByExample.ThetaGraph.preconnectedSpace
-- theta-graph: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.ThetaGraph :=
    TopologyByExample.ThetaGraph.cwComplexSpace
-- theta-graph: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace TopologyByExample.ThetaGraph :=
    TopologyByExample.ThetaGraph.dimAtMostOneSpace
-- theta-graph: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThetaGraph) :=
    TopologyByExample.ThetaGraph.not_homeomorphismFixedPointProperty
-- Condition nonempty of theta-graph
example : Nonempty TopologyByExample.ThetaGraph :=
    inferInstance
-- three-colour-graph
noncomputable example : TopologicalSpace TopologyByExample.ThreeColourGraph.Space := inferInstance
-- three-colour-graph: countable-endomorphisms = true
example : TopologyByExample.CountableEndomorphisms TopologyByExample.ThreeColourGraph.Space :=
    TopologyByExample.ThreeColourGraph.countableMaps
-- three-colour-graph: finitely-generated-fundamental-group = false
example : ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.ThreeColourGraph.Space) :=
    TopologyByExample.ThreeColourGraph.not_fg
-- three-colour-graph: semilocally-simply-connected = false
example : ¬(TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.ThreeColourGraph.Space)) :=
    TopologyByExample.ThreeColourGraph.not_semiSimple
-- Result three-colour-graph/specialisation: Specialisation in the three-colour graph
noncomputable example := @TopologyByExample.ThreeColourGraph.closure_singleton
assert_standard_axioms TopologyByExample.ThreeColourGraph.closure_singleton
-- Result three-colour-graph/closed-sets: The proper closed sets of the three-colour graph
noncomputable example := @TopologyByExample.ThreeColourGraph.closed_form
assert_standard_axioms TopologyByExample.ThreeColourGraph.closed_form
-- Result three-colour-graph/infinite-image: Self-maps with infinite image are shifts
noncomputable example := @TopologyByExample.ThreeColourGraph.infinite_image
assert_standard_axioms TopologyByExample.ThreeColourGraph.infinite_image
-- Result three-colour-graph/local-star: Local images in the incidence stars
noncomputable example := @TopologyByExample.ThreeColourGraph.local_star
assert_standard_axioms TopologyByExample.ThreeColourGraph.local_star
-- Result three-colour-graph/projections: Projections of paths and homotopies to the pseudocircle
noncomputable example := @TopologyByExample.ThreeColourGraph.view_cont
assert_standard_axioms TopologyByExample.ThreeColourGraph.view_cont
-- Result three-colour-graph/characters: Infinitely many characters of the fundamental group
noncomputable example := @TopologyByExample.ThreeColourGraph.characters
assert_standard_axioms TopologyByExample.ThreeColourGraph.characters
-- Condition nonempty of three-colour-graph
example : Nonempty TopologyByExample.ThreeColourGraph.Space :=
    inferInstance
-- Condition nontrivial of three-colour-graph
example : Nontrivial TopologyByExample.ThreeColourGraph.Space :=
    inferInstance
-- torsion-homeo-non-compact-open-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point := inferInstance
-- torsion-homeo-non-compact-open-space: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.not_biconnectedSpace
-- torsion-homeo-non-compact-open-space: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.not_coherentSpace
-- torsion-homeo-non-compact-open-space: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.composition_fails
-- torsion-homeo-non-compact-open-space: compact = true
example : CompactSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.compact
-- torsion-homeo-non-compact-open-space: connected = true
example : PreconnectedSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.preconnectedSpace
-- torsion-homeo-non-compact-open-space: countable = true
example : Countable TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.countable
-- torsion-homeo-non-compact-open-space: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.hasIsolatedPoint
-- torsion-homeo-non-compact-open-space: hyperconnected = false
example : ¬(PreirreducibleSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.not_preirreducibleSpace
-- torsion-homeo-non-compact-open-space: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.not_locallyCompactSpace
-- torsion-homeo-non-compact-open-space: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.not_locallyConnectedSpace
-- torsion-homeo-non-compact-open-space: noetherian = false
example : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.NoetherianValues.leaves
-- torsion-homeo-non-compact-open-space: normal = false
example : ¬(NormalSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.not_normalSpace
-- torsion-homeo-non-compact-open-space: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.not_pathPreconnectedSpace
-- torsion-homeo-non-compact-open-space: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.ScatteredGaps.markers
-- torsion-homeo-non-compact-open-space: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.not_isMeagre_univ
-- torsion-homeo-non-compact-open-space: second-countable = true
example : SecondCountableTopology TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.secondCountableTopology
-- torsion-homeo-non-compact-open-space: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.not_semiregularSpace
-- torsion-homeo-non-compact-open-space: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point :=
    TopologyByExample.MediumCluster4MainClosures.TorsionHomeoNonCompactOpenSpaceClosures.stronglyConnectedSpace
-- torsion-homeo-non-compact-open-space: t-d = true
example : TopologyByExample.TDSpace TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.td
-- torsion-homeo-non-compact-open-space: t1 = false
example : ¬(T1Space TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.not_t1
-- torsion-homeo-non-compact-open-space: torsion-homeomorphism-group = true
example : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.TorsionHomeoNonCompactOpenSpace.torsion
-- torus-stick
noncomputable example : TopologicalSpace TopologyByExample.TorusStick := inferInstance
-- torus-stick: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_abelianFundamentalGroup
-- torus-stick: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_aspherical
-- torus-stick: compact = true
example : CompactSpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_compactSpace
-- torus-stick: connected = true
example : PreconnectedSpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_preconnectedSpace
-- torus-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_cwComplexSpace
-- torus-stick: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.TorusStick) :=
    TopologyByExample.torusStick_not_dimAtMostOne
-- torus-stick: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_eulerCharacteristicZero
-- torus-stick: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.TorusStick) :=
    TopologyByExample.torusStick_not_finiteFundamentalGroup
-- torus-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_finitelyManyOrbits
-- torus-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.TorusStick) :=
    TopologyByExample.torusStick_not_fixedPointProperty
-- torus-stick: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_admitsHSpaceStructure
-- torus-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_homeomorphismFixedPointProperty
-- torus-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TorusStick) :=
    TopologyByExample.torusStick_not_homogeneous
-- torus-stick: simply-connected = false
example : ¬(SimplyConnectedSpace TopologyByExample.TorusStick) :=
    TopologyByExample.torusStick_not_simplyConnected
-- torus-stick: subsingleton = false
example : ¬(Subsingleton TopologyByExample.TorusStick) :=
    TopologyByExample.torusStick_not_subsingleton
-- torus-stick: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_torsionFreeFundamentalGroup
-- torus-stick: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.TorusStick :=
    TopologyByExample.torusStick_torsionFreeHomology
-- torus-stick: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.TorusStick) :=
    TopologyByExample.torusStick_not_trivialFirstHomology
-- Condition nonempty of torus-stick
example : Nonempty TopologyByExample.TorusStick :=
    inferInstance
-- two-limit-sequence
noncomputable example : TopologicalSpace TopologyByExample.TwoLimitSequence := inferInstance
-- two-limit-sequence: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) :=
    TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
-- two-limit-sequence: compact-open-basis = true
example : PrespectralSpace TopologyByExample.TwoLimitSequence :=
    TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
-- two-limit-sequence: compact = true
example : CompactSpace TopologyByExample.TwoLimitSequence :=
    TopologyByExample.TwoLimitSequence.instCompactSpace
-- two-limit-sequence: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.TwoLimitSequence) :=
    TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
-- two-limit-sequence: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence :=
    TopologyByExample.TwoLimitSequence.instScatteredSpace
-- two-limit-sequence: second-countable = true
example : SecondCountableTopology TopologyByExample.TwoLimitSequence :=
    TopologyByExample.TwoLimitSequence.secondCountableTopology
-- two-limit-sequence: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.TwoLimitSequence) :=
    TopologyByExample.TwoLimitSequence.not_semiregularSpace
-- two-limit-sequence: sober = true
example : TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence :=
    TopologyByExample.DomainTheorySeedValues.twoLimitSequence_soberSpace
-- two-limit-sequence: t1 = true
example : T1Space TopologyByExample.TwoLimitSequence :=
    TopologyByExample.TwoLimitSequence.instT1Space
-- two-limit-sequence: t2 = false
example : ¬(T2Space TopologyByExample.TwoLimitSequence) :=
    TopologyByExample.TwoLimitSequence.not_t2Space
-- two-limit-sequence: totally-disconnected = true
example : TotallyDisconnectedSpace TopologyByExample.TwoLimitSequence :=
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
example : Nonempty TopologyByExample.TwoLimitSequence :=
    ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
-- two-omega-one-top-scott
noncomputable example : TopologicalSpace TopologyByExample.TwoOmegaOneTopScottSpace := inferInstance
-- two-omega-one-top-scott: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.twoOmegaOneTopScottSpace_not_injectivelyPathConnectedSpace
-- two-omega-one-top-scott: baire = true
example : BaireSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.TwoOmegaOneTopScottSpace.instBaireSpace
-- two-omega-one-top-scott: c-space = false
example : ¬(TopologyByExample.CSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.TwoOmegaOneTopScottSpace.not_cSpace
-- two-omega-one-top-scott: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.TwoOmegaOneTopScottSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.twoOmegaOneTopScottSpace_cardinality_at_most
-- Case 1 of two-omega-one-top-scott/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.TwoOmegaOneTopScottSpace = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.twoOmegaOneTopScottSpace_mk
-- Case 2 of two-omega-one-top-scott/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.TwoOmegaOneTopScottSpace = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.twoOmegaOneTopScottSpace_mk
-- Case 1 of two-omega-one-top-scott/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.TwoOmegaOneTopScottSpace < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.twoOmegaOneTopScottSpace_mk
-- Case 2 of two-omega-one-top-scott/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.TwoOmegaOneTopScottSpace < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.twoOmegaOneTopScottSpace_mk
-- two-omega-one-top-scott: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.twoOmegaOneTopScottSpace_not_countablyTightSpace
-- two-omega-one-top-scott: countable = false
example : ¬(Countable TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.TwoOmegaOneTopScottSpace.not_countable
-- two-omega-one-top-scott: d-space = true
example : TopologyByExample.DSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.TwoOmegaOneTopScottSpace.instDSpace
-- two-omega-one-top-scott: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.TwoOmegaOneTopScottSpace.not_firstCountableTopology
-- two-omega-one-top-scott: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.twoOmegaOneTopScottSpace_not_hasCountableDispersionSet
-- two-omega-one-top-scott: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.TwoOmegaOneTopScottSpace.preirreducibleSpace
-- two-omega-one-top-scott: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.twoOmegaOneTopScottSpace_not_locallyInjectivelyPathConnectedSpace
-- two-omega-one-top-scott: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.twoOmegaOneTopScottSpace_locallyPathConnectedSpace
-- two-omega-one-top-scott: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.TwoOmegaOneTopScottSpace.instNoetherianSpace
-- two-omega-one-top-scott: normal = false
example : ¬(NormalSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.twoOmegaOneTopScottSpace_not_normalSpace
-- two-omega-one-top-scott: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.twoOmegaOneTopScottSpace_not_scatteredSpace
-- two-omega-one-top-scott: scott = true
example : TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.TwoOmegaOneTopScottSpace.instScottTopologySpace
-- two-omega-one-top-scott: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.twoOmegaOneTopScottSpace_separableSpace
-- two-omega-one-top-scott: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.twoOmegaOneTopScottSpace_seqCompactSpace
-- two-omega-one-top-scott: sober = true
example : TopologyByExample.SoberSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.TwoOmegaOneTopScottSpace.instSoberSpace
-- two-omega-one-top-scott: t-d = false
example : ¬(TopologyByExample.TDSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.TwoOmegaOneTopScottSpace.not_tdSpace
-- two-omega-one-top-scott: t0 = true
example : T0Space TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.TwoOmegaOneTopScottSpace.instT0Space
-- two-omega-one-top-scott: ultraconnected = false
example : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.TwoOmegaOneTopScottSpace) :=
    TopologyByExample.TwoOmegaOneTopScottSpace.not_ultraconnectedSpace
-- two-omega-one-top-scott: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.TwoOmegaOneTopScottSpace = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_twoScott
-- two-omega-one-top-scott: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.TwoOmegaOneTopScottSpace :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_twoScott.trans Cardinal.aleph_one_le_continuum)
-- two-omega-one-top-scott: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.TwoOmegaOneTopScottSpace) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_twoScott))
-- Condition nonempty of two-omega-one-top-scott
example : Nonempty TopologyByExample.TwoOmegaOneTopScottSpace :=
    inferInstance
-- tychonoff-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.TychonoffCorkscrew.Space := inferInstance
-- tychonoff-corkscrew: basically-disconnected = false
example : ¬(TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TychonoffCorkscrew.not_basic
-- tychonoff-corkscrew: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.TychonoffCorkscrew.Space = Cardinal.aleph 1 :=
    TopologyByExample.TychonoffCorkscrew.cardinality
-- tychonoff-corkscrew: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.TychonoffCorkscrew.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.TychonoffCorkscrew.cardinality
-- tychonoff-corkscrew: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.TychonoffCorkscrew.Space ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.TychonoffCorkscrew.cardinality
-- Case 1 of tychonoff-corkscrew/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.TychonoffCorkscrew.Space = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TychonoffCorkscrew.cardinality
-- Case 2 of tychonoff-corkscrew/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.TychonoffCorkscrew.Space = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TychonoffCorkscrew.cardinality
-- Case 1 of tychonoff-corkscrew/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.TychonoffCorkscrew.Space < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TychonoffCorkscrew.cardinality
-- Case 2 of tychonoff-corkscrew/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.TychonoffCorkscrew.Space < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TychonoffCorkscrew.cardinality
-- tychonoff-corkscrew: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.TychonoffCorkscrew.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.TychonoffCorkscrew.not_countableChainCondition
-- tychonoff-corkscrew: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.TychonoffCorkscrew.Space :=
    TopologyByExample.BouquetClassical.cork_dim
-- tychonoff-corkscrew: countable-extent = true
example : ∀ s : Set TopologyByExample.TychonoffCorkscrew.Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.CoverMore.corkscrew
-- tychonoff-corkscrew: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TailCleanupMainClosures.tychonoffCorkscrew_not_countablyTightSpace
-- tychonoff-corkscrew: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.TychonoffCorkscrew.Space :=
    TopologyByExample.TychonoffCorkscrew.countablyMetacompactSpace
-- tychonoff-corkscrew: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TychonoffCorkscrew.not_countablyParacompactSpace
-- tychonoff-corkscrew: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TychonoffCorkscrew.not_firstCountableTopology
-- tychonoff-corkscrew: functionally-hausdorff = false
example : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TychonoffCorkscrew.not_functionallyHausdorffSpace
-- tychonoff-corkscrew: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TychonoffCorkscrew.not_metacompactSpace
-- tychonoff-corkscrew: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.TychonoffCorkscrew.Space :=
    TopologyByExample.TychonoffCorkscrew.pseudocompactSpace
-- tychonoff-corkscrew: pseudonormal = false
example : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TychonoffCorkscrew.not_pseudonormal
-- tychonoff-corkscrew: regular = true
example : RegularSpace TopologyByExample.TychonoffCorkscrew.Space :=
    inferInstance
-- tychonoff-corkscrew: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.TychonoffCorkscrew.Space :=
    TopologyByExample.TychonoffCorkscrew.scatteredSpace
-- tychonoff-corkscrew: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TailCleanupMainClosures.tychonoffCorkscrew_not_sequentiallyDiscreteSpace
-- tychonoff-corkscrew: strongly-kc = false
example : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TychonoffCorkscrew.not_stronglyKC
-- tychonoff-corkscrew: submetacompact = false
example : ¬(TopologyByExample.SubmetacompactSpace TopologyByExample.TychonoffCorkscrew.Space) :=
    TopologyByExample.TychonoffCorkscrew.not_submeta
-- tychonoff-corkscrew: weakly-lindelof = true
example : TopologyByExample.WeaklyLindelofSpace TopologyByExample.TychonoffCorkscrew.Space :=
    TopologyByExample.TychonoffCorkscrew.weaklyLindelof
-- tychonoff-corkscrew: well-based = true
example : TopologyByExample.RadialMore.WellBased TopologyByExample.TychonoffCorkscrew.Space :=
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
example : Nonempty TopologyByExample.TychonoffCorkscrew.Space :=
    inferInstance
-- Condition nontrivial of tychonoff-corkscrew
example : Nontrivial TopologyByExample.TychonoffCorkscrew.Space :=
    inferInstance
-- ultrafilter-half-compact-extension
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterHalfCompactExtension := inferInstance
-- ultrafilter-half-compact-extension: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterHalfCompactExtension :=
    TopologyByExample.UltrafilterHalfCompactExtension.biconnectedSpace
-- ultrafilter-half-compact-extension: compact = false
example : ¬(CompactSpace TopologyByExample.UltrafilterHalfCompactExtension) :=
    TopologyByExample.UltrafilterHalfCompactExtension.not_compactSpace
-- ultrafilter-half-compact-extension: countable = true
example : Countable TopologyByExample.UltrafilterHalfCompactExtension :=
    inferInstance
-- ultrafilter-half-compact-extension: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterHalfCompactExtension) :=
    TopologyByExample.UltrafilterHalfCompactExtension.not_hasDispersionPoint
-- ultrafilter-half-compact-extension: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.UltrafilterHalfCompactExtension) :=
    TopologyByExample.UltrafilterHalfCompactExtension.not_homogeneousSpace
-- ultrafilter-half-compact-extension: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.UltrafilterHalfCompactExtension :=
    TopologyByExample.UltrafilterHalfCompactExtension.locallyConnectedSpace
-- ultrafilter-half-compact-extension: t1 = true
example : T1Space TopologyByExample.UltrafilterHalfCompactExtension :=
    TopologyByExample.UltrafilterHalfCompactExtension.t1Space
-- ultrafilter-half-compact-extension: t2 = false
example : ¬(T2Space TopologyByExample.UltrafilterHalfCompactExtension) :=
    TopologyByExample.UltrafilterHalfCompactExtension.not_t2Space
-- ultrafilter-half-compact-extension: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.UltrafilterHalfCompactExtension) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.ultraHalf_piCharacter))
-- Condition nonempty of ultrafilter-half-compact-extension
example : Nonempty TopologyByExample.UltrafilterHalfCompactExtension :=
    inferInstance
-- Condition nontrivial of ultrafilter-half-compact-extension
example : Nontrivial TopologyByExample.UltrafilterHalfCompactExtension :=
    TopologyByExample.UltrafilterHalfCompactExtension.nontrivial
-- upper-set-supercontinuum-ordinal
noncomputable example : TopologicalSpace TopologyByExample.UpperSetSupercontinuumOrdinal.Space := inferInstance
-- upper-set-supercontinuum-ordinal: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.UpperSetSupercontinuumOrdinal.Space :=
    inferInstance
-- upper-set-supercontinuum-ordinal: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.UpperSetSupercontinuumOrdinal.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.UpperSetSupercontinuumOrdinal.cardinality
-- upper-set-supercontinuum-ordinal: density-at-most-c = false
example : ¬(TopologyByExample.Cardinals.density TopologyByExample.UpperSetSupercontinuumOrdinal.Space ≤ Cardinal.continuum) :=
    TopologyByExample.UpperSetSupercontinuumOrdinal.not_smallDensity
-- upper-set-supercontinuum-ordinal: hereditarily-connected = true
example : TopologyByExample.HereditarilyConnectedSpace TopologyByExample.UpperSetSupercontinuumOrdinal.Space :=
    TopologyByExample.UpperSetSupercontinuumOrdinal.hereditarilyConnected
-- upper-set-supercontinuum-ordinal: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.UpperSetSupercontinuumOrdinal.Space :=
    inferInstance
-- upper-set-supercontinuum-ordinal: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.UpperSetSupercontinuumOrdinal.Space :=
    inferInstance
-- Condition nonempty of upper-set-supercontinuum-ordinal
example : Nonempty TopologyByExample.UpperSetSupercontinuumOrdinal.Space :=
    TopologyByExample.UpperSetSupercontinuumOrdinal.nonempty
-- walled-two-ended-quadrant
noncomputable example : TopologicalSpace TopologyByExample.WalledQuadrant := inferInstance
-- walled-two-ended-quadrant: closed-retracts = true
example : TopologyByExample.ClosedRetracts TopologyByExample.WalledQuadrant :=
    TopologyByExample.WalledQuadrant.closedRetracts
-- walled-two-ended-quadrant: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.WalledQuadrant) :=
    TopologyByExample.WalledQuadrant.not_pathPreconnectedSpace
-- walled-two-ended-quadrant: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.WalledQuadrant :=
    TopologyByExample.WalledQuadrant.semiregularSpace
-- walled-two-ended-quadrant: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.WalledQuadrant) :=
    TopologyByExample.WalledQuadrant.not_uniqueSequentialLimitsSpace
-- Condition nonempty of walled-two-ended-quadrant
example : Nonempty TopologyByExample.WalledQuadrant :=
    inferInstance
-- wazewski-universal-dendrite
noncomputable example : TopologicalSpace TopologyByExample.UniversalDendriteConstruction.Space := inferInstance
-- wazewski-universal-dendrite: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.UniversalDendriteConstruction.Space :=
    TopologyByExample.UniversalDendriteConstruction.injectivelyPathConnectedSpace
-- wazewski-universal-dendrite: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
    TopologyByExample.UniversalDendriteConstruction.not_biconnected
-- wazewski-universal-dendrite: compact = true
example : CompactSpace TopologyByExample.UniversalDendriteConstruction.Space :=
    inferInstance
-- wazewski-universal-dendrite: contractible = true
example : ContractibleSpace TopologyByExample.UniversalDendriteConstruction.Space :=
    TopologyByExample.PolishSpaces.universalDendrite_contractible
-- wazewski-universal-dendrite: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
    TopologyByExample.PolishSpaces.universalDendrite_not_countableDenseHomogeneous
-- wazewski-universal-dendrite: cw-complex = false
example : ¬(TopologyByExample.CWComplexSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
    TopologyByExample.CWComplexes.universalDendrite_not_cw
-- wazewski-universal-dendrite: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace TopologyByExample.UniversalDendriteConstruction.Space :=
    TopologyByExample.PolishSpaces.universalDendrite_dimAtMostOne
-- wazewski-universal-dendrite: finite = false
example : ¬(Finite TopologyByExample.UniversalDendriteConstruction.Space) :=
    @Infinite.not_finite _ TopologyByExample.UniversalDendriteConstruction.infinite
-- wazewski-universal-dendrite: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.UniversalDendriteConstruction.Space :=
    TopologyByExample.PolishSpaces.universalDendrite_fixedPointProperty
-- wazewski-universal-dendrite: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.UniversalDendriteConstruction.Space :=
    TopologyByExample.PolishSpaces.universalDendrite_hasCountableDispersionSet
-- wazewski-universal-dendrite: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
    TopologyByExample.PolishSpaces.universalDendrite_not_homogeneous
-- wazewski-universal-dendrite: linearly-orderable = false
example : ¬(∃ o : LinearOrder TopologyByExample.UniversalDendriteConstruction.Space, @OrderTopology TopologyByExample.UniversalDendriteConstruction.Space _ o.toPreorder) :=
    TopologyByExample.CompactHausdorff.wazewskiUniversalDendrite_not_linearlyOrderable
-- wazewski-universal-dendrite: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.UniversalDendriteConstruction.Space :=
    TopologyByExample.UniversalDendriteConstruction.locallyInjectivelyPathConnectedSpace
-- wazewski-universal-dendrite: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.UniversalDendriteConstruction.Space :=
    inferInstance
-- wazewski-universal-dendrite: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.UniversalDendriteConstruction.Space) :=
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
example : Nonempty TopologyByExample.UniversalDendriteConstruction.Space :=
    inferInstance
-- Condition nontrivial of wazewski-universal-dendrite
example : Nontrivial TopologyByExample.UniversalDendriteConstruction.Space :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces02
