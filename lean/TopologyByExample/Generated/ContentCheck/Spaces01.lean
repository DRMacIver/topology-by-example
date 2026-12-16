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
public import TopologyByExample.Operators.CocountableRefinement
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
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinNiemytzkiCorkscrew
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.BlockTrees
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
public import TopologyByExample.Spaces.FixedPointPseudocircle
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
public import TopologyByExample.Spaces.ManyLines
public import TopologyByExample.Spaces.MarkerSeparation
public import TopologyByExample.Spaces.McCordSixPointTwoSphere
public import TopologyByExample.Spaces.MillerAttachmentSpaces
public import TopologyByExample.Spaces.MillerCorkscrewAttachments
public import TopologyByExample.Spaces.MillerNyikosBlowUpSpaces
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NaturalsContinuumPower
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower
public import TopologyByExample.Spaces.NoetherianTests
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
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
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
public import TopologyByExample.Spaces.TorontoRows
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
public import TopologyByExample.Theorems.CollectionwisePairs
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
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedDoubleLimits
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FiniteHomotopyExamples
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
public import TopologyByExample.Theorems.PairVectors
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
public import TopologyByExample.Theorems.RigidCountableHomotopy
public import TopologyByExample.Theorems.ScatteredGaps
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationQuotientProduct
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SignSphereHomotopy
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

namespace TopologyByExample.Generated.ContentCheck.Spaces01

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- arens-space
noncomputable example : TopologicalSpace TopologyByExample.ArensSpace := inferInstance
-- arens-space: countable-k-network = true
example : TopologyByExample.CountableKNetwork TopologyByExample.ArensSpace :=
    TopologyByExample.ArensSpace.countableKNetwork
-- arens-space: countable = true
example : Countable TopologyByExample.ArensSpace :=
    inferInstance
-- arens-space: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.ArensSpace) :=
    TopologyByExample.ArensSpace.not_frechetUrysohnSpace
-- arens-space: k-omega-1-space = true
example : TopologyByExample.CompactTests.KOmega false TopologyByExample.ArensSpace :=
    TopologyByExample.CompactTests.arens
-- arens-space: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace :=
    TopologyByExample.ArensSpace.scatteredSpace
-- arens-space: sequential = true
example : SequentialSpace TopologyByExample.ArensSpace :=
    TopologyByExample.ArensSpace.instSequentialSpace
-- arens-space: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ArensSpace) :=
    TopologyByExample.ArensSpace.not_sequentiallyDiscreteSpace
-- arens-space: symmetrizable = true
example : TopologyByExample.Develop.Symmetrizable TopologyByExample.ArensSpace :=
    TopologyByExample.Develop.arens
-- arens-space: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.ArensSpace :=
    TopologyByExample.ArensSpace.instZeroDimensionalSpace
-- arens-space: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.ArensSpace) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.arens_character.ge))
-- Condition nonempty of arens-space
example : Nonempty TopologyByExample.ArensSpace :=
    inferInstance
-- cofinite-left-ray-omega-one
noncomputable example : TopologicalSpace TopologyByExample.CofiniteLeftRayOmegaOne := inferInstance
-- cofinite-left-ray-omega-one: basically-disconnected = false
example : ¬(TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
    TopologyByExample.CofiniteLeftRayOmegaOne.not_basic
-- cofinite-left-ray-omega-one: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- cofinite-left-ray-omega-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CardinalityBoundCoverage.cofiniteLeftRay
-- cofinite-left-ray-omega-one: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- Case 1 of cofinite-left-ray-omega-one/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- Case 2 of cofinite-left-ray-omega-one/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- Case 1 of cofinite-left-ray-omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- Case 2 of cofinite-left-ray-omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.CofiniteLeftRayOmegaOne < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- cofinite-left-ray-omega-one: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.CofiniteLeftRayOmegaOne) :=
    TopologyByExample.CofiniteLeftRayOmegaOne.not_extremallyDisconnected
-- cofinite-left-ray-omega-one: first-countable = true
example : FirstCountableTopology TopologyByExample.CofiniteLeftRayOmegaOne :=
    inferInstance
-- cofinite-left-ray-omega-one: locally-compact = true
example : LocallyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.TailCleanupMainClosures.cofiniteLeftRayOmegaOne_locallyCompactSpace
-- cofinite-left-ray-omega-one: locally-countable = true
example : TopologyByExample.LocallyCountableSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.CofiniteLeftRayOmegaOne.locallyCountable
-- cofinite-left-ray-omega-one: locally-hausdorff = false
example : ¬(TopologyByExample.LocallyHausdorffSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
    TopologyByExample.LocallyHausdorffSpace.left
-- cofinite-left-ray-omega-one: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
    TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
-- cofinite-left-ray-omega-one: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.CofiniteLeftRayOmegaOne.scatteredSpace
-- cofinite-left-ray-omega-one: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteLeftRayOmegaOne) :=
    TopologyByExample.CofiniteLeftRayOmegaOne.not_semiregularSpace
-- cofinite-left-ray-omega-one: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.CofiniteLeftRayOmegaOne.separableSpace
-- cofinite-left-ray-omega-one: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.CofiniteLeftRayOmegaOne.seqCompactSpace
-- cofinite-left-ray-omega-one: t1 = true
example : T1Space TopologyByExample.CofiniteLeftRayOmegaOne :=
    inferInstance
-- cofinite-left-ray-omega-one: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.CofiniteLeftRayOmegaOne.weaklyLocallyCompactSpace
-- cofinite-left-ray-omega-one: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.CofiniteLeftRayOmegaOne :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (TopologyByExample.Cardinals.Standard.hereditaryDensity_cofiniteLeft)
-- Result cofinite-left-ray-omega-one/infinite-ordinals-inseparable: No two infinite ordinals have disjoint neighbourhoods
noncomputable example := @TopologyByExample.CofiniteLeftRayOmegaOne.not_disjoint_nhds
assert_standard_axioms TopologyByExample.CofiniteLeftRayOmegaOne.not_disjoint_nhds
-- Result cofinite-left-ray-omega-one/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
assert_standard_axioms TopologyByExample.OrdinalCardinalities.cofiniteLeftRay
-- Condition nonempty of cofinite-left-ray-omega-one
example : Nonempty TopologyByExample.CofiniteLeftRayOmegaOne :=
    inferInstance
-- compact-clopen-transversal
noncomputable example : TopologicalSpace TopologyByExample.ClopenTransversalSeed.Space := inferInstance
-- compact-clopen-transversal: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenTransversalSeed.Space :=
    inferInstance
-- compact-clopen-transversal: second-countable = true
example : SecondCountableTopology TopologyByExample.ClopenTransversalSeed.Space :=
    inferInstance
-- compact-clopen-transversal: totally-disconnected = true
example : TotallyDisconnectedSpace TopologyByExample.ClopenTransversalSeed.Space :=
    inferInstance
-- compact-clopen-transversal: totally-separated = false
example : ¬(TotallySeparatedSpace TopologyByExample.ClopenTransversalSeed.Space) :=
    TopologyByExample.ClopenTransversalSeed.not_totallySeparatedSpace
-- Result compact-clopen-transversal/compact-transversal: A proper compact Cantor clopen transversal
noncomputable example := @TopologyByExample.ClopenTransversalSeed.exists_compact_cantor_transversal
assert_standard_axioms TopologyByExample.ClopenTransversalSeed.exists_compact_cantor_transversal
-- Condition nonempty of compact-clopen-transversal
example : Nonempty TopologyByExample.ClopenTransversalSeed.Space :=
    inferInstance
-- Condition nontrivial of compact-clopen-transversal
example : Nontrivial TopologyByExample.ClopenTransversalSeed.Space :=
    inferInstance
-- compact-ultrafilter-topology
noncomputable example : TopologicalSpace TopologyByExample.CompactUltrafilterTopology := inferInstance
-- compact-ultrafilter-topology: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.CompactUltrafilterTopology :=
    TopologyByExample.CompactUltrafilterTopology.biconnectedSpace
-- compact-ultrafilter-topology: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.CompactUltrafilterTopology :=
    TopologyByExample.CompactUltrafilterTopology.coherentSpace
-- compact-ultrafilter-topology: compact = true
example : CompactSpace TopologyByExample.CompactUltrafilterTopology :=
    TopologyByExample.CompactUltrafilterTopology.compactSpace
-- compact-ultrafilter-topology: countable = true
example : Countable TopologyByExample.CompactUltrafilterTopology :=
    inferInstance
-- compact-ultrafilter-topology: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.CompactUltrafilterTopology) :=
    TopologyByExample.LiphamSpaces.compactUltrafilter_not_firstCountable
-- compact-ultrafilter-topology: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactUltrafilterTopology) :=
    TopologyByExample.CompactUltrafilterTopology.not_hasDispersionPoint
-- compact-ultrafilter-topology: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CompactUltrafilterTopology) :=
    TopologyByExample.LiphamSpaces.compactUltrafilter_not_homogeneous
-- compact-ultrafilter-topology: kc-space = false
example : ¬(TopologyByExample.KCSpace TopologyByExample.CompactUltrafilterTopology) :=
    TopologyByExample.SinglePointUnique.not_kc
-- compact-ultrafilter-topology: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.CompactUltrafilterTopology) :=
    TopologyByExample.CompactUltrafilterTopology.not_locallyCompactSpace
-- compact-ultrafilter-topology: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.CompactUltrafilterTopology :=
    TopologyByExample.CompactUltrafilterTopology.locallyConnectedSpace
-- compact-ultrafilter-topology: noetherian = false
example : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CompactUltrafilterTopology) :=
    TopologyByExample.NoetherianValues.ultrafilter
-- compact-ultrafilter-topology: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactUltrafilterTopology :=
    TopologyByExample.CompactUltrafilterTopology.totallyPathDisconnectedSpace
-- compact-ultrafilter-topology: unique-sequential-limits = true
example : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CompactUltrafilterTopology :=
    TopologyByExample.SinglePointUnique.ultra
-- compact-ultrafilter-topology: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CompactUltrafilterTopology) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.compactUltra_piCharacter))
-- Condition nonempty of compact-ultrafilter-topology
example : Nonempty TopologyByExample.CompactUltrafilterTopology :=
    inferInstance
-- Condition nontrivial of compact-ultrafilter-topology
example : Nontrivial TopologyByExample.CompactUltrafilterTopology :=
    inferInstance
-- continuum-sequential-fan
noncomputable example : TopologicalSpace TopologyByExample.CoreProductTransfers.ContinuumSequentialFan := inferInstance
-- continuum-sequential-fan: cardinality-c = true
example : Cardinal.mk TopologyByExample.CoreProductTransfers.ContinuumSequentialFan = Cardinal.continuum :=
    TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
-- continuum-sequential-fan: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.CoreProductTransfers.ContinuumSequentialFan) :=
    TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_not_firstCountable
-- continuum-sequential-fan: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.CoreProductTransfers.ContinuumSequentialFan :=
    inferInstance
-- continuum-sequential-fan: paracompact = true
example : ParacompactSpace TopologyByExample.CoreProductTransfers.ContinuumSequentialFan :=
    TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_paracompact
-- continuum-sequential-fan: perfectly-normal = true
example : PerfectlyNormalSpace TopologyByExample.CoreProductTransfers.ContinuumSequentialFan :=
    TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
-- continuum-sequential-fan: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.CoreProductTransfers.ContinuumSequentialFan :=
    TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
-- continuum-sequential-fan: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.CoreProductTransfers.ContinuumSequentialFan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LargeFans.seq_cellularity))
-- continuum-sequential-fan: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.LargeFans.seq_extent))
-- continuum-sequential-fan: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CoreProductTransfers.ContinuumSequentialFan) :=
    mt TopologyByExample.Cardinals.weight_le_continuum_iff.mpr (not_le_of_gt (TopologyByExample.Cardinals.Standard.continuum_lt_dominatingReal.trans_le (TopologyByExample.Cardinals.Standard.LargeFans.seq_character.ge.trans (TopologyByExample.Cardinals.character_le_weight _))))
-- continuum-sequential-fan: countable-pi-character = true
example : TopologyByExample.CountablePiCharacter TopologyByExample.CoreProductTransfers.ContinuumSequentialFan :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.LargeFans.seq_piCharacter (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- Condition nonempty of continuum-sequential-fan
example : Nonempty TopologyByExample.CoreProductTransfers.ContinuumSequentialFan :=
    inferInstance
-- corkscrew-dispersion-tree-non-urysohn
noncomputable example : TopologicalSpace TopologyByExample.S1ClusterCT2NonUrysohnCM := inferInstance
-- corkscrew-dispersion-tree-non-urysohn: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.S1ClusterCT2NonUrysohnCM ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.DispersionCardinality.dispersionTree_card
-- Case 1 of corkscrew-dispersion-tree-non-urysohn/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.S1ClusterCT2NonUrysohnCM = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.DispersionCardinality.dispersionTree_card
-- Case 2 of corkscrew-dispersion-tree-non-urysohn/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.S1ClusterCT2NonUrysohnCM = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.DispersionCardinality.dispersionTree_card
-- Case 1 of corkscrew-dispersion-tree-non-urysohn/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.S1ClusterCT2NonUrysohnCM < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.DispersionCardinality.dispersionTree_card
-- Case 2 of corkscrew-dispersion-tree-non-urysohn/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.S1ClusterCT2NonUrysohnCM < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.DispersionCardinality.dispersionTree_card
-- corkscrew-dispersion-tree-non-urysohn: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.S1ClusterCT2NonUrysohnCM), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster6MainClosures.cdtNonUrysohn_not_ccc
-- corkscrew-dispersion-tree-non-urysohn: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.S1ClusterCT2NonUrysohnCM) :=
    TopologyByExample.MediumCluster6MainClosures.cdtNonUrysohn_not_countablyTightSpace
-- corkscrew-dispersion-tree-non-urysohn: countable = false
example : ¬(Countable TopologyByExample.S1ClusterCT2NonUrysohnCM) :=
    TopologyByExample.DispersionCardinality.dispersionTree_not_countable
-- corkscrew-dispersion-tree-non-urysohn: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.S1ClusterCT2NonUrysohnCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnCM.countablyMetacompactSpace
-- corkscrew-dispersion-tree-non-urysohn: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.S1ClusterCT2NonUrysohnCM) :=
    TopologyByExample.MediumCluster6MainClosures.cdtNonUrysohn_not_countablyParacompactSpace
-- corkscrew-dispersion-tree-non-urysohn: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.S1ClusterCT2NonUrysohnCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnCM.hasDispersionPoint
-- corkscrew-dispersion-tree-non-urysohn: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.S1ClusterCT2NonUrysohnCM) :=
    TopologyByExample.MediumCluster6MainClosures.cdtNonUrysohn_not_metacompactSpace
-- corkscrew-dispersion-tree-non-urysohn: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.S1ClusterCT2NonUrysohnCM)) :=
    TopologyByExample.MediumCluster6MainClosures.cdtNonUrysohn_not_secondCategory
-- corkscrew-dispersion-tree-non-urysohn: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.S1ClusterCT2NonUrysohnCM :=
    TopologyByExample.MediumCluster6MainClosures.cdtNonUrysohn_semiregularSpace
-- corkscrew-dispersion-tree-non-urysohn: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.S1ClusterCT2NonUrysohnCM) :=
    TopologyByExample.MediumCluster6MainClosures.cdtNonUrysohn_not_sequentiallyDiscreteSpace
-- corkscrew-dispersion-tree-non-urysohn: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.S1ClusterCT2NonUrysohnCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnCM.stronglyConnectedSpace
-- corkscrew-dispersion-tree-non-urysohn: subsingleton = false
example : ¬(Subsingleton TopologyByExample.S1ClusterCT2NonUrysohnCM) :=
    TopologyByExample.S1ClusterCT2NonUrysohnCM.not_subsingleton
-- corkscrew-dispersion-tree-non-urysohn: t2 = true
example : T2Space TopologyByExample.S1ClusterCT2NonUrysohnCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnCM.t2Space
-- corkscrew-dispersion-tree-non-urysohn: urysohn = false
example : ¬(T25Space TopologyByExample.S1ClusterCT2NonUrysohnCM) :=
    TopologyByExample.S1ClusterCT2NonUrysohnCM.not_t25Space
-- Result corkscrew-dispersion-tree-non-urysohn/cardinality: Cardinality
noncomputable example := @TopologyByExample.DispersionCardinality.dispersionTree_card
assert_standard_axioms TopologyByExample.DispersionCardinality.dispersionTree_card
-- Condition nonempty of corkscrew-dispersion-tree-non-urysohn
example : Nonempty TopologyByExample.S1ClusterCT2NonUrysohnCM :=
    inferInstance
-- Condition nontrivial of corkscrew-dispersion-tree-non-urysohn
example : Nontrivial TopologyByExample.S1ClusterCT2NonUrysohnCM :=
    TopologyByExample.S1ClusterCT2NonUrysohnCM.nontrivial
-- countable-sum-antipodal-sign-triples
noncomputable example : TopologicalSpace (ℕ × TopologyByExample.SignTriples.Space) := inferInstance
-- deleted-bernstein-niemytzki-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted := inferInstance
-- deleted-bernstein-niemytzki-corkscrew: completely-regular = false
example : ¬(CompletelyRegularSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted) :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted.not_completelyRegularSpace
-- deleted-bernstein-niemytzki-corkscrew: connected = true
example : PreconnectedSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted.preconnectedSpace
-- deleted-bernstein-niemytzki-corkscrew: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted.countablyMetacompactSpace
-- deleted-bernstein-niemytzki-corkscrew: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted) :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.deleted_not_countablyParacompactSpace
-- deleted-bernstein-niemytzki-corkscrew: first-countable = true
example : FirstCountableTopology TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.deleted_firstCountableTopology
-- deleted-bernstein-niemytzki-corkscrew: functionally-hausdorff = true
example : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted.functionallyHausdorffSpace
-- deleted-bernstein-niemytzki-corkscrew: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted) :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.deleted_not_hasCountableDispersionSet
-- deleted-bernstein-niemytzki-corkscrew: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted.locallyPathConnectedSpace
-- deleted-bernstein-niemytzki-corkscrew: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted) :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.deleted_not_pseudocompactSpace
-- deleted-bernstein-niemytzki-corkscrew: regular = true
example : RegularSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    inferInstance
-- deleted-bernstein-niemytzki-corkscrew: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted) :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.deleted_secondCategory
-- deleted-bernstein-niemytzki-corkscrew: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    TopologyByExample.MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.deleted_separableSpace
-- deleted-bernstein-niemytzki-corkscrew: t2 = true
example : T2Space TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    inferInstance
-- Condition nonempty of deleted-bernstein-niemytzki-corkscrew
example : Nonempty TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    inferInstance
-- Condition nontrivial of deleted-bernstein-niemytzki-corkscrew
example : Nontrivial TopologyByExample.BernsteinNiemytzkiCorkscrew.Deleted :=
    inferInstance
-- dieudonne-plank
noncomputable example : TopologicalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})) := inferInstance
-- dieudonne-plank: completely-normal = false
example : ¬(CompletelyNormalSpace (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    TopologyByExample.DieudonnePlank.not_completelyNormalSpace
-- dieudonne-plank: countable-chain-condition = false
example : ¬(∀ S : Set (Set (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cellularity_dieudonne))
-- dieudonne-plank: gdelta-points = false
example : ¬(∀ x : (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})), IsGδ ({x} : Set (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0})))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.pseudocharacter_dieudonne)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- dieudonne-plank: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.Fortissimo ℝ × Set.Iio (Ordinal.omega0 + 1 : Ordinal.{0}))) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_dieudonne.ge))
-- Result dieudonne-plank/deleted-plank-not-normal: The plank without its corner is an open subspace that is not normal
noncomputable example := @TopologyByExample.DieudonnePlank.isOpen_deleted_and_not_normalSpace
assert_standard_axioms TopologyByExample.DieudonnePlank.isOpen_deleted_and_not_normalSpace
-- dispersion-point-double
noncomputable example : TopologicalSpace TopologyByExample.DispersionDouble.Space := inferInstance
-- dispersion-point-double: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DispersionDouble.Space) :=
    TopologyByExample.DispersionDouble.not_compactOpenHomeoGroup
-- dispersion-point-double: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DispersionDouble.Space :=
    inferInstance
-- dispersion-point-double: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace TopologyByExample.DispersionDouble.Space :=
    TopologyByExample.PolishSpaces.dispersionDouble_dimAtMostOne
-- dispersion-point-double: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DispersionDouble.Space) :=
    TopologyByExample.PolishSpaces.dispersionDouble_not_embeddableInRealLine
-- dispersion-point-double: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.DispersionDouble.Space :=
    TopologyByExample.DispersionDouble.fixedPointProperty
-- dispersion-point-double: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionDouble.Space :=
    inferInstance
-- dispersion-point-double: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DispersionDouble.Space) :=
    TopologyByExample.PolishSpaces.dispersionDouble_not_homogeneous
-- dispersion-point-double: nowhere-locally-compact = true
example : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DispersionDouble.Space :=
    TopologyByExample.PolishSpaces.dispersionDouble_nowhereLocallyCompact
-- dispersion-point-double: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.DispersionDouble.Space) :=
    TopologyByExample.PolishSpaces.dispersionDouble_not_rigid
-- dispersion-point-double: second-countable = true
example : SecondCountableTopology TopologyByExample.DispersionDouble.Space :=
    inferInstance
-- dispersion-point-double: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.DispersionDouble.Space) :=
    TopologyByExample.DispersionDouble.not_sigmaCompactSpace
-- Result dispersion-point-double/two-closed-copies: Two closed copies meeting at two points
noncomputable example := @TopologyByExample.DispersionDouble.closed_copy_description
assert_standard_axioms TopologyByExample.DispersionDouble.closed_copy_description
-- Result dispersion-point-double/nonliftable-circle-map: A circle map without a continuous real lift
noncomputable example := @TopologyByExample.DispersionDouble.circleMap_continuous_no_lift
assert_standard_axioms TopologyByExample.DispersionDouble.circleMap_continuous_no_lift
-- Condition nonempty of dispersion-point-double
example : Nonempty TopologyByExample.DispersionDouble.Space :=
    inferInstance
-- double-solomon-repeated-isolated-levels
noncomputable example : TopologicalSpace TopologyByExample.SolomonVariantDouble.Space := inferInstance
-- double-solomon-repeated-isolated-levels: cardinality-c = true
example : Cardinal.mk TopologyByExample.SolomonVariantDouble.Space = Cardinal.continuum :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantDoubleClosures.mk_eq_continuum
-- double-solomon-repeated-isolated-levels: completely-regular = true
example : CompletelyRegularSpace TopologyByExample.SolomonVariantDouble.Space :=
    inferInstance
-- double-solomon-repeated-isolated-levels: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.SolomonVariantDouble.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantDoubleClosures.not_ccc
-- double-solomon-repeated-isolated-levels: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonVariantDouble.Space :=
    TopologyByExample.SolomonVariantDouble.countablyMetacompactSpace
-- double-solomon-repeated-isolated-levels: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SolomonVariantDouble.Space) :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantDoubleClosures.not_countablyParacompactSpace
-- double-solomon-repeated-isolated-levels: first-countable = true
example : FirstCountableTopology TopologyByExample.SolomonVariantDouble.Space :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantDoubleClosures.firstCountableTopology
-- double-solomon-repeated-isolated-levels: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.SolomonVariantDouble.Space) :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantDoubleClosures.not_metacompactSpace
-- double-solomon-repeated-isolated-levels: normal = false
example : ¬(NormalSpace TopologyByExample.SolomonVariantDouble.Space) :=
    TopologyByExample.SolomonVariantDouble.not_normalSpace
-- double-solomon-repeated-isolated-levels: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SolomonVariantDouble.Space) :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantDoubleClosures.not_pseudocompactSpace
-- double-solomon-repeated-isolated-levels: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.SolomonVariantDouble.Space :=
    TopologyByExample.SolomonVariantDouble.scatteredSpace
-- double-solomon-repeated-isolated-levels: t2 = true
example : T2Space TopologyByExample.SolomonVariantDouble.Space :=
    inferInstance
-- double-solomon-repeated-isolated-levels: totally-separated = false
example : ¬(TotallySeparatedSpace TopologyByExample.SolomonVariantDouble.Space) :=
    TopologyByExample.SolomonVariantDouble.not_totallySeparatedSpace
-- Condition nonempty of double-solomon-repeated-isolated-levels
example : Nonempty TopologyByExample.SolomonVariantDouble.Space :=
    inferInstance
-- Condition nontrivial of double-solomon-repeated-isolated-levels
example : Nontrivial TopologyByExample.SolomonVariantDouble.Space :=
    inferInstance
-- finite-support-extension-real-line
noncomputable example : TopologicalSpace (TopologyByExample.FiniteSupportExtension ℝ) := inferInstance
-- finite-support-extension-real-line: anticompact = false
example : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.FiniteSupportExtension ℝ)) :=
    TopologyByExample.FiniteSupportExtension.not_anticompact_real
-- finite-support-extension-real-line: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace (TopologyByExample.FiniteSupportExtension ℝ)) :=
    TopologyByExample.FiniteSupportExtension.not_injectivelyPathConnected
-- finite-support-extension-real-line: cardinality-c = true
example : Cardinal.mk (TopologyByExample.FiniteSupportExtension ℝ) = Cardinal.continuum :=
    TopologyByExample.FiniteSupportExtension.mk_eq.trans Cardinal.mk_real
-- finite-support-extension-real-line: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.FiniteSupportExtension ℝ)) :=
    TopologyByExample.FiniteSupportExtension.not_cdh_real
-- finite-support-extension-real-line: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint (TopologyByExample.FiniteSupportExtension ℝ) :=
    inferInstance
-- finite-support-extension-real-line: simply-connected = false
example : ¬(SimplyConnectedSpace (TopologyByExample.FiniteSupportExtension ℝ)) :=
    TopologyByExample.FiniteSupportExtension.not_simplyConnected_real
-- finite-support-extension-real-line: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace (TopologyByExample.FiniteSupportExtension ℝ) :=
    inferInstance
-- Condition nonempty of finite-support-extension-real-line
example : Nonempty (TopologyByExample.FiniteSupportExtension ℝ) :=
    inferInstance
-- Condition nontrivial of finite-support-extension-real-line
example : Nontrivial (TopologyByExample.FiniteSupportExtension ℝ) :=
    inferInstance
-- gruenhage-nyikos-zd
noncomputable example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) := inferInstance
-- gruenhage-nyikos-zd: cardinality-at-most-c = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) ≤ Cardinal.continuum :=
    TopologyByExample.GruenhageNyikosZd.cardinalityAtMostContinuum
-- gruenhage-nyikos-zd: cardinality-c = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Cardinal.mk (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.gruenhageNyikosZd_cardinalityContinuum required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch
-- gruenhage-nyikos-zd: compact = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompactSpace (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosZd.instCompactSpace
-- gruenhage-nyikos-zd: completely-normal = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : CompletelyNormalSpace (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosZd.instCompletelyNormalSpace
-- gruenhage-nyikos-zd: first-countable = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : FirstCountableTopology (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosZd.instFirstCountableTopology
-- gruenhage-nyikos-zd: hereditarily-paracompact = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.GruenhageNyikosZd.not_hereditarilyParacompactSpace
-- gruenhage-nyikos-zd: hereditarily-separable = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.GruenhageNyikosZd.not_hereditarilySeparableSpace
-- gruenhage-nyikos-zd: scattered = false
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch)) :=
    TopologyByExample.GruenhageNyikosZd.not_scatteredSpace
-- gruenhage-nyikos-zd: separable = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : TopologicalSpace.SeparableSpace (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosZd.instSeparableSpace
-- gruenhage-nyikos-zd: t2 = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : T2Space (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosZd.instT2Space
-- gruenhage-nyikos-zd: zero-dimensional = true
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : ZeroDimensionalSpace (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosZd.instZeroDimensionalSpace
-- Condition nonempty of gruenhage-nyikos-zd
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nonempty (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosZd.nonempty
-- Condition nontrivial of gruenhage-nyikos-zd
example (required_pos_martins_2d_axiom_2d_sigma_2d_centred : TopologyByExample.SetTheory.MartinsAxiomSigmaCentredFull) (required_neg_ch : ¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) : Nontrivial (TopologyByExample.GruenhageNyikosZd.Space required_pos_martins_2d_axiom_2d_sigma_2d_centred required_neg_ch) :=
    TopologyByExample.GruenhageNyikosZd.nontrivial
-- hilbert-cube-with-tail
noncomputable example : TopologicalSpace TopologyByExample.HilbertCubeWithTail := inferInstance
-- hilbert-cube-with-tail: compact = true
example : CompactSpace TopologyByExample.HilbertCubeWithTail :=
    TopologyByExample.HilbertCubeWithTail.compactSpace
-- hilbert-cube-with-tail: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HilbertCubeWithTail :=
    TopologyByExample.HilbertCubeWithTail.isCompletelyMetrizableSpace
-- hilbert-cube-with-tail: contractible = true
example : ContractibleSpace TopologyByExample.HilbertCubeWithTail :=
    TopologyByExample.HilbertCubeWithTail.contractibleSpace
-- hilbert-cube-with-tail: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HilbertCubeWithTail) :=
    TopologyByExample.HilbertCubeWithTail.not_countableDenseHomogeneousSpace
-- hilbert-cube-with-tail: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HilbertCubeWithTail) :=
    TopologyByExample.HilbertCubeWithTail.not_embeddableInRealLine
-- hilbert-cube-with-tail: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.HilbertCubeWithTail :=
    TopologyByExample.HilbertCubeWithTail.fixedPointProperty
-- hilbert-cube-with-tail: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HilbertCubeWithTail) :=
    TopologyByExample.HilbertCubeWithTail.not_hasCountableDispersionSet
-- hilbert-cube-with-tail: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HilbertCubeWithTail) :=
    TopologyByExample.HilbertCubeWithTail.not_homogeneousSpace
-- hilbert-cube-with-tail: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.HilbertCubeWithTail :=
    TopologyByExample.HilbertCubeWithTail.locallyConnectedSpace
-- hilbert-cube-with-tail: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.HilbertCubeWithTail) :=
    TopologyByExample.HilbertCubeWithTail.not_rigidSpace
-- hilbert-cube-with-tail: second-countable = true
example : SecondCountableTopology TopologyByExample.HilbertCubeWithTail :=
    TopologyByExample.HilbertCubeWithTail.secondCountableTopology
-- hilbert-cube-with-tail: t2 = true
example : T2Space TopologyByExample.HilbertCubeWithTail :=
    TopologyByExample.HilbertCubeWithTail.t2Space
-- hilbert-cube-with-tail: weakly-infinite-dimensional = false
example : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.HilbertCubeWithTail) :=
    TopologyByExample.HilbertCubeWithTail.not_weaklyInfiniteDimensionalSpace
-- Condition nonempty of hilbert-cube-with-tail
example : Nonempty TopologyByExample.HilbertCubeWithTail :=
    (let _ := TopologyByExample.HilbertCubeWithTail.nontrivial; inferInstance)
-- Condition nontrivial of hilbert-cube-with-tail
example : Nontrivial TopologyByExample.HilbertCubeWithTail :=
    TopologyByExample.HilbertCubeWithTail.nontrivial
-- indiscrete-pair-closed-extension
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) := inferInstance
-- indiscrete-pair-closed-extension: biconnected = true
example : TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) :=
    TopologyByExample.DispersionExamples.closedExtensionPair_biconnected
-- indiscrete-pair-closed-extension: countable = true
example : Countable (TopologyByExample.ClosedExtension (WithTopology Bool ⊤)) :=
    TopologyByExample.CardinalitySpaceCoverage.closedExtensionPair_countable
-- indiscrete-pair-closed-extension: has-closed-point = false
example : ¬(TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (WithTopology Bool ⊤))) :=
    TopologyByExample.ClosedExtension.pair_noClosedPoint
-- knaster-kuratowski-fan
noncomputable example : TopologicalSpace TopologyByExample.KnasterKuratowskiFan := inferInstance
-- knaster-kuratowski-fan: baire = true
example : BaireSpace TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.KnasterKuratowskiFan.baireSpace
-- knaster-kuratowski-fan: completely-metrizable = false
example : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterKuratowskiFan) :=
    TopologyByExample.KnasterKuratowskiFan.not_isCompletelyMetrizableSpace
-- knaster-kuratowski-fan: connected = true
example : PreconnectedSpace TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.KnasterKuratowskiFan.preconnectedSpace
-- knaster-kuratowski-fan: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.KnasterDowkerBouquet.fan_dimension
-- knaster-kuratowski-fan: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.EuclideanEmbeddable.planar
-- knaster-kuratowski-fan: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.KnasterKuratowskiFan.fixedPointProperty
-- knaster-kuratowski-fan: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.DispersionExamples.knasterKuratowski_hasDispersionPoint
-- knaster-kuratowski-fan: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
    TopologyByExample.KnasterKuratowskiFan.not_locallyConnectedSpace
-- knaster-kuratowski-fan: menger = false
example : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.KnasterKuratowskiFan) :=
    TopologyByExample.MengerMore.fan
-- knaster-kuratowski-fan: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.KnasterKuratowskiFan :=
    inferInstance
-- knaster-kuratowski-fan: second-countable = true
example : SecondCountableTopology TopologyByExample.KnasterKuratowskiFan :=
    inferInstance
-- knaster-kuratowski-fan: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.KnasterKuratowskiFan) :=
    TopologyByExample.KnasterKuratowskiFan.not_sigmaCompactSpace
-- knaster-kuratowski-fan: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterKuratowskiFan :=
    TopologyByExample.KnasterKuratowskiFan.totallyPathDisconnectedSpace
-- Result knaster-kuratowski-fan/endpoints: The endpoints of the deleted intervals
noncomputable example := @TopologyByExample.KnasterKuratowski.cantorSet_endpoints_structure
assert_standard_axioms TopologyByExample.KnasterKuratowski.cantorSet_endpoints_structure
-- Result knaster-kuratowski-fan/dispersion-point: The apex is a dispersion point
noncomputable example := @TopologyByExample.KnasterKuratowskiFan.totallyDisconnectedSpace_compl_apex
assert_standard_axioms TopologyByExample.KnasterKuratowskiFan.totallyDisconnectedSpace_compl_apex
-- Condition nonempty of knaster-kuratowski-fan
example : Nonempty TopologyByExample.KnasterKuratowskiFan :=
    inferInstance
-- large-rigid-tree-2-to-c
noncomputable example : TopologicalSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) := inferInstance
-- large-rigid-tree-2-to-c: anticompact = true
example : TopologyByExample.AnticompactSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) :=
    inferInstance
-- large-rigid-tree-2-to-c: cardinality-2-to-c = true
example : Cardinal.mk (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) = 2 ^ Cardinal.continuum :=
    TopologyByExample.LargeRigidTree.realPowerset_cardinality
-- large-rigid-tree-2-to-c: cardinality-at-most-2-to-c = true
example : Cardinal.mk (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.LargeRigidTree.realPowerset_cardinality.le
-- large-rigid-tree-2-to-c: countable-chain-condition = false
example : ¬(∀ S : Set (Set (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.LargeRigidTree.not_ccc ((ℝ × Set ℝ))
-- large-rigid-tree-2-to-c: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ))) :=
    TopologyByExample.LargeRigidTree.not_countablyTight ((ℝ × Set ℝ))
-- large-rigid-tree-2-to-c: extremally-disconnected = true
example : ExtremallyDisconnected (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) :=
    inferInstance
-- large-rigid-tree-2-to-c: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) :=
    inferInstance
-- large-rigid-tree-2-to-c: lindelof = false
example : ¬(LindelofSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ))) :=
    TopologyByExample.LargeRigidTree.not_lindelof ((ℝ × Set ℝ))
-- large-rigid-tree-2-to-c: perfectly-normal = true
example : PerfectlyNormalSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) :=
    inferInstance
-- large-rigid-tree-2-to-c: radial = false
example : ¬(TopologyByExample.RadialSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ))) :=
    TopologyByExample.LargeRigidTree.not_radial ((ℝ × Set ℝ))
-- large-rigid-tree-2-to-c: rigid = true
example : TopologyByExample.RigidSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) :=
    inferInstance
-- large-rigid-tree-2-to-c: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)))) :=
    fun h => h (TopologyByExample.LargeRigidTree.meagre (ℝ × Set ℝ))
-- large-rigid-tree-2-to-c: submetrizable = true
example : TopologyByExample.SubmetrizableSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) :=
    inferInstance
-- large-rigid-tree-2-to-c: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ))) :=
    TopologyByExample.LargeRigidTree.realPowerset_not_weightAtMostContinuum
-- large-rigid-tree-2-to-c: zero-dimensional = true
example : ZeroDimensionalSpace (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) :=
    inferInstance
-- Condition nonempty of large-rigid-tree-2-to-c
example : Nonempty (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ)) :=
    inferInstance
-- lex-finitely-supported-integer-functions
noncomputable example : TopologicalSpace TopologyByExample.IntegerGroup.Space := inferInstance
-- lex-finitely-supported-integer-functions: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.IntegerGroup.Space :=
    inferInstance
-- lex-finitely-supported-integer-functions: lindelof = true
example : LindelofSpace TopologyByExample.IntegerGroup.Space :=
    inferInstance
-- lex-finitely-supported-integer-functions: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.IntegerGroup.Space, @OrderTopology TopologyByExample.IntegerGroup.Space _ o.toPreorder :=
    TopologyByExample.IntegerGroup.linearlyOrderable
-- lex-finitely-supported-integer-functions: p-space = true
example : TopologyByExample.PSpace TopologyByExample.IntegerGroup.Space :=
    inferInstance
-- lex-finitely-supported-integer-functions: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.IntegerGroup.Space)) :=
    fun h => h TopologyByExample.IntegerGroup.isMeagre_univ
-- Condition nonempty of lex-finitely-supported-integer-functions
example : Nonempty TopologyByExample.IntegerGroup.Space :=
    inferInstance
-- Condition nontrivial of lex-finitely-supported-integer-functions
example : Nontrivial TopologyByExample.IntegerGroup.Space :=
    inferInstance
-- long-lexicographic-ray
noncomputable example : TopologicalSpace TopologyByExample.LongLexicographicRay := inferInstance
-- long-lexicographic-ray: cardinality-c = true
example : Cardinal.mk TopologyByExample.LongLexicographicRay = Cardinal.continuum :=
    TopologyByExample.MainClosures.longLexicographicRay_cardinal_eq
-- long-lexicographic-ray: compact = false
example : ¬(CompactSpace TopologyByExample.LongLexicographicRay) :=
    TopologyByExample.LongLexicographicRayProfile.not_compactSpace
-- long-lexicographic-ray: connected = true
example : PreconnectedSpace TopologyByExample.LongLexicographicRay :=
    TopologyByExample.LongLexicographicRayProfile.preconnectedSpace
-- long-lexicographic-ray: first-countable = true
example : FirstCountableTopology TopologyByExample.LongLexicographicRay :=
    TopologyByExample.MainClosures.longLexicographicRay_firstCountableTopology
-- long-lexicographic-ray: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LongLexicographicRay) :=
    TopologyByExample.MainClosures.longLexicographicRay_not_hasCountableDispersionSet
-- long-lexicographic-ray: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.LongLexicographicRay, @OrderTopology TopologyByExample.LongLexicographicRay _ o.toPreorder :=
    TopologyByExample.LongLexicographicRayProfile.linearlyOrderable
-- long-lexicographic-ray: omega-bounded = true
example : ∀ s : Set TopologyByExample.LongLexicographicRay, s.Countable → IsCompact (closure s) :=
    TopologyByExample.LongLexicographicRayProfile.omegaBounded
-- long-lexicographic-ray: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.LongLexicographicRay) :=
    TopologyByExample.LongLexicographicRayProfile.not_perfectlyNormalSpace
-- long-lexicographic-ray: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLexicographicRay :=
    TopologyByExample.LongLexicographicRayProfile.totallyPathDisconnectedSpace
-- long-lexicographic-ray: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.LongLexicographicRay :=
    TopologyByExample.LongLexicographicRayProfile.weaklyLocallyCompactSpace
-- long-lexicographic-ray: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.LongLexicographicRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cellularity_longLex))
-- Condition nonempty of long-lexicographic-ray
example : Nonempty TopologyByExample.LongLexicographicRay :=
    TopologyByExample.LongLexicographicRayProfile.nonempty
-- Condition nontrivial of long-lexicographic-ray
example : Nontrivial TopologyByExample.LongLexicographicRay :=
    TopologyByExample.LongLexicographicRayProfile.nontrivial
-- long-rational-ray
noncomputable example : TopologicalSpace TopologyByExample.LongRationalRay := inferInstance
-- long-rational-ray: first-countable = true
example : FirstCountableTopology TopologyByExample.LongRationalRay :=
    TopologyByExample.LongRationalRay.instFirstCountableTopology
-- long-rational-ray: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.LongRationalRay :=
    TopologyByExample.LongRationalRay.instHomogeneousSpace
-- long-rational-ray: linearly-orderable = true
example : ∃ o : LinearOrder TopologyByExample.LongRationalRay, @OrderTopology TopologyByExample.LongRationalRay _ o.toPreorder :=
    TopologyByExample.LongRationalRay.exists_linearOrder_orderTopology
-- long-rational-ray: locally-countable = true
example : TopologyByExample.LocallyCountableSpace TopologyByExample.LongRationalRay :=
    TopologyByExample.LongRationalRay.instLocallyCountableSpace
-- long-rational-ray: sigma-locally-finite-network = false
example : ¬(TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.LongRationalRay) :=
    TopologyByExample.LongRationalRay.not_sigmaLocallyFiniteNetwork
-- long-rational-ray: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.LongRationalRay = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_longRationalRay
-- long-rational-ray: countable-extent = true
example : ∀ s : Set TopologyByExample.LongRationalRay, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.Cardinals.extent_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.extent_longRationalRay)
-- Condition nonempty of long-rational-ray
example : Nonempty TopologyByExample.LongRationalRay :=
    inferInstance
-- Condition nontrivial of long-rational-ray
example : Nontrivial TopologyByExample.LongRationalRay :=
    inferInstance
-- many-lines
noncomputable example : TopologicalSpace TopologyByExample.ManyLines.Space := inferInstance
-- many-lines: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.ManyLines.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.ManyLines.large
-- many-lines: density-at-most-c = false
example : ¬(TopologyByExample.Cardinals.density TopologyByExample.ManyLines.Space ≤ Cardinal.continuum) :=
    TopologyByExample.ManyLines.large_density
-- many-lines: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ManyLines.Space) :=
    TopologyByExample.ManyLines.infinite_orbits
-- many-lines: locally-one-euclidean = true
example : TopologyByExample.LocalModels.Charts TopologyByExample.ManyLines.Space ℝ :=
    TopologyByExample.ManyLines.line
-- Result many-lines/dense: A lower bound on the size of dense sets
noncomputable example := @TopologyByExample.ManyLines.dense_card
assert_standard_axioms TopologyByExample.ManyLines.dense_card
-- Result many-lines/origins: Points inseparable from an origin
noncomputable example := @TopologyByExample.ManyLines.contacts_origin
assert_standard_axioms TopologyByExample.ManyLines.contacts_origin
-- Condition nonempty of many-lines
example : Nonempty TopologyByExample.ManyLines.Space :=
    TopologyByExample.ManyLines.nontrivial.to_nonempty
-- Condition nontrivial of many-lines
example : Nontrivial TopologyByExample.ManyLines.Space :=
    TopologyByExample.ManyLines.nontrivial
-- mccord-six-point-two-sphere
noncomputable example : TopologicalSpace TopologyByExample.McCordSixPointTwoSphere.Space := inferInstance
-- mccord-six-point-two-sphere: acyclic = false
example : ¬(TopologyByExample.AcyclicSpace TopologyByExample.McCordSixPointTwoSphere.Space) :=
    TopologyByExample.McCordSixPointTwoSphere.not_acyclicSpace
-- mccord-six-point-two-sphere: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.McCordSixPointTwoSphere.Space) :=
    TopologyByExample.McCordSixPointTwoSphere.not_asphericalSpace
-- mccord-six-point-two-sphere: cardinality-less-than-c = true
example : Cardinal.mk TopologyByExample.McCordSixPointTwoSphere.Space < Cardinal.continuum :=
    TopologyByExample.McCordSixPointTwoSphere.cardinality_lt_continuum
-- mccord-six-point-two-sphere: finitely-generated-homology = true
example : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.McCordSixPointTwoSphere.Space :=
    TopologyByExample.McCordSixPointTwoSphere.finitelyGeneratedHomologySpace
-- mccord-six-point-two-sphere: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.McCordSixPointTwoSphere.Space :=
    TopologyByExample.McCordSixPointTwoSphere.hasIsolatedPoint
-- mccord-six-point-two-sphere: k2-space = true
example : CompactlyGeneratedSpace TopologyByExample.McCordSixPointTwoSphere.Space :=
    TopologyByExample.McCordSixPointTwoSphere.compactlyGeneratedSpace
-- mccord-six-point-two-sphere: k3-space = false
example : ¬(TopologyByExample.CompactTests.KThree TopologyByExample.McCordSixPointTwoSphere.Space) :=
    TopologyByExample.McCordSixPointTwoSphere.not_k3Space
-- mccord-six-point-two-sphere: simply-connected = true
example : SimplyConnectedSpace TopologyByExample.McCordSixPointTwoSphere.Space :=
    TopologyByExample.McCordSixPointTwoSphere.simplyConnectedSpace
-- mccord-six-point-two-sphere: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.McCordSixPointTwoSphere.Space :=
    TopologyByExample.McCordSixPointTwoSphere.torsionFreeHomologySpace
-- Condition nonempty of mccord-six-point-two-sphere
example : Nonempty TopologyByExample.McCordSixPointTwoSphere.Space :=
    inferInstance
-- Condition nontrivial of mccord-six-point-two-sphere
example : Nontrivial TopologyByExample.McCordSixPointTwoSphere.Space :=
    inferInstance
-- michael-bing-subspace
noncomputable example : TopologicalSpace TopologyByExample.BingExampleG.Michael := inferInstance
-- michael-bing-subspace: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.BingExampleG.Michael :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingExampleG.michael_anticompactSpace
-- michael-bing-subspace: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.BingExampleG.Michael = 2 ^ Cardinal.continuum :=
    TopologyByExample.BingExampleG.michael_cardinality
-- michael-bing-subspace: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.BingExampleG.Michael ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.BingExampleG.michael_cardinality_atMost
-- michael-bing-subspace: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.BingExampleG.Michael = Cardinal.continuum) :=
    TopologyByExample.BingExampleG.michael_not_cardinality_continuum
-- michael-bing-subspace: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.BingExampleG.Michael < Cardinal.continuum) :=
    TopologyByExample.BingExampleG.michael_not_cardinality_less
-- michael-bing-subspace: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BingExampleG.Michael, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BingExampleG.michael_closed_discrete_continuum
-- michael-bing-subspace: collectionwise-hausdorff = false
example : ¬(TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.BingExampleG.Michael) :=
    TopologyByExample.BingExampleG.michael_not_collectionwiseHausdorff
-- michael-bing-subspace: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BingExampleG.Michael), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BingExampleG.michael_not_countableChainCondition
-- michael-bing-subspace: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BingExampleG.Michael) :=
    TopologyByExample.BingSupport.michael_not_tight
-- michael-bing-subspace: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.BingExampleG.Michael) :=
    TopologyByExample.BingExampleG.michael_not_extremallyDisconnected
-- michael-bing-subspace: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.BingExampleG.Michael) :=
    TopologyByExample.BingExampleG.michael_not_firstCountableTopology
-- michael-bing-subspace: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.BingExampleG.Michael) :=
    TopologyByExample.BingExampleG.michael_not_fullyT4Space
-- michael-bing-subspace: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.BingExampleG.Michael :=
    inferInstance
-- michael-bing-subspace: perfectly-normal = true
example : PerfectlyNormalSpace TopologyByExample.BingExampleG.Michael :=
    inferInstance
-- michael-bing-subspace: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BingExampleG.Michael) :=
    TopologyByExample.BingSupport.michael_not_radial
-- michael-bing-subspace: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleG.Michael :=
    inferInstance
-- michael-bing-subspace: sigma-locally-finite-network = true
example : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.BingExampleG.Michael :=
    TopologyByExample.BingExampleG.michael_sigmaLocallyFiniteNetwork
-- michael-bing-subspace: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.BingExampleG.Michael :=
    TopologyByExample.BingExampleG.michael_submetrizable
-- michael-bing-subspace: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.BingExampleG.Michael :=
    inferInstance
-- Condition nonempty of michael-bing-subspace
example : Nonempty TopologyByExample.BingExampleG.Michael :=
    inferInstance
-- Condition nontrivial of michael-bing-subspace
example : Nontrivial TopologyByExample.BingExampleG.Michael :=
    inferInstance
-- miller-arens-fort-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) := inferInstance
-- miller-arens-fort-attachment: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensFort.biconnectedSpace required_pos_ch
-- miller-arens-fort-attachment: cardinality-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensFort_card required_pos_ch
-- miller-arens-fort-attachment: countable-tightness = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyTightSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensFort_countablyTightSpace required_pos_ch
-- miller-arens-fort-attachment: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensFort_hasCountableDispersionSet required_pos_ch
-- miller-arens-fort-attachment: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerArensFort.not_hasDispersionPoint required_pos_ch
-- miller-arens-fort-attachment: metrizable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerArensFort.not_metrizableSpace required_pos_ch
-- miller-arens-fort-attachment: paracompact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ParacompactSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.CompactParacompactProfiles.millerArensFort_paracompactSpace required_pos_ch
-- miller-arens-fort-attachment: perfectly-normal = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensFort.perfectlyNormalSpace required_pos_ch
-- miller-arens-fort-attachment: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensFort_separableSpace required_pos_ch
-- miller-arens-fort-attachment: sequential = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SequentialSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensFort_not_sequentialSpace required_pos_ch
-- miller-arens-fort-attachment: sequentially-discrete = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch)) :=
    TopologyByExample.CorkscrewMillerMainClosures.millerArensFort_not_sequentiallyDiscreteSpace required_pos_ch
-- miller-arens-fort-attachment: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensFort.t2Space required_pos_ch
-- Condition nonempty of miller-arens-fort-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensFort.nonempty required_pos_ch
-- Condition nontrivial of miller-arens-fort-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerArensFort required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerArensFort.nontrivial required_pos_ch
-- miller-nyikos-corkscrew-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-corkscrew-blowup: biconnected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-corkscrew-blowup: countably-metacompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-corkscrew-blowup: first-countable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCorkscrewBlowUp.firstCountableTopology required_pos_diamond
-- miller-nyikos-corkscrew-blowup: functionally-hausdorff = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.not_functionallyHausdorffSpace required_pos_diamond
-- miller-nyikos-corkscrew-blowup: has-countable-dispersion-set = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCorkscrewBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-corkscrew-blowup: has-dispersion-point = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-corkscrew-blowup: pseudocompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCorkscrewBlowUp.not_pseudocompactSpace required_pos_diamond
-- miller-nyikos-corkscrew-blowup: regular = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.regularSpace required_pos_diamond
-- miller-nyikos-corkscrew-blowup: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosCorkscrewBlowUp.separableSpace required_pos_diamond
-- miller-nyikos-corkscrew-blowup: strongly-connected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.not_stronglyConnectedSpace required_pos_diamond
-- miller-nyikos-corkscrew-blowup: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.t2Space required_pos_diamond
-- Condition nonempty of miller-nyikos-corkscrew-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-corkscrew-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MillerNyikosCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosCorkscrewBlowUp.nontrivial required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-sorgenfrey-blowup: biconnected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosSorgenfreyBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: completely-regular = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyRegularSpace (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosSorgenfreyBlowUp.completelyRegularSpace required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: countably-metacompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosSorgenfreyBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: first-countable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosSorgenfreyBlowUp.firstCountableTopology required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: has-countable-dispersion-set = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosSorgenfreyBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: has-dispersion-point = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosSorgenfreyBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(NormalSpace (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosSorgenfreyBlowUp.not_normalSpace required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: pseudocompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosSorgenfreyBlowUp.not_pseudocompactSpace required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosSorgenfreyBlowUp.separableSpace required_pos_diamond
-- miller-nyikos-sorgenfrey-blowup: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosSorgenfreyBlowUp.t2Space required_pos_diamond
-- Condition nonempty of miller-nyikos-sorgenfrey-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosSorgenfreyBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-sorgenfrey-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MillerNyikosSorgenfreyBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosSorgenfreyBlowUp.nontrivial required_pos_diamond
-- miller-rational-niemytzki-corkscrew-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) := inferInstance
-- miller-rational-niemytzki-corkscrew-attachment: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.biconnectedSpace required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: countably-metacompact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.countablyMetacompactSpace required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: countably-paracompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerRat_not_countablyParacompactSpace required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: first-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerRat_firstCountableTopology required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: functionally-hausdorff = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.not_functionallyHausdorffSpace required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerRat_hasCountableDispersionSet required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.not_hasDispersionPoint required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: pseudocompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerRat_not_pseudocompactSpace required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: regular = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : RegularSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.regularSpace required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerRat_separableSpace required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: strongly-connected = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.not_stronglyConnectedSpace required_pos_ch
-- miller-rational-niemytzki-corkscrew-attachment: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.t2Space required_pos_ch
-- Condition nonempty of miller-rational-niemytzki-corkscrew-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.nonempty required_pos_ch
-- Condition nontrivial of miller-rational-niemytzki-corkscrew-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerRatNiemytzki.nontrivial required_pos_ch
-- miller-todorcevic-strong-s-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) := inferInstance
-- miller-todorcevic-strong-s-attachment: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.biconnectedSpace required_pos_ch
-- miller-todorcevic-strong-s-attachment: first-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTodorcevicStrongS.firstCountableTopology required_pos_ch
-- miller-todorcevic-strong-s-attachment: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTodorcevicStrongS.hasCountableDispersionSet required_pos_ch
-- miller-todorcevic-strong-s-attachment: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.not_hasDispersionPoint required_pos_ch
-- miller-todorcevic-strong-s-attachment: paracompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(ParacompactSpace (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.not_paracompactSpace required_pos_ch
-- miller-todorcevic-strong-s-attachment: perfectly-normal = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.perfectlyNormalSpace required_pos_ch
-- miller-todorcevic-strong-s-attachment: pseudocompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch)) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTodorcevicStrongS.not_pseudocompactSpace required_pos_ch
-- miller-todorcevic-strong-s-attachment: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.MillerTodorcevicStrongS.separableSpace required_pos_ch
-- miller-todorcevic-strong-s-attachment: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.t2Space required_pos_ch
-- Condition nonempty of miller-todorcevic-strong-s-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.nonempty required_pos_ch
-- Condition nontrivial of miller-todorcevic-strong-s-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS.nontrivial required_pos_ch
-- naturals-continuum-power
noncomputable example : TopologicalSpace TopologyByExample.NaturalsContinuumPower := inferInstance
-- naturals-continuum-power: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.NaturalsContinuumPower :=
    TopologyByExample.natPower_admitsTopologicalGroupStructure
-- naturals-continuum-power: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.Alpha.naturals
-- naturals-continuum-power: baire = true
example : BaireSpace TopologyByExample.NaturalsContinuumPower :=
    TopologyByExample.NaturalsContinuumPower.baireSpace
-- naturals-continuum-power: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.NaturalsContinuumPower = 2 ^ Cardinal.continuum :=
    TopologyByExample.NaturalsContinuumPower.cardinality
-- naturals-continuum-power: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.NaturalsContinuumPower = Cardinal.continuum) :=
    TopologyByExample.NaturalsContinuumPower.not_cardinalityContinuum
-- naturals-continuum-power: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.NaturalsContinuumPower < Cardinal.continuum) :=
    TopologyByExample.NaturalsContinuumPower.not_cardinalityLessThanContinuum
-- naturals-continuum-power: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.NaturalsContinuumPower, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.NaturalsContinuumPower.closedDiscreteContinuum
-- naturals-continuum-power: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.HomeoGroups.naturalsContinuumPower_not_compactOpenHomeoGroup
-- naturals-continuum-power: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.NaturalsContinuumPower.not_tight
-- naturals-continuum-power: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.NaturalsPowerMetacompact.not_countablyMetacompactContinuum
-- naturals-continuum-power: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.NaturalsContinuumPower.not_firstCountableTopology
-- naturals-continuum-power: gdelta-points = false
example : ¬(∀ x : TopologyByExample.NaturalsContinuumPower, IsGδ ({x} : Set TopologyByExample.NaturalsContinuumPower)) :=
    TopologyByExample.NaturalsContinuumPower.not_gdeltaPoints
-- naturals-continuum-power: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.NaturalsContinuumPower) :=
    by
  intro h
  exact TopologyByExample.NaturalsContinuumPower.no_isolated_point h.exists_isOpen_singleton
-- naturals-continuum-power: k1-space = false
example : ¬(CompactlyCoherentSpace TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.CompactTests.naturals
-- naturals-continuum-power: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.NaturalsContinuumPower.not_pseudocompactSpace
-- naturals-continuum-power: pseudonormal = false
example : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.NaturalsContinuumPower.not_pseudonormal
-- naturals-continuum-power: pseudoradial = false
example : ¬(TopologyByExample.RadialMore.Pseudo TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.RadialMore.power
-- naturals-continuum-power: realcompact = true
example : TopologyByExample.RealcompactSpace TopologyByExample.NaturalsContinuumPower :=
    TopologyByExample.CoverMore.naturals unitInterval
-- naturals-continuum-power: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.NaturalsContinuumPower :=
    TopologyByExample.NaturalsContinuumPower.separableSpace
-- naturals-continuum-power: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.NaturalsContinuumPower.not_sequentiallyDiscreteSpace
-- naturals-continuum-power: strongly-choquet = true
example : TopologyByExample.StronglyChoquetSpace TopologyByExample.NaturalsContinuumPower :=
    TopologyByExample.StronglyChoquetSpace.naturals
-- naturals-continuum-power: t2 = true
example : T2Space TopologyByExample.NaturalsContinuumPower :=
    TopologyByExample.NaturalsContinuumPower.t2Space
-- naturals-continuum-power: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.NaturalsContinuumPower) :=
    TopologyByExample.NaturalsContinuumPower.not_weaklyLocallyCompactSpace
-- naturals-continuum-power: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.NaturalsContinuumPower :=
    TopologyByExample.NaturalsContinuumPower.zeroDimensionalSpace
-- naturals-continuum-power: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.NaturalsContinuumPower) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.NatPower.piCharacter_nat))
-- Result naturals-continuum-power/cardinality: Cardinality of the continuum power of the naturals
noncomputable example := @TopologyByExample.NaturalsContinuumPower.cardinality
assert_standard_axioms TopologyByExample.NaturalsContinuumPower.cardinality
-- Condition nonempty of naturals-continuum-power
example : Nonempty TopologyByExample.NaturalsContinuumPower :=
    inferInstance
-- Condition nontrivial of naturals-continuum-power
example : Nontrivial TopologyByExample.NaturalsContinuumPower :=
    inferInstance
-- naturals-supercontinuum-power
noncomputable example : TopologicalSpace TopologyByExample.NaturalsSupercontinuumPower := inferInstance
-- naturals-supercontinuum-power: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.NaturalsSupercontinuumPower :=
    TopologyByExample.natPower_admitsTopologicalGroupStructure
-- naturals-supercontinuum-power: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.Alpha.supercontinuum
-- naturals-supercontinuum-power: baire = true
example : BaireSpace TopologyByExample.NaturalsSupercontinuumPower :=
    TopologyByExample.NaturalsSupercontinuumPower.baireSpace
-- naturals-supercontinuum-power: below-measurable = true
example : TopologyByExample.BelowMeasurable TopologyByExample.NaturalsSupercontinuumPower :=
    TopologyByExample.BelowMeasurable.naturals
-- naturals-supercontinuum-power: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.NaturalsSupercontinuumPower ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_cardinalityAtMostTwoToContinuum
-- naturals-supercontinuum-power: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.NaturalsSupercontinuumPower, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.CoverMore.power
-- naturals-supercontinuum-power: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.HomeoGroups.naturalsSupercontinuumPower_not_compactOpenHomeoGroup
-- naturals-supercontinuum-power: countable-chain-condition = true
example : ∀ S : Set (Set TopologyByExample.NaturalsSupercontinuumPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.NaturalsSupercontinuumPower.countableChainCondition
-- naturals-supercontinuum-power: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_countableSpread
-- naturals-supercontinuum-power: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_tight
-- naturals-supercontinuum-power: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_countablyMetacompactSpace
-- naturals-supercontinuum-power: density-at-most-c = true
example : TopologyByExample.Cardinals.density TopologyByExample.NaturalsSupercontinuumPower ≤ Cardinal.continuum :=
    TopologyByExample.SmallDensity.naturals
-- naturals-supercontinuum-power: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_firstCountableTopology
-- naturals-supercontinuum-power: gdelta-points = false
example : ¬(∀ x : TopologyByExample.NaturalsSupercontinuumPower, IsGδ ({x} : Set TopologyByExample.NaturalsSupercontinuumPower)) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_gdeltaPoints
-- naturals-supercontinuum-power: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_hasIsolatedPoint
-- naturals-supercontinuum-power: k1-space = false
example : ¬(CompactlyCoherentSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.CompactTests.supercontinuum
-- naturals-supercontinuum-power: normal = false
example : ¬(NormalSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_normalSpace
-- naturals-supercontinuum-power: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_pseudocompactSpace
-- naturals-supercontinuum-power: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_radial
-- naturals-supercontinuum-power: realcompact = true
example : TopologyByExample.RealcompactSpace TopologyByExample.NaturalsSupercontinuumPower :=
    TopologyByExample.CoverMore.naturals (Set unitInterval)
-- naturals-supercontinuum-power: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_sequentiallyDiscreteSpace
-- naturals-supercontinuum-power: strongly-choquet = true
example : TopologyByExample.StronglyChoquetSpace TopologyByExample.NaturalsSupercontinuumPower :=
    TopologyByExample.StronglyChoquetSpace.naturals
-- naturals-supercontinuum-power: strongly-kc = false
example : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_stronglyKC
-- naturals-supercontinuum-power: t2 = true
example : T2Space TopologyByExample.NaturalsSupercontinuumPower :=
    TopologyByExample.NaturalsSupercontinuumPower.t2Space
-- naturals-supercontinuum-power: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    TopologyByExample.NaturalsSupercontinuumPower.not_weaklyLocallyCompactSpace
-- naturals-supercontinuum-power: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.NaturalsSupercontinuumPower :=
    TopologyByExample.NaturalsSupercontinuumPower.zeroDimensionalSpace
-- naturals-supercontinuum-power: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.NaturalsSupercontinuumPower) :=
    mt TopologyByExample.Cardinals.density_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_logPower) TopologyByExample.Cardinals.Standard.NatPower.density_super.ge))
-- naturals-supercontinuum-power: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.NaturalsSupercontinuumPower, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.NatPower.extent_super))
-- naturals-supercontinuum-power: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.NaturalsSupercontinuumPower) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.NatPower.piCharacter_super))
-- Result naturals-supercontinuum-power/cardinality: Cardinality of the supercontinuum power of the naturals
noncomputable example := @TopologyByExample.NaturalsSupercontinuumPower.cardinality
assert_standard_axioms TopologyByExample.NaturalsSupercontinuumPower.cardinality
-- Result naturals-supercontinuum-power/closed-smaller-power: A closed copy of the continuum power
noncomputable example := @TopologyByExample.NaturalsSupercontinuumPower.exists_isClosedEmbedding
assert_standard_axioms TopologyByExample.NaturalsSupercontinuumPower.exists_isClosedEmbedding
-- Condition nonempty of naturals-supercontinuum-power
example : Nonempty TopologyByExample.NaturalsSupercontinuumPower :=
    inferInstance
-- Condition nontrivial of naturals-supercontinuum-power
example : Nontrivial TopologyByExample.NaturalsSupercontinuumPower :=
    inferInstance
-- nsv-gamma-n-compact
noncomputable example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : TopologicalSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) := inferInstance
-- nsv-gamma-n-compact: cardinality-at-most-c = true
example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : Cardinal.mk (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) ≤ Cardinal.continuum :=
    TopologyByExample.NsvGammaNCompact.cardinalityAtMostContinuum required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: cardinality-less-than-c = true
example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : Cardinal.mk (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) < Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.nsvGammaNCompact_cardinalityLessThanContinuum required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: compact = true
example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : CompactSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.compactSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: completely-normal = true
example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : CompletelyNormalSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.completelyNormalSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: countable-tightness = false
example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower)) :=
    TopologyByExample.NsvGammaNCompact.not_countablyTightSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: hereditarily-paracompact = false
example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : ¬(TopologyByExample.HereditarilyParacompactSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower)) :=
    TopologyByExample.NsvGammaNCompact.not_hereditarilyParacompactSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: hereditarily-separable = false
example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : ¬(TopologyByExample.HereditarilySeparableSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower)) :=
    TopologyByExample.NsvGammaNCompact.not_hereditarilySeparableSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: radial = true
example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : TopologyByExample.RadialSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.radialSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: scattered = true
example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : TopologyByExample.ScatteredSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.scatteredSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: separable = true
example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : TopologicalSpace.SeparableSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.separableSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: t2 = true
example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : T2Space (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.t2Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: weight-at-most-c = true
example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.weightAtMostContinuum required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- nsv-gamma-n-compact: zero-dimensional = true
example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : ZeroDimensionalSpace (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.zeroDimensionalSpace required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- Condition nonempty of nsv-gamma-n-compact
example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : Nonempty (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.nonempty required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- Condition nontrivial of nsv-gamma-n-compact
example (required_pos_martins_2d_axiom_2d_aleph_2d_one : TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) (required_pos_nsv_2d_tower : TopologyByExample.OrdinalCombinatorics.ExistsNSVTower) : Nontrivial (TopologyByExample.NsvGammaNCompact.Space required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower) :=
    TopologyByExample.NsvGammaNCompact.nontrivial required_pos_martins_2d_axiom_2d_aleph_2d_one required_pos_nsv_2d_tower
-- odd-even
noncomputable example : TopologicalSpace (ℕ × WithTopology Bool ⊤) := inferInstance
-- odd-even: countable = true
example : Countable (ℕ × WithTopology Bool ⊤) :=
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
example : Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalities.reverseOmega
-- omega-one-plus-one-plus-reverse-omega: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalities.reverseOmega
-- omega-one-plus-one-plus-reverse-omega: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.omegaOnePlusOnePlusReverseOmega_cardinalityAtMostContinuum
-- Case 1 of omega-one-plus-one-plus-reverse-omega/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.reverseOmega
-- Case 2 of omega-one-plus-one-plus-reverse-omega/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.reverseOmega
-- Case 1 of omega-one-plus-one-plus-reverse-omega/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.reverseOmega
-- Case 2 of omega-one-plus-one-plus-reverse-omega/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOnePlusOnePlusReverseOmega < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.reverseOmega
-- omega-one-plus-one-plus-reverse-omega: complete-linearly-orderable = true
example : ∃ o : CompleteLinearOrder TopologyByExample.OmegaOnePlusOnePlusReverseOmega, @OrderTopology TopologyByExample.OmegaOnePlusOnePlusReverseOmega inferInstance o.toLinearOrder.toPartialOrder.toPreorder :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.exists_completeLinearOrder_orderTopology
-- omega-one-plus-one-plus-reverse-omega: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OmegaOnePlusOnePlusReverseOmega), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.not_countableChainCondition
-- omega-one-plus-one-plus-reverse-omega: cozero-complemented = false
example : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega) :=
    TopologyByExample.CozeroMore.reverseOmega
-- omega-one-plus-one-plus-reverse-omega: finite-cantor-bendixson-rank = false
example : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega) :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.not_finiteRank
-- omega-one-plus-one-plus-reverse-omega: hereditarily-paracompact = false
example : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega) :=
    TopologyByExample.CompactHausdorff.omegaOnePlusOnePlusReverseOmega_not_hereditarilyParacompact
-- omega-one-plus-one-plus-reverse-omega: hereditarily-realcompact = false
example : ¬(TopologyByExample.HereditarilyRealcompactSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega) :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.not_hereditarilyRealcompact
-- omega-one-plus-one-plus-reverse-omega: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOnePlusOnePlusReverseOmega :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.hfpp
-- omega-one-plus-one-plus-reverse-omega: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.scatteredSpace
-- omega-one-plus-one-plus-reverse-omega: sequential = false
example : ¬(SequentialSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega) :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.not_sequentialSpace
-- omega-one-plus-one-plus-reverse-omega: strategically-rothberger = true
example : TopologyByExample.CoverGames.Wins .point .one .history TopologyByExample.OmegaOnePlusOnePlusReverseOmega :=
    TopologyByExample.CoverGames.reverse_tail
-- omega-one-plus-one-plus-reverse-omega: strongly-kc = false
example : ¬(TopologyByExample.StronglyKCSpace TopologyByExample.OmegaOnePlusOnePlusReverseOmega) :=
    TopologyByExample.OmegaOnePlusOnePlusReverseOmega.not_stronglyKC
-- omega-one-plus-one-plus-reverse-omega: well-based = false
example : ¬(TopologyByExample.RadialMore.WellBased TopologyByExample.OmegaOnePlusOnePlusReverseOmega) :=
    TopologyByExample.RadialMore.reverse
-- omega-one-plus-one-plus-reverse-omega: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOnePlusOnePlusReverseOmega :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_reverseOmega.trans Cardinal.aleph_one_le_continuum)
-- omega-one-plus-one-plus-reverse-omega: countable-pi-character = true
example : TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOnePlusOnePlusReverseOmega :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.piCharacter_reverseOmega)
-- Result omega-one-plus-one-plus-reverse-omega/limit-from-above: $\omega_1$ is a sequential limit without a countable neighbourhood base
noncomputable example := @TopologyByExample.OmegaOnePlusOnePlusReverseOmega.tendsto_ofNat_and_not_isCountablyGenerated
assert_standard_axioms TopologyByExample.OmegaOnePlusOnePlusReverseOmega.tendsto_ofNat_and_not_isCountablyGenerated
-- Result omega-one-plus-one-plus-reverse-omega/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.reverseOmega
assert_standard_axioms TopologyByExample.OrdinalCardinalities.reverseOmega
-- Condition nonempty of omega-one-plus-one-plus-reverse-omega
example : Nonempty TopologyByExample.OmegaOnePlusOnePlusReverseOmega :=
    inferInstance
-- omega-one-power
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.OmegaOne) := inferInstance
-- omega-one-power: cardinality-c = true
example : Cardinal.mk (ℕ → TopologyByExample.OmegaOne) = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.omegaOne
-- omega-one-power: completely-normal = false
example : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.OmegaOne)) :=
    TopologyByExample.OmegaOnePower.not_completelyNormalSpace
-- omega-one-power: normal = true
example : NormalSpace (ℕ → TopologyByExample.OmegaOne) :=
    TopologyByExample.OmegaOnePower.instNormalSpace
-- omega-one-power: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum (ℕ → TopologyByExample.OmegaOne) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_omegaOnePower.trans Cardinal.aleph_one_le_continuum)
-- Result omega-one-power/closures-in-compactification-meet: Disjoint closed sets have disjoint closures in $(\omega_1 + 1)^{\mathbb{N}}$
noncomputable example := @TopologyByExample.OmegaOnePower.exists_mem_inter_of_mem_closure
assert_standard_axioms TopologyByExample.OmegaOnePower.exists_mem_inter_of_mem_closure
-- Condition nonempty of omega-one-power
example : Nonempty (ℕ → TopologyByExample.OmegaOne) :=
    inferInstance
-- Condition nontrivial of omega-one-power
example : Nontrivial (ℕ → TopologyByExample.OmegaOne) :=
    inferInstance
-- omega-one-tail-comb
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailComb := inferInstance
-- omega-one-tail-comb: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.OmegaOneTailComb.injectivelyPathConnectedSpace
-- omega-one-tail-comb: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailComb) :=
    TopologyByExample.OmegaOneTailComb.not_biconnectedSpace
-- omega-one-tail-comb: cardinality-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailComb = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Comb.card_c
-- omega-one-tail-comb: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Comb.coherent
-- omega-one-tail-comb: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailComb) :=
    TopologyByExample.OmegaOneTailComb.not_compactSpace
-- omega-one-tail-comb: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.OmegaOneTailComb.completelyNormalSpace
-- omega-one-tail-comb: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-comb: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.OmegaOneTailComb.countablyCompactSpace
-- omega-one-tail-comb: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailComb) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-comb: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Comb.firstCountable
-- omega-one-tail-comb: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-comb: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailComb) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-comb: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-comb: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Comb.locallyCompact
-- omega-one-tail-comb: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailComb) :=
    TopologyByExample.OmegaOneTailComb.not_locallyConnectedSpace
-- omega-one-tail-comb: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailComb) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-comb: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailComb, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-comb: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailComb) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Comb.secondCategory
-- omega-one-tail-comb: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailComb) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-comb: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Comb.separable
-- omega-one-tail-comb: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-comb: t0 = true
example : T0Space TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.OmegaOneTailComb.t0Space
-- omega-one-tail-comb: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.OmegaOneTailComb.ultraconnectedSpace
-- omega-one-tail-comb: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Comb.weaklyLocallyCompact
-- omega-one-tail-comb: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_secondCountable.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-comb: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-comb
example : Nonempty TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.OmegaOneTailComb.nonempty
-- Condition nontrivial of omega-one-tail-comb
example : Nontrivial TopologyByExample.OmegaOneTailComb :=
    TopologyByExample.OmegaOneTailComb.nontrivial
-- omega-one-tail-indiscrete-pair
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailIndiscretePair := inferInstance
-- omega-one-tail-indiscrete-pair: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.OmegaOneTailIndiscretePair.not_injectivelyPathConnectedSpace
-- omega-one-tail-indiscrete-pair: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.OmegaOneTailIndiscretePair.not_biconnectedSpace
-- omega-one-tail-indiscrete-pair: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailIndiscretePair ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.card_at_most_2_to_c
-- Case 1 of omega-one-tail-indiscrete-pair/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTailIndiscretePair = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.cardinal_aleph_one
-- Case 2 of omega-one-tail-indiscrete-pair/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailIndiscretePair = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.cardinal_aleph_one
-- Case 1 of omega-one-tail-indiscrete-pair/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailIndiscretePair < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.cardinal_aleph_one
-- Case 2 of omega-one-tail-indiscrete-pair/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTailIndiscretePair < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.cardinal_aleph_one
-- omega-one-tail-indiscrete-pair: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.coherent
-- omega-one-tail-indiscrete-pair: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.OmegaOneTailIndiscretePair.not_compactSpace
-- omega-one-tail-indiscrete-pair: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.OmegaOneTailIndiscretePair.completelyNormalSpace
-- omega-one-tail-indiscrete-pair: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-indiscrete-pair: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.OmegaOneTailIndiscretePair.countablyCompactSpace
-- omega-one-tail-indiscrete-pair: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-indiscrete-pair: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.firstCountable
-- omega-one-tail-indiscrete-pair: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-indiscrete-pair: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-indiscrete-pair: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-indiscrete-pair: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.hyperconnected
-- omega-one-tail-indiscrete-pair: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.locallyCompact
-- omega-one-tail-indiscrete-pair: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.OmegaOneTailIndiscretePair.locallyPathConnectedSpace
-- omega-one-tail-indiscrete-pair: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-indiscrete-pair: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailIndiscretePair, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-indiscrete-pair: regular = false
example : ¬(RegularSpace TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.OmegaOneTailIndiscretePair.not_regularSpace
-- omega-one-tail-indiscrete-pair: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.secondCategory
-- omega-one-tail-indiscrete-pair: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-indiscrete-pair: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.RightOrderOmegaOneTailClosures.TailIndiscretePair.separable
-- omega-one-tail-indiscrete-pair: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-indiscrete-pair: t0 = false
example : ¬(T0Space TopologyByExample.OmegaOneTailIndiscretePair) :=
    TopologyByExample.OmegaOneTailIndiscretePair.not_t0Space
-- omega-one-tail-indiscrete-pair: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.OmegaOneTailIndiscretePair.ultraconnectedSpace
-- omega-one-tail-indiscrete-pair: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-indiscrete-pair: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.OmegaOneTailIndiscretePair = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_tail_countable
-- omega-one-tail-indiscrete-pair: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-indiscrete-pair
example : Nonempty TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.OmegaOneTailIndiscretePair.nonempty
-- Condition nontrivial of omega-one-tail-indiscrete-pair
example : Nontrivial TopologyByExample.OmegaOneTailIndiscretePair :=
    TopologyByExample.OmegaOneTailIndiscretePair.nontrivial
-- omega-one-tail-kirch-indiscrete
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailKirchIndiscrete := inferInstance
-- omega-one-tail-kirch-indiscrete: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.not_injectivelyPathConnectedSpace
-- omega-one-tail-kirch-indiscrete: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.not_biconnectedSpace
-- omega-one-tail-kirch-indiscrete: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailKirchIndiscrete ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.card_at_most_2_to_c
-- Case 1 of omega-one-tail-kirch-indiscrete/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTailKirchIndiscrete = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.cardinal_aleph_one
-- Case 2 of omega-one-tail-kirch-indiscrete/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailKirchIndiscrete = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.cardinal_aleph_one
-- Case 1 of omega-one-tail-kirch-indiscrete/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailKirchIndiscrete < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.cardinal_aleph_one
-- Case 2 of omega-one-tail-kirch-indiscrete/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTailKirchIndiscrete < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.cardinal_aleph_one
-- omega-one-tail-kirch-indiscrete: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.coherent
-- omega-one-tail-kirch-indiscrete: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.not_compactSpace
-- omega-one-tail-kirch-indiscrete: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.not_completelyNormalSpace
-- omega-one-tail-kirch-indiscrete: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-kirch-indiscrete: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.countablyCompactSpace
-- omega-one-tail-kirch-indiscrete: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.not_extremallyDisconnected
-- omega-one-tail-kirch-indiscrete: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-kirch-indiscrete: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.firstCountable
-- omega-one-tail-kirch-indiscrete: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-kirch-indiscrete: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-kirch-indiscrete: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-kirch-indiscrete: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.not_locallyCompact
-- omega-one-tail-kirch-indiscrete: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.locallyConnectedSpace
-- omega-one-tail-kirch-indiscrete: locally-path-connected = false
example : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.not_locallyPathConnectedSpace
-- omega-one-tail-kirch-indiscrete: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-kirch-indiscrete: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailKirchIndiscrete, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-kirch-indiscrete: regular = false
example : ¬(RegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.not_regularSpace
-- omega-one-tail-kirch-indiscrete: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.secondCategory
-- omega-one-tail-kirch-indiscrete: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-kirch-indiscrete: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.RightOrderOmegaOneTailClosures.KirchIndiscrete.separable
-- omega-one-tail-kirch-indiscrete: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-kirch-indiscrete: t0 = false
example : ¬(T0Space TopologyByExample.OmegaOneTailKirchIndiscrete) :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.not_t0Space
-- omega-one-tail-kirch-indiscrete: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.ultraconnectedSpace
-- omega-one-tail-kirch-indiscrete: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-kirch-indiscrete: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.OmegaOneTailKirchIndiscrete = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_tail_countable
-- omega-one-tail-kirch-indiscrete: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-kirch-indiscrete
example : Nonempty TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.nonempty
-- Condition nontrivial of omega-one-tail-kirch-indiscrete
example : Nontrivial TopologyByExample.OmegaOneTailKirchIndiscrete :=
    TopologyByExample.OmegaOneTailKirchIndiscrete.nontrivial
-- omega-one-tail-rationals
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailRationals := inferInstance
-- omega-one-tail-rationals: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.OmegaOneTailRationals.not_injectivelyPathConnectedSpace
-- omega-one-tail-rationals: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.OmegaOneTailRationals.not_biconnectedSpace
-- omega-one-tail-rationals: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailRationals ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.card_at_most_2_to_c
-- Case 1 of omega-one-tail-rationals/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOneTailRationals = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.cardinal_aleph_one
-- Case 2 of omega-one-tail-rationals/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailRationals = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.cardinal_aleph_one
-- Case 1 of omega-one-tail-rationals/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOneTailRationals < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.cardinal_aleph_one
-- Case 2 of omega-one-tail-rationals/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOneTailRationals < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.cardinal_aleph_one
-- omega-one-tail-rationals: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.coherent
-- omega-one-tail-rationals: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.OmegaOneTailRationals.not_compactSpace
-- omega-one-tail-rationals: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.OmegaOneTailRationals.completelyNormalSpace
-- omega-one-tail-rationals: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-rationals: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.OmegaOneTailRationals.countablyCompactSpace
-- omega-one-tail-rationals: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-rationals: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.firstCountable
-- omega-one-tail-rationals: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-rationals: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-rationals: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-rationals: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.not_locallyCompact
-- omega-one-tail-rationals: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.OmegaOneTailRationals.not_locallyConnectedSpace
-- omega-one-tail-rationals: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-rationals: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailRationals, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-rationals: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.OmegaOneTailRationals.not_scatteredSpace
-- omega-one-tail-rationals: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailRationals)) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.not_secondCategory
-- omega-one-tail-rationals: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailRationals) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-rationals: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Rationals.separable
-- omega-one-tail-rationals: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-rationals: t0 = true
example : T0Space TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.OmegaOneTailRationals.t0Space
-- omega-one-tail-rationals: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.OmegaOneTailRationals.ultraconnectedSpace
-- omega-one-tail-rationals: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-rationals: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.OmegaOneTailRationals = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_tail_countable
-- omega-one-tail-rationals: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_countable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-rationals
example : Nonempty TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.OmegaOneTailRationals.nonempty
-- Condition nontrivial of omega-one-tail-rationals
example : Nontrivial TopologyByExample.OmegaOneTailRationals :=
    TopologyByExample.OmegaOneTailRationals.nontrivial
-- omega-one-times-successor
noncomputable example : TopologicalSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) := inferInstance
-- omega-one-times-successor: alpha-1 = true
example : TopologyByExample.Alpha.Space .one (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
    TopologyByExample.Alpha.ordinalProd
-- omega-one-times-successor: normal = false
example : ¬(NormalSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
    TopologyByExample.OmegaOneTimesSuccessor.not_normalSpace
-- omega-one-times-successor: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_omegaOne_times_successor.trans Cardinal.aleph_one_le_continuum)
-- omega-one-times-successor: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_omegaOne_times_successor))
-- Condition nonempty of omega-one-times-successor
example : Nonempty (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
    inferInstance
-- Condition nontrivial of omega-one-times-successor
example : Nontrivial (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
    inferInstance
-- opc-hewitt-telophase
noncomputable example : TopologicalSpace TopologyByExample.OpcHewittTelophase := inferInstance
-- opc-hewitt-telophase: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OpcHewittTelophase) :=
    TopologyByExample.OpcHewittTelophase.not_injectivelyPathConnectedSpace
-- opc-hewitt-telophase: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OpcHewittTelophase :=
    TopologyByExample.OpcHewittTelophase.locallyInjectivelyPathConnectedSpace
-- opc-hewitt-telophase: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittTelophase :=
    TopologyByExample.OpcHewittTelophase.stronglyConnectedSpace
-- Condition nonempty of opc-hewitt-telophase
example : Nonempty TopologyByExample.OpcHewittTelophase :=
    inferInstance
-- Condition nontrivial of opc-hewitt-telophase
example : Nontrivial TopologyByExample.OpcHewittTelophase :=
    TopologyByExample.OpcHewittTelophase.nontrivial
-- punctured-open-interval
noncomputable example : TopologicalSpace (ℝ ⊕ ℝ) := inferInstance
-- punctured-open-interval: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ ⊕ ℝ) :=
    TopologyByExample.PolishSpaces.puncturedOpenInterval_admitsTopologicalGroupStructure
-- punctured-open-interval: countable-dense-homogeneous = true
example : TopologyByExample.CountableDenseHomogeneousSpace (ℝ ⊕ ℝ) :=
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
example : BaireSpace TopologyByExample.VanMill.Punctured :=
    inferInstance
-- punctured-van-mill-group: connected = true
example : PreconnectedSpace TopologyByExample.VanMill.Punctured :=
    inferInstance
-- punctured-van-mill-group: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.VanMill.Punctured :=
    TopologyByExample.VanMill.Punctured.fixedPointProperty
-- punctured-van-mill-group: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.VanMill.Punctured) :=
    TopologyByExample.VanMill.Punctured.not_hSpace
-- punctured-van-mill-group: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Punctured) :=
    TopologyByExample.VanMill.Punctured.not_hasCountableDispersionSet
-- punctured-van-mill-group: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.VanMill.Punctured :=
    inferInstance
-- punctured-van-mill-group: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.VanMill.Punctured :=
    inferInstance
-- punctured-van-mill-group: punctiform = true
example : TopologyByExample.PunctiformSpace TopologyByExample.VanMill.Punctured :=
    inferInstance
-- punctured-van-mill-group: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.VanMill.Punctured :=
    inferInstance
-- punctured-van-mill-group: second-countable = true
example : SecondCountableTopology TopologyByExample.VanMill.Punctured :=
    inferInstance
-- punctured-van-mill-group: weakly-infinite-dimensional = false
example : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.VanMill.Punctured) :=
    TopologyByExample.VanMill.Punctured.not_weaklyInfiniteDimensional
-- Result punctured-van-mill-group/self-maps: Constant maps and the identity
noncomputable example := @TopologyByExample.VanMill.Punctured.classified
assert_standard_axioms TopologyByExample.VanMill.Punctured.classified
-- Condition nonempty of punctured-van-mill-group
example : Nonempty TopologyByExample.VanMill.Punctured :=
    inferInstance
-- Condition nontrivial of punctured-van-mill-group
example : Nontrivial TopologyByExample.VanMill.Punctured :=
    inferInstance
-- rational-affine-plane-co-line-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space := inferInstance
-- rational-affine-plane-co-line-space: countable-homeomorphism-group = true
example : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5701.countableHomeomorphismGroup
-- rational-affine-plane-co-line-space: countable = true
example : Countable TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space :=
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.countable
-- rational-affine-plane-co-line-space: finite = false
example : ¬(Finite TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space) :=
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.not_finite
-- rational-affine-plane-co-line-space: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space :=
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.preirreducibleSpace
-- rational-affine-plane-co-line-space: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space :=
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.noetherianSpace
-- rational-affine-plane-co-line-space: second-countable = true
example : SecondCountableTopology TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space :=
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.secondCountableTopology
-- rational-affine-plane-co-line-space: strongly-2-homogeneous = true
example : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space :=
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.stronglyTwoHomogeneousSpace
-- rational-affine-plane-co-line-space: strongly-locally-homogeneous = false
example : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space) :=
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.not_stronglyLocallyHomogeneousSpace
-- rational-affine-plane-co-line-space: t1 = true
example : T1Space TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space :=
    TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.t1Space
-- Condition nonempty of rational-affine-plane-co-line-space
example : Nonempty TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace.Space :=
    ⟨⟨(0,0)⟩⟩
-- rigid-block-tree
noncomputable example : TopologicalSpace (TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.different) := inferInstance
-- rigid-block-tree: countably-infinite = true
example : Cardinal.mk (TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.different) = Cardinal.aleph0 :=
    TopologyByExample.BlockTrees.countable_card
-- rigid-block-tree: cut-point-space = true
example : TopologyByExample.CutPointSpace (TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.different) :=
    TopologyByExample.BlockTrees.cut
-- rigid-block-tree: has-nontrivial-convergent-sequence = false
example : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.different)) :=
    TopologyByExample.BlockTrees.not_sequence
-- rigid-block-tree: rigid = true
example : TopologyByExample.RigidSpace (TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.different) :=
    TopologyByExample.BlockTrees.rigid
-- rigid-block-tree: t1 = true
example : T1Space (TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.different) :=
    inferInstance
-- Condition nonempty of rigid-block-tree
example : Nonempty (TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.different) :=
    inferInstance
-- Condition nontrivial of rigid-block-tree
example : Nontrivial (TopologyByExample.BlockTrees.Tree TopologyByExample.BlockTrees.different) :=
    inferInstance
-- rigid-fan-earring-extension
noncomputable example : TopologicalSpace TopologyByExample.RigidHomotopyExtension.Space := inferInstance
-- rigid-fan-earring-extension: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.RigidHomotopyExtension.Space) :=
    TopologyByExample.RigidHomotopyExtension.not_alphaFour
-- rigid-fan-earring-extension: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight TopologyByExample.RigidHomotopyExtension.Space :=
    TopologyByExample.RigidHomotopyExtension.countablePiWeight
-- rigid-fan-earring-extension: finitely-generated-fundamental-group = false
example : ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.RigidHomotopyExtension.Space) :=
    TopologyByExample.RigidHomotopyExtension.not_fg
-- rigid-fan-earring-extension: finitely-generated-homology = false
example : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.RigidHomotopyExtension.Space) :=
    TopologyByExample.RigidHomotopyExtension.not_fgHomology
-- rigid-fan-earring-extension: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidHomotopyExtension.Space :=
    TopologyByExample.RigidHomotopyExtension.rigid
-- rigid-fan-earring-extension: semilocally-simply-connected = false
example : ¬(TopologyByExample.LocalHomotopy.SemiSimple (TopologyByExample.RigidHomotopyExtension.Space)) :=
    TopologyByExample.RigidHomotopyExtension.not_semiSimple
-- rigid-fan-earring-extension: t1 = false
example : ¬(T1Space TopologyByExample.RigidHomotopyExtension.Space) :=
    TopologyByExample.RigidHomotopyExtension.not_t1
-- rigid-fan-earring-extension: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.RigidHomotopyExtension.Space) :=
    TopologyByExample.RigidHomotopyExtension.not_torsionFreeHomology
-- rigid-fan-earring-extension: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.RigidHomotopyExtension.Space) :=
    TopologyByExample.RigidHomotopyExtension.not_trivialFirstHomology
-- Condition nonempty of rigid-fan-earring-extension
example : Nonempty TopologyByExample.RigidHomotopyExtension.Space :=
    inferInstance
-- rigid-tree-naturals-continuum-power
noncomputable example : TopologicalSpace TopologyByExample.RigidTreeAttachment.Power := inferInstance
-- rigid-tree-naturals-continuum-power: cardinality-at-most-c = false
example : ¬(Cardinal.mk TopologyByExample.RigidTreeAttachment.Power ≤ Cardinal.continuum) :=
    fun h => absurd h (not_le_of_gt TopologyByExample.RigidTreeAttachment.Power.continuum_lt)
-- rigid-tree-naturals-continuum-power: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RigidTreeAttachment.Power) :=
    TopologyByExample.RigidTreeAttachment.Power.not_countablyMetacompact
-- rigid-tree-naturals-continuum-power: hereditarily-separable = false
example : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.RigidTreeAttachment.Power) :=
    TopologyByExample.RigidTreeAttachment.Power.not_hereditarilySeparable
-- rigid-tree-naturals-continuum-power: normal = false
example : ¬(NormalSpace TopologyByExample.RigidTreeAttachment.Power) :=
    TopologyByExample.RigidTreeAttachment.Power.not_normal
-- rigid-tree-naturals-continuum-power: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RigidTreeAttachment.Power) :=
    TopologyByExample.RigidTreeAttachment.Power.not_pseudocompact
-- rigid-tree-naturals-continuum-power: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidTreeAttachment.Power :=
    inferInstance
-- rigid-tree-naturals-continuum-power: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.RigidTreeAttachment.Power :=
    inferInstance
-- rigid-tree-naturals-continuum-power: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidTreeAttachment.Power) :=
    TopologyByExample.RigidTreeAttachment.Power.not_weaklyLocallyCompact
-- rigid-tree-naturals-continuum-power: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.RigidTreeAttachment.Power :=
    inferInstance
-- rigid-tree-naturals-continuum-power: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.RigidTreeAttachment.Power, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.TreeLayer.extent_power))
-- rigid-tree-naturals-continuum-power: gdelta-points = false
example : ¬(∀ x : TopologyByExample.RigidTreeAttachment.Power, IsGδ ({x} : Set TopologyByExample.RigidTreeAttachment.Power)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.TreeLayer.pseudocharacter_power)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- rigid-tree-naturals-continuum-power: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RigidTreeAttachment.Power) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.TreeLayer.tightness_power))
-- rigid-tree-naturals-continuum-power: countable-pi-weight = false
example : ¬(TopologyByExample.CountablePiWeight TopologyByExample.RigidTreeAttachment.Power) :=
    mt TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_power_lower))
-- rigid-tree-naturals-continuum-power: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.RigidTreeAttachment.Power = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.TreeLayer.size_power
-- Condition nonempty of rigid-tree-naturals-continuum-power
example : Nonempty TopologyByExample.RigidTreeAttachment.Power :=
    ⟨TopologyByExample.RigidTreeAttachment.Space.tree []⟩
-- sequential-fan
noncomputable example : TopologicalSpace TopologyByExample.SequentialFan := inferInstance
-- sequential-fan: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace TopologyByExample.SequentialFan :=
    TopologyByExample.SequentialFan.instAlmostDiscreteSpace
-- sequential-fan: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.SequentialFan) :=
    TopologyByExample.Alpha.sequentialFan
-- sequential-fan: countable-k-network = true
example : TopologyByExample.CountableKNetwork TopologyByExample.SequentialFan :=
    TopologyByExample.SequentialFan.countableKNetwork
-- sequential-fan: countable = true
example : Countable TopologyByExample.SequentialFan :=
    inferInstance
-- sequential-fan: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.SequentialFan) :=
    TopologyByExample.SequentialFan.not_firstCountableTopology
-- sequential-fan: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.SequentialFan :=
    TopologyByExample.SequentialFan.instFrechetUrysohnSpace
-- sequential-fan: hemicompact = true
example : TopologyByExample.CompactTests.Hemicompact TopologyByExample.SequentialFan :=
    TopologyByExample.CompactTests.sequentialFan
-- sequential-fan: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.SequentialFan :=
    TopologyByExample.SequentialFan.instZeroDimensionalSpace
-- Result sequential-fan/compact-sets: Compact subsets meet finitely many spines
noncomputable example := @TopologyByExample.SequentialFan.exists_spine_bound_of_isCompact
assert_standard_axioms TopologyByExample.SequentialFan.exists_spine_bound_of_isCompact
-- Condition nonempty of sequential-fan
example : Nonempty TopologyByExample.SequentialFan :=
    inferInstance
-- sharp-layered-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.SharpLayeredSpace.X := inferInstance
-- sharp-layered-space: abelian-homeomorphism-group = false
example : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.SharpLayeredSpace.X) :=
    TopologyByExample.Spaces.SharpLayeredSpace.noncomm
-- sharp-layered-space: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.Spaces.SharpLayeredSpace.X :=
    inferInstance
-- sharp-layered-space: anticompact = false
example : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Spaces.SharpLayeredSpace.X) :=
    TopologyByExample.TailCleanup2MainClosures.sharpLayered_not_anticompactSpace
-- sharp-layered-space: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.Spaces.SharpLayeredSpace.X :=
    TopologyByExample.TailCleanup2MainClosures.sharpLayered_coherentSpace
-- sharp-layered-space: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.SharpLayeredSpace.X) :=
    TopologyByExample.Spaces.SharpLayeredSpace.not_compactOpenHomeoGroup
-- sharp-layered-space: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.Spaces.SharpLayeredSpace.X) :=
    TopologyByExample.TailCleanup2MainClosures.sharpLayered_not_completelyNormalSpace
-- sharp-layered-space: countable = true
example : Countable TopologyByExample.Spaces.SharpLayeredSpace.X :=
    TopologyByExample.Spaces.SharpLayeredSpace.countable
-- sharp-layered-space: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.Spaces.SharpLayeredSpace.X :=
    TopologyByExample.Spaces.SharpLayeredSpace.hyperconnected
-- sharp-layered-space: t0 = true
example : T0Space TopologyByExample.Spaces.SharpLayeredSpace.X :=
    TopologyByExample.Spaces.SharpLayeredSpace.t0Space
-- sharp-layered-space: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.SharpLayeredSpace.X :=
    TopologyByExample.Spaces.SharpLayeredSpace.ultraconnected
-- sharp-layered-space: uniquely-homogeneous = true
example : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.SharpLayeredSpace.X :=
    TopologyByExample.Spaces.SharpLayeredSpace.unique
-- suslin-line
noncomputable example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) := inferInstance
-- suslin-line: cardinality-c = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) = Cardinal.continuum :=
    by exact TopologyByExample.SuslinLine.cardinality_continuum required_pos_binary_2d_souslin_2d_tree
-- suslin-line: compact = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(CompactSpace (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree)) :=
    by exact TopologyByExample.SuslinLine.not_compactSpace required_pos_binary_2d_souslin_2d_tree
-- suslin-line: connected = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- suslin-line: has-countable-dispersion-set = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.suslinLine_not_hasCountableDispersionSet required_pos_binary_2d_souslin_2d_tree
-- suslin-line: linearly-orderable = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree), @OrderTopology (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) _ o.toPreorder :=
    by exact ⟨inferInstance, inferInstance⟩
-- suslin-line: perfectly-normal = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- suslin-line: separable = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree)) :=
    by exact TopologyByExample.SuslinLine.not_separableSpace required_pos_binary_2d_souslin_2d_tree
-- suslin-line: sigma-compact = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : SigmaCompactSpace (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- suslin-line: totally-path-disconnected = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- suslin-line: weakly-locally-compact = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : WeaklyLocallyCompactSpace (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) :=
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
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- Condition nontrivial of suslin-line
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nontrivial (TopologyByExample.SuslinLine.Space required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- swingle-scott-global
noncomputable example : TopologicalSpace TopologyByExample.SwingleScottGlobal := inferInstance
-- swingle-scott-global: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.SwingleScottGlobal :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.anticompactSpace
-- swingle-scott-global: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.SwingleScottGlobal :=
    TopologyByExample.SwingleScottGlobal.biconnectedSpace
-- swingle-scott-global: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.SwingleScottGlobal ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.cardinalityAtMostTwoToContinuum
-- swingle-scott-global: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.SwingleScottGlobal = Cardinal.continuum) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.not_cardinalityContinuum
-- swingle-scott-global: countable-chain-condition = true
example : ∀ S : Set (Set TopologyByExample.SwingleScottGlobal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.countableChainCondition
-- swingle-scott-global: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SwingleScottGlobal :=
    TopologyByExample.SwingleScottGlobal.countablyMetacompactSpace
-- swingle-scott-global: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SwingleScottGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.not_countablyParacompactSpace
-- swingle-scott-global: functionally-hausdorff = false
example : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SwingleScottGlobal) :=
    TopologyByExample.SwingleScottGlobal.not_functionallyHausdorffSpace
-- swingle-scott-global: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SwingleScottGlobal) :=
    TopologyByExample.SwingleScottGlobal.not_hasDispersionPoint
-- swingle-scott-global: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.SwingleScottGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.not_metacompactSpace
-- swingle-scott-global: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SwingleScottGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.not_pseudocompactSpace
-- swingle-scott-global: regular = false
example : ¬(RegularSpace TopologyByExample.SwingleScottGlobal) :=
    TopologyByExample.SwingleScottGlobal.not_regularSpace
-- swingle-scott-global: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.SwingleScottGlobal)) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.not_secondCategory
-- swingle-scott-global: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.SwingleScottGlobal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleScottGlobal.not_semiregularSpace
-- swingle-scott-global: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.SwingleScottGlobal) :=
    TopologyByExample.SwingleScottGlobal.not_stronglyConnectedSpace
-- swingle-scott-global: urysohn = true
example : T25Space TopologyByExample.SwingleScottGlobal :=
    TopologyByExample.SwingleScottGlobal.t25Space
-- Condition nonempty of swingle-scott-global
example : Nonempty TopologyByExample.SwingleScottGlobal :=
    TopologyByExample.SwingleScottGlobal.nonempty
-- Condition nontrivial of swingle-scott-global
example : Nontrivial TopologyByExample.SwingleScottGlobal :=
    TopologyByExample.SwingleScottGlobal.nontrivial
-- three-sphere
noncomputable example : TopologicalSpace TopologyByExample.ThreeSphere := inferInstance
-- three-sphere: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ThreeSphere :=
    TopologyByExample.CWManifolds.threeSphere_admitsTopologicalGroupStructure
-- three-sphere: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.ThreeSphere) :=
    TopologyByExample.CWManifolds.threeSphere_not_aspherical
-- three-sphere: compact = true
example : CompactSpace TopologyByExample.ThreeSphere :=
    TopologyByExample.CWManifolds.threeSphere_compactSpace
-- three-sphere: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.ThreeSphere :=
    TopologyByExample.CWManifolds.threeSphere_cwComplexSpace
-- three-sphere: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.ThreeSphere) :=
    TopologyByExample.CWManifolds.threeSphere_not_dimAtMostOne
-- three-sphere: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.ThreeSphere :=
    TopologyByExample.CWManifolds.threeSphere_eulerCharacteristicZero
-- three-sphere: finitely-generated-homology = true
example : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.ThreeSphere :=
    TopologyByExample.CWManifolds.threeSphere_finitelyGeneratedHomology
-- three-sphere: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreeSphere) :=
    TopologyByExample.CWManifolds.threeSphere_not_homeomorphismFixedPointProperty
-- three-sphere: simply-connected = true
example : SimplyConnectedSpace TopologyByExample.ThreeSphere :=
    TopologyByExample.CWManifolds.threeSphere_simplyConnected
-- three-sphere: strongly-locally-homogeneous = true
example : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.ThreeSphere :=
    TopologyByExample.CWManifolds.threeSphere_stronglyLocallyHomogeneous
-- three-sphere: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.ThreeSphere :=
    TopologyByExample.CWManifolds.threeSphere_torsionFreeHomology
-- Condition nonempty of three-sphere
example : Nonempty TopologyByExample.ThreeSphere :=
    inferInstance
-- toronto-rows
noncomputable example : TopologicalSpace TopologyByExample.TorontoRows.Space := inferInstance
-- toronto-rows: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.TorontoRows.Space) :=
    TopologyByExample.TorontoRows.not_alpha_four
-- toronto-rows: t1 = true
example : T1Space TopologyByExample.TorontoRows.Space :=
    inferInstance
-- toronto-rows: toronto = true
example : TopologyByExample.TorontoSpace TopologyByExample.TorontoRows.Space :=
    TopologyByExample.TorontoRows.toronto
-- Result toronto-rows/cardinality: Cardinality of the union of the rows
noncomputable example := @TopologyByExample.TorontoRows.size
assert_standard_axioms TopologyByExample.TorontoRows.size
-- Result toronto-rows/convergence: Convergence and the number of occupied rows
noncomputable example := @TopologyByExample.TorontoRows.converges_iff
assert_standard_axioms TopologyByExample.TorontoRows.converges_iff
-- Condition nonempty of toronto-rows
example : Nonempty TopologyByExample.TorontoRows.Space :=
    inferInstance
-- Condition nontrivial of toronto-rows
example : Nontrivial TopologyByExample.TorontoRows.Space :=
    inferInstance
-- ultrafilter-baire-extension
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterBaireExtension := inferInstance
-- ultrafilter-baire-extension: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterBaireExtension :=
    TopologyByExample.UltrafilterBaireExtension.biconnectedSpace
-- ultrafilter-baire-extension: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterBaireExtension) :=
    TopologyByExample.UltrafilterBaireExtension.not_hasDispersionPoint
-- ultrafilter-baire-extension: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.UltrafilterBaireExtension) :=
    TopologyByExample.UltrafilterBaireExtension.not_homogeneousSpace
-- ultrafilter-baire-extension: lindelof = true
example : LindelofSpace TopologyByExample.UltrafilterBaireExtension :=
    TopologyByExample.UltrafilterBaireExtension.lindelofSpace
-- ultrafilter-baire-extension: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.UltrafilterBaireExtension :=
    TopologyByExample.UltrafilterBaireExtension.locallyConnectedSpace
-- ultrafilter-baire-extension: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.UltrafilterBaireExtension :=
    TopologyByExample.UltrafilterBaireExtension.separableSpace
-- ultrafilter-baire-extension: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.UltrafilterBaireExtension) :=
    TopologyByExample.UltrafilterBaireExtension.not_sigmaCompactSpace
-- ultrafilter-baire-extension: t1 = true
example : T1Space TopologyByExample.UltrafilterBaireExtension :=
    TopologyByExample.UltrafilterBaireExtension.t1Space
-- ultrafilter-baire-extension: t2 = false
example : ¬(T2Space TopologyByExample.UltrafilterBaireExtension) :=
    TopologyByExample.UltrafilterBaireExtension.not_t2Space
-- ultrafilter-baire-extension: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.UltrafilterBaireExtension) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.ultraBaire_piCharacter))
-- ultrafilter-baire-extension: countable-network = true
example : TopologyByExample.CountableNetwork TopologyByExample.UltrafilterBaireExtension :=
    TopologyByExample.Cardinals.networkWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.ultraBaire_networkWeight (TopologyByExample.Cardinals.aleph0_le_networkWeight _))
-- ultrafilter-baire-extension: gdelta-points = true
example : ∀ x : TopologyByExample.UltrafilterBaireExtension, IsGδ ({x} : Set TopologyByExample.UltrafilterBaireExtension) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.ultraBaire_pseudocharacter (TopologyByExample.Cardinals.aleph0_le_pseudocharacter _))
-- ultrafilter-baire-extension: cardinality-c = true
example : Cardinal.mk TopologyByExample.UltrafilterBaireExtension = Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.ultraBaire_size
-- ultrafilter-baire-extension: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.UltrafilterBaireExtension :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.ultraBaire_weight.trans (TopologyByExample.Cardinals.Standard.hyperCharacter_le_continuum))
-- Condition nonempty of ultrafilter-baire-extension
example : Nonempty TopologyByExample.UltrafilterBaireExtension :=
    inferInstance
-- Condition nontrivial of ultrafilter-baire-extension
example : Nontrivial TopologyByExample.UltrafilterBaireExtension :=
    TopologyByExample.UltrafilterBaireExtension.nontrivial
-- ultrafilter-corkscrew-tree-non-urysohn
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn := inferInstance
-- ultrafilter-corkscrew-tree-non-urysohn: baire = false
example : ¬(BaireSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.not_baireSpace
-- ultrafilter-corkscrew-tree-non-urysohn: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.biconnectedSpace
-- ultrafilter-corkscrew-tree-non-urysohn: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.DispersionCardinality.nonUrysohnTree_card
-- Case 1 of ultrafilter-corkscrew-tree-non-urysohn/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.DispersionCardinality.nonUrysohnTree_card
-- Case 2 of ultrafilter-corkscrew-tree-non-urysohn/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.DispersionCardinality.nonUrysohnTree_card
-- Case 1 of ultrafilter-corkscrew-tree-non-urysohn/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.DispersionCardinality.nonUrysohnTree_card
-- Case 2 of ultrafilter-corkscrew-tree-non-urysohn/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.DispersionCardinality.nonUrysohnTree_card
-- ultrafilter-corkscrew-tree-non-urysohn: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohn_not_ccc
-- ultrafilter-corkscrew-tree-non-urysohn: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohn_not_countablyTightSpace
-- ultrafilter-corkscrew-tree-non-urysohn: countable = false
example : ¬(Countable TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.DispersionCardinality.nonUrysohnTree_not_countable
-- ultrafilter-corkscrew-tree-non-urysohn: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.countablyMetacompactSpace
-- ultrafilter-corkscrew-tree-non-urysohn: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohn_not_countablyParacompactSpace
-- ultrafilter-corkscrew-tree-non-urysohn: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.not_firstCountableTopology
-- ultrafilter-corkscrew-tree-non-urysohn: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohn_hasCountableDispersionSet
-- ultrafilter-corkscrew-tree-non-urysohn: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.not_hasDispersionPoint
-- ultrafilter-corkscrew-tree-non-urysohn: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    TopologyByExample.UltrafilterCorkscrewTree.homeomorphismFixedPointProperty
-- ultrafilter-corkscrew-tree-non-urysohn: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.not_homogeneousSpace
-- ultrafilter-corkscrew-tree-non-urysohn: lindelof = false
example : ¬(LindelofSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.not_lindelofSpace
-- ultrafilter-corkscrew-tree-non-urysohn: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohn_not_metacompactSpace
-- ultrafilter-corkscrew-tree-non-urysohn: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn)) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohn_not_secondCategory
-- ultrafilter-corkscrew-tree-non-urysohn: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohn_semiregularSpace
-- ultrafilter-corkscrew-tree-non-urysohn: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.not_separableSpace
-- ultrafilter-corkscrew-tree-non-urysohn: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.CorkscrewMillerMainClosures.uctNonUrysohn_not_sequentiallyDiscreteSpace
-- ultrafilter-corkscrew-tree-non-urysohn: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.stronglyConnectedSpace
-- ultrafilter-corkscrew-tree-non-urysohn: subsingleton = false
example : ¬(Subsingleton TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.not_subsingleton
-- ultrafilter-corkscrew-tree-non-urysohn: t2 = true
example : T2Space TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.t2Space
-- ultrafilter-corkscrew-tree-non-urysohn: urysohn = false
example : ¬(T25Space TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn) :=
    TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn.not_t25Space
-- Result ultrafilter-corkscrew-tree-non-urysohn/cardinality: Cardinality
noncomputable example := @TopologyByExample.DispersionCardinality.nonUrysohnTree_card
assert_standard_axioms TopologyByExample.DispersionCardinality.nonUrysohnTree_card
-- Condition nonempty of ultrafilter-corkscrew-tree-non-urysohn
example : Nonempty TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    inferInstance
-- Condition nontrivial of ultrafilter-corkscrew-tree-non-urysohn
example : Nontrivial TopologyByExample.UltrafilterCorkscrewTreeNonUrysohn :=
    inferInstance
-- uncountable-bouquet
noncomputable example : TopologicalSpace TopologyByExample.UncountableBouquet := inferInstance
-- uncountable-bouquet: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_abelianFundamentalGroupSpace
-- uncountable-bouquet: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.UncountableBouquet :=
    TopologyByExample.UncountableBouquet.asphericalSpace
-- uncountable-bouquet: cardinality-c = true
example : Cardinal.mk TopologyByExample.UncountableBouquet = Cardinal.continuum :=
    TopologyByExample.TailCleanup2MainClosures.uncountableBouquet_cardinalityContinuum
-- uncountable-bouquet: compact-open-homeo-group = true
example : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.UncountableBouquet :=
    TopologyByExample.UncountableBouquet.compactOpenHomeoGroup
-- uncountable-bouquet: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.UncountableBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CWComplexes.uncountableBouquet_not_ccc
-- uncountable-bouquet: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.UncountableBouquet :=
    TopologyByExample.UncountableBouquet.cwComplexSpace
-- uncountable-bouquet: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace TopologyByExample.UncountableBouquet :=
    TopologyByExample.UncountableBouquet.dimAtMostOneSpace
-- uncountable-bouquet: euler-characteristic-zero = false
example : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_eulerCharacteristicZeroSpace
-- uncountable-bouquet: finitely-generated-fundamental-group = false
example : ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_finitelyGeneratedFundamentalGroupSpace
-- uncountable-bouquet: finitely-generated-homology = false
example : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_finitelyGeneratedHomologySpace
-- uncountable-bouquet: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.UncountableBouquet :=
    TopologyByExample.UncountableBouquet.finitelyManyOrbitsSpace
-- uncountable-bouquet: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_fixedPointProperty
-- uncountable-bouquet: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.UncountableBouquet :=
    TopologyByExample.CWComplexes.bouquet_frechet
-- uncountable-bouquet: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.UncountableBouquet) :=
    TopologyByExample.TailCleanupMainClosures.uncountableBouquet_not_hasCountableDispersionSet
-- uncountable-bouquet: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.UncountableBouquet :=
    TopologyByExample.UncountableBouquet.homeomorphismFixedPointProperty
-- uncountable-bouquet: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_locallyCompactSpace
-- uncountable-bouquet: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.UncountableBouquet :=
    inferInstance
-- uncountable-bouquet: rationally-acyclic = false
example : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_rationallyAcyclicSpace
-- uncountable-bouquet: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_separableSpace
-- uncountable-bouquet: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.UncountableBouquet :=
    TopologyByExample.UncountableBouquet.torsionFreeFundamentalGroupSpace
-- uncountable-bouquet: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.UncountableBouquet :=
    TopologyByExample.UncountableBouquet.torsionFreeHomologySpace
-- uncountable-bouquet: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.UncountableBouquet) :=
    TopologyByExample.UncountableBouquet.not_trivialFirstHomologySpace
-- Condition nonempty of uncountable-bouquet
example : Nonempty TopologyByExample.UncountableBouquet :=
    inferInstance
-- unit-interval-scott
noncomputable example : TopologicalSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
-- unit-interval-scott: c-space = true
example : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace :=
    inferInstance
-- unit-interval-scott: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace :=
    inferInstance
-- unit-interval-scott: compact-open-basis = false
example : ¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace) :=
    TopologyByExample.UnitIntervalScottSpace.not_prespectralSpace
-- unit-interval-scott: compact = true
example : CompactSpace TopologyByExample.UnitIntervalScottSpace :=
    inferInstance
-- unit-interval-scott: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.UnitIntervalScottSpace :=
    TopologyByExample.unitIntervalScottSpace_completelyNormalSpace
-- unit-interval-scott: countable = false
example : ¬(Countable TopologyByExample.UnitIntervalScottSpace) :=
    TopologyByExample.UnitIntervalScottSpace.not_countable
-- unit-interval-scott: d-space = true
example : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace :=
    inferInstance
-- unit-interval-scott: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.UnitIntervalScottSpace) :=
    TopologyByExample.unitIntervalScottSpace_not_hasCountableDispersionSet
-- unit-interval-scott: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.UnitIntervalScottSpace :=
    TopologyByExample.UnitIntervalScottSpace.preirreducibleSpace
-- unit-interval-scott: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.UnitIntervalScottSpace :=
    TopologyByExample.unitIntervalScottSpace_locallyInjectivelyPathConnectedSpace
-- unit-interval-scott: noetherian = false
example : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.UnitIntervalScottSpace) :=
    TopologyByExample.UnitIntervalScottSpace.not_noetherianSpace
-- unit-interval-scott: second-countable = true
example : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace :=
    inferInstance
-- unit-interval-scott: t-d = false
example : ¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace) :=
    TopologyByExample.UnitIntervalScottSpace.not_tdSpace
-- unit-interval-scott: t0 = true
example : T0Space TopologyByExample.UnitIntervalScottSpace :=
    inferInstance
-- unit-interval-scott: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.UnitIntervalScottSpace :=
    TopologyByExample.UnitIntervalScottSpace.ultraconnectedSpace
-- Condition nonempty of unit-interval-scott
example : Nonempty TopologyByExample.UnitIntervalScottSpace :=
    inferInstance
-- van-mill-boolean-group
noncomputable example : TopologicalSpace TopologyByExample.VanMill.Carrier := inferInstance
-- van-mill-boolean-group: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.VanMill.Carrier :=
    inferInstance
-- van-mill-boolean-group: baire = true
example : BaireSpace TopologyByExample.VanMill.Carrier :=
    inferInstance
-- van-mill-boolean-group: compact-open-homeo-group = true
example : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.VanMill.Carrier :=
    inferInstance
-- van-mill-boolean-group: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.VanMill.Carrier) :=
    TopologyByExample.VanMill.not_hasCountableDispersionSet
-- van-mill-boolean-group: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.VanMill.Carrier :=
    inferInstance
-- van-mill-boolean-group: punctiform = true
example : TopologyByExample.PunctiformSpace TopologyByExample.VanMill.Carrier :=
    inferInstance
-- van-mill-boolean-group: second-countable = true
example : SecondCountableTopology TopologyByExample.VanMill.Carrier :=
    inferInstance
-- van-mill-boolean-group: uniquely-homogeneous = true
example : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.VanMill.Carrier :=
    inferInstance
-- van-mill-boolean-group: weakly-infinite-dimensional = false
example : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.VanMill.Carrier) :=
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
example : Nonempty TopologyByExample.VanMill.Carrier :=
    inferInstance
-- Condition nontrivial of van-mill-boolean-group
example : Nontrivial TopologyByExample.VanMill.Carrier :=
    inferInstance
-- warsaw-circle
noncomputable example : TopologicalSpace TopologyByExample.WarsawCircle := inferInstance
-- warsaw-circle: acyclic = true
example : TopologyByExample.AcyclicSpace TopologyByExample.WarsawCircle :=
    TopologyByExample.SatW1Warsaw.warsawCircle_acyclicSpace
-- warsaw-circle: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.WarsawCircle :=
    TopologyByExample.WarsawCircle.injectivelyPathConnectedSpace
-- warsaw-circle: compact = true
example : CompactSpace TopologyByExample.WarsawCircle :=
    TopologyByExample.WarsawCircle.instCompactSpace
-- warsaw-circle: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle :=
    TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
-- warsaw-circle: contractible = false
example : ¬(ContractibleSpace TopologyByExample.WarsawCircle) :=
    TopologyByExample.PolishSpaces.warsawCircle_not_contractible
-- warsaw-circle: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.WarsawCircle :=
    TopologyByExample.EuclideanEmbeddable.planar
-- warsaw-circle: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.WarsawCircle) :=
    TopologyByExample.PolishSpaces.warsawCircle_not_embeddableInRealLine
-- warsaw-circle: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.WarsawCircle :=
    TopologyByExample.HomeoGroups.SineOrbits.warsaw_finitelyManyOrbits
-- warsaw-circle: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle :=
    TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
-- warsaw-circle: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.WarsawCircle :=
    TopologyByExample.PolishSpaces.warsawCircle_hasCountableDispersionSet
-- warsaw-circle: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint TopologyByExample.WarsawCircle) :=
    TopologyByExample.CutMore.Warsaw.no_cut
-- warsaw-circle: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.WarsawCircle) :=
    TopologyByExample.PolishSpaces.warsawCircle_not_homogeneous
-- warsaw-circle: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) :=
    TopologyByExample.WarsawCircle.not_locallyConnectedSpace
-- warsaw-circle: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.WarsawCircle) :=
    TopologyByExample.PolishSpaces.warsawCircle_not_rigid
-- warsaw-circle: simply-connected = true
example : SimplyConnectedSpace TopologyByExample.WarsawCircle :=
    TopologyByExample.HomotopyMore.warsaw
-- warsaw-circle: weakly-locally-contractible = false
example : ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (TopologyByExample.WarsawCircle)) :=
    TopologyByExample.SatW1Warsaw.warsawCircle_not_weakLocalContractible
-- Condition nonempty of warsaw-circle
example : Nonempty TopologyByExample.WarsawCircle :=
    inferInstance
-- wilansky-ultrafilter-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space := inferInstance
-- wilansky-ultrafilter-space: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.DispersionCardinality.wilansky_le
-- wilansky-ultrafilter-space: cardinality-at-most-c = false
example : ¬(Cardinal.mk TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space ≤ Cardinal.continuum) :=
    TopologyByExample.DispersionCardinality.wilansky_not_le
-- wilansky-ultrafilter-space: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_coherent
-- wilansky-ultrafilter-space: compact = false
example : ¬(CompactSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.Spaces.WilanskyUltrafilterSpace.not_compact
-- wilansky-ultrafilter-space: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_countablyTight
-- wilansky-ultrafilter-space: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_countablyMetacompact
-- wilansky-ultrafilter-space: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_not_countablyParacompact
-- wilansky-ultrafilter-space: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_not_extremallyDisconnected
-- wilansky-ultrafilter-space: kc-space = false
example : ¬(TopologyByExample.KCSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.EmbeddedDoubleLimits.wilansky
-- wilansky-ultrafilter-space: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_not_locallyRelativelyCompact
-- wilansky-ultrafilter-space: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_not_metacompact
-- wilansky-ultrafilter-space: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.Spaces.WilanskyUltrafilterSpace.not_paracompactSpace
-- wilansky-ultrafilter-space: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_pseudocompact
-- wilansky-ultrafilter-space: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    TopologyByExample.ScatteredGaps.wilansky
-- wilansky-ultrafilter-space: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_not_semiregular
-- wilansky-ultrafilter-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    TopologyByExample.Spaces.WilanskyUltrafilterSpace.separable
-- wilansky-ultrafilter-space: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_not_sequentiallyDiscrete
-- wilansky-ultrafilter-space: t2 = false
example : ¬(T2Space TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.Spaces.WilanskyUltrafilterSpace.not_t2
-- wilansky-ultrafilter-space: unique-sequential-limits = true
example : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    TopologyByExample.Spaces.WilanskyUltrafilterSpace.unique
-- wilansky-ultrafilter-space: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_weaklyLocallyCompact
-- wilansky-ultrafilter-space: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.wilansky_character.ge))
-- wilansky-ultrafilter-space: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.wilansky_extent))
-- wilansky-ultrafilter-space: gdelta-points = true
example : ∀ x : TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space, IsGδ ({x} : Set TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.wilansky_pseudocharacter (TopologyByExample.Cardinals.aleph0_le_pseudocharacter _))
-- wilansky-ultrafilter-space: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.wilansky_size
-- Result wilansky-ultrafilter-space/cardinality: Cardinality
noncomputable example := @TopologyByExample.DispersionCardinality.wilansky_card
assert_standard_axioms TopologyByExample.DispersionCardinality.wilansky_card
-- Condition nonempty of wilansky-ultrafilter-space
example : Nonempty TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space :=
    ⟨Sum.inl 0⟩

end TopologyByExample.Generated.ContentCheck.Spaces01
