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
public import TopologyByExample.Cardinals.StandardDominatingReal
public import TopologyByExample.Cardinals.StandardExamples
public import TopologyByExample.Cardinals.StandardFanProducts
public import TopologyByExample.Cardinals.StandardLong
public import TopologyByExample.Cardinals.StandardNovakDouble
public import TopologyByExample.Cardinals.StandardPlank
public import TopologyByExample.Cardinals.StandardQualitative
public import TopologyByExample.Cardinals.StandardSequentialFan
public import TopologyByExample.Cardinals.StandardStoneWilansky
public import TopologyByExample.Cardinals.StandardTightNovak
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CocountableRefinement
public import TopologyByExample.Operators.CorePowerTransfers
public import TopologyByExample.Operators.CoreProductTransfers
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
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AlternatingLine
public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.BabelCube
public import TopologyByExample.Spaces.BabelCubeCantor
public import TopologyByExample.Spaces.BabelCubeProperties
public import TopologyByExample.Spaces.BabelCubeSelfSimilar
public import TopologyByExample.Spaces.BabelCubeUniversal
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BranchingLine
public import TopologyByExample.Spaces.CWKlein
public import TopologyByExample.Spaces.CWKleinAttachments
public import TopologyByExample.Spaces.CWKleinCells
public import TopologyByExample.Spaces.CWKleinCover
public import TopologyByExample.Spaces.CWKleinProducts
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWSphereManifolds
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CWWildProfiles
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.ClubFan
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteLeftRayRat
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CollapsedErdosInfinityHomeomorphisms
public import TopologyByExample.Spaces.CompactComplement
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
public import TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
public import TopologyByExample.Spaces.CompleteErdosHomeomorphisms
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.ConvergentRows
public import TopologyByExample.Spaces.CorkscrewFunctions
public import TopologyByExample.Spaces.CountableDeletionApex
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
public import TopologyByExample.Spaces.DeletedCorkscrewBernsteinSpace
public import TopologyByExample.Spaces.DeletedDieudonnePlank
public import TopologyByExample.Spaces.DeletedRatNiemytzkiHomeomorphisms
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.DispersionCardinality
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DispersionTailOnePointNat
public import TopologyByExample.Spaces.DoubledBridgePoint
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.ErdosCardinality
public import TopologyByExample.Spaces.ErdosClopen
public import TopologyByExample.Spaces.ErdosHomogeneity
public import TopologyByExample.Spaces.ErdosInfinity
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.ErdosNormExtensionHomeomorphisms
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosProperties
public import TopologyByExample.Spaces.ErdosSigmaCompact
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.ErdosStars
public import TopologyByExample.Spaces.ExtensionCardinality
public import TopologyByExample.Spaces.FewMapsLimits
public import TopologyByExample.Spaces.FixedPointPseudocircle
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPower
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.GapGrid
public import TopologyByExample.Spaces.HewittBernsteinTPD
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedBernsteinNiemytzki
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IndiscreteSums
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.LowerOrdinal
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.MillerCorkscrewAttachments
public import TopologyByExample.Spaces.MillerNyikosBlowUpSpaces
public import TopologyByExample.Spaces.NonseparableRigidCW
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.NyikosPart03
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpcSequentialFan
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatTychonoffPlank
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.PolishInterlace
public import TopologyByExample.Spaces.PolishInterlaceExamples
public import TopologyByExample.Spaces.PolynomialShears
public import TopologyByExample.Spaces.Presentation.Cells
public import TopologyByExample.Spaces.Presentation.ConeHomology
public import TopologyByExample.Spaces.PsiSpaceFrechetGroup
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RadialCubes
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RigidRationalSequence
public import TopologyByExample.Spaces.SequentialFan
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.SwingleProfiles
public import TopologyByExample.Spaces.SymmetricFan
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Spaces.TightNovakSeparation
public import TopologyByExample.Spaces.TodorcevicStrongSResults
public import TopologyByExample.Spaces.UltrafilterRudinDowker
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.VanMillPolBaire.Basic
public import TopologyByExample.Spaces.WheelAdditionalProperties
public import TopologyByExample.Spaces.WheelWithoutHub
public import TopologyByExample.Spaces.WilanskyUltrafilterSpace
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
public import TopologyByExample.Theorems.BingSupport
public import TopologyByExample.Theorems.BlockPermutations
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BridgeClassical
public import TopologyByExample.Theorems.BridgeClassicalProfiles
public import TopologyByExample.Theorems.BridgeTreeHomeoFixed
public import TopologyByExample.Theorems.BridgeTreeLiphamProfiles
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWSums
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedDiscreteMetacompactExamples
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteHSpace
public import TopologyByExample.Theorems.CofinitePairs
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactComplementLocalArcs
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ComplementTopologyDispersion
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
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.DeletedAlmostDiscreteMetacompact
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
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.ErdosInfinityFixed
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.EuclideanEmbedding
public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FamilyMainClosures
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FixedFree
public import TopologyByExample.Theorems.FixedPlanes
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HewittSequential
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomogeneousMore
public import TopologyByExample.Theorems.HomogeneousMoreNegative
public import TopologyByExample.Theorems.HomologyPairs
public import TopologyByExample.Theorems.HomotopyMore
public import TopologyByExample.Theorems.HomotopyMoreCross
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KCSquareAttachments
public import TopologyByExample.Theorems.KCSquareBridge
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LiphamZfcHarvest
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalMoreCircle
public import TopologyByExample.Theorems.LocalMoreCompact
public import TopologyByExample.Theorems.LocalMoreMetric
public import TopologyByExample.Theorems.LocalMorePlanks
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LongOrderArcs
public import TopologyByExample.Theorems.LongPowerHomotopy
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MadPsiDevelopable
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster4MainClosures
public import TopologyByExample.Theorems.MediumCluster5MainClosures
public import TopologyByExample.Theorems.MediumCluster7MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.MengerErdos
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.NetworkValues
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpacesMainClosures
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.OrderMore
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.PairDensity
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PlankDiscreteEdges
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealCardinalities
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.ResidualContinuumCardinalities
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
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallCardinalities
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
public import TopologyByExample.Theorems.TailActions
public import TopologyByExample.Theorems.TailCleanup2MainClosures
public import TopologyByExample.Theorems.TailCleanupMainClosures
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.WeightBounds
public import TopologyByExample.Theorems.WeightExamples
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets
public meta import TopologyByExample.Crosswalk.AssertDecl

/-!
# Machine check of canonical spaces, families, and values (shard 06)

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

namespace TopologyByExample.Generated.ContentCheck.Spaces06

/-! ## Spaces, families, asserted values, results, and side conditions -/

-- cofinite-topology: Cofinite topologies
noncomputable example (X : Type u) : TopologicalSpace (CofiniteTopology X) := inferInstance
-- Implication in cofinite-topology: uncountable implies infinite
example (X : Type u) [h_uncountable : Uncountable X] : Infinite X :=
    inferInstance
-- Implication in cofinite-topology: continuum implies uncountable
example (X : Type u) (h_continuum : 𝔠 ≤ #X) : Uncountable X :=
    TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
-- Family value cofinite-topology/arc-connected: arc-connected = true when continuum
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.InjectivelyPathConnectedSpace (CofiniteTopology X) :=
    TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum
-- Family value cofinite-topology/compact: compact = true
example (X : Type u) :
    CompactSpace (CofiniteTopology X) :=
    inferInstance
-- Family value cofinite-topology/connected: connected = true when infinite
example (X : Type u) [h_infinite : Infinite X] :
    PreconnectedSpace (CofiniteTopology X) :=
    inferInstance
-- Family value cofinite-topology/contractible: contractible = true when continuum
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ContractibleSpace (CofiniteTopology X) :=
    TopologyByExample.HomotopyMore.cofinite h_continuum
-- Family value cofinite-topology/countable: countable = true when countable
example (X : Type u) [h_countable : Countable X] :
    Countable (CofiniteTopology X) :=
    TopologyByExample.CofiniteTopology.countable
-- Family value cofinite-topology/frechet-urysohn: frechet-urysohn = true
example (X : Type u) :
    FrechetUrysohnSpace (CofiniteTopology X) :=
    TopologyByExample.FamilyMainClosures.cofinite_frechetUrysohnSpace
-- Family value cofinite-topology/h-space: h-space = true when infinite
example (X : Type u) [h_infinite : Infinite X] :
    TopologyByExample.AdmitsHSpaceStructure (CofiniteTopology X) :=
    TopologyByExample.cofiniteTopology_admitsHSpace
-- Family value cofinite-topology/has-cofinite-topology: has-cofinite-topology = true
example (X : Type u) :
    TopologyByExample.HasCofiniteTopology (CofiniteTopology X) :=
    TopologyByExample.HasCofiniteTopology.canonical
-- Family value cofinite-topology/hyperconnected: hyperconnected = true when infinite
example (X : Type u) [h_infinite : Infinite X] :
    PreirreducibleSpace (CofiniteTopology X) :=
    TopologyByExample.CofiniteTopology.preirreducibleSpace
-- Family value cofinite-topology/locally-arc-connected: locally-arc-connected = true when continuum
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace (CofiniteTopology X) :=
    TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum
-- Family value cofinite-topology/locally-connected: locally-connected = true
example (X : Type u) :
    LocallyConnectedSpace (CofiniteTopology X) :=
    TopologyByExample.CofiniteTopology.locallyConnectedSpace
-- Family value cofinite-topology/no-isolated-point: has-isolated-point = false when infinite
example (X : Type u) [h_infinite : Infinite X] :
    ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology X)) :=
    TopologyByExample.CofiniteTopology.not_hasIsolatedPoint
-- Family value cofinite-topology/nonempty: nonempty = true when infinite
example (X : Type u) [h_infinite : Infinite X] :
    Nonempty (CofiniteTopology X) :=
    inferInstance
-- Family value cofinite-topology/nontrivial: nontrivial = true when infinite
example (X : Type u) [h_infinite : Infinite X] :
    Nontrivial (CofiniteTopology X) :=
    inferInstance
-- Family value cofinite-topology/not-biconnected: biconnected = false when infinite
example (X : Type u) [h_infinite : Infinite X] :
    ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology X)) :=
    TopologyByExample.CofiniteTopology.not_biconnected
-- Family value cofinite-topology/not-embedded-arc-connected: embedded-arc-connected = false when infinite
example (X : Type u) [h_infinite : Infinite X] :
    ¬(TopologyByExample.ArcConnectedSpace (CofiniteTopology X)) :=
    TopologyByExample.EmbeddedArcs.cofinite
-- Family value cofinite-topology/not-first-countable: first-countable = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(FirstCountableTopology (CofiniteTopology X)) :=
    TopologyByExample.CofiniteTopology.not_firstCountableTopology
-- Family value cofinite-topology/not-has-countable-dispersion-set: has-countable-dispersion-set = false when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬(TopologyByExample.HasCountableDispersionSet (CofiniteTopology X)) :=
    TopologyByExample.FamilyMainClosures.cofinite_not_hasCountableDispersionSet
-- Family value cofinite-topology/not-hausdorff: t2 = false when infinite
example (X : Type u) [h_infinite : Infinite X] :
    ¬(T2Space (CofiniteTopology X)) :=
    TopologyByExample.CofiniteTopology.not_t2Space
-- Family value cofinite-topology/not-locally-embedded-arc-connected: locally-embedded-arc-connected = false when infinite
example (X : Type u) [h_infinite : Infinite X] :
    ¬(TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology X)) :=
    TopologyByExample.EmbeddedArcs.cofinite_local
-- Family value cofinite-topology/not-path-connected: path-connected = false when countable, infinite
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology X)) :=
    fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined
-- Family value cofinite-topology/not-unique-sequential-limits: unique-sequential-limits = false when infinite
example (X : Type u) [h_infinite : Infinite X] :
    ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology X)) :=
    TopologyByExample.FamilyMainClosures.cofinite_not_uniqueSequentialLimitsSpace
-- Family value cofinite-topology/second-category: second-category = true when uncountable
example (X : Type u) [h_uncountable : Uncountable X] :
    ¬ IsMeagre (Set.univ : Set (CofiniteTopology X)) :=
    TopologyByExample.CofiniteTopology.not_isMeagre_univ
-- Family value cofinite-topology/second-countable: second-countable = true when countable
example (X : Type u) [h_countable : Countable X] :
    SecondCountableTopology (CofiniteTopology X) :=
    TopologyByExample.CofiniteTopology.secondCountableTopology
-- Family value cofinite-topology/separable: separable = true
example (X : Type u) :
    TopologicalSpace.SeparableSpace (CofiniteTopology X) :=
    TopologyByExample.CofiniteTopology.separableSpace
-- Family value cofinite-topology/sequentially-compact: sequentially-compact = true
example (X : Type u) :
    SeqCompactSpace (CofiniteTopology X) :=
    TopologyByExample.CofiniteTopology.seqCompactSpace
-- Family value cofinite-topology/strategically-rothberger: strategically-rothberger = true
example (X : Type u) :
    TopologyByExample.CoverGames.Wins .point .one .history (CofiniteTopology X) :=
    TopologyByExample.CoverGames.cofinite_space
-- Family value cofinite-topology/t1: t1 = true
example (X : Type u) :
    T1Space (CofiniteTopology X) :=
    inferInstance
-- Result cofinite-topology/open-sets-meet: Any two nonempty open sets meet
noncomputable example := @TopologyByExample.CofiniteTopology.nonempty_inter
assert_standard_axioms TopologyByExample.CofiniteTopology.nonempty_inter
-- Result cofinite-topology/every-subset-compact: Every subset is compact
noncomputable example := @TopologyByExample.CofiniteTopology.isCompact
assert_standard_axioms TopologyByExample.CofiniteTopology.isCompact
-- Result cofinite-topology/infinite-sets-dense: Every infinite subset is dense
noncomputable example := @TopologyByExample.CofiniteTopology.dense_of_infinite
assert_standard_axioms TopologyByExample.CofiniteTopology.dense_of_infinite
-- Result cofinite-topology/injective-maps-continuous: Injective maps from T₁ spaces are continuous
noncomputable example := @TopologyByExample.CofiniteTopology.continuous_of_injective
assert_standard_axioms TopologyByExample.CofiniteTopology.continuous_of_injective
-- Result cofinite-topology/finite-fibres-converge: A sequence taking each value finitely often converges to every point
noncomputable example := @TopologyByExample.CofiniteTopology.tendsto_of_finite_preimage_singleton
assert_standard_axioms TopologyByExample.CofiniteTopology.tendsto_of_finite_preimage_singleton
-- Result cofinite-topology/injective-sequences-converge-everywhere: An injective sequence converges to every point
noncomputable example := @TopologyByExample.CofiniteTopology.tendsto_of_injective
assert_standard_axioms TopologyByExample.CofiniteTopology.tendsto_of_injective
-- Result cofinite-topology/maps-to-hausdorff-constant: Continuous maps to Hausdorff spaces are constant
noncomputable example := @TopologyByExample.CofiniteTopology.eq_of_continuous
assert_standard_axioms TopologyByExample.CofiniteTopology.eq_of_continuous
-- Result cofinite-topology/path-components-points: Path components are single points
noncomputable example := @TopologyByExample.CofiniteTopology.pathComponent_eq_singleton
assert_standard_axioms TopologyByExample.CofiniteTopology.pathComponent_eq_singleton
-- Result cofinite-topology/open-sets-path-connected: Nonempty open sets are path connected
noncomputable example := @TopologyByExample.CofiniteTopology.isPathConnected_of_isOpen
assert_standard_axioms TopologyByExample.CofiniteTopology.isPathConnected_of_isOpen
-- alexandroff-duplicate-cantor
noncomputable example : TopologicalSpace TopologyByExample.AlexandroffDuplicateCantor.Space := inferInstance
-- alexandroff-duplicate-cantor: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
-- alexandroff-duplicate-cantor: eberlein-compact = true
example : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
    TopologyByExample.AlexandroffDuplicateCantor.eberleinCompactSpace
-- alexandroff-duplicate-cantor: first-countable = true
example : FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space :=
    TopologyByExample.AlexandroffDuplicateCantor.firstCountableTopology
-- alexandroff-duplicate-cantor: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
    TopologyByExample.AlexandroffDuplicateCantor.hereditarilyParacompactSpace
-- alexandroff-duplicate-cantor: linearly-orderable = false
example : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder) :=
    TopologyByExample.AlexandroffDuplicateCantor.not_linearlyOrderable
-- alexandroff-duplicate-cantor: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
    TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
-- Condition nonempty of alexandroff-duplicate-cantor
example : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space :=
    TopologyByExample.AlexandroffDuplicateCantor.nonempty
-- Condition nontrivial of alexandroff-duplicate-cantor
example : Nontrivial TopologyByExample.AlexandroffDuplicateCantor.Space :=
    TopologyByExample.AlexandroffDuplicateCantor.nontrivial
-- alternating-line
noncomputable example : TopologicalSpace TopologyByExample.AlternatingLine.Space := inferInstance
-- alternating-line: embeddable-in-real-line = true
example : TopologyByExample.EmbeddableInRealLine TopologyByExample.AlternatingLine.Space :=
    TopologyByExample.AlternatingLine.embedding
-- alternating-line: locally-orderable = false
example : ¬(TopologyByExample.LocallyOrderableSpace TopologyByExample.AlternatingLine.Space) :=
    TopologyByExample.AlternatingLine.not_locallyOrderable
-- Condition nonempty of alternating-line
example : Nonempty TopologyByExample.AlternatingLine.Space :=
    inferInstance
-- Condition nontrivial of alternating-line
example : Nontrivial TopologyByExample.AlternatingLine.Space :=
    inferInstance
-- babel-cube
noncomputable example : TopologicalSpace TopologyByExample.BabelCube := inferInstance
-- babel-cube: cardinality-c = true
example : Cardinal.mk TopologyByExample.BabelCube = Cardinal.continuum :=
    TopologyByExample.BabelCube.mk_eq_continuum
-- babel-cube: connected = false
example : ¬(PreconnectedSpace TopologyByExample.BabelCube) :=
    TopologyByExample.BabelCube.not_preconnectedSpace
-- babel-cube: door = false
example : ¬(TopologyByExample.DoorSpace TopologyByExample.BabelCube) :=
    TopologyByExample.BabelCube.not_doorSpace
-- babel-cube: extremally-disconnected = false
example : ¬(ExtremallyDisconnected TopologyByExample.BabelCube) :=
    TopologyByExample.BabelCube.not_extremallyDisconnected
-- babel-cube: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BabelCube) :=
    TopologyByExample.BabelCube.not_hasCountableDispersionSet
-- babel-cube: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.BabelCube) :=
    TopologyByExample.BabelCube.not_locallyConnectedSpace
-- babel-cube: normal = false
example : ¬(NormalSpace TopologyByExample.BabelCube) :=
    TopologyByExample.BabelCube.not_normalSpace
-- babel-cube: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.BabelCube) :=
    TopologyByExample.BabelCube.not_rigidSpace
-- babel-cube: second-countable = true
example : SecondCountableTopology TopologyByExample.BabelCube :=
    TopologyByExample.BabelCube.secondCountableTopology
-- babel-cube: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.BabelCube) :=
    TopologyByExample.BabelCube.not_semiregularSpace
-- babel-cube: spectral = true
example : SpectralSpace TopologyByExample.BabelCube :=
    TopologyByExample.BabelCube.spectralSpace
-- babel-cube: t-d = false
example : ¬(TopologyByExample.TDSpace TopologyByExample.BabelCube) :=
    TopologyByExample.BabelCube.not_tdSpace
-- Result babel-cube/finite-retracts: Every nonempty finite T₀ space is a retract
noncomputable example := @TopologyByExample.BabelCube.exists_retract
assert_standard_axioms TopologyByExample.BabelCube.exists_retract
-- Result babel-cube/product-with-finite-spaces: Absorbing countable products of finite T₀ spaces
noncomputable example := @TopologyByExample.BabelCube.nonempty_homeomorph_prod
assert_standard_axioms TopologyByExample.BabelCube.nonempty_homeomorph_prod
-- Result babel-cube/power: The Babel cube is homeomorphic to its countable power
noncomputable example := @TopologyByExample.BabelCube.nonempty_homeomorph_pi_nat
assert_standard_axioms TopologyByExample.BabelCube.nonempty_homeomorph_pi_nat
-- Result babel-cube/open-copies: Every point has a base of open copies of the cube
noncomputable example := @TopologyByExample.BabelCube.exists_open_homeomorph
assert_standard_axioms TopologyByExample.BabelCube.exists_open_homeomorph
-- Result babel-cube/compact-open-sets: Nonempty compact open sets are copies of the cube
noncomputable example := @TopologyByExample.BabelCube.nonempty_homeomorph_of_isCompact_isOpen
assert_standard_axioms TopologyByExample.BabelCube.nonempty_homeomorph_of_isCompact_isOpen
-- Result babel-cube/cantor-decomposition: The Babel cube is the Cantor set times the connected cube
noncomputable example := @TopologyByExample.BabelCube.nonempty_homeomorph_cantor_prod
assert_standard_axioms TopologyByExample.BabelCube.nonempty_homeomorph_cantor_prod
-- Result babel-cube/components: The components are copies of the connected cube
noncomputable example := @TopologyByExample.BabelCube.nonempty_homeomorph_connectedComponent
assert_standard_axioms TopologyByExample.BabelCube.nonempty_homeomorph_connectedComponent
-- Result babel-cube/component-space: The space of components is the Cantor set
noncomputable example := @TopologyByExample.BabelCube.nonempty_homeomorph_connectedComponents
assert_standard_axioms TopologyByExample.BabelCube.nonempty_homeomorph_connectedComponents
-- Result babel-cube/universal-embedding: The subspaces are the second-countable T₀ spaces
noncomputable example := @TopologyByExample.BabelCube.nonempty_isEmbedding_iff
assert_standard_axioms TopologyByExample.BabelCube.nonempty_isEmbedding_iff
-- Result babel-cube/embeds-connected-cube: The connected Babel cube embeds in the Babel cube
noncomputable example := @TopologyByExample.BabelCube.exists_isEmbedding_connectedBabelCube
assert_standard_axioms TopologyByExample.BabelCube.exists_isEmbedding_connectedBabelCube
-- Result babel-cube/not-homeomorphic-connected-cube: The Babel cube is not homeomorphic to the connected Babel cube
noncomputable example := @TopologyByExample.BabelCube.not_nonempty_homeomorph_connectedBabelCube
assert_standard_axioms TopologyByExample.BabelCube.not_nonempty_homeomorph_connectedBabelCube
-- Result babel-cube/td-points: The $T_D$ points
noncomputable example := @TopologyByExample.BabelCube.isLocallyClosed_singleton_iff
assert_standard_axioms TopologyByExample.BabelCube.isLocallyClosed_singleton_iff
-- Condition nonempty of babel-cube
example : Nonempty TopologyByExample.BabelCube :=
    inferInstance
-- branching-line
noncomputable example : TopologicalSpace TopologyByExample.BranchingLine.Space := inferInstance
-- branching-line: cozero-complemented = false
example : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.BranchingLine.Space) :=
    TopologyByExample.BranchingLine.not_cozero
-- branching-line: has-cut-point = true
example : TopologyByExample.HasCutPoint TopologyByExample.BranchingLine.Space :=
    TopologyByExample.BranchingLine.has_cut
-- branching-line: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.BranchingLine.Space :=
    TopologyByExample.BranchingLine.homogeneous
-- branching-line: locally-one-euclidean = true
example : TopologyByExample.LocalModels.Charts TopologyByExample.BranchingLine.Space ℝ :=
    TopologyByExample.BranchingLine.charts
-- Result branching-line/branches: Open branches
noncomputable example := @TopologyByExample.BranchingLine.embedding
assert_standard_axioms TopologyByExample.BranchingLine.embedding
-- Condition nonempty of branching-line
example : Nonempty TopologyByExample.BranchingLine.Space :=
    inferInstance
-- Condition nontrivial of branching-line
example : Nontrivial TopologyByExample.BranchingLine.Space :=
    inferInstance
-- bridge-tree-bing-h
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.BingH := inferInstance
-- bridge-tree-bing-h: baire = false
example : ¬(BaireSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_baireSpace
-- bridge-tree-bing-h: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.BingH :=
    TopologyByExample.BridgeProfiles.BingH.biconnectedSpace
-- bridge-tree-bing-h: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.BridgeProfiles.BingH ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.BridgeProfiles.BingH.not_power
-- bridge-tree-bing-h: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.BridgeProfiles.BingH, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-bing-h: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.BingH), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-bing-h: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BingSupport.bridge_not_tight
-- bridge-tree-bing-h: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.BingH :=
    TopologyByExample.BridgeProfiles.BingH.countablyMetacompactSpace
-- bridge-tree-bing-h: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_firstCountableTopology
-- bridge-tree-bing-h: fully-t4 = false
example : ¬(TopologyByExample.FullyT4Space TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_fullyT4Space
-- bridge-tree-bing-h: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.BingH :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-bing-h: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_hasDispersionPoint
-- bridge-tree-bing-h: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.BingH :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-bing-h: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.BingH :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-bing-h: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_homogeneousSpace
-- bridge-tree-bing-h: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_metacompactSpace
-- bridge-tree-bing-h: metrizable = false
example : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_metrizableSpace
-- bridge-tree-bing-h: paracompact = false
example : ¬(ParacompactSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_paracompactSpace
-- bridge-tree-bing-h: perfectly-normal = true
example : PerfectlyNormalSpace TopologyByExample.BridgeProfiles.BingH :=
    TopologyByExample.BridgeProfiles.BingH.perfectlyNormalSpace
-- bridge-tree-bing-h: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-bing-h: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.BingH)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-bing-h: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_separableSpace
-- bridge-tree-bing-h: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_sequentiallyDiscreteSpace
-- bridge-tree-bing-h: t2 = true
example : T2Space TopologyByExample.BridgeProfiles.BingH :=
    TopologyByExample.BridgeProfiles.BingH.t2Space
-- Condition nonempty of bridge-tree-bing-h
example : Nonempty TopologyByExample.BridgeProfiles.BingH :=
    inferInstance
-- Condition nontrivial of bridge-tree-bing-h
example : Nontrivial TopologyByExample.BridgeProfiles.BingH :=
    inferInstance
-- club-fan
noncomputable example : TopologicalSpace (TopologyByExample.ClubFan ℕ) := inferInstance
-- club-fan: cardinality-aleph-one = true
example : Cardinal.mk (TopologyByExample.ClubFan ℕ) = Cardinal.aleph 1 :=
    TopologyByExample.ClubFan.mk_eq_aleph_one
-- Case 1 of club-fan/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk (TopologyByExample.ClubFan ℕ) < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.ClubFan.mk_eq_aleph_one
-- Case 2 of club-fan/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk (TopologyByExample.ClubFan ℕ) < Cardinal.continuum) :=
    TopologyByExample.ClubFan.mk_lt_continuum
-- club-fan: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClubFan ℕ)) :=
    TopologyByExample.ClubFan.not_countablyMetacompactSpace
-- club-fan: discrete = false
example : ¬(DiscreteTopology (TopologyByExample.ClubFan ℕ)) :=
    TopologyByExample.ClubFan.not_discreteTopology
-- club-fan: locally-connected = false
example : ¬(LocallyConnectedSpace (TopologyByExample.ClubFan ℕ)) :=
    TopologyByExample.ClubFan.not_locallyConnectedSpace
-- club-fan: p-space = true
example : TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ) :=
    inferInstance
-- club-fan: radial = false
example : ¬(TopologyByExample.RadialSpace (TopologyByExample.ClubFan ℕ)) :=
    TopologyByExample.ClubFan.not_radialSpace
-- club-fan: t1 = true
example : T1Space (TopologyByExample.ClubFan ℕ) :=
    inferInstance
-- Condition nonempty of club-fan
example : Nonempty (TopologyByExample.ClubFan ℕ) :=
    ⟨TopologyByExample.ClubFan.apex 0⟩
-- Condition nontrivial of club-fan
example : Nontrivial (TopologyByExample.ClubFan ℕ) :=
    ⟨⟨TopologyByExample.ClubFan.apex 0, TopologyByExample.ClubFan.apex 1, fun h ↦ absurd (TopologyByExample.ClubFan.apex_injective h) (by decide)⟩⟩
-- cofinite-double-power-set-reals
noncomputable example : TopologicalSpace (CofiniteTopology (Set (Set ℝ))) := inferInstance
-- member cofinite-double-power-set-reals of cofinite-topology: hypothesis continuum; witness X := Set (Set ℝ)
example : 𝔠 ≤ #(Set (Set ℝ)) :=
    TopologyByExample.HasCofiniteTopology.continuum_le_doublePower
-- cofinite-double-power-set-reals: arc-connected = true, from cofinite-topology/arc-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.InjectivelyPathConnectedSpace (CofiniteTopology X) := by
  exact TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum
-- cofinite-double-power-set-reals: compact = true, from cofinite-topology/compact, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    CompactSpace (CofiniteTopology X) := by
  exact inferInstance
-- cofinite-double-power-set-reals: connected = true, from cofinite-topology/connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    PreconnectedSpace (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- cofinite-double-power-set-reals: contractible = true, from cofinite-topology/contractible, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ContractibleSpace (CofiniteTopology X) := by
  exact TopologyByExample.HomotopyMore.cofinite h_continuum
-- cofinite-double-power-set-reals: frechet-urysohn = true, from cofinite-topology/frechet-urysohn, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    FrechetUrysohnSpace (CofiniteTopology X) := by
  exact TopologyByExample.FamilyMainClosures.cofinite_frechetUrysohnSpace
-- cofinite-double-power-set-reals: h-space = true, from cofinite-topology/h-space, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.AdmitsHSpaceStructure (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.cofiniteTopology_admitsHSpace
-- cofinite-double-power-set-reals: has-cofinite-topology = true, from cofinite-topology/has-cofinite-topology, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.HasCofiniteTopology (CofiniteTopology X) := by
  exact TopologyByExample.HasCofiniteTopology.canonical
-- cofinite-double-power-set-reals: hyperconnected = true, from cofinite-topology/hyperconnected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    PreirreducibleSpace (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.CofiniteTopology.preirreducibleSpace
-- cofinite-double-power-set-reals: locally-arc-connected = true, from cofinite-topology/locally-arc-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace (CofiniteTopology X) := by
  exact TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum
-- cofinite-double-power-set-reals: locally-connected = true, from cofinite-topology/locally-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    LocallyConnectedSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.locallyConnectedSpace
-- cofinite-double-power-set-reals: has-isolated-point = false, from cofinite-topology/no-isolated-point, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.CofiniteTopology.not_hasIsolatedPoint
-- cofinite-double-power-set-reals: nonempty = true, from cofinite-topology/nonempty, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    Nonempty (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- cofinite-double-power-set-reals: nontrivial = true, from cofinite-topology/nontrivial, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    Nontrivial (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- cofinite-double-power-set-reals: biconnected = false, from cofinite-topology/not-biconnected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.CofiniteTopology.not_biconnected
-- cofinite-double-power-set-reals: embedded-arc-connected = false, from cofinite-topology/not-embedded-arc-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.ArcConnectedSpace (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.EmbeddedArcs.cofinite
-- cofinite-double-power-set-reals: first-countable = false, from cofinite-topology/not-first-countable, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(FirstCountableTopology (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  exact TopologyByExample.CofiniteTopology.not_firstCountableTopology
-- cofinite-double-power-set-reals: has-countable-dispersion-set = false, from cofinite-topology/not-has-countable-dispersion-set, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.HasCountableDispersionSet (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  exact TopologyByExample.FamilyMainClosures.cofinite_not_hasCountableDispersionSet
-- cofinite-double-power-set-reals: t2 = false, from cofinite-topology/not-hausdorff, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(T2Space (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.CofiniteTopology.not_t2Space
-- cofinite-double-power-set-reals: locally-embedded-arc-connected = false, from cofinite-topology/not-locally-embedded-arc-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.EmbeddedArcs.cofinite_local
-- cofinite-double-power-set-reals: unique-sequential-limits = false, from cofinite-topology/not-unique-sequential-limits, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.FamilyMainClosures.cofinite_not_uniqueSequentialLimitsSpace
-- cofinite-double-power-set-reals: second-category = true, from cofinite-topology/second-category, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬ IsMeagre (Set.univ : Set (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  exact TopologyByExample.CofiniteTopology.not_isMeagre_univ
-- cofinite-double-power-set-reals: separable = true, from cofinite-topology/separable, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologicalSpace.SeparableSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.separableSpace
-- cofinite-double-power-set-reals: sequentially-compact = true, from cofinite-topology/sequentially-compact, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    SeqCompactSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.seqCompactSpace
-- cofinite-double-power-set-reals: strategically-rothberger = true, from cofinite-topology/strategically-rothberger, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.CoverGames.Wins .point .one .history (CofiniteTopology X) := by
  exact TopologyByExample.CoverGames.cofinite_space
-- cofinite-double-power-set-reals: t1 = true, from cofinite-topology/t1, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    T1Space (CofiniteTopology X) := by
  exact inferInstance
-- cofinite-double-power-set-reals: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk (CofiniteTopology (Set (Set ℝ))) ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.HasCofiniteTopology.doublePower_card
-- cofinite-left-ray-rationals
noncomputable example : TopologicalSpace TopologyByExample.CofiniteLeftRayRat := inferInstance
-- cofinite-left-ray-rationals: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteLeftRayRat) :=
    TopologyByExample.TailCleanupMainClosures.cofiniteLeftRayRat_not_biconnectedSpace
-- cofinite-left-ray-rationals: compact-open-basis = false
example : ¬(PrespectralSpace TopologyByExample.CofiniteLeftRayRat) :=
    TopologyByExample.CofiniteLeftRayRat.not_prespectralSpace
-- cofinite-left-ray-rationals: compact = false
example : ¬(CompactSpace TopologyByExample.CofiniteLeftRayRat) :=
    TopologyByExample.CofiniteLeftRayRat.not_compactSpace
-- cofinite-left-ray-rationals: countable = true
example : Countable TopologyByExample.CofiniteLeftRayRat :=
    inferInstance
-- cofinite-left-ray-rationals: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.CofiniteLeftRayRat :=
    inferInstance
-- cofinite-left-ray-rationals: locally-compact = true
example : LocallyCompactSpace TopologyByExample.CofiniteLeftRayRat :=
    inferInstance
-- cofinite-left-ray-rationals: second-countable = true
example : SecondCountableTopology TopologyByExample.CofiniteLeftRayRat :=
    inferInstance
-- cofinite-left-ray-rationals: t1 = true
example : T1Space TopologyByExample.CofiniteLeftRayRat :=
    inferInstance
-- Result cofinite-left-ray-rationals/compact-subsets: Compact subsets
noncomputable example := @TopologyByExample.CofiniteLeftRayRat.isCompact_iff
assert_standard_axioms TopologyByExample.CofiniteLeftRayRat.isCompact_iff
-- Result cofinite-left-ray-rationals/open-subsets: Nonempty open subsets are noncompact
noncomputable example := @TopologyByExample.CofiniteLeftRayRat.not_isCompact_of_open
assert_standard_axioms TopologyByExample.CofiniteLeftRayRat.not_isCompact_of_open
-- Result cofinite-left-ray-rationals/noncompact-intersection: A noncompact intersection of compact saturated sets
noncomputable example := @TopologyByExample.CofiniteLeftRayRat.noncompact_intersection
assert_standard_axioms TopologyByExample.CofiniteLeftRayRat.noncompact_intersection
-- Condition nonempty of cofinite-left-ray-rationals
example : Nonempty TopologyByExample.CofiniteLeftRayRat :=
    inferInstance
-- Condition nontrivial of cofinite-left-ray-rationals
example : Nontrivial TopologyByExample.CofiniteLeftRayRat :=
    inferInstance
-- cofinite-naturals
noncomputable example : TopologicalSpace (CofiniteTopology ℕ) := inferInstance
-- member cofinite-naturals of cofinite-topology: hypothesis countable, infinite; witness X := ℕ
example : Countable ℕ :=
    inferInstance
example : Infinite ℕ :=
    inferInstance
-- cofinite-naturals: compact = true, from cofinite-topology/compact, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    CompactSpace (CofiniteTopology X) := by
  exact inferInstance
-- cofinite-naturals: connected = true, from cofinite-topology/connected, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    PreconnectedSpace (CofiniteTopology X) := by
  exact inferInstance
-- cofinite-naturals: countable = true, from cofinite-topology/countable, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    Countable (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.countable
-- cofinite-naturals: frechet-urysohn = true, from cofinite-topology/frechet-urysohn, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    FrechetUrysohnSpace (CofiniteTopology X) := by
  exact TopologyByExample.FamilyMainClosures.cofinite_frechetUrysohnSpace
-- cofinite-naturals: h-space = true, from cofinite-topology/h-space, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    TopologyByExample.AdmitsHSpaceStructure (CofiniteTopology X) := by
  exact TopologyByExample.cofiniteTopology_admitsHSpace
-- cofinite-naturals: has-cofinite-topology = true, from cofinite-topology/has-cofinite-topology, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    TopologyByExample.HasCofiniteTopology (CofiniteTopology X) := by
  exact TopologyByExample.HasCofiniteTopology.canonical
-- cofinite-naturals: hyperconnected = true, from cofinite-topology/hyperconnected, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    PreirreducibleSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.preirreducibleSpace
-- cofinite-naturals: locally-connected = true, from cofinite-topology/locally-connected, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    LocallyConnectedSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.locallyConnectedSpace
-- cofinite-naturals: has-isolated-point = false, from cofinite-topology/no-isolated-point, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology X)) := by
  exact TopologyByExample.CofiniteTopology.not_hasIsolatedPoint
-- cofinite-naturals: nonempty = true, from cofinite-topology/nonempty, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    Nonempty (CofiniteTopology X) := by
  exact inferInstance
-- cofinite-naturals: nontrivial = true, from cofinite-topology/nontrivial, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    Nontrivial (CofiniteTopology X) := by
  exact inferInstance
-- cofinite-naturals: biconnected = false, from cofinite-topology/not-biconnected, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology X)) := by
  exact TopologyByExample.CofiniteTopology.not_biconnected
-- cofinite-naturals: embedded-arc-connected = false, from cofinite-topology/not-embedded-arc-connected, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(TopologyByExample.ArcConnectedSpace (CofiniteTopology X)) := by
  exact TopologyByExample.EmbeddedArcs.cofinite
-- cofinite-naturals: t2 = false, from cofinite-topology/not-hausdorff, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(T2Space (CofiniteTopology X)) := by
  exact TopologyByExample.CofiniteTopology.not_t2Space
-- cofinite-naturals: locally-embedded-arc-connected = false, from cofinite-topology/not-locally-embedded-arc-connected, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology X)) := by
  exact TopologyByExample.EmbeddedArcs.cofinite_local
-- cofinite-naturals: path-connected = false, from cofinite-topology/not-path-connected, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology X)) := by
  exact fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined
-- cofinite-naturals: unique-sequential-limits = false, from cofinite-topology/not-unique-sequential-limits, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology X)) := by
  exact TopologyByExample.FamilyMainClosures.cofinite_not_uniqueSequentialLimitsSpace
-- cofinite-naturals: second-countable = true, from cofinite-topology/second-countable, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    SecondCountableTopology (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.secondCountableTopology
-- cofinite-naturals: separable = true, from cofinite-topology/separable, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    TopologicalSpace.SeparableSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.separableSpace
-- cofinite-naturals: sequentially-compact = true, from cofinite-topology/sequentially-compact, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    SeqCompactSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.seqCompactSpace
-- cofinite-naturals: strategically-rothberger = true, from cofinite-topology/strategically-rothberger, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    TopologyByExample.CoverGames.Wins .point .one .history (CofiniteTopology X) := by
  exact TopologyByExample.CoverGames.cofinite_space
-- cofinite-naturals: t1 = true, from cofinite-topology/t1, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    T1Space (CofiniteTopology X) := by
  exact inferInstance
-- cofinite-naturals: compact-open-homeo-group = true
example : TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ) :=
    TopologyByExample.HomeoGroups.cofiniteNat_compactOpenHomeoGroup
-- cofinite-naturals: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) :=
    TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
-- cofinite-naturals: countable-homeomorphism-group = false
example : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) :=
    TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
-- cofinite-naturals: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ)) :=
    TopologyByExample.HomeoGroups.cofiniteNat_not_hfpp
-- cofinite-naturals: noetherian = true
example : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) :=
    TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
-- cofinite-naturals: strongly-2-homogeneous = true
example : TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) :=
    TopologyByExample.HomeoGroups.cofiniteNat_stronglyTwoHomogeneous
-- cofinite-naturals: strongly-locally-homogeneous = true
example : TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ) :=
    TopologyByExample.HomeoGroups.cofiniteNat_slh
-- cofinite-naturals: torsion-homeomorphism-group = false
example : ¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ)) :=
    TopologyByExample.HomeoGroups.cofiniteNat_not_torsion
-- cofinite-naturals: well-filtered = false
example : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) :=
    TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
-- cofinite-power-set-reals
noncomputable example : TopologicalSpace (CofiniteTopology (Set ℝ)) := inferInstance
-- member cofinite-power-set-reals of cofinite-topology: hypothesis continuum; witness X := Set ℝ
example : 𝔠 ≤ #(Set ℝ) :=
    TopologyByExample.HasCofiniteTopology.continuum_le_power
-- cofinite-power-set-reals: arc-connected = true, from cofinite-topology/arc-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.InjectivelyPathConnectedSpace (CofiniteTopology X) := by
  exact TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum
-- cofinite-power-set-reals: compact = true, from cofinite-topology/compact, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    CompactSpace (CofiniteTopology X) := by
  exact inferInstance
-- cofinite-power-set-reals: connected = true, from cofinite-topology/connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    PreconnectedSpace (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- cofinite-power-set-reals: contractible = true, from cofinite-topology/contractible, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ContractibleSpace (CofiniteTopology X) := by
  exact TopologyByExample.HomotopyMore.cofinite h_continuum
-- cofinite-power-set-reals: frechet-urysohn = true, from cofinite-topology/frechet-urysohn, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    FrechetUrysohnSpace (CofiniteTopology X) := by
  exact TopologyByExample.FamilyMainClosures.cofinite_frechetUrysohnSpace
-- cofinite-power-set-reals: h-space = true, from cofinite-topology/h-space, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.AdmitsHSpaceStructure (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.cofiniteTopology_admitsHSpace
-- cofinite-power-set-reals: has-cofinite-topology = true, from cofinite-topology/has-cofinite-topology, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.HasCofiniteTopology (CofiniteTopology X) := by
  exact TopologyByExample.HasCofiniteTopology.canonical
-- cofinite-power-set-reals: hyperconnected = true, from cofinite-topology/hyperconnected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    PreirreducibleSpace (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.CofiniteTopology.preirreducibleSpace
-- cofinite-power-set-reals: locally-arc-connected = true, from cofinite-topology/locally-arc-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace (CofiniteTopology X) := by
  exact TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum
-- cofinite-power-set-reals: locally-connected = true, from cofinite-topology/locally-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    LocallyConnectedSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.locallyConnectedSpace
-- cofinite-power-set-reals: has-isolated-point = false, from cofinite-topology/no-isolated-point, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.CofiniteTopology.not_hasIsolatedPoint
-- cofinite-power-set-reals: nonempty = true, from cofinite-topology/nonempty, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    Nonempty (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- cofinite-power-set-reals: nontrivial = true, from cofinite-topology/nontrivial, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    Nontrivial (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- cofinite-power-set-reals: biconnected = false, from cofinite-topology/not-biconnected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.CofiniteTopology.not_biconnected
-- cofinite-power-set-reals: embedded-arc-connected = false, from cofinite-topology/not-embedded-arc-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.ArcConnectedSpace (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.EmbeddedArcs.cofinite
-- cofinite-power-set-reals: first-countable = false, from cofinite-topology/not-first-countable, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(FirstCountableTopology (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  exact TopologyByExample.CofiniteTopology.not_firstCountableTopology
-- cofinite-power-set-reals: has-countable-dispersion-set = false, from cofinite-topology/not-has-countable-dispersion-set, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.HasCountableDispersionSet (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  exact TopologyByExample.FamilyMainClosures.cofinite_not_hasCountableDispersionSet
-- cofinite-power-set-reals: t2 = false, from cofinite-topology/not-hausdorff, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(T2Space (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.CofiniteTopology.not_t2Space
-- cofinite-power-set-reals: locally-embedded-arc-connected = false, from cofinite-topology/not-locally-embedded-arc-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.EmbeddedArcs.cofinite_local
-- cofinite-power-set-reals: unique-sequential-limits = false, from cofinite-topology/not-unique-sequential-limits, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.FamilyMainClosures.cofinite_not_uniqueSequentialLimitsSpace
-- cofinite-power-set-reals: second-category = true, from cofinite-topology/second-category, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬ IsMeagre (Set.univ : Set (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  exact TopologyByExample.CofiniteTopology.not_isMeagre_univ
-- cofinite-power-set-reals: separable = true, from cofinite-topology/separable, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologicalSpace.SeparableSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.separableSpace
-- cofinite-power-set-reals: sequentially-compact = true, from cofinite-topology/sequentially-compact, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    SeqCompactSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.seqCompactSpace
-- cofinite-power-set-reals: strategically-rothberger = true, from cofinite-topology/strategically-rothberger, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.CoverGames.Wins .point .one .history (CofiniteTopology X) := by
  exact TopologyByExample.CoverGames.cofinite_space
-- cofinite-power-set-reals: t1 = true, from cofinite-topology/t1, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    T1Space (CofiniteTopology X) := by
  exact inferInstance
-- cofinite-power-set-reals: cardinality-2-to-c = true
example : Cardinal.mk (CofiniteTopology (Set ℝ)) = 2 ^ Cardinal.continuum :=
    TopologyByExample.HasCofiniteTopology.power_card
-- cofinite-reals
noncomputable example : TopologicalSpace (CofiniteTopology ℝ) := inferInstance
-- member cofinite-reals of cofinite-topology: hypothesis continuum; witness X := ℝ
example : 𝔠 ≤ #ℝ :=
    TopologyByExample.CofiniteReal.continuum_le
-- cofinite-reals: arc-connected = true, from cofinite-topology/arc-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.InjectivelyPathConnectedSpace (CofiniteTopology X) := by
  exact TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum
-- cofinite-reals: compact = true, from cofinite-topology/compact, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    CompactSpace (CofiniteTopology X) := by
  exact inferInstance
-- cofinite-reals: connected = true, from cofinite-topology/connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    PreconnectedSpace (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- cofinite-reals: contractible = true, from cofinite-topology/contractible, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ContractibleSpace (CofiniteTopology X) := by
  exact TopologyByExample.HomotopyMore.cofinite h_continuum
-- cofinite-reals: frechet-urysohn = true, from cofinite-topology/frechet-urysohn, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    FrechetUrysohnSpace (CofiniteTopology X) := by
  exact TopologyByExample.FamilyMainClosures.cofinite_frechetUrysohnSpace
-- cofinite-reals: h-space = true, from cofinite-topology/h-space, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.AdmitsHSpaceStructure (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.cofiniteTopology_admitsHSpace
-- cofinite-reals: has-cofinite-topology = true, from cofinite-topology/has-cofinite-topology, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.HasCofiniteTopology (CofiniteTopology X) := by
  exact TopologyByExample.HasCofiniteTopology.canonical
-- cofinite-reals: hyperconnected = true, from cofinite-topology/hyperconnected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    PreirreducibleSpace (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.CofiniteTopology.preirreducibleSpace
-- cofinite-reals: locally-arc-connected = true, from cofinite-topology/locally-arc-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace (CofiniteTopology X) := by
  exact TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum
-- cofinite-reals: locally-connected = true, from cofinite-topology/locally-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    LocallyConnectedSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.locallyConnectedSpace
-- cofinite-reals: has-isolated-point = false, from cofinite-topology/no-isolated-point, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.CofiniteTopology.not_hasIsolatedPoint
-- cofinite-reals: nonempty = true, from cofinite-topology/nonempty, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    Nonempty (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- cofinite-reals: nontrivial = true, from cofinite-topology/nontrivial, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    Nontrivial (CofiniteTopology X) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact inferInstance
-- cofinite-reals: biconnected = false, from cofinite-topology/not-biconnected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.CofiniteTopology.not_biconnected
-- cofinite-reals: embedded-arc-connected = false, from cofinite-topology/not-embedded-arc-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.ArcConnectedSpace (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.EmbeddedArcs.cofinite
-- cofinite-reals: first-countable = false, from cofinite-topology/not-first-countable, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(FirstCountableTopology (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  exact TopologyByExample.CofiniteTopology.not_firstCountableTopology
-- cofinite-reals: has-countable-dispersion-set = false, from cofinite-topology/not-has-countable-dispersion-set, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.HasCountableDispersionSet (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  exact TopologyByExample.FamilyMainClosures.cofinite_not_hasCountableDispersionSet
-- cofinite-reals: t2 = false, from cofinite-topology/not-hausdorff, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(T2Space (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.CofiniteTopology.not_t2Space
-- cofinite-reals: locally-embedded-arc-connected = false, from cofinite-topology/not-locally-embedded-arc-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.EmbeddedArcs.cofinite_local
-- cofinite-reals: unique-sequential-limits = false, from cofinite-topology/not-unique-sequential-limits, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  have h_infinite : Infinite X := inferInstance
  exact TopologyByExample.FamilyMainClosures.cofinite_not_uniqueSequentialLimitsSpace
-- cofinite-reals: second-category = true, from cofinite-topology/second-category, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    ¬ IsMeagre (Set.univ : Set (CofiniteTopology X)) := by
  have h_uncountable : Uncountable X := TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum
  exact TopologyByExample.CofiniteTopology.not_isMeagre_univ
-- cofinite-reals: separable = true, from cofinite-topology/separable, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologicalSpace.SeparableSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.separableSpace
-- cofinite-reals: sequentially-compact = true, from cofinite-topology/sequentially-compact, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    SeqCompactSpace (CofiniteTopology X) := by
  exact TopologyByExample.CofiniteTopology.seqCompactSpace
-- cofinite-reals: strategically-rothberger = true, from cofinite-topology/strategically-rothberger, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.CoverGames.Wins .point .one .history (CofiniteTopology X) := by
  exact TopologyByExample.CoverGames.cofinite_space
-- cofinite-reals: t1 = true, from cofinite-topology/t1, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    T1Space (CofiniteTopology X) := by
  exact inferInstance
-- cofinite-reals: baire = true
example : BaireSpace (CofiniteTopology ℝ) :=
    TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
-- cofinite-reals: cardinality-c = true
example : Cardinal.mk (CofiniteTopology ℝ) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.withTopology_real
-- cofinite-reals: countable-network = true
example : TopologyByExample.CountableNetwork (CofiniteTopology ℝ) :=
    TopologyByExample.CofiniteReal.countableNetwork
-- cofinite-reals: noetherian = true
example : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) :=
    TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
-- cofinite-reals: symmetrizable = true
example : TopologyByExample.Develop.Symmetrizable (CofiniteTopology ℝ) :=
    TopologyByExample.Develop.cofiniteReal
-- cofinite-reals: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum (CofiniteTopology ℝ) :=
    TopologyByExample.cofiniteReal_weightAtMostContinuum
-- cofinite-reals: well-filtered = false
example : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) :=
    TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
-- cofinite-reals: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter (CofiniteTopology ℝ)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cofinite_piCharacter))
-- collapsed-erdos-dispersion-space
noncomputable example : TopologicalSpace TopologyByExample.CollapsedErdosInfinity := inferInstance
-- collapsed-erdos-dispersion-space: baire = true
example : BaireSpace TopologyByExample.CollapsedErdosInfinity :=
    inferInstance
-- collapsed-erdos-dispersion-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.CollapsedErdosInfinity = Cardinal.continuum :=
    TopologyByExample.CollapsedErdosInfinity.cardinalityContinuum
-- collapsed-erdos-dispersion-space: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CollapsedErdosInfinity) :=
    TopologyByExample.CollapsedErdosInfinity.not_compactOpenHomeoGroup
-- collapsed-erdos-dispersion-space: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.CollapsedErdosInfinity) :=
    TopologyByExample.CollapsedErdosInfinity.not_firstCountableTopology
-- collapsed-erdos-dispersion-space: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.CollapsedErdosInfinity :=
    TopologyByExample.CompleteErdosInfinity.collapsed_fixedPointProperty
-- collapsed-erdos-dispersion-space: frechet-urysohn = true
example : FrechetUrysohnSpace TopologyByExample.CollapsedErdosInfinity :=
    TopologyByExample.TailCleanupMainClosures.collapsedErdosInfinity_frechetUrysohnSpace
-- collapsed-erdos-dispersion-space: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.CollapsedErdosInfinity :=
    inferInstance
-- collapsed-erdos-dispersion-space: paracompact = true
example : ParacompactSpace TopologyByExample.CollapsedErdosInfinity :=
    inferInstance
-- collapsed-erdos-dispersion-space: perfectly-normal = true
example : PerfectlyNormalSpace TopologyByExample.CollapsedErdosInfinity :=
    inferInstance
-- collapsed-erdos-dispersion-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.CollapsedErdosInfinity :=
    inferInstance
-- collapsed-erdos-dispersion-space: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.CollapsedErdosInfinity) :=
    TopologyByExample.CollapsedErdosInfinity.not_sigmaCompactSpace
-- collapsed-erdos-dispersion-space: t1 = true
example : T1Space TopologyByExample.CollapsedErdosInfinity :=
    inferInstance
-- Result collapsed-erdos-dispersion-space/collapsed-set: Existence and empty interior of the collapsed set
noncomputable example := @TopologyByExample.CollapsedErdosInfinity.collapsedSet_spec
assert_standard_axioms TopologyByExample.CollapsedErdosInfinity.collapsedSet_spec
-- Result collapsed-erdos-dispersion-space/empty-interior: The collapsed set has empty interior
noncomputable example := @TopologyByExample.CollapsedErdosInfinity.interior_collapsedSet
assert_standard_axioms TopologyByExample.CollapsedErdosInfinity.interior_collapsedSet
-- Condition nonempty of collapsed-erdos-dispersion-space
example : Nonempty TopologyByExample.CollapsedErdosInfinity :=
    inferInstance
-- Condition nontrivial of collapsed-erdos-dispersion-space
example : Nontrivial TopologyByExample.CollapsedErdosInfinity :=
    TopologyByExample.CollapsedErdosInfinity.nontrivial
-- compact-complement
noncomputable example : TopologicalSpace TopologyByExample.CompactComplement := inferInstance
-- compact-complement: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.CompactComplement :=
    TopologyByExample.ArcExampleCoverage.compactComplement_arc
-- compact-complement: cardinality-c = true
example : Cardinal.mk TopologyByExample.CompactComplement = Cardinal.continuum :=
    Cardinal.mk_real
-- compact-complement: closed-retracts = false
example : ¬(TopologyByExample.ClosedRetracts TopologyByExample.CompactComplement) :=
    TopologyByExample.CompactComplement.not_closedRetracts
-- compact-complement: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.CompactComplement :=
    TopologyByExample.TailCleanupMainClosures.compactComplement_coherentSpace
-- compact-complement: compact = true
example : CompactSpace TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.instCompactSpace
-- compact-complement: contractible = true
example : ContractibleSpace TopologyByExample.CompactComplement :=
    TopologyByExample.HomotopyMore.compactComplement
-- compact-complement: developable = true
example : TopologyByExample.Develop.Developable TopologyByExample.CompactComplement :=
    TopologyByExample.Develop.compactComplement
-- compact-complement: embedded-arc-connected = true
example : TopologyByExample.ArcConnectedSpace TopologyByExample.CompactComplement :=
    TopologyByExample.EmbeddedArcs.compactComplement
-- compact-complement: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactComplement) :=
    TopologyByExample.CompactComplement.not_fixedPointProperty
-- compact-complement: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactComplement) :=
    TopologyByExample.TailCleanupMainClosures.compactComplement_not_hasCountableDispersionSet
-- compact-complement: homogeneous = true
example : TopologyByExample.HomogeneousSpace TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.homogeneous
-- compact-complement: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.instPreirreducibleSpace
-- compact-complement: k3-space = false
example : ¬(TopologyByExample.CompactTests.KThree TopologyByExample.CompactComplement) :=
    TopologyByExample.CompactTests.complement_not_three
-- compact-complement: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.locallyInjectivelyPathConnectedSpace
-- compact-complement: locally-compact = true
example : LocallyCompactSpace TopologyByExample.CompactComplement :=
    TopologyByExample.LocalMore.compact_complement
-- compact-complement: locally-embedded-arc-connected = false
example : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactComplement) :=
    TopologyByExample.EmbeddedArcs.compactComplement_local
-- compact-complement: rothberger = false
example : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.CompactComplement) :=
    TopologyByExample.CoverGames.compact_complement
-- compact-complement: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CompactComplement)) :=
    TopologyByExample.CompactComplement.not_not_isMeagre_univ
-- compact-complement: second-countable = true
example : SecondCountableTopology TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.instSecondCountableTopology
-- compact-complement: t1 = true
example : T1Space TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.instT1Space
-- compact-complement: ultraconnected = false
example : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CompactComplement) :=
    TopologyByExample.CompactComplement.not_ultraconnectedSpace
-- Result compact-complement/closed-sets: The closed sets
noncomputable example := @TopologyByExample.CompactComplement.isClosed_iff
assert_standard_axioms TopologyByExample.CompactComplement.isClosed_iff
-- Result compact-complement/sequences-tending-to-infinity: Sequences that go off to infinity converge to every point
noncomputable example := @TopologyByExample.CompactComplement.tendsto_atTop_nhds_of_tendsto_cocompact
assert_standard_axioms TopologyByExample.CompactComplement.tendsto_atTop_nhds_of_tendsto_cocompact
-- Result compact-complement/open-sets-path-connected: Every nonempty open set is path connected
noncomputable example := @TopologyByExample.CompactComplement.isPathConnected_of_isOpen
assert_standard_axioms TopologyByExample.CompactComplement.isPathConnected_of_isOpen
-- Condition nonempty of compact-complement
example : Nonempty TopologyByExample.CompactComplement :=
    inferInstance
-- compact-supercontinuum-star
noncomputable example : TopologicalSpace TopologyByExample.CompactSupercontinuumStar.Space := inferInstance
-- compact-supercontinuum-star: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster5MainClosures.CompactSupercontinuumStarClosures.mk_le_two_pow_continuum
-- compact-supercontinuum-star: connected = true
example : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space :=
    TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
-- compact-supercontinuum-star: density-at-most-c = false
example : ¬(TopologyByExample.Cardinals.density TopologyByExample.CompactSupercontinuumStar.Space ≤ Cardinal.continuum) :=
    TopologyByExample.CompactSupercontinuumStar.not_smallDensity
-- compact-supercontinuum-star: eberlein-compact = true
example : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
    TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
-- compact-supercontinuum-star: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactSupercontinuumStar.Space) :=
    TopologyByExample.MediumCluster5MainClosures.CompactSupercontinuumStarClosures.not_hasCountableDispersionSet
-- compact-supercontinuum-star: hereditarily-paracompact = true
example : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
    TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
-- compact-supercontinuum-star: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.CompactSupercontinuumStar.Space :=
    TopologyByExample.MediumCluster5MainClosures.CompactSupercontinuumStarClosures.locallyInjectivelyPathConnectedSpace
-- compact-supercontinuum-star: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) :=
    TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
-- Condition nonempty of compact-supercontinuum-star
example : Nonempty TopologyByExample.CompactSupercontinuumStar.Space :=
    TopologyByExample.CompactSupercontinuumStar.nonempty
-- Condition nontrivial of compact-supercontinuum-star
example : Nontrivial TopologyByExample.CompactSupercontinuumStar.Space :=
    TopologyByExample.CompactSupercontinuumStar.nontrivial
-- convergent-rows
noncomputable example : TopologicalSpace TopologyByExample.ConvergentRows.Point := inferInstance
-- convergent-rows: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ConvergentRows.Point) :=
    TopologyByExample.TailCleanupMainClosures.convergentRows_not_biconnectedSpace
-- convergent-rows: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.ConvergentRows.Point :=
    inferInstance
-- convergent-rows: compact = true
example : CompactSpace TopologyByExample.ConvergentRows.Point :=
    inferInstance
-- convergent-rows: countable = true
example : Countable TopologyByExample.ConvergentRows.Point :=
    inferInstance
-- convergent-rows: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.ConvergentRows.Point :=
    inferInstance
-- convergent-rows: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.ConvergentRows.Point) :=
    TopologyByExample.ConvergentRows.not_locallyCompactSpace
-- convergent-rows: second-countable = true
example : SecondCountableTopology TopologyByExample.ConvergentRows.Point :=
    inferInstance
-- convergent-rows: t1 = true
example : T1Space TopologyByExample.ConvergentRows.Point :=
    inferInstance
-- Condition nonempty of convergent-rows
example : Nonempty TopologyByExample.ConvergentRows.Point :=
    inferInstance
-- Condition nontrivial of convergent-rows
example : Nontrivial TopologyByExample.ConvergentRows.Point :=
    inferInstance
-- countable-deletion-apex
noncomputable example : TopologicalSpace TopologyByExample.CountableDeletionApex := inferInstance
-- countable-deletion-apex: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.CountableDeletionApex :=
    TopologyByExample.CountableDeletionApex.anticompactSpace
-- countable-deletion-apex: cardinality-c = true
example : Cardinal.mk TopologyByExample.CountableDeletionApex = Cardinal.continuum :=
    TopologyByExample.CountableDeletionApex.cardinal
-- countable-deletion-apex: countable-sets-closed = true
example : TopologyByExample.CountableSetsClosed TopologyByExample.CountableDeletionApex :=
    TopologyByExample.CountableDeletionApex.countableSetsClosed
-- countable-deletion-apex: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_countablyTightSpace
-- countable-deletion-apex: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_countablyMetacompactSpace
-- countable-deletion-apex: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.CountableDeletionApex :=
    TopologyByExample.CountableDeletionApex.fixedPointProperty
-- countable-deletion-apex: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.CountableDeletionApex :=
    TopologyByExample.CountableDeletionApex.hasDispersionPoint
-- countable-deletion-apex: hereditarily-lindelof = true
example : HereditarilyLindelofSpace TopologyByExample.CountableDeletionApex :=
    TopologyByExample.CountableDeletionApex.hereditarilyLindelofSpace
-- countable-deletion-apex: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_homogeneousSpace
-- countable-deletion-apex: hyperconnected = false
example : ¬(PreirreducibleSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_preirreducibleSpace
-- countable-deletion-apex: limit-point-compact = false
example : ¬(∀ s : Set TopologyByExample.CountableDeletionApex, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.CountableDeletionApex.not_limitPointCompact
-- countable-deletion-apex: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_locallyConnectedSpace
-- countable-deletion-apex: p-space = false
example : ¬(TopologyByExample.PSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_pSpace
-- countable-deletion-apex: radial = false
example : ¬(TopologyByExample.RadialSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_radialSpace
-- countable-deletion-apex: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_rigidSpace
-- countable-deletion-apex: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_semiregularSpace
-- countable-deletion-apex: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_separableSpace
-- countable-deletion-apex: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.CountableDeletionApex :=
    TopologyByExample.CountableDeletionApex.stronglyConnectedSpace
-- countable-deletion-apex: t2 = false
example : ¬(T2Space TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_t2Space
-- Condition nonempty of countable-deletion-apex
example : Nonempty TopologyByExample.CountableDeletionApex :=
    inferInstance
-- Condition nontrivial of countable-deletion-apex
example : Nontrivial TopologyByExample.CountableDeletionApex :=
    inferInstance
-- countable-power-long-ray
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.LongRay) := inferInstance
-- countable-power-long-ray: locally-simply-connected = true
example : TopologyByExample.LocalHomotopy.LocalSimple ((ℕ → TopologyByExample.LongRay)) :=
    TopologyByExample.LocalHomotopy.longRay_power_local
-- countable-power-long-ray: semilocally-contractible = false
example : ¬(TopologyByExample.LocalHomotopy.SemiContractible ((ℕ → TopologyByExample.LongRay))) :=
    TopologyByExample.LocalHomotopy.longRay_power_not_semi
-- countable-power-long-ray: weakly-contractible = true
example : TopologyByExample.LocalHomotopy.WeakContractible ((ℕ → TopologyByExample.LongRay)) :=
    TopologyByExample.LocalHomotopy.longRay_power_weak
-- Condition nonempty of countable-power-long-ray
example : Nonempty (ℕ → TopologyByExample.LongRay) :=
    inferInstance
-- Condition nontrivial of countable-power-long-ray
example : Nontrivial (ℕ → TopologyByExample.LongRay) :=
    inferInstance
-- countable-power-real-cofinite-fan
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan) := inferInstance
-- countable-power-real-cofinite-fan: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan)) :=
    TopologyByExample.CorePowerTransfers.RealCofiniteFan.not_countablyTightSpace_pi_nat
-- countable-power-real-cofinite-fan: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan)) :=
    TopologyByExample.CorePowerTransfers.RealCofiniteFan.not_frechetUrysohnSpace_pi_nat
-- countable-power-real-cofinite-fan: sequential = false
example : ¬(SequentialSpace (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan)) :=
    TopologyByExample.CorePowerTransfers.RealCofiniteFan.not_sequentialSpace_pi_nat
-- countable-power-real-cofinite-fan: countable-chain-condition = false
example : ¬(∀ S : Set (Set (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.FanProduct.cellularity_power))
-- countable-power-real-cofinite-fan: countable-extent = false
example : ¬(∀ s : Set (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.FanProduct.extent_power))
-- countable-power-real-cofinite-fan: gdelta-points = false
example : ¬(∀ x : (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan), IsGδ ({x} : Set (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.FanProduct.pseudocharacter_power)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- countable-power-real-cofinite-fan: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan)) :=
    mt TopologyByExample.Cardinals.weight_le_continuum_iff.mpr (not_le_of_gt (TopologyByExample.Cardinals.Standard.continuum_lt_dominatingReal.trans_le (TopologyByExample.Cardinals.Standard.FanProduct.character_power.trans (TopologyByExample.Cardinals.character_le_weight _))))
-- countable-power-real-cofinite-fan: first-countable = false
example : ¬(FirstCountableTopology (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans TopologyByExample.Cardinals.Standard.continuum_lt_dominatingReal) TopologyByExample.Cardinals.Standard.FanProduct.character_power))
-- countable-power-real-cofinite-fan: countable-pi-character = true
example : TopologyByExample.CountablePiCharacter (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.FanProduct.piCharacter_power (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- Condition nonempty of countable-power-real-cofinite-fan
example : Nonempty (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
    inferInstance
-- countable-two-level-space
noncomputable example : TopologicalSpace TopologyByExample.TwoTops.CountableCrown := inferInstance
-- countable-two-level-space: abelian-fundamental-group = false
example : ¬(TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.TwoTops.CountableCrown) :=
    TopologyByExample.TwoTops.not_abelian
-- countable-two-level-space: countably-infinite = true
example : Cardinal.mk TopologyByExample.TwoTops.CountableCrown = Cardinal.aleph0 :=
    TopologyByExample.TwoTops.countablyInfinite
-- countable-two-level-space: finite-cantor-bendixson-rank = true
example : TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.TwoTops.CountableCrown :=
    TopologyByExample.TwoTops.rank
-- countable-two-level-space: finitely-generated-fundamental-group = false
example : ¬(TopologyByExample.FinitelyGeneratedFundamentalGroupSpace TopologyByExample.TwoTops.CountableCrown) :=
    TopologyByExample.TwoTops.not_fg
-- countable-two-level-space: finitely-generated-homology = false
example : ¬(TopologyByExample.FinitelyGeneratedHomologySpace TopologyByExample.TwoTops.CountableCrown) :=
    TopologyByExample.TwoTops.not_fgHomology
-- countable-two-level-space: locally-finite = true
example : TopologyByExample.LocallyFiniteSpace TopologyByExample.TwoTops.CountableCrown :=
    TopologyByExample.TwoTops.locallyFinite
-- countable-two-level-space: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.TwoTops.CountableCrown :=
    TopologyByExample.TwoTops.pathConnected
-- countable-two-level-space: toronto = false
example : ¬(TopologyByExample.TorontoSpace TopologyByExample.TwoTops.CountableCrown) :=
    TopologyByExample.TwoTops.not_toronto
-- Condition nonempty of countable-two-level-space
example : Nonempty TopologyByExample.TwoTops.CountableCrown :=
    inferInstance
-- Condition nontrivial of countable-two-level-space
example : Nontrivial TopologyByExample.TwoTops.CountableCrown :=
    inferInstance
-- deleted-corkscrew-bernstein-space
noncomputable example : TopologicalSpace TopologyByExample.DeletedCorkscrewBernsteinSpace := inferInstance
-- deleted-corkscrew-bernstein-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.DeletedCorkscrewBernsteinSpace = Cardinal.continuum :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.cardinal_eq_continuum
-- deleted-corkscrew-bernstein-space: completely-regular = false
example : ¬(CompletelyRegularSpace TopologyByExample.DeletedCorkscrewBernsteinSpace) :=
    TopologyByExample.DeletedCorkscrewBernsteinSpace.not_completelyRegularSpace
-- deleted-corkscrew-bernstein-space: connected = true
example : PreconnectedSpace TopologyByExample.DeletedCorkscrewBernsteinSpace :=
    inferInstance
-- deleted-corkscrew-bernstein-space: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.DeletedCorkscrewBernsteinSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.not_ccc
-- deleted-corkscrew-bernstein-space: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DeletedCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.not_countablyTightSpace
-- deleted-corkscrew-bernstein-space: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.DeletedCorkscrewBernsteinSpace :=
    TopologyByExample.DeletedCorkscrewBernsteinSpace.countablyMetacompactSpace
-- deleted-corkscrew-bernstein-space: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.not_countablyParacompactSpace
-- deleted-corkscrew-bernstein-space: functionally-hausdorff = true
example : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedCorkscrewBernsteinSpace :=
    TopologyByExample.DeletedCorkscrewBernsteinSpace.functionallyHausdorffSpace
-- deleted-corkscrew-bernstein-space: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DeletedCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.not_hasCountableDispersionSet
-- deleted-corkscrew-bernstein-space: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.DeletedCorkscrewBernsteinSpace :=
    inferInstance
-- deleted-corkscrew-bernstein-space: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DeletedCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.not_metacompactSpace
-- deleted-corkscrew-bernstein-space: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.not_pseudocompactSpace
-- deleted-corkscrew-bernstein-space: regular = true
example : RegularSpace TopologyByExample.DeletedCorkscrewBernsteinSpace :=
    TopologyByExample.DeletedCorkscrewBernsteinSpace.regularSpace
-- deleted-corkscrew-bernstein-space: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.DeletedCorkscrewBernsteinSpace)) :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.not_secondCategory
-- deleted-corkscrew-bernstein-space: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DeletedCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.not_sequentiallyDiscreteSpace
-- deleted-corkscrew-bernstein-space: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DeletedCorkscrewBernsteinSpace :=
    TopologyByExample.DeletedCorkscrewBernsteinSpace.totallyPathDisconnectedSpace
-- Condition nonempty of deleted-corkscrew-bernstein-space
example : Nonempty TopologyByExample.DeletedCorkscrewBernsteinSpace :=
    inferInstance
-- Condition nontrivial of deleted-corkscrew-bernstein-space
example : Nontrivial TopologyByExample.DeletedCorkscrewBernsteinSpace :=
    inferInstance
-- deleted-dieudonne-plank
noncomputable example : TopologicalSpace TopologyByExample.DeletedDieudonnePlank := inferInstance
-- deleted-dieudonne-plank: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.DeletedDieudonnePlank = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- deleted-dieudonne-plank: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.DeletedDieudonnePlank ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- deleted-dieudonne-plank: cardinality-at-most-c = true
example : Cardinal.mk TopologyByExample.DeletedDieudonnePlank ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- Case 1 of deleted-dieudonne-plank/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.DeletedDieudonnePlank = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- Case 2 of deleted-dieudonne-plank/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.DeletedDieudonnePlank = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- Case 1 of deleted-dieudonne-plank/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.DeletedDieudonnePlank < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- Case 2 of deleted-dieudonne-plank/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.DeletedDieudonnePlank < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- deleted-dieudonne-plank: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.DeletedDieudonnePlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.DeletedDieudonnePlank.not_countableChainCondition
-- deleted-dieudonne-plank: countable-extent = false
example : ¬(∀ s : Set TopologyByExample.DeletedDieudonnePlank, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.DeletedDieudonnePlank.not_countableExtent
-- deleted-dieudonne-plank: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.TailCleanupMainClosures.deletedDieudonnePlank_not_countablyTightSpace
-- deleted-dieudonne-plank: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_countablyParacompactSpace
-- deleted-dieudonne-plank: k1-space = false
example : ¬(CompactlyCoherentSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.CompactTests.deleted
-- deleted-dieudonne-plank: locally-orderable = true
example : TopologyByExample.LocallyOrderableSpace TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.LocalMore.dieudonne
-- deleted-dieudonne-plank: metacompact = true
example : TopologyByExample.MetacompactSpace TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.DeletedDieudonnePlank.metacompactSpace
-- deleted-dieudonne-plank: normal = false
example : ¬(NormalSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_normalSpace
-- deleted-dieudonne-plank: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_pseudocompactSpace
-- deleted-dieudonne-plank: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.DeletedDieudonnePlank.scatteredSpace
-- deleted-dieudonne-plank: sequential = false
example : ¬(SequentialSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_sequentialSpace
-- deleted-dieudonne-plank: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_sequentiallyDiscreteSpace
-- deleted-dieudonne-plank: strongly-kc = true
example : TopologyByExample.StronglyKCSpace TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.DeletedDieudonnePlank.stronglyKC
-- deleted-dieudonne-plank: weakly-lindelof = true
example : TopologyByExample.WeaklyLindelofSpace TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.WeaklyLindelofSpace.deleted_plank TopologyByExample.Fortissimo.point
-- deleted-dieudonne-plank: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_weaklyLocallyCompactSpace
-- deleted-dieudonne-plank: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.DeletedDieudonnePlank.weightAtMostContinuum
-- deleted-dieudonne-plank: well-based = true
example : TopologyByExample.RadialMore.WellBased TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.RadialMore.deletedD
-- deleted-dieudonne-plank: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.DeletedDieudonnePlank.zeroDimensionalSpace
-- deleted-dieudonne-plank: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.DeletedDieudonnePlank) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_deletedDieudonne))
-- Result deleted-dieudonne-plank/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.deletedDieudonne
assert_standard_axioms TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- Condition nonempty of deleted-dieudonne-plank
example : Nonempty TopologyByExample.DeletedDieudonnePlank :=
    inferInstance
-- deleted-rational-bernstein-niemytzki-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew := inferInstance
-- deleted-rational-bernstein-niemytzki-corkscrew: cardinality-c = true
example : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew = Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.deletedRatNiemytzkiCorkscrew_cardinality_c
-- deleted-rational-bernstein-niemytzki-corkscrew: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.OpenProblemSpacesMainClosures.deletedRatNiemytzkiCorkscrew_closedDiscreteContinuum
-- deleted-rational-bernstein-niemytzki-corkscrew: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew) :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5970.not_compactOpenHomeoGroup
-- deleted-rational-bernstein-niemytzki-corkscrew: completely-regular = false
example : ¬(CompletelyRegularSpace TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew) :=
    TopologyByExample.OpenProblemFrontierSpaces.deletedRatNiemytzkiCorkscrew_not_completelyRegular
-- deleted-rational-bernstein-niemytzki-corkscrew: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew :=
    TopologyByExample.S2MillerRefinements.DeletedRatNiemytzkiCorkscrew.countablyMetacompactSpace
-- deleted-rational-bernstein-niemytzki-corkscrew: first-countable = true
example : FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew :=
    TopologyByExample.OpenProblemFrontierSpaces.deletedRatNiemytzkiCorkscrew_firstCountable
-- deleted-rational-bernstein-niemytzki-corkscrew: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew) :=
    TopologyByExample.OpenProblemSpacesMainClosures.deletedRatNiemytzkiCorkscrew_not_pseudocompact
-- deleted-rational-bernstein-niemytzki-corkscrew: regular = true
example : RegularSpace TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew :=
    inferInstance
-- deleted-rational-bernstein-niemytzki-corkscrew: scattered = false
example : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew) :=
    TopologyByExample.ScatteredGaps.corkscrew
-- deleted-rational-bernstein-niemytzki-corkscrew: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew)) :=
    TopologyByExample.OpenProblemSpacesMainClosures.deletedRatNiemytzkiCorkscrew_not_secondCategory
-- deleted-rational-bernstein-niemytzki-corkscrew: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew :=
    inferInstance
-- deleted-rational-bernstein-niemytzki-corkscrew: t2 = true
example : T2Space TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew :=
    inferInstance
-- deleted-rational-bernstein-niemytzki-corkscrew: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew :=
    TopologyByExample.CorkscrewFunctions.deleted_totallySeparated
-- Condition nonempty of deleted-rational-bernstein-niemytzki-corkscrew
example : Nonempty TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew :=
    by nonempty_of_literal (TopologyByExample.OpenProblemFrontierSpaces.deletedRatNiemytzkiCorkscrew_not_completelyRegular)
-- disjoint-cubes
noncomputable example : TopologicalSpace TopologyByExample.DisjointCubes := inferInstance
-- disjoint-cubes: compact = false
example : ¬(CompactSpace TopologyByExample.DisjointCubes) :=
    TopologyByExample.DisjointCubes.not_compactSpace
-- disjoint-cubes: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes :=
    TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
-- disjoint-cubes: connected = false
example : ¬(PreconnectedSpace TopologyByExample.DisjointCubes) :=
    TopologyByExample.DisjointCubes.not_preconnectedSpace
-- disjoint-cubes: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) :=
    TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
-- disjoint-cubes: countable-dimensional = true
example : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes :=
    TopologyByExample.DisjointCubes.countableDimensionalSpace
-- disjoint-cubes: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.DisjointCubes :=
    TopologyByExample.CWComplexes.disjointCubes_cw
-- disjoint-cubes: embeddable-in-real-line = false
example : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) :=
    TopologyByExample.DisjointCubes.not_embeddableInRealLine
-- disjoint-cubes: finite-dimensional = false
example : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) :=
    TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
-- disjoint-cubes: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes) :=
    TopologyByExample.DisjointCubes.not_hasCountableDispersionSet
-- disjoint-cubes: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) :=
    TopologyByExample.DisjointCubes.not_hasIsolatedPoint
-- disjoint-cubes: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DisjointCubes) :=
    TopologyByExample.DisjointCubes.not_homogeneousSpace
-- disjoint-cubes: locally-compact = true
example : LocallyCompactSpace TopologyByExample.DisjointCubes :=
    TopologyByExample.DisjointCubes.locallyCompactSpace
-- disjoint-cubes: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.DisjointCubes :=
    TopologyByExample.DisjointCubes.locallyConnectedSpace
-- disjoint-cubes: punctiform = false
example : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes) :=
    TopologyByExample.DisjointCubes.not_punctiformSpace
-- disjoint-cubes: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes) :=
    TopologyByExample.DisjointCubes.not_rigidSpace
-- disjoint-cubes: second-countable = true
example : SecondCountableTopology TopologyByExample.DisjointCubes :=
    TopologyByExample.DisjointCubes.secondCountableTopology
-- disjoint-cubes: t2 = true
example : T2Space TopologyByExample.DisjointCubes :=
    TopologyByExample.DisjointCubes.t2Space
-- Condition nonempty of disjoint-cubes
example : Nonempty TopologyByExample.DisjointCubes :=
    inferInstance
-- Condition nontrivial of disjoint-cubes
example : Nontrivial TopologyByExample.DisjointCubes :=
    inferInstance
-- dispersion-tail-one-point-nat
noncomputable example : TopologicalSpace TopologyByExample.DispersionTailOnePointNat := inferInstance
-- dispersion-tail-one-point-nat: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.DispersionTailOnePointNat) :=
    TopologyByExample.MediumCluster10.dispersionTailOnePointNat_not_coherentSpace
-- dispersion-tail-one-point-nat: compact = true
example : CompactSpace TopologyByExample.DispersionTailOnePointNat :=
    TopologyByExample.DispersionTailOnePointNat.compactSpace
-- dispersion-tail-one-point-nat: countable = true
example : Countable TopologyByExample.DispersionTailOnePointNat :=
    TopologyByExample.DispersionCardinality.tailOnePointNat_countable
-- dispersion-tail-one-point-nat: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionTailOnePointNat :=
    TopologyByExample.DispersionTailOnePointNat.hasDispersionPoint
-- dispersion-tail-one-point-nat: locally-compact = false
example : ¬(LocallyCompactSpace TopologyByExample.DispersionTailOnePointNat) :=
    TopologyByExample.MediumCluster10.dispersionTailOnePointNat_not_locallyCompactSpace
-- dispersion-tail-one-point-nat: path-connected = false
example : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionTailOnePointNat) :=
    TopologyByExample.DispersionTailOnePointNat.not_pathPreconnectedSpace
-- dispersion-tail-one-point-nat: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.DispersionTailOnePointNat :=
    TopologyByExample.DispersionTailOnePointNat.scatteredSpace
-- dispersion-tail-one-point-nat: second-countable = true
example : SecondCountableTopology TopologyByExample.DispersionTailOnePointNat :=
    TopologyByExample.MediumCluster10.dispersionTailOnePointNat_secondCountableTopology
-- dispersion-tail-one-point-nat: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DispersionTailOnePointNat) :=
    TopologyByExample.MediumCluster10.dispersionTailOnePointNat_not_semiregularSpace
-- dispersion-tail-one-point-nat: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionTailOnePointNat :=
    TopologyByExample.DispersionTailOnePointNat.stronglyConnectedSpace
-- Condition nonempty of dispersion-tail-one-point-nat
example : Nonempty TopologyByExample.DispersionTailOnePointNat :=
    inferInstance
-- Condition nontrivial of dispersion-tail-one-point-nat
example : Nontrivial TopologyByExample.DispersionTailOnePointNat :=
    inferInstance
-- doubled-bridge-point
noncomputable example : TopologicalSpace TopologyByExample.DoubledBridgePoint := inferInstance
-- doubled-bridge-point: baire = false
example : ¬(BaireSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.DoubledBridgePoint.not_baireSpace
-- doubled-bridge-point: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.DoubledBridgePoint :=
    inferInstance
-- doubled-bridge-point: cardinality-c = true
example : Cardinal.mk TopologyByExample.DoubledBridgePoint = Cardinal.continuum :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_cardinality_c
-- doubled-bridge-point: compact = false
example : ¬(CompactSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.DoubledBridgePoint.not_compactSpace
-- doubled-bridge-point: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.DoubledBridgePoint :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_countablyTightSpace
-- doubled-bridge-point: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.DoubledBridgePoint.not_firstCountableTopology
-- doubled-bridge-point: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.DoubledBridgePoint :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_hasCountableDispersionSet
-- doubled-bridge-point: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.DoubledBridgePoint.not_hasDispersionPoint
-- doubled-bridge-point: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.DoubledBridgePoint.not_homogeneousSpace
-- doubled-bridge-point: kc-square = true
example : TopologyByExample.KCSquare TopologyByExample.DoubledBridgePoint :=
    TopologyByExample.DoubledBridgePoint.kcSquare
-- doubled-bridge-point: lindelof = false
example : ¬(LindelofSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_not_lindelofSpace
-- doubled-bridge-point: paracompact = true
example : ParacompactSpace TopologyByExample.DoubledBridgePoint :=
    inferInstance
-- doubled-bridge-point: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_not_pseudocompactSpace
-- doubled-bridge-point: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.DoubledBridgePoint)) :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_not_secondCategory
-- doubled-bridge-point: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_not_semiregularSpace
-- doubled-bridge-point: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.DoubledBridgePoint.not_separableSpace
-- doubled-bridge-point: sequential = false
example : ¬(SequentialSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_not_sequentialSpace
-- doubled-bridge-point: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_not_sequentiallyDiscreteSpace
-- doubled-bridge-point: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.DoubledBridgePoint.not_stronglyConnectedSpace
-- doubled-bridge-point: t2 = false
example : ¬(T2Space TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.DoubledBridgePoint.not_t2Space
-- doubled-bridge-point: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_not_weaklyLocallyCompactSpace
-- Condition nonempty of doubled-bridge-point
example : Nonempty TopologyByExample.DoubledBridgePoint :=
    inferInstance
-- Condition nontrivial of doubled-bridge-point
example : Nontrivial TopologyByExample.DoubledBridgePoint :=
    inferInstance
-- duplicate-coded-cylinder-space
noncomputable example : TopologicalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) := inferInstance
-- Condition nonempty of duplicate-coded-cylinder-space
example : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of duplicate-coded-cylinder-space
example : Nontrivial (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- efimov-non-tight-ord-ad-prod-zd
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond) := inferInstance
-- efimov-non-tight-ord-ad-prod-zd: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.compactSpace
-- efimov-non-tight-ord-ad-prod-zd: completely-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.not_completelyNormalSpace
-- efimov-non-tight-ord-ad-prod-zd: contains-beta-nat = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.not_containsBetaNat
-- efimov-non-tight-ord-ad-prod-zd: countable-chain-condition = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.not_ccc
-- efimov-non-tight-ord-ad-prod-zd: countable-tightness = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.not_countablyTightSpace
-- efimov-non-tight-ord-ad-prod-zd: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.not_hasNontrivialConvergentSequence
-- efimov-non-tight-ord-ad-prod-zd: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.t2Space
-- efimov-non-tight-ord-ad-prod-zd: weight-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.not_weightAtMostContinuum
-- efimov-non-tight-ord-ad-prod-zd: zero-dimensional = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.zeroDimensionalSpace
-- Condition nonempty of efimov-non-tight-ord-ad-prod-zd
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.nonempty
-- Condition nontrivial of efimov-non-tight-ord-ad-prod-zd
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.nontrivial
-- efimov-non-tight-ord-prod-conn
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond) := inferInstance
-- efimov-non-tight-ord-prod-conn: cardinality-at-most-c = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.EfimovNonTightOrdProdConn.not_cardinalityAtMostContinuum
-- efimov-non-tight-ord-prod-conn: compact = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdProdConn.compactSpace
-- efimov-non-tight-ord-prod-conn: completely-normal = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdProdConn.not_completelyNormalSpace
-- efimov-non-tight-ord-prod-conn: connected = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdProdConn.not_preconnectedSpace
-- efimov-non-tight-ord-prod-conn: contains-beta-nat = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdProdConn.not_containsBetaNat
-- efimov-non-tight-ord-prod-conn: countable-chain-condition = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.EfimovNonTightOrdProdConn.not_ccc
-- efimov-non-tight-ord-prod-conn: countable-tightness = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdProdConn.not_countablyTightSpace
-- efimov-non-tight-ord-prod-conn: has-nontrivial-convergent-sequence = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdProdConn.not_hasNontrivialConvergentSequence
-- efimov-non-tight-ord-prod-conn: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdProdConn.t2Space
-- efimov-non-tight-ord-prod-conn: weight-at-most-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdProdConn.weightAtMostContinuum
-- efimov-non-tight-ord-prod-conn: zero-dimensional = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdProdConn.not_zeroDimensionalSpace
-- Condition nonempty of efimov-non-tight-ord-prod-conn
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdProdConn.nonempty
-- Condition nontrivial of efimov-non-tight-ord-prod-conn
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdProdConn.nontrivial
-- either-or
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
-- either-or: almost-discrete = true
example : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
    TopologyByExample.EitherOr.almost
-- either-or: coherent = true
example : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
    TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
-- either-or: d-space = true
example : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
    TopologyByExample.DomainTheorySeedValues.eitherOr_dSpace
-- either-or: noetherian = false
example : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
    TopologyByExample.DomainTheorySeedValues.eitherOr_not_noetherianSpace
-- Result either-or/interval-description: The either–or topology on $[-1, 1]$
noncomputable example := @TopologyByExample.nonempty_homeomorph_eitherOrTopology
assert_standard_axioms TopologyByExample.nonempty_homeomorph_eitherOrTopology
-- erdos-norm-extension
noncomputable example : TopologicalSpace TopologyByExample.ErdosNormExtension := inferInstance
-- erdos-norm-extension: cardinality-c = true
example : Cardinal.mk TopologyByExample.ErdosNormExtension = Cardinal.continuum :=
    TopologyByExample.ErdosNormExtension.cardinalityContinuum
-- erdos-norm-extension: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ErdosNormExtension) :=
    TopologyByExample.ErdosNormExtension.not_compactOpenHomeoGroup
-- erdos-norm-extension: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension :=
    inferInstance
-- erdos-norm-extension: second-countable = true
example : SecondCountableTopology TopologyByExample.ErdosNormExtension :=
    inferInstance
-- erdos-norm-extension: totally-disconnected = true
example : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension :=
    inferInstance
-- erdos-norm-extension: totally-separated = false
example : ¬(TotallySeparatedSpace TopologyByExample.ErdosNormExtension) :=
    TopologyByExample.ErdosNormExtension.not_totallySeparatedSpace
-- Result erdos-norm-extension/norm-graph: The norm graph preserves the topology
noncomputable example := @TopologyByExample.ErdosNormExtension.isEmbedding_embed
assert_standard_axioms TopologyByExample.ErdosNormExtension.isEmbedding_embed
-- Condition nonempty of erdos-norm-extension
example : Nonempty TopologyByExample.ErdosNormExtension :=
    inferInstance
-- erdos-space
noncomputable example : TopologicalSpace TopologyByExample.ErdosSpace := inferInstance
-- erdos-space: admits-topological-group-structure = true
example : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ErdosSpace :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
-- erdos-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.ErdosSpace = Cardinal.continuum :=
    TopologyByExample.ErdosSpace.cardinalityContinuum
-- erdos-space: compact-open-homeo-group = false
example : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ErdosSpace) :=
    TopologyByExample.ErdosSpace.not_compactOpenHomeoGroup
-- erdos-space: embeddable-in-euclidean-space = true
example : TopologyByExample.EuclideanEmbeddable TopologyByExample.ErdosSpace :=
    TopologyByExample.EuclideanEmbeddable.erdos
-- erdos-space: has-isolated-point = false
example : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ErdosSpace) :=
    TopologyByExample.ErdosSpace.not_hasIsolatedPoint
-- erdos-space: menger = false
example : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.ErdosSpace) :=
    TopologyByExample.MengerMore.erdos
-- erdos-space: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace :=
    inferInstance
-- erdos-space: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ErdosSpace)) :=
    TopologyByExample.ErdosSpace.not_secondCategory
-- erdos-space: second-countable = true
example : SecondCountableTopology TopologyByExample.ErdosSpace :=
    inferInstance
-- erdos-space: sigma-compact = false
example : ¬(SigmaCompactSpace TopologyByExample.ErdosSpace) :=
    TopologyByExample.ErdosSpace.not_sigmaCompactSpace
-- erdos-space: strongly-2-homogeneous = true
example : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.ErdosSpace :=
    TopologyByExample.ErdosSpace.stronglyTwoHomogeneousSpace
-- erdos-space: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.ErdosSpace :=
    inferInstance
-- erdos-space: zero-dimensional = false
example : ¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace) :=
    TopologyByExample.ErdosSpace.not_zeroDimensionalSpace
-- Result erdos-space/dimension-one: Small inductive dimension one
noncomputable example := @TopologyByExample.ErdosSpace.smallInductiveDimension_eq_one
assert_standard_axioms TopologyByExample.ErdosSpace.smallInductiveDimension_eq_one
-- Result erdos-space/hilbert-inclusion: Inclusion in real Hilbert sequence space
noncomputable example := @TopologyByExample.ErdosSpace.isometry_inclusion
assert_standard_axioms TopologyByExample.ErdosSpace.isometry_inclusion
-- Result erdos-space/spheres: Zero-dimensional metric spheres
noncomputable example := @TopologyByExample.ErdosSpace.sphere_zeroDimensional
assert_standard_axioms TopologyByExample.ErdosSpace.sphere_zeroDimensional
-- Condition nonempty of erdos-space
example : Nonempty TopologyByExample.ErdosSpace :=
    inferInstance
-- Condition nontrivial of erdos-space
example : Nontrivial TopologyByExample.ErdosSpace :=
    inferInstance
-- few-maps-limits
noncomputable example : TopologicalSpace TopologyByExample.FewMapsLimits.Space := inferInstance
-- few-maps-limits: connected-quasicomponents = false
example : ¬(TopologyByExample.ConnectedQuasicomponents TopologyByExample.FewMapsLimits.Space) :=
    TopologyByExample.FewMapsLimits.not_connectedQuasicomponents
-- few-maps-limits: countable-endomorphisms = true
example : TopologyByExample.CountableEndomorphisms TopologyByExample.FewMapsLimits.Space :=
    TopologyByExample.FewMapsLimits.countableMaps
-- few-maps-limits: cozero-complemented = false
example : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.FewMapsLimits.Space) :=
    TopologyByExample.FewMapsLimits.not_cozeroComplemented
-- few-maps-limits: f-space = false
example : ¬(TopologyByExample.FSpace TopologyByExample.FewMapsLimits.Space) :=
    TopologyByExample.FewMapsLimits.not_fSpace
-- few-maps-limits: has-nontrivial-convergent-sequence = false
example : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.FewMapsLimits.Space) :=
    TopologyByExample.FewMapsLimits.not_sequence
-- few-maps-limits: t1 = true
example : T1Space TopologyByExample.FewMapsLimits.Space :=
    inferInstance
-- Result few-maps-limits/blocks: Maps between the hyperconnected blocks
noncomputable example := @TopologyByExample.FewMapsLimits.classify_blocks
assert_standard_axioms TopologyByExample.FewMapsLimits.classify_blocks
-- Result few-maps-limits/thin: Infinite closed subsets
noncomputable example := @TopologyByExample.FewMapsLimits.thin
assert_standard_axioms TopologyByExample.FewMapsLimits.thin
-- Result few-maps-limits/cozero: Unions of positive blocks are cozero sets
noncomputable example := @TopologyByExample.FewMapsLimits.cozero_part
assert_standard_axioms TopologyByExample.FewMapsLimits.cozero_part
-- Condition nonempty of few-maps-limits
example : Nonempty TopologyByExample.FewMapsLimits.Space :=
    inferInstance
-- Condition nontrivial of few-maps-limits
example : Nontrivial TopologyByExample.FewMapsLimits.Space :=
    inferInstance
-- finite-erdos-star
noncomputable example : TopologicalSpace TopologyByExample.FiniteErdosStar.Space := inferInstance
-- finite-erdos-star: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.FiniteErdosStar.Space :=
    TopologyByExample.FiniteErdosStar.isCompletelyMetrizableSpace
-- finite-erdos-star: dim-at-most-one = false
example : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.FiniteErdosStar.Space) :=
    TopologyByExample.FiniteErdosStar.not_dimAtMostOne
-- finite-erdos-star: finite-dimensional = true
example : TopologyByExample.FiniteDimensionalSpace TopologyByExample.FiniteErdosStar.Space :=
    TopologyByExample.FiniteErdosStar.finiteDimensional
-- finite-erdos-star: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.FiniteErdosStar.Space :=
    TopologyByExample.FiniteErdosStar.fixedPointProperty
-- finite-erdos-star: has-dispersion-point = true
example : TopologyByExample.HasDispersionPoint TopologyByExample.FiniteErdosStar.Space :=
    TopologyByExample.FiniteErdosStar.hasDispersionPoint
-- finite-erdos-star: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.FiniteErdosStar.Space) :=
    TopologyByExample.FiniteErdosStar.not_rigid
-- finite-erdos-star: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.FiniteErdosStar.Space :=
    TopologyByExample.FiniteErdosStar.separableSpace
-- Condition nonempty of finite-erdos-star
example : Nonempty TopologyByExample.FiniteErdosStar.Space :=
    ⟨TopologyByExample.FiniteErdosStar.tip⟩
-- franklin-rajagopalan-power
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.FranklinRajagopalan) := inferInstance
-- franklin-rajagopalan-power: cardinality-c = true
example : Cardinal.mk (ℕ → TopologyByExample.FranklinRajagopalan) = Cardinal.continuum :=
    TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalanPower
-- franklin-rajagopalan-power: completely-normal = false
example : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace
-- Case 1 of franklin-rajagopalan-power/first-countable: tower-number-aleph-one → first-countable = true
example : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-power/first-countable: ~tower-number-aleph-one → first-countable = false
example : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan))) :=
    TopologyByExample.FranklinRajagopalanPower.not_firstCountableTopology_of_towerNumber_ne
-- franklin-rajagopalan-power: normal = true
example : NormalSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalanPower.instNormalSpace
-- Result franklin-rajagopalan-power/closures-in-compactification-power: Points outside the closure of a closed set in the power of the one-point compactification
noncomputable example := @TopologyByExample.FranklinRajagopalan.notMem_closure_image_of_isStationary
assert_standard_axioms TopologyByExample.FranklinRajagopalan.notMem_closure_image_of_isStationary
-- Condition nonempty of franklin-rajagopalan-power
example : Nonempty (ℕ → TopologyByExample.FranklinRajagopalan) :=
    inferInstance
-- franklin-rajagopalan-power-plus-compactification
noncomputable example : TopologicalSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence) := inferInstance
-- gap-grid
noncomputable example : TopologicalSpace TopologyByExample.Spaces.GapGrid.X := inferInstance
-- gap-grid: abelian-homeomorphism-group = true
example : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X :=
    TopologyByExample.Spaces.GapGrid.abelian
-- gap-grid: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X :=
    inferInstance
-- gap-grid: anticompact = false
example : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Spaces.GapGrid.X) :=
    TopologyByExample.MediumCluster10.gapGrid_not_anticompactSpace
-- gap-grid: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.Spaces.GapGrid.X :=
    TopologyByExample.MediumCluster10.gapGrid_coherentSpace
-- gap-grid: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.Spaces.GapGrid.X) :=
    TopologyByExample.MediumCluster10.gapGrid_not_completelyNormalSpace
-- gap-grid: countable = true
example : Countable TopologyByExample.Spaces.GapGrid.X :=
    inferInstance
-- gap-grid: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.Spaces.GapGrid.X :=
    TopologyByExample.Spaces.GapGrid.hyperconnected
-- gap-grid: t0 = true
example : T0Space TopologyByExample.Spaces.GapGrid.X :=
    TopologyByExample.Spaces.GapGrid.t0Space
-- gap-grid: t1 = false
example : ¬(T1Space TopologyByExample.Spaces.GapGrid.X) :=
    TopologyByExample.Spaces.GapGrid.not_t1
-- gap-grid: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.GapGrid.X :=
    TopologyByExample.MediumCluster10.gapGrid_ultraconnectedSpace
-- gap-grid: uniquely-homogeneous = true
example : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X :=
    TopologyByExample.Spaces.GapGrid.unique
-- hewitt-bernstein-tpd
noncomputable example : TopologicalSpace TopologyByExample.HewittBernsteinTPD.Space := inferInstance
-- hewitt-bernstein-tpd: cardinality-c = true
example : Cardinal.mk TopologyByExample.HewittBernsteinTPD.Space = Cardinal.continuum :=
    TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.cardinal_eq_continuum
-- hewitt-bernstein-tpd: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.HewittBernsteinTPD.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_ccc
-- hewitt-bernstein-tpd: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittBernsteinTPD.Space :=
    TopologyByExample.HewittBernsteinTPD.countablyMetacompactSpace
-- hewitt-bernstein-tpd: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_countablyParacompactSpace
-- hewitt-bernstein-tpd: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.HewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_frechetUrysohnSpace
-- hewitt-bernstein-tpd: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_hasCountableDispersionSet
-- hewitt-bernstein-tpd: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space :=
    TopologyByExample.HewittBernsteinTPD.locallyConnectedSpace
-- hewitt-bernstein-tpd: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_metacompactSpace
-- hewitt-bernstein-tpd: regular = true
example : RegularSpace TopologyByExample.HewittBernsteinTPD.Space :=
    TopologyByExample.HewittBernsteinTPD.regularSpace
-- hewitt-bernstein-tpd: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittBernsteinTPD.Space)) :=
    TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_secondCategory
-- hewitt-bernstein-tpd: sequential = true
example : SequentialSpace TopologyByExample.HewittBernsteinTPD.Space :=
    TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.sequentialSpace
-- hewitt-bernstein-tpd: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space :=
    TopologyByExample.HewittBernsteinTPD.stronglyConnectedSpace
-- hewitt-bernstein-tpd: subsingleton = false
example : ¬(Subsingleton TopologyByExample.HewittBernsteinTPD.Space) :=
    TopologyByExample.HewittBernsteinTPD.not_subsingleton
-- hewitt-bernstein-tpd: totally-path-disconnected = true
example : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space :=
    TopologyByExample.HewittBernsteinTPD.totallyPathDisconnectedSpace
-- Condition nonempty of hewitt-bernstein-tpd
example : Nonempty TopologyByExample.HewittBernsteinTPD.Space :=
    inferInstance
-- Condition nontrivial of hewitt-bernstein-tpd
example : Nontrivial TopologyByExample.HewittBernsteinTPD.Space :=
    inferInstance
-- hewitt-condensed-bernstein-niemytzki
noncomputable example : TopologicalSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space := inferInstance
-- hewitt-condensed-bernstein-niemytzki: cardinality-c = true
example : Cardinal.mk TopologyByExample.HewittCondensedBernsteinNiemytzki.Space = Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinNiemytzki_card_eq
-- hewitt-condensed-bernstein-niemytzki: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.HewittCondensedBernsteinNiemytzki.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinNiemytzki_not_ccc
-- hewitt-condensed-bernstein-niemytzki: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space :=
    TopologyByExample.HewittCondensedBernsteinNiemytzki.countablyMetacompactSpace
-- hewitt-condensed-bernstein-niemytzki: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinNiemytzki_not_countablyParacompactSpace
-- hewitt-condensed-bernstein-niemytzki: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinNiemytzki_not_frechetUrysohnSpace
-- hewitt-condensed-bernstein-niemytzki: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittCondensedBernsteinNiemytzki.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinNiemytzki_not_hasCountableDispersionSet
-- hewitt-condensed-bernstein-niemytzki: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space :=
    TopologyByExample.HewittCondensedBernsteinNiemytzki.locallyPathConnectedSpace
-- hewitt-condensed-bernstein-niemytzki: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinNiemytzki_not_metacompactSpace
-- hewitt-condensed-bernstein-niemytzki: regular = true
example : RegularSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space :=
    TopologyByExample.HewittCondensedBernsteinNiemytzki.regularSpace
-- hewitt-condensed-bernstein-niemytzki: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittCondensedBernsteinNiemytzki.Space)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinNiemytzki_not_secondCategory
-- hewitt-condensed-bernstein-niemytzki: sequential = true
example : SequentialSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinNiemytzki_sequentialSpace
-- hewitt-condensed-bernstein-niemytzki: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space :=
    TopologyByExample.HewittCondensedBernsteinNiemytzki.stronglyConnectedSpace
-- hewitt-condensed-bernstein-niemytzki: subsingleton = false
example : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinNiemytzki.Space) :=
    TopologyByExample.HewittCondensedBernsteinNiemytzki.not_subsingleton
-- hewitt-condensed-bernstein-niemytzki: t2 = true
example : T2Space TopologyByExample.HewittCondensedBernsteinNiemytzki.Space :=
    TopologyByExample.HewittCondensedBernsteinNiemytzki.t2Space
-- Condition nonempty of hewitt-condensed-bernstein-niemytzki
example : Nonempty TopologyByExample.HewittCondensedBernsteinNiemytzki.Space :=
    inferInstance
-- Condition nontrivial of hewitt-condensed-bernstein-niemytzki
example : Nontrivial TopologyByExample.HewittCondensedBernsteinNiemytzki.Space :=
    inferInstance
-- hewitt-condensed-comb
noncomputable example : TopologicalSpace TopologyByExample.HewittCondensedComb := inferInstance
-- hewitt-condensed-comb: cardinality-c = true
example : Cardinal.mk TopologyByExample.HewittCondensedComb = Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedComb_card_eq
-- hewitt-condensed-comb: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.HewittCondensedComb), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedComb_not_ccc
-- hewitt-condensed-comb: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedComb :=
    TopologyByExample.HewittCondensedComb.countablyMetacompactSpace
-- hewitt-condensed-comb: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedComb) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedComb_not_countablyParacompactSpace
-- hewitt-condensed-comb: frechet-urysohn = false
example : ¬(FrechetUrysohnSpace TopologyByExample.HewittCondensedComb) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedComb_not_frechetUrysohnSpace
-- hewitt-condensed-comb: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittCondensedComb) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedComb_not_hasCountableDispersionSet
-- hewitt-condensed-comb: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.HewittCondensedComb) :=
    TopologyByExample.HewittCondensedComb.not_locallyConnectedSpace
-- hewitt-condensed-comb: metacompact = false
example : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedComb) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedComb_not_metacompactSpace
-- hewitt-condensed-comb: path-connected = true
example : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedComb :=
    TopologyByExample.HewittCondensedComb.pathPreconnectedSpace
-- hewitt-condensed-comb: regular = true
example : RegularSpace TopologyByExample.HewittCondensedComb :=
    TopologyByExample.HewittCondensedComb.regularSpace
-- hewitt-condensed-comb: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittCondensedComb)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedComb_not_secondCategory
-- hewitt-condensed-comb: sequential = true
example : SequentialSpace TopologyByExample.HewittCondensedComb :=
    TopologyByExample.HewittBaseCondensation.sequential_comb
-- hewitt-condensed-comb: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedComb :=
    TopologyByExample.HewittCondensedComb.stronglyConnectedSpace
-- hewitt-condensed-comb: subsingleton = false
example : ¬(Subsingleton TopologyByExample.HewittCondensedComb) :=
    TopologyByExample.HewittCondensedComb.not_subsingleton
-- hewitt-condensed-comb: t2 = true
example : T2Space TopologyByExample.HewittCondensedComb :=
    TopologyByExample.HewittCondensedComb.t2Space
-- Condition nonempty of hewitt-condensed-comb
example : Nonempty TopologyByExample.HewittCondensedComb :=
    inferInstance
-- Condition nontrivial of hewitt-condensed-comb
example : Nontrivial TopologyByExample.HewittCondensedComb :=
    inferInstance
-- interlaced-intervals-plus-baire
noncomputable example : TopologicalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) := inferInstance
-- interlaced-intervals-plus-baire: linearly-orderable = false
example : ¬(∃ o : LinearOrder (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)), @OrderTopology (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) _ o.toPreorder) :=
    TopologyByExample.PolishInterlace.not_orderable_baire
-- klein-bottle-cross-sphere-cylinder
noncomputable example : TopologicalSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval) := inferInstance
-- klein-bottle-cross-sphere-cylinder: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval)) :=
    TopologyByExample.KleinProducts.Sphere.cylinder
-- klein-bottle-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.CWKleinBottle.Double := inferInstance
-- klein-bottle-paired-cylinders: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle.Double :=
    TopologyByExample.CWKleinBottle.Double.asph
-- klein-bottle-paired-cylinders: compact = true
example : CompactSpace TopologyByExample.CWKleinBottle.Double :=
    TopologyByExample.CWKleinBottle.Double.compact
-- klein-bottle-paired-cylinders: connected = true
example : PreconnectedSpace TopologyByExample.CWKleinBottle.Double :=
    TopologyByExample.CWKleinBottle.Double.connected
-- klein-bottle-paired-cylinders: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.CWKleinBottle.Double :=
    TopologyByExample.CWKleinBottle.Double.cw
-- klein-bottle-paired-cylinders: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle.Double :=
    TopologyByExample.CWKleinBottle.Double.eulerZero
-- klein-bottle-paired-cylinders: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CWKleinBottle.Double) :=
    TopologyByExample.CWKleinBottle.Double.orbits
-- klein-bottle-paired-cylinders: homeomorphism-fixed-point-property = false
example : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle.Double) :=
    TopologyByExample.CWKleinBottle.Double.hfpp
-- klein-bottle-paired-cylinders: torsion-free-homology = false
example : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle.Double) :=
    TopologyByExample.CWKleinBottle.Double.homology
-- klein-bottle-paired-cylinders: trivial-first-homology = false
example : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle.Double) :=
    TopologyByExample.CWKleinBottle.Double.first
-- Condition nonempty of klein-bottle-paired-cylinders
example : Nonempty TopologyByExample.CWKleinBottle.Double :=
    inferInstance
-- kunen-ch-corson-cube
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) := inferInstance
-- kunen-ch-corson-cube: cardinality-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.kunenChCorsonCube_cardinalityContinuum required_pos_ch
-- kunen-ch-corson-cube: compact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonCube.compactSpace
-- kunen-ch-corson-cube: completely-normal = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.KunenChCorsonCube.Space required_pos_ch)) :=
    TopologyByExample.KunenChCorsonCube.not_completelyNormalSpace
-- kunen-ch-corson-cube: corson-compact = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonCube.corsonCompactSpace
-- kunen-ch-corson-cube: countable-chain-condition = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∀ S : Set (Set (TopologyByExample.KunenChCorsonCube.Space required_pos_ch)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.KunenChCorsonCube.ccc
-- kunen-ch-corson-cube: first-countable = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonCube.firstCountableTopology
-- kunen-ch-corson-cube: separable = false
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.KunenChCorsonCube.Space required_pos_ch)) :=
    TopologyByExample.KunenChCorsonCube.not_separableSpace
-- kunen-ch-corson-cube: t2 = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonCube.t2Space
-- kunen-ch-corson-cube: weight-at-most-c = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonCube.weightAtMostContinuum
-- kunen-ch-corson-cube: zero-dimensional = true
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonCube.zeroDimensionalSpace
-- Condition nonempty of kunen-ch-corson-cube
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonCube.nonempty
-- Condition nontrivial of kunen-ch-corson-cube
example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonCube.nontrivial
-- large-cantor-cube
noncomputable example : TopologicalSpace TopologyByExample.LargeCantorCube.Space := inferInstance
-- large-cantor-cube: density-at-most-c = false
example : ¬(TopologyByExample.Cardinals.density TopologyByExample.LargeCantorCube.Space ≤ Cardinal.continuum) :=
    TopologyByExample.LargeCantorCube.large_density
-- large-cantor-cube: dyadic = true
example : TopologyByExample.DyadicSpace TopologyByExample.LargeCantorCube.Space :=
    TopologyByExample.LargeCantorCube.dyadic
-- Result large-cantor-cube/cardinality: Cardinality
noncomputable example := @TopologyByExample.LargeCantorCube.size
assert_standard_axioms TopologyByExample.LargeCantorCube.size
-- Condition nonempty of large-cantor-cube
example : Nonempty TopologyByExample.LargeCantorCube.Space :=
    inferInstance
-- Condition nontrivial of large-cantor-cube
example : Nontrivial TopologyByExample.LargeCantorCube.Space :=
    inferInstance
-- long-circle
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.OpenLongRay) := inferInstance
-- long-circle: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
    TopologyByExample.LongCircle.injectivelyPathConnectedSpace
-- long-circle: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
-- long-circle: cozero-complemented = false
example : ¬(TopologyByExample.CozeroComplementedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.CozeroMore.longCircle
-- long-circle: has-cut-point = false
example : ¬(TopologyByExample.HasCutPoint (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.CutMore.longCircle
-- long-circle: hereditarily-realcompact = false
example : ¬(TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.OpenLongRay.not_hereditarilyRealcompact
-- long-circle: locally-connected = true
example : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
    TopologyByExample.LongCircle.locallyConnectedSpace
-- long-circle: locally-orderable = true
example : TopologyByExample.LocallyOrderableSpace (OnePoint TopologyByExample.OpenLongRay) :=
    TopologyByExample.LocalMore.circle
-- long-circle: locally-path-connected = false
example : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.LongCircle.not_locallyPathConnectedSpace
-- long-circle: radial = true
example : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay) :=
    TopologyByExample.CompactHausdorff.longCircle_radial
-- long-circle: sequential = false
example : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.LongCircle.not_sequentialSpace
-- long-circle: strongly-kc = false
example : ¬(TopologyByExample.StronglyKCSpace (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.LongCircle.not_stronglyKC
-- long-circle: well-based = false
example : ¬(TopologyByExample.RadialMore.WellBased (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.RadialMore.circle
-- long-circle: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_longCircle.trans Cardinal.aleph_one_le_continuum)
-- long-circle: countable-pi-character = true
example : TopologyByExample.CountablePiCharacter (OnePoint TopologyByExample.OpenLongRay) :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.piCharacter_longCircle)
-- Result long-circle/closed-long-ray-quotient: The closed long ray with its end points identified
noncomputable example := @TopologyByExample.LongCircle.exists_isQuotientMap_closedLongRay
assert_standard_axioms TopologyByExample.LongCircle.exists_isQuotientMap_closedLongRay
-- Condition nonempty of long-circle
example : Nonempty (OnePoint TopologyByExample.OpenLongRay) :=
    inferInstance
-- Condition nontrivial of long-circle
example : Nontrivial (OnePoint TopologyByExample.OpenLongRay) :=
    inferInstance
-- lower-set-supercontinuum-ordinal
noncomputable example : TopologicalSpace TopologyByExample.LowerOrdinal.Space := inferInstance
-- lower-set-supercontinuum-ordinal: artinian = true
example : TopologyByExample.ArtinianSpace TopologyByExample.LowerOrdinal.Space :=
    TopologyByExample.LowerOrdinal.artinian
-- lower-set-supercontinuum-ordinal: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.LowerOrdinal.Space) :=
    TopologyByExample.LowerOrdinal.weight
-- Condition nonempty of lower-set-supercontinuum-ordinal
example : Nonempty TopologyByExample.LowerOrdinal.Space :=
    TopologyByExample.LowerOrdinal.nonempty
-- mad-psi-space
noncomputable example : TopologicalSpace TopologyByExample.MADPsiSpace := inferInstance
-- mad-psi-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.MADPsiSpace = Cardinal.continuum :=
    TopologyByExample.MADPsiSpace.cardinality_continuum
-- mad-psi-space: countably-compact = false
example : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) :=
    TopologyByExample.MADPsiSpace.not_countablyCompactSpace
-- mad-psi-space: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace :=
    inferInstance
-- mad-psi-space: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) :=
    TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
-- mad-psi-space: developable = true
example : TopologyByExample.Develop.Developable TopologyByExample.MADPsiSpace :=
    TopologyByExample.SatX2.developable_psiSpace
-- mad-psi-space: first-countable = true
example : FirstCountableTopology TopologyByExample.MADPsiSpace :=
    inferInstance
-- mad-psi-space: pseudocompact = true
example : TopologyByExample.PseudocompactSpace TopologyByExample.MADPsiSpace :=
    inferInstance
-- mad-psi-space: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace :=
    inferInstance
-- mad-psi-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.MADPsiSpace :=
    inferInstance
-- mad-psi-space: t2 = true
example : T2Space TopologyByExample.MADPsiSpace :=
    inferInstance
-- mad-psi-space: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace :=
    inferInstance
-- mad-psi-space: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.MADPsiSpace :=
    inferInstance
-- Result mad-psi-space/no-frechet-urysohn-group-embedding: No embedding in a Fréchet–Urysohn group
noncomputable example := @TopologyByExample.MADPsiSpace.not_isEmbedding_frechetUrysohnGroup
assert_standard_axioms TopologyByExample.MADPsiSpace.not_isEmbedding_frechetUrysohnGroup
-- Condition nonempty of mad-psi-space
example : Nonempty TopologyByExample.MADPsiSpace :=
    inferInstance
-- miller-nyikos-deleted-corkscrew-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-deleted-corkscrew-blowup: biconnected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: completely-regular = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.not_completelyRegularSpace required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: countably-metacompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: first-countable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosDeletedCorkscrewBlowUp.firstCountableTopology required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: functionally-hausdorff = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.functionallyHausdorffSpace required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: has-countable-dispersion-set = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosDeletedCorkscrewBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: has-dispersion-point = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: pseudocompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosDeletedCorkscrewBlowUp.not_pseudocompactSpace required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: regular = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.regularSpace required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: separable = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosDeletedCorkscrewBlowUp.separableSpace required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.t2Space required_pos_diamond
-- Condition nonempty of miller-nyikos-deleted-corkscrew-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-deleted-corkscrew-blowup
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.nontrivial required_pos_diamond
-- nonseparable-rigid-cw-complex
noncomputable example : TopologicalSpace TopologyByExample.NonseparableRigidCW.Space := inferInstance
-- nonseparable-rigid-cw-complex: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.NonseparableRigidCW.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.NonseparableRigidCW.not_mk_le
-- nonseparable-rigid-cw-complex: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.NonseparableRigidCW.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.NonseparableRigidCW.cellData.not_ccc
-- nonseparable-rigid-cw-complex: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.NonseparableRigidCW.Space :=
    inferInstance
-- nonseparable-rigid-cw-complex: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.NonseparableRigidCW.Space) :=
    TopologyByExample.NonseparableRigidCW.cellData.not_firstCountable
-- nonseparable-rigid-cw-complex: lindelof = false
example : ¬(LindelofSpace TopologyByExample.NonseparableRigidCW.Space) :=
    TopologyByExample.NonseparableRigidCW.cellData.not_lindelof
-- nonseparable-rigid-cw-complex: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.NonseparableRigidCW.Space :=
    inferInstance
-- nonseparable-rigid-cw-complex: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.NonseparableRigidCW.Space) :=
    TopologyByExample.NonseparableRigidCW.cellData.not_separable
-- Condition nonempty of nonseparable-rigid-cw-complex
example : Nonempty TopologyByExample.NonseparableRigidCW.Space :=
    inferInstance
-- Condition nontrivial of nonseparable-rigid-cw-complex
example : Nontrivial TopologyByExample.NonseparableRigidCW.Space :=
    inferInstance
-- nyikos-bernstein-space
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) := inferInstance
-- nyikos-bernstein-space: cardinality-c = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.NyikosBernsteinSpace.cardinality_continuum required_pos_diamond
-- nyikos-bernstein-space: completely-normal = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) :=
    inferInstance
-- nyikos-bernstein-space: connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) :=
    inferInstance
-- nyikos-bernstein-space: countable-chain-condition = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.NyikosBernsteinSpace required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.NyikosBernsteinSpace.not_ccc required_pos_diamond
-- nyikos-bernstein-space: countably-metacompact = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosBernsteinSpace required_pos_diamond)) :=
    by exact TopologyByExample.NyikosBernsteinSpace.not_countablyMetacompactSpace required_pos_diamond
-- nyikos-bernstein-space: frechet-urysohn = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.NyikosBernsteinSpace required_pos_diamond)) :=
    TopologyByExample.NyikosBernsteinSpace.not_frechetUrysohnSpace required_pos_diamond
-- nyikos-bernstein-space: has-countable-dispersion-set = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.NyikosBernsteinSpace required_pos_diamond)) :=
    TopologyByExample.NyikosBernsteinSpace.not_hasCountableDispersionSet required_pos_diamond
-- nyikos-bernstein-space: locally-connected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) :=
    inferInstance
-- nyikos-bernstein-space: second-category = false
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.NyikosBernsteinSpace required_pos_diamond))) :=
    fun h => h (TopologyByExample.NyikosBernsteinSpace.isMeagre_univ required_pos_diamond)
-- nyikos-bernstein-space: sequential = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) :=
    TopologyByExample.NyikosBernsteinSpace.sequentialSpace required_pos_diamond
-- nyikos-bernstein-space: t2 = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) :=
    inferInstance
-- nyikos-bernstein-space: totally-path-disconnected = true
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) :=
    inferInstance
-- Condition nonempty of nyikos-bernstein-space
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of nyikos-bernstein-space
example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) :=
    inferInstance
-- one-point-todorcevic-strong-s
noncomputable example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.OnePointTodorcevicStrongS := inferInstance
-- one-point-todorcevic-strong-s: frechet-urysohn = true
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS :=
    TopologyByExample.onePoint_todorcevicStrongS_frechetUrysohn required_pos_bounding_2d_number_2d_aleph_2d_one
-- Condition nonempty of one-point-todorcevic-strong-s
example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Nonempty TopologyByExample.OnePointTodorcevicStrongS :=
    inferInstance
-- opc-hewitt-condensed-bernstein-cone
noncomputable example : TopologicalSpace TopologyByExample.OpcHewittCondensedBernsteinCone := inferInstance
-- opc-hewitt-condensed-bernstein-cone: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
    TopologyByExample.OpcHewittCondensedBernsteinCone.injectivelyPathConnectedSpace
-- opc-hewitt-condensed-bernstein-cone: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
    TopologyByExample.OpcHewittCondensedBernsteinCone.locallyConnectedSpace
-- opc-hewitt-condensed-bernstein-cone: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
    TopologyByExample.OpcHewittCondensedBernsteinCone.stronglyConnectedSpace
-- Condition nonempty of opc-hewitt-condensed-bernstein-cone
example : Nonempty TopologyByExample.OpcHewittCondensedBernsteinCone :=
    inferInstance
-- Condition nontrivial of opc-hewitt-condensed-bernstein-cone
example : Nontrivial TopologyByExample.OpcHewittCondensedBernsteinCone :=
    TopologyByExample.OpcHewittCondensedBernsteinCone.nontrivial
-- opc-hewitt-star-doubled-circle
noncomputable example : TopologicalSpace TopologyByExample.OpcHewittStarDoubledCircle := inferInstance
-- opc-hewitt-star-doubled-circle: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
    TopologyByExample.OpcHewittStarDoubledCircle.injectivelyPathConnectedSpace
-- opc-hewitt-star-doubled-circle: locally-arc-connected = false
example : ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
    TopologyByExample.OpcHewittStarDoubledCircle.not_locallyInjectivelyPathConnectedSpace
-- opc-hewitt-star-doubled-circle: locally-path-connected = true
example : LocallyPathConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
    TopologyByExample.OpcHewittStarDoubledCircle.locallyPathConnectedSpace
-- opc-hewitt-star-doubled-circle: strongly-connected = true
example : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
    TopologyByExample.OpcHewittStarDoubledCircle.stronglyConnectedSpace
-- Condition nonempty of opc-hewitt-star-doubled-circle
example : Nonempty TopologyByExample.OpcHewittStarDoubledCircle :=
    inferInstance
-- Condition nontrivial of opc-hewitt-star-doubled-circle
example : Nontrivial TopologyByExample.OpcHewittStarDoubledCircle :=
    TopologyByExample.OpcHewittStarDoubledCircle.nontrivial
-- opc-sequential-fan
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.SequentialFan) := inferInstance
-- opc-sequential-fan: kc-space = true
example : TopologyByExample.KCSpace (OnePoint TopologyByExample.SequentialFan) :=
    TopologyByExample.DomainTheorySeedValues.opcSequentialFan_kcSpace
-- opc-sequential-fan: semiregular = true
example : TopologyByExample.SemiregularSpace (OnePoint TopologyByExample.SequentialFan) :=
    TopologyByExample.OpcSequentialFan.semiregularSpace
-- opc-sequential-fan: first-countable = false
example : ¬(FirstCountableTopology (OnePoint TopologyByExample.SequentialFan)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.Fan.character_opc.ge))
-- Result opc-sequential-fan/metric-fan: It is also the one-point compactification of the metric fan
noncomputable example := @TopologyByExample.OpcSequentialFan.nonempty_homeomorph_onePoint_metricFan
assert_standard_axioms TopologyByExample.OpcSequentialFan.nonempty_homeomorph_onePoint_metricFan
-- Condition nonempty of opc-sequential-fan
example : Nonempty (OnePoint TopologyByExample.SequentialFan) :=
    inferInstance
-- opc-wilansky-ultrafilter-space
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) := inferInstance
-- opc-wilansky-ultrafilter-space: unique-sequential-limits = false
example : ¬(TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space)) :=
    TopologyByExample.Spaces.WilanskyUltrafilterSpace.not_uniqueSequentialLimits_onePoint
-- opc-wilansky-ultrafilter-space: gdelta-points = false
example : ¬(∀ x : (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space), IsGδ ({x} : Set (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.opcWilansky_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- opc-wilansky-ultrafilter-space: countable-spread = false
example : ¬(TopologyByExample.CountableSpread (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space)) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.opcWilansky_spread))
-- opc-wilansky-ultrafilter-space: cardinality-2-to-c = true
example : Cardinal.mk (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.opcWilansky_size
-- opc-wilansky-ultrafilter-space: countable-tightness = true
example : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.opcWilansky_tightness (TopologyByExample.Cardinals.aleph0_le_tightness _))
-- Condition nonempty of opc-wilansky-ultrafilter-space
example : Nonempty (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    inferInstance
-- open-nat-tychonoff-plank
noncomputable example : TopologicalSpace TopologyByExample.OpenNatTychonoffPlank := inferInstance
-- open-nat-tychonoff-plank: biconnected = false
example : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.OpenNatTychonoffPlank.not_biconnectedSpace
-- open-nat-tychonoff-plank: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.OpenNatTychonoffPlank ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.cardinal_le_two_pow_continuum
-- Case 1 of open-nat-tychonoff-plank/cardinality-c: ch → cardinality-c = true
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OpenNatTychonoffPlank = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.openNatTychonoffPlank_cardinality
-- Case 2 of open-nat-tychonoff-plank/cardinality-c: ~ch → cardinality-c = false
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OpenNatTychonoffPlank = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.openNatTychonoffPlank_cardinality
-- Case 1 of open-nat-tychonoff-plank/cardinality-less-than-c: ch → cardinality-less-than-c = false
example : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OpenNatTychonoffPlank < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.openNatTychonoffPlank_cardinality
-- Case 2 of open-nat-tychonoff-plank/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
example : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OpenNatTychonoffPlank < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.openNatTychonoffPlank_cardinality
-- open-nat-tychonoff-plank: coherent = true
example : TopologyByExample.CoherentSpace TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.coherentSpace
-- open-nat-tychonoff-plank: completely-normal = false
example : ¬(CompletelyNormalSpace TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.OpenNatTychonoffPlank.not_completelyNormalSpace
-- open-nat-tychonoff-plank: contractible = true
example : ContractibleSpace TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.OpenNatExtension.contractible
-- open-nat-tychonoff-plank: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.not_countablyTightSpace
-- open-nat-tychonoff-plank: countable = false
example : ¬(Countable TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.ExtensionCardinality.open_plank
-- open-nat-tychonoff-plank: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.OpenNatTychonoffPlank.not_countablyMetacompactSpace
-- open-nat-tychonoff-plank: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.OpenNatExtension.admitsHSpace
-- open-nat-tychonoff-plank: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.hasCountableDispersionSet
-- open-nat-tychonoff-plank: locally-compact = true
example : LocallyCompactSpace TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.locallyCompactSpace
-- open-nat-tychonoff-plank: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.OpenNatTychonoffPlank.not_locallyConnectedSpace
-- open-nat-tychonoff-plank: locally-relatively-compact = false
example : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.not_locallyRelativelyCompactSpace
-- open-nat-tychonoff-plank: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.OpenNatTychonoffPlank.scatteredSpace
-- open-nat-tychonoff-plank: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.not_semiregularSpace
-- open-nat-tychonoff-plank: separable = false
example : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.not_separableSpace
-- open-nat-tychonoff-plank: sigma-locally-compact = true
example : SigmaCompactSpace TopologyByExample.OpenNatTychonoffPlank ∧ WeaklyLocallyCompactSpace TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.sigmaLocallyCompactSpace
-- open-nat-tychonoff-plank: ultraconnected = true
example : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.OpenNatTychonoffPlank.ultraconnectedSpace
-- open-nat-tychonoff-plank: weakly-locally-compact = true
example : WeaklyLocallyCompactSpace TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.OpenNatExtension.weaklyLocallyCompact
-- open-nat-tychonoff-plank: cardinality-aleph-one = true
example : Cardinal.mk TopologyByExample.OpenNatTychonoffPlank = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_openNatTychonoff
-- open-nat-tychonoff-plank: weight-at-most-c = true
example : TopologyByExample.WeightAtMostContinuum TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_openNatTychonoff.trans Cardinal.aleph_one_le_continuum)
-- open-nat-tychonoff-plank: countable-pi-character = false
example : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.OpenNatTychonoffPlank) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_openNatTychonoff))
-- Condition nonempty of open-nat-tychonoff-plank
example : Nonempty TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.OpenNatTychonoffPlank.nonempty
-- Condition nontrivial of open-nat-tychonoff-plank
example : Nontrivial TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.OpenNatTychonoffPlank.nontrivial
-- oscillating-cylinder
noncomputable example : TopologicalSpace TopologyByExample.OscillatingCylinder := inferInstance
-- oscillating-cylinder: compact = true
example : CompactSpace TopologyByExample.OscillatingCylinder :=
    TopologyByExample.OscillatingCylinder.compact
-- oscillating-cylinder: contractible = true
example : ContractibleSpace TopologyByExample.OscillatingCylinder :=
    TopologyByExample.OscillatingCylinder.contractible
-- oscillating-cylinder: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.OscillatingCylinder :=
    TopologyByExample.OscillatingCylinder.cw
-- oscillating-cylinder: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OscillatingCylinder) :=
    TopologyByExample.OscillatingCylinder.infinite_orbits
-- Condition nonempty of oscillating-cylinder
example : Nonempty TopologyByExample.OscillatingCylinder :=
    inferInstance
-- point-plus-indiscrete-pair
noncomputable example : TopologicalSpace (Unit ⊕ WithTopology Bool ⊤) := inferInstance
-- point-plus-indiscrete-pair: at-least-four-points = false
example : ¬(4 ≤ Cardinal.mk (Unit ⊕ WithTopology Bool ⊤)) :=
    TopologyByExample.SmallCardinalities.not_four (TopologyByExample.SmallCardinalities.sum_three TopologyByExample.SmallCardinalities.pair)
-- point-plus-indiscrete-pair: at-least-three-points = true
example : 3 ≤ Cardinal.mk (Unit ⊕ WithTopology Bool ⊤) :=
    (TopologyByExample.SmallCardinalities.sum_three TopologyByExample.SmallCardinalities.pair).ge
-- point-plus-indiscrete-pair: countable = true
example : Countable (Unit ⊕ WithTopology Bool ⊤) :=
    inferInstance
-- Result point-plus-indiscrete-pair/kolmogorov-quotient: The Kolmogorov quotient is discrete
noncomputable example := @TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pointSum
assert_standard_axioms TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pointSum
-- pol-compactum
noncomputable example : TopologicalSpace TopologyByExample.PolCompactum := inferInstance
-- pol-compactum: compact = true
example : CompactSpace TopologyByExample.PolCompactum :=
    TopologyByExample.polCompactum_compact
-- pol-compactum: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum) :=
    TopologyByExample.polCompactum_not_countableDenseHomogeneous
-- pol-compactum: countable-dimensional = false
example : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) :=
    TopologyByExample.polCompactum_not_countableDimensional
-- pol-compactum: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum :=
    TopologyByExample.polCompactum_hasIsolatedPoint
-- pol-compactum: locally-connected = false
example : ¬(LocallyConnectedSpace TopologyByExample.PolCompactum) :=
    TopologyByExample.polCompactum_not_locallyConnected
-- pol-compactum: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum :=
    TopologyByExample.polCompactum_metrizable
-- pol-compactum: rigid = false
example : ¬(TopologyByExample.RigidSpace TopologyByExample.PolCompactum) :=
    TopologyByExample.polCompactum_not_rigid
-- pol-compactum: totally-path-disconnected = false
example : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolCompactum) :=
    TopologyByExample.polCompactum_not_totallyPathDisconnected
-- pol-compactum: weakly-infinite-dimensional = true
example : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum :=
    TopologyByExample.polCompactum_weaklyInfiniteDimensional
-- Condition nonempty of pol-compactum
example : Nonempty TopologyByExample.PolCompactum :=
    @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
-- Condition nontrivial of pol-compactum
example : Nontrivial TopologyByExample.PolCompactum :=
    not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance
-- polynomial-shears
noncomputable example : TopologicalSpace TopologyByExample.PolynomialShears.Space := inferInstance
-- polynomial-shears: coherent = false
example : ¬(TopologyByExample.CoherentSpace TopologyByExample.PolynomialShears.Space) :=
    TopologyByExample.PolynomialShears.not_coherent
-- polynomial-shears: strongly-locally-homogeneous = true
example : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PolynomialShears.Space :=
    TopologyByExample.PolynomialShears.slh
-- polynomial-shears: t1 = true
example : T1Space TopologyByExample.PolynomialShears.Space :=
    inferInstance
-- Result polynomial-shears/shears: Moving points by polynomial shears
noncomputable example := @TopologyByExample.PolynomialShears.move
assert_standard_axioms TopologyByExample.PolynomialShears.move
-- Result polynomial-shears/convergence: A sequence with a line of limits
noncomputable example := @TopologyByExample.PolynomialShears.tendsto_seq
assert_standard_axioms TopologyByExample.PolynomialShears.tendsto_seq
-- Result polynomial-shears/discrete-range: The odd-coordinate perturbations form a discrete set
noncomputable example := @TopologyByExample.PolynomialShears.discrete
assert_standard_axioms TopologyByExample.PolynomialShears.discrete
-- Condition nonempty of polynomial-shears
example : Nonempty TopologyByExample.PolynomialShears.Space :=
    inferInstance
-- Condition nontrivial of polynomial-shears
example : Nontrivial TopologyByExample.PolynomialShears.Space :=
    inferInstance
-- rational-extension-plane
noncomputable example : TopologicalSpace TopologyByExample.RationalExtensionPlane := inferInstance
-- rational-extension-plane: cardinality-c = true
example : Cardinal.mk TopologyByExample.RationalExtensionPlane = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.real_plane
-- rational-extension-plane: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.RationalExtensionPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.RationalExtensionPlane.exists_closed_discrete_continuum_le
-- rational-extension-plane: countably-metacompact = true
example : TopologyByExample.CountablyMetacompactSpace TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.countablyMetacompactSpace
-- rational-extension-plane: developable = true
example : TopologyByExample.Develop.Developable TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.Develop.rationalPlane
-- rational-extension-plane: first-countable = true
example : FirstCountableTopology TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.firstCountableTopology
-- rational-extension-plane: locally-countable = true
example : TopologyByExample.LocallyCountableSpace TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.locallyCountable
-- rational-extension-plane: locally-metrizable = true
example : TopologyByExample.LocallyMetrizableSpace TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.LocalMore.rational_plane
-- rational-extension-plane: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RationalExtensionPlane) :=
    TopologyByExample.RationalExtensionPlane.not_pseudocompactSpace
-- rational-extension-plane: scattered = true
example : TopologyByExample.ScatteredSpace TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.scatteredSpace
-- rational-extension-plane: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RationalExtensionPlane) :=
    TopologyByExample.RationalExtensionPlane.not_semiregularSpace
-- rational-extension-plane: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.separableSpace
-- rational-extension-plane: sigma-locally-finite-k-network = true
example : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.sigmaLocallyFiniteKNetwork
-- rational-extension-plane: submetrizable = true
example : TopologyByExample.SubmetrizableSpace TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.submetrizableSpace
-- rational-extension-plane: totally-separated = false
example : ¬(TotallySeparatedSpace TopologyByExample.RationalExtensionPlane) :=
    TopologyByExample.RationalExtensionPlane.not_totallySeparatedSpace
-- Result rational-extension-plane/closure-of-rational-points: The closure of the rational points of a set
noncomputable example := @TopologyByExample.RationalExtensionPlane.preimage_interior_subset_closure
assert_standard_axioms TopologyByExample.RationalExtensionPlane.preimage_interior_subset_closure
-- Condition nonempty of rational-extension-plane
example : Nonempty TopologyByExample.RationalExtensionPlane :=
    inferInstance
-- rationals-sierpinski-wedge
noncomputable example : TopologicalSpace (TopologyByExample.ClosedPointWedge ℚ Prop) := inferInstance
-- rigid-hilbert-cube
noncomputable example : TopologicalSpace TopologyByExample.RigidHilbertCube := inferInstance
-- rigid-hilbert-cube: compact = true
example : CompactSpace TopologyByExample.RigidHilbertCube :=
    TopologyByExample.RigidHilbertCube.compactSpace
-- rigid-hilbert-cube: contractible = true
example : ContractibleSpace TopologyByExample.RigidHilbertCube :=
    TopologyByExample.RigidHilbertCube.contractibleSpace
-- rigid-hilbert-cube: fixed-point-property = true
example : TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube :=
    TopologyByExample.RigidHilbertCube.fixedPointProperty
-- rigid-hilbert-cube: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube) :=
    TopologyByExample.RigidHilbertCube.not_hasCountableDispersionSet
-- rigid-hilbert-cube: locally-connected = true
example : LocallyConnectedSpace TopologyByExample.RigidHilbertCube :=
    TopologyByExample.RigidHilbertCube.locallyConnectedSpace
-- rigid-hilbert-cube: metrizable = true
example : TopologicalSpace.MetrizableSpace TopologyByExample.RigidHilbertCube :=
    TopologyByExample.RigidHilbertCube.metrizableSpace
-- rigid-hilbert-cube: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube :=
    TopologyByExample.RigidHilbertCube.rigidSpace
-- rigid-hilbert-cube: weakly-infinite-dimensional = false
example : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube) :=
    TopologyByExample.RigidHilbertCube.not_weaklyInfiniteDimensionalSpace
-- Condition nonempty of rigid-hilbert-cube
example : Nonempty TopologyByExample.RigidHilbertCube :=
    @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
-- Condition nontrivial of rigid-hilbert-cube
example : Nontrivial TopologyByExample.RigidHilbertCube :=
    TopologyByExample.RigidHilbertCube.nontrivial
-- rigid-rational-sequence-space
noncomputable example : TopologicalSpace TopologyByExample.RigidRationalSequence.Space := inferInstance
-- rigid-rational-sequence-space: cardinality-c = true
example : Cardinal.mk TopologyByExample.RigidRationalSequence.Space = Cardinal.continuum :=
    TopologyByExample.RigidRationalSequence.cardinality
-- rigid-rational-sequence-space: countably-paracompact = false
example : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RigidRationalSequence.Space) :=
    TopologyByExample.RigidRationalSequence.not_countablyParacompact
-- rigid-rational-sequence-space: has-nontrivial-convergent-sequence = true
example : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.RigidRationalSequence.Space :=
    TopologyByExample.RigidRationalSequence.hasNontrivialConvergentSequence
-- rigid-rational-sequence-space: hereditarily-separable = false
example : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.RigidRationalSequence.Space) :=
    TopologyByExample.RigidRationalSequence.not_hereditarilySeparable
-- rigid-rational-sequence-space: normal = false
example : ¬(NormalSpace TopologyByExample.RigidRationalSequence.Space) :=
    TopologyByExample.RigidRationalSequence.not_normal
-- rigid-rational-sequence-space: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RigidRationalSequence.Space) :=
    TopologyByExample.RigidRationalSequence.not_pseudocompact
-- rigid-rational-sequence-space: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidRationalSequence.Space :=
    TopologyByExample.RigidRationalSequence.rigid
-- rigid-rational-sequence-space: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.RigidRationalSequence.Space)) :=
    fun h => h TopologyByExample.RigidRationalSequence.meagre
-- rigid-rational-sequence-space: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.RigidRationalSequence.Space :=
    TopologyByExample.RigidRationalSequence.separable
-- rigid-rational-sequence-space: sequential = false
example : ¬(SequentialSpace TopologyByExample.RigidRationalSequence.Space) :=
    TopologyByExample.RigidRationalSequence.not_sequential
-- rigid-rational-sequence-space: zero-dimensional = true
example : ZeroDimensionalSpace TopologyByExample.RigidRationalSequence.Space :=
    TopologyByExample.RigidRationalSequence.zeroDimensional
-- Condition nonempty of rigid-rational-sequence-space
example : Nonempty TopologyByExample.RigidRationalSequence.Space :=
    inferInstance
-- Condition nontrivial of rigid-rational-sequence-space
example : Nontrivial TopologyByExample.RigidRationalSequence.Space :=
    inferInstance
-- rigid-supercontinuum-upper-set-sum
noncomputable example : TopologicalSpace TopologyByExample.RigidSupercontinuumUpperSetSum := inferInstance
-- rigid-supercontinuum-upper-set-sum: alexandrov = true
example : AlexandrovDiscrete TopologyByExample.RigidSupercontinuumUpperSetSum :=
    inferInstance
-- rigid-supercontinuum-upper-set-sum: cardinality-at-most-2-to-c = false
example : ¬(Cardinal.mk TopologyByExample.RigidSupercontinuumUpperSetSum ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.RigidSupercontinuumUpperSetSum.not_cardinalityAtMostTwoToContinuum
-- rigid-supercontinuum-upper-set-sum: connected = false
example : ¬(PreconnectedSpace TopologyByExample.RigidSupercontinuumUpperSetSum) :=
    TopologyByExample.RigidSupercontinuumUpperSetSum.not_preconnectedSpace
-- rigid-supercontinuum-upper-set-sum: countable-chain-condition = false
example : ¬(∀ S : Set (Set TopologyByExample.RigidSupercontinuumUpperSetSum), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RigidSupercontinuumUpperSetSum.not_countableChainCondition
-- rigid-supercontinuum-upper-set-sum: rigid = true
example : TopologyByExample.RigidSpace TopologyByExample.RigidSupercontinuumUpperSetSum :=
    inferInstance
-- rigid-supercontinuum-upper-set-sum: t0 = true
example : T0Space TopologyByExample.RigidSupercontinuumUpperSetSum :=
    inferInstance
-- rigid-supercontinuum-upper-set-sum: t1 = false
example : ¬(T1Space TopologyByExample.RigidSupercontinuumUpperSetSum) :=
    TopologyByExample.RigidSupercontinuumUpperSetSum.not_t1Space
-- rigid-supercontinuum-upper-set-sum: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.RigidSupercontinuumUpperSetSum) :=
    TopologyByExample.RigidSupercontinuumUpperSetSum.not_weightAtMostContinuum
-- Condition nonempty of rigid-supercontinuum-upper-set-sum
example : Nonempty TopologyByExample.RigidSupercontinuumUpperSetSum :=
    TopologyByExample.RigidSupercontinuumUpperSetSum.instNonempty
-- Condition nontrivial of rigid-supercontinuum-upper-set-sum
example : Nontrivial TopologyByExample.RigidSupercontinuumUpperSetSum :=
    TopologyByExample.RigidSupercontinuumUpperSetSum.instNontrivial
-- sequential-fan-times-continuum-fan
noncomputable example : TopologicalSpace (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan) := inferInstance
-- sequential-fan-times-continuum-fan: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan)) :=
    TopologyByExample.CoreProductTransfers.sequentialFanTimesContinuumFan_not_countablyTightSpace
-- sequential-fan-times-continuum-fan: countable-chain-condition = false
example : ¬(∀ S : Set (Set (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.FanProduct.cellularity_lower))
-- sequential-fan-times-continuum-fan: countable-extent = false
example : ¬(∀ s : Set (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.FanProduct.extent_lower))
-- sequential-fan-times-continuum-fan: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan)) :=
    mt TopologyByExample.Cardinals.weight_le_continuum_iff.mpr (not_le_of_gt (TopologyByExample.Cardinals.Standard.continuum_lt_dominatingReal.trans_le (TopologyByExample.Cardinals.Standard.FanProduct.character_eq.ge.trans (TopologyByExample.Cardinals.character_le_weight _))))
-- sequential-fan-times-continuum-fan: first-countable = false
example : ¬(FirstCountableTopology (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans TopologyByExample.Cardinals.Standard.continuum_lt_dominatingReal) TopologyByExample.Cardinals.Standard.FanProduct.character_eq.ge))
-- sequential-fan-times-continuum-fan: countable-pi-character = true
example : TopologyByExample.CountablePiCharacter (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan) :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.FanProduct.piCharacter_bound (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- sequential-fan-times-continuum-fan: gdelta-points = true
example : ∀ x : (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan), IsGδ ({x} : Set (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan)) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.FanProduct.pseudocharacter_eq)
-- Condition nonempty of sequential-fan-times-continuum-fan
example : Nonempty (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan) :=
    inferInstance
-- sphere-cross-rp2-cylinder
noncomputable example : TopologicalSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval) := inferInstance
-- sphere-cross-rp2-cylinder: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval)) :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.cylinder
-- sphere-cross-rp3-cylinder
noncomputable example : TopologicalSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval) := inferInstance
-- sphere-cross-rp3-cylinder: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.cylinder
-- sphere-cross-three-sphere-cylinder
noncomputable example : TopologicalSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval) := inferInstance
-- sphere-cross-three-sphere-cylinder: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) :=
    TopologyByExample.SphereManifolds.ThreeSphere.cylinder
-- swingle-arens-local
noncomputable example : TopologicalSpace TopologyByExample.SwingleArensLocal := inferInstance
-- swingle-arens-local: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.SwingleArensLocal :=
    TopologyByExample.SwingleArensLocal.biconnectedSpace
-- swingle-arens-local: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.SwingleArensLocal ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.cardinalityAtMostTwoToContinuum
-- swingle-arens-local: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.SwingleArensLocal = Cardinal.continuum) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.not_cardinalityContinuum
-- swingle-arens-local: countable-chain-condition = true
example : ∀ S : Set (Set TopologyByExample.SwingleArensLocal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.countableChainCondition
-- swingle-arens-local: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.not_countablyTightSpace
-- swingle-arens-local: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleArensLocal.not_countablyMetacompactSpace
-- swingle-arens-local: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleArensLocal.not_hasDispersionPoint
-- swingle-arens-local: lindelof = false
example : ¬(LindelofSpace TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.not_lindelofSpace
-- swingle-arens-local: pseudocompact = false
example : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.not_pseudocompactSpace
-- swingle-arens-local: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.SwingleArensLocal)) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.not_secondCategory
-- swingle-arens-local: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.not_semiregularSpace
-- swingle-arens-local: sequentially-discrete = false
example : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.not_sequentiallyDiscreteSpace
-- swingle-arens-local: strongly-connected = false
example : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleArensLocal.not_stronglyConnectedSpace
-- swingle-arens-local: t2 = true
example : T2Space TopologyByExample.SwingleArensLocal :=
    TopologyByExample.SwingleArensLocal.t2Space
-- swingle-arens-local: urysohn = false
example : ¬(T25Space TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleArensLocal.not_t25Space
-- Condition nonempty of swingle-arens-local
example : Nonempty TopologyByExample.SwingleArensLocal :=
    TopologyByExample.SwingleArensLocal.nonempty
-- Condition nontrivial of swingle-arens-local
example : Nontrivial TopologyByExample.SwingleArensLocal :=
    TopologyByExample.SwingleArensLocal.nontrivial
-- symmetric-fan
noncomputable example : TopologicalSpace TopologyByExample.SymmetricFan.Point := inferInstance
-- symmetric-fan: alpha-4 = false
example : ¬(TopologyByExample.Alpha.Space .four TopologyByExample.SymmetricFan.Point) :=
    TopologyByExample.SymmetricFan.not_alphaFour
-- symmetric-fan: countable = true
example : Countable TopologyByExample.SymmetricFan.Point :=
    inferInstance
-- symmetric-fan: symmetrizable = true
example : TopologyByExample.Develop.Symmetrizable TopologyByExample.SymmetricFan.Point :=
    TopologyByExample.SymmetricFan.symmetrizable
-- Condition nonempty of symmetric-fan
example : Nonempty TopologyByExample.SymmetricFan.Point :=
    inferInstance
-- Condition nontrivial of symmetric-fan
example : Nontrivial TopologyByExample.SymmetricFan.Point :=
    inferInstance
-- tight-novak
noncomputable example : TopologicalSpace TopologyByExample.TightNovak.Space := inferInstance
-- tight-novak: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.TightNovak.Space :=
    TopologyByExample.TightNovak.anticompactSpace
-- tight-novak: cardinality-at-most-2-to-c = true
example : Cardinal.mk TopologyByExample.TightNovak.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.TightNovak.cardinality.le
-- tight-novak: cardinality-at-most-c = false
example : ¬(Cardinal.mk TopologyByExample.TightNovak.Space ≤ Cardinal.continuum) :=
    TopologyByExample.TightNovak.not_cardinalityAtMostContinuum
-- tight-novak: cardinality-c = false
example : ¬(Cardinal.mk TopologyByExample.TightNovak.Space = Cardinal.continuum) :=
    TopologyByExample.MainClosures.tightNovak_not_cardinal_eq_continuum
-- tight-novak: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.TightNovak.Space < Cardinal.continuum) :=
    TopologyByExample.MainClosures.tightNovak_not_cardinal_lt_continuum
-- tight-novak: countable-tightness = true
example : TopologyByExample.CountablyTightSpace TopologyByExample.TightNovak.Space :=
    TopologyByExample.TightNovak.countablyTightSpace
-- tight-novak: countably-compact = true
example : CountablyCompactSpace TopologyByExample.TightNovak.Space :=
    TopologyByExample.TightNovak.countablyCompactSpace
-- tight-novak: extremally-disconnected = true
example : ExtremallyDisconnected TopologyByExample.TightNovak.Space :=
    TopologyByExample.TightNovak.extremallyDisconnected
-- tight-novak: finite = false
example : ¬(Finite TopologyByExample.TightNovak.Space) :=
    TopologyByExample.TightNovak.not_finite
-- tight-novak: has-isolated-point = true
example : TopologyByExample.HasIsolatedPoint TopologyByExample.TightNovak.Space :=
    TopologyByExample.TightNovak.hasIsolatedPoint
-- tight-novak: regular = false
example : ¬(RegularSpace TopologyByExample.TightNovak.Space) :=
    TopologyByExample.TightNovak.not_regularSpace
-- tight-novak: second-category = true
example : ¬ IsMeagre (Set.univ : Set TopologyByExample.TightNovak.Space) :=
    TopologyByExample.MainClosures.tightNovak_not_isMeagre_univ
-- tight-novak: semiregular = false
example : ¬(TopologyByExample.SemiregularSpace TopologyByExample.TightNovak.Space) :=
    TopologyByExample.MainClosures.tightNovak_not_semiregularSpace
-- tight-novak: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.TightNovak.Space :=
    TopologyByExample.TightNovak.separableSpace
-- tight-novak: t2 = true
example : T2Space TopologyByExample.TightNovak.Space :=
    TopologyByExample.TightNovak.t2Space
-- tight-novak: totally-separated = true
example : TotallySeparatedSpace TopologyByExample.TightNovak.Space :=
    TopologyByExample.TightNovak.totallySeparatedSpace
-- tight-novak: cardinality-2-to-c = true
example : Cardinal.mk TopologyByExample.TightNovak.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.tightNovak_size
-- tight-novak: countable-spread = false
example : ¬(TopologyByExample.CountableSpread TopologyByExample.TightNovak.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.tightNovak_spread))
-- tight-novak: weight-at-most-c = false
example : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TightNovak.Space) :=
    mt TopologyByExample.Cardinals.weight_le_continuum_iff.mpr (not_le_of_gt ((Cardinal.cantor _).trans_le (TopologyByExample.Cardinals.Standard.tightNovak_lindelofDegree.trans (TopologyByExample.Cardinals.lindelofDegree_le_weight _))))
-- tight-novak: lindelof = false
example : ¬(LindelofSpace TopologyByExample.TightNovak.Space) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.tightNovak_lindelofDegree))
-- tight-novak: countable-pi-weight = true
example : TopologyByExample.CountablePiWeight TopologyByExample.TightNovak.Space :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.tightNovak_piWeight (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- tight-novak: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.TightNovak.Space) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.tightNovak_character))
-- torus-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WTorus := inferInstance
-- torus-oscillating-wedge: aspherical = true
example : TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.asph
-- torus-oscillating-wedge: compact = true
example : CompactSpace TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.compact
-- torus-oscillating-wedge: connected = true
example : PreconnectedSpace TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.connected
-- torus-oscillating-wedge: cw-complex = true
example : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.cw
-- torus-oscillating-wedge: euler-characteristic-zero = true
example : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.euler
-- torus-oscillating-wedge: finite-fundamental-group = false
example : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTorus) :=
    TopologyByExample.Wild.WTorus.finite
-- torus-oscillating-wedge: finitely-many-orbits = false
example : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTorus) :=
    TopologyByExample.Wild.WTorus.orbits
-- torus-oscillating-wedge: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTorus) :=
    TopologyByExample.Wild.WTorus.fpp
-- torus-oscillating-wedge: h-space = true
example : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.hspace
-- torus-oscillating-wedge: homeomorphism-fixed-point-property = true
example : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.hfpp
-- torus-oscillating-wedge: torsion-free-fundamental-group = true
example : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.torsion
-- torus-oscillating-wedge: torsion-free-homology = true
example : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.hom
-- Condition nonempty of torus-oscillating-wedge
example : Nonempty TopologyByExample.Wild.WTorus :=
    inferInstance
-- ultrafilter-rudin-dowker
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterRudinDowker := inferInstance
-- ultrafilter-rudin-dowker: anticompact = true
example : TopologyByExample.AnticompactSpace TopologyByExample.UltrafilterRudinDowker :=
    TopologyByExample.MediumCluster4MainClosures.UltrafilterRudinDowkerClosures.anticompactSpace
-- ultrafilter-rudin-dowker: baire = false
example : ¬(BaireSpace TopologyByExample.UltrafilterRudinDowker) :=
    TopologyByExample.UltrafilterRudinDowker.not_baireSpace
-- ultrafilter-rudin-dowker: biconnected = true
example : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterRudinDowker :=
    TopologyByExample.UltrafilterRudinDowker.biconnectedSpace
-- ultrafilter-rudin-dowker: cardinality-less-than-c = false
example : ¬(Cardinal.mk TopologyByExample.UltrafilterRudinDowker < Cardinal.continuum) :=
    TopologyByExample.MediumCluster4MainClosures.UltrafilterRudinDowkerClosures.not_cardinality_lt_continuum
-- ultrafilter-rudin-dowker: countable-dense-homogeneous = false
example : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.UltrafilterRudinDowker) :=
    TopologyByExample.UltrafilterRudinDowker.not_countableDenseHomogeneousSpace
-- ultrafilter-rudin-dowker: countable-tightness = false
example : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterRudinDowker) :=
    TopologyByExample.MediumCluster4MainClosures.UltrafilterRudinDowkerClosures.not_countablyTightSpace
-- ultrafilter-rudin-dowker: countably-metacompact = false
example : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterRudinDowker) :=
    TopologyByExample.UltrafilterRudinDowker.not_countablyMetacompactSpace
-- ultrafilter-rudin-dowker: first-countable = false
example : ¬(FirstCountableTopology TopologyByExample.UltrafilterRudinDowker) :=
    TopologyByExample.UltrafilterRudinDowker.not_firstCountableTopology
-- ultrafilter-rudin-dowker: has-countable-dispersion-set = true
example : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterRudinDowker :=
    TopologyByExample.MediumCluster4MainClosures.UltrafilterRudinDowkerClosures.hasCountableDispersionSet
-- ultrafilter-rudin-dowker: has-dispersion-point = false
example : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterRudinDowker) :=
    TopologyByExample.UltrafilterRudinDowker.not_hasDispersionPoint
-- ultrafilter-rudin-dowker: homogeneous = false
example : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.UltrafilterRudinDowker) :=
    TopologyByExample.UltrafilterRudinDowker.not_homogeneousSpace
-- ultrafilter-rudin-dowker: hyperconnected = true
example : PreirreducibleSpace TopologyByExample.UltrafilterRudinDowker :=
    TopologyByExample.UltrafilterRudinDowker.preirreducibleSpace
-- ultrafilter-rudin-dowker: kc-square = true
example : TopologyByExample.KCSquare TopologyByExample.UltrafilterRudinDowker :=
    TopologyByExample.KCSquareAttachments.rudin
-- ultrafilter-rudin-dowker: lindelof = false
example : ¬(LindelofSpace TopologyByExample.UltrafilterRudinDowker) :=
    TopologyByExample.MediumCluster4MainClosures.UltrafilterRudinDowkerClosures.not_lindelofSpace
-- ultrafilter-rudin-dowker: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterRudinDowker)) :=
    not_not.mpr TopologyByExample.MediumCluster4MainClosures.UltrafilterRudinDowkerClosures.isMeagre_univ
-- ultrafilter-rudin-dowker: separable = true
example : TopologicalSpace.SeparableSpace TopologyByExample.UltrafilterRudinDowker :=
    TopologyByExample.MediumCluster4MainClosures.UltrafilterRudinDowkerClosures.separableSpace
-- ultrafilter-rudin-dowker: t1 = true
example : T1Space TopologyByExample.UltrafilterRudinDowker :=
    TopologyByExample.UltrafilterRudinDowker.t1Space
-- Condition nonempty of ultrafilter-rudin-dowker
example : Nonempty TopologyByExample.UltrafilterRudinDowker :=
    inferInstance
-- Condition nontrivial of ultrafilter-rudin-dowker
example : Nontrivial TopologyByExample.UltrafilterRudinDowker :=
    inferInstance
-- van-mill-pol-stationary-product
noncomputable example : TopologicalSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary × TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ) := inferInstance
-- van-mill-pol-stationary-product: second-category = false
example : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary × TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ))) :=
    TopologyByExample.CoreProductTransfers.vanMillPolStationaryProduct_not_secondCategory
-- Condition nonempty of van-mill-pol-stationary-product
example : Nonempty (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary × TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ) :=
    inferInstance
-- wheel-without-hub
noncomputable example : TopologicalSpace TopologyByExample.WheelWithoutHub := inferInstance
-- wheel-without-hub: arc-connected = true
example : TopologyByExample.InjectivelyPathConnectedSpace TopologyByExample.WheelWithoutHub :=
    inferInstance
-- wheel-without-hub: cardinality-c = true
example : Cardinal.mk TopologyByExample.WheelWithoutHub = Cardinal.continuum :=
    TopologyByExample.WheelWithoutHub.cardinality_continuum
-- wheel-without-hub: closed-discrete-continuum = true
example : ∃ s : Set TopologyByExample.WheelWithoutHub, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.WheelWithoutHub.exists_closed_discrete_continuum_le
-- wheel-without-hub: completely-metrizable = true
example : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WheelWithoutHub :=
    inferInstance
-- wheel-without-hub: cut-point-space = true
example : TopologyByExample.CutPointSpace TopologyByExample.WheelWithoutHub :=
    TopologyByExample.CutMore.noHub
-- wheel-without-hub: fixed-point-property = false
example : ¬(TopologyByExample.FixedPointProperty TopologyByExample.WheelWithoutHub) :=
    TopologyByExample.WheelWithoutHub.not_fixedPointProperty
-- wheel-without-hub: has-countable-dispersion-set = false
example : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.WheelWithoutHub) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.wheelWithoutHub_not_hasCountableDispersionSet
-- wheel-without-hub: locally-arc-connected = true
example : TopologyByExample.LocallyInjectivelyPathConnectedSpace TopologyByExample.WheelWithoutHub :=
    inferInstance
-- wheel-without-hub: nowhere-locally-compact = false
example : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WheelWithoutHub) :=
    TopologyByExample.WheelWithoutHub.not_nowhere
-- wheel-without-hub: separable-compression = true
example : TopologyByExample.SeparableCompression TopologyByExample.WheelWithoutHub :=
    TopologyByExample.SeparableCompression.wheel
-- wheel-without-hub: simply-connected = false
example : ¬(SimplyConnectedSpace TopologyByExample.WheelWithoutHub) :=
    TopologyByExample.HomotopyMore.wheel
-- wheel-without-hub: weakly-locally-compact = false
example : ¬(WeaklyLocallyCompactSpace TopologyByExample.WheelWithoutHub) :=
    TopologyByExample.WheelWithoutHub.not_weaklyLocallyCompactSpace
-- Condition nonempty of wheel-without-hub
example : Nonempty TopologyByExample.WheelWithoutHub :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces06
