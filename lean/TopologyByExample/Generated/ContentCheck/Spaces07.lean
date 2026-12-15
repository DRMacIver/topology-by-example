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
public import TopologyByExample.Spaces.ArensHomeoFixed
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BasicSeparation
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart02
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
public import TopologyByExample.Spaces.DoubleEndpointUS
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Spaces.ExtensionCardinality
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.HyperbolicRegion
public import TopologyByExample.Spaces.HyperbolicRegionProperties
public import TopologyByExample.Spaces.IncidenceBases
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IntegerShiftRigidSpace
public import TopologyByExample.Spaces.KhalimskyOmegaOneOpen
public import TopologyByExample.Spaces.KnasterNonUrysohnBouquet
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MarkedWordSpace
public import TopologyByExample.Spaces.MillerCorkscrewAttachments
public import TopologyByExample.Spaces.MillerNyikosBlowUpSpaces
public import TopologyByExample.Spaces.MillerPowerBlowUps
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NestedInterval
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
public import TopologyByExample.Spaces.SimplifiedArensSquare
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TsabanDSpace
public import TopologyByExample.Spaces.UniformCorkscrewCone
public import TopologyByExample.Spaces.UniformUltrafilterDoubledCantor
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import TopologyByExample.Spaces.UnitInterval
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
public import TopologyByExample.Theorems.ClopenDispersionTreeDimension
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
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
public import TopologyByExample.Theorems.CoordinateCardinalities
public import TopologyByExample.Theorems.CountableDispersionSet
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
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EuclideanCharts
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

namespace TopologyByExample.Generated.ContentCheck.Spaces07

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- baire-space
noncomputable example : TopologicalSpace (ℕ → ℕ) := inferInstance
-- baire-space: admits-topological-group-structure = true
public theorem certecd397ce52c60ad7 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) :=
    TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
-- baire-space: cardinality-c = true
public theorem cert5203e55d819f198c : Cardinal.mk (ℕ → ℕ) = Cardinal.continuum :=
    TopologyByExample.PowerCardinalities.baire
-- baire-space: compact-open-homeo-group = false
public theorem certd312510ce4cfc6ca : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) :=
    TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
-- baire-space: strongly-2-homogeneous = true
public theorem cert06a8c40cb1f42340 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ) :=
    TopologyByExample.HomeoGroups.baire_stronglyTwoHomogeneous
-- baire-space: strongly-locally-homogeneous = true
public theorem cert9ae3d7a9537fc559 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) :=
    TopologyByExample.HomeoGroups.baire_slh
-- baire-space: torsion-homeomorphism-group = false
public theorem certf862cf413f6366d2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ)) :=
    TopologyByExample.HomeoGroups.baire_not_torsion
-- Result baire-space/integer-power: $\mathbb{Z}^{\mathbb{Z}}$ is homeomorphic to $\mathbb{N}^{\mathbb{N}}$
noncomputable example := @TopologyByExample.BaireSpace.nonempty_homeomorph_int_pi_int
assert_standard_axioms TopologyByExample.BaireSpace.nonempty_homeomorph_int_pi_int
-- Condition nonempty of baire-space
public theorem cert34897e7fe48d22c3 : Nonempty (ℕ → ℕ) :=
    inferInstance
-- cantor-cube-omega-one
noncomputable example : TopologicalSpace TopologyByExample.CantorCubeOmegaOne.Space := inferInstance
-- cantor-cube-omega-one: admits-topological-group-structure = true
public theorem certf6011bb589783cb7 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.boolPower_admitsTopologicalGroupStructure
-- Case 1 of cantor-cube-omega-one/cardinality-at-most-c: continuum-power-aleph-one → cardinality-at-most-c = true
public theorem certdf9c6d7480e0fdb0 : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum) :=
    TopologyByExample.CantorCubeOmegaOne.cardinalityAtMostContinuum_of_two_pow_aleph_one
-- Case 2 of cantor-cube-omega-one/cardinality-at-most-c: ~continuum-power-aleph-one → cardinality-at-most-c = false
public theorem cert1dedb0217bdcfd6b : (¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space ≤ Cardinal.continuum)) :=
    TopologyByExample.CantorCubeOmegaOne.not_cardinalityAtMostContinuum_of_two_pow_aleph_one_ne
-- Case 1 of cantor-cube-omega-one/cardinality-c: continuum-power-aleph-one → cardinality-c = true
public theorem cert6377b5b5c1f904dc : (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) → (Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space = Cardinal.continuum) :=
    TopologyByExample.CardinalityOnlyMainClosures.cantorCubeOmegaOne_cardinalityContinuum_of_two_pow_aleph_one
-- Case 2 of cantor-cube-omega-one/cardinality-c: ~continuum-power-aleph-one → cardinality-c = false
public theorem cert73dee370113ad5ea : (¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space = Cardinal.continuum)) :=
    TopologyByExample.CardinalityOnlyMainClosures.cantorCubeOmegaOne_not_cardinalityContinuum_of_two_pow_aleph_one_ne
-- cantor-cube-omega-one: cardinality-less-than-c = false
public theorem cert3de463d77e0d1695 : ¬(Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space < Cardinal.continuum) :=
    TopologyByExample.CardinalityOnlyMainClosures.cantorCubeOmegaOne_not_cardinalityLessThanContinuum
-- cantor-cube-omega-one: compact = true
public theorem certb08038fe68137cfb : CompactSpace TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.compactSpace
-- cantor-cube-omega-one: connected = false
public theorem cert32cab43379a279e5 : ¬(PreconnectedSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
    TopologyByExample.CantorCubeOmegaOne.not_preconnectedSpace
-- Case 1 of cantor-cube-omega-one/contains-beta-nat: ch → contains-beta-nat = true
public theorem certd4709d23571bf7d4 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space) :=
    TopologyByExample.CantorCubeOmegaOne.containsBetaNat_of_ch
-- Case 2 of cantor-cube-omega-one/contains-beta-nat: ~ch → contains-beta-nat = false
public theorem cert93b69b1f0c7bb685 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeOmegaOne.Space)) :=
    TopologyByExample.CantorCubeOmegaOne.not_containsBetaNat_of_ne_ch
-- cantor-cube-omega-one: countable-pi-character = false
public theorem cert191748fac6f2ac80 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CantorCubeOmegaOne.Space) :=
    TopologyByExample.ForbiddenTriples.cube_pi
-- cantor-cube-omega-one: dyadic = true
public theorem certa32d81c0b04feac1 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.dyadicSpace
-- cantor-cube-omega-one: has-nontrivial-convergent-sequence = true
public theorem cert81ce637d2c40cd27 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.hasNontrivialConvergentSequence
-- cantor-cube-omega-one: metrizable = false
public theorem certfbbc6cc3d09f38b5 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
    TopologyByExample.CantorCubeOmegaOne.not_metrizableSpace
-- cantor-cube-omega-one: separable = true
public theorem certb31c893e58a3f644 : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.separableSpace
-- Case 1 of cantor-cube-omega-one/sequentially-compact: ~splitting-number-aleph-one → sequentially-compact = true
public theorem cert9d017479de5a817f : (¬(TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1)) → (SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
    TopologyByExample.CantorCubeOmegaOne.seqCompactSpace_of_splittingNumber_ne_aleph_one
-- Case 2 of cantor-cube-omega-one/sequentially-compact: splitting-number-aleph-one → sequentially-compact = false
public theorem cert3451557556094a4d : (TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) → (¬(SeqCompactSpace TopologyByExample.CantorCubeOmegaOne.Space)) :=
    TopologyByExample.CantorCubeOmegaOne.not_seqCompactSpace_of_splittingNumber_eq_aleph_one
-- cantor-cube-omega-one: t2 = true
public theorem cert10f71d61edfd5b8c : T2Space TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.t2Space
-- cantor-cube-omega-one: weight-at-most-c = true
public theorem cert4bddb319d9267531 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.weightAtMostContinuum
-- cantor-cube-omega-one: zero-dimensional = true
public theorem cert6e57db3bc3b14e99 : ZeroDimensionalSpace TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.zeroDimensionalSpace
-- cantor-cube-omega-one: gdelta-points = false
public theorem cert2ff73f0511bd4659 : ¬(∀ x : TopologyByExample.CantorCubeOmegaOne.Space, IsGδ ({x} : Set TopologyByExample.CantorCubeOmegaOne.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.cantorCubeOne_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- cantor-cube-omega-one: countable-spread = false
public theorem cert019f92f20232ee90 : ¬(TopologyByExample.CountableSpread TopologyByExample.CantorCubeOmegaOne.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.cantorCubeOne_spread))
-- cantor-cube-omega-one: countable-tightness = false
public theorem cert790bee449ddc2fb1 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeOmegaOne.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.cantorCubeOne_tightness))
-- cantor-cube-omega-one: cardinality-aleph-one = false
public theorem certbf98157b1aebc75e : ¬(Cardinal.mk TopologyByExample.CantorCubeOmegaOne.Space = Cardinal.aleph 1) :=
    ne_of_gt ((Cardinal.cantor _).trans_eq TopologyByExample.Cardinals.Standard.cantorCubeOne_size.symm)
-- Condition nonempty of cantor-cube-omega-one
public theorem cert14767e9c9889ffc9 : Nonempty TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.nonempty
-- Condition nontrivial of cantor-cube-omega-one
public theorem certdb1563315d4e5066 : Nontrivial TopologyByExample.CantorCubeOmegaOne.Space :=
    TopologyByExample.CantorCubeOmegaOne.nontrivial
-- cantor-cube-two-to-c
noncomputable example : TopologicalSpace TopologyByExample.CantorCubeTwoToC.Space := inferInstance
-- cantor-cube-two-to-c: admits-topological-group-structure = true
public theorem cert8ca2525ec7b44cf6 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeTwoToC.Space :=
    TopologyByExample.boolPower_admitsTopologicalGroupStructure
-- cantor-cube-two-to-c: cardinality-at-most-2-to-c = false
public theorem certf2bcef8da7ba9840 : ¬(Cardinal.mk TopologyByExample.CantorCubeTwoToC.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.CardinalityOnlyMainClosures.cantorCubeTwoToC_not_cardinalityAtMostTwoToC
-- cantor-cube-two-to-c: contains-beta-nat = true
public theorem cert2b3c2e67f4979c82 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space :=
    TopologyByExample.CantorCubeTwoToC.containsBetaNat
-- cantor-cube-two-to-c: dyadic = true
public theorem certe7c70a532ad4d1d7 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space :=
    TopologyByExample.CantorCubeTwoToC.dyadicSpace
-- cantor-cube-two-to-c: weight-at-most-c = false
public theorem cert765e4b76a7a042cc : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) :=
    TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
-- cantor-cube-two-to-c: zero-dimensional = true
public theorem cert40b25bc12e0f17b3 : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space :=
    TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace
-- cantor-cube-two-to-c: density-at-most-c = true
public theorem certe18a058aedf65e92 : TopologyByExample.Cardinals.density TopologyByExample.CantorCubeTwoToC.Space ≤ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.cantorCubePower_density.le.trans (TopologyByExample.Cardinals.Standard.logPower_le_continuum)
-- cantor-cube-two-to-c: separable = false
public theorem cert8fb09e651c18d514 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
    mt TopologyByExample.Cardinals.density_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_logPower) TopologyByExample.Cardinals.Standard.cantorCubePower_density.ge))
-- cantor-cube-two-to-c: countable-pi-character = false
public theorem certd8158f672e6afddd : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CantorCubeTwoToC.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.cantorCubePower_piCharacter))
-- cantor-cube-two-to-c: gdelta-points = false
public theorem cert846374191e58667d : ¬(∀ x : TopologyByExample.CantorCubeTwoToC.Space, IsGδ ({x} : Set TopologyByExample.CantorCubeTwoToC.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.cantorCubePower_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- cantor-cube-two-to-c: countable-spread = false
public theorem certb3baa12c853afc14 : ¬(TopologyByExample.CountableSpread TopologyByExample.CantorCubeTwoToC.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.cantorCubePower_spread))
-- cantor-cube-two-to-c: countable-tightness = false
public theorem cert1ecc61e96a9cabbd : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CantorCubeTwoToC.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.cantorCubePower_tightness))
-- Condition nonempty of cantor-cube-two-to-c
public theorem certab569476ce1fb035 : Nonempty TopologyByExample.CantorCubeTwoToC.Space :=
    TopologyByExample.CantorCubeTwoToC.nonempty
-- Condition nontrivial of cantor-cube-two-to-c
public theorem certcd046795c2036413 : Nontrivial TopologyByExample.CantorCubeTwoToC.Space :=
    TopologyByExample.CantorCubeTwoToC.nontrivial
-- clopen-dispersion-tree
noncomputable example : TopologicalSpace TopologyByExample.ClopenDispersionTree.Space := inferInstance
-- clopen-dispersion-tree: completely-metrizable = true
public theorem cert558dc7cd2fc9c3a0 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClopenDispersionTree.Space :=
    inferInstance
-- clopen-dispersion-tree: finite-dimensional = true
public theorem cert6fc22142fcd01d6a : TopologyByExample.FiniteDimensionalSpace TopologyByExample.ClopenDispersionTree.Space :=
    TopologyByExample.ClopenDispersionTree.instFiniteDimensionalSpace
-- clopen-dispersion-tree: has-dispersion-point = true
public theorem certdeeedc09d70f736c : TopologyByExample.HasDispersionPoint TopologyByExample.ClopenDispersionTree.Space :=
    inferInstance
-- clopen-dispersion-tree: second-countable = true
public theorem certef73758e561122bc : SecondCountableTopology TopologyByExample.ClopenDispersionTree.Space :=
    inferInstance
-- clopen-dispersion-tree: subsingleton = false
public theorem certda0fe7808bfef67d : ¬(Subsingleton TopologyByExample.ClopenDispersionTree.Space) :=
    TopologyByExample.clopenDispersionTree_not_subsingleton
-- Result clopen-dispersion-tree/polish-binary-function-group: A Polish binary function group on the puncture
noncomputable example := @TopologyByExample.ClopenDispersionTree.polish_binary_function_group_puncture
assert_standard_axioms TopologyByExample.ClopenDispersionTree.polish_binary_function_group_puncture
-- Result clopen-dispersion-tree/puncture-clopen-pi-base: No countable clopen refinement family in the puncture
noncomputable example := @TopologyByExample.ClopenDispersionTree.puncture_no_countable_clopen_pi_base
assert_standard_axioms TopologyByExample.ClopenDispersionTree.puncture_no_countable_clopen_pi_base
-- Condition nonempty of clopen-dispersion-tree
public theorem certa3ecb307a196a628 : Nonempty TopologyByExample.ClopenDispersionTree.Space :=
    inferInstance
-- Condition nontrivial of clopen-dispersion-tree
public theorem cert324b68539244b71e : Nontrivial TopologyByExample.ClopenDispersionTree.Space :=
    inferInstance
-- cofinite-with-discrete-tail
noncomputable example : TopologicalSpace TopologyByExample.CofiniteWithDiscreteTail := inferInstance
-- cofinite-with-discrete-tail: arc-connected = true
public theorem certa11bd3b541a47ecd : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.CofiniteWithDiscreteTail.arcConnectedSpace
-- cofinite-with-discrete-tail: cardinality-c = true
public theorem certe8f9e54a34343d32 : Cardinal.mk TopologyByExample.CofiniteWithDiscreteTail = Cardinal.continuum :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_card
-- cofinite-with-discrete-tail: coherent = true
public theorem cert0f20ec0a5f15a0b7 : TopologyByExample.CoherentSpace TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_coherentSpace
-- cofinite-with-discrete-tail: countably-metacompact = false
public theorem cert38249e51951f17f5 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
    TopologyByExample.CofiniteWithDiscreteTail.not_countablyMetacompactSpace
-- cofinite-with-discrete-tail: first-countable = false
public theorem cert1b320a21202133ab : ¬(FirstCountableTopology TopologyByExample.CofiniteWithDiscreteTail) :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_not_firstCountableTopology
-- cofinite-with-discrete-tail: frechet-urysohn = true
public theorem cert0d71bed02ac6c049 : FrechetUrysohnSpace TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_frechetUrysohnSpace
-- cofinite-with-discrete-tail: has-countable-dispersion-set = false
public theorem cert9917ee84924f5c8f : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CofiniteWithDiscreteTail) :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_not_hasCountableDispersionSet
-- cofinite-with-discrete-tail: hyperconnected = true
public theorem certfefa1a25f8b3d0ff : PreirreducibleSpace TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.CofiniteWithDiscreteTail.preirreducibleSpace
-- cofinite-with-discrete-tail: locally-arc-connected = true
public theorem certb46b72bffd896727 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.CofiniteWithDiscreteTail.locallyArcConnectedSpace
-- cofinite-with-discrete-tail: locally-compact = true
public theorem certedf17a9926b2e304 : LocallyCompactSpace TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_locallyCompactSpace
-- cofinite-with-discrete-tail: second-category = true
public theorem cert729f73581f5a728e : ¬ IsMeagre (Set.univ : Set TopologyByExample.CofiniteWithDiscreteTail) :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_secondCategory
-- cofinite-with-discrete-tail: separable = true
public theorem cert56b3574fcab39cb7 : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_separableSpace
-- cofinite-with-discrete-tail: sigma-compact = true
public theorem cert16587f4d8b0e8b4a : SigmaCompactSpace TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.MediumCluster6MainClosures.cofiniteTail_sigmaCompactSpace
-- cofinite-with-discrete-tail: t1 = true
public theorem cert73f5a3c7edf8d287 : T1Space TopologyByExample.CofiniteWithDiscreteTail :=
    TopologyByExample.CofiniteWithDiscreteTail.t1Space
-- cofinite-with-discrete-tail: unique-sequential-limits = false
public theorem certb35ac0e49462f639 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CofiniteWithDiscreteTail) :=
    TopologyByExample.MultipleLimits.tail
-- Condition nonempty of cofinite-with-discrete-tail
public theorem cert723ee1cfb04df432 : Nonempty TopologyByExample.CofiniteWithDiscreteTail :=
    inferInstance
-- Condition nontrivial of cofinite-with-discrete-tail
public theorem cert5b7a360908c2f70c : Nontrivial TopologyByExample.CofiniteWithDiscreteTail :=
    inferInstance
-- cohen-modified-plank
noncomputable example : TopologicalSpace TopologyByExample.CohenModifiedPlank := inferInstance
-- cohen-modified-plank: cardinality-aleph-one = true
public theorem cert21ff8313c77f78fe : Cardinal.mk TopologyByExample.CohenModifiedPlank = Cardinal.aleph 1 :=
    TopologyByExample.CohenModifiedPlank.cardinality
-- cohen-modified-plank: cardinality-at-most-2-to-c = true
public theorem cert262e9f6af35ac899 : Cardinal.mk TopologyByExample.CohenModifiedPlank ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CohenModifiedPlank.cardinalityAtMostTwoToContinuum
-- cohen-modified-plank: cardinality-at-most-c = true
public theorem cert82e8eac7af3b5b78 : Cardinal.mk TopologyByExample.CohenModifiedPlank ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.CohenModifiedPlank.cardinality
-- Case 1 of cohen-modified-plank/cardinality-c: ch → cardinality-c = true
public theorem cert7f0b6cf15b963ea0 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.CohenModifiedPlank = Cardinal.continuum) :=
    TopologyByExample.CohenModifiedPlank.cardinalityContinuum_of_ch
-- Case 2 of cohen-modified-plank/cardinality-c: ~ch → cardinality-c = false
public theorem certc5cc560b31075493 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.CohenModifiedPlank = Cardinal.continuum)) :=
    TopologyByExample.CohenModifiedPlank.not_cardinalityContinuum_of_not_ch
-- Case 1 of cohen-modified-plank/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert25181dcaa99d1f1c : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.CohenModifiedPlank < Cardinal.continuum)) :=
    TopologyByExample.CohenModifiedPlank.not_cardinalityLessThanContinuum_of_ch
-- Case 2 of cohen-modified-plank/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert06d1e96b774cc5be : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.CohenModifiedPlank < Cardinal.continuum) :=
    TopologyByExample.CohenModifiedPlank.cardinalityLessThanContinuum_of_not_ch
-- cohen-modified-plank: completely-normal = true
public theorem cert74a1ca2aa15490a5 : CompletelyNormalSpace TopologyByExample.CohenModifiedPlank :=
    inferInstance
-- cohen-modified-plank: countable-chain-condition = false
public theorem certaecef4fc479fad76 : ¬(∀ S : Set (Set TopologyByExample.CohenModifiedPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.CohenModifiedPlank.not_countableChainCondition
-- cohen-modified-plank: countable-tightness = false
public theorem certfe667e7df4b48907 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_tight
-- cohen-modified-plank: countable = false
public theorem cert2206e6ac027e716e : ¬(Countable TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_countable
-- cohen-modified-plank: countably-paracompact = true
public theorem cert475253061c271ffd : TopologyByExample.CountablyParacompactSpace TopologyByExample.CohenModifiedPlank :=
    TopologyByExample.CohenModifiedPlank.countablyParacompactSpace
-- cohen-modified-plank: first-countable = false
public theorem cert8d7812524ba7d616 : ¬(FirstCountableTopology TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_firstCountableTopology
-- cohen-modified-plank: fully-t4 = false
public theorem certf51ef1ec923f8d67 : ¬(TopologyByExample.FullyT4Space TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_fullyT4Space
-- cohen-modified-plank: has-isolated-point = true
public theorem cert8c2d8fe14f884fe8 : TopologyByExample.HasIsolatedPoint TopologyByExample.CohenModifiedPlank :=
    TopologyByExample.CohenModifiedPlank.hasIsolatedPoint
-- cohen-modified-plank: metacompact = false
public theorem cert471decd50cf2afdd : ¬(TopologyByExample.MetacompactSpace TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_metacompactSpace
-- cohen-modified-plank: monotonically-normal = true
public theorem certb36b06a59bb5c2e9 : TopologyByExample.MonotonicallyNormalSpace TopologyByExample.CohenModifiedPlank :=
    TopologyByExample.CohenModifiedPlank.monotoneNormal
-- cohen-modified-plank: perfectly-normal = false
public theorem cert3df4e526abba9cde : ¬(PerfectlyNormalSpace TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_perfectlyNormalSpace
-- cohen-modified-plank: pseudocompact = false
public theorem cert239b3c91e3f12062 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_pseudocompactSpace
-- cohen-modified-plank: scattered = true
public theorem cert566a24105b2feb98 : TopologyByExample.ScatteredSpace TopologyByExample.CohenModifiedPlank :=
    TopologyByExample.CohenModifiedPlank.scatteredSpace
-- cohen-modified-plank: sequentially-discrete = false
public theorem cert597779ad8a93e3c9 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_sequentiallyDiscreteSpace
-- cohen-modified-plank: strongly-collectionwise-normal = false
public theorem certba75c007a99202b5 : ¬(TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_strongCollectionwise
-- cohen-modified-plank: strongly-zero-dimensional = true
public theorem certca941d4e4355af18 : TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.CohenModifiedPlank :=
    TopologyByExample.CohenModifiedPlank.stronglyZeroDimensional
-- cohen-modified-plank: t2 = true
public theorem certa0c691b2d13eebb8 : T2Space TopologyByExample.CohenModifiedPlank :=
    inferInstance
-- cohen-modified-plank: weakly-lindelof = false
public theorem cert00264bef1a6594bc : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_weaklyLindelof
-- cohen-modified-plank: weakly-locally-compact = false
public theorem certbac02c69317ba57a : ¬(WeaklyLocallyCompactSpace TopologyByExample.CohenModifiedPlank) :=
    TopologyByExample.CohenModifiedPlank.not_weaklyLocallyCompactSpace
-- cohen-modified-plank: zero-dimensional = true
public theorem cert30aabd5cf782f8ff : ZeroDimensionalSpace TopologyByExample.CohenModifiedPlank :=
    inferInstance
-- cohen-modified-plank: weight-at-most-c = true
public theorem certab19bea3d595e526 : TopologyByExample.WeightAtMostContinuum TopologyByExample.CohenModifiedPlank :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_cohen.trans Cardinal.aleph_one_le_continuum)
-- cohen-modified-plank: countable-pi-character = false
public theorem cert57b4143955ac358b : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.CohenModifiedPlank) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_cohen))
-- cohen-modified-plank: gdelta-points = false
public theorem cert8dc4897e90c6cfc0 : ¬(∀ x : TopologyByExample.CohenModifiedPlank, IsGδ ({x} : Set TopologyByExample.CohenModifiedPlank)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.pseudocharacter_cohen)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- cohen-modified-plank: countable-extent = false
public theorem certda1a07ab76d2d393 : ¬(∀ s : Set TopologyByExample.CohenModifiedPlank, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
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
public theorem certa1988fe56866f029 : Nonempty TopologyByExample.CohenModifiedPlank :=
    inferInstance
-- Condition nontrivial of cohen-modified-plank
public theorem certfcf06d950bf08ece : Nontrivial TopologyByExample.CohenModifiedPlank :=
    inferInstance
-- column-limit-grid
noncomputable example : TopologicalSpace TopologyByExample.ColumnLimitGrid := inferInstance
-- column-limit-grid: compact-open-basis = true
public theorem cert80e7f567262f2aa2 : PrespectralSpace TopologyByExample.ColumnLimitGrid :=
    inferInstance
-- column-limit-grid: compact = false
public theorem cert1543e11ec6f88032 : ¬(CompactSpace TopologyByExample.ColumnLimitGrid) :=
    TopologyByExample.ColumnLimitGrid.not_compactSpace
-- column-limit-grid: countable = true
public theorem cert2b8352c8d2731e52 : Countable TopologyByExample.ColumnLimitGrid :=
    inferInstance
-- column-limit-grid: countably-paracompact = false
public theorem certa0638061cafb774b : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ColumnLimitGrid) :=
    TopologyByExample.MediumCluster10.columnLimitGrid_not_countablyParacompactSpace
-- column-limit-grid: extremally-disconnected = false
public theorem cert8d2a9cb32840702b : ¬(ExtremallyDisconnected TopologyByExample.ColumnLimitGrid) :=
    TopologyByExample.MediumCluster10.columnLimitGrid_not_extremallyDisconnected
-- column-limit-grid: first-countable = true
public theorem certca96c06f8ef95869 : FirstCountableTopology TopologyByExample.ColumnLimitGrid :=
    inferInstance
-- column-limit-grid: locally-relatively-compact = false
public theorem cert4ab016b8da71f6ec : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.ColumnLimitGrid) :=
    TopologyByExample.MediumCluster10.columnLimitGrid_not_locallyRelativelyCompactSpace
-- column-limit-grid: paracompact = false
public theorem cert90253d81d14c38e6 : ¬(ParacompactSpace TopologyByExample.ColumnLimitGrid) :=
    TopologyByExample.ColumnLimitGrid.not_paracompactSpace
-- column-limit-grid: pseudocompact = true
public theorem cert640ff505ed19af98 : TopologyByExample.PseudocompactSpace TopologyByExample.ColumnLimitGrid :=
    TopologyByExample.MediumCluster10.columnLimitGrid_pseudocompactSpace
-- column-limit-grid: scattered = true
public theorem cert9415ef96336d5704 : TopologyByExample.ScatteredSpace TopologyByExample.ColumnLimitGrid :=
    TopologyByExample.ColumnLimitGrid.scatteredSpace
-- column-limit-grid: semiregular = false
public theorem cert54ad812ee1f006ea : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ColumnLimitGrid) :=
    TopologyByExample.MediumCluster10.columnLimitGrid_not_semiregularSpace
-- column-limit-grid: t1 = true
public theorem cert573cef73ffc8fd34 : T1Space TopologyByExample.ColumnLimitGrid :=
    inferInstance
-- column-limit-grid: unique-sequential-limits = false
public theorem cert623824573d6dc415 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ColumnLimitGrid) :=
    TopologyByExample.ColumnLimitGrid.not_uniqueSequentialLimitsSpace
-- Condition nonempty of column-limit-grid
public theorem cert9e31d70be415db88 : Nonempty TopologyByExample.ColumnLimitGrid :=
    inferInstance
-- Condition nontrivial of column-limit-grid
public theorem cert731b4479282c4b0d : Nontrivial TopologyByExample.ColumnLimitGrid :=
    inferInstance
-- compact-ultrafilter-cantor
noncomputable example : TopologicalSpace TopologyByExample.CompactUltrafilterCantor := inferInstance
-- compact-ultrafilter-cantor: biconnected = true
public theorem cert9cb634fd7163a745 : TopologyByExample.BiconnectedSpace TopologyByExample.CompactUltrafilterCantor :=
    TopologyByExample.CompactUltrafilterCantor.biconnectedSpace
-- compact-ultrafilter-cantor: cardinality-c = true
public theorem cert8962334cfabd0c45 : Cardinal.mk TopologyByExample.CompactUltrafilterCantor = Cardinal.continuum :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_cardinal_eq
-- compact-ultrafilter-cantor: coherent = false
public theorem cert4618b60988b6f741 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CompactUltrafilterCantor) :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_not_coherentSpace
-- compact-ultrafilter-cantor: compact = true
public theorem certb5d65757374608de : CompactSpace TopologyByExample.CompactUltrafilterCantor :=
    TopologyByExample.CompactUltrafilterCantor.compactSpace
-- compact-ultrafilter-cantor: countable-tightness = true
public theorem cert29c68b8207c26872 : TopologyByExample.CountablyTightSpace TopologyByExample.CompactUltrafilterCantor :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_countablyTightSpace
-- compact-ultrafilter-cantor: has-countable-dispersion-set = true
public theorem cert2f3281a979441e15 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactUltrafilterCantor :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_hasCountableDispersionSet
-- compact-ultrafilter-cantor: has-dispersion-point = false
public theorem certabe4be32041aa19a : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactUltrafilterCantor) :=
    TopologyByExample.CompactUltrafilterCantor.not_hasDispersionPoint
-- compact-ultrafilter-cantor: locally-compact = false
public theorem certfe40e29e7357ee81 : ¬(LocallyCompactSpace TopologyByExample.CompactUltrafilterCantor) :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_not_locallyCompactSpace
-- compact-ultrafilter-cantor: second-category = true
public theorem cert626f179390f8d2c1 : ¬ IsMeagre (Set.univ : Set TopologyByExample.CompactUltrafilterCantor) :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_not_isMeagre_univ
-- compact-ultrafilter-cantor: semiregular = false
public theorem cert5cac17099ee04ff2 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CompactUltrafilterCantor) :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_not_semiregularSpace
-- compact-ultrafilter-cantor: separable = true
public theorem cert7b6b351c3e9a2bd5 : TopologicalSpace.SeparableSpace TopologyByExample.CompactUltrafilterCantor :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_separableSpace
-- compact-ultrafilter-cantor: sequential = false
public theorem cert35b43e864f940931 : ¬(SequentialSpace TopologyByExample.CompactUltrafilterCantor) :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_not_sequentialSpace
-- compact-ultrafilter-cantor: sequentially-compact = true
public theorem cert7e24cac3f7ea79d4 : SeqCompactSpace TopologyByExample.CompactUltrafilterCantor :=
    TopologyByExample.MainClosures.compactUltrafilterCantor_seqCompactSpace
-- compact-ultrafilter-cantor: strongly-connected = false
public theorem cert239088fd16e30669 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CompactUltrafilterCantor) :=
    TopologyByExample.CompactUltrafilterCantor.not_stronglyConnectedSpace
-- compact-ultrafilter-cantor: unique-sequential-limits = false
public theorem certd7c93c720cfb9177 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CompactUltrafilterCantor) :=
    TopologyByExample.CantorDoubleLimits.ultra
-- Condition nonempty of compact-ultrafilter-cantor
public theorem certa2a6bc473eb11200 : Nonempty TopologyByExample.CompactUltrafilterCantor :=
    inferInstance
-- Condition nontrivial of compact-ultrafilter-cantor
public theorem cert444207dce6545eb6 : Nontrivial TopologyByExample.CompactUltrafilterCantor :=
    inferInstance
-- countable-dense-extension-bing-example-h
noncomputable example : TopologicalSpace TopologyByExample.CountableDenseExtensionBingExampleH.Space := inferInstance
-- countable-dense-extension-bing-example-h: countable-dense-homogeneous = false
public theorem certe0511a005b93b90e : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CountableDenseExtensionBingExampleH.Space) :=
    TopologyByExample.CountableDenseExtensionBingExampleH.not_countableDenseHomogeneousSpace
-- countable-dense-extension-bing-example-h: countable-pi-weight = true
public theorem cert41aacfd030365063 : TopologyByExample.CountablePiWeight TopologyByExample.CountableDenseExtensionBingExampleH.Space :=
    TopologyByExample.CountableDenseExtensionBingExampleH.countablePiWeight
-- countable-dense-extension-bing-example-h: countable-tightness = false
public theorem certf1302aa18ad21ab9 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CountableDenseExtensionBingExampleH.Space) :=
    TopologyByExample.CountableDenseExtensionBingExampleH.not_countablyTightSpace
-- countable-dense-extension-bing-example-h: gdelta-space = true
public theorem cert35709fd9f97b4cac : TopologyByExample.GDeltaSpace TopologyByExample.CountableDenseExtensionBingExampleH.Space :=
    TopologyByExample.CountableDenseExtensionBingExampleH.gDeltaSpace
-- countable-dense-extension-bing-example-h: k2-hausdorff = false
public theorem cert701707fc3cd4c866 : ¬(TopologyByExample.CompactTests.KTwoHausdorff TopologyByExample.CountableDenseExtensionBingExampleH.Space) :=
    TopologyByExample.CountableDenseExtensionBingExampleH.not_kTwoHausdorff
-- countable-dense-extension-bing-example-h: kc-space = false
public theorem cert93ea5babbcaeba7e : ¬(TopologyByExample.KCSpace TopologyByExample.CountableDenseExtensionBingExampleH.Space) :=
    TopologyByExample.CountableDenseExtensionBingExampleH.not_kcSpace
-- countable-dense-extension-bing-example-h: t1 = true
public theorem cert808030f408bc1783 : T1Space TopologyByExample.CountableDenseExtensionBingExampleH.Space :=
    TopologyByExample.CountableDenseExtensionBingExampleH.t1Space
-- Condition nonempty of countable-dense-extension-bing-example-h
public theorem certdc61125f22072252 : Nonempty TopologyByExample.CountableDenseExtensionBingExampleH.Space :=
    inferInstance
-- Condition nontrivial of countable-dense-extension-bing-example-h
public theorem cert3a1b9d966ca5881e : Nontrivial TopologyByExample.CountableDenseExtensionBingExampleH.Space :=
    inferInstance
-- countable-power-novak-space
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.NovakSpace.Carrier) := inferInstance
-- countable-power-novak-space: countably-compact = false
public theorem cert1a0911d69fc0361d : ¬(CountablyCompactSpace (ℕ → TopologyByExample.NovakSpace.Carrier)) :=
    TopologyByExample.CorePowerTransfers.not_countablyCompactSpace_pi_nat_novak
-- countable-power-novak-space: limit-point-compact = false
public theorem cert0a833f5a7a9e5a5f : ¬(∀ s : Set (ℕ → TopologyByExample.NovakSpace.Carrier), s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.CorePowerTransfers.not_limitPointCompact_pi_nat_novak
-- countable-power-novak-space: pseudocompact = false
public theorem certb4a01d434102d167 : ¬(TopologyByExample.PseudocompactSpace (ℕ → TopologyByExample.NovakSpace.Carrier)) :=
    TopologyByExample.CorePowerTransfers.not_pseudocompactSpace_pi_nat_novak
-- countable-power-novak-space: cardinality-2-to-c = true
public theorem cert07ea1336ef5c4d4a : Cardinal.mk (ℕ → TopologyByExample.NovakSpace.Carrier) = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.novakPower_size
-- countable-power-novak-space: countable-spread = false
public theorem cert0da053c7141c5069 : ¬(TopologyByExample.CountableSpread (ℕ → TopologyByExample.NovakSpace.Carrier)) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakPower_spread))
-- countable-power-novak-space: countable-tightness = false
public theorem cert062af3c19c8eec30 : ¬(TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.NovakSpace.Carrier)) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakPower_tightness))
-- countable-power-novak-space: gdelta-points = false
public theorem cert48cd383d4da43c03 : ¬(∀ x : (ℕ → TopologyByExample.NovakSpace.Carrier), IsGδ ({x} : Set (ℕ → TopologyByExample.NovakSpace.Carrier))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakPower_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- countable-power-novak-space: lindelof = false
public theorem certd042a073aabdf65f : ¬(LindelofSpace (ℕ → TopologyByExample.NovakSpace.Carrier)) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novakPower_lindelofDegree))
-- countable-power-novak-space: countable-pi-weight = true
public theorem cert37a8ae4ec370882f : TopologyByExample.CountablePiWeight (ℕ → TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.novakPower_piWeight (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- Condition nonempty of countable-power-novak-space
public theorem certcd28272681d21ea7 : Nonempty (ℕ → TopologyByExample.NovakSpace.Carrier) :=
    inferInstance
-- deleted-diameter
noncomputable example : TopologicalSpace TopologyByExample.DeletedDiameter := inferInstance
-- deleted-diameter: baire = true
public theorem cert2ce5b403b14a61b0 : BaireSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.baireSpace
-- deleted-diameter: cardinality-c = true
public theorem cert847cf19d763d1e68 : Cardinal.mk TopologyByExample.DeletedDiameter = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.deletedDiameter
-- deleted-diameter: closed-discrete-continuum = true
public theorem cert2b4fdfffc9607904 : ∃ s : Set TopologyByExample.DeletedDiameter, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.DeletedDiameter.exists_closed_discrete_continuum_le
-- deleted-diameter: countably-metacompact = true
public theorem certfd5a04ffe3d91e6d : TopologyByExample.CountablyMetacompactSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.countablyMetacompactSpace
-- deleted-diameter: developable = false
public theorem cert04bab08e445bfbdf : ¬(TopologyByExample.Develop.Developable TopologyByExample.DeletedDiameter) :=
    TopologyByExample.Develop.diameter_not_dev
-- deleted-diameter: first-countable = true
public theorem certe9637cc850f136a5 : FirstCountableTopology TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.firstCountableTopology
-- deleted-diameter: fixed-point-property = false
public theorem cert638308e166912c26 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.DeletedDiameter) :=
    TopologyByExample.DeletedDiameter.not_fixedPointProperty
-- deleted-diameter: has-countable-dispersion-set = false
public theorem cert7c44ad38251506d6 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DeletedDiameter) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.deletedDiameter_not_hasCountableDispersionSet
-- deleted-diameter: has-cut-point = false
public theorem certe94f05aff457acce : ¬(TopologyByExample.HasCutPoint TopologyByExample.DeletedDiameter) :=
    TopologyByExample.CutMore.diameter
-- deleted-diameter: homogeneous = true
public theorem cert9a5f87a0e37173d9 : TopologyByExample.HomogeneousSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiscPlane.homogeneous
-- deleted-diameter: locally-arc-connected = true
public theorem certa7b65317fbb698e1 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.locallyArcConnectedSpace
-- deleted-diameter: locally-metrizable = false
public theorem cert13864f37cdff7711 : ¬(TopologyByExample.LocallyMetrizableSpace TopologyByExample.DeletedDiameter) :=
    TopologyByExample.LocalMore.diameter
-- deleted-diameter: path-connected = true
public theorem certa16e94ee64e61cdb : TopologyByExample.PathPreconnectedSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.pathPreconnectedSpace
-- deleted-diameter: pseudocompact = false
public theorem cert251e41b79ec585bf : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedDiameter) :=
    TopologyByExample.DeletedDiameter.not_pseudocompactSpace
-- deleted-diameter: semimetrizable = true
public theorem cert7c7e8be95b4bf1df : TopologyByExample.Develop.Semi TopologyByExample.DeletedDiameter :=
    TopologyByExample.Develop.diameter
-- deleted-diameter: semiregular = false
public theorem certa8087cf5e8a77f18 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DeletedDiameter) :=
    TopologyByExample.DeletedDiameter.not_semiregularSpace
-- deleted-diameter: separable = true
public theorem cert5bb2fa739457f2e1 : TopologicalSpace.SeparableSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.DeletedDiameter.separableSpace
-- deleted-diameter: strongly-choquet = true
public theorem certab597cdc720c5d13 : TopologyByExample.StronglyChoquetSpace TopologyByExample.DeletedDiameter :=
    TopologyByExample.StronglyChoquetSpace.deletedDiameter
-- deleted-diameter: submetrizable = true
public theorem cert74f3f03dfbbc456f : TopologyByExample.SubmetrizableSpace TopologyByExample.DeletedDiameter :=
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
public theorem certf1dcdcce0159b929 : Nonempty TopologyByExample.DeletedDiameter :=
    inferInstance
-- duplicate-cofinite-point-coded-cylinder-space
noncomputable example : TopologicalSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) := inferInstance
-- Condition nonempty of duplicate-cofinite-point-coded-cylinder-space
public theorem certe9f6dd0583a3a064 : Nonempty (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of duplicate-cofinite-point-coded-cylinder-space
public theorem cert9f12736cccc7a72c : Nontrivial (TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- duplicate-countable-branch-space
noncomputable example : TopologicalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) := inferInstance
-- duplicate-countable-branch-space: second-countable = false
public theorem cert8227eb9143b35f0f : ¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
    mt TopologyByExample.Cardinals.weight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.duplicateBranch_weight))
-- duplicate-countable-branch-space: countable-pi-weight = true
public theorem certd210642661b8b3c2 : TopologyByExample.CountablePiWeight (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.duplicateBranch_piWeight)
-- Condition nonempty of duplicate-countable-branch-space
public theorem cert5308559bdb90cecb : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of duplicate-countable-branch-space
public theorem certe32b011e05ef0702 : Nontrivial (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- franklin-rajagopalan-initial
noncomputable example : TopologicalSpace TopologyByExample.FranklinRajagopalanInitial := inferInstance
-- Case 1 of franklin-rajagopalan-initial/cardinality-c: ch → cardinality-c = true
public theorem cert684c194d0c75ef84 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial
-- Case 2 of franklin-rajagopalan-initial/cardinality-c: ~ch → cardinality-c = false
public theorem certf3bdb783798a768b : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.FranklinRajagopalanInitial = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial
-- Case 1 of franklin-rajagopalan-initial/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert710b59ed68cebbe5 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial
-- Case 2 of franklin-rajagopalan-initial/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert224bfbccc3733407 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.FranklinRajagopalanInitial < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial
-- franklin-rajagopalan-initial: countable-extent = true
public theorem certce914f37e6ef3072 : ∀ s : Set TopologyByExample.FranklinRajagopalanInitial, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
    TopologyByExample.FranklinRajagopalanInitial.countableExtent
-- Case 1 of franklin-rajagopalan-initial/countably-compact: tower-number-aleph-one → countably-compact = true
public theorem certa31a711ae86acfdd : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (CountablyCompactSpace TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.countablyCompactSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-initial/countably-compact: ~tower-number-aleph-one → countably-compact = false
public theorem certb69de8c8ca368b38 : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(CountablyCompactSpace TopologyByExample.FranklinRajagopalanInitial)) :=
    TopologyByExample.FranklinRajagopalanInitial.not_countablyCompactSpace_of_towerNumber_ne
-- franklin-rajagopalan-initial: countably-paracompact = true
public theorem cert08a60744adbef880 : TopologyByExample.CountablyParacompactSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instCountablyParacompactSpace
-- franklin-rajagopalan-initial: first-countable = true
public theorem cert6e19481f3f57f88d : FirstCountableTopology TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instFirstCountableTopology
-- franklin-rajagopalan-initial: fully-t4 = false
public theorem cert19da893525131f97 : ¬(TopologyByExample.FullyT4Space TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.not_fullyT4Space
-- Case 1 of franklin-rajagopalan-initial/limit-point-compact: tower-number-aleph-one → limit-point-compact = true
public theorem cert18c9bb7f16230119 : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (∀ s : Set TopologyByExample.FranklinRajagopalanInitial, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.FranklinRajagopalanInitial.limitPointCompact_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-initial/limit-point-compact: ~tower-number-aleph-one → limit-point-compact = false
public theorem certab195fc1d7b92f71 : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(∀ s : Set TopologyByExample.FranklinRajagopalanInitial, s.Infinite → ∃ x, AccPt x (𝓟 s))) :=
    TopologyByExample.FranklinRajagopalanInitial.not_limitPointCompact_of_towerNumber_ne
-- franklin-rajagopalan-initial: lindelof = false
public theorem cert45f5e986048e56c3 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.not_lindelofSpace
-- franklin-rajagopalan-initial: normal = true
public theorem certa386fc133b2a9bd5 : NormalSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instNormalSpace
-- franklin-rajagopalan-initial: perfectly-normal = false
public theorem cert34f2c000c32d38ba : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.not_perfectlyNormalSpace
-- Case 1 of franklin-rajagopalan-initial/pseudocompact: tower-number-aleph-one → pseudocompact = true
public theorem cert166ae4b9d3272d72 : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (TopologyByExample.PseudocompactSpace TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.pseudocompactSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-initial/pseudocompact: ~tower-number-aleph-one → pseudocompact = false
public theorem cert191cbd42aff2e3d3 : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(TopologyByExample.PseudocompactSpace TopologyByExample.FranklinRajagopalanInitial)) :=
    TopologyByExample.FranklinRajagopalanInitial.not_pseudocompactSpace_of_towerNumber_ne
-- franklin-rajagopalan-initial: scattered = true
public theorem cert22b86a8425a8774d : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instScatteredSpace
-- franklin-rajagopalan-initial: separable = true
public theorem cert5d85f4b411881417 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instSeparableSpace
-- Case 1 of franklin-rajagopalan-initial/sequentially-compact: tower-number-aleph-one → sequentially-compact = true
public theorem certa3144777b8043565 : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (SeqCompactSpace TopologyByExample.FranklinRajagopalanInitial) :=
    TopologyByExample.FranklinRajagopalanInitial.seqCompactSpace_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-initial/sequentially-compact: ~tower-number-aleph-one → sequentially-compact = false
public theorem certe2a350c7d07c2ce5 : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(SeqCompactSpace TopologyByExample.FranklinRajagopalanInitial)) :=
    TopologyByExample.FranklinRajagopalanInitial.not_seqCompactSpace_of_towerNumber_ne
-- franklin-rajagopalan-initial: t2 = true
public theorem certccd4e16e2a7de4b5 : T2Space TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instT2Space
-- franklin-rajagopalan-initial: weakly-locally-compact = true
public theorem cert004aed27e62fbc6a : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalanInitial :=
    TopologyByExample.FranklinRajagopalanInitial.instWeaklyLocallyCompactSpace
-- franklin-rajagopalan-initial: zero-dimensional = true
public theorem cert62f2cf6896bbb414 : ZeroDimensionalSpace TopologyByExample.FranklinRajagopalanInitial :=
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
public theorem cert0e0a4c5f22bfed03 : Nonempty TopologyByExample.FranklinRajagopalanInitial :=
    ⟨TopologyByExample.FranklinRajagopalanInitial.natPoint 0⟩
-- hyperbolic-region
noncomputable example : TopologicalSpace TopologyByExample.HyperbolicRegion := inferInstance
-- hyperbolic-region: cardinality-c = true
public theorem cert2dfbafd8d8b54284 : Cardinal.mk TopologyByExample.HyperbolicRegion = Cardinal.continuum :=
    TopologyByExample.HyperbolicRegion.cardinalityContinuum
-- hyperbolic-region: compact = false
public theorem certc5572d254157ad01 : ¬(CompactSpace TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.HyperbolicRegion.not_compactSpace
-- hyperbolic-region: connected = false
public theorem cert55a5ee7edf9c2d81 : ¬(PreconnectedSpace TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.HyperbolicRegion.not_preconnectedSpace
-- hyperbolic-region: countable-dense-homogeneous = false
public theorem certf0e2fe9367c2cd17 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.PolishSpaces.hyperbolicRegion_not_countableDenseHomogeneous
-- hyperbolic-region: cw-complex = true
public theorem cert142e4603f665885a : TopologyByExample.CWComplexSpace TopologyByExample.HyperbolicRegion :=
    TopologyByExample.CWComplexes.hyperbolicRegion_cw
-- hyperbolic-region: dim-at-most-one = false
public theorem cert9e1b0db462e38d7f : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.PolishSpaces.hyperbolicRegion_not_dimAtMostOne
-- hyperbolic-region: embeddable-in-real-line = false
public theorem certa0d6119a57d6cdc7 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.PolishSpaces.hyperbolicRegion_not_embeddableInRealLine
-- hyperbolic-region: finite-dimensional = true
public theorem certf197c2b743e5b9a8 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.HyperbolicRegion :=
    TopologyByExample.PolishSpaces.hyperbolicRegion_finiteDimensional
-- hyperbolic-region: has-countable-dispersion-set = false
public theorem certb3a4b8c1283583f5 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.PolishSpaces.hyperbolicRegion_not_hasCountableDispersionSet
-- hyperbolic-region: has-isolated-point = false
public theorem certca23fd4623d2b8f7 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.HyperbolicRegion.not_hasIsolatedPoint
-- hyperbolic-region: homogeneous = false
public theorem cert047b40e0f1306c69 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.PolishSpaces.hyperbolicRegion_not_homogeneous
-- hyperbolic-region: locally-arc-connected = true
public theorem cert59e3124ecc349cb9 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HyperbolicRegion :=
    inferInstance
-- hyperbolic-region: locally-compact = true
public theorem cert6510514ec65b2361 : LocallyCompactSpace TopologyByExample.HyperbolicRegion :=
    TopologyByExample.PolishSpaces.hyperbolicRegion_locallyCompact
-- hyperbolic-region: metrizable = true
public theorem certbd39fc6d89b34140 : TopologicalSpace.MetrizableSpace TopologyByExample.HyperbolicRegion :=
    inferInstance
-- hyperbolic-region: rigid = false
public theorem certd83a6c5d2d32dd55 : ¬(TopologyByExample.RigidSpace TopologyByExample.HyperbolicRegion) :=
    TopologyByExample.PolishSpaces.hyperbolicRegion_not_rigid
-- hyperbolic-region: second-countable = true
public theorem certaf86d12bfd286839 : SecondCountableTopology TopologyByExample.HyperbolicRegion :=
    inferInstance
-- hyperbolic-region: weakly-locally-compact = true
public theorem certdaae2b9024ab828f : WeaklyLocallyCompactSpace TopologyByExample.HyperbolicRegion :=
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
public theorem certde3b9d7d413c6350 : Nonempty TopologyByExample.HyperbolicRegion :=
    inferInstance
-- Condition nontrivial of hyperbolic-region
public theorem cert2ce5adc967d399ad : Nontrivial TopologyByExample.HyperbolicRegion :=
    inferInstance
-- integer-shift-rigid-space
noncomputable example : TopologicalSpace TopologyByExample.Spaces.IntegerShiftRigidSpace.Point := inferInstance
-- integer-shift-rigid-space: countable-homeomorphism-group = true
public theorem certea2ee6533a7fda06 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.IntegerShiftRigidSpace.Point :=
    TopologyByExample.Spaces.IntegerShiftRigidSpace.countableHomeomorphismGroup
-- integer-shift-rigid-space: t2 = true
public theorem cert2405ec957e706290 : T2Space TopologyByExample.Spaces.IntegerShiftRigidSpace.Point :=
    TopologyByExample.Spaces.IntegerShiftRigidSpace.t2Space
-- integer-shift-rigid-space: torsion-homeomorphism-group = false
public theorem cert2a24e4d11a4ed4e2 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.IntegerShiftRigidSpace.Point) :=
    TopologyByExample.Spaces.IntegerShiftRigidSpace.not_torsionHomeomorphismGroup
-- Condition nonempty of integer-shift-rigid-space
public theorem cert682ec0f0c54272c9 : Nonempty TopologyByExample.Spaces.IntegerShiftRigidSpace.Point :=
    inferInstance
-- Condition nontrivial of integer-shift-rigid-space
public theorem cert6fef684646b4d457 : Nontrivial TopologyByExample.Spaces.IntegerShiftRigidSpace.Point :=
    inferInstance
-- irred-suslin-fedorchuk-77
noncomputable example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) := inferInstance
-- irred-suslin-fedorchuk-77: cardinality-at-most-c = true
public theorem certd3fd9608bf4e9653 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) ≤ Cardinal.continuum :=
    TopologyByExample.IrredSuslinFedorchuk77.cardinalityAtMostContinuum required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: cardinality-c = true
public theorem cert0aea75e5321a2fa8 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.irredSuslinFedorchuk77_cardinalityContinuum required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: compact = true
public theorem cert925d9e8e0ca20c41 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : CompactSpace (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.IrredSuslinFedorchuk77.compactSpace required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: completely-normal = false
public theorem cert30e33bd090090ca7 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.IrredSuslinFedorchuk77.not_completelyNormalSpace required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: contains-beta-nat = false
public theorem certb4a976f52a9b2309 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.IrredSuslinFedorchuk77.not_containsBetaNat required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: countable-chain-condition = true
public theorem cert205b6004e8f4583a (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ∀ S : Set (Set (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.IrredSuslinFedorchuk77.ccc required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: countable-tightness = false
public theorem certf0a9d31de0204205 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.IrredSuslinFedorchuk77.not_countablyTightSpace required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: has-nontrivial-convergent-sequence = false
public theorem certcac6fa20939db1dd (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.IrredSuslinFedorchuk77.not_hasNontrivialConvergentSequence required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: separable = false
public theorem certd8afb070bac0b907 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one)) :=
    TopologyByExample.IrredSuslinFedorchuk77.not_separableSpace required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: t2 = true
public theorem certbfac4629d1353485 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : T2Space (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.IrredSuslinFedorchuk77.t2Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: weight-at-most-c = true
public theorem certbd0acbe406fac369 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.IrredSuslinFedorchuk77.weightAtMostContinuum required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- irred-suslin-fedorchuk-77: zero-dimensional = true
public theorem cert5ceb1d503284e792 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.IrredSuslinFedorchuk77.zeroDimensionalSpace required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- Condition nonempty of irred-suslin-fedorchuk-77
public theorem cert0d18adf83c3ed2c2 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Nonempty (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.IrredSuslinFedorchuk77.nonempty required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- Condition nontrivial of irred-suslin-fedorchuk-77
public theorem cert70bd7c2b8d660472 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) (required_pos_continuum_2d_power_2d_aleph_2d_one : 2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) (required_pos_splitting_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.splittingNumber = Cardinal.aleph 1) : Nontrivial (TopologyByExample.IrredSuslinFedorchuk77.Space required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one) :=
    TopologyByExample.IrredSuslinFedorchuk77.nontrivial required_pos_binary_2d_souslin_2d_tree required_pos_splitting_2d_number_2d_aleph_2d_one required_pos_continuum_2d_power_2d_aleph_2d_one
-- khalimsky-omega-one-open
noncomputable example : TopologicalSpace TopologyByExample.KhalimskyOmegaOneOpen := inferInstance
-- khalimsky-omega-one-open: connected = true
public theorem certbd764edb6550b782 : PreconnectedSpace TopologyByExample.KhalimskyOmegaOneOpen :=
    TopologyByExample.KhalimskyOmegaOneOpen.preconnectedSpace
-- khalimsky-omega-one-open: countably-compact = true
public theorem certaff76e6c52cea924 : CountablyCompactSpace TopologyByExample.KhalimskyOmegaOneOpen :=
    TopologyByExample.KhalimskyOmegaOneOpen.countablyCompactSpace
-- khalimsky-omega-one-open: first-countable = true
public theorem cert935d234b6e4d3191 : FirstCountableTopology TopologyByExample.KhalimskyOmegaOneOpen :=
    TopologyByExample.KhalimskyOmegaOneOpen.firstCountableTopology
-- khalimsky-omega-one-open: lindelof = false
public theorem cert6f47709a66dc8cbe : ¬(LindelofSpace TopologyByExample.KhalimskyOmegaOneOpen) :=
    TopologyByExample.KhalimskyOmegaOneOpen.not_lindelofSpace
-- khalimsky-omega-one-open: locally-connected = true
public theorem certc3ed5550b3c3b10e : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOneOpen :=
    TopologyByExample.KhalimskyOmegaOneOpen.locallyConnectedSpace
-- khalimsky-omega-one-open: locally-relatively-compact = true
public theorem cert8f261cfbbe0ec98a : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.KhalimskyOmegaOneOpen :=
    TopologyByExample.KhalimskyOmegaOneOpen.locallyRelativelyCompactSpace
-- khalimsky-omega-one-open: r0 = false
public theorem cert3a6e67c64bfc4ab5 : ¬(R0Space TopologyByExample.KhalimskyOmegaOneOpen) :=
    TopologyByExample.KhalimskyOmegaOneOpen.not_r0Space
-- khalimsky-omega-one-open: scattered = true
public theorem cert1c6cdc2b82d5f8e0 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOneOpen :=
    TopologyByExample.KhalimskyOmegaOneOpen.scatteredSpace
-- khalimsky-omega-one-open: cardinality-aleph-one = true
public theorem certf0fa87e26f408381 : Cardinal.mk TopologyByExample.KhalimskyOmegaOneOpen = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_khalimskyOpen
-- khalimsky-omega-one-open: countable-chain-condition = false
public theorem cert0829ee024c2e94b0 : ¬(∀ S : Set (Set TopologyByExample.KhalimskyOmegaOneOpen), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.cellularity_khalimskyOpen))
-- Condition nonempty of khalimsky-omega-one-open
public theorem cert305a82e123956b00 : Nonempty TopologyByExample.KhalimskyOmegaOneOpen :=
    inferInstance
-- Condition nontrivial of khalimsky-omega-one-open
public theorem cert36b631d61d8a2149 : Nontrivial TopologyByExample.KhalimskyOmegaOneOpen :=
    inferInstance
-- knaster-bing-h-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterBingHBouquet := inferInstance
-- knaster-bing-h-bouquet: cardinality-at-most-2-to-c = false
public theorem cert379728a20894c0d4 : ¬(Cardinal.mk TopologyByExample.KnasterBingHBouquet ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.KnasterBingHBouquet.not_cardinality_atMost
-- knaster-bing-h-bouquet: countable-chain-condition = false
public theorem cert09dc619794733c60 : ¬(∀ S : Set (Set TopologyByExample.KnasterBingHBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.KnasterBingHBouquet.not_countableChainCondition
-- knaster-bing-h-bouquet: countable-tightness = false
public theorem cert880e224039f0e16f : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.KnasterBingHBouquet) :=
    TopologyByExample.BingSupport.bouquet_not_tight
-- knaster-bing-h-bouquet: fully-t4 = false
public theorem certc2564ae5acc16dc0 : ¬(TopologyByExample.FullyT4Space TopologyByExample.KnasterBingHBouquet) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.KnasterBingHBouquet.not_fullyT4Space
-- knaster-bing-h-bouquet: has-dispersion-point = true
public theorem certe73fe088fdb17ab3 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterBingHBouquet :=
    TopologyByExample.KnasterBingHBouquet.hasDispersionPoint
-- knaster-bing-h-bouquet: metacompact = false
public theorem cert8d4116b3e67fbcd5 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterBingHBouquet) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.KnasterBingHBouquet.not_metacompactSpace
-- knaster-bing-h-bouquet: paracompact = false
public theorem cert5b0e56822d5b8296 : ¬(ParacompactSpace TopologyByExample.KnasterBingHBouquet) :=
    TopologyByExample.KnasterBingHBouquet.not_paracompactSpace
-- knaster-bing-h-bouquet: perfectly-normal = true
public theorem certbfcdfaa128cafb33 : PerfectlyNormalSpace TopologyByExample.KnasterBingHBouquet :=
    TopologyByExample.KnasterBingHBouquet.perfectlyNormalSpace
-- knaster-bing-h-bouquet: radial = false
public theorem cert5c1be10635ab3a52 : ¬(TopologyByExample.RadialSpace TopologyByExample.KnasterBingHBouquet) :=
    TopologyByExample.BingSupport.bouquet_not_radial
-- knaster-bing-h-bouquet: second-category = true
public theorem certdedd3a300348a369 : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterBingHBouquet) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.KnasterBingHBouquet.secondCategory
-- knaster-bing-h-bouquet: sequentially-discrete = false
public theorem certca213a1fbfaefec3 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterBingHBouquet) :=
    TopologyByExample.Theorems.T1BiconnectedBingMainClosures.KnasterBingHBouquet.not_sequentiallyDiscreteSpace
-- knaster-bing-h-bouquet: t2 = true
public theorem certe3784a3a3579d94d : T2Space TopologyByExample.KnasterBingHBouquet :=
    TopologyByExample.KnasterBingHBouquet.t2Space
-- Condition nonempty of knaster-bing-h-bouquet
public theorem cert0a71df09495bfd1d : Nonempty TopologyByExample.KnasterBingHBouquet :=
    inferInstance
-- Condition nontrivial of knaster-bing-h-bouquet
public theorem certec15a521b6b909e4 : Nontrivial TopologyByExample.KnasterBingHBouquet :=
    inferInstance
-- knaster-non-urysohn-bouquet
noncomputable example : TopologicalSpace TopologyByExample.KnasterNonUrysohnBouquet := inferInstance
-- knaster-non-urysohn-bouquet: baire = true
public theorem cert276d19311caba0a9 : BaireSpace TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.BouquetClassical.non_baire
-- knaster-non-urysohn-bouquet: countable-dimensional = true
public theorem cert9d0c97ca08b273ef : TopologyByExample.CountableDimensionalSpace TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.BouquetClassical.non_dim
-- knaster-non-urysohn-bouquet: countably-metacompact = true
public theorem cert62c993017f5ad475 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.KnasterNonUrysohnBouquet.countablyMetacompactSpace
-- knaster-non-urysohn-bouquet: has-dispersion-point = true
public theorem cert9b843817d7fb2a46 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.KnasterNonUrysohnBouquet.hasDispersionPoint
-- knaster-non-urysohn-bouquet: has-nontrivial-convergent-sequence = true
public theorem cert74b3a5903c7210bc : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.BouquetClassical.non_sequence
-- knaster-non-urysohn-bouquet: pseudocompact = false
public theorem cert3067cf859bd139a5 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KnasterNonUrysohnBouquet) :=
    TopologyByExample.MediumCluster4MainClosures.KnasterNonUrysohnBouquetClosures.not_pseudocompactSpace
-- knaster-non-urysohn-bouquet: second-category = true
public theorem cert2a92f6f737cce476 : ¬ IsMeagre (Set.univ : Set TopologyByExample.KnasterNonUrysohnBouquet) :=
    TopologyByExample.MediumCluster4MainClosures.KnasterNonUrysohnBouquetClosures.not_isMeagre_univ
-- knaster-non-urysohn-bouquet: second-countable = true
public theorem certa59cc54dec9b651c : SecondCountableTopology TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.BouquetClassical.second
-- knaster-non-urysohn-bouquet: semiregular = true
public theorem cert9742ace64b6084a2 : TopologyByExample.SemiregularSpace TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.MediumCluster4MainClosures.KnasterNonUrysohnBouquetClosures.semiregularSpace
-- knaster-non-urysohn-bouquet: strongly-connected = false
public theorem certa1c9cb03a99f8815 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterNonUrysohnBouquet) :=
    TopologyByExample.KnasterNonUrysohnBouquet.not_stronglyConnectedSpace
-- knaster-non-urysohn-bouquet: t2 = true
public theorem cert20966dd3fa783c7a : T2Space TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.KnasterNonUrysohnBouquet.t2Space
-- knaster-non-urysohn-bouquet: urysohn = false
public theorem cert93b06a3b472d6b86 : ¬(T25Space TopologyByExample.KnasterNonUrysohnBouquet) :=
    TopologyByExample.KnasterNonUrysohnBouquet.not_t25Space
-- Condition nonempty of knaster-non-urysohn-bouquet
public theorem cert2f61e4a14de48397 : Nonempty TopologyByExample.KnasterNonUrysohnBouquet :=
    inferInstance
-- Condition nontrivial of knaster-non-urysohn-bouquet
public theorem certd20b0e65b408c8b9 : Nontrivial TopologyByExample.KnasterNonUrysohnBouquet :=
    TopologyByExample.KnasterNonUrysohnBouquet.nontrivial
-- marked-word-space
noncomputable example : TopologicalSpace TopologyByExample.MarkedWordSpace := inferInstance
-- marked-word-space: countably-metacompact = false
public theorem cert68167f5bca28a67d : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.MarkedWordSpace) :=
    TopologyByExample.MarkedWordSpace.not_countablyMetacompactSpace
-- marked-word-space: pseudonormal = true
public theorem cert543cc1b033add93c : TopologyByExample.PseudonormalSpace TopologyByExample.MarkedWordSpace :=
    inferInstance
-- marked-word-space: submetrizable = true
public theorem cert37c306ef3abe1e65 : TopologyByExample.SubmetrizableSpace TopologyByExample.MarkedWordSpace :=
    inferInstance
-- miller-deleted-rational-niemytzki-corkscrew-attachment
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) := inferInstance
-- miller-deleted-rational-niemytzki-corkscrew-attachment: biconnected = true
public theorem cert87256ad69dd5aa14 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.biconnectedSpace required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: completely-regular = false
public theorem certbf726e5ab4cabd58 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyRegularSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.not_completelyRegularSpace required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: countably-metacompact = true
public theorem certb04b662a71b20671 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.countablyMetacompactSpace required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: countably-paracompact = false
public theorem cert295cc88138c7105c (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerDeletedRat_not_countablyParacompactSpace required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: first-countable = true
public theorem cert038f406ae69e0e7a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerDeletedRat_firstCountableTopology required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: functionally-hausdorff = true
public theorem cert8c4eba674f835146 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.functionallyHausdorffSpace required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: has-countable-dispersion-set = true
public theorem certf173c4349c14967d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerDeletedRat_hasCountableDispersionSet required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: has-dispersion-point = false
public theorem cert5ba4c9f65cf7b03d (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch)) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.not_hasDispersionPoint required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: pseudocompact = false
public theorem certa5ff949df84809c6 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerDeletedRat_not_pseudocompactSpace required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: regular = true
public theorem cert508cb172e35209fb (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : RegularSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.regularSpace required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: separable = true
public theorem cert98dbbcb85d69cce7 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerCorkscrewAttachments.millerDeletedRat_separableSpace required_pos_ch
-- miller-deleted-rational-niemytzki-corkscrew-attachment: t2 = true
public theorem cert6364a1db69e1472a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.t2Space required_pos_ch
-- Condition nonempty of miller-deleted-rational-niemytzki-corkscrew-attachment
public theorem certa4ccd996a75f7b99 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.nonempty required_pos_ch
-- Condition nontrivial of miller-deleted-rational-niemytzki-corkscrew-attachment
public theorem certaaffe7c948636ee2 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki required_pos_ch) :=
    TopologyByExample.S2MillerRefinements.MillerDeletedRatNiemytzki.nontrivial required_pos_ch
-- miller-nyikos-urysohn-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-urysohn-blowup: biconnected = true
public theorem certd3da571d51bab90a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-urysohn-blowup: countably-metacompact = false
public theorem cert9ac26f97d243d14d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-urysohn-blowup: first-countable = true
public theorem certcd82c5eedf3eb06f (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosUrysohnBlowUp.firstCountableTopology required_pos_diamond
-- miller-nyikos-urysohn-blowup: functionally-hausdorff = false
public theorem certad1f03ec9ebe6a34 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.not_functionallyHausdorffSpace required_pos_diamond
-- miller-nyikos-urysohn-blowup: has-countable-dispersion-set = true
public theorem cert988911f6a14d4381 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosUrysohnBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-urysohn-blowup: has-dispersion-point = false
public theorem certfe43501a3b3978f1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-urysohn-blowup: lindelof = false
public theorem cert9a1f613c9cea6e19 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(LindelofSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosUrysohnBlowUp.not_lindelofSpace required_pos_diamond
-- miller-nyikos-urysohn-blowup: pseudocompact = false
public theorem cert3641148edb577625 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosUrysohnBlowUp.not_pseudocompactSpace required_pos_diamond
-- miller-nyikos-urysohn-blowup: regular = false
public theorem certac468f1b03e6a582 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(RegularSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.not_regularSpace required_pos_diamond
-- miller-nyikos-urysohn-blowup: separable = true
public theorem certd46902755596ed14 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosUrysohnBlowUp.separableSpace required_pos_diamond
-- miller-nyikos-urysohn-blowup: strongly-connected = false
public theorem cert4d46b674824a8432 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.not_stronglyConnectedSpace required_pos_diamond
-- miller-nyikos-urysohn-blowup: urysohn = true
public theorem cert478f7ac0b410442f (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T25Space (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.t25Space required_pos_diamond
-- Condition nonempty of miller-nyikos-urysohn-blowup
public theorem cert6d9bff1086be567c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-urysohn-blowup
public theorem cert8215faca3ac9b0fb (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MillerNyikosUrysohnBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosUrysohnBlowUp.nontrivial required_pos_diamond
-- miller-power-deleted-corkscrew-blowup
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) := inferInstance
-- miller-power-deleted-corkscrew-blowup: biconnected = true
public theorem certac9045ae634e9917 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.biconnectedSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: cardinality-c = false
public theorem certcd9e77dc9bf8f832 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(Cardinal.mk (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) = Cardinal.continuum) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.deletedCorkscrew_not_card_c required_pos_ch
-- miller-power-deleted-corkscrew-blowup: completely-regular = false
public theorem cert61438fee3dc8c51b (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyRegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.not_completelyRegularSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: countable-tightness = false
public theorem cert94401c1260f12431 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.deletedCorkscrew_not_countablyTightSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: countably-metacompact = false
public theorem certc486b294714b2b4a (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.not_countablyMetacompactSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: functionally-hausdorff = true
public theorem certd05c935735ccfc34 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.functionallyHausdorffSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: has-countable-dispersion-set = true
public theorem cert15b84f7337a1cca8 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.deletedCorkscrew_hasCountableDispersionSet required_pos_ch
-- miller-power-deleted-corkscrew-blowup: has-dispersion-point = false
public theorem cert9b5e4738ca0f7c84 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.not_hasDispersionPoint required_pos_ch
-- miller-power-deleted-corkscrew-blowup: pseudocompact = false
public theorem certc81289f6e49b92c0 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.deletedCorkscrew_not_pseudocompactSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: regular = true
public theorem cert58e3834ec7bcbdcc (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : RegularSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.regularSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: separable = true
public theorem cert4cc107ce7bc685d6 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.deletedCorkscrew_separableSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: sequentially-discrete = false
public theorem certb8da04517a4fa093 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch)) :=
    TopologyByExample.MediumCluster1MainClosures.MillerPowerBlowUps.deletedCorkscrew_not_sequentiallyDiscreteSpace required_pos_ch
-- miller-power-deleted-corkscrew-blowup: t2 = true
public theorem certdf3fb6ed7bf24f0e (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.t2Space required_pos_ch
-- Condition nonempty of miller-power-deleted-corkscrew-blowup
public theorem certec6e1fee4557c8cd (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.nonempty required_pos_ch
-- Condition nontrivial of miller-power-deleted-corkscrew-blowup
public theorem cert1ed8b18566ed5eaf (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.MillerPowerDeletedCorkscrewBlowUp required_pos_ch) :=
    TopologyByExample.MillerPowerDeletedCorkscrewBlowUp.nontrivial required_pos_ch
-- misra-subspace
noncomputable example : TopologicalSpace TopologyByExample.MisraSubspace := inferInstance
-- misra-subspace: cardinality-aleph-one = true
public theorem cert6b64bc9004bf3612 : Cardinal.mk TopologyByExample.MisraSubspace = Cardinal.aleph 1 :=
    TopologyByExample.MisraSubspace.cardinality
-- misra-subspace: cardinality-at-most-2-to-c = true
public theorem certf48d4f1770e83e33 : Cardinal.mk TopologyByExample.MisraSubspace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.MisraSubspace.cardinality
-- misra-subspace: cardinality-at-most-c = true
public theorem cert952f69ca40204b6a : Cardinal.mk TopologyByExample.MisraSubspace ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.MisraSubspace.cardinality
-- Case 1 of misra-subspace/cardinality-c: ch → cardinality-c = true
public theorem cert2cc74c9d49507c6a : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.MisraSubspace = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.MisraSubspace.cardinality
-- Case 2 of misra-subspace/cardinality-c: ~ch → cardinality-c = false
public theorem cert6e0adbf9e7ed2a13 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.MisraSubspace = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.MisraSubspace.cardinality
-- Case 1 of misra-subspace/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certa460c1a42ea9d95d : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.MisraSubspace < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.MisraSubspace.cardinality
-- Case 2 of misra-subspace/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certec48bbd298e2ae6f : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.MisraSubspace < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.MisraSubspace.cardinality
-- misra-subspace: countable-chain-condition = false
public theorem cert0d20fe9257edc70b : ¬(∀ S : Set (Set TopologyByExample.MisraSubspace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MisraSubspace.not_countableChainCondition
-- misra-subspace: countable-tightness = false
public theorem certfed7493b011ef30d : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.MisraSubspace) :=
    TopologyByExample.TailCleanup2MainClosures.misraSubspace_not_countablyTightSpace
-- misra-subspace: countably-paracompact = false
public theorem certaef65a6ed07f1361 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraSubspace) :=
    TopologyByExample.MisraSubspace.not_countablyParacompactSpace
-- misra-subspace: extremally-disconnected = false
public theorem cert902456f31431dfb7 : ¬(ExtremallyDisconnected TopologyByExample.MisraSubspace) :=
    TopologyByExample.MisraSubspace.not_extremallyDisconnected
-- misra-subspace: metacompact = true
public theorem cert3c0a6fbbe577b368 : TopologyByExample.MetacompactSpace TopologyByExample.MisraSubspace :=
    inferInstance
-- misra-subspace: p-space = true
public theorem cert042fb28121ae6cb9 : TopologyByExample.PSpace TopologyByExample.MisraSubspace :=
    inferInstance
-- misra-subspace: pseudocompact = false
public theorem cert4c3bc22fd3c29a94 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.MisraSubspace) :=
    TopologyByExample.MisraSubspace.not_pseudocompactSpace
-- misra-subspace: scattered = true
public theorem cert8c178e16d3d5c794 : TopologyByExample.ScatteredSpace TopologyByExample.MisraSubspace :=
    inferInstance
-- misra-subspace: semiregular = false
public theorem cert9483832cc8754e92 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.MisraSubspace) :=
    TopologyByExample.MisraSubspace.not_semiregularSpace
-- misra-subspace: totally-separated = true
public theorem cert5a7880c75710326f : TotallySeparatedSpace TopologyByExample.MisraSubspace :=
    inferInstance
-- Result misra-subspace/cardinality: Cardinality
noncomputable example := @TopologyByExample.MisraSubspace.cardinality
assert_standard_axioms TopologyByExample.MisraSubspace.cardinality
-- Condition nonempty of misra-subspace
public theorem cert7f473aa76ddd5dbc : Nonempty TopologyByExample.MisraSubspace :=
    inferInstance
-- moore-zfc-l-space
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace := inferInstance
-- moore-zfc-l-space: cardinality-at-most-2-to-c = true
public theorem certf9da5a8004fe1e7e : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.mooreZfcLSpace_cardLeTwoPowC
-- moore-zfc-l-space: compact = false
public theorem certf2cd45ce9d4c0555 : ¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace) :=
    TopologyByExample.BasicSeparation.mooreZfcLSpace_not_compact
-- moore-zfc-l-space: frechet-urysohn = true
public theorem cert8009b12f2c4f44cd : FrechetUrysohnSpace TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace :=
    TopologyByExample.OpenProblemSpacesMainClosures.mooreZfcLSpace_frechetUrysohn
-- moore-zfc-l-space: hereditarily-lindelof = true
public theorem certee6b50d56da16e7b : HereditarilyLindelofSpace TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace :=
    TopologyByExample.OpenProblemFrontierSpaces.mooreZfcLSpace_hereditarilyLindelof
-- moore-zfc-l-space: perfectly-normal = true
public theorem cert23166bd219ad397a : PerfectlyNormalSpace TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace :=
    TopologyByExample.OpenProblemFrontierSpaces.mooreZfcLSpace_perfectlyNormal
-- moore-zfc-l-space: separable = false
public theorem certe64efe3ccb64248c : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace) :=
    TopologyByExample.OpenProblemFrontierSpaces.mooreZfcLSpace_not_separable
-- moore-zfc-l-space: t2 = true
public theorem certccbe58f65de2f930 : T2Space TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace :=
    TopologyByExample.BasicSeparation.mooreZfcLSpace_t2
-- moore-zfc-l-space: zero-dimensional = true
public theorem certa8b1b88e3859fafe : ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace :=
    TopologyByExample.BasicSeparation.mooreZfcLSpace_zeroDimensional
-- Condition nonempty of moore-zfc-l-space
public theorem cert94b2f3d52ae0c74b : Nonempty TopologyByExample.OpenProblemFrontierSpaces.MooreZfcLSpace :=
    TopologyByExample.OpenProblemFrontierSpaces.mooreZfcLSpace_nonempty
-- nested-interval
noncomputable example : TopologicalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := inferInstance
-- nested-interval: countable = true
public theorem certfe7efd1890c26f90 : Countable (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
    by let : Countable (Topology.WithUpper ℕᵒᵈ) := Function.Injective.countable Topology.WithUpper.ofUpper.injective; infer_instance
-- Result nested-interval/interval-description: The nested interval topology on $(0, 1)$
noncomputable example := @TopologyByExample.nonempty_homeomorph_nestedIntervalTopology
assert_standard_axioms TopologyByExample.nonempty_homeomorph_nestedIntervalTopology
-- novak-space
noncomputable example : TopologicalSpace TopologyByExample.NovakSpace.Carrier := inferInstance
-- novak-space: anticompact = true
public theorem cert74a3a457d8c31650 : TopologyByExample.AnticompactSpace TopologyByExample.NovakSpace.Carrier :=
    TopologyByExample.NovakSpace.anticompactSpace
-- novak-space: cardinality-2-to-c = true
public theorem cert3108ea27249af583 : Cardinal.mk TopologyByExample.NovakSpace.Carrier = 2 ^ Cardinal.continuum :=
    TopologyByExample.NovakSpace.cardinal_carrier
-- novak-space: cardinality-at-most-2-to-c = true
public theorem cert08433c221e643821 : Cardinal.mk TopologyByExample.NovakSpace.Carrier ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.NovakSpace.cardinalityAtMostTwoToContinuum
-- novak-space: cardinality-c = false
public theorem certf24e983ac14b7482 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier = Cardinal.continuum) :=
    TopologyByExample.NovakSpace.not_cardinalityContinuum
-- novak-space: cardinality-less-than-c = false
public theorem cert61bd7dff496bf420 : ¬(Cardinal.mk TopologyByExample.NovakSpace.Carrier < Cardinal.continuum) :=
    TopologyByExample.NovakSpace.not_cardinalityLessThanContinuum
-- novak-space: completely-normal = false
public theorem cert7b4d2a08fef448af : ¬(CompletelyNormalSpace TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.NovakSpace.not_completelyNormalSpace
-- novak-space: completely-regular = true
public theorem cert0048253220173bbc : CompletelyRegularSpace TopologyByExample.NovakSpace.Carrier :=
    inferInstance
-- novak-space: countable-spread = false
public theorem certdfac9aa39f37c12f : ¬(TopologyByExample.CountableSpread TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.NovakSpace.not_countableSpread
-- novak-space: countable-tightness = false
public theorem cert07aeb4165c445d86 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.NovakSpace.not_countablyTightSpace
-- novak-space: countably-compact = true
public theorem cert94492e8786c13871 : CountablyCompactSpace TopologyByExample.NovakSpace.Carrier :=
    inferInstance
-- novak-space: extremally-disconnected = true
public theorem cert08fe0ec4aff4b3f5 : ExtremallyDisconnected TopologyByExample.NovakSpace.Carrier :=
    TopologyByExample.NovakSpace.extremallyDisconnected
-- novak-space: has-isolated-point = true
public theorem cert94def6da73d51bb5 : TopologyByExample.HasIsolatedPoint TopologyByExample.NovakSpace.Carrier :=
    TopologyByExample.NovakSpace.hasIsolatedPoint
-- novak-space: normal = false
public theorem certec26053b2e8527e7 : ¬(NormalSpace TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.NovakSpace.not_normalSpace
-- novak-space: scattered = false
public theorem certd12d692f5fad7a1c : ¬(TopologyByExample.ScatteredSpace TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.NovakSpace.not_scatteredSpace
-- novak-space: separable = true
public theorem certa5c2291773b04ea1 : TopologicalSpace.SeparableSpace TopologyByExample.NovakSpace.Carrier :=
    TopologyByExample.NovakSpace.separableSpace
-- novak-space: sequentially-compact = false
public theorem cert493422a1503e7923 : ¬(SeqCompactSpace TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.NovakSpace.not_seqCompactSpace
-- novak-space: sigma-compact = false
public theorem cert054db55a15138687 : ¬(SigmaCompactSpace TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.NovakSpace.not_sigmaCompactSpace
-- novak-space: t2 = true
public theorem certeed8bf30d6a24355 : T2Space TopologyByExample.NovakSpace.Carrier :=
    inferInstance
-- novak-space: weakly-locally-compact = false
public theorem cert2bb3dceb48d8c4e9 : ¬(WeaklyLocallyCompactSpace TopologyByExample.NovakSpace.Carrier) :=
    TopologyByExample.NovakSpace.not_weaklyLocallyCompactSpace
-- novak-space: gdelta-points = false
public theorem certb0fa4eb67cd296fe : ¬(∀ x : TopologyByExample.NovakSpace.Carrier, IsGδ ({x} : Set TopologyByExample.NovakSpace.Carrier)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novak_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- novak-space: lindelof = false
public theorem cert3033e6835a8c2e89 : ¬(LindelofSpace TopologyByExample.NovakSpace.Carrier) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.novak_lindelofDegree))
-- novak-space: countable-pi-weight = true
public theorem cert822342a4eca2c531 : TopologyByExample.CountablePiWeight TopologyByExample.NovakSpace.Carrier :=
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
public theorem cert24977dc47cb7b79d : Nonempty TopologyByExample.NovakSpace.Carrier :=
    inferInstance
-- nyikos-arc-space
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.NyikosArcSpace required_pos_diamond) := inferInstance
-- nyikos-arc-space: cardinality-c = true
public theorem cert57c8e2d3e91a51f1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.NyikosArcSpace required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.NyikosArcSpace.cardinality_continuum required_pos_diamond
-- nyikos-arc-space: completely-normal = true
public theorem cert98723a7b0c58bfd1 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosArcSpace required_pos_diamond) :=
    inferInstance
-- nyikos-arc-space: connected = true
public theorem cert42d9f489b5a11e66 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.NyikosArcSpace required_pos_diamond) :=
    inferInstance
-- nyikos-arc-space: countable-chain-condition = false
public theorem cert8e73ee3d06260069 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.NyikosArcSpace required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.NyikosArcSpace.not_ccc required_pos_diamond
-- nyikos-arc-space: countably-metacompact = false
public theorem certfd62d33853ee8f86 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosArcSpace required_pos_diamond)) :=
    by exact TopologyByExample.NyikosArcSpace.not_countablyMetacompactSpace required_pos_diamond
-- nyikos-arc-space: frechet-urysohn = false
public theorem certf829eb540661ffaa (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.NyikosArcSpace required_pos_diamond)) :=
    TopologyByExample.NyikosArcSpace.not_frechetUrysohnSpace required_pos_diamond
-- nyikos-arc-space: has-countable-dispersion-set = false
public theorem cert4f12aa6a9c91d1b2 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.NyikosArcSpace required_pos_diamond)) :=
    TopologyByExample.NyikosArcSpace.not_hasCountableDispersionSet required_pos_diamond
-- nyikos-arc-space: locally-path-connected = true
public theorem cert9689da3d1c3f95a6 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyPathConnectedSpace (TopologyByExample.NyikosArcSpace required_pos_diamond) :=
    inferInstance
-- nyikos-arc-space: locally-relatively-compact = false
public theorem cert4b52c95680b20f9e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.NyikosArcSpace required_pos_diamond)) :=
    TopologyByExample.NyikosArcSpace.not_locallyRelativelyCompactSpace required_pos_diamond
-- nyikos-arc-space: second-category = true
public theorem certc13a819c7c3d838c (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬ IsMeagre (Set.univ : Set (TopologyByExample.NyikosArcSpace required_pos_diamond)) :=
    TopologyByExample.NyikosArcSpace.not_isMeagre_univ required_pos_diamond
-- nyikos-arc-space: sequential = true
public theorem cert8b951489ba0a33af (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace (TopologyByExample.NyikosArcSpace required_pos_diamond) :=
    TopologyByExample.NyikosArcSpace.sequentialSpace required_pos_diamond
-- nyikos-arc-space: t2 = true
public theorem certd74a958faaa94f26 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosArcSpace required_pos_diamond) :=
    inferInstance
-- Condition nonempty of nyikos-arc-space
public theorem certf2e247a1f848e648 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.NyikosArcSpace required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of nyikos-arc-space
public theorem cert1033d3630a0f2d1d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.NyikosArcSpace required_pos_diamond) :=
    inferInstance
-- omega-one-plus-one
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.OmegaOne) := inferInstance
-- omega-one-plus-one: alpha-1 = true
public theorem cert87375f82cd5a3180 : TopologyByExample.Alpha.Space .one (OnePoint TopologyByExample.OmegaOne) :=
    TopologyByExample.Alpha.ordinal
-- omega-one-plus-one: cardinality-at-most-c = true
public theorem cert77dad4095ffb5058 : Cardinal.mk (OnePoint TopologyByExample.OmegaOne) ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.omegaOnePlusOne_cardinalityAtMostContinuum
-- omega-one-plus-one: hereditarily-realcompact = false
public theorem cert06af06fc8641b14c : ¬(TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.OmegaOne)) :=
    TopologyByExample.OmegaOnePlusOne.not_hereditarilyRealcompact
-- omega-one-plus-one: linearly-orderable = true
public theorem certbd713fbf4e614409 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder :=
    TopologyByExample.OmegaOnePlusOne.linearlyOrderable
-- omega-one-plus-one: ordinal-space = true
public theorem cert0851f1486cc53512 : TopologyByExample.OrdinalTopologySpace (OnePoint TopologyByExample.OmegaOne) :=
    TopologyByExample.OmegaOnePlusOne.ordinalTopology
-- omega-one-plus-one: sequential = false
public theorem cert0b5eb8692e28a670 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) :=
    TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
-- omega-one-plus-one: strategically-rothberger = true
public theorem cert4badb71ca53fd973 : TopologyByExample.CoverGames.Wins .point .one .history (OnePoint TopologyByExample.OmegaOne) :=
    TopologyByExample.CoverGames.ordinal
-- omega-one-plus-one: well-based = true
public theorem cert38931cfbd72398b9 : TopologyByExample.RadialMore.WellBased (OnePoint TopologyByExample.OmegaOne) :=
    TopologyByExample.RadialMore.omega
-- omega-one-plus-one: weight-at-most-c = true
public theorem cert89d909ecb404ba7b : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OmegaOne) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_omegaOnePlusOne.trans Cardinal.aleph_one_le_continuum)
-- omega-one-plus-one: countable-pi-character = false
public theorem cert1e05c4139646db45 : ¬(TopologyByExample.CountablePiCharacter (OnePoint TopologyByExample.OmegaOne)) :=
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
public theorem cert9324c397debba51c : Nonempty (OnePoint TopologyByExample.OmegaOne) :=
    inferInstance
-- Condition nontrivial of omega-one-plus-one
public theorem cert6fd246acb86d1914 : Nontrivial (OnePoint TopologyByExample.OmegaOne) :=
    inferInstance
-- omega-one-plus-one-doubled-endpoint
noncomputable example : TopologicalSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint := inferInstance
-- omega-one-plus-one-doubled-endpoint: basically-disconnected = false
public theorem cert6afa8c08a783768c : ¬(TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_basic
-- omega-one-plus-one-doubled-endpoint: cardinality-aleph-one = true
public theorem certb8a0a1cf5b7bc261 : Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- omega-one-plus-one-doubled-endpoint: cardinality-at-most-2-to-c = true
public theorem certc0bbe7cdff4adf39 : Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- omega-one-plus-one-doubled-endpoint: cardinality-at-most-c = true
public theorem certc471027c9405f3f2 : Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- Case 1 of omega-one-plus-one-doubled-endpoint/cardinality-c: ch → cardinality-c = true
public theorem certd7157438f8891034 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- Case 2 of omega-one-plus-one-doubled-endpoint/cardinality-c: ~ch → cardinality-c = false
public theorem cert597eac00a1203650 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- Case 1 of omega-one-plus-one-doubled-endpoint/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert10ca64e7a44ee5cc : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- Case 2 of omega-one-plus-one-doubled-endpoint/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certbc3cc6b9564c6c5e : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OmegaOnePlusOneDoubledEndpoint < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- omega-one-plus-one-doubled-endpoint: closed-retracts = false
public theorem certca4c80c164b5dc36 : ¬(TopologyByExample.ClosedRetracts TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.WithOrigins.not_closedRetracts
-- omega-one-plus-one-doubled-endpoint: coherent = false
public theorem cert6bb97df66926e39f : ¬(TopologyByExample.CoherentSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_coherentSpace
-- omega-one-plus-one-doubled-endpoint: compact = true
public theorem cert5d95a051ccbcd06e : CompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.compactSpace
-- omega-one-plus-one-doubled-endpoint: countable-chain-condition = false
public theorem cert855a999036a44182 : ¬(∀ S : Set (Set TopologyByExample.OmegaOnePlusOneDoubledEndpoint), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_countableChainCondition
-- omega-one-plus-one-doubled-endpoint: countable-tightness = false
public theorem cert51b19de6328bc7ea : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_countablyTightSpace
-- omega-one-plus-one-doubled-endpoint: cozero-complemented = true
public theorem cert006846d4c362ed50 : TopologyByExample.CozeroComplementedSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.CozeroMore.doubleOrdinal
-- omega-one-plus-one-doubled-endpoint: extremally-disconnected = false
public theorem certe9e5a18b198e0828 : ¬(ExtremallyDisconnected TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_extremallyDisconnected
-- omega-one-plus-one-doubled-endpoint: finite-cantor-bendixson-rank = false
public theorem cert8f2081af4a145624 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_finiteRank
-- omega-one-plus-one-doubled-endpoint: hereditarily-paracompact = false
public theorem certb6b53ae15999ea25 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.CoverMore.endpoint
-- omega-one-plus-one-doubled-endpoint: locally-compact = true
public theorem certadd2d5a81a134780 : LocallyCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.locallyCompactSpace
-- omega-one-plus-one-doubled-endpoint: locally-orderable = true
public theorem cert0d70c7bd86399a4c : TopologyByExample.LocallyOrderableSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.LocalOrder.doubled
-- omega-one-plus-one-doubled-endpoint: scattered = true
public theorem cert64bfb5c8b4d9817c : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.scatteredSpace
-- omega-one-plus-one-doubled-endpoint: semi-hausdorff = false
public theorem cert3d510253e460b85f : ¬(TopologyByExample.SemiHausdorffSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_semiHausdorff
-- omega-one-plus-one-doubled-endpoint: semiregular = false
public theorem certcb2b0ef679f1c555 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_semiregularSpace
-- omega-one-plus-one-doubled-endpoint: sequential = false
public theorem cert6302b46758334751 : ¬(SequentialSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_sequentialSpace
-- omega-one-plus-one-doubled-endpoint: sequentially-compact = true
public theorem cert57a3c582bee1281a : SeqCompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.seqCompactSpace
-- omega-one-plus-one-doubled-endpoint: strategically-rothberger = true
public theorem certfab0245e55e9d04d : TopologyByExample.CoverGames.Wins .point .one .history TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.CoverGames.doubled
-- omega-one-plus-one-doubled-endpoint: strongly-zero-dimensional = true
public theorem cert5880d4c170df24c4 : TopologyByExample.StronglyZeroDimensionalSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.stronglyZeroDimensional
-- omega-one-plus-one-doubled-endpoint: subparacompact = false
public theorem cert8632ab79db09fdae : ¬(TopologyByExample.SubparacompactSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_subparacompact
-- omega-one-plus-one-doubled-endpoint: t1 = true
public theorem certc42016f0ec3217c6 : T1Space TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.t1Space
-- omega-one-plus-one-doubled-endpoint: unique-sequential-limits = true
public theorem cert6a3b0c20aa94af9e : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.OmegaOnePlusOneDoubledEndpoint.uniqueSequentialLimitsSpace
-- omega-one-plus-one-doubled-endpoint: well-based = true
public theorem cert919540ec9a899c2a : TopologyByExample.RadialMore.WellBased TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.RadialMore.doubled
-- omega-one-plus-one-doubled-endpoint: weight-at-most-c = true
public theorem cert58011fc8317ce1e8 : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_doubledEndpoint.trans Cardinal.aleph_one_le_continuum)
-- omega-one-plus-one-doubled-endpoint: countable-pi-character = false
public theorem certb03d6f1aa1580a4a : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.OmegaOnePlusOneDoubledEndpoint) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_doubledEndpoint))
-- Result omega-one-plus-one-doubled-endpoint/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
assert_standard_axioms TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint
-- Condition nonempty of omega-one-plus-one-doubled-endpoint
public theorem cert4b6f50536638571e : Nonempty TopologyByExample.OmegaOnePlusOneDoubledEndpoint :=
    inferInstance
-- omega-one-tail-bernstein
noncomputable example : TopologicalSpace TopologyByExample.OmegaOneTailBernstein := inferInstance
-- omega-one-tail-bernstein: arc-connected = false
public theorem cert8fe4d71b10e6340e : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.OmegaOneTailBernstein.not_arcConnectedSpace
-- omega-one-tail-bernstein: biconnected = false
public theorem cert986bfaf0372273ae : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.OmegaOneTailBernstein.not_biconnectedSpace
-- omega-one-tail-bernstein: cardinality-c = true
public theorem cert8b3791402c1f0850 : Cardinal.mk TopologyByExample.OmegaOneTailBernstein = Cardinal.continuum :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Bernstein.card_c
-- omega-one-tail-bernstein: coherent = true
public theorem cert5b13e3325c033711 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Bernstein.coherent
-- omega-one-tail-bernstein: compact = false
public theorem cert8ae4c2704f3d85c7 : ¬(CompactSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.OmegaOneTailBernstein.not_compactSpace
-- omega-one-tail-bernstein: completely-normal = true
public theorem certe5700b4a13da68ac : CompletelyNormalSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OmegaOneTailBernstein.completelyNormalSpace
-- omega-one-tail-bernstein: contractible = true
public theorem certe6ef04bae8e73347 : ContractibleSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.RightOrderOmegaOneTail.contractible
-- omega-one-tail-bernstein: countably-compact = true
public theorem certfd68854ff9ad84e8 : CountablyCompactSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OmegaOneTailBernstein.countablyCompactSpace
-- omega-one-tail-bernstein: finitely-many-orbits = false
public theorem cert52e026a81b52eff9 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.RightOrderOmegaOneTail.not_finitelyManyOrbits
-- omega-one-tail-bernstein: first-countable = true
public theorem cert69e8e6330b828f8a : FirstCountableTopology TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Bernstein.firstCountable
-- omega-one-tail-bernstein: h-space = true
public theorem certc8ccdf2d915fa27f : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.RightOrderOmegaOneTail.admitsHSpace
-- omega-one-tail-bernstein: has-countable-dispersion-set = false
public theorem certb67c7eadd4863cbe : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
-- omega-one-tail-bernstein: homeomorphism-fixed-point-property = true
public theorem cert35d492559a8b0c1c : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.RightOrderOmegaOneTail.homeomorphismFixedPointProperty
-- omega-one-tail-bernstein: locally-compact = false
public theorem cert7ef9236129e4e859 : ¬(LocallyCompactSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Bernstein.not_locallyCompact
-- omega-one-tail-bernstein: locally-connected = true
public theorem cert1e1b8f128c14b660 : LocallyConnectedSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OmegaOneTailBernstein.locallyConnectedSpace
-- omega-one-tail-bernstein: locally-path-connected = false
public theorem certfe75623d344c93c7 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.OmegaOneTailBernstein.not_locallyPathConnectedSpace
-- omega-one-tail-bernstein: locally-relatively-compact = false
public theorem cert1a365bef04e59808 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
-- omega-one-tail-bernstein: omega-bounded = false
public theorem certbc5dff0f04954e03 : ¬(∀ s : Set TopologyByExample.OmegaOneTailBernstein, s.Countable → IsCompact (closure s)) :=
    TopologyByExample.RightOrderOmegaOneTail.not_omegaBounded
-- omega-one-tail-bernstein: scattered = false
public theorem cert51fd832b135a56b3 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.OmegaOneTailBernstein.not_scatteredSpace
-- omega-one-tail-bernstein: second-category = false
public theorem cert2c6ad59ce9081357 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OmegaOneTailBernstein)) :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Bernstein.not_secondCategory
-- omega-one-tail-bernstein: semiregular = false
public theorem cert0da7f9da9de40148 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailBernstein) :=
    TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
-- omega-one-tail-bernstein: separable = true
public theorem certb2c45aac2fbb0f48 : TopologicalSpace.SeparableSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.RightOrderOmegaOneTailClosures.Bernstein.separable
-- omega-one-tail-bernstein: sequentially-compact = true
public theorem cert72b1b60e752f3306 : SeqCompactSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
-- omega-one-tail-bernstein: t0 = true
public theorem certe7fb07ddeafb5142 : T0Space TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OmegaOneTailBernstein.t0Space
-- omega-one-tail-bernstein: ultraconnected = true
public theorem certdf400d5d6d25a0d1 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OmegaOneTailBernstein.ultraconnectedSpace
-- omega-one-tail-bernstein: weakly-locally-compact = true
public theorem cert6e3a739925ddc1cb : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
-- omega-one-tail-bernstein: weight-at-most-c = true
public theorem cert5d00f904a03383d3 : TopologyByExample.WeightAtMostContinuum TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_tail_secondCountable.trans Cardinal.aleph_one_le_continuum)
-- omega-one-tail-bernstein: hereditarily-separable = true
public theorem certecbca620376284c8 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.Cardinals.hereditaryDensity_countable_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.hereditaryDensity_tail_secondCountable (TopologyByExample.Cardinals.aleph0_le_hereditaryDensity _))
-- Condition nonempty of omega-one-tail-bernstein
public theorem cert162212496edd7b06 : Nonempty TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OmegaOneTailBernstein.nonempty
-- Condition nontrivial of omega-one-tail-bernstein
public theorem cert1e8970147766712c : Nontrivial TopologyByExample.OmegaOneTailBernstein :=
    TopologyByExample.OmegaOneTailBernstein.nontrivial
-- opc-discrete-naturals-plus-discrete-naturals
noncomputable example : TopologicalSpace (OnePoint ℕ ⊕ ℕ) := inferInstance
-- opc-discrete-naturals-plus-discrete-naturals: compact-open-homeo-group = false
public theorem cert358512f547e88b45 : ¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ)) :=
    TopologyByExample.OpenProblemSpaceProperties.onePointNat_sum_nat_not_compactOpenHomeoGroup
-- opc-discrete-naturals-plus-discrete-naturals: finitely-many-orbits = true
public theorem cert90a967cad5c4d031 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ) :=
    TopologyByExample.SpaceProperties.OpcSumNatHomeo.finitelyManyOrbitsSpace
-- opc-discrete-naturals-plus-discrete-naturals: homeomorphism-fixed-point-property = true
public theorem cert109fe4c3523816d4 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ) :=
    TopologyByExample.SpaceProperties.OpcSumNatHomeo.homeomorphismFixedPointProperty
-- opc-discrete-naturals-plus-discrete-naturals: open-orbits = false
public theorem cert5a7cfc153618e632 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ)) :=
    TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_openOrbitsSpace
-- opc-discrete-naturals-plus-discrete-naturals: strongly-locally-homogeneous = false
public theorem cert6f87ed5151f6bc8b : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
    TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_stronglyLocallyHomogeneousSpace
-- opc-sierpinski-space
noncomputable example : TopologicalSpace (OnePoint Prop) := inferInstance
-- opc-sierpinski-space: connected = false
public theorem certf27dd5620c4f7177 : ¬(PreconnectedSpace (OnePoint Prop)) :=
    TopologyByExample.CoreOnePointTransfers.not_preconnectedSpace_onePoint_sierpinski
-- opc-sierpinski-space: at-least-three-points = true
public theorem cert566a911cab4914ee : 3 ≤ Cardinal.mk (OnePoint Prop) :=
    by rw [TopologyByExample.Cardinals.Sizes.onePointSierpinski]
-- opc-sierpinski-space: at-least-four-points = false
public theorem cert4263a63bc2909c26 : ¬(4 ≤ Cardinal.mk (OnePoint Prop)) :=
    by rw [TopologyByExample.Cardinals.Sizes.onePointSierpinski]; norm_num
-- Condition nonempty of opc-sierpinski-space
public theorem cert782b04f3a6ee4423 : Nonempty (OnePoint Prop) :=
    inferInstance
-- open-nat-khalimsky-omega-one
noncomputable example : TopologicalSpace TopologyByExample.OpenNatKhalimskyOmegaOne := inferInstance
-- open-nat-khalimsky-omega-one: biconnected = false
public theorem cert023153fb49a2baad : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.not_biconnectedSpace
-- open-nat-khalimsky-omega-one: cardinality-at-most-2-to-c = true
public theorem cert0fe239eb11959234 : Cardinal.mk TopologyByExample.OpenNatKhalimskyOmegaOne ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.cardinal_le_two_pow_continuum
-- Case 1 of open-nat-khalimsky-omega-one/cardinality-c: ch → cardinality-c = true
public theorem cert954b569da58208fc : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OpenNatKhalimskyOmegaOne = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.openNatKhalimskyOmegaOne_cardinality
-- Case 2 of open-nat-khalimsky-omega-one/cardinality-c: ~ch → cardinality-c = false
public theorem cert6b9d9bc3f87bd8b3 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OpenNatKhalimskyOmegaOne = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.openNatKhalimskyOmegaOne_cardinality
-- Case 1 of open-nat-khalimsky-omega-one/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certada22c2d6a3a8372 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OpenNatKhalimskyOmegaOne < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.openNatKhalimskyOmegaOne_cardinality
-- Case 2 of open-nat-khalimsky-omega-one/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert3a8a73d0f8b56e23 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OpenNatKhalimskyOmegaOne < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.openNatKhalimskyOmegaOne_cardinality
-- open-nat-khalimsky-omega-one: coherent = true
public theorem cert79b22c76c9706c4b : TopologyByExample.CoherentSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.coherentSpace
-- open-nat-khalimsky-omega-one: completely-normal = false
public theorem certf831954c13debbbe : ¬(CompletelyNormalSpace TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.not_completelyNormalSpace
-- open-nat-khalimsky-omega-one: contractible = true
public theorem cert4519d8bc98d171f2 : ContractibleSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.OpenNatExtension.contractible
-- open-nat-khalimsky-omega-one: countable-tightness = false
public theorem cert83f027b443fba884 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.not_countablyTightSpace
-- open-nat-khalimsky-omega-one: countable = false
public theorem cert6ac7a4150c9ebb90 : ¬(Countable TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.ExtensionCardinality.open_khalimsky
-- open-nat-khalimsky-omega-one: countably-metacompact = false
public theorem cert4720ea1f116cdc1e : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.not_countablyMetacompactSpace
-- open-nat-khalimsky-omega-one: h-space = true
public theorem certd3f704db138e7dda : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.OpenNatExtension.admitsHSpace
-- open-nat-khalimsky-omega-one: has-countable-dispersion-set = false
public theorem certf3e6d092324f51d3 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.not_hasCountableDispersionSet
-- open-nat-khalimsky-omega-one: locally-compact = true
public theorem certa931a9e071e4e988 : LocallyCompactSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.locallyCompactSpace
-- open-nat-khalimsky-omega-one: locally-connected = true
public theorem cert7bf0023bf4dd7475 : LocallyConnectedSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.locallyConnectedSpace
-- open-nat-khalimsky-omega-one: locally-path-connected = false
public theorem cert09c64cb2099a09d2 : ¬(LocallyPathConnectedSpace TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.not_locallyPathConnectedSpace
-- open-nat-khalimsky-omega-one: locally-relatively-compact = false
public theorem certc859d3711e35f1ea : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.not_locallyRelativelyCompactSpace
-- open-nat-khalimsky-omega-one: scattered = true
public theorem cert2e3a8ecdbe75e8ef : TopologyByExample.ScatteredSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.scatteredSpace
-- open-nat-khalimsky-omega-one: semiregular = false
public theorem certcd812ea2f5c5e8b5 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.not_semiregularSpace
-- open-nat-khalimsky-omega-one: separable = false
public theorem cert3807089230165d7d : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenNatKhalimskyOmegaOne) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.not_separableSpace
-- open-nat-khalimsky-omega-one: sigma-locally-compact = true
public theorem cert5ab93698629a1136 : SigmaCompactSpace TopologyByExample.OpenNatKhalimskyOmegaOne ∧ WeaklyLocallyCompactSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.sigmaLocallyCompactSpace
-- open-nat-khalimsky-omega-one: ultraconnected = true
public theorem cert33ad01d88be669b6 : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.ultraconnectedSpace
-- open-nat-khalimsky-omega-one: weakly-locally-compact = true
public theorem cert2fdc09232f3b7a66 : WeaklyLocallyCompactSpace TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.OpenNatExtension.weaklyLocallyCompact
-- Condition nonempty of open-nat-khalimsky-omega-one
public theorem cert37057f7cc565ea99 : Nonempty TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.nonempty
-- Condition nontrivial of open-nat-khalimsky-omega-one
public theorem cert1326eebcbea69bbf : Nontrivial TopologyByExample.OpenNatKhalimskyOmegaOne :=
    TopologyByExample.OpenNatKhalimskyOmegaOne.nontrivial
-- periodic-incidence-sum
noncomputable example : TopologicalSpace TopologyByExample.Spaces.Incidence.Periodic.Y := inferInstance
-- periodic-incidence-sum: abelian-homeomorphism-group = true
public theorem cert1e023b38f033cc35 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.System.commutative TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: compact-open-basis = true
public theorem certf80b345828314e6e : PrespectralSpace TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.basis TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: compact-open-homeo-group = true
public theorem cert14318e59117cc31c : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.System.compactOpenGroup TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: countable-homeomorphism-group = false
public theorem cert15eb610fc083d2bb : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.large TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: countable = true
public theorem certe4c6f4d77af4bf87 : Countable TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.small
-- periodic-incidence-sum: extremally-disconnected = true
public theorem cert1c0d24d448c959da : ExtremallyDisconnected TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.ed TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: finitely-many-orbits = false
public theorem certb05d7b7edeae29b2 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.many TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: has-isolated-point = false
public theorem cert0556d18ed9b5a4cb : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.Spaces.Incidence.Periodic.Y) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.crowded TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: homeomorphism-fixed-point-property = false
public theorem cert342cdb536efc1395 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.Incidence.Periodic.Y) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.moves TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: locally-compact = true
public theorem cert94344ba95ab28bc9 : LocallyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.System.localCompact TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: locally-connected = true
public theorem cert6d6676396baa6b47 : LocallyConnectedSpace TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.lc TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: locally-relatively-compact = true
public theorem cert866693279abf462b : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.relativelyCompact TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: open-orbits = true
public theorem cert396d00274dc6be8a : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.System.orbits TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: paracompact = true
public theorem cert8c0df7c3ed149d7c : ParacompactSpace TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.para TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: punctiform = false
public theorem cert710a75154ed131a8 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.Spaces.Incidence.Periodic.Y) :=
    TopologyByExample.Spaces.Incidence.Periodic.notPunctiform TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: second-countable = true
public theorem cert63efe7f6ccc20304 : SecondCountableTopology TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.sequenceSecond
-- periodic-incidence-sum: t1 = true
public theorem cert14fff33d96d1eb8b : T1Space TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.System.separated TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: t2 = false
public theorem certc775547c44b9e316 : ¬(T2Space TopologyByExample.Spaces.Incidence.Periodic.Y) :=
    TopologyByExample.Spaces.Incidence.Periodic.System.notT2 TopologyByExample.Spaces.Incidence.Periodic.sequence
-- periodic-incidence-sum: torsion-homeomorphism-group = true
public theorem cert91e53dcc278ef23a : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.System.periodic TopologyByExample.Spaces.Incidence.Periodic.sequence
-- Condition nonempty of periodic-incidence-sum
public theorem cert69573290d2491749 : Nonempty TopologyByExample.Spaces.Incidence.Periodic.Y :=
    TopologyByExample.Spaces.Incidence.Periodic.System.inhabitedSum TopologyByExample.Spaces.Incidence.Periodic.sequence
-- pol-space
noncomputable example : TopologicalSpace TopologyByExample.Pol.Space := inferInstance
-- pol-space: cardinality-c = true
public theorem cert5192542a9a868545 : Cardinal.mk TopologyByExample.Pol.Space = Cardinal.continuum :=
    TopologyByExample.Pol.cardinality
-- pol-space: has-isolated-point = true
public theorem certb5f628017314bf34 : TopologyByExample.HasIsolatedPoint TopologyByExample.Pol.Space :=
    TopologyByExample.Pol.isolated
-- pol-space: locally-countable = false
public theorem cert490cc915dcbcf8bb : ¬(TopologyByExample.LocallyCountableSpace TopologyByExample.Pol.Space) :=
    TopologyByExample.Pol.not_locallyCountableSpace
-- pol-space: locally-metrizable = true
public theorem cert29837c038da50469 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.Pol.Space :=
    TopologyByExample.Pol.locallyMetrizable
-- pol-space: meta-lindelof = false
public theorem cert9e9993e156ea69db : ¬(TopologyByExample.MetaLindelofSpace TopologyByExample.Pol.Space) :=
    TopologyByExample.Pol.not_meta
-- pol-space: perfectly-normal-t1 = true
public theorem cert56b8d02cad4787f6 : PerfectlyNormalSpace TopologyByExample.Pol.Space ∧ T1Space TopologyByExample.Pol.Space :=
    TopologyByExample.Pol.perfectlyNormalT1
-- pol-space: scattered = false
public theorem cert6b029c4e2bfee44f : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Pol.Space) :=
    TopologyByExample.Pol.not_scatteredSpace
-- pol-space: strongly-collectionwise-normal = true
public theorem cert2ace15130388df8a : TopologyByExample.StronglyCollectionwiseNormalSpace TopologyByExample.Pol.Space :=
    TopologyByExample.Pol.strongCollectionwise
-- pol-space: submetacompact = false
public theorem cert1f48c493a17a4c68 : ¬(TopologyByExample.SubmetacompactSpace TopologyByExample.Pol.Space) :=
    TopologyByExample.Pol.not_submeta
-- pol-space: submetrizable = true
public theorem certbb6fa1d162471d3e : TopologyByExample.SubmetrizableSpace TopologyByExample.Pol.Space :=
    TopologyByExample.Pol.submetrizable
-- pol-space: weakly-lindelof = false
public theorem cert16a2242b1dbbfddf : ¬(TopologyByExample.WeaklyLindelofSpace TopologyByExample.Pol.Space) :=
    TopologyByExample.Pol.not_weaklyLindelof
-- pol-space: weakly-locally-compact = false
public theorem cert46ed5a472619f3da : ¬(WeaklyLocallyCompactSpace TopologyByExample.Pol.Space) :=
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
public theorem cert1c7347a329528f68 : Cardinal.mk TopologyByExample.PuncturedRigidSquareSum.Space = Cardinal.continuum :=
    TopologyByExample.PuncturedRigidSquareSum.mk_space
-- punctured-rigid-square-sum: completely-metrizable = true
public theorem certa3d4300daee1ffdb : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PuncturedRigidSquareSum.Space :=
    TopologyByExample.PuncturedRigidSquareSum.isCompletelyMetrizableSpace
-- punctured-rigid-square-sum: countable-chain-condition = false
public theorem cert0e5cee7bd8513c5b : ¬(∀ S : Set (Set TopologyByExample.PuncturedRigidSquareSum.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.PuncturedRigidSquareSum.not_countableChainCondition
-- punctured-rigid-square-sum: locally-arc-connected = true
public theorem certe66d60d1d856eadb : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PuncturedRigidSquareSum.Space :=
    TopologyByExample.PuncturedRigidSquareSum.locallyArcConnectedSpace
-- punctured-rigid-square-sum: locally-compact = true
public theorem cert1a31f6d654137133 : LocallyCompactSpace TopologyByExample.PuncturedRigidSquareSum.Space :=
    TopologyByExample.PuncturedRigidSquareSum.locallyCompactSpace
-- punctured-rigid-square-sum: rigid = true
public theorem cert63f6df867e94a628 : TopologyByExample.RigidSpace TopologyByExample.PuncturedRigidSquareSum.Space :=
    TopologyByExample.PuncturedRigidSquareSum.rigidSpace
-- punctured-rigid-square-sum: weight-at-most-c = true
public theorem cert1ace60e97e90d6d3 : TopologyByExample.WeightAtMostContinuum TopologyByExample.PuncturedRigidSquareSum.Space :=
    TopologyByExample.PuncturedRigidSquareSum.weightAtMostContinuum
-- Condition nonempty of punctured-rigid-square-sum
public theorem cert95362fad482668f5 : Nonempty TopologyByExample.PuncturedRigidSquareSum.Space :=
    by nonempty_of_literal (TopologyByExample.PuncturedRigidSquareSum.not_lindelofSpace)
-- rational-sequence-compactification
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.RationalSequence) := inferInstance
-- rational-sequence-compactification: first-countable = false
public theorem certdbedb97a12a9da37 : ¬(FirstCountableTopology (OnePoint TopologyByExample.RationalSequence)) :=
    TopologyByExample.RationalSequence.not_firstCountableTopology_onePoint
-- rational-sequence-compactification: frechet-urysohn = true
public theorem cert9907617f15fd4398 : FrechetUrysohnSpace (OnePoint TopologyByExample.RationalSequence) :=
    TopologyByExample.rationalSequenceCompactification_frechetUrysohn
-- rational-sequence-compactification: hereditarily-separable = false
public theorem cert35f88166b5e38e3c : ¬(TopologyByExample.HereditarilySeparableSpace (OnePoint TopologyByExample.RationalSequence)) :=
    TopologyByExample.rationalSequenceCompactification_not_hereditarilySeparable
-- rational-sequence-compactification: sequentially-compact = true
public theorem cert37c3530a1e9d6aa1 : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
    TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
-- Condition nonempty of rational-sequence-compactification
public theorem certd21ec1fb3b95c7f8 : Nonempty (OnePoint TopologyByExample.RationalSequence) :=
    inferInstance
-- real-line
noncomputable example : TopologicalSpace ℝ := inferInstance
-- real-line: admits-topological-group-structure = true
public theorem cert1180b0865470c256 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ :=
    TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
-- real-line: arc-connected = true
public theorem cert3335cc0ffd8e79d3 : TopologyByExample.ArcConnectedSpace ℝ :=
    TopologyByExample.arcConnectedSpace_of_real_vector_space
-- real-line: compact-open-homeo-group = true
public theorem cert85b49544d08b59cb : TopologyByExample.CompactOpenHomeoGroup ℝ :=
    TopologyByExample.HomeoGroups.real_compactOpenHomeoGroup
-- real-line: compact = false
public theorem certf37a986ec82165cd : ¬(CompactSpace ℝ) :=
    TopologyByExample.RealLine.not_compactSpace
-- real-line: completely-metrizable = true
public theorem certa397a99abed5b8da : TopologicalSpace.IsCompletelyMetrizableSpace ℝ :=
    TopologyByExample.RealLine.isCompletelyMetrizableSpace
-- real-line: contractible = true
public theorem certdec6844e7131ce2c : ContractibleSpace ℝ :=
    TopologyByExample.PolishSpaces.realLine_contractible
-- real-line: countable-dense-homogeneous = true
public theorem certdd9eb3a3cf06daec : TopologyByExample.CountableDenseHomogeneousSpace ℝ :=
    TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
-- real-line: cw-complex = true
public theorem cert7f51e9e39d9ae519 : TopologyByExample.CWComplexSpace ℝ :=
    TopologyByExample.CWManifolds.realLine_cwComplexSpace
-- real-line: embeddable-in-real-line = true
public theorem cert0145feb5a3d10c6f : TopologyByExample.EmbeddableInRealLine ℝ :=
    TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
-- real-line: fixed-point-property = false
public theorem cert7c41b82d92d7f0c4 : ¬(TopologyByExample.FixedPointProperty ℝ) :=
    TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
-- real-line: linearly-orderable = true
public theorem cert7923c3b0f0b95558 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder :=
    TopologyByExample.PolishSpaces.realLine_linearlyOrderable
-- real-line: locally-arc-connected = true
public theorem certe55109fc708c2aa5 : TopologyByExample.LocallyArcConnectedSpace ℝ :=
    TopologyByExample.locallyArcConnectedSpace_of_normedSpace
-- real-line: locally-one-euclidean = true
public theorem certb5ecf2498b8692de : TopologyByExample.LocalModels.Charts ℝ ℝ :=
    TopologyByExample.LocalModels.line
-- real-line: locally-path-connected = true
public theorem cert7956ad4b2a2dc10a : LocallyPathConnectedSpace ℝ :=
    TopologyByExample.RealLine.locallyPathConnectedSpace
-- real-line: nowhere-locally-compact = false
public theorem certc9c38adff6dca70b : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) :=
    TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
-- real-line: path-connected = true
public theorem cert6e0b7c5163527b37 : TopologyByExample.PathPreconnectedSpace ℝ :=
    TopologyByExample.RealLine.pathPreconnectedSpace
-- real-line: punctiform = false
public theorem cert42490fda741891e2 : ¬(TopologyByExample.PunctiformSpace ℝ) :=
    TopologyByExample.PolishSpaces.realLine_not_punctiform
-- real-line: real-tvs-topology = true
public theorem certdc4cca7627fadddc : TopologyByExample.RealVectorTopologySpace ℝ :=
    TopologyByExample.vectorTopology
-- real-line: realcompact = true
public theorem certf118746c92d3da1b : TopologyByExample.RealcompactSpace ℝ :=
    inferInstance
-- real-line: sigma-locally-compact = true
public theorem cert3306eef19a019ebf : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ :=
    TopologyByExample.RealLine.sigmaLocallyCompact
-- real-line: strongly-2-homogeneous = true
public theorem cert63e425cee52ce19c : TopologyByExample.StronglyTwoHomogeneousSpace ℝ :=
    TopologyByExample.HomeoGroups.real_stronglyTwoHomogeneous
-- real-line: strongly-locally-homogeneous = true
public theorem cert2e8e503254a48136 : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ :=
    TopologyByExample.HomeoGroups.real_slh
-- real-line: topological-manifold-with-boundary = true
public theorem certeacaaed4c392d078 : TopologyByExample.LocalModels.Manifold true ℝ :=
    TopologyByExample.ForbiddenTriples.real_manifold
-- real-line: torsion-homeomorphism-group = false
public theorem cert125b7770613cee1d : ¬(TopologyByExample.TorsionHomeomorphismGroup ℝ) :=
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
public theorem cert3b41564ab705f3c9 : Nonempty ℝ :=
    TopologyByExample.RealLine.nonempty
-- reverse-nat-extension-cantor
noncomputable example : TopologicalSpace TopologyByExample.ReverseNatExtensionCantor := inferInstance
-- reverse-nat-extension-cantor: arc-connected = false
public theorem cert2178aac05a7b3402 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.ReverseNatExtensionCantor) :=
    TopologyByExample.ReverseNatExtensionCantor.not_arcConnectedSpace
-- reverse-nat-extension-cantor: biconnected = false
public theorem cert4b7af2fd5a730c21 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ReverseNatExtensionCantor) :=
    TopologyByExample.ReverseNatExtensionCantor.not_biconnectedSpace
-- reverse-nat-extension-cantor: cardinality-c = true
public theorem certbd2a009a5c6090ef : Cardinal.mk TopologyByExample.ReverseNatExtensionCantor = Cardinal.continuum :=
    TopologyByExample.ExtensionCardinality.reverse_cantor
-- reverse-nat-extension-cantor: coherent = true
public theorem cert257f973e2710b1e3 : TopologyByExample.CoherentSpace TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionCantor.coherentSpace
-- reverse-nat-extension-cantor: completely-normal = true
public theorem certa3bf27c7ee3fda19 : CompletelyNormalSpace TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.ReverseNatExtensionCantor.completelyNormalSpace
-- reverse-nat-extension-cantor: countably-metacompact = false
public theorem certab553d3643beb059 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.ReverseNatExtensionCantor) :=
    TopologyByExample.ReverseNatExtensionCantor.not_countablyMetacompactSpace
-- reverse-nat-extension-cantor: has-countable-dispersion-set = true
public theorem cert724478407fbfe085 : TopologyByExample.HasCountableDispersionSet TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionCantor.hasCountableDispersionSet
-- reverse-nat-extension-cantor: locally-compact = true
public theorem certb60899cfbbe6e617 : LocallyCompactSpace TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionCantor.locallyCompactSpace
-- reverse-nat-extension-cantor: locally-connected = false
public theorem cert9eb15b8889a9e1ab : ¬(LocallyConnectedSpace TopologyByExample.ReverseNatExtensionCantor) :=
    TopologyByExample.ReverseNatExtensionCantor.not_locallyConnectedSpace
-- reverse-nat-extension-cantor: locally-relatively-compact = false
public theorem certb5252870a9c85272 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.ReverseNatExtensionCantor) :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionCantor.not_locallyRelativelyCompactSpace
-- reverse-nat-extension-cantor: scattered = false
public theorem cert5796b8b6c3940389 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ReverseNatExtensionCantor) :=
    TopologyByExample.ReverseNatExtensionCantor.not_scatteredSpace
-- reverse-nat-extension-cantor: second-category = true
public theorem cert62b59937de71e739 : ¬ IsMeagre (Set.univ : Set TopologyByExample.ReverseNatExtensionCantor) :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionCantor.secondCategory
-- reverse-nat-extension-cantor: second-countable = true
public theorem certf4a4de28e6ff3f18 : SecondCountableTopology TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionCantor.secondCountableTopology
-- reverse-nat-extension-cantor: semiregular = false
public theorem cert43279ef8e9dfd2a8 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ReverseNatExtensionCantor) :=
    TopologyByExample.MediumCluster7MainClosures.ReverseNatExtensionCantor.not_semiregularSpace
-- reverse-nat-extension-cantor: t0 = true
public theorem certb1c5e87791edad74 : T0Space TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.ReverseNatExtensionCantor.t0Space
-- reverse-nat-extension-cantor: ultraconnected = true
public theorem certa5cb4186acbc293d : TopologyByExample.UltraconnectedSpace TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.ReverseNatExtensionCantor.ultraconnectedSpace
-- Condition nonempty of reverse-nat-extension-cantor
public theorem certdbb2f3663f9b40b3 : Nonempty TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.ReverseNatExtensionCantor.nonempty
-- Condition nontrivial of reverse-nat-extension-cantor
public theorem certd638567ace96ca84 : Nontrivial TopologyByExample.ReverseNatExtensionCantor :=
    TopologyByExample.ReverseNatExtensionCantor.nontrivial
-- rigid-continuum-cube
noncomputable example : TopologicalSpace TopologyByExample.Spaces.RigidContinuumCube.Space := inferInstance
-- rigid-continuum-cube: compact = true
public theorem certcd97d23f123fe1c1 : CompactSpace TopologyByExample.Spaces.RigidContinuumCube.Space :=
    TopologyByExample.Spaces.RigidContinuumCube.compactSpace
-- rigid-continuum-cube: rigid = true
public theorem cert02440562f5983a15 : TopologyByExample.RigidSpace TopologyByExample.Spaces.RigidContinuumCube.Space :=
    TopologyByExample.Spaces.RigidContinuumCube.rigidSpace
-- rigid-continuum-cube: sequentially-compact = false
public theorem certda4838ae8ce7eac0 : ¬(SeqCompactSpace TopologyByExample.Spaces.RigidContinuumCube.Space) :=
    TopologyByExample.Spaces.RigidContinuumCube.not_seqCompactSpace
-- rigid-continuum-cube: t2 = true
public theorem cert60c26989be402c12 : T2Space TopologyByExample.Spaces.RigidContinuumCube.Space :=
    TopologyByExample.Spaces.RigidContinuumCube.t2Space
-- rigid-continuum-cube: gdelta-points = false
public theorem cert64c3d28e210c8f95 : ¬(∀ x : TopologyByExample.Spaces.RigidContinuumCube.Space, IsGδ ({x} : Set TopologyByExample.Spaces.RigidContinuumCube.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.RigidCube.pseudocharacter_lower)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- rigid-continuum-cube: countable-spread = false
public theorem certd1a3e5bc50cdc088 : ¬(TopologyByExample.CountableSpread TopologyByExample.Spaces.RigidContinuumCube.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.RigidCube.spread_lower))
-- rigid-continuum-cube: countable-tightness = false
public theorem certffd9750908bd4583 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.Spaces.RigidContinuumCube.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.RigidCube.tightness_lower))
-- rigid-continuum-cube: countable-pi-weight = true
public theorem cert54c2170680320dd0 : TopologyByExample.CountablePiWeight TopologyByExample.Spaces.RigidContinuumCube.Space :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.RigidCube.piWeight_le (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- rigid-continuum-cube: cardinality-2-to-c = true
public theorem certbdb5747e16763eaf : Cardinal.mk TopologyByExample.Spaces.RigidContinuumCube.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.RigidCube.size
-- rigid-continuum-cube: weight-at-most-c = true
public theorem cert43bbdba5543357ed : TopologyByExample.WeightAtMostContinuum TopologyByExample.Spaces.RigidContinuumCube.Space :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.RigidCube.weight_le)
-- Condition nonempty of rigid-continuum-cube
public theorem cert9e47451ae63f37b5 : Nonempty TopologyByExample.Spaces.RigidContinuumCube.Space :=
    inferInstance
-- Condition nontrivial of rigid-continuum-cube
public theorem certf8c0396cb4e42874 : Nontrivial TopologyByExample.Spaces.RigidContinuumCube.Space :=
    inferInstance
-- rigid-tree-stone-cech-naturals
noncomputable example : TopologicalSpace TopologyByExample.RigidTreeAttachment.Stone := inferInstance
-- rigid-tree-stone-cech-naturals: contains-beta-nat = true
public theorem cert18887d2bb6fc5f98 : TopologyByExample.ContainsBetaNat TopologyByExample.RigidTreeAttachment.Stone :=
    TopologyByExample.RigidTreeAttachment.Stone.containsBetaNat
-- rigid-tree-stone-cech-naturals: rigid = true
public theorem cert332cc1bf4a01fde1 : TopologyByExample.RigidSpace TopologyByExample.RigidTreeAttachment.Stone :=
    inferInstance
-- rigid-tree-stone-cech-naturals: separable = true
public theorem certdd93d1d830fc3728 : TopologicalSpace.SeparableSpace TopologyByExample.RigidTreeAttachment.Stone :=
    inferInstance
-- rigid-tree-stone-cech-naturals: sigma-compact = true
public theorem certb99e901eb0ffd766 : SigmaCompactSpace TopologyByExample.RigidTreeAttachment.Stone :=
    inferInstance
-- rigid-tree-stone-cech-naturals: zero-dimensional = true
public theorem certe4ccec7a9d012498 : ZeroDimensionalSpace TopologyByExample.RigidTreeAttachment.Stone :=
    inferInstance
-- rigid-tree-stone-cech-naturals: gdelta-points = false
public theorem cert27000bf14bf4de3e : ¬(∀ x : TopologyByExample.RigidTreeAttachment.Stone, IsGδ ({x} : Set TopologyByExample.RigidTreeAttachment.Stone)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.TreeLayer.pseudocharacter_stone)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- rigid-tree-stone-cech-naturals: countable-spread = false
public theorem certa4ee451734e5f7d5 : ¬(TopologyByExample.CountableSpread TopologyByExample.RigidTreeAttachment.Stone) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.TreeLayer.spread_stone))
-- rigid-tree-stone-cech-naturals: countable-tightness = false
public theorem cert6cb8baa5a8782525 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RigidTreeAttachment.Stone) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.TreeLayer.tightness_stone))
-- rigid-tree-stone-cech-naturals: countable-pi-weight = false
public theorem certd1034b9e0c4cadf4 : ¬(TopologyByExample.CountablePiWeight TopologyByExample.RigidTreeAttachment.Stone) :=
    mt TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.TreeLayer.piWeight_stone_lower))
-- rigid-tree-stone-cech-naturals: cardinality-2-to-c = true
public theorem certd69a5793fc2029dd : Cardinal.mk TopologyByExample.RigidTreeAttachment.Stone = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.TreeLayer.size_stone
-- Condition nonempty of rigid-tree-stone-cech-naturals
public theorem certd635df2b3739c5e9 : Nonempty TopologyByExample.RigidTreeAttachment.Stone :=
    ⟨TopologyByExample.RigidTreeAttachment.Space.tree []⟩
-- rp3-cylinder
noncomputable example : TopologicalSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval) := inferInstance
-- rp3-cylinder: homogeneous = false
public theorem certd1ac8dadf6890fd4 : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.RealProjectiveThreeSpace × unitInterval)) :=
    TopologyByExample.Cylinders.realProjectiveThreeSpace
-- rudin-arc-space
noncomputable example : TopologicalSpace TopologyByExample.RudinArcSpace := inferInstance
-- Case 1 of rudin-arc-space/cardinality-at-most-2-to-c: power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = true
public theorem cert128f33d501415a80 : (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinArcSpace ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.RudinArcSpace.cardinalityAtMostPowerContinuum_of_alephOmega_le
-- Case 2 of rudin-arc-space/cardinality-at-most-2-to-c: ~power-continuum-at-least-aleph-omega → cardinality-at-most-2-to-c = false
public theorem certf104d26f0c332d87 : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.RudinArcSpace ≤ 2 ^ Cardinal.continuum)) :=
    TopologyByExample.RudinArcSpace.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
-- Case 1 of rudin-arc-space/cardinality-c: continuum-at-least-aleph-omega → cardinality-c = true
public theorem certac3904582f3c4d9f : (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) → (Cardinal.mk TopologyByExample.RudinArcSpace = Cardinal.continuum) :=
    TopologyByExample.RudinArcSpace.cardinalityContinuum_of_alephOmega_le
-- Case 2 of rudin-arc-space/cardinality-c: ~continuum-at-least-aleph-omega → cardinality-c = false
public theorem cert6f5fe34a4f44860d : (¬(Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum)) → (¬(Cardinal.mk TopologyByExample.RudinArcSpace = Cardinal.continuum)) :=
    TopologyByExample.RudinArcSpace.not_cardinalityContinuum_of_not_alephOmega_le
-- rudin-arc-space: completely-normal = false
public theorem certe0b7cb2e07fe2f56 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) :=
    TopologyByExample.RudinArcSpace.not_completelyNormalSpace
-- rudin-arc-space: connected = true
public theorem certace5fed87b63a885 : PreconnectedSpace TopologyByExample.RudinArcSpace :=
    inferInstance
-- rudin-arc-space: countable-chain-condition = false
public theorem cert37ce408e2a522cc2 : ¬(∀ S : Set (Set TopologyByExample.RudinArcSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RudinArcSpace.not_ccc
-- rudin-arc-space: countable-tightness = false
public theorem cert51e0693aa0cfbe9b : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.RudinArcSpace) :=
    TopologyByExample.RudinArcSpace.not_countablyTightSpace
-- rudin-arc-space: countably-metacompact = false
public theorem certa0aa432ac763f40d : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) :=
    TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
-- rudin-arc-space: has-countable-dispersion-set = false
public theorem cert743a80c4041e7563 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RudinArcSpace) :=
    TopologyByExample.RudinArcSpace.not_hasCountableDispersionSet
-- rudin-arc-space: locally-path-connected = true
public theorem cert8afade2a3b6bddcf : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace :=
    inferInstance
-- rudin-arc-space: locally-relatively-compact = false
public theorem cert056feb10a1c368a1 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.RudinArcSpace) :=
    TopologyByExample.RudinArcSpace.not_locallyRelativelyCompactSpace
-- rudin-arc-space: normal = true
public theorem cert615c0a65faf6b0a2 : NormalSpace TopologyByExample.RudinArcSpace :=
    inferInstance
-- rudin-arc-space: second-category = true
public theorem certa2b5e67bd3f34802 : ¬ IsMeagre (Set.univ : Set TopologyByExample.RudinArcSpace) :=
    TopologyByExample.RudinArcSpace.not_isMeagre_univ
-- rudin-arc-space: t2 = true
public theorem certb78090a77facf970 : T2Space TopologyByExample.RudinArcSpace :=
    inferInstance
-- Condition nonempty of rudin-arc-space
public theorem certb1f4d86f5c7868ae : Nonempty TopologyByExample.RudinArcSpace :=
    inferInstance
-- Condition nontrivial of rudin-arc-space
public theorem cert7d2408d8b3e0cd58 : Nontrivial TopologyByExample.RudinArcSpace :=
    inferInstance
-- scott-arens-bernstein-space
noncomputable example : TopologicalSpace TopologyByExample.ScottArensBernsteinSpace := inferInstance
-- scott-arens-bernstein-space: cardinality-c = true
public theorem cert023ce39968c6aa3d : Cardinal.mk TopologyByExample.ScottArensBernsteinSpace = Cardinal.continuum :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.cardinal_eq
-- scott-arens-bernstein-space: connected = true
public theorem cert3dd12777f5707b0e : PreconnectedSpace TopologyByExample.ScottArensBernsteinSpace :=
    inferInstance
-- scott-arens-bernstein-space: countably-metacompact = true
public theorem certf71a192ff3c57936 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ScottArensBernsteinSpace :=
    TopologyByExample.ScottArensBernsteinSpace.countablyMetacompactSpace
-- scott-arens-bernstein-space: frechet-urysohn = false
public theorem cert4fb7bf510e4af646 : ¬(FrechetUrysohnSpace TopologyByExample.ScottArensBernsteinSpace) :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.not_frechetUrysohnSpace
-- scott-arens-bernstein-space: functionally-hausdorff = false
public theorem certc25ff99ec39e4063 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ScottArensBernsteinSpace) :=
    TopologyByExample.ScottArensBernsteinSpace.not_functionallyHausdorffSpace
-- scott-arens-bernstein-space: has-countable-dispersion-set = false
public theorem cert30334c5230378887 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ScottArensBernsteinSpace) :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.not_hasCountableDispersionSet
-- scott-arens-bernstein-space: lindelof = true
public theorem certf33a6a85316e794f : LindelofSpace TopologyByExample.ScottArensBernsteinSpace :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.lindelofSpace
-- scott-arens-bernstein-space: locally-connected = true
public theorem certc878558bb29b8a88 : LocallyConnectedSpace TopologyByExample.ScottArensBernsteinSpace :=
    inferInstance
-- scott-arens-bernstein-space: pseudocompact = false
public theorem certce3ed050b926ca20 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ScottArensBernsteinSpace) :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.not_pseudocompactSpace
-- scott-arens-bernstein-space: regular = false
public theorem cert8ed85ee6537468c6 : ¬(RegularSpace TopologyByExample.ScottArensBernsteinSpace) :=
    TopologyByExample.ScottArensBernsteinSpace.not_regularSpace
-- scott-arens-bernstein-space: second-category = false
public theorem cert9f7b4eec2147c06d : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ScottArensBernsteinSpace)) :=
    not_not.mpr TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.isMeagre_univ
-- scott-arens-bernstein-space: semiregular = true
public theorem certca415231aa5890c6 : TopologyByExample.SemiregularSpace TopologyByExample.ScottArensBernsteinSpace :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.semiregularSpace
-- scott-arens-bernstein-space: separable = true
public theorem certc548d3a1e23cb3af : TopologicalSpace.SeparableSpace TopologyByExample.ScottArensBernsteinSpace :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.separableSpace
-- scott-arens-bernstein-space: sequential = true
public theorem certd636987506d90d2e : SequentialSpace TopologyByExample.ScottArensBernsteinSpace :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.sequentialSpace
-- scott-arens-bernstein-space: sigma-compact = false
public theorem cert82377bb4f8804295 : ¬(SigmaCompactSpace TopologyByExample.ScottArensBernsteinSpace) :=
    TopologyByExample.MediumCluster4MainClosures.ScottArensBernsteinSpaceClosures.not_sigmaCompactSpace
-- scott-arens-bernstein-space: strongly-connected = false
public theorem cert66e6c2d82279543a : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ScottArensBernsteinSpace) :=
    TopologyByExample.ScottArensBernsteinSpace.not_stronglyConnectedSpace
-- scott-arens-bernstein-space: totally-path-disconnected = true
public theorem certa9bf4a9cbd4994f4 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ScottArensBernsteinSpace :=
    inferInstance
-- scott-arens-bernstein-space: urysohn = true
public theorem cert7a831c9cd2cf2cac : T25Space TopologyByExample.ScottArensBernsteinSpace :=
    inferInstance
-- Condition nonempty of scott-arens-bernstein-space
public theorem certce848ed39becd978 : Nonempty TopologyByExample.ScottArensBernsteinSpace :=
    TopologyByExample.ScottArensBernsteinSpace.nonempty
-- Condition nontrivial of scott-arens-bernstein-space
public theorem certdd666067c054c746 : Nontrivial TopologyByExample.ScottArensBernsteinSpace :=
    TopologyByExample.ScottArensBernsteinSpace.nontrivial
-- simplified-arens-square
noncomputable example : TopologicalSpace TopologyByExample.SimplifiedArensSquare := inferInstance
-- simplified-arens-square: has-countable-dispersion-set = false
public theorem cert97732b3e720f2e9c : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.SimplifiedArensSquare) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.simplifiedArensSquare_not_hasCountableDispersionSet
-- simplified-arens-square: homeomorphism-fixed-point-property = false
public theorem certe4f31b4643bc7e2e : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SimplifiedArensSquare) :=
    TopologyByExample.SimplifiedArensSquare.not_homeomorphismFixedPointProperty
-- simplified-arens-square: locally-arc-connected = true
public theorem cert8c7c7519567a7fd8 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SimplifiedArensSquare :=
    TopologyByExample.SimplifiedArensSquare.locallyArcConnectedSpace
-- simplified-arens-square: path-connected = true
public theorem cert7c3299684b0e1b9f : TopologyByExample.PathPreconnectedSpace TopologyByExample.SimplifiedArensSquare :=
    inferInstance
-- simplified-arens-square: pseudocompact = false
public theorem cert2163a53499ebd433 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SimplifiedArensSquare) :=
    TopologyByExample.SimplifiedArensSquare.not_pseudocompactSpace
-- simplified-arens-square: second-category = true
public theorem cert96bb60c1cbf90972 : ¬ IsMeagre (Set.univ : Set TopologyByExample.SimplifiedArensSquare) :=
    TopologyByExample.SimplifiedArensSquare.not_isMeagre_univ
-- simplified-arens-square: second-countable = true
public theorem cert0b9c2765641da743 : SecondCountableTopology TopologyByExample.SimplifiedArensSquare :=
    inferInstance
-- simplified-arens-square: semiregular = true
public theorem certfe5775d3e82243d4 : TopologyByExample.SemiregularSpace TopologyByExample.SimplifiedArensSquare :=
    TopologyByExample.SimplifiedArensSquare.instSemiregularSpace
-- simplified-arens-square: sigma-compact = true
public theorem cert9efbb00da7435d03 : SigmaCompactSpace TopologyByExample.SimplifiedArensSquare :=
    inferInstance
-- simplified-arens-square: t2 = true
public theorem cert65644df8be7e1d64 : T2Space TopologyByExample.SimplifiedArensSquare :=
    inferInstance
-- simplified-arens-square: urysohn = false
public theorem cert7472bd7f37f2ca14 : ¬(T25Space TopologyByExample.SimplifiedArensSquare) :=
    TopologyByExample.SimplifiedArensSquare.not_t25Space
-- Result simplified-arens-square/corner-closures-meet: The closures of neighbourhoods of the two corners meet
noncomputable example := @TopologyByExample.SimplifiedArensSquare.closure_inter_closure_nonempty
assert_standard_axioms TopologyByExample.SimplifiedArensSquare.closure_inter_closure_nonempty
-- Result simplified-arens-square/maps-to-urysohn-identify-corners: Continuous maps to Urysohn spaces identify the corners
noncomputable example := @TopologyByExample.SimplifiedArensSquare.eq_of_continuous
assert_standard_axioms TopologyByExample.SimplifiedArensSquare.eq_of_continuous
-- Condition nonempty of simplified-arens-square
public theorem cert5c1aceff44c89519 : Nonempty TopologyByExample.SimplifiedArensSquare :=
    ⟨TopologyByExample.SimplifiedArensSquare.left⟩
-- sorgenfrey-plane-open-extension
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension (TopologyByExample.SorgenfreyLine × TopologyByExample.SorgenfreyLine)) := inferInstance
-- sphere-cross-rp3-stick
noncomputable example : TopologicalSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick := inferInstance
-- sphere-cross-rp3-stick: abelian-fundamental-group = true
public theorem cert38e8821d54cb5640 : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.abelian
-- sphere-cross-rp3-stick: aspherical = false
public theorem certec5ab46e74e489d9 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.asph
-- sphere-cross-rp3-stick: compact = true
public theorem cert7dd5758b47561e00 : CompactSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.compact
-- sphere-cross-rp3-stick: connected = true
public theorem cert85146275f2deb659 : PreconnectedSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.connected
-- sphere-cross-rp3-stick: cw-complex = true
public theorem cert50481796a6b9ad08 : TopologyByExample.CWComplexSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.cw
-- sphere-cross-rp3-stick: euler-characteristic-zero = true
public theorem certa876f1ad17d9e8ed : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.euler
-- sphere-cross-rp3-stick: finite-fundamental-group = true
public theorem cert4dfe72da96a5b77d : TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.finiteGroup
-- sphere-cross-rp3-stick: finitely-many-orbits = true
public theorem cert8161869b50a0dfb0 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.orbits
-- sphere-cross-rp3-stick: fixed-point-property = false
public theorem cert02c41c9a021d43da : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.noFpp
-- sphere-cross-rp3-stick: h-space = false
public theorem cert15448d95ba664484 : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.hspace
-- sphere-cross-rp3-stick: homeomorphism-fixed-point-property = true
public theorem cert386e5e66ac544d0a : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.hfpp
-- sphere-cross-rp3-stick: homogeneous = false
public theorem cert2b033a8e3eb2f2cc : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.nonhomogeneous
-- sphere-cross-rp3-stick: torsion-free-fundamental-group = false
public theorem cert3a8a857e13f78b46 : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick) :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.torsion
-- Condition nonempty of sphere-cross-rp3-stick
public theorem certd27327fe81e22230 : Nonempty TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.Stick :=
    inferInstance
-- sphere-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PSphere := inferInstance
-- sphere-paired-cylinders: compact = true
public theorem certb24a492b24c6ad34 : CompactSpace TopologyByExample.Wild.PSphere :=
    TopologyByExample.Wild.PSphere.compact
-- sphere-paired-cylinders: connected = true
public theorem cert71fec72aa3338a18 : PreconnectedSpace TopologyByExample.Wild.PSphere :=
    TopologyByExample.Wild.PSphere.connected
-- sphere-paired-cylinders: cw-complex = true
public theorem cert91ca11ad7547706d : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PSphere :=
    TopologyByExample.Wild.PSphere.cw
-- sphere-paired-cylinders: euler-characteristic-zero = false
public theorem cert630fcf59686837c8 : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PSphere) :=
    TopologyByExample.Wild.PSphere.euler
-- sphere-paired-cylinders: finitely-many-orbits = false
public theorem cert90002a03619f12c1 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PSphere) :=
    TopologyByExample.Wild.PSphere.orbits
-- sphere-paired-cylinders: h-space = false
public theorem cert6aa9e091056a31cc : ¬(TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PSphere) :=
    TopologyByExample.Wild.PSphere.hspace
-- sphere-paired-cylinders: homeomorphism-fixed-point-property = false
public theorem cert8e8d3de1029f00ff : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PSphere) :=
    TopologyByExample.Wild.PSphere.hfpp
-- sphere-paired-cylinders: rationally-acyclic = false
public theorem cert3b18573077c37cd0 : ¬(TopologyByExample.RationallyAcyclicSpace TopologyByExample.Wild.PSphere) :=
    TopologyByExample.Wild.PSphere.rat
-- sphere-paired-cylinders: simply-connected = true
public theorem cert292e3993d0c31ef9 : SimplyConnectedSpace TopologyByExample.Wild.PSphere :=
    TopologyByExample.Wild.PSphere.simply
-- sphere-paired-cylinders: torsion-free-homology = true
public theorem certe608e3448ec25896 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PSphere :=
    TopologyByExample.Wild.PSphere.hom
-- Condition nonempty of sphere-paired-cylinders
public theorem cert612ed212567828a0 : Nonempty TopologyByExample.Wild.PSphere :=
    inferInstance
-- split-interval-pseudo-arc
noncomputable example : TopologicalSpace TopologyByExample.SplitIntervalPseudoArc.Space := inferInstance
-- split-interval-pseudo-arc: compact = true
public theorem cert1ad62418896f1c5a : CompactSpace TopologyByExample.SplitIntervalPseudoArc.Space :=
    inferInstance
-- split-interval-pseudo-arc: connected = true
public theorem cert11bff4f42cbc5fcb : PreconnectedSpace TopologyByExample.SplitIntervalPseudoArc.Space :=
    inferInstance
-- split-interval-pseudo-arc: locally-connected = false
public theorem cert3e42912875a8f7e1 : ¬(LocallyConnectedSpace TopologyByExample.SplitIntervalPseudoArc.Space) :=
    TopologyByExample.SplitIntervalPseudoArc.not_locallyConnectedSpace
-- split-interval-pseudo-arc: metrizable = false
public theorem cert85d8aa3b9851b94c : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SplitIntervalPseudoArc.Space) :=
    TopologyByExample.SplitIntervalPseudoArc.not_metrizableSpace
-- split-interval-pseudo-arc: perfectly-normal = true
public theorem certf834eb94118044c9 : PerfectlyNormalSpace TopologyByExample.SplitIntervalPseudoArc.Space :=
    inferInstance
-- split-interval-pseudo-arc: totally-path-disconnected = true
public theorem certbf69983b66331bdd : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SplitIntervalPseudoArc.Space :=
    inferInstance
-- Condition nonempty of split-interval-pseudo-arc
public theorem cert50dec30e19519e79 : Nonempty TopologyByExample.SplitIntervalPseudoArc.Space :=
    inferInstance
-- Condition nontrivial of split-interval-pseudo-arc
public theorem certa311fe0785c455a7 : Nontrivial TopologyByExample.SplitIntervalPseudoArc.Space :=
    inferInstance
-- suslin-double-arrow
noncomputable example (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : TopologicalSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) := inferInstance
-- suslin-double-arrow: cardinality-c = true
public theorem cert17d4f869e9bea132 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Cardinal.mk (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.suslinDoubleArrow_cardinalityContinuum required_pos_binary_2d_souslin_2d_tree
-- suslin-double-arrow: compact = true
public theorem certe6d3f27e6e4afc4d (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : CompactSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.compactSpace
-- suslin-double-arrow: connected = false
public theorem cert7dc89675a56b2114 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(PreconnectedSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.not_preconnectedSpace
-- suslin-double-arrow: countable-chain-condition = true
public theorem cert85c854ced2446dd4 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∀ S : Set (Set (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SuslinDoubleArrow.Conditional.countableChainCondition
-- suslin-double-arrow: first-countable = true
public theorem certf58544c39ecebe84 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : FirstCountableTopology (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.firstCountableTopology
-- suslin-double-arrow: linearly-orderable = true
public theorem cert9cd868f8b89699a8 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ∃ o : LinearOrder (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree), @OrderTopology (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) _ o.toPreorder :=
    TopologyByExample.SuslinDoubleArrow.Conditional.exists_linearOrder_orderTopology
-- suslin-double-arrow: perfectly-normal = true
public theorem cert2cd110d2773a669d (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : PerfectlyNormalSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.perfectlyNormalSpace
-- suslin-double-arrow: scattered = false
public theorem cert502667266cb59793 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.not_scatteredSpace
-- suslin-double-arrow: separable = false
public theorem certdb2cc6a652a98827 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree)) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.not_separableSpace
-- suslin-double-arrow: t2 = true
public theorem cert08ae28543acba48b (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : T2Space (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.t2Space
-- suslin-double-arrow: zero-dimensional = true
public theorem cert81f97f134e618c78 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : ZeroDimensionalSpace (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.zeroDimensionalSpace
-- Condition nonempty of suslin-double-arrow
public theorem cert269b5c84728d1f60 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nonempty (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.nonempty
-- Condition nontrivial of suslin-double-arrow
public theorem certa6c4d6631231ef07 (required_pos_binary_2d_souslin_2d_tree : TopologyByExample.SuslinLine.ExistsBinarySouslinTree) : Nontrivial (TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree) :=
    TopologyByExample.SuslinDoubleArrow.Conditional.nontrivial
-- theta-cylinder-cross-rp2-stick
noncomputable example : TopologicalSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick := inferInstance
-- theta-cylinder-cross-rp2-stick: abelian-fundamental-group = false
public theorem certbc0d1578c33c8d07 : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.nonabelian
-- theta-cylinder-cross-rp2-stick: aspherical = false
public theorem certea728a8ab0b04458 : ¬(TopologyByExample.AsphericalSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.asph
-- theta-cylinder-cross-rp2-stick: compact = true
public theorem certf7e9569ac4f69aa4 : CompactSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.compact
-- theta-cylinder-cross-rp2-stick: connected = true
public theorem certbf366c403ff68ea2 : PreconnectedSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.connected
-- theta-cylinder-cross-rp2-stick: cw-complex = true
public theorem cert8e8ae6e11e83f54e : TopologyByExample.CWComplexSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.cw
-- theta-cylinder-cross-rp2-stick: euler-characteristic-zero = false
public theorem certa67928559606c68d : ¬(TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.euler
-- theta-cylinder-cross-rp2-stick: finite-fundamental-group = false
public theorem cert3ff27c8b323d711f : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.infiniteGroup
-- theta-cylinder-cross-rp2-stick: finitely-many-orbits = true
public theorem cert63fee05295d91b9c : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.orbits
-- theta-cylinder-cross-rp2-stick: fixed-point-property = false
public theorem certe5733596420861d5 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.noFpp
-- theta-cylinder-cross-rp2-stick: homeomorphism-fixed-point-property = true
public theorem cert97e519604fdcebea : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.hfpp
-- theta-cylinder-cross-rp2-stick: homogeneous = false
public theorem cert46995429f87e59c4 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.nonhomogeneous
-- theta-cylinder-cross-rp2-stick: torsion-free-fundamental-group = false
public theorem certb83076484e38798a : ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.torsion
-- theta-cylinder-cross-rp2-stick: torsion-free-homology = false
public theorem cert109cce9c66aa4843 : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.homology
-- theta-cylinder-cross-rp2-stick: trivial-first-homology = false
public theorem cert9fe6910b01fb3529 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick) :=
    TopologyByExample.GraphManifoldSticks.RealProjectivePlane.first
-- Condition nonempty of theta-cylinder-cross-rp2-stick
public theorem cert66e2595bb4f73f83 : Nonempty TopologyByExample.GraphManifoldSticks.RealProjectivePlane.Stick :=
    inferInstance
-- thomas-plank
noncomputable example : TopologicalSpace TopologyByExample.ThomasPlank := inferInstance
-- thomas-plank: alpha-1 = true
public theorem certab4664cc497b525d : TopologyByExample.Alpha.Space .one TopologyByExample.ThomasPlank :=
    TopologyByExample.Alpha.thomas
-- thomas-plank: cardinality-c = true
public theorem certf9d480bd36f84dac : Cardinal.mk TopologyByExample.ThomasPlank = Cardinal.continuum :=
    TopologyByExample.CoordinateCardinalities.thomasPlank
-- thomas-plank: closed-discrete-continuum = true
public theorem cert2b01bda7a6b2f689 : ∃ s : Set TopologyByExample.ThomasPlank, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.ThomasPlank.exists_closed_discrete_continuum_le
-- thomas-plank: countable-chain-condition = false
public theorem cert805218a7a9f27f96 : ¬(∀ S : Set (Set TopologyByExample.ThomasPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.ThomasPlank.not_countableChainCondition
-- thomas-plank: countably-paracompact = false
public theorem cert321a61cb70e2417a : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.ThomasPlank.not_countablyParacompactSpace
-- thomas-plank: cozero-complemented = false
public theorem cert53b4dc567e433d45 : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.CozeroMore.thomas
-- thomas-plank: embeds-in-w-group = true
public theorem certd255895ee82daad0 : TopologyByExample.EmbedsInWGroup TopologyByExample.ThomasPlank :=
    TopologyByExample.PointGames.thomas
-- thomas-plank: first-countable = false
public theorem certd8c50ab91b5825c5 : ¬(FirstCountableTopology TopologyByExample.ThomasPlank) :=
    TopologyByExample.ThomasPlank.not_firstCountableTopology
-- thomas-plank: frechet-urysohn = true
public theorem cert93929907fc6f08b2 : FrechetUrysohnSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.ThomasPlank.frechetUrysohnSpace
-- thomas-plank: locally-orderable = false
public theorem cert5c8720160a89f47d : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.LocalMore.thomas
-- thomas-plank: metacompact = true
public theorem certb90adcbc2f0dbf14 : TopologyByExample.MetacompactSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.ThomasPlank.metacompactSpace
-- thomas-plank: normal = false
public theorem certce621b7f2614b085 : ¬(NormalSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.ThomasPlank.not_normalSpace
-- thomas-plank: pseudocompact = false
public theorem cert00df409b9354ace1 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.ThomasPlank.not_pseudocompactSpace
-- thomas-plank: pseudonormal = false
public theorem certd2664b8df0fcf609 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.ThomasPlank.not_pseudonormal
-- thomas-plank: realcompact = false
public theorem cert61ebe489260527f2 : ¬(TopologyByExample.RealcompactSpace TopologyByExample.ThomasPlank) :=
    TopologyByExample.CoverMore.thomas
-- thomas-plank: scattered = true
public theorem cert3f9302e4c7c4d0d4 : TopologyByExample.ScatteredSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.ThomasPlank.scatteredSpace
-- thomas-plank: totally-separated = true
public theorem cert6f3fa260b554fa81 : TotallySeparatedSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.ThomasPlank.totallySeparatedSpace
-- thomas-plank: weakly-lindelof = true
public theorem certbc7a5aa0cfb60a8d : TopologyByExample.WeaklyLindelofSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.WeaklyLindelofSpace.deleted_plank OnePoint.infty
-- thomas-plank: weakly-locally-compact = true
public theorem certa19f0d5213ba34c3 : WeaklyLocallyCompactSpace TopologyByExample.ThomasPlank :=
    TopologyByExample.ThomasPlank.weaklyLocallyCompactSpace
-- Condition nonempty of thomas-plank
public theorem cert5009d64104da679b : Nonempty TopologyByExample.ThomasPlank :=
    inferInstance
-- three-rigid-dendrites
noncomputable example : TopologicalSpace (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) := inferInstance
-- three-rigid-dendrites: abelian-homeomorphism-group = false
public theorem certd7f15bca497aafba : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) :=
    TopologyByExample.HomeoGroups.threeRigidDendrites_not_abelian
-- three-rigid-dendrites: finite-homeomorphism-group = true
public theorem certba8e38a6c4c63f77 : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite)) :=
    TopologyByExample.HomeoGroups.threeRigidDendrites_finiteHomeo
-- three-rigid-dendrites: homeomorphism-fixed-point-property = false
public theorem cert170c9efbfa085d68 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.RigidDendrite ⊕ (TopologyByExample.RigidDendrite ⊕ TopologyByExample.RigidDendrite))) :=
    TopologyByExample.HomeoGroups.threeRigidDendrites_not_hfpp
-- todorcevic-strong-s-cone
noncomputable example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.TodorcevicStrongSCone.Space := inferInstance
-- todorcevic-strong-s-cone: cardinality-at-most-c = true
public theorem cert435e04f49efae769 (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Cardinal.mk TopologyByExample.TodorcevicStrongSCone.Space ≤ Cardinal.continuum :=
    TopologyByExample.TodorcevicStrongSCone.cardinalityAtMostContinuum
-- todorcevic-strong-s-cone: compact = true
public theorem certe236627e42c4255e (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : CompactSpace TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.compactSpace
-- todorcevic-strong-s-cone: completely-normal = false
public theorem cert7960d885299625af (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(CompletelyNormalSpace TopologyByExample.TodorcevicStrongSCone.Space) :=
    TopologyByExample.TodorcevicStrongSCone.not_completelyNormalSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-cone: connected = true
public theorem certf6742366ee486419 (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : PreconnectedSpace TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.preconnectedSpace
-- todorcevic-strong-s-cone: first-countable = false
public theorem cert654d1c3a64ec0a99 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(FirstCountableTopology TopologyByExample.TodorcevicStrongSCone.Space) :=
    TopologyByExample.TodorcevicStrongSCone.not_firstCountableTopology required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-cone: frechet-urysohn = true
public theorem certb0643957006b750c (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.frechetUrysohnSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-cone: has-countable-dispersion-set = false
public theorem cert813307ef5b0aa352 (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.TodorcevicStrongSCone.Space) :=
    TopologyByExample.MediumCluster3MainClosures.todorcevicStrongSCone_not_hasCountableDispersionSet
-- todorcevic-strong-s-cone: hereditarily-separable = true
public theorem cert94cc558379536619 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.HereditarilySeparableSpace TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.hereditarilySeparableSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-cone: locally-connected = false
public theorem cert864ec7e22f3d82b5 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : ¬(LocallyConnectedSpace TopologyByExample.TodorcevicStrongSCone.Space) :=
    TopologyByExample.MediumCluster3MainClosures.todorcevicStrongSCone_not_locallyConnectedSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-cone: path-connected = true
public theorem certe9c8366e266786b8 (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.PathPreconnectedSpace TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.MediumCluster3MainClosures.todorcevicStrongSCone_pathPreconnectedSpace
-- todorcevic-strong-s-cone: separable = true
public theorem cert93205be030a33936 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace.SeparableSpace TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.separableSpace required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-cone: t2 = true
public theorem cert7cc1db4f09071799 (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : T2Space TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.t2Space required_pos_bounding_2d_number_2d_aleph_2d_one
-- todorcevic-strong-s-cone: weight-at-most-c = true
public theorem certbd6add5d4ba1a7af (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.weightAtMostContinuum required_pos_bounding_2d_number_2d_aleph_2d_one
-- Condition nonempty of todorcevic-strong-s-cone
public theorem cert27012cffdfdd5a5f (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Nonempty TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.nonempty
-- Condition nontrivial of todorcevic-strong-s-cone
public theorem cert60e5d3bbaf66613e (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Nontrivial TopologyByExample.TodorcevicStrongSCone.Space :=
    TopologyByExample.TodorcevicStrongSCone.nontrivial
-- torus-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.Wild.PTorus := inferInstance
-- torus-paired-cylinders: aspherical = true
public theorem cert36f48307e537c208 : TopologyByExample.AsphericalSpace TopologyByExample.Wild.PTorus :=
    TopologyByExample.Wild.PTorus.asph
-- torus-paired-cylinders: compact = true
public theorem cert69a0cb66ec04130b : CompactSpace TopologyByExample.Wild.PTorus :=
    TopologyByExample.Wild.PTorus.compact
-- torus-paired-cylinders: connected = true
public theorem certfb51675ce7d395d0 : PreconnectedSpace TopologyByExample.Wild.PTorus :=
    TopologyByExample.Wild.PTorus.connected
-- torus-paired-cylinders: cw-complex = true
public theorem cert659fba175f0881df : TopologyByExample.CWComplexSpace TopologyByExample.Wild.PTorus :=
    TopologyByExample.Wild.PTorus.cw
-- torus-paired-cylinders: euler-characteristic-zero = true
public theorem cert70646dd9608b2768 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.PTorus :=
    TopologyByExample.Wild.PTorus.euler
-- torus-paired-cylinders: finite-fundamental-group = false
public theorem cert323a45ac0565b277 : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.PTorus) :=
    TopologyByExample.Wild.PTorus.finite
-- torus-paired-cylinders: finitely-many-orbits = false
public theorem cert4bc22bfb9c9fb6af : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.PTorus) :=
    TopologyByExample.Wild.PTorus.orbits
-- torus-paired-cylinders: h-space = true
public theorem certee3cda92819031ba : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.PTorus :=
    TopologyByExample.Wild.PTorus.hspace
-- torus-paired-cylinders: homeomorphism-fixed-point-property = false
public theorem cert355f533e28b8810c : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.PTorus) :=
    TopologyByExample.Wild.PTorus.hfpp
-- torus-paired-cylinders: torsion-free-fundamental-group = true
public theorem certeb891c5ddfe9b70b : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.PTorus :=
    TopologyByExample.Wild.PTorus.torsion
-- torus-paired-cylinders: torsion-free-homology = true
public theorem certc0fcd00a558d0d83 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.PTorus :=
    TopologyByExample.Wild.PTorus.hom
-- Condition nonempty of torus-paired-cylinders
public theorem cert57c6f4a37ffad890 : Nonempty TopologyByExample.Wild.PTorus :=
    inferInstance
-- two-closed-rays-and-two-intervals
noncomputable example : TopologicalSpace (TopologyByExample.ClosedRealRaySums.Space ⊕ unitInterval) := inferInstance
-- two-closed-rays-and-two-intervals: countable-dense-homogeneous = false
public theorem cert3f9350a6b70f400e : ¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.ClosedRealRaySums.Space ⊕ unitInterval)) :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndTwoIntervals_not_countableDenseHomogeneous
-- two-closed-rays-and-two-intervals: homogeneous = false
public theorem certad98c0201dfce02e : ¬(TopologyByExample.HomogeneousSpace (TopologyByExample.ClosedRealRaySums.Space ⊕ unitInterval)) :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndTwoIntervals_not_homogeneous
-- two-closed-rays-and-two-intervals: linearly-orderable = true
public theorem cert0daf1f2b269cffc0 : ∃ o : LinearOrder (TopologyByExample.ClosedRealRaySums.Space ⊕ unitInterval), @OrderTopology (TopologyByExample.ClosedRealRaySums.Space ⊕ unitInterval) _ o.toPreorder :=
    TopologyByExample.PolishSpaces.twoClosedRaysAndTwoIntervals_linearlyOrderable
-- Result two-closed-rays-and-two-intervals/real-subset: Identification of the complementary real subset
noncomputable example := @TopologyByExample.ClosedRealRaySums.complementInteriorClosureHomeomorph
assert_standard_axioms TopologyByExample.ClosedRealRaySums.complementInteriorClosureHomeomorph
-- tychonoff-cube-two-to-c
noncomputable example : TopologicalSpace TopologyByExample.TychonoffCubeTwoToC.Space := inferInstance
-- tychonoff-cube-two-to-c: cardinality-at-most-2-to-c = false
public theorem cert1b23158454e2b454 : ¬(Cardinal.mk TopologyByExample.TychonoffCubeTwoToC.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.MediumCluster5MainClosures.TychonoffCubeTwoToCClosures.not_mk_le_two_pow_continuum
-- tychonoff-cube-two-to-c: connected = true
public theorem cert78e18c9a8eae52c5 : PreconnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
    TopologyByExample.TychonoffCubeTwoToC.preconnectedSpace
-- tychonoff-cube-two-to-c: contains-beta-nat = true
public theorem certf7dee27f7d993d89 : TopologyByExample.ContainsBetaNat TopologyByExample.TychonoffCubeTwoToC.Space :=
    TopologyByExample.TychonoffCubeTwoToC.containsBetaNat
-- tychonoff-cube-two-to-c: dyadic = true
public theorem certa1d80893cd37d6be : TopologyByExample.DyadicSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
    TopologyByExample.TychonoffCubeTwoToC.dyadicSpace
-- tychonoff-cube-two-to-c: has-countable-dispersion-set = false
public theorem cert06ff94bbd19f6685 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.TychonoffCubeTwoToC.Space) :=
    TopologyByExample.MediumCluster5MainClosures.TychonoffCubeTwoToCClosures.not_hasCountableDispersionSet
-- tychonoff-cube-two-to-c: locally-arc-connected = true
public theorem certa3900cf87678c134 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TychonoffCubeTwoToC.Space :=
    TopologyByExample.MediumCluster5MainClosures.TychonoffCubeTwoToCClosures.locallyArcConnectedSpace
-- tychonoff-cube-two-to-c: weight-at-most-c = false
public theorem cert0c074a8654ab6920 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TychonoffCubeTwoToC.Space) :=
    TopologyByExample.TychonoffCubeTwoToC.not_weightAtMostContinuum
-- tychonoff-cube-two-to-c: density-at-most-c = true
public theorem cert509d7ef27009cd50 : TopologyByExample.Cardinals.density TopologyByExample.TychonoffCubeTwoToC.Space ≤ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.tychonoffCubePower_density.le.trans (TopologyByExample.Cardinals.Standard.logPower_le_continuum)
-- tychonoff-cube-two-to-c: separable = false
public theorem certbb8fc3fdbeb7d7d4 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
    mt TopologyByExample.Cardinals.density_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_logPower) TopologyByExample.Cardinals.Standard.tychonoffCubePower_density.ge))
-- tychonoff-cube-two-to-c: countable-pi-character = false
public theorem cert7b0dc6cd4be002c6 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.TychonoffCubeTwoToC.Space) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.tychonoffCubePower_piCharacter))
-- tychonoff-cube-two-to-c: gdelta-points = false
public theorem cert2c4ad0f85b670a94 : ¬(∀ x : TopologyByExample.TychonoffCubeTwoToC.Space, IsGδ ({x} : Set TopologyByExample.TychonoffCubeTwoToC.Space)) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.tychonoffCubePower_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- tychonoff-cube-two-to-c: countable-spread = false
public theorem cert943979907f3a7d42 : ¬(TopologyByExample.CountableSpread TopologyByExample.TychonoffCubeTwoToC.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.tychonoffCubePower_spread))
-- tychonoff-cube-two-to-c: countable-tightness = false
public theorem certf9e3d91c7abfb012 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.TychonoffCubeTwoToC.Space) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.tychonoffCubePower_tightness))
-- Condition nonempty of tychonoff-cube-two-to-c
public theorem cert3dd386eb61dd2839 : Nonempty TopologyByExample.TychonoffCubeTwoToC.Space :=
    TopologyByExample.TychonoffCubeTwoToC.nonempty
-- Condition nontrivial of tychonoff-cube-two-to-c
public theorem certa59ee824dbd947aa : Nontrivial TopologyByExample.TychonoffCubeTwoToC.Space :=
    TopologyByExample.TychonoffCubeTwoToC.nontrivial
-- uniform-corkscrew-cone
noncomputable example : TopologicalSpace TopologyByExample.UniformConeCorkscrew.Space := inferInstance
-- uniform-corkscrew-cone: arc-connected = true
public theorem cert0d46e55594af32d4 : TopologyByExample.ArcConnectedSpace TopologyByExample.UniformConeCorkscrew.Space :=
    TopologyByExample.UniformConeCorkscrew.arcConnectedSpace
-- uniform-corkscrew-cone: cardinality-c = true
public theorem cert3693a0a4cf15dd1b : Cardinal.mk TopologyByExample.UniformConeCorkscrew.Space = Cardinal.continuum :=
    TopologyByExample.UniformConeCorkscrew.cardinality
-- uniform-corkscrew-cone: countable-chain-condition = false
public theorem cert8e0973ca3d57e08a : ¬(∀ S : Set (Set TopologyByExample.UniformConeCorkscrew.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.UniformConeCorkscrew.not_countableChainCondition
-- uniform-corkscrew-cone: countable-tightness = false
public theorem cert6fd4e67f63f83af2 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.TailCleanupMainClosures.uniformConeCorkscrew_not_countablyTightSpace
-- uniform-corkscrew-cone: countably-metacompact = true
public theorem cert8c0b39eea14f33d7 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.UniformConeCorkscrew.Space :=
    TopologyByExample.UniformConeCorkscrew.countablyMetacompactSpace
-- uniform-corkscrew-cone: countably-paracompact = false
public theorem cert73e23b31f4558e6e : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.UniformConeCorkscrew.not_countablyParacompactSpace
-- uniform-corkscrew-cone: first-countable = false
public theorem certa30607851a6a3ab5 : ¬(FirstCountableTopology TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.UniformConeCorkscrew.not_firstCountableTopology
-- uniform-corkscrew-cone: functionally-hausdorff = false
public theorem cert8a1496ca601a53ce : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.UniformConeCorkscrew.not_functionallyHausdorffSpace
-- uniform-corkscrew-cone: has-countable-dispersion-set = false
public theorem certfe7930a537eb478d : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.TailCleanupMainClosures.uniformConeCorkscrew_not_hasCountableDispersionSet
-- uniform-corkscrew-cone: locally-connected = false
public theorem cert3920d601ddfe12d2 : ¬(LocallyConnectedSpace TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.UniformConeCorkscrew.not_locallyConnectedSpace
-- uniform-corkscrew-cone: metacompact = false
public theorem certe3737902dc6b8143 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.UniformConeCorkscrew.not_metacompactSpace
-- uniform-corkscrew-cone: pseudocompact = true
public theorem certb9b19a277a395a2d : TopologyByExample.PseudocompactSpace TopologyByExample.UniformConeCorkscrew.Space :=
    TopologyByExample.UniformConeCorkscrew.pseudocompactSpace
-- uniform-corkscrew-cone: regular = true
public theorem certcea5b28fcfa0ad97 : RegularSpace TopologyByExample.UniformConeCorkscrew.Space :=
    inferInstance
-- uniform-corkscrew-cone: second-category = true
public theorem certb8c837c80be19067 : ¬ IsMeagre (Set.univ : Set TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.UniformConeCorkscrew.not_isMeagre_univ
-- uniform-corkscrew-cone: strongly-connected = false
public theorem cert59891a8cc96fedd9 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.UniformConeCorkscrew.Space) :=
    TopologyByExample.UniformConeCorkscrew.not_stronglyConnectedSpace
-- uniform-corkscrew-cone: t2 = true
public theorem cert577b49a7ee7cec80 : T2Space TopologyByExample.UniformConeCorkscrew.Space :=
    inferInstance
-- Condition nonempty of uniform-corkscrew-cone
public theorem cert6e4bed161bb06d3e : Nonempty TopologyByExample.UniformConeCorkscrew.Space :=
    inferInstance
-- Condition nontrivial of uniform-corkscrew-cone
public theorem cert02d719a30898ad64 : Nontrivial TopologyByExample.UniformConeCorkscrew.Space :=
    inferInstance
-- uniform-ultrafilter-doubled-cantor
noncomputable example : TopologicalSpace TopologyByExample.UniformUltrafilterDoubledCantor := inferInstance
-- uniform-ultrafilter-doubled-cantor: baire = false
public theorem certb3209198be4f9261 : ¬(BaireSpace TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_baireSpace
-- uniform-ultrafilter-doubled-cantor: biconnected = true
public theorem cert7599d107163e4be6 : TopologyByExample.BiconnectedSpace TopologyByExample.UniformUltrafilterDoubledCantor :=
    TopologyByExample.UniformUltrafilterDoubledCantor.biconnectedSpace
-- uniform-ultrafilter-doubled-cantor: first-countable = false
public theorem cert084a946592ae4639 : ¬(FirstCountableTopology TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_firstCountableTopology
-- uniform-ultrafilter-doubled-cantor: has-countable-dispersion-set = false
public theorem cert30d0faa633162254 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_hasCountableDispersionSet
-- uniform-ultrafilter-doubled-cantor: has-dispersion-point = false
public theorem certd96da3bf9a259d45 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_hasDispersionPoint
-- uniform-ultrafilter-doubled-cantor: homogeneous = false
public theorem certe1b75e5a9a932b4a : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_homogeneousSpace
-- uniform-ultrafilter-doubled-cantor: lindelof = false
public theorem cert29cea6329b3d3649 : ¬(LindelofSpace TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_lindelofSpace
-- uniform-ultrafilter-doubled-cantor: locally-connected = false
public theorem certa279651b6afd61c5 : ¬(LocallyConnectedSpace TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_locallyConnectedSpace
-- uniform-ultrafilter-doubled-cantor: paracompact = false
public theorem certf0049c7aa00927b3 : ¬(ParacompactSpace TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_paracompactSpace
-- uniform-ultrafilter-doubled-cantor: separable = false
public theorem cert2187389cc85e7721 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_separableSpace
-- uniform-ultrafilter-doubled-cantor: sigma-compact = false
public theorem cert1006c2eeca9d4714 : ¬(SigmaCompactSpace TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_sigmaCompactSpace
-- uniform-ultrafilter-doubled-cantor: t1 = true
public theorem cert78e4460d1b5266f2 : T1Space TopologyByExample.UniformUltrafilterDoubledCantor :=
    TopologyByExample.UniformUltrafilterDoubledCantor.t1Space
-- uniform-ultrafilter-doubled-cantor: t2 = false
public theorem cert7ebef32701837dc1 : ¬(T2Space TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.UniformUltrafilterDoubledCantor.not_t2Space
-- uniform-ultrafilter-doubled-cantor: countable-extent = false
public theorem certd804d8d4450a9918 : ¬(∀ s : Set TopologyByExample.UniformUltrafilterDoubledCantor, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.uniformDouble_extent))
-- uniform-ultrafilter-doubled-cantor: countable-tightness = false
public theorem certdd2455707f1ce6ab : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UniformUltrafilterDoubledCantor) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.uniformDouble_tightness))
-- uniform-ultrafilter-doubled-cantor: countable-chain-condition = true
public theorem certa754489146707bfb : ∀ S : Set (Set TopologyByExample.UniformUltrafilterDoubledCantor), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.uniformDouble_cellularity (TopologyByExample.Cardinals.aleph0_le_cellularity _))
-- uniform-ultrafilter-doubled-cantor: gdelta-points = true
public theorem cert08426549b5eda7d0 : ∀ x : TopologyByExample.UniformUltrafilterDoubledCantor, IsGδ ({x} : Set TopologyByExample.UniformUltrafilterDoubledCantor) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.uniformDouble_pseudocharacter (TopologyByExample.Cardinals.aleph0_le_pseudocharacter _))
-- uniform-ultrafilter-doubled-cantor: cardinality-c = true
public theorem certbe1807739f5b89b9 : Cardinal.mk TopologyByExample.UniformUltrafilterDoubledCantor = Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.uniformDouble_size
-- uniform-ultrafilter-doubled-cantor: countable-pi-character = false
public theorem certd4980d45f8ec0df6 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.UniformUltrafilterDoubledCantor) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_trans Cardinal.aleph0_lt_aleph_one (lt_of_lt_of_le (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num)) TopologyByExample.Cardinals.Standard.aleph_two_le_uniformCharacter)) TopologyByExample.Cardinals.Standard.uniformDouble_piCharacter))
-- Condition nonempty of uniform-ultrafilter-doubled-cantor
public theorem cert6802431dc5b97dd7 : Nonempty TopologyByExample.UniformUltrafilterDoubledCantor :=
    inferInstance
-- Condition nontrivial of uniform-ultrafilter-doubled-cantor
public theorem certcde83d0f48aa8296 : Nontrivial TopologyByExample.UniformUltrafilterDoubledCantor :=
    TopologyByExample.UniformUltrafilterDoubledCantor.nontrivial
-- uniform-ultrafilter-omega1
noncomputable example : TopologicalSpace TopologyByExample.UniformUltrafilterOmegaOne := inferInstance
-- uniform-ultrafilter-omega1: baire = false
public theorem cert8990bc1d000c85a0 : ¬(BaireSpace TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_baireSpace
-- uniform-ultrafilter-omega1: biconnected = true
public theorem cert6d810a7f24573bd3 : TopologyByExample.BiconnectedSpace TopologyByExample.UniformUltrafilterOmegaOne :=
    TopologyByExample.UniformUltrafilterOmegaOne.biconnectedSpace
-- uniform-ultrafilter-omega1: first-countable = false
public theorem cert3d315f6bf8805fc2 : ¬(FirstCountableTopology TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_firstCountableTopology
-- uniform-ultrafilter-omega1: has-countable-dispersion-set = false
public theorem certd8259b50b9582e2f : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_hasCountableDispersionSet
-- uniform-ultrafilter-omega1: has-dispersion-point = false
public theorem cert9d3b468e5691c6ce : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_hasDispersionPoint
-- uniform-ultrafilter-omega1: homogeneous = true
public theorem certde03c88b1c38f64c : TopologyByExample.HomogeneousSpace TopologyByExample.UniformUltrafilterOmegaOne :=
    TopologyByExample.UniformUltrafilterOmegaOne.homogeneousSpace
-- uniform-ultrafilter-omega1: lindelof = false
public theorem certae1945020db6c03b : ¬(LindelofSpace TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_lindelofSpace
-- uniform-ultrafilter-omega1: locally-connected = true
public theorem cert87174f89519582c1 : LocallyConnectedSpace TopologyByExample.UniformUltrafilterOmegaOne :=
    TopologyByExample.UniformUltrafilterOmegaOne.locallyConnectedSpace
-- uniform-ultrafilter-omega1: paracompact = false
public theorem certec5ea29cb56e6b1e : ¬(ParacompactSpace TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_paracompactSpace
-- uniform-ultrafilter-omega1: separable = false
public theorem cert1c15b22253a5b0ba : ¬(TopologicalSpace.SeparableSpace TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_separableSpace
-- uniform-ultrafilter-omega1: sigma-compact = false
public theorem certbe8cce08b9b67683 : ¬(SigmaCompactSpace TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_sigmaCompactSpace
-- uniform-ultrafilter-omega1: t1 = true
public theorem certfa73d878ddfe6ed6 : T1Space TopologyByExample.UniformUltrafilterOmegaOne :=
    TopologyByExample.UniformUltrafilterOmegaOne.t1Space
-- uniform-ultrafilter-omega1: t2 = false
public theorem cert81b0e7b925749be3 : ¬(T2Space TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.UniformUltrafilterOmegaOne.not_t2Space
-- uniform-ultrafilter-omega1: countable-extent = false
public theorem cert965006a39970fb07 : ¬(∀ s : Set TopologyByExample.UniformUltrafilterOmegaOne, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.uniform_extent))
-- uniform-ultrafilter-omega1: countable-tightness = false
public theorem cert91d489fc1c12966e : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.uniform_tightness))
-- uniform-ultrafilter-omega1: gdelta-points = true
public theorem certe4031443b8bdf51b : ∀ x : TopologyByExample.UniformUltrafilterOmegaOne, IsGδ ({x} : Set TopologyByExample.UniformUltrafilterOmegaOne) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.uniform_pseudocharacter)
-- uniform-ultrafilter-omega1: cardinality-aleph-one = true
public theorem certd1a269e23b28c1a8 : Cardinal.mk TopologyByExample.UniformUltrafilterOmegaOne = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.uniform_size
-- uniform-ultrafilter-omega1: countable-pi-character = false
public theorem cert8b6695abc9135bff : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.UniformUltrafilterOmegaOne) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_trans Cardinal.aleph0_lt_aleph_one (lt_of_lt_of_le (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num)) TopologyByExample.Cardinals.Standard.aleph_two_le_uniformCharacter)) TopologyByExample.Cardinals.Standard.uniform_piCharacter))
-- Condition nonempty of uniform-ultrafilter-omega1
public theorem cert3760db7c9705e8c3 : Nonempty TopologyByExample.UniformUltrafilterOmegaOne :=
    (TopologyByExample.UniformUltrafilterOmegaOne.connectedSpace).toNonempty
-- Condition nontrivial of uniform-ultrafilter-omega1
public theorem certbf5e20af32d66c42 : Nontrivial TopologyByExample.UniformUltrafilterOmegaOne :=
    TopologyByExample.UniformUltrafilterOmegaOne.nontrivial
-- weak-p-point-deletion
noncomputable example : TopologicalSpace TopologyByExample.WeakPPointDeletion := inferInstance
-- weak-p-point-deletion: cardinality-at-most-2-to-c = true
public theorem certf97d5467edd74332 : Cardinal.mk TopologyByExample.WeakPPointDeletion ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.WeakPPointDeletion.cardinality_le
-- weak-p-point-deletion: cardinality-c = false
public theorem cert2bd1320a7f5aba05 : ¬(Cardinal.mk TopologyByExample.WeakPPointDeletion = Cardinal.continuum) :=
    TopologyByExample.WeakPPointDeletion.not_cardinalityContinuum
-- weak-p-point-deletion: cardinality-less-than-c = false
public theorem cert59f77483e1fada28 : ¬(Cardinal.mk TopologyByExample.WeakPPointDeletion < Cardinal.continuum) :=
    TopologyByExample.WeakPPointDeletion.not_cardinalityLessThanContinuum
-- weak-p-point-deletion: compact = false
public theorem cert9a7c8eee7c554a8b : ¬(CompactSpace TopologyByExample.WeakPPointDeletion) :=
    TopologyByExample.WeakPPointDeletion.not_compactSpace
-- weak-p-point-deletion: completely-normal = false
public theorem cert6dc5c9fee4acb3fe : ¬(CompletelyNormalSpace TopologyByExample.WeakPPointDeletion) :=
    TopologyByExample.WeakPPointDeletion.not_completelyNormalSpace
-- weak-p-point-deletion: countable-chain-condition = false
public theorem cert283a83f0547ef05c : ¬(∀ S : Set (Set TopologyByExample.WeakPPointDeletion), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.WeakPPointDeletion.not_countableChainCondition
-- weak-p-point-deletion: countable-tightness = false
public theorem cert64752462b95da14f : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.WeakPPointDeletion) :=
    TopologyByExample.TailCleanup2MainClosures.weakPPointDeletion_not_countablyTightSpace
-- weak-p-point-deletion: extremally-disconnected = false
public theorem certd8b9109529c3b13e : ¬(ExtremallyDisconnected TopologyByExample.WeakPPointDeletion) :=
    TopologyByExample.WeakPPointDeletion.not_extremallyDisconnected
-- weak-p-point-deletion: omega-bounded = true
public theorem certf4ef579c3ca1fd18 : ∀ s : Set TopologyByExample.WeakPPointDeletion, s.Countable → IsCompact (closure s) :=
    TopologyByExample.WeakPPointDeletion.omegaBounded
-- weak-p-point-deletion: scattered = false
public theorem certac8abbea70ab7da2 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WeakPPointDeletion) :=
    TopologyByExample.WeakPPointDeletion.not_scatteredSpace
-- weak-p-point-deletion: sequentially-compact = false
public theorem cert522a674ea68dd9dc : ¬(SeqCompactSpace TopologyByExample.WeakPPointDeletion) :=
    TopologyByExample.WeakPPointDeletion.not_seqCompactSpace
-- weak-p-point-deletion: sequentially-discrete = true
public theorem cert23ea43f6d00dfb0a : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.WeakPPointDeletion :=
    inferInstance
-- weak-p-point-deletion: t2 = true
public theorem certe8a362e8ca9ae352 : T2Space TopologyByExample.WeakPPointDeletion :=
    inferInstance
-- weak-p-point-deletion: weakly-locally-compact = true
public theorem cert6a68e86a624b330b : WeaklyLocallyCompactSpace TopologyByExample.WeakPPointDeletion :=
    inferInstance
-- weak-p-point-deletion: zero-dimensional = true
public theorem cert4b2781c26fe75c54 : ZeroDimensionalSpace TopologyByExample.WeakPPointDeletion :=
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
public theorem certbe4071452050bfeb : Nonempty TopologyByExample.WeakPPointDeletion :=
    inferInstance
-- Condition nontrivial of weak-p-point-deletion
public theorem certba9b635768750729 : Nontrivial TopologyByExample.WeakPPointDeletion :=
    inferInstance
-- wilansky-coherence-space
noncomputable example : TopologicalSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace := inferInstance
-- wilansky-coherence-space: cardinality-at-most-2-to-c = true
public theorem certa48e4e4de0f94b98 : Cardinal.mk TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_cardinality_le
-- wilansky-coherence-space: cardinality-c = false
public theorem cert0fb3d1924537116a : ¬(Cardinal.mk TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace = Cardinal.continuum) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_cardinality_c
-- wilansky-coherence-space: cardinality-less-than-c = false
public theorem cert8e4ea1a501088183 : ¬(Cardinal.mk TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace < Cardinal.continuum) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_cardinality_lt_c
-- wilansky-coherence-space: coherent = true
public theorem cert8dafa85f522e1a7f : TopologyByExample.CoherentSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    TopologyByExample.CoreOnePointTransfers.coherentSpace_wilanskyCoherence
-- wilansky-coherence-space: countable-tightness = true
public theorem cert0c9290ee0ae6f8cc : TopologyByExample.CountablyTightSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_countablyTight
-- wilansky-coherence-space: countably-metacompact = true
public theorem certe88df3165450b43e : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_countablyMetacompact
-- wilansky-coherence-space: countably-paracompact = false
public theorem cert7ed47ec06253ab51 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_countablyParacompact
-- wilansky-coherence-space: extremally-disconnected = false
public theorem cert9a9221cb4d468c84 : ¬(ExtremallyDisconnected TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_extremallyDisconnected
-- wilansky-coherence-space: kc-space = false
public theorem cert6118634eab271190 : ¬(TopologyByExample.KCSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_kcSpace
-- wilansky-coherence-space: locally-relatively-compact = false
public theorem certb0f78c1c1480f172 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_locallyRelativelyCompact
-- wilansky-coherence-space: metacompact = false
public theorem cert9774169d75b81330 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_metacompact
-- wilansky-coherence-space: pseudocompact = true
public theorem cert18eedafc45f0b09b : TopologyByExample.PseudocompactSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_pseudocompact
-- wilansky-coherence-space: scattered = true
public theorem certa56d553c2e07af81 : TopologyByExample.ScatteredSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_scattered
-- wilansky-coherence-space: semiregular = false
public theorem cert99163b6b4b705444 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_semiregular
-- wilansky-coherence-space: separable = true
public theorem certf2dcd75e6b949a8a : TopologicalSpace.SeparableSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_separable
-- wilansky-coherence-space: sequentially-discrete = false
public theorem certdd57519fb886b3df : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace) :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_not_sequentiallyDiscrete
-- wilansky-coherence-space: unique-sequential-limits = true
public theorem cert2dc16c1ab7d20ecd : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_uniqueSequentialLimits
-- wilansky-coherence-space: weakly-locally-compact = true
public theorem cert1b13f64398ec07c7 : WeaklyLocallyCompactSpace TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    TopologyByExample.NewHelperBaseMainClosures.wilanskyCoherence_weaklyLocallyCompact
-- Condition nonempty of wilansky-coherence-space
public theorem cert624e35970861d6ff : Nonempty TopologyByExample.CoreOnePointTransfers.WilanskyCoherenceSpace :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces07
