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
public import TopologyByExample.Cardinals.Bridges
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.CountableSpread
public import TopologyByExample.Cardinals.Sizes
public import TopologyByExample.Cardinals.StandardCountDuplicate
public import TopologyByExample.Cardinals.StandardCubeValues
public import TopologyByExample.Cardinals.StandardKhalimsky
public import TopologyByExample.Cardinals.StandardMoreOrdinals
public import TopologyByExample.Cardinals.StandardNovak
public import TopologyByExample.Cardinals.StandardNovakCharacter
public import TopologyByExample.Cardinals.StandardNovakPowers
public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Cardinals.StandardProducts
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.Cardinals.StandardRigidCube
public import TopologyByExample.Cardinals.StandardStoneDoubleCells
public import TopologyByExample.Cardinals.StandardStoneDoubleUniform
public import TopologyByExample.Cardinals.StandardStoneUniform
public import TopologyByExample.Cardinals.StandardTail
public import TopologyByExample.Cardinals.StandardTreeProducts
public import TopologyByExample.Cardinals.StandardWedge
public import TopologyByExample.ForbiddenTriples.Cardinals
public import TopologyByExample.ForbiddenTriples.LocalCharts
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.CoreOnePointTransfers
public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AffineHyperplanes
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.ArensHomeoFixed
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BasicSeparation
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.BranchVectors
public import TopologyByExample.Spaces.CWCylinderExamples
public import TopologyByExample.Spaces.CWGraphManifoldSticks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildPaired
public import TopologyByExample.Spaces.ClopenDispersionTree
public import TopologyByExample.Spaces.ClosedRealRayProperties
public import TopologyByExample.Spaces.ClosedRealRaySums
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteSuspension
public import TopologyByExample.Spaces.CofiniteWithDiscreteTail
public import TopologyByExample.Spaces.CohenModifiedPlank
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ColumnLimitGrid
public import TopologyByExample.Spaces.ColumnLimitProfile
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.CompactHausdorffBatch12SuslinFedorchuk77
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.CountableDenseExtensionBingExampleH
public import TopologyByExample.Spaces.DeletedDiameter
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoorPairs
public import TopologyByExample.Spaces.DoubleEndpointUS
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Spaces.ExtensionCardinality
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.HyperbolicRegion
public import TopologyByExample.Spaces.HyperbolicRegionProperties
public import TopologyByExample.Spaces.IncidenceBases
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IntegerShiftRigidSpace
public import TopologyByExample.Spaces.IntervalWithAbsorbingTails
public import TopologyByExample.Spaces.KhalimskyOmegaOneOpen
public import TopologyByExample.Spaces.KnasterNonUrysohnBouquet
public import TopologyByExample.Spaces.LargeBlockTrees
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LowerToronto
public import TopologyByExample.Spaces.MarkedWordSpace
public import TopologyByExample.Spaces.MillerCorkscrewAttachments
public import TopologyByExample.Spaces.MillerNyikosBlowUpSpaces
public import TopologyByExample.Spaces.MillerPowerBlowUps
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NestedInterval
public import TopologyByExample.Spaces.NoetherianTests
public import TopologyByExample.Spaces.NovakAccumulation
public import TopologyByExample.Spaces.NovakCompactSets
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakNotNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakPartition
public import TopologyByExample.Spaces.NovakProducts
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NovakScattered
public import TopologyByExample.Spaces.NovakSpace
public import TopologyByExample.Spaces.NovakSquare
public import TopologyByExample.Spaces.NovakTightness
public import TopologyByExample.Spaces.NyikosPart03
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OpenNatKhalimskyOmegaOne
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.PeriodicComponents
public import TopologyByExample.Spaces.PolBaire
public import TopologyByExample.Spaces.PolLocalMetric
public import TopologyByExample.Spaces.PolSpace
public import TopologyByExample.Spaces.PowerCardinalities
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.PuncturedRigidSquareSum
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.ReverseNatExtensionCantor
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.RigidTreeAttachment
public import TopologyByExample.Spaces.RigidTreeExamples
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.ScottArensBernsteinSpace
public import TopologyByExample.Spaces.SelectorTopology
public import TopologyByExample.Spaces.SimplifiedArensSquare
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.TwoPoleExtension
public import TopologyByExample.Spaces.UniformCorkscrewCone
public import TopologyByExample.Spaces.UniformUltrafilterDoubledCantor
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.UpperTopologyLexDirectSum
public import TopologyByExample.Spaces.WeakPPointDeletion
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.BingSupport
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BoundedMetricExamples
public import TopologyByExample.Theorems.BouquetClassicalProfiles
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWOrderedRegions
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CantorDoubleLimits
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ChainBases
public import TopologyByExample.Theorems.ClopenDispersionTreeDimension
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CollectionwisePairs
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CoverMorePara
public import TopologyByExample.Theorems.CoverMoreReal
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DeletedDiameterMetacompact
public import TopologyByExample.Theorems.DeletedDiscArcs
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedPlanes
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomogeneousMore
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KannanFan
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalMoreObstructions
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster4MainClosures
public import TopologyByExample.Theorems.MediumCluster5MainClosures
public import TopologyByExample.Theorems.MediumCluster6MainClosures
public import TopologyByExample.Theorems.MediumCluster7MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MiscMorePol
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleLimits
public import TopologyByExample.Theorems.NewHelperBaseMainClosures
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.OpenProblemSpacesMainClosures
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderMoreCozero
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrdinalCardinalityRemainder
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.PairVectors
public import TopologyByExample.Theorems.ParaIsolated
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PlankDiscreteEdges
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PositiveExtentExamples
public import TopologyByExample.Theorems.PowerGroups
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PuncturedPlane
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealLineIllustrations
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderOmegaOneTailBounded
public import TopologyByExample.Theorems.RightOrderOmegaOneTailClosures
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationQuotientProduct
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SimplifiedArensArcs
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpaceProperties.OpcSumNatHomeo
public import TopologyByExample.Theorems.SplittingNumber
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
public import TopologyByExample.Theorems.ThomasMetacompact
public import TopologyByExample.Theorems.TightMoreOrdinals
public import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical spaces, families, and values (shard 07)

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

namespace TopologyByExample.Generated.ContentCheck.Spaces07

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- affine-hyperplanes
noncomputable example : TopologicalSpace TopologyByExample.AffineHyperplanes.Space := inferInstance
-- affine-hyperplanes: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.AffineHyperplanes.Space) :=
    TopologyByExample.AffineHyperplanes.not_coherent
-- affine-hyperplanes: strongly-2-homogeneous = true
example : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.AffineHyperplanes.Space :=
    TopologyByExample.AffineHyperplanes.two
-- affine-hyperplanes: t1 = true
example : T1Space TopologyByExample.AffineHyperplanes.Space :=
    inferInstance
-- Result affine-hyperplanes/convergence: A sequence converging to every point of a line
noncomputable example := @TopologyByExample.AffineHyperplanes.tendsto_seq
assert_standard_axioms TopologyByExample.AffineHyperplanes.tendsto_seq
-- Result affine-hyperplanes/discrete-range: Discreteness of the perturbed sequence
noncomputable example := @TopologyByExample.AffineHyperplanes.discrete
assert_standard_axioms TopologyByExample.AffineHyperplanes.discrete
-- Condition nonempty of affine-hyperplanes
example : Nonempty TopologyByExample.AffineHyperplanes.Space :=
    inferInstance
-- Condition nontrivial of affine-hyperplanes
example : Nontrivial TopologyByExample.AffineHyperplanes.Space :=
    inferInstance
-- baire-space
noncomputable example : TopologicalSpace (ℕ → ℕ) := inferInstance
-- baire-space: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) :=
    TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
-- baire-space: cardinality-c = true
example : Cardinal.mk (ℕ → ℕ) = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.baire
-- baire-space: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) :=
    TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
-- baire-space: strongly-2-homogeneous = true
example : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ) :=
    TopologyByExample.HomeoGroups.baire_stronglyTwoHomogeneous
-- baire-space: strongly-locally-homogeneous = true
example : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) :=
    TopologyByExample.HomeoGroups.baire_slh
-- baire-space: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ)) :=
    TopologyByExample.HomeoGroups.baire_not_torsion
-- Result baire-space/integer-power: $\mathbb{Z}^{\mathbb{Z}}$ is homeomorphic to $\mathbb{N}^{\mathbb{N}}$
noncomputable example := @TopologyByExample.BaireSpace.nonempty_homeomorph_int_pi_int
assert_standard_axioms TopologyByExample.BaireSpace.nonempty_homeomorph_int_pi_int
-- Condition nonempty of baire-space
example : Nonempty (ℕ → ℕ) :=
    inferInstance
-- branch-vectors
noncomputable example : TopologicalSpace TopologyByExample.BranchVectors.Space := inferInstance
-- branch-vectors: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint TopologyByExample.BranchVectors.Space) :=
    TopologyByExample.BranchVectors.no_cut
-- branch-vectors: real-tvs-topology = true
example : TopologyByExample.RealVectorTopologySpace TopologyByExample.BranchVectors.Space :=
    TopologyByExample.BranchVectors.tvs
-- branch-vectors: t2 = true
example : T2Space TopologyByExample.BranchVectors.Space :=
    inferInstance
-- Result branch-vectors/cozero: Failure of cozero complementation under Martin's axiom at $\aleph_1$
noncomputable example := @TopologyByExample.BranchVectors.not_cozero
assert_standard_axioms TopologyByExample.BranchVectors.not_cozero
-- Condition nonempty of branch-vectors
example : Nonempty TopologyByExample.BranchVectors.Space :=
    inferInstance
-- Condition nontrivial of branch-vectors
example : Nontrivial TopologyByExample.BranchVectors.Space :=
    inferInstance
-- cantor-cube-omega-one
noncomputable example : TopologicalSpace TopologyByExample.CantorCubeOmegaOne.Space := inferInstance
-- cantor-cube-omega-one: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.boolPower_admitsTopologicalGroupStructure
-- Case 1 of cantor-cube-omega-one/cardinality-at-most-c: continuum-power-aleph-one → cardinality-at-most-c = true
example : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum) :=
    TopologyByExample.CantorCubeOmegaOne.cardinalityAtMostContinuum_of_two_pow_aleph_one
-- Case 2 of cantor-cube-omega-one/cardinality-at-most-c: ~continuum-power-aleph-one → cardinality-at-most-c = false
example : (¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum)) :=
    TopologyByExample.CantorCubeOmegaOne.not_cardinalityAtMostContinuum_of_two_pow_aleph_one_ne
-- Case 1 of cantor-cube-omega-one/cardinality-c: continuum-power-aleph-one → cardinality-c = true
example : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space = Cardinal.continuum) :=
    TopologyByExample.CardinalityOnlyMainClosures.cantorCubeOmegaOne_cardinalityContinuum_of_two_pow_aleph_one
-- Case 2 of cantor-cube-omega-one/cardinality-c: ~continuum-power-aleph-one → cardinality-c = false
example : (¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space = Cardinal.continuum)) :=
    TopologyByExample.CardinalityOnlyMainClosures.cantorCubeOmegaOne_not_cardinalityContinuum_of_two_pow_aleph_one_ne
-- cantor-cube-omega-one: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space < Cardinal.continuum) :=
    TopologyByExample.CardinalityOnlyMainClosures.cantorCubeOmegaOne_not_cardinalityLessThanContinuum
-- cantor-cube-omega-one: compact = true
example : CompactSpace TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.compactSpace
-- cantor-cube-omega-one: connected = false
example : ¬(PreconnectedSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
    TopologyByExample.CantorCubeOmegaOne.not_preconnectedSpace
-- Case 1 of cantor-cube-omega-one/contains-beta-nat: ch → contains-beta-nat = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space) :=
    TopologyByExample.CantorCubeOmegaOne.containsBetaNat_of_ch
-- Case 2 of cantor-cube-omega-one/contains-beta-nat: ~ch → contains-beta-nat = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space)) :=
    TopologyByExample.CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch
-- cantor-cube-omega-one: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CantorCubeOmegaOne.Space) :=
    TopologyByExample.ForbiddenTriples.cube_pi
-- cantor-cube-omega-one: dyadic = true
example : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.dyadicSpace
-- cantor-cube-omega-one: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.hasNontrivialConvergentSequence
-- cantor-cube-omega-one: metrizable = false
example : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
    TopologyByExample.CantorCubeOmegaOne.not_metrizableSpace
-- cantor-cube-omega-one: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.separableSpace
-- Case 1 of cantor-cube-omega-one/sequentially-compact: ~splitting-number-aleph-one → sequentially-compact = true
example : (¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) → (SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
    TopologyByExample.CantorCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one
-- Case 2 of cantor-cube-omega-one/sequentially-compact: splitting-number-aleph-one → sequentially-compact = false
example : (TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) → (¬(SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space)) :=
    TopologyByExample.CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one
-- cantor-cube-omega-one: t2 = true
example : T2Space TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.t2Space
-- cantor-cube-omega-one: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.weightAtMostContinuum
-- cantor-cube-omega-one: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.zeroDimensionalSpace
-- cantor-cube-omega-one: gdelta-points = false
example : ¬(∀ x : TopologyByExample.CantorCubeOmegaOne.Space, IsGδ ({x} : Set TopologyByExample.CantorCubeOmegaOne.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.cantorCubeOne_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- cantor-cube-omega-one: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.CantorCubeOmegaOne.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.cantorCubeOne_spread))
-- cantor-cube-omega-one: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.cantorCubeOne_tightness))
-- cantor-cube-omega-one: cardinality-aleph-one = false
example : ¬(Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space = Cardinal.aleph 1) :=
    ne_of_gt ((Cardinal.cantor _).trans_eq TopologyByExample.Cardinals.Standard.cantorCubeOne_size.symm)
-- Condition nonempty of cantor-cube-omega-one
example : Nonempty TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.nonempty
-- Condition nontrivial of cantor-cube-omega-one
example : Nontrivial TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.nontrivial
-- cantor-cube-two-to-c
noncomputable example : TopologicalSpace TopologyByExample.CantorCubeTwoToC.Space := inferInstance
-- cantor-cube-two-to-c: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeTwoToC.Space :=
    TopologyByExample.boolPower_admitsTopologicalGroupStructure
-- cantor-cube-two-to-c: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.CantorCubeTwoToC.Space) :=
    TopologyByExample.CantorCubeTwoToC.not_alphaFour
-- cantor-cube-two-to-c: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CardinalityOnlyMainClosures.cantorCubeTwoToC_not_cardinalityAtMostTwoToC
-- cantor-cube-two-to-c: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space :=
    TopologyByExample.CantorCubeTwoToC.containsBetaNat
-- cantor-cube-two-to-c: dyadic = true
example : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space :=
    TopologyByExample.CantorCubeTwoToC.dyadicSpace
-- cantor-cube-two-to-c: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) :=
    TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
-- cantor-cube-two-to-c: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space :=
    TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace
-- cantor-cube-two-to-c: density-at-most-c = true
example : TopologyByExample.Cardinals.density TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.cantorCubePower_density.le.trans (TopologyByExample.Cardinals.Standard.logPower_le_continuum)
-- cantor-cube-two-to-c: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
    mt TopologyByExample.Cardinals.density_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_logPower) TopologyByExample.Cardinals.Standard.cantorCubePower_density.ge))
-- cantor-cube-two-to-c: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CantorCubeTwoToC.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.cantorCubePower_piCharacter))
-- cantor-cube-two-to-c: gdelta-points = false
example : ¬(∀ x : TopologyByExample.CantorCubeTwoToC.Space, IsGδ ({x} : Set TopologyByExample.CantorCubeTwoToC.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.cantorCubePower_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- cantor-cube-two-to-c: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.CantorCubeTwoToC.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.cantorCubePower_spread))
-- cantor-cube-two-to-c: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.cantorCubePower_tightness))
-- Condition nonempty of cantor-cube-two-to-c
example : Nonempty TopologyByExample.CantorCubeTwoToC.Space :=
    TopologyByExample.CantorCubeTwoToC.nonempty
-- Condition nontrivial of cantor-cube-two-to-c
example : Nontrivial TopologyByExample.CantorCubeTwoToC.Space :=
    TopologyByExample.CantorCubeTwoToC.nontrivial
-- clopen-dispersion-tree
noncomputable example : TopologicalSpace TopologyByExample.ClopenDispersionTree.Space := inferInstance
-- clopen-dispersion-tree: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenDispersionTree.Space :=
    inferInstance
-- clopen-dispersion-tree: finite-dimensional = true
example : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClopenDispersionTree.Space :=
    TopologyByExample.ClopenDispersionTree.instFiniteDimensionalSpace
-- clopen-dispersion-tree: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.ClopenDispersionTree.Space :=
    inferInstance
-- clopen-dispersion-tree: second-countable = true
example : SecondCountableTopology TopologyByExample.ClopenDispersionTree.Space :=
    inferInstance
-- clopen-dispersion-tree: subsingleton = false
example : ¬(Subsingleton TopologyByExample.ClopenDispersionTree.Space) :=
    TopologyByExample.clopenDispersionTree_not_subsingleton
-- Result clopen-dispersion-tree/polish-binary-function-group: A Polish binary function group on the puncture
noncomputable example := @TopologyByExample.ClopenDispersionTree.polish_binary_function_group_puncture
assert_standard_axioms TopologyByExample.ClopenDispersionTree.polish_binary_function_group_puncture
-- Result clopen-dispersion-tree/puncture-clopen-pi-base: No countable clopen refinement family in the puncture
noncomputable example := @TopologyByExample.ClopenDispersionTree.puncture_no_countable_clopen_pi_base
assert_standard_axioms TopologyByExample.ClopenDispersionTree.puncture_no_countable_clopen_pi_base
-- Condition nonempty of clopen-dispersion-tree
example : Nonempty TopologyByExample.ClopenDispersionTree.Space :=
    inferInstance
-- Condition nontrivial of clopen-dispersion-tree
example : Nontrivial TopologyByExample.ClopenDispersionTree.Space :=
    inferInstance
-- cofinite-with-discrete-tail
noncomputable example : TopologicalSpace TopologyByExample.CofiniteWithDiscreteTail := inferInstance
-- cofinite-with-discrete-tail: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.CofiniteWithDiscreteTail.injectivelyPathConnectedSpace
-- cofinite-with-discrete-tail: cardinality-c = true
example : Cardinal.mk TopologyByExample.CofiniteWithDiscreteTail = Cardinal.continuum :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_card
-- cofinite-with-discrete-tail: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_coherentSpace
-- cofinite-with-discrete-tail: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
    TopologyByExample.CofiniteWithDiscreteTail.not_countablyMetacompactSpace
-- cofinite-with-discrete-tail: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.CofiniteWithDiscreteTail) :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_not_firstCountableTopology
-- cofinite-with-discrete-tail: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_frechetUrysohnSpace
-- cofinite-with-discrete-tail: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CofiniteWithDiscreteTail) :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_not_hasCountableDispersionSet
-- cofinite-with-discrete-tail: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.CofiniteWithDiscreteTail.preirreducibleSpace
-- cofinite-with-discrete-tail: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.CofiniteWithDiscreteTail.locallyInjectivelyPathConnectedSpace
-- cofinite-with-discrete-tail: locally-compact = true
example : LocallyCompactSpace TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_locallyCompactSpace
-- cofinite-with-discrete-tail: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.CofiniteWithDiscreteTail) :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_secondCategory
-- cofinite-with-discrete-tail: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_separableSpace
-- cofinite-with-discrete-tail: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_sigmaCompactSpace
-- cofinite-with-discrete-tail: t1 = true
example : T1Space TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.CofiniteWithDiscreteTail.t1Space
-- cofinite-with-discrete-tail: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CofiniteWithDiscreteTail) :=
    TopologyByExample.MultipleLimits.tail
-- Condition nonempty of cofinite-with-discrete-tail
example : Nonempty TopologyByExample.CofiniteWithDiscreteTail :=
    inferInstance
-- Condition nontrivial of cofinite-with-discrete-tail
example : Nontrivial TopologyByExample.CofiniteWithDiscreteTail :=
    inferInstance
-- cohen-modified-plank
noncomputable example : TopologicalSpace TopologyByExample.CohenModifiedPlank := inferInstance
-- cohen-modified-plank: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.CohenModifiedPlank = Cardinal.aleph 1 :=
    TopologyByExample.CohenModifiedPlank.cardinality
-- cohen-modified-plank: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.CohenModifiedPlank ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CohenModifiedPlank.cardinalityAtMostTwoToContinuum
-- cohen-modified-plank: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.CohenModifiedPlank ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.CohenModifiedPlank.cardinality
-- Case 1 of cohen-modified-plank/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.CohenModifiedPlank = Cardinal.continuum) :=
    TopologyByExample.CohenModifiedPlank.cardinalityContinuum_of_ch
-- Case 2 of cohen-modified-plank/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.CohenModifiedPlank = Cardinal.continuum)) :=
    TopologyByExample.CohenModifiedPlank.not_cardinalityContinuum_of_not_ch
-- Case 1 of cohen-modified-plank/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.CohenModifiedPlank < Cardinal.continuum)) :=
    TopologyByExample.CohenModifiedPlank.not_cardinalityLessThanContinuum_of_ch
-- Case 2 of cohen-modified-plank/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.CohenModifiedPlank < Cardinal.continuum) :=
    TopologyByExample.CohenModifiedPlank.cardinalityLessThanContinuum_of_not_ch
-- cohen-modified-plank: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.CohenModifiedPlank :=
    inferInstance
-- cohen-modified-plank: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.CohenModifiedPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CohenModifiedPlank.not_countableChainCondition
-- cohen-modified-plank: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_tight
-- cohen-modified-plank: countable = false
example : ¬(Countable TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_countable
-- cohen-modified-plank: countably-paracompact = true
example : TopologyByExample.CountablyParacompactSpace TopologyByExample.CohenModifiedPlank :=
    TopologyByExample.CohenModifiedPlank.countablyParacompactSpace
-- cohen-modified-plank: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_firstCountableTopology
-- cohen-modified-plank: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_fullyT4Space
-- cohen-modified-plank: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.CohenModifiedPlank :=
    TopologyByExample.CohenModifiedPlank.hasIsolatedPoint
-- cohen-modified-plank: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_metacompactSpace
-- cohen-modified-plank: monotonically-normal = true
example : TopologyByExample.MonotonicallyNormalSpace TopologyByExample.CohenModifiedPlank :=
    TopologyByExample.CohenModifiedPlank.monotoneNormal
-- cohen-modified-plank: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_perfectlyNormalSpace
-- cohen-modified-plank: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_pseudocompactSpace
-- cohen-modified-plank: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.CohenModifiedPlank :=
    TopologyByExample.CohenModifiedPlank.scatteredSpace
-- cohen-modified-plank: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_sequentiallyDiscreteSpace
-- cohen-modified-plank: strongly-collectionwise-normal = false
example : ¬(TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_strongCollectionwise
-- cohen-modified-plank: strongly-zero-dimensional = true
example : TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.CohenModifiedPlank :=
    TopologyByExample.CohenModifiedPlank.stronglyZeroDimensional
-- cohen-modified-plank: t2 = true
example : T2Space TopologyByExample.CohenModifiedPlank :=
    inferInstance
-- cohen-modified-plank: weakly-lindelof = false
example : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_weaklyLindelof
-- cohen-modified-plank: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_weaklyLocallyCompactSpace
-- cohen-modified-plank: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.CohenModifiedPlank :=
    inferInstance
-- cohen-modified-plank: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.CohenModifiedPlank :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_cohen.trans Cardinal.aleph_one_le_continuum)
-- cohen-modified-plank: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CohenModifiedPlank) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_cohen))
-- cohen-modified-plank: gdelta-points = false
example : ¬(∀ x : TopologyByExample.CohenModifiedPlank, IsGδ ({x} : Set TopologyByExample.CohenModifiedPlank)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.pseudocharacter_cohen)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- cohen-modified-plank: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.CohenModifiedPlank, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.extent_cohen))
-- Result cohen-modified-plank/cardinality: Cardinality of the modified ordinal plank
noncomputable example := @TopologyByExample.CohenModifiedPlank.cardinality
assert_standard_axioms TopologyByExample.CohenModifiedPlank.cardinality
-- Result cohen-modified-plank/countable-interior: Countable subsets below the top edge
noncomputable example := @TopologyByExample.CohenModifiedPlank.countable_interior_clopen_discrete
assert_standard_axioms TopologyByExample.CohenModifiedPlank.countable_interior_clopen_discrete
-- Result cohen-modified-plank/neighbourhoods: Clopen neighbourhoods
noncomputable example := @TopologyByExample.CohenModifiedPlank.exists_basic_subset
assert_standard_axioms TopologyByExample.CohenModifiedPlank.exists_basic_subset
-- Result cohen-modified-plank/top-edge: The closed ordinal top edge
noncomputable example := @TopologyByExample.CohenModifiedPlank.isClosedEmbedding_edge
assert_standard_axioms TopologyByExample.CohenModifiedPlank.isClosedEmbedding_edge
-- Condition nonempty of cohen-modified-plank
example : Nonempty TopologyByExample.CohenModifiedPlank :=
    inferInstance
-- Condition nontrivial of cohen-modified-plank
example : Nontrivial TopologyByExample.CohenModifiedPlank :=
    inferInstance
-- column-limit-grid
noncomputable example : TopologicalSpace TopologyByExample.ColumnLimitGrid := inferInstance
-- column-limit-grid: compact-open-basis = true
example : PrespectralSpace TopologyByExample.ColumnLimitGrid :=
    inferInstance
-- column-limit-grid: compact = false
example : ¬(CompactSpace TopologyByExample.ColumnLimitGrid) :=
    TopologyByExample.ColumnLimitGrid.not_compactSpace
-- column-limit-grid: countable = true
example : Countable TopologyByExample.ColumnLimitGrid :=
    inferInstance
-- column-limit-grid: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ColumnLimitGrid) :=
    TopologyByExample.MediumCluster10.columnLimitGrid_not_countablyParacompactSpace
-- column-limit-grid: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.ColumnLimitGrid) :=
    TopologyByExample.MediumCluster10.columnLimitGrid_not_extremallyDisconnected
-- column-limit-grid: first-countable = true
example : FirstCountableTopology TopologyByExample.ColumnLimitGrid :=
    inferInstance
-- column-limit-grid: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.ColumnLimitGrid) :=
    TopologyByExample.MediumCluster10.columnLimitGrid_not_locallyRelativelyCompactSpace
-- column-limit-grid: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.ColumnLimitGrid) :=
    TopologyByExample.ColumnLimitGrid.not_paracompactSpace
-- column-limit-grid: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.ColumnLimitGrid :=
    TopologyByExample.MediumCluster10.columnLimitGrid_pseudocompactSpace
-- column-limit-grid: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.ColumnLimitGrid :=
    TopologyByExample.ColumnLimitGrid.scatteredSpace
-- column-limit-grid: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ColumnLimitGrid) :=
    TopologyByExample.MediumCluster10.columnLimitGrid_not_semiregularSpace
-- column-limit-grid: t1 = true
example : T1Space TopologyByExample.ColumnLimitGrid :=
    inferInstance
-- column-limit-grid: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ColumnLimitGrid) :=
    TopologyByExample.ColumnLimitGrid.not_uniqueSequentialLimitsSpace
-- Condition nonempty of column-limit-grid
example : Nonempty TopologyByExample.ColumnLimitGrid :=
    inferInstance
-- Condition nontrivial of column-limit-grid
example : Nontrivial TopologyByExample.ColumnLimitGrid :=
    inferInstance
-- compact-ultrafilter-cantor
noncomputable example : TopologicalSpace TopologyByExample.CompactUltrafilterCantor := inferInstance
-- compact-ultrafilter-cantor: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.CompactUltrafilterCantor :=
    TopologyByExample.CompactUltrafilterCantor.biconnectedSpace
-- compact-ultrafilter-cantor: cardinality-c = true
example : Cardinal.mk TopologyByExample.CompactUltrafilterCantor = Cardinal.continuum :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_cardinal_eq
-- compact-ultrafilter-cantor: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.CompactUltrafilterCantor) :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_not_coherentSpace
-- compact-ultrafilter-cantor: compact = true
example : CompactSpace TopologyByExample.CompactUltrafilterCantor :=
    TopologyByExample.CompactUltrafilterCantor.compactSpace
-- compact-ultrafilter-cantor: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.CompactUltrafilterCantor :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_countablyTightSpace
-- compact-ultrafilter-cantor: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactUltrafilterCantor :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_hasCountableDispersionSet
-- compact-ultrafilter-cantor: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactUltrafilterCantor) :=
    TopologyByExample.CompactUltrafilterCantor.not_hasDispersionPoint
-- compact-ultrafilter-cantor: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.CompactUltrafilterCantor) :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_not_locallyCompactSpace
-- compact-ultrafilter-cantor: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.CompactUltrafilterCantor) :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_not_isMeagre_univ
-- compact-ultrafilter-cantor: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CompactUltrafilterCantor) :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_not_semiregularSpace
-- compact-ultrafilter-cantor: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.CompactUltrafilterCantor :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_separableSpace
-- compact-ultrafilter-cantor: sequential = false
example : ¬(SequentialSpace TopologyByExample.CompactUltrafilterCantor) :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_not_sequentialSpace
-- compact-ultrafilter-cantor: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.CompactUltrafilterCantor :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_seqCompactSpace
-- compact-ultrafilter-cantor: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CompactUltrafilterCantor) :=
    TopologyByExample.CompactUltrafilterCantor.not_stronglyConnectedSpace
-- compact-ultrafilter-cantor: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CompactUltrafilterCantor) :=
    TopologyByExample.CantorDoubleLimits.ultra
-- Condition nonempty of compact-ultrafilter-cantor
example : Nonempty TopologyByExample.CompactUltrafilterCantor :=
    inferInstance
-- Condition nontrivial of compact-ultrafilter-cantor
example : Nontrivial TopologyByExample.CompactUltrafilterCantor :=
    inferInstance
-- countable-dense-extension-bing-example-h
noncomputable example : TopologicalSpace TopologyByExample.CountableDenseExtensionBingExampleH.Space := inferInstance
-- countable-dense-extension-bing-example-h: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CountableDenseExtensionBingExampleH.Space) :=
    TopologyByExample.CountableDenseExtensionBingExampleH.not_countableDenseHomogeneousSpace
-- countable-dense-extension-bing-example-h: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight TopologyByExample.CountableDenseExtensionBingExampleH.Space :=
    TopologyByExample.CountableDenseExtensionBingExampleH.countablePiWeight
-- countable-dense-extension-bing-example-h: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CountableDenseExtensionBingExampleH.Space) :=
    TopologyByExample.CountableDenseExtensionBingExampleH.not_countablyTightSpace
-- countable-dense-extension-bing-example-h: gdelta-space = true
example : TopologyByExample.GDeltaSpace TopologyByExample.CountableDenseExtensionBingExampleH.Space :=
    TopologyByExample.CountableDenseExtensionBingExampleH.gDeltaSpace
-- countable-dense-extension-bing-example-h: k2-hausdorff = false
example : ¬(TopologyByExample.CompactTests.KTwoHausdorff TopologyByExample.CountableDenseExtensionBingExampleH.Space) :=
    TopologyByExample.CountableDenseExtensionBingExampleH.not_kTwoHausdorff
-- countable-dense-extension-bing-example-h: kc-space = false
example : ¬(TopologyByExample.KCSpace TopologyByExample.CountableDenseExtensionBingExampleH.Space) :=
    TopologyByExample.CountableDenseExtensionBingExampleH.not_kcSpace
-- countable-dense-extension-bing-example-h: t1 = true
example : T1Space TopologyByExample.CountableDenseExtensionBingExampleH.Space :=
    TopologyByExample.CountableDenseExtensionBingExampleH.t1Space
-- Condition nonempty of countable-dense-extension-bing-example-h
example : Nonempty TopologyByExample.CountableDenseExtensionBingExampleH.Space :=
    inferInstance
-- Condition nontrivial of countable-dense-extension-bing-example-h
example : Nontrivial TopologyByExample.CountableDenseExtensionBingExampleH.Space :=
    inferInstance
-- countable-power-novak-space
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.NovakSpace.Carrier) := inferInstance
-- countable-power-novak-space: countably-compact = false
example : ¬(CountablyCompactSpace (ℕ → TopologyByExample.NovakSpace.Carrier)) :=
    TopologyByExample.CorePowerTransfers.not_countablyCompactSpace_pi_nat_novak
-- countable-power-novak-space: limit-point-compact = false
example : ¬(∀ s : Set (ℕ → TopologyByExample.NovakSpace.Carrier), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.CorePowerTransfers.not_limitPointCompact_pi_nat_novak
-- countable-power-novak-space: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace (ℕ → TopologyByExample.NovakSpace.Carrier)) :=
    TopologyByExample.CorePowerTransfers.not_pseudocompactSpace_pi_nat_novak
-- countable-power-novak-space: cardinality-2-to-c = true
example : Cardinal.mk (ℕ → TopologyByExample.NovakSpace.Carrier) = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.novakPower_size
-- countable-power-novak-space: countable-spread = false
example : ¬(TopologyByExample.CountableSpread (ℕ → TopologyByExample.NovakSpace.Carrier)) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakPower_spread))
-- countable-power-novak-space: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.NovakSpace.Carrier)) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakPower_tightness))
-- countable-power-novak-space: gdelta-points = false
example : ¬(∀ x : (ℕ → TopologyByExample.NovakSpace.Carrier), IsGδ ({x} : Set (ℕ → TopologyByExample.NovakSpace.Carrier))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakPower_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- countable-power-novak-space: lindelof = false
example : ¬(LindelofSpace (ℕ → TopologyByExample.NovakSpace.Carrier)) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakPower_lindelofDegree))
-- countable-power-novak-space: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight (ℕ → TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.novakPower_piWeight (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- Condition nonempty of countable-power-novak-space
example : Nonempty (ℕ → TopologyByExample.NovakSpace.Carrier) :=
    inferInstance
-- deleted-diameter
noncomputable example : TopologicalSpace TopologyByExample.DeletedDiameter := inferInstance
-- deleted-diameter: baire = true
example : BaireSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.baireSpace
-- deleted-diameter: cardinality-c = true
example : Cardinal.mk TopologyByExample.DeletedDiameter = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.deletedDiameter
-- deleted-diameter: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.DeletedDiameter, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.DeletedDiameter.exists_closed_discrete_continuum_le
-- deleted-diameter: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.countablyMetacompactSpace
-- deleted-diameter: developable = false
example : ¬(TopologyByExample.Develop.Developable TopologyByExample.DeletedDiameter) :=
    TopologyByExample.Develop.diameter_not_dev
-- deleted-diameter: first-countable = true
example : FirstCountableTopology TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.firstCountableTopology
-- deleted-diameter: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DeletedDiameter) :=
    TopologyByExample.DeletedDiameter.not_fixedPointProperty
-- deleted-diameter: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DeletedDiameter) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.deletedDiameter_not_hasCountableDispersionSet
-- deleted-diameter: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint TopologyByExample.DeletedDiameter) :=
    TopologyByExample.CutMore.diameter
-- deleted-diameter: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiscPlane.homogeneous
-- deleted-diameter: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.locallyInjectivelyPathConnectedSpace
-- deleted-diameter: locally-metrizable = false
example : ¬(TopologyByExample.LocallyMetrizableSpace TopologyByExample.DeletedDiameter) :=
    TopologyByExample.LocalMore.diameter
-- deleted-diameter: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.pathPreconnectedSpace
-- deleted-diameter: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedDiameter) :=
    TopologyByExample.DeletedDiameter.not_pseudocompactSpace
-- deleted-diameter: semimetrizable = true
example : TopologyByExample.Develop.Semi TopologyByExample.DeletedDiameter :=
    TopologyByExample.Develop.diameter
-- deleted-diameter: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedDiameter) :=
    TopologyByExample.DeletedDiameter.not_semiregularSpace
-- deleted-diameter: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.separableSpace
-- deleted-diameter: strongly-choquet = true
example : TopologyByExample.StronglyChoquetSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.StronglyChoquetSpace.deletedDiameter
-- deleted-diameter: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.submetrizableSpace
-- Result deleted-diameter/finer-than-euclidean: The topology is finer than the Euclidean topology
noncomputable example := @TopologyByExample.DeletedDiameter.continuous_toPlane
assert_standard_axioms TopologyByExample.DeletedDiameter.continuous_toPlane
-- Result deleted-diameter/non-horizontal-lines: Lines that are not horizontal are continuous
noncomputable example := @TopologyByExample.DeletedDiameter.continuous_line
assert_standard_axioms TopologyByExample.DeletedDiameter.continuous_line
-- Result deleted-diameter/horizontal-lines-closed-discrete: Every horizontal line is closed, discrete and of cardinality continuum
noncomputable example := @TopologyByExample.DeletedDiameter.isClosed_isDiscrete_mk_horizontalLine
assert_standard_axioms TopologyByExample.DeletedDiameter.isClosed_isDiscrete_mk_horizontalLine
-- Condition nonempty of deleted-diameter
example : Nonempty TopologyByExample.DeletedDiameter :=
    inferInstance
-- double-cofinite-suspension
noncomputable example : TopologicalSpace (TopologyByExample.TwoPoleExtension TopologyByExample.CofiniteSuspension.Space) := inferInstance
-- double-cofinite-suspension: finitely-generated-homology = false
example : ¬(TopologyByExample.FinitelyGeneratedHomologySpace (TopologyByExample.TwoPoleExtension TopologyByExample.CofiniteSuspension.Space)) :=
    TopologyByExample.TwoPoleExtension.not_fg
-- Result double-cofinite-suspension/second-homology: Infinitely generated second homology
noncomputable example := @TopologyByExample.TwoPoleExtension.not_moduleFinite
assert_standard_axioms TopologyByExample.TwoPoleExtension.not_moduleFinite
-- Condition nonempty of double-cofinite-suspension
example : Nonempty (TopologyByExample.TwoPoleExtension TopologyByExample.CofiniteSuspension.Space) :=
    inferInstance
-- Condition nontrivial of double-cofinite-suspension
example : Nontrivial (TopologyByExample.TwoPoleExtension TopologyByExample.CofiniteSuspension.Space) :=
    inferInstance
-- duplicate-cofinite-point-coded-cylinder-space
noncomputable example : TopologicalSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) := inferInstance
-- Condition nonempty of duplicate-cofinite-point-coded-cylinder-space
example : Nonempty (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of duplicate-cofinite-point-coded-cylinder-space
example : Nontrivial (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- duplicate-countable-branch-space
noncomputable example : TopologicalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) := inferInstance
-- duplicate-countable-branch-space: second-countable = false
example : ¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
    mt TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.duplicateBranch_weight))
-- duplicate-countable-branch-space: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.duplicateBranch_piWeight)
-- Condition nonempty of duplicate-countable-branch-space
example : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of duplicate-countable-branch-space
example : Nontrivial (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- franklin-rajagopalan-initial
noncomputable example : TopologicalSpace TopologyByExample.FranklinRajagopalanInitial := inferInstance
-- Case 1 of franklin-rajagopalan-initial/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial
-- Case 2 of franklin-rajagopalan-initial/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.FranklinRajagopalanInitial = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial
-- Case 1 of franklin-rajagopalan-initial/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial
-- Case 2 of franklin-rajagopalan-initial/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial
-- franklin-rajagopalan-initial: countable-extent = true
example : ∀ s : Set TopologyByExample.FranklinRajagopalanInitial, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.FranklinRajagopalanInitial.countableExtent
-- Case 1 of franklin-rajagopalan-initial/countably-compact: tower-number-aleph-one → countably-compact = true
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (CountablyCompactSpace TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.countablyCompactSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-initial/countably-compact: ~tower-number-aleph-one → countably-compact = false
example : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(CountablyCompactSpace TopologyByExample.FranklinRajagopalanInitial)) :=
    TopologyByExample.FranklinRajagopalanInitial.not_countablyCompactSpace_of_towerNumber_ne
-- franklin-rajagopalan-initial: countably-paracompact = true
example : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instCountablyParacompactSpace
-- franklin-rajagopalan-initial: first-countable = true
example : FirstCountableTopology TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instFirstCountableTopology
-- franklin-rajagopalan-initial: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.not_fullyT4Space
-- Case 1 of franklin-rajagopalan-initial/limit-point-compact: tower-number-aleph-one → limit-point-compact = true
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (∀ s : Set TopologyByExample.FranklinRajagopalanInitial, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.FranklinRajagopalanInitial.limitPointCompact_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-initial/limit-point-compact: ~tower-number-aleph-one → limit-point-compact = false
example : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(∀ s : Set TopologyByExample.FranklinRajagopalanInitial, s.Infinite → ∃ x, AccPt x (𝓟 s))) :=
    TopologyByExample.FranklinRajagopalanInitial.not_limitPointCompact_of_towerNumber_ne
-- franklin-rajagopalan-initial: lindelof = false
example : ¬(LindelofSpace TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.not_lindelofSpace
-- franklin-rajagopalan-initial: normal = true
example : NormalSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instNormalSpace
-- franklin-rajagopalan-initial: perfectly-normal = false
example : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.not_perfectlyNormalSpace
-- Case 1 of franklin-rajagopalan-initial/pseudocompact: tower-number-aleph-one → pseudocompact = true
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (TopologyByExample.PseudocompactSpace TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.pseudocompactSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-initial/pseudocompact: ~tower-number-aleph-one → pseudocompact = false
example : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(TopologyByExample.PseudocompactSpace TopologyByExample.FranklinRajagopalanInitial)) :=
    TopologyByExample.FranklinRajagopalanInitial.not_pseudocompactSpace_of_towerNumber_ne
-- franklin-rajagopalan-initial: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instScatteredSpace
-- franklin-rajagopalan-initial: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instSeparableSpace
-- Case 1 of franklin-rajagopalan-initial/sequentially-compact: tower-number-aleph-one → sequentially-compact = true
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (SeqCompactSpace TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.seqCompactSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-initial/sequentially-compact: ~tower-number-aleph-one → sequentially-compact = false
example : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(SeqCompactSpace TopologyByExample.FranklinRajagopalanInitial)) :=
    TopologyByExample.FranklinRajagopalanInitial.not_seqCompactSpace_of_towerNumber_ne
-- franklin-rajagopalan-initial: t2 = true
example : T2Space TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instT2Space
-- franklin-rajagopalan-initial: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instWeaklyLocallyCompactSpace
-- franklin-rajagopalan-initial: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instZeroDimensionalSpace
-- Result franklin-rajagopalan-initial/open-in-whole-space: The initial part is open in the Franklin–Rajagopalan space
noncomputable example := @TopologyByExample.FranklinRajagopalan.isOpen_initialSet
assert_standard_axioms TopologyByExample.FranklinRajagopalan.isOpen_initialSet
-- Result franklin-rajagopalan-initial/indices-closed-copy-of-omega-one: The indices form a closed copy of $\omega_1$
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.isClosedEmbedding_indexPoint
assert_standard_axioms TopologyByExample.FranklinRajagopalanInitial.isClosedEmbedding_indexPoint
-- Result franklin-rajagopalan-initial/equals-whole-space-iff: The initial part is the whole space exactly when $\mathfrak{t} = \aleph_1$
noncomputable example := @TopologyByExample.FranklinRajagopalan.initialSet_eq_univ_iff
assert_standard_axioms TopologyByExample.FranklinRajagopalan.initialSet_eq_univ_iff
-- Result franklin-rajagopalan-initial/pseudo-intersection: If $\mathfrak{t} \ne \aleph_1$, an infinite set of natural numbers meets each $C_\alpha$, $\alpha < \omega_1$, in a finite set
noncomputable example := @TopologyByExample.FranklinRajagopalan.exists_infinite_forall_finite_inter_cotower
assert_standard_axioms TopologyByExample.FranklinRajagopalan.exists_infinite_forall_finite_inter_cotower
-- Result franklin-rajagopalan-initial/disjoint-closed-sets-one-bounded: Of two disjoint closed sets, one has bounded indices
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.exists_forall_le_of_disjoint
assert_standard_axioms TopologyByExample.FranklinRajagopalanInitial.exists_forall_le_of_disjoint
-- Result franklin-rajagopalan-initial/countable-sets-of-indices-compact-closure: Every countable set of indices has compact closure
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.isCompact_closure_image_indexPoint
assert_standard_axioms TopologyByExample.FranklinRajagopalanInitial.isCompact_closure_image_indexPoint
-- Result franklin-rajagopalan-initial/complete-normality-bound: If the space is completely normal, then $2^{\aleph_1} \le \mathfrak{c}$
noncomputable example := @TopologyByExample.FranklinRajagopalanInitial.two_pow_aleph_one_le_continuum
assert_standard_axioms TopologyByExample.FranklinRajagopalanInitial.two_pow_aleph_one_le_continuum
-- Result franklin-rajagopalan-initial/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial
assert_standard_axioms TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial
-- Condition nonempty of franklin-rajagopalan-initial
example : Nonempty TopologyByExample.FranklinRajagopalanInitial :=
    ⟨TopologyByExample.FranklinRajagopalanInitial.natPoint 0⟩
-- hyperbolic-region
noncomputable example : TopologicalSpace TopologyByExample.HyperbolicRegion := inferInstance
-- hyperbolic-region: cardinality-c = true
example : Cardinal.mk TopologyByExample.HyperbolicRegion = Cardinal.continuum :=
    TopologyByExample.HyperbolicRegion.cardinalityContinuum
-- hyperbolic-region: compact = false
example : ¬(CompactSpace TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.HyperbolicRegion.not_compactSpace
-- hyperbolic-region: connected = false
example : ¬(PreconnectedSpace TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.HyperbolicRegion.not_preconnectedSpace
-- hyperbolic-region: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.PolishSpaces.hyperbolicRegion_not_countableDenseHomogeneous
-- hyperbolic-region: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.HyperbolicRegion :=
    TopologyByExample.CWComplexes.hyperbolicRegion_cw
-- hyperbolic-region: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.PolishSpaces.hyperbolicRegion_not_dimAtMostOne
-- hyperbolic-region: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.PolishSpaces.hyperbolicRegion_not_embeddableInRealLine
-- hyperbolic-region: finite-dimensional = true
example : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HyperbolicRegion :=
    TopologyByExample.PolishSpaces.hyperbolicRegion_finiteDimensional
-- hyperbolic-region: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.PolishSpaces.hyperbolicRegion_not_hasCountableDispersionSet
-- hyperbolic-region: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.HyperbolicRegion.not_hasIsolatedPoint
-- hyperbolic-region: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.PolishSpaces.hyperbolicRegion_not_homogeneous
-- hyperbolic-region: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.HyperbolicRegion :=
    inferInstance
-- hyperbolic-region: locally-compact = true
example : LocallyCompactSpace TopologyByExample.HyperbolicRegion :=
    TopologyByExample.PolishSpaces.hyperbolicRegion_locallyCompact
-- hyperbolic-region: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.HyperbolicRegion :=
    inferInstance
-- hyperbolic-region: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.PolishSpaces.hyperbolicRegion_not_rigid
-- hyperbolic-region: second-countable = true
example : SecondCountableTopology TopologyByExample.HyperbolicRegion :=
    inferInstance
-- hyperbolic-region: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.HyperbolicRegion :=
    inferInstance
-- Result hyperbolic-region/closed-subset: The hyperbolic region is closed
noncomputable example := @TopologyByExample.HyperbolicRegion.isClosed_set
assert_standard_axioms TopologyByExample.HyperbolicRegion.isClosed_set
-- Result hyperbolic-region/nonclosed-projection: The first projection of the plane is not closed
noncomputable example := @TopologyByExample.HyperbolicRegion.not_isClosedMap_fst
assert_standard_axioms TopologyByExample.HyperbolicRegion.not_isClosedMap_fst
-- Result hyperbolic-region/product-homeomorphism: Straightening the hyperbolic boundary
noncomputable example := @TopologyByExample.HyperbolicRegion.productHomeomorph
assert_standard_axioms TopologyByExample.HyperbolicRegion.productHomeomorph
-- Condition nonempty of hyperbolic-region
example : Nonempty TopologyByExample.HyperbolicRegion :=
    inferInstance
-- Condition nontrivial of hyperbolic-region
example : Nontrivial TopologyByExample.HyperbolicRegion :=
    inferInstance
-- integer-punctured-plane
noncomputable example : TopologicalSpace TopologyByExample.IntegerPuncturedPlane.Space := inferInstance
-- integer-punctured-plane: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.IntegerPuncturedPlane.Space) :=
    TopologyByExample.IntegerPuncturedPlane.not_abelian
-- integer-punctured-plane: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.IntegerPuncturedPlane.Space :=
    TopologyByExample.IntegerPuncturedPlane.countableDimensional
-- integer-punctured-plane: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.IntegerPuncturedPlane.Space :=
    TopologyByExample.IntegerPuncturedPlane.embeds
-- integer-punctured-plane: finitely-generated-fundamental-group = false
example : ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.IntegerPuncturedPlane.Space) :=
    TopologyByExample.IntegerPuncturedPlane.not_fg
-- integer-punctured-plane: finitely-generated-homology = false
example : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.IntegerPuncturedPlane.Space) :=
    TopologyByExample.IntegerPuncturedPlane.not_fgHomology
-- integer-punctured-plane: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint TopologyByExample.IntegerPuncturedPlane.Space) :=
    TopologyByExample.IntegerPuncturedPlane.no_cut
-- integer-punctured-plane: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerPuncturedPlane.Space :=
    TopologyByExample.IntegerPuncturedPlane.pathConnected
-- integer-punctured-plane: strongly-locally-homogeneous = true
example : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.IntegerPuncturedPlane.Space :=
    TopologyByExample.IntegerPuncturedPlane.stronglyLocal
-- integer-punctured-plane: topological-manifold = true
example : TopologyByExample.LocalModels.Manifold false TopologyByExample.IntegerPuncturedPlane.Space :=
    TopologyByExample.IntegerPuncturedPlane.manifold
-- Result integer-punctured-plane/open: The integer-punctured plane is open
noncomputable example := @TopologyByExample.IntegerPuncturedPlane.isOpen_region
assert_standard_axioms TopologyByExample.IntegerPuncturedPlane.isOpen_region
-- Result integer-punctured-plane/fundamental-group-quotients: Every countable group occurs as a quotient
noncomputable example := @TopologyByExample.IntegerPuncturedPlane.quotient_group
assert_standard_axioms TopologyByExample.IntegerPuncturedPlane.quotient_group
-- Result integer-punctured-plane/free-quotient: A free quotient of infinite rank
noncomputable example := @TopologyByExample.IntegerPuncturedPlane.free_quotient
assert_standard_axioms TopologyByExample.IntegerPuncturedPlane.free_quotient
-- Condition nonempty of integer-punctured-plane
example : Nonempty TopologyByExample.IntegerPuncturedPlane.Space :=
    inferInstance
-- Condition nontrivial of integer-punctured-plane
example : Nontrivial TopologyByExample.IntegerPuncturedPlane.Space :=
    inferInstance
-- integer-shift-rigid-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.IntegerShiftRigidSpace.Point := inferInstance
-- integer-shift-rigid-space: countable-homeomorphism-group = true
example : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.IntegerShiftRigidSpace.Point :=
    TopologyByExample.Spaces.IntegerShiftRigidSpace.countableHomeomorphismGroup
-- integer-shift-rigid-space: t2 = true
example : T2Space TopologyByExample.Spaces.IntegerShiftRigidSpace.Point :=
    TopologyByExample.Spaces.IntegerShiftRigidSpace.t2Space
-- integer-shift-rigid-space: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.IntegerShiftRigidSpace.Point) :=
    TopologyByExample.Spaces.IntegerShiftRigidSpace.not_torsionHomeomorphismGroup
-- Condition nonempty of integer-shift-rigid-space
example : Nonempty TopologyByExample.Spaces.IntegerShiftRigidSpace.Point :=
    inferInstance
-- Condition nontrivial of integer-shift-rigid-space
example : Nontrivial TopologyByExample.Spaces.IntegerShiftRigidSpace.Point :=
    inferInstance
-- interval-with-absorbing-tails-xq
noncomputable example : TopologicalSpace TopologyByExample.IntervalAbsorbingTails := inferInstance
-- interval-with-absorbing-tails-xq: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.IntervalAbsorbingTails :=
    inferInstance
-- interval-with-absorbing-tails-xq: embedded-arc-connected = false
example : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntervalAbsorbingTails) :=
    TopologyByExample.IntervalAbsorbingTails.not_embeddedArcConnected
-- interval-with-absorbing-tails-xq: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.IntervalAbsorbingTails :=
    inferInstance
-- interval-with-absorbing-tails-xq: locally-embedded-arc-connected = false
example : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntervalAbsorbingTails) :=
    TopologyByExample.IntervalAbsorbingTails.not_locallyEmbeddedArcConnected
-- interval-with-absorbing-tails-xq: semi-hausdorff = true
example : TopologyByExample.SemiHausdorffSpace TopologyByExample.IntervalAbsorbingTails :=
    inferInstance
-- Condition nonempty of interval-with-absorbing-tails-xq
example : Nonempty TopologyByExample.IntervalAbsorbingTails :=
    inferInstance
-- irred-suslin-fedorchuk-77
noncomputable example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) := inferInstance
-- irred-suslin-fedorchuk-77: cardinality-at-most-c = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) ≤ Cardinal.continuum :=
    TopologyByExample.IrredSuslinFedorchuk77.cardinalityAtMostContinuum required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: cardinality-c = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.irredSuslinFedorchuk77_cardinalityContinuum required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: compact = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : CompactSpace (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.IrredSuslinFedorchuk77.compactSpace required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: completely-normal = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.IrredSuslinFedorchuk77.not_completelyNormalSpace required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: contains-beta-nat = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.IrredSuslinFedorchuk77.not_containsBetaNat required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: countable-chain-condition = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ∀ S : Set (Set (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.IrredSuslinFedorchuk77.ccc required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: countable-tightness = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.IrredSuslinFedorchuk77.not_countablyTightSpace required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: has-nontrivial-convergent-sequence = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.IrredSuslinFedorchuk77.not_hasNontrivialConvergentSequence required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: separable = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.IrredSuslinFedorchuk77.not_separableSpace required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: t2 = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : T2Space (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.IrredSuslinFedorchuk77.t2Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: weight-at-most-c = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.IrredSuslinFedorchuk77.weightAtMostContinuum required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: zero-dimensional = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.IrredSuslinFedorchuk77.zeroDimensionalSpace required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- Condition nonempty of irred-suslin-fedorchuk-77
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Nonempty (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.IrredSuslinFedorchuk77.nonempty required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- Condition nontrivial of irred-suslin-fedorchuk-77
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Nontrivial (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.IrredSuslinFedorchuk77.nontrivial required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- kannan-fan
noncomputable example : TopologicalSpace TopologyByExample.KannanFan.Space := inferInstance
-- kannan-fan: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.KannanFan.Space) :=
    TopologyByExample.KannanFan.not_alphaFour
-- kannan-fan: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.KannanFan.Space) :=
    TopologyByExample.KannanFan.not_coherent
-- kannan-fan: countable-endomorphisms = true
example : TopologyByExample.CountableEndomorphisms TopologyByExample.KannanFan.Space :=
    TopologyByExample.KannanFan.countableMaps
-- kannan-fan: t1 = true
example : T1Space TopologyByExample.KannanFan.Space :=
    inferInstance
-- kannan-fan: t2 = false
example : ¬(T2Space TopologyByExample.KannanFan.Space) :=
    TopologyByExample.KannanFan.not_t2
-- Condition nonempty of kannan-fan
example : Nonempty TopologyByExample.KannanFan.Space :=
    inferInstance
-- Condition nontrivial of kannan-fan
example : Nontrivial TopologyByExample.KannanFan.Space :=
    inferInstance
-- khalimsky-omega-one-open
noncomputable example : TopologicalSpace TopologyByExample.KhalimskyOmegaOneOpen := inferInstance
-- khalimsky-omega-one-open: connected = true
example : PreconnectedSpace TopologyByExample.KhalimskyOmegaOneOpen :=
    TopologyByExample.KhalimskyOmegaOneOpen.preconnectedSpace
-- khalimsky-omega-one-open: countably-compact = true
example : CountablyCompactSpace TopologyByExample.KhalimskyOmegaOneOpen :=
    TopologyByExample.KhalimskyOmegaOneOpen.countablyCompactSpace
-- khalimsky-omega-one-open: first-countable = true
example : FirstCountableTopology TopologyByExample.KhalimskyOmegaOneOpen :=
    TopologyByExample.KhalimskyOmegaOneOpen.firstCountableTopology
-- khalimsky-omega-one-open: lindelof = false
example : ¬(LindelofSpace TopologyByExample.KhalimskyOmegaOneOpen) :=
    TopologyByExample.KhalimskyOmegaOneOpen.not_lindelofSpace
-- khalimsky-omega-one-open: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOneOpen :=
    TopologyByExample.KhalimskyOmegaOneOpen.locallyConnectedSpace
-- khalimsky-omega-one-open: locally-relatively-compact = true
example : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.KhalimskyOmegaOneOpen :=
    TopologyByExample.KhalimskyOmegaOneOpen.locallyRelativelyCompactSpace
-- khalimsky-omega-one-open: r0 = false
example : ¬(R0Space TopologyByExample.KhalimskyOmegaOneOpen) :=
    TopologyByExample.KhalimskyOmegaOneOpen.not_r0Space
-- khalimsky-omega-one-open: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOneOpen :=
    TopologyByExample.KhalimskyOmegaOneOpen.scatteredSpace
-- khalimsky-omega-one-open: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.KhalimskyOmegaOneOpen = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_khalimskyOpen
-- khalimsky-omega-one-open: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.KhalimskyOmegaOneOpen), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.cellularity_khalimskyOpen))
-- Condition nonempty of khalimsky-omega-one-open
example : Nonempty TopologyByExample.KhalimskyOmegaOneOpen :=
    inferInstance
-- Condition nontrivial of khalimsky-omega-one-open
example : Nontrivial TopologyByExample.KhalimskyOmegaOneOpen :=
    inferInstance
-- knaster-bing-h-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterBingHBouquet := inferInstance
-- knaster-bing-h-bouquet: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.KnasterBingHBouquet ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.KnasterBingHBouquet.not_cardinality_atMost
-- knaster-bing-h-bouquet: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.KnasterBingHBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.KnasterBingHBouquet.not_countableChainCondition
-- knaster-bing-h-bouquet: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KnasterBingHBouquet) :=
    TopologyByExample.BingSupport.bouquet_not_tight
-- knaster-bing-h-bouquet: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.KnasterBingHBouquet) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.KnasterBingHBouquet.not_fullyT4Space
-- knaster-bing-h-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterBingHBouquet :=
    TopologyByExample.KnasterBingHBouquet.hasDispersionPoint
-- knaster-bing-h-bouquet: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterBingHBouquet) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.KnasterBingHBouquet.not_metacompactSpace
-- knaster-bing-h-bouquet: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.KnasterBingHBouquet) :=
    TopologyByExample.KnasterBingHBouquet.not_paracompactSpace
-- knaster-bing-h-bouquet: perfectly-normal = true
example : PerfectlyNormalSpace TopologyByExample.KnasterBingHBouquet :=
    TopologyByExample.KnasterBingHBouquet.perfectlyNormalSpace
-- knaster-bing-h-bouquet: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.KnasterBingHBouquet) :=
    TopologyByExample.BingSupport.bouquet_not_radial
-- knaster-bing-h-bouquet: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterBingHBouquet) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.KnasterBingHBouquet.secondCategory
-- knaster-bing-h-bouquet: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterBingHBouquet) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.KnasterBingHBouquet.not_sequentiallyDiscreteSpace
-- knaster-bing-h-bouquet: t2 = true
example : T2Space TopologyByExample.KnasterBingHBouquet :=
    TopologyByExample.KnasterBingHBouquet.t2Space
-- Condition nonempty of knaster-bing-h-bouquet
example : Nonempty TopologyByExample.KnasterBingHBouquet :=
    inferInstance
-- Condition nontrivial of knaster-bing-h-bouquet
example : Nontrivial TopologyByExample.KnasterBingHBouquet :=
    inferInstance
-- knaster-non-urysohn-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterNonUrysohnBouquet := inferInstance
-- knaster-non-urysohn-bouquet: baire = true
example : BaireSpace TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.BouquetClassical.non_baire
-- knaster-non-urysohn-bouquet: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.BouquetClassical.non_dim
-- knaster-non-urysohn-bouquet: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.KnasterNonUrysohnBouquet.countablyMetacompactSpace
-- knaster-non-urysohn-bouquet: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.KnasterNonUrysohnBouquet.hasDispersionPoint
-- knaster-non-urysohn-bouquet: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.BouquetClassical.non_sequence
-- knaster-non-urysohn-bouquet: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KnasterNonUrysohnBouquet) :=
    TopologyByExample.MediumCluster4MainClosures.KnasterNonUrysohnBouquetClosures.not_pseudocompactSpace
-- knaster-non-urysohn-bouquet: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterNonUrysohnBouquet) :=
    TopologyByExample.MediumCluster4MainClosures.KnasterNonUrysohnBouquetClosures.not_isMeagre_univ
-- knaster-non-urysohn-bouquet: second-countable = true
example : SecondCountableTopology TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.BouquetClassical.second
-- knaster-non-urysohn-bouquet: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.MediumCluster4MainClosures.KnasterNonUrysohnBouquetClosures.semiregularSpace
-- knaster-non-urysohn-bouquet: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterNonUrysohnBouquet) :=
    TopologyByExample.KnasterNonUrysohnBouquet.not_stronglyConnectedSpace
-- knaster-non-urysohn-bouquet: t2 = true
example : T2Space TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.KnasterNonUrysohnBouquet.t2Space
-- knaster-non-urysohn-bouquet: urysohn = false
example : ¬(T25Space TopologyByExample.KnasterNonUrysohnBouquet) :=
    TopologyByExample.KnasterNonUrysohnBouquet.not_t25Space
-- Condition nonempty of knaster-non-urysohn-bouquet
example : Nonempty TopologyByExample.KnasterNonUrysohnBouquet :=
    inferInstance
-- Condition nontrivial of knaster-non-urysohn-bouquet
example : Nontrivial TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.KnasterNonUrysohnBouquet.nontrivial
-- large-block-tree-power
noncomputable example : TopologicalSpace (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.Power) := inferInstance
-- large-block-tree-power: cardinality-2-to-c = true
example : Cardinal.mk (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.Power) = 2 ^ Cardinal.continuum :=
    TopologyByExample.LargeBlockTrees.power_size
-- large-block-tree-power: closed-discrete-continuum = true
example : ∃ s : Set (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.Power), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.LargeBlockTrees.power_discrete
-- large-block-tree-power: countable-sets-closed = true
example : TopologyByExample.CountableSetsClosed (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.Power) :=
    TopologyByExample.LargeBlockTrees.countable_closed
-- large-block-tree-power: cut-point-space = true
example : TopologyByExample.CutPointSpace (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.Power) :=
    TopologyByExample.LargeBlockTrees.cut
-- large-block-tree-power: density-at-most-c = false
example : ¬(TopologyByExample.Cardinals.density (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.Power) ≤ Cardinal.continuum) :=
    TopologyByExample.LargeBlockTrees.power_density
-- large-block-tree-power: meta-lindelof = false
example : ¬(TopologyByExample.MetaLindelofSpace (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.Power)) :=
    TopologyByExample.LargeBlockTrees.power_not_meta
-- large-block-tree-power: uniquely-homogeneous = true
example : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.Power) :=
    TopologyByExample.LargeBlockTrees.unique
-- large-block-tree-power: weakly-lindelof = false
example : ¬(TopologyByExample.WeaklyLindelofSpace (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.Power)) :=
    TopologyByExample.LargeBlockTrees.not_weak
-- Condition nonempty of large-block-tree-power
example : Nonempty (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.Power) :=
    inferInstance
-- Condition nontrivial of large-block-tree-power
example : Nontrivial (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.Power) :=
    inferInstance
-- lower-toronto
noncomputable example : TopologicalSpace TopologyByExample.LowerToronto.Space := inferInstance
-- lower-toronto: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.LowerToronto.Space) :=
    TopologyByExample.LowerToronto.not_coherent
-- lower-toronto: f-space = false
example : ¬(TopologyByExample.FSpace TopologyByExample.LowerToronto.Space) :=
    TopologyByExample.LowerToronto.not_f_space
-- lower-toronto: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.LowerToronto.Space :=
    TopologyByExample.LowerToronto.scattered
-- lower-toronto: t1 = true
example : T1Space TopologyByExample.LowerToronto.Space :=
    inferInstance
-- lower-toronto: toronto = true
example : TopologyByExample.TorontoSpace TopologyByExample.LowerToronto.Space :=
    TopologyByExample.LowerToronto.toronto
-- Result lower-toronto/finite-ordinals: Finite ordinals are isolated
noncomputable example := @TopologyByExample.LowerToronto.clopen_fin
assert_standard_axioms TopologyByExample.LowerToronto.clopen_fin
-- Result lower-toronto/convergence: Simultaneous limits of the finite ordinals
noncomputable example := @TopologyByExample.LowerToronto.tendsto_fin
assert_standard_axioms TopologyByExample.LowerToronto.tendsto_fin
-- Condition nonempty of lower-toronto
example : Nonempty TopologyByExample.LowerToronto.Space :=
    inferInstance
-- Condition nontrivial of lower-toronto
example : Nontrivial TopologyByExample.LowerToronto.Space :=
    inferInstance
-- marked-word-space
noncomputable example : TopologicalSpace TopologyByExample.MarkedWordSpace := inferInstance
-- marked-word-space: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.MarkedWordSpace) :=
    TopologyByExample.MarkedWordSpace.not_countablyMetacompactSpace
-- marked-word-space: pseudonormal = true
example : TopologyByExample.PseudonormalSpace TopologyByExample.MarkedWordSpace :=
    inferInstance
-- marked-word-space: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.MarkedWordSpace :=
    inferInstance
-- miller-deleted-rational-niemytzki-corkscrew-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) := inferInstance
-- miller-deleted-rational-niemytzki-corkscrew-attachment: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.biconnectedSpace required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: completely-regular = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.not_completelyRegularSpace required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: countably-metacompact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.countablyMetacompactSpace required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: countably-paracompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerDeletedRat_not_countablyParacompactSpace required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: first-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerDeletedRat_firstCountableTopology required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: functionally-hausdorff = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.functionallyHausdorffSpace required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerDeletedRat_hasCountableDispersionSet required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.not_hasDispersionPoint required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: pseudocompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerDeletedRat_not_pseudocompactSpace required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: regular = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : RegularSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.regularSpace required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerDeletedRat_separableSpace required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.t2Space required_pos_ch
-- Condition nonempty of miller-deleted-rational-niemytzki-corkscrew-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.nonempty required_pos_ch
-- Condition nontrivial of miller-deleted-rational-niemytzki-corkscrew-attachment
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.nontrivial required_pos_ch
-- miller-nyikos-urysohn-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-urysohn-blowup: biconnected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-urysohn-blowup: countably-metacompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-urysohn-blowup: first-countable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosUrysohnBlowUp.firstCountableTopology required_pos_diamond
-- miller-nyikos-urysohn-blowup: functionally-hausdorff = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.not_functionallyHausdorffSpace required_pos_diamond
-- miller-nyikos-urysohn-blowup: has-countable-dispersion-set = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosUrysohnBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-urysohn-blowup: has-dispersion-point = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-urysohn-blowup: lindelof = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosUrysohnBlowUp.not_lindelofSpace required_pos_diamond
-- miller-nyikos-urysohn-blowup: pseudocompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosUrysohnBlowUp.not_pseudocompactSpace required_pos_diamond
-- miller-nyikos-urysohn-blowup: regular = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(RegularSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.not_regularSpace required_pos_diamond
-- miller-nyikos-urysohn-blowup: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosUrysohnBlowUp.separableSpace required_pos_diamond
-- miller-nyikos-urysohn-blowup: strongly-connected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.not_stronglyConnectedSpace required_pos_diamond
-- miller-nyikos-urysohn-blowup: urysohn = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.t25Space required_pos_diamond
-- Condition nonempty of miller-nyikos-urysohn-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-urysohn-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.nontrivial required_pos_diamond
-- miller-power-deleted-corkscrew-blowup
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) := inferInstance
-- miller-power-deleted-corkscrew-blowup: biconnected = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.biconnectedSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: cardinality-c = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) = Cardinal.continuum) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.deletedCorkscrew_not_card_c required_pos_ch
-- miller-power-deleted-corkscrew-blowup: completely-regular = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyRegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.not_completelyRegularSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: countable-tightness = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.deletedCorkscrew_not_countablyTightSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: countably-metacompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.not_countablyMetacompactSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: functionally-hausdorff = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.functionallyHausdorffSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: has-countable-dispersion-set = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.deletedCorkscrew_hasCountableDispersionSet required_pos_ch
-- miller-power-deleted-corkscrew-blowup: has-dispersion-point = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.not_hasDispersionPoint required_pos_ch
-- miller-power-deleted-corkscrew-blowup: pseudocompact = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.deletedCorkscrew_not_pseudocompactSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: regular = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : RegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.regularSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: separable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.deletedCorkscrew_separableSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: sequentially-discrete = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.deletedCorkscrew_not_sequentiallyDiscreteSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.t2Space required_pos_ch
-- Condition nonempty of miller-power-deleted-corkscrew-blowup
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.nonempty required_pos_ch
-- Condition nontrivial of miller-power-deleted-corkscrew-blowup
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.nontrivial required_pos_ch
-- misra-subspace
noncomputable example : TopologicalSpace TopologyByExample.MisraSubspace := inferInstance
-- misra-subspace: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.MisraSubspace = Cardinal.aleph 1 :=
    TopologyByExample.MisraSubspace.cardinality
-- misra-subspace: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.MisraSubspace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.MisraSubspace.cardinality
-- misra-subspace: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.MisraSubspace ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.MisraSubspace.cardinality
-- Case 1 of misra-subspace/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.MisraSubspace = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.MisraSubspace.cardinality
-- Case 2 of misra-subspace/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.MisraSubspace = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.MisraSubspace.cardinality
-- Case 1 of misra-subspace/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.MisraSubspace < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.MisraSubspace.cardinality
-- Case 2 of misra-subspace/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.MisraSubspace < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.MisraSubspace.cardinality
-- misra-subspace: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.MisraSubspace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MisraSubspace.not_countableChainCondition
-- misra-subspace: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MisraSubspace) :=
    TopologyByExample.TailCleanup2MainClosures.misraSubspace_not_countablyTightSpace
-- misra-subspace: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraSubspace) :=
    TopologyByExample.MisraSubspace.not_countablyParacompactSpace
-- misra-subspace: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.MisraSubspace) :=
    TopologyByExample.MisraSubspace.not_extremallyDisconnected
-- misra-subspace: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.MisraSubspace :=
    inferInstance
-- misra-subspace: p-space = true
example : TopologyByExample.PSpace TopologyByExample.MisraSubspace :=
    inferInstance
-- misra-subspace: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.MisraSubspace) :=
    TopologyByExample.MisraSubspace.not_pseudocompactSpace
-- misra-subspace: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.MisraSubspace :=
    inferInstance
-- misra-subspace: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.MisraSubspace) :=
    TopologyByExample.MisraSubspace.not_semiregularSpace
-- misra-subspace: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.MisraSubspace :=
    inferInstance
-- Result misra-subspace/cardinality: Cardinality
noncomputable example := @TopologyByExample.MisraSubspace.cardinality
assert_standard_axioms TopologyByExample.MisraSubspace.cardinality
-- Condition nonempty of misra-subspace
example : Nonempty TopologyByExample.MisraSubspace :=
    inferInstance
-- moore-zfc-l-space
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace := inferInstance
-- moore-zfc-l-space: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.mooreZfcLSpace_cardLeTwoPowC
-- moore-zfc-l-space: compact = false
example : ¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace) :=
    TopologyByExample.BasicSeparation.mooreZfcLSpace_not_compact
-- moore-zfc-l-space: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace :=
    TopologyByExample.OpenProblemSpacesMainClosures.mooreZfcLSpace_frechetUrysohn
-- moore-zfc-l-space: hereditarily-lindelof = true
example : HereditarilyLindelofSpace TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace :=
    TopologyByExample.OpenProblemFrontierSpaces.mooreZfcLSpace_hereditarilyLindelof
-- moore-zfc-l-space: perfectly-normal = true
example : PerfectlyNormalSpace TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace :=
    TopologyByExample.OpenProblemFrontierSpaces.mooreZfcLSpace_perfectlyNormal
-- moore-zfc-l-space: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace) :=
    TopologyByExample.OpenProblemFrontierSpaces.mooreZfcLSpace_not_separable
-- moore-zfc-l-space: t2 = true
example : T2Space TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace :=
    TopologyByExample.BasicSeparation.mooreZfcLSpace_t2
-- moore-zfc-l-space: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace :=
    TopologyByExample.BasicSeparation.mooreZfcLSpace_zeroDimensional
-- Condition nonempty of moore-zfc-l-space
example : Nonempty TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace :=
    TopologyByExample.OpenProblemFrontierSpaces.mooreZfcLSpace_nonempty
-- nested-interval
noncomputable example : TopologicalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := inferInstance
-- nested-interval: countable = true
example : Countable (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
    by let : Countable (Topology.WithUpper ℕᵒᵈ) := Function.Injective.countable Topology.WithUpper.ofUpper.injective; infer_instance
-- Result nested-interval/interval-description: The nested interval topology on $(0, 1)$
noncomputable example := @TopologyByExample.nonempty_homeomorph_nestedIntervalTopology
assert_standard_axioms TopologyByExample.nonempty_homeomorph_nestedIntervalTopology
-- novak-space
noncomputable example : TopologicalSpace TopologyByExample.NovakSpace.Carrier := inferInstance
-- novak-space: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.NovakSpace.Carrier :=
    TopologyByExample.NovakSpace.anticompactSpace
-- novak-space: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.NovakSpace.Carrier = 2 ^ Cardinal.continuum :=
    TopologyByExample.NovakSpace.cardinal_carrier
-- novak-space: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.NovakSpace.Carrier ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.NovakSpace.cardinalityAtMostTwoToContinuum
-- novak-space: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier = Cardinal.continuum) :=
    TopologyByExample.NovakSpace.not_cardinalityContinuum
-- novak-space: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier < Cardinal.continuum) :=
    TopologyByExample.NovakSpace.not_cardinalityLessThanContinuum
-- novak-space: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.NovakSpace.not_completelyNormalSpace
-- novak-space: completely-regular = true
example : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier :=
    inferInstance
-- novak-space: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.NovakSpace.not_countableSpread
-- novak-space: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.NovakSpace.not_countablyTightSpace
-- novak-space: countably-compact = true
example : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier :=
    inferInstance
-- novak-space: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier :=
    TopologyByExample.NovakSpace.extremallyDisconnected
-- novak-space: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.NovakSpace.Carrier :=
    TopologyByExample.NovakSpace.hasIsolatedPoint
-- novak-space: normal = false
example : ¬(NormalSpace TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.NovakSpace.not_normalSpace
-- novak-space: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.NovakSpace.not_scatteredSpace
-- novak-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.NovakSpace.Carrier :=
    TopologyByExample.NovakSpace.separableSpace
-- novak-space: sequentially-compact = false
example : ¬(SeqCompactSpace TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.NovakSpace.not_seqCompactSpace
-- novak-space: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.NovakSpace.not_sigmaCompactSpace
-- novak-space: t2 = true
example : T2Space TopologyByExample.NovakSpace.Carrier :=
    inferInstance
-- novak-space: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
-- novak-space: gdelta-points = false
example : ¬(∀ x : TopologyByExample.NovakSpace.Carrier, IsGδ ({x} : Set TopologyByExample.NovakSpace.Carrier)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novak_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- novak-space: lindelof = false
example : ¬(LindelofSpace TopologyByExample.NovakSpace.Carrier) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novak_lindelofDegree))
-- novak-space: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight TopologyByExample.NovakSpace.Carrier :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.novak_piWeight (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- Result novak-space/cardinality: Cardinality of Novak’s space
noncomputable example := @TopologyByExample.NovakSpace.cardinal_carrier
assert_standard_axioms TopologyByExample.NovakSpace.cardinal_carrier
-- Result novak-space/compact-subsets: Compact subsets are finite
noncomputable example := @TopologyByExample.NovakSpace.finite_of_isCompact
assert_standard_axioms TopologyByExample.NovakSpace.finite_of_isCompact
-- Result novak-space/discrete-subspace: A discrete subspace of cardinality continuum
noncomputable example := @TopologyByExample.NovakSpace.exists_discrete_continuum
assert_standard_axioms TopologyByExample.NovakSpace.exists_discrete_continuum
-- Result novak-space/novak-terasaka-pair: The Novák–Terasaka pair
noncomputable example := @TopologyByExample.NovakSpace.exists_countablyCompact_pair
assert_standard_axioms TopologyByExample.NovakSpace.exists_countablyCompact_pair
-- Result novak-space/partition: A partition of the Stone–Čech remainder
noncomputable example := @TopologyByExample.NovakSpace.partition_selection
assert_standard_axioms TopologyByExample.NovakSpace.partition_selection
-- Result novak-space/selection: Size of the eligible sets
noncomputable example := @TopologyByExample.NovakAccumulation.cardinal_eligible
assert_standard_axioms TopologyByExample.NovakAccumulation.cardinal_eligible
-- Result novak-space/square: The square is not countably compact
noncomputable example := @TopologyByExample.NovakSpace.not_countablyCompactSpace_square
assert_standard_axioms TopologyByExample.NovakSpace.not_countablyCompactSpace_square
-- Result novak-space/square-not-pseudocompact: The square is not pseudocompact
noncomputable example := @TopologyByExample.NovakSpace.not_pseudocompactSpace_square
assert_standard_axioms TopologyByExample.NovakSpace.not_pseudocompactSpace_square
-- Condition nonempty of novak-space
example : Nonempty TopologyByExample.NovakSpace.Carrier :=
    inferInstance
-- nyikos-arc-space
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.NyikosArcSpace required_pos_diamond) := inferInstance
-- nyikos-arc-space: cardinality-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.NyikosArcSpace required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.NyikosArcSpace.cardinality_continuum required_pos_diamond
-- nyikos-arc-space: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosArcSpace required_pos_diamond) :=
    inferInstance
-- nyikos-arc-space: connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.NyikosArcSpace required_pos_diamond) :=
    inferInstance
-- nyikos-arc-space: countable-chain-condition = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.NyikosArcSpace required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.NyikosArcSpace.not_ccc required_pos_diamond
-- nyikos-arc-space: countably-metacompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace required_pos_diamond)) :=
    by exact TopologyByExample.NyikosArcSpace.not_countablyMetacompactSpace required_pos_diamond
-- nyikos-arc-space: frechet-urysohn = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.NyikosArcSpace required_pos_diamond)) :=
    TopologyByExample.NyikosArcSpace.not_frechetUrysohnSpace required_pos_diamond
-- nyikos-arc-space: has-countable-dispersion-set = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.NyikosArcSpace required_pos_diamond)) :=
    TopologyByExample.NyikosArcSpace.not_hasCountableDispersionSet required_pos_diamond
-- nyikos-arc-space: locally-path-connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace required_pos_diamond) :=
    inferInstance
-- nyikos-arc-space: locally-relatively-compact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.NyikosArcSpace required_pos_diamond)) :=
    TopologyByExample.NyikosArcSpace.not_locallyRelativelyCompactSpace required_pos_diamond
-- nyikos-arc-space: second-category = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.NyikosArcSpace required_pos_diamond)) :=
    TopologyByExample.NyikosArcSpace.not_isMeagre_univ required_pos_diamond
-- nyikos-arc-space: sequential = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace (TopologyByExample.NyikosArcSpace required_pos_diamond) :=
    TopologyByExample.NyikosArcSpace.sequentialSpace required_pos_diamond
-- nyikos-arc-space: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosArcSpace required_pos_diamond) :=
    inferInstance
-- Condition nonempty of nyikos-arc-space
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.NyikosArcSpace required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of nyikos-arc-space
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.NyikosArcSpace required_pos_diamond) :=
    inferInstance
-- omega-one-plus-one
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.OmegaOne) := inferInstance
-- omega-one-plus-one: alpha-1 = true
example : TopologyByExample.Alpha.Space .one (OnePoint TopologyByExample.OmegaOne) :=
    TopologyByExample.Alpha.ordinal
-- omega-one-plus-one: cardinality-at-most-c = true
example : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
-- omega-one-plus-one: hereditarily-realcompact = false
example : ¬(TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
    TopologyByExample.OmegaOnePlusOne.not_hereditarilyRealcompact
-- omega-one-plus-one: linearly-orderable = true
example : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder :=
    TopologyByExample.OmegaOnePlusOne.linearlyOrderable
-- omega-one-plus-one: ordinal-space = true
example : TopologyByExample.OrdinalTopologySpace (OnePoint TopologyByExample.OmegaOne) :=
    TopologyByExample.OmegaOnePlusOne.ordinalTopology
-- omega-one-plus-one: sequential = false
example : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) :=
    TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
-- omega-one-plus-one: strategically-rothberger = true
example : TopologyByExample.CoverGames.Wins .point .one .history (OnePoint TopologyByExample.OmegaOne) :=
    TopologyByExample.CoverGames.ordinal
-- omega-one-plus-one: well-based = true
example : TopologyByExample.RadialMore.WellBased (OnePoint TopologyByExample.OmegaOne) :=
    TopologyByExample.RadialMore.omega
-- omega-one-plus-one: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_omegaOnePlusOne.trans Cardinal.aleph_one_le_continuum)
-- omega-one-plus-one: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter (OnePoint TopologyByExample.OmegaOne)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_omegaOnePlusOne))
-- Result omega-one-plus-one/ordinal-space: The space is the ordinal space $\omega_1 + 1$
noncomputable example := @TopologyByExample.OmegaOnePlusOne.exists_homeomorph_Iic
assert_standard_axioms TopologyByExample.OmegaOnePlusOne.exists_homeomorph_Iic
-- Result omega-one-plus-one/extension: Continuous maps on $\omega_1$ into compact Hausdorff spaces extend
noncomputable example := @TopologyByExample.OmegaOnePlusOne.exists_continuous_extension
assert_standard_axioms TopologyByExample.OmegaOnePlusOne.exists_continuous_extension
-- Result omega-one-plus-one/stone-cech: The space is the Stone–Čech compactification of $\omega_1$
noncomputable example := @TopologyByExample.OmegaOnePlusOne.exists_homeomorph_stoneCech
assert_standard_axioms TopologyByExample.OmegaOnePlusOne.exists_homeomorph_stoneCech
-- Condition nonempty of omega-one-plus-one
example : Nonempty (OnePoint TopologyByExample.OmegaOne) :=
    inferInstance
-- Condition nontrivial of omega-one-plus-one
example : Nontrivial (OnePoint TopologyByExample.OmegaOne) :=
    inferInstance
-- omega-one-plus-one-doubled-endpoint
noncomputable example : TopologicalSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint := inferInstance
-- omega-one-plus-one-doubled-endpoint: basically-disconnected = false
example : ¬(TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_basic
-- omega-one-plus-one-doubled-endpoint: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- omega-one-plus-one-doubled-endpoint: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- omega-one-plus-one-doubled-endpoint: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- Case 1 of omega-one-plus-one-doubled-endpoint/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- Case 2 of omega-one-plus-one-doubled-endpoint/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- Case 1 of omega-one-plus-one-doubled-endpoint/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- Case 2 of omega-one-plus-one-doubled-endpoint/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- omega-one-plus-one-doubled-endpoint: closed-retracts = false
example : ¬(TopologyByExample.ClosedRetracts TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.WithOrigins.not_closedRetracts
-- omega-one-plus-one-doubled-endpoint: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_coherentSpace
-- omega-one-plus-one-doubled-endpoint: compact = true
example : CompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.compactSpace
-- omega-one-plus-one-doubled-endpoint: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.OmegaOnePlusOneDoubledEndpoint), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_countableChainCondition
-- omega-one-plus-one-doubled-endpoint: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_countablyTightSpace
-- omega-one-plus-one-doubled-endpoint: cozero-complemented = true
example : TopologyByExample.CozeroComplementedSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.CozeroMore.doubleOrdinal
-- omega-one-plus-one-doubled-endpoint: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_extremallyDisconnected
-- omega-one-plus-one-doubled-endpoint: finite-cantor-bendixson-rank = false
example : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_finiteRank
-- omega-one-plus-one-doubled-endpoint: hereditarily-paracompact = false
example : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.CoverMore.endpoint
-- omega-one-plus-one-doubled-endpoint: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.locallyCompactSpace
-- omega-one-plus-one-doubled-endpoint: locally-orderable = true
example : TopologyByExample.LocallyOrderableSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.LocalOrder.doubled
-- omega-one-plus-one-doubled-endpoint: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.scatteredSpace
-- omega-one-plus-one-doubled-endpoint: semi-hausdorff = false
example : ¬(TopologyByExample.SemiHausdorffSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_semiHausdorff
-- omega-one-plus-one-doubled-endpoint: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_semiregularSpace
-- omega-one-plus-one-doubled-endpoint: sequential = false
example : ¬(SequentialSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_sequentialSpace
-- omega-one-plus-one-doubled-endpoint: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.seqCompactSpace
-- omega-one-plus-one-doubled-endpoint: strategically-rothberger = true
example : TopologyByExample.CoverGames.Wins .point .one .history TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.CoverGames.doubled
-- omega-one-plus-one-doubled-endpoint: strongly-zero-dimensional = true
example : TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.stronglyZeroDimensional
-- omega-one-plus-one-doubled-endpoint: subparacompact = false
example : ¬(TopologyByExample.SubparacompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_subparacompact
-- omega-one-plus-one-doubled-endpoint: t1 = true
example : T1Space TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.t1Space
-- omega-one-plus-one-doubled-endpoint: unique-sequential-limits = true
example : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.uniqueSequentialLimitsSpace
-- omega-one-plus-one-doubled-endpoint: well-based = true
example : TopologyByExample.RadialMore.WellBased TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.RadialMore.doubled
-- omega-one-plus-one-doubled-endpoint: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_doubledEndpoint.trans Cardinal.aleph_one_le_continuum)
-- omega-one-plus-one-doubled-endpoint: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_doubledEndpoint))
-- Result omega-one-plus-one-doubled-endpoint/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
assert_standard_axioms TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- Condition nonempty of omega-one-plus-one-doubled-endpoint
example : Nonempty TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    inferInstance
-- omega-one-tail-bernstein
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailBernstein := inferInstance
-- omega-one-tail-bernstein: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.OmegaOneTailBernstein.not_injectivelyPathConnectedSpace
-- omega-one-tail-bernstein: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.OmegaOneTailBernstein.not_biconnectedSpace
-- omega-one-tail-bernstein: cardinality-c = true
example : Cardinal.mk TopologyByExample.OmegaOneTailBernstein = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Bernstein.card_c
-- omega-one-tail-bernstein: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Bernstein.coherent
-- omega-one-tail-bernstein: compact = false
example : ¬(CompactSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.OmegaOneTailBernstein.not_compactSpace
-- omega-one-tail-bernstein: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OmegaOneTailBernstein.completelyNormalSpace
-- omega-one-tail-bernstein: contractible = true
example : ContractibleSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-bernstein: countably-compact = true
example : CountablyCompactSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OmegaOneTailBernstein.countablyCompactSpace
-- omega-one-tail-bernstein: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-bernstein: first-countable = true
example : FirstCountableTopology TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Bernstein.firstCountable
-- omega-one-tail-bernstein: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-bernstein: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-bernstein: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-bernstein: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Bernstein.not_locallyCompact
-- omega-one-tail-bernstein: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OmegaOneTailBernstein.locallyConnectedSpace
-- omega-one-tail-bernstein: locally-path-connected = false
example : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.OmegaOneTailBernstein.not_locallyPathConnectedSpace
-- omega-one-tail-bernstein: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-bernstein: omega-bounded = false
example : ¬(∀ s : Set TopologyByExample.OmegaOneTailBernstein, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-bernstein: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.OmegaOneTailBernstein.not_scatteredSpace
-- omega-one-tail-bernstein: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailBernstein)) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Bernstein.not_secondCategory
-- omega-one-tail-bernstein: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-bernstein: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Bernstein.separable
-- omega-one-tail-bernstein: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-bernstein: t0 = true
example : T0Space TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OmegaOneTailBernstein.t0Space
-- omega-one-tail-bernstein: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OmegaOneTailBernstein.ultraconnectedSpace
-- omega-one-tail-bernstein: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-bernstein: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_secondCountable.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-bernstein: hereditarily-separable = true
example : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-bernstein
example : Nonempty TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OmegaOneTailBernstein.nonempty
-- Condition nontrivial of omega-one-tail-bernstein
example : Nontrivial TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OmegaOneTailBernstein.nontrivial
-- opc-discrete-naturals-plus-discrete-naturals
noncomputable example : TopologicalSpace (OnePoint ℕ ⊕ ℕ) := inferInstance
-- opc-discrete-naturals-plus-discrete-naturals: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ)) :=
    TopologyByExample.OpenProblemSpaceProperties.onePointNat_sum_nat_not_compactOpenHomeoGroup
-- opc-discrete-naturals-plus-discrete-naturals: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ) :=
    TopologyByExample.SpaceProperties.OpcSumNatHomeo.finitelyManyOrbitsSpace
-- opc-discrete-naturals-plus-discrete-naturals: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ) :=
    TopologyByExample.SpaceProperties.OpcSumNatHomeo.homeomorphismFixedPointProperty
-- opc-discrete-naturals-plus-discrete-naturals: open-orbits = false
example : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ)) :=
    TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_openOrbitsSpace
-- opc-discrete-naturals-plus-discrete-naturals: strongly-locally-homogeneous = false
example : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
    TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_stronglyLocallyHomogeneousSpace
-- opc-sierpinski-space
noncomputable example : TopologicalSpace (OnePoint Prop) := inferInstance
-- opc-sierpinski-space: connected = false
example : ¬(PreconnectedSpace (OnePoint Prop)) :=
    TopologyByExample.CoreOnePointTransfers.not_preconnectedSpace_onePoint_sierpinski
-- opc-sierpinski-space: at-least-three-points = true
example : 3 ≤ Cardinal.mk (OnePoint Prop) :=
    by rw [TopologyByExample.Cardinals.Sizes.onePointSierpinski]
-- opc-sierpinski-space: at-least-four-points = false
example : ¬(4 ≤ Cardinal.mk (OnePoint Prop)) :=
    by rw [TopologyByExample.Cardinals.Sizes.onePointSierpinski]; norm_num
-- Condition nonempty of opc-sierpinski-space
example : Nonempty (OnePoint Prop) :=
    inferInstance
-- open-nat-khalimsky-omega-one
noncomputable example : TopologicalSpace TopologyByExample.OpenNatKhalimskyOmegaOne := inferInstance
-- open-nat-khalimsky-omega-one: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.not_biconnectedSpace
-- open-nat-khalimsky-omega-one: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OpenNatKhalimskyOmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.cardinal_le_two_pow_continuum
-- Case 1 of open-nat-khalimsky-omega-one/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OpenNatKhalimskyOmegaOne = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.openNatKhalimskyOmegaOne_cardinality
-- Case 2 of open-nat-khalimsky-omega-one/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OpenNatKhalimskyOmegaOne = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.openNatKhalimskyOmegaOne_cardinality
-- Case 1 of open-nat-khalimsky-omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OpenNatKhalimskyOmegaOne < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.openNatKhalimskyOmegaOne_cardinality
-- Case 2 of open-nat-khalimsky-omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OpenNatKhalimskyOmegaOne < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.openNatKhalimskyOmegaOne_cardinality
-- open-nat-khalimsky-omega-one: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.coherentSpace
-- open-nat-khalimsky-omega-one: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.not_completelyNormalSpace
-- open-nat-khalimsky-omega-one: contractible = true
example : ContractibleSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.OpenNatExtension.contractible
-- open-nat-khalimsky-omega-one: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.not_countablyTightSpace
-- open-nat-khalimsky-omega-one: countable = false
example : ¬(Countable TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.ExtensionCardinality.open_khalimsky
-- open-nat-khalimsky-omega-one: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.not_countablyMetacompactSpace
-- open-nat-khalimsky-omega-one: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.OpenNatExtension.admitsHSpace
-- open-nat-khalimsky-omega-one: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.not_hasCountableDispersionSet
-- open-nat-khalimsky-omega-one: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.locallyCompactSpace
-- open-nat-khalimsky-omega-one: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.locallyConnectedSpace
-- open-nat-khalimsky-omega-one: locally-path-connected = false
example : ¬(LocallyPathConnectedSpace TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.not_locallyPathConnectedSpace
-- open-nat-khalimsky-omega-one: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.not_locallyRelativelyCompactSpace
-- open-nat-khalimsky-omega-one: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.scatteredSpace
-- open-nat-khalimsky-omega-one: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.not_semiregularSpace
-- open-nat-khalimsky-omega-one: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.not_separableSpace
-- open-nat-khalimsky-omega-one: sigma-locally-compact = true
example : SigmaCompactSpace TopologyByExample.OpenNatKhalimskyOmegaOne ∧ WeaklyLocallyCompactSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.sigmaLocallyCompactSpace
-- open-nat-khalimsky-omega-one: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.ultraconnectedSpace
-- open-nat-khalimsky-omega-one: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.OpenNatExtension.weaklyLocallyCompact
-- Condition nonempty of open-nat-khalimsky-omega-one
example : Nonempty TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.nonempty
-- Condition nontrivial of open-nat-khalimsky-omega-one
example : Nontrivial TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.nontrivial
-- periodic-incidence-sum
noncomputable example : TopologicalSpace TopologyByExample.Spaces.Incidence.Periodic.Y := inferInstance
-- periodic-incidence-sum: abelian-homeomorphism-group = true
example : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.System.commutative TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: compact-open-basis = true
example : PrespectralSpace TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.basis TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: compact-open-homeo-group = true
example : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.System.compactOpenGroup TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: countable-homeomorphism-group = false
example : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.large TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: countable = true
example : Countable TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.small
-- periodic-incidence-sum: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.ed TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.many TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.crowded TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.moves TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: locally-compact = true
example : LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.System.localCompact TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.lc TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: locally-relatively-compact = true
example : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.relativelyCompact TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: open-orbits = true
example : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.System.orbits TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: paracompact = true
example : ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.para TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: punctiform = false
example : ¬(TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y) :=
    TopologyByExample.Spaces.Incidence.Periodic.notPunctiform TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: second-countable = true
example : SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.sequenceSecond
-- periodic-incidence-sum: t1 = true
example : T1Space TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.System.separated TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: t2 = false
example : ¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.notT2 TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: torsion-homeomorphism-group = true
example : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.System.periodic TopologyByExample.Spaces.Incidence.Periodic.sequence
-- Condition nonempty of periodic-incidence-sum
example : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.System.inhabitedSum TopologyByExample.Spaces.Incidence.Periodic.sequence
-- pol-space
noncomputable example : TopologicalSpace TopologyByExample.Pol.Space := inferInstance
-- pol-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.Pol.Space = Cardinal.continuum :=
    TopologyByExample.Pol.cardinality
-- pol-space: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.Pol.Space :=
    TopologyByExample.Pol.isolated
-- pol-space: locally-countable = false
example : ¬(TopologyByExample.LocallyCountableSpace TopologyByExample.Pol.Space) :=
    TopologyByExample.Pol.not_locallyCountableSpace
-- pol-space: locally-metrizable = true
example : TopologyByExample.LocallyMetrizableSpace TopologyByExample.Pol.Space :=
    TopologyByExample.Pol.locallyMetrizable
-- pol-space: meta-lindelof = false
example : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.Pol.Space) :=
    TopologyByExample.Pol.not_meta
-- pol-space: perfectly-normal-t1 = true
example : PerfectlyNormalSpace TopologyByExample.Pol.Space ∧ T1Space TopologyByExample.Pol.Space :=
    TopologyByExample.Pol.perfectlyNormalT1
-- pol-space: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Pol.Space) :=
    TopologyByExample.Pol.not_scatteredSpace
-- pol-space: strongly-collectionwise-normal = true
example : TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.Pol.Space :=
    TopologyByExample.Pol.strongCollectionwise
-- pol-space: submetacompact = false
example : ¬(TopologyByExample.SubmetacompactSpace TopologyByExample.Pol.Space) :=
    TopologyByExample.Pol.not_submeta
-- pol-space: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.Pol.Space :=
    TopologyByExample.Pol.submetrizable
-- pol-space: weakly-lindelof = false
example : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.Pol.Space) :=
    TopologyByExample.Pol.not_weaklyLindelof
-- pol-space: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.Pol.Space) :=
    TopologyByExample.Pol.not_weaklyLocallyCompactSpace
-- Result pol-space/closed-baire-space: A closed copy of Baire space
noncomputable example := @TopologyByExample.Pol.isClosedEmbedding_baire
assert_standard_axioms TopologyByExample.Pol.isClosedEmbedding_baire
-- Result pol-space/metrizable-initial-segments: Metrizability of the bounded subspaces
noncomputable example := @TopologyByExample.Pol.metrizable_initial
assert_standard_axioms TopologyByExample.Pol.metrizable_initial
-- punctured-rigid-square-sum
noncomputable example : TopologicalSpace TopologyByExample.PuncturedRigidSquareSum.Space := inferInstance
-- punctured-rigid-square-sum: cardinality-c = true
example : Cardinal.mk TopologyByExample.PuncturedRigidSquareSum.Space = Cardinal.continuum :=
    TopologyByExample.PuncturedRigidSquareSum.mk_space
-- punctured-rigid-square-sum: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PuncturedRigidSquareSum.Space :=
    TopologyByExample.PuncturedRigidSquareSum.isCompletelyMetrizableSpace
-- punctured-rigid-square-sum: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.PuncturedRigidSquareSum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.PuncturedRigidSquareSum.not_countableChainCondition
-- punctured-rigid-square-sum: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.PuncturedRigidSquareSum.Space :=
    TopologyByExample.PuncturedRigidSquareSum.locallyInjectivelyPathConnectedSpace
-- punctured-rigid-square-sum: locally-compact = true
example : LocallyCompactSpace TopologyByExample.PuncturedRigidSquareSum.Space :=
    TopologyByExample.PuncturedRigidSquareSum.locallyCompactSpace
-- punctured-rigid-square-sum: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.PuncturedRigidSquareSum.Space :=
    TopologyByExample.PuncturedRigidSquareSum.rigidSpace
-- punctured-rigid-square-sum: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.PuncturedRigidSquareSum.Space :=
    TopologyByExample.PuncturedRigidSquareSum.weightAtMostContinuum
-- Condition nonempty of punctured-rigid-square-sum
example : Nonempty TopologyByExample.PuncturedRigidSquareSum.Space :=
    by nonempty_of_literal (TopologyByExample.PuncturedRigidSquareSum.not_lindelofSpace)
-- rational-sequence-compactification
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.RationalSequence) := inferInstance
-- rational-sequence-compactification: first-countable = false
example : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) :=
    TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
-- rational-sequence-compactification: frechet-urysohn = true
example : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) :=
    TopologyByExample.rationalSequenceCompactification_frechetUrysohn
-- rational-sequence-compactification: hereditarily-separable = false
example : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence)) :=
    TopologyByExample.rationalSequenceCompactification_not_hereditarilySeparable
-- rational-sequence-compactification: sequentially-compact = true
example : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
    TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
-- Condition nonempty of rational-sequence-compactification
example : Nonempty (OnePoint TopologyByExample.RationalSequence) :=
    inferInstance
-- real-line
noncomputable example : TopologicalSpace ℝ := inferInstance
-- real-line: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure ℝ :=
    TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
-- real-line: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace ℝ :=
    TopologyByExample.injectivelyPathConnectedSpace_of_real_vector_space
-- real-line: compact-open-homeo-group = true
example : TopologyByExample.CompactOpenHomeoGroup ℝ :=
    TopologyByExample.HomeoGroups.real_compactOpenHomeoGroup
-- real-line: compact = false
example : ¬(CompactSpace ℝ) :=
    TopologyByExample.RealLine.not_compactSpace
-- real-line: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace ℝ :=
    TopologyByExample.RealLine.isCompletelyMetrizableSpace
-- real-line: contractible = true
example : ContractibleSpace ℝ :=
    TopologyByExample.PolishSpaces.realLine_contractible
-- real-line: countable-dense-homogeneous = true
example : TopologyByExample.CountableDenseHomogeneousSpace ℝ :=
    TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
-- real-line: cw-complex = true
example : TopologyByExample.CWComplexSpace ℝ :=
    TopologyByExample.CWManifolds.realLine_cwComplexSpace
-- real-line: embeddable-in-real-line = true
example : TopologyByExample.EmbeddableInRealLine ℝ :=
    TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
-- real-line: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty ℝ) :=
    TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
-- real-line: linearly-orderable = true
example : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder :=
    TopologyByExample.PolishSpaces.realLine_linearlyOrderable
-- real-line: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace ℝ :=
    TopologyByExample.locallyInjectivelyPathConnectedSpace_of_normedSpace
-- real-line: locally-one-euclidean = true
example : TopologyByExample.LocalModels.Charts ℝ ℝ :=
    TopologyByExample.LocalModels.line
-- real-line: locally-path-connected = true
example : LocallyPathConnectedSpace ℝ :=
    TopologyByExample.RealLine.locallyPathConnectedSpace
-- real-line: nowhere-locally-compact = false
example : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) :=
    TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
-- real-line: path-connected = true
example : TopologyByExample.PathPreconnectedSpace ℝ :=
    TopologyByExample.RealLine.pathPreconnectedSpace
-- real-line: punctiform = false
example : ¬(TopologyByExample.PunctiformSpace ℝ) :=
    TopologyByExample.PolishSpaces.realLine_not_punctiform
-- real-line: real-tvs-topology = true
example : TopologyByExample.RealVectorTopologySpace ℝ :=
    TopologyByExample.vectorTopology
-- real-line: realcompact = true
example : TopologyByExample.RealcompactSpace ℝ :=
    inferInstance
-- real-line: sigma-locally-compact = true
example : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ :=
    TopologyByExample.RealLine.sigmaLocallyCompact
-- real-line: strongly-2-homogeneous = true
example : TopologyByExample.StronglyTwoHomogeneousSpace ℝ :=
    TopologyByExample.HomeoGroups.real_stronglyTwoHomogeneous
-- real-line: strongly-locally-homogeneous = true
example : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ :=
    TopologyByExample.HomeoGroups.real_slh
-- real-line: topological-manifold-with-boundary = true
example : TopologyByExample.LocalModels.Manifold true ℝ :=
    TopologyByExample.ForbiddenTriples.real_manifold
-- real-line: toronto = false
example : ¬(TopologyByExample.TorontoSpace ℝ) :=
    TopologyByExample.real_not_toronto
-- real-line: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup ℝ) :=
    TopologyByExample.HomeoGroups.real_not_torsion
-- Result real-line/connected-subsets: The connected subsets are the intervals
noncomputable example := @TopologyByExample.RealLine.isPreconnected_iff_ordConnected
assert_standard_axioms TopologyByExample.RealLine.isPreconnected_iff_ordConnected
-- Result real-line/uncountable: The real line is uncountable
noncomputable example := @TopologyByExample.RealLine.not_countable
assert_standard_axioms TopologyByExample.RealLine.not_countable
-- Result real-line/contractible: The real line is contractible
noncomputable example := @TopologyByExample.RealLine.contractibleSpace
assert_standard_axioms TopologyByExample.RealLine.contractibleSpace
-- Result real-line/bounded-not-totally-bounded: A bounded metric that is not totally bounded
noncomputable example := @TopologyByExample.BoundedMetrics.real_fraction_not_totallyBounded
assert_standard_axioms TopologyByExample.BoundedMetrics.real_fraction_not_totallyBounded
-- Result real-line/capped-balls: The closure of an open ball can be smaller than the closed ball
noncomputable example := @TopologyByExample.BookIllustrations.capped_balls
assert_standard_axioms TopologyByExample.BookIllustrations.capped_balls
-- Result real-line/compressed-cauchy-sequence: A Cauchy enumeration escaping every point
noncomputable example := @TopologyByExample.BookIllustrations.compressed_sequence
assert_standard_axioms TopologyByExample.BookIllustrations.compressed_sequence
-- Result real-line/shrinking-intervals: Interior and a countable intersection of intervals
noncomputable example := @TopologyByExample.BookIllustrations.shrinking_intervals
assert_standard_axioms TopologyByExample.BookIllustrations.shrinking_intervals
-- Condition nonempty of real-line
example : Nonempty ℝ :=
    TopologyByExample.RealLine.nonempty
-- reverse-nat-extension-cantor
noncomputable example : TopologicalSpace TopologyByExample.ReverseNatExtensionCantor := inferInstance
-- reverse-nat-extension-cantor: arc-connected = false
example : ¬(TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.ReverseNatExtensionCantor) :=
    TopologyByExample.ReverseNatExtensionCantor.not_injectivelyPathConnectedSpace
-- reverse-nat-extension-cantor: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ReverseNatExtensionCantor) :=
    TopologyByExample.ReverseNatExtensionCantor.not_biconnectedSpace
-- reverse-nat-extension-cantor: cardinality-c = true
example : Cardinal.mk TopologyByExample.ReverseNatExtensionCantor = Cardinal.continuum :=
    TopologyByExample.ExtensionCardinality.reverse_cantor
-- reverse-nat-extension-cantor: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionCantor.coherentSpace
-- reverse-nat-extension-cantor: completely-normal = true
example : CompletelyNormalSpace TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.ReverseNatExtensionCantor.completelyNormalSpace
-- reverse-nat-extension-cantor: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.ReverseNatExtensionCantor) :=
    TopologyByExample.ReverseNatExtensionCantor.not_countablyMetacompactSpace
-- reverse-nat-extension-cantor: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionCantor.hasCountableDispersionSet
-- reverse-nat-extension-cantor: locally-compact = true
example : LocallyCompactSpace TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionCantor.locallyCompactSpace
-- reverse-nat-extension-cantor: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.ReverseNatExtensionCantor) :=
    TopologyByExample.ReverseNatExtensionCantor.not_locallyConnectedSpace
-- reverse-nat-extension-cantor: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.ReverseNatExtensionCantor) :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionCantor.not_locallyRelativelyCompactSpace
-- reverse-nat-extension-cantor: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ReverseNatExtensionCantor) :=
    TopologyByExample.ReverseNatExtensionCantor.not_scatteredSpace
-- reverse-nat-extension-cantor: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.ReverseNatExtensionCantor) :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionCantor.secondCategory
-- reverse-nat-extension-cantor: second-countable = true
example : SecondCountableTopology TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionCantor.secondCountableTopology
-- reverse-nat-extension-cantor: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ReverseNatExtensionCantor) :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionCantor.not_semiregularSpace
-- reverse-nat-extension-cantor: t0 = true
example : T0Space TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.ReverseNatExtensionCantor.t0Space
-- reverse-nat-extension-cantor: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.ReverseNatExtensionCantor.ultraconnectedSpace
-- Condition nonempty of reverse-nat-extension-cantor
example : Nonempty TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.ReverseNatExtensionCantor.nonempty
-- Condition nontrivial of reverse-nat-extension-cantor
example : Nontrivial TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.ReverseNatExtensionCantor.nontrivial
-- rigid-continuum-cube
noncomputable example : TopologicalSpace TopologyByExample.Spaces.RigidContinuumCube.Space := inferInstance
-- rigid-continuum-cube: compact = true
example : CompactSpace TopologyByExample.Spaces.RigidContinuumCube.Space :=
    TopologyByExample.Spaces.RigidContinuumCube.compactSpace
-- rigid-continuum-cube: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidContinuumCube.Space :=
    TopologyByExample.Spaces.RigidContinuumCube.rigidSpace
-- rigid-continuum-cube: sequentially-compact = false
example : ¬(SeqCompactSpace TopologyByExample.Spaces.RigidContinuumCube.Space) :=
    TopologyByExample.Spaces.RigidContinuumCube.not_seqCompactSpace
-- rigid-continuum-cube: t2 = true
example : T2Space TopologyByExample.Spaces.RigidContinuumCube.Space :=
    TopologyByExample.Spaces.RigidContinuumCube.t2Space
-- rigid-continuum-cube: gdelta-points = false
example : ¬(∀ x : TopologyByExample.Spaces.RigidContinuumCube.Space, IsGδ ({x} : Set TopologyByExample.Spaces.RigidContinuumCube.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.RigidCube.pseudocharacter_lower)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- rigid-continuum-cube: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.Spaces.RigidContinuumCube.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.RigidCube.spread_lower))
-- rigid-continuum-cube: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.Spaces.RigidContinuumCube.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.RigidCube.tightness_lower))
-- rigid-continuum-cube: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight TopologyByExample.Spaces.RigidContinuumCube.Space :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.RigidCube.piWeight_le (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- rigid-continuum-cube: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.Spaces.RigidContinuumCube.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.RigidCube.size
-- rigid-continuum-cube: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.Spaces.RigidContinuumCube.Space :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.RigidCube.weight_le)
-- Condition nonempty of rigid-continuum-cube
example : Nonempty TopologyByExample.Spaces.RigidContinuumCube.Space :=
    inferInstance
-- Condition nontrivial of rigid-continuum-cube
example : Nontrivial TopologyByExample.Spaces.RigidContinuumCube.Space :=
    inferInstance
-- rigid-tree-stone-cech-naturals
noncomputable example : TopologicalSpace TopologyByExample.RigidTreeAttachment.Stone := inferInstance
-- rigid-tree-stone-cech-naturals: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.RigidTreeAttachment.Stone :=
    TopologyByExample.RigidTreeAttachment.Stone.containsBetaNat
-- rigid-tree-stone-cech-naturals: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidTreeAttachment.Stone :=
    inferInstance
-- rigid-tree-stone-cech-naturals: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.RigidTreeAttachment.Stone :=
    inferInstance
-- rigid-tree-stone-cech-naturals: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.RigidTreeAttachment.Stone :=
    inferInstance
-- rigid-tree-stone-cech-naturals: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.RigidTreeAttachment.Stone :=
    inferInstance
-- rigid-tree-stone-cech-naturals: gdelta-points = false
example : ¬(∀ x : TopologyByExample.RigidTreeAttachment.Stone, IsGδ ({x} : Set TopologyByExample.RigidTreeAttachment.Stone)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.TreeLayer.pseudocharacter_stone)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- rigid-tree-stone-cech-naturals: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.RigidTreeAttachment.Stone) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.TreeLayer.spread_stone))
-- rigid-tree-stone-cech-naturals: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RigidTreeAttachment.Stone) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.TreeLayer.tightness_stone))
-- rigid-tree-stone-cech-naturals: countable-pi-weight = false
example : ¬(TopologyByExample.CountablePiWeight TopologyByExample.RigidTreeAttachment.Stone) :=
    mt TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_stone_lower))
-- rigid-tree-stone-cech-naturals: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.RigidTreeAttachment.Stone = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.TreeLayer.size_stone
-- Condition nonempty of rigid-tree-stone-cech-naturals
example : Nonempty TopologyByExample.RigidTreeAttachment.Stone :=
    ⟨TopologyByExample.RigidTreeAttachment.Space.tree []⟩
-- rp3-cylinder
noncomputable example : TopologicalSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval) := inferInstance
-- rp3-cylinder: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval)) :=
    TopologyByExample.Cylinders.realProjectiveThreeSpace
-- rudin-arc-space
noncomputable example : TopologicalSpace TopologyByExample.RudinArcSpace := inferInstance
-- Case 1 of rudin-arc-space/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinArcSpace ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.RudinArcSpace.cardinalityAtMostPowerContinuum_of_alephOmega_le
-- Case 2 of rudin-arc-space/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.RudinArcSpace ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.RudinArcSpace.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
-- Case 1 of rudin-arc-space/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
example : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinArcSpace = Cardinal.continuum) :=
    TopologyByExample.RudinArcSpace.cardinalityContinuum_of_alephOmega_le
-- Case 2 of rudin-arc-space/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
example : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.RudinArcSpace = Cardinal.continuum)) :=
    TopologyByExample.RudinArcSpace.not_cardinalityContinuum_of_not_alephOmega_le
-- rudin-arc-space: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) :=
    TopologyByExample.RudinArcSpace.not_completelyNormalSpace
-- rudin-arc-space: connected = true
example : PreconnectedSpace TopologyByExample.RudinArcSpace :=
    inferInstance
-- rudin-arc-space: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.RudinArcSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RudinArcSpace.not_ccc
-- rudin-arc-space: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RudinArcSpace) :=
    TopologyByExample.RudinArcSpace.not_countablyTightSpace
-- rudin-arc-space: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) :=
    TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
-- rudin-arc-space: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RudinArcSpace) :=
    TopologyByExample.RudinArcSpace.not_hasCountableDispersionSet
-- rudin-arc-space: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace :=
    inferInstance
-- rudin-arc-space: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.RudinArcSpace) :=
    TopologyByExample.RudinArcSpace.not_locallyRelativelyCompactSpace
-- rudin-arc-space: normal = true
example : NormalSpace TopologyByExample.RudinArcSpace :=
    inferInstance
-- rudin-arc-space: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.RudinArcSpace) :=
    TopologyByExample.RudinArcSpace.not_isMeagre_univ
-- rudin-arc-space: t2 = true
example : T2Space TopologyByExample.RudinArcSpace :=
    inferInstance
-- Condition nonempty of rudin-arc-space
example : Nonempty TopologyByExample.RudinArcSpace :=
    inferInstance
-- Condition nontrivial of rudin-arc-space
example : Nontrivial TopologyByExample.RudinArcSpace :=
    inferInstance
-- scott-arens-bernstein-space
noncomputable example : TopologicalSpace TopologyByExample.ScottArensBernsteinSpace := inferInstance
-- scott-arens-bernstein-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.ScottArensBernsteinSpace = Cardinal.continuum :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.cardinal_eq
-- scott-arens-bernstein-space: connected = true
example : PreconnectedSpace TopologyByExample.ScottArensBernsteinSpace :=
    inferInstance
-- scott-arens-bernstein-space: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ScottArensBernsteinSpace :=
    TopologyByExample.ScottArensBernsteinSpace.countablyMetacompactSpace
-- scott-arens-bernstein-space: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.ScottArensBernsteinSpace) :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.not_frechetUrysohnSpace
-- scott-arens-bernstein-space: functionally-hausdorff = false
example : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ScottArensBernsteinSpace) :=
    TopologyByExample.ScottArensBernsteinSpace.not_functionallyHausdorffSpace
-- scott-arens-bernstein-space: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ScottArensBernsteinSpace) :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.not_hasCountableDispersionSet
-- scott-arens-bernstein-space: lindelof = true
example : LindelofSpace TopologyByExample.ScottArensBernsteinSpace :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.lindelofSpace
-- scott-arens-bernstein-space: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.ScottArensBernsteinSpace :=
    inferInstance
-- scott-arens-bernstein-space: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ScottArensBernsteinSpace) :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.not_pseudocompactSpace
-- scott-arens-bernstein-space: regular = false
example : ¬(RegularSpace TopologyByExample.ScottArensBernsteinSpace) :=
    TopologyByExample.ScottArensBernsteinSpace.not_regularSpace
-- scott-arens-bernstein-space: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ScottArensBernsteinSpace)) :=
    not_not.mpr TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.isMeagre_univ
-- scott-arens-bernstein-space: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.ScottArensBernsteinSpace :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.semiregularSpace
-- scott-arens-bernstein-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.ScottArensBernsteinSpace :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.separableSpace
-- scott-arens-bernstein-space: sequential = true
example : SequentialSpace TopologyByExample.ScottArensBernsteinSpace :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.sequentialSpace
-- scott-arens-bernstein-space: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.ScottArensBernsteinSpace) :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.not_sigmaCompactSpace
-- scott-arens-bernstein-space: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ScottArensBernsteinSpace) :=
    TopologyByExample.ScottArensBernsteinSpace.not_stronglyConnectedSpace
-- scott-arens-bernstein-space: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ScottArensBernsteinSpace :=
    inferInstance
-- scott-arens-bernstein-space: urysohn = true
example : T25Space TopologyByExample.ScottArensBernsteinSpace :=
    inferInstance
-- Condition nonempty of scott-arens-bernstein-space
example : Nonempty TopologyByExample.ScottArensBernsteinSpace :=
    TopologyByExample.ScottArensBernsteinSpace.nonempty
-- Condition nontrivial of scott-arens-bernstein-space
example : Nontrivial TopologyByExample.ScottArensBernsteinSpace :=
    TopologyByExample.ScottArensBernsteinSpace.nontrivial
-- selector-topology
noncomputable example : TopologicalSpace TopologyByExample.SelectorTopology.Point := inferInstance
-- selector-topology: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.SelectorTopology.Point) :=
    TopologyByExample.SelectorTopology.not_four
-- selector-topology: countable = true
example : Countable TopologyByExample.SelectorTopology.Point :=
    inferInstance
-- selector-topology: noetherian = true
example : TopologicalSpace.NoetherianSpace TopologyByExample.SelectorTopology.Point :=
    TopologyByExample.SelectorTopology.noetherian
-- Result selector-topology/maximal: Existence of a maximal family of partial selectors
noncomputable example := @TopologyByExample.SelectorTopology.maximal
assert_standard_axioms TopologyByExample.SelectorTopology.maximal
-- Condition nonempty of selector-topology
example : Nonempty TopologyByExample.SelectorTopology.Point :=
    inferInstance
-- Condition nontrivial of selector-topology
example : Nontrivial TopologyByExample.SelectorTopology.Point :=
    inferInstance
-- simplified-arens-square
noncomputable example : TopologicalSpace TopologyByExample.SimplifiedArensSquare := inferInstance
-- simplified-arens-square: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.SimplifiedArensSquare) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.simplifiedArensSquare_not_hasCountableDispersionSet
-- simplified-arens-square: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SimplifiedArensSquare) :=
    TopologyByExample.SimplifiedArensSquare.not_homeomorphismFixedPointProperty
-- simplified-arens-square: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.SimplifiedArensSquare :=
    TopologyByExample.SimplifiedArensSquare.locallyInjectivelyPathConnectedSpace
-- simplified-arens-square: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.SimplifiedArensSquare :=
    inferInstance
-- simplified-arens-square: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SimplifiedArensSquare) :=
    TopologyByExample.SimplifiedArensSquare.not_pseudocompactSpace
-- simplified-arens-square: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.SimplifiedArensSquare) :=
    TopologyByExample.SimplifiedArensSquare.not_isMeagre_univ
-- simplified-arens-square: second-countable = true
example : SecondCountableTopology TopologyByExample.SimplifiedArensSquare :=
    inferInstance
-- simplified-arens-square: semiregular = true
example : TopologyByExample.SemiregularSpace TopologyByExample.SimplifiedArensSquare :=
    TopologyByExample.SimplifiedArensSquare.instSemiregularSpace
-- simplified-arens-square: sigma-compact = true
example : SigmaCompactSpace TopologyByExample.SimplifiedArensSquare :=
    inferInstance
-- simplified-arens-square: t2 = true
example : T2Space TopologyByExample.SimplifiedArensSquare :=
    inferInstance
-- simplified-arens-square: urysohn = false
example : ¬(T25Space TopologyByExample.SimplifiedArensSquare) :=
    TopologyByExample.SimplifiedArensSquare.not_t25Space
-- Result simplified-arens-square/corner-closures-meet: The closures of neighbourhoods of the two corners meet
noncomputable example := @TopologyByExample.SimplifiedArensSquare.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.SimplifiedArensSquare.closure_inter_closure_nonempty
-- Result simplified-arens-square/maps-to-urysohn-identify-corners: Continuous maps to Urysohn spaces identify the corners
noncomputable example := @TopologyByExample.SimplifiedArensSquare.eq_of_continuous
assert_standard_axioms TopologyByExample.SimplifiedArensSquare.eq_of_continuous
-- Condition nonempty of simplified-arens-square
example : Nonempty TopologyByExample.SimplifiedArensSquare :=
    ⟨TopologyByExample.SimplifiedArensSquare.left⟩
-- sorgenfrey-plane-open-extension
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine)) := inferInstance
-- sphere-cross-rp3-stick
noncomputable example : TopologicalSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := inferInstance
-- sphere-cross-rp3-stick: abelian-fundamental-group = true
example : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.abelian
-- sphere-cross-rp3-stick: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.asph
-- sphere-cross-rp3-stick: compact = true
example : CompactSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.compact
-- sphere-cross-rp3-stick: connected = true
example : PreconnectedSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.connected
-- sphere-cross-rp3-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.cw
-- sphere-cross-rp3-stick: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.euler
-- sphere-cross-rp3-stick: finite-fundamental-group = true
example : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.finiteGroup
-- sphere-cross-rp3-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.orbits
-- sphere-cross-rp3-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.noFpp
-- sphere-cross-rp3-stick: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.hspace
-- sphere-cross-rp3-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.hfpp
-- sphere-cross-rp3-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.nonhomogeneous
-- sphere-cross-rp3-stick: torsion-free-fundamental-group = false
example : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.torsion
-- Condition nonempty of sphere-cross-rp3-stick
example : Nonempty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    inferInstance
-- sphere-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PSphere := inferInstance
-- sphere-paired-cylinders: compact = true
example : CompactSpace TopologyByExample.Wild.PSphere :=
    TopologyByExample.Wild.PSphere.compact
-- sphere-paired-cylinders: connected = true
example : PreconnectedSpace TopologyByExample.Wild.PSphere :=
    TopologyByExample.Wild.PSphere.connected
-- sphere-paired-cylinders: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PSphere :=
    TopologyByExample.Wild.PSphere.cw
-- sphere-paired-cylinders: euler-characteristic-zero = false
example : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PSphere) :=
    TopologyByExample.Wild.PSphere.euler
-- sphere-paired-cylinders: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PSphere) :=
    TopologyByExample.Wild.PSphere.orbits
-- sphere-paired-cylinders: h-space = false
example : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PSphere) :=
    TopologyByExample.Wild.PSphere.hspace
-- sphere-paired-cylinders: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PSphere) :=
    TopologyByExample.Wild.PSphere.hfpp
-- sphere-paired-cylinders: rationally-acyclic = false
example : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PSphere) :=
    TopologyByExample.Wild.PSphere.rat
-- sphere-paired-cylinders: simply-connected = true
example : SimplyConnectedSpace TopologyByExample.Wild.PSphere :=
    TopologyByExample.Wild.PSphere.simply
-- sphere-paired-cylinders: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PSphere :=
    TopologyByExample.Wild.PSphere.hom
-- Condition nonempty of sphere-paired-cylinders
example : Nonempty TopologyByExample.Wild.PSphere :=
    inferInstance
-- split-interval-pseudo-arc
noncomputable example : TopologicalSpace TopologyByExample.SplitIntervalPseudoArc.Space := inferInstance
-- split-interval-pseudo-arc: compact = true
example : CompactSpace TopologyByExample.SplitIntervalPseudoArc.Space :=
    inferInstance
-- split-interval-pseudo-arc: connected = true
example : PreconnectedSpace TopologyByExample.SplitIntervalPseudoArc.Space :=
    inferInstance
-- split-interval-pseudo-arc: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.SplitIntervalPseudoArc.Space) :=
    TopologyByExample.SplitIntervalPseudoArc.not_locallyConnectedSpace
-- split-interval-pseudo-arc: metrizable = false
example : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SplitIntervalPseudoArc.Space) :=
    TopologyByExample.SplitIntervalPseudoArc.not_metrizableSpace
-- split-interval-pseudo-arc: perfectly-normal = true
example : PerfectlyNormalSpace TopologyByExample.SplitIntervalPseudoArc.Space :=
    inferInstance
-- split-interval-pseudo-arc: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SplitIntervalPseudoArc.Space :=
    inferInstance
-- Condition nonempty of split-interval-pseudo-arc
example : Nonempty TopologyByExample.SplitIntervalPseudoArc.Space :=
    inferInstance
-- Condition nontrivial of split-interval-pseudo-arc
example : Nontrivial TopologyByExample.SplitIntervalPseudoArc.Space :=
    inferInstance
-- suslin-double-arrow
noncomputable example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) := inferInstance
-- suslin-double-arrow: cardinality-c = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.suslinDoubleArrow_cardinalityContinuum required_pos_binary_2d_souslin_2d_tree
-- suslin-double-arrow: compact = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.compactSpace
-- suslin-double-arrow: connected = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreconnectedSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.not_preconnectedSpace
-- suslin-double-arrow: countable-chain-condition = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SuslinDoubleArrow.Conditional.countableChainCondition
-- suslin-double-arrow: first-countable = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.firstCountableTopology
-- suslin-double-arrow: linearly-orderable = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree), @OrderTopology (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) _ o.toPreorder :=
    TopologyByExample.SuslinDoubleArrow.Conditional.exists_linearOrder_orderTopology
-- suslin-double-arrow: perfectly-normal = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.perfectlyNormalSpace
-- suslin-double-arrow: scattered = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.not_scatteredSpace
-- suslin-double-arrow: separable = false
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.not_separableSpace
-- suslin-double-arrow: t2 = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.t2Space
-- suslin-double-arrow: zero-dimensional = true
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ZeroDimensionalSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.zeroDimensionalSpace
-- Condition nonempty of suslin-double-arrow
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.nonempty
-- Condition nontrivial of suslin-double-arrow
example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nontrivial (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.nontrivial
-- theta-cylinder-cross-rp2-stick
noncomputable example : TopologicalSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := inferInstance
-- theta-cylinder-cross-rp2-stick: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.nonabelian
-- theta-cylinder-cross-rp2-stick: aspherical = false
example : ¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.asph
-- theta-cylinder-cross-rp2-stick: compact = true
example : CompactSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.compact
-- theta-cylinder-cross-rp2-stick: connected = true
example : PreconnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.connected
-- theta-cylinder-cross-rp2-stick: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.cw
-- theta-cylinder-cross-rp2-stick: euler-characteristic-zero = false
example : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.euler
-- theta-cylinder-cross-rp2-stick: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.infiniteGroup
-- theta-cylinder-cross-rp2-stick: finitely-many-orbits = true
example : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.orbits
-- theta-cylinder-cross-rp2-stick: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.noFpp
-- theta-cylinder-cross-rp2-stick: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.hfpp
-- theta-cylinder-cross-rp2-stick: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.nonhomogeneous
-- theta-cylinder-cross-rp2-stick: torsion-free-fundamental-group = false
example : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.torsion
-- theta-cylinder-cross-rp2-stick: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.homology
-- theta-cylinder-cross-rp2-stick: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.first
-- Condition nonempty of theta-cylinder-cross-rp2-stick
example : Nonempty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick :=
    inferInstance
-- thomas-plank
noncomputable example : TopologicalSpace TopologyByExample.ThomasPlank := inferInstance
-- thomas-plank: alpha-1 = true
example : TopologyByExample.Alpha.Space .one TopologyByExample.ThomasPlank :=
    TopologyByExample.Alpha.thomas
-- thomas-plank: cardinality-c = true
example : Cardinal.mk TopologyByExample.ThomasPlank = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.thomasPlank
-- thomas-plank: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.ThomasPlank, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.ThomasPlank.exists_closed_discrete_continuum_le
-- thomas-plank: collectionwise-hausdorff = false
example : ¬(TopologyByExample.CollectionwiseHausdorffSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.ThomasPlank.not_collectionwiseHausdorff
-- thomas-plank: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.ThomasPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ThomasPlank.not_countableChainCondition
-- thomas-plank: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.ThomasPlank.not_countablyParacompactSpace
-- thomas-plank: cozero-complemented = false
example : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.CozeroMore.thomas
-- thomas-plank: embeds-in-w-group = true
example : TopologyByExample.EmbedsInWGroup TopologyByExample.ThomasPlank :=
    TopologyByExample.PointGames.thomas
-- thomas-plank: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.ThomasPlank) :=
    TopologyByExample.ThomasPlank.not_firstCountableTopology
-- thomas-plank: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.ThomasPlank.frechetUrysohnSpace
-- thomas-plank: locally-orderable = false
example : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.LocalMore.thomas
-- thomas-plank: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.ThomasPlank.metacompactSpace
-- thomas-plank: normal = false
example : ¬(NormalSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.ThomasPlank.not_normalSpace
-- thomas-plank: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.ThomasPlank.not_pseudocompactSpace
-- thomas-plank: pseudonormal = false
example : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.ThomasPlank.not_pseudonormal
-- thomas-plank: realcompact = false
example : ¬(TopologyByExample.RealcompactSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.CoverMore.thomas
-- thomas-plank: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.ThomasPlank.scatteredSpace
-- thomas-plank: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.ThomasPlank.totallySeparatedSpace
-- thomas-plank: weakly-lindelof = true
example : TopologyByExample.WeaklyLindelofSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.WeaklyLindelofSpace.deleted_plank OnePoint.infty
-- thomas-plank: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.ThomasPlank.weaklyLocallyCompactSpace
-- Condition nonempty of thomas-plank
example : Nonempty TopologyByExample.ThomasPlank :=
    inferInstance
-- three-rigid-dendrites
noncomputable example : TopologicalSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := inferInstance
-- three-rigid-dendrites: abelian-homeomorphism-group = false
example : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) :=
    TopologyByExample.HomeoGroups.threeRigidDendrites_not_abelian
-- three-rigid-dendrites: finite-homeomorphism-group = true
example : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
    TopologyByExample.HomeoGroups.threeRigidDendrites_finiteHomeo
-- three-rigid-dendrites: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) :=
    TopologyByExample.HomeoGroups.threeRigidDendrites_not_hfpp
-- todorcevic-strong-s-cone
noncomputable example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.TodorcevicStrongSCone.Space := inferInstance
-- todorcevic-strong-s-cone: cardinality-at-most-c = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.TodorcevicStrongSCone.Space ≤ Cardinal.continuum :=
    TopologyByExample.TodorcevicStrongSCone.cardinalityAtMostContinuum
-- todorcevic-strong-s-cone: compact = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.compactSpace
-- todorcevic-strong-s-cone: completely-normal = false
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompletelyNormalSpace TopologyByExample.TodorcevicStrongSCone.Space) :=
    TopologyByExample.TodorcevicStrongSCone.not_completelyNormalSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-cone: connected = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PreconnectedSpace TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.preconnectedSpace
-- todorcevic-strong-s-cone: first-countable = false
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(FirstCountableTopology TopologyByExample.TodorcevicStrongSCone.Space) :=
    TopologyByExample.TodorcevicStrongSCone.not_firstCountableTopology required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-cone: frechet-urysohn = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.frechetUrysohnSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-cone: has-countable-dispersion-set = false
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.TodorcevicStrongSCone.Space) :=
    TopologyByExample.MediumCluster3MainClosures.todorcevicStrongSCone_not_hasCountableDispersionSet
-- todorcevic-strong-s-cone: hereditarily-separable = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.hereditarilySeparableSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-cone: locally-connected = false
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace TopologyByExample.TodorcevicStrongSCone.Space) :=
    TopologyByExample.MediumCluster3MainClosures.todorcevicStrongSCone_not_locallyConnectedSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-cone: path-connected = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.PathPreconnectedSpace TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.MediumCluster3MainClosures.todorcevicStrongSCone_pathPreconnectedSpace
-- todorcevic-strong-s-cone: separable = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.separableSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-cone: t2 = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.t2Space required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-cone: weight-at-most-c = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.weightAtMostContinuum required_pos_bounding_2d_number_2d_aleph_2d_one
-- Condition nonempty of todorcevic-strong-s-cone
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Nonempty TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.nonempty
-- Condition nontrivial of todorcevic-strong-s-cone
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Nontrivial TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.nontrivial
-- torus-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PTorus := inferInstance
-- torus-paired-cylinders: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTorus :=
    TopologyByExample.Wild.PTorus.asph
-- torus-paired-cylinders: compact = true
example : CompactSpace TopologyByExample.Wild.PTorus :=
    TopologyByExample.Wild.PTorus.compact
-- torus-paired-cylinders: connected = true
example : PreconnectedSpace TopologyByExample.Wild.PTorus :=
    TopologyByExample.Wild.PTorus.connected
-- torus-paired-cylinders: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTorus :=
    TopologyByExample.Wild.PTorus.cw
-- torus-paired-cylinders: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTorus :=
    TopologyByExample.Wild.PTorus.euler
-- torus-paired-cylinders: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTorus) :=
    TopologyByExample.Wild.PTorus.finite
-- torus-paired-cylinders: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTorus) :=
    TopologyByExample.Wild.PTorus.orbits
-- torus-paired-cylinders: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTorus :=
    TopologyByExample.Wild.PTorus.hspace
-- torus-paired-cylinders: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTorus) :=
    TopologyByExample.Wild.PTorus.hfpp
-- torus-paired-cylinders: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTorus :=
    TopologyByExample.Wild.PTorus.torsion
-- torus-paired-cylinders: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTorus :=
    TopologyByExample.Wild.PTorus.hom
-- Condition nonempty of torus-paired-cylinders
example : Nonempty TopologyByExample.Wild.PTorus :=
    inferInstance
-- two-closed-rays-and-two-intervals
noncomputable example : TopologicalSpace (TopologyByExample.ClosedRealRaySums.Space ⊕ unitInterval) := inferInstance
-- two-closed-rays-and-two-intervals: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedRealRaySums.Space ⊕ unitInterval)) :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndTwoIntervals_not_countableDenseHomogeneous
-- two-closed-rays-and-two-intervals: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedRealRaySums.Space ⊕ unitInterval)) :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndTwoIntervals_not_homogeneous
-- two-closed-rays-and-two-intervals: linearly-orderable = true
example : ∃ o : LinearOrder (TopologyByExample.ClosedRealRaySums.Space ⊕ unitInterval), @OrderTopology (TopologyByExample.ClosedRealRaySums.Space ⊕ unitInterval) _ o.toPreorder :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndTwoIntervals_linearlyOrderable
-- Result two-closed-rays-and-two-intervals/real-subset: Identification of the complementary real subset
noncomputable example := @TopologyByExample.ClosedRealRaySums.complementInteriorClosureHomeomorph
assert_standard_axioms TopologyByExample.ClosedRealRaySums.complementInteriorClosureHomeomorph
-- tychonoff-cube-two-to-c
noncomputable example : TopologicalSpace TopologyByExample.TychonoffCubeTwoToC.Space := inferInstance
-- tychonoff-cube-two-to-c: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.MediumCluster5MainClosures.TychonoffCubeTwoToCClosures.not_mk_le_two_pow_continuum
-- tychonoff-cube-two-to-c: connected = true
example : PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
    TopologyByExample.TychonoffCubeTwoToC.preconnectedSpace
-- tychonoff-cube-two-to-c: contains-beta-nat = true
example : TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space :=
    TopologyByExample.TychonoffCubeTwoToC.containsBetaNat
-- tychonoff-cube-two-to-c: dyadic = true
example : TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
    TopologyByExample.TychonoffCubeTwoToC.dyadicSpace
-- tychonoff-cube-two-to-c: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.TychonoffCubeTwoToC.Space) :=
    TopologyByExample.MediumCluster5MainClosures.TychonoffCubeTwoToCClosures.not_hasCountableDispersionSet
-- tychonoff-cube-two-to-c: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
    TopologyByExample.MediumCluster5MainClosures.TychonoffCubeTwoToCClosures.locallyInjectivelyPathConnectedSpace
-- tychonoff-cube-two-to-c: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space) :=
    TopologyByExample.TychonoffCubeTwoToC.not_weightAtMostContinuum
-- tychonoff-cube-two-to-c: density-at-most-c = true
example : TopologyByExample.Cardinals.density TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.tychonoffCubePower_density.le.trans (TopologyByExample.Cardinals.Standard.logPower_le_continuum)
-- tychonoff-cube-two-to-c: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
    mt TopologyByExample.Cardinals.density_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_logPower) TopologyByExample.Cardinals.Standard.tychonoffCubePower_density.ge))
-- tychonoff-cube-two-to-c: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.TychonoffCubeTwoToC.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.tychonoffCubePower_piCharacter))
-- tychonoff-cube-two-to-c: gdelta-points = false
example : ¬(∀ x : TopologyByExample.TychonoffCubeTwoToC.Space, IsGδ ({x} : Set TopologyByExample.TychonoffCubeTwoToC.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.tychonoffCubePower_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- tychonoff-cube-two-to-c: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.TychonoffCubeTwoToC.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.tychonoffCubePower_spread))
-- tychonoff-cube-two-to-c: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.tychonoffCubePower_tightness))
-- Condition nonempty of tychonoff-cube-two-to-c
example : Nonempty TopologyByExample.TychonoffCubeTwoToC.Space :=
    TopologyByExample.TychonoffCubeTwoToC.nonempty
-- Condition nontrivial of tychonoff-cube-two-to-c
example : Nontrivial TopologyByExample.TychonoffCubeTwoToC.Space :=
    TopologyByExample.TychonoffCubeTwoToC.nontrivial
-- uniform-corkscrew-cone
noncomputable example : TopologicalSpace TopologyByExample.UniformConeCorkscrew.Space := inferInstance
-- uniform-corkscrew-cone: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.UniformConeCorkscrew.Space :=
    TopologyByExample.UniformConeCorkscrew.injectivelyPathConnectedSpace
-- uniform-corkscrew-cone: cardinality-c = true
example : Cardinal.mk TopologyByExample.UniformConeCorkscrew.Space = Cardinal.continuum :=
    TopologyByExample.UniformConeCorkscrew.cardinality
-- uniform-corkscrew-cone: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.UniformConeCorkscrew.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.UniformConeCorkscrew.not_countableChainCondition
-- uniform-corkscrew-cone: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.TailCleanupMainClosures.uniformConeCorkscrew_not_countablyTightSpace
-- uniform-corkscrew-cone: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.UniformConeCorkscrew.Space :=
    TopologyByExample.UniformConeCorkscrew.countablyMetacompactSpace
-- uniform-corkscrew-cone: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.UniformConeCorkscrew.not_countablyParacompactSpace
-- uniform-corkscrew-cone: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.UniformConeCorkscrew.not_firstCountableTopology
-- uniform-corkscrew-cone: functionally-hausdorff = false
example : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.UniformConeCorkscrew.not_functionallyHausdorffSpace
-- uniform-corkscrew-cone: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.TailCleanupMainClosures.uniformConeCorkscrew_not_hasCountableDispersionSet
-- uniform-corkscrew-cone: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.UniformConeCorkscrew.not_locallyConnectedSpace
-- uniform-corkscrew-cone: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.UniformConeCorkscrew.not_metacompactSpace
-- uniform-corkscrew-cone: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.UniformConeCorkscrew.Space :=
    TopologyByExample.UniformConeCorkscrew.pseudocompactSpace
-- uniform-corkscrew-cone: regular = true
example : RegularSpace TopologyByExample.UniformConeCorkscrew.Space :=
    inferInstance
-- uniform-corkscrew-cone: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.UniformConeCorkscrew.not_isMeagre_univ
-- uniform-corkscrew-cone: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.UniformConeCorkscrew.not_stronglyConnectedSpace
-- uniform-corkscrew-cone: t2 = true
example : T2Space TopologyByExample.UniformConeCorkscrew.Space :=
    inferInstance
-- Condition nonempty of uniform-corkscrew-cone
example : Nonempty TopologyByExample.UniformConeCorkscrew.Space :=
    inferInstance
-- Condition nontrivial of uniform-corkscrew-cone
example : Nontrivial TopologyByExample.UniformConeCorkscrew.Space :=
    inferInstance
-- uniform-ultrafilter-doubled-cantor
noncomputable example : TopologicalSpace TopologyByExample.UniformUltrafilterDoubledCantor := inferInstance
-- uniform-ultrafilter-doubled-cantor: baire = false
example : ¬(BaireSpace TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_baireSpace
-- uniform-ultrafilter-doubled-cantor: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.UniformUltrafilterDoubledCantor :=
    TopologyByExample.UniformUltrafilterDoubledCantor.biconnectedSpace
-- uniform-ultrafilter-doubled-cantor: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_firstCountableTopology
-- uniform-ultrafilter-doubled-cantor: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_hasCountableDispersionSet
-- uniform-ultrafilter-doubled-cantor: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_hasDispersionPoint
-- uniform-ultrafilter-doubled-cantor: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_homogeneousSpace
-- uniform-ultrafilter-doubled-cantor: lindelof = false
example : ¬(LindelofSpace TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_lindelofSpace
-- uniform-ultrafilter-doubled-cantor: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_locallyConnectedSpace
-- uniform-ultrafilter-doubled-cantor: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_paracompactSpace
-- uniform-ultrafilter-doubled-cantor: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_separableSpace
-- uniform-ultrafilter-doubled-cantor: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_sigmaCompactSpace
-- uniform-ultrafilter-doubled-cantor: t1 = true
example : T1Space TopologyByExample.UniformUltrafilterDoubledCantor :=
    TopologyByExample.UniformUltrafilterDoubledCantor.t1Space
-- uniform-ultrafilter-doubled-cantor: t2 = false
example : ¬(T2Space TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_t2Space
-- uniform-ultrafilter-doubled-cantor: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.UniformUltrafilterDoubledCantor, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.uniformDouble_extent))
-- uniform-ultrafilter-doubled-cantor: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UniformUltrafilterDoubledCantor) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.uniformDouble_tightness))
-- uniform-ultrafilter-doubled-cantor: countable-chain-condition = true
example : ∀ S : Set (Set TopologyByExample.UniformUltrafilterDoubledCantor), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.uniformDouble_cellularity (TopologyByExample.Cardinals.aleph0_le_cellularity _))
-- uniform-ultrafilter-doubled-cantor: gdelta-points = true
example : ∀ x : TopologyByExample.UniformUltrafilterDoubledCantor, IsGδ ({x} : Set TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.uniformDouble_pseudocharacter (TopologyByExample.Cardinals.aleph0_le_pseudocharacter _))
-- uniform-ultrafilter-doubled-cantor: cardinality-c = true
example : Cardinal.mk TopologyByExample.UniformUltrafilterDoubledCantor = Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.uniformDouble_size
-- uniform-ultrafilter-doubled-cantor: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.UniformUltrafilterDoubledCantor) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_trans Cardinal.aleph0_lt_aleph_one (lt_of_lt_of_le (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num)) TopologyByExample.Cardinals.Standard.aleph_two_le_uniformCharacter)) TopologyByExample.Cardinals.Standard.uniformDouble_piCharacter))
-- Condition nonempty of uniform-ultrafilter-doubled-cantor
example : Nonempty TopologyByExample.UniformUltrafilterDoubledCantor :=
    inferInstance
-- Condition nontrivial of uniform-ultrafilter-doubled-cantor
example : Nontrivial TopologyByExample.UniformUltrafilterDoubledCantor :=
    TopologyByExample.UniformUltrafilterDoubledCantor.nontrivial
-- uniform-ultrafilter-omega1
noncomputable example : TopologicalSpace TopologyByExample.UniformUltrafilterOmegaOne := inferInstance
-- uniform-ultrafilter-omega1: baire = false
example : ¬(BaireSpace TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_baireSpace
-- uniform-ultrafilter-omega1: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.UniformUltrafilterOmegaOne :=
    TopologyByExample.UniformUltrafilterOmegaOne.biconnectedSpace
-- uniform-ultrafilter-omega1: door = true
example : TopologyByExample.DoorSpace TopologyByExample.UniformUltrafilterOmegaOne :=
    TopologyByExample.UniformUltrafilterOmegaOne.door
-- uniform-ultrafilter-omega1: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_firstCountableTopology
-- uniform-ultrafilter-omega1: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_hasCountableDispersionSet
-- uniform-ultrafilter-omega1: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_hasDispersionPoint
-- uniform-ultrafilter-omega1: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.UniformUltrafilterOmegaOne :=
    TopologyByExample.UniformUltrafilterOmegaOne.homogeneousSpace
-- uniform-ultrafilter-omega1: lindelof = false
example : ¬(LindelofSpace TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_lindelofSpace
-- uniform-ultrafilter-omega1: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.UniformUltrafilterOmegaOne :=
    TopologyByExample.UniformUltrafilterOmegaOne.locallyConnectedSpace
-- uniform-ultrafilter-omega1: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_paracompactSpace
-- uniform-ultrafilter-omega1: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_separableSpace
-- uniform-ultrafilter-omega1: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_sigmaCompactSpace
-- uniform-ultrafilter-omega1: t1 = true
example : T1Space TopologyByExample.UniformUltrafilterOmegaOne :=
    TopologyByExample.UniformUltrafilterOmegaOne.t1Space
-- uniform-ultrafilter-omega1: t2 = false
example : ¬(T2Space TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_t2Space
-- uniform-ultrafilter-omega1: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.UniformUltrafilterOmegaOne, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.uniform_extent))
-- uniform-ultrafilter-omega1: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.uniform_tightness))
-- uniform-ultrafilter-omega1: gdelta-points = true
example : ∀ x : TopologyByExample.UniformUltrafilterOmegaOne, IsGδ ({x} : Set TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.uniform_pseudocharacter)
-- uniform-ultrafilter-omega1: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.UniformUltrafilterOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.uniform_size
-- uniform-ultrafilter-omega1: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.UniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_trans Cardinal.aleph0_lt_aleph_one (lt_of_lt_of_le (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num)) TopologyByExample.Cardinals.Standard.aleph_two_le_uniformCharacter)) TopologyByExample.Cardinals.Standard.uniform_piCharacter))
-- Condition nonempty of uniform-ultrafilter-omega1
example : Nonempty TopologyByExample.UniformUltrafilterOmegaOne :=
    (TopologyByExample.UniformUltrafilterOmegaOne.connectedSpace).toNonempty
-- Condition nontrivial of uniform-ultrafilter-omega1
example : Nontrivial TopologyByExample.UniformUltrafilterOmegaOne :=
    TopologyByExample.UniformUltrafilterOmegaOne.nontrivial
-- upper-topology-lex-direct-sum-omega-one-z
noncomputable example : TopologicalSpace TopologyByExample.SatW2UpperLexSum.Space := inferInstance
-- upper-topology-lex-direct-sum-omega-one-z: compact = false
example : ¬(CompactSpace TopologyByExample.SatW2UpperLexSum.Space) :=
    TopologyByExample.SatW2UpperLexSum.not_compactSpace
-- upper-topology-lex-direct-sum-omega-one-z: open-orbits = true
example : TopologyByExample.OpenOrbitsSpace TopologyByExample.SatW2UpperLexSum.Space :=
    inferInstance
-- upper-topology-lex-direct-sum-omega-one-z: r0 = false
example : ¬(R0Space TopologyByExample.SatW2UpperLexSum.Space) :=
    TopologyByExample.SatW2UpperLexSum.not_r0Space
-- upper-topology-lex-direct-sum-omega-one-z: sequentially-compact = true
example : SeqCompactSpace TopologyByExample.SatW2UpperLexSum.Space :=
    inferInstance
-- Condition nonempty of upper-topology-lex-direct-sum-omega-one-z
example : Nonempty TopologyByExample.SatW2UpperLexSum.Space :=
    inferInstance
-- Condition nontrivial of upper-topology-lex-direct-sum-omega-one-z
example : Nontrivial TopologyByExample.SatW2UpperLexSum.Space :=
    inferInstance
-- weak-p-point-deletion
noncomputable example : TopologicalSpace TopologyByExample.WeakPPointDeletion := inferInstance
-- weak-p-point-deletion: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.WeakPPointDeletion ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.WeakPPointDeletion.cardinality_le
-- weak-p-point-deletion: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.WeakPPointDeletion = Cardinal.continuum) :=
    TopologyByExample.WeakPPointDeletion.not_cardinalityContinuum
-- weak-p-point-deletion: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.WeakPPointDeletion < Cardinal.continuum) :=
    TopologyByExample.WeakPPointDeletion.not_cardinalityLessThanContinuum
-- weak-p-point-deletion: compact = false
example : ¬(CompactSpace TopologyByExample.WeakPPointDeletion) :=
    TopologyByExample.WeakPPointDeletion.not_compactSpace
-- weak-p-point-deletion: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.WeakPPointDeletion) :=
    TopologyByExample.WeakPPointDeletion.not_completelyNormalSpace
-- weak-p-point-deletion: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.WeakPPointDeletion), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.WeakPPointDeletion.not_countableChainCondition
-- weak-p-point-deletion: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.WeakPPointDeletion) :=
    TopologyByExample.TailCleanup2MainClosures.weakPPointDeletion_not_countablyTightSpace
-- weak-p-point-deletion: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.WeakPPointDeletion) :=
    TopologyByExample.WeakPPointDeletion.not_extremallyDisconnected
-- weak-p-point-deletion: omega-bounded = true
example : ∀ s : Set TopologyByExample.WeakPPointDeletion, s.Countable → IsCompact (closure s) :=
    TopologyByExample.WeakPPointDeletion.omegaBounded
-- weak-p-point-deletion: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WeakPPointDeletion) :=
    TopologyByExample.WeakPPointDeletion.not_scatteredSpace
-- weak-p-point-deletion: sequentially-compact = false
example : ¬(SeqCompactSpace TopologyByExample.WeakPPointDeletion) :=
    TopologyByExample.WeakPPointDeletion.not_seqCompactSpace
-- weak-p-point-deletion: sequentially-discrete = true
example : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.WeakPPointDeletion :=
    inferInstance
-- weak-p-point-deletion: t2 = true
example : T2Space TopologyByExample.WeakPPointDeletion :=
    inferInstance
-- weak-p-point-deletion: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.WeakPPointDeletion :=
    inferInstance
-- weak-p-point-deletion: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.WeakPPointDeletion :=
    inferInstance
-- Result weak-p-point-deletion/cardinality: Cardinality of the punctured remainder
noncomputable example := @TopologyByExample.WeakPPointDeletion.cardinality
assert_standard_axioms TopologyByExample.WeakPPointDeletion.cardinality
-- Result weak-p-point-deletion/not-strongly-omega-bounded: Failure of strong ω-boundedness
noncomputable example := @TopologyByExample.WeakPPointDeletion.exists_sigmaCompact_noncompact_closure
assert_standard_axioms TopologyByExample.WeakPPointDeletion.exists_sigmaCompact_noncompact_closure
-- Result weak-p-point-deletion/remainder-copy: A clopen copy of the remainder
noncomputable example := @TopologyByExample.WeakPPointDeletion.exists_isOpenEmbedding
assert_standard_axioms TopologyByExample.WeakPPointDeletion.exists_isOpenEmbedding
-- Condition nonempty of weak-p-point-deletion
example : Nonempty TopologyByExample.WeakPPointDeletion :=
    inferInstance
-- Condition nontrivial of weak-p-point-deletion
example : Nontrivial TopologyByExample.WeakPPointDeletion :=
    inferInstance
-- wilansky-coherence-space
noncomputable example : TopologicalSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace := inferInstance
-- wilansky-coherence-space: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_cardinality_le
-- wilansky-coherence-space: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace = Cardinal.continuum) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_cardinality_c
-- wilansky-coherence-space: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace < Cardinal.continuum) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_cardinality_lt_c
-- wilansky-coherence-space: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    TopologyByExample.CoreOnePointTransfers.coherentSpace_wilanskyCoherence
-- wilansky-coherence-space: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_countablyTight
-- wilansky-coherence-space: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_countablyMetacompact
-- wilansky-coherence-space: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_countablyParacompact
-- wilansky-coherence-space: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_extremallyDisconnected
-- wilansky-coherence-space: kc-space = false
example : ¬(TopologyByExample.KCSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_kcSpace
-- wilansky-coherence-space: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_locallyRelativelyCompact
-- wilansky-coherence-space: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_metacompact
-- wilansky-coherence-space: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_pseudocompact
-- wilansky-coherence-space: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_scattered
-- wilansky-coherence-space: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_semiregular
-- wilansky-coherence-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_separable
-- wilansky-coherence-space: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_sequentiallyDiscrete
-- wilansky-coherence-space: unique-sequential-limits = true
example : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_uniqueSequentialLimits
-- wilansky-coherence-space: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_weaklyLocallyCompact
-- Condition nonempty of wilansky-coherence-space
example : Nonempty TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces07
