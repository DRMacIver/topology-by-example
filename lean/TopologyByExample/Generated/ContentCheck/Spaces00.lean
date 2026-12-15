/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.Bases
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.CountableSpread
public import TopologyByExample.Cardinals.StandardCountRationals
public import TopologyByExample.Cardinals.StandardCubeValues
public import TopologyByExample.Cardinals.StandardFanOrder
public import TopologyByExample.Cardinals.StandardFanTrue
public import TopologyByExample.Cardinals.StandardMixedProducts
public import TopologyByExample.Cardinals.StandardNovakCofinite
public import TopologyByExample.Cardinals.StandardOrdinalFan
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.Cardinals.StandardSecondCountable
public import TopologyByExample.Cardinals.StandardSequentialFan
public import TopologyByExample.Cardinals.StandardSimpleProducts
public import TopologyByExample.Cardinals.StandardStoneHyper
public import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.AsymmetricBaireMillerSet
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BasicSeparation
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BiconnectedGroups.Example
public import TopologyByExample.Spaces.BiconnectedGroups.Submetrizable
public import TopologyByExample.Spaces.BranchSpace
public import TopologyByExample.Spaces.BucketHandle
public import TopologyByExample.Spaces.BucketHandleArcs
public import TopologyByExample.Spaces.CWCylinderExamples
public import TopologyByExample.Spaces.CWKleinAttachments
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementChart
public import TopologyByExample.Spaces.ClosureComplementComplement
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.ClosureComplementSubsets
public import TopologyByExample.Spaces.CoarseSeparation
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.ContinuumCubeProducts
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.CountableScottLattice
public import TopologyByExample.Spaces.CubeCovering
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteErdosStars
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionCardinality
public import TopologyByExample.Spaces.DispersionTailSolomonScattered
public import TopologyByExample.Spaces.DyadicL2Group
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Spaces.EllentuckAlmostDisjoint
public import TopologyByExample.Spaces.EllentuckBaire
public import TopologyByExample.Spaces.EllentuckCompactness
public import TopologyByExample.Spaces.EllentuckNormality
public import TopologyByExample.Spaces.FragaRodriguesWallace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.IncidenceActions
public import TopologyByExample.Spaces.IncidenceBases
public import TopologyByExample.Spaces.IncidenceExamples
public import TopologyByExample.Spaces.IncidenceTopology
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.KannanHausdorff
public import TopologyByExample.Spaces.KannanPropagation
public import TopologyByExample.Spaces.KannanSpace
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
public import TopologyByExample.Spaces.KuleszaComplete
public import TopologyByExample.Spaces.KuleszaComposition
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.ManyChainsTop
public import TopologyByExample.Spaces.ManyChainsTop.Basic
public import TopologyByExample.Spaces.MillerDiamondCompactAttachment
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.ModifiedTelophase
public import TopologyByExample.Spaces.NiemytzkiOver
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.NovakCofiniteExtension
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpcRationalsSquare
public import TopologyByExample.Spaces.OpcSequentialFan
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.OrdinalFan
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.PrimeIdealTopology
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RationalKTopology
public import TopologyByExample.Spaces.RationalsPower
public import TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealcompactBetaBouquet
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.RigidTreeExtensions
public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.ScatteredOmegaOneInterval
public import TopologyByExample.Spaces.ScatteredOmegaOneNatTail
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SingleUltrafilter
public import TopologyByExample.Spaces.SolomonVariant
public import TopologyByExample.Spaces.SolomonVariantDouble
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.SpecialLuzinMenger
public import TopologyByExample.Spaces.SpecialLuzinSpace
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StarMetrization
public import TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BridgeClassical
public import TopologyByExample.Theorems.BridgeClassicalProfiles
public import TopologyByExample.Theorems.BridgeTreeHomeoFixed
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CantorDoubleLimits
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClopenHomeoGroup
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactParacompactProfiles
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CompletelyNormalCoherent
public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtentEmbeddings
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverMore
public import TopologyByExample.Theorems.CoverMorePara
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DensePointMetacompact
public import TopologyByExample.Theorems.DenseTraceBiconnected
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DiscreteExtentExamples
public import TopologyByExample.Theorems.DispersionFedorchukMainClosures
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EllentuckCountableMetacompactness
public import TopologyByExample.Theorems.EllentuckMetacompact
public import TopologyByExample.Theorems.EllentuckVanDouwen
public import TopologyByExample.Theorems.EndomorphismMore
public import TopologyByExample.Theorems.EndomorphismSeries
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtensionDispersion
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FamilyMainClosures
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FixedFree
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FixedPlanes
public import TopologyByExample.Theorems.FixedPointProperty
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomogeneousMore
public import TopologyByExample.Theorems.HomogeneousMoreArithmetic
public import TopologyByExample.Theorems.HomogeneousMoreNegative
public import TopologyByExample.Theorems.HomotopyMore
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedMore
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalMoreCompact
public import TopologyByExample.Theorems.LocalMoreMetric
public import TopologyByExample.Theorems.LocalMoreRays
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster5MainClosures
public import TopologyByExample.Theorems.MediumCluster8MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MiscMoreEmbedding
public import TopologyByExample.Theorems.MiscMoreOrder
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleLimits
public import TopologyByExample.Theorems.MultipleOriginArcs
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.NetworkSquare
public import TopologyByExample.Theorems.NetworkValues
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NewHelperBaseMainClosures
public import TopologyByExample.Theorems.NiemytzkiNonMetaLindelof
public import TopologyByExample.Theorems.NormalityObstructions
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpacesMainClosures
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderMoreUpper
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OverlappingIntervalArcs
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.ParticularPointTopologies
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PointedIrrationalMetacompact
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PrimeIdealBiconnected
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealCardinalities
public import TopologyByExample.Theorems.RealEmbeddings
public import TopologyByExample.Theorems.RealLineIllustrations
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.ResidualContinuumCardinalities
public import TopologyByExample.Theorems.ScatteredGaps
public import TopologyByExample.Theorems.ScottCompleteLattice
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SigmaProductNormality
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalities
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SorgenfreyPerfectPlane
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TailCleanup2MainClosures
public import TopologyByExample.Theorems.TailCleanupMainClosures
public import TopologyByExample.Theorems.TangentDiscArcs
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.UpperPlaneMetacompactExamples
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical spaces, families, and values (shard 00)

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

namespace TopologyByExample.Generated.ContentCheck.Spaces00

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- incidence-spaces: Incidence spaces of groups
noncomputable example (M : TopologyByExample.Spaces.Incidence.Model) : TopologicalSpace (TopologyByExample.Spaces.Incidence.Model.X M) := inferInstance
-- Family value incidence-spaces/abelian-homeomorphism-group: abelian-homeomorphism-group = true when abelian
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) :
    TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X M) :=
    TopologyByExample.Spaces.Incidence.Model.comm M h_abelian
-- Family value incidence-spaces/bihomogeneous: bihomogeneous = true when boolean
example (M : TopologyByExample.Spaces.Incidence.Model) (h_boolean : ∀ x : M.G, x⁻¹ = x) :
    TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X M) :=
    TopologyByExample.Spaces.Incidence.bihomogeneous h_boolean
-- Family value incidence-spaces/compact-open-homeo-group: compact-open-homeo-group = true
example (M : TopologyByExample.Spaces.Incidence.Model) :
    TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X M) :=
    TopologyByExample.Spaces.Incidence.compactOpen M.sharp
-- Family value incidence-spaces/countable: countable = true
example (M : TopologyByExample.Spaces.Incidence.Model) :
    Countable (TopologyByExample.Spaces.Incidence.Model.X M) :=
    inferInstance
-- Family value incidence-spaces/hyperconnected: hyperconnected = true
example (M : TopologyByExample.Spaces.Incidence.Model) :
    PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X M) :=
    TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc
-- Family value incidence-spaces/noetherian: noetherian = true
example (M : TopologyByExample.Spaces.Incidence.Model) :
    TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X M) :=
    TopologyByExample.Spaces.Incidence.noetherian
-- Family value incidence-spaces/not-abelian-homeomorphism-group: abelian-homeomorphism-group = false when nonabelian
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) :
    ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X M)) :=
    TopologyByExample.Spaces.Incidence.Model.noncomm M h_nonabelian
-- Family value incidence-spaces/not-biconnected: biconnected = false
example (M : TopologyByExample.Spaces.Incidence.Model) :
    ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X M)) :=
    TopologyByExample.FamilyMainClosures.incidence_not_biconnectedSpace
-- Family value incidence-spaces/not-bihomogeneous: bihomogeneous = false when nonboolean
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonboolean : ∃ x : M.G, x⁻¹ ≠ x) :
    ¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X M)) :=
    TopologyByExample.Spaces.Incidence.Model.nonbool M h_nonboolean
-- Family value incidence-spaces/not-finite: finite = false
example (M : TopologyByExample.Spaces.Incidence.Model) :
    ¬(Finite (TopologyByExample.Spaces.Incidence.Model.X M)) :=
    TopologyByExample.Spaces.Incidence.Model.not_finite M
-- Family value incidence-spaces/not-torsion-homeomorphism-group: torsion-homeomorphism-group = false when nontorsion
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    ¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X M)) :=
    TopologyByExample.Spaces.Incidence.Model.aperiodic M h_nontorsion
-- Family value incidence-spaces/second-countable: second-countable = true
example (M : TopologyByExample.Spaces.Incidence.Model) :
    SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X M) :=
    TopologyByExample.Spaces.Incidence.second M.S
-- Family value incidence-spaces/t1: t1 = true
example (M : TopologyByExample.Spaces.Incidence.Model) :
    T1Space (TopologyByExample.Spaces.Incidence.Model.X M) :=
    inferInstance
-- Family value incidence-spaces/torsion-homeomorphism-group: torsion-homeomorphism-group = true when torsion
example (M : TopologyByExample.Spaces.Incidence.Model) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X M) :=
    TopologyByExample.Spaces.Incidence.torsion M.sharp h_torsion
-- Family value incidence-spaces/uniquely-homogeneous: uniquely-homogeneous = true
example (M : TopologyByExample.Spaces.Incidence.Model) :
    TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X M) :=
    TopologyByExample.Spaces.Incidence.unique M.sharp
-- particular-point-topologies: Particular point topologies
noncomputable example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] : TopologicalSpace (TopologyByExample.ClosedExtension X) := inferInstance
-- Implication in particular-point-topologies: uncountable implies infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] : Infinite X :=
    inferInstance
-- Family value particular-point-topologies/alexandrov: alexandrov = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    AlexandrovDiscrete (TopologyByExample.ClosedExtension X) :=
    inferInstance
-- Family value particular-point-topologies/anticompact: anticompact = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.AnticompactSpace (TopologyByExample.ClosedExtension X) :=
    TopologyByExample.FamilyMainClosures.particularPoint_anticompactSpace
-- Family value particular-point-topologies/at-least-three-points: at-least-three-points = true when nontrivial
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_nontrivial : Nontrivial X] :
    3 ≤ Cardinal.mk (TopologyByExample.ClosedExtension X) :=
    TopologyByExample.SmallCardinalities.three_option (X := X)
-- Family value particular-point-topologies/countable: countable = true when countable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] :
    Countable (TopologyByExample.ClosedExtension X) :=
    inferInstance
-- Family value particular-point-topologies/door: door = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.DoorSpace (TopologyByExample.ClosedExtension X) :=
    TopologyByExample.ClosedExtension.doorSpace
-- Family value particular-point-topologies/finite: finite = true when finite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] :
    Finite (TopologyByExample.ClosedExtension X) :=
    inferInstance
-- Family value particular-point-topologies/fixed-point-property: fixed-point-property = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.FixedPointProperty (TopologyByExample.ClosedExtension X) :=
    TopologyByExample.ClosedExtension.fixedPointProperty
-- Family value particular-point-topologies/has-dispersion-point: has-dispersion-point = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension X) :=
    TopologyByExample.ClosedExtension.hasDispersionPoint_iff.mpr inferInstance
-- Family value particular-point-topologies/homeomorphism-fixed-point-property: homeomorphism-fixed-point-property = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension X) :=
    TopologyByExample.HomeoGroups.closedExtension_hfpp
-- Family value particular-point-topologies/hyperconnected: hyperconnected = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    PreirreducibleSpace (TopologyByExample.ClosedExtension X) :=
    inferInstance
-- Family value particular-point-topologies/infinite: finite = false when infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_infinite : Infinite X] :
    ¬(Finite (TopologyByExample.ClosedExtension X)) :=
    Infinite.not_finite
-- Family value particular-point-topologies/nonempty: nonempty = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    Nonempty (TopologyByExample.ClosedExtension X) :=
    inferInstance
-- Family value particular-point-topologies/not-countable-extent: countable-extent = false when uncountable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(∀ s : Set (TopologyByExample.ClosedExtension X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.ClosedExtension.not_countableExtent_of_discrete
-- Family value particular-point-topologies/not-countably-metacompact: countably-metacompact = false when infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_infinite : Infinite X] :
    ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension X)) :=
    TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite
-- Family value particular-point-topologies/not-limit-point-compact: limit-point-compact = false when infinite
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_infinite : Infinite X] :
    ¬(∀ s : Set (TopologyByExample.ClosedExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.ClosedExtension.not_limitPointCompact_of_discreteTopology
-- Family value particular-point-topologies/not-lindelof: lindelof = false when uncountable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(LindelofSpace (TopologyByExample.ClosedExtension X)) :=
    TopologyByExample.ClosedExtension.not_lindelofSpace_of_discreteTopology
-- Family value particular-point-topologies/not-ultraconnected: ultraconnected = false when nontrivial
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_nontrivial : Nontrivial X] :
    ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension X)) :=
    TopologyByExample.ClosedExtension.not_ultraconnectedSpace_of_discreteTopology
-- Family value particular-point-topologies/scattered: scattered = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension X) :=
    inferInstance
-- Family value particular-point-topologies/uncountable: countable = false when uncountable
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Countable (TopologyByExample.ClosedExtension X)) :=
    not_countable
-- Result particular-point-topologies/proper-closed-sets-discrete: Every closed set other than the whole space is discrete
noncomputable example := @TopologyByExample.ClosedExtension.discreteTopology_of_isClosed
assert_standard_axioms TopologyByExample.ClosedExtension.discreteTopology_of_isClosed
-- Result particular-point-topologies/compact-iff-finite: Compact exactly when there are finitely many ordinary points
noncomputable example := @TopologyByExample.ClosedExtension.compactSpace_iff_finite
assert_standard_axioms TopologyByExample.ClosedExtension.compactSpace_iff_finite
-- asymmetric-baire-miller-set
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.AsymmetricBaireMillerSet := inferInstance
-- asymmetric-baire-miller-set: baire = true
public theorem cert5a6e68d036b155c4 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : BaireSpace TopologyByExample.AsymmetricBaireMillerSet :=
    TopologyByExample.AsymmetricBaireMillerSet.baireSpace required_pos_ch
-- asymmetric-baire-miller-set: biconnected = true
public theorem cert311700b5beb7d815 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace TopologyByExample.AsymmetricBaireMillerSet :=
    TopologyByExample.AsymmetricBaireMillerSet.biconnectedSpace required_pos_ch
-- asymmetric-baire-miller-set: completely-metrizable = false
public theorem cert0f88027f56ee4921 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.AsymmetricBaireMillerSet) :=
    TopologyByExample.AsymmetricBaireMillerSet.not_isCompletelyMetrizableSpace required_pos_ch
-- asymmetric-baire-miller-set: has-countable-dispersion-set = true
public theorem certddc9a72f22bbc3e0 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet TopologyByExample.AsymmetricBaireMillerSet :=
    TopologyByExample.AsymmetricBaireMillerSet.hasCountableDispersionSet required_pos_ch
-- asymmetric-baire-miller-set: has-dispersion-point = false
public theorem certd700b8b23efd3cb5 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.AsymmetricBaireMillerSet) :=
    TopologyByExample.AsymmetricBaireMillerSet.not_hasDispersionPoint required_pos_ch
-- asymmetric-baire-miller-set: homogeneous = false
public theorem cert2ae27aace826c854 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.AsymmetricBaireMillerSet) :=
    TopologyByExample.AsymmetricBaireMillerSet.not_homogeneousSpace required_pos_ch
-- asymmetric-baire-miller-set: metrizable = true
public theorem cert084c5e3feee119f9 (_required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.MetrizableSpace TopologyByExample.AsymmetricBaireMillerSet :=
    TopologyByExample.AsymmetricBaireMillerSet.metrizableSpace
-- asymmetric-baire-miller-set: second-countable = true
public theorem cert55cc7081a051f7d1 (_required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology TopologyByExample.AsymmetricBaireMillerSet :=
    TopologyByExample.AsymmetricBaireMillerSet.secondCountableTopology
-- Condition nonempty of asymmetric-baire-miller-set
public theorem cert190720aec797897d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty TopologyByExample.AsymmetricBaireMillerSet :=
    TopologyByExample.AsymmetricBaireMillerSet.nonempty required_pos_ch
-- Condition nontrivial of asymmetric-baire-miller-set
public theorem certe63791ccd4dce5db (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial TopologyByExample.AsymmetricBaireMillerSet :=
    TopologyByExample.AsymmetricBaireMillerSet.nontrivial required_pos_ch
-- attached-dispersion-fan
noncomputable example : TopologicalSpace TopologyByExample.AttachedDispersionFan := inferInstance
-- attached-dispersion-fan: coherent = true
public theorem cert1d8f778dcc49c0ac : TopologyByExample.CoherentSpace TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.TailCleanup2MainClosures.attachedDispersionFan_coherentSpace
-- attached-dispersion-fan: completely-normal = true
public theorem cert13b7b75a487aa213 : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.AttachedDispersionFan.completelyNormalSpace
-- attached-dispersion-fan: has-closed-point = true
public theorem cert4c2187d62bd6a7c4 : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.AttachedDispersionFan.hasClosedPoint
-- attached-dispersion-fan: has-dispersion-point = true
public theorem cert3aca83ad69429c96 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.AttachedDispersionFan.hasDispersionPoint
-- attached-dispersion-fan: has-isolated-point = true
public theorem certb4eb26693b183086 : TopologyByExample.HasIsolatedPoint TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.AttachedDispersionFan.hasIsolatedPoint
-- attached-dispersion-fan: limit-point-compact = false
public theorem cert5ad55dd7913944e6 : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.AttachedDispersionFan.not_limitPointCompact
-- attached-dispersion-fan: locally-connected = false
public theorem certfba2c74bf116d442 : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
    TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
-- attached-dispersion-fan: paracompact = true
public theorem certfcf55d24c087e7a3 : ParacompactSpace TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.AttachedDispersionFan.paracompactSpace
-- attached-dispersion-fan: path-connected = false
public theorem certba52c4c69cc0cba3 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) :=
    TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
-- attached-dispersion-fan: scattered = false
public theorem certaabea59004c56689 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AttachedDispersionFan) :=
    TopologyByExample.AttachedDispersionFan.not_scatteredSpace
-- attached-dispersion-fan: second-countable = true
public theorem certf35552bb2a304e71 : SecondCountableTopology TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.AttachedDispersionFan.secondCountableTopology
-- attached-dispersion-fan: semiregular = true
public theorem cert4c220d6fac1bf119 : TopologyByExample.SemiregularSpace TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.AttachedDispersionFan.semiregularSpace
-- attached-dispersion-fan: sigma-compact = false
public theorem cert9338acbc3ab2d4b0 : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) :=
    TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
-- attached-dispersion-fan: strongly-connected = false
public theorem certa210376170a4fa94 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
    TopologyByExample.AttachedDispersionFan.not_stronglyConnectedSpace
-- attached-dispersion-fan: t0 = true
public theorem certbee8b10650332add : T0Space TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.AttachedDispersionFan.t0Space
-- attached-dispersion-fan: t1 = false
public theorem cert9f4b18bf3840c205 : ¬(T1Space TopologyByExample.AttachedDispersionFan) :=
    TopologyByExample.AttachedDispersionFan.not_t1Space
-- attached-dispersion-fan: weakly-locally-compact = false
public theorem cert7c40979b4ff4d5cf : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) :=
    TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
-- Condition nonempty of attached-dispersion-fan
public theorem cert8be206cc37f44b51 : Nonempty TopologyByExample.AttachedDispersionFan :=
    ⟨TopologyByExample.PointAttachment.point TopologyByExample.KnasterKuratowski.apexPt⟩
-- Condition nontrivial of attached-dispersion-fan
public theorem cert2ae2dacbd07a77c9 : Nontrivial TopologyByExample.AttachedDispersionFan :=
    by nontrivial_of_literal TopologyByExample.AttachedDispersionFan.not_t1Space
-- attached-knaster-omega-one-tychonoff-bouquet
noncomputable example : TopologicalSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet := inferInstance
-- attached-knaster-omega-one-tychonoff-bouquet: anticompact = false
public theorem certda0d264ac9a30bc8 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.not_anticompactSpace
-- attached-knaster-omega-one-tychonoff-bouquet: cardinality-c = true
public theorem certf2ab935062c03a55 : Cardinal.mk TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet = Cardinal.continuum :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.cardinality_c
-- attached-knaster-omega-one-tychonoff-bouquet: coherent = true
public theorem cert88ce544a614bf285 : TopologyByExample.CoherentSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.coherentSpace
-- attached-knaster-omega-one-tychonoff-bouquet: completely-normal = false
public theorem certc5673aaf7d4762bb : ¬(CompletelyNormalSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.not_completelyNormalSpace
-- attached-knaster-omega-one-tychonoff-bouquet: countable-chain-condition = false
public theorem cert5dbb1da4b4df78b2 : ¬(∀ S : Set (Set TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.not_ccc
-- attached-knaster-omega-one-tychonoff-bouquet: countable-tightness = false
public theorem cert08873a6d35080815 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.not_countablyTightSpace
-- attached-knaster-omega-one-tychonoff-bouquet: countably-metacompact = true
public theorem cert802246a96df6c7dc : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.countablyMetacompactSpace
-- attached-knaster-omega-one-tychonoff-bouquet: fully-t4 = false
public theorem cert2c87a203a388f1e9 : ¬(TopologyByExample.FullyT4Space TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.not_fullyT4Space
-- attached-knaster-omega-one-tychonoff-bouquet: has-dispersion-point = true
public theorem cert41d9894c62d6a241 : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.hasDispersionPoint
-- attached-knaster-omega-one-tychonoff-bouquet: limit-point-compact = false
public theorem cert87f21b7314170a5d : ¬(∀ s : Set TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.not_limitPointCompact
-- attached-knaster-omega-one-tychonoff-bouquet: locally-connected = false
public theorem cert57cccdf869e716a1 : ¬(LocallyConnectedSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.not_locallyConnectedSpace
-- attached-knaster-omega-one-tychonoff-bouquet: metacompact = false
public theorem cert6427fd516c14f99f : ¬(TopologyByExample.MetacompactSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.not_metacompactSpace
-- attached-knaster-omega-one-tychonoff-bouquet: normal = true
public theorem cert14503336690ac889 : NormalSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.normalSpace
-- attached-knaster-omega-one-tychonoff-bouquet: paracompact = false
public theorem certe720293745203ed1 : ¬(ParacompactSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.not_paracompactSpace
-- attached-knaster-omega-one-tychonoff-bouquet: path-connected = false
public theorem cert826a4e954dfa8d3f : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.not_pathPreconnectedSpace
-- attached-knaster-omega-one-tychonoff-bouquet: scattered = false
public theorem certffe25c40bf6e43c1 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.not_scatteredSpace
-- attached-knaster-omega-one-tychonoff-bouquet: second-category = true
public theorem cert27dd7ef667af2e13 : ¬ IsMeagre (Set.univ : Set TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.secondCategory
-- attached-knaster-omega-one-tychonoff-bouquet: semiregular = true
public theorem certeafb60335421f198 : TopologyByExample.SemiregularSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.semiregularSpace
-- attached-knaster-omega-one-tychonoff-bouquet: strongly-connected = false
public theorem cert14f3a185c3c935c3 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.not_stronglyConnectedSpace
-- attached-knaster-omega-one-tychonoff-bouquet: t0 = true
public theorem cert533fdea7b27d00f8 : T0Space TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.t0Space
-- attached-knaster-omega-one-tychonoff-bouquet: t1 = false
public theorem cert5f6c9eab33949a7a : ¬(T1Space TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.not_t1Space
-- attached-knaster-omega-one-tychonoff-bouquet: weakly-locally-compact = false
public theorem certe4380b619f9aae50 : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.not_weaklyLocallyCompactSpace
-- Condition nonempty of attached-knaster-omega-one-tychonoff-bouquet
public theorem cert32998865c340d923 : Nonempty TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.nonempty
-- Condition nontrivial of attached-knaster-omega-one-tychonoff-bouquet
public theorem certd28c4f795bae3f4d : Nontrivial TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.nontrivial
-- baire-metric-c
noncomputable example : TopologicalSpace (ℕ → WithDiscreteTopology ℝ) := inferInstance
-- baire-metric-c: closed-discrete-continuum = true
public theorem certaf9ace6b42163aff : ∃ s : Set (ℕ → WithDiscreteTopology ℝ), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.CoverMore.baire
-- baire-metric-c: countable-extent = false
public theorem cert62064f00943b7d1f : ¬(∀ s : Set (ℕ → WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.BaireMetricC.not_countableExtent
-- baire-metric-c: countable-chain-condition = false
public theorem cert4e0ddfb3a912547f : ¬(∀ S : Set (Set (ℕ → WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.baireMetric_cellularity))
-- Result baire-metric-c/baire-metric: The Baire metric induces the topology
noncomputable example := @TopologyByExample.BaireMetricC.exists_metricSpace_baireDist
assert_standard_axioms TopologyByExample.BaireMetricC.exists_metricSpace_baireDist
-- Result baire-metric-c/ultrametric: The Baire metric is an ultrametric
noncomputable example := @TopologyByExample.BaireMetricC.baireDist_le_max
assert_standard_axioms TopologyByExample.BaireMetricC.baireDist_le_max
-- Condition nonempty of baire-metric-c
public theorem certf94efe9dc1f1a4f0 : Nonempty (ℕ → WithDiscreteTopology ℝ) :=
    inferInstance
-- balogh-arc-space
noncomputable example : TopologicalSpace TopologyByExample.Balogh.Arcs := inferInstance
-- balogh-arc-space: cardinality-c = true
public theorem cert6bcce0b23ee57c56 : Cardinal.mk TopologyByExample.Balogh.Arcs = Cardinal.continuum :=
    TopologyByExample.MainClosures.baloghArcs_cardinal_eq
-- balogh-arc-space: completely-normal = true
public theorem certb07f1fced12fbecc : CompletelyNormalSpace TopologyByExample.Balogh.Arcs :=
    inferInstance
-- balogh-arc-space: connected = true
public theorem certe32c3bbf3d06640a : PreconnectedSpace TopologyByExample.Balogh.Arcs :=
    inferInstance
-- balogh-arc-space: countable-chain-condition = false
public theorem certe5385dd38be4adff : ¬(∀ S : Set (Set TopologyByExample.Balogh.Arcs), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MainClosures.baloghArcs_not_ccc
-- balogh-arc-space: countably-metacompact = false
public theorem certc9ba7e947c6ac93c : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Arcs) :=
    TopologyByExample.Balogh.not_countablyMetacompactArcs
-- balogh-arc-space: first-countable = false
public theorem certe63af7c03b362c16 : ¬(FirstCountableTopology TopologyByExample.Balogh.Arcs) :=
    TopologyByExample.MainClosures.baloghArcs_not_firstCountableTopology
-- balogh-arc-space: has-countable-dispersion-set = false
public theorem cert8f3d9dbbdd3979c2 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Balogh.Arcs) :=
    TopologyByExample.MainClosures.baloghArcs_not_hasCountableDispersionSet
-- balogh-arc-space: locally-path-connected = true
public theorem certdbd5d6a5af17204c : LocallyPathConnectedSpace TopologyByExample.Balogh.Arcs :=
    inferInstance
-- balogh-arc-space: second-category = true
public theorem certc0c4ec705a636a8d : ¬ IsMeagre (Set.univ : Set TopologyByExample.Balogh.Arcs) :=
    TopologyByExample.MainClosures.baloghArcs_not_isMeagre_univ
-- balogh-arc-space: t2 = true
public theorem cert8b48bf00ed58b18d : T2Space TopologyByExample.Balogh.Arcs :=
    inferInstance
-- balogh-arc-space: weakly-locally-compact = false
public theorem certaf10856343c798d9 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Balogh.Arcs) :=
    TopologyByExample.MainClosures.baloghArcs_not_weaklyLocallyCompactSpace
-- Condition nonempty of balogh-arc-space
public theorem cert92cda9e9c8fd3f96 : Nonempty TopologyByExample.Balogh.Arcs :=
    inferInstance
-- Condition nontrivial of balogh-arc-space
public theorem cert04d1e773c9ef94a8 : Nontrivial TopologyByExample.Balogh.Arcs :=
    inferInstance
-- biconnected-plane-power-group
noncomputable example : TopologicalSpace TopologyByExample.BiconnectedGroups.Example := inferInstance
-- biconnected-plane-power-group: admits-topological-group-structure = true
public theorem cert515ff0972876e10b : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BiconnectedGroups.Example :=
    inferInstance
-- biconnected-plane-power-group: biconnected = true
public theorem certa360ae55d5b3838e : TopologyByExample.BiconnectedSpace TopologyByExample.BiconnectedGroups.Example :=
    inferInstance
-- biconnected-plane-power-group: cardinality-c = true
public theorem certd2a6f0da70891717 : Cardinal.mk TopologyByExample.BiconnectedGroups.Example = Cardinal.continuum :=
    TopologyByExample.BiconnectedGroups.cardinal_example
-- biconnected-plane-power-group: countable-tightness = false
public theorem certbe7e25dc5e9dea9b : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BiconnectedGroups.Example) :=
    TopologyByExample.BiconnectedGroups.not_countablyTight_example
-- biconnected-plane-power-group: first-countable = false
public theorem cert3d803d8c20f79cb1 : ¬(FirstCountableTopology TopologyByExample.BiconnectedGroups.Example) :=
    TopologyByExample.BiconnectedGroups.not_firstCountable_example
-- biconnected-plane-power-group: has-nontrivial-convergent-sequence = true
public theorem cert11d0e579635eba46 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BiconnectedGroups.Example :=
    TopologyByExample.BiconnectedGroups.convergent_example
-- biconnected-plane-power-group: pseudocompact = false
public theorem cert41379348760e297e : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BiconnectedGroups.Example) :=
    TopologyByExample.BiconnectedGroups.not_pseudocompact_example
-- biconnected-plane-power-group: separable = true
public theorem cert5dd162c0d6394640 : TopologicalSpace.SeparableSpace TopologyByExample.BiconnectedGroups.Example :=
    inferInstance
-- biconnected-plane-power-group: submetrizable = true
public theorem certd06873d31275c0a9 : TopologyByExample.SubmetrizableSpace TopologyByExample.BiconnectedGroups.Example :=
    inferInstance
-- biconnected-plane-power-group: t2 = true
public theorem certd56c5e36284a56fc : T2Space TopologyByExample.BiconnectedGroups.Example :=
    inferInstance
-- Condition nonempty of biconnected-plane-power-group
public theorem cert6d98fc21ba6a03ca : Nonempty TopologyByExample.BiconnectedGroups.Example :=
    inferInstance
-- branch-space
noncomputable example : TopologicalSpace TopologyByExample.BranchSpace := inferInstance
-- branch-space: hereditarily-lindelof = false
public theorem cert5c94f7f65585a2e8 : ¬(HereditarilyLindelofSpace TopologyByExample.BranchSpace) :=
    TopologyByExample.BranchSpace.not_hereditarilyLindelofSpace
-- branch-space: hereditarily-separable = true
public theorem certdf6cb41549fa0570 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.BranchSpace :=
    inferInstance
-- branch-space: lindelof = false
public theorem certe9149ccf97470416 : ¬(LindelofSpace TopologyByExample.BranchSpace) :=
    TopologyByExample.BranchSpace.not_lindelofSpace
-- branch-space: metacompact = false
public theorem certe67fe69118687cf6 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BranchSpace) :=
    TopologyByExample.BranchSpace.not_metacompactSpace
-- branch-space: semiregular = true
public theorem cert38ab4baf0e45e70c : TopologyByExample.SemiregularSpace TopologyByExample.BranchSpace :=
    inferInstance
-- branch-space: separable = true
public theorem cert5f759424b7eb77c2 : TopologicalSpace.SeparableSpace TopologyByExample.BranchSpace :=
    inferInstance
-- branch-space: t0 = true
public theorem cert4806098ecee8b0a6 : T0Space TopologyByExample.BranchSpace :=
    inferInstance
-- branch-space: t1 = false
public theorem certe0f61b16dc0d614f : ¬(T1Space TopologyByExample.BranchSpace) :=
    TopologyByExample.BranchSpace.not_t1Space
-- bridge-tree-deleted-plank-balogh
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh := inferInstance
-- bridge-tree-deleted-plank-balogh: biconnected = true
public theorem certc4590e91cb1a9393 : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.biconnectedSpace
-- bridge-tree-deleted-plank-balogh: cardinality-c = true
public theorem cert8538a7634b16d15c : Cardinal.mk TopologyByExample.BridgeProfiles.DeletedPlankBalogh = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.treeCard
-- bridge-tree-deleted-plank-balogh: closed-discrete-continuum = true
public theorem cert59940f5486824d76 : ∃ s : Set TopologyByExample.BridgeProfiles.DeletedPlankBalogh, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-deleted-plank-balogh: completely-regular = true
public theorem cert546a8e229629e2b2 : CompletelyRegularSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.completelyRegularSpace
-- bridge-tree-deleted-plank-balogh: countable-chain-condition = false
public theorem certfd326cdb2784de33 : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.DeletedPlankBalogh), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-deleted-plank-balogh: countable-tightness = false
public theorem cert810243c9594adfe8 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.not_tightness
-- bridge-tree-deleted-plank-balogh: countably-metacompact = false
public theorem certae9f5e1a8cf2694f : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.not_countablyMetacompactSpace
-- bridge-tree-deleted-plank-balogh: has-countable-dispersion-set = true
public theorem cert17238c063357ba1b : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.DeletedPlankBalogh :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-deleted-plank-balogh: has-dispersion-point = false
public theorem cert581b80d7916708de : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.DeletedPlankBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.not_hasDispersionPoint
-- bridge-tree-deleted-plank-balogh: has-nontrivial-convergent-sequence = true
public theorem cert31a9b98386c3cba6 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.DeletedPlankBalogh :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-deleted-plank-balogh: homeomorphism-fixed-point-property = true
public theorem certcc146e6a73976158 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.DeletedPlankBalogh :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-deleted-plank-balogh: normal = false
public theorem cert58a15c9dfa77e0b7 : ¬(NormalSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.not_normalSpace
-- bridge-tree-deleted-plank-balogh: pseudocompact = false
public theorem cert527ccaa40043108a : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.not_pseudocompactSpace
-- bridge-tree-deleted-plank-balogh: radial = false
public theorem cert90b79d68046fd553 : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-deleted-plank-balogh: second-category = false
public theorem cert5a14f20d78ac0069 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.DeletedPlankBalogh)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-deleted-plank-balogh: sequentially-discrete = false
public theorem cert47dae1c98afe6329 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.not_sequentiallyDiscreteSpace
-- bridge-tree-deleted-plank-balogh: t2 = true
public theorem cert5a15bda565882877 : T2Space TopologyByExample.BridgeProfiles.DeletedPlankBalogh :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.t2Space
-- Condition nonempty of bridge-tree-deleted-plank-balogh
public theorem cert6a07ca09ed2fbe27 : Nonempty TopologyByExample.BridgeProfiles.DeletedPlankBalogh :=
    inferInstance
-- Condition nontrivial of bridge-tree-deleted-plank-balogh
public theorem certd0596bd52a760476 : Nontrivial TopologyByExample.BridgeProfiles.DeletedPlankBalogh :=
    inferInstance
-- bucket-handle
noncomputable example : TopologicalSpace TopologyByExample.BucketHandle.Space := inferInstance
-- bucket-handle: biconnected = false
public theorem cert07c1ab202bb3b23e : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space) :=
    TopologyByExample.BucketHandle.not_biconnected
-- bucket-handle: compact = true
public theorem cert47c05f6ce728d427 : CompactSpace TopologyByExample.BucketHandle.Space :=
    inferInstance
-- bucket-handle: connected = true
public theorem certec5f6fe6d6cfed7e : PreconnectedSpace TopologyByExample.BucketHandle.Space :=
    inferInstance
-- bucket-handle: dim-at-most-one = true
public theorem cert11fd604c8bafa2ff : TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space :=
    TopologyByExample.PolishSpaces.bucketHandle_dimAtMostOne
-- bucket-handle: embeddable-in-real-line = false
public theorem certf8f71b6e37b83941 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space) :=
    TopologyByExample.PolishSpaces.bucketHandle_not_embeddableInRealLine
-- bucket-handle: fixed-point-property = true
public theorem cert151f2c10047c3b55 : TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space :=
    TopologyByExample.BucketHandle.fixedPointProperty
-- bucket-handle: has-countable-dispersion-set = false
public theorem certe819a7c77c434f9d : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) :=
    TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
-- bucket-handle: homogeneous = false
public theorem cert60add3d260306a0c : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space) :=
    TopologyByExample.PolishSpaces.bucketHandle_not_homogeneous
-- bucket-handle: locally-connected = false
public theorem certa564f96081aee7b7 : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) :=
    TopologyByExample.BucketHandle.not_locallyConnectedSpace
-- bucket-handle: metrizable = true
public theorem certd822004d2af9c54a : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space :=
    inferInstance
-- bucket-handle: path-connected = false
public theorem certab229de488599231 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) :=
    TopologyByExample.BucketHandle.not_pathPreconnectedSpace
-- bucket-handle: rigid = false
public theorem cert795beb2dad7a3329 : ¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space) :=
    TopologyByExample.PolishSpaces.bucketHandle_not_rigid
-- bucket-handle: second-countable = true
public theorem cert012c546c4a8a8a79 : SecondCountableTopology TopologyByExample.BucketHandle.Space :=
    inferInstance
-- bucket-handle: totally-path-disconnected = false
public theorem cert48e825e0aa3e5284 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
    TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
-- Result bucket-handle/indecomposable: Indecomposability
noncomputable example := @TopologyByExample.BucketHandle.indecomposable
assert_standard_axioms TopologyByExample.BucketHandle.indecomposable
-- Result bucket-handle/proper-subcontinua: Proper subcontinua are arcs
noncomputable example := @TopologyByExample.BucketHandle.proper_subcontinuum_is_arc
assert_standard_axioms TopologyByExample.BucketHandle.proper_subcontinuum_is_arc
-- Condition nonempty of bucket-handle
public theorem cert01ba39e0e8844d4e : Nonempty TopologyByExample.BucketHandle.Space :=
    inferInstance
-- Condition nontrivial of bucket-handle
public theorem cert7ee459fd400ab8d6 : Nontrivial TopologyByExample.BucketHandle.Space :=
    inferInstance
-- circle-sphere-cylinder
noncomputable example : TopologicalSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval) := inferInstance
-- circle-sphere-cylinder: homogeneous = false
public theorem cert2de130cc8297e237 : ¬(TopologyByExample.HomogeneousSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval)) :=
    TopologyByExample.Cylinders.sphereCircle
-- closed-extension-rigid-tree-layer
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension TopologyByExample.RigidTreeLayer.X) := inferInstance
-- Condition nonempty of closed-extension-rigid-tree-layer
public theorem cert872095980baa4ef8 : Nonempty (TopologyByExample.ClosedExtension TopologyByExample.RigidTreeLayer.X) :=
    inferInstance
-- compact-suslin-interval
noncomputable example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) := inferInstance
-- compact-suslin-interval: compact = true
public theorem certc208884fc7c60252 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- compact-suslin-interval: connected = true
public theorem certd97820a629ddeea4 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- compact-suslin-interval: has-countable-dispersion-set = false
public theorem cert1117bfb77594b710 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.compactSuslinInterval_not_hasCountableDispersionSet required_pos_binary_2d_souslin_2d_tree
-- compact-suslin-interval: linearly-orderable = true
public theorem cert888372a5be59c2f0 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree), @OrderTopology (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) _ o.toPreorder :=
    by exact TopologyByExample.CompactHausdorff.compactSuslinInterval_linearlyOrderable required_pos_binary_2d_souslin_2d_tree
-- compact-suslin-interval: locally-connected = true
public theorem cert946b2f73ea53675f (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- compact-suslin-interval: perfectly-normal = true
public theorem cert20242c870031fc64 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- compact-suslin-interval: separable = false
public theorem cert455ade88d4e797f9 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree)) :=
    by exact TopologyByExample.SuslinProductCone.interval_not_separable required_pos_binary_2d_souslin_2d_tree
-- compact-suslin-interval: t2 = true
public theorem certcb717e849cede43b (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- compact-suslin-interval: totally-path-disconnected = true
public theorem cert5572a311159d8f90 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- Condition nonempty of compact-suslin-interval
public theorem cert015c0fc64fb463b9 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- Condition nontrivial of compact-suslin-interval
public theorem cert24ff8f92de3ad28b (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nontrivial (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- countable-bouquet-of-circles
noncomputable example : TopologicalSpace TopologyByExample.CountableBouquet := inferInstance
-- countable-bouquet-of-circles: abelian-fundamental-group = false
public theorem certd78f6fe540a0488a : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_abelianFundamentalGroupSpace
-- countable-bouquet-of-circles: alpha-4 = false
public theorem cert7b7da3ca9dacb1c1 : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.CountableBouquet) :=
    TopologyByExample.Alpha.bouquet
-- countable-bouquet-of-circles: aspherical = true
public theorem certba139ee9bd52e2d5 : TopologyByExample.AsphericalSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.asphericalSpace
-- countable-bouquet-of-circles: baire = true
public theorem certcb0d770fdd996661 : BaireSpace TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: cardinality-c = true
public theorem certccb79e6cde603517 : Cardinal.mk TopologyByExample.CountableBouquet = Cardinal.continuum :=
    TopologyByExample.ResidualContinuumCardinalities.countableBouquet
-- countable-bouquet-of-circles: compact-open-homeo-group = true
public theorem cert73ba310cb3264c2f : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.compactOpenHomeoGroup
-- countable-bouquet-of-circles: countable-k-network = true
public theorem cert6764ad36d35410a2 : TopologyByExample.CountableKNetwork TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.countableKNetwork
-- countable-bouquet-of-circles: countable-pi-weight = true
public theorem certf934515452173950 : TopologyByExample.CountablePiWeight TopologyByExample.CountableBouquet :=
    TopologyByExample.CountablePiWeight.bouquet
-- countable-bouquet-of-circles: cut-point-space = false
public theorem cert4491e7083d771232 : ¬(TopologyByExample.CutPointSpace TopologyByExample.CountableBouquet) :=
    TopologyByExample.CutMore.bouquetEnd
-- countable-bouquet-of-circles: cw-complex = true
public theorem cert65539570c720ecee : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.cwComplexSpace
-- countable-bouquet-of-circles: dim-at-most-one = true
public theorem cert1b3aaddc8e7feddc : TopologyByExample.DimAtMostOneSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.dimAtMostOneSpace
-- countable-bouquet-of-circles: euler-characteristic-zero = false
public theorem cert5163e14d7dc7f004 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_eulerCharacteristicZeroSpace
-- countable-bouquet-of-circles: finitely-generated-fundamental-group = false
public theorem certef513532e153ed63 : ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_finitelyGeneratedFundamentalGroupSpace
-- countable-bouquet-of-circles: finitely-generated-homology = false
public theorem certa8134aa073f886ba : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_finitelyGeneratedHomologySpace
-- countable-bouquet-of-circles: finitely-many-orbits = true
public theorem cert3474c07b74474c3f : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.finitelyManyOrbitsSpace
-- countable-bouquet-of-circles: first-countable = false
public theorem cert72260571aa270962 : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_firstCountableTopology
-- countable-bouquet-of-circles: fixed-point-property = false
public theorem cert22f5be5f04547975 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_fixedPointProperty
-- countable-bouquet-of-circles: frechet-urysohn = true
public theorem certfb3eea2f22a20f7e : FrechetUrysohnSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CWComplexes.countableBouquet_frechet
-- countable-bouquet-of-circles: has-countable-dispersion-set = true
public theorem cert4338ac40f89b128e : TopologyByExample.HasCountableDispersionSet TopologyByExample.CountableBouquet :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.countableBouquet_hasCountableDispersionSet
-- countable-bouquet-of-circles: has-cut-point = true
public theorem cert60214d038f6c5bda : TopologyByExample.HasCutPoint TopologyByExample.CountableBouquet :=
    TopologyByExample.CutMore.bouquet
-- countable-bouquet-of-circles: homeomorphism-fixed-point-property = true
public theorem certd19307d8ee0ff6a8 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.homeomorphismFixedPointProperty
-- countable-bouquet-of-circles: k-omega-1-space = true
public theorem cert4d819341e470e220 : TopologyByExample.CompactTests.KOmega false TopologyByExample.CountableBouquet :=
    TopologyByExample.CompactTests.bouquet
-- countable-bouquet-of-circles: locally-arc-connected = true
public theorem cert567c7eb950a0ad3e : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.locallyArcConnectedSpace
-- countable-bouquet-of-circles: locally-compact = false
public theorem cert870a8039844519cc : ¬(LocallyCompactSpace TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_locallyCompactSpace
-- countable-bouquet-of-circles: path-connected = true
public theorem cert077a994bf60a18ce : TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: perfectly-normal = true
public theorem cert0b9274f41355d39b : PerfectlyNormalSpace TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: rationally-acyclic = false
public theorem certb5e7dcaabd508a8c : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_rationallyAcyclicSpace
-- countable-bouquet-of-circles: separable = true
public theorem certb8f3e98c3fa86a0e : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: sigma-compact = true
public theorem cert057c651b0455fe68 : SigmaCompactSpace TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: strongly-choquet = true
public theorem cert3ecf7ad656c4e74a : TopologyByExample.StronglyChoquetSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.StronglyChoquetSpace.bouquet
-- countable-bouquet-of-circles: t1 = true
public theorem cert90dc8d4c479ed5fb : T1Space TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: torsion-free-fundamental-group = true
public theorem cert8d536c50ede53c16 : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.torsionFreeFundamentalGroupSpace
-- countable-bouquet-of-circles: torsion-free-homology = true
public theorem certf208193cb0cdcf11 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.torsionFreeHomologySpace
-- countable-bouquet-of-circles: trivial-first-homology = false
public theorem cert8f44e1289d659cf8 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_trivialFirstHomologySpace
-- Result countable-bouquet-of-circles/not-earring: Not homeomorphic to the Hawaiian earring
noncomputable example := @TopologyByExample.CountableBouquet.not_nonempty_homeomorph_hawaiianEarring
assert_standard_axioms TopologyByExample.CountableBouquet.not_nonempty_homeomorph_hawaiianEarring
-- Condition nonempty of countable-bouquet-of-circles
public theorem cert09ea9ac8f76c09ff : Nonempty TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-power-opc-sequential-fan
noncomputable example : TopologicalSpace (ℕ → OnePoint TopologyByExample.SequentialFan) := inferInstance
-- countable-power-opc-sequential-fan: kc-space = false
public theorem certe644549edf7bba23 : ¬(TopologyByExample.KCSpace (ℕ → OnePoint TopologyByExample.SequentialFan)) :=
    TopologyByExample.CorePowerTransfers.not_kcSpace_pi_nat_opcSequentialFan
-- countable-power-opc-sequential-fan: first-countable = false
public theorem cert8b16acfb0e99d549 : ¬(FirstCountableTopology (ℕ → OnePoint TopologyByExample.SequentialFan)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.Fan.character_power_opc))
-- countable-power-opc-sequential-fan: countable-network = true
public theorem cert67f68579171f27a1 : TopologyByExample.CountableNetwork (ℕ → OnePoint TopologyByExample.SequentialFan) :=
    TopologyByExample.Cardinals.networkWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.Fan.networkWeight_power_opc (TopologyByExample.Cardinals.aleph0_le_networkWeight _))
-- countable-power-opc-sequential-fan: countable-pi-weight = true
public theorem certd11a11cdcd8065c3 : TopologyByExample.CountablePiWeight (ℕ → OnePoint TopologyByExample.SequentialFan) :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.Fan.piWeight_power_opc (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- countable-power-opc-sequential-fan: gdelta-points = true
public theorem certf66050795146503d : ∀ x : (ℕ → OnePoint TopologyByExample.SequentialFan), IsGδ ({x} : Set (ℕ → OnePoint TopologyByExample.SequentialFan)) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.Fan.pseudocharacter_power_opc (TopologyByExample.Cardinals.aleph0_le_pseudocharacter _))
-- countable-power-opc-sequential-fan: weight-at-most-c = true
public theorem certb8c6bbada695d3a0 : TopologyByExample.WeightAtMostContinuum (ℕ → OnePoint TopologyByExample.SequentialFan) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.Fan.weight_power_opc.trans (TopologyByExample.CardinalCharacteristics.dominatingNumber_le_continuum))
-- Condition nonempty of countable-power-opc-sequential-fan
public theorem cert7ab6af6b821c828b : Nonempty (ℕ → OnePoint TopologyByExample.SequentialFan) :=
    inferInstance
-- countable-scott-lattice
noncomputable example : TopologicalSpace TopologyByExample.CountableScottLattice.Space := inferInstance
-- countable-scott-lattice: baire = true
public theorem certa5219b5ba3c08c6a : BaireSpace TopologyByExample.CountableScottLattice.Space :=
    TopologyByExample.ScottCompleteLattice.baireSpace
-- countable-scott-lattice: coherent = true
public theorem certa9da19f46f4f9238 : TopologyByExample.CoherentSpace TopologyByExample.CountableScottLattice.Space :=
    TopologyByExample.ScottCompleteLattice.coherentSpace
-- countable-scott-lattice: compact = true
public theorem certdc1b961188ce15f6 : CompactSpace TopologyByExample.CountableScottLattice.Space :=
    TopologyByExample.ScottCompleteLattice.compactSpace
-- countable-scott-lattice: completely-normal = false
public theorem certd4ae8998265a1585 : ¬(CompletelyNormalSpace TopologyByExample.CountableScottLattice.Space) :=
    TopologyByExample.TailCleanup2MainClosures.countableScottLattice_not_completelyNormalSpace
-- countable-scott-lattice: countable = true
public theorem cert97abfdbe95803f9b : Countable TopologyByExample.CountableScottLattice.Space :=
    inferInstance
-- countable-scott-lattice: has-isolated-point = true
public theorem cert8832c2248491059e : TopologyByExample.HasIsolatedPoint TopologyByExample.CountableScottLattice.Space :=
    TopologyByExample.CountableScottLattice.hasIsolatedPoint
-- countable-scott-lattice: hyperconnected = true
public theorem cert02432da3369e14f4 : PreirreducibleSpace TopologyByExample.CountableScottLattice.Space :=
    TopologyByExample.ScottCompleteLattice.preirreducibleSpace
-- countable-scott-lattice: scott = true
public theorem certe2bb544175cb5e95 : TopologyByExample.ScottTopologySpace TopologyByExample.CountableScottLattice.Space :=
    TopologyByExample.ScottCompleteLattice.scottTopologySpace
-- countable-scott-lattice: sober = false
public theorem certabe1286d9e8ba00f : ¬(TopologyByExample.SoberSpace TopologyByExample.CountableScottLattice.Space) :=
    TopologyByExample.CountableScottLattice.not_soberSpace
-- countable-scott-lattice: t0 = true
public theorem cert622f32a0169aaeb5 : T0Space TopologyByExample.CountableScottLattice.Space :=
    inferInstance
-- countable-scott-lattice: ultraconnected = true
public theorem cert695a570b89f7e40e : TopologyByExample.UltraconnectedSpace TopologyByExample.CountableScottLattice.Space :=
    TopologyByExample.CountableScottLattice.ultraconnectedSpace
-- countable-scott-lattice: well-filtered = true
public theorem cert2c0e1dae8e5ec586 : TopologyByExample.WellFilteredSpace TopologyByExample.CountableScottLattice.Space :=
    TopologyByExample.ScottCompleteLattice.wellFilteredSpace
-- Condition nonempty of countable-scott-lattice
public theorem cert096edb7de9d7c175 : Nonempty TopologyByExample.CountableScottLattice.Space :=
    inferInstance
-- dispersion-tail-solomon-scattered
noncomputable example : TopologicalSpace TopologyByExample.DispersionTailSolomonScattered := inferInstance
-- dispersion-tail-solomon-scattered: cardinality-c = true
public theorem cert7a1623f3588ff8b6 : Cardinal.mk TopologyByExample.DispersionTailSolomonScattered = Cardinal.continuum :=
    TopologyByExample.DispersionCardinality.solomon_card
-- dispersion-tail-solomon-scattered: coherent = false
public theorem certc624a0ba82fca6a1 : ¬(TopologyByExample.CoherentSpace TopologyByExample.DispersionTailSolomonScattered) :=
    TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_coherentSpace
-- dispersion-tail-solomon-scattered: countable-chain-condition = false
public theorem cert81a7afe3337d39f9 : ¬(∀ S : Set (Set TopologyByExample.DispersionTailSolomonScattered), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_ccc
-- dispersion-tail-solomon-scattered: countably-metacompact = false
public theorem cert59109689f45e8943 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DispersionTailSolomonScattered) :=
    TopologyByExample.DispersionTailSolomonScattered.not_countablyMetacompactSpace
-- dispersion-tail-solomon-scattered: first-countable = true
public theorem certc7cf140f2c66a26f : FirstCountableTopology TopologyByExample.DispersionTailSolomonScattered :=
    TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.firstCountableTopology
-- dispersion-tail-solomon-scattered: has-closed-point = true
public theorem cert977ff884b675aaf4 : TopologyByExample.HasClosedPoint TopologyByExample.DispersionTailSolomonScattered :=
    TopologyByExample.DispersionTailSolomonScattered.hasClosedPoint
-- dispersion-tail-solomon-scattered: has-dispersion-point = true
public theorem cert91b6f297eb062e66 : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionTailSolomonScattered :=
    TopologyByExample.DispersionTailSolomonScattered.hasDispersionPoint
-- dispersion-tail-solomon-scattered: limit-point-compact = false
public theorem certb46141947b8211f3 : ¬(∀ s : Set TopologyByExample.DispersionTailSolomonScattered, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_limitPointCompact
-- dispersion-tail-solomon-scattered: lindelof = false
public theorem cert732956d03fee5a9b : ¬(LindelofSpace TopologyByExample.DispersionTailSolomonScattered) :=
    TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_lindelofSpace
-- dispersion-tail-solomon-scattered: path-connected = false
public theorem cert251e485456a2dd3c : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionTailSolomonScattered) :=
    TopologyByExample.DispersionTailSolomonScattered.not_pathPreconnectedSpace
-- dispersion-tail-solomon-scattered: scattered = true
public theorem cert3adb8387ee003daa : TopologyByExample.ScatteredSpace TopologyByExample.DispersionTailSolomonScattered :=
    TopologyByExample.DispersionTailSolomonScattered.scatteredSpace
-- dispersion-tail-solomon-scattered: semiregular = false
public theorem cert8c4be4993fd75de2 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DispersionTailSolomonScattered) :=
    TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_semiregularSpace
-- dispersion-tail-solomon-scattered: sigma-locally-finite-base = false
public theorem cert0631b03d8319a8de : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.DispersionTailSolomonScattered) :=
    TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_sigmaLocallyFiniteBase
-- dispersion-tail-solomon-scattered: strongly-connected = true
public theorem certbc8e76f98c7a7478 : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionTailSolomonScattered :=
    TopologyByExample.DispersionTailSolomonScattered.stronglyConnectedSpace
-- dispersion-tail-solomon-scattered: weakly-locally-compact = false
public theorem cert7c7384cad0c8ce6c : ¬(WeaklyLocallyCompactSpace TopologyByExample.DispersionTailSolomonScattered) :=
    TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_weaklyLocallyCompactSpace
-- Condition nonempty of dispersion-tail-solomon-scattered
public theorem cert1452d0783a19d14c : Nonempty TopologyByExample.DispersionTailSolomonScattered :=
    inferInstance
-- Condition nontrivial of dispersion-tail-solomon-scattered
public theorem cert866e55217535f90b : Nontrivial TopologyByExample.DispersionTailSolomonScattered :=
    inferInstance
-- dyadic-l2-group
noncomputable example : TopologicalSpace TopologyByExample.DyadicL2Group := inferInstance
-- dyadic-l2-group: admits-topological-group-structure = true
public theorem cert8ae0ca45cc7a6fe7 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicL2Group :=
    TopologyByExample.DyadicL2Group.admitsTopologicalGroupStructure
-- dyadic-l2-group: completely-metrizable = true
public theorem cert9827a8ce33cde513 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DyadicL2Group :=
    inferInstance
-- dyadic-l2-group: countable-dense-homogeneous = true
public theorem cert942c1f46ca01ca55 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicL2Group :=
    TopologyByExample.DyadicL2Group.countableDenseHomogeneous
-- dyadic-l2-group: linearly-orderable = false
public theorem certcba037adf0d4ed31 : ¬(∃ o : LinearOrder TopologyByExample.DyadicL2Group, @OrderTopology TopologyByExample.DyadicL2Group _ o.toPreorder) :=
    TopologyByExample.DyadicL2Group.not_linearlyOrderable
-- dyadic-l2-group: separable = true
public theorem cert5a706f381ad99f8e : TopologicalSpace.SeparableSpace TopologyByExample.DyadicL2Group :=
    inferInstance
-- dyadic-l2-group: strongly-locally-homogeneous = false
public theorem certcf1b9e2a9f8e31c2 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicL2Group) :=
    TopologyByExample.DyadicL2Group.not_stronglyLocallyHomogeneous
-- dyadic-l2-group: totally-separated = true
public theorem certec68ad800dfe14f8 : TotallySeparatedSpace TopologyByExample.DyadicL2Group :=
    inferInstance
-- dyadic-l2-group: zero-dimensional = false
public theorem certbc76c52f556fd164 : ¬(ZeroDimensionalSpace TopologyByExample.DyadicL2Group) :=
    TopologyByExample.DyadicL2Group.not_zeroDimensional
-- ellentuck-topology
noncomputable example : TopologicalSpace TopologyByExample.Ellentuck := inferInstance
-- ellentuck-topology: baire = true
public theorem cert614c35952419a787 : BaireSpace TopologyByExample.Ellentuck :=
    TopologyByExample.Ellentuck.instBaireSpace
-- ellentuck-topology: cardinality-c = true
public theorem cert368daec5e706fac4 : Cardinal.mk TopologyByExample.Ellentuck = Cardinal.continuum :=
    TopologyByExample.Ellentuck.cardinality_continuum
-- ellentuck-topology: countable-chain-condition = false
public theorem certc366ae1f690d26b7 : ¬(∀ S : Set (Set TopologyByExample.Ellentuck), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Ellentuck.not_countableChainCondition
-- ellentuck-topology: countable-extent = false
public theorem cert63bc3c1adbfac6c9 : ¬(∀ s : Set TopologyByExample.Ellentuck, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.Ellentuck.not_countableExtent
-- ellentuck-topology: countably-metacompact = false
public theorem certc552fbcce0f0c037 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_countablyMetacompactSpace
-- ellentuck-topology: countably-paracompact = false
public theorem cert573fab82009f25d0 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_countablyParacompactSpace
-- ellentuck-topology: first-countable = true
public theorem certe1111fe8b8a67c2c : FirstCountableTopology TopologyByExample.Ellentuck :=
    inferInstance
-- ellentuck-topology: has-isolated-point = false
public theorem certf788fabd3ca209f2 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_hasIsolatedPoint
-- ellentuck-topology: metacompact = false
public theorem certd1036b9ed14915d7 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_metacompactSpace
-- ellentuck-topology: normal = false
public theorem cert925e1b3aa2724141 : ¬(NormalSpace TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_normalSpace
-- ellentuck-topology: pseudocompact = false
public theorem certc0b69335c12314f7 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_pseudocompactSpace
-- ellentuck-topology: separable-compression = true
public theorem cert363db62b741989be : TopologyByExample.SeparableCompression TopologyByExample.Ellentuck :=
    TopologyByExample.SeparableCompression.ellentuck
-- ellentuck-topology: t1 = true
public theorem cert9b141b2e183348c0 : T1Space TopologyByExample.Ellentuck :=
    inferInstance
-- ellentuck-topology: weakly-locally-compact = false
public theorem cert40c9e468a82054c5 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_weaklyLocallyCompactSpace
-- ellentuck-topology: zero-dimensional = true
public theorem certb9572a210b3abd41 : ZeroDimensionalSpace TopologyByExample.Ellentuck :=
    inferInstance
-- Result ellentuck-topology/van-douwen-omega: Countable metacompactness and van Douwen's space
noncomputable example := @TopologyByExample.VanDouwenOmega.countablyMetacompactSpace_iff
assert_standard_axioms TopologyByExample.VanDouwenOmega.countablyMetacompactSpace_iff
-- Result ellentuck-topology/van-douwen-omega-not-countably-metacompact: Van Douwen's space is not countably metacompact
noncomputable example := @TopologyByExample.VanDouwenOmega.not_countablyMetacompactSpace
assert_standard_axioms TopologyByExample.VanDouwenOmega.not_countablyMetacompactSpace
-- Condition nonempty of ellentuck-topology
public theorem certdc2dba519748299c : Nonempty TopologyByExample.Ellentuck :=
    inferInstance
-- fedorchuk-compactum
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.Fedorchuk.Space required_pos_diamond) := inferInstance
-- fedorchuk-compactum: cardinality-at-most-c = false
public theorem cert695cb2c931b7f7cc (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.Fedorchuk.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.Fedorchuk.not_cardinalityAtMostContinuum
-- fedorchuk-compactum: compact = true
public theorem certaf35fe58e44a8e21 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Fedorchuk.Space required_pos_diamond) :=
    TopologyByExample.Fedorchuk.compactSpace
-- fedorchuk-compactum: completely-normal = true
public theorem cert1ffd17e4aedc6c31 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space required_pos_diamond) :=
    TopologyByExample.Fedorchuk.completelyNormalSpace
-- fedorchuk-compactum: connected = false
public theorem cert7cc59fad78851062 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.Fedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.Fedorchuk.not_preconnectedSpace
-- fedorchuk-compactum: has-nontrivial-convergent-sequence = false
public theorem cert0e4b1b35dd0608d7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.Fedorchuk.not_hasNontrivialConvergentSequence
-- fedorchuk-compactum: hereditarily-separable = true
public theorem cert40beaf757db6ed48 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space required_pos_diamond) :=
    TopologyByExample.Fedorchuk.hereditarilySeparableSpace
-- fedorchuk-compactum: t2 = true
public theorem cert9cb1bbc8e62d53a1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Fedorchuk.Space required_pos_diamond) :=
    TopologyByExample.Fedorchuk.t2Space
-- fedorchuk-compactum: weight-at-most-c = true
public theorem cert9cd51ffec3b5d877 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space required_pos_diamond) :=
    TopologyByExample.Fedorchuk.weightAtMostContinuum
-- fedorchuk-compactum: zero-dimensional = true
public theorem cert850080aae2d7533d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Fedorchuk.Space required_pos_diamond) :=
    TopologyByExample.Fedorchuk.zeroDimensionalSpace
-- Condition nonempty of fedorchuk-compactum
public theorem cert42f3f9f9ed7dcec4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.Fedorchuk.Space required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of fedorchuk-compactum
public theorem cert6614b671244a9831 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.Fedorchuk.Space required_pos_diamond) :=
    inferInstance
-- fourteen-set-complement
noncomputable example : TopologicalSpace TopologyByExample.ClosureComplementSubsets.ComplementSpace := inferInstance
-- fourteen-set-complement: cardinality-c = true
public theorem certdd2e6fde05a31598 : Cardinal.mk TopologyByExample.ClosureComplementSubsets.ComplementSpace = Cardinal.continuum :=
    TopologyByExample.ClosureComplementSubsets.cardinality_complement
-- fourteen-set-complement: compact-open-homeo-group = false
public theorem cert04d2dbe40c244845 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosureComplementSubsets.ComplementSpace) :=
    TopologyByExample.HomeoGroups.complement_not_compactOpenHomeoGroup
-- fourteen-set-complement: completely-metrizable = true
public theorem cert19005a71f1cecebe : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosureComplementSubsets.ComplementSpace :=
    TopologyByExample.ClosureComplementSubsets.completelyMetrizable_complement
-- fourteen-set-complement: connected = false
public theorem cert61a8c036117de008 : ¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.ComplementSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_preconnected_complement
-- fourteen-set-complement: embeddable-in-real-line = true
public theorem certc0580e54e5c5aa0b : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ComplementSpace :=
    TopologyByExample.ClosureComplementSubsets.complement_embeddable
-- fourteen-set-complement: locally-connected = false
public theorem cert30f8955ae9039c27 : ¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.ComplementSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_locallyConnected_complement
-- fourteen-set-complement: second-countable = true
public theorem certde313ee3b1880958 : SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ComplementSpace :=
    TopologyByExample.ClosureComplementSubsets.secondCountable_complement
-- fourteen-set-complement: sigma-compact = false
public theorem cert81c9c8d2424c7535 : ¬(SigmaCompactSpace TopologyByExample.ClosureComplementSubsets.ComplementSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_sigmaCompact_complement
-- fourteen-set-complement: totally-path-disconnected = false
public theorem certc742db0263c807af : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ComplementSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_totallyPathDisconnected_complement
-- Condition nonempty of fourteen-set-complement
public theorem cert540c012a3e4ce3fc : Nonempty TopologyByExample.ClosureComplementSubsets.ComplementSpace :=
    TopologyByExample.ClosureComplementSubsets.nonempty_complement
-- fraga-rodrigues-wallace-semigroup
noncomputable example : TopologicalSpace TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup := inferInstance
-- fraga-rodrigues-wallace-semigroup: cardinality-c = true
public theorem certf30d2583744194da : Cardinal.mk TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup = Cardinal.continuum :=
    TopologyByExample.Spaces.FragaRodriguesWallace.wallace_card_eq_continuum
-- fraga-rodrigues-wallace-semigroup: completely-regular = true
public theorem cert35abe1a2b74b2c35 : CompletelyRegularSpace TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup :=
    TopologyByExample.Spaces.FragaRodriguesWallace.wallace_completelyRegularSpace
-- fraga-rodrigues-wallace-semigroup: countably-compact = true
public theorem cert32d5be461cf9bc32 : CountablyCompactSpace TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup :=
    TopologyByExample.Spaces.FragaRodriguesWallace.wallace_countablyCompactSpace
-- fraga-rodrigues-wallace-semigroup: has-nontrivial-convergent-sequence = false
public theorem cert16df719aa0ba3c52 : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup) :=
    TopologyByExample.Spaces.FragaRodriguesWallace.wallace_not_hasNontrivialConvergentSequence
-- fraga-rodrigues-wallace-semigroup: t2 = true
public theorem cert8c7ddfeda259140f : T2Space TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup :=
    TopologyByExample.Spaces.FragaRodriguesWallace.wallace_t2Space
-- Result fraga-rodrigues-wallace-semigroup/wallace-semigroup: Commutative Tychonoff Wallace semigroup
noncomputable example := @TopologyByExample.Spaces.FragaRodriguesWallace.wallace_isWallaceSemigroup
assert_standard_axioms TopologyByExample.Spaces.FragaRodriguesWallace.wallace_isWallaceSemigroup
-- Condition nonempty of fraga-rodrigues-wallace-semigroup
public theorem certabdc79cb1d1cb76f : Nonempty TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup :=
    inferInstance
-- Condition nontrivial of fraga-rodrigues-wallace-semigroup
public theorem certa0e37d1945214a1c : Nontrivial TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup :=
    inferInstance
-- hilbert-cube
noncomputable example : TopologicalSpace (ℕ → unitInterval) := inferInstance
-- hilbert-cube: bihomogeneous = true
public theorem cert665122360d85b2f5 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) :=
    TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
-- hilbert-cube: contractible = true
public theorem cert2782047c4490b053 : ContractibleSpace (ℕ → unitInterval) :=
    TopologyByExample.PolishSpaces.hilbertCube_contractible
-- hilbert-cube: countable-dense-homogeneous = true
public theorem cert53c6d4201ae925fb : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) :=
    TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
-- hilbert-cube: embeddable-in-euclidean-space = false
public theorem cert08ed02cfa59e3a00 : ¬(TopologyByExample.EuclideanEmbeddable (ℕ → unitInterval)) :=
    TopologyByExample.EuclideanEmbeddable.noCube
-- hilbert-cube: embeddable-in-real-line = false
public theorem certefb4b72157b97dac : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) :=
    TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
-- hilbert-cube: fixed-point-property = true
public theorem cert9bf6374faf839998 : TopologyByExample.FixedPointProperty (ℕ → unitInterval) :=
    TopologyByExample.PolishSpaces.fixedPointProperty_hilbertCube
-- hilbert-cube: has-countable-dispersion-set = false
public theorem certa7e54c401b7d4811 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) :=
    TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
-- hilbert-cube: linearly-orderable = false
public theorem cert9951319e4119139f : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) :=
    TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
-- hilbert-cube: locally-orderable = false
public theorem cert9619a6529b7460dc : ¬(TopologyByExample.LocallyOrderableSpace (ℕ → unitInterval)) :=
    TopologyByExample.LocalOrder.hilbertCube
-- hilbert-cube: rigid = false
public theorem certb81e1b972896692d : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) :=
    TopologyByExample.PolishSpaces.hilbertCube_not_rigid
-- hilbert-cube: weakly-infinite-dimensional = false
public theorem cert334e235864588dec : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) :=
    TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
-- Result hilbert-cube/separable-metrizable-embeds: Every separable metrizable space embeds in it
noncomputable example := @TopologyByExample.HilbertCube.exists_isEmbedding
assert_standard_axioms TopologyByExample.HilbertCube.exists_isEmbedding
-- Result hilbert-cube/image-of-cantor-set: A continuous image of the Cantor set
noncomputable example := @TopologyByExample.HilbertCube.exists_continuous_surjective_cantor
assert_standard_axioms TopologyByExample.HilbertCube.exists_continuous_surjective_cantor
-- Condition nonempty of hilbert-cube
public theorem cert58aad2d66a53b8a0 : Nonempty (ℕ → unitInterval) :=
    inferInstance
-- incidence-abelian-nontorsion
noncomputable example : TopologicalSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.cyclic) := inferInstance
-- member incidence-abelian-nontorsion of incidence-spaces: hypothesis abelian, nontorsion; witness M := TopologyByExample.Spaces.Incidence.cyclic
example : ∀ a b : TopologyByExample.Spaces.Incidence.cyclic.G, a * b = b * a :=
    TopologyByExample.Spaces.Incidence.cyclic_comm
example : ∃ g : TopologyByExample.Spaces.Incidence.cyclic.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 :=
    TopologyByExample.Spaces.Incidence.cyclic_order
-- incidence-abelian-nontorsion: abelian-homeomorphism-group = true, from incidence-spaces/abelian-homeomorphism-group, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.Model.comm M h_abelian
-- incidence-abelian-nontorsion: compact-open-homeo-group = true, from incidence-spaces/compact-open-homeo-group, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.compactOpen M.sharp
-- incidence-abelian-nontorsion: countable = true, from incidence-spaces/countable, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    Countable (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact inferInstance
-- incidence-abelian-nontorsion: hyperconnected = true, from incidence-spaces/hyperconnected, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc
-- incidence-abelian-nontorsion: noetherian = true, from incidence-spaces/noetherian, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.noetherian
-- incidence-abelian-nontorsion: biconnected = false, from incidence-spaces/not-biconnected, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X M)) := by
  exact TopologyByExample.FamilyMainClosures.incidence_not_biconnectedSpace
-- incidence-abelian-nontorsion: finite = false, from incidence-spaces/not-finite, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    ¬(Finite (TopologyByExample.Spaces.Incidence.Model.X M)) := by
  exact TopologyByExample.Spaces.Incidence.Model.not_finite M
-- incidence-abelian-nontorsion: torsion-homeomorphism-group = false, from incidence-spaces/not-torsion-homeomorphism-group, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    ¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X M)) := by
  exact TopologyByExample.Spaces.Incidence.Model.aperiodic M h_nontorsion
-- incidence-abelian-nontorsion: second-countable = true, from incidence-spaces/second-countable, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.second M.S
-- incidence-abelian-nontorsion: t1 = true, from incidence-spaces/t1, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    T1Space (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact inferInstance
-- incidence-abelian-nontorsion: uniquely-homogeneous = true, from incidence-spaces/uniquely-homogeneous, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.unique M.sharp
-- incidence-abelian-torsion
noncomputable example : TopologicalSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.ternary) := inferInstance
-- member incidence-abelian-torsion of incidence-spaces: hypothesis abelian, torsion, nonboolean; witness M := TopologyByExample.Spaces.Incidence.ternary
example : ∀ a b : TopologyByExample.Spaces.Incidence.ternary.G, a * b = b * a :=
    TopologyByExample.Spaces.Incidence.ternary_comm
example : ∀ g : TopologyByExample.Spaces.Incidence.ternary.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 :=
    TopologyByExample.Spaces.Incidence.ternary_torsion
example : ∃ x : TopologyByExample.Spaces.Incidence.ternary.G, x⁻¹ ≠ x :=
    TopologyByExample.Spaces.Incidence.ternary_nonbool
-- incidence-abelian-torsion: abelian-homeomorphism-group = true, from incidence-spaces/abelian-homeomorphism-group, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) (h_nonboolean : ∃ x : M.G, x⁻¹ ≠ x) :
    TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.Model.comm M h_abelian
-- incidence-abelian-torsion: compact-open-homeo-group = true, from incidence-spaces/compact-open-homeo-group, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) (h_nonboolean : ∃ x : M.G, x⁻¹ ≠ x) :
    TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.compactOpen M.sharp
-- incidence-abelian-torsion: countable = true, from incidence-spaces/countable, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) (h_nonboolean : ∃ x : M.G, x⁻¹ ≠ x) :
    Countable (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact inferInstance
-- incidence-abelian-torsion: hyperconnected = true, from incidence-spaces/hyperconnected, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) (h_nonboolean : ∃ x : M.G, x⁻¹ ≠ x) :
    PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc
-- incidence-abelian-torsion: noetherian = true, from incidence-spaces/noetherian, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) (h_nonboolean : ∃ x : M.G, x⁻¹ ≠ x) :
    TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.noetherian
-- incidence-abelian-torsion: biconnected = false, from incidence-spaces/not-biconnected, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) (h_nonboolean : ∃ x : M.G, x⁻¹ ≠ x) :
    ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X M)) := by
  exact TopologyByExample.FamilyMainClosures.incidence_not_biconnectedSpace
-- incidence-abelian-torsion: bihomogeneous = false, from incidence-spaces/not-bihomogeneous, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) (h_nonboolean : ∃ x : M.G, x⁻¹ ≠ x) :
    ¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X M)) := by
  exact TopologyByExample.Spaces.Incidence.Model.nonbool M h_nonboolean
-- incidence-abelian-torsion: finite = false, from incidence-spaces/not-finite, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) (h_nonboolean : ∃ x : M.G, x⁻¹ ≠ x) :
    ¬(Finite (TopologyByExample.Spaces.Incidence.Model.X M)) := by
  exact TopologyByExample.Spaces.Incidence.Model.not_finite M
-- incidence-abelian-torsion: second-countable = true, from incidence-spaces/second-countable, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) (h_nonboolean : ∃ x : M.G, x⁻¹ ≠ x) :
    SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.second M.S
-- incidence-abelian-torsion: t1 = true, from incidence-spaces/t1, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) (h_nonboolean : ∃ x : M.G, x⁻¹ ≠ x) :
    T1Space (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact inferInstance
-- incidence-abelian-torsion: torsion-homeomorphism-group = true, from incidence-spaces/torsion-homeomorphism-group, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) (h_nonboolean : ∃ x : M.G, x⁻¹ ≠ x) :
    TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.torsion M.sharp h_torsion
-- incidence-abelian-torsion: uniquely-homogeneous = true, from incidence-spaces/uniquely-homogeneous, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_abelian : ∀ a b : M.G, a * b = b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) (h_nonboolean : ∃ x : M.G, x⁻¹ ≠ x) :
    TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.unique M.sharp
-- incidence-boolean
noncomputable example : TopologicalSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.boolean) := inferInstance
-- member incidence-boolean of incidence-spaces: hypothesis boolean; witness M := TopologyByExample.Spaces.Incidence.boolean
example : ∀ x : TopologyByExample.Spaces.Incidence.boolean.G, x⁻¹ = x :=
    TopologyByExample.Spaces.Incidence.boolean_inv
-- incidence-boolean: bihomogeneous = true, from incidence-spaces/bihomogeneous, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_boolean : ∀ x : M.G, x⁻¹ = x) :
    TopologyByExample.BihomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.bihomogeneous h_boolean
-- incidence-boolean: compact-open-homeo-group = true, from incidence-spaces/compact-open-homeo-group, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_boolean : ∀ x : M.G, x⁻¹ = x) :
    TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.compactOpen M.sharp
-- incidence-boolean: countable = true, from incidence-spaces/countable, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_boolean : ∀ x : M.G, x⁻¹ = x) :
    Countable (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact inferInstance
-- incidence-boolean: hyperconnected = true, from incidence-spaces/hyperconnected, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_boolean : ∀ x : M.G, x⁻¹ = x) :
    PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc
-- incidence-boolean: noetherian = true, from incidence-spaces/noetherian, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_boolean : ∀ x : M.G, x⁻¹ = x) :
    TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.noetherian
-- incidence-boolean: biconnected = false, from incidence-spaces/not-biconnected, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_boolean : ∀ x : M.G, x⁻¹ = x) :
    ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X M)) := by
  exact TopologyByExample.FamilyMainClosures.incidence_not_biconnectedSpace
-- incidence-boolean: finite = false, from incidence-spaces/not-finite, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_boolean : ∀ x : M.G, x⁻¹ = x) :
    ¬(Finite (TopologyByExample.Spaces.Incidence.Model.X M)) := by
  exact TopologyByExample.Spaces.Incidence.Model.not_finite M
-- incidence-boolean: second-countable = true, from incidence-spaces/second-countable, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_boolean : ∀ x : M.G, x⁻¹ = x) :
    SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.second M.S
-- incidence-boolean: t1 = true, from incidence-spaces/t1, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_boolean : ∀ x : M.G, x⁻¹ = x) :
    T1Space (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact inferInstance
-- incidence-boolean: uniquely-homogeneous = true, from incidence-spaces/uniquely-homogeneous, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_boolean : ∀ x : M.G, x⁻¹ = x) :
    TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.unique M.sharp
-- incidence-nonabelian-nontorsion
noncomputable example : TopologicalSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.mixed) := inferInstance
-- member incidence-nonabelian-nontorsion of incidence-spaces: hypothesis nonabelian, nontorsion; witness M := TopologyByExample.Spaces.Incidence.mixed
example : ∃ a b : TopologyByExample.Spaces.Incidence.mixed.G, a * b ≠ b * a :=
    TopologyByExample.Spaces.Incidence.mixed_noncomm
example : ∃ g : TopologyByExample.Spaces.Incidence.mixed.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1 :=
    TopologyByExample.Spaces.Incidence.mixed_order
-- incidence-nonabelian-nontorsion: compact-open-homeo-group = true, from incidence-spaces/compact-open-homeo-group, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.compactOpen M.sharp
-- incidence-nonabelian-nontorsion: countable = true, from incidence-spaces/countable, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    Countable (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact inferInstance
-- incidence-nonabelian-nontorsion: hyperconnected = true, from incidence-spaces/hyperconnected, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc
-- incidence-nonabelian-nontorsion: noetherian = true, from incidence-spaces/noetherian, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.noetherian
-- incidence-nonabelian-nontorsion: abelian-homeomorphism-group = false, from incidence-spaces/not-abelian-homeomorphism-group, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X M)) := by
  exact TopologyByExample.Spaces.Incidence.Model.noncomm M h_nonabelian
-- incidence-nonabelian-nontorsion: biconnected = false, from incidence-spaces/not-biconnected, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X M)) := by
  exact TopologyByExample.FamilyMainClosures.incidence_not_biconnectedSpace
-- incidence-nonabelian-nontorsion: finite = false, from incidence-spaces/not-finite, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    ¬(Finite (TopologyByExample.Spaces.Incidence.Model.X M)) := by
  exact TopologyByExample.Spaces.Incidence.Model.not_finite M
-- incidence-nonabelian-nontorsion: torsion-homeomorphism-group = false, from incidence-spaces/not-torsion-homeomorphism-group, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    ¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X M)) := by
  exact TopologyByExample.Spaces.Incidence.Model.aperiodic M h_nontorsion
-- incidence-nonabelian-nontorsion: second-countable = true, from incidence-spaces/second-countable, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.second M.S
-- incidence-nonabelian-nontorsion: t1 = true, from incidence-spaces/t1, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    T1Space (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact inferInstance
-- incidence-nonabelian-nontorsion: uniquely-homogeneous = true, from incidence-spaces/uniquely-homogeneous, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_nontorsion : ∃ g : M.G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.unique M.sharp
-- incidence-nonabelian-torsion
noncomputable example : TopologicalSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := inferInstance
-- member incidence-nonabelian-torsion of incidence-spaces: hypothesis nonabelian, torsion; witness M := TopologyByExample.Spaces.Incidence.periodic
example : ∃ a b : TopologyByExample.Spaces.Incidence.periodic.G, a * b ≠ b * a :=
    TopologyByExample.Spaces.Incidence.periodic_noncomm
example : ∀ g : TopologyByExample.Spaces.Incidence.periodic.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 :=
    TopologyByExample.Spaces.Incidence.periodic_order
-- incidence-nonabelian-torsion: compact-open-homeo-group = true, from incidence-spaces/compact-open-homeo-group, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.compactOpen M.sharp
-- incidence-nonabelian-torsion: countable = true, from incidence-spaces/countable, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    Countable (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact inferInstance
-- incidence-nonabelian-torsion: hyperconnected = true, from incidence-spaces/hyperconnected, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc
-- incidence-nonabelian-torsion: noetherian = true, from incidence-spaces/noetherian, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.noetherian
-- incidence-nonabelian-torsion: abelian-homeomorphism-group = false, from incidence-spaces/not-abelian-homeomorphism-group, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X M)) := by
  exact TopologyByExample.Spaces.Incidence.Model.noncomm M h_nonabelian
-- incidence-nonabelian-torsion: biconnected = false, from incidence-spaces/not-biconnected, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X M)) := by
  exact TopologyByExample.FamilyMainClosures.incidence_not_biconnectedSpace
-- incidence-nonabelian-torsion: finite = false, from incidence-spaces/not-finite, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    ¬(Finite (TopologyByExample.Spaces.Incidence.Model.X M)) := by
  exact TopologyByExample.Spaces.Incidence.Model.not_finite M
-- incidence-nonabelian-torsion: second-countable = true, from incidence-spaces/second-countable, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    SecondCountableTopology (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.second M.S
-- incidence-nonabelian-torsion: t1 = true, from incidence-spaces/t1, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    T1Space (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact inferInstance
-- incidence-nonabelian-torsion: torsion-homeomorphism-group = true, from incidence-spaces/torsion-homeomorphism-group, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.torsion M.sharp h_torsion
-- incidence-nonabelian-torsion: uniquely-homogeneous = true, from incidence-spaces/uniquely-homogeneous, for every parameter of the hypothesis
example (M : TopologyByExample.Spaces.Incidence.Model) (h_nonabelian : ∃ a b : M.G, a * b ≠ b * a) (h_torsion : ∀ g : M.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X M) := by
  exact TopologyByExample.Spaces.Incidence.unique M.sharp
-- infinite-cage
noncomputable example : TopologicalSpace TopologyByExample.InfiniteCage := inferInstance
-- infinite-cage: completely-metrizable = true
public theorem cert637b880a520eb8da : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteCage :=
    TopologyByExample.InfiniteCage.isCompletelyMetrizableSpace
-- infinite-cage: connected = true
public theorem cert653b2d067d898a24 : PreconnectedSpace TopologyByExample.InfiniteCage :=
    TopologyByExample.InfiniteCage.preconnectedSpace
-- infinite-cage: cut-point-space = false
public theorem cert77861d06857ae1c0 : ¬(TopologyByExample.CutPointSpace TopologyByExample.InfiniteCage) :=
    TopologyByExample.CutMore.cageEnd
-- infinite-cage: embeddable-in-euclidean-space = true
public theorem cert27bead52ae981251 : TopologyByExample.EuclideanEmbeddable TopologyByExample.InfiniteCage :=
    TopologyByExample.EuclideanEmbeddable.spatial
-- infinite-cage: fixed-point-property = false
public theorem certf2b1cd0230532f30 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteCage) :=
    TopologyByExample.InfiniteCage.not_fixedPointProperty
-- infinite-cage: has-countable-dispersion-set = true
public theorem cert082f965532120b05 : TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteCage :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.infiniteCage_hasCountableDispersionSet
-- infinite-cage: has-cut-point = true
public theorem cert7a04104751dbf720 : TopologyByExample.HasCutPoint TopologyByExample.InfiniteCage :=
    TopologyByExample.CutMore.cage
-- infinite-cage: locally-connected = false
public theorem cert854acf617275275c : ¬(LocallyConnectedSpace TopologyByExample.InfiniteCage) :=
    TopologyByExample.InfiniteCage.not_locallyConnectedSpace
-- infinite-cage: path-connected = false
public theorem cert1170394652e988b5 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteCage) :=
    TopologyByExample.InfiniteCage.not_pathPreconnectedSpace
-- infinite-cage: sigma-compact = true
public theorem cert7ec7795a558d394b : SigmaCompactSpace TopologyByExample.InfiniteCage :=
    TopologyByExample.InfiniteCage.sigmaCompactSpace
-- infinite-cage: sigma-connected = false
public theorem cert2f00f10813178e89 : ¬(TopologyByExample.RadialMore.SigmaConnected TopologyByExample.InfiniteCage) :=
    TopologyByExample.RadialMore.cage
-- infinite-cage: totally-path-disconnected = false
public theorem cert514861123aa577a1 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteCage) :=
    TopologyByExample.InfiniteCage.not_totallyPathDisconnectedSpace
-- infinite-cage: weakly-locally-compact = false
public theorem cert8dd374c3e5690c35 : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteCage) :=
    TopologyByExample.InfiniteCage.not_weaklyLocallyCompactSpace
-- Result infinite-cage/pieces: The pieces $D_n$ are pairwise disjoint, compact and path connected
noncomputable example := @TopologyByExample.InfiniteCage.pieces_spec
assert_standard_axioms TopologyByExample.InfiniteCage.pieces_spec
-- Result infinite-cage/g-delta: The infinite cage is a $G_\delta$ subset of space
noncomputable example := @TopologyByExample.InfiniteCage.isGδ_cage
assert_standard_axioms TopologyByExample.InfiniteCage.isGδ_cage
-- Result infinite-cage/no-compact-neighbourhood: The end $(0, 5/2, 0)$ of $B_1$ has no compact neighbourhood
noncomputable example := @TopologyByExample.InfiniteCage.not_isCompact_of_mem_nhds_corner
assert_standard_axioms TopologyByExample.InfiniteCage.not_isCompact_of_mem_nhds_corner
-- Condition nonempty of infinite-cage
public theorem certbf010b644d3c91f0 : Nonempty TopologyByExample.InfiniteCage :=
    inferInstance
-- kannan-rajagopalan-hart
noncomputable example : TopologicalSpace TopologyByExample.Kannan.Space := inferInstance
-- kannan-rajagopalan-hart: countable-endomorphisms = true
public theorem certfc02d94b8f6fd8eb : TopologyByExample.CountableEndomorphisms TopologyByExample.Kannan.Space :=
    inferInstance
-- kannan-rajagopalan-hart: finite = false
public theorem cert412423fc1cd6ff42 : ¬(Finite TopologyByExample.Kannan.Space) :=
    TopologyByExample.Kannan.infinite_space
-- kannan-rajagopalan-hart: t2 = true
public theorem cert36fa929fc6b4aabc : T2Space TopologyByExample.Kannan.Space :=
    inferInstance
-- Condition nonempty of kannan-rajagopalan-hart
public theorem cert59c60d05024c0800 : Nonempty TopologyByExample.Kannan.Space :=
    inferInstance
-- Condition nontrivial of kannan-rajagopalan-hart
public theorem cert63d18fe425c6d564 : Nontrivial TopologyByExample.Kannan.Space :=
    inferInstance
-- kirch-space
noncomputable example : TopologicalSpace TopologyByExample.KirchSpace := inferInstance
-- kirch-space: connected = true
public theorem cert1511519d176da300 : PreconnectedSpace TopologyByExample.KirchSpace :=
    inferInstance
-- kirch-space: countable-endomorphisms = false
public theorem cert89b8005dc183a2e6 : ¬(TopologyByExample.CountableEndomorphisms TopologyByExample.KirchSpace) :=
    TopologyByExample.MoreEndomorphisms.kirch
-- kirch-space: countable = true
public theorem cert64cecfcccc1e0af7 : Countable TopologyByExample.KirchSpace :=
    inferInstance
-- kirch-space: first-countable = true
public theorem certd079067d85776186 : FirstCountableTopology TopologyByExample.KirchSpace :=
    inferInstance
-- kirch-space: fixed-point-property = false
public theorem cert6822d9b9c5d822be : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KirchSpace) :=
    TopologyByExample.ArithProgSpace.not_fixedPointProperty
-- kirch-space: has-cut-point = false
public theorem certf83cfa7f63439082 : ¬(TopologyByExample.HasCutPoint TopologyByExample.KirchSpace) :=
    TopologyByExample.CutMore.kirch
-- kirch-space: has-isolated-point = false
public theorem certbf582fd56e79d06f : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) :=
    TopologyByExample.KirchSpace.not_hasIsolatedPoint
-- kirch-space: homogeneous = false
public theorem cert5da625eed21aef00 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.KirchSpace) :=
    TopologyByExample.KirchSpace.not_homogeneous
-- kirch-space: locally-connected = true
public theorem cert725058ff804090b7 : LocallyConnectedSpace TopologyByExample.KirchSpace :=
    TopologyByExample.KirchSpace.instLocallyConnectedSpace
-- kirch-space: semiregular = false
public theorem certd3c3467f3e13e91a : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) :=
    TopologyByExample.KirchSpace.not_semiregularSpace
-- kirch-space: t2 = true
public theorem cert20d5d9fbae6f6465 : T2Space TopologyByExample.KirchSpace :=
    inferInstance
-- kirch-space: urysohn = false
public theorem certba14f25029ef0f80 : ¬(T25Space TopologyByExample.KirchSpace) :=
    TopologyByExample.KirchSpace.not_t25Space
-- Result kirch-space/prime-subbase: The progressions modulo primes generate the topology
noncomputable example := @TopologyByExample.KirchSpace.topology_eq_generateFrom
assert_standard_axioms TopologyByExample.KirchSpace.topology_eq_generateFrom
-- Result kirch-space/multiples-in-closure: The closure of a progression contains the multiples of its modulus
noncomputable example := @TopologyByExample.KirchSpace.mem_closure_prog_of_dvd
assert_standard_axioms TopologyByExample.KirchSpace.mem_closure_prog_of_dvd
-- Result kirch-space/closures-meet: The closures of any two nonempty open sets meet
noncomputable example := @TopologyByExample.KirchSpace.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.KirchSpace.closure_inter_closure_nonempty
-- Result kirch-space/progressions-connected: Every progression with a squarefree modulus is connected
noncomputable example := @TopologyByExample.KirchSpace.isPreconnected_prog
assert_standard_axioms TopologyByExample.KirchSpace.isPreconnected_prog
-- Condition nonempty of kirch-space
public theorem cert1633fc024a90b541 : Nonempty TopologyByExample.KirchSpace :=
    inferInstance
-- klein-bottle-stick
noncomputable example : TopologicalSpace TopologyByExample.CWKleinBottle.Stick := inferInstance
-- klein-bottle-stick: aspherical = true
public theorem certd8161c8560205857 : TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle.Stick :=
    TopologyByExample.CWKleinBottle.Stick.asph
-- klein-bottle-stick: compact = true
public theorem cert9d76cdb1589091e7 : CompactSpace TopologyByExample.CWKleinBottle.Stick :=
    TopologyByExample.CWKleinBottle.Stick.compact
-- klein-bottle-stick: connected = true
public theorem certea87700154a14769 : PreconnectedSpace TopologyByExample.CWKleinBottle.Stick :=
    TopologyByExample.CWKleinBottle.Stick.connected
-- klein-bottle-stick: cw-complex = true
public theorem cert734934f594ea22e8 : TopologyByExample.CWComplexSpace TopologyByExample.CWKleinBottle.Stick :=
    TopologyByExample.CWKleinBottle.Stick.cw
-- klein-bottle-stick: euler-characteristic-zero = true
public theorem cert28943730ebb09388 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle.Stick :=
    TopologyByExample.CWKleinBottle.Stick.eulerZero
-- klein-bottle-stick: finitely-many-orbits = true
public theorem cert0be18a6a4244297c : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CWKleinBottle.Stick :=
    TopologyByExample.CWKleinBottle.Stick.orbits
-- klein-bottle-stick: fixed-point-property = false
public theorem cert7d169038c99fa53d : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CWKleinBottle.Stick) :=
    TopologyByExample.CWKleinBottle.Stick.fpp
-- klein-bottle-stick: homeomorphism-fixed-point-property = true
public theorem cert8fd62ac167b6e4e5 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle.Stick :=
    TopologyByExample.CWKleinBottle.Stick.hfpp
-- klein-bottle-stick: homogeneous = false
public theorem cert3e24869e795cfc77 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CWKleinBottle.Stick) :=
    TopologyByExample.CWKleinBottle.Stick.not_homogeneous
-- klein-bottle-stick: torsion-free-homology = false
public theorem cert6ed296d5953efff3 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle.Stick) :=
    TopologyByExample.CWKleinBottle.Stick.homology
-- klein-bottle-stick: trivial-first-homology = false
public theorem cert64c94042122e96d1 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle.Stick) :=
    TopologyByExample.CWKleinBottle.Stick.first
-- Condition nonempty of klein-bottle-stick
public theorem certafb90dde0b95c87a : Nonempty TopologyByExample.CWKleinBottle.Stick :=
    inferInstance
-- knaster-stone-cech-naturals-bouquet
noncomputable example : TopologicalSpace TopologyByExample.ListWedge.BetaBouquet := inferInstance
-- knaster-stone-cech-naturals-bouquet: cardinality-2-to-c = true
public theorem certd3832b0fc03bb0c1 : Cardinal.mk TopologyByExample.ListWedge.BetaBouquet = 2 ^ Cardinal.continuum :=
    TopologyByExample.ListWedge.BetaBouquet.cardinal
-- knaster-stone-cech-naturals-bouquet: cardinality-at-most-2-to-c = true
public theorem certf98e34f825f61eae : Cardinal.mk TopologyByExample.ListWedge.BetaBouquet ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.ListWedge.BetaBouquet.cardinal.le
-- knaster-stone-cech-naturals-bouquet: completely-regular = true
public theorem cert98813b7b1b69f28d : CompletelyRegularSpace TopologyByExample.ListWedge.BetaBouquet :=
    inferInstance
-- knaster-stone-cech-naturals-bouquet: contains-beta-nat = true
public theorem cert66c7d0968bd9bc0e : TopologyByExample.ContainsBetaNat TopologyByExample.ListWedge.BetaBouquet :=
    inferInstance
-- knaster-stone-cech-naturals-bouquet: has-dispersion-point = true
public theorem certbabfdcc845a28e99 : TopologyByExample.HasDispersionPoint TopologyByExample.ListWedge.BetaBouquet :=
    inferInstance
-- knaster-stone-cech-naturals-bouquet: paracompact = true
public theorem cert7aceca36ebafad2f : ParacompactSpace TopologyByExample.ListWedge.BetaBouquet :=
    TopologyByExample.ListWedge.BetaBouquet.paracompactSpace
-- knaster-stone-cech-naturals-bouquet: realcompact = true
public theorem cert78651784ddebdcfc : TopologyByExample.RealcompactSpace TopologyByExample.ListWedge.BetaBouquet :=
    TopologyByExample.ListWedge.BetaBouquet.realcompactSpace
-- knaster-stone-cech-naturals-bouquet: t2 = true
public theorem cert796a1e7586b49ea7 : T2Space TopologyByExample.ListWedge.BetaBouquet :=
    inferInstance
-- Condition nonempty of knaster-stone-cech-naturals-bouquet
public theorem cert5c1b0ab391a7aed3 : Nonempty TopologyByExample.ListWedge.BetaBouquet :=
    inferInstance
-- kulesza-space
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace := inferInstance
-- kulesza-space: cardinality-c = true
public theorem certce426686bceaf243 : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace = Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.kuleszaSpace_cardinality_c
-- kulesza-space: compact-open-homeo-group = false
public theorem cert3a3c8c893cf815af : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace) :=
    TopologyByExample.OpenProblems.Solutions.Kulesza.not_compactOpen
-- kulesza-space: completely-metrizable = true
public theorem cert13501caeecfedc84 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace :=
    TopologyByExample.OpenProblems.Solutions.Kulesza.completelyMetrizable
-- kulesza-space: linearly-orderable = false
public theorem cert7d679d2145edca9c : ¬(∃ o : LinearOrder TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace, @OrderTopology TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace _ o.toPreorder) :=
    TopologyByExample.OpenProblemFrontierSpaces.kuleszaSpace_not_linearlyOrderable
-- kulesza-space: metrizable = true
public theorem certdba70e827193db00 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace :=
    TopologyByExample.OpenProblemFrontierSpaces.kuleszaSpace_metrizable
-- kulesza-space: scattered = false
public theorem certc5dc5447a0cfa0f2 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace) :=
    TopologyByExample.ScatteredGaps.kulesza
-- kulesza-space: weakly-locally-compact = false
public theorem certad58ecc517d4a0c2 : ¬(WeaklyLocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace) :=
    TopologyByExample.OpenProblemFrontierSpaces.kuleszaSpace_not_weaklyLocallyCompact
-- kulesza-space: zero-dimensional = true
public theorem cert4f52a26759780ac3 : ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace :=
    TopologyByExample.OpenProblemFrontierSpaces.kuleszaSpace_zeroDimensional
-- Condition nonempty of kulesza-space
public theorem cert1a199fc5a5726f7f : Nonempty TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace :=
    by nonempty_of_literal (TopologyByExample.OpenProblemFrontierSpaces.kuleszaSpace_not_weaklyLocallyCompact)
-- miller-diamond-compact-attachment
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) := inferInstance
-- miller-diamond-compact-attachment: biconnected = true
public theorem cert1d720c1d7e1848c5 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondCompact.biconnectedSpace required_pos_diamond
-- miller-diamond-compact-attachment: cardinality-c = true
public theorem certacdc13924c2e0383 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.millerDiamondCompact_card_eq_c required_pos_diamond
-- miller-diamond-compact-attachment: completely-normal = true
public theorem cert6b643c91e8523baa (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondCompact.completelyNormalSpace required_pos_diamond
-- miller-diamond-compact-attachment: countably-metacompact = true
public theorem cert9fa57f2615937df0 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondCompact.countablyMetacompactSpace required_pos_diamond
-- miller-diamond-compact-attachment: has-countable-dispersion-set = true
public theorem cert898b87aacf32d48d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.millerDiamondCompact_hasCountableDispersionSet required_pos_diamond
-- miller-diamond-compact-attachment: has-dispersion-point = false
public theorem certb394343894e92d3b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond)) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondCompact.not_hasDispersionPoint required_pos_diamond
-- miller-diamond-compact-attachment: paracompact = true
public theorem cert23ab2fe8a0dbb65c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.CompactParacompactProfiles.millerDiamondCompact_paracompactSpace required_pos_diamond
-- miller-diamond-compact-attachment: perfectly-normal = false
public theorem cert9af2493dbea899da (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond)) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondCompact.not_perfectlyNormalSpace required_pos_diamond
-- miller-diamond-compact-attachment: separable = true
public theorem cert0c44e8245b3383ef (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.millerDiamondCompact_separableSpace required_pos_diamond
-- miller-diamond-compact-attachment: sequential = false
public theorem cert5de691e3c262473d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.millerDiamondCompact_not_sequentialSpace required_pos_diamond
-- miller-diamond-compact-attachment: sequentially-discrete = false
public theorem cert969befb84d727977 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.millerDiamondCompact_not_sequentiallyDiscreteSpace required_pos_diamond
-- miller-diamond-compact-attachment: t2 = true
public theorem cert7a4304f2bda8e157 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondCompact.t2Space required_pos_diamond
-- Condition nonempty of miller-diamond-compact-attachment
public theorem certd692313f3f6cee6d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondCompact.nonempty required_pos_diamond
-- Condition nontrivial of miller-diamond-compact-attachment
public theorem cert9aa623ab9663eda2 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondCompact.nontrivial required_pos_diamond
-- modified-telophase
noncomputable example : TopologicalSpace TopologyByExample.ModifiedTelophase := inferInstance
-- modified-telophase: baire = true
public theorem certe0684994578c6f8f : BaireSpace TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.baireSpace
-- modified-telophase: biconnected = false
public theorem certf89a7e28e3957797 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_biconnected
-- modified-telophase: closed-retracts = true
public theorem certc006b1431555902e : TopologyByExample.ClosedRetracts TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.closedRetracts
-- modified-telophase: compact = true
public theorem cert5fa0e19782610474 : CompactSpace TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.compactSpace
-- modified-telophase: connected = true
public theorem certe5a436d2f21fe69d : PreconnectedSpace TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.preconnectedSpace
-- modified-telophase: cozero-complemented = true
public theorem cert66b65f9241d6dbb4 : TopologyByExample.CozeroComplementedSpace TopologyByExample.ModifiedTelophase :=
    TopologyByExample.CozeroMore.modifiedTelo
-- modified-telophase: has-countable-dispersion-set = true
public theorem cert8d59958533fbd4db : TopologyByExample.HasCountableDispersionSet TopologyByExample.ModifiedTelophase :=
    TopologyByExample.TailCleanupMainClosures.modifiedTelophase_hasCountableDispersionSet
-- modified-telophase: locally-compact = false
public theorem cert99f2f4853ecf0805 : ¬(LocallyCompactSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.TailCleanup2MainClosures.modifiedTelophase_not_locallyCompactSpace
-- modified-telophase: locally-connected = false
public theorem certe5f211279a432ad4 : ¬(LocallyConnectedSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_locallyConnectedSpace
-- modified-telophase: locally-orderable = true
public theorem cert6de6efadd4c9e9ae : TopologyByExample.LocallyOrderableSpace TopologyByExample.ModifiedTelophase :=
    TopologyByExample.LocalMore.modified_telo
-- modified-telophase: path-connected = false
public theorem cert5b76b8d4e99ee4f8 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_pathPreconnectedSpace
-- modified-telophase: second-countable = true
public theorem certed3389b0e47bbf2d : SecondCountableTopology TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.secondCountableTopology
-- modified-telophase: semi-hausdorff = false
public theorem certe9bb10ef8c90ba6a : ¬(TopologyByExample.SemiHausdorffSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_semiHausdorff
-- modified-telophase: semiregular = false
public theorem cert3b1a09da263b7330 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_semiregularSpace
-- modified-telophase: strongly-connected = false
public theorem cert43d26dd533ce5c1f : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_stronglyConnectedSpace
-- modified-telophase: t1 = true
public theorem certb4fd2095221d74b9 : T1Space TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.t1Space
-- modified-telophase: totally-path-disconnected = false
public theorem cert3deaded7094ce72e : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_totallyPathDisconnectedSpace
-- Result modified-telophase/closures-of-neighbourhoods: Closures of neighbourhoods of $\infty_E$
noncomputable example := @TopologyByExample.ModifiedTelophase.closure_mem_nhds_top
assert_standard_axioms TopologyByExample.ModifiedTelophase.closure_mem_nhds_top
-- Condition nonempty of modified-telophase
public theorem cert51061f7e0c374151 : Nonempty TopologyByExample.ModifiedTelophase :=
    inferInstance
-- niemytzki-plane
noncomputable example : TopologicalSpace TopologyByExample.Niemytzki := inferInstance
-- niemytzki-plane: baire = true
public theorem cert240e9883e80c0efb : BaireSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.baireSpace
-- niemytzki-plane: cardinality-c = true
public theorem cert506087f929f0b3d0 : Cardinal.mk TopologyByExample.Niemytzki = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.niemytzki
-- niemytzki-plane: cech-complete = true
public theorem certb161513d519287c0 : TopologyByExample.CechCompleteSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.cechComplete
-- niemytzki-plane: closed-discrete-continuum = true
public theorem cert7f42402718160044 : ∃ s : Set TopologyByExample.Niemytzki, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.Niemytzki.exists_closed_discrete_continuum_le
-- niemytzki-plane: completely-regular = true
public theorem cert98559d52ffaf9911 : CompletelyRegularSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.completelyRegularSpace
-- niemytzki-plane: contractible = true
public theorem cert9fcbfd9a2016d426 : ContractibleSpace TopologyByExample.Niemytzki :=
    TopologyByExample.HomotopyMore.niemytzki
-- niemytzki-plane: countably-metacompact = true
public theorem certf1836a5973155cf7 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.countablyMetacompactSpace
-- niemytzki-plane: developable = true
public theorem cert02fcbb7b7701ca9e : TopologyByExample.Develop.Developable TopologyByExample.Niemytzki :=
    TopologyByExample.Develop.niemytzki
-- niemytzki-plane: first-countable = true
public theorem cert9230c615c9438393 : FirstCountableTopology TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.firstCountableTopology
-- niemytzki-plane: fixed-point-property = false
public theorem certba8d51940cf2b03f : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Niemytzki) :=
    TopologyByExample.Niemytzki.not_fixedPointProperty
-- niemytzki-plane: has-countable-dispersion-set = false
public theorem cert6f34634d9072743d : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Niemytzki) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.niemytzki_not_hasCountableDispersionSet
-- niemytzki-plane: has-cut-point = false
public theorem cert956f0f6e3cc29339 : ¬(TopologyByExample.HasCutPoint TopologyByExample.Niemytzki) :=
    TopologyByExample.CutMore.niemytzki
-- niemytzki-plane: locally-arc-connected = true
public theorem certc5deaf696b5bcdbd : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.locallyArcConnectedSpace
-- niemytzki-plane: locally-metrizable = true
public theorem cert5c176be30e1ec653 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.Niemytzki :=
    TopologyByExample.LocalMore.niemytzki
-- niemytzki-plane: meta-lindelof = false
public theorem cert981a0ab00ba44e6f : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.Niemytzki) :=
    TopologyByExample.SatV2.not_metaLindelofSpace
-- niemytzki-plane: nowhere-locally-compact = false
public theorem cert7bf904b4a92baa64 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.Niemytzki) :=
    TopologyByExample.Niemytzki.not_nowhere
-- niemytzki-plane: path-connected = true
public theorem cert0ee2b7a2a12cbdf6 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.pathPreconnectedSpace
-- niemytzki-plane: pseudocompact = false
public theorem cert14fafdfbb50164cb : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Niemytzki) :=
    TopologyByExample.Niemytzki.not_pseudocompactSpace
-- niemytzki-plane: pseudonormal = false
public theorem cert467c02dbd62eaa45 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.Niemytzki) :=
    TopologyByExample.Niemytzki.not_pseudonormal
-- niemytzki-plane: separable-compression = true
public theorem certf16ffac61a7e8ba8 : TopologyByExample.SeparableCompression TopologyByExample.Niemytzki :=
    TopologyByExample.SeparableCompression.niemytzki
-- niemytzki-plane: separable = true
public theorem cert4590c5389f0d040e : TopologicalSpace.SeparableSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.separableSpace
-- niemytzki-plane: sigma-locally-finite-k-network = false
public theorem cert0bbbf395a8e3189f : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.Niemytzki) :=
    TopologyByExample.Niemytzki.not_sigmaLocallyFiniteKNetwork
-- niemytzki-plane: sigma-locally-finite-network = true
public theorem certda5f910841bba17d : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.sigmaLocallyFiniteNetwork
-- niemytzki-plane: t2 = true
public theorem cert4afdf176aa69ba99 : T2Space TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.t2Space
-- niemytzki-plane: weakly-locally-compact = false
public theorem certccd5d74e6b743575 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Niemytzki) :=
    TopologyByExample.Niemytzki.not_weaklyLocallyCompactSpace
-- Result niemytzki-plane/finer-than-euclidean: The topology is finer than the Euclidean topology
noncomputable example := @TopologyByExample.Niemytzki.continuous_toPlane
assert_standard_axioms TopologyByExample.Niemytzki.continuous_toPlane
-- Result niemytzki-plane/open-half-plane-euclidean: The open half-plane is an open Euclidean subspace
noncomputable example := @TopologyByExample.Niemytzki.isOpenEmbedding_ofUpper
assert_standard_axioms TopologyByExample.Niemytzki.isOpenEmbedding_ofUpper
-- Result niemytzki-plane/axis-closed-discrete: The axis is closed, discrete, of cardinality continuum
noncomputable example := @TopologyByExample.Niemytzki.isClosed_discreteTopology_mk_axis
assert_standard_axioms TopologyByExample.Niemytzki.isClosed_discreteTopology_mk_axis
-- Condition nonempty of niemytzki-plane
public theorem certf7fedbb61a374f80 : Nonempty TopologyByExample.Niemytzki :=
    inferInstance
-- novak-cofinite-extension
noncomputable example : TopologicalSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space := inferInstance
-- novak-cofinite-extension: arc-connected = true
public theorem certa6be1751657ed4cd : TopologyByExample.ArcConnectedSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_arcConnected
-- novak-cofinite-extension: baire = true
public theorem cert5ca268b1bf0f9d7d : BaireSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    @TopologyByExample.baireSpace_of_prod_left TopologyByExample.Spaces.NovakCofiniteExtension.Space TopologyByExample.Spaces.NovakCofiniteExtension.Space _ _ inferInstance TopologyByExample.Spaces.NovakCofiniteExtension.baireSpace_square
-- novak-cofinite-extension: cardinality-at-most-2-to-c = true
public theorem cert6265bb2ba69814dc : Cardinal.mk TopologyByExample.Spaces.NovakCofiniteExtension.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_cardinality_le
-- novak-cofinite-extension: cardinality-c = false
public theorem certa09c28175644d40d : ¬(Cardinal.mk TopologyByExample.Spaces.NovakCofiniteExtension.Space = Cardinal.continuum) :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_not_cardinality_c
-- novak-cofinite-extension: coherent = true
public theorem certd23ce511d3959bf2 : TopologyByExample.CoherentSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_coherent
-- novak-cofinite-extension: compact = false
public theorem cert6e1e41047885ab1b : ¬(CompactSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.Spaces.NovakCofiniteExtension.not_compactSpace
-- novak-cofinite-extension: countable-tightness = false
public theorem certc9527e656f92f5ab : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_not_countablyTight
-- novak-cofinite-extension: countable = false
public theorem cert349c1144a91cb947 : ¬(Countable TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.Spaces.NovakCofiniteExtension.not_countable
-- novak-cofinite-extension: countably-compact = true
public theorem cert9874ee47557123f7 : CountablyCompactSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    TopologyByExample.Spaces.NovakCofiniteExtension.countablyCompactSpace
-- novak-cofinite-extension: has-countable-dispersion-set = false
public theorem cert28018a266a437c8f : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_not_hasCountableDispersionSet
-- novak-cofinite-extension: hyperconnected = true
public theorem certf7bed79d7de6c6b1 : PreirreducibleSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    TopologyByExample.Spaces.NovakCofiniteExtension.preirreducibleSpace
-- novak-cofinite-extension: locally-arc-connected = true
public theorem cert8046fadea8754bd7 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_locallyArcConnected
-- novak-cofinite-extension: second-category = true
public theorem certc56614e63d368734 : ¬ IsMeagre (Set.univ : Set TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_secondCategory
-- novak-cofinite-extension: separable = true
public theorem cert85d1cc214663fac2 : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_separable
-- novak-cofinite-extension: sequentially-compact = false
public theorem certe4795470795b43af : ¬(SeqCompactSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_not_seqCompact
-- novak-cofinite-extension: t1 = true
public theorem cert3365c23fb3d26fd7 : T1Space TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    TopologyByExample.Spaces.NovakCofiniteExtension.t1Space
-- novak-cofinite-extension: unique-sequential-limits = false
public theorem cert64364fd57337e05e : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.MultipleLimits.novak
-- novak-cofinite-extension: weakly-locally-compact = false
public theorem certcb2a276b9eaac81a : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_not_weaklyLocallyCompact
-- novak-cofinite-extension: cardinality-2-to-c = true
public theorem cert41b1fddf21a9bac2 : Cardinal.mk TopologyByExample.Spaces.NovakCofiniteExtension.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.novakCofinite_size
-- novak-cofinite-extension: weight-at-most-c = true
public theorem cert562f39a9fb1f15cd : TopologyByExample.WeightAtMostContinuum TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.novakCofinite_weight)
-- novak-cofinite-extension: countable-spread = false
public theorem certff386581cd4564ef : ¬(TopologyByExample.CountableSpread TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinite_spread))
-- novak-cofinite-extension: gdelta-points = false
public theorem certc53e11c95bff23a9 : ¬(∀ x : TopologyByExample.Spaces.NovakCofiniteExtension.Space, IsGδ ({x} : Set TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinite_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- novak-cofinite-extension: lindelof = false
public theorem cert41db38df2c765d31 : ¬(LindelofSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinite_lindelofDegree))
-- novak-cofinite-extension: countable-pi-character = false
public theorem certba51374d6c1c31f6 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinite_piCharacter))
-- Condition nonempty of novak-cofinite-extension
public theorem cert27933f4aa99a39e8 : Nonempty TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    inferInstance
-- omega-one-times-continuum-cube
noncomputable example : TopologicalSpace (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) := inferInstance
-- omega-one-times-continuum-cube: cardinality-c = false
public theorem cert6f8c408cdb7026bd : ¬(Cardinal.mk (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) = Cardinal.continuum) :=
    TopologyByExample.ContinuumCubeProducts.not_cardinalityContinuum_prod TopologyByExample.OmegaOne
-- omega-one-times-continuum-cube: cardinality-less-than-c = false
public theorem certb687d442ec8af48c : ¬(Cardinal.mk (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) < Cardinal.continuum) :=
    TopologyByExample.ContinuumCubeProducts.not_cardinalityLessThanContinuum_prod TopologyByExample.OmegaOne
-- omega-one-times-continuum-cube: countably-compact = true
public theorem cert0f3cce2ba15ffc63 : CountablyCompactSpace (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) :=
    TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_omegaOne
-- omega-one-times-continuum-cube: normal = false
public theorem cert6ec4e8ca378634d2 : ¬(NormalSpace (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube)) :=
    TopologyByExample.ContinuumCubeProducts.not_normalSpace_omegaOne
-- omega-one-times-continuum-cube: sequentially-compact = false
public theorem cert4f5203e3839a4a27 : ¬(SeqCompactSpace (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube)) :=
    TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.OmegaOne
-- omega-one-times-continuum-cube: countable-pi-character = false
public theorem certe5e8c03df830029e : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.omegaOneCube_piCharacter))
-- omega-one-times-continuum-cube: gdelta-points = false
public theorem cert24323007b51bdf43 : ¬(∀ x : (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube), IsGδ ({x} : Set (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.omegaOneCube_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- omega-one-times-continuum-cube: countable-spread = false
public theorem cert3348afd3b0c14c13 : ¬(TopologyByExample.CountableSpread (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube)) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.omegaOneCube_spread))
-- omega-one-times-continuum-cube: countable-tightness = false
public theorem certa93d2da1a6e89f3d : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube)) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.omegaOneCube_tightness))
-- omega-one-times-continuum-cube: density-at-most-c = true
public theorem cert93584e4397a79b74 : TopologyByExample.Cardinals.density (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) ≤ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.omegaOneCube_density.trans Cardinal.aleph_one_le_continuum
-- Condition nonempty of omega-one-times-continuum-cube
public theorem cert4dfae66c1351a2bc : Nonempty (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) :=
    inferInstance
-- opc-rationals-square
noncomputable example : TopologicalSpace (OnePoint ℚ × OnePoint ℚ) := inferInstance
-- opc-rationals-square: closed-retracts = false
public theorem certe7dc13b5ccdb61e9 : ¬(TopologyByExample.ClosedRetracts (OnePoint ℚ × OnePoint ℚ)) :=
    TopologyByExample.OpcRationals.not_closedRetracts_square
-- opc-rationals-square: countable-endomorphisms = false
public theorem cert69f234f545fe9384 : ¬(TopologyByExample.CountableEndomorphisms (OnePoint ℚ × OnePoint ℚ)) :=
    TopologyByExample.MoreEndomorphisms.square
-- opc-rationals-square: countable-k-network = true
public theorem certa334bc10d6e42fbe : TopologyByExample.CountableKNetwork (OnePoint ℚ × OnePoint ℚ) :=
    TopologyByExample.OpcRationalsSquare.countableKNetwork
-- opc-rationals-square: countable = true
public theorem cert80a5048d1140b141 : Countable (OnePoint ℚ × OnePoint ℚ) :=
    inferInstance
-- opc-rationals-square: fixed-point-property = true
public theorem cert82b5916d92d9b1fc : TopologyByExample.FixedPointProperty (OnePoint ℚ × OnePoint ℚ) :=
    TopologyByExample.OpcRationals.fixedPointProperty_square
-- opc-rationals-square: hereditarily-paracompact = false
public theorem cert37c10e39c276336f : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint ℚ × OnePoint ℚ)) :=
    TopologyByExample.CoverMore.square
-- opc-rationals-square: homogeneous = false
public theorem cert6e00ffc8af0a48b7 : ¬(TopologyByExample.HomogeneousSpace (OnePoint ℚ × OnePoint ℚ)) :=
    TopologyByExample.OpcRationals.not_homogeneous_square
-- opc-rationals-square: kc-space = false
public theorem certf163e4c6213bf3ff : ¬(TopologyByExample.KCSpace (OnePoint ℚ × OnePoint ℚ)) :=
    TopologyByExample.CantorDoubleLimits.rationalSquare
-- opc-rationals-square: semi-hausdorff = false
public theorem certcc40d30edc1f9b34 : ¬(TopologyByExample.SemiHausdorffSpace (OnePoint ℚ × OnePoint ℚ)) :=
    TopologyByExample.OpcRationalsSquare.not_semiHausdorff
-- opc-rationals-square: semiregular = false
public theorem certbbaaacf1e01f98cb : ¬(TopologyByExample.SemiregularSpace (OnePoint ℚ × OnePoint ℚ)) :=
    TopologyByExample.OpcRationalsSquare.not_semiregularSpace
-- opc-rationals-square: first-countable = false
public theorem cert9fe6ca2549a93907 : ¬(FirstCountableTopology (OnePoint ℚ × OnePoint ℚ)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.opc_rationals_square_character.ge))
-- open-extension-many-chains-top-scott
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) := inferInstance
-- Condition nonempty of open-extension-many-chains-top-scott
public theorem certa878fffca86ef57c : Nonempty (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
    inferInstance
-- Condition nontrivial of open-extension-many-chains-top-scott
public theorem cert9a74eccdb00cd609 : Nontrivial (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
    inferInstance
-- ordinal-fan
noncomputable example : TopologicalSpace TopologyByExample.OrdinalFan := inferInstance
-- ordinal-fan: cardinality-at-most-2-to-c = true
public theorem certd863477d8d5b3a36 : Cardinal.mk TopologyByExample.OrdinalFan ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster3MainClosures.ordinalFan_cardinality_le_two_pow_c
-- ordinal-fan: countable-chain-condition = false
public theorem cert11dce6e53d5a8b52 : ¬(∀ S : Set (Set TopologyByExample.OrdinalFan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster3MainClosures.ordinalFan_not_ccc
-- ordinal-fan: countably-compact = true
public theorem cert54330e5e2d1f4a57 : CountablyCompactSpace TopologyByExample.OrdinalFan :=
    TopologyByExample.OrdinalFan.instCountablyCompactSpace
-- ordinal-fan: extremally-disconnected = false
public theorem cert818258fd7dda6eff : ¬(ExtremallyDisconnected TopologyByExample.OrdinalFan) :=
    TopologyByExample.MediumCluster3MainClosures.ordinalFan_not_extremallyDisconnected
-- ordinal-fan: frechet-urysohn = true
public theorem certbb0d9ec73d035b11 : FrechetUrysohnSpace TopologyByExample.OrdinalFan :=
    TopologyByExample.OrdinalFan.instFrechetUrysohnSpace
-- ordinal-fan: kc-square = true
public theorem cert7ea9820e0bee3cd9 : TopologyByExample.KCSquare TopologyByExample.OrdinalFan :=
    TopologyByExample.OrdinalFan.instKCSquare
-- ordinal-fan: scattered = true
public theorem cert7637117034eaff96 : TopologyByExample.ScatteredSpace TopologyByExample.OrdinalFan :=
    TopologyByExample.ScatteredGaps.ordinal
-- ordinal-fan: t2 = false
public theorem cert5eba6f932eaf9106 : ¬(T2Space TopologyByExample.OrdinalFan) :=
    TopologyByExample.OrdinalFan.not_t2Space
-- ordinal-fan: weakly-locally-compact = false
public theorem cert7c52d23343f32412 : ¬(WeaklyLocallyCompactSpace TopologyByExample.OrdinalFan) :=
    TopologyByExample.MediumCluster3MainClosures.ordinalFan_not_weaklyLocallyCompactSpace
-- ordinal-fan: cardinality-aleph-one = true
public theorem cert5fe7f1732f79fb6c : Cardinal.mk TopologyByExample.OrdinalFan = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_ordinalFan
-- ordinal-fan: countable-pi-character = true
public theorem certdfe36f1c439ce59c : TopologyByExample.CountablePiCharacter TopologyByExample.OrdinalFan :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.piCharacter_ordinalFan (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- ordinal-fan: gdelta-points = true
public theorem certb6e2e29c7f4a5efa : ∀ x : TopologyByExample.OrdinalFan, IsGδ ({x} : Set TopologyByExample.OrdinalFan) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.pseudocharacter_ordinalFan)
-- ordinal-fan: second-countable = false
public theorem cert5ef05375e7e919e5 : ¬(SecondCountableTopology TopologyByExample.OrdinalFan) :=
    mt TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_ordinalFanCof) TopologyByExample.Cardinals.Standard.weight_ordinalFan.ge))
-- ordinal-fan: first-countable = false
public theorem certf25ac1308a49a49b : ¬(FirstCountableTopology TopologyByExample.OrdinalFan) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_ordinalFanCof) TopologyByExample.Cardinals.Standard.character_ordinalFan.ge))
-- ostaszewski-compactification
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) := inferInstance
-- ostaszewski-compactification: cardinality-at-most-c = true
public theorem certa907b6354c7f9b61 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) ≤ Cardinal.continuum :=
    TopologyByExample.Ostaszewski.cardinalityAtMostContinuum_ostaszewskiCompact required_pos_diamond
-- ostaszewski-compactification: cardinality-c = true
public theorem cert3558df6cde3b319c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.ostaszewskiCompact_cardinalityContinuum required_pos_diamond
-- ostaszewski-compactification: compact = true
public theorem cert8a96d25913f94023 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    TopologyByExample.Ostaszewski.compactSpace_ostaszewskiCompact required_pos_diamond
-- ostaszewski-compactification: completely-normal = true
public theorem cert43170d98c7e5d1f6 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    TopologyByExample.Ostaszewski.completelyNormalSpace_ostaszewskiCompact required_pos_diamond
-- ostaszewski-compactification: hereditarily-separable = true
public theorem cert90a9b175addbd98e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact required_pos_diamond
-- ostaszewski-compactification: scattered = true
public theorem cert68c531992cb7adcc (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    TopologyByExample.Ostaszewski.scatteredSpace_ostaszewskiCompact required_pos_diamond
-- ostaszewski-compactification: sequential = false
public theorem cert6b1cc17921435e28 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond)) :=
    TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact required_pos_diamond
-- ostaszewski-compactification: sequentially-compact = true
public theorem certd6737fe439f4bc47 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact required_pos_diamond
-- ostaszewski-compactification: t2 = true
public theorem certf799b82faeedc175 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact required_pos_diamond
-- ostaszewski-compactification: weight-at-most-c = true
public theorem certc949a1637461de4c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    TopologyByExample.Ostaszewski.weightAtMostContinuum_ostaszewskiCompact required_pos_diamond
-- Condition nonempty of ostaszewski-compactification
public theorem certc9542749348e10e5 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of ostaszewski-compactification
public theorem cert25dd1064bd90fc41 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    inferInstance
-- overlapping-interval
noncomputable example : TopologicalSpace TopologyByExample.OverlappingInterval := inferInstance
-- overlapping-interval: arc-connected = true
public theorem cert001a96a7878e745b : TopologyByExample.ArcConnectedSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.arcConnectedSpace
-- overlapping-interval: baire = true
public theorem cert64255c1bd5065aa1 : BaireSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.instBaireSpace
-- overlapping-interval: coherent = true
public theorem certbf0f23b47042b922 : TopologyByExample.CoherentSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.TailCleanup2MainClosures.overlappingInterval_coherentSpace
-- overlapping-interval: compact = true
public theorem cert00d70944538996ff : CompactSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.instCompactSpace
-- overlapping-interval: countable = false
public theorem cert509c96a23d3b4d08 : ¬(Countable TopologyByExample.OverlappingInterval) :=
    TopologyByExample.OverlappingInterval.not_countable
-- overlapping-interval: fixed-point-property = true
public theorem certa4e73eb9f2efe39d : TopologyByExample.FixedPointProperty TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.fixedPointProperty
-- overlapping-interval: has-countable-dispersion-set = false
public theorem cert71a0e1c0cc054d56 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OverlappingInterval) :=
    TopologyByExample.TailCleanupMainClosures.overlappingInterval_not_hasCountableDispersionSet
-- overlapping-interval: has-generic-point = true
public theorem cert2673835899015ba5 : TopologyByExample.HasGenericPoint TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.hasGenericPoint
-- overlapping-interval: has-isolated-point = false
public theorem cert59cebfe0a562416f : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OverlappingInterval) :=
    TopologyByExample.IsolatedMore.overlapping
-- overlapping-interval: hyperconnected = true
public theorem cert1ec86c71631bc7be : PreirreducibleSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.instPreirreducibleSpace
-- overlapping-interval: locally-arc-connected = true
public theorem cert14325f7752768d1e : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.locallyArcConnectedSpace
-- overlapping-interval: locally-compact = true
public theorem cert6c66762b2e24b266 : LocallyCompactSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.LocalMore.overlapping
-- overlapping-interval: markov-rothberger = true
public theorem certc2efab388b1f631a : TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.OverlappingInterval :=
    TopologyByExample.CoverGames.overlapping
-- overlapping-interval: r0 = false
public theorem cert1adf6daa8c0fec2f : ¬(R0Space TopologyByExample.OverlappingInterval) :=
    TopologyByExample.OverlappingInterval.not_r0Space
-- overlapping-interval: second-countable = true
public theorem cert0d6eb31ee1b7877e : SecondCountableTopology TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.instSecondCountableTopology
-- overlapping-interval: sober = true
public theorem certb076ba14f53dab53 : TopologyByExample.SoberSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.sober
-- overlapping-interval: spectral = false
public theorem certb63748333612a68f : ¬(SpectralSpace TopologyByExample.OverlappingInterval) :=
    TopologyByExample.OverlappingInterval.not_spectral
-- overlapping-interval: t0 = true
public theorem cert228c4cd8ecd48d21 : T0Space TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.instT0Space
-- overlapping-interval: ultraconnected = false
public theorem cert257c6cfe2cb96a2f : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.OverlappingInterval) :=
    TopologyByExample.OverlappingInterval.not_ultraconnectedSpace
-- Result overlapping-interval/open-sets-star-shaped: Open sets are star-shaped about $0$
noncomputable example := @TopologyByExample.OverlappingInterval.scale_mem
assert_standard_axioms TopologyByExample.OverlappingInterval.scale_mem
-- Result overlapping-interval/nonempty-open-sets-contain-zero: Every nonempty open set contains $0$
noncomputable example := @TopologyByExample.OverlappingInterval.zero_mem_of_isOpen
assert_standard_axioms TopologyByExample.OverlappingInterval.zero_mem_of_isOpen
-- Result overlapping-interval/coarser-than-euclidean: The topology is coarser than the Euclidean topology
noncomputable example := @TopologyByExample.OverlappingInterval.continuous_ofIcc
assert_standard_axioms TopologyByExample.OverlappingInterval.continuous_ofIcc
-- Condition nonempty of overlapping-interval
public theorem certbf787a97e27e4e17 : Nonempty TopologyByExample.OverlappingInterval :=
    inferInstance
-- particular-point-countable
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension ℕ) := inferInstance
-- member particular-point-countable of particular-point-topologies: hypothesis countable, infinite; witness X := ℕ
noncomputable example : TopologicalSpace ℕ := inferInstance
noncomputable example : DiscreteTopology ℕ := inferInstance
example : Countable ℕ :=
    inferInstance
example : Infinite ℕ :=
    inferInstance
-- particular-point-countable: alexandrov = true, from particular-point-topologies/alexandrov, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    AlexandrovDiscrete (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-countable: anticompact = true, from particular-point-topologies/anticompact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    TopologyByExample.AnticompactSpace (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.FamilyMainClosures.particularPoint_anticompactSpace
-- particular-point-countable: countable = true, from particular-point-topologies/countable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    Countable (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-countable: door = true, from particular-point-topologies/door, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    TopologyByExample.DoorSpace (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.ClosedExtension.doorSpace
-- particular-point-countable: fixed-point-property = true, from particular-point-topologies/fixed-point-property, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    TopologyByExample.FixedPointProperty (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.ClosedExtension.fixedPointProperty
-- particular-point-countable: has-dispersion-point = true, from particular-point-topologies/has-dispersion-point, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.ClosedExtension.hasDispersionPoint_iff.mpr inferInstance
-- particular-point-countable: homeomorphism-fixed-point-property = true, from particular-point-topologies/homeomorphism-fixed-point-property, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.HomeoGroups.closedExtension_hfpp
-- particular-point-countable: hyperconnected = true, from particular-point-topologies/hyperconnected, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    PreirreducibleSpace (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-countable: finite = false, from particular-point-topologies/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(Finite (TopologyByExample.ClosedExtension X)) := by
  exact Infinite.not_finite
-- particular-point-countable: nonempty = true, from particular-point-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    Nonempty (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-countable: countably-metacompact = false, from particular-point-topologies/not-countably-metacompact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension X)) := by
  exact TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite
-- particular-point-countable: limit-point-compact = false, from particular-point-topologies/not-limit-point-compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(∀ s : Set (TopologyByExample.ClosedExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  exact TopologyByExample.ClosedExtension.not_limitPointCompact_of_discreteTopology
-- particular-point-countable: scattered = true, from particular-point-topologies/scattered, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-countable: coherent = true
public theorem cert0f31e9a176f43ef2 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ℕ) :=
    TopologyByExample.DomainTheorySeedValues.particularPointCountable_coherentSpace
-- particular-point-countable: d-space = true
public theorem cert1652ce211c02538c : TopologyByExample.DSpace (TopologyByExample.ClosedExtension ℕ) :=
    TopologyByExample.DomainTheorySeedValues.particularPointCountable_dSpace
-- particular-point-countable: has-closed-point = true
public theorem cert46bfab53444d6a3b : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension ℕ) :=
    @TopologyByExample.hasClosedPoint_closedExtension ℕ _ TopologyByExample.hasClosedPoint_of_t1Space
-- particular-point-finite
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension Bool) := inferInstance
-- member particular-point-finite of particular-point-topologies: hypothesis finite, nontrivial; witness X := Bool
noncomputable example : TopologicalSpace Bool := inferInstance
noncomputable example : DiscreteTopology Bool := inferInstance
example : Finite Bool :=
    inferInstance
example : Nontrivial Bool :=
    inferInstance
-- particular-point-finite: alexandrov = true, from particular-point-topologies/alexandrov, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    AlexandrovDiscrete (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-finite: anticompact = true, from particular-point-topologies/anticompact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.AnticompactSpace (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.FamilyMainClosures.particularPoint_anticompactSpace
-- particular-point-finite: at-least-three-points = true, from particular-point-topologies/at-least-three-points, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    3 ≤ Cardinal.mk (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.SmallCardinalities.three_option (X := X)
-- particular-point-finite: door = true, from particular-point-topologies/door, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.DoorSpace (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.ClosedExtension.doorSpace
-- particular-point-finite: finite = true, from particular-point-topologies/finite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    Finite (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-finite: fixed-point-property = true, from particular-point-topologies/fixed-point-property, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.FixedPointProperty (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.ClosedExtension.fixedPointProperty
-- particular-point-finite: has-dispersion-point = true, from particular-point-topologies/has-dispersion-point, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.ClosedExtension.hasDispersionPoint_iff.mpr inferInstance
-- particular-point-finite: homeomorphism-fixed-point-property = true, from particular-point-topologies/homeomorphism-fixed-point-property, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.HomeoGroups.closedExtension_hfpp
-- particular-point-finite: hyperconnected = true, from particular-point-topologies/hyperconnected, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    PreirreducibleSpace (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-finite: nonempty = true, from particular-point-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    Nonempty (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-finite: ultraconnected = false, from particular-point-topologies/not-ultraconnected, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension X)) := by
  exact TopologyByExample.ClosedExtension.not_ultraconnectedSpace_of_discreteTopology
-- particular-point-finite: scattered = true, from particular-point-topologies/scattered, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-finite: at-least-four-points = false
public theorem certd755a2cbed1c7c2c : ¬(4 ≤ Cardinal.mk (TopologyByExample.ClosedExtension Bool)) :=
    TopologyByExample.SmallCardinalities.not_four (TopologyByExample.SmallCardinalities.option_three Cardinal.mk_bool)
-- particular-point-uncountable
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) := inferInstance
-- member particular-point-uncountable of particular-point-topologies: hypothesis uncountable; witness X := WithDiscreteTopology ℝ
noncomputable example : TopologicalSpace (WithDiscreteTopology ℝ) := inferInstance
noncomputable example : DiscreteTopology (WithDiscreteTopology ℝ) := inferInstance
example : Uncountable (WithDiscreteTopology ℝ) :=
    ⟨TopologyByExample.DiscreteReals.not_countable⟩
-- particular-point-uncountable: alexandrov = true, from particular-point-topologies/alexandrov, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    AlexandrovDiscrete (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-uncountable: anticompact = true, from particular-point-topologies/anticompact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.AnticompactSpace (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.FamilyMainClosures.particularPoint_anticompactSpace
-- particular-point-uncountable: door = true, from particular-point-topologies/door, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.DoorSpace (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.ClosedExtension.doorSpace
-- particular-point-uncountable: fixed-point-property = true, from particular-point-topologies/fixed-point-property, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.FixedPointProperty (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.ClosedExtension.fixedPointProperty
-- particular-point-uncountable: has-dispersion-point = true, from particular-point-topologies/has-dispersion-point, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.ClosedExtension.hasDispersionPoint_iff.mpr inferInstance
-- particular-point-uncountable: homeomorphism-fixed-point-property = true, from particular-point-topologies/homeomorphism-fixed-point-property, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.HomeoGroups.closedExtension_hfpp
-- particular-point-uncountable: hyperconnected = true, from particular-point-topologies/hyperconnected, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    PreirreducibleSpace (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-uncountable: finite = false, from particular-point-topologies/infinite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Finite (TopologyByExample.ClosedExtension X)) := by
  have h_infinite : Infinite X := inferInstance
  exact Infinite.not_finite
-- particular-point-uncountable: nonempty = true, from particular-point-topologies/nonempty, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    Nonempty (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-uncountable: countable-extent = false, from particular-point-topologies/not-countable-extent, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(∀ s : Set (TopologyByExample.ClosedExtension X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  exact TopologyByExample.ClosedExtension.not_countableExtent_of_discrete
-- particular-point-uncountable: countably-metacompact = false, from particular-point-topologies/not-countably-metacompact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension X)) := by
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.ClosedExtension.not_countablyMetacompact_of_infinite
-- particular-point-uncountable: limit-point-compact = false, from particular-point-topologies/not-limit-point-compact, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(∀ s : Set (TopologyByExample.ClosedExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.ClosedExtension.not_limitPointCompact_of_discreteTopology
-- particular-point-uncountable: lindelof = false, from particular-point-topologies/not-lindelof, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(LindelofSpace (TopologyByExample.ClosedExtension X)) := by
  exact TopologyByExample.ClosedExtension.not_lindelofSpace_of_discreteTopology
-- particular-point-uncountable: scattered = true, from particular-point-topologies/scattered, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension X) := by
  exact inferInstance
-- particular-point-uncountable: countable = false, from particular-point-topologies/uncountable, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    ¬(Countable (TopologyByExample.ClosedExtension X)) := by
  exact not_countable
-- particular-point-uncountable: cardinality-c = true
public theorem cert6dfe0fcc6d9af1bc : Cardinal.mk (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
-- particular-point-uncountable: closed-discrete-continuum = true
public theorem certa964d0f0e464d9fd : ∃ s : Set (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.CoverMore.particular
-- particular-point-uncountable: coherent = true
public theorem cert5cc1c2765048f294 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) :=
    TopologyByExample.DomainTheorySeedValues.particularPointUncountable_coherentSpace
-- particular-point-uncountable: d-space = true
public theorem certf29f9817b8716d49 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) :=
    TopologyByExample.DomainTheorySeedValues.particularPointUncountable_dSpace
-- particular-point-uncountable: has-closed-point = true
public theorem certaca2dc3df8720bf7 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) :=
    @TopologyByExample.hasClosedPoint_closedExtension (WithDiscreteTopology ℝ) _ TopologyByExample.hasClosedPoint_of_t1Space
-- pointed-irrational-extension
noncomputable example : TopologicalSpace TopologyByExample.PointedIrrationalExtension := inferInstance
-- pointed-irrational-extension: baire = true
public theorem cert9783b4c0b11dfa19 : BaireSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedIrrationalExtension.baireSpace
-- pointed-irrational-extension: biconnected = false
public theorem cert7f1ec2f69259be7c : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.RealExtension.DenseTrace.not_biconnected TopologyByExample.PointedIrrationalExtension.denseTrace
-- pointed-irrational-extension: connected = true
public theorem certe65a83267f1c3fa1 : PreconnectedSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedIrrationalExtension.preconnectedSpace
-- pointed-irrational-extension: countably-metacompact = false
public theorem certd85f6155573770a9 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_countablyMetacompactSpace
-- pointed-irrational-extension: cut-point-space = true
public theorem cert65147a98bec3086d : TopologyByExample.CutPointSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedExtension.cutPointSpace
-- pointed-irrational-extension: fixed-point-property = false
public theorem cert82f227c1c3900c3e : ¬(TopologyByExample.FixedPointProperty TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_fixedPointProperty
-- pointed-irrational-extension: has-countable-dispersion-set = true
public theorem cert424b9df23b6016ab : TopologyByExample.HasCountableDispersionSet TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.pointedIrrationalExtension_hasCountableDispersionSet
-- pointed-irrational-extension: homogeneous = true
public theorem cert7067f489863fa480 : TopologyByExample.HomogeneousSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedExtension.irrational_homogeneous
-- pointed-irrational-extension: locally-connected = false
public theorem certa01c614c87f26b4e : ¬(LocallyConnectedSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_locallyConnectedSpace
-- pointed-irrational-extension: locally-orderable = true
public theorem cert0e6523677694ed4c : TopologyByExample.LocallyOrderableSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.LocalOrder.pointedIrrational
-- pointed-irrational-extension: pseudocompact = false
public theorem cert8212e335474bc10f : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_pseudocompactSpace
-- pointed-irrational-extension: second-countable = true
public theorem cert8208be8c52a4c961 : SecondCountableTopology TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedIrrationalExtension.secondCountableTopology
-- pointed-irrational-extension: semiregular = false
public theorem certbd8770a7ab86393c : ¬(TopologyByExample.SemiregularSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_semiregularSpace
-- pointed-irrational-extension: sigma-compact = false
public theorem certa854fb73a3afc77f : ¬(SigmaCompactSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_sigmaCompactSpace
-- pointed-irrational-extension: sigma-relatively-compact = true
public theorem cert84b75eebbd51fb96 : TopologyByExample.CoverGames.SigmaRelative TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.CoverGames.pointed_irrational
-- pointed-irrational-extension: strongly-choquet = true
public theorem cert8397663bdbee3d32 : TopologyByExample.StronglyChoquetSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.StronglyChoquetSpace.pointed
-- pointed-irrational-extension: submetrizable = true
public theorem certa1ada59ed91783da : TopologyByExample.SubmetrizableSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedIrrationalExtension.submetrizableSpace
-- pointed-irrational-extension: totally-path-disconnected = true
public theorem certe88b43ec063cbac2 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedIrrationalExtension.totallyPathDisconnectedSpace
-- Result pointed-irrational-extension/closures-of-open-sets: Open sets have their Euclidean closures
noncomputable example := @TopologyByExample.PointedIrrationalExtension.closure_eq
assert_standard_axioms TopologyByExample.PointedIrrationalExtension.closure_eq
-- Result pointed-irrational-extension/regular-open-sets: The regular open sets are the Euclidean regular open sets
noncomputable example := @TopologyByExample.PointedIrrationalExtension.isRegularOpen_preimage_iff
assert_standard_axioms TopologyByExample.PointedIrrationalExtension.isRegularOpen_preimage_iff
-- Condition nonempty of pointed-irrational-extension
public theorem cert51b93905c0f80af7 : Nonempty TopologyByExample.PointedIrrationalExtension :=
    inferInstance
-- power-set-erdos-star
noncomputable example : TopologicalSpace TopologyByExample.PowerSetErdosStar := inferInstance
-- power-set-erdos-star: cardinality-2-to-c = true
public theorem cert540708556b7f2f75 : Cardinal.mk TopologyByExample.PowerSetErdosStar = 2 ^ Cardinal.continuum :=
    TopologyByExample.PowerSetErdosStar.cardinality
-- power-set-erdos-star: completely-metrizable = true
public theorem cert5fa4e26964ee7a3e : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PowerSetErdosStar :=
    TopologyByExample.PowerSetErdosStar.isCompletelyMetrizableSpace
-- power-set-erdos-star: countable-chain-condition = false
public theorem cert0522c388cf2b18d3 : ¬(∀ S : Set (Set TopologyByExample.PowerSetErdosStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.PowerSetErdosStar.not_ccc
-- power-set-erdos-star: fixed-point-property = true
public theorem certcbca6da3ff00790d : TopologyByExample.FixedPointProperty TopologyByExample.PowerSetErdosStar :=
    TopologyByExample.PowerSetErdosStar.fixedPointProperty
-- power-set-erdos-star: has-dispersion-point = true
public theorem cert9c6cdbcaa00fffda : TopologyByExample.HasDispersionPoint TopologyByExample.PowerSetErdosStar :=
    TopologyByExample.PowerSetErdosStar.hasDispersionPoint
-- power-set-erdos-star: realcompact = true
public theorem cert269bbd513c4db416 : TopologyByExample.RealcompactSpace TopologyByExample.PowerSetErdosStar :=
    TopologyByExample.PowerSetErdosStar.realcompactSpace
-- power-set-erdos-star: weight-at-most-c = false
public theorem certcae46872e28f6dd9 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.PowerSetErdosStar) :=
    TopologyByExample.PowerSetErdosStar.not_weightAtMostContinuum
-- Condition nonempty of power-set-erdos-star
public theorem certba634c5ffb0667b8 : Nonempty TopologyByExample.PowerSetErdosStar :=
    ⟨TopologyByExample.DiscreteErdosStar.tip (Set ℝ)⟩
-- prime-ideal-topology
noncomputable example : TopologicalSpace (PrimeSpectrum ℤ) := inferInstance
-- prime-ideal-topology: baire = true
public theorem cert1a81523eedfd1719 : BaireSpace (PrimeSpectrum ℤ) :=
    TopologyByExample.PrimeIdealTopology.baireSpace
-- prime-ideal-topology: biconnected = false
public theorem cert1def7142367c7949 : ¬(TopologyByExample.BiconnectedSpace (PrimeSpectrum ℤ)) :=
    TopologyByExample.PrimeIdealTopology.not_biconnected
-- prime-ideal-topology: c-space = false
public theorem certd5ae2aeb125a302e : ¬(TopologyByExample.CSpace (PrimeSpectrum ℤ)) :=
    TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_cSpace
-- prime-ideal-topology: compact = true
public theorem cert87aedd579fa174eb : CompactSpace (PrimeSpectrum ℤ) :=
    inferInstance
-- prime-ideal-topology: countable-endomorphisms = false
public theorem certa8604f9d458969ad : ¬(TopologyByExample.CountableEndomorphisms (PrimeSpectrum ℤ)) :=
    TopologyByExample.MoreEndomorphisms.spectrum
-- prime-ideal-topology: countable = true
public theorem cert36e11900b28189bf : Countable (PrimeSpectrum ℤ) :=
    TopologyByExample.CardinalitySpaceCoverage.primeIdeal_countable
-- prime-ideal-topology: has-generic-point = true
public theorem cert9e4f2d3a99abd76d : TopologyByExample.HasGenericPoint (PrimeSpectrum ℤ) :=
    TopologyByExample.PrimeIdealTopology.hasGenericPoint
-- prime-ideal-topology: has-isolated-point = false
public theorem cert58560e7cb965573d : ¬(TopologyByExample.HasIsolatedPoint (PrimeSpectrum ℤ)) :=
    TopologyByExample.PrimeIdealTopology.not_hasIsolatedPoint
-- prime-ideal-topology: hyperconnected = true
public theorem certc267f36833be254a : PreirreducibleSpace (PrimeSpectrum ℤ) :=
    inferInstance
-- prime-ideal-topology: locally-path-connected = true
public theorem certdaef3fa6f36cd1ab : LocallyPathConnectedSpace (PrimeSpectrum ℤ) :=
    TopologyByExample.PrimeIdealTopology.locallyPathConnectedSpace
-- prime-ideal-topology: noetherian = true
public theorem certd33693daa1ada23b : TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ) :=
    TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_noetherianSpace
-- prime-ideal-topology: normal = false
public theorem cert2142765d1c72a5ee : ¬(NormalSpace (PrimeSpectrum ℤ)) :=
    TopologyByExample.PrimeIdealTopology.not_normalSpace
-- prime-ideal-topology: r0 = false
public theorem cert3f8b8e1bd9c23a30 : ¬(R0Space (PrimeSpectrum ℤ)) :=
    TopologyByExample.PrimeIdealTopology.not_r0Space
-- prime-ideal-topology: scott = false
public theorem cert07c38bb5394abff5 : ¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ)) :=
    TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_scottTopologySpace
-- prime-ideal-topology: second-countable = true
public theorem certcac4417d5ef84f3a : SecondCountableTopology (PrimeSpectrum ℤ) :=
    TopologyByExample.PrimeIdealTopology.secondCountableTopology
-- prime-ideal-topology: sober = true
public theorem cert0e699b491a374bde : TopologyByExample.SoberSpace (PrimeSpectrum ℤ) :=
    TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_soberSpace
-- prime-ideal-topology: t-d = false
public theorem certa9635876cc235a30 : ¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ)) :=
    TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_tdSpace
-- prime-ideal-topology: t0 = true
public theorem cert4bb9240e60e8f028 : T0Space (PrimeSpectrum ℤ) :=
    inferInstance
-- Condition nonempty of prime-ideal-topology
public theorem cert28c8ab9f054a62ae : Nonempty (PrimeSpectrum ℤ) :=
    inferInstance
-- rational-k-topology
noncomputable example : TopologicalSpace TopologyByExample.RationalKTopology := inferInstance
-- rational-k-topology: baire = true
public theorem cert87a7e6e535dc5503 : BaireSpace TopologyByExample.RationalKTopology :=
    TopologyByExample.RationalKTopology.baireSpace
-- rational-k-topology: collectionwise-hausdorff = false
public theorem cert0ad2da99be2ef695 : ¬(TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.RationalKTopology) :=
    TopologyByExample.RationalKTopology.not_collectionwiseHausdorffSpace
-- rational-k-topology: countably-metacompact = false
public theorem certad2a43b6fc57e952 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RationalKTopology) :=
    TopologyByExample.RationalKTopology.not_countablyMetacompactSpace
-- rational-k-topology: locally-connected = false
public theorem cert9ec6243694b6dea1 : ¬(LocallyConnectedSpace TopologyByExample.RationalKTopology) :=
    TopologyByExample.RationalKTopology.not_locallyConnectedSpace
-- rational-k-topology: locally-metrizable = true
public theorem certae4872464b0243d1 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.RationalKTopology :=
    TopologyByExample.RationalKTopology.locallyMetrizableSpace
-- rational-k-topology: regular = false
public theorem cert3d34f3dbc7d1b614 : ¬(RegularSpace TopologyByExample.RationalKTopology) :=
    TopologyByExample.RationalKTopology.not_regularSpace
-- rational-k-topology: second-countable = true
public theorem certcb108fae3c5a7b15 : SecondCountableTopology TopologyByExample.RationalKTopology :=
    TopologyByExample.RationalKTopology.secondCountableTopology
-- rational-k-topology: t2 = true
public theorem cert6a9e622f4b2cc130 : T2Space TopologyByExample.RationalKTopology :=
    TopologyByExample.RationalKTopology.t2Space
-- rational-k-topology: cardinality-c = true
public theorem certdc101179ebcbb6a1 : Cardinal.mk TopologyByExample.RationalKTopology = Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.mk_rationalK
-- Condition nonempty of rational-k-topology
public theorem cert738d8f38c326a4f4 : Nonempty TopologyByExample.RationalKTopology :=
    inferInstance
-- rationals-open-extension
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension ℚ) := inferInstance
-- Condition nonempty of rationals-open-extension
public theorem cert9d67f1ea5a3eed62 : Nonempty (TopologyByExample.OpenExtension ℚ) :=
    inferInstance
-- rationals-power
noncomputable example : TopologicalSpace (ℕ → ℚ) := inferInstance
-- rationals-power: cardinality-c = true
public theorem certd7e9f7a3b575fdae : Cardinal.mk (ℕ → ℚ) = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.rationals
-- Result rationals-power/homeomorphic-to-square: Homeomorphic to its square
noncomputable example := @TopologyByExample.RationalsPower.nonempty_homeomorph_prod
assert_standard_axioms TopologyByExample.RationalsPower.nonempty_homeomorph_prod
-- Condition nonempty of rationals-power
public theorem cert6d9585509baa4d8f : Nonempty (ℕ → ℚ) :=
    inferInstance
-- rationals-times-discrete-reals
noncomputable example : TopologicalSpace (ℚ × WithDiscreteTopology ℝ) := inferInstance
-- rationals-times-discrete-reals: closed-discrete-continuum = true
public theorem cert0e041a51beba5fbe : ∃ s : Set (ℚ × WithDiscreteTopology ℝ), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.CoverMore.rationals
-- rationals-times-discrete-reals: countable-extent = false
public theorem certbf399283eaadac62 : ¬(∀ s : Set (ℚ × WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.not_countableExtent_rationals_discrete_reals
-- rationals-times-discrete-reals: linearly-orderable = true
public theorem cert777534fc702106c5 : ∃ o : LinearOrder (ℚ × WithDiscreteTopology ℝ), @OrderTopology (ℚ × WithDiscreteTopology ℝ) _ o.toPreorder :=
    TopologyByExample.BlockOrders.rationalSum
-- rationals-times-discrete-reals: countable-chain-condition = false
public theorem cert3f69ba24fe78894a : ¬(∀ S : Set (Set (ℚ × WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cellularity_rationals_discReal))
-- real-direct-sum
noncomputable example : TopologicalSpace TopologyByExample.RealDirectSum := inferInstance
-- real-direct-sum: admits-topological-group-structure = true
public theorem certc6000217392c830b : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealDirectSum :=
    TopologyByExample.RealDirectSum.admitsTopologicalGroupStructure
-- real-direct-sum: compact-open-homeo-group = false
public theorem cert7634b3663ad165ab : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealDirectSum) :=
    TopologyByExample.RealDirectSum.not_compactOpenHomeoGroup
-- real-direct-sum: contractible = true
public theorem cert1e01be754090acbb : ContractibleSpace TopologyByExample.RealDirectSum :=
    TopologyByExample.RealDirectSum.contractibleSpace
-- real-direct-sum: cw-complex = true
public theorem cert934efe81c90b339d : TopologyByExample.CWComplexSpace TopologyByExample.RealDirectSum :=
    TopologyByExample.RealDirectSum.cwComplexSpace
-- real-direct-sum: finite-dimensional = false
public theorem certcecc045c1790902f : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealDirectSum) :=
    TopologyByExample.RealDirectSum.not_finiteDimensionalSpace
-- real-direct-sum: first-countable = false
public theorem cert5a8af04660998f61 : ¬(FirstCountableTopology TopologyByExample.RealDirectSum) :=
    TopologyByExample.RealDirectSum.not_firstCountable
-- real-direct-sum: frechet-urysohn = false
public theorem cert7ff0e687808a676c : ¬(FrechetUrysohnSpace TopologyByExample.RealDirectSum) :=
    TopologyByExample.TailCleanupMainClosures.realDirectSum_not_frechetUrysohnSpace
-- real-direct-sum: homeomorphism-fixed-point-property = false
public theorem cert718b406de373dfc2 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealDirectSum) :=
    TopologyByExample.RealDirectSum.not_homeomorphismFixedPointProperty
-- real-direct-sum: separable = true
public theorem cert89c840e4311b510c : TopologicalSpace.SeparableSpace TopologyByExample.RealDirectSum :=
    TopologyByExample.RealDirectSum.separableSpace
-- real-direct-sum: strongly-locally-homogeneous = true
public theorem certde77b68989f0357a : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealDirectSum :=
    TopologyByExample.RealDirectSum.stronglyLocallyHomogeneousSpace
-- real-direct-sum: subsingleton = false
public theorem cert1c4f2b06295faff1 : ¬(Subsingleton TopologyByExample.RealDirectSum) :=
    TopologyByExample.RealDirectSum.not_subsingleton
-- Condition nonempty of real-direct-sum
public theorem cert6ad03eeecd6f58c9 : Nonempty TopologyByExample.RealDirectSum :=
    TopologyByExample.RealDirectSum.nonempty
-- rigid-dendrite
noncomputable example : TopologicalSpace TopologyByExample.RigidDendrite := inferInstance
-- rigid-dendrite: compact = true
public theorem cert92bc63302e2f41f2 : CompactSpace TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.compactSpace
-- rigid-dendrite: completely-metrizable = true
public theorem cert4fa5756976590cc3 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
-- rigid-dendrite: contractible = true
public theorem certa7a209c43b3b495d : ContractibleSpace TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.contractibleSpace
-- rigid-dendrite: embeddable-in-real-line = false
public theorem certd33ccb88da4ef1e6 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) :=
    TopologyByExample.RigidDendrite.not_embeddableInRealLine
-- rigid-dendrite: fixed-point-property = true
public theorem cert2abfe96250414604 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.fixedPointProperty
-- rigid-dendrite: has-countable-dispersion-set = true
public theorem certf7c98d2a9837f271 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.hasCountableDispersionSet
-- rigid-dendrite: locally-connected = true
public theorem cert154138ab3e1c350a : LocallyConnectedSpace TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.locallyConnectedSpace
-- rigid-dendrite: rigid = true
public theorem certdc584a313317cb4a : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.rigidSpace
-- rigid-dendrite: second-countable = true
public theorem cert93bdf9ddd2321d51 : SecondCountableTopology TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.secondCountableTopology
-- rigid-dendrite: t2 = true
public theorem cert0955cd714ae148b4 : T2Space TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.t2Space
-- Condition nonempty of rigid-dendrite
public theorem certd2d09e451d604c8e : Nonempty TopologyByExample.RigidDendrite :=
    (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
-- Condition nontrivial of rigid-dendrite
public theorem cert3d6e715e694b84d0 : Nontrivial TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.nontrivial
-- rigid-non-countably-tight
noncomputable example : TopologicalSpace TopologyByExample.RigidNonCountablyTight := inferInstance
-- rigid-non-countably-tight: alexandrov = false
public theorem cert1d8a250bd342aba1 : ¬(AlexandrovDiscrete TopologyByExample.RigidNonCountablyTight) :=
    TopologyByExample.RigidNonCountablyTight.not_alexandrovDiscrete
-- rigid-non-countably-tight: countable-tightness = false
public theorem cert55c1ac9a6a51cd88 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RigidNonCountablyTight) :=
    TopologyByExample.RigidNonCountablyTight.not_countablyTightSpace
-- rigid-non-countably-tight: rigid = true
public theorem certf1011ed72c0e7068 : TopologyByExample.RigidSpace TopologyByExample.RigidNonCountablyTight :=
    inferInstance
-- rigid-non-countably-tight: t0 = true
public theorem certcf8ea56abb4e0765 : T0Space TopologyByExample.RigidNonCountablyTight :=
    inferInstance
-- Condition nonempty of rigid-non-countably-tight
public theorem cert3dc51f82463cb293 : Nonempty TopologyByExample.RigidNonCountablyTight :=
    TopologyByExample.RigidNonCountablyTight.instNonempty
-- Condition nontrivial of rigid-non-countably-tight
public theorem cert258a9d8d242313c9 : Nontrivial TopologyByExample.RigidNonCountablyTight :=
    TopologyByExample.RigidNonCountablyTight.instNontrivial
-- rudin-bernstein-space
noncomputable example : TopologicalSpace TopologyByExample.RudinBernsteinSpace := inferInstance
-- Case 1 of rudin-bernstein-space/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
public theorem cert683ea74ce8f6136e : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinBernsteinSpace ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.RudinBernsteinSpace.cardinalityAtMostPowerContinuum_of_alephOmega_le
-- Case 2 of rudin-bernstein-space/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
public theorem certee88525051c69b30 : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.RudinBernsteinSpace ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.RudinBernsteinSpace.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
-- Case 1 of rudin-bernstein-space/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
public theorem cert7751a7e5732ce2d6 : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinBernsteinSpace = Cardinal.continuum) :=
    TopologyByExample.RudinBernsteinSpace.cardinalityContinuum_of_alephOmega_le
-- Case 2 of rudin-bernstein-space/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
public theorem certbe5c017a44144046 : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.RudinBernsteinSpace = Cardinal.continuum)) :=
    TopologyByExample.RudinBernsteinSpace.not_cardinalityContinuum_of_not_alephOmega_le
-- rudin-bernstein-space: completely-normal = false
public theorem certb11cf92581f15f49 : ¬(CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) :=
    TopologyByExample.RudinBernsteinSpace.not_completelyNormalSpace
-- rudin-bernstein-space: connected = true
public theorem certca8df72eb39566b9 : PreconnectedSpace TopologyByExample.RudinBernsteinSpace :=
    inferInstance
-- rudin-bernstein-space: countable-chain-condition = false
public theorem certe9b31bfae20bca2a : ¬(∀ S : Set (Set TopologyByExample.RudinBernsteinSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RudinBernsteinSpace.not_ccc
-- rudin-bernstein-space: countable-tightness = false
public theorem cert6e214cc990caa826 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RudinBernsteinSpace) :=
    TopologyByExample.RudinBernsteinSpace.not_countablyTightSpace
-- rudin-bernstein-space: countably-metacompact = false
public theorem cert21456ae6a84b88de : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinBernsteinSpace) :=
    TopologyByExample.RudinBernsteinSpace.not_countablyMetacompactSpace
-- rudin-bernstein-space: has-countable-dispersion-set = false
public theorem certadf1c2534bb8642e : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RudinBernsteinSpace) :=
    TopologyByExample.RudinBernsteinSpace.not_hasCountableDispersionSet
-- rudin-bernstein-space: locally-connected = true
public theorem cert6735117567516e70 : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace :=
    inferInstance
-- rudin-bernstein-space: normal = true
public theorem cert44281460c5b4a6a6 : NormalSpace TopologyByExample.RudinBernsteinSpace :=
    inferInstance
-- rudin-bernstein-space: second-category = false
public theorem certa4a7e406e27ca793 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.RudinBernsteinSpace)) :=
    fun h => h TopologyByExample.RudinBernsteinSpace.isMeagre_univ
-- rudin-bernstein-space: sequentially-discrete = false
public theorem certcaf6820cb1f20799 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinBernsteinSpace) :=
    TopologyByExample.RudinBernsteinSpace.not_sequentiallyDiscreteSpace
-- rudin-bernstein-space: t2 = true
public theorem cert225e85042d8e7b3e : T2Space TopologyByExample.RudinBernsteinSpace :=
    inferInstance
-- rudin-bernstein-space: totally-path-disconnected = true
public theorem cert399166ace38f0c85 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinBernsteinSpace :=
    inferInstance
-- Condition nonempty of rudin-bernstein-space
public theorem cert1d55f4e2f18886d6 : Nonempty TopologyByExample.RudinBernsteinSpace :=
    inferInstance
-- Condition nontrivial of rudin-bernstein-space
public theorem cert607accad2f3b755d : Nontrivial TopologyByExample.RudinBernsteinSpace :=
    inferInstance
-- scattered-omega-one-interval
noncomputable example : TopologicalSpace TopologyByExample.ScatteredOmegaOneInterval := inferInstance
-- scattered-omega-one-interval: biconnected = false
public theorem cert4dd15eed0bdd9628 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ScatteredOmegaOneInterval) :=
    TopologyByExample.ScatteredOmegaOneInterval.not_biconnectedSpace
-- scattered-omega-one-interval: cardinality-c = true
public theorem cert7a32c6cd862842dd : Cardinal.mk TopologyByExample.ScatteredOmegaOneInterval = Cardinal.continuum :=
    TopologyByExample.ScatteredOmegaOneInterval.cardinality_continuum
-- scattered-omega-one-interval: coherent = true
public theorem cert9988abf5e24afe02 : TopologyByExample.CoherentSpace TopologyByExample.ScatteredOmegaOneInterval :=
    TopologyByExample.ScatteredOmegaOneInterval.coherentSpace
-- scattered-omega-one-interval: compact = false
public theorem cert3d8f3ed5a3b6a128 : ¬(CompactSpace TopologyByExample.ScatteredOmegaOneInterval) :=
    TopologyByExample.CompactParacompactProfiles.scatteredOmegaOneInterval_not_compactSpace
-- scattered-omega-one-interval: completely-normal = false
public theorem certe3e529f75e23bff2 : ¬(CompletelyNormalSpace TopologyByExample.ScatteredOmegaOneInterval) :=
    TopologyByExample.ScatteredOmegaOneInterval.not_completelyNormalSpace
-- scattered-omega-one-interval: connected = true
public theorem cert56d0307361b98aac : PreconnectedSpace TopologyByExample.ScatteredOmegaOneInterval :=
    TopologyByExample.ScatteredOmegaOneInterval.preconnectedSpace
-- scattered-omega-one-interval: countable-chain-condition = false
public theorem cert71c6e3253b6b9891 : ¬(∀ S : Set (Set TopologyByExample.ScatteredOmegaOneInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ScatteredOmegaOneInterval.not_ccc
-- scattered-omega-one-interval: countably-compact = true
public theorem certd914d96edd356ef2 : CountablyCompactSpace TopologyByExample.ScatteredOmegaOneInterval :=
    TopologyByExample.ScatteredOmegaOneInterval.countablyCompactSpace
-- scattered-omega-one-interval: finite-cantor-bendixson-rank = false
public theorem cert279248856960328c : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.ScatteredOmegaOneInterval) :=
    TopologyByExample.ScatteredOmegaOneInterval.not_finiteRank
-- scattered-omega-one-interval: first-countable = true
public theorem certe2f6ea0d3831844d : FirstCountableTopology TopologyByExample.ScatteredOmegaOneInterval :=
    TopologyByExample.ScatteredOmegaOneInterval.firstCountableTopology
-- scattered-omega-one-interval: has-countable-dispersion-set = false
public theorem cert19833d2a9c6fd2ef : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ScatteredOmegaOneInterval) :=
    TopologyByExample.ScatteredOmegaOneInterval.not_hasCountableDispersionSet
-- scattered-omega-one-interval: normal = true
public theorem cert720a11d437906387 : NormalSpace TopologyByExample.ScatteredOmegaOneInterval :=
    TopologyByExample.ScatteredOmegaOneInterval.normalSpace
-- scattered-omega-one-interval: scattered = true
public theorem cert00592520b637c18f : TopologyByExample.ScatteredSpace TopologyByExample.ScatteredOmegaOneInterval :=
    TopologyByExample.ScatteredOmegaOneInterval.scatteredSpace
-- scattered-omega-one-interval: semiregular = false
public theorem certfd392ea697be558d : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ScatteredOmegaOneInterval) :=
    TopologyByExample.ScatteredOmegaOneInterval.not_semiregularSpace
-- scattered-omega-one-interval: strongly-connected = false
public theorem certaf291e1a289081dc : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ScatteredOmegaOneInterval) :=
    TopologyByExample.ScatteredOmegaOneInterval.not_stronglyConnectedSpace
-- scattered-omega-one-interval: weakly-locally-compact = false
public theorem certf856c10e567d5dc5 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ScatteredOmegaOneInterval) :=
    TopologyByExample.ScatteredOmegaOneInterval.not_weaklyLocallyCompactSpace
-- Condition nonempty of scattered-omega-one-interval
public theorem certe099b206a21e6cc0 : Nonempty TopologyByExample.ScatteredOmegaOneInterval :=
    inferInstance
-- Condition nontrivial of scattered-omega-one-interval
public theorem certeecfd6e90ea29daa : Nontrivial TopologyByExample.ScatteredOmegaOneInterval :=
    inferInstance
-- scattered-omega-one-nat-tail
noncomputable example : TopologicalSpace TopologyByExample.ScatteredOmegaOneNatTail := inferInstance
-- scattered-omega-one-nat-tail: biconnected = false
public theorem cert24db026ef5d0498b : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.ScatteredOmegaOneNatTail.not_biconnectedSpace
-- scattered-omega-one-nat-tail: cardinality-c = true
public theorem certd4b4682608469f32 : Cardinal.mk TopologyByExample.ScatteredOmegaOneNatTail = Cardinal.continuum :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.mk_eq_continuum
-- scattered-omega-one-nat-tail: coherent = true
public theorem cert7c677afc32fc10b5 : TopologyByExample.CoherentSpace TopologyByExample.ScatteredOmegaOneNatTail :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.coherentSpace
-- scattered-omega-one-nat-tail: completely-normal = false
public theorem cert59748603efe18207 : ¬(CompletelyNormalSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.ScatteredOmegaOneNatTail.not_completelyNormalSpace
-- scattered-omega-one-nat-tail: connected = true
public theorem certe4da67d16516f565 : PreconnectedSpace TopologyByExample.ScatteredOmegaOneNatTail :=
    TopologyByExample.ScatteredOmegaOneNatTail.preconnectedSpace
-- scattered-omega-one-nat-tail: countable-chain-condition = false
public theorem certcc3e7a5c16cf43a4 : ¬(∀ S : Set (Set TopologyByExample.ScatteredOmegaOneNatTail), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.not_ccc
-- scattered-omega-one-nat-tail: countably-metacompact = false
public theorem certb3d3a92e878029a1 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.ScatteredOmegaOneNatTail.not_countablyMetacompactSpace
-- scattered-omega-one-nat-tail: finite-cantor-bendixson-rank = false
public theorem cert2811814e82b2c0e5 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.ScatteredOmegaOneNatTail.not_finiteRank
-- scattered-omega-one-nat-tail: first-countable = true
public theorem certec2e3afebb70bcfa : FirstCountableTopology TopologyByExample.ScatteredOmegaOneNatTail :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.firstCountableTopology
-- scattered-omega-one-nat-tail: has-countable-dispersion-set = false
public theorem cert7a83771180cce47a : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.not_hasCountableDispersionSet
-- scattered-omega-one-nat-tail: lindelof = false
public theorem certed7ce5d64b8a9a78 : ¬(LindelofSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.not_lindelofSpace
-- scattered-omega-one-nat-tail: normal = true
public theorem cert81d109a405289c06 : NormalSpace TopologyByExample.ScatteredOmegaOneNatTail :=
    TopologyByExample.ScatteredOmegaOneNatTail.normalSpace
-- scattered-omega-one-nat-tail: pseudocompact = true
public theorem cert8623f92fe4d2f856 : TopologyByExample.PseudocompactSpace TopologyByExample.ScatteredOmegaOneNatTail :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.pseudocompactSpace
-- scattered-omega-one-nat-tail: scattered = true
public theorem certbf6e647ecfe320f3 : TopologyByExample.ScatteredSpace TopologyByExample.ScatteredOmegaOneNatTail :=
    TopologyByExample.ScatteredOmegaOneNatTail.scatteredSpace
-- scattered-omega-one-nat-tail: semiregular = false
public theorem cert7a23d2db7c32ed67 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.not_semiregularSpace
-- scattered-omega-one-nat-tail: sigma-locally-finite-base = false
public theorem cert6539600ac679ef68 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.not_sigmaLocallyFiniteBase
-- scattered-omega-one-nat-tail: strongly-connected = false
public theorem cert3b95b4b1d7519ff1 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.ScatteredOmegaOneNatTail.not_stronglyConnectedSpace
-- scattered-omega-one-nat-tail: weakly-locally-compact = false
public theorem cert9505f360d0e7c2a7 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.not_weaklyLocallyCompactSpace
-- Condition nonempty of scattered-omega-one-nat-tail
public theorem cert65216fdbe7625950 : Nonempty TopologyByExample.ScatteredOmegaOneNatTail :=
    inferInstance
-- Condition nontrivial of scattered-omega-one-nat-tail
public theorem cert084abcd1c24ccad6 : Nontrivial TopologyByExample.ScatteredOmegaOneNatTail :=
    inferInstance
-- sigma-product-cantor-cube-powerset-reals
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals := inferInstance
-- sigma-product-cantor-cube-powerset-reals: cardinality-at-most-2-to-c = true
public theorem cert20d0c63f50845250 : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.sigmaProductCantorCube_cardLeTwoPowC
-- sigma-product-cantor-cube-powerset-reals: cardinality-at-most-c = false
public theorem certc3f33a58f638cc7c : ¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals ≤ Cardinal.continuum) :=
    TopologyByExample.OpenProblemFrontierSpaces.sigmaProductCantorCube_not_cardLeC
-- sigma-product-cantor-cube-powerset-reals: completely-normal = false
public theorem cert85907068dc403f0b : ¬(CompletelyNormalSpace TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) :=
    TopologyByExample.OpenProblemSpacesMainClosures.sigmaProductCantorCube_not_completelyNormal
-- sigma-product-cantor-cube-powerset-reals: countable-chain-condition = true
public theorem certea720fc6a39d0e95 : ∀ S : Set (Set TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.OpenProblemFrontierSpaces.sigmaProductCantorCube_ccc
-- sigma-product-cantor-cube-powerset-reals: frechet-urysohn = true
public theorem cert8e77970d89abef3d : FrechetUrysohnSpace TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals :=
    inferInstance
-- sigma-product-cantor-cube-powerset-reals: perfectly-normal = false
public theorem cert9b2a6e97c21e7023 : ¬(PerfectlyNormalSpace TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) :=
    TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube.not_perfectlyNormalSpace_powerset
-- sigma-product-cantor-cube-powerset-reals: second-category = false
public theorem certef70c73d2805c86e : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals)) :=
    TopologyByExample.OpenProblemSpacesMainClosures.sigmaProductCantorCube_not_secondCategory
-- sigma-product-cantor-cube-powerset-reals: sigma-compact = true
public theorem certf18b80c77c1df23c : SigmaCompactSpace TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals :=
    TopologyByExample.OpenProblemFrontierSpaces.sigmaCompact_powerset
-- sigma-product-cantor-cube-powerset-reals: t2 = true
public theorem cert6c47143ef9ab6245 : T2Space TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals :=
    inferInstance
-- sigma-product-cantor-cube-powerset-reals: weight-at-most-c = false
public theorem certba072e8cf74d9e82 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) :=
    TopologyByExample.OpenProblemFrontierSpaces.sigmaProductCantorCube_not_weightLeC
-- sigma-product-cantor-cube-powerset-reals: zero-dimensional = true
public theorem cert253d94585beda008 : ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals :=
    TopologyByExample.BasicSeparation.sigmaProduct_zeroDimensional
-- sigma-product-cantor-cube-powerset-reals: density-at-most-c = false
public theorem certd45932813d0a5e58 : ¬(TopologyByExample.Cardinals.density TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals ≤ Cardinal.continuum) :=
    not_le_of_gt ((Cardinal.cantor _).trans_le (TopologyByExample.Cardinals.Standard.sigmaPower_density))
-- sigma-product-cantor-cube-powerset-reals: separable = false
public theorem cert08cd594ed39117c8 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) :=
    mt TopologyByExample.Cardinals.density_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.sigmaPower_density))
-- sigma-product-cantor-cube-powerset-reals: countable-pi-character = false
public theorem cert74b982473021060d : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.sigmaPower_piCharacter))
-- sigma-product-cantor-cube-powerset-reals: gdelta-points = false
public theorem cert53f464565ac93f30 : ¬(∀ x : TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals, IsGδ ({x} : Set TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.sigmaPower_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- sigma-product-cantor-cube-powerset-reals: countable-spread = false
public theorem certbb00ad9e451884aa : ¬(TopologyByExample.CountableSpread TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.sigmaPower_spread))
-- sigma-product-cantor-cube-powerset-reals: cardinality-2-to-c = true
public theorem certdfd6a5eefd02ebe7 : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.sigmaPower_size
-- Condition nonempty of sigma-product-cantor-cube-powerset-reals
public theorem certbf84f7079da15a90 : Nonempty TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals :=
    ⟨⟨fun _ ↦ false, by change {i : Set ℝ | false = true}.Finite; simp⟩⟩
-- single-ultrafilter
noncomputable example : TopologicalSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) := inferInstance
-- single-ultrafilter: almost-discrete = true
public theorem certcfc7d16bac905a13 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    TopologyByExample.SingleUltrafilter.almostDiscreteSpace_hyperfilter
-- single-ultrafilter: anticompact = true
public theorem cert7b355d584c981010 : TopologyByExample.AnticompactSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    TopologyByExample.SingleUltrafilter.anticompactSpace_hyperfilter
-- single-ultrafilter: countable = true
public theorem certd442d89e079691a7 : Countable (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    inferInstance
-- single-ultrafilter: extremally-disconnected = true
public theorem cert00e6a3e420b4c042 : ExtremallyDisconnected (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    TopologyByExample.SingleUltrafilter.extremallyDisconnected_hyperfilter
-- single-ultrafilter: totally-separated = true
public theorem certff8b1199b7c29df7 : TotallySeparatedSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    TopologyByExample.SingleUltrafilter.totallySeparatedSpace_hyperfilter
-- single-ultrafilter: weakly-locally-compact = false
public theorem certcb72e69336aff666 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ))) :=
    TopologyByExample.SingleUltrafilter.not_weaklyLocallyCompactSpace_hyperfilter
-- single-ultrafilter: first-countable = false
public theorem cert8770e3fbe70e3fd8 : ¬(FirstCountableTopology (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ))) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.single_character.ge))
-- Result single-ultrafilter/subspace-of-beta-n: A subspace of $\beta\mathbb{N}$
noncomputable example := @TopologyByExample.SingleUltrafilter.isEmbedding_toUltrafilter_hyperfilter
assert_standard_axioms TopologyByExample.SingleUltrafilter.isEmbedding_toUltrafilter_hyperfilter
-- Condition nonempty of single-ultrafilter
public theorem cert31af5f8e57b84fb6 : Nonempty (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    by nonempty_of_literal (TopologyByExample.SingleUltrafilter.not_weaklyLocallyCompactSpace_hyperfilter)
-- solomon-repeated-isolated-levels
noncomputable example : TopologicalSpace TopologyByExample.SolomonVariant.Space := inferInstance
-- solomon-repeated-isolated-levels: cardinality-c = true
public theorem cert54f7b67dcdc89c56 : Cardinal.mk TopologyByExample.SolomonVariant.Space = Cardinal.continuum :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantClosures.mk_eq_continuum
-- solomon-repeated-isolated-levels: completely-regular = true
public theorem certd3efbca211f2532d : CompletelyRegularSpace TopologyByExample.SolomonVariant.Space :=
    TopologyByExample.SolomonVariant.completelyRegularSpace
-- solomon-repeated-isolated-levels: countable-chain-condition = false
public theorem cert5bc7a56044395234 : ¬(∀ S : Set (Set TopologyByExample.SolomonVariant.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantClosures.not_ccc
-- solomon-repeated-isolated-levels: countably-metacompact = true
public theorem cert2010b55ea1227f30 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonVariant.Space :=
    TopologyByExample.SolomonVariant.countablyMetacompactSpace
-- solomon-repeated-isolated-levels: countably-paracompact = false
public theorem certc9f2df0553bf4a39 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SolomonVariant.Space) :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantClosures.not_countablyParacompactSpace
-- solomon-repeated-isolated-levels: first-countable = true
public theorem cert405bd6327c1e3cab : FirstCountableTopology TopologyByExample.SolomonVariant.Space :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantClosures.firstCountableTopology
-- solomon-repeated-isolated-levels: metacompact = false
public theorem cert69d4e02dd9e6f253 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.SolomonVariant.Space) :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantClosures.not_metacompactSpace
-- solomon-repeated-isolated-levels: normal = false
public theorem cert0fea9a66501ad789 : ¬(NormalSpace TopologyByExample.SolomonVariant.Space) :=
    TopologyByExample.SolomonVariant.not_normalSpace
-- solomon-repeated-isolated-levels: pseudocompact = false
public theorem cert371842c332513ff7 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SolomonVariant.Space) :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantClosures.not_pseudocompactSpace
-- solomon-repeated-isolated-levels: scattered = true
public theorem cert904cf1d343923dd6 : TopologyByExample.ScatteredSpace TopologyByExample.SolomonVariant.Space :=
    TopologyByExample.SolomonVariant.scatteredSpace
-- solomon-repeated-isolated-levels: t2 = true
public theorem cert8901d2fee2e7a9f9 : T2Space TopologyByExample.SolomonVariant.Space :=
    TopologyByExample.SolomonVariant.t2Space
-- solomon-repeated-isolated-levels: totally-separated = true
public theorem cert6eea1513eb7d70e2 : TotallySeparatedSpace TopologyByExample.SolomonVariant.Space :=
    TopologyByExample.SolomonVariant.totallySeparatedSpace
-- solomon-repeated-isolated-levels: zero-dimensional = false
public theorem cert3bcc2579d2ad5a27 : ¬(ZeroDimensionalSpace TopologyByExample.SolomonVariant.Space) :=
    TopologyByExample.SolomonVariant.not_zeroDimensionalSpace
-- Condition nonempty of solomon-repeated-isolated-levels
public theorem cert52755bed19bb244b : Nonempty TopologyByExample.SolomonVariant.Space :=
    inferInstance
-- sorgenfrey-plane
noncomputable example : TopologicalSpace (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine) := inferInstance
-- sorgenfrey-plane: baire = true
public theorem cert8206afc584f4789d : BaireSpace (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.baireSpace_prod
-- sorgenfrey-plane: closed-discrete-continuum = true
public theorem certc10f8de9dead136a : ∃ s : Set (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.SorgenfreyLine.exists_closed_discrete_continuum_le_prod
-- sorgenfrey-plane: countably-metacompact = true
public theorem cert2540217a2ee26336 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.countablyMetacompactSpace_prod
-- sorgenfrey-plane: gdelta-space = true
public theorem certab7d2fdbddebcba1 : TopologyByExample.GDeltaSpace (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.gdeltaSpace_prod
-- sorgenfrey-plane: normal = false
public theorem cert90d208094a5a43ff : ¬(NormalSpace (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine)) :=
    TopologyByExample.SorgenfreyLine.not_normalSpace_prod
-- sorgenfrey-plane: pseudonormal = false
public theorem certe0adf8f5c26fa028 : ¬(TopologyByExample.PseudonormalSpace (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine)) :=
    TopologyByExample.SorgenfreyLine.not_pseudonormal_prod
-- sorgenfrey-plane: semimetrizable = false
public theorem certa37154ef42dc6376 : ¬(TopologyByExample.Develop.Semi (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine)) :=
    TopologyByExample.Develop.sorgenfreyPlane
-- sorgenfrey-plane: sigma-locally-finite-network = false
public theorem cert9a912777b66bd689 : ¬(TopologyByExample.SigmaLocallyFiniteNetwork (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine)) :=
    TopologyByExample.SorgenfreyLine.not_sigmaLocallyFiniteNetwork_prod
-- Result sorgenfrey-plane/antidiagonals-closed: Antidiagonals are closed
noncomputable example := @TopologyByExample.SorgenfreyLine.isClosed_antidiagonal
assert_standard_axioms TopologyByExample.SorgenfreyLine.isClosed_antidiagonal
-- Result sorgenfrey-plane/subsets-of-antidiagonals-closed: Every subset of an antidiagonal is closed
noncomputable example := @TopologyByExample.SorgenfreyLine.isClosed_of_subset_antidiagonal
assert_standard_axioms TopologyByExample.SorgenfreyLine.isClosed_of_subset_antidiagonal
-- Result sorgenfrey-plane/antidiagonals-discrete: Antidiagonals are discrete
noncomputable example := @TopologyByExample.SorgenfreyLine.instDiscreteTopologyAntidiagonal
assert_standard_axioms TopologyByExample.SorgenfreyLine.instDiscreteTopologyAntidiagonal
-- Result sorgenfrey-plane/antidiagonals-cardinality: Antidiagonals have the cardinality of the continuum
noncomputable example := @TopologyByExample.SorgenfreyLine.cardinal_antidiagonal
assert_standard_axioms TopologyByExample.SorgenfreyLine.cardinal_antidiagonal
-- Result sorgenfrey-plane/antidiagonals-not-separable: Antidiagonals are not separable
noncomputable example := @TopologyByExample.SorgenfreyLine.not_separableSpace_antidiagonal
assert_standard_axioms TopologyByExample.SorgenfreyLine.not_separableSpace_antidiagonal
-- Result sorgenfrey-plane/rational-irrational-points-not-separated: The rational and irrational points of an antidiagonal cannot be separated
noncomputable example := @TopologyByExample.SorgenfreyLine.not_separatedNhds_rat_irrational_antidiag
assert_standard_axioms TopologyByExample.SorgenfreyLine.not_separatedNhds_rat_irrational_antidiag
-- Result sorgenfrey-plane/closed-sets-gdelta: Closed subsets are G-delta
noncomputable example := @TopologyByExample.SorgenfreyLine.isGδ_of_isClosed_prod
assert_standard_axioms TopologyByExample.SorgenfreyLine.isGδ_of_isClosed_prod
-- special-luzin-set
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.SpecialLuzinSpace := inferInstance
-- special-luzin-set: cardinality-aleph-one = true
public theorem certbe96172cc6dd9c02 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.SpecialLuzinSpace = Cardinal.aleph 1 :=
    (TopologyByExample.SpecialLuzinSpace.cardinalityContinuum required_pos_ch).trans required_pos_ch
-- special-luzin-set: cardinality-c = true
public theorem certf6af01a13976c465 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.SpecialLuzinSpace = Cardinal.continuum :=
    TopologyByExample.SpecialLuzinSpace.cardinalityContinuum required_pos_ch
-- special-luzin-set: completely-metrizable = false
public theorem certffc827724a384f01 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SpecialLuzinSpace) :=
    TopologyByExample.SpecialLuzinSpace.not_isCompletelyMetrizableSpace required_pos_ch
-- special-luzin-set: metrizable = true
public theorem cert4888c07f850907d5 (_required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.MetrizableSpace TopologyByExample.SpecialLuzinSpace :=
    TopologyByExample.SpecialLuzinSpace.metrizableSpace
-- special-luzin-set: omega-menger = false
public theorem cert8d311b612ed434e5 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.SpecialLuzinSpace) :=
    TopologyByExample.ForbiddenTriples.special_luzin_not_omega_menger required_pos_ch
-- special-luzin-set: rothberger = true
public theorem cert4e54f1b440468518 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.SpecialLuzinSpace :=
    TopologyByExample.CoverGames.special_rothberger required_pos_ch
-- special-luzin-set: second-category = true
public theorem certfcf2a26f20c2f8e1 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬ IsMeagre (Set.univ : Set TopologyByExample.SpecialLuzinSpace) :=
    TopologyByExample.SpecialLuzinSpace.secondCategory required_pos_ch
-- special-luzin-set: second-countable = true
public theorem certf6b72cb3da9abcfa (_required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology TopologyByExample.SpecialLuzinSpace :=
    TopologyByExample.SpecialLuzinSpace.secondCountableTopology
-- special-luzin-set: sigma-compact = false
public theorem certeaf64169dcf1a56f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SigmaCompactSpace TopologyByExample.SpecialLuzinSpace) :=
    TopologyByExample.SpecialLuzinSpace.not_sigmaCompactSpace required_pos_ch
-- special-luzin-set: zero-dimensional = true
public theorem cert17392e347a345202 (_required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.SpecialLuzinSpace :=
    TopologyByExample.SpecialLuzinSpace.zeroDimensionalSpace
-- Result special-luzin-set/construction: Luzin property
noncomputable example := @TopologyByExample.SpecialLuzinSpace.isLuzinSet
assert_standard_axioms TopologyByExample.SpecialLuzinSpace.isLuzinSet
-- Result special-luzin-set/full-sumset: Full sumset
noncomputable example := @TopologyByExample.SpecialLuzinSpace.full_sumset
assert_standard_axioms TopologyByExample.SpecialLuzinSpace.full_sumset
-- Condition nonempty of special-luzin-set
public theorem cert9001c36ec0c15643 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty TopologyByExample.SpecialLuzinSpace :=
    TopologyByExample.SpecialLuzinSpace.nonempty required_pos_ch
-- Condition nontrivial of special-luzin-set
public theorem cert81153402c49635be (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial TopologyByExample.SpecialLuzinSpace :=
    TopologyByExample.SpecialLuzinSpace.nontrivial required_pos_ch
-- t2-cyclic-torsion-non-compact-open-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point := inferInstance
-- t2-cyclic-torsion-non-compact-open-space: abelian-homeomorphism-group = true
public theorem cert1556b561948016a7 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.abelianHomeomorphismGroup
-- t2-cyclic-torsion-non-compact-open-space: compact-open-homeo-group = false
public theorem certd82eb1b148f87cde : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.not_compactOpenHomeoGroup
-- t2-cyclic-torsion-non-compact-open-space: countable-homeomorphism-group = true
public theorem cert6b4c0d5bcc2ca8fc : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.countableHomeomorphismGroup
-- t2-cyclic-torsion-non-compact-open-space: finitely-many-orbits = false
public theorem certa8573eae0c69f263 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.not_finitelyManyOrbitsSpace
-- t2-cyclic-torsion-non-compact-open-space: t2 = true
public theorem certb404e827e7047975 : T2Space TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.t2Space
-- t2-cyclic-torsion-non-compact-open-space: torsion-homeomorphism-group = true
public theorem cert5135dd3707638df2 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.torsionHomeomorphismGroup
-- Condition nonempty of t2-cyclic-torsion-non-compact-open-space
public theorem certe702b3cac8e5443a : Nonempty TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point :=
    inferInstance
-- Condition nontrivial of t2-cyclic-torsion-non-compact-open-space
public theorem cert95bd49696c0fbf55 : Nontrivial TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point :=
    inferInstance
-- tadpole
noncomputable example : TopologicalSpace TopologyByExample.Tadpole := inferInstance
-- tadpole: aspherical = true
public theorem certde20b3cc3046a66d : TopologyByExample.AsphericalSpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.asphericalSpace
-- tadpole: compact = true
public theorem cert7cd3a9f12d13e656 : CompactSpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.compactSpace
-- tadpole: cw-complex = true
public theorem certea2d30201f003abd : TopologyByExample.CWComplexSpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.cwComplexSpace
-- tadpole: dim-at-most-one = true
public theorem cert1698505764076d10 : TopologyByExample.DimAtMostOneSpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.dimAtMostOneSpace
-- tadpole: euler-characteristic-zero = true
public theorem cert4687b8d9ac4e57d4 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.eulerCharacteristicZeroSpace
-- tadpole: finite-fundamental-group = false
public theorem certd7c1d533a5f14cb4 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Tadpole) :=
    TopologyByExample.Tadpole.not_finiteFundamentalGroupSpace
-- tadpole: finitely-generated-fundamental-group = true
public theorem cert80f86837a1d49c29 : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.finitelyGeneratedFundamentalGroupSpace
-- tadpole: finitely-generated-homology = true
public theorem certa4e50e5885dfd505 : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.finitelyGeneratedHomologySpace
-- tadpole: finitely-many-orbits = true
public theorem cert759b1fcc3112c350 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.finitelyManyOrbitsSpace
-- tadpole: fixed-point-property = false
public theorem cert8685eab5c51658af : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Tadpole) :=
    TopologyByExample.Tadpole.not_fixedPointProperty
-- tadpole: h-space = true
public theorem certb8a91150bf3181e6 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.admitsHSpaceStructure
-- tadpole: has-countable-dispersion-set = true
public theorem cert7ca18004ec707c01 : TopologyByExample.HasCountableDispersionSet TopologyByExample.Tadpole :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.tadpole_hasCountableDispersionSet
-- tadpole: homeomorphism-fixed-point-property = true
public theorem certaa8097fabe6152ab : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.homeomorphismFixedPointProperty
-- tadpole: homogeneous = false
public theorem certed6f965ac91fa1f1 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Tadpole) :=
    TopologyByExample.Tadpole.not_homogeneousSpace
-- tadpole: path-connected = true
public theorem cert71850d39712dc7e8 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Tadpole :=
    inferInstance
-- tadpole: torsion-free-fundamental-group = true
public theorem cert291c581db741a9fe : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.torsionFreeFundamentalGroupSpace
-- tadpole: torsion-free-homology = true
public theorem cert9540f4edaa7c7a5f : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.torsionFreeHomologySpace
-- tadpole: trivial-first-homology = false
public theorem certea2082791fe09f98 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Tadpole) :=
    TopologyByExample.Tadpole.not_trivialFirstHomologySpace
-- Condition nonempty of tadpole
public theorem cert3f22afe81c5fae37 : Nonempty TopologyByExample.Tadpole :=
    inferInstance
-- tailed-figure-eight
noncomputable example : TopologicalSpace TopologyByExample.TailedFigureEight := inferInstance
-- tailed-figure-eight: abelian-fundamental-group = false
public theorem certbfb5e27107bb3818 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.TailedFigureEight) :=
    TopologyByExample.TailedFigureEight.not_abelianFundamentalGroupSpace
-- tailed-figure-eight: compact = true
public theorem cert90ea80f1f5d4fe46 : CompactSpace TopologyByExample.TailedFigureEight :=
    TopologyByExample.TailedFigureEight.compactSpace
-- tailed-figure-eight: connected = true
public theorem cert422643285aa9289b : PreconnectedSpace TopologyByExample.TailedFigureEight :=
    TopologyByExample.TailedFigureEight.preconnectedSpace
-- tailed-figure-eight: cw-complex = true
public theorem cert2ded55454972e3e0 : TopologyByExample.CWComplexSpace TopologyByExample.TailedFigureEight :=
    TopologyByExample.TailedFigureEight.cwComplexSpace
-- tailed-figure-eight: dim-at-most-one = true
public theorem cert4307bfa21a4fb2c1 : TopologyByExample.DimAtMostOneSpace TopologyByExample.TailedFigureEight :=
    TopologyByExample.TailedFigureEight.dimAtMostOneSpace
-- tailed-figure-eight: homeomorphism-fixed-point-property = true
public theorem cert9106b62cd4e2af79 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.TailedFigureEight :=
    TopologyByExample.TailedFigureEight.homeomorphismFixedPointProperty
-- Condition nonempty of tailed-figure-eight
public theorem certd920a06ed8c6d6e2 : Nonempty TopologyByExample.TailedFigureEight :=
    inferInstance
-- three-sphere-cylinder
noncomputable example : TopologicalSpace (TopologyByExample.ThreeSphere × unitInterval) := inferInstance
-- three-sphere-cylinder: homogeneous = false
public theorem cert037543986f434fe8 : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ThreeSphere × unitInterval)) :=
    TopologyByExample.Cylinders.threeSphere
-- tsaban-space
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.TsabanSpace := inferInstance
-- tsaban-space: hereditarily-lindelof = true
public theorem cert468fa43d4d2f9cb8 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : HereditarilyLindelofSpace TopologyByExample.TsabanSpace :=
    TopologyByExample.TsabanSpace.hereditarilyLindelofSpace required_pos_ch
-- tsaban-space: t2 = true
public theorem cert2143ab9fc0f00e90 (_required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space TopologyByExample.TsabanSpace :=
    inferInstance
-- tsaban-space: van-douwen-d-space = false
public theorem cert9951d4adc4cd0de7 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.VanDouwenDSpace (TopologyByExample.TsabanSpace)) :=
    TopologyByExample.TsabanSpace.not_vanDouwenDSpace required_pos_ch
-- tsaban-space: zero-dimensional = true
public theorem cert3c317c5897e51088 (_required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TsabanSpace :=
    inferInstance
-- Condition nonempty of tsaban-space
public theorem cert009ac453027cea7c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty TopologyByExample.TsabanSpace :=
    TopologyByExample.TsabanSpace.nonempty required_pos_ch
-- two-open-rigid-dendrites
noncomputable example : TopologicalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := inferInstance
-- two-open-rigid-dendrites: abelian-homeomorphism-group = true
public theorem cert4e92e16c83429285 : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
    TopologyByExample.HomeoGroups.twoOpenRigidDendrites_abelian
-- two-open-rigid-dendrites: finite-homeomorphism-group = true
public theorem certffc3a5270b50b5a8 : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
    TopologyByExample.HomeoGroups.twoOpenRigidDendrites_finiteHomeo
-- two-open-rigid-dendrites: homeomorphism-fixed-point-property = false
public theorem certd24b387548a0f608 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
    TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
-- two-open-rigid-dendrites: rigid = false
public theorem cert039493da4250c970 : ¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
    TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
-- unit-interval
noncomputable example : TopologicalSpace unitInterval := inferInstance
-- unit-interval: abelian-homeomorphism-group = false
public theorem cert5ec2a7f1fc96c1f4 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) :=
    TopologyByExample.HomeoGroups.unitInterval_not_abelian
-- unit-interval: arc-connected = true
public theorem certc5f2173fbbddc1f3 : TopologyByExample.ArcConnectedSpace unitInterval :=
    TopologyByExample.arcConnectedSpace_unitInterval
-- unit-interval: compact = true
public theorem certcf0fef785521e31a : CompactSpace unitInterval :=
    TopologyByExample.UnitInterval.compactSpace
-- unit-interval: contractible = true
public theorem certc1a79c60c08e0faf : ContractibleSpace unitInterval :=
    TopologyByExample.PolishSpaces.unitInterval_contractible
-- unit-interval: countable-dense-homogeneous = false
public theorem cert683f698f78a6143f : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) :=
    TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
-- unit-interval: countable-homeomorphism-group = false
public theorem cert180c542ad7c715ed : ¬(TopologyByExample.CountableHomeomorphismGroup unitInterval) :=
    TopologyByExample.HomeoGroups.unitInterval_not_countableHomeo
-- unit-interval: cw-complex = true
public theorem cert8d65332b791d0d62 : TopologyByExample.CWComplexSpace unitInterval :=
    TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
-- unit-interval: dim-at-most-one = true
public theorem cert737794a3774d7bec : TopologyByExample.DimAtMostOneSpace unitInterval :=
    TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
-- unit-interval: embeddable-in-real-line = true
public theorem cert2ed8629ec3b2831f : TopologyByExample.EmbeddableInRealLine unitInterval :=
    TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
-- unit-interval: finite = false
public theorem cert90f9e3614cbe78a9 : ¬(Finite unitInterval) :=
    @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
-- unit-interval: finitely-many-orbits = true
public theorem certa5debada28ab45a9 : TopologyByExample.FinitelyManyOrbitsSpace unitInterval :=
    TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
-- unit-interval: fixed-point-property = true
public theorem cert3a15b2b24c94854d : TopologyByExample.FixedPointProperty unitInterval :=
    TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
-- unit-interval: h-space = true
public theorem cert1483615536c64eab : TopologyByExample.AdmitsHSpaceStructure unitInterval :=
    TopologyByExample.CWManifolds.unitInterval_admitsHSpaceStructure
-- unit-interval: homogeneous = false
public theorem certd8350888ea682155 : ¬(TopologyByExample.HomogeneousSpace unitInterval) :=
    TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
-- unit-interval: linearly-orderable = true
public theorem cert82017122f1b03d1a : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder :=
    TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
-- unit-interval: locally-arc-connected = true
public theorem cert0c28fca69328a7ac : TopologyByExample.LocallyArcConnectedSpace unitInterval :=
    TopologyByExample.locallyArcConnectedSpace_unitInterval
-- unit-interval: locally-half-line = true
public theorem cert78bcbfe48ae5cb89 : TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ)) :=
    TopologyByExample.LocalModels.interval
-- unit-interval: metrizable = true
public theorem cert8afb0f0161f4689f : TopologicalSpace.MetrizableSpace unitInterval :=
    TopologyByExample.UnitInterval.metrizableSpace
-- unit-interval: punctiform = false
public theorem cert89bb6adc9f3316cf : ¬(TopologyByExample.PunctiformSpace unitInterval) :=
    TopologyByExample.PolishSpaces.unitInterval_not_punctiform
-- unit-interval: torsion-homeomorphism-group = false
public theorem certb748faa0bb2b6bca : ¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval) :=
    TopologyByExample.HomeoGroups.unitInterval_not_torsion
-- Result unit-interval/fixed-point: Every continuous self-map has a fixed point
noncomputable example := @TopologyByExample.UnitInterval.exists_isFixedPt
assert_standard_axioms TopologyByExample.UnitInterval.exists_isFixedPt
-- Result unit-interval/adjoining-halves: Adjoining closed intervals and their interiors
noncomputable example := @TopologyByExample.BookIllustrations.adjoining_closed_intervals
assert_standard_axioms TopologyByExample.BookIllustrations.adjoining_closed_intervals
-- Result unit-interval/mutual-embeddings: Mutual embeddings without a homeomorphism
noncomputable example := @TopologyByExample.BookIllustrations.mutual_interval_embeddings
assert_standard_axioms TopologyByExample.BookIllustrations.mutual_interval_embeddings
-- Condition nonempty of unit-interval
public theorem certba3ea5ed14055a89 : Nonempty unitInterval :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces00
