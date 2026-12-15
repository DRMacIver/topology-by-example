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
public import TopologyByExample.Spaces.ArensPlane
public import TopologyByExample.Spaces.ArensSquare
public import TopologyByExample.Spaces.BaireSpace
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
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteNat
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
public import TopologyByExample.Spaces.DoubledDiscreteReals
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.CompactOpen
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedLongPlank
public import TopologyByExample.Spaces.HewittStarIndiscreteTail
public import TopologyByExample.Spaces.HighDimDispersionPartition
public import TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Spaces.IncidenceBases
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.KhalimskyFan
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
public import TopologyByExample.Spaces.PolishBiconnectedVL
public import TopologyByExample.Spaces.PolishLineGap
public import TopologyByExample.Spaces.PolishLineGapCompact
public import TopologyByExample.Spaces.PostOfficeMetric
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.PseudoArcNotPseudoContractible
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RayExtensionRudinArc
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidTreeExtensions
public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Spaces.ScottArensBernsteinSpace
public import TopologyByExample.Spaces.ScottArensSquare
public import TopologyByExample.Spaces.SierpinskiCircle
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SmallFedorchuk
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.SwingleProfiles
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.UltrafilterCorkscrewTreeSpaces
public import TopologyByExample.Spaces.UnitInterval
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
public import TopologyByExample.Theorems.CorkscrewMillerMainClosures
public import TopologyByExample.Theorems.CorkscrewTreeHomeoFixed
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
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
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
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
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealCardinalities
public import TopologyByExample.Theorems.RealLineBiconnectedObstruction
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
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

namespace TopologyByExample.Generated.ContentCheck.Spaces08

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- arens-square
noncomputable example : TopologicalSpace TopologyByExample.ArensSquare := inferInstance
-- arens-square: countable = true
public theorem cert40af9065146a7d82 : Countable TopologyByExample.ArensSquare :=
    inferInstance
-- arens-square: has-isolated-point = false
public theorem certd44c1244ea57bb09 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ArensSquare) :=
    TopologyByExample.ArensSquare.not_hasIsolatedPoint
-- arens-square: pseudocompact = false
public theorem certef006769ef29d9fc : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ArensSquare) :=
    TopologyByExample.ArensSquare.not_pseudocompactSpace
-- arens-square: second-countable = true
public theorem cert516ff5b0a45731fa : SecondCountableTopology TopologyByExample.ArensSquare :=
    inferInstance
-- arens-square: semiregular = true
public theorem cert4a51268046aad8a5 : TopologyByExample.SemiregularSpace TopologyByExample.ArensSquare :=
    TopologyByExample.ArensSquare.instSemiregularSpace
-- arens-square: t2 = true
public theorem cert3bd114ad9dff7b71 : T2Space TopologyByExample.ArensSquare :=
    inferInstance
-- arens-square: totally-disconnected = true
public theorem certb5dec8ecfae85173 : TotallyDisconnectedSpace TopologyByExample.ArensSquare :=
    inferInstance
-- arens-square: urysohn = false
public theorem cert665a3cf0162b6e73 : ¬(T25Space TopologyByExample.ArensSquare) :=
    TopologyByExample.ArensSquare.not_t25Space
-- Result arens-square/closures-meet: Two rational points whose neighbourhoods have meeting closures
noncomputable example := @TopologyByExample.ArensSquare.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.ArensSquare.closure_inter_closure_nonempty
-- Result arens-square/corners-identified: Continuous real functions take the same value at the two corners
noncomputable example := @TopologyByExample.ArensSquare.eq_of_continuous
assert_standard_axioms TopologyByExample.ArensSquare.eq_of_continuous
-- Condition nonempty of arens-square
public theorem certb4967f05e5632f9f : Nonempty TopologyByExample.ArensSquare :=
    ⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ArensSquare.isArensSet.left_mem⟩⟩
-- attached-dispersion-cantor-chain
noncomputable example : TopologicalSpace TopologyByExample.AttachedDispersionCantorChain := inferInstance
-- attached-dispersion-cantor-chain: cardinality-c = true
public theorem certbe83cc7c059a71f0 : Cardinal.mk TopologyByExample.AttachedDispersionCantorChain = Cardinal.continuum :=
    TopologyByExample.DispersionCardinality.attachedCantor_card
-- attached-dispersion-cantor-chain: coherent = false
public theorem cert6ead4fa96b56365c : ¬(TopologyByExample.CoherentSpace TopologyByExample.AttachedDispersionCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.not_coherentSpace
-- attached-dispersion-cantor-chain: compact = false
public theorem cert836073e9138d9c87 : ¬(CompactSpace TopologyByExample.AttachedDispersionCantorChain) :=
    TopologyByExample.AttachedDispersionCantorChain.not_compactSpace
-- attached-dispersion-cantor-chain: first-countable = false
public theorem cert258b02ab41d459a8 : ¬(FirstCountableTopology TopologyByExample.AttachedDispersionCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.not_firstCountableTopology
-- attached-dispersion-cantor-chain: frechet-urysohn = true
public theorem cert8e694bda1d632a04 : FrechetUrysohnSpace TopologyByExample.AttachedDispersionCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.frechetUrysohnSpace
-- attached-dispersion-cantor-chain: has-dispersion-point = true
public theorem cert13eafe36939b9915 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedDispersionCantorChain :=
    TopologyByExample.AttachedDispersionCantorChain.hasDispersionPoint
-- attached-dispersion-cantor-chain: limit-point-compact = false
public theorem cert8befbce72aeedb4a : ¬(∀ s : Set TopologyByExample.AttachedDispersionCantorChain, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.not_limitPointCompact
-- attached-dispersion-cantor-chain: locally-compact = true
public theorem cert7bba4357c73084f1 : LocallyCompactSpace TopologyByExample.AttachedDispersionCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.locallyCompactSpace
-- attached-dispersion-cantor-chain: locally-connected = false
public theorem certb3c2ad2b09145295 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionCantorChain) :=
    TopologyByExample.AttachedDispersionCantorChain.not_locallyConnectedSpace
-- attached-dispersion-cantor-chain: locally-relatively-compact = true
public theorem certe4423afd9664207c : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.AttachedDispersionCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.locallyRelativelyCompactSpace
-- attached-dispersion-cantor-chain: paracompact = true
public theorem cert8eacbb1eb0cd47e7 : ParacompactSpace TopologyByExample.AttachedDispersionCantorChain :=
    TopologyByExample.AttachedDispersionCantorChain.paracompactSpace
-- attached-dispersion-cantor-chain: path-connected = false
public theorem cert5260b366b6a8f21f : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionCantorChain) :=
    TopologyByExample.AttachedDispersionCantorChain.not_pathPreconnectedSpace
-- attached-dispersion-cantor-chain: second-category = true
public theorem cert57fb88d7904dd724 : ¬ IsMeagre (Set.univ : Set TopologyByExample.AttachedDispersionCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.secondCategory
-- attached-dispersion-cantor-chain: semiregular = false
public theorem cert0823e2d7fad27e6b : ¬(TopologyByExample.SemiregularSpace TopologyByExample.AttachedDispersionCantorChain) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.not_semiregularSpace
-- attached-dispersion-cantor-chain: separable = true
public theorem certd248b2a8db4847e1 : TopologicalSpace.SeparableSpace TopologyByExample.AttachedDispersionCantorChain :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.AttachedDispersionCantorChain.separableSpace
-- attached-dispersion-cantor-chain: strongly-connected = true
public theorem cert69844f8c1654adc3 : TopologyByExample.StronglyConnectedSpace TopologyByExample.AttachedDispersionCantorChain :=
    TopologyByExample.AttachedDispersionCantorChain.stronglyConnectedSpace
-- attached-dispersion-cantor-chain: t0 = true
public theorem certe231bad49ca84533 : T0Space TopologyByExample.AttachedDispersionCantorChain :=
    TopologyByExample.AttachedDispersionCantorChain.t0Space
-- attached-dispersion-cantor-chain: t1 = false
public theorem cert387626d55e0e0b33 : ¬(T1Space TopologyByExample.AttachedDispersionCantorChain) :=
    TopologyByExample.AttachedDispersionCantorChain.not_t1Space
-- Condition nonempty of attached-dispersion-cantor-chain
public theorem cert08a4e6cad8bc71a1 : Nonempty TopologyByExample.AttachedDispersionCantorChain :=
    inferInstance
-- Condition nontrivial of attached-dispersion-cantor-chain
public theorem cert70cdd1452f51baf8 : Nontrivial TopologyByExample.AttachedDispersionCantorChain :=
    inferInstance
-- boolean-incidence-sum
noncomputable example : TopologicalSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total := inferInstance
-- boolean-incidence-sum: abelian-homeomorphism-group = true
public theorem cert1f24d124e42711b7 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.System.commutative TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: compact-open-basis = true
public theorem cert1de9891550ed4652 : PrespectralSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.basis TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: compact-open-homeo-group = true
public theorem certf63b264ab34ad8da : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.System.compactOpenGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: countable-homeomorphism-group = false
public theorem cert1f9f28943821ffd4 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.large TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: extremally-disconnected = true
public theorem cert7b8bf53596263b03 : ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.ed TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: finitely-many-orbits = false
public theorem cert1eb5f62d4f25baeb : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.many TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: first-countable = true
public theorem cert694ed5c6f666f6cf : FirstCountableTopology TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.spectrumFirst
-- boolean-incidence-sum: has-countable-dispersion-set = false
public theorem cert67bd793260e94a00 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
    TopologyByExample.Spaces.Incidence.Periodic.spectrumNoDispersion
-- boolean-incidence-sum: has-isolated-point = false
public theorem cert3c1161ab16478769 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.crowded TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: homeomorphism-fixed-point-property = false
public theorem cert0f9b8614b0da2ac9 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.moves TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: locally-compact = true
public theorem certa828f33505f74344 : LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.System.localCompact TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: locally-connected = true
public theorem cert2eaf1ec8501e00b1 : LocallyConnectedSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.lc TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: locally-relatively-compact = true
public theorem certc095d1e91e46d806 : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.relativelyCompact TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: open-orbits = true
public theorem certab94eda95e86bece : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.System.orbits TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: paracompact = true
public theorem cert07fd000eedf99ea8 : ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.para TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: punctiform = false
public theorem certf4fdb1008a6b4e9e : ¬(TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
    TopologyByExample.Spaces.Incidence.Periodic.notPunctiform TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: separable = false
public theorem certa3562eb22afeeb9b : ¬(TopologicalSpace.SeparableSpace TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
    TopologyByExample.Spaces.Incidence.Periodic.notSeparable
-- boolean-incidence-sum: t1 = true
public theorem cert70a143ea31d0b911 : T1Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.System.separated TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: t2 = false
public theorem certd550f22f5e0f7e07 : ¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.spectrum.total) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.notT2 TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- boolean-incidence-sum: torsion-homeomorphism-group = true
public theorem cert017ea50e65184471 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.System.periodic TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- Condition nonempty of boolean-incidence-sum
public theorem certe20b44144e0cf078 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.spectrum.total :=
    TopologyByExample.Spaces.Incidence.Periodic.System.inhabitedSum TopologyByExample.Spaces.Incidence.Periodic.spectrum
-- bridge-tree-corkscrew-balogh
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh := inferInstance
-- bridge-tree-corkscrew-balogh: biconnected = true
public theorem certd5140030f022bca7 : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.biconnectedSpace
-- bridge-tree-corkscrew-balogh: cardinality-c = true
public theorem certb12a4e86db2d8e9b : Cardinal.mk TopologyByExample.BridgeProfiles.CorkscrewBalogh = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.treeCard
-- bridge-tree-corkscrew-balogh: closed-discrete-continuum = true
public theorem cert6ae10fb23c1248fd : ∃ s : Set TopologyByExample.BridgeProfiles.CorkscrewBalogh, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-corkscrew-balogh: countable-chain-condition = false
public theorem cert232f8413e912a8f7 : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.CorkscrewBalogh), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-corkscrew-balogh: countable-tightness = false
public theorem cert5e530a0d6d03b888 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.not_tightness
-- bridge-tree-corkscrew-balogh: countably-metacompact = false
public theorem cert08bf1518fbc32cde : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.not_countablyMetacompactSpace
-- bridge-tree-corkscrew-balogh: functionally-hausdorff = false
public theorem certb3edfdd2cdbfc4a7 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.not_functionallyHausdorffSpace
-- bridge-tree-corkscrew-balogh: has-countable-dispersion-set = true
public theorem cert14e409c117530892 : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.CorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.dispersion
-- bridge-tree-corkscrew-balogh: has-dispersion-point = false
public theorem cert3996eb27870b6a2a : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.CorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.not_hasDispersionPoint
-- bridge-tree-corkscrew-balogh: has-nontrivial-convergent-sequence = true
public theorem certaacb793cc64de4fa : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.CorkscrewBalogh :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-corkscrew-balogh: homeomorphism-fixed-point-property = true
public theorem cert908bca071d935322 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.CorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.homeomorphismFixedPointProperty
-- bridge-tree-corkscrew-balogh: pseudocompact = false
public theorem cert16077668b33c2a7b : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.not_pseudocompactSpace
-- bridge-tree-corkscrew-balogh: radial = false
public theorem certcf4fd7e6e5c66cec : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-corkscrew-balogh: regular = true
public theorem cert957314204156f0a4 : RegularSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.regularSpace
-- bridge-tree-corkscrew-balogh: second-category = false
public theorem cert4b6d9ea0a5bbac30 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.CorkscrewBalogh)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-corkscrew-balogh: sequentially-discrete = false
public theorem certaa97b1b50e40f152 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.not_sequentiallyDiscreteSpace
-- bridge-tree-corkscrew-balogh: strongly-connected = false
public theorem cert3ac08ced3b0788ae : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BridgeProfiles.CorkscrewBalogh) :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.not_stronglyConnectedSpace
-- bridge-tree-corkscrew-balogh: t2 = true
public theorem cert5a2066c96af04303 : T2Space TopologyByExample.BridgeProfiles.CorkscrewBalogh :=
    TopologyByExample.BridgeProfiles.CorkscrewBalogh.t2Space
-- Condition nonempty of bridge-tree-corkscrew-balogh
public theorem certea198913eceb2aea : Nonempty TopologyByExample.BridgeProfiles.CorkscrewBalogh :=
    inferInstance
-- Condition nontrivial of bridge-tree-corkscrew-balogh
public theorem cert973d02af24bb2be0 : Nontrivial TopologyByExample.BridgeProfiles.CorkscrewBalogh :=
    inferInstance
-- cantor-cube-continuum
noncomputable example : TopologicalSpace TopologyByExample.CantorCubeContinuum.Space := inferInstance
-- cantor-cube-continuum: admits-topological-group-structure = true
public theorem cert00cda9feb717d150 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.boolPower_admitsTopologicalGroupStructure
-- cantor-cube-continuum: compact = true
public theorem cert4e91d96f2d36ba00 : CompactSpace TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.compactSpace
-- cantor-cube-continuum: connected = false
public theorem cert1f3609e46a61daec : ¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space) :=
    TopologyByExample.CantorCubeContinuum.not_preconnectedSpace
-- cantor-cube-continuum: contains-beta-nat = true
public theorem cert6c4a1e56f04446b9 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.containsBetaNat
-- cantor-cube-continuum: dyadic = true
public theorem certc07247cefdd4e31c : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.dyadicSpace
-- cantor-cube-continuum: has-nontrivial-convergent-sequence = true
public theorem cert68f798e74fb0af4c : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.hasNontrivialConvergentSequence
-- cantor-cube-continuum: separable = true
public theorem certcd1ce90da2103a80 : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.separableSpace
-- cantor-cube-continuum: t2 = true
public theorem cert9e98d5265da87118 : T2Space TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.t2Space
-- cantor-cube-continuum: weight-at-most-c = true
public theorem cert76da4afab2aa1395 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.weightAtMostContinuum
-- cantor-cube-continuum: zero-dimensional = true
public theorem cert152022a70a372f8f : ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.zeroDimensionalSpace
-- cantor-cube-continuum: countable-pi-character = false
public theorem cert68fa20edce560e84 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CantorCubeContinuum.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cantorCubeReal_piCharacter))
-- cantor-cube-continuum: gdelta-points = false
public theorem cert485ecd81c2ac3f19 : ¬(∀ x : TopologyByExample.CantorCubeContinuum.Space, IsGδ ({x} : Set TopologyByExample.CantorCubeContinuum.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cantorCubeReal_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- cantor-cube-continuum: countable-spread = false
public theorem cert96631b20aab1d6ec : ¬(TopologyByExample.CountableSpread TopologyByExample.CantorCubeContinuum.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cantorCubeReal_spread))
-- cantor-cube-continuum: countable-tightness = false
public theorem certaba0f188848c7691 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeContinuum.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cantorCubeReal_tightness))
-- cantor-cube-continuum: cardinality-2-to-c = true
public theorem certf2d27200559f3c74 : Cardinal.mk TopologyByExample.CantorCubeContinuum.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.cantorCubeReal_size
-- Condition nonempty of cantor-cube-continuum
public theorem cert9de29ec26a5db75f : Nonempty TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.nonempty
-- Condition nontrivial of cantor-cube-continuum
public theorem certce01a573ff78b9ab : Nontrivial TopologyByExample.CantorCubeContinuum.Space :=
    TopologyByExample.CantorCubeContinuum.nontrivial
-- circle-cross-real-projective-plane
noncomputable example : TopologicalSpace (Circle × TopologyByExample.RealProjectivePlane) := inferInstance
-- circle-cross-real-projective-plane: euler-characteristic-zero = true
public theorem certcd71b48e4c9d396d : TopologyByExample.EulerCharacteristicZeroSpace (Circle × TopologyByExample.RealProjectivePlane) :=
    TopologyByExample.CircleRP2Stick.eulerProduct
-- circle-cross-real-projective-plane-stick
noncomputable example : TopologicalSpace TopologyByExample.CircleRP2Stick := inferInstance
-- circle-cross-real-projective-plane-stick: abelian-fundamental-group = true
public theorem certb8e925c091de1564 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CircleRP2Stick :=
    TopologyByExample.CircleRP2Stick.abelian
-- circle-cross-real-projective-plane-stick: aspherical = false
public theorem certaa6d5a30a24d0e6a : ¬(TopologyByExample.AsphericalSpace TopologyByExample.CircleRP2Stick) :=
    TopologyByExample.CircleRP2Stick.notAspherical
-- circle-cross-real-projective-plane-stick: compact = true
public theorem cert7f552f74d3b768f1 : CompactSpace TopologyByExample.CircleRP2Stick :=
    TopologyByExample.CircleRP2Stick.compact
-- circle-cross-real-projective-plane-stick: connected = true
public theorem cert34a418a0aa942264 : PreconnectedSpace TopologyByExample.CircleRP2Stick :=
    TopologyByExample.CircleRP2Stick.connected
-- circle-cross-real-projective-plane-stick: cw-complex = true
public theorem cert8d0c6f767cd625c4 : TopologyByExample.CWComplexSpace TopologyByExample.CircleRP2Stick :=
    TopologyByExample.CircleRP2Stick.cw
-- circle-cross-real-projective-plane-stick: dim-at-most-one = false
public theorem cert8bc341d51e97c608 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CircleRP2Stick) :=
    TopologyByExample.CircleRP2Stick.dimension
-- circle-cross-real-projective-plane-stick: euler-characteristic-zero = true
public theorem certfbe36cf8d4b82159 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CircleRP2Stick :=
    TopologyByExample.CircleRP2Stick.euler
-- circle-cross-real-projective-plane-stick: finite-fundamental-group = false
public theorem certc4b7826c4e649f32 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.CircleRP2Stick) :=
    TopologyByExample.CircleRP2Stick.infiniteGroup
-- circle-cross-real-projective-plane-stick: finitely-many-orbits = true
public theorem cert1994fb29ffaeaf3a : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CircleRP2Stick :=
    TopologyByExample.CircleRP2Stick.finitelyManyOrbits
-- circle-cross-real-projective-plane-stick: fixed-point-property = false
public theorem certcbb983eed2532f98 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleRP2Stick) :=
    TopologyByExample.CircleRP2Stick.noFpp
-- circle-cross-real-projective-plane-stick: h-space = false
public theorem certbf033ed7501be304 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.CircleRP2Stick) :=
    TopologyByExample.CircleRP2Stick.noHSpace
-- circle-cross-real-projective-plane-stick: homeomorphism-fixed-point-property = true
public theorem cert4d5e59dd23f53095 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CircleRP2Stick :=
    TopologyByExample.CircleRP2Stick.hfpp
-- circle-cross-real-projective-plane-stick: homogeneous = false
public theorem certdc094334900c9747 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CircleRP2Stick) :=
    TopologyByExample.CircleRP2Stick.nonhomogeneous
-- circle-cross-real-projective-plane-stick: torsion-free-fundamental-group = false
public theorem certdc5f2032f82c6e50 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CircleRP2Stick) :=
    TopologyByExample.CircleRP2Stick.groupTorsion
-- Condition nonempty of circle-cross-real-projective-plane-stick
public theorem certadd4e1d19fe7e3a4 : Nonempty TopologyByExample.CircleRP2Stick :=
    inferInstance
-- cofinite-point-coded-cylinder-space
noncomputable example : TopologicalSpace (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) := inferInstance
-- Condition nonempty of cofinite-point-coded-cylinder-space
public theorem cert34ba79e0c3554116 : Nonempty (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) :=
    inferInstance
-- Condition nontrivial of cofinite-point-coded-cylinder-space
public theorem certd6932f7e039f0600 : Nontrivial (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point) :=
    inferInstance
-- complete-erdos-dispersion-space
noncomputable example : TopologicalSpace TopologyByExample.CompleteErdosInfinity := inferInstance
-- complete-erdos-dispersion-space: abelian-homeomorphism-group = false
public theorem certfd5a940031306d48 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CompleteErdosInfinity) :=
    TopologyByExample.CompleteErdosInfinity.not_abelianHomeomorphismGroup
-- complete-erdos-dispersion-space: cardinality-c = true
public theorem cert470150cb9266b9ea : Cardinal.mk TopologyByExample.CompleteErdosInfinity = Cardinal.continuum :=
    TopologyByExample.CompleteErdosInfinity.cardinalityContinuum
-- complete-erdos-dispersion-space: compact-open-homeo-group = false
public theorem cert6812ac33183bd1f7 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CompleteErdosInfinity) :=
    TopologyByExample.CompleteErdosInfinity.not_compactOpenHomeoGroup
-- complete-erdos-dispersion-space: completely-metrizable = true
public theorem certf46f45aa6ccc72ef : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdosInfinity :=
    inferInstance
-- complete-erdos-dispersion-space: countable-homeomorphism-group = false
public theorem certa7ad23c7d364a3b4 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CompleteErdosInfinity) :=
    TopologyByExample.CompleteErdosInfinity.not_countableHomeomorphismGroup
-- complete-erdos-dispersion-space: dim-at-most-one = true
public theorem cert56bc6fc52d7321d0 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CompleteErdosInfinity :=
    TopologyByExample.PolishSpaces.completeErdosDispersion_dimAtMostOne
-- complete-erdos-dispersion-space: embeddable-in-real-line = false
public theorem certff741a1428038635 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompleteErdosInfinity) :=
    TopologyByExample.PolishSpaces.completeErdosDispersion_not_embeddableInRealLine
-- complete-erdos-dispersion-space: fixed-point-property = true
public theorem certbd604794952bd06a : TopologyByExample.FixedPointProperty TopologyByExample.CompleteErdosInfinity :=
    TopologyByExample.CompleteErdosInfinity.fixedPointProperty
-- complete-erdos-dispersion-space: has-dispersion-point = true
public theorem cert0b8251e367b0d8f7 : TopologyByExample.HasDispersionPoint TopologyByExample.CompleteErdosInfinity :=
    inferInstance
-- complete-erdos-dispersion-space: rigid = false
public theorem cert590462773d756f0e : ¬(TopologyByExample.RigidSpace TopologyByExample.CompleteErdosInfinity) :=
    TopologyByExample.PolishSpaces.completeErdosDispersion_not_rigid
-- complete-erdos-dispersion-space: second-countable = true
public theorem certcc83c65022a20efd : SecondCountableTopology TopologyByExample.CompleteErdosInfinity :=
    inferInstance
-- complete-erdos-dispersion-space: sigma-compact = false
public theorem cert9db4949430d5dac5 : ¬(SigmaCompactSpace TopologyByExample.CompleteErdosInfinity) :=
    TopologyByExample.CompleteErdosInfinity.not_sigmaCompactSpace
-- Result complete-erdos-dispersion-space/puncture-clopen-pi-base: The puncture has no countable clopen refinement family
noncomputable example := @TopologyByExample.CompleteErdosInfinity.puncture_no_countable_clopen_pi_base
assert_standard_axioms TopologyByExample.CompleteErdosInfinity.puncture_no_countable_clopen_pi_base
-- Condition nonempty of complete-erdos-dispersion-space
public theorem certe6c255542836d0e8 : Nonempty TopologyByExample.CompleteErdosInfinity :=
    inferInstance
-- connected-fedorchuk-partial-duplicate
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) := inferInstance
-- connected-fedorchuk-partial-duplicate: cardinality-at-most-c = false
public theorem certdfbe153ee59d6e76 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.not_cardinalityAtMostContinuum
-- connected-fedorchuk-partial-duplicate: compact = true
public theorem certcab3d1eb5517e8b4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.compactSpace
-- connected-fedorchuk-partial-duplicate: completely-normal = true
public theorem certeb68ee646f08a651 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.completelyNormalSpace
-- connected-fedorchuk-partial-duplicate: connected = false
public theorem cert6229ea63992186b1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.not_preconnectedSpace
-- connected-fedorchuk-partial-duplicate: countable-chain-condition = false
public theorem cert23620eb16e0ffa03 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.not_ccc
-- connected-fedorchuk-partial-duplicate: countable-tightness = true
public theorem certc8dc6415b64d725c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.countablyTightSpace
-- connected-fedorchuk-partial-duplicate: has-nontrivial-convergent-sequence = false
public theorem certee75cf469337cb1b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.not_hasNontrivialConvergentSequence
-- connected-fedorchuk-partial-duplicate: t2 = true
public theorem cert6195d42f45ef375c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.t2Space
-- connected-fedorchuk-partial-duplicate: weight-at-most-c = true
public theorem certefa15d31d6cb5d4a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.weightAtMostContinuum
-- connected-fedorchuk-partial-duplicate: zero-dimensional = false
public theorem cert5a741f429c504b15 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond)) :=
    TopologyByExample.ConnectedFedorchukPartialDuplicate.not_zeroDimensionalSpace
-- Condition nonempty of connected-fedorchuk-partial-duplicate
public theorem cert26d3c52423e47551 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of connected-fedorchuk-partial-duplicate
public theorem cert233ad6226692783e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.ConnectedFedorchukPartialDuplicate.Space required_pos_diamond) :=
    inferInstance
-- countable-power-cofinite-naturals
noncomputable example : TopologicalSpace (ℕ → CofiniteTopology ℕ) := inferInstance
-- countable-power-cofinite-naturals: biconnected = false
public theorem cert4c43690108972b26 : ¬(TopologyByExample.BiconnectedSpace (ℕ → CofiniteTopology ℕ)) :=
    TopologyByExample.SpaceProperties.CofinitePowerCoherent.not_biconnectedSpace
-- countable-power-cofinite-naturals: coherent = false
public theorem certbcc4d314d2da86ca : ¬(TopologyByExample.CoherentSpace (ℕ → CofiniteTopology ℕ)) :=
    TopologyByExample.OpenProblemSpaceProperties.countablePower_cofiniteNat_not_coherent
-- Condition nonempty of countable-power-cofinite-naturals
public theorem cert6e4f2bfe48fe35be : Nonempty (ℕ → CofiniteTopology ℕ) :=
    inferInstance
-- countable-power-van-mill-pol-baire-space
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace) := inferInstance
-- countable-power-van-mill-pol-baire-space: baire = false
public theorem cert7e5ac7848178dec9 : ¬(BaireSpace (ℕ → TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace)) :=
    TopologyByExample.OpenProblemFrontierSpaces.vanMillPolBaireSpace_countablePower_not_baire
-- countable-power-van-mill-pol-baire-space: second-category = false
public theorem cert96093cb1efe5048b : ¬(¬ IsMeagre (Set.univ : Set (ℕ → TopologyByExample.OpenProblemFrontierSpaces.VanMillPolBaireSpace))) :=
    fun h ↦ h TopologyByExample.CorePowerTransfers.isMeagre_univ_pi_nat_vanMillPolBaireSpace
-- double-fedorchuk-compactum
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) := inferInstance
-- double-fedorchuk-compactum: cardinality-at-most-2-to-c = true
public theorem cert5e3260aa8f39ae55 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.cardinality_le_two_pow_c required_pos_diamond
-- double-fedorchuk-compactum: cardinality-c = false
public theorem cert1f22a937dfbb15c6 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) = Cardinal.continuum) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.not_cardinality_c required_pos_diamond
-- double-fedorchuk-compactum: cardinality-less-than-c = false
public theorem certce54b6931387d41d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) < Cardinal.continuum) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.not_cardinality_lt_c required_pos_diamond
-- double-fedorchuk-compactum: coherent = false
public theorem cert6dc2d27ec4fb0ee9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CoherentSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DoubleFedorchuk.not_coherentSpace required_pos_diamond
-- double-fedorchuk-compactum: compact = true
public theorem cert36981d55b74f1a23 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DoubleFedorchuk.compactSpace required_pos_diamond
-- double-fedorchuk-compactum: countable-tightness = true
public theorem cert2058e826ab1946d3 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DoubleFedorchuk.countablyTightSpace required_pos_diamond
-- double-fedorchuk-compactum: extremally-disconnected = false
public theorem certf38c252b52b55d6e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ExtremallyDisconnected (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.not_extremallyDisconnected required_pos_diamond
-- double-fedorchuk-compactum: locally-compact = true
public theorem cert602f4fd35368bc2a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyCompactSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DoubleFedorchuk.locallyCompactSpace required_pos_diamond
-- double-fedorchuk-compactum: second-category = true
public theorem cert597675d5b33a5040 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.secondCategory required_pos_diamond
-- double-fedorchuk-compactum: semiregular = false
public theorem certbfee0f5e359a5861 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.not_semiregularSpace required_pos_diamond
-- double-fedorchuk-compactum: separable = true
public theorem cert5399ccaabda224db (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.separableSpace required_pos_diamond
-- double-fedorchuk-compactum: sequentially-discrete = true
public theorem certcf7d8b2a8dc1dab4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DoubleFedorchuk.sequentiallyDiscreteSpace required_pos_diamond
-- double-fedorchuk-compactum: t1 = true
public theorem cert5fa3a92f27726c89 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T1Space (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DoubleFedorchuk.t1Space required_pos_diamond
-- double-fedorchuk-compactum: totally-disconnected = true
public theorem cert26d688a97546d432 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TotallyDisconnectedSpace (TopologyByExample.DoubleFedorchuk.Space required_pos_diamond) :=
    TopologyByExample.DispersionFedorchukMainClosures.DoubleFedorchukClosures.totallyDisconnectedSpace required_pos_diamond
-- double-power-set-erdos-star
noncomputable example : TopologicalSpace TopologyByExample.DoublePowerSetErdosStar := inferInstance
-- double-power-set-erdos-star: cardinality-at-most-2-to-c = false
public theorem cert9d0a0f905d6156ae : ¬(Cardinal.mk TopologyByExample.DoublePowerSetErdosStar ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.DoublePowerSetErdosStar.not_cardinal_le
-- double-power-set-erdos-star: completely-metrizable = true
public theorem certee6ae184b6b239dc : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DoublePowerSetErdosStar :=
    TopologyByExample.DoublePowerSetErdosStar.isCompletelyMetrizableSpace
-- double-power-set-erdos-star: countable-chain-condition = false
public theorem certee96af41a14f5b87 : ¬(∀ S : Set (Set TopologyByExample.DoublePowerSetErdosStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.DoublePowerSetErdosStar.not_ccc
-- double-power-set-erdos-star: fixed-point-property = true
public theorem cert1dbf3c913eff395b : TopologyByExample.FixedPointProperty TopologyByExample.DoublePowerSetErdosStar :=
    TopologyByExample.DoublePowerSetErdosStar.fixedPointProperty
-- double-power-set-erdos-star: has-dispersion-point = true
public theorem cert402581d20f292224 : TopologyByExample.HasDispersionPoint TopologyByExample.DoublePowerSetErdosStar :=
    TopologyByExample.DoublePowerSetErdosStar.hasDispersionPoint
-- double-power-set-erdos-star: realcompact = true
public theorem certc55a8f960cc60121 : TopologyByExample.RealcompactSpace TopologyByExample.DoublePowerSetErdosStar :=
    TopologyByExample.DoublePowerSetErdosStar.realcompactSpace
-- double-power-set-erdos-star: weight-at-most-c = false
public theorem certef9288c6ced99440 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.DoublePowerSetErdosStar) :=
    TopologyByExample.DoublePowerSetErdosStar.not_weightAtMostContinuum
-- Condition nonempty of double-power-set-erdos-star
public theorem certf3e8c3547e9f6fd6 : Nonempty TopologyByExample.DoublePowerSetErdosStar :=
    ⟨TopologyByExample.DiscreteErdosStar.tip (Set (Set ℝ))⟩
-- doubled-discrete-reals
noncomputable example : TopologicalSpace TopologyByExample.DoubledDiscreteReals.Space := inferInstance
-- doubled-discrete-reals: locally-arc-connected = false
public theorem cert8fd68f78d35d80c8 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DoubledDiscreteReals.Space) :=
    TopologyByExample.DoubledDiscreteReals.not_locallyArcConnectedSpace
-- dow-van-mill-extremally-disconnected-dowker
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker := inferInstance
-- dow-van-mill-extremally-disconnected-dowker: anticompact = true
public theorem cert99c2e76ff58b0c9d : TopologyByExample.AnticompactSpace TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker :=
    TopologyByExample.OpenProblemSpacesMainClosures.dowVanMillEDDowker_anticompact
-- dow-van-mill-extremally-disconnected-dowker: cardinality-at-most-2-to-c = false
public theorem cert599d95774858d7bf : ¬(Cardinal.mk TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.OpenProblemSpacesMainClosures.dowVanMillEDDowker_not_cardLeTwoPowC
-- dow-van-mill-extremally-disconnected-dowker: completely-normal = false
public theorem cert3784783b8b78b315 : ¬(CompletelyNormalSpace TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker) :=
    TopologyByExample.OpenProblemSpacesMainClosures.dowVanMillEDDowker_not_completelyNormal
-- dow-van-mill-extremally-disconnected-dowker: countable-chain-condition = false
public theorem certb872069a1e20d7f1 : ¬(∀ S : Set (Set TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OpenProblemSpacesMainClosures.dowVanMillEDDowker_not_ccc
-- dow-van-mill-extremally-disconnected-dowker: countable-tightness = false
public theorem cert86c03f09c0ba4c2d : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker) :=
    TopologyByExample.OpenProblemSpacesMainClosures.dowVanMillEDDowker_not_countablyTight
-- dow-van-mill-extremally-disconnected-dowker: countably-paracompact = false
public theorem cert65b0683e15139a53 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker) :=
    TopologyByExample.OpenProblemLiteratureSpaces.dowVanMillEDDowker_not_countablyParacompact
-- dow-van-mill-extremally-disconnected-dowker: extremally-disconnected = true
public theorem certb18cafc7ed2688ce : ExtremallyDisconnected TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker :=
    inferInstance
-- dow-van-mill-extremally-disconnected-dowker: normal = true
public theorem cert58901ca9c77c04a0 : NormalSpace TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker :=
    inferInstance
-- dow-van-mill-extremally-disconnected-dowker: scattered = false
public theorem cert03b55ea637035cb1 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker) :=
    TopologyByExample.ScatteredGaps.dow
-- dow-van-mill-extremally-disconnected-dowker: second-category = true
public theorem certea8ca45bb3c01f0d : ¬ IsMeagre (Set.univ : Set TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker) :=
    TopologyByExample.OpenProblemSpacesMainClosures.dowVanMillEDDowker_secondCategory
-- dow-van-mill-extremally-disconnected-dowker: t2 = true
public theorem certfb07f3fc2e5e1512 : T2Space TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker :=
    inferInstance
-- Condition nonempty of dow-van-mill-extremally-disconnected-dowker
public theorem cert27221cee09330c15 : Nonempty TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker :=
    by nonempty_of_literal (TopologyByExample.OpenProblemLiteratureSpaces.dowVanMillEDDowker_not_countablyParacompact)
-- fitzpatrick-zhou-cdh-non-polish-metric
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric := inferInstance
-- Case 1 of fitzpatrick-zhou-cdh-non-polish-metric/cardinality-c: ch → cardinality-c = true
public theorem cert60d6a72179646dde : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.fitzpatrickZhou_cardinality
-- Case 2 of fitzpatrick-zhou-cdh-non-polish-metric/cardinality-c: ~ch → cardinality-c = false
public theorem cert970178155eb63ad0 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.fitzpatrickZhou_cardinality
-- Case 1 of fitzpatrick-zhou-cdh-non-polish-metric/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certc1c6eb668c439496 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.fitzpatrickZhou_cardinality
-- Case 2 of fitzpatrick-zhou-cdh-non-polish-metric/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certa9bd0d6701e7aec6 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.fitzpatrickZhou_cardinality
-- fitzpatrick-zhou-cdh-non-polish-metric: compact-open-homeo-group = false
public theorem cert5616e8bedab52138 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric) :=
    TopologyByExample.OpenProblemLiteratureSpaces.fitzpatrickZhou_not_compactOpenHomeoGroup
-- fitzpatrick-zhou-cdh-non-polish-metric: completely-metrizable = false
public theorem certafcdf44c542d2b74 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric) :=
    TopologyByExample.OpenProblemLiteratureSpaces.fitzpatrickZhou_not_completelyMetrizable
-- fitzpatrick-zhou-cdh-non-polish-metric: countable-dense-homogeneous = true
public theorem certdd8535faa0e70134 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric :=
    TopologyByExample.OpenProblemLiteratureSpaces.fitzpatrickZhou_cdh
-- fitzpatrick-zhou-cdh-non-polish-metric: metrizable = true
public theorem cert4a40c9ba2fb5f13c : TopologicalSpace.MetrizableSpace TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric :=
    inferInstance
-- fitzpatrick-zhou-cdh-non-polish-metric: second-category = false
public theorem certbcee74186e26ce6a : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric)) :=
    TopologyByExample.OpenProblemSpacesMainClosures.fitzpatrickZhou_not_secondCategory
-- fitzpatrick-zhou-cdh-non-polish-metric: separable = true
public theorem cert94d77a3f13165a89 : TopologicalSpace.SeparableSpace TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric :=
    inferInstance
-- fitzpatrick-zhou-cdh-non-polish-metric: zero-dimensional = true
public theorem cert22e74c0461d5cc78 : ZeroDimensionalSpace TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric :=
    TopologyByExample.cdhMetric_zeroDimensional
-- fitzpatrick-zhou-cdh-non-polish-metric: cardinality-aleph-one = true
public theorem cert4545e70519d1a232 : Cardinal.mk TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.fitzpatrickZhou_size
-- Condition nonempty of fitzpatrick-zhou-cdh-non-polish-metric
public theorem cert73ed06bb9c924c2f : Nonempty TopologyByExample.OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric :=
    by nonempty_of_literal (TopologyByExample.OpenProblemLiteratureSpaces.fitzpatrickZhou_not_completelyMetrizable)
-- hewitt-condensed-bernstein-cone
noncomputable example : TopologicalSpace TopologyByExample.HewittCondensedBernsteinCone := inferInstance
-- hewitt-condensed-bernstein-cone: cardinality-c = true
public theorem cert205e436b32e24a61 : Cardinal.mk TopologyByExample.HewittCondensedBernsteinCone = Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_card_eq
-- hewitt-condensed-bernstein-cone: countable-chain-condition = false
public theorem certacc8cad1fc5bf233 : ¬(∀ S : Set (Set TopologyByExample.HewittCondensedBernsteinCone), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_not_ccc
-- hewitt-condensed-bernstein-cone: countably-metacompact = true
public theorem cert437e3345e1ffd116 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedBernsteinCone :=
    TopologyByExample.HewittCondensedBernsteinCone.countablyMetacompactSpace
-- hewitt-condensed-bernstein-cone: countably-paracompact = false
public theorem cert6827ac558d4aa3f0 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_not_countablyParacompactSpace
-- hewitt-condensed-bernstein-cone: frechet-urysohn = false
public theorem cert27c71b9e0a296091 : ¬(FrechetUrysohnSpace TopologyByExample.HewittCondensedBernsteinCone) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_not_frechetUrysohnSpace
-- hewitt-condensed-bernstein-cone: has-countable-dispersion-set = false
public theorem cert85fbd4ddaa08c497 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittCondensedBernsteinCone) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_not_hasCountableDispersionSet
-- hewitt-condensed-bernstein-cone: locally-connected = true
public theorem certd4a1bc09ef70e1aa : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
    TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
-- hewitt-condensed-bernstein-cone: locally-path-connected = false
public theorem cert09d020d11edbcb7d : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
    TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
-- hewitt-condensed-bernstein-cone: metacompact = false
public theorem cert8ec18d4358a9168f : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_not_metacompactSpace
-- hewitt-condensed-bernstein-cone: path-connected = true
public theorem cert7514c896f49fdca6 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
    TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
-- hewitt-condensed-bernstein-cone: regular = true
public theorem cert28445e1a0abcacf5 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone :=
    TopologyByExample.HewittCondensedBernsteinCone.regularSpace
-- hewitt-condensed-bernstein-cone: second-category = false
public theorem certcacc13f503f5b995 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittCondensedBernsteinCone)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_not_secondCategory
-- hewitt-condensed-bernstein-cone: sequential = true
public theorem cert715bd9329c6d9fcb : SequentialSpace TopologyByExample.HewittCondensedBernsteinCone :=
    TopologyByExample.HewittBaseCondensation.sequential_cone
-- hewitt-condensed-bernstein-cone: strongly-connected = true
public theorem cert4998cc2583aa2e6b : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
    TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
-- hewitt-condensed-bernstein-cone: subsingleton = false
public theorem cert005dbbc7f41ecae7 : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) :=
    TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
-- hewitt-condensed-bernstein-cone: t2 = true
public theorem cert916691087752e158 : T2Space TopologyByExample.HewittCondensedBernsteinCone :=
    TopologyByExample.HewittCondensedBernsteinCone.t2Space
-- Condition nonempty of hewitt-condensed-bernstein-cone
public theorem cert84cf5cebdebb1283 : Nonempty TopologyByExample.HewittCondensedBernsteinCone :=
    inferInstance
-- Condition nontrivial of hewitt-condensed-bernstein-cone
public theorem cert42413cd80b363f7d : Nontrivial TopologyByExample.HewittCondensedBernsteinCone :=
    inferInstance
-- hewitt-condensed-long-plank
noncomputable example : TopologicalSpace TopologyByExample.HewittCondensedLongPlank.Space := inferInstance
-- hewitt-condensed-long-plank: cardinality-c = true
public theorem cert8f7627a4446db569 : Cardinal.mk TopologyByExample.HewittCondensedLongPlank.Space = Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedLongPlank_card_eq
-- hewitt-condensed-long-plank: countable-chain-condition = false
public theorem cert90a15f85a4bc3420 : ¬(∀ S : Set (Set TopologyByExample.HewittCondensedLongPlank.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedLongPlank_not_ccc
-- hewitt-condensed-long-plank: countable-tightness = false
public theorem cert95f871e84daa0a4e : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.HewittCondensedLongPlank.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedLongPlank_not_countablyTightSpace
-- hewitt-condensed-long-plank: countably-metacompact = true
public theorem cert3bd29e8e1d39b30e : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedLongPlank.Space :=
    TopologyByExample.HewittCondensedLongPlank.countablyMetacompactSpace
-- hewitt-condensed-long-plank: countably-paracompact = false
public theorem certd6a340aaee0df621 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedLongPlank.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedLongPlank_not_countablyParacompactSpace
-- hewitt-condensed-long-plank: has-countable-dispersion-set = false
public theorem cert6e434b113cba8870 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittCondensedLongPlank.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedLongPlank_not_hasCountableDispersionSet
-- hewitt-condensed-long-plank: locally-connected = true
public theorem certcb4e8f55a07f660e : LocallyConnectedSpace TopologyByExample.HewittCondensedLongPlank.Space :=
    TopologyByExample.HewittCondensedLongPlank.locallyConnectedSpace
-- hewitt-condensed-long-plank: metacompact = false
public theorem certb21df72322cf9ad7 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedLongPlank.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedLongPlank_not_metacompactSpace
-- hewitt-condensed-long-plank: path-connected = false
public theorem cert3dca9c92a825326e : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedLongPlank.Space) :=
    TopologyByExample.HewittCondensedLongPlank.not_pathPreconnectedSpace
-- hewitt-condensed-long-plank: regular = true
public theorem certd5a74f0302288e5e : RegularSpace TopologyByExample.HewittCondensedLongPlank.Space :=
    TopologyByExample.HewittCondensedLongPlank.regularSpace
-- hewitt-condensed-long-plank: second-category = false
public theorem certfeb08a020b0b3fa7 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittCondensedLongPlank.Space)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedLongPlank_not_secondCategory
-- hewitt-condensed-long-plank: strongly-connected = true
public theorem cert596e87e2e2bea32f : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedLongPlank.Space :=
    TopologyByExample.HewittCondensedLongPlank.stronglyConnectedSpace
-- hewitt-condensed-long-plank: subsingleton = false
public theorem cert778241ee8f8ee2ad : ¬(Subsingleton TopologyByExample.HewittCondensedLongPlank.Space) :=
    TopologyByExample.HewittCondensedLongPlank.not_subsingleton
-- hewitt-condensed-long-plank: t2 = true
public theorem cert61069c3e3bcf9a3f : T2Space TopologyByExample.HewittCondensedLongPlank.Space :=
    TopologyByExample.HewittCondensedLongPlank.t2Space
-- hewitt-condensed-long-plank: totally-path-disconnected = false
public theorem cert9ac96a475a5f2bbf : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedLongPlank.Space) :=
    TopologyByExample.HewittCondensedLongPlank.not_totallyPathDisconnectedSpace
-- Condition nonempty of hewitt-condensed-long-plank
public theorem cert8df1e5daa734cb45 : Nonempty TopologyByExample.HewittCondensedLongPlank.Space :=
    inferInstance
-- Condition nontrivial of hewitt-condensed-long-plank
public theorem certd4e94a00b5f13299 : Nontrivial TopologyByExample.HewittCondensedLongPlank.Space :=
    inferInstance
-- hewitt-star-indiscrete-tail
noncomputable example : TopologicalSpace TopologyByExample.HewittStarIndiscreteTail := inferInstance
-- hewitt-star-indiscrete-tail: arc-connected = false
public theorem cert300086d817ad50c7 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarIndiscreteTail) :=
    TopologyByExample.HewittStarIndiscreteTail.not_arcConnectedSpace
-- hewitt-star-indiscrete-tail: cardinality-c = true
public theorem certdcd89cebd045f2d1 : Cardinal.mk TopologyByExample.HewittStarIndiscreteTail = Cardinal.continuum :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.cardinal_eq_continuum
-- hewitt-star-indiscrete-tail: coherent = true
public theorem cert88016a93d389650d : TopologyByExample.CoherentSpace TopologyByExample.HewittStarIndiscreteTail :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.coherentSpace
-- hewitt-star-indiscrete-tail: completely-regular = false
public theorem cert530b9b58998abb84 : ¬(CompletelyRegularSpace TopologyByExample.HewittStarIndiscreteTail) :=
    TopologyByExample.HewittStarIndiscreteTail.not_completelyRegularSpace
-- hewitt-star-indiscrete-tail: countable-chain-condition = false
public theorem cert2baafebd0c4b2b86 : ¬(∀ S : Set (Set TopologyByExample.HewittStarIndiscreteTail), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_ccc
-- hewitt-star-indiscrete-tail: countably-metacompact = true
public theorem cert0f7123cacb1fdfcc : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittStarIndiscreteTail :=
    TopologyByExample.HewittStarIndiscreteTail.countablyMetacompactSpace
-- hewitt-star-indiscrete-tail: countably-paracompact = false
public theorem certe94b7c7c4d8e737a : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittStarIndiscreteTail) :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_countablyParacompactSpace
-- hewitt-star-indiscrete-tail: frechet-urysohn = false
public theorem certf6dc6df4b0fa51a7 : ¬(FrechetUrysohnSpace TopologyByExample.HewittStarIndiscreteTail) :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_frechetUrysohnSpace
-- hewitt-star-indiscrete-tail: has-closed-point = true
public theorem cert33b1f0f42f94a268 : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarIndiscreteTail :=
    TopologyByExample.HewittStarIndiscreteTail.hasClosedPoint
-- hewitt-star-indiscrete-tail: has-countable-dispersion-set = false
public theorem cert3269d6cf9757e569 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittStarIndiscreteTail) :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_hasCountableDispersionSet
-- hewitt-star-indiscrete-tail: limit-point-compact = false
public theorem certf59455f100b22194 : ¬(∀ s : Set TopologyByExample.HewittStarIndiscreteTail, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_limitPointCompact
-- hewitt-star-indiscrete-tail: locally-path-connected = true
public theorem cert1136ab331323c002 : LocallyPathConnectedSpace TopologyByExample.HewittStarIndiscreteTail :=
    TopologyByExample.HewittStarIndiscreteTail.locallyPathConnectedSpace
-- hewitt-star-indiscrete-tail: metacompact = false
public theorem certec0c1859a77b0706 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittStarIndiscreteTail) :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_metacompactSpace
-- hewitt-star-indiscrete-tail: regular = true
public theorem cert397d8b321da0bf66 : RegularSpace TopologyByExample.HewittStarIndiscreteTail :=
    TopologyByExample.HewittStarIndiscreteTail.regularSpace
-- hewitt-star-indiscrete-tail: second-category = false
public theorem cert23652c7eec8fe305 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittStarIndiscreteTail)) :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_secondCategory
-- hewitt-star-indiscrete-tail: sequential = true
public theorem cert265fc4bf380d36ac : SequentialSpace TopologyByExample.HewittStarIndiscreteTail :=
    TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.sequentialSpace
-- hewitt-star-indiscrete-tail: strongly-connected = true
public theorem cert4121f9e5948f7365 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarIndiscreteTail :=
    TopologyByExample.HewittStarIndiscreteTail.stronglyConnectedSpace
-- Condition nonempty of hewitt-star-indiscrete-tail
public theorem cert3c5e472661dc96f9 : Nonempty TopologyByExample.HewittStarIndiscreteTail :=
    inferInstance
-- Condition nontrivial of hewitt-star-indiscrete-tail
public theorem cert3745194de37477c0 : Nontrivial TopologyByExample.HewittStarIndiscreteTail :=
    inferInstance
-- high-dim-dispersion-polish-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space := inferInstance
-- high-dim-dispersion-polish-space: completely-metrizable = true
public theorem cert7e2a64a940453c76 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.isCompletelyMetrizableSpace
-- high-dim-dispersion-polish-space: dim-at-most-one = false
public theorem cert330d26057aefd646 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.not_dimAtMostOneSpace
-- high-dim-dispersion-polish-space: has-dispersion-point = true
public theorem cert4b79758f512946e9 : TopologyByExample.HasDispersionPoint TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.hasDispersionPoint
-- high-dim-dispersion-polish-space: separable = true
public theorem certa4fc0a71cde63265 : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.separableSpace
-- high-dim-dispersion-polish-space: weakly-infinite-dimensional = false
public theorem certf3b7034d37d52a52 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space) :=
    TopologyByExample.Spaces.HighDimDispersionPolishSpace.not_weaklyInfiniteDimensional
-- Condition nonempty of high-dim-dispersion-polish-space
public theorem certe27445facf2444da : Nonempty TopologyByExample.Spaces.HighDimDispersionPolishSpace.Space :=
    ⟨TopologyByExample.Spaces.HighDimDispersionPolishSpace.hasDispersionPoint.exists_point.choose⟩
-- ivanov-conn-square
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) := inferInstance
-- ivanov-conn-square: cardinality-at-most-c = false
public theorem certecd2593a0728f342 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.IvanovConnSquare.not_cardinalityAtMostContinuum
-- ivanov-conn-square: compact = true
public theorem certa378be8cb457a47a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.compactSpace
-- ivanov-conn-square: completely-normal = false
public theorem certe31b4bd93a2445be (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.IvanovConnSquare.Space required_pos_diamond)) :=
    TopologyByExample.IvanovConnSquare.not_completelyNormalSpace
-- ivanov-conn-square: connected = true
public theorem certbf436ef9ed6599ca (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.preconnectedSpace
-- ivanov-conn-square: contains-beta-nat = false
public theorem cert8cec357650d6cccb (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.IvanovConnSquare.Space required_pos_diamond)) :=
    TopologyByExample.IvanovConnSquare.not_containsBetaNat
-- ivanov-conn-square: countable-tightness = true
public theorem cert0595d6633d45e254 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.countablyTightSpace
-- ivanov-conn-square: has-nontrivial-convergent-sequence = false
public theorem cert0115cf9e53666caa (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.IvanovConnSquare.Space required_pos_diamond)) :=
    TopologyByExample.IvanovConnSquare.not_hasNontrivialConvergentSequence
-- ivanov-conn-square: hereditarily-separable = true
public theorem certf37b0e6648278383 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.hereditarilySeparableSpace
-- ivanov-conn-square: separable = true
public theorem cert4a2e71f092bdec5d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.separableSpace
-- ivanov-conn-square: t2 = true
public theorem certbb19786b25166156 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.t2Space
-- ivanov-conn-square: weight-at-most-c = true
public theorem cert066489e07955e9f9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.weightAtMostContinuum
-- Condition nonempty of ivanov-conn-square
public theorem cert8b351e9ce35d077d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.nonempty
-- Condition nontrivial of ivanov-conn-square
public theorem cert1ae32ce1d03af2d0 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.IvanovConnSquare.Space required_pos_diamond) :=
    TopologyByExample.IvanovConnSquare.nontrivial
-- khalimsky-fan
noncomputable example : TopologicalSpace TopologyByExample.KhalimskyFan := inferInstance
-- khalimsky-fan: countable = true
public theorem cert09b62004a1bd082d : Countable TopologyByExample.KhalimskyFan :=
    TopologyByExample.KhalimskyFan.instCountable
-- khalimsky-fan: first-countable = false
public theorem certff0b974dd60ad1f9 : ¬(FirstCountableTopology TopologyByExample.KhalimskyFan) :=
    TopologyByExample.KhalimskyFan.not_firstCountableTopology
-- khalimsky-fan: locally-path-connected = true
public theorem cert54495aeef4e27e4e : LocallyPathConnectedSpace TopologyByExample.KhalimskyFan :=
    TopologyByExample.KhalimskyFan.instLocallyPathConnectedSpace
-- khalimsky-fan: scattered = true
public theorem cert09143b71d8bc0bf6 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyFan :=
    TopologyByExample.KhalimskyFan.instScatteredSpace
-- Condition nonempty of khalimsky-fan
public theorem cert2dea95edb6722df1 : Nonempty TopologyByExample.KhalimskyFan :=
    inferInstance
-- Condition nontrivial of khalimsky-fan
public theorem certdeac0b6d1486ac90 : Nontrivial TopologyByExample.KhalimskyFan :=
    inferInstance
-- klein-bottle
noncomputable example : TopologicalSpace TopologyByExample.CWKleinBottle := inferInstance
-- klein-bottle: aspherical = true
public theorem cert693f333947f6776f : TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle :=
    TopologyByExample.CWKleinBottle.aspherical
-- klein-bottle: compact = true
public theorem cert6a6a6966533f772e : CompactSpace TopologyByExample.CWKleinBottle :=
    TopologyByExample.CWKleinBottle.compact
-- klein-bottle: connected = true
public theorem cert820a9f26203f3a14 : PreconnectedSpace TopologyByExample.CWKleinBottle :=
    TopologyByExample.CWKleinBottle.connected
-- klein-bottle: cw-complex = true
public theorem cert4ca83b35d12e4c12 : TopologyByExample.CWComplexSpace TopologyByExample.CWKleinBottle :=
    TopologyByExample.CWKleinBottle.cwComplexSpace
-- klein-bottle: euler-characteristic-zero = true
public theorem certf8b9fea3ca2b80b2 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle :=
    TopologyByExample.CWKleinBottle.euler
-- klein-bottle: homeomorphism-fixed-point-property = false
public theorem cert20f4e11b1b203390 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle) :=
    TopologyByExample.CWKleinBottle.not_hfpp
-- klein-bottle: homogeneous = true
public theorem certf344821d5e1f6241 : TopologyByExample.HomogeneousSpace TopologyByExample.CWKleinBottle :=
    TopologyByExample.CWKleinBottle.homogeneous
-- klein-bottle: torsion-free-homology = false
public theorem cert0483e096cdf34753 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle) :=
    TopologyByExample.CWKleinBottle.not_torsionFreeHomology
-- klein-bottle: trivial-first-homology = false
public theorem cert6317088c45ce7a0d : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle) :=
    TopologyByExample.CWKleinBottle.not_trivialFirstHomology
-- Result klein-bottle/fundamental-group: The group of the planar covering
noncomputable example := @TopologyByExample.CWKleinBottle.fundamental_group
assert_standard_axioms TopologyByExample.CWKleinBottle.fundamental_group
-- Condition nonempty of klein-bottle
public theorem cert243fad10dcbaa43b : Nonempty TopologyByExample.CWKleinBottle :=
    TopologyByExample.CWKleinBottle.nonempty
-- Condition nontrivial of klein-bottle
public theorem cert2ba2ae83f910570a : Nontrivial TopologyByExample.CWKleinBottle :=
    TopologyByExample.CWKleinBottle.nontrivial
-- measure-fedorchuk-cone
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) := inferInstance
-- measure-fedorchuk-cone: cardinality-at-most-c = false
public theorem certee89fbacac00d519 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.MeasureFedorchukCone.not_cardinalityAtMostContinuum
-- measure-fedorchuk-cone: compact = true
public theorem certc1bfaaf5131cb9ad (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukCone.compactSpace
-- measure-fedorchuk-cone: completely-normal = false
public theorem cert96fa3b5a8d6c951a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond)) :=
    TopologyByExample.MeasureFedorchukCone.not_completelyNormalSpace
-- measure-fedorchuk-cone: connected = true
public theorem cert4b19076450f6cbe2 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukCone.preconnectedSpace
-- measure-fedorchuk-cone: contains-beta-nat = false
public theorem certdd9e32f715597c0b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond)) :=
    TopologyByExample.MeasureFedorchukCone.not_containsBetaNat
-- measure-fedorchuk-cone: countable-chain-condition = true
public theorem certf31be8680974aecf (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ∀ S : Set (Set (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.MeasureFedorchukCone.ccc
-- measure-fedorchuk-cone: countable-tightness = true
public theorem certe11f0725abe88aad (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyTightSpace (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukCone.countablyTightSpace
-- measure-fedorchuk-cone: has-nontrivial-convergent-sequence = false
public theorem certaddbad29816a1b94 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond)) :=
    TopologyByExample.MeasureFedorchukCone.not_hasNontrivialConvergentSequence
-- measure-fedorchuk-cone: separable = false
public theorem cert5d1fde326a71fd77 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond)) :=
    TopologyByExample.MeasureFedorchukCone.not_separableSpace
-- measure-fedorchuk-cone: t2 = true
public theorem certaad39d91f18a7bd6 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukCone.t2Space
-- measure-fedorchuk-cone: weight-at-most-c = true
public theorem certc1e858112050499c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukCone.weightAtMostContinuum
-- Condition nonempty of measure-fedorchuk-cone
public theorem certf8557f2b6443cb87 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukCone.nonempty
-- Condition nontrivial of measure-fedorchuk-cone
public theorem cert119c03f3b0e26da5 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond) :=
    TopologyByExample.MeasureFedorchukCone.nontrivial
-- michael-line-times-irrationals
noncomputable example : TopologicalSpace (TopologyByExample.MichaelLine × (ℕ → ℕ)) := inferInstance
-- michael-line-times-irrationals: baire = true
public theorem cert2103cb9b14284388 : BaireSpace (TopologyByExample.MichaelLine × (ℕ → ℕ)) :=
    TopologyByExample.MichaelLineTimesIrrationals.baireSpace
-- michael-line-times-irrationals: closed-discrete-continuum = true
public theorem cert7abe310dc123dbe9 : ∃ s : Set (TopologyByExample.MichaelLine × (ℕ → ℕ)), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.MichaelLineTimesIrrationals.exists_closed_discrete_continuum_le
-- michael-line-times-irrationals: countably-paracompact = false
public theorem cert71212fc168290c72 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.MichaelLine × (ℕ → ℕ))) :=
    TopologyByExample.MichaelLineTimesIrrationals.not_countablyParacompactSpace
-- michael-line-times-irrationals: metacompact = true
public theorem cert376fce523e13c0b1 : TopologyByExample.MetacompactSpace (TopologyByExample.MichaelLine × (ℕ → ℕ)) :=
    TopologyByExample.MichaelLineTimesIrrationals.metacompactSpace
-- michael-line-times-irrationals: normal = false
public theorem cert39067fdcf811f232 : ¬(NormalSpace (TopologyByExample.MichaelLine × (ℕ → ℕ))) :=
    TopologyByExample.MichaelLineTimesIrrationals.not_normalSpace
-- michael-line-times-irrationals: countable-chain-condition = false
public theorem cert87bde692979a174e : ¬(∀ S : Set (Set (TopologyByExample.MichaelLine × (ℕ → ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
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
public theorem cert57f8332cd2271120 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-blowup: completely-normal = true
public theorem cert324be9acdf0ab759 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosBlowUp.completelyNormalSpace required_pos_diamond
-- miller-nyikos-blowup: countably-metacompact = false
public theorem cert92533484f29fdc4c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerNyikosBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-blowup: first-countable = true
public theorem certae6a694188062126 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosBlowUp.firstCountableTopology required_pos_diamond
-- miller-nyikos-blowup: has-countable-dispersion-set = true
public theorem certf33c3685f50b2a0d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-blowup: has-dispersion-point = false
public theorem cert7d86c951ef226877 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerNyikosBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-blowup: separable = true
public theorem certc31441d6d07f23d4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosBlowUp.separableSpace required_pos_diamond
-- miller-nyikos-blowup: t2 = true
public theorem certfef85851f424f5c8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosBlowUp.t2Space required_pos_diamond
-- Condition nonempty of miller-nyikos-blowup
public theorem cert29ae3ee9721fe2ee (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-blowup
public theorem cert557e88503563fde2 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MillerNyikosBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosBlowUp.nontrivial required_pos_diamond
-- misra-e0
noncomputable example : TopologicalSpace TopologyByExample.MisraE0 := inferInstance
-- misra-e0: cardinality-aleph-one = true
public theorem cert4813f6bfed93b8f3 : Cardinal.mk TopologyByExample.MisraE0 = Cardinal.aleph 1 :=
    TopologyByExample.MisraE0.cardinality
-- misra-e0: cardinality-at-most-2-to-c = true
public theorem certaea800538c2a6191 : Cardinal.mk TopologyByExample.MisraE0 ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.MisraE0.cardinality
-- misra-e0: cardinality-at-most-c = true
public theorem cert5917ad048edbd5a0 : Cardinal.mk TopologyByExample.MisraE0 ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.MisraE0.cardinality
-- Case 1 of misra-e0/cardinality-c: ch → cardinality-c = true
public theorem certfdfdec5f9eff7893 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.MisraE0 = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.MisraE0.cardinality
-- Case 2 of misra-e0/cardinality-c: ~ch → cardinality-c = false
public theorem cert37e27155cb63c9ac : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.MisraE0 = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.MisraE0.cardinality
-- Case 1 of misra-e0/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert2a94b2208e942e3a : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.MisraE0 < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.MisraE0.cardinality
-- Case 2 of misra-e0/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert4297a05d85d291e7 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.MisraE0 < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.MisraE0.cardinality
-- misra-e0: countable-chain-condition = false
public theorem certe4d95f1375172829 : ¬(∀ S : Set (Set TopologyByExample.MisraE0), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MisraE0.not_countableChainCondition
-- misra-e0: countably-paracompact = false
public theorem cert688fbf2f008cf01a : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) :=
    TopologyByExample.MisraE0.not_countablyParacompactSpace
-- misra-e0: metacompact = true
public theorem certf702757f2a51a409 : TopologyByExample.MetacompactSpace TopologyByExample.MisraE0 :=
    inferInstance
-- misra-e0: p-space = true
public theorem cert9d5b68fbe72656d4 : TopologyByExample.PSpace TopologyByExample.MisraE0 :=
    inferInstance
-- misra-e0: pseudocompact = false
public theorem certd57e9fac24dc0c2e : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.MisraE0) :=
    TopologyByExample.MisraE0.not_pseudocompactSpace
-- misra-e0: scattered = true
public theorem certf8b5e921890a5265 : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 :=
    inferInstance
-- misra-e0: semiregular = true
public theorem cert06d8fd1450655c1d : TopologyByExample.SemiregularSpace TopologyByExample.MisraE0 :=
    inferInstance
-- misra-e0: t2 = true
public theorem certed2c363b2210b14c : T2Space TopologyByExample.MisraE0 :=
    inferInstance
-- misra-e0: urysohn = false
public theorem certc555b0f8de9f7331 : ¬(T25Space TopologyByExample.MisraE0) :=
    TopologyByExample.MisraE0.not_t25Space
-- Result misra-e0/cardinality: Cardinality
noncomputable example := @TopologyByExample.MisraE0.cardinality
assert_standard_axioms TopologyByExample.MisraE0.cardinality
-- Condition nonempty of misra-e0
public theorem cert1c8b195426168382 : Nonempty TopologyByExample.MisraE0 :=
    inferInstance
-- mixed-ray
noncomputable example : TopologicalSpace TopologyByExample.MixedRay := inferInstance
-- mixed-ray: arc-connected = true
public theorem cert76d9eb825df1df4c : TopologyByExample.ArcConnectedSpace TopologyByExample.MixedRay :=
    inferInstance
-- mixed-ray: coherent = true
public theorem cert9c48b8e55d8fedd9 : TopologyByExample.CoherentSpace TopologyByExample.MixedRay :=
    TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.coherentSpace
-- mixed-ray: completely-normal = true
public theorem certe436d6835c8e8b06 : CompletelyNormalSpace TopologyByExample.MixedRay :=
    inferInstance
-- mixed-ray: countably-metacompact = false
public theorem certf058d531d4e0f06f : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.MixedRay) :=
    TopologyByExample.MixedRay.not_countablyMetacompactSpace
-- mixed-ray: has-closed-point = true
public theorem cert9c9a4a0e7408c2b9 : TopologyByExample.HasClosedPoint TopologyByExample.MixedRay :=
    inferInstance
-- mixed-ray: has-countable-dispersion-set = false
public theorem cert2156de38139ba7f0 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.MixedRay) :=
    TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.not_hasCountableDispersionSet
-- mixed-ray: limit-point-compact = false
public theorem cert73d212c9b9fbecc4 : ¬(∀ s : Set TopologyByExample.MixedRay, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.not_limitPointCompact
-- mixed-ray: locally-arc-connected = true
public theorem cert6dafbdba529cd09b : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MixedRay :=
    inferInstance
-- mixed-ray: locally-compact = true
public theorem cert73ca5899891888ff : LocallyCompactSpace TopologyByExample.MixedRay :=
    TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.locallyCompactSpace
-- mixed-ray: locally-relatively-compact = false
public theorem cert24d37ce4dee37bec : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.MixedRay) :=
    TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.not_locallyRelativelyCompactSpace
-- mixed-ray: second-category = true
public theorem certe3be6b5f504494e4 : ¬ IsMeagre (Set.univ : Set TopologyByExample.MixedRay) :=
    TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.not_isMeagre_univ
-- mixed-ray: second-countable = true
public theorem cert541622318401e3db : SecondCountableTopology TopologyByExample.MixedRay :=
    TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.secondCountableTopology
-- mixed-ray: semiregular = false
public theorem cert7834d8de65e9297f : ¬(TopologyByExample.SemiregularSpace TopologyByExample.MixedRay) :=
    TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.not_semiregularSpace
-- mixed-ray: t0 = true
public theorem cert19058894121ae380 : T0Space TopologyByExample.MixedRay :=
    inferInstance
-- mixed-ray: t1 = false
public theorem cert32fa70af0eeda83d : ¬(T1Space TopologyByExample.MixedRay) :=
    TopologyByExample.MixedRay.not_t1Space
-- Condition nonempty of mixed-ray
public theorem cert2f4911c0de733f1c : Nonempty TopologyByExample.MixedRay :=
    inferInstance
-- Condition nontrivial of mixed-ray
public theorem certb8d2deec848fc348 : Nontrivial TopologyByExample.MixedRay :=
    inferInstance
-- nat-upper-alexandrov
noncomputable example : TopologicalSpace TopologyByExample.NatUpperSpace := inferInstance
-- nat-upper-alexandrov: alexandrov = true
public theorem cert4973c4dfa488dbb7 : AlexandrovDiscrete TopologyByExample.NatUpperSpace :=
    inferInstance
-- nat-upper-alexandrov: baire = false
public theorem certb7489c20a21371b9 : ¬(BaireSpace TopologyByExample.NatUpperSpace) :=
    TopologyByExample.NatUpperSpace.not_baireSpace
-- nat-upper-alexandrov: completely-normal = true
public theorem certa2233c7a15fbdb25 : CompletelyNormalSpace TopologyByExample.NatUpperSpace :=
    TopologyByExample.natUpperSpace_completelyNormalSpace
-- nat-upper-alexandrov: countable = true
public theorem cert521fe4c37d2bf36e : Countable TopologyByExample.NatUpperSpace :=
    inferInstance
-- nat-upper-alexandrov: d-space = false
public theorem certdb9fa6c0847c916a : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) :=
    TopologyByExample.NatUpperSpace.not_dSpace
-- nat-upper-alexandrov: finite = false
public theorem certace9a680f1e274ed : ¬(Finite TopologyByExample.NatUpperSpace) :=
    TopologyByExample.NatUpperSpace.not_finite
-- nat-upper-alexandrov: hyperconnected = true
public theorem certf86309dc2386239d : PreirreducibleSpace TopologyByExample.NatUpperSpace :=
    TopologyByExample.NatUpperSpace.preirreducibleSpace
-- nat-upper-alexandrov: noetherian = true
public theorem certe43dc0fb771a6898 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace :=
    inferInstance
-- nat-upper-alexandrov: scott = true
public theorem certf91cdc302acb9820 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace :=
    inferInstance
-- nat-upper-alexandrov: t0 = true
public theorem certb0ab3da337cbb1fd : T0Space TopologyByExample.NatUpperSpace :=
    inferInstance
-- nat-upper-alexandrov: t1 = false
public theorem certe4575f0e5edda6ee : ¬(T1Space TopologyByExample.NatUpperSpace) :=
    TopologyByExample.NatUpperSpace.not_t1Space
-- nat-upper-alexandrov: ultraconnected = true
public theorem certbde381bab0567d79 : TopologyByExample.UltraconnectedSpace TopologyByExample.NatUpperSpace :=
    TopologyByExample.NatUpperSpace.ultraconnectedSpace
-- Condition nonempty of nat-upper-alexandrov
public theorem cert1d0c2e37d99ac41e : Nonempty TopologyByExample.NatUpperSpace :=
    inferInstance
-- nyikos-bella-ch-radial-connected
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) := inferInstance
-- nyikos-bella-ch-radial-connected: cardinality-at-most-c = true
public theorem cert02f75715e5322888 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) ≤ Cardinal.continuum :=
    TopologyByExample.NyikosBellaChRadialConnected.cardinalityAtMostContinuum required_pos_ch
-- nyikos-bella-ch-radial-connected: compact = true
public theorem cert14a8ede283c78192 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadialConnected.compactSpace required_pos_ch
-- nyikos-bella-ch-radial-connected: completely-normal = false
public theorem cert3e4cff81a550eea6 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch)) :=
    TopologyByExample.NyikosBellaChRadialConnected.not_completelyNormalSpace required_pos_ch
-- nyikos-bella-ch-radial-connected: connected = true
public theorem cert082b0819976d15c2 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PreconnectedSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadialConnected.preconnectedSpace required_pos_ch
-- nyikos-bella-ch-radial-connected: countable-tightness = false
public theorem certc25841666383de57 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch)) :=
    TopologyByExample.NyikosBellaChRadialConnected.not_countablyTightSpace required_pos_ch
-- nyikos-bella-ch-radial-connected: has-countable-dispersion-set = false
public theorem cert1b498908790643b1 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster3MainClosures.nyikosBellaChRadialConnected_not_hasCountableDispersionSet required_pos_ch
-- nyikos-bella-ch-radial-connected: locally-connected = false
public theorem certd4f7e7671a43752c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(LocallyConnectedSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch)) :=
    TopologyByExample.MediumCluster3MainClosures.nyikosBellaChRadialConnected_not_locallyConnectedSpace required_pos_ch
-- nyikos-bella-ch-radial-connected: path-connected = true
public theorem certec2a74d3f6cd912d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.PathPreconnectedSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.MediumCluster3MainClosures.nyikosBellaChRadialConnected_pathPreconnectedSpace required_pos_ch
-- nyikos-bella-ch-radial-connected: radial = true
public theorem cert56ba3aa44efc8ca0 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.RadialSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadialConnected.radialSpace required_pos_ch
-- nyikos-bella-ch-radial-connected: separable = true
public theorem cert70ad1695b580681b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadialConnected.separableSpace required_pos_ch
-- nyikos-bella-ch-radial-connected: t2 = true
public theorem cert2bd9a8bd59e7c32e (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadialConnected.t2Space required_pos_ch
-- nyikos-bella-ch-radial-connected: weight-at-most-c = true
public theorem certb4ed72fd948a473a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadialConnected.weightAtMostContinuum required_pos_ch
-- Condition nonempty of nyikos-bella-ch-radial-connected
public theorem cert67ef4cbf1ba0bdac (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadialConnected.nonempty required_pos_ch
-- Condition nontrivial of nyikos-bella-ch-radial-connected
public theorem certa99a81e9811c73a5 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.NyikosBellaChRadialConnected.Space required_pos_ch) :=
    TopologyByExample.NyikosBellaChRadialConnected.nontrivial required_pos_ch
-- nyikos-diamond-dowker
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.NyikosDowker.Space required_pos_diamond) := inferInstance
-- nyikos-diamond-dowker: cardinality-c = true
public theorem cert40f6d6c64613b2eb (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.NyikosDowker.Space required_pos_diamond) = Cardinal.continuum :=
    by exact TopologyByExample.NyikosDowker.cardinal_space_continuum required_pos_diamond
-- nyikos-diamond-dowker: completely-normal = true
public theorem cert7dc4596f1c510cd9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- nyikos-diamond-dowker: countably-metacompact = false
public theorem cert3ce29b4e769254db (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosDowker.Space required_pos_diamond)) :=
    by exact TopologyByExample.NyikosDowker.physical_not_countablyMetacompactSpace _ _
-- nyikos-diamond-dowker: first-countable = true
public theorem certf78acadc0740b0a1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- nyikos-diamond-dowker: scattered = true
public theorem cert1a7f7d9198f4a011 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- nyikos-diamond-dowker: separable = true
public theorem cert3a574c8257a5d2ef (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- nyikos-diamond-dowker: t2 = true
public theorem certeaee7a3d004b0687 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- nyikos-diamond-dowker: weakly-locally-compact = true
public theorem certa80e49e93c2118bd (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : WeaklyLocallyCompactSpace (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- nyikos-diamond-dowker: zero-dimensional = true
public theorem cert0fd49180a7aab1aa (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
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
public theorem cert7ce597cc8e731bc9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of nyikos-diamond-dowker
public theorem cert63c0f31fba104d0a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.NyikosDowker.Space required_pos_diamond) :=
    inferInstance
-- omega-one-tail-half-disc-plus-point
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint := inferInstance
-- omega-one-tail-half-disc-plus-point: arc-connected = false
public theorem certc580be680c8800c1 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.not_arcConnectedSpace
-- omega-one-tail-half-disc-plus-point: biconnected = false
public theorem cert9e88eeeca329adea : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.not_biconnectedSpace
-- omega-one-tail-half-disc-plus-point: cardinality-c = true
public theorem certaf2d18de49d4fb6a : Cardinal.mk TopologyByExample.OmegaOneTailHalfDiscPlusPoint = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.HalfDiscPlusPoint.card_c
-- omega-one-tail-half-disc-plus-point: coherent = true
public theorem cert78e771e7fbc493e9 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.RightOrderOmegaOneTailClosures.HalfDiscPlusPoint.coherent
-- omega-one-tail-half-disc-plus-point: compact = false
public theorem certccbcfce2c59b14ae : ¬(CompactSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.not_compactSpace
-- omega-one-tail-half-disc-plus-point: completely-normal = false
public theorem cert228949ba1832bd8e : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.not_completelyNormalSpace
-- omega-one-tail-half-disc-plus-point: contractible = true
public theorem cert615272de22a32597 : ContractibleSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-half-disc-plus-point: countably-compact = true
public theorem certeba355e4a56f4c6c : CountablyCompactSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.countablyCompactSpace
-- omega-one-tail-half-disc-plus-point: extremally-disconnected = false
public theorem certbd117436f338a771 : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.HalfDiscPlusPoint.not_extremallyDisconnected
-- omega-one-tail-half-disc-plus-point: finitely-many-orbits = false
public theorem certf280923db1cd993a : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-half-disc-plus-point: first-countable = true
public theorem certf118946d2b106eec : FirstCountableTopology TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.RightOrderOmegaOneTailClosures.HalfDiscPlusPoint.firstCountable
-- omega-one-tail-half-disc-plus-point: h-space = true
public theorem cert315b30658b3f5181 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-half-disc-plus-point: has-countable-dispersion-set = false
public theorem certc1b0bfb2db4d4fab : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-half-disc-plus-point: homeomorphism-fixed-point-property = true
public theorem certbfa8787159353414 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-half-disc-plus-point: locally-compact = false
public theorem cert55fc6796114cf2e1 : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.HalfDiscPlusPoint.not_locallyCompact
-- omega-one-tail-half-disc-plus-point: locally-path-connected = true
public theorem cert0830f4c93c190f60 : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.locallyPathConnectedSpace
-- omega-one-tail-half-disc-plus-point: locally-relatively-compact = false
public theorem certe182b8c396178e36 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-half-disc-plus-point: omega-bounded = false
public theorem cert3397f34150527947 : ¬(∀ s : Set TopologyByExample.OmegaOneTailHalfDiscPlusPoint, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-half-disc-plus-point: scattered = false
public theorem cert1835b0c40444645c : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.not_scatteredSpace
-- omega-one-tail-half-disc-plus-point: second-category = true
public theorem cert5abb913ae800f796 : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.HalfDiscPlusPoint.secondCategory
-- omega-one-tail-half-disc-plus-point: semiregular = false
public theorem cert0fb1327067fb97e0 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-half-disc-plus-point: separable = true
public theorem cert060627801befe4da : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.RightOrderOmegaOneTailClosures.HalfDiscPlusPoint.separable
-- omega-one-tail-half-disc-plus-point: sequentially-compact = true
public theorem certc0fc60b69e810a91 : SeqCompactSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-half-disc-plus-point: t0 = true
public theorem cert8132093af9a812b6 : T0Space TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.t0Space
-- omega-one-tail-half-disc-plus-point: ultraconnected = true
public theorem cert162174a0541899c3 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.ultraconnectedSpace
-- omega-one-tail-half-disc-plus-point: weakly-locally-compact = true
public theorem cert7c1cab141cf9d715 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-half-disc-plus-point: lindelof = false
public theorem cert8f42062459ef2dde : ¬(LindelofSpace TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofDegree_tail.ge))
-- omega-one-tail-half-disc-plus-point: countable-spread = false
public theorem cert85714dfb8f3e2274 : ¬(TopologyByExample.CountableSpread TopologyByExample.OmegaOneTailHalfDiscPlusPoint) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.spread_tail_halfDiscPlusPoint))
-- Condition nonempty of omega-one-tail-half-disc-plus-point
public theorem cert737361f909c84963 : Nonempty TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.nonempty
-- Condition nontrivial of omega-one-tail-half-disc-plus-point
public theorem certf6e7203194bb4f49 : Nontrivial TopologyByExample.OmegaOneTailHalfDiscPlusPoint :=
    TopologyByExample.OmegaOneTailHalfDiscPlusPoint.nontrivial
-- omega-one-tail-hewitt-star-indiscrete-loop
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop := inferInstance
-- omega-one-tail-hewitt-star-indiscrete-loop: arc-connected = true
public theorem certd7d46301dc62edbf : TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.arcConnectedSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: biconnected = false
public theorem cert5b7dbc35dc337a18 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.not_biconnectedSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: cardinality-c = true
public theorem cert782fefef9fc524ec : Cardinal.mk TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHewittStarIndiscreteLoop.card_c
-- omega-one-tail-hewitt-star-indiscrete-loop: coherent = true
public theorem cert86f39134b3387d9f : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHewittStarIndiscreteLoop.coherent
-- omega-one-tail-hewitt-star-indiscrete-loop: compact = false
public theorem cert81b3a360a7f01406 : ¬(CompactSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.not_compactSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: completely-normal = false
public theorem cert98c60d9fc27f4fb6 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.not_completelyNormalSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: contractible = true
public theorem cert64aaa19891283cf3 : ContractibleSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-hewitt-star-indiscrete-loop: countable-chain-condition = false
public theorem cert4b69b52cfd3dbeb1 : ¬(∀ S : Set (Set TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHewittStarIndiscreteLoop.not_ccc
-- omega-one-tail-hewitt-star-indiscrete-loop: countably-compact = true
public theorem cert546599c2237a843d : CountablyCompactSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.countablyCompactSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: extremally-disconnected = false
public theorem cert199c40373cf9669d : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHewittStarIndiscreteLoop.not_extremallyDisconnected
-- omega-one-tail-hewitt-star-indiscrete-loop: finitely-many-orbits = false
public theorem certa39ae75292dec8a5 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-hewitt-star-indiscrete-loop: frechet-urysohn = false
public theorem cert6f7097af4f4a1aec : ¬(FrechetUrysohnSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHewittStarIndiscreteLoop.not_frechetUrysohn
-- omega-one-tail-hewitt-star-indiscrete-loop: h-space = true
public theorem cert5039c50b7328caf6 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: has-countable-dispersion-set = false
public theorem cert17c578ba5c95d03c : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-hewitt-star-indiscrete-loop: homeomorphism-fixed-point-property = true
public theorem certe146c55c02b3849d : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-hewitt-star-indiscrete-loop: locally-arc-connected = false
public theorem cert15e42d3664bf9806 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.not_locallyArcConnectedSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: locally-compact = false
public theorem cert3500262b44a12693 : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHewittStarIndiscreteLoop.not_locallyCompact
-- omega-one-tail-hewitt-star-indiscrete-loop: locally-path-connected = true
public theorem certd4a0fb85d25e33bb : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.locallyPathConnectedSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: locally-relatively-compact = false
public theorem cert7c0f8ead065877a1 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: omega-bounded = false
public theorem certa5db48e7086498db : ¬(∀ s : Set TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-hewitt-star-indiscrete-loop: regular = false
public theorem cert5961ec5a092df85f : ¬(RegularSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.not_regularSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: second-category = false
public theorem certfa4c4d8fe9b05a50 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop)) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHewittStarIndiscreteLoop.not_secondCategory
-- omega-one-tail-hewitt-star-indiscrete-loop: semiregular = false
public theorem certba9287bf7437583c : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: sequential = true
public theorem certfacca495aa0dc18d : SequentialSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailHewittStarIndiscreteLoop.sequential
-- omega-one-tail-hewitt-star-indiscrete-loop: sequentially-compact = true
public theorem certbc6c82acfc89cde6 : SeqCompactSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-hewitt-star-indiscrete-loop: t0 = false
public theorem cert8603ddab5da959d7 : ¬(T0Space TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.not_t0Space
-- omega-one-tail-hewitt-star-indiscrete-loop: ultraconnected = true
public theorem cert9f57e367b18ac0a2 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.ultraconnectedSpace
-- omega-one-tail-hewitt-star-indiscrete-loop: weakly-locally-compact = true
public theorem cert0bd68166078000ac : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-hewitt-star-indiscrete-loop: lindelof = false
public theorem cert0194c02def3b1fc4 : ¬(LindelofSpace TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofDegree_tail.ge))
-- Condition nonempty of omega-one-tail-hewitt-star-indiscrete-loop
public theorem certb9e2f31b0f1ae9a9 : Nonempty TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.nonempty
-- Condition nontrivial of omega-one-tail-hewitt-star-indiscrete-loop
public theorem cert394f2034707a7ff5 : Nontrivial TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop :=
    TopologyByExample.OmegaOneTailHewittStarIndiscreteLoop.nontrivial
-- omega-one-tail-novak
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailNovak := inferInstance
-- omega-one-tail-novak: arc-connected = false
public theorem cert1ba5066163580c1b : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.OmegaOneTailNovak.not_arcConnectedSpace
-- omega-one-tail-novak: biconnected = false
public theorem cert1889b2a1e9f4523e : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.OmegaOneTailNovak.not_biconnectedSpace
-- omega-one-tail-novak: cardinality-at-most-2-to-c = true
public theorem cert29ed1fb8587ded8d : Cardinal.mk TopologyByExample.OmegaOneTailNovak ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailNovak.card_at_most_2_to_c
-- omega-one-tail-novak: cardinality-c = false
public theorem cert80aafefbd9259cdf : ¬(Cardinal.mk TopologyByExample.OmegaOneTailNovak = Cardinal.continuum) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailNovak.not_card_c
-- omega-one-tail-novak: cardinality-less-than-c = false
public theorem certe3328d945e8cbc25 : ¬(Cardinal.mk TopologyByExample.OmegaOneTailNovak < Cardinal.continuum) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailNovak.not_card_lt_c
-- omega-one-tail-novak: coherent = true
public theorem cert37f7d28e8fca9c80 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailNovak.coherent
-- omega-one-tail-novak: compact = false
public theorem certbbd2608c5cca47c5 : ¬(CompactSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.OmegaOneTailNovak.not_compactSpace
-- omega-one-tail-novak: completely-normal = false
public theorem cert5fd852c36ef2c4a8 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.OmegaOneTailNovak.not_completelyNormalSpace
-- omega-one-tail-novak: contractible = true
public theorem cert7811bcc4a30a5e3e : ContractibleSpace TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-novak: countable-tightness = false
public theorem cert044f75749c1c23f4 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailNovak.not_countablyTight
-- omega-one-tail-novak: countably-compact = true
public theorem certf70b826a4774b46e : CountablyCompactSpace TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.OmegaOneTailNovak.countablyCompactSpace
-- omega-one-tail-novak: finitely-many-orbits = false
public theorem certece17459299218d4 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-novak: h-space = true
public theorem cert2c0de41c7c5d9f9a : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-novak: has-countable-dispersion-set = false
public theorem certb07c104015467d2b : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-novak: homeomorphism-fixed-point-property = true
public theorem cert7fe5e751a1f722d2 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-novak: locally-compact = false
public theorem certf657cb37e989d4aa : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailNovak.not_locallyCompact
-- omega-one-tail-novak: locally-connected = false
public theorem cert305052c389296959 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.OmegaOneTailNovak.not_locallyConnectedSpace
-- omega-one-tail-novak: locally-relatively-compact = false
public theorem cert430876da240eac6b : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-novak: omega-bounded = false
public theorem cert7dea2905b9ed95ae : ¬(∀ s : Set TopologyByExample.OmegaOneTailNovak, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-novak: scattered = false
public theorem certd1909f0733c332c6 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.OmegaOneTailNovak.not_scatteredSpace
-- omega-one-tail-novak: second-category = true
public theorem cert50d141c1c8e4c831 : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailNovak.secondCategory
-- omega-one-tail-novak: semiregular = false
public theorem cert6feeb818545dbce2 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailNovak) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-novak: separable = true
public theorem certfca7b33d08bd03e2 : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailNovak.separable
-- omega-one-tail-novak: sequentially-compact = true
public theorem certff1fbaef3f4399c3 : SeqCompactSpace TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-novak: t0 = true
public theorem cert602978d068550e6e : T0Space TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.OmegaOneTailNovak.t0Space
-- omega-one-tail-novak: ultraconnected = true
public theorem cert4a64ebdd757d11c6 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.OmegaOneTailNovak.ultraconnectedSpace
-- omega-one-tail-novak: weakly-locally-compact = true
public theorem cert31d65f268740d125 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-novak: lindelof = false
public theorem cert887669cbba0d7308 : ¬(LindelofSpace TopologyByExample.OmegaOneTailNovak) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.lindelofDegree_tail.ge))
-- omega-one-tail-novak: cardinality-2-to-c = true
public theorem cert86adeedc99b6a8ad : Cardinal.mk TopologyByExample.OmegaOneTailNovak = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.tailNovak_size
-- omega-one-tail-novak: weight-at-most-c = true
public theorem cert4c6ba98d4fa84325 : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.tailNovak_weight)
-- omega-one-tail-novak: countable-spread = false
public theorem cert5a57986b5c5a83d5 : ¬(TopologyByExample.CountableSpread TopologyByExample.OmegaOneTailNovak) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.tailNovak_spread))
-- omega-one-tail-novak: countable-pi-character = true
public theorem certcbbe28a9696f9e6f : TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.tailNovak_piCharacter (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- Condition nonempty of omega-one-tail-novak
public theorem cert4189acc81607cb6b : Nonempty TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.OmegaOneTailNovak.nonempty
-- Condition nontrivial of omega-one-tail-novak
public theorem certc38cda848d7c4909 : Nontrivial TopologyByExample.OmegaOneTailNovak :=
    TopologyByExample.OmegaOneTailNovak.nontrivial
-- omega-one-tail-omega-one
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailOmegaOne := inferInstance
-- omega-one-tail-omega-one: biconnected = false
public theorem cert25bdae584d70ec26 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
    TopologyByExample.OmegaOneTailOmegaOne.not_biconnectedSpace
-- omega-one-tail-omega-one: cardinality-at-most-2-to-c = true
public theorem cert17c8a4ac7cae8af7 : Cardinal.mk TopologyByExample.OmegaOneTailOmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.card_at_most_2_to_c
-- Case 1 of omega-one-tail-omega-one/cardinality-c: ch → cardinality-c = true
public theorem cert0b80e961ae64e6f1 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTailOmegaOne = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.cardinal_aleph_one
-- Case 2 of omega-one-tail-omega-one/cardinality-c: ~ch → cardinality-c = false
public theorem cert81283764ce7a646f : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailOmegaOne = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.cardinal_aleph_one
-- Case 1 of omega-one-tail-omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert5bb340dcc18ba16a : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailOmegaOne < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.cardinal_aleph_one
-- Case 2 of omega-one-tail-omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert32c2175dbadad824 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTailOmegaOne < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.cardinal_aleph_one
-- omega-one-tail-omega-one: coherent = true
public theorem certb2cd4d532ac313bb : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.coherent
-- omega-one-tail-omega-one: compact = false
public theorem certa1fcf6bbb1c88df5 : ¬(CompactSpace TopologyByExample.OmegaOneTailOmegaOne) :=
    TopologyByExample.OmegaOneTailOmegaOne.not_compactSpace
-- omega-one-tail-omega-one: completely-normal = true
public theorem cert5226e7a544709ca3 : CompletelyNormalSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OmegaOneTailOmegaOne.completelyNormalSpace
-- omega-one-tail-omega-one: contractible = true
public theorem cert447c7623746670a5 : ContractibleSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-omega-one: countable-chain-condition = false
public theorem cert7894f4ffa03e557e : ¬(∀ S : Set (Set TopologyByExample.OmegaOneTailOmegaOne), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.not_ccc
-- omega-one-tail-omega-one: countably-compact = true
public theorem cert10bf85c6ec5a83ce : CountablyCompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OmegaOneTailOmegaOne.countablyCompactSpace
-- omega-one-tail-omega-one: finitely-many-orbits = false
public theorem certf688b5a77a3b49bc : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-omega-one: first-countable = true
public theorem certb110d06f0cc513ba : FirstCountableTopology TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.firstCountable
-- omega-one-tail-omega-one: h-space = true
public theorem certdb3ca248abf41d29 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-omega-one: has-countable-dispersion-set = false
public theorem certd14525cc5add6e94 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-omega-one: homeomorphism-fixed-point-property = true
public theorem cert2b4a71622ad600bb : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-omega-one: locally-compact = true
public theorem certd88f6cdb3dc602c5 : LocallyCompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailOmegaOne.locallyCompact
-- omega-one-tail-omega-one: locally-connected = false
public theorem cert61a8088e066bbba8 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
    TopologyByExample.OmegaOneTailOmegaOne.not_locallyConnectedSpace
-- omega-one-tail-omega-one: locally-relatively-compact = false
public theorem cert56186bb6f2a40339 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-omega-one: omega-bounded = false
public theorem cert0e307527ceacde28 : ¬(∀ s : Set TopologyByExample.OmegaOneTailOmegaOne, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-omega-one: scattered = true
public theorem cert9cfd88d71b2b9bb4 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OmegaOneTailOmegaOne.scatteredSpace
-- omega-one-tail-omega-one: semiregular = false
public theorem cert25d3c0aec38023fa : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailOmegaOne) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-omega-one: sequentially-compact = true
public theorem cert2787195e119357f3 : SeqCompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-omega-one: t0 = true
public theorem cert820fcdbf29b5115b : T0Space TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OmegaOneTailOmegaOne.t0Space
-- omega-one-tail-omega-one: ultraconnected = true
public theorem certe219d8642dd51738 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OmegaOneTailOmegaOne.ultraconnectedSpace
-- omega-one-tail-omega-one: weakly-locally-compact = true
public theorem cert73a49ef98ce3b83e : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-omega-one: cardinality-aleph-one = true
public theorem cert4bf7eadeb9cdec2a : Cardinal.mk TopologyByExample.OmegaOneTailOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_tail_omegaOne
-- Condition nonempty of omega-one-tail-omega-one
public theorem certe083e80e4cc0f2fc : Nonempty TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OmegaOneTailOmegaOne.nonempty
-- Condition nontrivial of omega-one-tail-omega-one
public theorem cert79987bab01dbfed5 : Nontrivial TopologyByExample.OmegaOneTailOmegaOne :=
    TopologyByExample.OmegaOneTailOmegaOne.nontrivial
-- opc-punctured-open-interval
noncomputable example : TopologicalSpace (OnePoint (ℝ ⊕ ℝ)) := inferInstance
-- opc-punctured-open-interval: arc-connected = true
public theorem certa5712d1e04e55393 : TopologyByExample.ArcConnectedSpace (OnePoint (ℝ ⊕ ℝ)) :=
    TopologyByExample.CoreOnePointTransfers.arcConnectedSpace_onePoint_real_sum
-- Condition nonempty of opc-punctured-open-interval
public theorem certfeb13915349640b4 : Nonempty (OnePoint (ℝ ⊕ ℝ)) :=
    inferInstance
-- open-extension-rigid-tree-layer
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension TopologyByExample.RigidTreeLayer.X) := inferInstance
-- Condition nonempty of open-extension-rigid-tree-layer
public theorem cert035c396f466f3275 : Nonempty (TopologyByExample.OpenExtension TopologyByExample.RigidTreeLayer.X) :=
    inferInstance
-- point-plus-sierpinski
noncomputable example : TopologicalSpace (Unit ⊕ Prop) := inferInstance
-- point-plus-sierpinski: almost-discrete = true
public theorem cert02d03837c82fe6c5 : TopologyByExample.AlmostDiscreteSpace (Unit ⊕ Prop) :=
    TopologyByExample.point_sierpinski_almost
-- point-plus-sierpinski: at-least-four-points = false
public theorem cert470569bc386886e1 : ¬(4 ≤ Cardinal.mk (Unit ⊕ Prop)) :=
    TopologyByExample.SmallCardinalities.not_four (TopologyByExample.SmallCardinalities.sum_three Cardinal.mk_Prop)
-- point-plus-sierpinski: at-least-three-points = true
public theorem cert705d7217e92bd7a5 : 3 ≤ Cardinal.mk (Unit ⊕ Prop) :=
    (TopologyByExample.SmallCardinalities.sum_three Cardinal.mk_Prop).ge
-- polish-biconnected-vl
noncomputable example (required_pos_vidnyanszky_2d_coanalytic_2d_induction : TopologyByExample.VidnyanszkyCoanalyticInduction) : TopologicalSpace (TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction) := inferInstance
-- polish-biconnected-vl: biconnected = true
public theorem certadadea8bcf309a3c (required_pos_vidnyanszky_2d_coanalytic_2d_induction : TopologyByExample.VidnyanszkyCoanalyticInduction) : TopologyByExample.BiconnectedSpace (TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction) :=
    TopologyByExample.PolishBiconnectedVL.Space.biconnectedSpace required_pos_vidnyanszky_2d_coanalytic_2d_induction
-- polish-biconnected-vl: completely-metrizable = true
public theorem cert6e7a02e64d53cbcc (required_pos_vidnyanszky_2d_coanalytic_2d_induction : TopologyByExample.VidnyanszkyCoanalyticInduction) : TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction) :=
    TopologyByExample.PolishBiconnectedVL.Space.isCompletelyMetrizableSpace required_pos_vidnyanszky_2d_coanalytic_2d_induction
-- polish-biconnected-vl: has-countable-dispersion-set = true
public theorem cert61b83fe2028f391c (required_pos_vidnyanszky_2d_coanalytic_2d_induction : TopologyByExample.VidnyanszkyCoanalyticInduction) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction) :=
    TopologyByExample.PolishBiconnectedVL.Space.hasCountableDispersionSet required_pos_vidnyanszky_2d_coanalytic_2d_induction
-- polish-biconnected-vl: has-dispersion-point = false
public theorem certe8f271be419db3e6 (required_pos_vidnyanszky_2d_coanalytic_2d_induction : TopologyByExample.VidnyanszkyCoanalyticInduction) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction)) :=
    TopologyByExample.PolishBiconnectedVL.Space.not_hasDispersionPoint required_pos_vidnyanszky_2d_coanalytic_2d_induction
-- polish-biconnected-vl: separable = true
public theorem cert089d749cafe0147e (required_pos_vidnyanszky_2d_coanalytic_2d_induction : TopologyByExample.VidnyanszkyCoanalyticInduction) : TopologicalSpace.SeparableSpace (TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction) :=
    TopologyByExample.PolishBiconnectedVL.Space.separableSpace required_pos_vidnyanszky_2d_coanalytic_2d_induction
-- Condition nonempty of polish-biconnected-vl
public theorem certee51b094590aa3db (required_pos_vidnyanszky_2d_coanalytic_2d_induction : TopologyByExample.VidnyanszkyCoanalyticInduction) : Nonempty (TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction) :=
    TopologyByExample.PolishBiconnectedVL.Space.nonempty required_pos_vidnyanszky_2d_coanalytic_2d_induction
-- Condition nontrivial of polish-biconnected-vl
public theorem cert9e302892dbbe2f0a (required_pos_vidnyanszky_2d_coanalytic_2d_induction : TopologyByExample.VidnyanszkyCoanalyticInduction) : Nontrivial (TopologyByExample.PolishBiconnectedVL.Space required_pos_vidnyanszky_2d_coanalytic_2d_induction) :=
    TopologyByExample.PolishBiconnectedVL.Space.nontrivial required_pos_vidnyanszky_2d_coanalytic_2d_induction
-- post-office-metric
noncomputable example : TopologicalSpace TopologyByExample.PostOfficeMetric := inferInstance
-- post-office-metric: almost-discrete = true
public theorem cert52799bd7d30c6903 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.PostOfficeMetric :=
    TopologyByExample.PostOfficeMetric.instAlmostDiscreteSpace
-- post-office-metric: cardinality-c = true
public theorem cert766b925a5b11ab67 : Cardinal.mk TopologyByExample.PostOfficeMetric = Cardinal.continuum :=
    Cardinal.mk_complex
-- post-office-metric: closed-discrete-continuum = true
public theorem certaac4572d5bb4496b : ∃ s : Set TopologyByExample.PostOfficeMetric, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.PostOfficeMetric.exists_closed_discrete_continuum_le
-- post-office-metric: locally-countable = false
public theorem certed46dbc8067a9418 : ¬(TopologyByExample.LocallyCountableSpace TopologyByExample.PostOfficeMetric) :=
    TopologyByExample.PostOfficeMetric.not_locallyCountable
-- post-office-metric: metrizable = true
public theorem cert715f8ce72176042f : TopologicalSpace.MetrizableSpace TopologyByExample.PostOfficeMetric :=
    inferInstance
-- post-office-metric: separable-compression = true
public theorem certb2922b6570fa79a6 : TopologyByExample.SeparableCompression TopologyByExample.PostOfficeMetric :=
    TopologyByExample.SeparableCompression.post
-- post-office-metric: weakly-locally-compact = false
public theorem certec873a8cd1c780bc : ¬(WeaklyLocallyCompactSpace TopologyByExample.PostOfficeMetric) :=
    TopologyByExample.PostOfficeMetric.not_weaklyLocallyCompactSpace
-- post-office-metric: zero-dimensional = true
public theorem certe22a0ffd177520c1 : ZeroDimensionalSpace TopologyByExample.PostOfficeMetric :=
    TopologyByExample.PostOfficeMetric.zeroDimensionalSpace
-- Condition nonempty of post-office-metric
public theorem cert4835c3f870ae2293 : Nonempty TopologyByExample.PostOfficeMetric :=
    inferInstance
-- pseudo-arc
noncomputable example : TopologicalSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
-- pseudo-arc: biconnected = false
public theorem cert7dafcdbd36758998 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
    TopologyByExample.PseudoArcConstruction.not_biconnected
-- pseudo-arc: compact = true
public theorem cert4001d4690928cd9d : CompactSpace TopologyByExample.PseudoArcConstruction.Space :=
    inferInstance
-- pseudo-arc: connected = true
public theorem cert09ecc56aa45de648 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space :=
    inferInstance
-- pseudo-arc: dim-at-most-one = true
public theorem cert369da4a068c84842 : TopologyByExample.DimAtMostOneSpace TopologyByExample.PseudoArcConstruction.Space :=
    TopologyByExample.PolishSpaces.pseudoArc_dimAtMostOne
-- pseudo-arc: embeddable-in-euclidean-space = true
public theorem cert7079f6f3c26f32e9 : TopologyByExample.EuclideanEmbeddable TopologyByExample.PseudoArcConstruction.Space :=
    TopologyByExample.EuclideanEmbeddable.planar
-- pseudo-arc: embeddable-in-real-line = false
public theorem certae1ab1558eef6132 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) :=
    TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
-- pseudo-arc: fixed-point-property = true
public theorem cert517146108043cce8 : TopologyByExample.FixedPointProperty TopologyByExample.PseudoArcConstruction.Space :=
    TopologyByExample.PolishSpaces.pseudoArc_fixedPointProperty
-- pseudo-arc: has-countable-dispersion-set = false
public theorem cert8ff14a03bb40a1b2 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) :=
    TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
-- pseudo-arc: homogeneous = true
public theorem cert78d33d07d7ee6cf8 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space :=
    TopologyByExample.PolishSpaces.pseudoArc_homogeneous
-- pseudo-arc: locally-connected = false
public theorem cert015edfacf7584f55 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
    TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
-- pseudo-arc: metrizable = true
public theorem certa26266e3509ea981 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
    inferInstance
-- pseudo-arc: second-countable = true
public theorem cert5a5116fd78b00eef : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space :=
    inferInstance
-- pseudo-arc: totally-path-disconnected = true
public theorem cert8f6d7c49f376dcd6 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space :=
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
public theorem cert14213446914ed702 : Nonempty TopologyByExample.PseudoArcConstruction.Space :=
    inferInstance
-- Condition nontrivial of pseudo-arc
public theorem certbdfc3232e8f35794 : Nontrivial TopologyByExample.PseudoArcConstruction.Space :=
    inferInstance
-- ray-extension-rudin-arc
noncomputable example : TopologicalSpace TopologyByExample.RayExtensionRudinArc := inferInstance
-- ray-extension-rudin-arc: coherent = true
public theorem certe9e0fc16323037ad : TopologyByExample.CoherentSpace TopologyByExample.RayExtensionRudinArc :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.coherentSpace
-- ray-extension-rudin-arc: completely-normal = false
public theorem cert3004bf14f3bdd7e3 : ¬(CompletelyNormalSpace TopologyByExample.RayExtensionRudinArc) :=
    TopologyByExample.RayExtensionRudinArc.not_completelyNormalSpace
-- ray-extension-rudin-arc: countable-chain-condition = false
public theorem certf873d0c7e5a84d1f : ¬(∀ S : Set (Set TopologyByExample.RayExtensionRudinArc), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.not_ccc
-- ray-extension-rudin-arc: countable-tightness = false
public theorem certd5e5352e2306c71d : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RayExtensionRudinArc) :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.not_countablyTightSpace
-- ray-extension-rudin-arc: countably-metacompact = false
public theorem certb00c5fa436ad77d2 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RayExtensionRudinArc) :=
    TopologyByExample.RayExtensionRudinArc.not_countablyMetacompactSpace
-- ray-extension-rudin-arc: has-countable-dispersion-set = false
public theorem cert7541906461ad2428 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RayExtensionRudinArc) :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.not_hasCountableDispersionSet
-- ray-extension-rudin-arc: locally-arc-connected = true
public theorem cert67e9b9f9a7760166 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RayExtensionRudinArc :=
    TopologyByExample.RayExtensionRudinArc.locallyArcConnectedSpace
-- ray-extension-rudin-arc: locally-compact = false
public theorem cert44178e74ad07a6b6 : ¬(LocallyCompactSpace TopologyByExample.RayExtensionRudinArc) :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.not_locallyCompactSpace
-- ray-extension-rudin-arc: locally-relatively-compact = false
public theorem certb124a88ecca49bc7 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.RayExtensionRudinArc) :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.not_locallyRelativelyCompactSpace
-- ray-extension-rudin-arc: second-category = true
public theorem cert7bb173def1e5c92f : ¬ IsMeagre (Set.univ : Set TopologyByExample.RayExtensionRudinArc) :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.not_isMeagre_univ
-- ray-extension-rudin-arc: semiregular = false
public theorem cert1e490c5f68ef7b99 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RayExtensionRudinArc) :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.not_semiregularSpace
-- ray-extension-rudin-arc: sigma-compact = true
public theorem cert8a340eceec0fc47d : SigmaCompactSpace TopologyByExample.RayExtensionRudinArc :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.sigmaCompactSpace
-- ray-extension-rudin-arc: t0 = true
public theorem cert182e0b81daa13366 : T0Space TopologyByExample.RayExtensionRudinArc :=
    TopologyByExample.RayExtensionRudinArc.t0Space
-- ray-extension-rudin-arc: ultraconnected = true
public theorem certda4023b1009b10e2 : TopologyByExample.UltraconnectedSpace TopologyByExample.RayExtensionRudinArc :=
    TopologyByExample.RayExtensionRudinArc.ultraconnectedSpace
-- ray-extension-rudin-arc: weakly-locally-compact = true
public theorem certe2cce4a94f6871ae : WeaklyLocallyCompactSpace TopologyByExample.RayExtensionRudinArc :=
    TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.weaklyLocallyCompactSpace
-- Condition nonempty of ray-extension-rudin-arc
public theorem cert316e8af1a27b62f4 : Nonempty TopologyByExample.RayExtensionRudinArc :=
    TopologyByExample.RayExtensionRudinArc.nonempty
-- Condition nontrivial of ray-extension-rudin-arc
public theorem certcd908a469020df47 : Nontrivial TopologyByExample.RayExtensionRudinArc :=
    TopologyByExample.RayExtensionRudinArc.nontrivial
-- real-cofinite-fan
noncomputable example : TopologicalSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan := inferInstance
-- real-cofinite-fan: cardinality-c = true
public theorem certd76347e672f59698 : Cardinal.mk TopologyByExample.CorePowerTransfers.RealCofiniteFan = Cardinal.continuum :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_cardinality_c
-- real-cofinite-fan: completely-normal = true
public theorem cert986448b3cabd97ce : CompletelyNormalSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_completelyNormal
-- real-cofinite-fan: countable-tightness = true
public theorem certae9e8ff20764429e : TopologyByExample.CountablyTightSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    TopologyByExample.CorePowerTransfers.RealCofiniteFan.countablyTightSpace
-- real-cofinite-fan: first-countable = false
public theorem cert0f4b1127108237a3 : ¬(FirstCountableTopology TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_not_firstCountable
-- real-cofinite-fan: frechet-urysohn = true
public theorem cert9c8640d187a03ead : FrechetUrysohnSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    TopologyByExample.CorePowerTransfers.RealCofiniteFan.frechetUrysohnSpace
-- real-cofinite-fan: lindelof = false
public theorem certe240d9d34cbe6633 : ¬(LindelofSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_not_lindelof
-- real-cofinite-fan: paracompact = true
public theorem certa79a3db1b774686d : ParacompactSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_paracompact
-- real-cofinite-fan: perfectly-normal = false
public theorem cert405b112f14b301dd : ¬(PerfectlyNormalSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_not_perfectlyNormal
-- real-cofinite-fan: scattered = true
public theorem certb5ff90011f409e9b : TopologyByExample.ScatteredSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_scattered
-- real-cofinite-fan: sequential = true
public theorem cert4a6fa3279e74daac : SequentialSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    TopologyByExample.CorePowerTransfers.RealCofiniteFan.sequentialSpace
-- real-cofinite-fan: t1 = true
public theorem certfd6025cbc6dc385b : T1Space TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_t1
-- real-cofinite-fan: weakly-locally-compact = false
public theorem cert6287ee4c4dabcde0 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
    TopologyByExample.NewHelperBaseMainClosures.realCofiniteFan_not_weaklyLocallyCompact
-- real-cofinite-fan: countable-chain-condition = false
public theorem cert0e0e116da11f5f4c : ¬(∀ S : Set (Set TopologyByExample.CorePowerTransfers.RealCofiniteFan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LargeFans.cofinite_cellularity))
-- real-cofinite-fan: countable-extent = false
public theorem cert9ffb7d1c0f1e58f8 : ¬(∀ s : Set TopologyByExample.CorePowerTransfers.RealCofiniteFan, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LargeFans.cofinite_extent))
-- real-cofinite-fan: weight-at-most-c = false
public theorem certcfef1de0a9d941cc : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
    mt TopologyByExample.Cardinals.weight_le_continuum_iff.mpr (not_le_of_gt (TopologyByExample.Cardinals.Standard.continuum_lt_dominatingReal.trans_le (TopologyByExample.Cardinals.Standard.LargeFans.cofinite_character.ge.trans (TopologyByExample.Cardinals.character_le_weight _))))
-- real-cofinite-fan: countable-pi-character = true
public theorem cert343e7b6b362c79cb : TopologyByExample.CountablePiCharacter TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.LargeFans.cofinite_piCharacter (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- real-cofinite-fan: gdelta-points = false
public theorem cert1a34f9d4787eb693 : ¬(∀ x : TopologyByExample.CorePowerTransfers.RealCofiniteFan, IsGδ ({x} : Set TopologyByExample.CorePowerTransfers.RealCofiniteFan)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LargeFans.cofinite_pseudocharacter.ge)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- Condition nonempty of real-cofinite-fan
public theorem cert00f9d14be253c8c4 : Nonempty TopologyByExample.CorePowerTransfers.RealCofiniteFan :=
    inferInstance
-- reals-cocountable-point
noncomputable example : TopologicalSpace TopologyByExample.RealsCocountablePoint := inferInstance
-- reals-cocountable-point: alpha-1 = true
public theorem cert846dbcfe6028edbf : TopologyByExample.Alpha.Space .one TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.Alpha.reals
-- reals-cocountable-point: baire = true
public theorem certa3ebb64b2ff8aeaa : BaireSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.baireSpace
-- reals-cocountable-point: biconnected = false
public theorem cert41bc80241350cd93 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_biconnected
-- reals-cocountable-point: cardinality-c = true
public theorem certfc0378bceb42fb67 : Cardinal.mk TopologyByExample.RealsCocountablePoint = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.option Cardinal.mk_real
-- reals-cocountable-point: closed-retracts = true
public theorem certebea8b370aa03733 : TopologyByExample.ClosedRetracts TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.closedRetracts
-- reals-cocountable-point: coherent = true
public theorem certe24d5276c9fbd6f9 : TopologyByExample.CoherentSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.MediumCluster10.realsCocountablePoint_coherentSpace
-- reals-cocountable-point: countable-k-network = true
public theorem cert04822cfcead2447c : TopologyByExample.CountableKNetwork TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.countableKNetwork
-- reals-cocountable-point: countable-pi-weight = true
public theorem cert6c2cbfb51e485d08 : TopologyByExample.CountablePiWeight TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.CountablePiWeight.reals
-- reals-cocountable-point: countable-tightness = true
public theorem certe5839e63c7da849d : TopologyByExample.CountablyTightSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.MediumCluster10.realsCocountablePoint_countablyTightSpace
-- reals-cocountable-point: countably-paracompact = false
public theorem certdd6cae53c971dbdd : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_countablyParacompactSpace
-- reals-cocountable-point: fixed-point-property = true
public theorem cert36ef7fde55ad5967 : TopologyByExample.FixedPointProperty TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.fixedPointProperty
-- reals-cocountable-point: has-countable-dispersion-set = true
public theorem certdf429ce87f23183d : TopologyByExample.HasCountableDispersionSet TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.MediumCluster10.realsCocountablePoint_hasCountableDispersionSet
-- reals-cocountable-point: has-cut-point = false
public theorem certd7fd18d1979afdd9 : ¬(TopologyByExample.HasCutPoint TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.CutMore.cocountable
-- reals-cocountable-point: homogeneous = false
public theorem cert8e1bb0829f2d5611 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_homogeneous
-- reals-cocountable-point: hyperconnected = false
public theorem certd4b08d7c0ba2c4c7 : ¬(PreirreducibleSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_preirreducibleSpace
-- reals-cocountable-point: k-omega-1-space = true
public theorem cert94d2d0a2e134c544 : TopologyByExample.CompactTests.KOmega false TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.CompactTests.reals
-- reals-cocountable-point: k2-hausdorff = true
public theorem cert1a77c1a834c2cd9c : TopologyByExample.CompactTests.KTwoHausdorff TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.CompactTests.reals_k2h
-- reals-cocountable-point: kc-space = false
public theorem certf029b9ec035f93c1 : ¬(TopologyByExample.KCSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.EmbeddedDoubleLimits.reals
-- reals-cocountable-point: locally-connected = true
public theorem cert26ccce4613364260 : LocallyConnectedSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.locallyConnectedSpace
-- reals-cocountable-point: locally-hausdorff = false
public theorem cert03437c53ec7e54c8 : ¬(TopologyByExample.LocallyHausdorffSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.LocallyHausdorffSpace.reals
-- reals-cocountable-point: metacompact = true
public theorem cert2914064e0f07f83d : TopologyByExample.MetacompactSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.metacompactSpace
-- reals-cocountable-point: path-connected = false
public theorem cert8550fc6bfe7fbd6a : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_pathPreconnectedSpace
-- reals-cocountable-point: pseudoradial = true
public theorem cert5c045f058964c18e : TopologyByExample.RadialMore.Pseudo TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RadialMore.pseudo_reals
-- reals-cocountable-point: semi-hausdorff = false
public theorem cert5ba9965518b21c74 : ¬(TopologyByExample.SemiHausdorffSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_semiHausdorff
-- reals-cocountable-point: semilocally-simply-connected = true
public theorem cert5074aa2fc6b32dc3 : TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.HomotopyMore.added
-- reals-cocountable-point: semiregular = false
public theorem cert668ff73d628682a8 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_semiregularSpace
-- reals-cocountable-point: separable = true
public theorem certcde18889668a8b86 : TopologicalSpace.SeparableSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.separableSpace
-- reals-cocountable-point: sequential = false
public theorem cert6d3cf0b1cd79d489 : ¬(SequentialSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_sequentialSpace
-- reals-cocountable-point: sigma-compact = true
public theorem certb3e58ac2989373d4 : SigmaCompactSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.sigmaCompactSpace
-- reals-cocountable-point: sigma-connected = true
public theorem cert4da733bd881784fe : TopologyByExample.RadialMore.SigmaConnected TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RadialMore.reals
-- reals-cocountable-point: sober = true
public theorem certcbe7b66b064d0d80 : TopologyByExample.SoberSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.sober
-- reals-cocountable-point: strongly-connected = true
public theorem cert1cc8731c93040a99 : TopologyByExample.StronglyConnectedSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.stronglyConnectedSpace
-- reals-cocountable-point: t1 = true
public theorem cert04e7dbba60e5a993 : T1Space TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.t1Space
-- reals-cocountable-point: t2 = false
public theorem cert54c58dc8d3d78663 : ¬(T2Space TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_t2Space
-- reals-cocountable-point: toronto = false
public theorem certb52a00e02b3628f6 : ¬(TopologyByExample.TorontoSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_toronto
-- reals-cocountable-point: totally-path-disconnected = false
public theorem cert36542e82be38e09e : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_totallyPathDisconnectedSpace
-- reals-cocountable-point: unique-sequential-limits = true
public theorem cert77ca56ffdb16339a : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.SinglePointUnique.reals
-- reals-cocountable-point: weak-hausdorff = false
public theorem cert48990fa7f93476fc : ¬(TopologyByExample.WeakHausdorffSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_weakHausdorff
-- reals-cocountable-point: weakly-locally-compact = false
public theorem certb472ab5672b13760 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsCocountablePoint) :=
    TopologyByExample.RealsCocountablePoint.not_weaklyLocallyCompactSpace
-- reals-cocountable-point: weight-at-most-c = true
public theorem cert10777dfa4e4e9f36 : TopologyByExample.WeightAtMostContinuum TopologyByExample.RealsCocountablePoint :=
    TopologyByExample.RealsCocountablePoint.weightAtMostContinuum
-- reals-cocountable-point: gdelta-points = false
public theorem certdea5dcc1d0d5fc58 : ¬(∀ x : TopologyByExample.RealsCocountablePoint, IsGδ ({x} : Set TopologyByExample.RealsCocountablePoint)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cocountablePoint_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- Result reals-cocountable-point/neighbourhoods-of-infinity-dense: Every neighbourhood of $\infty$ is dense
noncomputable example := @TopologyByExample.RealsCocountablePoint.dense_of_mem_nhds_infty
assert_standard_axioms TopologyByExample.RealsCocountablePoint.dense_of_mem_nhds_infty
-- Result reals-cocountable-point/no-sequence-converges-to-infinity: No sequence of reals converges to $\infty$
noncomputable example := @TopologyByExample.RealsCocountablePoint.not_tendsto_ofReal_infty
assert_standard_axioms TopologyByExample.RealsCocountablePoint.not_tendsto_ofReal_infty
-- Condition nonempty of reals-cocountable-point
public theorem certa4373e0e00162edf : Nonempty TopologyByExample.RealsCocountablePoint :=
    inferInstance
-- reals-continuum-power
noncomputable example : TopologicalSpace TopologyByExample.RealsContinuumPower := inferInstance
-- reals-continuum-power: admits-topological-group-structure = true
public theorem certd04bad0329bddfe6 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealsContinuumPower :=
    TopologyByExample.realsContinuumPower_admitsTopologicalGroupStructure
-- reals-continuum-power: baire = true
public theorem cert5a5825929a4de77a : BaireSpace TopologyByExample.RealsContinuumPower :=
    TopologyByExample.RealsContinuumPower.baireSpace
-- reals-continuum-power: cardinality-c = false
public theorem cert828a1ad047867a03 : ¬(Cardinal.mk TopologyByExample.RealsContinuumPower = Cardinal.continuum) :=
    TopologyByExample.RealsContinuumPower.not_cardinalityContinuum
-- reals-continuum-power: compact-open-homeo-group = false
public theorem certa553a71e03b29e87 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealsContinuumPower) :=
    TopologyByExample.HomeoGroups.realsContinuumPower_not_compactOpenHomeoGroup
-- reals-continuum-power: completely-regular = true
public theorem cert6e4f379cbde457cd : CompletelyRegularSpace TopologyByExample.RealsContinuumPower :=
    inferInstance
-- reals-continuum-power: countable-tightness = false
public theorem certd9388f620a3d386a : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RealsContinuumPower) :=
    TopologyByExample.TailCleanupMainClosures.realsContinuumPower_not_countablyTightSpace
-- reals-continuum-power: countably-metacompact = false
public theorem certe74b9debb575f81e : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) :=
    TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
-- reals-continuum-power: first-countable = false
public theorem cert67d971ab37e01207 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) :=
    TopologyByExample.RealsContinuumPower.not_firstCountableTopology
-- reals-continuum-power: locally-path-connected = true
public theorem cert74768e1ff0d48ba0 : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower :=
    inferInstance
-- reals-continuum-power: normal = false
public theorem cert22263289c101951c : ¬(NormalSpace TopologyByExample.RealsContinuumPower) :=
    TopologyByExample.RealsContinuumPower.not_normalSpace
-- reals-continuum-power: path-connected = true
public theorem certee181c51f91686e7 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower :=
    inferInstance
-- reals-continuum-power: pseudocompact = false
public theorem cert31390a6ca3f348e4 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RealsContinuumPower) :=
    TopologyByExample.RealsContinuumPower.not_pseudocompactSpace
-- reals-continuum-power: separable = true
public theorem cert18739faed1a8ef1b : TopologicalSpace.SeparableSpace TopologyByExample.RealsContinuumPower :=
    TopologyByExample.RealsContinuumPower.separableSpace
-- reals-continuum-power: t2 = true
public theorem cert5b2159ce55093141 : T2Space TopologyByExample.RealsContinuumPower :=
    inferInstance
-- reals-continuum-power: weakly-locally-compact = false
public theorem certac7714ed9f6ccafd : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) :=
    TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
-- reals-continuum-power: countable-extent = false
public theorem certae7f6483141c9d82 : ¬(∀ s : Set TopologyByExample.RealsContinuumPower, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.NatPower.extent_real))
-- reals-continuum-power: countable-pi-character = false
public theorem cert0dd67143f72b3ce6 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.RealsContinuumPower) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.NatPower.piCharacter_real))
-- reals-continuum-power: gdelta-points = false
public theorem cert6a960771800ca66b : ¬(∀ x : TopologyByExample.RealsContinuumPower, IsGδ ({x} : Set TopologyByExample.RealsContinuumPower)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.NatPower.pseudocharacter_real)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- reals-continuum-power: cardinality-2-to-c = true
public theorem cert5cb175b54831b6b8 : Cardinal.mk TopologyByExample.RealsContinuumPower = 2 ^ Cardinal.continuum :=
    TopologyByExample.RealsContinuumPower.cardinality
-- Condition nonempty of reals-continuum-power
public theorem certdb888ad979b3bc37 : Nonempty TopologyByExample.RealsContinuumPower :=
    inferInstance
-- Condition nontrivial of reals-continuum-power
public theorem certc0bc154824d83e6f : Nontrivial TopologyByExample.RealsContinuumPower :=
    inferInstance
-- reciprocal-deletion-plus-interval
noncomputable example : TopologicalSpace (TopologyByExample.PolishLineGap.Space ⊕ unitInterval) := inferInstance
-- reciprocal-deletion-plus-interval: linearly-orderable = false
public theorem certa150f15c6cb17629 : ¬(∃ o : LinearOrder (TopologyByExample.PolishLineGap.Space ⊕ unitInterval), @OrderTopology (TopologyByExample.PolishLineGap.Space ⊕ unitInterval) _ o.toPreorder) :=
    TopologyByExample.PolishLineGap.sumCompact_not_linearlyOrderable
-- rigid-non-coherent
noncomputable example : TopologicalSpace TopologyByExample.RigidNonCoherent := inferInstance
-- rigid-non-coherent: coherent = false
public theorem certcef6966fad4120f8 : ¬(TopologyByExample.CoherentSpace TopologyByExample.RigidNonCoherent) :=
    TopologyByExample.RigidNonCoherent.not_coherentSpace
-- rigid-non-coherent: rigid = true
public theorem cert89b3ffb656c582f5 : TopologyByExample.RigidSpace TopologyByExample.RigidNonCoherent :=
    inferInstance
-- rigid-non-coherent: t0 = true
public theorem certc2f6b411d50a0f52 : T0Space TopologyByExample.RigidNonCoherent :=
    inferInstance
-- Condition nonempty of rigid-non-coherent
public theorem cert90c766b9be08e8ec : Nonempty TopologyByExample.RigidNonCoherent :=
    TopologyByExample.RigidNonCoherent.instNonempty
-- Condition nontrivial of rigid-non-coherent
public theorem certb0c9b7ecaff1a52d : Nontrivial TopologyByExample.RigidNonCoherent :=
    TopologyByExample.RigidNonCoherent.instNontrivial
-- scattered-plane-line-quotient
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.CHScattered.Single required_pos_ch) := inferInstance
-- scattered-plane-line-quotient: first-countable = false
public theorem cert12f5abb91702c7b0 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(FirstCountableTopology (TopologyByExample.CHScattered.Single required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.CHScatteredClosures.single_not_firstCountableTopology required_pos_ch
-- scattered-plane-line-quotient: perfectly-normal = true
public theorem cert7c3399915476ab61 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.CHScattered.Single required_pos_ch) :=
    inferInstance
-- scattered-plane-line-quotient: scattered = true
public theorem certcee76505aec8e0a9 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.ScatteredSpace (TopologyByExample.CHScattered.Single required_pos_ch) :=
    inferInstance
-- scattered-plane-line-quotient: separable = true
public theorem cert4cb670a5e5342ffb (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.CHScattered.Single required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.CHScatteredClosures.single_separableSpace required_pos_ch
-- scattered-plane-line-quotient: sequential = true
public theorem cert42d9731585d87c5c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SequentialSpace (TopologyByExample.CHScattered.Single required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.CHScatteredClosures.single_sequentialSpace required_pos_ch
-- scattered-plane-line-quotient: t2 = true
public theorem certad4608eb7c9bda97 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.CHScattered.Single required_pos_ch) :=
    inferInstance
-- scattered-plane-line-quotient: totally-separated = true
public theorem cert60764d448c4b1203 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TotallySeparatedSpace (TopologyByExample.CHScattered.Single required_pos_ch) :=
    inferInstance
-- scattered-plane-line-quotient: zero-dimensional = false
public theorem certc00219d13e9a9fc4 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ZeroDimensionalSpace (TopologyByExample.CHScattered.Single required_pos_ch)) :=
    TopologyByExample.CHScattered.Single.not_zeroDimensionalSpace required_pos_ch
-- Condition nonempty of scattered-plane-line-quotient
public theorem certd32eca51f3f0f4f3 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.CHScattered.Single required_pos_ch) :=
    inferInstance
-- Condition nontrivial of scattered-plane-line-quotient
public theorem certb3bd0eb8d728e637 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.CHScattered.Single required_pos_ch) :=
    inferInstance
-- scott-arens-square
noncomputable example : TopologicalSpace TopologyByExample.ScottArensSquare := inferInstance
-- scott-arens-square: countable = true
public theorem certc23fdca8f910f899 : Countable TopologyByExample.ScottArensSquare :=
    inferInstance
-- scott-arens-square: functionally-hausdorff = false
public theorem cert89fdb6f35f1f2a4f : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ScottArensSquare) :=
    TopologyByExample.ScottArensSquare.not_functionallyHausdorffSpace
-- scott-arens-square: has-isolated-point = false
public theorem cert63566ab20b1e8007 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ScottArensSquare) :=
    TopologyByExample.ScottArensSquare.not_hasIsolatedPoint
-- scott-arens-square: pseudocompact = false
public theorem cert11b4c0036787d747 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ScottArensSquare) :=
    TopologyByExample.ScottArensSquare.not_pseudocompactSpace
-- scott-arens-square: second-countable = true
public theorem cert57eac7ba16338add : SecondCountableTopology TopologyByExample.ScottArensSquare :=
    inferInstance
-- scott-arens-square: semiregular = true
public theorem cert6ed54ea03a07196d : TopologyByExample.SemiregularSpace TopologyByExample.ScottArensSquare :=
    TopologyByExample.ScottArensSquare.instSemiregularSpace
-- scott-arens-square: totally-disconnected = true
public theorem certb26236526775b8f3 : TotallyDisconnectedSpace TopologyByExample.ScottArensSquare :=
    inferInstance
-- scott-arens-square: urysohn = true
public theorem cert36483800a6e383bf : T25Space TopologyByExample.ScottArensSquare :=
    TopologyByExample.ScottArensSquare.instT25Space
-- Result scott-arens-square/corners-identified: Continuous real functions take the same value at the two corners
noncomputable example := @TopologyByExample.ScottArensSquare.eq_of_continuous
assert_standard_axioms TopologyByExample.ScottArensSquare.eq_of_continuous
-- Condition nonempty of scott-arens-square
public theorem cert45c862dfa10b8d2c : Nonempty TopologyByExample.ScottArensSquare :=
    ⟨⟨TopologyByExample.ArensPlane.mk 0 0, TopologyByExample.ScottArensSquare.isArensSet.left_mem⟩⟩
-- sierpinski-circle
noncomputable example : TopologicalSpace TopologyByExample.SierpinskiCircle := inferInstance
-- sierpinski-circle: arc-connected = true
public theorem cert6ecc8fd94d305888 : TopologyByExample.ArcConnectedSpace TopologyByExample.SierpinskiCircle :=
    TopologyByExample.SierpinskiCircle.arcConnectedSpace
-- sierpinski-circle: coherent = true
public theorem certd3517e6e46b37253 : TopologyByExample.CoherentSpace TopologyByExample.SierpinskiCircle :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sierpinskiCircle_coherentSpace
-- sierpinski-circle: compact = true
public theorem cert84e0040bfb885392 : CompactSpace TopologyByExample.SierpinskiCircle :=
    TopologyByExample.SierpinskiCircle.compactSpace
-- sierpinski-circle: completely-normal = true
public theorem cert219c9254d5075679 : CompletelyNormalSpace TopologyByExample.SierpinskiCircle :=
    TopologyByExample.SierpinskiCircle.completelyNormalSpace
-- sierpinski-circle: has-closed-point = true
public theorem cert73db72f7d7df80db : TopologyByExample.HasClosedPoint TopologyByExample.SierpinskiCircle :=
    TopologyByExample.SierpinskiCircle.hasClosedPoint
-- sierpinski-circle: has-countable-dispersion-set = true
public theorem cert6391cda6a2c84e15 : TopologyByExample.HasCountableDispersionSet TopologyByExample.SierpinskiCircle :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sierpinskiCircle_hasCountableDispersionSet
-- sierpinski-circle: locally-arc-connected = false
public theorem certb046e8c50a7b15ad : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SierpinskiCircle) :=
    TopologyByExample.SierpinskiCircle.not_locallyArcConnectedSpace
-- sierpinski-circle: locally-compact = true
public theorem cert73808a15fd38ab3e : LocallyCompactSpace TopologyByExample.SierpinskiCircle :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sierpinskiCircle_locallyCompactSpace
-- sierpinski-circle: locally-path-connected = true
public theorem cert2b5464881a67b857 : LocallyPathConnectedSpace TopologyByExample.SierpinskiCircle :=
    TopologyByExample.SierpinskiCircle.locallyPathConnectedSpace
-- sierpinski-circle: second-category = true
public theorem cert7fa3df86d530fd10 : ¬ IsMeagre (Set.univ : Set TopologyByExample.SierpinskiCircle) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sierpinskiCircle_secondCategory
-- sierpinski-circle: second-countable = true
public theorem certe05f71d1899f3928 : SecondCountableTopology TopologyByExample.SierpinskiCircle :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sierpinskiCircle_secondCountable
-- sierpinski-circle: semiregular = false
public theorem certa5411bf9c42c61c4 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.SierpinskiCircle) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.sierpinskiCircle_not_semiregularSpace
-- sierpinski-circle: strongly-connected = false
public theorem cert749ebc0ffbb6e4ae : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.SierpinskiCircle) :=
    TopologyByExample.SierpinskiCircle.not_stronglyConnectedSpace
-- sierpinski-circle: t0 = true
public theorem cert8145509e4e517ca0 : T0Space TopologyByExample.SierpinskiCircle :=
    TopologyByExample.SierpinskiCircle.t0Space
-- sierpinski-circle: t1 = false
public theorem certf71661272c6a3fd1 : ¬(T1Space TopologyByExample.SierpinskiCircle) :=
    TopologyByExample.SierpinskiCircle.not_t1Space
-- Condition nonempty of sierpinski-circle
public theorem certe8c6b3177cead89e : Nonempty TopologyByExample.SierpinskiCircle :=
    TopologyByExample.SierpinskiCircle.nonempty
-- Condition nontrivial of sierpinski-circle
public theorem cert84c234446a5249b0 : Nontrivial TopologyByExample.SierpinskiCircle :=
    TopologyByExample.SierpinskiCircle.nontrivial
-- stone-cech-naturals
noncomputable example : TopologicalSpace (Ultrafilter ℕ) := inferInstance
-- stone-cech-naturals: cardinality-2-to-c = true
public theorem cert4c32d09037a65332 : Cardinal.mk (Ultrafilter ℕ) = 2 ^ Cardinal.continuum :=
    TopologyByExample.UltrafilterCardinalities.stoneCech
-- stone-cech-naturals: cardinality-c = false
public theorem cert37eeaa48582d17bf : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) :=
    TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
-- stone-cech-naturals: cardinality-less-than-c = false
public theorem cert2c08b206215e3cd0 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) :=
    TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
-- stone-cech-naturals: compact = true
public theorem cert6c8a7bd49b042112 : CompactSpace (Ultrafilter ℕ) :=
    inferInstance
-- stone-cech-naturals: completely-normal = false
public theorem cert9862eaa313deb1a3 : ¬(CompletelyNormalSpace (Ultrafilter ℕ)) :=
    TopologyByExample.StoneCechNaturals.not_completelyNormalSpace
-- stone-cech-naturals: countable-pi-weight = true
public theorem certf0b827ce68547ced : TopologyByExample.CountablePiWeight (Ultrafilter ℕ) :=
    TopologyByExample.CountablePiWeight.stone
-- stone-cech-naturals: extremally-disconnected = true
public theorem cert6057090f973fb40b : ExtremallyDisconnected (Ultrafilter ℕ) :=
    TopologyByExample.StoneCechNaturals.extremallyDisconnected
-- stone-cech-naturals: has-isolated-point = true
public theorem cert019fb5fe9b3a51d3 : TopologyByExample.HasIsolatedPoint (Ultrafilter ℕ) :=
    TopologyByExample.IsolatedMore.stone
-- stone-cech-naturals: hereditarily-realcompact = false
public theorem certb75239a78cb7f0ce : ¬(TopologyByExample.HereditarilyRealcompactSpace (Ultrafilter ℕ)) :=
    TopologyByExample.NovakSpace.not_hereditaryRealcompact_ultrafilters
-- stone-cech-naturals: homeomorphism-fixed-point-property = false
public theorem certf5a2866fc9aa6ec1 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Ultrafilter ℕ)) :=
    TopologyByExample.HomeoGroups.stoneCechNaturals_not_homeomorphismFixedPointProperty
-- stone-cech-naturals: scattered = false
public theorem cert69a26bc330fd3d20 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) :=
    TopologyByExample.StoneCechNaturals.not_scatteredSpace
-- stone-cech-naturals: separable = true
public theorem cert58cba53a46843d08 : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) :=
    TopologyByExample.StoneCechNaturals.separableSpace
-- stone-cech-naturals: sequentially-compact = false
public theorem cert28169bef3538c4f8 : ¬(SeqCompactSpace (Ultrafilter ℕ)) :=
    TopologyByExample.StoneCechNaturals.not_seqCompactSpace
-- stone-cech-naturals: t2 = true
public theorem cert8352a2f4aa7ab3bb : T2Space (Ultrafilter ℕ) :=
    inferInstance
-- stone-cech-naturals: countable-spread = false
public theorem cert56fe947d9e3bbca8 : ¬(TopologyByExample.CountableSpread (Ultrafilter ℕ)) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.beta_nat_spread))
-- stone-cech-naturals: countable-tightness = false
public theorem cert0d5ead95efd4ce31 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.beta_nat_tightness))
-- Result stone-cech-naturals/universal-property: Every map from $\mathbb{N}$ to a compact Hausdorff space extends uniquely
noncomputable example := @TopologyByExample.StoneCechNaturals.existsUnique_continuous_comp_pure_eq
assert_standard_axioms TopologyByExample.StoneCechNaturals.existsUnique_continuous_comp_pure_eq
-- Result stone-cech-naturals/discrete-subspace-continuum: A discrete subspace of cardinality $\mathfrak{c}$
noncomputable example := @TopologyByExample.StoneCechNaturals.exists_discreteTopology_continuum_le_mk
assert_standard_axioms TopologyByExample.StoneCechNaturals.exists_discreteTopology_continuum_le_mk
-- Result stone-cech-naturals/cardinality: Cardinality
noncomputable example := @TopologyByExample.UltrafilterCardinalities.stoneCech
assert_standard_axioms TopologyByExample.UltrafilterCardinalities.stoneCech
-- Result stone-cech-naturals/not-l-equivalent-convergent-sequence: Not $l$-equivalent to a compactum with a convergent sequence
noncomputable example := @TopologyByExample.CpLinear.not_lEquivalent_betaNat
assert_standard_axioms TopologyByExample.CpLinear.not_lEquivalent_betaNat
-- Condition nonempty of stone-cech-naturals
public theorem cert704054d395e303d4 : Nonempty (Ultrafilter ℕ) :=
    inferInstance
-- swingle-power-local
noncomputable example : TopologicalSpace TopologyByExample.SwinglePowerLocal := inferInstance
-- swingle-power-local: biconnected = true
public theorem cert4f7c3407c27df7fa : TopologyByExample.BiconnectedSpace TopologyByExample.SwinglePowerLocal :=
    TopologyByExample.SwinglePowerLocal.biconnectedSpace
-- swingle-power-local: cardinality-at-most-2-to-c = true
public theorem certf0cebafffa93e3a0 : Cardinal.mk TopologyByExample.SwinglePowerLocal ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.cardinalityAtMostTwoToContinuum
-- swingle-power-local: cardinality-c = false
public theorem certe32a46a452521051 : ¬(Cardinal.mk TopologyByExample.SwinglePowerLocal = Cardinal.continuum) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.not_cardinalityContinuum
-- swingle-power-local: countable-chain-condition = true
public theorem cert4815edc5464fc70a : ∀ S : Set (Set TopologyByExample.SwinglePowerLocal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.countableChainCondition
-- swingle-power-local: countable-tightness = false
public theorem cert777e07057f49f060 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.SwinglePowerLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.not_countablyTightSpace
-- swingle-power-local: countably-metacompact = false
public theorem cert6a6a57445838eaff : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SwinglePowerLocal) :=
    TopologyByExample.SwinglePowerLocal.not_countablyMetacompactSpace
-- swingle-power-local: functionally-hausdorff = true
public theorem cert8bbad44d62a6a9f5 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SwinglePowerLocal :=
    TopologyByExample.SwinglePowerLocal.functionallyHausdorffSpace
-- swingle-power-local: has-dispersion-point = false
public theorem certc06fd5980e07f613 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SwinglePowerLocal) :=
    TopologyByExample.SwinglePowerLocal.not_hasDispersionPoint
-- swingle-power-local: lindelof = false
public theorem cert5c61880aaaf38bde : ¬(LindelofSpace TopologyByExample.SwinglePowerLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.not_lindelofSpace
-- swingle-power-local: pseudocompact = false
public theorem certc7b9028dbe4c8015 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SwinglePowerLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.not_pseudocompactSpace
-- swingle-power-local: regular = false
public theorem certa7ab3c20afd94ad9 : ¬(RegularSpace TopologyByExample.SwinglePowerLocal) :=
    TopologyByExample.SwinglePowerLocal.not_regularSpace
-- swingle-power-local: second-category = false
public theorem certcad67da151ff8363 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.SwinglePowerLocal)) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.not_secondCategory
-- swingle-power-local: semiregular = false
public theorem cert4dd8ef0185b46fe9 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.SwinglePowerLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.not_semiregularSpace
-- swingle-power-local: sequentially-discrete = false
public theorem certd1bed54c8eadad64 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.SwinglePowerLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwinglePowerLocal.not_sequentiallyDiscreteSpace
-- Condition nonempty of swingle-power-local
public theorem cert5fe2d5438b1db90e : Nonempty TopologyByExample.SwinglePowerLocal :=
    TopologyByExample.SwinglePowerLocal.nonempty
-- Condition nontrivial of swingle-power-local
public theorem cert457c9d59cbba7603 : Nontrivial TopologyByExample.SwinglePowerLocal :=
    TopologyByExample.SwinglePowerLocal.nontrivial
-- three-sphere-stick
noncomputable example : TopologicalSpace TopologyByExample.ThreeSphereStick := inferInstance
-- three-sphere-stick: aspherical = false
public theorem certd7fe7a2ac0258799 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.ThreeSphereStick) :=
    TopologyByExample.threeSphereStick_not_aspherical
-- three-sphere-stick: compact = true
public theorem certe8391376300617ef : CompactSpace TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_compactSpace
-- three-sphere-stick: connected = true
public theorem cert85a9af801f0f2a0f : PreconnectedSpace TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_preconnectedSpace
-- three-sphere-stick: contractible = false
public theorem cert679388d15088b3b8 : ¬(ContractibleSpace TopologyByExample.ThreeSphereStick) :=
    TopologyByExample.threeSphereStick_not_contractible
-- three-sphere-stick: cw-complex = true
public theorem cert58ef73c37838e17a : TopologyByExample.CWComplexSpace TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_cwComplexSpace
-- three-sphere-stick: dim-at-most-one = false
public theorem cert1d78d0202e300ea9 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ThreeSphereStick) :=
    TopologyByExample.threeSphereStick_not_dimAtMostOne
-- three-sphere-stick: euler-characteristic-zero = true
public theorem cert6caa530425da26fb : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_eulerCharacteristicZero
-- three-sphere-stick: finitely-many-orbits = true
public theorem certcb6085fc82c95088 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_finitelyManyOrbits
-- three-sphere-stick: fixed-point-property = false
public theorem cert44860731b4043377 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.ThreeSphereStick) :=
    TopologyByExample.threeSphereStick_not_fixedPointProperty
-- three-sphere-stick: h-space = true
public theorem certabbb6b5973ce2e4a : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_admitsHSpaceStructure
-- three-sphere-stick: homeomorphism-fixed-point-property = true
public theorem certbb6b1a4477f7514a : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_homeomorphismFixedPointProperty
-- three-sphere-stick: homogeneous = false
public theorem cert600dbf9799adc3c4 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.ThreeSphereStick) :=
    TopologyByExample.threeSphereStick_not_homogeneous
-- three-sphere-stick: simply-connected = true
public theorem certe38da4f50e07aec2 : SimplyConnectedSpace TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_simplyConnected
-- three-sphere-stick: subsingleton = false
public theorem cert285fdc474a5a6d1a : ¬(Subsingleton TopologyByExample.ThreeSphereStick) :=
    TopologyByExample.threeSphereStick_not_subsingleton
-- three-sphere-stick: torsion-free-homology = true
public theorem cert0dc8e82622ce193c : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ThreeSphereStick :=
    TopologyByExample.threeSphereStick_torsionFreeHomology
-- Condition nonempty of three-sphere-stick
public theorem cert8fe31811fe3fae2a : Nonempty TopologyByExample.ThreeSphereStick :=
    inferInstance
-- topologists-sine-curve
noncomputable example : TopologicalSpace TopologyByExample.TopologistsSineCurve := inferInstance
-- topologists-sine-curve: completely-metrizable = true
public theorem certcc6476e0bdc8e4d3 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.TopologistsSineCurve.isCompletelyMetrizableSpace
-- topologists-sine-curve: connected = true
public theorem cert783e05592f0c8a6e : PreconnectedSpace TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.TopologistsSineCurve.preconnectedSpace
-- topologists-sine-curve: cut-point-space = false
public theorem certdcef0e1862ee05ea : ¬(TopologyByExample.CutPointSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.CutMore.sineOrigin
-- topologists-sine-curve: embeddable-in-euclidean-space = true
public theorem cert6dc2320b543bb805 : TopologyByExample.EuclideanEmbeddable TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.EuclideanEmbeddable.planar
-- topologists-sine-curve: embeddable-in-real-line = false
public theorem cert3217207115a0e118 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.sineCurve_not_embeddableInRealLine
-- topologists-sine-curve: finitely-many-orbits = true
public theorem certbff7b221288bc150 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.HomeoGroups.SineOrbits.sine_finitelyManyOrbits
-- topologists-sine-curve: fixed-point-property = true
public theorem cert33930f84779883b4 : TopologyByExample.FixedPointProperty TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.PolishSpaces.sineCurve_fixedPointProperty
-- topologists-sine-curve: has-countable-dispersion-set = true
public theorem cert545c433ecc45824e : TopologyByExample.HasCountableDispersionSet TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.PolishSpaces.sineCurve_hasCountableDispersionSet
-- topologists-sine-curve: has-cut-point = true
public theorem cert7e9759ed190e51a4 : TopologyByExample.HasCutPoint TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.CutMore.sine
-- topologists-sine-curve: homogeneous = false
public theorem certd48528d9d9600a5d : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.sineCurve_not_homogeneous
-- topologists-sine-curve: locally-connected = false
public theorem cert9e9f04ea24f3518b : ¬(LocallyConnectedSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.TopologistsSineCurve.not_locallyConnectedSpace
-- topologists-sine-curve: path-connected = false
public theorem certf2fcd2cb2d3aef97 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.TopologistsSineCurve.not_pathPreconnectedSpace
-- topologists-sine-curve: rigid = false
public theorem certca83751f10639b5f : ¬(TopologyByExample.RigidSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.PolishSpaces.sineCurve_not_rigid
-- topologists-sine-curve: semilocally-simply-connected = true
public theorem certf5004554c141c32e : TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.HomotopyMore.sine
-- topologists-sine-curve: sigma-compact = true
public theorem cert54e52ec465756b0a : SigmaCompactSpace TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.TopologistsSineCurve.sigmaCompactSpace
-- topologists-sine-curve: sigma-connected = true
public theorem cert0e23b04be90233d3 : TopologyByExample.RadialMore.SigmaConnected TopologyByExample.TopologistsSineCurve :=
    TopologyByExample.RadialMore.sine
-- topologists-sine-curve: totally-path-disconnected = false
public theorem cert1f05292a476980ac : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.TopologistsSineCurve.not_totallyPathDisconnectedSpace
-- topologists-sine-curve: weakly-locally-compact = false
public theorem cert97cac6b98a28123b : ¬(WeaklyLocallyCompactSpace TopologyByExample.TopologistsSineCurve) :=
    TopologyByExample.TopologistsSineCurve.not_weaklyLocallyCompactSpace
-- Result topologists-sine-curve/path-components: The path components are the graph and the origin
noncomputable example := @TopologyByExample.TopologistsSineCurve.joined_iff
assert_standard_axioms TopologyByExample.TopologistsSineCurve.joined_iff
-- Result topologists-sine-curve/closure: The closure of the sine curve is the closed sine curve
noncomputable example := @TopologyByExample.SineCurves.closure_sineCurve
assert_standard_axioms TopologyByExample.SineCurves.closure_sineCurve
-- Condition nonempty of topologists-sine-curve
public theorem cert27a55a39cedd317d : Nonempty TopologyByExample.TopologistsSineCurve :=
    inferInstance
-- ultrafilter-corkscrew-tree-unit
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCorkscrewTreeUnit := inferInstance
-- ultrafilter-corkscrew-tree-unit: biconnected = true
public theorem certfac194255fd49959 : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    TopologyByExample.UltrafilterCorkscrewTreeUnit.biconnectedSpace
-- ultrafilter-corkscrew-tree-unit: cardinality-at-most-2-to-c = true
public theorem cert635c575f40f169b4 : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeUnit ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CorkscrewMillerMainClosures.unitTree_card_le_two_to_c
-- Case 1 of ultrafilter-corkscrew-tree-unit/cardinality-c: ch → cardinality-c = true
public theorem certc33c2e9c68d6aad4 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeUnit = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.CorkscrewMillerMainClosures.unitTree_card
-- Case 2 of ultrafilter-corkscrew-tree-unit/cardinality-c: ~ch → cardinality-c = false
public theorem cert163566d1fbc1a502 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeUnit = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.CorkscrewMillerMainClosures.unitTree_card
-- Case 1 of ultrafilter-corkscrew-tree-unit/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certed8d2c592fbfc0ec : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeUnit < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.CorkscrewMillerMainClosures.unitTree_card
-- Case 2 of ultrafilter-corkscrew-tree-unit/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certc0687fceac69e75e : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeUnit < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.CorkscrewMillerMainClosures.unitTree_card
-- ultrafilter-corkscrew-tree-unit: countable-chain-condition = false
public theorem cert1df8f97221cdc5fb : ¬(∀ S : Set (Set TopologyByExample.UltrafilterCorkscrewTreeUnit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctUnit_not_ccc
-- ultrafilter-corkscrew-tree-unit: countable-tightness = false
public theorem certfe3182993df6d687 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCorkscrewTreeUnit) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctUnit_not_countablyTightSpace
-- ultrafilter-corkscrew-tree-unit: countably-metacompact = true
public theorem certc213325a50ebb455 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    TopologyByExample.UltrafilterCorkscrewTreeUnit.countablyMetacompactSpace
-- ultrafilter-corkscrew-tree-unit: countably-paracompact = false
public theorem cert29067de954ffce8d : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.UltrafilterCorkscrewTreeUnit) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctUnit_not_countablyParacompactSpace
-- ultrafilter-corkscrew-tree-unit: has-countable-dispersion-set = true
public theorem cert5a4c2be4afaa9dd1 : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    TopologyByExample.CorkscrewMillerMainClosures.uctUnit_hasCountableDispersionSet
-- ultrafilter-corkscrew-tree-unit: has-dispersion-point = false
public theorem certed061561adab2ba1 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCorkscrewTreeUnit) :=
    TopologyByExample.UltrafilterCorkscrewTreeUnit.not_hasDispersionPoint
-- ultrafilter-corkscrew-tree-unit: homeomorphism-fixed-point-property = true
public theorem cert6e14a5f624237ea0 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    TopologyByExample.UltrafilterCorkscrewTree.homeomorphismFixedPointProperty
-- ultrafilter-corkscrew-tree-unit: metacompact = false
public theorem certca0c77debd7ff959 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeUnit) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctUnit_not_metacompactSpace
-- ultrafilter-corkscrew-tree-unit: regular = true
public theorem certa3a67bcc2fdd4daf : RegularSpace TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    TopologyByExample.UltrafilterCorkscrewTreeUnit.regularSpace
-- ultrafilter-corkscrew-tree-unit: second-category = false
public theorem certc57baa8fd3a0ff4e : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCorkscrewTreeUnit)) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctUnit_not_secondCategory
-- ultrafilter-corkscrew-tree-unit: sequentially-discrete = false
public theorem cert849ead5acddfd477 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.UltrafilterCorkscrewTreeUnit) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctUnit_not_sequentiallyDiscreteSpace
-- ultrafilter-corkscrew-tree-unit: strongly-connected = true
public theorem cert59d45adffb2bb863 : TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    TopologyByExample.UltrafilterCorkscrewTreeUnit.stronglyConnectedSpace
-- ultrafilter-corkscrew-tree-unit: subsingleton = false
public theorem certec715d690f2bf66b : ¬(Subsingleton TopologyByExample.UltrafilterCorkscrewTreeUnit) :=
    TopologyByExample.UltrafilterCorkscrewTreeUnit.not_subsingleton
-- ultrafilter-corkscrew-tree-unit: t1 = true
public theorem cert4c991220256171b3 : T1Space TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    TopologyByExample.UltrafilterCorkscrewTreeUnit.t1Space
-- Condition nonempty of ultrafilter-corkscrew-tree-unit
public theorem cert95436e6c5de926fa : Nonempty TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    inferInstance
-- Condition nontrivial of ultrafilter-corkscrew-tree-unit
public theorem cert66157df0c2e90a41 : Nontrivial TopologyByExample.UltrafilterCorkscrewTreeUnit :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces08
