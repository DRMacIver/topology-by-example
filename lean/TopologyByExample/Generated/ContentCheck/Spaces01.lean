/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.Bridges
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Cardinals.StandardCountArens
public import TopologyByExample.Cardinals.StandardDominatingReal
public import TopologyByExample.Cardinals.StandardLargeFans
public import TopologyByExample.Cardinals.StandardLong
public import TopologyByExample.Cardinals.StandardLongLex
public import TopologyByExample.Cardinals.StandardNatPower
public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Cardinals.StandardPlank
public import TopologyByExample.Cardinals.StandardProducts
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.Cardinals.StandardRays
public import TopologyByExample.Cardinals.StandardStoneBaire
public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Cardinals.StandardStoneWilansky
public import TopologyByExample.Cardinals.StandardTail
public import TopologyByExample.Cardinals.StandardTreeProducts
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CoreProductTransfers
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
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinNiemytzkiCorkscrew
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Spaces.CoarseSeparation
public import TopologyByExample.Spaces.CofiniteLeftRayOmegaOne
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Spaces.CorkscrewDispersionTreeNonUrysohn
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DieudonnePlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionCardinality
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DispersionDoubleHomeomorphisms
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.FiniteSupportCocountable
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.FiniteSupportPaths
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.HewittTelophase
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IntegerGroup
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LargeRigidTree
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLexicographicOrder
public import TopologyByExample.Spaces.LongRationalRay
public import TopologyByExample.Spaces.MarkerSeparation
public import TopologyByExample.Spaces.MillerAttachmentSpaces
public import TopologyByExample.Spaces.MillerCorkscrewAttachments
public import TopologyByExample.Spaces.MillerNyikosBlowUpSpaces
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NaturalsContinuumPower
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePlusOnePlusReverseOmega
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OmegaOneTimesSuccessor
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.PuncturedInterval
public import TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace
public import TopologyByExample.Spaces.RationalAffinePlaneHomeomorphisms
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidTreeAttachment
public import TopologyByExample.Spaces.RigidTreeExamples
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.SharpLayeredSpace
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SolomonVariantDouble
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.SuslinLine
public import TopologyByExample.Spaces.SwingleProfiles
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.UltrafilterCorkscrewTreeSpaces
public import TopologyByExample.Spaces.VanMill.All
public import TopologyByExample.Spaces.VanMill.Construction
public import TopologyByExample.Spaces.VanMill.Main
public import TopologyByExample.Spaces.VanMill.Maps
public import TopologyByExample.Spaces.VanMill.Powers
public import TopologyByExample.Spaces.WilanskyUltrafilterSpace
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.BingSupport
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityBoundCoverage
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOpenHomeoProducts
public import TopologyByExample.Theorems.CompactParacompactProfiles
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
public import TopologyByExample.Theorems.CountableOrdinalSpaces
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverMore
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionDoubleFixed
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.DomainTheoryMainClosures
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedDoubleLimits
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedFan
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomotopyMoreLocal
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LiphamCompactAndT2Harvest
public import TopologyByExample.Theorems.LiphamSeedProfiles
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LocalSeparation
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.MediumCluster5MainClosures
public import TopologyByExample.Theorems.MediumCluster6MainClosures
public import TopologyByExample.Theorems.MengerIntervals
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MiscMore
public import TopologyByExample.Theorems.MiscMoreSub
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NaturalsPowerMetacompact
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.NetworkValues
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NewHelperBaseMainClosures
public import TopologyByExample.Theorems.NoetherianValues
public import TopologyByExample.Theorems.NormalityObstructions
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderMoreCozero
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaIsolated
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerGroups
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealIntervalOperations
public import TopologyByExample.Theorems.RealLineIllustrations
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderOmegaOneTailBounded
public import TopologyByExample.Theorems.RightOrderOmegaOneTailClosures
public import TopologyByExample.Theorems.ScatteredGaps
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SineCurveArcs
public import TopologyByExample.Theorems.SineOrbits
public import TopologyByExample.Theorems.SinglePointUnique
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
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
public import TopologyByExample.Theorems.TightMorePowers
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WarsawCircleHomology
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical spaces, families, and values (shard 01)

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

namespace TopologyByExample.Generated.ContentCheck.Spaces01

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- arens-space
noncomputable example : TopologicalSpace TopologyByExample.ArensSpace := inferInstance
-- arens-space: countable-k-network = true
public theorem certfc963a27fe96d108 : TopologyByExample.CountableKNetwork TopologyByExample.ArensSpace :=
    TopologyByExample.ArensSpace.countableKNetwork
-- arens-space: countable = true
public theorem certb609d729ed558d70 : Countable TopologyByExample.ArensSpace :=
    inferInstance
-- arens-space: frechet-urysohn = false
public theorem certa94d823401a9b564 : ¬(FrechetUrysohnSpace TopologyByExample.ArensSpace) :=
    TopologyByExample.ArensSpace.not_frechetUrysohnSpace
-- arens-space: k-omega-1-space = true
public theorem certf6b0ec2b0ab0d4ae : TopologyByExample.CompactTests.KOmega false TopologyByExample.ArensSpace :=
    TopologyByExample.CompactTests.arens
-- arens-space: scattered = true
public theorem cert56c56c79a4a55cdf : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace :=
    TopologyByExample.ArensSpace.scatteredSpace
-- arens-space: sequential = true
public theorem cert3f3bc2847530e671 : SequentialSpace TopologyByExample.ArensSpace :=
    TopologyByExample.ArensSpace.instSequentialSpace
-- arens-space: sequentially-discrete = false
public theorem certb2a4c95ce99ae5b5 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ArensSpace) :=
    TopologyByExample.ArensSpace.not_sequentiallyDiscreteSpace
-- arens-space: symmetrizable = true
public theorem cert8ed67357a1460fb7 : TopologyByExample.Develop.Symmetrizable TopologyByExample.ArensSpace :=
    TopologyByExample.Develop.arens
-- arens-space: zero-dimensional = true
public theorem cert6c46ef6a0367041a : ZeroDimensionalSpace TopologyByExample.ArensSpace :=
    TopologyByExample.ArensSpace.instZeroDimensionalSpace
-- arens-space: first-countable = false
public theorem certc02ad5767f509418 : ¬(FirstCountableTopology TopologyByExample.ArensSpace) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.arens_character.ge))
-- Condition nonempty of arens-space
public theorem cert68406a5000da08fd : Nonempty TopologyByExample.ArensSpace :=
    inferInstance
-- cofinite-left-ray-omega-one
noncomputable example : TopologicalSpace TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
-- cofinite-left-ray-omega-one: basically-disconnected = false
public theorem cert9b3a4096e8948e03 : ¬(TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
    TopologyByExample.CofiniteLeftRayOmegaOne.not_basic
-- cofinite-left-ray-omega-one: cardinality-aleph-one = true
public theorem cert5b5fb82280c06171 : Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- cofinite-left-ray-omega-one: cardinality-at-most-2-to-c = true
public theorem certee903e8ab5a7ac48 : Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.cofiniteLeftRay
-- cofinite-left-ray-omega-one: cardinality-at-most-c = true
public theorem certbb99b408edbe72b4 : Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- Case 1 of cofinite-left-ray-omega-one/cardinality-c: ch → cardinality-c = true
public theorem cert8e46749704028569 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- Case 2 of cofinite-left-ray-omega-one/cardinality-c: ~ch → cardinality-c = false
public theorem certa5627c1e532d65df : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- Case 1 of cofinite-left-ray-omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certe4a68813e2801b2d : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- Case 2 of cofinite-left-ray-omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certc813c7277f30681b : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- cofinite-left-ray-omega-one: extremally-disconnected = false
public theorem cert4ca2b253e7adc750 : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) :=
    TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
-- cofinite-left-ray-omega-one: first-countable = true
public theorem cert8cc11cebd3f9822a : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne :=
    inferInstance
-- cofinite-left-ray-omega-one: locally-compact = true
public theorem certbbbf71a49abdec8f : LocallyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.TailCleanupMainClosures.cofiniteLeftRayOmegaOne_locallyCompactSpace
-- cofinite-left-ray-omega-one: locally-countable = true
public theorem cert210baba1e43d4ff8 : TopologyByExample.LocallyCountableSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.CofiniteLeftRayOmegaOne.locallyCountable
-- cofinite-left-ray-omega-one: locally-hausdorff = false
public theorem cert988fce48f72915ef : ¬(TopologyByExample.LocallyHausdorffSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
    TopologyByExample.LocallyHausdorffSpace.left
-- cofinite-left-ray-omega-one: locally-relatively-compact = false
public theorem cert08eb12b847969495 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
    TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
-- cofinite-left-ray-omega-one: scattered = true
public theorem cert17e1ba9fff5faa66 : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
-- cofinite-left-ray-omega-one: semiregular = false
public theorem cert81009125d996c007 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
    TopologyByExample.CofiniteLeftRayOmegaOne.not_semiregularSpace
-- cofinite-left-ray-omega-one: separable = true
public theorem certeb90e661f609e607 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
-- cofinite-left-ray-omega-one: sequentially-compact = true
public theorem cert3a09232cd5f5c149 : SeqCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.CofiniteLeftRayOmegaOne.seqCompactSpace
-- cofinite-left-ray-omega-one: t1 = true
public theorem certd5286cab3e796a47 : T1Space TopologyByExample.CofiniteLeftRayOmegaOne :=
    inferInstance
-- cofinite-left-ray-omega-one: weakly-locally-compact = true
public theorem certcf82e150e8441362 : WeaklyLocallyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.CofiniteLeftRayOmegaOne.weaklyLocallyCompactSpace
-- cofinite-left-ray-omega-one: hereditarily-separable = true
public theorem cert4243c6021787e8c5 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (TopologyByExample.Cardinals.Standard.hereditaryDensity_cofiniteLeft)
-- Result cofinite-left-ray-omega-one/infinite-ordinals-inseparable: No two infinite ordinals have disjoint neighbourhoods
noncomputable example := @TopologyByExample.CofiniteLeftRayOmegaOne.not_disjoint_nhds
assert_standard_axioms TopologyByExample.CofiniteLeftRayOmegaOne.not_disjoint_nhds
-- Result cofinite-left-ray-omega-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
assert_standard_axioms TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- Condition nonempty of cofinite-left-ray-omega-one
public theorem cert175bf376fe4ce717 : Nonempty TopologyByExample.CofiniteLeftRayOmegaOne :=
    inferInstance
-- compact-clopen-transversal
noncomputable example : TopologicalSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
-- compact-clopen-transversal: completely-metrizable = true
public theorem certe446fbdae34e22e8 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenTransversalSeed.Space :=
    inferInstance
-- compact-clopen-transversal: second-countable = true
public theorem cert7aed7337d392c1a2 : SecondCountableTopology TopologyByExample.ClopenTransversalSeed.Space :=
    inferInstance
-- compact-clopen-transversal: totally-disconnected = true
public theorem cert96015e2b1590fef6 : TotallyDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space :=
    inferInstance
-- compact-clopen-transversal: totally-separated = false
public theorem cert286d394f7b990336 : ¬(TotallySeparatedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
    TopologyByExample.ClopenTransversalSeed.not_totallySeparatedSpace
-- Result compact-clopen-transversal/compact-transversal: A proper compact Cantor clopen transversal
noncomputable example := @TopologyByExample.ClopenTransversalSeed.exists_compact_cantor_transversal
assert_standard_axioms TopologyByExample.ClopenTransversalSeed.exists_compact_cantor_transversal
-- Condition nonempty of compact-clopen-transversal
public theorem certe361bc48670dc9f2 : Nonempty TopologyByExample.ClopenTransversalSeed.Space :=
    inferInstance
-- Condition nontrivial of compact-clopen-transversal
public theorem cert410a0ca68fa52e30 : Nontrivial TopologyByExample.ClopenTransversalSeed.Space :=
    inferInstance
-- compact-ultrafilter-topology
noncomputable example : TopologicalSpace TopologyByExample.CompactUltrafilterTopology := inferInstance
-- compact-ultrafilter-topology: biconnected = true
public theorem cert327b00865aba45f9 : TopologyByExample.BiconnectedSpace TopologyByExample.CompactUltrafilterTopology :=
    TopologyByExample.CompactUltrafilterTopology.biconnectedSpace
-- compact-ultrafilter-topology: coherent = true
public theorem certb59071319e03e7a2 : TopologyByExample.CoherentSpace TopologyByExample.CompactUltrafilterTopology :=
    TopologyByExample.CompactUltrafilterTopology.coherentSpace
-- compact-ultrafilter-topology: compact = true
public theorem cert4e45e3fed5af7dcd : CompactSpace TopologyByExample.CompactUltrafilterTopology :=
    TopologyByExample.CompactUltrafilterTopology.compactSpace
-- compact-ultrafilter-topology: countable = true
public theorem certc829d8105f17f7c0 : Countable TopologyByExample.CompactUltrafilterTopology :=
    inferInstance
-- compact-ultrafilter-topology: first-countable = false
public theorem certf603a6b65b527672 : ¬(FirstCountableTopology TopologyByExample.CompactUltrafilterTopology) :=
    TopologyByExample.LiphamSpaces.compactUltrafilter_not_firstCountable
-- compact-ultrafilter-topology: has-dispersion-point = false
public theorem cert5df84e9fd69dfc54 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactUltrafilterTopology) :=
    TopologyByExample.CompactUltrafilterTopology.not_hasDispersionPoint
-- compact-ultrafilter-topology: homogeneous = false
public theorem certc9e3beb1920be7b4 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactUltrafilterTopology) :=
    TopologyByExample.LiphamSpaces.compactUltrafilter_not_homogeneous
-- compact-ultrafilter-topology: kc-space = false
public theorem cert17fccde6d9523dcf : ¬(TopologyByExample.KCSpace TopologyByExample.CompactUltrafilterTopology) :=
    TopologyByExample.SinglePointUnique.not_kc
-- compact-ultrafilter-topology: locally-compact = false
public theorem cert8e235d9d710c529e : ¬(LocallyCompactSpace TopologyByExample.CompactUltrafilterTopology) :=
    TopologyByExample.CompactUltrafilterTopology.not_locallyCompactSpace
-- compact-ultrafilter-topology: locally-connected = true
public theorem certb72eea5d836f6e43 : LocallyConnectedSpace TopologyByExample.CompactUltrafilterTopology :=
    TopologyByExample.CompactUltrafilterTopology.locallyConnectedSpace
-- compact-ultrafilter-topology: noetherian = false
public theorem cert2e747e11453b2502 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CompactUltrafilterTopology) :=
    TopologyByExample.NoetherianValues.ultrafilter
-- compact-ultrafilter-topology: totally-path-disconnected = true
public theorem certcae621d957f61015 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactUltrafilterTopology :=
    TopologyByExample.CompactUltrafilterTopology.totallyPathDisconnectedSpace
-- compact-ultrafilter-topology: unique-sequential-limits = true
public theorem certd6751eca8d6a7b3f : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CompactUltrafilterTopology :=
    TopologyByExample.SinglePointUnique.ultra
-- compact-ultrafilter-topology: countable-pi-character = false
public theorem certec6378471c06269b : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CompactUltrafilterTopology) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.compactUltra_piCharacter))
-- Condition nonempty of compact-ultrafilter-topology
public theorem cert661632a717b48eae : Nonempty TopologyByExample.CompactUltrafilterTopology :=
    inferInstance
-- Condition nontrivial of compact-ultrafilter-topology
public theorem cert5f6787ea3aa54b32 : Nontrivial TopologyByExample.CompactUltrafilterTopology :=
    inferInstance
-- continuum-sequential-fan
noncomputable example : TopologicalSpace TopologyByExample.CoreProductTransfers.ContinuumSequentialFan := inferInstance
-- continuum-sequential-fan: cardinality-c = true
public theorem certdf6f504015e132f4 : Cardinal.mk TopologyByExample.CoreProductTransfers.ContinuumSequentialFan = Cardinal.continuum :=
    TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
-- continuum-sequential-fan: first-countable = false
public theorem certbf013c6d4df825bd : ¬(FirstCountableTopology TopologyByExample.CoreProductTransfers.ContinuumSequentialFan) :=
    TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_not_firstCountable
-- continuum-sequential-fan: frechet-urysohn = true
public theorem cert2dc4626c98f86550 : FrechetUrysohnSpace TopologyByExample.CoreProductTransfers.ContinuumSequentialFan :=
    inferInstance
-- continuum-sequential-fan: paracompact = true
public theorem certc226fb03ffe6b803 : ParacompactSpace TopologyByExample.CoreProductTransfers.ContinuumSequentialFan :=
    TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_paracompact
-- continuum-sequential-fan: perfectly-normal = true
public theorem cert2ac8c429463b877a : PerfectlyNormalSpace TopologyByExample.CoreProductTransfers.ContinuumSequentialFan :=
    TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
-- continuum-sequential-fan: scattered = true
public theorem cert8dfece831c037c6f : TopologyByExample.ScatteredSpace TopologyByExample.CoreProductTransfers.ContinuumSequentialFan :=
    TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
-- continuum-sequential-fan: countable-chain-condition = false
public theorem cert44b0cffe66c0672c : ¬(∀ S : Set (Set TopologyByExample.CoreProductTransfers.ContinuumSequentialFan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LargeFans.seq_cellularity))
-- continuum-sequential-fan: countable-extent = false
public theorem certfc7e532fded8c060 : ¬(∀ s : Set TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LargeFans.seq_extent))
-- continuum-sequential-fan: weight-at-most-c = false
public theorem cert2dc01b2c29689d83 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CoreProductTransfers.ContinuumSequentialFan) :=
    mt TopologyByExample.Cardinals.weight_le_continuum_iff.mpr (not_le_of_gt (TopologyByExample.Cardinals.Standard.continuum_lt_dominatingReal.trans_le (TopologyByExample.Cardinals.Standard.LargeFans.seq_character.ge.trans (TopologyByExample.Cardinals.character_le_weight _))))
-- continuum-sequential-fan: countable-pi-character = true
public theorem cert6be8f83a9e093572 : TopologyByExample.CountablePiCharacter TopologyByExample.CoreProductTransfers.ContinuumSequentialFan :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.LargeFans.seq_piCharacter (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- Condition nonempty of continuum-sequential-fan
public theorem cert6c3f6ef6dbc0c116 : Nonempty TopologyByExample.CoreProductTransfers.ContinuumSequentialFan :=
    inferInstance
-- corkscrew-dispersion-tree-non-urysohn
noncomputable example : TopologicalSpace TopologyByExample.S1ClusterCT2NonUrysohnCM := inferInstance
-- corkscrew-dispersion-tree-non-urysohn: cardinality-at-most-c = true
public theorem cert3b60688e64397d36 : Cardinal.mk TopologyByExample.S1ClusterCT2NonUrysohnCM ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.DispersionCardinality.dispersionTree_card
-- Case 1 of corkscrew-dispersion-tree-non-urysohn/cardinality-c: ch → cardinality-c = true
public theorem cert223476c647b41dba : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.S1ClusterCT2NonUrysohnCM = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.DispersionCardinality.dispersionTree_card
-- Case 2 of corkscrew-dispersion-tree-non-urysohn/cardinality-c: ~ch → cardinality-c = false
public theorem cert91858a4b2137d299 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.S1ClusterCT2NonUrysohnCM = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.DispersionCardinality.dispersionTree_card
-- Case 1 of corkscrew-dispersion-tree-non-urysohn/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certdd99919f6ba1ab99 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.S1ClusterCT2NonUrysohnCM < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.DispersionCardinality.dispersionTree_card
-- Case 2 of corkscrew-dispersion-tree-non-urysohn/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert1a7fbb5633c3aee4 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.S1ClusterCT2NonUrysohnCM < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.DispersionCardinality.dispersionTree_card
-- corkscrew-dispersion-tree-non-urysohn: countable-chain-condition = false
public theorem cert897ccdfc33ae9d97 : ¬(∀ S : Set (Set TopologyByExample.S1ClusterCT2NonUrysohnCM), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster6MainClosures.cdtNonUrysohn_not_ccc
-- corkscrew-dispersion-tree-non-urysohn: countable-tightness = false
public theorem certada7bda60664c1fe : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.S1ClusterCT2NonUrysohnCM) :=
    TopologyByExample.MediumCluster6MainClosures.cdtNonUrysohn_not_countablyTightSpace
-- corkscrew-dispersion-tree-non-urysohn: countable = false
public theorem cert6c4e33b0025d07c9 : ¬(Countable TopologyByExample.S1ClusterCT2NonUrysohnCM) :=
    TopologyByExample.DispersionCardinality.dispersionTree_not_countable
-- corkscrew-dispersion-tree-non-urysohn: countably-metacompact = true
public theorem certf9bd123a2a58f01e : TopologyByExample.CountablyMetacompactSpace TopologyByExample.S1ClusterCT2NonUrysohnCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnCM.countablyMetacompactSpace
-- corkscrew-dispersion-tree-non-urysohn: countably-paracompact = false
public theorem cert25e61dd874959cd2 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.S1ClusterCT2NonUrysohnCM) :=
    TopologyByExample.MediumCluster6MainClosures.cdtNonUrysohn_not_countablyParacompactSpace
-- corkscrew-dispersion-tree-non-urysohn: has-dispersion-point = true
public theorem cert01768919d4716a8e : TopologyByExample.HasDispersionPoint TopologyByExample.S1ClusterCT2NonUrysohnCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnCM.hasDispersionPoint
-- corkscrew-dispersion-tree-non-urysohn: metacompact = false
public theorem cert61ecfcac3f63a7e9 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.S1ClusterCT2NonUrysohnCM) :=
    TopologyByExample.MediumCluster6MainClosures.cdtNonUrysohn_not_metacompactSpace
-- corkscrew-dispersion-tree-non-urysohn: second-category = false
public theorem cert85cf52f6fd3c698d : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.S1ClusterCT2NonUrysohnCM)) :=
    TopologyByExample.MediumCluster6MainClosures.cdtNonUrysohn_not_secondCategory
-- corkscrew-dispersion-tree-non-urysohn: semiregular = true
public theorem cert7da9aaa6c407005a : TopologyByExample.SemiregularSpace TopologyByExample.S1ClusterCT2NonUrysohnCM :=
    TopologyByExample.MediumCluster6MainClosures.cdtNonUrysohn_semiregularSpace
-- corkscrew-dispersion-tree-non-urysohn: sequentially-discrete = false
public theorem cert28ac5eada79f91a4 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.S1ClusterCT2NonUrysohnCM) :=
    TopologyByExample.MediumCluster6MainClosures.cdtNonUrysohn_not_sequentiallyDiscreteSpace
-- corkscrew-dispersion-tree-non-urysohn: strongly-connected = true
public theorem cert0927af3adc3e3d14 : TopologyByExample.StronglyConnectedSpace TopologyByExample.S1ClusterCT2NonUrysohnCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnCM.stronglyConnectedSpace
-- corkscrew-dispersion-tree-non-urysohn: subsingleton = false
public theorem cert96d1b03c31a897b0 : ¬(Subsingleton TopologyByExample.S1ClusterCT2NonUrysohnCM) :=
    TopologyByExample.S1ClusterCT2NonUrysohnCM.not_subsingleton
-- corkscrew-dispersion-tree-non-urysohn: t2 = true
public theorem certec8a3fc34112a834 : T2Space TopologyByExample.S1ClusterCT2NonUrysohnCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnCM.t2Space
-- corkscrew-dispersion-tree-non-urysohn: urysohn = false
public theorem certdf582e2541f19a90 : ¬(T25Space TopologyByExample.S1ClusterCT2NonUrysohnCM) :=
    TopologyByExample.S1ClusterCT2NonUrysohnCM.not_t25Space
-- Result corkscrew-dispersion-tree-non-urysohn/cardinality: Cardinality
noncomputable example := @TopologyByExample.DispersionCardinality.dispersionTree_card
assert_standard_axioms TopologyByExample.DispersionCardinality.dispersionTree_card
-- Condition nonempty of corkscrew-dispersion-tree-non-urysohn
public theorem cert3b94627ec196fe4a : Nonempty TopologyByExample.S1ClusterCT2NonUrysohnCM :=
    inferInstance
-- Condition nontrivial of corkscrew-dispersion-tree-non-urysohn
public theorem certb364c1fe5183a82a : Nontrivial TopologyByExample.S1ClusterCT2NonUrysohnCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnCM.nontrivial
-- deleted-bernstein-niemytzki-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted := inferInstance
-- deleted-bernstein-niemytzki-corkscrew: completely-regular = false
public theorem certa7fa7bfd9a8e165d : ¬(CompletelyRegularSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted) :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted.not_completelyRegularSpace
-- deleted-bernstein-niemytzki-corkscrew: connected = true
public theorem cert016cc861153fb457 : PreconnectedSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted.preconnectedSpace
-- deleted-bernstein-niemytzki-corkscrew: countably-metacompact = true
public theorem certc7db40ffdf0f7058 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted.countablyMetacompactSpace
-- deleted-bernstein-niemytzki-corkscrew: countably-paracompact = false
public theorem certec115ab1e2eb3612 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted) :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.deleted_not_countablyParacompactSpace
-- deleted-bernstein-niemytzki-corkscrew: first-countable = true
public theorem certc592c3a2bbd334e1 : FirstCountableTopology TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.deleted_firstCountableTopology
-- deleted-bernstein-niemytzki-corkscrew: functionally-hausdorff = true
public theorem certe68312f3d7efc490 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted.functionallyHausdorffSpace
-- deleted-bernstein-niemytzki-corkscrew: has-countable-dispersion-set = false
public theorem cert23d65e8963b1fc16 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted) :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.deleted_not_hasCountableDispersionSet
-- deleted-bernstein-niemytzki-corkscrew: locally-path-connected = true
public theorem cert442a4819ffcb5b04 : LocallyPathConnectedSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted.locallyPathConnectedSpace
-- deleted-bernstein-niemytzki-corkscrew: pseudocompact = false
public theorem cert6bf357b32e716c01 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted) :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.deleted_not_pseudocompactSpace
-- deleted-bernstein-niemytzki-corkscrew: regular = true
public theorem cert87a38ab57f943b5d : RegularSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    inferInstance
-- deleted-bernstein-niemytzki-corkscrew: second-category = true
public theorem certb6facddee46cf0da : ¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted) :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.deleted_secondCategory
-- deleted-bernstein-niemytzki-corkscrew: separable = true
public theorem certa93adfe27d2c9a41 : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.deleted_separableSpace
-- deleted-bernstein-niemytzki-corkscrew: t2 = true
public theorem cert35ac6946313c70ba : T2Space TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    inferInstance
-- Condition nonempty of deleted-bernstein-niemytzki-corkscrew
public theorem certe57d85c157537b02 : Nonempty TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    inferInstance
-- Condition nontrivial of deleted-bernstein-niemytzki-corkscrew
public theorem certc4301f7eadf4b5b0 : Nontrivial TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    inferInstance
-- dieudonne-plank
noncomputable example : TopologicalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := inferInstance
-- dieudonne-plank: completely-normal = false
public theorem cert4f29283e0f707234 : ¬(CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    TopologyByExample.DieudonnePlank.not_completelyNormalSpace
-- dieudonne-plank: countable-chain-condition = false
public theorem certacf91a8baa415461 : ¬(∀ S : Set (Set (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cellularity_dieudonne))
-- dieudonne-plank: gdelta-points = false
public theorem cert08ed592b0c57e44e : ¬(∀ x : (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})), IsGδ ({x} : Set (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.pseudocharacter_dieudonne)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- dieudonne-plank: countable-pi-character = false
public theorem cert944320d09b15a9cb : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_dieudonne.ge))
-- Result dieudonne-plank/deleted-plank-not-normal: The plank without its corner is an open subspace that is not normal
noncomputable example := @TopologyByExample.DieudonnePlank.isOpen_deleted_and_not_normalSpace
assert_standard_axioms TopologyByExample.DieudonnePlank.isOpen_deleted_and_not_normalSpace
-- dispersion-point-double
noncomputable example : TopologicalSpace TopologyByExample.DispersionDouble.Space := inferInstance
-- dispersion-point-double: compact-open-homeo-group = false
public theorem certc52f08dc99e81eb1 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DispersionDouble.Space) :=
    TopologyByExample.DispersionDouble.not_compactOpenHomeoGroup
-- dispersion-point-double: completely-metrizable = true
public theorem certee91cd9060c41550 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DispersionDouble.Space :=
    inferInstance
-- dispersion-point-double: dim-at-most-one = true
public theorem certbbb100f567413432 : TopologyByExample.DimAtMostOneSpace TopologyByExample.DispersionDouble.Space :=
    TopologyByExample.PolishSpaces.dispersionDouble_dimAtMostOne
-- dispersion-point-double: embeddable-in-real-line = false
public theorem certccf925b7b9a385d7 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DispersionDouble.Space) :=
    TopologyByExample.PolishSpaces.dispersionDouble_not_embeddableInRealLine
-- dispersion-point-double: fixed-point-property = true
public theorem cert5096e9ec8e37a48e : TopologyByExample.FixedPointProperty TopologyByExample.DispersionDouble.Space :=
    TopologyByExample.DispersionDouble.fixedPointProperty
-- dispersion-point-double: has-dispersion-point = true
public theorem certf9093f3fc3bebdf0 : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionDouble.Space :=
    inferInstance
-- dispersion-point-double: homogeneous = false
public theorem cert3c256fd4083cde81 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DispersionDouble.Space) :=
    TopologyByExample.PolishSpaces.dispersionDouble_not_homogeneous
-- dispersion-point-double: nowhere-locally-compact = true
public theorem certcddd2f5cab642daa : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DispersionDouble.Space :=
    TopologyByExample.PolishSpaces.dispersionDouble_nowhereLocallyCompact
-- dispersion-point-double: rigid = false
public theorem cert059df21bed30424a : ¬(TopologyByExample.RigidSpace TopologyByExample.DispersionDouble.Space) :=
    TopologyByExample.PolishSpaces.dispersionDouble_not_rigid
-- dispersion-point-double: second-countable = true
public theorem certa5a620af81d0d560 : SecondCountableTopology TopologyByExample.DispersionDouble.Space :=
    inferInstance
-- dispersion-point-double: sigma-compact = false
public theorem cert54de5dca0db5209b : ¬(SigmaCompactSpace TopologyByExample.DispersionDouble.Space) :=
    TopologyByExample.DispersionDouble.not_sigmaCompactSpace
-- Result dispersion-point-double/two-closed-copies: Two closed copies meeting at two points
noncomputable example := @TopologyByExample.DispersionDouble.closed_copy_description
assert_standard_axioms TopologyByExample.DispersionDouble.closed_copy_description
-- Result dispersion-point-double/nonliftable-circle-map: A circle map without a continuous real lift
noncomputable example := @TopologyByExample.DispersionDouble.circleMap_continuous_no_lift
assert_standard_axioms TopologyByExample.DispersionDouble.circleMap_continuous_no_lift
-- Condition nonempty of dispersion-point-double
public theorem certe25df4f388202e25 : Nonempty TopologyByExample.DispersionDouble.Space :=
    inferInstance
-- double-solomon-repeated-isolated-levels
noncomputable example : TopologicalSpace TopologyByExample.SolomonVariantDouble.Space := inferInstance
-- double-solomon-repeated-isolated-levels: cardinality-c = true
public theorem certb15c860d0481a36f : Cardinal.mk TopologyByExample.SolomonVariantDouble.Space = Cardinal.continuum :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantDoubleClosures.mk_eq_continuum
-- double-solomon-repeated-isolated-levels: completely-regular = true
public theorem certcc5cbb417f0cbaa7 : CompletelyRegularSpace TopologyByExample.SolomonVariantDouble.Space :=
    inferInstance
-- double-solomon-repeated-isolated-levels: countable-chain-condition = false
public theorem cert35ab1950d654b56c : ¬(∀ S : Set (Set TopologyByExample.SolomonVariantDouble.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantDoubleClosures.not_ccc
-- double-solomon-repeated-isolated-levels: countably-metacompact = true
public theorem cert373cf7b0f9c38325 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonVariantDouble.Space :=
    TopologyByExample.SolomonVariantDouble.countablyMetacompactSpace
-- double-solomon-repeated-isolated-levels: countably-paracompact = false
public theorem cert7d0e8092fbc77227 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SolomonVariantDouble.Space) :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantDoubleClosures.not_countablyParacompactSpace
-- double-solomon-repeated-isolated-levels: first-countable = true
public theorem cert05a2ec6afb963dd6 : FirstCountableTopology TopologyByExample.SolomonVariantDouble.Space :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantDoubleClosures.firstCountableTopology
-- double-solomon-repeated-isolated-levels: metacompact = false
public theorem cert6026a8dc8c17bc2c : ¬(TopologyByExample.MetacompactSpace TopologyByExample.SolomonVariantDouble.Space) :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantDoubleClosures.not_metacompactSpace
-- double-solomon-repeated-isolated-levels: normal = false
public theorem cert32d3b761390aa0b1 : ¬(NormalSpace TopologyByExample.SolomonVariantDouble.Space) :=
    TopologyByExample.SolomonVariantDouble.not_normalSpace
-- double-solomon-repeated-isolated-levels: pseudocompact = false
public theorem certefcfdc189d954bca : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SolomonVariantDouble.Space) :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantDoubleClosures.not_pseudocompactSpace
-- double-solomon-repeated-isolated-levels: scattered = true
public theorem cert96eb9e5108d2eecb : TopologyByExample.ScatteredSpace TopologyByExample.SolomonVariantDouble.Space :=
    TopologyByExample.SolomonVariantDouble.scatteredSpace
-- double-solomon-repeated-isolated-levels: t2 = true
public theorem certe922682427097605 : T2Space TopologyByExample.SolomonVariantDouble.Space :=
    inferInstance
-- double-solomon-repeated-isolated-levels: totally-separated = false
public theorem cert9f530a12b3d0ca6b : ¬(TotallySeparatedSpace TopologyByExample.SolomonVariantDouble.Space) :=
    TopologyByExample.SolomonVariantDouble.not_totallySeparatedSpace
-- Condition nonempty of double-solomon-repeated-isolated-levels
public theorem cert86b806896a45c0f8 : Nonempty TopologyByExample.SolomonVariantDouble.Space :=
    inferInstance
-- Condition nontrivial of double-solomon-repeated-isolated-levels
public theorem certe5537af37a69c3f0 : Nontrivial TopologyByExample.SolomonVariantDouble.Space :=
    inferInstance
-- finite-support-extension-real-line
noncomputable example : TopologicalSpace (TopologyByExample.FiniteSupportExtension ℝ) := inferInstance
-- finite-support-extension-real-line: anticompact = false
public theorem certee38a71266f2002b : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.FiniteSupportExtension ℝ)) :=
    TopologyByExample.FiniteSupportExtension.not_anticompact_real
-- finite-support-extension-real-line: arc-connected = false
public theorem certc6e257b68fbb957c : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.FiniteSupportExtension ℝ)) :=
    TopologyByExample.FiniteSupportExtension.not_arcConnected
-- finite-support-extension-real-line: cardinality-c = true
public theorem cert497ae38ce43f07b8 : Cardinal.mk (TopologyByExample.FiniteSupportExtension ℝ) = Cardinal.continuum :=
    TopologyByExample.FiniteSupportExtension.mk_eq.trans Cardinal.mk_real
-- finite-support-extension-real-line: countable-dense-homogeneous = false
public theorem cert57db86a65bbfe539 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.FiniteSupportExtension ℝ)) :=
    TopologyByExample.FiniteSupportExtension.not_cdh_real
-- finite-support-extension-real-line: has-isolated-point = true
public theorem certa425a1f733e6fc5f : TopologyByExample.HasIsolatedPoint (TopologyByExample.FiniteSupportExtension ℝ) :=
    inferInstance
-- finite-support-extension-real-line: simply-connected = false
public theorem cert3dc360fd7814fecb : ¬(SimplyConnectedSpace (TopologyByExample.FiniteSupportExtension ℝ)) :=
    TopologyByExample.FiniteSupportExtension.not_simplyConnected_real
-- finite-support-extension-real-line: ultraconnected = true
public theorem cert50a7de34b7170109 : TopologyByExample.UltraconnectedSpace (TopologyByExample.FiniteSupportExtension ℝ) :=
    inferInstance
-- Condition nonempty of finite-support-extension-real-line
public theorem cert5e906a4da6708655 : Nonempty (TopologyByExample.FiniteSupportExtension ℝ) :=
    inferInstance
-- Condition nontrivial of finite-support-extension-real-line
public theorem cert91ad49f2b1a1eb31 : Nontrivial (TopologyByExample.FiniteSupportExtension ℝ) :=
    inferInstance
-- gruenhage-nyikos-zd
noncomputable example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) := inferInstance
-- gruenhage-nyikos-zd: cardinality-at-most-c = true
public theorem cert1a6a0d46280c86a2 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) ≤ Cardinal.continuum :=
    TopologyByExample.GruenhageNyikosZd.cardinalityAtMostContinuum
-- gruenhage-nyikos-zd: cardinality-c = true
public theorem cert7a756959efad6aa2 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.gruenhageNyikosZd_cardinalityContinuum required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch
-- gruenhage-nyikos-zd: compact = true
public theorem cert3f286ed7ef619599 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompactSpace (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosZd.instCompactSpace
-- gruenhage-nyikos-zd: completely-normal = true
public theorem certd75a03a4d66e8773 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompletelyNormalSpace (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosZd.instCompletelyNormalSpace
-- gruenhage-nyikos-zd: first-countable = true
public theorem cert7804f32eb62e5cb0 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : FirstCountableTopology (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosZd.instFirstCountableTopology
-- gruenhage-nyikos-zd: hereditarily-paracompact = false
public theorem certc4bde384cadca599 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.GruenhageNyikosZd.not_hereditarilyParacompactSpace
-- gruenhage-nyikos-zd: hereditarily-separable = false
public theorem certb1866ceb83f1963f (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.GruenhageNyikosZd.not_hereditarilySeparableSpace
-- gruenhage-nyikos-zd: scattered = false
public theorem certd572ac12a93f42a6 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.GruenhageNyikosZd.not_scatteredSpace
-- gruenhage-nyikos-zd: separable = true
public theorem cert0b2bda6676852695 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace.SeparableSpace (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosZd.instSeparableSpace
-- gruenhage-nyikos-zd: t2 = true
public theorem certb230946845852dd2 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : T2Space (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosZd.instT2Space
-- gruenhage-nyikos-zd: zero-dimensional = true
public theorem cert1312a8b29f571609 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ZeroDimensionalSpace (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosZd.instZeroDimensionalSpace
-- Condition nonempty of gruenhage-nyikos-zd
public theorem cert89f2450d8b6941e0 (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nonempty (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosZd.nonempty
-- Condition nontrivial of gruenhage-nyikos-zd
public theorem certc0427062e2f3587d (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nontrivial (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosZd.nontrivial
-- hilbert-cube-with-tail
noncomputable example : TopologicalSpace TopologyByExample.HilbertCubeWithTail := inferInstance
-- hilbert-cube-with-tail: compact = true
public theorem certcc3619482f1f1c9d : CompactSpace TopologyByExample.HilbertCubeWithTail :=
    TopologyByExample.HilbertCubeWithTail.compactSpace
-- hilbert-cube-with-tail: completely-metrizable = true
public theorem certf123230d365cd20c : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HilbertCubeWithTail :=
    TopologyByExample.HilbertCubeWithTail.isCompletelyMetrizableSpace
-- hilbert-cube-with-tail: contractible = true
public theorem certe3d6597e5eaa851e : ContractibleSpace TopologyByExample.HilbertCubeWithTail :=
    TopologyByExample.HilbertCubeWithTail.contractibleSpace
-- hilbert-cube-with-tail: countable-dense-homogeneous = false
public theorem cert95ae2ac32ddf0721 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail) :=
    TopologyByExample.HilbertCubeWithTail.not_countableDenseHomogeneousSpace
-- hilbert-cube-with-tail: embeddable-in-real-line = false
public theorem certa1e723fda160d305 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) :=
    TopologyByExample.HilbertCubeWithTail.not_embeddableInRealLine
-- hilbert-cube-with-tail: fixed-point-property = true
public theorem cert30e8e18392fadca0 : TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail :=
    TopologyByExample.HilbertCubeWithTail.fixedPointProperty
-- hilbert-cube-with-tail: has-countable-dispersion-set = false
public theorem cert7b9f2f7d36cfedc3 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail) :=
    TopologyByExample.HilbertCubeWithTail.not_hasCountableDispersionSet
-- hilbert-cube-with-tail: homogeneous = false
public theorem cert11c81f747095ed16 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail) :=
    TopologyByExample.HilbertCubeWithTail.not_homogeneousSpace
-- hilbert-cube-with-tail: locally-connected = true
public theorem certbd2fd2c32368247c : LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail :=
    TopologyByExample.HilbertCubeWithTail.locallyConnectedSpace
-- hilbert-cube-with-tail: rigid = false
public theorem cert5f12abc5164b3711 : ¬(TopologyByExample.RigidSpace TopologyByExample.HilbertCubeWithTail) :=
    TopologyByExample.HilbertCubeWithTail.not_rigidSpace
-- hilbert-cube-with-tail: second-countable = true
public theorem certda861993078a2027 : SecondCountableTopology TopologyByExample.HilbertCubeWithTail :=
    TopologyByExample.HilbertCubeWithTail.secondCountableTopology
-- hilbert-cube-with-tail: t2 = true
public theorem certb2fd96c2a3edb8c9 : T2Space TopologyByExample.HilbertCubeWithTail :=
    TopologyByExample.HilbertCubeWithTail.t2Space
-- hilbert-cube-with-tail: weakly-infinite-dimensional = false
public theorem cert5ea93a1a589f61cc : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
    TopologyByExample.HilbertCubeWithTail.not_weaklyInfiniteDimensionalSpace
-- Condition nonempty of hilbert-cube-with-tail
public theorem cert1dec55d249921541 : Nonempty TopologyByExample.HilbertCubeWithTail :=
    (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
-- Condition nontrivial of hilbert-cube-with-tail
public theorem cert4fc5ea2bfd2a4474 : Nontrivial TopologyByExample.HilbertCubeWithTail :=
    TopologyByExample.HilbertCubeWithTail.nontrivial
-- indiscrete-pair-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) := inferInstance
-- indiscrete-pair-closed-extension: biconnected = true
public theorem cert1f62a7bdc393ba5d : TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) :=
    TopologyByExample.DispersionExamples.closedExtensionPair_biconnected
-- indiscrete-pair-closed-extension: countable = true
public theorem cert47c32737e2e59590 : Countable (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) :=
    TopologyByExample.CardinalitySpaceCoverage.closedExtensionPair_countable
-- indiscrete-pair-closed-extension: has-closed-point = false
public theorem certa2add14d8deba313 : ¬(TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (WithTopology Bool ⊤))) :=
    TopologyByExample.ClosedExtension.pair_noClosedPoint
-- knaster-kuratowski-fan
noncomputable example : TopologicalSpace TopologyByExample.KnasterKuratowskiFan := inferInstance
-- knaster-kuratowski-fan: baire = true
public theorem certe4b505bb3ffa2be9 : BaireSpace TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.KnasterKuratowskiFan.baireSpace
-- knaster-kuratowski-fan: completely-metrizable = false
public theorem certa95233bef7615bbb : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterKuratowskiFan) :=
    TopologyByExample.KnasterKuratowskiFan.not_isCompletelyMetrizableSpace
-- knaster-kuratowski-fan: connected = true
public theorem certdef7055d0e1ff923 : PreconnectedSpace TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.KnasterKuratowskiFan.preconnectedSpace
-- knaster-kuratowski-fan: countable-dimensional = true
public theorem certe1cb7f9fdb94d757 : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.KnasterDowkerBouquet.fan_dimension
-- knaster-kuratowski-fan: embeddable-in-euclidean-space = true
public theorem certe8bdd12f0e932c71 : TopologyByExample.EuclideanEmbeddable TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.EuclideanEmbeddable.planar
-- knaster-kuratowski-fan: fixed-point-property = true
public theorem cert7077364dca8fa983 : TopologyByExample.FixedPointProperty TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.KnasterKuratowskiFan.fixedPointProperty
-- knaster-kuratowski-fan: has-dispersion-point = true
public theorem certf9df3d88f785ee47 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.DispersionExamples.knasterKuratowski_hasDispersionPoint
-- knaster-kuratowski-fan: locally-connected = false
public theorem cert86a65f547eda9a89 : ¬(LocallyConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
    TopologyByExample.KnasterKuratowskiFan.not_locallyConnectedSpace
-- knaster-kuratowski-fan: menger = false
public theorem certd30220a680805aa0 : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.KnasterKuratowskiFan) :=
    TopologyByExample.MengerMore.fan
-- knaster-kuratowski-fan: metrizable = true
public theorem cert104f1411fb455cf3 : TopologicalSpace.MetrizableSpace TopologyByExample.KnasterKuratowskiFan :=
    inferInstance
-- knaster-kuratowski-fan: second-countable = true
public theorem cert19f4d9c0e9b6de30 : SecondCountableTopology TopologyByExample.KnasterKuratowskiFan :=
    inferInstance
-- knaster-kuratowski-fan: sigma-compact = false
public theorem cert6abc0ca93f1c30ed : ¬(SigmaCompactSpace TopologyByExample.KnasterKuratowskiFan) :=
    TopologyByExample.KnasterKuratowskiFan.not_sigmaCompactSpace
-- knaster-kuratowski-fan: totally-path-disconnected = true
public theorem cert17fe2e41bd2d1d57 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.KnasterKuratowskiFan.totallyPathDisconnectedSpace
-- Result knaster-kuratowski-fan/endpoints: The endpoints of the deleted intervals
noncomputable example := @TopologyByExample.KnasterKuratowski.cantorSet_endpoints_structure
assert_standard_axioms TopologyByExample.KnasterKuratowski.cantorSet_endpoints_structure
-- Result knaster-kuratowski-fan/dispersion-point: The apex is a dispersion point
noncomputable example := @TopologyByExample.KnasterKuratowskiFan.totallyDisconnectedSpace_compl_apex
assert_standard_axioms TopologyByExample.KnasterKuratowskiFan.totallyDisconnectedSpace_compl_apex
-- Condition nonempty of knaster-kuratowski-fan
public theorem cert57d294e6829656e3 : Nonempty TopologyByExample.KnasterKuratowskiFan :=
    inferInstance
-- large-rigid-tree-2-to-c
noncomputable example : TopologicalSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) := inferInstance
-- large-rigid-tree-2-to-c: anticompact = true
public theorem certa8c52b4a6da52e0e : TopologyByExample.AnticompactSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) :=
    inferInstance
-- large-rigid-tree-2-to-c: cardinality-2-to-c = true
public theorem cert3a366df209158ca5 : Cardinal.mk (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) = 2 ^ Cardinal.continuum :=
    TopologyByExample.LargeRigidTree.realPowerset_cardinality
-- large-rigid-tree-2-to-c: cardinality-at-most-2-to-c = true
public theorem cert3f1220b9569dbcf9 : Cardinal.mk (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.LargeRigidTree.realPowerset_cardinality.le
-- large-rigid-tree-2-to-c: countable-chain-condition = false
public theorem cert5792969d5b0a672a : ¬(∀ S : Set (Set (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LargeRigidTree.not_ccc ((ℝ × Set ℝ))
-- large-rigid-tree-2-to-c: countable-tightness = false
public theorem cert203a0bd0c97c5c6a : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ))) :=
    TopologyByExample.LargeRigidTree.not_countablyTight ((ℝ × Set ℝ))
-- large-rigid-tree-2-to-c: extremally-disconnected = true
public theorem certb0c92702338a7c42 : ExtremallyDisconnected (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) :=
    inferInstance
-- large-rigid-tree-2-to-c: hereditarily-paracompact = true
public theorem cert330c618e303f00d6 : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) :=
    inferInstance
-- large-rigid-tree-2-to-c: lindelof = false
public theorem certff160fd5c358d97d : ¬(LindelofSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ))) :=
    TopologyByExample.LargeRigidTree.not_lindelof ((ℝ × Set ℝ))
-- large-rigid-tree-2-to-c: perfectly-normal = true
public theorem certd95018fce0908217 : PerfectlyNormalSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) :=
    inferInstance
-- large-rigid-tree-2-to-c: radial = false
public theorem certa4b8776b8ebc3653 : ¬(TopologyByExample.RadialSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ))) :=
    TopologyByExample.LargeRigidTree.not_radial ((ℝ × Set ℝ))
-- large-rigid-tree-2-to-c: rigid = true
public theorem cert33dada6fb184d9e6 : TopologyByExample.RigidSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) :=
    inferInstance
-- large-rigid-tree-2-to-c: second-category = false
public theorem cert4a08be62277b3ea8 : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)))) :=
    fun h => h (TopologyByExample.LargeRigidTree.meagre (ℝ × Set ℝ))
-- large-rigid-tree-2-to-c: submetrizable = true
public theorem certbfb2972dda510977 : TopologyByExample.SubmetrizableSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) :=
    inferInstance
-- large-rigid-tree-2-to-c: weight-at-most-c = false
public theorem certfb45b49c49ffdf00 : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ))) :=
    TopologyByExample.LargeRigidTree.realPowerset_not_weightAtMostContinuum
-- large-rigid-tree-2-to-c: zero-dimensional = true
public theorem certeed3e88fbc72925f : ZeroDimensionalSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) :=
    inferInstance
-- Condition nonempty of large-rigid-tree-2-to-c
public theorem cert2b00b1a23580ca06 : Nonempty (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) :=
    inferInstance
-- lex-finitely-supported-integer-functions
noncomputable example : TopologicalSpace TopologyByExample.IntegerGroup.Space := inferInstance
-- lex-finitely-supported-integer-functions: admits-topological-group-structure = true
public theorem certc04ee44184ea7447 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntegerGroup.Space :=
    inferInstance
-- lex-finitely-supported-integer-functions: lindelof = true
public theorem certe7c1e560db726c3d : LindelofSpace TopologyByExample.IntegerGroup.Space :=
    inferInstance
-- lex-finitely-supported-integer-functions: linearly-orderable = true
public theorem certf5f13b0b903092bd : ∃ o : LinearOrder TopologyByExample.IntegerGroup.Space, @OrderTopology TopologyByExample.IntegerGroup.Space _ o.toPreorder :=
    TopologyByExample.IntegerGroup.linearlyOrderable
-- lex-finitely-supported-integer-functions: p-space = true
public theorem cert50fabb39a733e62b : TopologyByExample.PSpace TopologyByExample.IntegerGroup.Space :=
    inferInstance
-- lex-finitely-supported-integer-functions: second-category = false
public theorem cert9e8470970d28755e : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.IntegerGroup.Space)) :=
    fun h => h TopologyByExample.IntegerGroup.isMeagre_univ
-- Condition nonempty of lex-finitely-supported-integer-functions
public theorem cert0da80c5940fb31f2 : Nonempty TopologyByExample.IntegerGroup.Space :=
    inferInstance
-- Condition nontrivial of lex-finitely-supported-integer-functions
public theorem certba17a8fb9e701193 : Nontrivial TopologyByExample.IntegerGroup.Space :=
    inferInstance
-- long-lexicographic-ray
noncomputable example : TopologicalSpace TopologyByExample.LongLexicographicRay := inferInstance
-- long-lexicographic-ray: cardinality-c = true
public theorem certf1b2c14667d35379 : Cardinal.mk TopologyByExample.LongLexicographicRay = Cardinal.continuum :=
    TopologyByExample.MainClosures.longLexicographicRay_cardinal_eq
-- long-lexicographic-ray: compact = false
public theorem cert37eb2cb7d5d9406a : ¬(CompactSpace TopologyByExample.LongLexicographicRay) :=
    TopologyByExample.LongLexicographicRayProfile.not_compactSpace
-- long-lexicographic-ray: connected = true
public theorem certe1362676e3347e43 : PreconnectedSpace TopologyByExample.LongLexicographicRay :=
    TopologyByExample.LongLexicographicRayProfile.preconnectedSpace
-- long-lexicographic-ray: first-countable = true
public theorem certf5c151322e1723db : FirstCountableTopology TopologyByExample.LongLexicographicRay :=
    TopologyByExample.MainClosures.longLexicographicRay_firstCountableTopology
-- long-lexicographic-ray: has-countable-dispersion-set = false
public theorem cert4a4066357c8b5697 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LongLexicographicRay) :=
    TopologyByExample.MainClosures.longLexicographicRay_not_hasCountableDispersionSet
-- long-lexicographic-ray: linearly-orderable = true
public theorem cert93fccac28e413953 : ∃ o : LinearOrder TopologyByExample.LongLexicographicRay, @OrderTopology TopologyByExample.LongLexicographicRay _ o.toPreorder :=
    TopologyByExample.LongLexicographicRayProfile.linearlyOrderable
-- long-lexicographic-ray: omega-bounded = true
public theorem certdbc1e4c0a529de91 : ∀ s : Set TopologyByExample.LongLexicographicRay, s.Countable → IsCompact (closure s) :=
    TopologyByExample.LongLexicographicRayProfile.omegaBounded
-- long-lexicographic-ray: perfectly-normal = false
public theorem certc7a87dfe1e7275d4 : ¬(PerfectlyNormalSpace TopologyByExample.LongLexicographicRay) :=
    TopologyByExample.LongLexicographicRayProfile.not_perfectlyNormalSpace
-- long-lexicographic-ray: totally-path-disconnected = true
public theorem certcafc92b220ffb6a7 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLexicographicRay :=
    TopologyByExample.LongLexicographicRayProfile.totallyPathDisconnectedSpace
-- long-lexicographic-ray: weakly-locally-compact = true
public theorem cert87bf700ad26a28a4 : WeaklyLocallyCompactSpace TopologyByExample.LongLexicographicRay :=
    TopologyByExample.LongLexicographicRayProfile.weaklyLocallyCompactSpace
-- long-lexicographic-ray: countable-chain-condition = false
public theorem cert15f314eb0c7b7106 : ¬(∀ S : Set (Set TopologyByExample.LongLexicographicRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cellularity_longLex))
-- Condition nonempty of long-lexicographic-ray
public theorem cert214e3836f39b7bcd : Nonempty TopologyByExample.LongLexicographicRay :=
    TopologyByExample.LongLexicographicRayProfile.nonempty
-- Condition nontrivial of long-lexicographic-ray
public theorem cert4e5b4d8a0d3acf64 : Nontrivial TopologyByExample.LongLexicographicRay :=
    TopologyByExample.LongLexicographicRayProfile.nontrivial
-- long-rational-ray
noncomputable example : TopologicalSpace TopologyByExample.LongRationalRay := inferInstance
-- long-rational-ray: first-countable = true
public theorem cert77d485566dfd8d23 : FirstCountableTopology TopologyByExample.LongRationalRay :=
    TopologyByExample.LongRationalRay.instFirstCountableTopology
-- long-rational-ray: homogeneous = true
public theorem cert3bd568fdb94d291e : TopologyByExample.HomogeneousSpace TopologyByExample.LongRationalRay :=
    TopologyByExample.LongRationalRay.instHomogeneousSpace
-- long-rational-ray: linearly-orderable = true
public theorem certb4759b308c61c646 : ∃ o : LinearOrder TopologyByExample.LongRationalRay, @OrderTopology TopologyByExample.LongRationalRay _ o.toPreorder :=
    TopologyByExample.LongRationalRay.exists_linearOrder_orderTopology
-- long-rational-ray: locally-countable = true
public theorem cert593a928f5497b5fb : TopologyByExample.LocallyCountableSpace TopologyByExample.LongRationalRay :=
    TopologyByExample.LongRationalRay.instLocallyCountableSpace
-- long-rational-ray: sigma-locally-finite-network = false
public theorem cert4caac6303d73bd9b : ¬(TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.LongRationalRay) :=
    TopologyByExample.LongRationalRay.not_sigmaLocallyFiniteNetwork
-- long-rational-ray: cardinality-aleph-one = true
public theorem cert204fd7c8a77d5479 : Cardinal.mk TopologyByExample.LongRationalRay = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_longRationalRay
-- long-rational-ray: countable-extent = true
public theorem cert61c042b060d21efb : ∀ s : Set TopologyByExample.LongRationalRay, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.Cardinals.extent_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.extent_longRationalRay)
-- Condition nonempty of long-rational-ray
public theorem cert12d9881e1dc49ff7 : Nonempty TopologyByExample.LongRationalRay :=
    inferInstance
-- Condition nontrivial of long-rational-ray
public theorem cert83922ba57ca45fb3 : Nontrivial TopologyByExample.LongRationalRay :=
    inferInstance
-- michael-bing-subspace
noncomputable example : TopologicalSpace TopologyByExample.BingExampleG.Michael := inferInstance
-- michael-bing-subspace: anticompact = true
public theorem certdd337c403fd23a67 : TopologyByExample.AnticompactSpace TopologyByExample.BingExampleG.Michael :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingExampleG.michael_anticompactSpace
-- michael-bing-subspace: cardinality-2-to-c = true
public theorem certe51d5049bd25e23e : Cardinal.mk TopologyByExample.BingExampleG.Michael = 2 ^ Cardinal.continuum :=
    TopologyByExample.BingExampleG.michael_cardinality
-- michael-bing-subspace: cardinality-at-most-2-to-c = true
public theorem cert85a4d8f1ea2377d5 : Cardinal.mk TopologyByExample.BingExampleG.Michael ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.BingExampleG.michael_cardinality_atMost
-- michael-bing-subspace: cardinality-c = false
public theorem cert788e383b2c90ec9f : ¬(Cardinal.mk TopologyByExample.BingExampleG.Michael = Cardinal.continuum) :=
    TopologyByExample.BingExampleG.michael_not_cardinality_continuum
-- michael-bing-subspace: cardinality-less-than-c = false
public theorem certd9c3cfc889570f86 : ¬(Cardinal.mk TopologyByExample.BingExampleG.Michael < Cardinal.continuum) :=
    TopologyByExample.BingExampleG.michael_not_cardinality_less
-- michael-bing-subspace: closed-discrete-continuum = true
public theorem cert2dbf4b5972e4cf8e : ∃ s : Set TopologyByExample.BingExampleG.Michael, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BingExampleG.michael_closed_discrete_continuum
-- michael-bing-subspace: collectionwise-hausdorff = false
public theorem cert006573d9e68b0099 : ¬(TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.BingExampleG.Michael) :=
    TopologyByExample.BingExampleG.michael_not_collectionwiseHausdorff
-- michael-bing-subspace: countable-chain-condition = false
public theorem cert51c564bf22afc2ad : ¬(∀ S : Set (Set TopologyByExample.BingExampleG.Michael), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BingExampleG.michael_not_countableChainCondition
-- michael-bing-subspace: countable-tightness = false
public theorem cert92749941e7cdd4cf : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BingExampleG.Michael) :=
    TopologyByExample.BingSupport.michael_not_tight
-- michael-bing-subspace: extremally-disconnected = false
public theorem cert69beb86acd2c8e91 : ¬(ExtremallyDisconnected TopologyByExample.BingExampleG.Michael) :=
    TopologyByExample.BingExampleG.michael_not_extremallyDisconnected
-- michael-bing-subspace: first-countable = false
public theorem cert9a5612f63da5929e : ¬(FirstCountableTopology TopologyByExample.BingExampleG.Michael) :=
    TopologyByExample.BingExampleG.michael_not_firstCountableTopology
-- michael-bing-subspace: fully-t4 = false
public theorem cert75e8616bc1e93f37 : ¬(TopologyByExample.FullyT4Space TopologyByExample.BingExampleG.Michael) :=
    TopologyByExample.BingExampleG.michael_not_fullyT4Space
-- michael-bing-subspace: metacompact = true
public theorem certd042bc3132de3b7b : TopologyByExample.MetacompactSpace TopologyByExample.BingExampleG.Michael :=
    inferInstance
-- michael-bing-subspace: perfectly-normal = true
public theorem certaf7b386f8e93fc7a : PerfectlyNormalSpace TopologyByExample.BingExampleG.Michael :=
    inferInstance
-- michael-bing-subspace: radial = false
public theorem cert808225be44c97501 : ¬(TopologyByExample.RadialSpace TopologyByExample.BingExampleG.Michael) :=
    TopologyByExample.BingSupport.michael_not_radial
-- michael-bing-subspace: scattered = true
public theorem cert62746486f93dc3a6 : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleG.Michael :=
    inferInstance
-- michael-bing-subspace: submetrizable = true
public theorem certee9b6bfa5fb62de4 : TopologyByExample.SubmetrizableSpace TopologyByExample.BingExampleG.Michael :=
    TopologyByExample.BingExampleG.michael_submetrizable
-- michael-bing-subspace: zero-dimensional = true
public theorem cert5dc99eb9803231e3 : ZeroDimensionalSpace TopologyByExample.BingExampleG.Michael :=
    inferInstance
-- Condition nonempty of michael-bing-subspace
public theorem cert07ecc424738084ef : Nonempty TopologyByExample.BingExampleG.Michael :=
    inferInstance
-- Condition nontrivial of michael-bing-subspace
public theorem cert5d4a740e2ba72fb4 : Nontrivial TopologyByExample.BingExampleG.Michael :=
    inferInstance
-- miller-arens-fort-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) := inferInstance
-- miller-arens-fort-attachment: biconnected = true
public theorem cert729cb8a585739eaf (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensFort.biconnectedSpace required_pos_ch
-- miller-arens-fort-attachment: cardinality-c = true
public theorem cert4aee0b4169ae2ca6 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensFort_card required_pos_ch
-- miller-arens-fort-attachment: countable-tightness = true
public theorem certe57d95d64f40dc1f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensFort_countablyTightSpace required_pos_ch
-- miller-arens-fort-attachment: has-countable-dispersion-set = true
public theorem cert02815c2d1e7d2c99 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensFort_hasCountableDispersionSet required_pos_ch
-- miller-arens-fort-attachment: has-dispersion-point = false
public theorem cert9e9d348898fb381c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerArensFort.not_hasDispersionPoint required_pos_ch
-- miller-arens-fort-attachment: metrizable = false
public theorem cert54470527279dafbc (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerArensFort.not_metrizableSpace required_pos_ch
-- miller-arens-fort-attachment: paracompact = true
public theorem certfa926cf8418ae7da (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ParacompactSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.CompactParacompactProfiles.millerArensFort_paracompactSpace required_pos_ch
-- miller-arens-fort-attachment: perfectly-normal = true
public theorem certb39a9494da913328 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensFort.perfectlyNormalSpace required_pos_ch
-- miller-arens-fort-attachment: separable = true
public theorem certecfd5c2886c2a796 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensFort_separableSpace required_pos_ch
-- miller-arens-fort-attachment: sequential = false
public theorem cert3257fa6aeea77761 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SequentialSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensFort_not_sequentialSpace required_pos_ch
-- miller-arens-fort-attachment: sequentially-discrete = false
public theorem cert1df88d3ab908cc9e (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensFort_not_sequentiallyDiscreteSpace required_pos_ch
-- miller-arens-fort-attachment: t2 = true
public theorem cert0800deecc8205483 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensFort.t2Space required_pos_ch
-- Condition nonempty of miller-arens-fort-attachment
public theorem cert0f9b61c29712f3dc (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensFort.nonempty required_pos_ch
-- Condition nontrivial of miller-arens-fort-attachment
public theorem cert426e5ebce7f3464b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensFort.nontrivial required_pos_ch
-- miller-nyikos-corkscrew-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-corkscrew-blowup: biconnected = true
public theorem cert54be7ddda4d11dec (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-corkscrew-blowup: countably-metacompact = false
public theorem certffe2dbaed129d67d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-corkscrew-blowup: first-countable = true
public theorem cert3e912240310f654d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCorkscrewBlowUp.firstCountableTopology required_pos_diamond
-- miller-nyikos-corkscrew-blowup: functionally-hausdorff = false
public theorem certffb4ced042872794 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.not_functionallyHausdorffSpace required_pos_diamond
-- miller-nyikos-corkscrew-blowup: has-countable-dispersion-set = true
public theorem certfa506a9c37fe0aba (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCorkscrewBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-corkscrew-blowup: has-dispersion-point = false
public theorem cert79acc241eb3ee952 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-corkscrew-blowup: pseudocompact = false
public theorem cert6cd0a7529032a7d8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCorkscrewBlowUp.not_pseudocompactSpace required_pos_diamond
-- miller-nyikos-corkscrew-blowup: regular = true
public theorem cert36ec25fa0559039a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.regularSpace required_pos_diamond
-- miller-nyikos-corkscrew-blowup: separable = true
public theorem cert1e03ddfda0e8678a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCorkscrewBlowUp.separableSpace required_pos_diamond
-- miller-nyikos-corkscrew-blowup: strongly-connected = false
public theorem cert630b09792278f9c3 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.not_stronglyConnectedSpace required_pos_diamond
-- miller-nyikos-corkscrew-blowup: t2 = true
public theorem cert166c8aae7d0a336d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.t2Space required_pos_diamond
-- Condition nonempty of miller-nyikos-corkscrew-blowup
public theorem certe312c2027757db65 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-corkscrew-blowup
public theorem cert29c81e402ab20405 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.nontrivial required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-sorgenfrey-blowup: biconnected = true
public theorem cert6bf0226d3c7b7cfe (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosSorgenfreyBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: completely-regular = true
public theorem certffdea656c7a12833 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosSorgenfreyBlowUp.completelyRegularSpace required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: countably-metacompact = false
public theorem certd82da4e2529481ee (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosSorgenfreyBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: first-countable = true
public theorem cert3eae113c715a788b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosSorgenfreyBlowUp.firstCountableTopology required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: has-countable-dispersion-set = true
public theorem cert70570cf7324646ed (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosSorgenfreyBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: has-dispersion-point = false
public theorem certf7d3a7f42d6925a7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosSorgenfreyBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: normal = false
public theorem certb9435ca107f6f4d8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(NormalSpace (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosSorgenfreyBlowUp.not_normalSpace required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: pseudocompact = false
public theorem certaffb3565443a4ddc (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosSorgenfreyBlowUp.not_pseudocompactSpace required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: separable = true
public theorem cert9fded34d3c55f503 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosSorgenfreyBlowUp.separableSpace required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: t2 = true
public theorem cert3666256567e852f4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosSorgenfreyBlowUp.t2Space required_pos_diamond
-- Condition nonempty of miller-nyikos-sorgenfrey-blowup
public theorem cert7d6491725933ecce (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosSorgenfreyBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-sorgenfrey-blowup
public theorem cert9a5b493523617e6b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosSorgenfreyBlowUp.nontrivial required_pos_diamond
-- miller-rational-niemytzki-corkscrew-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) := inferInstance
-- miller-rational-niemytzki-corkscrew-attachment: biconnected = true
public theorem cert32741325c0dd8412 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.biconnectedSpace required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: countably-metacompact = true
public theorem cert54a31c1012217437 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.countablyMetacompactSpace required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: countably-paracompact = false
public theorem cert22af37907f94e6ef (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerRat_not_countablyParacompactSpace required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: first-countable = true
public theorem cert56524fe7a83f7d86 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerRat_firstCountableTopology required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: functionally-hausdorff = false
public theorem certa6d3def0c2bbaf0b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.not_functionallyHausdorffSpace required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: has-countable-dispersion-set = true
public theorem cert11659d808aba8646 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerRat_hasCountableDispersionSet required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: has-dispersion-point = false
public theorem cert37f2c9f3b048d4bc (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.not_hasDispersionPoint required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: pseudocompact = false
public theorem certb2183ddff10d3ec1 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerRat_not_pseudocompactSpace required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: regular = true
public theorem cert365c5f7e859072bd (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : RegularSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.regularSpace required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: separable = true
public theorem cert8111bb53919b0bb7 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerRat_separableSpace required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: strongly-connected = false
public theorem cert58fdbc1f7af40b30 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.not_stronglyConnectedSpace required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: t2 = true
public theorem cert33e6a33e7b68eb97 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.t2Space required_pos_ch
-- Condition nonempty of miller-rational-niemytzki-corkscrew-attachment
public theorem cert0e7917f0b61e83e1 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.nonempty required_pos_ch
-- Condition nontrivial of miller-rational-niemytzki-corkscrew-attachment
public theorem cert195713a17e8d59e3 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.nontrivial required_pos_ch
-- miller-todorcevic-strong-s-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) := inferInstance
-- miller-todorcevic-strong-s-attachment: biconnected = true
public theorem cert75263d24d1e9aa66 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.biconnectedSpace required_pos_ch
-- miller-todorcevic-strong-s-attachment: first-countable = true
public theorem certfbe9a67a0e19642e (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTodorcevicStrongS.firstCountableTopology required_pos_ch
-- miller-todorcevic-strong-s-attachment: has-countable-dispersion-set = true
public theorem certe3c0ce17a5e3b577 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTodorcevicStrongS.hasCountableDispersionSet required_pos_ch
-- miller-todorcevic-strong-s-attachment: has-dispersion-point = false
public theorem cert52fb112897ba9489 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.not_hasDispersionPoint required_pos_ch
-- miller-todorcevic-strong-s-attachment: paracompact = false
public theorem certc738d28b8865ff44 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ParacompactSpace (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.not_paracompactSpace required_pos_ch
-- miller-todorcevic-strong-s-attachment: perfectly-normal = true
public theorem cert7cda7408c1c413da (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.perfectlyNormalSpace required_pos_ch
-- miller-todorcevic-strong-s-attachment: pseudocompact = false
public theorem certd4fd32bc64a677ff (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTodorcevicStrongS.not_pseudocompactSpace required_pos_ch
-- miller-todorcevic-strong-s-attachment: separable = true
public theorem cert72ae4df5662aaa38 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTodorcevicStrongS.separableSpace required_pos_ch
-- miller-todorcevic-strong-s-attachment: t2 = true
public theorem cert7dd009c5658ec856 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.t2Space required_pos_ch
-- Condition nonempty of miller-todorcevic-strong-s-attachment
public theorem certa767a2147757c02a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.nonempty required_pos_ch
-- Condition nontrivial of miller-todorcevic-strong-s-attachment
public theorem certda333f3b6d66b4b5 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.nontrivial required_pos_ch
-- naturals-continuum-power
noncomputable example : TopologicalSpace TopologyByExample.NaturalsContinuumPower := inferInstance
-- naturals-continuum-power: admits-topological-group-structure = true
public theorem certc25e7ad48b8d7710 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.NaturalsContinuumPower :=
    TopologyByExample.natPower_admitsTopologicalGroupStructure
-- naturals-continuum-power: alpha-4 = false
public theorem certbd166cceb4c31ebc : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.Alpha.naturals
-- naturals-continuum-power: baire = true
public theorem cert75bcc2b331462c02 : BaireSpace TopologyByExample.NaturalsContinuumPower :=
    TopologyByExample.NaturalsContinuumPower.baireSpace
-- naturals-continuum-power: cardinality-2-to-c = true
public theorem cert87fd8f2ae33a7c53 : Cardinal.mk TopologyByExample.NaturalsContinuumPower = 2 ^ Cardinal.continuum :=
    TopologyByExample.NaturalsContinuumPower.cardinality
-- naturals-continuum-power: cardinality-c = false
public theorem certb3988c867aec3947 : ¬(Cardinal.mk TopologyByExample.NaturalsContinuumPower = Cardinal.continuum) :=
    TopologyByExample.NaturalsContinuumPower.not_cardinalityContinuum
-- naturals-continuum-power: cardinality-less-than-c = false
public theorem cert273c3a3bcb3cf0f6 : ¬(Cardinal.mk TopologyByExample.NaturalsContinuumPower < Cardinal.continuum) :=
    TopologyByExample.NaturalsContinuumPower.not_cardinalityLessThanContinuum
-- naturals-continuum-power: closed-discrete-continuum = true
public theorem cert93c70706f155528d : ∃ s : Set TopologyByExample.NaturalsContinuumPower, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.NaturalsContinuumPower.closedDiscreteContinuum
-- naturals-continuum-power: compact-open-homeo-group = false
public theorem cert01a696b4bbaa120d : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.HomeoGroups.naturalsContinuumPower_not_compactOpenHomeoGroup
-- naturals-continuum-power: countable-tightness = false
public theorem certb2d18cd9adeb80c5 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.NaturalsContinuumPower.not_tight
-- naturals-continuum-power: countably-metacompact = false
public theorem certb5d00466f0ba6a79 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.NaturalsPowerMetacompact.not_countablyMetacompactContinuum
-- naturals-continuum-power: first-countable = false
public theorem cert583bee69d78e70c1 : ¬(FirstCountableTopology TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.NaturalsContinuumPower.not_firstCountableTopology
-- naturals-continuum-power: gdelta-points = false
public theorem certe8032bc55f72d0f5 : ¬(∀ x : TopologyByExample.NaturalsContinuumPower, IsGδ ({x} : Set TopologyByExample.NaturalsContinuumPower)) :=
    TopologyByExample.NaturalsContinuumPower.not_gdeltaPoints
-- naturals-continuum-power: has-isolated-point = false
public theorem certe9d796ebf3594999 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.NaturalsContinuumPower) :=
    by
  intro h
  exact TopologyByExample.NaturalsContinuumPower.no_isolated_point h.exists_isOpen_singleton
-- naturals-continuum-power: k1-space = false
public theorem cert31caf29f9271e3ed : ¬(CompactlyCoherentSpace TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.CompactTests.naturals
-- naturals-continuum-power: pseudocompact = false
public theorem certff4a561d1af60892 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.NaturalsContinuumPower.not_pseudocompactSpace
-- naturals-continuum-power: pseudoradial = false
public theorem cert29f23b62c06c59d4 : ¬(TopologyByExample.RadialMore.Pseudo TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.RadialMore.power
-- naturals-continuum-power: realcompact = true
public theorem certb2616469ef659f5b : TopologyByExample.RealcompactSpace TopologyByExample.NaturalsContinuumPower :=
    TopologyByExample.CoverMore.naturals unitInterval
-- naturals-continuum-power: separable = true
public theorem cert19f6075cbef8851c : TopologicalSpace.SeparableSpace TopologyByExample.NaturalsContinuumPower :=
    TopologyByExample.NaturalsContinuumPower.separableSpace
-- naturals-continuum-power: sequentially-discrete = false
public theorem certb7cbba235521a1e1 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.NaturalsContinuumPower.not_sequentiallyDiscreteSpace
-- naturals-continuum-power: strongly-choquet = true
public theorem cert474b2b44088ad168 : TopologyByExample.StronglyChoquetSpace TopologyByExample.NaturalsContinuumPower :=
    TopologyByExample.StronglyChoquetSpace.naturals
-- naturals-continuum-power: t2 = true
public theorem cert77d89e32ef69471f : T2Space TopologyByExample.NaturalsContinuumPower :=
    TopologyByExample.NaturalsContinuumPower.t2Space
-- naturals-continuum-power: weakly-locally-compact = false
public theorem cert741613566de9ecc1 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.NaturalsContinuumPower.not_weaklyLocallyCompactSpace
-- naturals-continuum-power: zero-dimensional = true
public theorem certe935febc363f3e20 : ZeroDimensionalSpace TopologyByExample.NaturalsContinuumPower :=
    TopologyByExample.NaturalsContinuumPower.zeroDimensionalSpace
-- naturals-continuum-power: countable-pi-character = false
public theorem certebd40920ba31519f : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.NaturalsContinuumPower) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.NatPower.piCharacter_nat))
-- Result naturals-continuum-power/cardinality: Cardinality of the continuum power of the naturals
noncomputable example := @TopologyByExample.NaturalsContinuumPower.cardinality
assert_standard_axioms TopologyByExample.NaturalsContinuumPower.cardinality
-- Condition nonempty of naturals-continuum-power
public theorem certb34b0e15a5df76cf : Nonempty TopologyByExample.NaturalsContinuumPower :=
    inferInstance
-- Condition nontrivial of naturals-continuum-power
public theorem cert541d6ff473de5a5d : Nontrivial TopologyByExample.NaturalsContinuumPower :=
    inferInstance
-- naturals-supercontinuum-power
noncomputable example : TopologicalSpace TopologyByExample.NaturalsSupercontinuumPower := inferInstance
-- naturals-supercontinuum-power: admits-topological-group-structure = true
public theorem cert6b8a82e7b7068443 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.NaturalsSupercontinuumPower :=
    TopologyByExample.natPower_admitsTopologicalGroupStructure
-- naturals-supercontinuum-power: alpha-4 = false
public theorem cert0e58876c48116ff2 : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.Alpha.supercontinuum
-- naturals-supercontinuum-power: baire = true
public theorem certa8a4c48381eaf133 : BaireSpace TopologyByExample.NaturalsSupercontinuumPower :=
    TopologyByExample.NaturalsSupercontinuumPower.baireSpace
-- naturals-supercontinuum-power: below-measurable = true
public theorem cert542a0f4d6cd817f9 : TopologyByExample.BelowMeasurable TopologyByExample.NaturalsSupercontinuumPower :=
    TopologyByExample.BelowMeasurable.naturals
-- naturals-supercontinuum-power: cardinality-at-most-2-to-c = false
public theorem cert2c54ba08e31d3437 : ¬(Cardinal.mk TopologyByExample.NaturalsSupercontinuumPower ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_cardinalityAtMostTwoToContinuum
-- naturals-supercontinuum-power: closed-discrete-continuum = true
public theorem cert43ab751a10e92ec7 : ∃ s : Set TopologyByExample.NaturalsSupercontinuumPower, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.CoverMore.power
-- naturals-supercontinuum-power: compact-open-homeo-group = false
public theorem certe5d9f53f0f6ee910 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.HomeoGroups.naturalsSupercontinuumPower_not_compactOpenHomeoGroup
-- naturals-supercontinuum-power: countable-chain-condition = true
public theorem cert74758cb8d197d1ea : ∀ S : Set (Set TopologyByExample.NaturalsSupercontinuumPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.NaturalsSupercontinuumPower.countableChainCondition
-- naturals-supercontinuum-power: countable-spread = false
public theorem certd0ab19ddf2b8c381 : ¬(TopologyByExample.CountableSpread TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_countableSpread
-- naturals-supercontinuum-power: countable-tightness = false
public theorem cert077efe9099cb8aa6 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_tight
-- naturals-supercontinuum-power: countably-metacompact = false
public theorem cert05d74c9ab6f0badd : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_countablyMetacompactSpace
-- naturals-supercontinuum-power: density-at-most-c = true
public theorem cert7bbf3b3b19392794 : TopologyByExample.Cardinals.density TopologyByExample.NaturalsSupercontinuumPower ≤ Cardinal.continuum :=
    TopologyByExample.SmallDensity.naturals
-- naturals-supercontinuum-power: first-countable = false
public theorem cert036ebd10798e0859 : ¬(FirstCountableTopology TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_firstCountableTopology
-- naturals-supercontinuum-power: gdelta-points = false
public theorem cert344a43d47ba80a5a : ¬(∀ x : TopologyByExample.NaturalsSupercontinuumPower, IsGδ ({x} : Set TopologyByExample.NaturalsSupercontinuumPower)) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_gdeltaPoints
-- naturals-supercontinuum-power: has-isolated-point = false
public theorem cert57d61fd734b60af5 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_hasIsolatedPoint
-- naturals-supercontinuum-power: k1-space = false
public theorem certde42b421ca70d2b5 : ¬(CompactlyCoherentSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.CompactTests.supercontinuum
-- naturals-supercontinuum-power: normal = false
public theorem cert77492c4c2a65f4df : ¬(NormalSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_normalSpace
-- naturals-supercontinuum-power: pseudocompact = false
public theorem cert9cd68b05b241a844 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_pseudocompactSpace
-- naturals-supercontinuum-power: radial = false
public theorem cert0414d9ed533f7b12 : ¬(TopologyByExample.RadialSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_radial
-- naturals-supercontinuum-power: realcompact = true
public theorem certf851f372210237c0 : TopologyByExample.RealcompactSpace TopologyByExample.NaturalsSupercontinuumPower :=
    TopologyByExample.CoverMore.naturals (Set unitInterval)
-- naturals-supercontinuum-power: sequentially-discrete = false
public theorem cert78222f90d384b626 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_sequentiallyDiscreteSpace
-- naturals-supercontinuum-power: strongly-choquet = true
public theorem cert8f6f4d56279084f1 : TopologyByExample.StronglyChoquetSpace TopologyByExample.NaturalsSupercontinuumPower :=
    TopologyByExample.StronglyChoquetSpace.naturals
-- naturals-supercontinuum-power: strongly-kc = false
public theorem certbf8ba30ad7915427 : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_stronglyKC
-- naturals-supercontinuum-power: t2 = true
public theorem certe666a0c7e0aaf539 : T2Space TopologyByExample.NaturalsSupercontinuumPower :=
    TopologyByExample.NaturalsSupercontinuumPower.t2Space
-- naturals-supercontinuum-power: weakly-locally-compact = false
public theorem cert1245cb0682226983 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_weaklyLocallyCompactSpace
-- naturals-supercontinuum-power: zero-dimensional = true
public theorem cert14c704913b07a213 : ZeroDimensionalSpace TopologyByExample.NaturalsSupercontinuumPower :=
    TopologyByExample.NaturalsSupercontinuumPower.zeroDimensionalSpace
-- naturals-supercontinuum-power: separable = false
public theorem certe7ceb5b079f2a77f : ¬(TopologicalSpace.SeparableSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    mt TopologyByExample.Cardinals.density_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_logPower) TopologyByExample.Cardinals.Standard.NatPower.density_super.ge))
-- naturals-supercontinuum-power: countable-extent = false
public theorem cert3e3e27e9f2a17929 : ¬(∀ s : Set TopologyByExample.NaturalsSupercontinuumPower, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.NatPower.extent_super))
-- naturals-supercontinuum-power: countable-pi-character = false
public theorem cert32c73249b450707e : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.NaturalsSupercontinuumPower) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.NatPower.piCharacter_super))
-- Result naturals-supercontinuum-power/cardinality: Cardinality of the supercontinuum power of the naturals
noncomputable example := @TopologyByExample.NaturalsSupercontinuumPower.cardinality
assert_standard_axioms TopologyByExample.NaturalsSupercontinuumPower.cardinality
-- Result naturals-supercontinuum-power/closed-smaller-power: A closed copy of the continuum power
noncomputable example := @TopologyByExample.NaturalsSupercontinuumPower.exists_isClosedEmbedding
assert_standard_axioms TopologyByExample.NaturalsSupercontinuumPower.exists_isClosedEmbedding
-- Condition nonempty of naturals-supercontinuum-power
public theorem cert4b243676520aeee1 : Nonempty TopologyByExample.NaturalsSupercontinuumPower :=
    inferInstance
-- Condition nontrivial of naturals-supercontinuum-power
public theorem cert0158069a087d4629 : Nontrivial TopologyByExample.NaturalsSupercontinuumPower :=
    inferInstance
-- nsv-gamma-n-compact
noncomputable example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : TopologicalSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) := inferInstance
-- nsv-gamma-n-compact: cardinality-at-most-c = true
public theorem cert08683697a17eef34 (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : Cardinal.mk (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) ≤ Cardinal.continuum :=
    TopologyByExample.NsvGammaNCompact.cardinalityAtMostContinuum required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: cardinality-less-than-c = true
public theorem cert7e1b33b3562fc585 (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : Cardinal.mk (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) < Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.nsvGammaNCompact_cardinalityLessThanContinuum required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: compact = true
public theorem cert35f56a240486afb3 (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : CompactSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.compactSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: completely-normal = true
public theorem certb4b604ba9e3dc2ba (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : CompletelyNormalSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.completelyNormalSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: countable-tightness = false
public theorem cert81896061f37ca350 (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower)) :=
    TopologyByExample.NsvGammaNCompact.not_countablyTightSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: hereditarily-paracompact = false
public theorem certb061b697727bf762 (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower)) :=
    TopologyByExample.NsvGammaNCompact.not_hereditarilyParacompactSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: hereditarily-separable = false
public theorem cert1e87135368153ffe (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower)) :=
    TopologyByExample.NsvGammaNCompact.not_hereditarilySeparableSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: radial = true
public theorem certb8ddceb9d6cc7428 (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : TopologyByExample.RadialSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.radialSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: scattered = true
public theorem cert74d712e2f4f6f657 (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : TopologyByExample.ScatteredSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.scatteredSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: separable = true
public theorem certe7b0be589ca5cae6 (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : TopologicalSpace.SeparableSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.separableSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: t2 = true
public theorem cert7c71599a040e23fc (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : T2Space (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.t2Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: weight-at-most-c = true
public theorem cert07a1e7b993662e08 (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.weightAtMostContinuum required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: zero-dimensional = true
public theorem cert555afc93e5d2c9bf (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : ZeroDimensionalSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.zeroDimensionalSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- Condition nonempty of nsv-gamma-n-compact
public theorem cert1e8a0ced09d0e819 (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : Nonempty (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.nonempty required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- Condition nontrivial of nsv-gamma-n-compact
public theorem certeb8acd2685941b9d (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : Nontrivial (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.nontrivial required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- odd-even
noncomputable example : TopologicalSpace (ℕ × WithTopology Bool ⊤) := inferInstance
-- odd-even: countable = true
public theorem cert0491b18f8fac3db7 : Countable (ℕ × WithTopology Bool ⊤) :=
    inferInstance
-- Result odd-even/pairs: The partition topology of the pairs $\{2k, 2k + 1\}$
noncomputable example := @TopologyByExample.nonempty_homeomorph_oddEvenTopology
assert_standard_axioms TopologyByExample.nonempty_homeomorph_oddEvenTopology
-- Result odd-even/deleted-integer: The deleted integer topology
noncomputable example := @TopologyByExample.nonempty_homeomorph_deletedIntegerTopology
assert_standard_axioms TopologyByExample.nonempty_homeomorph_deletedIntegerTopology
-- omega-one-plus-one-plus-reverse-omega
noncomputable example : TopologicalSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega := inferInstance
-- omega-one-plus-one-plus-reverse-omega: cardinality-aleph-one = true
public theorem certd7d72d355b4ac69a : Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalities.reverseOmega
-- omega-one-plus-one-plus-reverse-omega: cardinality-at-most-2-to-c = true
public theorem cert8d665d573d36d3c9 : Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalities.reverseOmega
-- omega-one-plus-one-plus-reverse-omega: cardinality-at-most-c = true
public theorem cert112d974f9e2197c1 : Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.omegaOnePlusOnePlusReverseOmega_cardinalityAtMostContinuum
-- Case 1 of omega-one-plus-one-plus-reverse-omega/cardinality-c: ch → cardinality-c = true
public theorem cert52981ccc2b111f30 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.reverseOmega
-- Case 2 of omega-one-plus-one-plus-reverse-omega/cardinality-c: ~ch → cardinality-c = false
public theorem certd856cdc219350c18 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.reverseOmega
-- Case 1 of omega-one-plus-one-plus-reverse-omega/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert532e9f2c5c7b0827 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.reverseOmega
-- Case 2 of omega-one-plus-one-plus-reverse-omega/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert37e0c1e335eb6bfa : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.reverseOmega
-- omega-one-plus-one-plus-reverse-omega: complete-linearly-orderable = true
public theorem cert980e8db9e4144508 : ∃ o : CompleteLinearOrder TopologyByExample.OmegaOnePlusOnePlusReverseOmega, letI := o; OrderTopology TopologyByExample.OmegaOnePlusOnePlusReverseOmega :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.exists_completeLinearOrder_orderTopology
-- omega-one-plus-one-plus-reverse-omega: countable-chain-condition = false
public theorem cert81d0fb720c1eb8de : ¬(∀ S : Set (Set TopologyByExample.OmegaOnePlusOnePlusReverseOmega), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.not_countableChainCondition
-- omega-one-plus-one-plus-reverse-omega: cozero-complemented = false
public theorem cert4258a6fa2d863e93 : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega) :=
    TopologyByExample.CozeroMore.reverseOmega
-- omega-one-plus-one-plus-reverse-omega: finite-cantor-bendixson-rank = false
public theorem cert7a549dd5cfd0499b : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega) :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.not_finiteRank
-- omega-one-plus-one-plus-reverse-omega: hereditarily-paracompact = false
public theorem cert08e4fab458dd1376 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega) :=
    TopologyByExample.CompactHausdorff.omegaOnePlusOnePlusReverseOmega_not_hereditarilyParacompact
-- omega-one-plus-one-plus-reverse-omega: hereditarily-realcompact = false
public theorem certd32ab10c67f40e66 : ¬(TopologyByExample.HereditarilyRealcompactSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega) :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.not_hereditarilyRealcompact
-- omega-one-plus-one-plus-reverse-omega: homeomorphism-fixed-point-property = true
public theorem certafa310ab15d8f0bb : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOnePlusOnePlusReverseOmega :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.hfpp
-- omega-one-plus-one-plus-reverse-omega: scattered = true
public theorem cert99568df664358504 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.scatteredSpace
-- omega-one-plus-one-plus-reverse-omega: sequential = false
public theorem cert755951c050c157e8 : ¬(SequentialSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega) :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.not_sequentialSpace
-- omega-one-plus-one-plus-reverse-omega: strategically-rothberger = true
public theorem cert1fbd8b20747584cf : TopologyByExample.CoverGames.Wins .point .one .history TopologyByExample.OmegaOnePlusOnePlusReverseOmega :=
    TopologyByExample.CoverGames.reverse_tail
-- omega-one-plus-one-plus-reverse-omega: strongly-kc = false
public theorem certc409841026f2e4af : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega) :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.not_stronglyKC
-- omega-one-plus-one-plus-reverse-omega: well-based = false
public theorem certbb9b951bb50c732b : ¬(TopologyByExample.RadialMore.WellBased TopologyByExample.OmegaOnePlusOnePlusReverseOmega) :=
    TopologyByExample.RadialMore.reverse
-- omega-one-plus-one-plus-reverse-omega: weight-at-most-c = true
public theorem certc8297de8163a4d25 : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOnePlusOnePlusReverseOmega :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_reverseOmega.trans Cardinal.aleph_one_le_continuum)
-- omega-one-plus-one-plus-reverse-omega: countable-pi-character = true
public theorem certb4ac35f7e960a86c : TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOnePlusOnePlusReverseOmega :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.piCharacter_reverseOmega)
-- Result omega-one-plus-one-plus-reverse-omega/limit-from-above: $\omega_1$ is a sequential limit without a countable neighbourhood base
noncomputable example := @TopologyByExample.OmegaOnePlusOnePlusReverseOmega.tendsto_ofNat_and_not_isCountablyGenerated
assert_standard_axioms TopologyByExample.OmegaOnePlusOnePlusReverseOmega.tendsto_ofNat_and_not_isCountablyGenerated
-- Result omega-one-plus-one-plus-reverse-omega/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.reverseOmega
assert_standard_axioms TopologyByExample.OrdinalCardinalities.reverseOmega
-- Condition nonempty of omega-one-plus-one-plus-reverse-omega
public theorem certbc824c3b49281519 : Nonempty TopologyByExample.OmegaOnePlusOnePlusReverseOmega :=
    inferInstance
-- omega-one-power
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.OmegaOne) := inferInstance
-- omega-one-power: cardinality-c = true
public theorem certddaaee2edb0e5338 : Cardinal.mk (ℕ → TopologyByExample.OmegaOne) = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.omegaOne
-- omega-one-power: completely-normal = false
public theorem certce697c33fe00723a : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.OmegaOne)) :=
    TopologyByExample.OmegaOnePower.not_completelyNormalSpace
-- omega-one-power: normal = true
public theorem cert6e704f0f955cfcc6 : NormalSpace (ℕ → TopologyByExample.OmegaOne) :=
    TopologyByExample.OmegaOnePower.instNormalSpace
-- omega-one-power: weight-at-most-c = true
public theorem cert9db4f4147a9879b8 : TopologyByExample.WeightAtMostContinuum (ℕ → TopologyByExample.OmegaOne) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_omegaOnePower.trans Cardinal.aleph_one_le_continuum)
-- Result omega-one-power/closures-in-compactification-meet: Disjoint closed sets have disjoint closures in $(\omega_1 + 1)^{\mathbb{N}}$
noncomputable example := @TopologyByExample.OmegaOnePower.exists_mem_inter_of_mem_closure
assert_standard_axioms TopologyByExample.OmegaOnePower.exists_mem_inter_of_mem_closure
-- Condition nonempty of omega-one-power
public theorem cert14416ffdfee66cfc : Nonempty (ℕ → TopologyByExample.OmegaOne) :=
    inferInstance
-- Condition nontrivial of omega-one-power
public theorem certfad626537c83bbd6 : Nontrivial (ℕ → TopologyByExample.OmegaOne) :=
    inferInstance
-- omega-one-tail-comb
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailComb := inferInstance
-- omega-one-tail-comb: arc-connected = true
public theorem cert43a9f00933b91056 : TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.OmegaOneTailComb.arcConnectedSpace
-- omega-one-tail-comb: biconnected = false
public theorem cert578ee316761b4129 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailComb) :=
    TopologyByExample.OmegaOneTailComb.not_biconnectedSpace
-- omega-one-tail-comb: cardinality-c = true
public theorem cert015a3a94f6b49aaa : Cardinal.mk TopologyByExample.OmegaOneTailComb = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Comb.card_c
-- omega-one-tail-comb: coherent = true
public theorem cert130986e3b3d8364d : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Comb.coherent
-- omega-one-tail-comb: compact = false
public theorem cert9ff060e11bbfa71f : ¬(CompactSpace TopologyByExample.OmegaOneTailComb) :=
    TopologyByExample.OmegaOneTailComb.not_compactSpace
-- omega-one-tail-comb: completely-normal = true
public theorem cert8e39fcea967b9350 : CompletelyNormalSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.OmegaOneTailComb.completelyNormalSpace
-- omega-one-tail-comb: contractible = true
public theorem certb268871109e7c158 : ContractibleSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-comb: countably-compact = true
public theorem cert4ab2f0a74839a192 : CountablyCompactSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.OmegaOneTailComb.countablyCompactSpace
-- omega-one-tail-comb: finitely-many-orbits = false
public theorem cert3f871166f371e2b4 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailComb) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-comb: first-countable = true
public theorem certb79914be9a12f812 : FirstCountableTopology TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Comb.firstCountable
-- omega-one-tail-comb: h-space = true
public theorem cert3a6175d35ee5bf73 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-comb: has-countable-dispersion-set = false
public theorem certd870cb6c4d04753d : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailComb) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-comb: homeomorphism-fixed-point-property = true
public theorem cert7fe5064185879862 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-comb: locally-compact = true
public theorem cert9ba77f794753ecd7 : LocallyCompactSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Comb.locallyCompact
-- omega-one-tail-comb: locally-connected = false
public theorem cert77b446104a4277f0 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailComb) :=
    TopologyByExample.OmegaOneTailComb.not_locallyConnectedSpace
-- omega-one-tail-comb: locally-relatively-compact = false
public theorem cert8dfa20567f3b31a1 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailComb) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-comb: omega-bounded = false
public theorem cert96cf526297185fb9 : ¬(∀ s : Set TopologyByExample.OmegaOneTailComb, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-comb: second-category = true
public theorem certc11d7c69146cc2f5 : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailComb) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Comb.secondCategory
-- omega-one-tail-comb: semiregular = false
public theorem cert09bb843d93f51dfb : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailComb) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-comb: separable = true
public theorem cert8a44c2d056a8baae : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Comb.separable
-- omega-one-tail-comb: sequentially-compact = true
public theorem cert0ec9b6d92883ddcc : SeqCompactSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-comb: t0 = true
public theorem cert4f2045f86cf5fc4a : T0Space TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.OmegaOneTailComb.t0Space
-- omega-one-tail-comb: ultraconnected = true
public theorem cert99d16d4f6c015136 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.OmegaOneTailComb.ultraconnectedSpace
-- omega-one-tail-comb: weakly-locally-compact = true
public theorem cert496e27fbc757a0fc : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Comb.weaklyLocallyCompact
-- omega-one-tail-comb: weight-at-most-c = true
public theorem certf55dff8cae693c5e : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_secondCountable.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-comb: hereditarily-separable = true
public theorem cert69e2edc6d9d99821 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-comb
public theorem cert4781a57b3fc44cac : Nonempty TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.OmegaOneTailComb.nonempty
-- Condition nontrivial of omega-one-tail-comb
public theorem cert6cdabe807bfd7fda : Nontrivial TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.OmegaOneTailComb.nontrivial
-- omega-one-tail-indiscrete-pair
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailIndiscretePair := inferInstance
-- omega-one-tail-indiscrete-pair: arc-connected = false
public theorem cert0861dfe6729e0dee : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.OmegaOneTailIndiscretePair.not_arcConnectedSpace
-- omega-one-tail-indiscrete-pair: biconnected = false
public theorem certba12e439a06bce96 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.OmegaOneTailIndiscretePair.not_biconnectedSpace
-- omega-one-tail-indiscrete-pair: cardinality-at-most-2-to-c = true
public theorem cert93de45f9260a08ff : Cardinal.mk TopologyByExample.OmegaOneTailIndiscretePair ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.card_at_most_2_to_c
-- Case 1 of omega-one-tail-indiscrete-pair/cardinality-c: ch → cardinality-c = true
public theorem cert3f74f63ce97f0c65 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTailIndiscretePair = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.cardinal_aleph_one
-- Case 2 of omega-one-tail-indiscrete-pair/cardinality-c: ~ch → cardinality-c = false
public theorem certba5c2fc784addf4a : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailIndiscretePair = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.cardinal_aleph_one
-- Case 1 of omega-one-tail-indiscrete-pair/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certbd659c4b0f0b0733 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailIndiscretePair < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.cardinal_aleph_one
-- Case 2 of omega-one-tail-indiscrete-pair/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert2aa77f78a2fbd9fd : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTailIndiscretePair < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.cardinal_aleph_one
-- omega-one-tail-indiscrete-pair: coherent = true
public theorem certfc11b08755138dc8 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.coherent
-- omega-one-tail-indiscrete-pair: compact = false
public theorem certadee53587478d4f6 : ¬(CompactSpace TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.OmegaOneTailIndiscretePair.not_compactSpace
-- omega-one-tail-indiscrete-pair: completely-normal = true
public theorem certcbb190225ef09b7e : CompletelyNormalSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.OmegaOneTailIndiscretePair.completelyNormalSpace
-- omega-one-tail-indiscrete-pair: contractible = true
public theorem certcbb5aebc45dbfa93 : ContractibleSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-indiscrete-pair: countably-compact = true
public theorem cert3fc45d06a73a27f0 : CountablyCompactSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.OmegaOneTailIndiscretePair.countablyCompactSpace
-- omega-one-tail-indiscrete-pair: finitely-many-orbits = false
public theorem cert2e25a1a9636b87fc : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-indiscrete-pair: first-countable = true
public theorem certb84f4cbe190763c9 : FirstCountableTopology TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.firstCountable
-- omega-one-tail-indiscrete-pair: h-space = true
public theorem cert60a10287d273672a : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-indiscrete-pair: has-countable-dispersion-set = false
public theorem cert877f1b9b3e934cf2 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-indiscrete-pair: homeomorphism-fixed-point-property = true
public theorem certec62326df454092f : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-indiscrete-pair: hyperconnected = true
public theorem certadd2e52c8f2298ce : PreirreducibleSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.hyperconnected
-- omega-one-tail-indiscrete-pair: locally-compact = true
public theorem cert61d209002a383bcf : LocallyCompactSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.locallyCompact
-- omega-one-tail-indiscrete-pair: locally-path-connected = true
public theorem cert8b0f479d085cf696 : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.OmegaOneTailIndiscretePair.locallyPathConnectedSpace
-- omega-one-tail-indiscrete-pair: locally-relatively-compact = false
public theorem cert5e55f3603c29b228 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-indiscrete-pair: omega-bounded = false
public theorem cert66758d5177eba67c : ¬(∀ s : Set TopologyByExample.OmegaOneTailIndiscretePair, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-indiscrete-pair: regular = false
public theorem cert9da8d961f9d3c9e8 : ¬(RegularSpace TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.OmegaOneTailIndiscretePair.not_regularSpace
-- omega-one-tail-indiscrete-pair: second-category = true
public theorem certdab1e31b7b11489a : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.secondCategory
-- omega-one-tail-indiscrete-pair: semiregular = false
public theorem cert7a9fc5cef994c1f3 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-indiscrete-pair: separable = true
public theorem cert2b7f42cc5a10fb7f : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.separable
-- omega-one-tail-indiscrete-pair: sequentially-compact = true
public theorem cert114af4af8ca3485b : SeqCompactSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-indiscrete-pair: t0 = false
public theorem cert555bd225a2ce781f : ¬(T0Space TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.OmegaOneTailIndiscretePair.not_t0Space
-- omega-one-tail-indiscrete-pair: ultraconnected = true
public theorem cert0622e0c71bb8150a : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.OmegaOneTailIndiscretePair.ultraconnectedSpace
-- omega-one-tail-indiscrete-pair: weakly-locally-compact = true
public theorem certd55fd97ea66bb377 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-indiscrete-pair: cardinality-aleph-one = true
public theorem certe0aef3259595e074 : Cardinal.mk TopologyByExample.OmegaOneTailIndiscretePair = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_tail_countable
-- omega-one-tail-indiscrete-pair: hereditarily-separable = true
public theorem certac902e96ab8ce0b4 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-indiscrete-pair
public theorem cert69e8d08f5815ea82 : Nonempty TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.OmegaOneTailIndiscretePair.nonempty
-- Condition nontrivial of omega-one-tail-indiscrete-pair
public theorem cert1a3215a1ae5c1436 : Nontrivial TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.OmegaOneTailIndiscretePair.nontrivial
-- omega-one-tail-kirch-indiscrete
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailKirchIndiscrete := inferInstance
-- omega-one-tail-kirch-indiscrete: arc-connected = false
public theorem cert22a5e89cdf70d975 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.not_arcConnectedSpace
-- omega-one-tail-kirch-indiscrete: biconnected = false
public theorem certe489b6b292908e8a : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.not_biconnectedSpace
-- omega-one-tail-kirch-indiscrete: cardinality-at-most-2-to-c = true
public theorem cert1225cd16e1ed51e8 : Cardinal.mk TopologyByExample.OmegaOneTailKirchIndiscrete ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.card_at_most_2_to_c
-- Case 1 of omega-one-tail-kirch-indiscrete/cardinality-c: ch → cardinality-c = true
public theorem cert93abbc6fc33ad862 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTailKirchIndiscrete = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.cardinal_aleph_one
-- Case 2 of omega-one-tail-kirch-indiscrete/cardinality-c: ~ch → cardinality-c = false
public theorem cert877fe6ef41e37f2e : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailKirchIndiscrete = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.cardinal_aleph_one
-- Case 1 of omega-one-tail-kirch-indiscrete/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certc3f3218bd10fdd77 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailKirchIndiscrete < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.cardinal_aleph_one
-- Case 2 of omega-one-tail-kirch-indiscrete/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert2a756e4084fec7ef : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTailKirchIndiscrete < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.cardinal_aleph_one
-- omega-one-tail-kirch-indiscrete: coherent = true
public theorem certbed10f70e67b1e8f : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.coherent
-- omega-one-tail-kirch-indiscrete: compact = false
public theorem cert232bbaf96cdfff0b : ¬(CompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.not_compactSpace
-- omega-one-tail-kirch-indiscrete: completely-normal = false
public theorem cert02ad2bb160c55cf1 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.not_completelyNormalSpace
-- omega-one-tail-kirch-indiscrete: contractible = true
public theorem cert6bb37426807c091f : ContractibleSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-kirch-indiscrete: countably-compact = true
public theorem cert5387983c9ed407f9 : CountablyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.countablyCompactSpace
-- omega-one-tail-kirch-indiscrete: extremally-disconnected = false
public theorem cert7bcc26a99ec5409d : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.not_extremallyDisconnected
-- omega-one-tail-kirch-indiscrete: finitely-many-orbits = false
public theorem cert3aa0b616e6c6f11a : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-kirch-indiscrete: first-countable = true
public theorem cert9844b663a69a38df : FirstCountableTopology TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.firstCountable
-- omega-one-tail-kirch-indiscrete: h-space = true
public theorem cert5734aaf2773065f8 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-kirch-indiscrete: has-countable-dispersion-set = false
public theorem cert835408d8db40ff36 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-kirch-indiscrete: homeomorphism-fixed-point-property = true
public theorem cert5ec0d250c5190da5 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-kirch-indiscrete: locally-compact = false
public theorem cert26f1c5f8ac87174b : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.not_locallyCompact
-- omega-one-tail-kirch-indiscrete: locally-connected = true
public theorem certe100fe4783620c87 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.locallyConnectedSpace
-- omega-one-tail-kirch-indiscrete: locally-path-connected = false
public theorem certfcb0e6132a527517 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.not_locallyPathConnectedSpace
-- omega-one-tail-kirch-indiscrete: locally-relatively-compact = false
public theorem cert86ac0fa74c2bf901 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-kirch-indiscrete: omega-bounded = false
public theorem cert5cfdb973f05ce118 : ¬(∀ s : Set TopologyByExample.OmegaOneTailKirchIndiscrete, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-kirch-indiscrete: regular = false
public theorem cert36ee1bc1eea3dddd : ¬(RegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.not_regularSpace
-- omega-one-tail-kirch-indiscrete: second-category = true
public theorem certee34a2fd218b57d3 : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.secondCategory
-- omega-one-tail-kirch-indiscrete: semiregular = false
public theorem certd4576994af8d24d7 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-kirch-indiscrete: separable = true
public theorem certcd1582897c898c5d : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.separable
-- omega-one-tail-kirch-indiscrete: sequentially-compact = true
public theorem certcb0be8e2b19f934a : SeqCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-kirch-indiscrete: t0 = false
public theorem cert1e24fa425c06333d : ¬(T0Space TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.not_t0Space
-- omega-one-tail-kirch-indiscrete: ultraconnected = true
public theorem cert5468d09b9a681002 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.ultraconnectedSpace
-- omega-one-tail-kirch-indiscrete: weakly-locally-compact = true
public theorem cert411b41c8b52bffc6 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-kirch-indiscrete: cardinality-aleph-one = true
public theorem cert7aa4d6e1799c8a1b : Cardinal.mk TopologyByExample.OmegaOneTailKirchIndiscrete = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_tail_countable
-- omega-one-tail-kirch-indiscrete: hereditarily-separable = true
public theorem cert551e951ee77fae50 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-kirch-indiscrete
public theorem certddf01f61390680ba : Nonempty TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.nonempty
-- Condition nontrivial of omega-one-tail-kirch-indiscrete
public theorem cert740577a53f2a5f3b : Nontrivial TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.nontrivial
-- omega-one-tail-rationals
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailRationals := inferInstance
-- omega-one-tail-rationals: arc-connected = false
public theorem certb0ff20fb37644391 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.OmegaOneTailRationals.not_arcConnectedSpace
-- omega-one-tail-rationals: biconnected = false
public theorem certb1a3b7c8901cb139 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.OmegaOneTailRationals.not_biconnectedSpace
-- omega-one-tail-rationals: cardinality-at-most-2-to-c = true
public theorem cert39dc51507eed37af : Cardinal.mk TopologyByExample.OmegaOneTailRationals ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.card_at_most_2_to_c
-- Case 1 of omega-one-tail-rationals/cardinality-c: ch → cardinality-c = true
public theorem certfbccacf5778bd170 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTailRationals = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.cardinal_aleph_one
-- Case 2 of omega-one-tail-rationals/cardinality-c: ~ch → cardinality-c = false
public theorem cert6ad56011227fa95c : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailRationals = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.cardinal_aleph_one
-- Case 1 of omega-one-tail-rationals/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certca36f091193316b8 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailRationals < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.cardinal_aleph_one
-- Case 2 of omega-one-tail-rationals/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certbaafb66ee1b16846 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTailRationals < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.cardinal_aleph_one
-- omega-one-tail-rationals: coherent = true
public theorem cert70f7ede113e36603 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.coherent
-- omega-one-tail-rationals: compact = false
public theorem cert23457962d42ea3b5 : ¬(CompactSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.OmegaOneTailRationals.not_compactSpace
-- omega-one-tail-rationals: completely-normal = true
public theorem cert76d37a6e4ef25851 : CompletelyNormalSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.OmegaOneTailRationals.completelyNormalSpace
-- omega-one-tail-rationals: contractible = true
public theorem cert475a08fadc8b5ec5 : ContractibleSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-rationals: countably-compact = true
public theorem cert178c9faf6a40c57c : CountablyCompactSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.OmegaOneTailRationals.countablyCompactSpace
-- omega-one-tail-rationals: finitely-many-orbits = false
public theorem certc6167c6f43da0edd : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-rationals: first-countable = true
public theorem cert2902953b950881f1 : FirstCountableTopology TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.firstCountable
-- omega-one-tail-rationals: h-space = true
public theorem cert9ec4cbc8383ac5c1 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-rationals: has-countable-dispersion-set = false
public theorem cert3cff6839bc5eca85 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-rationals: homeomorphism-fixed-point-property = true
public theorem cert7b33584a346a771d : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-rationals: locally-compact = false
public theorem certa5fa796228aca8e0 : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.not_locallyCompact
-- omega-one-tail-rationals: locally-connected = false
public theorem cert14734aa61c79e07c : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.OmegaOneTailRationals.not_locallyConnectedSpace
-- omega-one-tail-rationals: locally-relatively-compact = false
public theorem cert2bc1746cd65ab64b : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-rationals: omega-bounded = false
public theorem certad93f6257e81989d : ¬(∀ s : Set TopologyByExample.OmegaOneTailRationals, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-rationals: scattered = false
public theorem cert86fe604545344402 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.OmegaOneTailRationals.not_scatteredSpace
-- omega-one-tail-rationals: second-category = false
public theorem certb55cbe740ad9e950 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailRationals)) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.not_secondCategory
-- omega-one-tail-rationals: semiregular = false
public theorem cert874af9f68331445a : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-rationals: separable = true
public theorem cert9931b19bf00efd1a : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.separable
-- omega-one-tail-rationals: sequentially-compact = true
public theorem cert265a218a9409505d : SeqCompactSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-rationals: t0 = true
public theorem cert152359c8b32f8c03 : T0Space TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.OmegaOneTailRationals.t0Space
-- omega-one-tail-rationals: ultraconnected = true
public theorem cert3ed8e6d2dc4aa08b : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.OmegaOneTailRationals.ultraconnectedSpace
-- omega-one-tail-rationals: weakly-locally-compact = true
public theorem certaf0f8eee7c5f0ce9 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-rationals: cardinality-aleph-one = true
public theorem certf1d6385af8840797 : Cardinal.mk TopologyByExample.OmegaOneTailRationals = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_tail_countable
-- omega-one-tail-rationals: hereditarily-separable = true
public theorem cert1bf68fd3fd65551d : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-rationals
public theorem cert66f1e7ab896592b7 : Nonempty TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.OmegaOneTailRationals.nonempty
-- Condition nontrivial of omega-one-tail-rationals
public theorem cert6675cff5ef6a89bb : Nontrivial TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.OmegaOneTailRationals.nontrivial
-- omega-one-times-successor
noncomputable example : TopologicalSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) := inferInstance
-- omega-one-times-successor: alpha-1 = true
public theorem cert357fa1b71ca0e60d : TopologyByExample.Alpha.Space .one (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
    TopologyByExample.Alpha.ordinalProd
-- omega-one-times-successor: normal = false
public theorem cert9758e438bf640b0c : ¬(NormalSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
    TopologyByExample.OmegaOneTimesSuccessor.not_normalSpace
-- omega-one-times-successor: weight-at-most-c = true
public theorem cert0b99eefbe206e3de : TopologyByExample.WeightAtMostContinuum (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_omegaOne_times_successor.trans Cardinal.aleph_one_le_continuum)
-- omega-one-times-successor: countable-pi-character = false
public theorem cert945f4e59a8776b79 : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_omegaOne_times_successor))
-- Condition nonempty of omega-one-times-successor
public theorem cert8b12f41424010396 : Nonempty (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
    inferInstance
-- Condition nontrivial of omega-one-times-successor
public theorem certb762f7ca77b2a8b1 : Nontrivial (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
    inferInstance
-- opc-hewitt-telophase
noncomputable example : TopologicalSpace TopologyByExample.OpcHewittTelophase := inferInstance
-- opc-hewitt-telophase: arc-connected = false
public theorem certe683443bb9c53b54 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittTelophase) :=
    TopologyByExample.OpcHewittTelophase.not_arcConnectedSpace
-- opc-hewitt-telophase: locally-arc-connected = true
public theorem cert56b5ad478872b275 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpcHewittTelophase :=
    TopologyByExample.OpcHewittTelophase.locallyArcConnectedSpace
-- opc-hewitt-telophase: strongly-connected = true
public theorem cert4dfe2ff74ccc6056 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittTelophase :=
    TopologyByExample.OpcHewittTelophase.stronglyConnectedSpace
-- Condition nonempty of opc-hewitt-telophase
public theorem cert275d352d7a04dacc : Nonempty TopologyByExample.OpcHewittTelophase :=
    inferInstance
-- Condition nontrivial of opc-hewitt-telophase
public theorem cert7e6ad98e8566f2d3 : Nontrivial TopologyByExample.OpcHewittTelophase :=
    TopologyByExample.OpcHewittTelophase.nontrivial
-- punctured-open-interval
noncomputable example : TopologicalSpace (ℝ ⊕ ℝ) := inferInstance
-- punctured-open-interval: admits-topological-group-structure = true
public theorem certc9d81bbb7b48d9dc : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) :=
    TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
-- punctured-open-interval: countable-dense-homogeneous = true
public theorem certcdfb9ab27385b241 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) :=
    TopologyByExample.PolishSpaces.puncturedOpenInterval_countableDenseHomogeneous
-- Result punctured-open-interval/ambient-operations: Interior and closure in the real line
noncomputable example := @TopologyByExample.BookIntervals.punctured_operation_table
assert_standard_axioms TopologyByExample.BookIntervals.punctured_operation_table
-- Result punctured-open-interval/closure-intersection: Closure need not preserve intersections
noncomputable example := @TopologyByExample.BookIntervals.closure_intersection_comparison
assert_standard_axioms TopologyByExample.BookIntervals.closure_intersection_comparison
-- Result punctured-open-interval/exterior-twice: Applying exterior twice
noncomputable example := @TopologyByExample.BookIntervals.exterior_exterior_punctured
assert_standard_axioms TopologyByExample.BookIntervals.exterior_exterior_punctured
-- Result punctured-open-interval/interior-closed-interior: The interior of the closed interior gives two real lines
noncomputable example := @TopologyByExample.FiniteRealIntervalSums.interiorClosureInteriorHomeomorph
assert_standard_axioms TopologyByExample.FiniteRealIntervalSums.interiorClosureInteriorHomeomorph
-- Result punctured-open-interval/regular-open-union: A union of regular open sets need not be regular open
noncomputable example := @TopologyByExample.BookIllustrations.regular_open_union
assert_standard_axioms TopologyByExample.BookIllustrations.regular_open_union
-- Result punctured-open-interval/two-real-lines: The punctured interval is the sum of two real lines
noncomputable example := @TopologyByExample.PuncturedInterval.homeomorph
assert_standard_axioms TopologyByExample.PuncturedInterval.homeomorph
-- punctured-van-mill-group
noncomputable example : TopologicalSpace TopologyByExample.VanMill.Punctured := inferInstance
-- punctured-van-mill-group: baire = true
public theorem certb1fdba943b0ff774 : BaireSpace TopologyByExample.VanMill.Punctured :=
    inferInstance
-- punctured-van-mill-group: connected = true
public theorem cert789958a92e23d48d : PreconnectedSpace TopologyByExample.VanMill.Punctured :=
    inferInstance
-- punctured-van-mill-group: fixed-point-property = true
public theorem certc2e9efe41ee4ed61 : TopologyByExample.FixedPointProperty TopologyByExample.VanMill.Punctured :=
    TopologyByExample.VanMill.Punctured.fixedPointProperty
-- punctured-van-mill-group: h-space = false
public theorem cert49a0c41bbc63ac28 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.VanMill.Punctured) :=
    TopologyByExample.VanMill.Punctured.not_hSpace
-- punctured-van-mill-group: has-countable-dispersion-set = false
public theorem cert439d1ebc5bcf1c42 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Punctured) :=
    TopologyByExample.VanMill.Punctured.not_hasCountableDispersionSet
-- punctured-van-mill-group: locally-connected = true
public theorem cert4491e6e972731b35 : LocallyConnectedSpace TopologyByExample.VanMill.Punctured :=
    inferInstance
-- punctured-van-mill-group: metrizable = true
public theorem cert0d329e38f805c084 : TopologicalSpace.MetrizableSpace TopologyByExample.VanMill.Punctured :=
    inferInstance
-- punctured-van-mill-group: punctiform = true
public theorem cert24de2e843b6cac1c : TopologyByExample.PunctiformSpace TopologyByExample.VanMill.Punctured :=
    inferInstance
-- punctured-van-mill-group: rigid = true
public theorem cert7d673d388c2e80ea : TopologyByExample.RigidSpace TopologyByExample.VanMill.Punctured :=
    inferInstance
-- punctured-van-mill-group: second-countable = true
public theorem certb8247210d791852b : SecondCountableTopology TopologyByExample.VanMill.Punctured :=
    inferInstance
-- punctured-van-mill-group: weakly-infinite-dimensional = false
public theorem cert24e7d093640d83b7 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.VanMill.Punctured) :=
    TopologyByExample.VanMill.Punctured.not_weaklyInfiniteDimensional
-- Result punctured-van-mill-group/self-maps: Constant maps and the identity
noncomputable example := @TopologyByExample.VanMill.Punctured.classified
assert_standard_axioms TopologyByExample.VanMill.Punctured.classified
-- Condition nonempty of punctured-van-mill-group
public theorem cert2a69c2655b2bdbba : Nonempty TopologyByExample.VanMill.Punctured :=
    inferInstance
-- Condition nontrivial of punctured-van-mill-group
public theorem cert8cfad08ca691c239 : Nontrivial TopologyByExample.VanMill.Punctured :=
    inferInstance
-- rational-affine-plane-co-line-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space := inferInstance
-- rational-affine-plane-co-line-space: countable-homeomorphism-group = true
public theorem cert7b2d7dffcb17a2b6 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5701.countableHomeomorphismGroup
-- rational-affine-plane-co-line-space: countable = true
public theorem certc5ae53398f43c1a1 : Countable TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space :=
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.countable
-- rational-affine-plane-co-line-space: finite = false
public theorem certb7a4859f2cadc0f6 : ¬(Finite TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space) :=
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.not_finite
-- rational-affine-plane-co-line-space: hyperconnected = true
public theorem certe42b2614b96a7687 : PreirreducibleSpace TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space :=
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.preirreducibleSpace
-- rational-affine-plane-co-line-space: noetherian = true
public theorem certe5ba89cb8ffee067 : TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space :=
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.noetherianSpace
-- rational-affine-plane-co-line-space: second-countable = true
public theorem certf031c171ecb2486c : SecondCountableTopology TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space :=
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.secondCountableTopology
-- rational-affine-plane-co-line-space: strongly-2-homogeneous = true
public theorem certd9bc8341487ad525 : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space :=
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.stronglyTwoHomogeneousSpace
-- rational-affine-plane-co-line-space: strongly-locally-homogeneous = false
public theorem certe4d39d1046b1bdc6 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space) :=
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.not_stronglyLocallyHomogeneousSpace
-- rational-affine-plane-co-line-space: t1 = true
public theorem cert9dfaab52de19f33e : T1Space TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space :=
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.t1Space
-- Condition nonempty of rational-affine-plane-co-line-space
public theorem cert41c2afe157b3d6e5 : Nonempty TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space :=
    ⟨⟨(0,0)⟩⟩
-- rigid-tree-naturals-continuum-power
noncomputable example : TopologicalSpace TopologyByExample.RigidTreeAttachment.Power := inferInstance
-- rigid-tree-naturals-continuum-power: cardinality-at-most-c = false
public theorem certed719def0cb1de8e : ¬(Cardinal.mk TopologyByExample.RigidTreeAttachment.Power ≤ Cardinal.continuum) :=
    fun h => absurd h (not_le_of_gt TopologyByExample.RigidTreeAttachment.Power.continuum_lt)
-- rigid-tree-naturals-continuum-power: countably-metacompact = false
public theorem cert013fbc0eccc08d65 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RigidTreeAttachment.Power) :=
    TopologyByExample.RigidTreeAttachment.Power.not_countablyMetacompact
-- rigid-tree-naturals-continuum-power: hereditarily-separable = false
public theorem cert36e3e7f313fde7b3 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.RigidTreeAttachment.Power) :=
    TopologyByExample.RigidTreeAttachment.Power.not_hereditarilySeparable
-- rigid-tree-naturals-continuum-power: normal = false
public theorem cert8721ec5be46c7ec5 : ¬(NormalSpace TopologyByExample.RigidTreeAttachment.Power) :=
    TopologyByExample.RigidTreeAttachment.Power.not_normal
-- rigid-tree-naturals-continuum-power: pseudocompact = false
public theorem cert670047de5546dd61 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RigidTreeAttachment.Power) :=
    TopologyByExample.RigidTreeAttachment.Power.not_pseudocompact
-- rigid-tree-naturals-continuum-power: rigid = true
public theorem cert96cedb5b79f2fa16 : TopologyByExample.RigidSpace TopologyByExample.RigidTreeAttachment.Power :=
    inferInstance
-- rigid-tree-naturals-continuum-power: separable = true
public theorem cert7e2eb21c57578cbb : TopologicalSpace.SeparableSpace TopologyByExample.RigidTreeAttachment.Power :=
    inferInstance
-- rigid-tree-naturals-continuum-power: weakly-locally-compact = false
public theorem cert89af81739aca7997 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidTreeAttachment.Power) :=
    TopologyByExample.RigidTreeAttachment.Power.not_weaklyLocallyCompact
-- rigid-tree-naturals-continuum-power: zero-dimensional = true
public theorem cert42f5e91c9e7a0d12 : ZeroDimensionalSpace TopologyByExample.RigidTreeAttachment.Power :=
    inferInstance
-- rigid-tree-naturals-continuum-power: countable-extent = false
public theorem cert90082ad9ddf0e8e3 : ¬(∀ s : Set TopologyByExample.RigidTreeAttachment.Power, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.TreeLayer.extent_power))
-- rigid-tree-naturals-continuum-power: gdelta-points = false
public theorem cert7da6e1552b8cb41c : ¬(∀ x : TopologyByExample.RigidTreeAttachment.Power, IsGδ ({x} : Set TopologyByExample.RigidTreeAttachment.Power)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.TreeLayer.pseudocharacter_power)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- rigid-tree-naturals-continuum-power: countable-tightness = false
public theorem certd189555b7cd307c5 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RigidTreeAttachment.Power) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.TreeLayer.tightness_power))
-- rigid-tree-naturals-continuum-power: countable-pi-weight = false
public theorem cert13654ec2a01d8cd9 : ¬(TopologyByExample.CountablePiWeight TopologyByExample.RigidTreeAttachment.Power) :=
    mt TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_power_lower))
-- rigid-tree-naturals-continuum-power: cardinality-2-to-c = true
public theorem cert820df112c0889e83 : Cardinal.mk TopologyByExample.RigidTreeAttachment.Power = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.TreeLayer.size_power
-- Condition nonempty of rigid-tree-naturals-continuum-power
public theorem cert1a53beb7b77a6ab3 : Nonempty TopologyByExample.RigidTreeAttachment.Power :=
    ⟨TopologyByExample.RigidTreeAttachment.Space.tree []⟩
-- sequential-fan
noncomputable example : TopologicalSpace TopologyByExample.SequentialFan := inferInstance
-- sequential-fan: almost-discrete = true
public theorem cert483e340da88ba4a6 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan :=
    TopologyByExample.SequentialFan.instAlmostDiscreteSpace
-- sequential-fan: alpha-4 = false
public theorem certe23efe006b1bc6e5 : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.SequentialFan) :=
    TopologyByExample.Alpha.sequentialFan
-- sequential-fan: countable-k-network = true
public theorem certa196db53c1541e46 : TopologyByExample.CountableKNetwork TopologyByExample.SequentialFan :=
    TopologyByExample.SequentialFan.countableKNetwork
-- sequential-fan: countable = true
public theorem cert94e777beab21489c : Countable TopologyByExample.SequentialFan :=
    inferInstance
-- sequential-fan: first-countable = false
public theorem certe13c8ff503933a6b : ¬(FirstCountableTopology TopologyByExample.SequentialFan) :=
    TopologyByExample.SequentialFan.not_firstCountableTopology
-- sequential-fan: frechet-urysohn = true
public theorem cert79a3c897728b2b2b : FrechetUrysohnSpace TopologyByExample.SequentialFan :=
    TopologyByExample.SequentialFan.instFrechetUrysohnSpace
-- sequential-fan: hemicompact = true
public theorem certfcdcdb6b5417c4c9 : TopologyByExample.CompactTests.Hemicompact TopologyByExample.SequentialFan :=
    TopologyByExample.CompactTests.sequentialFan
-- sequential-fan: zero-dimensional = true
public theorem cert2f023275e8355a0e : ZeroDimensionalSpace TopologyByExample.SequentialFan :=
    TopologyByExample.SequentialFan.instZeroDimensionalSpace
-- Result sequential-fan/compact-sets: Compact subsets meet finitely many spines
noncomputable example := @TopologyByExample.SequentialFan.exists_spine_bound_of_isCompact
assert_standard_axioms TopologyByExample.SequentialFan.exists_spine_bound_of_isCompact
-- Condition nonempty of sequential-fan
public theorem cert9b3203c02b265d8a : Nonempty TopologyByExample.SequentialFan :=
    inferInstance
-- sharp-layered-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := inferInstance
-- sharp-layered-space: abelian-homeomorphism-group = false
public theorem certbbdaffc084daaf6d : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) :=
    TopologyByExample.Spaces.SharpLayeredSpace.noncomm
-- sharp-layered-space: alexandrov = true
public theorem cert6572fe2875aacf4f : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X :=
    inferInstance
-- sharp-layered-space: anticompact = false
public theorem cert40bd95eee5b078c9 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) :=
    TopologyByExample.TailCleanup2MainClosures.sharpLayered_not_anticompactSpace
-- sharp-layered-space: coherent = true
public theorem cert84dbd2a93541ab47 : TopologyByExample.CoherentSpace TopologyByExample.Spaces.SharpLayeredSpace.X :=
    TopologyByExample.TailCleanup2MainClosures.sharpLayered_coherentSpace
-- sharp-layered-space: compact-open-homeo-group = false
public theorem cert237d26bf76812223 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) :=
    TopologyByExample.Spaces.SharpLayeredSpace.not_compactOpenHomeoGroup
-- sharp-layered-space: completely-normal = false
public theorem cert88b75e58fe35855b : ¬(CompletelyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) :=
    TopologyByExample.TailCleanup2MainClosures.sharpLayered_not_completelyNormalSpace
-- sharp-layered-space: countable = true
public theorem cert856412533040c9ea : Countable TopologyByExample.Spaces.SharpLayeredSpace.X :=
    TopologyByExample.Spaces.SharpLayeredSpace.countable
-- sharp-layered-space: hyperconnected = true
public theorem cert308a31628eb321c3 : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X :=
    TopologyByExample.Spaces.SharpLayeredSpace.hyperconnected
-- sharp-layered-space: t0 = true
public theorem cert3095e3ae9b98ff57 : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X :=
    TopologyByExample.Spaces.SharpLayeredSpace.t0Space
-- sharp-layered-space: ultraconnected = true
public theorem certff60b1e75089bcc4 : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X :=
    TopologyByExample.Spaces.SharpLayeredSpace.ultraconnected
-- sharp-layered-space: uniquely-homogeneous = true
public theorem cert7a51ba66e0454107 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X :=
    TopologyByExample.Spaces.SharpLayeredSpace.unique
-- suslin-line
noncomputable example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) := inferInstance
-- suslin-line: cardinality-c = true
public theorem certa2a1017d4bb8377b (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) = Cardinal.continuum :=
    by exact TopologyByExample.SuslinLine.cardinality_continuum required_pos_binary_2d_souslin_2d_tree
-- suslin-line: compact = false
public theorem certb8dbc0aeab4b4682 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree)) :=
    by exact TopologyByExample.SuslinLine.not_compactSpace required_pos_binary_2d_souslin_2d_tree
-- suslin-line: connected = true
public theorem cert2dc1914c08032317 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- suslin-line: has-countable-dispersion-set = false
public theorem certfd5c158a2f1d4578 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.suslinLine_not_hasCountableDispersionSet required_pos_binary_2d_souslin_2d_tree
-- suslin-line: linearly-orderable = true
public theorem certc3fa928008a0cfd5 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree), @OrderTopology (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) _ o.toPreorder :=
    by exact ⟨inferInstance, inferInstance⟩
-- suslin-line: perfectly-normal = true
public theorem cert4e82a7d3648d0c8c (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- suslin-line: separable = false
public theorem cert15dc51f721303b83 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree)) :=
    by exact TopologyByExample.SuslinLine.not_separableSpace required_pos_binary_2d_souslin_2d_tree
-- suslin-line: sigma-compact = true
public theorem certcfe2213845a3ad90 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- suslin-line: totally-path-disconnected = true
public theorem cert1a29109d31091ada (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- suslin-line: weakly-locally-compact = true
public theorem cert6092f0a783efcc66 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- Result suslin-line/biconnected: A partition into two nondegenerate connected sets
noncomputable example := @TopologyByExample.SuslinLine.not_biconnectedSpace
assert_standard_axioms TopologyByExample.SuslinLine.not_biconnectedSpace
-- Result suslin-line/countable-chain-condition: The countable chain condition
noncomputable example := @TopologyByExample.SuslinLine.countableChainCondition
assert_standard_axioms TopologyByExample.SuslinLine.countableChainCondition
-- Result suslin-line/first-countable: First countability
noncomputable example := @TopologyByExample.SuslinLine.firstCountableTopology
assert_standard_axioms TopologyByExample.SuslinLine.firstCountableTopology
-- Result suslin-line/locally-connected: Local connectedness
noncomputable example := @TopologyByExample.SuslinLine.locallyConnectedSpace
assert_standard_axioms TopologyByExample.SuslinLine.locallyConnectedSpace
-- Result suslin-line/sigma-locally-finite-base: No sigma-locally finite base
noncomputable example := @TopologyByExample.SuslinLine.not_sigmaLocallyFiniteBase
assert_standard_axioms TopologyByExample.SuslinLine.not_sigmaLocallyFiniteBase
-- Condition nonempty of suslin-line
public theorem cert2c05ebd3c263f652 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- Condition nontrivial of suslin-line
public theorem cert4b5406c81cc0b078 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nontrivial (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- swingle-scott-global
noncomputable example : TopologicalSpace TopologyByExample.SwingleScottGlobal := inferInstance
-- swingle-scott-global: anticompact = true
public theorem certc1241abb5377d15d : TopologyByExample.AnticompactSpace TopologyByExample.SwingleScottGlobal :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.anticompactSpace
-- swingle-scott-global: biconnected = true
public theorem cert7617e6b0319e4204 : TopologyByExample.BiconnectedSpace TopologyByExample.SwingleScottGlobal :=
    TopologyByExample.SwingleScottGlobal.biconnectedSpace
-- swingle-scott-global: cardinality-at-most-2-to-c = true
public theorem cert9be07154908a2c37 : Cardinal.mk TopologyByExample.SwingleScottGlobal ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.cardinalityAtMostTwoToContinuum
-- swingle-scott-global: cardinality-c = false
public theorem cert0f3262e3af8710ec : ¬(Cardinal.mk TopologyByExample.SwingleScottGlobal = Cardinal.continuum) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.not_cardinalityContinuum
-- swingle-scott-global: countable-chain-condition = true
public theorem certd18856959b6497a0 : ∀ S : Set (Set TopologyByExample.SwingleScottGlobal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.countableChainCondition
-- swingle-scott-global: countably-metacompact = true
public theorem certa9c9a43a2e69dd40 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SwingleScottGlobal :=
    TopologyByExample.SwingleScottGlobal.countablyMetacompactSpace
-- swingle-scott-global: countably-paracompact = false
public theorem cert952dd64554b1e283 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SwingleScottGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.not_countablyParacompactSpace
-- swingle-scott-global: functionally-hausdorff = false
public theorem cert6dc6fee49469c6d6 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SwingleScottGlobal) :=
    TopologyByExample.SwingleScottGlobal.not_functionallyHausdorffSpace
-- swingle-scott-global: has-dispersion-point = false
public theorem cert3052ff6671033ff4 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SwingleScottGlobal) :=
    TopologyByExample.SwingleScottGlobal.not_hasDispersionPoint
-- swingle-scott-global: metacompact = false
public theorem certe8faa54b062ef356 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.SwingleScottGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.not_metacompactSpace
-- swingle-scott-global: pseudocompact = false
public theorem cert44724a92beb2848c : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SwingleScottGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.not_pseudocompactSpace
-- swingle-scott-global: regular = false
public theorem cert73c1ed20b6a4612d : ¬(RegularSpace TopologyByExample.SwingleScottGlobal) :=
    TopologyByExample.SwingleScottGlobal.not_regularSpace
-- swingle-scott-global: second-category = false
public theorem cert1bc4bd78878741c2 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.SwingleScottGlobal)) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.not_secondCategory
-- swingle-scott-global: semiregular = false
public theorem cert7535c42b786c3e12 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.SwingleScottGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.not_semiregularSpace
-- swingle-scott-global: strongly-connected = false
public theorem cert23ade93fd04176e1 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.SwingleScottGlobal) :=
    TopologyByExample.SwingleScottGlobal.not_stronglyConnectedSpace
-- swingle-scott-global: urysohn = true
public theorem certe2c3c6b3ebb3050a : T25Space TopologyByExample.SwingleScottGlobal :=
    TopologyByExample.SwingleScottGlobal.t25Space
-- Condition nonempty of swingle-scott-global
public theorem cert769b4216bfb259c0 : Nonempty TopologyByExample.SwingleScottGlobal :=
    TopologyByExample.SwingleScottGlobal.nonempty
-- Condition nontrivial of swingle-scott-global
public theorem cert534c2f9bc388f5eb : Nontrivial TopologyByExample.SwingleScottGlobal :=
    TopologyByExample.SwingleScottGlobal.nontrivial
-- three-sphere
noncomputable example : TopologicalSpace TopologyByExample.ThreeSphere := inferInstance
-- three-sphere: admits-topological-group-structure = true
public theorem certe9e6abd38d95e355 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreeSphere :=
    TopologyByExample.CWManifolds.threeSphere_admitsTopologicalGroupStructure
-- three-sphere: aspherical = false
public theorem certa97e3fe1e4bd5ae8 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.ThreeSphere) :=
    TopologyByExample.CWManifolds.threeSphere_not_aspherical
-- three-sphere: compact = true
public theorem certbee569b8fb5f275c : CompactSpace TopologyByExample.ThreeSphere :=
    TopologyByExample.CWManifolds.threeSphere_compactSpace
-- three-sphere: cw-complex = true
public theorem cert8d599aad8168ced1 : TopologyByExample.CWComplexSpace TopologyByExample.ThreeSphere :=
    TopologyByExample.CWManifolds.threeSphere_cwComplexSpace
-- three-sphere: dim-at-most-one = false
public theorem cert7d033c24be7e8137 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ThreeSphere) :=
    TopologyByExample.CWManifolds.threeSphere_not_dimAtMostOne
-- three-sphere: euler-characteristic-zero = true
public theorem certff3c0a10bf12773c : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.ThreeSphere :=
    TopologyByExample.CWManifolds.threeSphere_eulerCharacteristicZero
-- three-sphere: finitely-generated-homology = true
public theorem cert329ea208c7d0ea24 : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.ThreeSphere :=
    TopologyByExample.CWManifolds.threeSphere_finitelyGeneratedHomology
-- three-sphere: homeomorphism-fixed-point-property = false
public theorem cert192e75381cfe0e68 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreeSphere) :=
    TopologyByExample.CWManifolds.threeSphere_not_homeomorphismFixedPointProperty
-- three-sphere: simply-connected = true
public theorem cert50e4da30742ec59f : SimplyConnectedSpace TopologyByExample.ThreeSphere :=
    TopologyByExample.CWManifolds.threeSphere_simplyConnected
-- three-sphere: strongly-locally-homogeneous = true
public theorem cert4a8e22f24e59e28f : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreeSphere :=
    TopologyByExample.CWManifolds.threeSphere_stronglyLocallyHomogeneous
-- three-sphere: torsion-free-homology = true
public theorem cert99a62d7d3ed7d261 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ThreeSphere :=
    TopologyByExample.CWManifolds.threeSphere_torsionFreeHomology
-- Condition nonempty of three-sphere
public theorem cert39eada59c8ffda92 : Nonempty TopologyByExample.ThreeSphere :=
    inferInstance
-- ultrafilter-baire-extension
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterBaireExtension := inferInstance
-- ultrafilter-baire-extension: biconnected = true
public theorem cert230aa2c07257771e : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterBaireExtension :=
    TopologyByExample.UltrafilterBaireExtension.biconnectedSpace
-- ultrafilter-baire-extension: has-dispersion-point = false
public theorem cert5c5c60de56e22c28 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterBaireExtension) :=
    TopologyByExample.UltrafilterBaireExtension.not_hasDispersionPoint
-- ultrafilter-baire-extension: homogeneous = false
public theorem cert5aaa0bca1e22030f : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.UltrafilterBaireExtension) :=
    TopologyByExample.UltrafilterBaireExtension.not_homogeneousSpace
-- ultrafilter-baire-extension: lindelof = true
public theorem cert8cf42f0cef46a022 : LindelofSpace TopologyByExample.UltrafilterBaireExtension :=
    TopologyByExample.UltrafilterBaireExtension.lindelofSpace
-- ultrafilter-baire-extension: locally-connected = true
public theorem cert059ef59bcbcbf3ec : LocallyConnectedSpace TopologyByExample.UltrafilterBaireExtension :=
    TopologyByExample.UltrafilterBaireExtension.locallyConnectedSpace
-- ultrafilter-baire-extension: separable = true
public theorem cert2371c5a246ac3764 : TopologicalSpace.SeparableSpace TopologyByExample.UltrafilterBaireExtension :=
    TopologyByExample.UltrafilterBaireExtension.separableSpace
-- ultrafilter-baire-extension: sigma-compact = false
public theorem certebec5417462af4a1 : ¬(SigmaCompactSpace TopologyByExample.UltrafilterBaireExtension) :=
    TopologyByExample.UltrafilterBaireExtension.not_sigmaCompactSpace
-- ultrafilter-baire-extension: t1 = true
public theorem certdf578ca0eb336833 : T1Space TopologyByExample.UltrafilterBaireExtension :=
    TopologyByExample.UltrafilterBaireExtension.t1Space
-- ultrafilter-baire-extension: t2 = false
public theorem certde3b11c76340ed79 : ¬(T2Space TopologyByExample.UltrafilterBaireExtension) :=
    TopologyByExample.UltrafilterBaireExtension.not_t2Space
-- ultrafilter-baire-extension: countable-pi-character = false
public theorem certd21db9879e171a9d : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.UltrafilterBaireExtension) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.ultraBaire_piCharacter))
-- ultrafilter-baire-extension: countable-network = true
public theorem certcc4f1cee1afd34ee : TopologyByExample.CountableNetwork TopologyByExample.UltrafilterBaireExtension :=
    TopologyByExample.Cardinals.networkWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.ultraBaire_networkWeight (TopologyByExample.Cardinals.aleph0_le_networkWeight _))
-- ultrafilter-baire-extension: gdelta-points = true
public theorem cert8d7c03e07b377e3d : ∀ x : TopologyByExample.UltrafilterBaireExtension, IsGδ ({x} : Set TopologyByExample.UltrafilterBaireExtension) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.ultraBaire_pseudocharacter (TopologyByExample.Cardinals.aleph0_le_pseudocharacter _))
-- ultrafilter-baire-extension: cardinality-c = true
public theorem cert2cdcd64ec63b68d2 : Cardinal.mk TopologyByExample.UltrafilterBaireExtension = Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.ultraBaire_size
-- ultrafilter-baire-extension: weight-at-most-c = true
public theorem cert92887fd4c5cd23b3 : TopologyByExample.WeightAtMostContinuum TopologyByExample.UltrafilterBaireExtension :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.ultraBaire_weight.trans (TopologyByExample.Cardinals.Standard.hyperCharacter_le_continuum))
-- Condition nonempty of ultrafilter-baire-extension
public theorem cert57f6c225e443b677 : Nonempty TopologyByExample.UltrafilterBaireExtension :=
    inferInstance
-- Condition nontrivial of ultrafilter-baire-extension
public theorem certbaf8f5bab5587d38 : Nontrivial TopologyByExample.UltrafilterBaireExtension :=
    TopologyByExample.UltrafilterBaireExtension.nontrivial
-- ultrafilter-corkscrew-tree-non-urysohn
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn := inferInstance
-- ultrafilter-corkscrew-tree-non-urysohn: baire = false
public theorem cert55320e42ac3fe86d : ¬(BaireSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.not_baireSpace
-- ultrafilter-corkscrew-tree-non-urysohn: biconnected = true
public theorem cert0b0e56e49f4068b1 : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.biconnectedSpace
-- ultrafilter-corkscrew-tree-non-urysohn: cardinality-at-most-c = true
public theorem certee4052cdf06c2d57 : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.DispersionCardinality.nonUrysohnTree_card
-- Case 1 of ultrafilter-corkscrew-tree-non-urysohn/cardinality-c: ch → cardinality-c = true
public theorem cert5af0b0c3c433fc16 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.DispersionCardinality.nonUrysohnTree_card
-- Case 2 of ultrafilter-corkscrew-tree-non-urysohn/cardinality-c: ~ch → cardinality-c = false
public theorem cert87bcf3f9ceaf3958 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.DispersionCardinality.nonUrysohnTree_card
-- Case 1 of ultrafilter-corkscrew-tree-non-urysohn/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert07526b7a114a4791 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.DispersionCardinality.nonUrysohnTree_card
-- Case 2 of ultrafilter-corkscrew-tree-non-urysohn/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert505e859a401bb369 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.DispersionCardinality.nonUrysohnTree_card
-- ultrafilter-corkscrew-tree-non-urysohn: countable-chain-condition = false
public theorem certa05f933cd9d50c86 : ¬(∀ S : Set (Set TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohn_not_ccc
-- ultrafilter-corkscrew-tree-non-urysohn: countable-tightness = false
public theorem cert69ba6badff042695 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohn_not_countablyTightSpace
-- ultrafilter-corkscrew-tree-non-urysohn: countable = false
public theorem certe581f92f1c748128 : ¬(Countable TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.DispersionCardinality.nonUrysohnTree_not_countable
-- ultrafilter-corkscrew-tree-non-urysohn: countably-metacompact = true
public theorem cert098c5b1e75250c8d : TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.countablyMetacompactSpace
-- ultrafilter-corkscrew-tree-non-urysohn: countably-paracompact = false
public theorem certd04b291e7ea73482 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohn_not_countablyParacompactSpace
-- ultrafilter-corkscrew-tree-non-urysohn: first-countable = false
public theorem cert38d768c6c72a8ce3 : ¬(FirstCountableTopology TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.not_firstCountableTopology
-- ultrafilter-corkscrew-tree-non-urysohn: has-countable-dispersion-set = true
public theorem cert90a0514191b30a95 : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohn_hasCountableDispersionSet
-- ultrafilter-corkscrew-tree-non-urysohn: has-dispersion-point = false
public theorem cert4dd48bf07f5dc92c : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.not_hasDispersionPoint
-- ultrafilter-corkscrew-tree-non-urysohn: homeomorphism-fixed-point-property = true
public theorem cert808b2ca55928370f : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    TopologyByExample.UltrafilterCorkscrewTree.homeomorphismFixedPointProperty
-- ultrafilter-corkscrew-tree-non-urysohn: homogeneous = false
public theorem cert5a441260a2f5476a : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.not_homogeneousSpace
-- ultrafilter-corkscrew-tree-non-urysohn: lindelof = false
public theorem cert62c3fc3565417323 : ¬(LindelofSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.not_lindelofSpace
-- ultrafilter-corkscrew-tree-non-urysohn: metacompact = false
public theorem cert2a423d0e1461664b : ¬(TopologyByExample.MetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohn_not_metacompactSpace
-- ultrafilter-corkscrew-tree-non-urysohn: second-category = false
public theorem certd3d414a29d8768e3 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn)) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohn_not_secondCategory
-- ultrafilter-corkscrew-tree-non-urysohn: semiregular = true
public theorem certc16ce1e1252c3a40 : TopologyByExample.SemiregularSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohn_semiregularSpace
-- ultrafilter-corkscrew-tree-non-urysohn: separable = false
public theorem cert305d9e1d199a8be3 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.not_separableSpace
-- ultrafilter-corkscrew-tree-non-urysohn: sequentially-discrete = false
public theorem cert5e47826ed0cbcb67 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohn_not_sequentiallyDiscreteSpace
-- ultrafilter-corkscrew-tree-non-urysohn: strongly-connected = true
public theorem certeefa5ccea043651c : TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.stronglyConnectedSpace
-- ultrafilter-corkscrew-tree-non-urysohn: subsingleton = false
public theorem certe885ba22118deecc : ¬(Subsingleton TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.not_subsingleton
-- ultrafilter-corkscrew-tree-non-urysohn: t2 = true
public theorem certa99a1837f447ac39 : T2Space TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.t2Space
-- ultrafilter-corkscrew-tree-non-urysohn: urysohn = false
public theorem cert8015f3505c165a3f : ¬(T25Space TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.not_t25Space
-- Result ultrafilter-corkscrew-tree-non-urysohn/cardinality: Cardinality
noncomputable example := @TopologyByExample.DispersionCardinality.nonUrysohnTree_card
assert_standard_axioms TopologyByExample.DispersionCardinality.nonUrysohnTree_card
-- Condition nonempty of ultrafilter-corkscrew-tree-non-urysohn
public theorem cert9563fd1ec1f0874a : Nonempty TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    inferInstance
-- Condition nontrivial of ultrafilter-corkscrew-tree-non-urysohn
public theorem certd45cbf618dce4a5a : Nontrivial TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    inferInstance
-- uncountable-bouquet
noncomputable example : TopologicalSpace TopologyByExample.UncountableBouquet := inferInstance
-- uncountable-bouquet: abelian-fundamental-group = false
public theorem cert17af4c37ef4e546a : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_abelianFundamentalGroupSpace
-- uncountable-bouquet: aspherical = true
public theorem certa574d5a436df041c : TopologyByExample.AsphericalSpace TopologyByExample.UncountableBouquet :=
    TopologyByExample.UncountableBouquet.asphericalSpace
-- uncountable-bouquet: cardinality-c = true
public theorem cert95bc418fe67d1ddf : Cardinal.mk TopologyByExample.UncountableBouquet = Cardinal.continuum :=
    TopologyByExample.TailCleanup2MainClosures.uncountableBouquet_cardinalityContinuum
-- uncountable-bouquet: compact-open-homeo-group = true
public theorem certe95f0b605a2b8e4b : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.UncountableBouquet :=
    TopologyByExample.UncountableBouquet.compactOpenHomeoGroup
-- uncountable-bouquet: countable-chain-condition = false
public theorem cert9883577460e68bc9 : ¬(∀ S : Set (Set TopologyByExample.UncountableBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CWComplexes.uncountableBouquet_not_ccc
-- uncountable-bouquet: cw-complex = true
public theorem cert02763b8857ff4ce3 : TopologyByExample.CWComplexSpace TopologyByExample.UncountableBouquet :=
    TopologyByExample.UncountableBouquet.cwComplexSpace
-- uncountable-bouquet: dim-at-most-one = true
public theorem cert0410962a0840c9d4 : TopologyByExample.DimAtMostOneSpace TopologyByExample.UncountableBouquet :=
    TopologyByExample.UncountableBouquet.dimAtMostOneSpace
-- uncountable-bouquet: euler-characteristic-zero = false
public theorem certec0be881c37d120e : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_eulerCharacteristicZeroSpace
-- uncountable-bouquet: finitely-generated-fundamental-group = false
public theorem cert470e07591cd3b189 : ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_finitelyGeneratedFundamentalGroupSpace
-- uncountable-bouquet: finitely-generated-homology = false
public theorem cert3795c14ce410c91d : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_finitelyGeneratedHomologySpace
-- uncountable-bouquet: finitely-many-orbits = true
public theorem certc1ecb44ca8ae9da7 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.UncountableBouquet :=
    TopologyByExample.UncountableBouquet.finitelyManyOrbitsSpace
-- uncountable-bouquet: fixed-point-property = false
public theorem cert779a006584316d2a : ¬(TopologyByExample.FixedPointProperty TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_fixedPointProperty
-- uncountable-bouquet: frechet-urysohn = true
public theorem certd2085b52217ec863 : FrechetUrysohnSpace TopologyByExample.UncountableBouquet :=
    TopologyByExample.CWComplexes.bouquet_frechet
-- uncountable-bouquet: has-countable-dispersion-set = false
public theorem cert4d5f4b8959332ae5 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.UncountableBouquet) :=
    TopologyByExample.TailCleanupMainClosures.uncountableBouquet_not_hasCountableDispersionSet
-- uncountable-bouquet: homeomorphism-fixed-point-property = true
public theorem certea1633d3430c51d6 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.UncountableBouquet :=
    TopologyByExample.UncountableBouquet.homeomorphismFixedPointProperty
-- uncountable-bouquet: locally-compact = false
public theorem cert03f30769c7c2a486 : ¬(LocallyCompactSpace TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_locallyCompactSpace
-- uncountable-bouquet: path-connected = true
public theorem cert34433a2a9b8eb5a1 : TopologyByExample.PathPreconnectedSpace TopologyByExample.UncountableBouquet :=
    inferInstance
-- uncountable-bouquet: rationally-acyclic = false
public theorem cert0280414952eebf11 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_rationallyAcyclicSpace
-- uncountable-bouquet: separable = false
public theorem cert31ba4aaee325263d : ¬(TopologicalSpace.SeparableSpace TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_separableSpace
-- uncountable-bouquet: torsion-free-fundamental-group = true
public theorem cert5a0eb5fcb0af6d3e : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.UncountableBouquet :=
    TopologyByExample.UncountableBouquet.torsionFreeFundamentalGroupSpace
-- uncountable-bouquet: torsion-free-homology = true
public theorem cert5de84b2678fbd08e : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.UncountableBouquet :=
    TopologyByExample.UncountableBouquet.torsionFreeHomologySpace
-- uncountable-bouquet: trivial-first-homology = false
public theorem cert0217ccc21bd20315 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_trivialFirstHomologySpace
-- Condition nonempty of uncountable-bouquet
public theorem certabfa9e0a8bfb4335 : Nonempty TopologyByExample.UncountableBouquet :=
    inferInstance
-- unit-interval-scott
noncomputable example : TopologicalSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
-- unit-interval-scott: c-space = true
public theorem cert34f46ba179c070c8 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace :=
    inferInstance
-- unit-interval-scott: coherent = true
public theorem cert996accf7d28d7cac : TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace :=
    inferInstance
-- unit-interval-scott: compact-open-basis = false
public theorem certe556bdd74b3ee819 : ¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace) :=
    TopologyByExample.UnitIntervalScottSpace.not_prespectralSpace
-- unit-interval-scott: compact = true
public theorem certc355811c00575e41 : CompactSpace TopologyByExample.UnitIntervalScottSpace :=
    inferInstance
-- unit-interval-scott: completely-normal = true
public theorem certa60e5cb1087b1c8c : CompletelyNormalSpace TopologyByExample.UnitIntervalScottSpace :=
    TopologyByExample.unitIntervalScottSpace_completelyNormalSpace
-- unit-interval-scott: countable = false
public theorem certf8616af3f46f40c5 : ¬(Countable TopologyByExample.UnitIntervalScottSpace) :=
    TopologyByExample.UnitIntervalScottSpace.not_countable
-- unit-interval-scott: d-space = true
public theorem certa2c1135c2c6d42bf : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace :=
    inferInstance
-- unit-interval-scott: has-countable-dispersion-set = false
public theorem cert702cc64107930024 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.UnitIntervalScottSpace) :=
    TopologyByExample.unitIntervalScottSpace_not_hasCountableDispersionSet
-- unit-interval-scott: hyperconnected = true
public theorem cert4a864dbc7b1e8501 : PreirreducibleSpace TopologyByExample.UnitIntervalScottSpace :=
    TopologyByExample.UnitIntervalScottSpace.preirreducibleSpace
-- unit-interval-scott: locally-arc-connected = true
public theorem cert1e3f31815eec1351 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.UnitIntervalScottSpace :=
    TopologyByExample.unitIntervalScottSpace_locallyArcConnectedSpace
-- unit-interval-scott: noetherian = false
public theorem cert6784605e21a909be : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.UnitIntervalScottSpace) :=
    TopologyByExample.UnitIntervalScottSpace.not_noetherianSpace
-- unit-interval-scott: second-countable = true
public theorem cert1b7a0165e348d2f0 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace :=
    inferInstance
-- unit-interval-scott: t-d = false
public theorem cert16110d1b84823f75 : ¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace) :=
    TopologyByExample.UnitIntervalScottSpace.not_tdSpace
-- unit-interval-scott: t0 = true
public theorem cert76d74a64d74a7141 : T0Space TopologyByExample.UnitIntervalScottSpace :=
    inferInstance
-- unit-interval-scott: ultraconnected = true
public theorem cert5a2dcc4590eaa82d : TopologyByExample.UltraconnectedSpace TopologyByExample.UnitIntervalScottSpace :=
    TopologyByExample.UnitIntervalScottSpace.ultraconnectedSpace
-- Condition nonempty of unit-interval-scott
public theorem cert0fe87328260cea98 : Nonempty TopologyByExample.UnitIntervalScottSpace :=
    inferInstance
-- van-mill-boolean-group
noncomputable example : TopologicalSpace TopologyByExample.VanMill.Carrier := inferInstance
-- van-mill-boolean-group: admits-topological-group-structure = true
public theorem cert3064ec22c5ad96b7 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.VanMill.Carrier :=
    inferInstance
-- van-mill-boolean-group: baire = true
public theorem cert581d381dd42afd95 : BaireSpace TopologyByExample.VanMill.Carrier :=
    inferInstance
-- van-mill-boolean-group: compact-open-homeo-group = true
public theorem cert296e5c427a56da16 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.VanMill.Carrier :=
    inferInstance
-- van-mill-boolean-group: has-countable-dispersion-set = false
public theorem certe270a5d5cb242808 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Carrier) :=
    TopologyByExample.VanMill.not_hasCountableDispersionSet
-- van-mill-boolean-group: locally-connected = true
public theorem certa795b9b088ca78ac : LocallyConnectedSpace TopologyByExample.VanMill.Carrier :=
    inferInstance
-- van-mill-boolean-group: punctiform = true
public theorem cert28535e667eb345af : TopologyByExample.PunctiformSpace TopologyByExample.VanMill.Carrier :=
    inferInstance
-- van-mill-boolean-group: second-countable = true
public theorem certfc8afa702cca13df : SecondCountableTopology TopologyByExample.VanMill.Carrier :=
    inferInstance
-- van-mill-boolean-group: uniquely-homogeneous = true
public theorem cert1bf155c6834d61e8 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.VanMill.Carrier :=
    inferInstance
-- van-mill-boolean-group: weakly-infinite-dimensional = false
public theorem cert4d1f1bbb650ccc94 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.VanMill.Carrier) :=
    TopologyByExample.VanMill.not_weaklyInfiniteDimensional
-- Result van-mill-boolean-group/construction: Choosing the subgroup
noncomputable example := @TopologyByExample.VanMill.construction
assert_standard_axioms TopologyByExample.VanMill.construction
-- Result van-mill-boolean-group/extension: Countable-to-one maps after countable deletions
noncomputable example := @TopologyByExample.VanMill.extend
assert_standard_axioms TopologyByExample.VanMill.extend
-- Result van-mill-boolean-group/translations: All homeomorphisms are translations
noncomputable example := @TopologyByExample.VanMill.translations
assert_standard_axioms TopologyByExample.VanMill.translations
-- Result van-mill-boolean-group/cardinality: Continuum many homeomorphisms
noncomputable example := @TopologyByExample.VanMill.cardinality
assert_standard_axioms TopologyByExample.VanMill.cardinality
-- Result van-mill-boolean-group/automorphisms: Triviality of topological automorphisms
noncomputable example := @TopologyByExample.VanMill.automorphism
assert_standard_axioms TopologyByExample.VanMill.automorphism
-- Result van-mill-boolean-group/evaluation: Recovering the group from its homeomorphisms
noncomputable example := @TopologyByExample.VanMill.evaluation_iso
assert_standard_axioms TopologyByExample.VanMill.evaluation_iso
-- Result van-mill-boolean-group/rigidity: Rigidity after any one-point deletion
noncomputable example := @TopologyByExample.VanMill.rigid_compl
assert_standard_axioms TopologyByExample.VanMill.rigid_compl
-- Result van-mill-boolean-group/countable-cover: A countable cover by constant and translation graphs
noncomputable example := @TopologyByExample.VanMill.countable_cover
assert_standard_axioms TopologyByExample.VanMill.countable_cover
-- Result van-mill-boolean-group/self-maps: Constant maps and translations
noncomputable example := @TopologyByExample.VanMill.classified
assert_standard_axioms TopologyByExample.VanMill.classified
-- Condition nonempty of van-mill-boolean-group
public theorem cert6fe22b9725810a0c : Nonempty TopologyByExample.VanMill.Carrier :=
    inferInstance
-- Condition nontrivial of van-mill-boolean-group
public theorem certa0a8d300da25e721 : Nontrivial TopologyByExample.VanMill.Carrier :=
    inferInstance
-- warsaw-circle
noncomputable example : TopologicalSpace TopologyByExample.WarsawCircle := inferInstance
-- warsaw-circle: acyclic = true
public theorem certd0caa2e5ebdd6b6b : TopologyByExample.AcyclicSpace TopologyByExample.WarsawCircle :=
    TopologyByExample.SatW1Warsaw.warsawCircle_acyclicSpace
-- warsaw-circle: arc-connected = true
public theorem cert31f2add320824648 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle :=
    TopologyByExample.WarsawCircle.arcConnectedSpace
-- warsaw-circle: compact = true
public theorem certa5e58a2fd83edc62 : CompactSpace TopologyByExample.WarsawCircle :=
    TopologyByExample.WarsawCircle.instCompactSpace
-- warsaw-circle: completely-metrizable = true
public theorem cert83f67531889f7eb5 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle :=
    TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
-- warsaw-circle: contractible = false
public theorem certe63d4db64d684d2f : ¬(ContractibleSpace TopologyByExample.WarsawCircle) :=
    TopologyByExample.PolishSpaces.warsawCircle_not_contractible
-- warsaw-circle: embeddable-in-euclidean-space = true
public theorem cert61d224ef6187cdd2 : TopologyByExample.EuclideanEmbeddable TopologyByExample.WarsawCircle :=
    TopologyByExample.EuclideanEmbeddable.planar
-- warsaw-circle: embeddable-in-real-line = false
public theorem cert3ba62f01a003a4be : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle) :=
    TopologyByExample.PolishSpaces.warsawCircle_not_embeddableInRealLine
-- warsaw-circle: finitely-many-orbits = true
public theorem cert8abcbf5b784d0f33 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.WarsawCircle :=
    TopologyByExample.HomeoGroups.SineOrbits.warsaw_finitelyManyOrbits
-- warsaw-circle: fixed-point-property = true
public theorem certea9aceea96af796d : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle :=
    TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
-- warsaw-circle: has-countable-dispersion-set = true
public theorem cert833dc2e40dc848cd : TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle :=
    TopologyByExample.PolishSpaces.warsawCircle_hasCountableDispersionSet
-- warsaw-circle: has-cut-point = false
public theorem certb147f11b573bb7ff : ¬(TopologyByExample.HasCutPoint TopologyByExample.WarsawCircle) :=
    TopologyByExample.CutMore.Warsaw.no_cut
-- warsaw-circle: homogeneous = false
public theorem cert262a1bcb77212583 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle) :=
    TopologyByExample.PolishSpaces.warsawCircle_not_homogeneous
-- warsaw-circle: locally-connected = false
public theorem cert38f22b0854ee43cb : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) :=
    TopologyByExample.WarsawCircle.not_locallyConnectedSpace
-- warsaw-circle: rigid = false
public theorem cert9fd5f748af12e182 : ¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle) :=
    TopologyByExample.PolishSpaces.warsawCircle_not_rigid
-- warsaw-circle: simply-connected = true
public theorem certc2b2dd1ee7cc3f74 : SimplyConnectedSpace TopologyByExample.WarsawCircle :=
    TopologyByExample.HomotopyMore.warsaw
-- warsaw-circle: weakly-locally-contractible = false
public theorem certf36fb20ac9b6d825 : ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.WarsawCircle)) :=
    TopologyByExample.SatW1Warsaw.warsawCircle_not_weakLocalContractible
-- Condition nonempty of warsaw-circle
public theorem cert6600fca6d15ac7d4 : Nonempty TopologyByExample.WarsawCircle :=
    inferInstance
-- wilansky-ultrafilter-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space := inferInstance
-- wilansky-ultrafilter-space: cardinality-at-most-2-to-c = true
public theorem cert817a3828656babcf : Cardinal.mk TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.DispersionCardinality.wilansky_le
-- wilansky-ultrafilter-space: cardinality-at-most-c = false
public theorem certb68e1f4a734337bc : ¬(Cardinal.mk TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space ≤ Cardinal.continuum) :=
    TopologyByExample.DispersionCardinality.wilansky_not_le
-- wilansky-ultrafilter-space: coherent = true
public theorem cert1c1030f7474a2e7a : TopologyByExample.CoherentSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_coherent
-- wilansky-ultrafilter-space: compact = false
public theorem cert4553323617c2a109 : ¬(CompactSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.Spaces.WilanskyUltrafilterSpace.not_compact
-- wilansky-ultrafilter-space: countable-tightness = true
public theorem cert7fa3a0b708f555ff : TopologyByExample.CountablyTightSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_countablyTight
-- wilansky-ultrafilter-space: countably-metacompact = true
public theorem certc71f619f6ff3f5b0 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_countablyMetacompact
-- wilansky-ultrafilter-space: countably-paracompact = false
public theorem cert8a7708a2cadd5560 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_not_countablyParacompact
-- wilansky-ultrafilter-space: extremally-disconnected = false
public theorem cert3ee2dab308f56741 : ¬(ExtremallyDisconnected TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_not_extremallyDisconnected
-- wilansky-ultrafilter-space: kc-space = false
public theorem cert6b2bd22a10bdcd05 : ¬(TopologyByExample.KCSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.EmbeddedDoubleLimits.wilansky
-- wilansky-ultrafilter-space: locally-relatively-compact = false
public theorem cert7efd9ed9784a5cbb : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_not_locallyRelativelyCompact
-- wilansky-ultrafilter-space: metacompact = false
public theorem cert3ae44b93e105d8b1 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_not_metacompact
-- wilansky-ultrafilter-space: paracompact = false
public theorem cert089c0657278bddf2 : ¬(ParacompactSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.Spaces.WilanskyUltrafilterSpace.not_paracompactSpace
-- wilansky-ultrafilter-space: pseudocompact = true
public theorem certd74162649b985479 : TopologyByExample.PseudocompactSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_pseudocompact
-- wilansky-ultrafilter-space: scattered = true
public theorem certb2f8afef7a6842bb : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    TopologyByExample.ScatteredGaps.wilansky
-- wilansky-ultrafilter-space: semiregular = false
public theorem cert8bfab67ca6ad4a90 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_not_semiregular
-- wilansky-ultrafilter-space: separable = true
public theorem cert5370d55681ea02ce : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    TopologyByExample.Spaces.WilanskyUltrafilterSpace.separable
-- wilansky-ultrafilter-space: sequentially-discrete = false
public theorem cert37df8bb6c0c1b01e : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_not_sequentiallyDiscrete
-- wilansky-ultrafilter-space: t2 = false
public theorem certf819c0be90cb3325 : ¬(T2Space TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.Spaces.WilanskyUltrafilterSpace.not_t2
-- wilansky-ultrafilter-space: unique-sequential-limits = true
public theorem certc7a9c97640543e80 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    TopologyByExample.Spaces.WilanskyUltrafilterSpace.unique
-- wilansky-ultrafilter-space: weakly-locally-compact = true
public theorem certaeb5b427d4d42c1d : WeaklyLocallyCompactSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_weaklyLocallyCompact
-- wilansky-ultrafilter-space: first-countable = false
public theorem certfd563efe22a9f0aa : ¬(FirstCountableTopology TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.wilansky_character.ge))
-- wilansky-ultrafilter-space: countable-extent = false
public theorem cert3013b345c23f8ae1 : ¬(∀ s : Set TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.wilansky_extent))
-- wilansky-ultrafilter-space: gdelta-points = true
public theorem cert4a19725fdf91c63c : ∀ x : TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space, IsGδ ({x} : Set TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.wilansky_pseudocharacter (TopologyByExample.Cardinals.aleph0_le_pseudocharacter _))
-- wilansky-ultrafilter-space: cardinality-2-to-c = true
public theorem cert4a0aa03532be759f : Cardinal.mk TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.wilansky_size
-- Result wilansky-ultrafilter-space/cardinality: Cardinality
noncomputable example := @TopologyByExample.DispersionCardinality.wilansky_card
assert_standard_axioms TopologyByExample.DispersionCardinality.wilansky_card
-- Condition nonempty of wilansky-ultrafilter-space
public theorem cert8c33847fa2340104 : Nonempty TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    ⟨Sum.inl 0⟩

end TopologyByExample.Generated.ContentCheck.Spaces01
