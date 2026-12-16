/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.CountableSpread
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Cardinals.StandardCubeValues
public import TopologyByExample.Cardinals.StandardDominatingReal
public import TopologyByExample.Cardinals.StandardExamples
public import TopologyByExample.Cardinals.StandardLargeFans
public import TopologyByExample.Cardinals.StandardLines
public import TopologyByExample.Cardinals.StandardNatPower
public import TopologyByExample.Cardinals.StandardNovakTail
public import TopologyByExample.Cardinals.StandardScaleSizes
public import TopologyByExample.Cardinals.StandardStoneValues
public import TopologyByExample.Cardinals.StandardTail
public import TopologyByExample.Cardinals.StandardTailExamples
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CofinitePoint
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
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.ArcProducts
public import TopologyByExample.Spaces.ArensPlane
public import TopologyByExample.Spaces.ArensSquare
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BaseLevels
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CHScatteredQuotients
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWKlein
public import TopologyByExample.Spaces.CWKleinCells
public import TopologyByExample.Spaces.CWKleinCover
public import TopologyByExample.Spaces.CWKleinHomology
public import TopologyByExample.Spaces.CWKleinMotion
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.CompactHausdorffBatch9Ivanov
public import TopologyByExample.Spaces.CompactHausdorffBatch9MeasureFedorchuk
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityHomeomorphisms
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Spaces.DiscreteErdosStars
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DispersionCardinality
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoorPairs
public import TopologyByExample.Spaces.DoubledDiscreteReals
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FiniteSupportCocountable
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.FiniteSupportPaths
public import TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.CompactOpen
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedLongPlank
public import TopologyByExample.Spaces.HewittStarIndiscreteTail
public import TopologyByExample.Spaces.HighDimDispersionPartition
public import TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Spaces.IncidenceBases
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IsolatedEnd
public import TopologyByExample.Spaces.KhalimskyFan
public import TopologyByExample.Spaces.KhalimskyHedgehogOmegaOne
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.MichaelLineTimesIrrationals
public import TopologyByExample.Spaces.MillerNyikosBlowUpSpaces
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.MixedRay
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NyikosPart03
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.PeriodicComponents
public import TopologyByExample.Spaces.PeriodicSpectrum
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PointStar
public import TopologyByExample.Spaces.PolishBiconnectedVL
public import TopologyByExample.Spaces.PolishLineGap
public import TopologyByExample.Spaces.PolishLineGapCompact
public import TopologyByExample.Spaces.PostOfficeMetric
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PseudoArcNotPseudoContractible
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.PuncturedTori
public import TopologyByExample.Spaces.QuasicomponentPairs
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RayExtensionRudinArc
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidCozero
public import TopologyByExample.Spaces.RigidTreeExtensions
public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Spaces.ScottArensBernsteinSpace
public import TopologyByExample.Spaces.ScottArensSquare
public import TopologyByExample.Spaces.SierpinskiCircle
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SmallFedorchuk
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.StoneanPairs
public import TopologyByExample.Spaces.SwingleProfiles
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoPoleExtension
public import TopologyByExample.Spaces.UltraconnectedSupports
public import TopologyByExample.Spaces.UltrafilterCorkscrewTreeSpaces
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WedgeTwoAcyclicIcosahedralComplexes
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BetaNatLEquivalence
public import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BridgeClassical
public import TopologyByExample.Theorems.BridgeClassicalProfiles
public import TopologyByExample.Theorems.BridgeTreeHomeoFixed
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClopenExamples
public import TopologyByExample.Theorems.ClopenPiBaseObstruction
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountablePointMetacompact
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOpenHomeoProducts
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactTests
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
public import TopologyByExample.Theorems.CorkscrewMillerMainClosures
public import TopologyByExample.Theorems.CorkscrewTreeHomeoFixed
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionFedorchukMainClosures
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryMainClosures
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedDoubleLimits
public import TopologyByExample.Theorems.ErdosInfinityFixed
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FiniteHomotopyExamples
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HewittSequential
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomogeneousMoreNegative
public import TopologyByExample.Theorems.HomotopyMoreLocal
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedMore
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalCountabilityObstructions
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocalSeparation
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster4MainClosures
public import TopologyByExample.Theorems.MediumCluster7MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MichaelProductDiscreteGraph
public import TopologyByExample.Theorems.MichaelProductMetacompact
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.NetworkKernels
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NewHelperBaseMainClosures
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.OpenProblemSpacesMainClosures
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderMore
public import TopologyByExample.Theorems.OrderMoreUpper
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.PairVectors
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerGroups
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PuncturedPlane
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealCardinalities
public import TopologyByExample.Theorems.RealLineBiconnectedObstruction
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
public import TopologyByExample.Theorems.SeparationQuotientProduct
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SineOrbits
public import TopologyByExample.Theorems.SinglePointUnique
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpaceProperties.CofinitePowerCoherent
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechHomeoFixed
public import TopologyByExample.Theorems.StoneCechNotCDH
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.SwingleMillerMainClosures
public import TopologyByExample.Theorems.T1BiconnectedBingMainClosures
public import TopologyByExample.Theorems.TailActions
public import TopologyByExample.Theorems.TailCleanup2MainClosures
public import TopologyByExample.Theorems.TailCleanupMainClosures
public import TopologyByExample.Theorems.TailCompactness
public import TopologyByExample.Theorems.TailHomeoFixed
public import TopologyByExample.Theorems.TriageBatch9Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.VidnyanszkyCoanalyticInduction
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WeightExamples
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical spaces, families, and values (shard 08)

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

namespace TopologyByExample.Generated.ContentCheck.Spaces08

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- arens-square
noncomputable example : TopologicalSpace TopologyByExample.ArensSquare := inferInstance
-- arens-square: countable = true
example : Countable TopologyByExample.ArensSquare :=
    inferInstance
-- arens-square: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ArensSquare) :=
    TopologyByExample.ArensSquare.not_hasIsolatedPoint
-- arens-square: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ArensSquare) :=
    TopologyByExample.ArensSquare.not_pseudocompactSpace
-- arens-square: second-countable = true
example : SecondCountableTopology TopologyByExample.ArensSquare :=
    inferInstance
-- arens-square: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.ArensSquare :=
    TopologyByExample.ArensSquare.instSemiregularSpace
-- arens-square: t2 = true
example : T2Space TopologyByExample.ArensSquare :=
    inferInstance
-- arens-square: totally-disconnected = true
example : TotallyDisconnectedSpace TopologyByExample.ArensSquare :=
    inferInstance
-- arens-square: urysohn = false
example : ¬(T25Space TopologyByExample.ArensSquare) :=
    TopologyByExample.ArensSquare.not_t25Space
-- Result arens-square/closures-meet: Two rational points whose neighbourhoods have meeting closures
noncomputable example := @TopologyByExample.ArensSquare.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.ArensSquare.closure_inter_closure_nonempty
-- Result arens-square/corners-identified: Continuous real functions take the same value at the two corners
noncomputable example := @TopologyByExample.ArensSquare.eq_of_continuous
assert_standard_axioms TopologyByExample.ArensSquare.eq_of_continuous
-- Condition nonempty of arens-square
example : Nonempty TopologyByExample.ArensSquare :=
    ⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ArensSquare.isArensSet.left_mem⟩⟩
-- attached-dispersion-cantor-chain
noncomputable example : TopologicalSpace TopologyByExample.AttachedDispersionCantorChain := inferInstance
-- attached-dispersion-cantor-chain: cardinality-c = true
example : Cardinal.mk TopologyByExample.AttachedDispersionCantorChain = Cardinal.continuum :=
    TopologyByExample.DispersionCardinality.attachedCantor_card
-- attached-dispersion-cantor-chain: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.AttachedDispersionCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.not_coherentSpace
-- attached-dispersion-cantor-chain: compact = false
example : ¬(CompactSpace TopologyByExample.AttachedDispersionCantorChain) :=
    TopologyByExample.AttachedDispersionCantorChain.not_compactSpace
-- attached-dispersion-cantor-chain: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.AttachedDispersionCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.not_firstCountableTopology
-- attached-dispersion-cantor-chain: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.AttachedDispersionCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.frechetUrysohnSpace
-- attached-dispersion-cantor-chain: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedDispersionCantorChain :=
    TopologyByExample.AttachedDispersionCantorChain.hasDispersionPoint
-- attached-dispersion-cantor-chain: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.AttachedDispersionCantorChain, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.not_limitPointCompact
-- attached-dispersion-cantor-chain: locally-compact = true
example : LocallyCompactSpace TopologyByExample.AttachedDispersionCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.locallyCompactSpace
-- attached-dispersion-cantor-chain: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionCantorChain) :=
    TopologyByExample.AttachedDispersionCantorChain.not_locallyConnectedSpace
-- attached-dispersion-cantor-chain: locally-relatively-compact = true
example : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.AttachedDispersionCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.locallyRelativelyCompactSpace
-- attached-dispersion-cantor-chain: paracompact = true
example : ParacompactSpace TopologyByExample.AttachedDispersionCantorChain :=
    TopologyByExample.AttachedDispersionCantorChain.paracompactSpace
-- attached-dispersion-cantor-chain: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionCantorChain) :=
    TopologyByExample.AttachedDispersionCantorChain.not_pathPreconnectedSpace
-- attached-dispersion-cantor-chain: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.AttachedDispersionCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.secondCategory
-- attached-dispersion-cantor-chain: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.AttachedDispersionCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.not_semiregularSpace
-- attached-dispersion-cantor-chain: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.separableSpace
-- attached-dispersion-cantor-chain: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.AttachedDispersionCantorChain :=
    TopologyByExample.AttachedDispersionCantorChain.stronglyConnectedSpace
-- attached-dispersion-cantor-chain: t0 = true
example : T0Space TopologyByExample.AttachedDispersionCantorChain :=
    TopologyByExample.AttachedDispersionCantorChain.t0Space
-- attached-dispersion-cantor-chain: t1 = false
example : ¬(T1Space TopologyByExample.AttachedDispersionCantorChain) :=
    TopologyByExample.AttachedDispersionCantorChain.not_t1Space
-- Condition nonempty of attached-dispersion-cantor-chain
example : Nonempty TopologyByExample.AttachedDispersionCantorChain :=
    inferInstance
-- Condition nontrivial of attached-dispersion-cantor-chain
example : Nontrivial TopologyByExample.AttachedDispersionCantorChain :=
    inferInstance
-- boolean-incidence-sum
noncomputable example : TopologicalSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := inferInstance
-- boolean-incidence-sum: abelian-homeomorphism-group = true
example : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.System.commutative TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: compact-open-basis = true
example : PrespectralSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.basis TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: compact-open-homeo-group = true
example : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.System.compactOpenGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: countable-homeomorphism-group = false
example : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.large TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.ed TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.many TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: first-countable = true
example : FirstCountableTopology TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.spectrumFirst
-- boolean-incidence-sum: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
    TopologyByExample.Spaces.Incidence.Periodic.spectrumNoDispersion
-- boolean-incidence-sum: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.crowded TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.moves TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: locally-compact = true
example : LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.System.localCompact TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.lc TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: locally-relatively-compact = true
example : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.relativelyCompact TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: open-orbits = true
example : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.System.orbits TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: paracompact = true
example : ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.para TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: punctiform = false
example : ¬(TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
    TopologyByExample.Spaces.Incidence.Periodic.notPunctiform TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
    TopologyByExample.Spaces.Incidence.Periodic.notSeparable
-- boolean-incidence-sum: t1 = true
example : T1Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.System.separated TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: t2 = false
example : ¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.notT2 TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: torsion-homeomorphism-group = true
example : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.System.periodic TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- Condition nonempty of boolean-incidence-sum
example : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.System.inhabitedSum TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- bridge-tree-corkscrew-balogh
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh := inferInstance
-- bridge-tree-corkscrew-balogh: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.biconnectedSpace
-- bridge-tree-corkscrew-balogh: cardinality-c = true
example : Cardinal.mk TopologyByExample.BridgeProfiles.CorkscrewBalogh = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.treeCard
-- bridge-tree-corkscrew-balogh: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BridgeProfiles.CorkscrewBalogh, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-corkscrew-balogh: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.CorkscrewBalogh), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-corkscrew-balogh: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.not_tightness
-- bridge-tree-corkscrew-balogh: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.not_countablyMetacompactSpace
-- bridge-tree-corkscrew-balogh: functionally-hausdorff = false
example : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.not_functionallyHausdorffSpace
-- bridge-tree-corkscrew-balogh: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.CorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.dispersion
-- bridge-tree-corkscrew-balogh: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.CorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.not_hasDispersionPoint
-- bridge-tree-corkscrew-balogh: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.CorkscrewBalogh :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-corkscrew-balogh: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.CorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.homeomorphismFixedPointProperty
-- bridge-tree-corkscrew-balogh: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.not_pseudocompactSpace
-- bridge-tree-corkscrew-balogh: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-corkscrew-balogh: regular = true
example : RegularSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.regularSpace
-- bridge-tree-corkscrew-balogh: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.CorkscrewBalogh)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-corkscrew-balogh: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.not_sequentiallyDiscreteSpace
-- bridge-tree-corkscrew-balogh: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.not_stronglyConnectedSpace
-- bridge-tree-corkscrew-balogh: t2 = true
example : T2Space TopologyByExample.BridgeProfiles.CorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.t2Space
-- Condition nonempty of bridge-tree-corkscrew-balogh
example : Nonempty TopologyByExample.BridgeProfiles.CorkscrewBalogh :=
    inferInstance
-- Condition nontrivial of bridge-tree-corkscrew-balogh
example : Nontrivial TopologyByExample.BridgeProfiles.CorkscrewBalogh :=
    inferInstance
-- cantor-cube-continuum
noncomputable example : TopologicalSpace TopologyByExample.CantorCubeContinuum.Space := inferInstance
-- cantor-cube-continuum: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.boolPower_admitsTopologicalGroupStructure
-- cantor-cube-continuum: compact = true
example : CompactSpace TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.compactSpace
-- cantor-cube-continuum: connected = false
example : ¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space) :=
    TopologyByExample.CantorCubeContinuum.not_preconnectedSpace
-- cantor-cube-continuum: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.containsBetaNat
-- cantor-cube-continuum: dyadic = true
example : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.dyadicSpace
-- cantor-cube-continuum: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.hasNontrivialConvergentSequence
-- cantor-cube-continuum: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.separableSpace
-- cantor-cube-continuum: t2 = true
example : T2Space TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.t2Space
-- cantor-cube-continuum: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.weightAtMostContinuum
-- cantor-cube-continuum: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.zeroDimensionalSpace
-- cantor-cube-continuum: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CantorCubeContinuum.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cantorCubeReal_piCharacter))
-- cantor-cube-continuum: gdelta-points = false
example : ¬(∀ x : TopologyByExample.CantorCubeContinuum.Space, IsGδ ({x} : Set TopologyByExample.CantorCubeContinuum.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cantorCubeReal_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- cantor-cube-continuum: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.CantorCubeContinuum.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cantorCubeReal_spread))
-- cantor-cube-continuum: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeContinuum.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cantorCubeReal_tightness))
-- cantor-cube-continuum: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.CantorCubeContinuum.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.cantorCubeReal_size
-- Condition nonempty of cantor-cube-continuum
example : Nonempty TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.nonempty
-- Condition nontrivial of cantor-cube-continuum
example : Nontrivial TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.nontrivial
-- circle-cross-real-projective-plane
noncomputable example : TopologicalSpace (Circle × TopologyByExample.RealProjectivePlane) := inferInstance
-- circle-cross-real-projective-plane: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.CircleRP2Stick.eulerProduct
-- circle-cross-real-projective-plane-stick
noncomputable example : TopologicalSpace TopologyByExample.CircleRP2Stick := inferInstance
-- circle-cross-real-projective-plane-stick: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CircleRP2Stick :=
    TopologyByExample.CircleRP2Stick.abelian
-- circle-cross-real-projective-plane-stick: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.CircleRP2Stick) :=
    TopologyByExample.CircleRP2Stick.notAspherical
-- circle-cross-real-projective-plane-stick: compact = true
example : CompactSpace TopologyByExample.CircleRP2Stick :=
    TopologyByExample.CircleRP2Stick.compact
-- circle-cross-real-projective-plane-stick: connected = true
example : PreconnectedSpace TopologyByExample.CircleRP2Stick :=
    TopologyByExample.CircleRP2Stick.connected
-- circle-cross-real-projective-plane-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.CircleRP2Stick :=
    TopologyByExample.CircleRP2Stick.cw
-- circle-cross-real-projective-plane-stick: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CircleRP2Stick) :=
    TopologyByExample.CircleRP2Stick.dimension
-- circle-cross-real-projective-plane-stick: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CircleRP2Stick :=
    TopologyByExample.CircleRP2Stick.euler
-- circle-cross-real-projective-plane-stick: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CircleRP2Stick) :=
    TopologyByExample.CircleRP2Stick.infiniteGroup
-- circle-cross-real-projective-plane-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CircleRP2Stick :=
    TopologyByExample.CircleRP2Stick.finitelyManyOrbits
-- circle-cross-real-projective-plane-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleRP2Stick) :=
    TopologyByExample.CircleRP2Stick.noFpp
-- circle-cross-real-projective-plane-stick: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CircleRP2Stick) :=
    TopologyByExample.CircleRP2Stick.noHSpace
-- circle-cross-real-projective-plane-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CircleRP2Stick :=
    TopologyByExample.CircleRP2Stick.hfpp
-- circle-cross-real-projective-plane-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CircleRP2Stick) :=
    TopologyByExample.CircleRP2Stick.nonhomogeneous
-- circle-cross-real-projective-plane-stick: torsion-free-fundamental-group = false
example : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CircleRP2Stick) :=
    TopologyByExample.CircleRP2Stick.groupTorsion
-- Condition nonempty of circle-cross-real-projective-plane-stick
example : Nonempty TopologyByExample.CircleRP2Stick :=
    inferInstance
-- cofinite-point-coded-cylinder-space
noncomputable example : TopologicalSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) := inferInstance
-- Condition nonempty of cofinite-point-coded-cylinder-space
example : Nonempty (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) :=
    inferInstance
-- Condition nontrivial of cofinite-point-coded-cylinder-space
example : Nontrivial (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) :=
    inferInstance
-- cofinite-reals-times-plane
noncomputable example : TopologicalSpace (CofiniteTopology ℝ × ℝ × ℝ) := inferInstance
-- cofinite-reals-times-plane: embedded-arc-connected = true
example : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ × ℝ × ℝ) :=
    TopologyByExample.EmbeddedArcs.cofinite_plane
-- cofinite-reals-times-plane: locally-embedded-arc-connected = true
example : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ × ℝ × ℝ) :=
    TopologyByExample.EmbeddedArcs.cofinite_local_plane
-- Condition nonempty of cofinite-reals-times-plane
example : Nonempty (CofiniteTopology ℝ × ℝ × ℝ) :=
    inferInstance
-- Condition nontrivial of cofinite-reals-times-plane
example : Nontrivial (CofiniteTopology ℝ × ℝ × ℝ) :=
    inferInstance
-- complete-erdos-dispersion-space
noncomputable example : TopologicalSpace TopologyByExample.CompleteErdosInfinity := inferInstance
-- complete-erdos-dispersion-space: abelian-homeomorphism-group = false
example : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CompleteErdosInfinity) :=
    TopologyByExample.CompleteErdosInfinity.not_abelianHomeomorphismGroup
-- complete-erdos-dispersion-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.CompleteErdosInfinity = Cardinal.continuum :=
    TopologyByExample.CompleteErdosInfinity.cardinalityContinuum
-- complete-erdos-dispersion-space: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CompleteErdosInfinity) :=
    TopologyByExample.CompleteErdosInfinity.not_compactOpenHomeoGroup
-- complete-erdos-dispersion-space: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdosInfinity :=
    inferInstance
-- complete-erdos-dispersion-space: countable-homeomorphism-group = false
example : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CompleteErdosInfinity) :=
    TopologyByExample.CompleteErdosInfinity.not_countableHomeomorphismGroup
-- complete-erdos-dispersion-space: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdosInfinity :=
    TopologyByExample.PolishSpaces.completeErdosDispersion_dimAtMostOne
-- complete-erdos-dispersion-space: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity) :=
    TopologyByExample.PolishSpaces.completeErdosDispersion_not_embeddableInRealLine
-- complete-erdos-dispersion-space: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.CompleteErdosInfinity :=
    TopologyByExample.CompleteErdosInfinity.fixedPointProperty
-- complete-erdos-dispersion-space: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.CompleteErdosInfinity :=
    inferInstance
-- complete-erdos-dispersion-space: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdosInfinity) :=
    TopologyByExample.PolishSpaces.completeErdosDispersion_not_rigid
-- complete-erdos-dispersion-space: second-countable = true
example : SecondCountableTopology TopologyByExample.CompleteErdosInfinity :=
    inferInstance
-- complete-erdos-dispersion-space: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.CompleteErdosInfinity) :=
    TopologyByExample.CompleteErdosInfinity.not_sigmaCompactSpace
-- Result complete-erdos-dispersion-space/puncture-clopen-pi-base: The puncture has no countable clopen refinement family
noncomputable example := @TopologyByExample.CompleteErdosInfinity.puncture_no_countable_clopen_pi_base
assert_standard_axioms TopologyByExample.CompleteErdosInfinity.puncture_no_countable_clopen_pi_base
-- Condition nonempty of complete-erdos-dispersion-space
example : Nonempty TopologyByExample.CompleteErdosInfinity :=
    inferInstance
-- connected-fedorchuk-partial-duplicate
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) := inferInstance
-- connected-fedorchuk-partial-duplicate: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.not_cardinalityAtMostContinuum
-- connected-fedorchuk-partial-duplicate: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.compactSpace
-- connected-fedorchuk-partial-duplicate: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.completelyNormalSpace
-- connected-fedorchuk-partial-duplicate: connected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.not_preconnectedSpace
-- connected-fedorchuk-partial-duplicate: countable-chain-condition = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.not_ccc
-- connected-fedorchuk-partial-duplicate: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.countablyTightSpace
-- connected-fedorchuk-partial-duplicate: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.not_hasNontrivialConvergentSequence
-- connected-fedorchuk-partial-duplicate: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.t2Space
-- connected-fedorchuk-partial-duplicate: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.weightAtMostContinuum
-- connected-fedorchuk-partial-duplicate: zero-dimensional = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.not_zeroDimensionalSpace
-- Condition nonempty of connected-fedorchuk-partial-duplicate
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of connected-fedorchuk-partial-duplicate
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) :=
    inferInstance
-- countable-power-cofinite-naturals
noncomputable example : TopologicalSpace (ℕ → CofiniteTopology ℕ) := inferInstance
-- countable-power-cofinite-naturals: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace (ℕ → CofiniteTopology ℕ)) :=
    TopologyByExample.SpaceProperties.CofinitePowerCoherent.not_biconnectedSpace
-- countable-power-cofinite-naturals: coherent = false
example : ¬(TopologyByExample.CoherentSpace (ℕ → CofiniteTopology ℕ)) :=
    TopologyByExample.OpenProblemSpaceProperties.countablePower_cofiniteNat_not_coherent
-- Condition nonempty of countable-power-cofinite-naturals
example : Nonempty (ℕ → CofiniteTopology ℕ) :=
    inferInstance
-- countable-power-van-mill-pol-baire-space
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace) := inferInstance
-- countable-power-van-mill-pol-baire-space: baire = false
example : ¬(BaireSpace (ℕ → TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace)) :=
    TopologyByExample.OpenProblemFrontierSpaces.vanMillPolBaireSpace_countablePower_not_baire
-- countable-power-van-mill-pol-baire-space: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set (ℕ → TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace))) :=
    fun h ↦ h TopologyByExample.CorePowerTransfers.isMeagre_univ_pi_nat_vanMillPolBaireSpace
-- double-fedorchuk-compactum
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) := inferInstance
-- double-fedorchuk-compactum: cardinality-at-most-2-to-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.cardinality_le_two_pow_c required_pos_diamond
-- double-fedorchuk-compactum: cardinality-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) = Cardinal.continuum) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.not_cardinality_c required_pos_diamond
-- double-fedorchuk-compactum: cardinality-less-than-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) < Cardinal.continuum) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.not_cardinality_lt_c required_pos_diamond
-- double-fedorchuk-compactum: coherent = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DoubleFedorchuk.not_coherentSpace required_pos_diamond
-- double-fedorchuk-compactum: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DoubleFedorchuk.compactSpace required_pos_diamond
-- double-fedorchuk-compactum: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DoubleFedorchuk.countablyTightSpace required_pos_diamond
-- double-fedorchuk-compactum: extremally-disconnected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.not_extremallyDisconnected required_pos_diamond
-- double-fedorchuk-compactum: locally-compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DoubleFedorchuk.locallyCompactSpace required_pos_diamond
-- double-fedorchuk-compactum: second-category = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.secondCategory required_pos_diamond
-- double-fedorchuk-compactum: semiregular = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.not_semiregularSpace required_pos_diamond
-- double-fedorchuk-compactum: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.separableSpace required_pos_diamond
-- double-fedorchuk-compactum: sequentially-discrete = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DoubleFedorchuk.sequentiallyDiscreteSpace required_pos_diamond
-- double-fedorchuk-compactum: t1 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DoubleFedorchuk.t1Space required_pos_diamond
-- double-fedorchuk-compactum: totally-disconnected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.totallyDisconnectedSpace required_pos_diamond
-- double-power-set-erdos-star
noncomputable example : TopologicalSpace TopologyByExample.DoublePowerSetErdosStar := inferInstance
-- double-power-set-erdos-star: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.DoublePowerSetErdosStar ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.DoublePowerSetErdosStar.not_cardinal_le
-- double-power-set-erdos-star: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DoublePowerSetErdosStar :=
    TopologyByExample.DoublePowerSetErdosStar.isCompletelyMetrizableSpace
-- double-power-set-erdos-star: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.DoublePowerSetErdosStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.DoublePowerSetErdosStar.not_ccc
-- double-power-set-erdos-star: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.DoublePowerSetErdosStar :=
    TopologyByExample.DoublePowerSetErdosStar.fixedPointProperty
-- double-power-set-erdos-star: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.DoublePowerSetErdosStar :=
    TopologyByExample.DoublePowerSetErdosStar.hasDispersionPoint
-- double-power-set-erdos-star: realcompact = true
example : TopologyByExample.RealcompactSpace TopologyByExample.DoublePowerSetErdosStar :=
    TopologyByExample.DoublePowerSetErdosStar.realcompactSpace
-- double-power-set-erdos-star: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.DoublePowerSetErdosStar) :=
    TopologyByExample.DoublePowerSetErdosStar.not_weightAtMostContinuum
-- Condition nonempty of double-power-set-erdos-star
example : Nonempty TopologyByExample.DoublePowerSetErdosStar :=
    ⟨TopologyByExample.DiscreteErdosStar.tip (Set (Set ℝ))⟩
-- doubled-discrete-reals
noncomputable example : TopologicalSpace TopologyByExample.DoubledDiscreteReals.Space := inferInstance
-- doubled-discrete-reals: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
    TopologyByExample.DoubledDiscreteReals.not_locallyInjectivelyPathConnectedSpace
-- dow-van-mill-extremally-disconnected-dowker
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker := inferInstance
-- dow-van-mill-extremally-disconnected-dowker: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker :=
    TopologyByExample.OpenProblemSpacesMainClosures.dowVanMillEDDowker_anticompact
-- dow-van-mill-extremally-disconnected-dowker: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.OpenProblemSpacesMainClosures.dowVanMillEDDowker_not_cardLeTwoPowC
-- dow-van-mill-extremally-disconnected-dowker: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker) :=
    TopologyByExample.OpenProblemSpacesMainClosures.dowVanMillEDDowker_not_completelyNormal
-- dow-van-mill-extremally-disconnected-dowker: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OpenProblemSpacesMainClosures.dowVanMillEDDowker_not_ccc
-- dow-van-mill-extremally-disconnected-dowker: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker) :=
    TopologyByExample.OpenProblemSpacesMainClosures.dowVanMillEDDowker_not_countablyTight
-- dow-van-mill-extremally-disconnected-dowker: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker) :=
    TopologyByExample.OpenProblemLiteratureSpaces.dowVanMillEDDowker_not_countablyParacompact
-- dow-van-mill-extremally-disconnected-dowker: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker :=
    inferInstance
-- dow-van-mill-extremally-disconnected-dowker: normal = true
example : NormalSpace TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker :=
    inferInstance
-- dow-van-mill-extremally-disconnected-dowker: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker) :=
    TopologyByExample.ScatteredGaps.dow
-- dow-van-mill-extremally-disconnected-dowker: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker) :=
    TopologyByExample.OpenProblemSpacesMainClosures.dowVanMillEDDowker_secondCategory
-- dow-van-mill-extremally-disconnected-dowker: t2 = true
example : T2Space TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker :=
    inferInstance
-- Condition nonempty of dow-van-mill-extremally-disconnected-dowker
example : Nonempty TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker :=
    by nonempty_of_literal (TopologyByExample.OpenProblemLiteratureSpaces.dowVanMillEDDowker_not_countablyParacompact)
-- finite-support-extension-integer-punctured-plane
noncomputable example : TopologicalSpace (TopologyByExample.FiniteSupportExtension (TopologyByExample.IntegerPuncturedPlane.Space)) := inferInstance
-- Condition nonempty of finite-support-extension-integer-punctured-plane
example : Nonempty (TopologyByExample.FiniteSupportExtension (TopologyByExample.IntegerPuncturedPlane.Space)) :=
    inferInstance
-- fitzpatrick-zhou-cdh-non-polish-metric
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric := inferInstance
-- Case 1 of fitzpatrick-zhou-cdh-non-polish-metric/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.fitzpatrickZhou_cardinality
-- Case 2 of fitzpatrick-zhou-cdh-non-polish-metric/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.fitzpatrickZhou_cardinality
-- Case 1 of fitzpatrick-zhou-cdh-non-polish-metric/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.fitzpatrickZhou_cardinality
-- Case 2 of fitzpatrick-zhou-cdh-non-polish-metric/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.fitzpatrickZhou_cardinality
-- fitzpatrick-zhou-cdh-non-polish-metric: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric) :=
    TopologyByExample.OpenProblemLiteratureSpaces.fitzpatrickZhou_not_compactOpenHomeoGroup
-- fitzpatrick-zhou-cdh-non-polish-metric: completely-metrizable = false
example : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric) :=
    TopologyByExample.OpenProblemLiteratureSpaces.fitzpatrickZhou_not_completelyMetrizable
-- fitzpatrick-zhou-cdh-non-polish-metric: countable-dense-homogeneous = true
example : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric :=
    TopologyByExample.OpenProblemLiteratureSpaces.fitzpatrickZhou_cdh
-- fitzpatrick-zhou-cdh-non-polish-metric: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric :=
    inferInstance
-- fitzpatrick-zhou-cdh-non-polish-metric: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric)) :=
    TopologyByExample.OpenProblemSpacesMainClosures.fitzpatrickZhou_not_secondCategory
-- fitzpatrick-zhou-cdh-non-polish-metric: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric :=
    inferInstance
-- fitzpatrick-zhou-cdh-non-polish-metric: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric :=
    TopologyByExample.cdhMetric_zeroDimensional
-- fitzpatrick-zhou-cdh-non-polish-metric: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.fitzpatrickZhou_size
-- Condition nonempty of fitzpatrick-zhou-cdh-non-polish-metric
example : Nonempty TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric :=
    by nonempty_of_literal (TopologyByExample.OpenProblemLiteratureSpaces.fitzpatrickZhou_not_completelyMetrizable)
-- hewitt-condensed-bernstein-cone
noncomputable example : TopologicalSpace TopologyByExample.HewittCondensedBernsteinCone := inferInstance
-- hewitt-condensed-bernstein-cone: cardinality-c = true
example : Cardinal.mk TopologyByExample.HewittCondensedBernsteinCone = Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_card_eq
-- hewitt-condensed-bernstein-cone: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.HewittCondensedBernsteinCone), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_not_ccc
-- hewitt-condensed-bernstein-cone: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedBernsteinCone :=
    TopologyByExample.HewittCondensedBernsteinCone.countablyMetacompactSpace
-- hewitt-condensed-bernstein-cone: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_not_countablyParacompactSpace
-- hewitt-condensed-bernstein-cone: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.HewittCondensedBernsteinCone) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_not_frechetUrysohnSpace
-- hewitt-condensed-bernstein-cone: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittCondensedBernsteinCone) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_not_hasCountableDispersionSet
-- hewitt-condensed-bernstein-cone: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
    TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
-- hewitt-condensed-bernstein-cone: locally-path-connected = false
example : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
    TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
-- hewitt-condensed-bernstein-cone: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_not_metacompactSpace
-- hewitt-condensed-bernstein-cone: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
    TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
-- hewitt-condensed-bernstein-cone: regular = true
example : RegularSpace TopologyByExample.HewittCondensedBernsteinCone :=
    TopologyByExample.HewittCondensedBernsteinCone.regularSpace
-- hewitt-condensed-bernstein-cone: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittCondensedBernsteinCone)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_not_secondCategory
-- hewitt-condensed-bernstein-cone: sequential = true
example : SequentialSpace TopologyByExample.HewittCondensedBernsteinCone :=
    TopologyByExample.HewittBaseCondensation.sequential_cone
-- hewitt-condensed-bernstein-cone: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
    TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
-- hewitt-condensed-bernstein-cone: subsingleton = false
example : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) :=
    TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
-- hewitt-condensed-bernstein-cone: t2 = true
example : T2Space TopologyByExample.HewittCondensedBernsteinCone :=
    TopologyByExample.HewittCondensedBernsteinCone.t2Space
-- Condition nonempty of hewitt-condensed-bernstein-cone
example : Nonempty TopologyByExample.HewittCondensedBernsteinCone :=
    inferInstance
-- Condition nontrivial of hewitt-condensed-bernstein-cone
example : Nontrivial TopologyByExample.HewittCondensedBernsteinCone :=
    inferInstance
-- hewitt-condensed-long-plank
noncomputable example : TopologicalSpace TopologyByExample.HewittCondensedLongPlank.Space := inferInstance
-- hewitt-condensed-long-plank: cardinality-c = true
example : Cardinal.mk TopologyByExample.HewittCondensedLongPlank.Space = Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedLongPlank_card_eq
-- hewitt-condensed-long-plank: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.HewittCondensedLongPlank.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedLongPlank_not_ccc
-- hewitt-condensed-long-plank: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.HewittCondensedLongPlank.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedLongPlank_not_countablyTightSpace
-- hewitt-condensed-long-plank: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedLongPlank.Space :=
    TopologyByExample.HewittCondensedLongPlank.countablyMetacompactSpace
-- hewitt-condensed-long-plank: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedLongPlank.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedLongPlank_not_countablyParacompactSpace
-- hewitt-condensed-long-plank: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittCondensedLongPlank.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedLongPlank_not_hasCountableDispersionSet
-- hewitt-condensed-long-plank: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.HewittCondensedLongPlank.Space :=
    TopologyByExample.HewittCondensedLongPlank.locallyConnectedSpace
-- hewitt-condensed-long-plank: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedLongPlank.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedLongPlank_not_metacompactSpace
-- hewitt-condensed-long-plank: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedLongPlank.Space) :=
    TopologyByExample.HewittCondensedLongPlank.not_pathPreconnectedSpace
-- hewitt-condensed-long-plank: regular = true
example : RegularSpace TopologyByExample.HewittCondensedLongPlank.Space :=
    TopologyByExample.HewittCondensedLongPlank.regularSpace
-- hewitt-condensed-long-plank: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittCondensedLongPlank.Space)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedLongPlank_not_secondCategory
-- hewitt-condensed-long-plank: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedLongPlank.Space :=
    TopologyByExample.HewittCondensedLongPlank.stronglyConnectedSpace
-- hewitt-condensed-long-plank: subsingleton = false
example : ¬(Subsingleton TopologyByExample.HewittCondensedLongPlank.Space) :=
    TopologyByExample.HewittCondensedLongPlank.not_subsingleton
-- hewitt-condensed-long-plank: t2 = true
example : T2Space TopologyByExample.HewittCondensedLongPlank.Space :=
    TopologyByExample.HewittCondensedLongPlank.t2Space
-- hewitt-condensed-long-plank: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedLongPlank.Space) :=
    TopologyByExample.HewittCondensedLongPlank.not_totallyPathDisconnectedSpace
-- Condition nonempty of hewitt-condensed-long-plank
example : Nonempty TopologyByExample.HewittCondensedLongPlank.Space :=
    inferInstance
-- Condition nontrivial of hewitt-condensed-long-plank
example : Nontrivial TopologyByExample.HewittCondensedLongPlank.Space :=
    inferInstance
-- hewitt-star-indiscrete-tail
noncomputable example : TopologicalSpace TopologyByExample.HewittStarIndiscreteTail := inferInstance
-- hewitt-star-indiscrete-tail: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.HewittStarIndiscreteTail) :=
    TopologyByExample.HewittStarIndiscreteTail.not_injectivelyPathConnectedSpace
-- hewitt-star-indiscrete-tail: cardinality-c = true
example : Cardinal.mk TopologyByExample.HewittStarIndiscreteTail = Cardinal.continuum :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.cardinal_eq_continuum
-- hewitt-star-indiscrete-tail: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.HewittStarIndiscreteTail :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.coherentSpace
-- hewitt-star-indiscrete-tail: completely-regular = false
example : ¬(CompletelyRegularSpace TopologyByExample.HewittStarIndiscreteTail) :=
    TopologyByExample.HewittStarIndiscreteTail.not_completelyRegularSpace
-- hewitt-star-indiscrete-tail: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.HewittStarIndiscreteTail), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_ccc
-- hewitt-star-indiscrete-tail: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittStarIndiscreteTail :=
    TopologyByExample.HewittStarIndiscreteTail.countablyMetacompactSpace
-- hewitt-star-indiscrete-tail: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittStarIndiscreteTail) :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_countablyParacompactSpace
-- hewitt-star-indiscrete-tail: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.HewittStarIndiscreteTail) :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_frechetUrysohnSpace
-- hewitt-star-indiscrete-tail: has-closed-point = true
example : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarIndiscreteTail :=
    TopologyByExample.HewittStarIndiscreteTail.hasClosedPoint
-- hewitt-star-indiscrete-tail: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittStarIndiscreteTail) :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_hasCountableDispersionSet
-- hewitt-star-indiscrete-tail: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.HewittStarIndiscreteTail, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_limitPointCompact
-- hewitt-star-indiscrete-tail: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.HewittStarIndiscreteTail :=
    TopologyByExample.HewittStarIndiscreteTail.locallyPathConnectedSpace
-- hewitt-star-indiscrete-tail: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittStarIndiscreteTail) :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_metacompactSpace
-- hewitt-star-indiscrete-tail: regular = true
example : RegularSpace TopologyByExample.HewittStarIndiscreteTail :=
    TopologyByExample.HewittStarIndiscreteTail.regularSpace
-- hewitt-star-indiscrete-tail: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittStarIndiscreteTail)) :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_secondCategory
-- hewitt-star-indiscrete-tail: sequential = true
example : SequentialSpace TopologyByExample.HewittStarIndiscreteTail :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.sequentialSpace
-- hewitt-star-indiscrete-tail: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarIndiscreteTail :=
    TopologyByExample.HewittStarIndiscreteTail.stronglyConnectedSpace
-- Condition nonempty of hewitt-star-indiscrete-tail
example : Nonempty TopologyByExample.HewittStarIndiscreteTail :=
    inferInstance
-- Condition nontrivial of hewitt-star-indiscrete-tail
example : Nontrivial TopologyByExample.HewittStarIndiscreteTail :=
    inferInstance
-- high-dim-dispersion-polish-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := inferInstance
-- high-dim-dispersion-polish-space: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.isCompletelyMetrizableSpace
-- high-dim-dispersion-polish-space: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.not_dimAtMostOneSpace
-- high-dim-dispersion-polish-space: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.hasDispersionPoint
-- high-dim-dispersion-polish-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.separableSpace
-- high-dim-dispersion-polish-space: weakly-infinite-dimensional = false
example : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.not_weaklyInfiniteDimensional
-- Condition nonempty of high-dim-dispersion-polish-space
example : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
    ⟨TopologyByExample.Spaces.HighDimDispersionPolishSpace.hasDispersionPoint.exists_point.choose⟩
-- isolated-end
noncomputable example : TopologicalSpace TopologyByExample.IsolatedEnd := inferInstance
-- isolated-end: k1-space = false
example : ¬(CompactlyCoherentSpace TopologyByExample.IsolatedEnd) :=
    TopologyByExample.IsolatedEnd.not_k1
-- isolated-end: omega-bounded = true
example : ∀ s : Set TopologyByExample.IsolatedEnd, s.Countable → IsCompact (closure s) :=
    TopologyByExample.IsolatedEnd.omegaBounded
-- isolated-end: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.IsolatedEnd :=
    inferInstance
-- isolated-end: t2 = true
example : T2Space TopologyByExample.IsolatedEnd :=
    inferInstance
-- Condition nonempty of isolated-end
example : Nonempty TopologyByExample.IsolatedEnd :=
    inferInstance
-- Condition nontrivial of isolated-end
example : Nontrivial TopologyByExample.IsolatedEnd :=
    inferInstance
-- ivanov-conn-square
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) := inferInstance
-- ivanov-conn-square: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.IvanovConnSquare.not_cardinalityAtMostContinuum
-- ivanov-conn-square: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.compactSpace
-- ivanov-conn-square: completely-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.IvanovConnSquare.Space required_pos_diamond)) :=
    TopologyByExample.IvanovConnSquare.not_completelyNormalSpace
-- ivanov-conn-square: connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.preconnectedSpace
-- ivanov-conn-square: contains-beta-nat = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.IvanovConnSquare.Space required_pos_diamond)) :=
    TopologyByExample.IvanovConnSquare.not_containsBetaNat
-- ivanov-conn-square: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.countablyTightSpace
-- ivanov-conn-square: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.IvanovConnSquare.Space required_pos_diamond)) :=
    TopologyByExample.IvanovConnSquare.not_hasNontrivialConvergentSequence
-- ivanov-conn-square: hereditarily-separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.hereditarilySeparableSpace
-- ivanov-conn-square: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.separableSpace
-- ivanov-conn-square: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.t2Space
-- ivanov-conn-square: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.weightAtMostContinuum
-- Condition nonempty of ivanov-conn-square
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.nonempty
-- Condition nontrivial of ivanov-conn-square
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.nontrivial
-- khalimsky-fan
noncomputable example : TopologicalSpace TopologyByExample.KhalimskyFan := inferInstance
-- khalimsky-fan: countable = true
example : Countable TopologyByExample.KhalimskyFan :=
    TopologyByExample.KhalimskyFan.instCountable
-- khalimsky-fan: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.KhalimskyFan) :=
    TopologyByExample.KhalimskyFan.not_firstCountableTopology
-- khalimsky-fan: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.KhalimskyFan :=
    TopologyByExample.KhalimskyFan.instLocallyPathConnectedSpace
-- khalimsky-fan: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyFan :=
    TopologyByExample.KhalimskyFan.instScatteredSpace
-- Condition nonempty of khalimsky-fan
example : Nonempty TopologyByExample.KhalimskyFan :=
    inferInstance
-- Condition nontrivial of khalimsky-fan
example : Nontrivial TopologyByExample.KhalimskyFan :=
    inferInstance
-- khalimsky-hedgehog-omega-one
noncomputable example : TopologicalSpace TopologyByExample.KhalimskyHedgehogOmegaOne := inferInstance
-- khalimsky-hedgehog-omega-one: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.KhalimskyHedgehogOmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.KhalimskyHedgehogOmegaOne.not_countableChainCondition
-- khalimsky-hedgehog-omega-one: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.KhalimskyHedgehogOmegaOne :=
    TopologyByExample.KhalimskyHedgehogOmegaOne.instHereditarilyParacompactSpace
-- khalimsky-hedgehog-omega-one: lindelof = false
example : ¬(LindelofSpace TopologyByExample.KhalimskyHedgehogOmegaOne) :=
    TopologyByExample.KhalimskyHedgehogOmegaOne.not_lindelofSpace
-- khalimsky-hedgehog-omega-one: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyHedgehogOmegaOne :=
    TopologyByExample.KhalimskyHedgehogOmegaOne.instStronglyConnectedSpace
-- khalimsky-hedgehog-omega-one: t0 = true
example : T0Space TopologyByExample.KhalimskyHedgehogOmegaOne :=
    TopologyByExample.KhalimskyHedgehogOmegaOne.instT0Space
-- khalimsky-hedgehog-omega-one: t1 = false
example : ¬(T1Space TopologyByExample.KhalimskyHedgehogOmegaOne) :=
    TopologyByExample.KhalimskyHedgehogOmegaOne.not_t1Space
-- Condition nonempty of khalimsky-hedgehog-omega-one
example : Nonempty TopologyByExample.KhalimskyHedgehogOmegaOne :=
    inferInstance
-- Condition nontrivial of khalimsky-hedgehog-omega-one
example : Nontrivial TopologyByExample.KhalimskyHedgehogOmegaOne :=
    inferInstance
-- klein-bottle
noncomputable example : TopologicalSpace TopologyByExample.CWKleinBottle := inferInstance
-- klein-bottle: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle :=
    TopologyByExample.CWKleinBottle.aspherical
-- klein-bottle: compact = true
example : CompactSpace TopologyByExample.CWKleinBottle :=
    TopologyByExample.CWKleinBottle.compact
-- klein-bottle: connected = true
example : PreconnectedSpace TopologyByExample.CWKleinBottle :=
    TopologyByExample.CWKleinBottle.connected
-- klein-bottle: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.CWKleinBottle :=
    TopologyByExample.CWKleinBottle.cwComplexSpace
-- klein-bottle: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle :=
    TopologyByExample.CWKleinBottle.euler
-- klein-bottle: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle) :=
    TopologyByExample.CWKleinBottle.not_hfpp
-- klein-bottle: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.CWKleinBottle :=
    TopologyByExample.CWKleinBottle.homogeneous
-- klein-bottle: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle) :=
    TopologyByExample.CWKleinBottle.not_torsionFreeHomology
-- klein-bottle: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle) :=
    TopologyByExample.CWKleinBottle.not_trivialFirstHomology
-- Result klein-bottle/fundamental-group: The group of the planar covering
noncomputable example := @TopologyByExample.CWKleinBottle.fundamental_group
assert_standard_axioms TopologyByExample.CWKleinBottle.fundamental_group
-- Condition nonempty of klein-bottle
example : Nonempty TopologyByExample.CWKleinBottle :=
    TopologyByExample.CWKleinBottle.nonempty
-- Condition nontrivial of klein-bottle
example : Nontrivial TopologyByExample.CWKleinBottle :=
    TopologyByExample.CWKleinBottle.nontrivial
-- measure-fedorchuk-cone
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) := inferInstance
-- measure-fedorchuk-cone: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.MeasureFedorchukCone.not_cardinalityAtMostContinuum
-- measure-fedorchuk-cone: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukCone.compactSpace
-- measure-fedorchuk-cone: completely-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond)) :=
    TopologyByExample.MeasureFedorchukCone.not_completelyNormalSpace
-- measure-fedorchuk-cone: connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukCone.preconnectedSpace
-- measure-fedorchuk-cone: contains-beta-nat = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond)) :=
    TopologyByExample.MeasureFedorchukCone.not_containsBetaNat
-- measure-fedorchuk-cone: countable-chain-condition = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.MeasureFedorchukCone.ccc
-- measure-fedorchuk-cone: countable-tightness = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukCone.countablyTightSpace
-- measure-fedorchuk-cone: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond)) :=
    TopologyByExample.MeasureFedorchukCone.not_hasNontrivialConvergentSequence
-- measure-fedorchuk-cone: separable = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond)) :=
    TopologyByExample.MeasureFedorchukCone.not_separableSpace
-- measure-fedorchuk-cone: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukCone.t2Space
-- measure-fedorchuk-cone: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukCone.weightAtMostContinuum
-- Condition nonempty of measure-fedorchuk-cone
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukCone.nonempty
-- Condition nontrivial of measure-fedorchuk-cone
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukCone.nontrivial
-- michael-line-times-irrationals
noncomputable example : TopologicalSpace (TopologyByExample.MichaelLine × (ℕ → ℕ)) := inferInstance
-- michael-line-times-irrationals: baire = true
example : BaireSpace (TopologyByExample.MichaelLine × (ℕ → ℕ)) :=
    TopologyByExample.MichaelLineTimesIrrationals.baireSpace
-- michael-line-times-irrationals: closed-discrete-continuum = true
example : ∃ s : Set (TopologyByExample.MichaelLine × (ℕ → ℕ)), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.MichaelLineTimesIrrationals.exists_closed_discrete_continuum_le
-- michael-line-times-irrationals: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.MichaelLine × (ℕ → ℕ))) :=
    TopologyByExample.MichaelLineTimesIrrationals.not_countablyParacompactSpace
-- michael-line-times-irrationals: metacompact = true
example : TopologyByExample.MetacompactSpace (TopologyByExample.MichaelLine × (ℕ → ℕ)) :=
    TopologyByExample.MichaelLineTimesIrrationals.metacompactSpace
-- michael-line-times-irrationals: normal = false
example : ¬(NormalSpace (TopologyByExample.MichaelLine × (ℕ → ℕ))) :=
    TopologyByExample.MichaelLineTimesIrrationals.not_normalSpace
-- michael-line-times-irrationals: countable-chain-condition = false
example : ¬(∀ S : Set (Set (TopologyByExample.MichaelLine × (ℕ → ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cellularity_michaelLine_times_irrationals))
-- Result michael-line-times-irrationals/engel-series: An Engel series on the Baire space
noncomputable example := @TopologyByExample.MichaelLineTimesIrrationals.engel_spec
assert_standard_axioms TopologyByExample.MichaelLineTimesIrrationals.engel_spec
-- Result michael-line-times-irrationals/baire-category-lemma: A Baire category lemma
noncomputable example := @TopologyByExample.MichaelLineTimesIrrationals.isMeagre_not_mem_closure
assert_standard_axioms TopologyByExample.MichaelLineTimesIrrationals.isMeagre_not_mem_closure
-- miller-nyikos-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-blowup: biconnected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-blowup: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosBlowUp.completelyNormalSpace required_pos_diamond
-- miller-nyikos-blowup: countably-metacompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerNyikosBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-blowup: first-countable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosBlowUp.firstCountableTopology required_pos_diamond
-- miller-nyikos-blowup: has-countable-dispersion-set = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-blowup: has-dispersion-point = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerNyikosBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-blowup: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosBlowUp.separableSpace required_pos_diamond
-- miller-nyikos-blowup: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosBlowUp.t2Space required_pos_diamond
-- Condition nonempty of miller-nyikos-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosBlowUp.nontrivial required_pos_diamond
-- misra-e0
noncomputable example : TopologicalSpace TopologyByExample.MisraE0 := inferInstance
-- misra-e0: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.MisraE0 = Cardinal.aleph 1 :=
    TopologyByExample.MisraE0.cardinality
-- misra-e0: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.MisraE0 ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.MisraE0.cardinality
-- misra-e0: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.MisraE0 ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.MisraE0.cardinality
-- Case 1 of misra-e0/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.MisraE0 = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.MisraE0.cardinality
-- Case 2 of misra-e0/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.MisraE0 = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.MisraE0.cardinality
-- Case 1 of misra-e0/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.MisraE0 < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.MisraE0.cardinality
-- Case 2 of misra-e0/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.MisraE0 < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.MisraE0.cardinality
-- misra-e0: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.MisraE0), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MisraE0.not_countableChainCondition
-- misra-e0: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) :=
    TopologyByExample.MisraE0.not_countablyParacompactSpace
-- misra-e0: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.MisraE0 :=
    inferInstance
-- misra-e0: p-space = true
example : TopologyByExample.PSpace TopologyByExample.MisraE0 :=
    inferInstance
-- misra-e0: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.MisraE0) :=
    TopologyByExample.MisraE0.not_pseudocompactSpace
-- misra-e0: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 :=
    inferInstance
-- misra-e0: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.MisraE0 :=
    inferInstance
-- misra-e0: t2 = true
example : T2Space TopologyByExample.MisraE0 :=
    inferInstance
-- misra-e0: urysohn = false
example : ¬(T25Space TopologyByExample.MisraE0) :=
    TopologyByExample.MisraE0.not_t25Space
-- Result misra-e0/cardinality: Cardinality
noncomputable example := @TopologyByExample.MisraE0.cardinality
assert_standard_axioms TopologyByExample.MisraE0.cardinality
-- Condition nonempty of misra-e0
example : Nonempty TopologyByExample.MisraE0 :=
    inferInstance
-- mixed-ray
noncomputable example : TopologicalSpace TopologyByExample.MixedRay := inferInstance
-- mixed-ray: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.MixedRay :=
    inferInstance
-- mixed-ray: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.MixedRay :=
    TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.coherentSpace
-- mixed-ray: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.MixedRay :=
    inferInstance
-- mixed-ray: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.MixedRay) :=
    TopologyByExample.MixedRay.not_countablyMetacompactSpace
-- mixed-ray: has-closed-point = true
example : TopologyByExample.HasClosedPoint TopologyByExample.MixedRay :=
    inferInstance
-- mixed-ray: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.MixedRay) :=
    TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.not_hasCountableDispersionSet
-- mixed-ray: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.MixedRay, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.not_limitPointCompact
-- mixed-ray: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.MixedRay :=
    inferInstance
-- mixed-ray: locally-compact = true
example : LocallyCompactSpace TopologyByExample.MixedRay :=
    TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.locallyCompactSpace
-- mixed-ray: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.MixedRay) :=
    TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.not_locallyRelativelyCompactSpace
-- mixed-ray: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.MixedRay) :=
    TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.not_isMeagre_univ
-- mixed-ray: second-countable = true
example : SecondCountableTopology TopologyByExample.MixedRay :=
    TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.secondCountableTopology
-- mixed-ray: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.MixedRay) :=
    TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.not_semiregularSpace
-- mixed-ray: t0 = true
example : T0Space TopologyByExample.MixedRay :=
    inferInstance
-- mixed-ray: t1 = false
example : ¬(T1Space TopologyByExample.MixedRay) :=
    TopologyByExample.MixedRay.not_t1Space
-- Condition nonempty of mixed-ray
example : Nonempty TopologyByExample.MixedRay :=
    inferInstance
-- Condition nontrivial of mixed-ray
example : Nontrivial TopologyByExample.MixedRay :=
    inferInstance
-- nat-upper-alexandrov
noncomputable example : TopologicalSpace TopologyByExample.NatUpperSpace := inferInstance
-- nat-upper-alexandrov: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.NatUpperSpace :=
    inferInstance
-- nat-upper-alexandrov: baire = false
example : ¬(BaireSpace TopologyByExample.NatUpperSpace) :=
    TopologyByExample.NatUpperSpace.not_baireSpace
-- nat-upper-alexandrov: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.NatUpperSpace :=
    TopologyByExample.natUpperSpace_completelyNormalSpace
-- nat-upper-alexandrov: countable = true
example : Countable TopologyByExample.NatUpperSpace :=
    inferInstance
-- nat-upper-alexandrov: d-space = false
example : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) :=
    TopologyByExample.NatUpperSpace.not_dSpace
-- nat-upper-alexandrov: finite = false
example : ¬(Finite TopologyByExample.NatUpperSpace) :=
    TopologyByExample.NatUpperSpace.not_finite
-- nat-upper-alexandrov: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.NatUpperSpace :=
    TopologyByExample.NatUpperSpace.preirreducibleSpace
-- nat-upper-alexandrov: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace :=
    inferInstance
-- nat-upper-alexandrov: scott = true
example : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace :=
    inferInstance
-- nat-upper-alexandrov: t0 = true
example : T0Space TopologyByExample.NatUpperSpace :=
    inferInstance
-- nat-upper-alexandrov: t1 = false
example : ¬(T1Space TopologyByExample.NatUpperSpace) :=
    TopologyByExample.NatUpperSpace.not_t1Space
-- nat-upper-alexandrov: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.NatUpperSpace :=
    TopologyByExample.NatUpperSpace.ultraconnectedSpace
-- Condition nonempty of nat-upper-alexandrov
example : Nonempty TopologyByExample.NatUpperSpace :=
    inferInstance
-- nyikos-bella-ch-radial-connected
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) := inferInstance
-- nyikos-bella-ch-radial-connected: cardinality-at-most-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) ≤ Cardinal.continuum :=
    TopologyByExample.NyikosBellaChRadialConnected.cardinalityAtMostContinuum required_pos_ch
-- nyikos-bella-ch-radial-connected: compact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadialConnected.compactSpace required_pos_ch
-- nyikos-bella-ch-radial-connected: completely-normal = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch)) :=
    TopologyByExample.NyikosBellaChRadialConnected.not_completelyNormalSpace required_pos_ch
-- nyikos-bella-ch-radial-connected: connected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadialConnected.preconnectedSpace required_pos_ch
-- nyikos-bella-ch-radial-connected: countable-tightness = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch)) :=
    TopologyByExample.NyikosBellaChRadialConnected.not_countablyTightSpace required_pos_ch
-- nyikos-bella-ch-radial-connected: has-countable-dispersion-set = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster3MainClosures.nyikosBellaChRadialConnected_not_hasCountableDispersionSet required_pos_ch
-- nyikos-bella-ch-radial-connected: locally-connected = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster3MainClosures.nyikosBellaChRadialConnected_not_locallyConnectedSpace required_pos_ch
-- nyikos-bella-ch-radial-connected: path-connected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.MediumCluster3MainClosures.nyikosBellaChRadialConnected_pathPreconnectedSpace required_pos_ch
-- nyikos-bella-ch-radial-connected: radial = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.RadialSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadialConnected.radialSpace required_pos_ch
-- nyikos-bella-ch-radial-connected: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadialConnected.separableSpace required_pos_ch
-- nyikos-bella-ch-radial-connected: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadialConnected.t2Space required_pos_ch
-- nyikos-bella-ch-radial-connected: weight-at-most-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadialConnected.weightAtMostContinuum required_pos_ch
-- Condition nonempty of nyikos-bella-ch-radial-connected
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadialConnected.nonempty required_pos_ch
-- Condition nontrivial of nyikos-bella-ch-radial-connected
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadialConnected.nontrivial required_pos_ch
-- nyikos-diamond-dowker
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.NyikosDowker.Space required_pos_diamond) := inferInstance
-- nyikos-diamond-dowker: cardinality-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.NyikosDowker.Space required_pos_diamond) = Cardinal.continuum :=
    by exact TopologyByExample.NyikosDowker.cardinal_space_continuum required_pos_diamond
-- nyikos-diamond-dowker: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- nyikos-diamond-dowker: countably-metacompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space required_pos_diamond)) :=
    by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _
-- nyikos-diamond-dowker: first-countable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- nyikos-diamond-dowker: hereditarily-separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    by exact TopologyByExample.NyikosDowker.hereditarilySeparable required_pos_diamond
-- nyikos-diamond-dowker: locally-countable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.LocallyCountableSpace (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    by exact TopologyByExample.NyikosDowker.locallyCountable required_pos_diamond
-- nyikos-diamond-dowker: scattered = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- nyikos-diamond-dowker: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- nyikos-diamond-dowker: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- nyikos-diamond-dowker: weakly-locally-compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- nyikos-diamond-dowker: zero-dimensional = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- Result nyikos-diamond-dowker/cardinality: The exact cardinality
noncomputable example := @TopologyByExample.NyikosDowker.cardinal_space_continuum
assert_standard_axioms TopologyByExample.NyikosDowker.cardinal_space_continuum
-- Result nyikos-diamond-dowker/compact-clopen-bases: Compact clopen neighbourhoods and coherent stages
noncomputable example := @TopologyByExample.NyikosDowker.compact_clopen_bases_and_stages
assert_standard_axioms TopologyByExample.NyikosDowker.compact_clopen_bases_and_stages
-- Result nyikos-diamond-dowker/countable-envelopes: Countable clopen envelopes
noncomputable example := @TopologyByExample.NyikosDowker.normal_and_countable_envelopes
assert_standard_axioms TopologyByExample.NyikosDowker.normal_and_countable_envelopes
-- Result nyikos-diamond-dowker/finite-height-normality: Normality of finite-height subspaces
noncomputable example := @TopologyByExample.NyikosDowker.height_normal_and_countable_envelopes
assert_standard_axioms TopologyByExample.NyikosDowker.height_normal_and_countable_envelopes
-- Result nyikos-diamond-dowker/hereditarily-separable: Hereditary separability
noncomputable example := @TopologyByExample.NyikosDowker.physical_separableSpace_subspace
assert_standard_axioms TopologyByExample.NyikosDowker.physical_separableSpace_subspace
-- Result nyikos-diamond-dowker/interval-product: The product with the unit interval is not normal
noncomputable example := @TopologyByExample.NyikosDowker.physical_not_normalSpace_prod_unitInterval
assert_standard_axioms TopologyByExample.NyikosDowker.physical_not_normalSpace_prod_unitInterval
-- Result nyikos-diamond-dowker/ladder-closure: Upper-right rectangles in closures
noncomputable example := @TopologyByExample.NyikosDowker.ladder_and_uncountable_closures
assert_standard_axioms TopologyByExample.NyikosDowker.ladder_and_uncountable_closures
-- Result nyikos-diamond-dowker/locally-countable: Countable open neighbourhoods
noncomputable example := @TopologyByExample.NyikosDowker.physical_exists_countable_open_nhds
assert_standard_axioms TopologyByExample.NyikosDowker.physical_exists_countable_open_nhds
-- Condition nonempty of nyikos-diamond-dowker
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of nyikos-diamond-dowker
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- omega-one-tail-half-disc-plus-point
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint := inferInstance
-- omega-one-tail-half-disc-plus-point: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.not_injectivelyPathConnectedSpace
-- omega-one-tail-half-disc-plus-point: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.not_biconnectedSpace
-- omega-one-tail-half-disc-plus-point: cardinality-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailHalfDiscPlusPoint = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.HalfDiscPlusPoint.card_c
-- omega-one-tail-half-disc-plus-point: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.RightOrderOmegaOneTailClosures.HalfDiscPlusPoint.coherent
-- omega-one-tail-half-disc-plus-point: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.not_compactSpace
-- omega-one-tail-half-disc-plus-point: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.not_completelyNormalSpace
-- omega-one-tail-half-disc-plus-point: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-half-disc-plus-point: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.countablyCompactSpace
-- omega-one-tail-half-disc-plus-point: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.HalfDiscPlusPoint.not_extremallyDisconnected
-- omega-one-tail-half-disc-plus-point: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-half-disc-plus-point: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.RightOrderOmegaOneTailClosures.HalfDiscPlusPoint.firstCountable
-- omega-one-tail-half-disc-plus-point: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-half-disc-plus-point: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-half-disc-plus-point: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-half-disc-plus-point: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.HalfDiscPlusPoint.not_locallyCompact
-- omega-one-tail-half-disc-plus-point: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.locallyPathConnectedSpace
-- omega-one-tail-half-disc-plus-point: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-half-disc-plus-point: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailHalfDiscPlusPoint, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-half-disc-plus-point: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.not_scatteredSpace
-- omega-one-tail-half-disc-plus-point: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.HalfDiscPlusPoint.secondCategory
-- omega-one-tail-half-disc-plus-point: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-half-disc-plus-point: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.RightOrderOmegaOneTailClosures.HalfDiscPlusPoint.separable
-- omega-one-tail-half-disc-plus-point: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-half-disc-plus-point: t0 = true
example : T0Space TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.t0Space
-- omega-one-tail-half-disc-plus-point: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.ultraconnectedSpace
-- omega-one-tail-half-disc-plus-point: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-half-disc-plus-point: lindelof = false
example : ¬(LindelofSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofDegree_tail.ge))
-- omega-one-tail-half-disc-plus-point: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.spread_tail_halfDiscPlusPoint))
-- Condition nonempty of omega-one-tail-half-disc-plus-point
example : Nonempty TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.nonempty
-- Condition nontrivial of omega-one-tail-half-disc-plus-point
example : Nontrivial TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.nontrivial
-- omega-one-tail-hewitt-star-indiscrete-loop
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop := inferInstance
-- omega-one-tail-hewitt-star-indiscrete-loop: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.injectivelyPathConnectedSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.not_biconnectedSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: cardinality-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHewittStarIndiscreteLoop.card_c
-- omega-one-tail-hewitt-star-indiscrete-loop: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHewittStarIndiscreteLoop.coherent
-- omega-one-tail-hewitt-star-indiscrete-loop: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.not_compactSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.not_completelyNormalSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-hewitt-star-indiscrete-loop: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHewittStarIndiscreteLoop.not_ccc
-- omega-one-tail-hewitt-star-indiscrete-loop: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.countablyCompactSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHewittStarIndiscreteLoop.not_extremallyDisconnected
-- omega-one-tail-hewitt-star-indiscrete-loop: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-hewitt-star-indiscrete-loop: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHewittStarIndiscreteLoop.not_frechetUrysohn
-- omega-one-tail-hewitt-star-indiscrete-loop: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-hewitt-star-indiscrete-loop: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-hewitt-star-indiscrete-loop: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.not_locallyInjectivelyPathConnectedSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHewittStarIndiscreteLoop.not_locallyCompact
-- omega-one-tail-hewitt-star-indiscrete-loop: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.locallyPathConnectedSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-hewitt-star-indiscrete-loop: regular = false
example : ¬(RegularSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.not_regularSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop)) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHewittStarIndiscreteLoop.not_secondCategory
-- omega-one-tail-hewitt-star-indiscrete-loop: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: sequential = true
example : SequentialSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHewittStarIndiscreteLoop.sequential
-- omega-one-tail-hewitt-star-indiscrete-loop: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-hewitt-star-indiscrete-loop: t0 = false
example : ¬(T0Space TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.not_t0Space
-- omega-one-tail-hewitt-star-indiscrete-loop: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.ultraconnectedSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-hewitt-star-indiscrete-loop: lindelof = false
example : ¬(LindelofSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofDegree_tail.ge))
-- Condition nonempty of omega-one-tail-hewitt-star-indiscrete-loop
example : Nonempty TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.nonempty
-- Condition nontrivial of omega-one-tail-hewitt-star-indiscrete-loop
example : Nontrivial TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.nontrivial
-- omega-one-tail-novak
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailNovak := inferInstance
-- omega-one-tail-novak: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.OmegaOneTailNovak.not_injectivelyPathConnectedSpace
-- omega-one-tail-novak: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.OmegaOneTailNovak.not_biconnectedSpace
-- omega-one-tail-novak: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailNovak ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailNovak.card_at_most_2_to_c
-- omega-one-tail-novak: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.OmegaOneTailNovak = Cardinal.continuum) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailNovak.not_card_c
-- omega-one-tail-novak: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.OmegaOneTailNovak < Cardinal.continuum) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailNovak.not_card_lt_c
-- omega-one-tail-novak: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailNovak.coherent
-- omega-one-tail-novak: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.OmegaOneTailNovak.not_compactSpace
-- omega-one-tail-novak: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.OmegaOneTailNovak.not_completelyNormalSpace
-- omega-one-tail-novak: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-novak: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailNovak.not_countablyTight
-- omega-one-tail-novak: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.OmegaOneTailNovak.countablyCompactSpace
-- omega-one-tail-novak: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-novak: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-novak: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-novak: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-novak: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailNovak.not_locallyCompact
-- omega-one-tail-novak: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.OmegaOneTailNovak.not_locallyConnectedSpace
-- omega-one-tail-novak: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-novak: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailNovak, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-novak: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.OmegaOneTailNovak.not_scatteredSpace
-- omega-one-tail-novak: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailNovak.secondCategory
-- omega-one-tail-novak: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-novak: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailNovak.separable
-- omega-one-tail-novak: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-novak: t0 = true
example : T0Space TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.OmegaOneTailNovak.t0Space
-- omega-one-tail-novak: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.OmegaOneTailNovak.ultraconnectedSpace
-- omega-one-tail-novak: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-novak: lindelof = false
example : ¬(LindelofSpace TopologyByExample.OmegaOneTailNovak) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofDegree_tail.ge))
-- omega-one-tail-novak: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailNovak = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.tailNovak_size
-- omega-one-tail-novak: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.tailNovak_weight)
-- omega-one-tail-novak: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.OmegaOneTailNovak) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.tailNovak_spread))
-- omega-one-tail-novak: countable-pi-character = true
example : TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.tailNovak_piCharacter (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- Condition nonempty of omega-one-tail-novak
example : Nonempty TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.OmegaOneTailNovak.nonempty
-- Condition nontrivial of omega-one-tail-novak
example : Nontrivial TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.OmegaOneTailNovak.nontrivial
-- omega-one-tail-omega-one
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailOmegaOne := inferInstance
-- omega-one-tail-omega-one: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
    TopologyByExample.OmegaOneTailOmegaOne.not_biconnectedSpace
-- omega-one-tail-omega-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailOmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.card_at_most_2_to_c
-- Case 1 of omega-one-tail-omega-one/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTailOmegaOne = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.cardinal_aleph_one
-- Case 2 of omega-one-tail-omega-one/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailOmegaOne = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.cardinal_aleph_one
-- Case 1 of omega-one-tail-omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailOmegaOne < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.cardinal_aleph_one
-- Case 2 of omega-one-tail-omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTailOmegaOne < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.cardinal_aleph_one
-- omega-one-tail-omega-one: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.coherent
-- omega-one-tail-omega-one: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailOmegaOne) :=
    TopologyByExample.OmegaOneTailOmegaOne.not_compactSpace
-- omega-one-tail-omega-one: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OmegaOneTailOmegaOne.completelyNormalSpace
-- omega-one-tail-omega-one: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-omega-one: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OmegaOneTailOmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.not_ccc
-- omega-one-tail-omega-one: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OmegaOneTailOmegaOne.countablyCompactSpace
-- omega-one-tail-omega-one: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-omega-one: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.firstCountable
-- omega-one-tail-omega-one: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-omega-one: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-omega-one: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-omega-one: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.locallyCompact
-- omega-one-tail-omega-one: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
    TopologyByExample.OmegaOneTailOmegaOne.not_locallyConnectedSpace
-- omega-one-tail-omega-one: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-omega-one: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailOmegaOne, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-omega-one: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OmegaOneTailOmegaOne.scatteredSpace
-- omega-one-tail-omega-one: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-omega-one: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-omega-one: t0 = true
example : T0Space TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OmegaOneTailOmegaOne.t0Space
-- omega-one-tail-omega-one: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OmegaOneTailOmegaOne.ultraconnectedSpace
-- omega-one-tail-omega-one: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-omega-one: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.OmegaOneTailOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_tail_omegaOne
-- Condition nonempty of omega-one-tail-omega-one
example : Nonempty TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OmegaOneTailOmegaOne.nonempty
-- Condition nontrivial of omega-one-tail-omega-one
example : Nontrivial TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OmegaOneTailOmegaOne.nontrivial
-- opc-punctured-open-interval
noncomputable example : TopologicalSpace (OnePoint (ℝ ⊕ ℝ)) := inferInstance
-- opc-punctured-open-interval: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace (OnePoint (ℝ ⊕ ℝ)) :=
    TopologyByExample.CoreOnePointTransfers.injectivelyPathConnectedSpace_onePoint_real_sum
-- Condition nonempty of opc-punctured-open-interval
example : Nonempty (OnePoint (ℝ ⊕ ℝ)) :=
    inferInstance
-- open-extension-rigid-tree-layer
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension TopologyByExample.RigidTreeLayer.X) := inferInstance
-- Condition nonempty of open-extension-rigid-tree-layer
example : Nonempty (TopologyByExample.OpenExtension TopologyByExample.RigidTreeLayer.X) :=
    inferInstance
-- point-plus-sierpinski
noncomputable example : TopologicalSpace (Unit ⊕ Prop) := inferInstance
-- point-plus-sierpinski: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace (Unit ⊕ Prop) :=
    TopologyByExample.point_sierpinski_almost
-- point-plus-sierpinski: at-least-four-points = false
example : ¬(4 ≤ Cardinal.mk (Unit ⊕ Prop)) :=
    TopologyByExample.SmallCardinalities.not_four (TopologyByExample.SmallCardinalities.sum_three Cardinal.mk_Prop)
-- point-plus-sierpinski: at-least-three-points = true
example : 3 ≤ Cardinal.mk (Unit ⊕ Prop) :=
    (TopologyByExample.SmallCardinalities.sum_three Cardinal.mk_Prop).ge
-- polish-biconnected-vl
noncomputable example (required_pos_vidnyanszky_2d_coanalytic_2d_induction : TopologyByExample.VidnyanszkyCoanalyticInduction) : TopologicalSpace (TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction) := inferInstance
-- polish-biconnected-vl: biconnected = true
example (required_pos_vidnyanszky_2d_coanalytic_2d_induction : TopologyByExample.VidnyanszkyCoanalyticInduction) : TopologyByExample.BiconnectedSpace (TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction) :=
    TopologyByExample.PolishBiconnectedVL.Space.biconnectedSpace required_pos_vidnyanszky_2d_coanalytic_2d_induction
-- polish-biconnected-vl: completely-metrizable = true
example (required_pos_vidnyanszky_2d_coanalytic_2d_induction : TopologyByExample.VidnyanszkyCoanalyticInduction) : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction) :=
    TopologyByExample.PolishBiconnectedVL.Space.isCompletelyMetrizableSpace required_pos_vidnyanszky_2d_coanalytic_2d_induction
-- polish-biconnected-vl: has-countable-dispersion-set = true
example (required_pos_vidnyanszky_2d_coanalytic_2d_induction : TopologyByExample.VidnyanszkyCoanalyticInduction) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction) :=
    TopologyByExample.PolishBiconnectedVL.Space.hasCountableDispersionSet required_pos_vidnyanszky_2d_coanalytic_2d_induction
-- polish-biconnected-vl: has-dispersion-point = false
example (required_pos_vidnyanszky_2d_coanalytic_2d_induction : TopologyByExample.VidnyanszkyCoanalyticInduction) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction)) :=
    TopologyByExample.PolishBiconnectedVL.Space.not_hasDispersionPoint required_pos_vidnyanszky_2d_coanalytic_2d_induction
-- polish-biconnected-vl: separable = true
example (required_pos_vidnyanszky_2d_coanalytic_2d_induction : TopologyByExample.VidnyanszkyCoanalyticInduction) : TopologicalSpace.SeparableSpace (TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction) :=
    TopologyByExample.PolishBiconnectedVL.Space.separableSpace required_pos_vidnyanszky_2d_coanalytic_2d_induction
-- Condition nonempty of polish-biconnected-vl
example (required_pos_vidnyanszky_2d_coanalytic_2d_induction : TopologyByExample.VidnyanszkyCoanalyticInduction) : Nonempty (TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction) :=
    TopologyByExample.PolishBiconnectedVL.Space.nonempty required_pos_vidnyanszky_2d_coanalytic_2d_induction
-- Condition nontrivial of polish-biconnected-vl
example (required_pos_vidnyanszky_2d_coanalytic_2d_induction : TopologyByExample.VidnyanszkyCoanalyticInduction) : Nontrivial (TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction) :=
    TopologyByExample.PolishBiconnectedVL.Space.nontrivial required_pos_vidnyanszky_2d_coanalytic_2d_induction
-- post-office-metric
noncomputable example : TopologicalSpace TopologyByExample.PostOfficeMetric := inferInstance
-- post-office-metric: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace TopologyByExample.PostOfficeMetric :=
    TopologyByExample.PostOfficeMetric.instAlmostDiscreteSpace
-- post-office-metric: cardinality-c = true
example : Cardinal.mk TopologyByExample.PostOfficeMetric = Cardinal.continuum :=
    Cardinal.mk_complex
-- post-office-metric: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.PostOfficeMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.PostOfficeMetric.exists_closed_discrete_continuum_le
-- post-office-metric: locally-countable = false
example : ¬(TopologyByExample.LocallyCountableSpace TopologyByExample.PostOfficeMetric) :=
    TopologyByExample.PostOfficeMetric.not_locallyCountable
-- post-office-metric: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.PostOfficeMetric :=
    inferInstance
-- post-office-metric: separable-compression = true
example : TopologyByExample.SeparableCompression TopologyByExample.PostOfficeMetric :=
    TopologyByExample.SeparableCompression.post
-- post-office-metric: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.PostOfficeMetric) :=
    TopologyByExample.PostOfficeMetric.not_weaklyLocallyCompactSpace
-- post-office-metric: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.PostOfficeMetric :=
    TopologyByExample.PostOfficeMetric.zeroDimensionalSpace
-- Condition nonempty of post-office-metric
example : Nonempty TopologyByExample.PostOfficeMetric :=
    inferInstance
-- projective-plane-star-plus-figure-eight
noncomputable example : TopologicalSpace (TopologyByExample.PointStar (TopologyByExample.RealProjectivePlane) ⊕ TopologyByExample.FigureEight) := inferInstance
-- projective-plane-star-plus-figure-eight: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace (TopologyByExample.PointStar (TopologyByExample.RealProjectivePlane) ⊕ TopologyByExample.FigureEight) :=
    TopologyByExample.PointStar.euler
-- Condition nonempty of projective-plane-star-plus-figure-eight
example : Nonempty (TopologyByExample.PointStar (TopologyByExample.RealProjectivePlane) ⊕ TopologyByExample.FigureEight) :=
    inferInstance
-- pseudo-arc
noncomputable example : TopologicalSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
-- pseudo-arc: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
    TopologyByExample.PseudoArcConstruction.not_biconnected
-- pseudo-arc: compact = true
example : CompactSpace TopologyByExample.PseudoArcConstruction.Space :=
    inferInstance
-- pseudo-arc: connected = true
example : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space :=
    inferInstance
-- pseudo-arc: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace TopologyByExample.PseudoArcConstruction.Space :=
    TopologyByExample.PolishSpaces.pseudoArc_dimAtMostOne
-- pseudo-arc: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.PseudoArcConstruction.Space :=
    TopologyByExample.EuclideanEmbeddable.planar
-- pseudo-arc: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) :=
    TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
-- pseudo-arc: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.PseudoArcConstruction.Space :=
    TopologyByExample.PolishSpaces.pseudoArc_fixedPointProperty
-- pseudo-arc: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) :=
    TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
-- pseudo-arc: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space :=
    TopologyByExample.PolishSpaces.pseudoArc_homogeneous
-- pseudo-arc: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
    TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
-- pseudo-arc: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
    inferInstance
-- pseudo-arc: second-countable = true
example : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space :=
    inferInstance
-- pseudo-arc: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space :=
    TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
-- Result pseudo-arc/arc-like: Small-fiber maps onto the interval
noncomputable example := @TopologyByExample.PseudoArcConstruction.arc_like_diameter
assert_standard_axioms TopologyByExample.PseudoArcConstruction.arc_like_diameter
-- Result pseudo-arc/chainable: Arbitrarily fine chain covers
noncomputable example := @TopologyByExample.PseudoArcConstruction.chainable
assert_standard_axioms TopologyByExample.PseudoArcConstruction.chainable
-- Result pseudo-arc/construction: Crooked plane-chain refinements
noncomputable example := @TopologyByExample.PseudoArcConstruction.ChartChain.exists_next
assert_standard_axioms TopologyByExample.PseudoArcConstruction.ChartChain.exists_next
-- Result pseudo-arc/hereditarily-indecomposable: Hereditary indecomposability
noncomputable example := @TopologyByExample.PseudoArcConstruction.hereditarily_indecomposable
assert_standard_axioms TopologyByExample.PseudoArcConstruction.hereditarily_indecomposable
-- Result pseudo-arc/not-pseudo-contractible: The pseudo-arc is not pseudo-contractible
noncomputable example := @TopologyByExample.PseudoArcConstruction.not_pseudoContractible
assert_standard_axioms TopologyByExample.PseudoArcConstruction.not_pseudoContractible
-- Result pseudo-arc/prescribed-endpoints: Prescribing two plane points
noncomputable example := @TopologyByExample.PseudoArcConstruction.exists_continuum_with_endpoints
assert_standard_axioms TopologyByExample.PseudoArcConstruction.exists_continuum_with_endpoints
-- Condition nonempty of pseudo-arc
example : Nonempty TopologyByExample.PseudoArcConstruction.Space :=
    inferInstance
-- Condition nontrivial of pseudo-arc
example : Nontrivial TopologyByExample.PseudoArcConstruction.Space :=
    inferInstance
-- punctured-tori
noncomputable example : TopologicalSpace TopologyByExample.PuncturedTori.Space := inferInstance
-- punctured-tori: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PuncturedTori.Space) :=
    TopologyByExample.PuncturedTori.infinite_orbits
-- punctured-tori: topological-manifold = true
example : TopologyByExample.LocalModels.Manifold false TopologyByExample.PuncturedTori.Space :=
    TopologyByExample.PuncturedTori.manifold
-- Result punctured-tori/connected: Connectedness of a finitely punctured torus
noncomputable example := @TopologyByExample.PuncturedTori.connected
assert_standard_axioms TopologyByExample.PuncturedTori.connected
-- Result punctured-tori/rectangles: Connected punctured neighbourhoods on the torus
noncomputable example := @TopologyByExample.PuncturedTori.torus_basis
assert_standard_axioms TopologyByExample.PuncturedTori.torus_basis
-- Result punctured-tori/distinguish: The punctured tori are pairwise nonhomeomorphic
noncomputable example := @TopologyByExample.PuncturedTori.distinguish
assert_standard_axioms TopologyByExample.PuncturedTori.distinguish
-- Result punctured-tori/preserves: Every homeomorphism preserves each summand
noncomputable example := @TopologyByExample.PuncturedTori.preserves
assert_standard_axioms TopologyByExample.PuncturedTori.preserves
-- Condition nonempty of punctured-tori
example : Nonempty TopologyByExample.PuncturedTori.Space :=
    TopologyByExample.PuncturedTori.nontrivial.to_nonempty
-- Condition nontrivial of punctured-tori
example : Nontrivial TopologyByExample.PuncturedTori.Space :=
    TopologyByExample.PuncturedTori.nontrivial
-- ray-extension-rudin-arc
noncomputable example : TopologicalSpace TopologyByExample.RayExtensionRudinArc := inferInstance
-- ray-extension-rudin-arc: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.RayExtensionRudinArc :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.coherentSpace
-- ray-extension-rudin-arc: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.RayExtensionRudinArc) :=
    TopologyByExample.RayExtensionRudinArc.not_completelyNormalSpace
-- ray-extension-rudin-arc: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.RayExtensionRudinArc), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.not_ccc
-- ray-extension-rudin-arc: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RayExtensionRudinArc) :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.not_countablyTightSpace
-- ray-extension-rudin-arc: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RayExtensionRudinArc) :=
    TopologyByExample.RayExtensionRudinArc.not_countablyMetacompactSpace
-- ray-extension-rudin-arc: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RayExtensionRudinArc) :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.not_hasCountableDispersionSet
-- ray-extension-rudin-arc: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.RayExtensionRudinArc :=
    TopologyByExample.RayExtensionRudinArc.locallyInjectivelyPathConnectedSpace
-- ray-extension-rudin-arc: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.RayExtensionRudinArc) :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.not_locallyCompactSpace
-- ray-extension-rudin-arc: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.RayExtensionRudinArc) :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.not_locallyRelativelyCompactSpace
-- ray-extension-rudin-arc: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.RayExtensionRudinArc) :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.not_isMeagre_univ
-- ray-extension-rudin-arc: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RayExtensionRudinArc) :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.not_semiregularSpace
-- ray-extension-rudin-arc: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.RayExtensionRudinArc :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.sigmaCompactSpace
-- ray-extension-rudin-arc: t0 = true
example : T0Space TopologyByExample.RayExtensionRudinArc :=
    TopologyByExample.RayExtensionRudinArc.t0Space
-- ray-extension-rudin-arc: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.RayExtensionRudinArc :=
    TopologyByExample.RayExtensionRudinArc.ultraconnectedSpace
-- ray-extension-rudin-arc: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.RayExtensionRudinArc :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.weaklyLocallyCompactSpace
-- Condition nonempty of ray-extension-rudin-arc
example : Nonempty TopologyByExample.RayExtensionRudinArc :=
    TopologyByExample.RayExtensionRudinArc.nonempty
-- Condition nontrivial of ray-extension-rudin-arc
example : Nontrivial TopologyByExample.RayExtensionRudinArc :=
    TopologyByExample.RayExtensionRudinArc.nontrivial
-- real-cofinite-fan
noncomputable example : TopologicalSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan := inferInstance
-- real-cofinite-fan: cardinality-c = true
example : Cardinal.mk TopologyByExample.CorePowerTransfers.RealCofiniteFan = Cardinal.continuum :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_cardinality_c
-- real-cofinite-fan: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_completelyNormal
-- real-cofinite-fan: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    TopologyByExample.CorePowerTransfers.RealCofiniteFan.countablyTightSpace
-- real-cofinite-fan: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_not_firstCountable
-- real-cofinite-fan: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    TopologyByExample.CorePowerTransfers.RealCofiniteFan.frechetUrysohnSpace
-- real-cofinite-fan: lindelof = false
example : ¬(LindelofSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_not_lindelof
-- real-cofinite-fan: paracompact = true
example : ParacompactSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_paracompact
-- real-cofinite-fan: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_not_perfectlyNormal
-- real-cofinite-fan: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_scattered
-- real-cofinite-fan: sequential = true
example : SequentialSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    TopologyByExample.CorePowerTransfers.RealCofiniteFan.sequentialSpace
-- real-cofinite-fan: t1 = true
example : T1Space TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_t1
-- real-cofinite-fan: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_not_weaklyLocallyCompact
-- real-cofinite-fan: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.CorePowerTransfers.RealCofiniteFan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LargeFans.cofinite_cellularity))
-- real-cofinite-fan: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.CorePowerTransfers.RealCofiniteFan, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LargeFans.cofinite_extent))
-- real-cofinite-fan: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
    mt TopologyByExample.Cardinals.weight_le_continuum_iff.mpr (not_le_of_gt (TopologyByExample.Cardinals.Standard.continuum_lt_dominatingReal.trans_le (TopologyByExample.Cardinals.Standard.LargeFans.cofinite_character.ge.trans (TopologyByExample.Cardinals.character_le_weight _))))
-- real-cofinite-fan: countable-pi-character = true
example : TopologyByExample.CountablePiCharacter TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.LargeFans.cofinite_piCharacter (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- real-cofinite-fan: gdelta-points = false
example : ¬(∀ x : TopologyByExample.CorePowerTransfers.RealCofiniteFan, IsGδ ({x} : Set TopologyByExample.CorePowerTransfers.RealCofiniteFan)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LargeFans.cofinite_pseudocharacter.ge)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- Condition nonempty of real-cofinite-fan
example : Nonempty TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    inferInstance
-- reals-cocountable-point
noncomputable example : TopologicalSpace TopologyByExample.RealsCocountablePoint := inferInstance
-- reals-cocountable-point: alpha-1 = true
example : TopologyByExample.Alpha.Space .one TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.Alpha.reals
-- reals-cocountable-point: baire = true
example : BaireSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.baireSpace
-- reals-cocountable-point: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_biconnected
-- reals-cocountable-point: cardinality-c = true
example : Cardinal.mk TopologyByExample.RealsCocountablePoint = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.option Cardinal.mk_real
-- reals-cocountable-point: closed-retracts = true
example : TopologyByExample.ClosedRetracts TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.closedRetracts
-- reals-cocountable-point: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.MediumCluster10.realsCocountablePoint_coherentSpace
-- reals-cocountable-point: countable-k-network = true
example : TopologyByExample.CountableKNetwork TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.countableKNetwork
-- reals-cocountable-point: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.CountablePiWeight.reals
-- reals-cocountable-point: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.MediumCluster10.realsCocountablePoint_countablyTightSpace
-- reals-cocountable-point: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_countablyParacompactSpace
-- reals-cocountable-point: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.fixedPointProperty
-- reals-cocountable-point: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.MediumCluster10.realsCocountablePoint_hasCountableDispersionSet
-- reals-cocountable-point: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.CutMore.cocountable
-- reals-cocountable-point: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_homogeneous
-- reals-cocountable-point: hyperconnected = false
example : ¬(PreirreducibleSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_preirreducibleSpace
-- reals-cocountable-point: k-omega-1-space = true
example : TopologyByExample.CompactTests.KOmega false TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.CompactTests.reals
-- reals-cocountable-point: k2-hausdorff = true
example : TopologyByExample.CompactTests.KTwoHausdorff TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.CompactTests.reals_k2h
-- reals-cocountable-point: kc-space = false
example : ¬(TopologyByExample.KCSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.EmbeddedDoubleLimits.reals
-- reals-cocountable-point: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.locallyConnectedSpace
-- reals-cocountable-point: locally-hausdorff = false
example : ¬(TopologyByExample.LocallyHausdorffSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.LocallyHausdorffSpace.reals
-- reals-cocountable-point: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.metacompactSpace
-- reals-cocountable-point: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_pathPreconnectedSpace
-- reals-cocountable-point: pseudoradial = true
example : TopologyByExample.RadialMore.Pseudo TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RadialMore.pseudo_reals
-- reals-cocountable-point: semi-hausdorff = false
example : ¬(TopologyByExample.SemiHausdorffSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_semiHausdorff
-- reals-cocountable-point: semilocally-simply-connected = true
example : TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.HomotopyMore.added
-- reals-cocountable-point: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_semiregularSpace
-- reals-cocountable-point: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.separableSpace
-- reals-cocountable-point: sequential = false
example : ¬(SequentialSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_sequentialSpace
-- reals-cocountable-point: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.sigmaCompactSpace
-- reals-cocountable-point: sigma-connected = true
example : TopologyByExample.RadialMore.SigmaConnected TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RadialMore.reals
-- reals-cocountable-point: sober = true
example : TopologyByExample.SoberSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.sober
-- reals-cocountable-point: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.stronglyConnectedSpace
-- reals-cocountable-point: t1 = true
example : T1Space TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.t1Space
-- reals-cocountable-point: t2 = false
example : ¬(T2Space TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_t2Space
-- reals-cocountable-point: toronto = false
example : ¬(TopologyByExample.TorontoSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_toronto
-- reals-cocountable-point: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_totallyPathDisconnectedSpace
-- reals-cocountable-point: unique-sequential-limits = true
example : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.SinglePointUnique.reals
-- reals-cocountable-point: weak-hausdorff = false
example : ¬(TopologyByExample.WeakHausdorffSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_weakHausdorff
-- reals-cocountable-point: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_weaklyLocallyCompactSpace
-- reals-cocountable-point: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.weightAtMostContinuum
-- reals-cocountable-point: gdelta-points = false
example : ¬(∀ x : TopologyByExample.RealsCocountablePoint, IsGδ ({x} : Set TopologyByExample.RealsCocountablePoint)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cocountablePoint_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- Result reals-cocountable-point/neighbourhoods-of-infinity-dense: Every neighbourhood of $\infty$ is dense
noncomputable example := @TopologyByExample.RealsCocountablePoint.dense_of_mem_nhds_infty
assert_standard_axioms TopologyByExample.RealsCocountablePoint.dense_of_mem_nhds_infty
-- Result reals-cocountable-point/no-sequence-converges-to-infinity: No sequence of reals converges to $\infty$
noncomputable example := @TopologyByExample.RealsCocountablePoint.not_tendsto_ofReal_infty
assert_standard_axioms TopologyByExample.RealsCocountablePoint.not_tendsto_ofReal_infty
-- Condition nonempty of reals-cocountable-point
example : Nonempty TopologyByExample.RealsCocountablePoint :=
    inferInstance
-- reals-continuum-power
noncomputable example : TopologicalSpace TopologyByExample.RealsContinuumPower := inferInstance
-- reals-continuum-power: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealsContinuumPower :=
    TopologyByExample.realsContinuumPower_admitsTopologicalGroupStructure
-- reals-continuum-power: baire = true
example : BaireSpace TopologyByExample.RealsContinuumPower :=
    TopologyByExample.RealsContinuumPower.baireSpace
-- reals-continuum-power: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.RealsContinuumPower = 2 ^ Cardinal.continuum :=
    TopologyByExample.RealsContinuumPower.cardinality
-- reals-continuum-power: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.RealsContinuumPower = Cardinal.continuum) :=
    TopologyByExample.RealsContinuumPower.not_cardinalityContinuum
-- reals-continuum-power: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.RealsContinuumPower, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.RealsContinuumPower.closedDiscreteContinuum
-- reals-continuum-power: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealsContinuumPower) :=
    TopologyByExample.HomeoGroups.realsContinuumPower_not_compactOpenHomeoGroup
-- reals-continuum-power: completely-regular = true
example : CompletelyRegularSpace TopologyByExample.RealsContinuumPower :=
    inferInstance
-- reals-continuum-power: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.RealsContinuumPower :=
    TopologyByExample.RealsContinuumPower.containsBetaNat
-- reals-continuum-power: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RealsContinuumPower) :=
    TopologyByExample.TailCleanupMainClosures.realsContinuumPower_not_countablyTightSpace
-- reals-continuum-power: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) :=
    TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
-- reals-continuum-power: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) :=
    TopologyByExample.RealsContinuumPower.not_firstCountableTopology
-- reals-continuum-power: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower :=
    inferInstance
-- reals-continuum-power: normal = false
example : ¬(NormalSpace TopologyByExample.RealsContinuumPower) :=
    TopologyByExample.RealsContinuumPower.not_normalSpace
-- reals-continuum-power: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower :=
    inferInstance
-- reals-continuum-power: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RealsContinuumPower) :=
    TopologyByExample.RealsContinuumPower.not_pseudocompactSpace
-- reals-continuum-power: pseudonormal = false
example : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.RealsContinuumPower) :=
    TopologyByExample.RealsContinuumPower.not_pseudonormal
-- reals-continuum-power: real-tvs-topology = true
example : TopologyByExample.RealVectorTopologySpace TopologyByExample.RealsContinuumPower :=
    TopologyByExample.vectorTopology
-- reals-continuum-power: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower :=
    TopologyByExample.RealsContinuumPower.separableSpace
-- reals-continuum-power: t2 = true
example : T2Space TopologyByExample.RealsContinuumPower :=
    inferInstance
-- reals-continuum-power: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) :=
    TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
-- reals-continuum-power: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.RealsContinuumPower, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.NatPower.extent_real))
-- reals-continuum-power: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.RealsContinuumPower) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.NatPower.piCharacter_real))
-- reals-continuum-power: gdelta-points = false
example : ¬(∀ x : TopologyByExample.RealsContinuumPower, IsGδ ({x} : Set TopologyByExample.RealsContinuumPower)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.NatPower.pseudocharacter_real)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- Condition nonempty of reals-continuum-power
example : Nonempty TopologyByExample.RealsContinuumPower :=
    inferInstance
-- Condition nontrivial of reals-continuum-power
example : Nontrivial TopologyByExample.RealsContinuumPower :=
    inferInstance
-- reciprocal-deletion-plus-interval
noncomputable example : TopologicalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval) := inferInstance
-- reciprocal-deletion-plus-interval: linearly-orderable = false
example : ¬(∃ o : LinearOrder (TopologyByExample.PolishLineGap.Space ⊕ unitInterval), @OrderTopology (TopologyByExample.PolishLineGap.Space ⊕ unitInterval) _ o.toPreorder) :=
    TopologyByExample.PolishLineGap.sumCompact_not_linearlyOrderable
-- rigid-non-coherent
noncomputable example : TopologicalSpace TopologyByExample.RigidNonCoherent := inferInstance
-- rigid-non-coherent: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.RigidNonCoherent) :=
    TopologyByExample.RigidNonCoherent.not_coherentSpace
-- rigid-non-coherent: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidNonCoherent :=
    inferInstance
-- rigid-non-coherent: t0 = true
example : T0Space TopologyByExample.RigidNonCoherent :=
    inferInstance
-- Condition nonempty of rigid-non-coherent
example : Nonempty TopologyByExample.RigidNonCoherent :=
    TopologyByExample.RigidNonCoherent.instNonempty
-- Condition nontrivial of rigid-non-coherent
example : Nontrivial TopologyByExample.RigidNonCoherent :=
    TopologyByExample.RigidNonCoherent.instNontrivial
-- rigid-rationals
noncomputable example : TopologicalSpace TopologyByExample.RigidRationals.Space := inferInstance
-- rigid-rationals: cozero-complemented = false
example : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.RigidRationals.Space) :=
    TopologyByExample.RigidRationals.not_cozero
-- rigid-rationals: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidRationals.Space :=
    TopologyByExample.RigidRationals.rigid
-- Condition nonempty of rigid-rationals
example : Nonempty TopologyByExample.RigidRationals.Space :=
    inferInstance
-- scattered-plane-line-quotient
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.CHScattered.Single required_pos_ch) := inferInstance
-- scattered-plane-line-quotient: first-countable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(FirstCountableTopology (TopologyByExample.CHScattered.Single required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.CHScatteredClosures.single_not_firstCountableTopology required_pos_ch
-- scattered-plane-line-quotient: perfectly-normal = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.CHScattered.Single required_pos_ch) :=
    inferInstance
-- scattered-plane-line-quotient: scattered = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace (TopologyByExample.CHScattered.Single required_pos_ch) :=
    inferInstance
-- scattered-plane-line-quotient: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.CHScattered.Single required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.CHScatteredClosures.single_separableSpace required_pos_ch
-- scattered-plane-line-quotient: sequential = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SequentialSpace (TopologyByExample.CHScattered.Single required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.CHScatteredClosures.single_sequentialSpace required_pos_ch
-- scattered-plane-line-quotient: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.CHScattered.Single required_pos_ch) :=
    inferInstance
-- scattered-plane-line-quotient: totally-separated = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TotallySeparatedSpace (TopologyByExample.CHScattered.Single required_pos_ch) :=
    inferInstance
-- scattered-plane-line-quotient: zero-dimensional = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.CHScattered.Single required_pos_ch)) :=
    TopologyByExample.CHScattered.Single.not_zeroDimensionalSpace required_pos_ch
-- Condition nonempty of scattered-plane-line-quotient
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.CHScattered.Single required_pos_ch) :=
    inferInstance
-- Condition nontrivial of scattered-plane-line-quotient
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.CHScattered.Single required_pos_ch) :=
    inferInstance
-- scott-arens-square
noncomputable example : TopologicalSpace TopologyByExample.ScottArensSquare := inferInstance
-- scott-arens-square: countable = true
example : Countable TopologyByExample.ScottArensSquare :=
    inferInstance
-- scott-arens-square: functionally-hausdorff = false
example : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ScottArensSquare) :=
    TopologyByExample.ScottArensSquare.not_functionallyHausdorffSpace
-- scott-arens-square: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ScottArensSquare) :=
    TopologyByExample.ScottArensSquare.not_hasIsolatedPoint
-- scott-arens-square: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ScottArensSquare) :=
    TopologyByExample.ScottArensSquare.not_pseudocompactSpace
-- scott-arens-square: second-countable = true
example : SecondCountableTopology TopologyByExample.ScottArensSquare :=
    inferInstance
-- scott-arens-square: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.ScottArensSquare :=
    TopologyByExample.ScottArensSquare.instSemiregularSpace
-- scott-arens-square: totally-disconnected = true
example : TotallyDisconnectedSpace TopologyByExample.ScottArensSquare :=
    inferInstance
-- scott-arens-square: urysohn = true
example : T25Space TopologyByExample.ScottArensSquare :=
    TopologyByExample.ScottArensSquare.instT25Space
-- Result scott-arens-square/corners-identified: Continuous real functions take the same value at the two corners
noncomputable example := @TopologyByExample.ScottArensSquare.eq_of_continuous
assert_standard_axioms TopologyByExample.ScottArensSquare.eq_of_continuous
-- Condition nonempty of scott-arens-square
example : Nonempty TopologyByExample.ScottArensSquare :=
    ⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ScottArensSquare.isArensSet.left_mem⟩⟩
-- sierpinski-circle
noncomputable example : TopologicalSpace TopologyByExample.SierpinskiCircle := inferInstance
-- sierpinski-circle: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.SierpinskiCircle :=
    TopologyByExample.SierpinskiCircle.injectivelyPathConnectedSpace
-- sierpinski-circle: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.SierpinskiCircle :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sierpinskiCircle_coherentSpace
-- sierpinski-circle: compact = true
example : CompactSpace TopologyByExample.SierpinskiCircle :=
    TopologyByExample.SierpinskiCircle.compactSpace
-- sierpinski-circle: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.SierpinskiCircle :=
    TopologyByExample.SierpinskiCircle.completelyNormalSpace
-- sierpinski-circle: has-closed-point = true
example : TopologyByExample.HasClosedPoint TopologyByExample.SierpinskiCircle :=
    TopologyByExample.SierpinskiCircle.hasClosedPoint
-- sierpinski-circle: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.SierpinskiCircle :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sierpinskiCircle_hasCountableDispersionSet
-- sierpinski-circle: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.SierpinskiCircle) :=
    TopologyByExample.SierpinskiCircle.not_locallyInjectivelyPathConnectedSpace
-- sierpinski-circle: locally-compact = true
example : LocallyCompactSpace TopologyByExample.SierpinskiCircle :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sierpinskiCircle_locallyCompactSpace
-- sierpinski-circle: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.SierpinskiCircle :=
    TopologyByExample.SierpinskiCircle.locallyPathConnectedSpace
-- sierpinski-circle: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.SierpinskiCircle) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sierpinskiCircle_secondCategory
-- sierpinski-circle: second-countable = true
example : SecondCountableTopology TopologyByExample.SierpinskiCircle :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sierpinskiCircle_secondCountable
-- sierpinski-circle: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.SierpinskiCircle) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sierpinskiCircle_not_semiregularSpace
-- sierpinski-circle: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.SierpinskiCircle) :=
    TopologyByExample.SierpinskiCircle.not_stronglyConnectedSpace
-- sierpinski-circle: t0 = true
example : T0Space TopologyByExample.SierpinskiCircle :=
    TopologyByExample.SierpinskiCircle.t0Space
-- sierpinski-circle: t1 = false
example : ¬(T1Space TopologyByExample.SierpinskiCircle) :=
    TopologyByExample.SierpinskiCircle.not_t1Space
-- Condition nonempty of sierpinski-circle
example : Nonempty TopologyByExample.SierpinskiCircle :=
    TopologyByExample.SierpinskiCircle.nonempty
-- Condition nontrivial of sierpinski-circle
example : Nontrivial TopologyByExample.SierpinskiCircle :=
    TopologyByExample.SierpinskiCircle.nontrivial
-- sierpinski-levels
noncomputable example : TopologicalSpace TopologyByExample.SierpinskiLevels.Space := inferInstance
-- sierpinski-levels: para-lindelof = false
example : ¬(TopologyByExample.ParaLindelofSpace TopologyByExample.SierpinskiLevels.Space) :=
    TopologyByExample.SierpinskiLevels.not_paraLindelof
-- sierpinski-levels: sigma-locally-finite-base = true
example : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.SierpinskiLevels.Space :=
    inferInstance
-- Condition nonempty of sierpinski-levels
example : Nonempty TopologyByExample.SierpinskiLevels.Space :=
    inferInstance
-- Condition nontrivial of sierpinski-levels
example : Nontrivial TopologyByExample.SierpinskiLevels.Space :=
    inferInstance
-- stone-cech-naturals
noncomputable example : TopologicalSpace (Ultrafilter ℕ) := inferInstance
-- stone-cech-naturals: cardinality-2-to-c = true
example : Cardinal.mk (Ultrafilter ℕ) = 2 ^ Cardinal.continuum :=
    TopologyByExample.UltrafilterCardinalities.stoneCech
-- stone-cech-naturals: cardinality-c = false
example : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) :=
    TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
-- stone-cech-naturals: cardinality-less-than-c = false
example : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) :=
    TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
-- stone-cech-naturals: compact = true
example : CompactSpace (Ultrafilter ℕ) :=
    inferInstance
-- stone-cech-naturals: completely-normal = false
example : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) :=
    TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
-- stone-cech-naturals: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Ultrafilter ℕ)) :=
    TopologyByExample.StoneCechNotCDH.not_countableDenseHomogeneousSpace_ultrafilter
-- stone-cech-naturals: countable-homeomorphism-group = false
example : ¬(TopologyByExample.CountableHomeomorphismGroup (Ultrafilter ℕ)) :=
    TopologyByExample.StoneCechNaturals.uncountable_homeo
-- stone-cech-naturals: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight (Ultrafilter ℕ) :=
    TopologyByExample.CountablePiWeight.stone
-- stone-cech-naturals: extremally-disconnected = true
example : ExtremallyDisconnected (Ultrafilter ℕ) :=
    TopologyByExample.StoneCechNaturals.extremallyDisconnected
-- stone-cech-naturals: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace (Ultrafilter ℕ)) :=
    TopologyByExample.StoneCechNaturals.infinite_orbits
-- stone-cech-naturals: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint (Ultrafilter ℕ) :=
    TopologyByExample.IsolatedMore.stone
-- stone-cech-naturals: hereditarily-realcompact = false
example : ¬(TopologyByExample.HereditarilyRealcompactSpace (Ultrafilter ℕ)) :=
    TopologyByExample.NovakSpace.not_hereditaryRealcompact_ultrafilters
-- stone-cech-naturals: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Ultrafilter ℕ)) :=
    TopologyByExample.HomeoGroups.stoneCechNaturals_not_homeomorphismFixedPointProperty
-- stone-cech-naturals: rothberger = false
example : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence (Ultrafilter ℕ)) :=
    TopologyByExample.StoneCechNaturals.not_rothberger
-- stone-cech-naturals: scattered = false
example : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) :=
    TopologyByExample.StoneCechNaturals.not_scatteredSpace
-- stone-cech-naturals: separable = true
example : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) :=
    TopologyByExample.StoneCechNaturals.separableSpace
-- stone-cech-naturals: sequentially-compact = false
example : ¬(SeqCompactSpace (Ultrafilter ℕ)) :=
    TopologyByExample.StoneCechNaturals.not_seqCompactSpace
-- stone-cech-naturals: t2 = true
example : T2Space (Ultrafilter ℕ) :=
    inferInstance
-- stone-cech-naturals: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup (Ultrafilter ℕ)) :=
    TopologyByExample.StoneCechNaturals.not_torsion
-- stone-cech-naturals: countable-spread = false
example : ¬(TopologyByExample.CountableSpread (Ultrafilter ℕ)) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.beta_nat_spread))
-- stone-cech-naturals: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.beta_nat_tightness))
-- Result stone-cech-naturals/universal-property: Every map from $\mathbb{N}$ to a compact Hausdorff space extends uniquely
noncomputable example := @TopologyByExample.StoneCechNaturals.existsUnique_continuous_comp_pure_eq
assert_standard_axioms TopologyByExample.StoneCechNaturals.existsUnique_continuous_comp_pure_eq
-- Result stone-cech-naturals/discrete-subspace-continuum: A discrete subspace of cardinality $\mathfrak{c}$
noncomputable example := @TopologyByExample.StoneCechNaturals.exists_discreteTopology_continuum_le_mk
assert_standard_axioms TopologyByExample.StoneCechNaturals.exists_discreteTopology_continuum_le_mk
-- Result stone-cech-naturals/homeomorphisms: Extending permutations
noncomputable example := @TopologyByExample.StoneCechNaturals.bijective_extend
assert_standard_axioms TopologyByExample.StoneCechNaturals.bijective_extend
-- Result stone-cech-naturals/homeomorphism-count: Number of homeomorphisms
noncomputable example := @TopologyByExample.StoneCechNaturals.homeo_card
assert_standard_axioms TopologyByExample.StoneCechNaturals.homeo_card
-- Result stone-cech-naturals/cardinality: Cardinality
noncomputable example := @TopologyByExample.UltrafilterCardinalities.stoneCech
assert_standard_axioms TopologyByExample.UltrafilterCardinalities.stoneCech
-- Result stone-cech-naturals/not-l-equivalent-convergent-sequence: Not $l$-equivalent to a compactum with a convergent sequence
noncomputable example := @TopologyByExample.CpLinear.not_lEquivalent_betaNat
assert_standard_axioms TopologyByExample.CpLinear.not_lEquivalent_betaNat
-- Condition nonempty of stone-cech-naturals
example : Nonempty (Ultrafilter ℕ) :=
    inferInstance
-- swingle-power-local
noncomputable example : TopologicalSpace TopologyByExample.SwinglePowerLocal := inferInstance
-- swingle-power-local: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.SwinglePowerLocal :=
    TopologyByExample.SwinglePowerLocal.biconnectedSpace
-- swingle-power-local: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.SwinglePowerLocal ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.cardinalityAtMostTwoToContinuum
-- swingle-power-local: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.SwinglePowerLocal = Cardinal.continuum) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.not_cardinalityContinuum
-- swingle-power-local: countable-chain-condition = true
example : ∀ S : Set (Set TopologyByExample.SwinglePowerLocal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.countableChainCondition
-- swingle-power-local: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.SwinglePowerLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.not_countablyTightSpace
-- swingle-power-local: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SwinglePowerLocal) :=
    TopologyByExample.SwinglePowerLocal.not_countablyMetacompactSpace
-- swingle-power-local: functionally-hausdorff = true
example : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SwinglePowerLocal :=
    TopologyByExample.SwinglePowerLocal.functionallyHausdorffSpace
-- swingle-power-local: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SwinglePowerLocal) :=
    TopologyByExample.SwinglePowerLocal.not_hasDispersionPoint
-- swingle-power-local: lindelof = false
example : ¬(LindelofSpace TopologyByExample.SwinglePowerLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.not_lindelofSpace
-- swingle-power-local: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SwinglePowerLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.not_pseudocompactSpace
-- swingle-power-local: regular = false
example : ¬(RegularSpace TopologyByExample.SwinglePowerLocal) :=
    TopologyByExample.SwinglePowerLocal.not_regularSpace
-- swingle-power-local: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.SwinglePowerLocal)) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.not_secondCategory
-- swingle-power-local: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.SwinglePowerLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.not_semiregularSpace
-- swingle-power-local: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.SwinglePowerLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.not_sequentiallyDiscreteSpace
-- Condition nonempty of swingle-power-local
example : Nonempty TopologyByExample.SwinglePowerLocal :=
    TopologyByExample.SwinglePowerLocal.nonempty
-- Condition nontrivial of swingle-power-local
example : Nontrivial TopologyByExample.SwinglePowerLocal :=
    TopologyByExample.SwinglePowerLocal.nontrivial
-- three-sphere-stick
noncomputable example : TopologicalSpace TopologyByExample.ThreeSphereStick := inferInstance
-- three-sphere-stick: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.ThreeSphereStick) :=
    TopologyByExample.threeSphereStick_not_aspherical
-- three-sphere-stick: compact = true
example : CompactSpace TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_compactSpace
-- three-sphere-stick: connected = true
example : PreconnectedSpace TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_preconnectedSpace
-- three-sphere-stick: contractible = false
example : ¬(ContractibleSpace TopologyByExample.ThreeSphereStick) :=
    TopologyByExample.threeSphereStick_not_contractible
-- three-sphere-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_cwComplexSpace
-- three-sphere-stick: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ThreeSphereStick) :=
    TopologyByExample.threeSphereStick_not_dimAtMostOne
-- three-sphere-stick: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_eulerCharacteristicZero
-- three-sphere-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_finitelyManyOrbits
-- three-sphere-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ThreeSphereStick) :=
    TopologyByExample.threeSphereStick_not_fixedPointProperty
-- three-sphere-stick: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_admitsHSpaceStructure
-- three-sphere-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_homeomorphismFixedPointProperty
-- three-sphere-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ThreeSphereStick) :=
    TopologyByExample.threeSphereStick_not_homogeneous
-- three-sphere-stick: simply-connected = true
example : SimplyConnectedSpace TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_simplyConnected
-- three-sphere-stick: subsingleton = false
example : ¬(Subsingleton TopologyByExample.ThreeSphereStick) :=
    TopologyByExample.threeSphereStick_not_subsingleton
-- three-sphere-stick: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_torsionFreeHomology
-- Condition nonempty of three-sphere-stick
example : Nonempty TopologyByExample.ThreeSphereStick :=
    inferInstance
-- topologists-sine-curve
noncomputable example : TopologicalSpace TopologyByExample.TopologistsSineCurve := inferInstance
-- topologists-sine-curve: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.TopologistsSineCurve.isCompletelyMetrizableSpace
-- topologists-sine-curve: connected = true
example : PreconnectedSpace TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.TopologistsSineCurve.preconnectedSpace
-- topologists-sine-curve: cut-point-space = false
example : ¬(TopologyByExample.CutPointSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.CutMore.sineOrigin
-- topologists-sine-curve: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.EuclideanEmbeddable.planar
-- topologists-sine-curve: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.sineCurve_not_embeddableInRealLine
-- topologists-sine-curve: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.HomeoGroups.SineOrbits.sine_finitelyManyOrbits
-- topologists-sine-curve: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.PolishSpaces.sineCurve_fixedPointProperty
-- topologists-sine-curve: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.PolishSpaces.sineCurve_hasCountableDispersionSet
-- topologists-sine-curve: has-cut-point = true
example : TopologyByExample.HasCutPoint TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.CutMore.sine
-- topologists-sine-curve: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.sineCurve_not_homogeneous
-- topologists-sine-curve: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.TopologistsSineCurve.not_locallyConnectedSpace
-- topologists-sine-curve: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.TopologistsSineCurve.not_pathPreconnectedSpace
-- topologists-sine-curve: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.sineCurve_not_rigid
-- topologists-sine-curve: semilocally-simply-connected = true
example : TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.HomotopyMore.sine
-- topologists-sine-curve: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.TopologistsSineCurve.sigmaCompactSpace
-- topologists-sine-curve: sigma-connected = true
example : TopologyByExample.RadialMore.SigmaConnected TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.RadialMore.sine
-- topologists-sine-curve: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.TopologistsSineCurve.not_totallyPathDisconnectedSpace
-- topologists-sine-curve: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.TopologistsSineCurve.not_weaklyLocallyCompactSpace
-- Result topologists-sine-curve/path-components: The path components are the graph and the origin
noncomputable example := @TopologyByExample.TopologistsSineCurve.joined_iff
assert_standard_axioms TopologyByExample.TopologistsSineCurve.joined_iff
-- Result topologists-sine-curve/closure: The closure of the sine curve is the closed sine curve
noncomputable example := @TopologyByExample.SineCurves.closure_sineCurve
assert_standard_axioms TopologyByExample.SineCurves.closure_sineCurve
-- Condition nonempty of topologists-sine-curve
example : Nonempty TopologyByExample.TopologistsSineCurve :=
    inferInstance
-- twin-ultrafilter-limits
noncomputable example : TopologicalSpace TopologyByExample.TwinUltrafilterLimits.Space := inferInstance
-- twin-ultrafilter-limits: connected-quasicomponents = false
example : ¬(TopologyByExample.ConnectedQuasicomponents TopologyByExample.TwinUltrafilterLimits.Space) :=
    TopologyByExample.TwinUltrafilterLimits.not_connectedQuasicomponents
-- twin-ultrafilter-limits: door = true
example : TopologyByExample.DoorSpace TopologyByExample.TwinUltrafilterLimits.Space :=
    TopologyByExample.TwinUltrafilterLimits.door
-- twin-ultrafilter-limits: t1 = true
example : T1Space TopologyByExample.TwinUltrafilterLimits.Space :=
    inferInstance
-- Condition nonempty of twin-ultrafilter-limits
example : Nonempty TopologyByExample.TwinUltrafilterLimits.Space :=
    inferInstance
-- Condition nontrivial of twin-ultrafilter-limits
example : Nontrivial TopologyByExample.TwinUltrafilterLimits.Space :=
    inferInstance
-- two-pole-antipodal-sign-triples
noncomputable example : TopologicalSpace (TopologyByExample.TwoPoleExtension TopologyByExample.SignTriples.Space) := inferInstance
-- Condition nonempty of two-pole-antipodal-sign-triples
example : Nonempty (TopologyByExample.TwoPoleExtension TopologyByExample.SignTriples.Space) :=
    inferInstance
-- Condition nontrivial of two-pole-antipodal-sign-triples
example : Nontrivial (TopologyByExample.TwoPoleExtension TopologyByExample.SignTriples.Space) :=
    inferInstance
-- ultrafilter-corkscrew-tree-unit
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCorkscrewTreeUnit := inferInstance
-- ultrafilter-corkscrew-tree-unit: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    TopologyByExample.UltrafilterCorkscrewTreeUnit.biconnectedSpace
-- ultrafilter-corkscrew-tree-unit: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeUnit ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CorkscrewMillerMainClosures.unitTree_card_le_two_to_c
-- Case 1 of ultrafilter-corkscrew-tree-unit/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeUnit = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.CorkscrewMillerMainClosures.unitTree_card
-- Case 2 of ultrafilter-corkscrew-tree-unit/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeUnit = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.CorkscrewMillerMainClosures.unitTree_card
-- Case 1 of ultrafilter-corkscrew-tree-unit/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeUnit < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.CorkscrewMillerMainClosures.unitTree_card
-- Case 2 of ultrafilter-corkscrew-tree-unit/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeUnit < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.CorkscrewMillerMainClosures.unitTree_card
-- ultrafilter-corkscrew-tree-unit: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.UltrafilterCorkscrewTreeUnit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctUnit_not_ccc
-- ultrafilter-corkscrew-tree-unit: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCorkscrewTreeUnit) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctUnit_not_countablyTightSpace
-- ultrafilter-corkscrew-tree-unit: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    TopologyByExample.UltrafilterCorkscrewTreeUnit.countablyMetacompactSpace
-- ultrafilter-corkscrew-tree-unit: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.UltrafilterCorkscrewTreeUnit) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctUnit_not_countablyParacompactSpace
-- ultrafilter-corkscrew-tree-unit: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    TopologyByExample.CorkscrewMillerMainClosures.uctUnit_hasCountableDispersionSet
-- ultrafilter-corkscrew-tree-unit: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCorkscrewTreeUnit) :=
    TopologyByExample.UltrafilterCorkscrewTreeUnit.not_hasDispersionPoint
-- ultrafilter-corkscrew-tree-unit: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    TopologyByExample.UltrafilterCorkscrewTree.homeomorphismFixedPointProperty
-- ultrafilter-corkscrew-tree-unit: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeUnit) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctUnit_not_metacompactSpace
-- ultrafilter-corkscrew-tree-unit: regular = true
example : RegularSpace TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    TopologyByExample.UltrafilterCorkscrewTreeUnit.regularSpace
-- ultrafilter-corkscrew-tree-unit: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCorkscrewTreeUnit)) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctUnit_not_secondCategory
-- ultrafilter-corkscrew-tree-unit: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.UltrafilterCorkscrewTreeUnit) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctUnit_not_sequentiallyDiscreteSpace
-- ultrafilter-corkscrew-tree-unit: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    TopologyByExample.UltrafilterCorkscrewTreeUnit.stronglyConnectedSpace
-- ultrafilter-corkscrew-tree-unit: subsingleton = false
example : ¬(Subsingleton TopologyByExample.UltrafilterCorkscrewTreeUnit) :=
    TopologyByExample.UltrafilterCorkscrewTreeUnit.not_subsingleton
-- ultrafilter-corkscrew-tree-unit: t1 = true
example : T1Space TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    TopologyByExample.UltrafilterCorkscrewTreeUnit.t1Space
-- Condition nonempty of ultrafilter-corkscrew-tree-unit
example : Nonempty TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    inferInstance
-- Condition nontrivial of ultrafilter-corkscrew-tree-unit
example : Nontrivial TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    inferInstance
-- wedge-two-acyclic-icosahedral-complexes
noncomputable example : TopologicalSpace TopologyByExample.WedgeTwoIcosahedral.Space := inferInstance
-- wedge-two-acyclic-icosahedral-complexes: acyclic = true
example : TopologyByExample.AcyclicSpace TopologyByExample.WedgeTwoIcosahedral.Space :=
    TopologyByExample.WedgeTwoIcosahedral.acyclic
-- wedge-two-acyclic-icosahedral-complexes: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.WedgeTwoIcosahedral.Space) :=
    TopologyByExample.WedgeTwoIcosahedral.not_finiteFundamentalGroup
-- weighted-integer-group
noncomputable example : TopologicalSpace TopologyByExample.WeightedIntegerGroup.Space := inferInstance
-- weighted-integer-group: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.WeightedIntegerGroup.Space :=
    TopologyByExample.WeightedIntegerGroup.group
-- weighted-integer-group: connected-quasicomponents = false
example : ¬(TopologyByExample.ConnectedQuasicomponents TopologyByExample.WeightedIntegerGroup.Space) :=
    TopologyByExample.WeightedIntegerGroup.not_connectedQuasicomponents
-- weighted-integer-group: totally-disconnected = true
example : TotallyDisconnectedSpace TopologyByExample.WeightedIntegerGroup.Space :=
    TopologyByExample.WeightedIntegerGroup.disconnected
-- Result weighted-integer-group/heights: Clopen sets determine clopen sets of heights
noncomputable example := @TopologyByExample.WeightedIntegerGroup.large_clopen
assert_standard_axioms TopologyByExample.WeightedIntegerGroup.large_clopen
-- Result weighted-integer-group/integers: The integer subgroup lies in one quasicomponent
noncomputable example := @TopologyByExample.WeightedIntegerGroup.integer_agree
assert_standard_axioms TopologyByExample.WeightedIntegerGroup.integer_agree
-- Condition nonempty of weighted-integer-group
example : Nonempty TopologyByExample.WeightedIntegerGroup.Space :=
    inferInstance
-- Condition nontrivial of weighted-integer-group
example : Nontrivial TopologyByExample.WeightedIntegerGroup.Space :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces08
