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
public import TopologyByExample.Operators.CocountableRefinement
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
public import TopologyByExample.Spaces.AlephWords
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.AsymmetricBaireMillerSet
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BabelCube
public import TopologyByExample.Spaces.BabelCubeFull
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BasicSeparation
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BiconnectedGroups.Example
public import TopologyByExample.Spaces.BiconnectedGroups.Submetrizable
public import TopologyByExample.Spaces.BranchFan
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
public import TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint
public import TopologyByExample.Spaces.CircleLineHalfPlaneClusterSequence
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
public import TopologyByExample.Spaces.EvaluationGlue
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.ForwardGrid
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
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.KannanHausdorff
public import TopologyByExample.Spaces.KannanPropagation
public import TopologyByExample.Spaces.KannanRamp
public import TopologyByExample.Spaces.KannanSpace
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
public import TopologyByExample.Spaces.KuleszaComplete
public import TopologyByExample.Spaces.KuleszaComposition
public import TopologyByExample.Spaces.LayerPsi
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.ManyChainsTop
public import TopologyByExample.Spaces.ManyChainsTop.Basic
public import TopologyByExample.Spaces.MarkedBalogh
public import TopologyByExample.Spaces.MarkedKernel
public import TopologyByExample.Spaces.MillerDiamondCompactAttachment
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.ModifiedTelophase
public import TopologyByExample.Spaces.NiemytzkiOver
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.NoetherianTests
public import TopologyByExample.Spaces.NovakCofiniteExtension
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpcRationalsSquare
public import TopologyByExample.Spaces.OpcSequentialFan
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.OrbitPairs
public import TopologyByExample.Spaces.OrdinalFan
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.PrimeIdealTopology
public import TopologyByExample.Spaces.PsiTwoLimit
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
public import TopologyByExample.Spaces.RigidDowker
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
public import TopologyByExample.Theorems.ChoquetPairs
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
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableExtentEmbeddings
public import TopologyByExample.Theorems.CountableMapsPairs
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
public import TopologyByExample.Theorems.FiniteNeighbourhoods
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
public import TopologyByExample.Theorems.OrderExtra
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
public import TopologyByExample.Theorems.SeparationQuotientProduct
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
-- Family value particular-point-topologies/locally-finite: locally-finite = true
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    TopologyByExample.LocallyFiniteSpace (TopologyByExample.ClosedExtension X) :=
    TopologyByExample.ClosedExtension.locallyFinite_of_discrete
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
-- aleph-words
noncomputable example : TopologicalSpace TopologyByExample.AlephWords.Words := inferInstance
-- aleph-words: cozero-complemented = false
example : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.AlephWords.Words) :=
    TopologyByExample.AlephWords.not_cozero
-- aleph-words: regular-hausdorff = true
example : RegularSpace TopologyByExample.AlephWords.Words ∧ T2Space TopologyByExample.AlephWords.Words :=
    TopologyByExample.AlephWords.regular
-- aleph-words: sigma-locally-finite-k-network = true
example : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.AlephWords.Words :=
    TopologyByExample.AlephWords.k_network
-- Condition nonempty of aleph-words
example : Nonempty TopologyByExample.AlephWords.Words :=
    inferInstance
-- Condition nontrivial of aleph-words
example : Nontrivial TopologyByExample.AlephWords.Words :=
    inferInstance
-- asymmetric-baire-miller-set
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.AsymmetricBaireMillerSet := inferInstance
-- asymmetric-baire-miller-set: baire = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : BaireSpace TopologyByExample.AsymmetricBaireMillerSet :=
    TopologyByExample.AsymmetricBaireMillerSet.baireSpace required_pos_ch
-- asymmetric-baire-miller-set: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace TopologyByExample.AsymmetricBaireMillerSet :=
    TopologyByExample.AsymmetricBaireMillerSet.biconnectedSpace required_pos_ch
-- asymmetric-baire-miller-set: completely-metrizable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.AsymmetricBaireMillerSet) :=
    TopologyByExample.AsymmetricBaireMillerSet.not_isCompletelyMetrizableSpace required_pos_ch
-- asymmetric-baire-miller-set: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet TopologyByExample.AsymmetricBaireMillerSet :=
    TopologyByExample.AsymmetricBaireMillerSet.hasCountableDispersionSet required_pos_ch
-- asymmetric-baire-miller-set: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.AsymmetricBaireMillerSet) :=
    TopologyByExample.AsymmetricBaireMillerSet.not_hasDispersionPoint required_pos_ch
-- asymmetric-baire-miller-set: homogeneous = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.AsymmetricBaireMillerSet) :=
    TopologyByExample.AsymmetricBaireMillerSet.not_homogeneousSpace required_pos_ch
-- asymmetric-baire-miller-set: metrizable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.MetrizableSpace TopologyByExample.AsymmetricBaireMillerSet :=
    TopologyByExample.AsymmetricBaireMillerSet.metrizableSpace
-- asymmetric-baire-miller-set: second-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology TopologyByExample.AsymmetricBaireMillerSet :=
    TopologyByExample.AsymmetricBaireMillerSet.secondCountableTopology
-- Condition nonempty of asymmetric-baire-miller-set
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty TopologyByExample.AsymmetricBaireMillerSet :=
    TopologyByExample.AsymmetricBaireMillerSet.nonempty required_pos_ch
-- Condition nontrivial of asymmetric-baire-miller-set
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial TopologyByExample.AsymmetricBaireMillerSet :=
    TopologyByExample.AsymmetricBaireMillerSet.nontrivial required_pos_ch
-- attached-dispersion-fan
noncomputable example : TopologicalSpace TopologyByExample.AttachedDispersionFan := inferInstance
-- attached-dispersion-fan: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.TailCleanup2MainClosures.attachedDispersionFan_coherentSpace
-- attached-dispersion-fan: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.AttachedDispersionFan.completelyNormalSpace
-- attached-dispersion-fan: has-closed-point = true
example : TopologyByExample.HasClosedPoint TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.AttachedDispersionFan.hasClosedPoint
-- attached-dispersion-fan: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.AttachedDispersionFan.hasDispersionPoint
-- attached-dispersion-fan: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.AttachedDispersionFan.hasIsolatedPoint
-- attached-dispersion-fan: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.AttachedDispersionFan, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.AttachedDispersionFan.not_limitPointCompact
-- attached-dispersion-fan: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
    TopologyByExample.AttachedDispersionFan.not_locallyConnectedSpace
-- attached-dispersion-fan: paracompact = true
example : ParacompactSpace TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.AttachedDispersionFan.paracompactSpace
-- attached-dispersion-fan: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedDispersionFan) :=
    TopologyByExample.AttachedDispersionFan.not_pathPreconnectedSpace
-- attached-dispersion-fan: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AttachedDispersionFan) :=
    TopologyByExample.AttachedDispersionFan.not_scatteredSpace
-- attached-dispersion-fan: second-countable = true
example : SecondCountableTopology TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.AttachedDispersionFan.secondCountableTopology
-- attached-dispersion-fan: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.AttachedDispersionFan.semiregularSpace
-- attached-dispersion-fan: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.AttachedDispersionFan) :=
    TopologyByExample.AttachedDispersionFan.not_sigmaCompactSpace
-- attached-dispersion-fan: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AttachedDispersionFan) :=
    TopologyByExample.AttachedDispersionFan.not_stronglyConnectedSpace
-- attached-dispersion-fan: t0 = true
example : T0Space TopologyByExample.AttachedDispersionFan :=
    TopologyByExample.AttachedDispersionFan.t0Space
-- attached-dispersion-fan: t1 = false
example : ¬(T1Space TopologyByExample.AttachedDispersionFan) :=
    TopologyByExample.AttachedDispersionFan.not_t1Space
-- attached-dispersion-fan: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedDispersionFan) :=
    TopologyByExample.AttachedDispersionFan.not_weaklyLocallyCompactSpace
-- Condition nonempty of attached-dispersion-fan
example : Nonempty TopologyByExample.AttachedDispersionFan :=
    ⟨TopologyByExample.PointAttachment.point TopologyByExample.KnasterKuratowski.apexPt⟩
-- Condition nontrivial of attached-dispersion-fan
example : Nontrivial TopologyByExample.AttachedDispersionFan :=
    by nontrivial_of_literal TopologyByExample.AttachedDispersionFan.not_t1Space
-- attached-knaster-omega-one-tychonoff-bouquet
noncomputable example : TopologicalSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet := inferInstance
-- attached-knaster-omega-one-tychonoff-bouquet: anticompact = false
example : ¬(TopologyByExample.AnticompactSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.not_anticompactSpace
-- attached-knaster-omega-one-tychonoff-bouquet: cardinality-c = true
example : Cardinal.mk TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet = Cardinal.continuum :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.cardinality_c
-- attached-knaster-omega-one-tychonoff-bouquet: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.coherentSpace
-- attached-knaster-omega-one-tychonoff-bouquet: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.not_completelyNormalSpace
-- attached-knaster-omega-one-tychonoff-bouquet: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.not_ccc
-- attached-knaster-omega-one-tychonoff-bouquet: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.not_countablyTightSpace
-- attached-knaster-omega-one-tychonoff-bouquet: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.countablyMetacompactSpace
-- attached-knaster-omega-one-tychonoff-bouquet: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.not_fullyT4Space
-- attached-knaster-omega-one-tychonoff-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.hasDispersionPoint
-- attached-knaster-omega-one-tychonoff-bouquet: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.not_limitPointCompact
-- attached-knaster-omega-one-tychonoff-bouquet: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.not_locallyConnectedSpace
-- attached-knaster-omega-one-tychonoff-bouquet: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.not_metacompactSpace
-- attached-knaster-omega-one-tychonoff-bouquet: normal = true
example : NormalSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.normalSpace
-- attached-knaster-omega-one-tychonoff-bouquet: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.not_paracompactSpace
-- attached-knaster-omega-one-tychonoff-bouquet: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.not_pathPreconnectedSpace
-- attached-knaster-omega-one-tychonoff-bouquet: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.not_scatteredSpace
-- attached-knaster-omega-one-tychonoff-bouquet: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.secondCategory
-- attached-knaster-omega-one-tychonoff-bouquet: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.semiregularSpace
-- attached-knaster-omega-one-tychonoff-bouquet: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.not_stronglyConnectedSpace
-- attached-knaster-omega-one-tychonoff-bouquet: t0 = true
example : T0Space TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.t0Space
-- attached-knaster-omega-one-tychonoff-bouquet: t1 = false
example : ¬(T1Space TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.not_t1Space
-- attached-knaster-omega-one-tychonoff-bouquet: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet) :=
    TopologyByExample.DispersionFedorchukMainClosures.AttachedKnasterOmegaOneTychonoffBouquetClosures.not_weaklyLocallyCompactSpace
-- Condition nonempty of attached-knaster-omega-one-tychonoff-bouquet
example : Nonempty TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.nonempty
-- Condition nontrivial of attached-knaster-omega-one-tychonoff-bouquet
example : Nontrivial TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet :=
    TopologyByExample.AttachedKnasterOmegaOneTychonoffBouquet.nontrivial
-- baire-metric-c
noncomputable example : TopologicalSpace (ℕ → WithDiscreteTopology ℝ) := inferInstance
-- baire-metric-c: closed-discrete-continuum = true
example : ∃ s : Set (ℕ → WithDiscreteTopology ℝ), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.CoverMore.baire
-- baire-metric-c: countable-extent = false
example : ¬(∀ s : Set (ℕ → WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.BaireMetricC.not_countableExtent
-- baire-metric-c: countable-chain-condition = false
example : ¬(∀ S : Set (Set (ℕ → WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.baireMetric_cellularity))
-- Result baire-metric-c/baire-metric: The Baire metric induces the topology
noncomputable example := @TopologyByExample.BaireMetricC.exists_metricSpace_baireDist
assert_standard_axioms TopologyByExample.BaireMetricC.exists_metricSpace_baireDist
-- Result baire-metric-c/ultrametric: The Baire metric is an ultrametric
noncomputable example := @TopologyByExample.BaireMetricC.baireDist_le_max
assert_standard_axioms TopologyByExample.BaireMetricC.baireDist_le_max
-- Condition nonempty of baire-metric-c
example : Nonempty (ℕ → WithDiscreteTopology ℝ) :=
    inferInstance
-- balogh-arc-space
noncomputable example : TopologicalSpace TopologyByExample.Balogh.Arcs := inferInstance
-- balogh-arc-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.Balogh.Arcs = Cardinal.continuum :=
    TopologyByExample.MainClosures.baloghArcs_cardinal_eq
-- balogh-arc-space: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.Balogh.Arcs :=
    inferInstance
-- balogh-arc-space: connected = true
example : PreconnectedSpace TopologyByExample.Balogh.Arcs :=
    inferInstance
-- balogh-arc-space: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.Balogh.Arcs), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MainClosures.baloghArcs_not_ccc
-- balogh-arc-space: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Arcs) :=
    TopologyByExample.Balogh.not_countablyMetacompactArcs
-- balogh-arc-space: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.Balogh.Arcs) :=
    TopologyByExample.MainClosures.baloghArcs_not_firstCountableTopology
-- balogh-arc-space: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Balogh.Arcs) :=
    TopologyByExample.MainClosures.baloghArcs_not_hasCountableDispersionSet
-- balogh-arc-space: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.Balogh.Arcs :=
    inferInstance
-- balogh-arc-space: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.Balogh.Arcs) :=
    TopologyByExample.MainClosures.baloghArcs_not_isMeagre_univ
-- balogh-arc-space: t2 = true
example : T2Space TopologyByExample.Balogh.Arcs :=
    inferInstance
-- balogh-arc-space: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.Balogh.Arcs) :=
    TopologyByExample.MainClosures.baloghArcs_not_weaklyLocallyCompactSpace
-- Condition nonempty of balogh-arc-space
example : Nonempty TopologyByExample.Balogh.Arcs :=
    inferInstance
-- Condition nontrivial of balogh-arc-space
example : Nontrivial TopologyByExample.Balogh.Arcs :=
    inferInstance
-- biconnected-plane-power-group
noncomputable example : TopologicalSpace TopologyByExample.BiconnectedGroups.Example := inferInstance
-- biconnected-plane-power-group: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.BiconnectedGroups.Example :=
    inferInstance
-- biconnected-plane-power-group: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.BiconnectedGroups.Example :=
    inferInstance
-- biconnected-plane-power-group: cardinality-c = true
example : Cardinal.mk TopologyByExample.BiconnectedGroups.Example = Cardinal.continuum :=
    TopologyByExample.BiconnectedGroups.cardinal_example
-- biconnected-plane-power-group: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BiconnectedGroups.Example) :=
    TopologyByExample.BiconnectedGroups.not_countablyTight_example
-- biconnected-plane-power-group: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.BiconnectedGroups.Example) :=
    TopologyByExample.BiconnectedGroups.not_firstCountable_example
-- biconnected-plane-power-group: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BiconnectedGroups.Example :=
    TopologyByExample.BiconnectedGroups.convergent_example
-- biconnected-plane-power-group: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BiconnectedGroups.Example) :=
    TopologyByExample.BiconnectedGroups.not_pseudocompact_example
-- biconnected-plane-power-group: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.BiconnectedGroups.Example :=
    inferInstance
-- biconnected-plane-power-group: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.BiconnectedGroups.Example :=
    inferInstance
-- biconnected-plane-power-group: t2 = true
example : T2Space TopologyByExample.BiconnectedGroups.Example :=
    inferInstance
-- Condition nonempty of biconnected-plane-power-group
example : Nonempty TopologyByExample.BiconnectedGroups.Example :=
    inferInstance
-- branch-fan
noncomputable example : TopologicalSpace TopologyByExample.BranchFan.Space := inferInstance
-- branch-fan: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace TopologyByExample.BranchFan.Space :=
    inferInstance
-- branch-fan: countable = true
example : Countable TopologyByExample.BranchFan.Space :=
    inferInstance
-- branch-fan: k-lindelof = false
example : ¬(TopologyByExample.CoverGames.CountableSubcover .compact TopologyByExample.BranchFan.Space) :=
    TopologyByExample.BranchFan.not_kLindelof
-- branch-fan: t1 = true
example : T1Space TopologyByExample.BranchFan.Space :=
    inferInstance
-- Condition nonempty of branch-fan
example : Nonempty TopologyByExample.BranchFan.Space :=
    inferInstance
-- Condition nontrivial of branch-fan
example : Nontrivial TopologyByExample.BranchFan.Space :=
    inferInstance
-- branch-space
noncomputable example : TopologicalSpace TopologyByExample.BranchSpace := inferInstance
-- branch-space: hereditarily-lindelof = false
example : ¬(HereditarilyLindelofSpace TopologyByExample.BranchSpace) :=
    TopologyByExample.BranchSpace.not_hereditarilyLindelofSpace
-- branch-space: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.BranchSpace :=
    inferInstance
-- branch-space: lindelof = false
example : ¬(LindelofSpace TopologyByExample.BranchSpace) :=
    TopologyByExample.BranchSpace.not_lindelofSpace
-- branch-space: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BranchSpace) :=
    TopologyByExample.BranchSpace.not_metacompactSpace
-- branch-space: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.BranchSpace :=
    inferInstance
-- branch-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.BranchSpace :=
    inferInstance
-- branch-space: t0 = true
example : T0Space TopologyByExample.BranchSpace :=
    inferInstance
-- branch-space: t1 = false
example : ¬(T1Space TopologyByExample.BranchSpace) :=
    TopologyByExample.BranchSpace.not_t1Space
-- bridge-tree-deleted-plank-balogh
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh := inferInstance
-- bridge-tree-deleted-plank-balogh: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.biconnectedSpace
-- bridge-tree-deleted-plank-balogh: cardinality-c = true
example : Cardinal.mk TopologyByExample.BridgeProfiles.DeletedPlankBalogh = Cardinal.continuum :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.treeCard
-- bridge-tree-deleted-plank-balogh: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BridgeProfiles.DeletedPlankBalogh, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-deleted-plank-balogh: completely-regular = true
example : CompletelyRegularSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.completelyRegularSpace
-- bridge-tree-deleted-plank-balogh: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.DeletedPlankBalogh), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-deleted-plank-balogh: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.not_tightness
-- bridge-tree-deleted-plank-balogh: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.not_countablyMetacompactSpace
-- bridge-tree-deleted-plank-balogh: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.DeletedPlankBalogh :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-deleted-plank-balogh: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.DeletedPlankBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.not_hasDispersionPoint
-- bridge-tree-deleted-plank-balogh: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.DeletedPlankBalogh :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-deleted-plank-balogh: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.DeletedPlankBalogh :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-deleted-plank-balogh: normal = false
example : ¬(NormalSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.not_normalSpace
-- bridge-tree-deleted-plank-balogh: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.not_pseudocompactSpace
-- bridge-tree-deleted-plank-balogh: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-deleted-plank-balogh: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.DeletedPlankBalogh)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-deleted-plank-balogh: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.DeletedPlankBalogh) :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.not_sequentiallyDiscreteSpace
-- bridge-tree-deleted-plank-balogh: t2 = true
example : T2Space TopologyByExample.BridgeProfiles.DeletedPlankBalogh :=
    TopologyByExample.BridgeProfiles.DeletedPlankBalogh.t2Space
-- Condition nonempty of bridge-tree-deleted-plank-balogh
example : Nonempty TopologyByExample.BridgeProfiles.DeletedPlankBalogh :=
    inferInstance
-- Condition nontrivial of bridge-tree-deleted-plank-balogh
example : Nontrivial TopologyByExample.BridgeProfiles.DeletedPlankBalogh :=
    inferInstance
-- bucket-handle
noncomputable example : TopologicalSpace TopologyByExample.BucketHandle.Space := inferInstance
-- bucket-handle: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.BucketHandle.Space) :=
    TopologyByExample.BucketHandle.not_biconnected
-- bucket-handle: compact = true
example : CompactSpace TopologyByExample.BucketHandle.Space :=
    inferInstance
-- bucket-handle: connected = true
example : PreconnectedSpace TopologyByExample.BucketHandle.Space :=
    inferInstance
-- bucket-handle: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace TopologyByExample.BucketHandle.Space :=
    TopologyByExample.PolishSpaces.bucketHandle_dimAtMostOne
-- bucket-handle: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BucketHandle.Space) :=
    TopologyByExample.PolishSpaces.bucketHandle_not_embeddableInRealLine
-- bucket-handle: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.BucketHandle.Space :=
    TopologyByExample.BucketHandle.fixedPointProperty
-- bucket-handle: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BucketHandle.Space) :=
    TopologyByExample.PolishSpaces.bucketHandle_not_hasCountableDispersionSet
-- bucket-handle: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BucketHandle.Space) :=
    TopologyByExample.PolishSpaces.bucketHandle_not_homogeneous
-- bucket-handle: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.BucketHandle.Space) :=
    TopologyByExample.BucketHandle.not_locallyConnectedSpace
-- bucket-handle: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.BucketHandle.Space :=
    inferInstance
-- bucket-handle: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BucketHandle.Space) :=
    TopologyByExample.BucketHandle.not_pathPreconnectedSpace
-- bucket-handle: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.BucketHandle.Space) :=
    TopologyByExample.PolishSpaces.bucketHandle_not_rigid
-- bucket-handle: second-countable = true
example : SecondCountableTopology TopologyByExample.BucketHandle.Space :=
    inferInstance
-- bucket-handle: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BucketHandle.Space) :=
    TopologyByExample.BucketHandle.not_totallyPathDisconnectedSpace
-- Result bucket-handle/indecomposable: Indecomposability
noncomputable example := @TopologyByExample.BucketHandle.indecomposable
assert_standard_axioms TopologyByExample.BucketHandle.indecomposable
-- Result bucket-handle/proper-subcontinua: Proper subcontinua are arcs
noncomputable example := @TopologyByExample.BucketHandle.proper_subcontinuum_is_arc
assert_standard_axioms TopologyByExample.BucketHandle.proper_subcontinuum_is_arc
-- Condition nonempty of bucket-handle
example : Nonempty TopologyByExample.BucketHandle.Space :=
    inferInstance
-- Condition nontrivial of bucket-handle
example : Nontrivial TopologyByExample.BucketHandle.Space :=
    inferInstance
-- circle-half-plane-cluster-sequence-with-segment-point
noncomputable example : TopologicalSpace TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space := inferInstance
-- circle-half-plane-cluster-sequence-with-segment-point: embedded-arc-connected = true
example : TopologyByExample.ArcConnectedSpace TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space :=
    TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space.embeddedArcConnected
-- circle-half-plane-cluster-sequence-with-segment-point: gdelta-points = false
example : ¬(∀ x : TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space, IsGδ ({x} : Set TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space)) :=
    TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space.not_gdelta_points
-- circle-half-plane-cluster-sequence-with-segment-point: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space) :=
    TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space.not_homogeneousSpace
-- circle-half-plane-cluster-sequence-with-segment-point: k2-hausdorff = false
example : ¬(TopologyByExample.CompactTests.KTwoHausdorff TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space) :=
    TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space.not_kTwoHausdorff
-- circle-half-plane-cluster-sequence-with-segment-point: locally-hausdorff = false
example : ¬(TopologyByExample.LocallyHausdorffSpace TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space) :=
    TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space.not_locallyHausdorffSpace
-- circle-half-plane-cluster-sequence-with-segment-point: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space :=
    TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space.semiregularSpace
-- circle-half-plane-cluster-sequence-with-segment-point: sober = false
example : ¬(TopologyByExample.SoberSpace TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space) :=
    TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space.not_soberSpace
-- circle-half-plane-cluster-sequence-with-segment-point: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space) :=
    TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space.not_trivialFirstHomologySpace
-- circle-half-plane-cluster-sequence-with-segment-point: weak-hausdorff = false
example : ¬(TopologyByExample.WeakHausdorffSpace TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space) :=
    TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space.not_weakHausdorffSpace
-- Condition nonempty of circle-half-plane-cluster-sequence-with-segment-point
example : Nonempty TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space :=
    inferInstance
-- circle-line-half-plane-cluster-sequence
noncomputable example : TopologicalSpace TopologyByExample.CircleLineHalfPlaneCluster.Space := inferInstance
-- circle-line-half-plane-cluster-sequence: embedded-arc-connected = true
example : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleLineHalfPlaneCluster.Space :=
    TopologyByExample.CircleLineHalfPlaneCluster.Space.embeddedArcConnected
-- circle-line-half-plane-cluster-sequence: finitely-generated-homology = false
example : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.CircleLineHalfPlaneCluster.Space) :=
    TopologyByExample.CircleLineHalfPlaneCluster.Space.not_finitelyGeneratedHomologySpace
-- circle-line-half-plane-cluster-sequence: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CircleLineHalfPlaneCluster.Space) :=
    TopologyByExample.CircleLineHalfPlaneCluster.Space.not_homogeneousSpace
-- circle-line-half-plane-cluster-sequence: k2-hausdorff = false
example : ¬(TopologyByExample.CompactTests.KTwoHausdorff TopologyByExample.CircleLineHalfPlaneCluster.Space) :=
    TopologyByExample.CircleLineHalfPlaneCluster.Space.not_kTwoHausdorff
-- circle-line-half-plane-cluster-sequence: locally-hausdorff = false
example : ¬(TopologyByExample.LocallyHausdorffSpace TopologyByExample.CircleLineHalfPlaneCluster.Space) :=
    TopologyByExample.CircleLineHalfPlaneCluster.Space.not_locallyHausdorffSpace
-- circle-line-half-plane-cluster-sequence: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.CircleLineHalfPlaneCluster.Space :=
    TopologyByExample.CircleLineHalfPlaneCluster.Space.semiregularSpace
-- circle-line-half-plane-cluster-sequence: sober = false
example : ¬(TopologyByExample.SoberSpace TopologyByExample.CircleLineHalfPlaneCluster.Space) :=
    TopologyByExample.CircleLineHalfPlaneCluster.Space.not_soberSpace
-- circle-line-half-plane-cluster-sequence: weak-hausdorff = false
example : ¬(TopologyByExample.WeakHausdorffSpace TopologyByExample.CircleLineHalfPlaneCluster.Space) :=
    TopologyByExample.CircleLineHalfPlaneCluster.Space.not_weakHausdorffSpace
-- Condition nonempty of circle-line-half-plane-cluster-sequence
example : Nonempty TopologyByExample.CircleLineHalfPlaneCluster.Space :=
    inferInstance
-- circle-sphere-cylinder
noncomputable example : TopologicalSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval) := inferInstance
-- circle-sphere-cylinder: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace ((Circle × TopologyByExample.EuclSphere 2) × unitInterval)) :=
    TopologyByExample.Cylinders.sphereCircle
-- closed-extension-rigid-tree-layer
noncomputable example : TopologicalSpace (TopologyByExample.ClosedExtension TopologyByExample.RigidTreeLayer.X) := inferInstance
-- Condition nonempty of closed-extension-rigid-tree-layer
example : Nonempty (TopologyByExample.ClosedExtension TopologyByExample.RigidTreeLayer.X) :=
    inferInstance
-- compact-suslin-interval
noncomputable example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) := inferInstance
-- compact-suslin-interval: compact = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- compact-suslin-interval: connected = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PreconnectedSpace (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- compact-suslin-interval: has-countable-dispersion-set = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.compactSuslinInterval_not_hasCountableDispersionSet required_pos_binary_2d_souslin_2d_tree
-- compact-suslin-interval: linearly-orderable = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree), @OrderTopology (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) _ o.toPreorder :=
    by exact TopologyByExample.CompactHausdorff.compactSuslinInterval_linearlyOrderable required_pos_binary_2d_souslin_2d_tree
-- compact-suslin-interval: locally-connected = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : LocallyConnectedSpace (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- compact-suslin-interval: perfectly-normal = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- compact-suslin-interval: separable = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree)) :=
    by exact TopologyByExample.SuslinProductCone.interval_not_separable required_pos_binary_2d_souslin_2d_tree
-- compact-suslin-interval: t2 = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- compact-suslin-interval: totally-path-disconnected = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- Condition nonempty of compact-suslin-interval
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- Condition nontrivial of compact-suslin-interval
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nontrivial (TopologyByExample.SuslinProductCone.Interval required_pos_binary_2d_souslin_2d_tree) :=
    inferInstance
-- connected-babel-cube-indiscrete
noncomputable example : TopologicalSpace (TopologyByExample.ConnectedBabelCube × (ℕ → WithTopology Bool ⊤)) := inferInstance
-- connected-babel-cube-indiscrete: coherent = true
example : TopologyByExample.CoherentSpace (TopologyByExample.ConnectedBabelCube × (ℕ → WithTopology Bool ⊤)) :=
    TopologyByExample.FullConnectedBabelCube.coherentSpace_prod
-- Result connected-babel-cube-indiscrete/all-connected-finite-spaces: The product of all connected finite spaces
noncomputable example := @TopologyByExample.FullConnectedBabelCube.nonempty_homeomorph_prod
assert_standard_axioms TopologyByExample.FullConnectedBabelCube.nonempty_homeomorph_prod
-- countable-bouquet-of-circles
noncomputable example : TopologicalSpace TopologyByExample.CountableBouquet := inferInstance
-- countable-bouquet-of-circles: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_abelianFundamentalGroupSpace
-- countable-bouquet-of-circles: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.CountableBouquet) :=
    TopologyByExample.Alpha.bouquet
-- countable-bouquet-of-circles: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.asphericalSpace
-- countable-bouquet-of-circles: baire = true
example : BaireSpace TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: cardinality-c = true
example : Cardinal.mk TopologyByExample.CountableBouquet = Cardinal.continuum :=
    TopologyByExample.ResidualContinuumCardinalities.countableBouquet
-- countable-bouquet-of-circles: compact-open-homeo-group = true
example : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.compactOpenHomeoGroup
-- countable-bouquet-of-circles: countable-k-network = true
example : TopologyByExample.CountableKNetwork TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.countableKNetwork
-- countable-bouquet-of-circles: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight TopologyByExample.CountableBouquet :=
    TopologyByExample.CountablePiWeight.bouquet
-- countable-bouquet-of-circles: cut-point-space = false
example : ¬(TopologyByExample.CutPointSpace TopologyByExample.CountableBouquet) :=
    TopologyByExample.CutMore.bouquetEnd
-- countable-bouquet-of-circles: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.cwComplexSpace
-- countable-bouquet-of-circles: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.dimAtMostOneSpace
-- countable-bouquet-of-circles: euler-characteristic-zero = false
example : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_eulerCharacteristicZeroSpace
-- countable-bouquet-of-circles: finitely-generated-fundamental-group = false
example : ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_finitelyGeneratedFundamentalGroupSpace
-- countable-bouquet-of-circles: finitely-generated-homology = false
example : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_finitelyGeneratedHomologySpace
-- countable-bouquet-of-circles: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.finitelyManyOrbitsSpace
-- countable-bouquet-of-circles: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_firstCountableTopology
-- countable-bouquet-of-circles: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_fixedPointProperty
-- countable-bouquet-of-circles: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CWComplexes.countableBouquet_frechet
-- countable-bouquet-of-circles: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.CountableBouquet :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.countableBouquet_hasCountableDispersionSet
-- countable-bouquet-of-circles: has-cut-point = true
example : TopologyByExample.HasCutPoint TopologyByExample.CountableBouquet :=
    TopologyByExample.CutMore.bouquet
-- countable-bouquet-of-circles: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.homeomorphismFixedPointProperty
-- countable-bouquet-of-circles: k-omega-1-space = true
example : TopologyByExample.CompactTests.KOmega false TopologyByExample.CountableBouquet :=
    TopologyByExample.CompactTests.bouquet
-- countable-bouquet-of-circles: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.locallyInjectivelyPathConnectedSpace
-- countable-bouquet-of-circles: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_locallyCompactSpace
-- countable-bouquet-of-circles: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: perfectly-normal = true
example : PerfectlyNormalSpace TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: rationally-acyclic = false
example : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_rationallyAcyclicSpace
-- countable-bouquet-of-circles: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: strongly-choquet = true
example : TopologyByExample.StronglyChoquetSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.StronglyChoquetSpace.bouquet
-- countable-bouquet-of-circles: t1 = true
example : T1Space TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-bouquet-of-circles: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.torsionFreeFundamentalGroupSpace
-- countable-bouquet-of-circles: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CountableBouquet :=
    TopologyByExample.CountableBouquet.torsionFreeHomologySpace
-- countable-bouquet-of-circles: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CountableBouquet) :=
    TopologyByExample.CountableBouquet.not_trivialFirstHomologySpace
-- Result countable-bouquet-of-circles/not-earring: Not homeomorphic to the Hawaiian earring
noncomputable example := @TopologyByExample.CountableBouquet.not_nonempty_homeomorph_hawaiianEarring
assert_standard_axioms TopologyByExample.CountableBouquet.not_nonempty_homeomorph_hawaiianEarring
-- Condition nonempty of countable-bouquet-of-circles
example : Nonempty TopologyByExample.CountableBouquet :=
    inferInstance
-- countable-power-opc-sequential-fan
noncomputable example : TopologicalSpace (ℕ → OnePoint TopologyByExample.SequentialFan) := inferInstance
-- countable-power-opc-sequential-fan: kc-space = false
example : ¬(TopologyByExample.KCSpace (ℕ → OnePoint TopologyByExample.SequentialFan)) :=
    TopologyByExample.CorePowerTransfers.not_kcSpace_pi_nat_opcSequentialFan
-- countable-power-opc-sequential-fan: first-countable = false
example : ¬(FirstCountableTopology (ℕ → OnePoint TopologyByExample.SequentialFan)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.Fan.character_power_opc))
-- countable-power-opc-sequential-fan: countable-network = true
example : TopologyByExample.CountableNetwork (ℕ → OnePoint TopologyByExample.SequentialFan) :=
    TopologyByExample.Cardinals.networkWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.Fan.networkWeight_power_opc (TopologyByExample.Cardinals.aleph0_le_networkWeight _))
-- countable-power-opc-sequential-fan: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight (ℕ → OnePoint TopologyByExample.SequentialFan) :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.Fan.piWeight_power_opc (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- countable-power-opc-sequential-fan: gdelta-points = true
example : ∀ x : (ℕ → OnePoint TopologyByExample.SequentialFan), IsGδ ({x} : Set (ℕ → OnePoint TopologyByExample.SequentialFan)) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.Fan.pseudocharacter_power_opc (TopologyByExample.Cardinals.aleph0_le_pseudocharacter _))
-- countable-power-opc-sequential-fan: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum (ℕ → OnePoint TopologyByExample.SequentialFan) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.Fan.weight_power_opc.trans (TopologyByExample.CardinalCharacteristics.dominatingNumber_le_continuum))
-- Condition nonempty of countable-power-opc-sequential-fan
example : Nonempty (ℕ → OnePoint TopologyByExample.SequentialFan) :=
    inferInstance
-- countable-scott-lattice
noncomputable example : TopologicalSpace TopologyByExample.CountableScottLattice.Space := inferInstance
-- countable-scott-lattice: baire = true
example : BaireSpace TopologyByExample.CountableScottLattice.Space :=
    TopologyByExample.ScottCompleteLattice.baireSpace
-- countable-scott-lattice: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.CountableScottLattice.Space :=
    TopologyByExample.ScottCompleteLattice.coherentSpace
-- countable-scott-lattice: compact = true
example : CompactSpace TopologyByExample.CountableScottLattice.Space :=
    TopologyByExample.ScottCompleteLattice.compactSpace
-- countable-scott-lattice: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.CountableScottLattice.Space) :=
    TopologyByExample.TailCleanup2MainClosures.countableScottLattice_not_completelyNormalSpace
-- countable-scott-lattice: countable = true
example : Countable TopologyByExample.CountableScottLattice.Space :=
    inferInstance
-- countable-scott-lattice: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.CountableScottLattice.Space :=
    TopologyByExample.CountableScottLattice.hasIsolatedPoint
-- countable-scott-lattice: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.CountableScottLattice.Space :=
    TopologyByExample.ScottCompleteLattice.preirreducibleSpace
-- countable-scott-lattice: scott = true
example : TopologyByExample.ScottTopologySpace TopologyByExample.CountableScottLattice.Space :=
    TopologyByExample.ScottCompleteLattice.scottTopologySpace
-- countable-scott-lattice: sober = false
example : ¬(TopologyByExample.SoberSpace TopologyByExample.CountableScottLattice.Space) :=
    TopologyByExample.CountableScottLattice.not_soberSpace
-- countable-scott-lattice: t0 = true
example : T0Space TopologyByExample.CountableScottLattice.Space :=
    inferInstance
-- countable-scott-lattice: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.CountableScottLattice.Space :=
    TopologyByExample.CountableScottLattice.ultraconnectedSpace
-- countable-scott-lattice: well-filtered = true
example : TopologyByExample.WellFilteredSpace TopologyByExample.CountableScottLattice.Space :=
    TopologyByExample.ScottCompleteLattice.wellFilteredSpace
-- Condition nonempty of countable-scott-lattice
example : Nonempty TopologyByExample.CountableScottLattice.Space :=
    inferInstance
-- dispersion-tail-solomon-scattered
noncomputable example : TopologicalSpace TopologyByExample.DispersionTailSolomonScattered := inferInstance
-- dispersion-tail-solomon-scattered: cardinality-c = true
example : Cardinal.mk TopologyByExample.DispersionTailSolomonScattered = Cardinal.continuum :=
    TopologyByExample.DispersionCardinality.solomon_card
-- dispersion-tail-solomon-scattered: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.DispersionTailSolomonScattered) :=
    TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_coherentSpace
-- dispersion-tail-solomon-scattered: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.DispersionTailSolomonScattered), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_ccc
-- dispersion-tail-solomon-scattered: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DispersionTailSolomonScattered) :=
    TopologyByExample.DispersionTailSolomonScattered.not_countablyMetacompactSpace
-- dispersion-tail-solomon-scattered: first-countable = true
example : FirstCountableTopology TopologyByExample.DispersionTailSolomonScattered :=
    TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.firstCountableTopology
-- dispersion-tail-solomon-scattered: has-closed-point = true
example : TopologyByExample.HasClosedPoint TopologyByExample.DispersionTailSolomonScattered :=
    TopologyByExample.DispersionTailSolomonScattered.hasClosedPoint
-- dispersion-tail-solomon-scattered: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionTailSolomonScattered :=
    TopologyByExample.DispersionTailSolomonScattered.hasDispersionPoint
-- dispersion-tail-solomon-scattered: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.DispersionTailSolomonScattered, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_limitPointCompact
-- dispersion-tail-solomon-scattered: lindelof = false
example : ¬(LindelofSpace TopologyByExample.DispersionTailSolomonScattered) :=
    TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_lindelofSpace
-- dispersion-tail-solomon-scattered: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionTailSolomonScattered) :=
    TopologyByExample.DispersionTailSolomonScattered.not_pathPreconnectedSpace
-- dispersion-tail-solomon-scattered: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.DispersionTailSolomonScattered :=
    TopologyByExample.DispersionTailSolomonScattered.scatteredSpace
-- dispersion-tail-solomon-scattered: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DispersionTailSolomonScattered) :=
    TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_semiregularSpace
-- dispersion-tail-solomon-scattered: sigma-locally-finite-base = false
example : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.DispersionTailSolomonScattered) :=
    TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_sigmaLocallyFiniteBase
-- dispersion-tail-solomon-scattered: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionTailSolomonScattered :=
    TopologyByExample.DispersionTailSolomonScattered.stronglyConnectedSpace
-- dispersion-tail-solomon-scattered: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.DispersionTailSolomonScattered) :=
    TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_weaklyLocallyCompactSpace
-- Condition nonempty of dispersion-tail-solomon-scattered
example : Nonempty TopologyByExample.DispersionTailSolomonScattered :=
    inferInstance
-- Condition nontrivial of dispersion-tail-solomon-scattered
example : Nontrivial TopologyByExample.DispersionTailSolomonScattered :=
    inferInstance
-- dyadic-l2-group
noncomputable example : TopologicalSpace TopologyByExample.DyadicL2Group := inferInstance
-- dyadic-l2-group: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicL2Group :=
    TopologyByExample.DyadicL2Group.admitsTopologicalGroupStructure
-- dyadic-l2-group: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DyadicL2Group :=
    inferInstance
-- dyadic-l2-group: countable-dense-homogeneous = true
example : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicL2Group :=
    TopologyByExample.DyadicL2Group.countableDenseHomogeneous
-- dyadic-l2-group: linearly-orderable = false
example : ¬(∃ o : LinearOrder TopologyByExample.DyadicL2Group, @OrderTopology TopologyByExample.DyadicL2Group _ o.toPreorder) :=
    TopologyByExample.DyadicL2Group.not_linearlyOrderable
-- dyadic-l2-group: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.DyadicL2Group :=
    inferInstance
-- dyadic-l2-group: strongly-locally-homogeneous = false
example : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicL2Group) :=
    TopologyByExample.DyadicL2Group.not_stronglyLocallyHomogeneous
-- dyadic-l2-group: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.DyadicL2Group :=
    inferInstance
-- dyadic-l2-group: zero-dimensional = false
example : ¬(ZeroDimensionalSpace TopologyByExample.DyadicL2Group) :=
    TopologyByExample.DyadicL2Group.not_zeroDimensional
-- ellentuck-topology
noncomputable example : TopologicalSpace TopologyByExample.Ellentuck := inferInstance
-- ellentuck-topology: baire = true
example : BaireSpace TopologyByExample.Ellentuck :=
    TopologyByExample.Ellentuck.instBaireSpace
-- ellentuck-topology: cardinality-c = true
example : Cardinal.mk TopologyByExample.Ellentuck = Cardinal.continuum :=
    TopologyByExample.Ellentuck.cardinality_continuum
-- ellentuck-topology: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.Ellentuck), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Ellentuck.not_countableChainCondition
-- ellentuck-topology: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.Ellentuck, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.Ellentuck.not_countableExtent
-- ellentuck-topology: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_countablyMetacompactSpace
-- ellentuck-topology: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_countablyParacompactSpace
-- ellentuck-topology: first-countable = true
example : FirstCountableTopology TopologyByExample.Ellentuck :=
    inferInstance
-- ellentuck-topology: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_hasIsolatedPoint
-- ellentuck-topology: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_metacompactSpace
-- ellentuck-topology: normal = false
example : ¬(NormalSpace TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_normalSpace
-- ellentuck-topology: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_pseudocompactSpace
-- ellentuck-topology: separable-compression = true
example : TopologyByExample.SeparableCompression TopologyByExample.Ellentuck :=
    TopologyByExample.SeparableCompression.ellentuck
-- ellentuck-topology: t1 = true
example : T1Space TopologyByExample.Ellentuck :=
    inferInstance
-- ellentuck-topology: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.Ellentuck) :=
    TopologyByExample.Ellentuck.not_weaklyLocallyCompactSpace
-- ellentuck-topology: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.Ellentuck :=
    inferInstance
-- Result ellentuck-topology/van-douwen-omega: Countable metacompactness and van Douwen's space
noncomputable example := @TopologyByExample.VanDouwenOmega.countablyMetacompactSpace_iff
assert_standard_axioms TopologyByExample.VanDouwenOmega.countablyMetacompactSpace_iff
-- Result ellentuck-topology/van-douwen-omega-not-countably-metacompact: Van Douwen's space is not countably metacompact
noncomputable example := @TopologyByExample.VanDouwenOmega.not_countablyMetacompactSpace
assert_standard_axioms TopologyByExample.VanDouwenOmega.not_countablyMetacompactSpace
-- Condition nonempty of ellentuck-topology
example : Nonempty TopologyByExample.Ellentuck :=
    inferInstance
-- evaluation-power
noncomputable example : TopologicalSpace TopologyByExample.EvaluationGlue.Ambient := inferInstance
-- evaluation-power: compact = true
example : CompactSpace TopologyByExample.EvaluationGlue.Ambient :=
    inferInstance
-- evaluation-power: weak-hausdorff = true
example : TopologyByExample.WeakHausdorffSpace TopologyByExample.EvaluationGlue.Ambient :=
    TopologyByExample.EvaluationGlue.ambient_weak
-- Condition nonempty of evaluation-power
example : Nonempty TopologyByExample.EvaluationGlue.Ambient :=
    inferInstance
-- Condition nontrivial of evaluation-power
example : Nontrivial TopologyByExample.EvaluationGlue.Ambient :=
    inferInstance
-- fedorchuk-compactum
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.Fedorchuk.Space required_pos_diamond) := inferInstance
-- fedorchuk-compactum: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.Fedorchuk.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.Fedorchuk.not_cardinalityAtMostContinuum
-- fedorchuk-compactum: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Fedorchuk.Space required_pos_diamond) :=
    TopologyByExample.Fedorchuk.compactSpace
-- fedorchuk-compactum: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Fedorchuk.Space required_pos_diamond) :=
    TopologyByExample.Fedorchuk.completelyNormalSpace
-- fedorchuk-compactum: connected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.Fedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.Fedorchuk.not_preconnectedSpace
-- fedorchuk-compactum: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.Fedorchuk.Space required_pos_diamond)) :=
    TopologyByExample.Fedorchuk.not_hasNontrivialConvergentSequence
-- fedorchuk-compactum: hereditarily-separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Fedorchuk.Space required_pos_diamond) :=
    TopologyByExample.Fedorchuk.hereditarilySeparableSpace
-- fedorchuk-compactum: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Fedorchuk.Space required_pos_diamond) :=
    TopologyByExample.Fedorchuk.t2Space
-- fedorchuk-compactum: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Fedorchuk.Space required_pos_diamond) :=
    TopologyByExample.Fedorchuk.weightAtMostContinuum
-- fedorchuk-compactum: zero-dimensional = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.Fedorchuk.Space required_pos_diamond) :=
    TopologyByExample.Fedorchuk.zeroDimensionalSpace
-- Condition nonempty of fedorchuk-compactum
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.Fedorchuk.Space required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of fedorchuk-compactum
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.Fedorchuk.Space required_pos_diamond) :=
    inferInstance
-- forward-grid
noncomputable example : TopologicalSpace TopologyByExample.ForwardGrid.Forward := inferInstance
-- forward-grid: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ForwardGrid.Forward) :=
    TopologyByExample.ForwardGrid.not_compactOpen
-- forward-grid: countable-endomorphisms = true
example : TopologyByExample.CountableEndomorphisms TopologyByExample.ForwardGrid.Forward :=
    TopologyByExample.ForwardGrid.countableMaps
-- forward-grid: t2 = true
example : T2Space TopologyByExample.ForwardGrid.Forward :=
    inferInstance
-- Result forward-grid/original: Continuous self-maps of the two grids
noncomputable example := @TopologyByExample.ForwardGrid.original
assert_standard_axioms TopologyByExample.ForwardGrid.original
-- Result forward-grid/translations: Compact-open convergence of factorial translations
noncomputable example := @TopologyByExample.ForwardGrid.forward_limit
assert_standard_axioms TopologyByExample.ForwardGrid.forward_limit
-- Condition nonempty of forward-grid
example : Nonempty TopologyByExample.ForwardGrid.Forward :=
    inferInstance
-- Condition nontrivial of forward-grid
example : Nontrivial TopologyByExample.ForwardGrid.Forward :=
    inferInstance
-- fourteen-set-complement
noncomputable example : TopologicalSpace TopologyByExample.ClosureComplementSubsets.ComplementSpace := inferInstance
-- fourteen-set-complement: cardinality-c = true
example : Cardinal.mk TopologyByExample.ClosureComplementSubsets.ComplementSpace = Cardinal.continuum :=
    TopologyByExample.ClosureComplementSubsets.cardinality_complement
-- fourteen-set-complement: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ClosureComplementSubsets.ComplementSpace) :=
    TopologyByExample.HomeoGroups.complement_not_compactOpenHomeoGroup
-- fourteen-set-complement: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosureComplementSubsets.ComplementSpace :=
    TopologyByExample.ClosureComplementSubsets.completelyMetrizable_complement
-- fourteen-set-complement: connected = false
example : ¬(PreconnectedSpace TopologyByExample.ClosureComplementSubsets.ComplementSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_preconnected_complement
-- fourteen-set-complement: embeddable-in-real-line = true
example : TopologyByExample.EmbeddableInRealLine TopologyByExample.ClosureComplementSubsets.ComplementSpace :=
    TopologyByExample.ClosureComplementSubsets.complement_embeddable
-- fourteen-set-complement: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.ClosureComplementSubsets.ComplementSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_locallyConnected_complement
-- fourteen-set-complement: second-countable = true
example : SecondCountableTopology TopologyByExample.ClosureComplementSubsets.ComplementSpace :=
    TopologyByExample.ClosureComplementSubsets.secondCountable_complement
-- fourteen-set-complement: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.ClosureComplementSubsets.ComplementSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_sigmaCompact_complement
-- fourteen-set-complement: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosureComplementSubsets.ComplementSpace) :=
    TopologyByExample.ClosureComplementSubsets.not_totallyPathDisconnected_complement
-- Condition nonempty of fourteen-set-complement
example : Nonempty TopologyByExample.ClosureComplementSubsets.ComplementSpace :=
    TopologyByExample.ClosureComplementSubsets.nonempty_complement
-- fraga-rodrigues-wallace-semigroup
noncomputable example : TopologicalSpace TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup := inferInstance
-- fraga-rodrigues-wallace-semigroup: cardinality-c = true
example : Cardinal.mk TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup = Cardinal.continuum :=
    TopologyByExample.Spaces.FragaRodriguesWallace.wallace_card_eq_continuum
-- fraga-rodrigues-wallace-semigroup: completely-regular = true
example : CompletelyRegularSpace TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup :=
    TopologyByExample.Spaces.FragaRodriguesWallace.wallace_completelyRegularSpace
-- fraga-rodrigues-wallace-semigroup: countably-compact = true
example : CountablyCompactSpace TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup :=
    TopologyByExample.Spaces.FragaRodriguesWallace.wallace_countablyCompactSpace
-- fraga-rodrigues-wallace-semigroup: has-nontrivial-convergent-sequence = false
example : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup) :=
    TopologyByExample.Spaces.FragaRodriguesWallace.wallace_not_hasNontrivialConvergentSequence
-- fraga-rodrigues-wallace-semigroup: t2 = true
example : T2Space TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup :=
    TopologyByExample.Spaces.FragaRodriguesWallace.wallace_t2Space
-- Result fraga-rodrigues-wallace-semigroup/wallace-semigroup: Commutative Tychonoff Wallace semigroup
noncomputable example := @TopologyByExample.Spaces.FragaRodriguesWallace.wallace_isWallaceSemigroup
assert_standard_axioms TopologyByExample.Spaces.FragaRodriguesWallace.wallace_isWallaceSemigroup
-- Condition nonempty of fraga-rodrigues-wallace-semigroup
example : Nonempty TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup :=
    inferInstance
-- Condition nontrivial of fraga-rodrigues-wallace-semigroup
example : Nontrivial TopologyByExample.Spaces.FragaRodriguesWallace.FragaRodriguesWallaceSemigroup :=
    inferInstance
-- hilbert-cube
noncomputable example : TopologicalSpace (ℕ → unitInterval) := inferInstance
-- hilbert-cube: bihomogeneous = true
example : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) :=
    TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
-- hilbert-cube: contractible = true
example : ContractibleSpace (ℕ → unitInterval) :=
    TopologyByExample.PolishSpaces.hilbertCube_contractible
-- hilbert-cube: countable-dense-homogeneous = true
example : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) :=
    TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
-- hilbert-cube: embeddable-in-euclidean-space = false
example : ¬(TopologyByExample.EuclideanEmbeddable (ℕ → unitInterval)) :=
    TopologyByExample.EuclideanEmbeddable.noCube
-- hilbert-cube: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) :=
    TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
-- hilbert-cube: fixed-point-property = true
example : TopologyByExample.FixedPointProperty (ℕ → unitInterval) :=
    TopologyByExample.PolishSpaces.fixedPointProperty_hilbertCube
-- hilbert-cube: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) :=
    TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
-- hilbert-cube: linearly-orderable = false
example : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) :=
    TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
-- hilbert-cube: locally-orderable = false
example : ¬(TopologyByExample.LocallyOrderableSpace (ℕ → unitInterval)) :=
    TopologyByExample.LocalOrder.hilbertCube
-- hilbert-cube: rigid = false
example : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) :=
    TopologyByExample.PolishSpaces.hilbertCube_not_rigid
-- hilbert-cube: weakly-infinite-dimensional = false
example : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) :=
    TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
-- Result hilbert-cube/separable-metrizable-embeds: Every separable metrizable space embeds in it
noncomputable example := @TopologyByExample.HilbertCube.exists_isEmbedding
assert_standard_axioms TopologyByExample.HilbertCube.exists_isEmbedding
-- Result hilbert-cube/image-of-cantor-set: A continuous image of the Cantor set
noncomputable example := @TopologyByExample.HilbertCube.exists_continuous_surjective_cantor
assert_standard_axioms TopologyByExample.HilbertCube.exists_continuous_surjective_cantor
-- Condition nonempty of hilbert-cube
example : Nonempty (ℕ → unitInterval) :=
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
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.InfiniteCage :=
    TopologyByExample.InfiniteCage.isCompletelyMetrizableSpace
-- infinite-cage: connected = true
example : PreconnectedSpace TopologyByExample.InfiniteCage :=
    TopologyByExample.InfiniteCage.preconnectedSpace
-- infinite-cage: cut-point-space = false
example : ¬(TopologyByExample.CutPointSpace TopologyByExample.InfiniteCage) :=
    TopologyByExample.CutMore.cageEnd
-- infinite-cage: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.InfiniteCage :=
    TopologyByExample.EuclideanEmbeddable.spatial
-- infinite-cage: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.InfiniteCage) :=
    TopologyByExample.InfiniteCage.not_fixedPointProperty
-- infinite-cage: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.InfiniteCage :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.infiniteCage_hasCountableDispersionSet
-- infinite-cage: has-cut-point = true
example : TopologyByExample.HasCutPoint TopologyByExample.InfiniteCage :=
    TopologyByExample.CutMore.cage
-- infinite-cage: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.InfiniteCage) :=
    TopologyByExample.InfiniteCage.not_locallyConnectedSpace
-- infinite-cage: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.InfiniteCage) :=
    TopologyByExample.InfiniteCage.not_pathPreconnectedSpace
-- infinite-cage: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.InfiniteCage :=
    TopologyByExample.InfiniteCage.sigmaCompactSpace
-- infinite-cage: sigma-connected = false
example : ¬(TopologyByExample.RadialMore.SigmaConnected TopologyByExample.InfiniteCage) :=
    TopologyByExample.RadialMore.cage
-- infinite-cage: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InfiniteCage) :=
    TopologyByExample.InfiniteCage.not_totallyPathDisconnectedSpace
-- infinite-cage: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.InfiniteCage) :=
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
example : Nonempty TopologyByExample.InfiniteCage :=
    inferInstance
-- kannan-rajagopalan-hart
noncomputable example : TopologicalSpace TopologyByExample.Kannan.Space := inferInstance
-- kannan-rajagopalan-hart: connected = true
example : PreconnectedSpace TopologyByExample.Kannan.Space :=
    TopologyByExample.Kannan.connected
-- kannan-rajagopalan-hart: countable-endomorphisms = true
example : TopologyByExample.CountableEndomorphisms TopologyByExample.Kannan.Space :=
    inferInstance
-- kannan-rajagopalan-hart: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.Kannan.Space) :=
    TopologyByExample.Kannan.not_countablePiCharacter
-- kannan-rajagopalan-hart: finite = false
example : ¬(Finite TopologyByExample.Kannan.Space) :=
    TopologyByExample.Kannan.infinite_space
-- kannan-rajagopalan-hart: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Kannan.Space) :=
    TopologyByExample.KannanRamp.label_not_hspace
-- kannan-rajagopalan-hart: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Kannan.Space :=
    TopologyByExample.Kannan.nontrivialSequence
-- kannan-rajagopalan-hart: k-menger = false
example : ¬(TopologyByExample.CoverGames.Wins .compact .fin .sequence TopologyByExample.Kannan.Space) :=
    TopologyByExample.Kannan.not_kMenger
-- kannan-rajagopalan-hart: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.Kannan.Space) :=
    TopologyByExample.Kannan.not_locallyConnected
-- kannan-rajagopalan-hart: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.Kannan.Space :=
    TopologyByExample.Kannan.rigidSpace
-- kannan-rajagopalan-hart: sequential = false
example : ¬(SequentialSpace TopologyByExample.Kannan.Space) :=
    TopologyByExample.Kannan.not_sequential
-- kannan-rajagopalan-hart: t2 = true
example : T2Space TopologyByExample.Kannan.Space :=
    inferInstance
-- kannan-rajagopalan-hart: toronto = false
example : ¬(TopologyByExample.TorontoSpace TopologyByExample.Kannan.Space) :=
    TopologyByExample.Kannan.not_toronto
-- Condition nonempty of kannan-rajagopalan-hart
example : Nonempty TopologyByExample.Kannan.Space :=
    inferInstance
-- Condition nontrivial of kannan-rajagopalan-hart
example : Nontrivial TopologyByExample.Kannan.Space :=
    inferInstance
-- kirch-space
noncomputable example : TopologicalSpace TopologyByExample.KirchSpace := inferInstance
-- kirch-space: connected = true
example : PreconnectedSpace TopologyByExample.KirchSpace :=
    inferInstance
-- kirch-space: countable-endomorphisms = false
example : ¬(TopologyByExample.CountableEndomorphisms TopologyByExample.KirchSpace) :=
    TopologyByExample.MoreEndomorphisms.kirch
-- kirch-space: countable = true
example : Countable TopologyByExample.KirchSpace :=
    inferInstance
-- kirch-space: first-countable = true
example : FirstCountableTopology TopologyByExample.KirchSpace :=
    inferInstance
-- kirch-space: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KirchSpace) :=
    TopologyByExample.ArithProgSpace.not_fixedPointProperty
-- kirch-space: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint TopologyByExample.KirchSpace) :=
    TopologyByExample.CutMore.kirch
-- kirch-space: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) :=
    TopologyByExample.KirchSpace.not_hasIsolatedPoint
-- kirch-space: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.KirchSpace) :=
    TopologyByExample.KirchSpace.not_homogeneous
-- kirch-space: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.KirchSpace :=
    TopologyByExample.KirchSpace.instLocallyConnectedSpace
-- kirch-space: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) :=
    TopologyByExample.KirchSpace.not_semiregularSpace
-- kirch-space: t2 = true
example : T2Space TopologyByExample.KirchSpace :=
    inferInstance
-- kirch-space: urysohn = false
example : ¬(T25Space TopologyByExample.KirchSpace) :=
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
example : Nonempty TopologyByExample.KirchSpace :=
    inferInstance
-- klein-bottle-stick
noncomputable example : TopologicalSpace TopologyByExample.CWKleinBottle.Stick := inferInstance
-- klein-bottle-stick: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle.Stick :=
    TopologyByExample.CWKleinBottle.Stick.asph
-- klein-bottle-stick: compact = true
example : CompactSpace TopologyByExample.CWKleinBottle.Stick :=
    TopologyByExample.CWKleinBottle.Stick.compact
-- klein-bottle-stick: connected = true
example : PreconnectedSpace TopologyByExample.CWKleinBottle.Stick :=
    TopologyByExample.CWKleinBottle.Stick.connected
-- klein-bottle-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.CWKleinBottle.Stick :=
    TopologyByExample.CWKleinBottle.Stick.cw
-- klein-bottle-stick: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle.Stick :=
    TopologyByExample.CWKleinBottle.Stick.eulerZero
-- klein-bottle-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CWKleinBottle.Stick :=
    TopologyByExample.CWKleinBottle.Stick.orbits
-- klein-bottle-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CWKleinBottle.Stick) :=
    TopologyByExample.CWKleinBottle.Stick.fpp
-- klein-bottle-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle.Stick :=
    TopologyByExample.CWKleinBottle.Stick.hfpp
-- klein-bottle-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CWKleinBottle.Stick) :=
    TopologyByExample.CWKleinBottle.Stick.not_homogeneous
-- klein-bottle-stick: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle.Stick) :=
    TopologyByExample.CWKleinBottle.Stick.homology
-- klein-bottle-stick: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle.Stick) :=
    TopologyByExample.CWKleinBottle.Stick.first
-- Condition nonempty of klein-bottle-stick
example : Nonempty TopologyByExample.CWKleinBottle.Stick :=
    inferInstance
-- knaster-stone-cech-naturals-bouquet
noncomputable example : TopologicalSpace TopologyByExample.ListWedge.BetaBouquet := inferInstance
-- knaster-stone-cech-naturals-bouquet: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.ListWedge.BetaBouquet = 2 ^ Cardinal.continuum :=
    TopologyByExample.ListWedge.BetaBouquet.cardinal
-- knaster-stone-cech-naturals-bouquet: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.ListWedge.BetaBouquet ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.ListWedge.BetaBouquet.cardinal.le
-- knaster-stone-cech-naturals-bouquet: completely-regular = true
example : CompletelyRegularSpace TopologyByExample.ListWedge.BetaBouquet :=
    inferInstance
-- knaster-stone-cech-naturals-bouquet: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.ListWedge.BetaBouquet :=
    inferInstance
-- knaster-stone-cech-naturals-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.ListWedge.BetaBouquet :=
    inferInstance
-- knaster-stone-cech-naturals-bouquet: paracompact = true
example : ParacompactSpace TopologyByExample.ListWedge.BetaBouquet :=
    TopologyByExample.ListWedge.BetaBouquet.paracompactSpace
-- knaster-stone-cech-naturals-bouquet: realcompact = true
example : TopologyByExample.RealcompactSpace TopologyByExample.ListWedge.BetaBouquet :=
    TopologyByExample.ListWedge.BetaBouquet.realcompactSpace
-- knaster-stone-cech-naturals-bouquet: t2 = true
example : T2Space TopologyByExample.ListWedge.BetaBouquet :=
    inferInstance
-- Condition nonempty of knaster-stone-cech-naturals-bouquet
example : Nonempty TopologyByExample.ListWedge.BetaBouquet :=
    inferInstance
-- kulesza-space
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace := inferInstance
-- kulesza-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace = Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.kuleszaSpace_cardinality_c
-- kulesza-space: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace) :=
    TopologyByExample.OpenProblems.Solutions.Kulesza.not_compactOpen
-- kulesza-space: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace :=
    TopologyByExample.OpenProblems.Solutions.Kulesza.completelyMetrizable
-- kulesza-space: linearly-orderable = false
example : ¬(∃ o : LinearOrder TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace, @OrderTopology TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace _ o.toPreorder) :=
    TopologyByExample.OpenProblemFrontierSpaces.kuleszaSpace_not_linearlyOrderable
-- kulesza-space: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace :=
    TopologyByExample.OpenProblemFrontierSpaces.kuleszaSpace_metrizable
-- kulesza-space: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace) :=
    TopologyByExample.ScatteredGaps.kulesza
-- kulesza-space: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace) :=
    TopologyByExample.OpenProblemFrontierSpaces.kuleszaSpace_not_weaklyLocallyCompact
-- kulesza-space: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace :=
    TopologyByExample.OpenProblemFrontierSpaces.kuleszaSpace_zeroDimensional
-- Condition nonempty of kulesza-space
example : Nonempty TopologyByExample.OpenProblemFrontierSpaces.KuleszaSpace :=
    by nonempty_of_literal (TopologyByExample.OpenProblemFrontierSpaces.kuleszaSpace_not_weaklyLocallyCompact)
-- marked-balogh
noncomputable example : TopologicalSpace TopologyByExample.MarkedBalogh.Space := inferInstance
-- marked-balogh: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.MarkedBalogh.Space :=
    inferInstance
-- marked-balogh: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.MarkedBalogh.Space) :=
    TopologyByExample.MarkedBalogh.not_countablyMetacompact
-- marked-balogh: gdelta-diagonal = true
example : IsGδ (Set.diagonal TopologyByExample.MarkedBalogh.Space) :=
    TopologyByExample.MarkedBalogh.gdelta
-- marked-balogh: hereditarily-realcompact = true
example : TopologyByExample.HereditarilyRealcompactSpace TopologyByExample.MarkedBalogh.Space :=
    TopologyByExample.MarkedBalogh.hereditaryRealcompact
-- marked-balogh: meta-lindelof = true
example : TopologyByExample.MetaLindelofSpace TopologyByExample.MarkedBalogh.Space :=
    TopologyByExample.MarkedBalogh.metaLindelof
-- marked-balogh: t1 = true
example : T1Space TopologyByExample.MarkedBalogh.Space :=
    inferInstance
-- marked-balogh: van-douwen-d-space = true
example : TopologyByExample.VanDouwenDSpace (TopologyByExample.MarkedBalogh.Space) :=
    TopologyByExample.MarkedBalogh.vanDouwen
-- marked-balogh: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.MarkedBalogh.Space :=
    inferInstance
-- Result marked-balogh/transformation: A diagonal transformation with shifting marks
noncomputable example := @TopologyByExample.MarkedBalogh.exists_data
assert_standard_axioms TopologyByExample.MarkedBalogh.exists_data
-- Result marked-balogh/projection: A continuous countable-to-one map to Cantor space
noncomputable example := @TopologyByExample.MarkedBalogh.projection
assert_standard_axioms TopologyByExample.MarkedBalogh.projection
-- Condition nonempty of marked-balogh
example : Nonempty TopologyByExample.MarkedBalogh.Space :=
    inferInstance
-- Condition nontrivial of marked-balogh
example : Nontrivial TopologyByExample.MarkedBalogh.Space :=
    inferInstance
-- miller-diamond-compact-attachment
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) := inferInstance
-- miller-diamond-compact-attachment: biconnected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondCompact.biconnectedSpace required_pos_diamond
-- miller-diamond-compact-attachment: cardinality-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.millerDiamondCompact_card_eq_c required_pos_diamond
-- miller-diamond-compact-attachment: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondCompact.completelyNormalSpace required_pos_diamond
-- miller-diamond-compact-attachment: countably-metacompact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondCompact.countablyMetacompactSpace required_pos_diamond
-- miller-diamond-compact-attachment: has-countable-dispersion-set = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.millerDiamondCompact_hasCountableDispersionSet required_pos_diamond
-- miller-diamond-compact-attachment: has-dispersion-point = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond)) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondCompact.not_hasDispersionPoint required_pos_diamond
-- miller-diamond-compact-attachment: paracompact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ParacompactSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.CompactParacompactProfiles.millerDiamondCompact_paracompactSpace required_pos_diamond
-- miller-diamond-compact-attachment: perfectly-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PerfectlyNormalSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond)) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondCompact.not_perfectlyNormalSpace required_pos_diamond
-- miller-diamond-compact-attachment: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.millerDiamondCompact_separableSpace required_pos_diamond
-- miller-diamond-compact-attachment: sequential = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.millerDiamondCompact_not_sequentialSpace required_pos_diamond
-- miller-diamond-compact-attachment: sequentially-discrete = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.millerDiamondCompact_not_sequentiallyDiscreteSpace required_pos_diamond
-- miller-diamond-compact-attachment: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondCompact.t2Space required_pos_diamond
-- Condition nonempty of miller-diamond-compact-attachment
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondCompact.nonempty required_pos_diamond
-- Condition nontrivial of miller-diamond-compact-attachment
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerDiamondCompact required_pos_diamond) :=
    TopologyByExample.S2MillerRefinements.MillerDiamondCompact.nontrivial required_pos_diamond
-- modified-telophase
noncomputable example : TopologicalSpace TopologyByExample.ModifiedTelophase := inferInstance
-- modified-telophase: baire = true
example : BaireSpace TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.baireSpace
-- modified-telophase: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_biconnected
-- modified-telophase: closed-retracts = true
example : TopologyByExample.ClosedRetracts TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.closedRetracts
-- modified-telophase: compact = true
example : CompactSpace TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.compactSpace
-- modified-telophase: connected = true
example : PreconnectedSpace TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.preconnectedSpace
-- modified-telophase: cozero-complemented = true
example : TopologyByExample.CozeroComplementedSpace TopologyByExample.ModifiedTelophase :=
    TopologyByExample.CozeroMore.modifiedTelo
-- modified-telophase: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.ModifiedTelophase :=
    TopologyByExample.TailCleanupMainClosures.modifiedTelophase_hasCountableDispersionSet
-- modified-telophase: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.TailCleanup2MainClosures.modifiedTelophase_not_locallyCompactSpace
-- modified-telophase: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_locallyConnectedSpace
-- modified-telophase: locally-orderable = true
example : TopologyByExample.LocallyOrderableSpace TopologyByExample.ModifiedTelophase :=
    TopologyByExample.LocalMore.modified_telo
-- modified-telophase: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_pathPreconnectedSpace
-- modified-telophase: second-countable = true
example : SecondCountableTopology TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.secondCountableTopology
-- modified-telophase: semi-hausdorff = false
example : ¬(TopologyByExample.SemiHausdorffSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_semiHausdorff
-- modified-telophase: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_semiregularSpace
-- modified-telophase: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_stronglyConnectedSpace
-- modified-telophase: t1 = true
example : T1Space TopologyByExample.ModifiedTelophase :=
    TopologyByExample.ModifiedTelophase.t1Space
-- modified-telophase: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ModifiedTelophase) :=
    TopologyByExample.ModifiedTelophase.not_totallyPathDisconnectedSpace
-- Result modified-telophase/closures-of-neighbourhoods: Closures of neighbourhoods of $\infty_E$
noncomputable example := @TopologyByExample.ModifiedTelophase.closure_mem_nhds_top
assert_standard_axioms TopologyByExample.ModifiedTelophase.closure_mem_nhds_top
-- Condition nonempty of modified-telophase
example : Nonempty TopologyByExample.ModifiedTelophase :=
    inferInstance
-- niemytzki-plane
noncomputable example : TopologicalSpace TopologyByExample.Niemytzki := inferInstance
-- niemytzki-plane: baire = true
example : BaireSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.baireSpace
-- niemytzki-plane: cardinality-c = true
example : Cardinal.mk TopologyByExample.Niemytzki = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.niemytzki
-- niemytzki-plane: cech-complete = true
example : TopologyByExample.CechCompleteSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.cechComplete
-- niemytzki-plane: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.Niemytzki, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.Niemytzki.exists_closed_discrete_continuum_le
-- niemytzki-plane: completely-regular = true
example : CompletelyRegularSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.completelyRegularSpace
-- niemytzki-plane: contractible = true
example : ContractibleSpace TopologyByExample.Niemytzki :=
    TopologyByExample.HomotopyMore.niemytzki
-- niemytzki-plane: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.countablyMetacompactSpace
-- niemytzki-plane: developable = true
example : TopologyByExample.Develop.Developable TopologyByExample.Niemytzki :=
    TopologyByExample.Develop.niemytzki
-- niemytzki-plane: first-countable = true
example : FirstCountableTopology TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.firstCountableTopology
-- niemytzki-plane: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Niemytzki) :=
    TopologyByExample.Niemytzki.not_fixedPointProperty
-- niemytzki-plane: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Niemytzki) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.niemytzki_not_hasCountableDispersionSet
-- niemytzki-plane: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint TopologyByExample.Niemytzki) :=
    TopologyByExample.CutMore.niemytzki
-- niemytzki-plane: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.locallyInjectivelyPathConnectedSpace
-- niemytzki-plane: locally-metrizable = true
example : TopologyByExample.LocallyMetrizableSpace TopologyByExample.Niemytzki :=
    TopologyByExample.LocalMore.niemytzki
-- niemytzki-plane: meta-lindelof = false
example : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.Niemytzki) :=
    TopologyByExample.SatV2.not_metaLindelofSpace
-- niemytzki-plane: nowhere-locally-compact = false
example : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.Niemytzki) :=
    TopologyByExample.Niemytzki.not_nowhere
-- niemytzki-plane: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.pathPreconnectedSpace
-- niemytzki-plane: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Niemytzki) :=
    TopologyByExample.Niemytzki.not_pseudocompactSpace
-- niemytzki-plane: pseudonormal = false
example : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.Niemytzki) :=
    TopologyByExample.Niemytzki.not_pseudonormal
-- niemytzki-plane: separable-compression = true
example : TopologyByExample.SeparableCompression TopologyByExample.Niemytzki :=
    TopologyByExample.SeparableCompression.niemytzki
-- niemytzki-plane: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.separableSpace
-- niemytzki-plane: sigma-locally-finite-k-network = false
example : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.Niemytzki) :=
    TopologyByExample.Niemytzki.not_sigmaLocallyFiniteKNetwork
-- niemytzki-plane: sigma-locally-finite-network = true
example : TopologyByExample.SigmaLocallyFiniteNetwork TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.sigmaLocallyFiniteNetwork
-- niemytzki-plane: t2 = true
example : T2Space TopologyByExample.Niemytzki :=
    TopologyByExample.Niemytzki.t2Space
-- niemytzki-plane: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.Niemytzki) :=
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
example : Nonempty TopologyByExample.Niemytzki :=
    inferInstance
-- novak-cofinite-extension
noncomputable example : TopologicalSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space := inferInstance
-- novak-cofinite-extension: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_injectivelyPathConnected
-- novak-cofinite-extension: baire = true
example : BaireSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    @TopologyByExample.baireSpace_of_prod_left TopologyByExample.Spaces.NovakCofiniteExtension.Space TopologyByExample.Spaces.NovakCofiniteExtension.Space _ _ inferInstance TopologyByExample.Spaces.NovakCofiniteExtension.baireSpace_square
-- novak-cofinite-extension: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.Spaces.NovakCofiniteExtension.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_cardinality_le
-- novak-cofinite-extension: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.Spaces.NovakCofiniteExtension.Space = Cardinal.continuum) :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_not_cardinality_c
-- novak-cofinite-extension: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_coherent
-- novak-cofinite-extension: compact = false
example : ¬(CompactSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.Spaces.NovakCofiniteExtension.not_compactSpace
-- novak-cofinite-extension: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_not_countablyTight
-- novak-cofinite-extension: countable = false
example : ¬(Countable TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.Spaces.NovakCofiniteExtension.not_countable
-- novak-cofinite-extension: countably-compact = true
example : CountablyCompactSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    TopologyByExample.Spaces.NovakCofiniteExtension.countablyCompactSpace
-- novak-cofinite-extension: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_not_hasCountableDispersionSet
-- novak-cofinite-extension: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    TopologyByExample.Spaces.NovakCofiniteExtension.preirreducibleSpace
-- novak-cofinite-extension: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_locallyInjectivelyPathConnected
-- novak-cofinite-extension: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_secondCategory
-- novak-cofinite-extension: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_separable
-- novak-cofinite-extension: sequentially-compact = false
example : ¬(SeqCompactSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_not_seqCompact
-- novak-cofinite-extension: t1 = true
example : T1Space TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    TopologyByExample.Spaces.NovakCofiniteExtension.t1Space
-- novak-cofinite-extension: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.MultipleLimits.novak
-- novak-cofinite-extension: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    TopologyByExample.NewHelperBaseMainClosures.novakCofiniteExtension_not_weaklyLocallyCompact
-- novak-cofinite-extension: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.Spaces.NovakCofiniteExtension.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.novakCofinite_size
-- novak-cofinite-extension: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.novakCofinite_weight)
-- novak-cofinite-extension: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinite_spread))
-- novak-cofinite-extension: gdelta-points = false
example : ¬(∀ x : TopologyByExample.Spaces.NovakCofiniteExtension.Space, IsGδ ({x} : Set TopologyByExample.Spaces.NovakCofiniteExtension.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinite_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- novak-cofinite-extension: lindelof = false
example : ¬(LindelofSpace TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinite_lindelofDegree))
-- novak-cofinite-extension: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.Spaces.NovakCofiniteExtension.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakCofinite_piCharacter))
-- Condition nonempty of novak-cofinite-extension
example : Nonempty TopologyByExample.Spaces.NovakCofiniteExtension.Space :=
    inferInstance
-- omega-one-times-continuum-cube
noncomputable example : TopologicalSpace (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) := inferInstance
-- omega-one-times-continuum-cube: cardinality-c = false
example : ¬(Cardinal.mk (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) = Cardinal.continuum) :=
    TopologyByExample.ContinuumCubeProducts.not_cardinalityContinuum_prod TopologyByExample.OmegaOne
-- omega-one-times-continuum-cube: cardinality-less-than-c = false
example : ¬(Cardinal.mk (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) < Cardinal.continuum) :=
    TopologyByExample.ContinuumCubeProducts.not_cardinalityLessThanContinuum_prod TopologyByExample.OmegaOne
-- omega-one-times-continuum-cube: countably-compact = true
example : CountablyCompactSpace (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) :=
    TopologyByExample.ContinuumCubeProducts.countablyCompactSpace_omegaOne
-- omega-one-times-continuum-cube: normal = false
example : ¬(NormalSpace (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube)) :=
    TopologyByExample.ContinuumCubeProducts.not_normalSpace_omegaOne
-- omega-one-times-continuum-cube: sequentially-compact = false
example : ¬(SeqCompactSpace (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube)) :=
    TopologyByExample.ContinuumCubeProducts.not_seqCompactSpace_prod TopologyByExample.OmegaOne
-- omega-one-times-continuum-cube: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.omegaOneCube_piCharacter))
-- omega-one-times-continuum-cube: gdelta-points = false
example : ¬(∀ x : (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube), IsGδ ({x} : Set (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.omegaOneCube_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- omega-one-times-continuum-cube: countable-spread = false
example : ¬(TopologyByExample.CountableSpread (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube)) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.omegaOneCube_spread))
-- omega-one-times-continuum-cube: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube)) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.omegaOneCube_tightness))
-- omega-one-times-continuum-cube: density-at-most-c = true
example : TopologyByExample.Cardinals.density (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) ≤ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.omegaOneCube_density.trans Cardinal.aleph_one_le_continuum
-- Condition nonempty of omega-one-times-continuum-cube
example : Nonempty (TopologyByExample.OmegaOne × TopologyByExample.ContinuumCube) :=
    inferInstance
-- opc-rationals-square
noncomputable example : TopologicalSpace (OnePoint ℚ × OnePoint ℚ) := inferInstance
-- opc-rationals-square: closed-retracts = false
example : ¬(TopologyByExample.ClosedRetracts (OnePoint ℚ × OnePoint ℚ)) :=
    TopologyByExample.OpcRationals.not_closedRetracts_square
-- opc-rationals-square: countable-endomorphisms = false
example : ¬(TopologyByExample.CountableEndomorphisms (OnePoint ℚ × OnePoint ℚ)) :=
    TopologyByExample.MoreEndomorphisms.square
-- opc-rationals-square: countable-k-network = true
example : TopologyByExample.CountableKNetwork (OnePoint ℚ × OnePoint ℚ) :=
    TopologyByExample.OpcRationalsSquare.countableKNetwork
-- opc-rationals-square: countable = true
example : Countable (OnePoint ℚ × OnePoint ℚ) :=
    inferInstance
-- opc-rationals-square: fixed-point-property = true
example : TopologyByExample.FixedPointProperty (OnePoint ℚ × OnePoint ℚ) :=
    TopologyByExample.OpcRationals.fixedPointProperty_square
-- opc-rationals-square: hereditarily-paracompact = false
example : ¬(TopologyByExample.HereditarilyParacompactSpace (OnePoint ℚ × OnePoint ℚ)) :=
    TopologyByExample.CoverMore.square
-- opc-rationals-square: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace (OnePoint ℚ × OnePoint ℚ)) :=
    TopologyByExample.OpcRationals.not_homogeneous_square
-- opc-rationals-square: kc-space = false
example : ¬(TopologyByExample.KCSpace (OnePoint ℚ × OnePoint ℚ)) :=
    TopologyByExample.CantorDoubleLimits.rationalSquare
-- opc-rationals-square: semi-hausdorff = false
example : ¬(TopologyByExample.SemiHausdorffSpace (OnePoint ℚ × OnePoint ℚ)) :=
    TopologyByExample.OpcRationalsSquare.not_semiHausdorff
-- opc-rationals-square: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace (OnePoint ℚ × OnePoint ℚ)) :=
    TopologyByExample.OpcRationalsSquare.not_semiregularSpace
-- opc-rationals-square: first-countable = false
example : ¬(FirstCountableTopology (OnePoint ℚ × OnePoint ℚ)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.opc_rationals_square_character.ge))
-- open-extension-many-chains-top-scott
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) := inferInstance
-- Condition nonempty of open-extension-many-chains-top-scott
example : Nonempty (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
    inferInstance
-- Condition nontrivial of open-extension-many-chains-top-scott
example : Nontrivial (TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
    inferInstance
-- ordinal-fan
noncomputable example : TopologicalSpace TopologyByExample.OrdinalFan := inferInstance
-- ordinal-fan: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OrdinalFan ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster3MainClosures.ordinalFan_cardinality_le_two_pow_c
-- ordinal-fan: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OrdinalFan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster3MainClosures.ordinalFan_not_ccc
-- ordinal-fan: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OrdinalFan :=
    TopologyByExample.OrdinalFan.instCountablyCompactSpace
-- ordinal-fan: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.OrdinalFan) :=
    TopologyByExample.MediumCluster3MainClosures.ordinalFan_not_extremallyDisconnected
-- ordinal-fan: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.OrdinalFan :=
    TopologyByExample.OrdinalFan.instFrechetUrysohnSpace
-- ordinal-fan: kc-square = true
example : TopologyByExample.KCSquare TopologyByExample.OrdinalFan :=
    TopologyByExample.OrdinalFan.instKCSquare
-- ordinal-fan: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.OrdinalFan :=
    TopologyByExample.ScatteredGaps.ordinal
-- ordinal-fan: t2 = false
example : ¬(T2Space TopologyByExample.OrdinalFan) :=
    TopologyByExample.OrdinalFan.not_t2Space
-- ordinal-fan: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.OrdinalFan) :=
    TopologyByExample.MediumCluster3MainClosures.ordinalFan_not_weaklyLocallyCompactSpace
-- ordinal-fan: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.OrdinalFan = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_ordinalFan
-- ordinal-fan: countable-pi-character = true
example : TopologyByExample.CountablePiCharacter TopologyByExample.OrdinalFan :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.piCharacter_ordinalFan (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- ordinal-fan: gdelta-points = true
example : ∀ x : TopologyByExample.OrdinalFan, IsGδ ({x} : Set TopologyByExample.OrdinalFan) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.pseudocharacter_ordinalFan)
-- ordinal-fan: second-countable = false
example : ¬(SecondCountableTopology TopologyByExample.OrdinalFan) :=
    mt TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_ordinalFanCof) TopologyByExample.Cardinals.Standard.weight_ordinalFan.ge))
-- ordinal-fan: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.OrdinalFan) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_ordinalFanCof) TopologyByExample.Cardinals.Standard.character_ordinalFan.ge))
-- ostaszewski-compactification
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) := inferInstance
-- ostaszewski-compactification: cardinality-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) ≤ Cardinal.continuum :=
    TopologyByExample.Ostaszewski.cardinalityAtMostContinuum_ostaszewskiCompact required_pos_diamond
-- ostaszewski-compactification: cardinality-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.ostaszewskiCompact_cardinalityContinuum required_pos_diamond
-- ostaszewski-compactification: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    TopologyByExample.Ostaszewski.compactSpace_ostaszewskiCompact required_pos_diamond
-- ostaszewski-compactification: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    TopologyByExample.Ostaszewski.completelyNormalSpace_ostaszewskiCompact required_pos_diamond
-- ostaszewski-compactification: hereditarily-separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HereditarilySeparableSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    TopologyByExample.Ostaszewski.hereditarilySeparableSpace_ostaszewskiCompact required_pos_diamond
-- ostaszewski-compactification: scattered = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.ScatteredSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    TopologyByExample.Ostaszewski.scatteredSpace_ostaszewskiCompact required_pos_diamond
-- ostaszewski-compactification: sequential = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(SequentialSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond)) :=
    TopologyByExample.Ostaszewski.not_sequentialSpace_ostaszewskiCompact required_pos_diamond
-- ostaszewski-compactification: sequentially-compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : SeqCompactSpace (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    TopologyByExample.Ostaszewski.seqCompactSpace_ostaszewskiCompact required_pos_diamond
-- ostaszewski-compactification: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    TopologyByExample.Ostaszewski.t2Space_ostaszewskiCompact required_pos_diamond
-- ostaszewski-compactification: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    TopologyByExample.Ostaszewski.weightAtMostContinuum_ostaszewskiCompact required_pos_diamond
-- Condition nonempty of ostaszewski-compactification
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of ostaszewski-compactification
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.Ostaszewski.OstaszewskiCompact required_pos_diamond) :=
    inferInstance
-- overlapping-interval
noncomputable example : TopologicalSpace TopologyByExample.OverlappingInterval := inferInstance
-- overlapping-interval: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.injectivelyPathConnectedSpace
-- overlapping-interval: baire = true
example : BaireSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.instBaireSpace
-- overlapping-interval: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.TailCleanup2MainClosures.overlappingInterval_coherentSpace
-- overlapping-interval: compact = true
example : CompactSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.instCompactSpace
-- overlapping-interval: countable = false
example : ¬(Countable TopologyByExample.OverlappingInterval) :=
    TopologyByExample.OverlappingInterval.not_countable
-- overlapping-interval: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.fixedPointProperty
-- overlapping-interval: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OverlappingInterval) :=
    TopologyByExample.TailCleanupMainClosures.overlappingInterval_not_hasCountableDispersionSet
-- overlapping-interval: has-generic-point = true
example : TopologyByExample.HasGenericPoint TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.hasGenericPoint
-- overlapping-interval: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OverlappingInterval) :=
    TopologyByExample.IsolatedMore.overlapping
-- overlapping-interval: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.instPreirreducibleSpace
-- overlapping-interval: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.locallyInjectivelyPathConnectedSpace
-- overlapping-interval: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.LocalMore.overlapping
-- overlapping-interval: markov-rothberger = true
example : TopologyByExample.CoverGames.Wins .point .one .current TopologyByExample.OverlappingInterval :=
    TopologyByExample.CoverGames.overlapping
-- overlapping-interval: r0 = false
example : ¬(R0Space TopologyByExample.OverlappingInterval) :=
    TopologyByExample.OverlappingInterval.not_r0Space
-- overlapping-interval: second-countable = true
example : SecondCountableTopology TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.instSecondCountableTopology
-- overlapping-interval: sober = true
example : TopologyByExample.SoberSpace TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.sober
-- overlapping-interval: spectral = false
example : ¬(SpectralSpace TopologyByExample.OverlappingInterval) :=
    TopologyByExample.OverlappingInterval.not_spectral
-- overlapping-interval: t0 = true
example : T0Space TopologyByExample.OverlappingInterval :=
    TopologyByExample.OverlappingInterval.instT0Space
-- overlapping-interval: ultraconnected = false
example : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.OverlappingInterval) :=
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
example : Nonempty TopologyByExample.OverlappingInterval :=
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
-- particular-point-countable: locally-finite = true, from particular-point-topologies/locally-finite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_countable : Countable X] [h_infinite : Infinite X] :
    TopologyByExample.LocallyFiniteSpace (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.ClosedExtension.locallyFinite_of_discrete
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
example : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ℕ) :=
    TopologyByExample.DomainTheorySeedValues.particularPointCountable_coherentSpace
-- particular-point-countable: d-space = true
example : TopologyByExample.DSpace (TopologyByExample.ClosedExtension ℕ) :=
    TopologyByExample.DomainTheorySeedValues.particularPointCountable_dSpace
-- particular-point-countable: has-closed-point = true
example : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension ℕ) :=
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
-- particular-point-finite: locally-finite = true, from particular-point-topologies/locally-finite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_finite : Finite X] [h_nontrivial : Nontrivial X] :
    TopologyByExample.LocallyFiniteSpace (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.ClosedExtension.locallyFinite_of_discrete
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
example : ¬(4 ≤ Cardinal.mk (TopologyByExample.ClosedExtension Bool)) :=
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
-- particular-point-uncountable: locally-finite = true, from particular-point-topologies/locally-finite, for every parameter of the hypothesis
example (X : Type u) [TopologicalSpace X] [DiscreteTopology X] [h_uncountable : Uncountable X] :
    TopologyByExample.LocallyFiniteSpace (TopologyByExample.ClosedExtension X) := by
  exact TopologyByExample.ClosedExtension.locallyFinite_of_discrete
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
example : Cardinal.mk (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.option TopologyByExample.RealCardinalities.withTopology_real
-- particular-point-uncountable: closed-discrete-continuum = true
example : ∃ s : Set (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.CoverMore.particular
-- particular-point-uncountable: coherent = true
example : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) :=
    TopologyByExample.DomainTheorySeedValues.particularPointUncountable_coherentSpace
-- particular-point-uncountable: d-space = true
example : TopologyByExample.DSpace (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) :=
    TopologyByExample.DomainTheorySeedValues.particularPointUncountable_dSpace
-- particular-point-uncountable: has-closed-point = true
example : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (WithDiscreteTopology ℝ)) :=
    @TopologyByExample.hasClosedPoint_closedExtension (WithDiscreteTopology ℝ) _ TopologyByExample.hasClosedPoint_of_t1Space
-- pointed-irrational-extension
noncomputable example : TopologicalSpace TopologyByExample.PointedIrrationalExtension := inferInstance
-- pointed-irrational-extension: baire = true
example : BaireSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedIrrationalExtension.baireSpace
-- pointed-irrational-extension: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.RealExtension.DenseTrace.not_biconnected TopologyByExample.PointedIrrationalExtension.denseTrace
-- pointed-irrational-extension: connected = true
example : PreconnectedSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedIrrationalExtension.preconnectedSpace
-- pointed-irrational-extension: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_countablyMetacompactSpace
-- pointed-irrational-extension: cut-point-space = true
example : TopologyByExample.CutPointSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedExtension.cutPointSpace
-- pointed-irrational-extension: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_fixedPointProperty
-- pointed-irrational-extension: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.pointedIrrationalExtension_hasCountableDispersionSet
-- pointed-irrational-extension: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedExtension.irrational_homogeneous
-- pointed-irrational-extension: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_locallyConnectedSpace
-- pointed-irrational-extension: locally-orderable = true
example : TopologyByExample.LocallyOrderableSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.LocalOrder.pointedIrrational
-- pointed-irrational-extension: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_pseudocompactSpace
-- pointed-irrational-extension: second-countable = true
example : SecondCountableTopology TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedIrrationalExtension.secondCountableTopology
-- pointed-irrational-extension: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_semiregularSpace
-- pointed-irrational-extension: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.PointedIrrationalExtension) :=
    TopologyByExample.PointedIrrationalExtension.not_sigmaCompactSpace
-- pointed-irrational-extension: sigma-relatively-compact = true
example : TopologyByExample.CoverGames.SigmaRelative TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.CoverGames.pointed_irrational
-- pointed-irrational-extension: strongly-choquet = true
example : TopologyByExample.StronglyChoquetSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.StronglyChoquetSpace.pointed
-- pointed-irrational-extension: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedIrrationalExtension.submetrizableSpace
-- pointed-irrational-extension: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PointedIrrationalExtension :=
    TopologyByExample.PointedIrrationalExtension.totallyPathDisconnectedSpace
-- Result pointed-irrational-extension/closures-of-open-sets: Open sets have their Euclidean closures
noncomputable example := @TopologyByExample.PointedIrrationalExtension.closure_eq
assert_standard_axioms TopologyByExample.PointedIrrationalExtension.closure_eq
-- Result pointed-irrational-extension/regular-open-sets: The regular open sets are the Euclidean regular open sets
noncomputable example := @TopologyByExample.PointedIrrationalExtension.isRegularOpen_preimage_iff
assert_standard_axioms TopologyByExample.PointedIrrationalExtension.isRegularOpen_preimage_iff
-- Condition nonempty of pointed-irrational-extension
example : Nonempty TopologyByExample.PointedIrrationalExtension :=
    inferInstance
-- power-set-erdos-star
noncomputable example : TopologicalSpace TopologyByExample.PowerSetErdosStar := inferInstance
-- power-set-erdos-star: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.PowerSetErdosStar = 2 ^ Cardinal.continuum :=
    TopologyByExample.PowerSetErdosStar.cardinality
-- power-set-erdos-star: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PowerSetErdosStar :=
    TopologyByExample.PowerSetErdosStar.isCompletelyMetrizableSpace
-- power-set-erdos-star: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.PowerSetErdosStar), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.PowerSetErdosStar.not_ccc
-- power-set-erdos-star: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.PowerSetErdosStar :=
    TopologyByExample.PowerSetErdosStar.fixedPointProperty
-- power-set-erdos-star: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.PowerSetErdosStar :=
    TopologyByExample.PowerSetErdosStar.hasDispersionPoint
-- power-set-erdos-star: realcompact = true
example : TopologyByExample.RealcompactSpace TopologyByExample.PowerSetErdosStar :=
    TopologyByExample.PowerSetErdosStar.realcompactSpace
-- power-set-erdos-star: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.PowerSetErdosStar) :=
    TopologyByExample.PowerSetErdosStar.not_weightAtMostContinuum
-- Condition nonempty of power-set-erdos-star
example : Nonempty TopologyByExample.PowerSetErdosStar :=
    ⟨TopologyByExample.DiscreteErdosStar.tip (Set ℝ)⟩
-- prime-ideal-topology
noncomputable example : TopologicalSpace (PrimeSpectrum ℤ) := inferInstance
-- prime-ideal-topology: baire = true
example : BaireSpace (PrimeSpectrum ℤ) :=
    TopologyByExample.PrimeIdealTopology.baireSpace
-- prime-ideal-topology: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace (PrimeSpectrum ℤ)) :=
    TopologyByExample.PrimeIdealTopology.not_biconnected
-- prime-ideal-topology: c-space = false
example : ¬(TopologyByExample.CSpace (PrimeSpectrum ℤ)) :=
    TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_cSpace
-- prime-ideal-topology: compact = true
example : CompactSpace (PrimeSpectrum ℤ) :=
    inferInstance
-- prime-ideal-topology: countable-endomorphisms = false
example : ¬(TopologyByExample.CountableEndomorphisms (PrimeSpectrum ℤ)) :=
    TopologyByExample.MoreEndomorphisms.spectrum
-- prime-ideal-topology: countable = true
example : Countable (PrimeSpectrum ℤ) :=
    TopologyByExample.CardinalitySpaceCoverage.primeIdeal_countable
-- prime-ideal-topology: has-generic-point = true
example : TopologyByExample.HasGenericPoint (PrimeSpectrum ℤ) :=
    TopologyByExample.PrimeIdealTopology.hasGenericPoint
-- prime-ideal-topology: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint (PrimeSpectrum ℤ)) :=
    TopologyByExample.PrimeIdealTopology.not_hasIsolatedPoint
-- prime-ideal-topology: hyperconnected = true
example : PreirreducibleSpace (PrimeSpectrum ℤ) :=
    inferInstance
-- prime-ideal-topology: locally-path-connected = true
example : LocallyPathConnectedSpace (PrimeSpectrum ℤ) :=
    TopologyByExample.PrimeIdealTopology.locallyPathConnectedSpace
-- prime-ideal-topology: noetherian = true
example : TopologicalSpace.NoetherianSpace (PrimeSpectrum ℤ) :=
    TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_noetherianSpace
-- prime-ideal-topology: normal = false
example : ¬(NormalSpace (PrimeSpectrum ℤ)) :=
    TopologyByExample.PrimeIdealTopology.not_normalSpace
-- prime-ideal-topology: r0 = false
example : ¬(R0Space (PrimeSpectrum ℤ)) :=
    TopologyByExample.PrimeIdealTopology.not_r0Space
-- prime-ideal-topology: scott = false
example : ¬(TopologyByExample.ScottTopologySpace (PrimeSpectrum ℤ)) :=
    TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_scottTopologySpace
-- prime-ideal-topology: second-countable = true
example : SecondCountableTopology (PrimeSpectrum ℤ) :=
    TopologyByExample.PrimeIdealTopology.secondCountableTopology
-- prime-ideal-topology: sober = true
example : TopologyByExample.SoberSpace (PrimeSpectrum ℤ) :=
    TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_soberSpace
-- prime-ideal-topology: t-d = false
example : ¬(TopologyByExample.TDSpace (PrimeSpectrum ℤ)) :=
    TopologyByExample.DomainTheorySeedValues.primeSpectrumInt_not_tdSpace
-- prime-ideal-topology: t0 = true
example : T0Space (PrimeSpectrum ℤ) :=
    inferInstance
-- Condition nonempty of prime-ideal-topology
example : Nonempty (PrimeSpectrum ℤ) :=
    inferInstance
-- psi-two-limit
noncomputable example : TopologicalSpace TopologyByExample.SatW2PsiTwoLimit.Space := inferInstance
-- psi-two-limit: closed-retracts = false
example : ¬(TopologyByExample.ClosedRetracts TopologyByExample.SatW2PsiTwoLimit.Space) :=
    TopologyByExample.SatW2PsiTwoLimit.not_closedRetracts
-- psi-two-limit: locally-compact = true
example : LocallyCompactSpace TopologyByExample.SatW2PsiTwoLimit.Space :=
    inferInstance
-- psi-two-limit: semi-hausdorff = true
example : TopologyByExample.SemiHausdorffSpace TopologyByExample.SatW2PsiTwoLimit.Space :=
    inferInstance
-- psi-two-limit: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.SatW2PsiTwoLimit.Space) :=
    TopologyByExample.SatW2PsiTwoLimit.not_uniqueSequentialLimitsSpace
-- psi-two-limit: weak-hausdorff = false
example : ¬(TopologyByExample.WeakHausdorffSpace TopologyByExample.SatW2PsiTwoLimit.Space) :=
    TopologyByExample.SatW2PsiTwoLimit.not_weakHausdorffSpace
-- Condition nonempty of psi-two-limit
example : Nonempty TopologyByExample.SatW2PsiTwoLimit.Space :=
    inferInstance
-- Condition nontrivial of psi-two-limit
example : Nontrivial TopologyByExample.SatW2PsiTwoLimit.Space :=
    inferInstance
-- rational-k-topology
noncomputable example : TopologicalSpace TopologyByExample.RationalKTopology := inferInstance
-- rational-k-topology: baire = true
example : BaireSpace TopologyByExample.RationalKTopology :=
    TopologyByExample.RationalKTopology.baireSpace
-- rational-k-topology: collectionwise-hausdorff = false
example : ¬(TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.RationalKTopology) :=
    TopologyByExample.RationalKTopology.not_collectionwiseHausdorffSpace
-- rational-k-topology: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RationalKTopology) :=
    TopologyByExample.RationalKTopology.not_countablyMetacompactSpace
-- rational-k-topology: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.RationalKTopology) :=
    TopologyByExample.RationalKTopology.not_locallyConnectedSpace
-- rational-k-topology: locally-metrizable = true
example : TopologyByExample.LocallyMetrizableSpace TopologyByExample.RationalKTopology :=
    TopologyByExample.RationalKTopology.locallyMetrizableSpace
-- rational-k-topology: regular = false
example : ¬(RegularSpace TopologyByExample.RationalKTopology) :=
    TopologyByExample.RationalKTopology.not_regularSpace
-- rational-k-topology: second-countable = true
example : SecondCountableTopology TopologyByExample.RationalKTopology :=
    TopologyByExample.RationalKTopology.secondCountableTopology
-- rational-k-topology: t2 = true
example : T2Space TopologyByExample.RationalKTopology :=
    TopologyByExample.RationalKTopology.t2Space
-- rational-k-topology: cardinality-c = true
example : Cardinal.mk TopologyByExample.RationalKTopology = Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.mk_rationalK
-- Condition nonempty of rational-k-topology
example : Nonempty TopologyByExample.RationalKTopology :=
    inferInstance
-- rationals-open-extension
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension ℚ) := inferInstance
-- Condition nonempty of rationals-open-extension
example : Nonempty (TopologyByExample.OpenExtension ℚ) :=
    inferInstance
-- rationals-power
noncomputable example : TopologicalSpace (ℕ → ℚ) := inferInstance
-- rationals-power: cardinality-c = true
example : Cardinal.mk (ℕ → ℚ) = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.rationals
-- Result rationals-power/homeomorphic-to-square: Homeomorphic to its square
noncomputable example := @TopologyByExample.RationalsPower.nonempty_homeomorph_prod
assert_standard_axioms TopologyByExample.RationalsPower.nonempty_homeomorph_prod
-- Condition nonempty of rationals-power
example : Nonempty (ℕ → ℚ) :=
    inferInstance
-- rationals-times-discrete-reals
noncomputable example : TopologicalSpace (ℚ × WithDiscreteTopology ℝ) := inferInstance
-- rationals-times-discrete-reals: closed-discrete-continuum = true
example : ∃ s : Set (ℚ × WithDiscreteTopology ℝ), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.CoverMore.rationals
-- rationals-times-discrete-reals: countable-extent = false
example : ¬(∀ s : Set (ℚ × WithDiscreteTopology ℝ), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.not_countableExtent_rationals_discrete_reals
-- rationals-times-discrete-reals: linearly-orderable = true
example : ∃ o : LinearOrder (ℚ × WithDiscreteTopology ℝ), @OrderTopology (ℚ × WithDiscreteTopology ℝ) _ o.toPreorder :=
    TopologyByExample.BlockOrders.rationalSum
-- rationals-times-discrete-reals: countable-chain-condition = false
example : ¬(∀ S : Set (Set (ℚ × WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cellularity_rationals_discReal))
-- real-direct-sum
noncomputable example : TopologicalSpace TopologyByExample.RealDirectSum := inferInstance
-- real-direct-sum: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealDirectSum :=
    TopologyByExample.RealDirectSum.admitsTopologicalGroupStructure
-- real-direct-sum: baire = false
example : ¬(BaireSpace TopologyByExample.RealDirectSum) :=
    TopologyByExample.RealDirectSum.not_baireSpace
-- real-direct-sum: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RealDirectSum) :=
    TopologyByExample.RealDirectSum.not_compactOpenHomeoGroup
-- real-direct-sum: contractible = true
example : ContractibleSpace TopologyByExample.RealDirectSum :=
    TopologyByExample.RealDirectSum.contractibleSpace
-- real-direct-sum: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.RealDirectSum :=
    TopologyByExample.RealDirectSum.cwComplexSpace
-- real-direct-sum: finite-dimensional = false
example : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealDirectSum) :=
    TopologyByExample.RealDirectSum.not_finiteDimensionalSpace
-- real-direct-sum: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.RealDirectSum) :=
    TopologyByExample.RealDirectSum.not_firstCountable
-- real-direct-sum: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.RealDirectSum) :=
    TopologyByExample.TailCleanupMainClosures.realDirectSum_not_frechetUrysohnSpace
-- real-direct-sum: hemicompact = true
example : TopologyByExample.CompactTests.Hemicompact TopologyByExample.RealDirectSum :=
    TopologyByExample.RealDirectSum.hemicompact
-- real-direct-sum: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealDirectSum) :=
    TopologyByExample.RealDirectSum.not_homeomorphismFixedPointProperty
-- real-direct-sum: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.RealDirectSum :=
    TopologyByExample.RealDirectSum.separableSpace
-- real-direct-sum: strongly-locally-homogeneous = true
example : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealDirectSum :=
    TopologyByExample.RealDirectSum.stronglyLocallyHomogeneousSpace
-- real-direct-sum: subsingleton = false
example : ¬(Subsingleton TopologyByExample.RealDirectSum) :=
    TopologyByExample.RealDirectSum.not_subsingleton
-- Condition nonempty of real-direct-sum
example : Nonempty TopologyByExample.RealDirectSum :=
    TopologyByExample.RealDirectSum.nonempty
-- rigid-dendrite
noncomputable example : TopologicalSpace TopologyByExample.RigidDendrite := inferInstance
-- rigid-dendrite: compact = true
example : CompactSpace TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.compactSpace
-- rigid-dendrite: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
-- rigid-dendrite: contractible = true
example : ContractibleSpace TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.contractibleSpace
-- rigid-dendrite: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) :=
    TopologyByExample.RigidDendrite.not_embeddableInRealLine
-- rigid-dendrite: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.fixedPointProperty
-- rigid-dendrite: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.hasCountableDispersionSet
-- rigid-dendrite: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.locallyConnectedSpace
-- rigid-dendrite: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.rigidSpace
-- rigid-dendrite: second-countable = true
example : SecondCountableTopology TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.secondCountableTopology
-- rigid-dendrite: t2 = true
example : T2Space TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.t2Space
-- Condition nonempty of rigid-dendrite
example : Nonempty TopologyByExample.RigidDendrite :=
    (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
-- Condition nontrivial of rigid-dendrite
example : Nontrivial TopologyByExample.RigidDendrite :=
    TopologyByExample.RigidDendrite.nontrivial
-- rigid-dowker
noncomputable example : TopologicalSpace TopologyByExample.RigidDowker.Space := inferInstance
-- rigid-dowker: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RigidDowker.Space) :=
    TopologyByExample.RigidDowker.not_countablyMetacompactSpace
-- rigid-dowker: normal = true
example : NormalSpace TopologyByExample.RigidDowker.Space :=
    inferInstance
-- rigid-dowker: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidDowker.Space :=
    inferInstance
-- rigid-dowker: t1 = true
example : T1Space TopologyByExample.RigidDowker.Space :=
    inferInstance
-- rigid-non-countably-tight
noncomputable example : TopologicalSpace TopologyByExample.RigidNonCountablyTight := inferInstance
-- rigid-non-countably-tight: alexandrov = false
example : ¬(AlexandrovDiscrete TopologyByExample.RigidNonCountablyTight) :=
    TopologyByExample.RigidNonCountablyTight.not_alexandrovDiscrete
-- rigid-non-countably-tight: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RigidNonCountablyTight) :=
    TopologyByExample.RigidNonCountablyTight.not_countablyTightSpace
-- rigid-non-countably-tight: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidNonCountablyTight :=
    inferInstance
-- rigid-non-countably-tight: t0 = true
example : T0Space TopologyByExample.RigidNonCountablyTight :=
    inferInstance
-- Condition nonempty of rigid-non-countably-tight
example : Nonempty TopologyByExample.RigidNonCountablyTight :=
    TopologyByExample.RigidNonCountablyTight.instNonempty
-- Condition nontrivial of rigid-non-countably-tight
example : Nontrivial TopologyByExample.RigidNonCountablyTight :=
    TopologyByExample.RigidNonCountablyTight.instNontrivial
-- rudin-bernstein-space
noncomputable example : TopologicalSpace TopologyByExample.RudinBernsteinSpace := inferInstance
-- Case 1 of rudin-bernstein-space/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinBernsteinSpace ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.RudinBernsteinSpace.cardinalityAtMostPowerContinuum_of_alephOmega_le
-- Case 2 of rudin-bernstein-space/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.RudinBernsteinSpace ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.RudinBernsteinSpace.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
-- Case 1 of rudin-bernstein-space/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinBernsteinSpace = Cardinal.continuum) :=
    TopologyByExample.RudinBernsteinSpace.cardinalityContinuum_of_alephOmega_le
-- Case 2 of rudin-bernstein-space/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.RudinBernsteinSpace = Cardinal.continuum)) :=
    TopologyByExample.RudinBernsteinSpace.not_cardinalityContinuum_of_not_alephOmega_le
-- rudin-bernstein-space: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) :=
    TopologyByExample.RudinBernsteinSpace.not_completelyNormalSpace
-- rudin-bernstein-space: connected = true
example : PreconnectedSpace TopologyByExample.RudinBernsteinSpace :=
    inferInstance
-- rudin-bernstein-space: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.RudinBernsteinSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RudinBernsteinSpace.not_ccc
-- rudin-bernstein-space: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RudinBernsteinSpace) :=
    TopologyByExample.RudinBernsteinSpace.not_countablyTightSpace
-- rudin-bernstein-space: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinBernsteinSpace) :=
    TopologyByExample.RudinBernsteinSpace.not_countablyMetacompactSpace
-- rudin-bernstein-space: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RudinBernsteinSpace) :=
    TopologyByExample.RudinBernsteinSpace.not_hasCountableDispersionSet
-- rudin-bernstein-space: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace :=
    inferInstance
-- rudin-bernstein-space: normal = true
example : NormalSpace TopologyByExample.RudinBernsteinSpace :=
    inferInstance
-- rudin-bernstein-space: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.RudinBernsteinSpace)) :=
    fun h => h TopologyByExample.RudinBernsteinSpace.isMeagre_univ
-- rudin-bernstein-space: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinBernsteinSpace) :=
    TopologyByExample.RudinBernsteinSpace.not_sequentiallyDiscreteSpace
-- rudin-bernstein-space: t2 = true
example : T2Space TopologyByExample.RudinBernsteinSpace :=
    inferInstance
-- rudin-bernstein-space: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinBernsteinSpace :=
    inferInstance
-- Condition nonempty of rudin-bernstein-space
example : Nonempty TopologyByExample.RudinBernsteinSpace :=
    inferInstance
-- Condition nontrivial of rudin-bernstein-space
example : Nontrivial TopologyByExample.RudinBernsteinSpace :=
    inferInstance
-- scattered-omega-one-interval
noncomputable example : TopologicalSpace TopologyByExample.ScatteredOmegaOneInterval := inferInstance
-- scattered-omega-one-interval: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ScatteredOmegaOneInterval) :=
    TopologyByExample.ScatteredOmegaOneInterval.not_biconnectedSpace
-- scattered-omega-one-interval: cardinality-c = true
example : Cardinal.mk TopologyByExample.ScatteredOmegaOneInterval = Cardinal.continuum :=
    TopologyByExample.ScatteredOmegaOneInterval.cardinality_continuum
-- scattered-omega-one-interval: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.ScatteredOmegaOneInterval :=
    TopologyByExample.ScatteredOmegaOneInterval.coherentSpace
-- scattered-omega-one-interval: compact = false
example : ¬(CompactSpace TopologyByExample.ScatteredOmegaOneInterval) :=
    TopologyByExample.CompactParacompactProfiles.scatteredOmegaOneInterval_not_compactSpace
-- scattered-omega-one-interval: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.ScatteredOmegaOneInterval) :=
    TopologyByExample.ScatteredOmegaOneInterval.not_completelyNormalSpace
-- scattered-omega-one-interval: connected = true
example : PreconnectedSpace TopologyByExample.ScatteredOmegaOneInterval :=
    TopologyByExample.ScatteredOmegaOneInterval.preconnectedSpace
-- scattered-omega-one-interval: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ScatteredOmegaOneInterval), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ScatteredOmegaOneInterval.not_ccc
-- scattered-omega-one-interval: countably-compact = true
example : CountablyCompactSpace TopologyByExample.ScatteredOmegaOneInterval :=
    TopologyByExample.ScatteredOmegaOneInterval.countablyCompactSpace
-- scattered-omega-one-interval: finite-cantor-bendixson-rank = false
example : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.ScatteredOmegaOneInterval) :=
    TopologyByExample.ScatteredOmegaOneInterval.not_finiteRank
-- scattered-omega-one-interval: first-countable = true
example : FirstCountableTopology TopologyByExample.ScatteredOmegaOneInterval :=
    TopologyByExample.ScatteredOmegaOneInterval.firstCountableTopology
-- scattered-omega-one-interval: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ScatteredOmegaOneInterval) :=
    TopologyByExample.ScatteredOmegaOneInterval.not_hasCountableDispersionSet
-- scattered-omega-one-interval: normal = true
example : NormalSpace TopologyByExample.ScatteredOmegaOneInterval :=
    TopologyByExample.ScatteredOmegaOneInterval.normalSpace
-- scattered-omega-one-interval: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.ScatteredOmegaOneInterval :=
    TopologyByExample.ScatteredOmegaOneInterval.scatteredSpace
-- scattered-omega-one-interval: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ScatteredOmegaOneInterval) :=
    TopologyByExample.ScatteredOmegaOneInterval.not_semiregularSpace
-- scattered-omega-one-interval: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ScatteredOmegaOneInterval) :=
    TopologyByExample.ScatteredOmegaOneInterval.not_stronglyConnectedSpace
-- scattered-omega-one-interval: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.ScatteredOmegaOneInterval) :=
    TopologyByExample.ScatteredOmegaOneInterval.not_weaklyLocallyCompactSpace
-- Condition nonempty of scattered-omega-one-interval
example : Nonempty TopologyByExample.ScatteredOmegaOneInterval :=
    inferInstance
-- Condition nontrivial of scattered-omega-one-interval
example : Nontrivial TopologyByExample.ScatteredOmegaOneInterval :=
    inferInstance
-- scattered-omega-one-nat-tail
noncomputable example : TopologicalSpace TopologyByExample.ScatteredOmegaOneNatTail := inferInstance
-- scattered-omega-one-nat-tail: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.ScatteredOmegaOneNatTail.not_biconnectedSpace
-- scattered-omega-one-nat-tail: cardinality-c = true
example : Cardinal.mk TopologyByExample.ScatteredOmegaOneNatTail = Cardinal.continuum :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.mk_eq_continuum
-- scattered-omega-one-nat-tail: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.ScatteredOmegaOneNatTail :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.coherentSpace
-- scattered-omega-one-nat-tail: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.ScatteredOmegaOneNatTail.not_completelyNormalSpace
-- scattered-omega-one-nat-tail: connected = true
example : PreconnectedSpace TopologyByExample.ScatteredOmegaOneNatTail :=
    TopologyByExample.ScatteredOmegaOneNatTail.preconnectedSpace
-- scattered-omega-one-nat-tail: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ScatteredOmegaOneNatTail), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.not_ccc
-- scattered-omega-one-nat-tail: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.ScatteredOmegaOneNatTail.not_countablyMetacompactSpace
-- scattered-omega-one-nat-tail: finite-cantor-bendixson-rank = false
example : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.ScatteredOmegaOneNatTail.not_finiteRank
-- scattered-omega-one-nat-tail: first-countable = true
example : FirstCountableTopology TopologyByExample.ScatteredOmegaOneNatTail :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.firstCountableTopology
-- scattered-omega-one-nat-tail: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.not_hasCountableDispersionSet
-- scattered-omega-one-nat-tail: lindelof = false
example : ¬(LindelofSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.not_lindelofSpace
-- scattered-omega-one-nat-tail: normal = true
example : NormalSpace TopologyByExample.ScatteredOmegaOneNatTail :=
    TopologyByExample.ScatteredOmegaOneNatTail.normalSpace
-- scattered-omega-one-nat-tail: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.ScatteredOmegaOneNatTail :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.pseudocompactSpace
-- scattered-omega-one-nat-tail: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.ScatteredOmegaOneNatTail :=
    TopologyByExample.ScatteredOmegaOneNatTail.scatteredSpace
-- scattered-omega-one-nat-tail: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.not_semiregularSpace
-- scattered-omega-one-nat-tail: sigma-locally-finite-base = false
example : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.not_sigmaLocallyFiniteBase
-- scattered-omega-one-nat-tail: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.ScatteredOmegaOneNatTail.not_stronglyConnectedSpace
-- scattered-omega-one-nat-tail: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
    TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.not_weaklyLocallyCompactSpace
-- Condition nonempty of scattered-omega-one-nat-tail
example : Nonempty TopologyByExample.ScatteredOmegaOneNatTail :=
    inferInstance
-- Condition nontrivial of scattered-omega-one-nat-tail
example : Nontrivial TopologyByExample.ScatteredOmegaOneNatTail :=
    inferInstance
-- sigma-product-cantor-cube-powerset-reals
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals := inferInstance
-- sigma-product-cantor-cube-powerset-reals: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.sigmaProductCantorCube_cardLeTwoPowC
-- sigma-product-cantor-cube-powerset-reals: cardinality-at-most-c = false
example : ¬(Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals ≤ Cardinal.continuum) :=
    TopologyByExample.OpenProblemFrontierSpaces.sigmaProductCantorCube_not_cardLeC
-- sigma-product-cantor-cube-powerset-reals: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) :=
    TopologyByExample.OpenProblemSpacesMainClosures.sigmaProductCantorCube_not_completelyNormal
-- sigma-product-cantor-cube-powerset-reals: countable-chain-condition = true
example : ∀ S : Set (Set TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.OpenProblemFrontierSpaces.sigmaProductCantorCube_ccc
-- sigma-product-cantor-cube-powerset-reals: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals :=
    inferInstance
-- sigma-product-cantor-cube-powerset-reals: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) :=
    TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube.not_perfectlyNormalSpace_powerset
-- sigma-product-cantor-cube-powerset-reals: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals)) :=
    TopologyByExample.OpenProblemSpacesMainClosures.sigmaProductCantorCube_not_secondCategory
-- sigma-product-cantor-cube-powerset-reals: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals :=
    TopologyByExample.OpenProblemFrontierSpaces.sigmaCompact_powerset
-- sigma-product-cantor-cube-powerset-reals: t2 = true
example : T2Space TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals :=
    inferInstance
-- sigma-product-cantor-cube-powerset-reals: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) :=
    TopologyByExample.OpenProblemFrontierSpaces.sigmaProductCantorCube_not_weightLeC
-- sigma-product-cantor-cube-powerset-reals: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals :=
    TopologyByExample.BasicSeparation.sigmaProduct_zeroDimensional
-- sigma-product-cantor-cube-powerset-reals: density-at-most-c = false
example : ¬(TopologyByExample.Cardinals.density TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals ≤ Cardinal.continuum) :=
    not_le_of_gt ((Cardinal.cantor _).trans_le (TopologyByExample.Cardinals.Standard.sigmaPower_density))
-- sigma-product-cantor-cube-powerset-reals: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) :=
    mt TopologyByExample.Cardinals.density_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.sigmaPower_density))
-- sigma-product-cantor-cube-powerset-reals: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.sigmaPower_piCharacter))
-- sigma-product-cantor-cube-powerset-reals: gdelta-points = false
example : ¬(∀ x : TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals, IsGδ ({x} : Set TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.sigmaPower_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- sigma-product-cantor-cube-powerset-reals: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.sigmaPower_spread))
-- sigma-product-cantor-cube-powerset-reals: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.sigmaPower_size
-- Condition nonempty of sigma-product-cantor-cube-powerset-reals
example : Nonempty TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals :=
    ⟨⟨fun _ ↦ false, by change {i : Set ℝ | false = true}.Finite; simp⟩⟩
-- single-ultrafilter
noncomputable example : TopologicalSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) := inferInstance
-- single-ultrafilter: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    TopologyByExample.SingleUltrafilter.almostDiscreteSpace_hyperfilter
-- single-ultrafilter: anticompact = true
example : TopologyByExample.AnticompactSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    TopologyByExample.SingleUltrafilter.anticompactSpace_hyperfilter
-- single-ultrafilter: countable = true
example : Countable (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    inferInstance
-- single-ultrafilter: extremally-disconnected = true
example : ExtremallyDisconnected (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    TopologyByExample.SingleUltrafilter.extremallyDisconnected_hyperfilter
-- single-ultrafilter: totally-separated = true
example : TotallySeparatedSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    TopologyByExample.SingleUltrafilter.totallySeparatedSpace_hyperfilter
-- single-ultrafilter: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ))) :=
    TopologyByExample.SingleUltrafilter.not_weaklyLocallyCompactSpace_hyperfilter
-- single-ultrafilter: first-countable = false
example : ¬(FirstCountableTopology (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ))) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_hyperCharacter) TopologyByExample.Cardinals.Standard.single_character.ge))
-- Result single-ultrafilter/subspace-of-beta-n: A subspace of $\beta\mathbb{N}$
noncomputable example := @TopologyByExample.SingleUltrafilter.isEmbedding_toUltrafilter_hyperfilter
assert_standard_axioms TopologyByExample.SingleUltrafilter.isEmbedding_toUltrafilter_hyperfilter
-- Condition nonempty of single-ultrafilter
example : Nonempty (TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)) :=
    by nonempty_of_literal (TopologyByExample.SingleUltrafilter.not_weaklyLocallyCompactSpace_hyperfilter)
-- solomon-repeated-isolated-levels
noncomputable example : TopologicalSpace TopologyByExample.SolomonVariant.Space := inferInstance
-- solomon-repeated-isolated-levels: cardinality-c = true
example : Cardinal.mk TopologyByExample.SolomonVariant.Space = Cardinal.continuum :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantClosures.mk_eq_continuum
-- solomon-repeated-isolated-levels: completely-regular = true
example : CompletelyRegularSpace TopologyByExample.SolomonVariant.Space :=
    TopologyByExample.SolomonVariant.completelyRegularSpace
-- solomon-repeated-isolated-levels: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.SolomonVariant.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantClosures.not_ccc
-- solomon-repeated-isolated-levels: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonVariant.Space :=
    TopologyByExample.SolomonVariant.countablyMetacompactSpace
-- solomon-repeated-isolated-levels: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SolomonVariant.Space) :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantClosures.not_countablyParacompactSpace
-- solomon-repeated-isolated-levels: first-countable = true
example : FirstCountableTopology TopologyByExample.SolomonVariant.Space :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantClosures.firstCountableTopology
-- solomon-repeated-isolated-levels: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.SolomonVariant.Space) :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantClosures.not_metacompactSpace
-- solomon-repeated-isolated-levels: normal = false
example : ¬(NormalSpace TopologyByExample.SolomonVariant.Space) :=
    TopologyByExample.SolomonVariant.not_normalSpace
-- solomon-repeated-isolated-levels: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SolomonVariant.Space) :=
    TopologyByExample.MediumCluster5MainClosures.SolomonVariantClosures.not_pseudocompactSpace
-- solomon-repeated-isolated-levels: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.SolomonVariant.Space :=
    TopologyByExample.SolomonVariant.scatteredSpace
-- solomon-repeated-isolated-levels: t2 = true
example : T2Space TopologyByExample.SolomonVariant.Space :=
    TopologyByExample.SolomonVariant.t2Space
-- solomon-repeated-isolated-levels: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.SolomonVariant.Space :=
    TopologyByExample.SolomonVariant.totallySeparatedSpace
-- solomon-repeated-isolated-levels: zero-dimensional = false
example : ¬(ZeroDimensionalSpace TopologyByExample.SolomonVariant.Space) :=
    TopologyByExample.SolomonVariant.not_zeroDimensionalSpace
-- Condition nonempty of solomon-repeated-isolated-levels
example : Nonempty TopologyByExample.SolomonVariant.Space :=
    inferInstance
-- sorgenfrey-plane
noncomputable example : TopologicalSpace (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine) := inferInstance
-- sorgenfrey-plane: baire = true
example : BaireSpace (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.baireSpace_prod
-- sorgenfrey-plane: closed-discrete-continuum = true
example : ∃ s : Set (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.SorgenfreyLine.exists_closed_discrete_continuum_le_prod
-- sorgenfrey-plane: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.countablyMetacompactSpace_prod
-- sorgenfrey-plane: gdelta-space = true
example : TopologyByExample.GDeltaSpace (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine) :=
    TopologyByExample.SorgenfreyLine.gdeltaSpace_prod
-- sorgenfrey-plane: normal = false
example : ¬(NormalSpace (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine)) :=
    TopologyByExample.SorgenfreyLine.not_normalSpace_prod
-- sorgenfrey-plane: pseudonormal = false
example : ¬(TopologyByExample.PseudonormalSpace (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine)) :=
    TopologyByExample.SorgenfreyLine.not_pseudonormal_prod
-- sorgenfrey-plane: semimetrizable = false
example : ¬(TopologyByExample.Develop.Semi (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine)) :=
    TopologyByExample.Develop.sorgenfreyPlane
-- sorgenfrey-plane: sigma-locally-finite-network = false
example : ¬(TopologyByExample.SigmaLocallyFiniteNetwork (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine)) :=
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
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.SpecialLuzinSpace = Cardinal.aleph 1 :=
    (TopologyByExample.SpecialLuzinSpace.cardinalityContinuum required_pos_ch).trans required_pos_ch
-- special-luzin-set: cardinality-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.SpecialLuzinSpace = Cardinal.continuum :=
    TopologyByExample.SpecialLuzinSpace.cardinalityContinuum required_pos_ch
-- special-luzin-set: completely-metrizable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SpecialLuzinSpace) :=
    TopologyByExample.SpecialLuzinSpace.not_isCompletelyMetrizableSpace required_pos_ch
-- special-luzin-set: metrizable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.MetrizableSpace TopologyByExample.SpecialLuzinSpace :=
    TopologyByExample.SpecialLuzinSpace.metrizableSpace
-- special-luzin-set: omega-menger = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CoverGames.Wins .omega .fin .sequence TopologyByExample.SpecialLuzinSpace) :=
    TopologyByExample.ForbiddenTriples.special_luzin_not_omega_menger required_pos_ch
-- special-luzin-set: rothberger = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.SpecialLuzinSpace :=
    TopologyByExample.CoverGames.special_rothberger required_pos_ch
-- special-luzin-set: second-category = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬ IsMeagre (Set.univ : Set TopologyByExample.SpecialLuzinSpace) :=
    TopologyByExample.SpecialLuzinSpace.secondCategory required_pos_ch
-- special-luzin-set: second-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : SecondCountableTopology TopologyByExample.SpecialLuzinSpace :=
    TopologyByExample.SpecialLuzinSpace.secondCountableTopology
-- special-luzin-set: sigma-compact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(SigmaCompactSpace TopologyByExample.SpecialLuzinSpace) :=
    TopologyByExample.SpecialLuzinSpace.not_sigmaCompactSpace required_pos_ch
-- special-luzin-set: zero-dimensional = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.SpecialLuzinSpace :=
    TopologyByExample.SpecialLuzinSpace.zeroDimensionalSpace
-- Result special-luzin-set/construction: Luzin property
noncomputable example := @TopologyByExample.SpecialLuzinSpace.isLuzinSet
assert_standard_axioms TopologyByExample.SpecialLuzinSpace.isLuzinSet
-- Result special-luzin-set/full-sumset: Full sumset
noncomputable example := @TopologyByExample.SpecialLuzinSpace.full_sumset
assert_standard_axioms TopologyByExample.SpecialLuzinSpace.full_sumset
-- Condition nonempty of special-luzin-set
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty TopologyByExample.SpecialLuzinSpace :=
    TopologyByExample.SpecialLuzinSpace.nonempty required_pos_ch
-- Condition nontrivial of special-luzin-set
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial TopologyByExample.SpecialLuzinSpace :=
    TopologyByExample.SpecialLuzinSpace.nontrivial required_pos_ch
-- sum-finite-stars
noncomputable example : TopologicalSpace (TopologyByExample.OrbitArray.Point true) := inferInstance
-- sum-finite-stars: countable = true
example : Countable (TopologyByExample.OrbitArray.Point true) :=
    inferInstance
-- sum-finite-stars: finite-cantor-bendixson-rank = true
example : TopologyByExample.FiniteCantorBendixsonRankSpace (TopologyByExample.OrbitArray.Point true) :=
    TopologyByExample.OrbitArray.rank
-- sum-finite-stars: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OrbitArray.Point true)) :=
    TopologyByExample.OrbitArray.infinite_orbits
-- Condition nonempty of sum-finite-stars
example : Nonempty (TopologyByExample.OrbitArray.Point true) :=
    inferInstance
-- Condition nontrivial of sum-finite-stars
example : Nontrivial (TopologyByExample.OrbitArray.Point true) :=
    inferInstance
-- t2-cyclic-torsion-non-compact-open-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point := inferInstance
-- t2-cyclic-torsion-non-compact-open-space: abelian-homeomorphism-group = true
example : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.abelianHomeomorphismGroup
-- t2-cyclic-torsion-non-compact-open-space: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.not_compactOpenHomeoGroup
-- t2-cyclic-torsion-non-compact-open-space: countable-homeomorphism-group = true
example : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.countableHomeomorphismGroup
-- t2-cyclic-torsion-non-compact-open-space: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point) :=
    TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.not_finitelyManyOrbitsSpace
-- t2-cyclic-torsion-non-compact-open-space: t2 = true
example : T2Space TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.t2Space
-- t2-cyclic-torsion-non-compact-open-space: torsion-homeomorphism-group = true
example : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point :=
    TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.torsionHomeomorphismGroup
-- Condition nonempty of t2-cyclic-torsion-non-compact-open-space
example : Nonempty TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point :=
    inferInstance
-- Condition nontrivial of t2-cyclic-torsion-non-compact-open-space
example : Nontrivial TopologyByExample.Spaces.T2CyclicTorsionNonCompactOpenSpace.Point :=
    inferInstance
-- tadpole
noncomputable example : TopologicalSpace TopologyByExample.Tadpole := inferInstance
-- tadpole: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.asphericalSpace
-- tadpole: compact = true
example : CompactSpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.compactSpace
-- tadpole: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.cwComplexSpace
-- tadpole: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.dimAtMostOneSpace
-- tadpole: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.eulerCharacteristicZeroSpace
-- tadpole: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Tadpole) :=
    TopologyByExample.Tadpole.not_finiteFundamentalGroupSpace
-- tadpole: finitely-generated-fundamental-group = true
example : TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.finitelyGeneratedFundamentalGroupSpace
-- tadpole: finitely-generated-homology = true
example : TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.finitelyGeneratedHomologySpace
-- tadpole: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.finitelyManyOrbitsSpace
-- tadpole: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Tadpole) :=
    TopologyByExample.Tadpole.not_fixedPointProperty
-- tadpole: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.admitsHSpaceStructure
-- tadpole: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.Tadpole :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.tadpole_hasCountableDispersionSet
-- tadpole: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.homeomorphismFixedPointProperty
-- tadpole: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Tadpole) :=
    TopologyByExample.Tadpole.not_homogeneousSpace
-- tadpole: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.Tadpole :=
    inferInstance
-- tadpole: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.torsionFreeFundamentalGroupSpace
-- tadpole: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Tadpole :=
    TopologyByExample.Tadpole.torsionFreeHomologySpace
-- tadpole: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.Tadpole) :=
    TopologyByExample.Tadpole.not_trivialFirstHomologySpace
-- Condition nonempty of tadpole
example : Nonempty TopologyByExample.Tadpole :=
    inferInstance
-- tailed-figure-eight
noncomputable example : TopologicalSpace TopologyByExample.TailedFigureEight := inferInstance
-- tailed-figure-eight: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.TailedFigureEight) :=
    TopologyByExample.TailedFigureEight.not_abelianFundamentalGroupSpace
-- tailed-figure-eight: compact = true
example : CompactSpace TopologyByExample.TailedFigureEight :=
    TopologyByExample.TailedFigureEight.compactSpace
-- tailed-figure-eight: connected = true
example : PreconnectedSpace TopologyByExample.TailedFigureEight :=
    TopologyByExample.TailedFigureEight.preconnectedSpace
-- tailed-figure-eight: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.TailedFigureEight :=
    TopologyByExample.TailedFigureEight.cwComplexSpace
-- tailed-figure-eight: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace TopologyByExample.TailedFigureEight :=
    TopologyByExample.TailedFigureEight.dimAtMostOneSpace
-- tailed-figure-eight: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.TailedFigureEight :=
    TopologyByExample.TailedFigureEight.homeomorphismFixedPointProperty
-- Condition nonempty of tailed-figure-eight
example : Nonempty TopologyByExample.TailedFigureEight :=
    inferInstance
-- three-sphere-cylinder
noncomputable example : TopologicalSpace (TopologyByExample.ThreeSphere × unitInterval) := inferInstance
-- three-sphere-cylinder: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ThreeSphere × unitInterval)) :=
    TopologyByExample.Cylinders.threeSphere
-- tsaban-space
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.TsabanSpace := inferInstance
-- tsaban-space: hereditarily-lindelof = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : HereditarilyLindelofSpace TopologyByExample.TsabanSpace :=
    TopologyByExample.TsabanSpace.hereditarilyLindelofSpace required_pos_ch
-- tsaban-space: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space TopologyByExample.TsabanSpace :=
    inferInstance
-- tsaban-space: van-douwen-d-space = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.VanDouwenDSpace (TopologyByExample.TsabanSpace)) :=
    TopologyByExample.TsabanSpace.not_vanDouwenDSpace required_pos_ch
-- tsaban-space: zero-dimensional = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace TopologyByExample.TsabanSpace :=
    inferInstance
-- Condition nonempty of tsaban-space
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty TopologyByExample.TsabanSpace :=
    TopologyByExample.TsabanSpace.nonempty required_pos_ch
-- two-open-rigid-dendrites
noncomputable example : TopologicalSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) := inferInstance
-- two-open-rigid-dendrites: abelian-homeomorphism-group = true
example : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
    TopologyByExample.HomeoGroups.twoOpenRigidDendrites_abelian
-- two-open-rigid-dendrites: finite-homeomorphism-group = true
example : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
    TopologyByExample.HomeoGroups.twoOpenRigidDendrites_finiteHomeo
-- two-open-rigid-dendrites: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
    TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_hfpp
-- two-open-rigid-dendrites: rigid = false
example : ¬(TopologyByExample.RigidSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite)) :=
    TopologyByExample.HomeoGroups.twoOpenRigidDendrites_not_rigid
-- unit-interval
noncomputable example : TopologicalSpace unitInterval := inferInstance
-- unit-interval: abelian-homeomorphism-group = false
example : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) :=
    TopologyByExample.HomeoGroups.unitInterval_not_abelian
-- unit-interval: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace unitInterval :=
    TopologyByExample.injectivelyPathConnectedSpace_unitInterval
-- unit-interval: compact = true
example : CompactSpace unitInterval :=
    TopologyByExample.UnitInterval.compactSpace
-- unit-interval: contractible = true
example : ContractibleSpace unitInterval :=
    TopologyByExample.PolishSpaces.unitInterval_contractible
-- unit-interval: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) :=
    TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
-- unit-interval: countable-homeomorphism-group = false
example : ¬(TopologyByExample.CountableHomeomorphismGroup unitInterval) :=
    TopologyByExample.HomeoGroups.unitInterval_not_countableHomeo
-- unit-interval: cw-complex = true
example : TopologyByExample.CWComplexSpace unitInterval :=
    TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
-- unit-interval: dim-at-most-one = true
example : TopologyByExample.DimAtMostOneSpace unitInterval :=
    TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
-- unit-interval: embeddable-in-real-line = true
example : TopologyByExample.EmbeddableInRealLine unitInterval :=
    TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
-- unit-interval: finite = false
example : ¬(Finite unitInterval) :=
    @Infinite.not_finite _ TopologyByExample.UnitInterval.infinite
-- unit-interval: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace unitInterval :=
    TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
-- unit-interval: fixed-point-property = true
example : TopologyByExample.FixedPointProperty unitInterval :=
    TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
-- unit-interval: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure unitInterval :=
    TopologyByExample.CWManifolds.unitInterval_admitsHSpaceStructure
-- unit-interval: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace unitInterval) :=
    TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
-- unit-interval: linearly-orderable = true
example : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder :=
    TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
-- unit-interval: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace unitInterval :=
    TopologyByExample.locallyInjectivelyPathConnectedSpace_unitInterval
-- unit-interval: locally-half-line = true
example : TopologyByExample.LocalModels.Charts unitInterval (Set.Ici (0 : ℝ)) :=
    TopologyByExample.LocalModels.interval
-- unit-interval: metrizable = true
example : TopologicalSpace.MetrizableSpace unitInterval :=
    TopologyByExample.UnitInterval.metrizableSpace
-- unit-interval: punctiform = false
example : ¬(TopologyByExample.PunctiformSpace unitInterval) :=
    TopologyByExample.PolishSpaces.unitInterval_not_punctiform
-- unit-interval: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup unitInterval) :=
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
example : Nonempty unitInterval :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces00
