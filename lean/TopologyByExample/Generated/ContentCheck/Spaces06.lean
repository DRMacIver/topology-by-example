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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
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
public import TopologyByExample.Spaces.PsiSpaceFrechetGroup
public import TopologyByExample.Spaces.RSWPol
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
public import TopologyByExample.Theorems.CardinalityOnlyMainClosures
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedDiscreteMetacompactExamples
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteHSpace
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
public import TopologyByExample.Theorems.CountableDispersionSet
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
public import TopologyByExample.Theorems.LocalMoreCircle
public import TopologyByExample.Theorems.LocalMoreCompact
public import TopologyByExample.Theorems.LocalMoreMetric
public import TopologyByExample.Theorems.LocalMorePlanks
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LongOrderArcs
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
public import TopologyByExample.Theorems.SeparationQuotient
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
    TopologyByExample.ArcConnectedSpace (CofiniteTopology X) :=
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
    TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology X) :=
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
    ¬(TopologyByExample.EmbeddedArcs.Connected (CofiniteTopology X)) :=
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
    ¬(TopologyByExample.EmbeddedArcs.Local (CofiniteTopology X)) :=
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
public theorem cert3c06ae41651bf023 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
-- alexandroff-duplicate-cantor: eberlein-compact = true
public theorem certcb3753dabebdc948 : TopologyByExample.EberleinCompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
    TopologyByExample.AlexandroffDuplicateCantor.eberleinCompactSpace
-- alexandroff-duplicate-cantor: first-countable = true
public theorem certd6063128d5604390 : FirstCountableTopology TopologyByExample.AlexandroffDuplicateCantor.Space :=
    TopologyByExample.AlexandroffDuplicateCantor.firstCountableTopology
-- alexandroff-duplicate-cantor: hereditarily-paracompact = true
public theorem cert023141b68814b404 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
    TopologyByExample.AlexandroffDuplicateCantor.hereditarilyParacompactSpace
-- alexandroff-duplicate-cantor: linearly-orderable = false
public theorem cert7cf6b4df6f4558c7 : ¬(∃ o : LinearOrder TopologyByExample.AlexandroffDuplicateCantor.Space, @OrderTopology TopologyByExample.AlexandroffDuplicateCantor.Space _ o.toPreorder) :=
    TopologyByExample.AlexandroffDuplicateCantor.not_linearlyOrderable
-- alexandroff-duplicate-cantor: zero-dimensional = true
public theorem cert71e73d454de9826f : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
    TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
-- Condition nonempty of alexandroff-duplicate-cantor
public theorem cert9b77ea3d789ae7c6 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space :=
    TopologyByExample.AlexandroffDuplicateCantor.nonempty
-- Condition nontrivial of alexandroff-duplicate-cantor
public theorem certdddc4b624362fc0a : Nontrivial TopologyByExample.AlexandroffDuplicateCantor.Space :=
    TopologyByExample.AlexandroffDuplicateCantor.nontrivial
-- bridge-tree-bing-h
noncomputable example : TopologicalSpace TopologyByExample.BridgeProfiles.BingH := inferInstance
-- bridge-tree-bing-h: baire = false
public theorem cert6b045b831ae4ba71 : ¬(BaireSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_baireSpace
-- bridge-tree-bing-h: biconnected = true
public theorem cert259c93e33a5803ad : TopologyByExample.BiconnectedSpace TopologyByExample.BridgeProfiles.BingH :=
    TopologyByExample.BridgeProfiles.BingH.biconnectedSpace
-- bridge-tree-bing-h: cardinality-at-most-2-to-c = false
public theorem cert1ba11fd4bdfcc00b : ¬(Cardinal.mk TopologyByExample.BridgeProfiles.BingH ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.BridgeProfiles.BingH.not_power
-- bridge-tree-bing-h: closed-discrete-continuum = true
public theorem cert08c982e3d8f0c0f5 : ∃ s : Set TopologyByExample.BridgeProfiles.BingH, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.BiconnectedBridgeTree.closed_discrete
-- bridge-tree-bing-h: countable-chain-condition = false
public theorem cert51ea73c5643b35da : ¬(∀ S : Set (Set TopologyByExample.BridgeProfiles.BingH), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.BiconnectedBridgeTree.not_ccc
-- bridge-tree-bing-h: countable-tightness = false
public theorem certad8d070a9e49fa51 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BingSupport.bridge_not_tight
-- bridge-tree-bing-h: countably-metacompact = true
public theorem certc3f9c20e0f044379 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BridgeProfiles.BingH :=
    TopologyByExample.BridgeProfiles.BingH.countablyMetacompactSpace
-- bridge-tree-bing-h: first-countable = false
public theorem cert4cd967b70e5661fb : ¬(FirstCountableTopology TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_firstCountableTopology
-- bridge-tree-bing-h: fully-t4 = false
public theorem cert62c125b4c6c60859 : ¬(TopologyByExample.FullyT4Space TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_fullyT4Space
-- bridge-tree-bing-h: has-countable-dispersion-set = true
public theorem cert335fbab3c268ec94 : TopologyByExample.HasCountableDispersionSet TopologyByExample.BridgeProfiles.BingH :=
    TopologyByExample.BiconnectedBridgeTree.countable_dispersion
-- bridge-tree-bing-h: has-dispersion-point = false
public theorem cert39960b38ab8f3057 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_hasDispersionPoint
-- bridge-tree-bing-h: has-nontrivial-convergent-sequence = true
public theorem cert1e38a08d99053665 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.BridgeProfiles.BingH :=
    TopologyByExample.BiconnectedBridgeTree.has_sequence
-- bridge-tree-bing-h: homeomorphism-fixed-point-property = true
public theorem cert59d1797baf07c6f2 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.BridgeProfiles.BingH :=
    TopologyByExample.BiconnectedBridgeTree.homeomorphismFixedPointProperty
-- bridge-tree-bing-h: homogeneous = false
public theorem cert02eca2786eb6e133 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_homogeneousSpace
-- bridge-tree-bing-h: metacompact = false
public theorem cert0aa4550713ae113a : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_metacompactSpace
-- bridge-tree-bing-h: metrizable = false
public theorem cert68195cbcffa18a33 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_metrizableSpace
-- bridge-tree-bing-h: paracompact = false
public theorem cert2559e0d0812793b1 : ¬(ParacompactSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_paracompactSpace
-- bridge-tree-bing-h: perfectly-normal = true
public theorem cert084e8d727a7d3c95 : PerfectlyNormalSpace TopologyByExample.BridgeProfiles.BingH :=
    TopologyByExample.BridgeProfiles.BingH.perfectlyNormalSpace
-- bridge-tree-bing-h: radial = false
public theorem cert0b9e52b8071ee02d : ¬(TopologyByExample.RadialSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BiconnectedBridgeTree.not_radial
-- bridge-tree-bing-h: second-category = false
public theorem cert3215a242bc59b467 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BridgeProfiles.BingH)) :=
    fun h => h TopologyByExample.BiconnectedBridgeTree.meagre
-- bridge-tree-bing-h: separable = false
public theorem certb2bbbcd08535ac78 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_separableSpace
-- bridge-tree-bing-h: sequentially-discrete = false
public theorem certc6eb0588668415a3 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.BridgeProfiles.BingH) :=
    TopologyByExample.BridgeProfiles.BingH.not_sequentiallyDiscreteSpace
-- bridge-tree-bing-h: t2 = true
public theorem certaaf5f4ab212b0b80 : T2Space TopologyByExample.BridgeProfiles.BingH :=
    TopologyByExample.BridgeProfiles.BingH.t2Space
-- Condition nonempty of bridge-tree-bing-h
public theorem cert9481281fccc7c40d : Nonempty TopologyByExample.BridgeProfiles.BingH :=
    inferInstance
-- Condition nontrivial of bridge-tree-bing-h
public theorem cert4f8fd3e0df6b0d3e : Nontrivial TopologyByExample.BridgeProfiles.BingH :=
    inferInstance
-- club-fan
noncomputable example : TopologicalSpace (TopologyByExample.ClubFan ℕ) := inferInstance
-- club-fan: cardinality-aleph-one = true
public theorem certfe1ddcc22216d67d : Cardinal.mk (TopologyByExample.ClubFan ℕ) = Cardinal.aleph 1 :=
    TopologyByExample.ClubFan.mk_eq_aleph_one
-- Case 1 of club-fan/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert0c14f4a5eca39079 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk (TopologyByExample.ClubFan ℕ) < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.ClubFan.mk_eq_aleph_one
-- Case 2 of club-fan/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert5d802fa2dd2a5a12 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk (TopologyByExample.ClubFan ℕ) < Cardinal.continuum) :=
    TopologyByExample.ClubFan.mk_lt_continuum
-- club-fan: countably-metacompact = false
public theorem certb27c8e1486e71ff8 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClubFan ℕ)) :=
    TopologyByExample.ClubFan.not_countablyMetacompactSpace
-- club-fan: discrete = false
public theorem certb12978859d0c4e8a : ¬(DiscreteTopology (TopologyByExample.ClubFan ℕ)) :=
    TopologyByExample.ClubFan.not_discreteTopology
-- club-fan: locally-connected = false
public theorem cert6d391a3f2386ee58 : ¬(LocallyConnectedSpace (TopologyByExample.ClubFan ℕ)) :=
    TopologyByExample.ClubFan.not_locallyConnectedSpace
-- club-fan: p-space = true
public theorem certad0f8be64469abc3 : TopologyByExample.PSpace (TopologyByExample.ClubFan ℕ) :=
    inferInstance
-- club-fan: radial = false
public theorem certc18b67f00601c12d : ¬(TopologyByExample.RadialSpace (TopologyByExample.ClubFan ℕ)) :=
    TopologyByExample.ClubFan.not_radialSpace
-- club-fan: t1 = true
public theorem cert53f0c3c7377761ef : T1Space (TopologyByExample.ClubFan ℕ) :=
    inferInstance
-- Condition nonempty of club-fan
public theorem cert810fa52ca7cc859d : Nonempty (TopologyByExample.ClubFan ℕ) :=
    ⟨TopologyByExample.ClubFan.apex 0⟩
-- Condition nontrivial of club-fan
public theorem cert6eb0eecab7b3d13c : Nontrivial (TopologyByExample.ClubFan ℕ) :=
    ⟨⟨TopologyByExample.ClubFan.apex 0, TopologyByExample.ClubFan.apex 1, fun h ↦ absurd (TopologyByExample.ClubFan.apex_injective h) (by decide)⟩⟩
-- cofinite-left-ray-rationals
noncomputable example : TopologicalSpace TopologyByExample.CofiniteLeftRayRat := inferInstance
-- cofinite-left-ray-rationals: biconnected = false
public theorem cert6bc09cd8ab3b44ba : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CofiniteLeftRayRat) :=
    TopologyByExample.TailCleanupMainClosures.cofiniteLeftRayRat_not_biconnectedSpace
-- cofinite-left-ray-rationals: compact-open-basis = false
public theorem cert622c1b52e2093cb6 : ¬(PrespectralSpace TopologyByExample.CofiniteLeftRayRat) :=
    TopologyByExample.CofiniteLeftRayRat.not_prespectralSpace
-- cofinite-left-ray-rationals: compact = false
public theorem certc81c2906563e71ed : ¬(CompactSpace TopologyByExample.CofiniteLeftRayRat) :=
    TopologyByExample.CofiniteLeftRayRat.not_compactSpace
-- cofinite-left-ray-rationals: countable = true
public theorem certd3b1774b21806f95 : Countable TopologyByExample.CofiniteLeftRayRat :=
    inferInstance
-- cofinite-left-ray-rationals: hyperconnected = true
public theorem cert58fd8ccaa318392a : PreirreducibleSpace TopologyByExample.CofiniteLeftRayRat :=
    inferInstance
-- cofinite-left-ray-rationals: locally-compact = true
public theorem cert360bf14a448ce5f4 : LocallyCompactSpace TopologyByExample.CofiniteLeftRayRat :=
    inferInstance
-- cofinite-left-ray-rationals: second-countable = true
public theorem certc6d7584c4ec4518d : SecondCountableTopology TopologyByExample.CofiniteLeftRayRat :=
    inferInstance
-- cofinite-left-ray-rationals: t1 = true
public theorem cert8186c530b7d88dea : T1Space TopologyByExample.CofiniteLeftRayRat :=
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
public theorem cert26c5a16fa86a3bdd : Nonempty TopologyByExample.CofiniteLeftRayRat :=
    inferInstance
-- Condition nontrivial of cofinite-left-ray-rationals
public theorem cert12a4529dedc2a902 : Nontrivial TopologyByExample.CofiniteLeftRayRat :=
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
    ¬(TopologyByExample.EmbeddedArcs.Connected (CofiniteTopology X)) := by
  exact TopologyByExample.EmbeddedArcs.cofinite
-- cofinite-naturals: t2 = false, from cofinite-topology/not-hausdorff, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(T2Space (CofiniteTopology X)) := by
  exact TopologyByExample.CofiniteTopology.not_t2Space
-- cofinite-naturals: locally-embedded-arc-connected = false, from cofinite-topology/not-locally-embedded-arc-connected, for every parameter of the hypothesis
example (X : Type u) [h_countable : Countable X] [h_infinite : Infinite X] :
    ¬(TopologyByExample.EmbeddedArcs.Local (CofiniteTopology X)) := by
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
public theorem cert584f6ccdca7c5542 : TopologyByExample.CompactOpenHomeoGroup (CofiniteTopology ℕ) :=
    TopologyByExample.HomeoGroups.cofiniteNat_compactOpenHomeoGroup
-- cofinite-naturals: countable-dense-homogeneous = false
public theorem cert84deeb087f0e62ce : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) :=
    TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
-- cofinite-naturals: countable-homeomorphism-group = false
public theorem certdd0ee12065bc111a : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) :=
    TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
-- cofinite-naturals: homeomorphism-fixed-point-property = false
public theorem cert6b27b75a6102c9e4 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (CofiniteTopology ℕ)) :=
    TopologyByExample.HomeoGroups.cofiniteNat_not_hfpp
-- cofinite-naturals: noetherian = true
public theorem certe6c71363577a9dd4 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) :=
    TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
-- cofinite-naturals: strongly-2-homogeneous = true
public theorem certf41f12802b26a5e7 : TopologyByExample.StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) :=
    TopologyByExample.HomeoGroups.cofiniteNat_stronglyTwoHomogeneous
-- cofinite-naturals: strongly-locally-homogeneous = true
public theorem cert98514fd2f41daa22 : TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ) :=
    TopologyByExample.HomeoGroups.cofiniteNat_slh
-- cofinite-naturals: torsion-homeomorphism-group = false
public theorem cert8b6d17b1a95765fe : ¬(TopologyByExample.TorsionHomeomorphismGroup (CofiniteTopology ℕ)) :=
    TopologyByExample.HomeoGroups.cofiniteNat_not_torsion
-- cofinite-naturals: well-filtered = false
public theorem certd4ef10f2188efaf2 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) :=
    TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
-- cofinite-reals
noncomputable example : TopologicalSpace (CofiniteTopology ℝ) := inferInstance
-- member cofinite-reals of cofinite-topology: hypothesis continuum; witness X := ℝ
example : 𝔠 ≤ #ℝ :=
    TopologyByExample.CofiniteReal.continuum_le
-- cofinite-reals: arc-connected = true, from cofinite-topology/arc-connected, for every parameter of the hypothesis
example (X : Type u) (h_continuum : 𝔠 ≤ #X) :
    TopologyByExample.ArcConnectedSpace (CofiniteTopology X) := by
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
    TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology X) := by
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
    ¬(TopologyByExample.EmbeddedArcs.Connected (CofiniteTopology X)) := by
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
    ¬(TopologyByExample.EmbeddedArcs.Local (CofiniteTopology X)) := by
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
public theorem certd92574ee47123e11 : BaireSpace (CofiniteTopology ℝ) :=
    TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
-- cofinite-reals: cardinality-c = true
public theorem certf1821d337d1cad30 : Cardinal.mk (CofiniteTopology ℝ) = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.withTopology_real
-- cofinite-reals: countable-network = true
public theorem certcf045fc32db3aba3 : TopologyByExample.CountableNetwork (CofiniteTopology ℝ) :=
    TopologyByExample.CofiniteReal.countableNetwork
-- cofinite-reals: noetherian = true
public theorem cert02f5197c1554d45f : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) :=
    TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
-- cofinite-reals: symmetrizable = true
public theorem certaf244de04c7c428f : TopologyByExample.Develop.Symmetrizable (CofiniteTopology ℝ) :=
    TopologyByExample.Develop.cofiniteReal
-- cofinite-reals: weight-at-most-c = true
public theorem certa8b3c64eea48d368 : TopologyByExample.WeightAtMostContinuum (CofiniteTopology ℝ) :=
    TopologyByExample.cofiniteReal_weightAtMostContinuum
-- cofinite-reals: well-filtered = false
public theorem certda1de5bb9a6c54da : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) :=
    TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
-- cofinite-reals: countable-pi-character = false
public theorem cert6f5441089c6bcd33 : ¬(TopologyByExample.CountablePiCharacter (CofiniteTopology ℝ)) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.cofinite_piCharacter))
-- collapsed-erdos-dispersion-space
noncomputable example : TopologicalSpace TopologyByExample.CollapsedErdosInfinity := inferInstance
-- collapsed-erdos-dispersion-space: baire = true
public theorem cert660c77f80622d3da : BaireSpace TopologyByExample.CollapsedErdosInfinity :=
    inferInstance
-- collapsed-erdos-dispersion-space: cardinality-c = true
public theorem certdee102fe79d8deb2 : Cardinal.mk TopologyByExample.CollapsedErdosInfinity = Cardinal.continuum :=
    TopologyByExample.CollapsedErdosInfinity.cardinalityContinuum
-- collapsed-erdos-dispersion-space: compact-open-homeo-group = false
public theorem cert14d85c7e0b644060 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CollapsedErdosInfinity) :=
    TopologyByExample.CollapsedErdosInfinity.not_compactOpenHomeoGroup
-- collapsed-erdos-dispersion-space: first-countable = false
public theorem certab5532829662dab8 : ¬(FirstCountableTopology TopologyByExample.CollapsedErdosInfinity) :=
    TopologyByExample.CollapsedErdosInfinity.not_firstCountableTopology
-- collapsed-erdos-dispersion-space: fixed-point-property = true
public theorem cert6952d7d6740ef87b : TopologyByExample.FixedPointProperty TopologyByExample.CollapsedErdosInfinity :=
    TopologyByExample.CompleteErdosInfinity.collapsed_fixedPointProperty
-- collapsed-erdos-dispersion-space: frechet-urysohn = true
public theorem cert4cfab34bd9b666bf : FrechetUrysohnSpace TopologyByExample.CollapsedErdosInfinity :=
    TopologyByExample.TailCleanupMainClosures.collapsedErdosInfinity_frechetUrysohnSpace
-- collapsed-erdos-dispersion-space: has-dispersion-point = true
public theorem cert5415b99f364d59da : TopologyByExample.HasDispersionPoint TopologyByExample.CollapsedErdosInfinity :=
    inferInstance
-- collapsed-erdos-dispersion-space: paracompact = true
public theorem cert647365c17b8e69b6 : ParacompactSpace TopologyByExample.CollapsedErdosInfinity :=
    inferInstance
-- collapsed-erdos-dispersion-space: perfectly-normal = true
public theorem cert04411f1daf0f01a0 : PerfectlyNormalSpace TopologyByExample.CollapsedErdosInfinity :=
    inferInstance
-- collapsed-erdos-dispersion-space: separable = true
public theorem cert0efec4539b3688f8 : TopologicalSpace.SeparableSpace TopologyByExample.CollapsedErdosInfinity :=
    inferInstance
-- collapsed-erdos-dispersion-space: sigma-compact = false
public theorem cert2ece9ec4d441b727 : ¬(SigmaCompactSpace TopologyByExample.CollapsedErdosInfinity) :=
    TopologyByExample.CollapsedErdosInfinity.not_sigmaCompactSpace
-- collapsed-erdos-dispersion-space: t1 = true
public theorem cert09eaeac6ea24ee93 : T1Space TopologyByExample.CollapsedErdosInfinity :=
    inferInstance
-- Result collapsed-erdos-dispersion-space/collapsed-set: Existence and empty interior of the collapsed set
noncomputable example := @TopologyByExample.CollapsedErdosInfinity.collapsedSet_spec
assert_standard_axioms TopologyByExample.CollapsedErdosInfinity.collapsedSet_spec
-- Result collapsed-erdos-dispersion-space/empty-interior: The collapsed set has empty interior
noncomputable example := @TopologyByExample.CollapsedErdosInfinity.interior_collapsedSet
assert_standard_axioms TopologyByExample.CollapsedErdosInfinity.interior_collapsedSet
-- Condition nonempty of collapsed-erdos-dispersion-space
public theorem certfdf447da859f1d34 : Nonempty TopologyByExample.CollapsedErdosInfinity :=
    inferInstance
-- Condition nontrivial of collapsed-erdos-dispersion-space
public theorem cert7a64dbed0ad704d0 : Nontrivial TopologyByExample.CollapsedErdosInfinity :=
    TopologyByExample.CollapsedErdosInfinity.nontrivial
-- compact-complement
noncomputable example : TopologicalSpace TopologyByExample.CompactComplement := inferInstance
-- compact-complement: arc-connected = true
public theorem certa8bb203cdcd57078 : TopologyByExample.ArcConnectedSpace TopologyByExample.CompactComplement :=
    TopologyByExample.ArcExampleCoverage.compactComplement_arc
-- compact-complement: cardinality-c = true
public theorem certbc655c1fe77b9bcd : Cardinal.mk TopologyByExample.CompactComplement = Cardinal.continuum :=
    Cardinal.mk_real
-- compact-complement: closed-retracts = false
public theorem certedd39172a7992d27 : ¬(TopologyByExample.ClosedRetracts TopologyByExample.CompactComplement) :=
    TopologyByExample.CompactComplement.not_closedRetracts
-- compact-complement: coherent = true
public theorem cert3bf4e8b464321aaa : TopologyByExample.CoherentSpace TopologyByExample.CompactComplement :=
    TopologyByExample.TailCleanupMainClosures.compactComplement_coherentSpace
-- compact-complement: compact = true
public theorem cert764d479764486681 : CompactSpace TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.instCompactSpace
-- compact-complement: contractible = true
public theorem cert3f9b9be70bab691f : ContractibleSpace TopologyByExample.CompactComplement :=
    TopologyByExample.HomotopyMore.compactComplement
-- compact-complement: developable = true
public theorem cert65e4d3ac205f08b0 : TopologyByExample.Develop.Developable TopologyByExample.CompactComplement :=
    TopologyByExample.Develop.compactComplement
-- compact-complement: embedded-arc-connected = true
public theorem certf288dab9a87aa53a : TopologyByExample.EmbeddedArcs.Connected TopologyByExample.CompactComplement :=
    TopologyByExample.EmbeddedArcs.compactComplement
-- compact-complement: fixed-point-property = false
public theorem cert8b1e0aaac25a29f7 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactComplement) :=
    TopologyByExample.CompactComplement.not_fixedPointProperty
-- compact-complement: has-countable-dispersion-set = false
public theorem certb40617c5bcd809be : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactComplement) :=
    TopologyByExample.TailCleanupMainClosures.compactComplement_not_hasCountableDispersionSet
-- compact-complement: homogeneous = true
public theorem cert73ab3d384c3c29d3 : TopologyByExample.HomogeneousSpace TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.homogeneous
-- compact-complement: hyperconnected = true
public theorem cert691c5c977e9e3fc0 : PreirreducibleSpace TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.instPreirreducibleSpace
-- compact-complement: k3-space = false
public theorem cert18cda0942c0acaa4 : ¬(TopologyByExample.CompactTests.KThree TopologyByExample.CompactComplement) :=
    TopologyByExample.CompactTests.complement_not_three
-- compact-complement: locally-arc-connected = true
public theorem certd1514bb3f722c3a0 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.locallyArcConnectedSpace
-- compact-complement: locally-compact = true
public theorem cert50e3cf8f4921173e : LocallyCompactSpace TopologyByExample.CompactComplement :=
    TopologyByExample.LocalMore.compact_complement
-- compact-complement: locally-embedded-arc-connected = false
public theorem certdfc1c286e94e9613 : ¬(TopologyByExample.EmbeddedArcs.Local TopologyByExample.CompactComplement) :=
    TopologyByExample.EmbeddedArcs.compactComplement_local
-- compact-complement: rothberger = false
public theorem cert379e8ac30ef5d116 : ¬(TopologyByExample.CoverGames.Wins .point .one .sequence TopologyByExample.CompactComplement) :=
    TopologyByExample.CoverGames.compact_complement
-- compact-complement: second-category = false
public theorem certab32f039a24f4869 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CompactComplement)) :=
    TopologyByExample.CompactComplement.not_not_isMeagre_univ
-- compact-complement: second-countable = true
public theorem cert6088f11ab98795df : SecondCountableTopology TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.instSecondCountableTopology
-- compact-complement: t1 = true
public theorem certd87e0355feea6351 : T1Space TopologyByExample.CompactComplement :=
    TopologyByExample.CompactComplement.instT1Space
-- compact-complement: ultraconnected = false
public theorem cert346c70f64be6b2c8 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CompactComplement) :=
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
public theorem cert3587915565645d99 : Nonempty TopologyByExample.CompactComplement :=
    inferInstance
-- compact-supercontinuum-star
noncomputable example : TopologicalSpace TopologyByExample.CompactSupercontinuumStar.Space := inferInstance
-- compact-supercontinuum-star: cardinality-at-most-2-to-c = true
public theorem certd52e4723cf24c566 : Cardinal.mk TopologyByExample.CompactSupercontinuumStar.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster5MainClosures.CompactSupercontinuumStarClosures.mk_le_two_pow_continuum
-- compact-supercontinuum-star: connected = true
public theorem certe2d69c23ea20d974 : PreconnectedSpace TopologyByExample.CompactSupercontinuumStar.Space :=
    TopologyByExample.CompactSupercontinuumStar.preconnectedSpace
-- compact-supercontinuum-star: eberlein-compact = true
public theorem cert9a5a578cfbcfdfbe : TopologyByExample.EberleinCompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
    TopologyByExample.CompactSupercontinuumStar.eberleinCompactSpace
-- compact-supercontinuum-star: has-countable-dispersion-set = false
public theorem cert5905adcd0b0f3dce : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactSupercontinuumStar.Space) :=
    TopologyByExample.MediumCluster5MainClosures.CompactSupercontinuumStarClosures.not_hasCountableDispersionSet
-- compact-supercontinuum-star: hereditarily-paracompact = true
public theorem certc49d2dd362b8a2a3 : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.CompactSupercontinuumStar.Space :=
    TopologyByExample.CompactSupercontinuumStar.hereditarilyParacompactSpace
-- compact-supercontinuum-star: locally-arc-connected = true
public theorem certc42d50ad7229f3a1 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactSupercontinuumStar.Space :=
    TopologyByExample.MediumCluster5MainClosures.CompactSupercontinuumStarClosures.locallyArcConnectedSpace
-- compact-supercontinuum-star: weight-at-most-c = false
public theorem certc4d80091520aa512 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CompactSupercontinuumStar.Space) :=
    TopologyByExample.CompactSupercontinuumStar.not_weightAtMostContinuum
-- Condition nonempty of compact-supercontinuum-star
public theorem certe6cfa035474fd511 : Nonempty TopologyByExample.CompactSupercontinuumStar.Space :=
    TopologyByExample.CompactSupercontinuumStar.nonempty
-- Condition nontrivial of compact-supercontinuum-star
public theorem cert84b611f0d848791a : Nontrivial TopologyByExample.CompactSupercontinuumStar.Space :=
    TopologyByExample.CompactSupercontinuumStar.nontrivial
-- convergent-rows
noncomputable example : TopologicalSpace TopologyByExample.ConvergentRows.Point := inferInstance
-- convergent-rows: biconnected = false
public theorem cert66ca79d0eb404ce4 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ConvergentRows.Point) :=
    TopologyByExample.TailCleanupMainClosures.convergentRows_not_biconnectedSpace
-- convergent-rows: coherent = true
public theorem certc3b11157e69a33b6 : TopologyByExample.CoherentSpace TopologyByExample.ConvergentRows.Point :=
    inferInstance
-- convergent-rows: compact = true
public theorem cert99c7501f0b28baf7 : CompactSpace TopologyByExample.ConvergentRows.Point :=
    inferInstance
-- convergent-rows: countable = true
public theorem certa40100a16e33ce16 : Countable TopologyByExample.ConvergentRows.Point :=
    inferInstance
-- convergent-rows: hyperconnected = true
public theorem cert665ef7c3345e408f : PreirreducibleSpace TopologyByExample.ConvergentRows.Point :=
    inferInstance
-- convergent-rows: locally-compact = false
public theorem certef0c423b30d619e2 : ¬(LocallyCompactSpace TopologyByExample.ConvergentRows.Point) :=
    TopologyByExample.ConvergentRows.not_locallyCompactSpace
-- convergent-rows: second-countable = true
public theorem cert0f313ea6b1b53d42 : SecondCountableTopology TopologyByExample.ConvergentRows.Point :=
    inferInstance
-- convergent-rows: t1 = true
public theorem certb03d4c23a3e0b16f : T1Space TopologyByExample.ConvergentRows.Point :=
    inferInstance
-- Condition nonempty of convergent-rows
public theorem certdae8f611fc5210f1 : Nonempty TopologyByExample.ConvergentRows.Point :=
    inferInstance
-- Condition nontrivial of convergent-rows
public theorem cert9abdc59e06b37874 : Nontrivial TopologyByExample.ConvergentRows.Point :=
    inferInstance
-- countable-deletion-apex
noncomputable example : TopologicalSpace TopologyByExample.CountableDeletionApex := inferInstance
-- countable-deletion-apex: anticompact = true
public theorem cert788658c978e9ecf1 : TopologyByExample.AnticompactSpace TopologyByExample.CountableDeletionApex :=
    TopologyByExample.CountableDeletionApex.anticompactSpace
-- countable-deletion-apex: cardinality-c = true
public theorem cert5f9aeef655102273 : Cardinal.mk TopologyByExample.CountableDeletionApex = Cardinal.continuum :=
    TopologyByExample.CountableDeletionApex.cardinal
-- countable-deletion-apex: countable-sets-closed = true
public theorem certcf9121c08100fa7a : TopologyByExample.CountableSetsClosed TopologyByExample.CountableDeletionApex :=
    TopologyByExample.CountableDeletionApex.countableSetsClosed
-- countable-deletion-apex: countable-tightness = false
public theorem certde377ee55970e4ac : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_countablyTightSpace
-- countable-deletion-apex: countably-metacompact = false
public theorem certe5afd01d31e82e7d : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_countablyMetacompactSpace
-- countable-deletion-apex: fixed-point-property = true
public theorem cert3c09dba44a1e0095 : TopologyByExample.FixedPointProperty TopologyByExample.CountableDeletionApex :=
    TopologyByExample.CountableDeletionApex.fixedPointProperty
-- countable-deletion-apex: has-dispersion-point = true
public theorem certa9a33ebeb4daa04e : TopologyByExample.HasDispersionPoint TopologyByExample.CountableDeletionApex :=
    TopologyByExample.CountableDeletionApex.hasDispersionPoint
-- countable-deletion-apex: hereditarily-lindelof = true
public theorem cert6e293bf5ed18ea28 : HereditarilyLindelofSpace TopologyByExample.CountableDeletionApex :=
    TopologyByExample.CountableDeletionApex.hereditarilyLindelofSpace
-- countable-deletion-apex: homogeneous = false
public theorem cert99bbc4f7b3d99a18 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_homogeneousSpace
-- countable-deletion-apex: hyperconnected = false
public theorem certc67595cd2d4d0658 : ¬(PreirreducibleSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_preirreducibleSpace
-- countable-deletion-apex: limit-point-compact = false
public theorem cert4a3d883cf8322e5c : ¬(∀ s : Set TopologyByExample.CountableDeletionApex, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.CountableDeletionApex.not_limitPointCompact
-- countable-deletion-apex: locally-connected = false
public theorem certca90d65a5831718f : ¬(LocallyConnectedSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_locallyConnectedSpace
-- countable-deletion-apex: p-space = false
public theorem cert6e45a2e735195e29 : ¬(TopologyByExample.PSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_pSpace
-- countable-deletion-apex: radial = false
public theorem cert9c560e6a66f8307d : ¬(TopologyByExample.RadialSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_radialSpace
-- countable-deletion-apex: rigid = false
public theorem cert3775eb2d10cf97c5 : ¬(TopologyByExample.RigidSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_rigidSpace
-- countable-deletion-apex: semiregular = false
public theorem cert680ec6dc654bf199 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_semiregularSpace
-- countable-deletion-apex: separable = false
public theorem cert03f63ab0a7ede949 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_separableSpace
-- countable-deletion-apex: strongly-connected = true
public theorem cert5f7df695cd0701db : TopologyByExample.StronglyConnectedSpace TopologyByExample.CountableDeletionApex :=
    TopologyByExample.CountableDeletionApex.stronglyConnectedSpace
-- countable-deletion-apex: t2 = false
public theorem cert0c8201a5077e72c7 : ¬(T2Space TopologyByExample.CountableDeletionApex) :=
    TopologyByExample.CountableDeletionApex.not_t2Space
-- Condition nonempty of countable-deletion-apex
public theorem cert89dde2d9e4a3461a : Nonempty TopologyByExample.CountableDeletionApex :=
    inferInstance
-- Condition nontrivial of countable-deletion-apex
public theorem certa6f816530347f357 : Nontrivial TopologyByExample.CountableDeletionApex :=
    inferInstance
-- countable-power-real-cofinite-fan
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan) := inferInstance
-- countable-power-real-cofinite-fan: countable-tightness = false
public theorem cert687c27df91fdf22d : ¬(TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan)) :=
    TopologyByExample.CorePowerTransfers.RealCofiniteFan.not_countablyTightSpace_pi_nat
-- countable-power-real-cofinite-fan: frechet-urysohn = false
public theorem cert14543a594bab672f : ¬(FrechetUrysohnSpace (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan)) :=
    TopologyByExample.CorePowerTransfers.RealCofiniteFan.not_frechetUrysohnSpace_pi_nat
-- countable-power-real-cofinite-fan: sequential = false
public theorem certc6509e73c0fe74b6 : ¬(SequentialSpace (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan)) :=
    TopologyByExample.CorePowerTransfers.RealCofiniteFan.not_sequentialSpace_pi_nat
-- countable-power-real-cofinite-fan: countable-chain-condition = false
public theorem certa0d412185e5c61f6 : ¬(∀ S : Set (Set (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.FanProduct.cellularity_power))
-- countable-power-real-cofinite-fan: countable-extent = false
public theorem cert223b9c37b09314bc : ¬(∀ s : Set (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.FanProduct.extent_power))
-- countable-power-real-cofinite-fan: gdelta-points = false
public theorem certbd7ca212d15021d7 : ¬(∀ x : (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan), IsGδ ({x} : Set (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.FanProduct.pseudocharacter_power)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- countable-power-real-cofinite-fan: weight-at-most-c = false
public theorem cert57b24b55056d728a : ¬(TopologyByExample.WeightAtMostContinuum (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan)) :=
    mt TopologyByExample.Cardinals.weight_le_continuum_iff.mpr (not_le_of_gt (TopologyByExample.Cardinals.Standard.continuum_lt_dominatingReal.trans_le (TopologyByExample.Cardinals.Standard.FanProduct.character_power.trans (TopologyByExample.Cardinals.character_le_weight _))))
-- countable-power-real-cofinite-fan: first-countable = false
public theorem certb977c3e58d11bdd6 : ¬(FirstCountableTopology (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans TopologyByExample.Cardinals.Standard.continuum_lt_dominatingReal) TopologyByExample.Cardinals.Standard.FanProduct.character_power))
-- countable-power-real-cofinite-fan: countable-pi-character = true
public theorem cert013e51602af45ef9 : TopologyByExample.CountablePiCharacter (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.FanProduct.piCharacter_power (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- Condition nonempty of countable-power-real-cofinite-fan
public theorem certc2132f0394e84687 : Nonempty (ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan) :=
    inferInstance
-- deleted-corkscrew-bernstein-space
noncomputable example : TopologicalSpace TopologyByExample.DeletedCorkscrewBernsteinSpace := inferInstance
-- deleted-corkscrew-bernstein-space: cardinality-c = true
public theorem certdf8e96d12a81c2d2 : Cardinal.mk TopologyByExample.DeletedCorkscrewBernsteinSpace = Cardinal.continuum :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.cardinal_eq_continuum
-- deleted-corkscrew-bernstein-space: completely-regular = false
public theorem cert4ef2304280696d75 : ¬(CompletelyRegularSpace TopologyByExample.DeletedCorkscrewBernsteinSpace) :=
    TopologyByExample.DeletedCorkscrewBernsteinSpace.not_completelyRegularSpace
-- deleted-corkscrew-bernstein-space: connected = true
public theorem certbc9a6c086ba03cf9 : PreconnectedSpace TopologyByExample.DeletedCorkscrewBernsteinSpace :=
    inferInstance
-- deleted-corkscrew-bernstein-space: countable-chain-condition = false
public theorem cert695a6399022226b2 : ¬(∀ S : Set (Set TopologyByExample.DeletedCorkscrewBernsteinSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.not_ccc
-- deleted-corkscrew-bernstein-space: countable-tightness = false
public theorem cert29afc09aa8c5dfa6 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DeletedCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.not_countablyTightSpace
-- deleted-corkscrew-bernstein-space: countably-metacompact = true
public theorem cert479247776db3650f : TopologyByExample.CountablyMetacompactSpace TopologyByExample.DeletedCorkscrewBernsteinSpace :=
    TopologyByExample.DeletedCorkscrewBernsteinSpace.countablyMetacompactSpace
-- deleted-corkscrew-bernstein-space: countably-paracompact = false
public theorem certd2bcbe98320f1f0c : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.not_countablyParacompactSpace
-- deleted-corkscrew-bernstein-space: functionally-hausdorff = true
public theorem cert8e7e790f21b46eff : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DeletedCorkscrewBernsteinSpace :=
    TopologyByExample.DeletedCorkscrewBernsteinSpace.functionallyHausdorffSpace
-- deleted-corkscrew-bernstein-space: has-countable-dispersion-set = false
public theorem cert24bdfdc174e71c7a : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DeletedCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.not_hasCountableDispersionSet
-- deleted-corkscrew-bernstein-space: locally-connected = true
public theorem cert40b4c57d0d68f6f0 : LocallyConnectedSpace TopologyByExample.DeletedCorkscrewBernsteinSpace :=
    inferInstance
-- deleted-corkscrew-bernstein-space: metacompact = false
public theorem certd3a23bf10ba6beb8 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.DeletedCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.not_metacompactSpace
-- deleted-corkscrew-bernstein-space: pseudocompact = false
public theorem cert4ee82b0f1589dffd : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.not_pseudocompactSpace
-- deleted-corkscrew-bernstein-space: regular = true
public theorem cert1fc2fdcb95f28978 : RegularSpace TopologyByExample.DeletedCorkscrewBernsteinSpace :=
    TopologyByExample.DeletedCorkscrewBernsteinSpace.regularSpace
-- deleted-corkscrew-bernstein-space: second-category = false
public theorem cert0cc7ae5645740ebb : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.DeletedCorkscrewBernsteinSpace)) :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.not_secondCategory
-- deleted-corkscrew-bernstein-space: sequentially-discrete = false
public theorem certb162377b67da9a5f : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DeletedCorkscrewBernsteinSpace) :=
    TopologyByExample.MediumCluster7MainClosures.DeletedCorkscrewBernsteinSpace.not_sequentiallyDiscreteSpace
-- deleted-corkscrew-bernstein-space: totally-path-disconnected = true
public theorem cert7743cf0a4d051a8c : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DeletedCorkscrewBernsteinSpace :=
    TopologyByExample.DeletedCorkscrewBernsteinSpace.totallyPathDisconnectedSpace
-- Condition nonempty of deleted-corkscrew-bernstein-space
public theorem certcc870759d6ff174f : Nonempty TopologyByExample.DeletedCorkscrewBernsteinSpace :=
    inferInstance
-- Condition nontrivial of deleted-corkscrew-bernstein-space
public theorem certf3eecf353da06de2 : Nontrivial TopologyByExample.DeletedCorkscrewBernsteinSpace :=
    inferInstance
-- deleted-dieudonne-plank
noncomputable example : TopologicalSpace TopologyByExample.DeletedDieudonnePlank := inferInstance
-- deleted-dieudonne-plank: cardinality-aleph-one = true
public theorem cert8153ef4d4be64aac : Cardinal.mk TopologyByExample.DeletedDieudonnePlank = Cardinal.aleph 1 :=
    TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- deleted-dieudonne-plank: cardinality-at-most-2-to-c = true
public theorem certe82665a0cc3b6a55 : Cardinal.mk TopologyByExample.DeletedDieudonnePlank ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.OrdinalCardinalities.atMost TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- deleted-dieudonne-plank: cardinality-at-most-c = true
public theorem cert65bb86c7719ffe4b : Cardinal.mk TopologyByExample.DeletedDieudonnePlank ≤ Cardinal.continuum :=
    TopologyByExample.cardAtMostContinuum_of_aleph_one TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- Case 1 of deleted-dieudonne-plank/cardinality-c: ch → cardinality-c = true
public theorem certd5d8364a5f0645fc : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.DeletedDieudonnePlank = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- Case 2 of deleted-dieudonne-plank/cardinality-c: ~ch → cardinality-c = false
public theorem cert111a3a9e62a75575 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.DeletedDieudonnePlank = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- Case 1 of deleted-dieudonne-plank/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem certfe46f95b6672caf6 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.DeletedDieudonnePlank < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- Case 2 of deleted-dieudonne-plank/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem cert294c15eef5c7e4c4 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.DeletedDieudonnePlank < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- deleted-dieudonne-plank: countable-chain-condition = false
public theorem cert3d10227a47fc0a0e : ¬(∀ S : Set (Set TopologyByExample.DeletedDieudonnePlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.DeletedDieudonnePlank.not_countableChainCondition
-- deleted-dieudonne-plank: countable-extent = false
public theorem cert89dd48ec01b85cf0 : ¬(∀ s : Set TopologyByExample.DeletedDieudonnePlank, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    TopologyByExample.DeletedDieudonnePlank.not_countableExtent
-- deleted-dieudonne-plank: countable-tightness = false
public theorem certdab60eda16c0e15a : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.TailCleanupMainClosures.deletedDieudonnePlank_not_countablyTightSpace
-- deleted-dieudonne-plank: countably-paracompact = false
public theorem cert2905400f425ffa21 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_countablyParacompactSpace
-- deleted-dieudonne-plank: k1-space = false
public theorem cert86aa19d80fea195a : ¬(CompactlyCoherentSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.CompactTests.deleted
-- deleted-dieudonne-plank: locally-orderable = true
public theorem certc76577a9cffb2a67 : TopologyByExample.LocallyOrderableSpace TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.LocalMore.dieudonne
-- deleted-dieudonne-plank: metacompact = true
public theorem cert4c72632cc9475599 : TopologyByExample.MetacompactSpace TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.DeletedDieudonnePlank.metacompactSpace
-- deleted-dieudonne-plank: normal = false
public theorem certeaf94e5e36371dce : ¬(NormalSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_normalSpace
-- deleted-dieudonne-plank: pseudocompact = false
public theorem certbb032cee8e59b5a5 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_pseudocompactSpace
-- deleted-dieudonne-plank: scattered = true
public theorem cert721363a23668fd85 : TopologyByExample.ScatteredSpace TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.DeletedDieudonnePlank.scatteredSpace
-- deleted-dieudonne-plank: sequential = false
public theorem cert4a6ca1d7d8364e6b : ¬(SequentialSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_sequentialSpace
-- deleted-dieudonne-plank: sequentially-discrete = false
public theorem certe0360cb25c4630a3 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_sequentiallyDiscreteSpace
-- deleted-dieudonne-plank: strongly-kc = true
public theorem cert32c2d3e11a05bc16 : TopologyByExample.StronglyKCSpace TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.DeletedDieudonnePlank.stronglyKC
-- deleted-dieudonne-plank: weakly-lindelof = true
public theorem cert0b12d301ddf6a02b : TopologyByExample.WeaklyLindelofSpace TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.WeaklyLindelofSpace.deleted_plank TopologyByExample.Fortissimo.point
-- deleted-dieudonne-plank: weakly-locally-compact = false
public theorem cert9fddeac1e493a16b : ¬(WeaklyLocallyCompactSpace TopologyByExample.DeletedDieudonnePlank) :=
    TopologyByExample.DeletedDieudonnePlank.not_weaklyLocallyCompactSpace
-- deleted-dieudonne-plank: weight-at-most-c = true
public theorem cert3ce62555dedccac1 : TopologyByExample.WeightAtMostContinuum TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.DeletedDieudonnePlank.weightAtMostContinuum
-- deleted-dieudonne-plank: well-based = true
public theorem cert0f4ea4323840fd11 : TopologyByExample.RadialMore.WellBased TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.RadialMore.deletedD
-- deleted-dieudonne-plank: zero-dimensional = true
public theorem cert60265eba82894f36 : ZeroDimensionalSpace TopologyByExample.DeletedDieudonnePlank :=
    TopologyByExample.DeletedDieudonnePlank.zeroDimensionalSpace
-- deleted-dieudonne-plank: countable-pi-character = false
public theorem cert3acfb3a99b526889 : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.DeletedDieudonnePlank) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_deletedDieudonne))
-- Result deleted-dieudonne-plank/cardinality: Cardinality
noncomputable example := @TopologyByExample.OrdinalCardinalities.deletedDieudonne
assert_standard_axioms TopologyByExample.OrdinalCardinalities.deletedDieudonne
-- Condition nonempty of deleted-dieudonne-plank
public theorem certbbfa71303396fa5d : Nonempty TopologyByExample.DeletedDieudonnePlank :=
    inferInstance
-- deleted-rational-bernstein-niemytzki-corkscrew
noncomputable example : TopologicalSpace TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew := inferInstance
-- deleted-rational-bernstein-niemytzki-corkscrew: cardinality-c = true
public theorem certbf9e14d6b3b6b875 : Cardinal.mk TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew = Cardinal.continuum :=
    TopologyByExample.OpenProblemSpacesMainClosures.deletedRatNiemytzkiCorkscrew_cardinality_c
-- deleted-rational-bernstein-niemytzki-corkscrew: closed-discrete-continuum = true
public theorem cert4b9c6872105b2067 : ∃ s : Set TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.OpenProblemSpacesMainClosures.deletedRatNiemytzkiCorkscrew_closedDiscreteContinuum
-- deleted-rational-bernstein-niemytzki-corkscrew: compact-open-homeo-group = false
public theorem certa5023c61133cbe8d : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew) :=
    TopologyByExample.OpenProblems.Solutions.TbeOp5970.not_compactOpenHomeoGroup
-- deleted-rational-bernstein-niemytzki-corkscrew: completely-regular = false
public theorem cert2989f4d86ff425f8 : ¬(CompletelyRegularSpace TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew) :=
    TopologyByExample.OpenProblemFrontierSpaces.deletedRatNiemytzkiCorkscrew_not_completelyRegular
-- deleted-rational-bernstein-niemytzki-corkscrew: countably-metacompact = true
public theorem certcebe9db617d23bd9 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew :=
    TopologyByExample.S2MillerRefinements.DeletedRatNiemytzkiCorkscrew.countablyMetacompactSpace
-- deleted-rational-bernstein-niemytzki-corkscrew: first-countable = true
public theorem certebf68abbef341248 : FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew :=
    TopologyByExample.OpenProblemFrontierSpaces.deletedRatNiemytzkiCorkscrew_firstCountable
-- deleted-rational-bernstein-niemytzki-corkscrew: pseudocompact = false
public theorem cert383a5c9f932dee51 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew) :=
    TopologyByExample.OpenProblemSpacesMainClosures.deletedRatNiemytzkiCorkscrew_not_pseudocompact
-- deleted-rational-bernstein-niemytzki-corkscrew: regular = true
public theorem certd87baaa40f4e45fd : RegularSpace TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew :=
    inferInstance
-- deleted-rational-bernstein-niemytzki-corkscrew: scattered = false
public theorem cert034a5709a32f1cd0 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew) :=
    TopologyByExample.ScatteredGaps.corkscrew
-- deleted-rational-bernstein-niemytzki-corkscrew: second-category = false
public theorem cert3accb55952286dec : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew)) :=
    TopologyByExample.OpenProblemSpacesMainClosures.deletedRatNiemytzkiCorkscrew_not_secondCategory
-- deleted-rational-bernstein-niemytzki-corkscrew: separable = true
public theorem cert1dca4f8aeb870f69 : TopologicalSpace.SeparableSpace TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew :=
    inferInstance
-- deleted-rational-bernstein-niemytzki-corkscrew: t2 = true
public theorem cert97196b9bd441b1b6 : T2Space TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew :=
    inferInstance
-- deleted-rational-bernstein-niemytzki-corkscrew: totally-separated = true
public theorem certefae6ea49fa390e1 : TotallySeparatedSpace TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew :=
    TopologyByExample.CorkscrewFunctions.deleted_totallySeparated
-- Condition nonempty of deleted-rational-bernstein-niemytzki-corkscrew
public theorem certb55935c84a62211a : Nonempty TopologyByExample.OpenProblemFrontierSpaces.DeletedRatNiemytzkiCorkscrew :=
    by nonempty_of_literal (TopologyByExample.OpenProblemFrontierSpaces.deletedRatNiemytzkiCorkscrew_not_completelyRegular)
-- disjoint-cubes
noncomputable example : TopologicalSpace TopologyByExample.DisjointCubes := inferInstance
-- disjoint-cubes: compact = false
public theorem certa99b97930fbbefda : ¬(CompactSpace TopologyByExample.DisjointCubes) :=
    TopologyByExample.DisjointCubes.not_compactSpace
-- disjoint-cubes: completely-metrizable = true
public theorem certc3b33c42f43920bb : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes :=
    TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
-- disjoint-cubes: connected = false
public theorem cert76c4b9e0d4a7a01c : ¬(PreconnectedSpace TopologyByExample.DisjointCubes) :=
    TopologyByExample.DisjointCubes.not_preconnectedSpace
-- disjoint-cubes: countable-dense-homogeneous = false
public theorem cert54c83fea6bdaeb92 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) :=
    TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
-- disjoint-cubes: countable-dimensional = true
public theorem cert2cab8c64e08cdcfb : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes :=
    TopologyByExample.DisjointCubes.countableDimensionalSpace
-- disjoint-cubes: cw-complex = true
public theorem certd10ffbc99b6012c7 : TopologyByExample.CWComplexSpace TopologyByExample.DisjointCubes :=
    TopologyByExample.CWComplexes.disjointCubes_cw
-- disjoint-cubes: embeddable-in-real-line = false
public theorem cert1235210b40d932fd : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) :=
    TopologyByExample.DisjointCubes.not_embeddableInRealLine
-- disjoint-cubes: finite-dimensional = false
public theorem cert9081633c22375c49 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) :=
    TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
-- disjoint-cubes: has-countable-dispersion-set = false
public theorem cert36ae3a873a3b0dc4 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes) :=
    TopologyByExample.DisjointCubes.not_hasCountableDispersionSet
-- disjoint-cubes: has-isolated-point = false
public theorem cert79726a5290fe25ad : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) :=
    TopologyByExample.DisjointCubes.not_hasIsolatedPoint
-- disjoint-cubes: homogeneous = false
public theorem cert189e49c4be4d377d : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DisjointCubes) :=
    TopologyByExample.DisjointCubes.not_homogeneousSpace
-- disjoint-cubes: locally-compact = true
public theorem certe0635193a3f6dc27 : LocallyCompactSpace TopologyByExample.DisjointCubes :=
    TopologyByExample.DisjointCubes.locallyCompactSpace
-- disjoint-cubes: locally-connected = true
public theorem certf2f914583d10309a : LocallyConnectedSpace TopologyByExample.DisjointCubes :=
    TopologyByExample.DisjointCubes.locallyConnectedSpace
-- disjoint-cubes: punctiform = false
public theorem cert7a39908762b3f64b : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes) :=
    TopologyByExample.DisjointCubes.not_punctiformSpace
-- disjoint-cubes: rigid = false
public theorem cert20f065b9f06722ea : ¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes) :=
    TopologyByExample.DisjointCubes.not_rigidSpace
-- disjoint-cubes: second-countable = true
public theorem certa07382df336aa503 : SecondCountableTopology TopologyByExample.DisjointCubes :=
    TopologyByExample.DisjointCubes.secondCountableTopology
-- disjoint-cubes: t2 = true
public theorem certf019288e0c82d99a : T2Space TopologyByExample.DisjointCubes :=
    TopologyByExample.DisjointCubes.t2Space
-- Condition nonempty of disjoint-cubes
public theorem cert2e8c7b0cb3a659f4 : Nonempty TopologyByExample.DisjointCubes :=
    inferInstance
-- Condition nontrivial of disjoint-cubes
public theorem cert4357d865bd90774f : Nontrivial TopologyByExample.DisjointCubes :=
    inferInstance
-- dispersion-tail-one-point-nat
noncomputable example : TopologicalSpace TopologyByExample.DispersionTailOnePointNat := inferInstance
-- dispersion-tail-one-point-nat: coherent = false
public theorem cert6d6d23115e3d4a8c : ¬(TopologyByExample.CoherentSpace TopologyByExample.DispersionTailOnePointNat) :=
    TopologyByExample.MediumCluster10.dispersionTailOnePointNat_not_coherentSpace
-- dispersion-tail-one-point-nat: compact = true
public theorem cert6b37202885696871 : CompactSpace TopologyByExample.DispersionTailOnePointNat :=
    TopologyByExample.DispersionTailOnePointNat.compactSpace
-- dispersion-tail-one-point-nat: countable = true
public theorem certc360e71b6fadf2b9 : Countable TopologyByExample.DispersionTailOnePointNat :=
    TopologyByExample.DispersionCardinality.tailOnePointNat_countable
-- dispersion-tail-one-point-nat: has-dispersion-point = true
public theorem cert76741de1e15ba21f : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionTailOnePointNat :=
    TopologyByExample.DispersionTailOnePointNat.hasDispersionPoint
-- dispersion-tail-one-point-nat: locally-compact = false
public theorem cert124f980fa4dcd038 : ¬(LocallyCompactSpace TopologyByExample.DispersionTailOnePointNat) :=
    TopologyByExample.MediumCluster10.dispersionTailOnePointNat_not_locallyCompactSpace
-- dispersion-tail-one-point-nat: path-connected = false
public theorem certa9d501951ae4e709 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionTailOnePointNat) :=
    TopologyByExample.DispersionTailOnePointNat.not_pathPreconnectedSpace
-- dispersion-tail-one-point-nat: scattered = true
public theorem certaf7ecd1e23dcdfc3 : TopologyByExample.ScatteredSpace TopologyByExample.DispersionTailOnePointNat :=
    TopologyByExample.DispersionTailOnePointNat.scatteredSpace
-- dispersion-tail-one-point-nat: second-countable = true
public theorem cert86c58ccdd3cda725 : SecondCountableTopology TopologyByExample.DispersionTailOnePointNat :=
    TopologyByExample.MediumCluster10.dispersionTailOnePointNat_secondCountableTopology
-- dispersion-tail-one-point-nat: semiregular = false
public theorem cert1965b0615bc51564 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DispersionTailOnePointNat) :=
    TopologyByExample.MediumCluster10.dispersionTailOnePointNat_not_semiregularSpace
-- dispersion-tail-one-point-nat: strongly-connected = true
public theorem cert4258e6b0606941bf : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionTailOnePointNat :=
    TopologyByExample.DispersionTailOnePointNat.stronglyConnectedSpace
-- Condition nonempty of dispersion-tail-one-point-nat
public theorem cert8fd1c518b802b67d : Nonempty TopologyByExample.DispersionTailOnePointNat :=
    inferInstance
-- Condition nontrivial of dispersion-tail-one-point-nat
public theorem cert9520f3c8062ba53e : Nontrivial TopologyByExample.DispersionTailOnePointNat :=
    inferInstance
-- doubled-bridge-point
noncomputable example : TopologicalSpace TopologyByExample.DoubledBridgePoint := inferInstance
-- doubled-bridge-point: baire = false
public theorem cert8964537cd6f49763 : ¬(BaireSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.DoubledBridgePoint.not_baireSpace
-- doubled-bridge-point: biconnected = true
public theorem certe92cbecefcaca379 : TopologyByExample.BiconnectedSpace TopologyByExample.DoubledBridgePoint :=
    inferInstance
-- doubled-bridge-point: cardinality-c = true
public theorem cert971b352317cd3825 : Cardinal.mk TopologyByExample.DoubledBridgePoint = Cardinal.continuum :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_cardinality_c
-- doubled-bridge-point: compact = false
public theorem cert180eac56dc21b8a3 : ¬(CompactSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.DoubledBridgePoint.not_compactSpace
-- doubled-bridge-point: countable-tightness = true
public theorem certcf98a1c03f0cda3e : TopologyByExample.CountablyTightSpace TopologyByExample.DoubledBridgePoint :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_countablyTightSpace
-- doubled-bridge-point: first-countable = false
public theorem certbb2704f0d8b35abb : ¬(FirstCountableTopology TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.DoubledBridgePoint.not_firstCountableTopology
-- doubled-bridge-point: has-countable-dispersion-set = true
public theorem certe6be7110b058ad05 : TopologyByExample.HasCountableDispersionSet TopologyByExample.DoubledBridgePoint :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_hasCountableDispersionSet
-- doubled-bridge-point: has-dispersion-point = false
public theorem cert8613fe5699042a36 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.DoubledBridgePoint.not_hasDispersionPoint
-- doubled-bridge-point: homogeneous = false
public theorem certfc159797775cf7c0 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.DoubledBridgePoint.not_homogeneousSpace
-- doubled-bridge-point: kc-square = true
public theorem cert6e88c3b6799e196c : TopologyByExample.KCSquare TopologyByExample.DoubledBridgePoint :=
    TopologyByExample.DoubledBridgePoint.kcSquare
-- doubled-bridge-point: lindelof = false
public theorem certe0d45df50e319048 : ¬(LindelofSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_not_lindelofSpace
-- doubled-bridge-point: paracompact = true
public theorem cert9a850438c0036eef : ParacompactSpace TopologyByExample.DoubledBridgePoint :=
    inferInstance
-- doubled-bridge-point: pseudocompact = false
public theorem certd0d7847c2b55f72a : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_not_pseudocompactSpace
-- doubled-bridge-point: second-category = false
public theorem certf26930881699ee50 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.DoubledBridgePoint)) :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_not_secondCategory
-- doubled-bridge-point: semiregular = false
public theorem cert97b348605e247317 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_not_semiregularSpace
-- doubled-bridge-point: separable = false
public theorem cert3d3b6957e84bf28e : ¬(TopologicalSpace.SeparableSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.DoubledBridgePoint.not_separableSpace
-- doubled-bridge-point: sequential = false
public theorem certa15e3ef7d9e0c631 : ¬(SequentialSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_not_sequentialSpace
-- doubled-bridge-point: sequentially-discrete = false
public theorem certe2b081f98979107b : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_not_sequentiallyDiscreteSpace
-- doubled-bridge-point: strongly-connected = false
public theorem certf164582a8a96a82e : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.DoubledBridgePoint.not_stronglyConnectedSpace
-- doubled-bridge-point: t2 = false
public theorem certefe7ebc0feb9236d : ¬(T2Space TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.DoubledBridgePoint.not_t2Space
-- doubled-bridge-point: weakly-locally-compact = false
public theorem cert12a46f417fb24dd2 : ¬(WeaklyLocallyCompactSpace TopologyByExample.DoubledBridgePoint) :=
    TopologyByExample.MediumCluster3MainClosures.doubledBridgePoint_not_weaklyLocallyCompactSpace
-- Condition nonempty of doubled-bridge-point
public theorem cert541e30db249fde82 : Nonempty TopologyByExample.DoubledBridgePoint :=
    inferInstance
-- Condition nontrivial of doubled-bridge-point
public theorem certe61e3d338ad82aba : Nontrivial TopologyByExample.DoubledBridgePoint :=
    inferInstance
-- duplicate-coded-cylinder-space
noncomputable example : TopologicalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) := inferInstance
-- Condition nonempty of duplicate-coded-cylinder-space
public theorem cert5eda3c5e8af3d61e : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.AlexandroffDuplicate.nonempty
-- Condition nontrivial of duplicate-coded-cylinder-space
public theorem certcbd30056b041e195 : Nontrivial (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
    TopologyByExample.AlexandroffDuplicate.nontrivial
-- efimov-non-tight-ord-ad-prod-zd
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond) := inferInstance
-- efimov-non-tight-ord-ad-prod-zd: compact = true
public theorem cert08bcd5353f13ac36 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.compactSpace
-- efimov-non-tight-ord-ad-prod-zd: completely-normal = false
public theorem certb94019160d47e6ec (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.not_completelyNormalSpace
-- efimov-non-tight-ord-ad-prod-zd: contains-beta-nat = false
public theorem cert52aa1b18eb93239a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.not_containsBetaNat
-- efimov-non-tight-ord-ad-prod-zd: countable-chain-condition = false
public theorem cert3666ab476b182443 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.not_ccc
-- efimov-non-tight-ord-ad-prod-zd: countable-tightness = false
public theorem cert8c41dc99f80119b8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.not_countablyTightSpace
-- efimov-non-tight-ord-ad-prod-zd: has-nontrivial-convergent-sequence = false
public theorem cert839e12002c07fe94 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.not_hasNontrivialConvergentSequence
-- efimov-non-tight-ord-ad-prod-zd: t2 = true
public theorem certbb51966dcd2c5737 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.t2Space
-- efimov-non-tight-ord-ad-prod-zd: weight-at-most-c = false
public theorem cert40804e3e67e0f520 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.not_weightAtMostContinuum
-- efimov-non-tight-ord-ad-prod-zd: zero-dimensional = true
public theorem cert87f8feb9b5c18be9 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ZeroDimensionalSpace (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.zeroDimensionalSpace
-- Condition nonempty of efimov-non-tight-ord-ad-prod-zd
public theorem cert511e71d19d60dd32 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.nonempty
-- Condition nontrivial of efimov-non-tight-ord-ad-prod-zd
public theorem cert123b8a2320326f34 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdADProdZd.nontrivial
-- efimov-non-tight-ord-prod-conn
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond) := inferInstance
-- efimov-non-tight-ord-prod-conn: cardinality-at-most-c = false
public theorem certbf0a62d6a8627bb8 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(Cardinal.mk (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond) ≤ Cardinal.continuum) :=
    TopologyByExample.EfimovNonTightOrdProdConn.not_cardinalityAtMostContinuum
-- efimov-non-tight-ord-prod-conn: compact = true
public theorem cert45f34d181ae8fbcb (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompactSpace (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdProdConn.compactSpace
-- efimov-non-tight-ord-prod-conn: completely-normal = false
public theorem cert17797a2c6d020f90 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyNormalSpace (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdProdConn.not_completelyNormalSpace
-- efimov-non-tight-ord-prod-conn: connected = false
public theorem certc0e170cf15ddf16b (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(PreconnectedSpace (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdProdConn.not_preconnectedSpace
-- efimov-non-tight-ord-prod-conn: contains-beta-nat = false
public theorem cert8a9c2b56831b7fe2 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.ContainsBetaNat (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdProdConn.not_containsBetaNat
-- efimov-non-tight-ord-prod-conn: countable-chain-condition = false
public theorem certbac62234f29be919 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.EfimovNonTightOrdProdConn.not_ccc
-- efimov-non-tight-ord-prod-conn: countable-tightness = false
public theorem cert12b4727ea4d0a7db (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdProdConn.not_countablyTightSpace
-- efimov-non-tight-ord-prod-conn: has-nontrivial-convergent-sequence = false
public theorem cert7d08a7febfcbb011 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdProdConn.not_hasNontrivialConvergentSequence
-- efimov-non-tight-ord-prod-conn: t2 = true
public theorem cert986b3d077c005fc7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdProdConn.t2Space
-- efimov-non-tight-ord-prod-conn: weight-at-most-c = true
public theorem cert6752ec4a304e2a2e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdProdConn.weightAtMostContinuum
-- efimov-non-tight-ord-prod-conn: zero-dimensional = false
public theorem cert59272d668190ec39 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(ZeroDimensionalSpace (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond)) :=
    TopologyByExample.EfimovNonTightOrdProdConn.not_zeroDimensionalSpace
-- Condition nonempty of efimov-non-tight-ord-prod-conn
public theorem cert5e8b6191624c62d5 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdProdConn.nonempty
-- Condition nontrivial of efimov-non-tight-ord-prod-conn
public theorem certd1e13ceabc0f15d5 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond) :=
    TopologyByExample.EfimovNonTightOrdProdConn.nontrivial
-- either-or
noncomputable example : TopologicalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
-- either-or: almost-discrete = true
public theorem cert0ac963e9f96a3669 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
    TopologyByExample.EitherOr.almost
-- either-or: coherent = true
public theorem certf4cd9fcd661d2d6c : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
    TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
-- either-or: d-space = true
public theorem cert0949fde5a63aa127 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
    TopologyByExample.DomainTheorySeedValues.eitherOr_dSpace
-- either-or: noetherian = false
public theorem certbaa51cb627c01f13 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
    TopologyByExample.DomainTheorySeedValues.eitherOr_not_noetherianSpace
-- Result either-or/interval-description: The either–or topology on $[-1, 1]$
noncomputable example := @TopologyByExample.nonempty_homeomorph_eitherOrTopology
assert_standard_axioms TopologyByExample.nonempty_homeomorph_eitherOrTopology
-- erdos-norm-extension
noncomputable example : TopologicalSpace TopologyByExample.ErdosNormExtension := inferInstance
-- erdos-norm-extension: cardinality-c = true
public theorem cert509c91c748c48398 : Cardinal.mk TopologyByExample.ErdosNormExtension = Cardinal.continuum :=
    TopologyByExample.ErdosNormExtension.cardinalityContinuum
-- erdos-norm-extension: compact-open-homeo-group = false
public theorem certd421943756478bd8 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ErdosNormExtension) :=
    TopologyByExample.ErdosNormExtension.not_compactOpenHomeoGroup
-- erdos-norm-extension: completely-metrizable = true
public theorem cert7d7c0c38a4ed541c : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension :=
    inferInstance
-- erdos-norm-extension: second-countable = true
public theorem cert8109b49316bc1052 : SecondCountableTopology TopologyByExample.ErdosNormExtension :=
    inferInstance
-- erdos-norm-extension: totally-disconnected = true
public theorem certc7e64fb836ec5514 : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension :=
    inferInstance
-- erdos-norm-extension: totally-separated = false
public theorem cert1f649fc4bad1920e : ¬(TotallySeparatedSpace TopologyByExample.ErdosNormExtension) :=
    TopologyByExample.ErdosNormExtension.not_totallySeparatedSpace
-- Result erdos-norm-extension/norm-graph: The norm graph preserves the topology
noncomputable example := @TopologyByExample.ErdosNormExtension.isEmbedding_embed
assert_standard_axioms TopologyByExample.ErdosNormExtension.isEmbedding_embed
-- Condition nonempty of erdos-norm-extension
public theorem cert8ec4fa763b74db5e : Nonempty TopologyByExample.ErdosNormExtension :=
    inferInstance
-- erdos-space
noncomputable example : TopologicalSpace TopologyByExample.ErdosSpace := inferInstance
-- erdos-space: admits-topological-group-structure = true
public theorem cert0c84f50f0eb29d5c : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.ErdosSpace :=
    TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
-- erdos-space: cardinality-c = true
public theorem certff80c11bb18901bb : Cardinal.mk TopologyByExample.ErdosSpace = Cardinal.continuum :=
    TopologyByExample.ErdosSpace.cardinalityContinuum
-- erdos-space: compact-open-homeo-group = false
public theorem cert44d3ec84187d6039 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ErdosSpace) :=
    TopologyByExample.ErdosSpace.not_compactOpenHomeoGroup
-- erdos-space: embeddable-in-euclidean-space = true
public theorem certb587ff3001448c95 : TopologyByExample.EuclideanEmbeddable TopologyByExample.ErdosSpace :=
    TopologyByExample.EuclideanEmbeddable.erdos
-- erdos-space: has-isolated-point = false
public theorem certd2a9fdb2a8a63384 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ErdosSpace) :=
    TopologyByExample.ErdosSpace.not_hasIsolatedPoint
-- erdos-space: menger = false
public theorem cert252b78a03e8c982c : ¬(TopologyByExample.CoverGames.Wins .point .fin .sequence TopologyByExample.ErdosSpace) :=
    TopologyByExample.MengerMore.erdos
-- erdos-space: metrizable = true
public theorem cert1829f5308bcc0a3a : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace :=
    inferInstance
-- erdos-space: second-category = false
public theorem certbaf6ac45a59c2f24 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ErdosSpace)) :=
    TopologyByExample.ErdosSpace.not_secondCategory
-- erdos-space: second-countable = true
public theorem cert9af4c5d8d7562f9f : SecondCountableTopology TopologyByExample.ErdosSpace :=
    inferInstance
-- erdos-space: sigma-compact = false
public theorem certa0a7b30acf4f1a84 : ¬(SigmaCompactSpace TopologyByExample.ErdosSpace) :=
    TopologyByExample.ErdosSpace.not_sigmaCompactSpace
-- erdos-space: strongly-2-homogeneous = true
public theorem certe7733446957e2b02 : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.ErdosSpace :=
    TopologyByExample.ErdosSpace.stronglyTwoHomogeneousSpace
-- erdos-space: totally-separated = true
public theorem certfa81ab43b5a1b42e : TotallySeparatedSpace TopologyByExample.ErdosSpace :=
    inferInstance
-- erdos-space: zero-dimensional = false
public theorem cert4f8e8f120216650c : ¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace) :=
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
public theorem cert5941f6a5463dd988 : Nonempty TopologyByExample.ErdosSpace :=
    inferInstance
-- Condition nontrivial of erdos-space
public theorem cert7f4cfcd9bfffb797 : Nontrivial TopologyByExample.ErdosSpace :=
    inferInstance
-- finite-erdos-star
noncomputable example : TopologicalSpace TopologyByExample.FiniteErdosStar.Space := inferInstance
-- finite-erdos-star: completely-metrizable = true
public theorem cert35ade9c30f57fd1e : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.FiniteErdosStar.Space :=
    TopologyByExample.FiniteErdosStar.isCompletelyMetrizableSpace
-- finite-erdos-star: dim-at-most-one = false
public theorem cert152c152fb88c48c0 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.FiniteErdosStar.Space) :=
    TopologyByExample.FiniteErdosStar.not_dimAtMostOne
-- finite-erdos-star: finite-dimensional = true
public theorem certa091ad0d74427bda : TopologyByExample.FiniteDimensionalSpace TopologyByExample.FiniteErdosStar.Space :=
    TopologyByExample.FiniteErdosStar.finiteDimensional
-- finite-erdos-star: fixed-point-property = true
public theorem cert1e5c729ec3c580c0 : TopologyByExample.FixedPointProperty TopologyByExample.FiniteErdosStar.Space :=
    TopologyByExample.FiniteErdosStar.fixedPointProperty
-- finite-erdos-star: has-dispersion-point = true
public theorem certf368aa133b300206 : TopologyByExample.HasDispersionPoint TopologyByExample.FiniteErdosStar.Space :=
    TopologyByExample.FiniteErdosStar.hasDispersionPoint
-- finite-erdos-star: rigid = false
public theorem cert61ee41194e03ed0a : ¬(TopologyByExample.RigidSpace TopologyByExample.FiniteErdosStar.Space) :=
    TopologyByExample.FiniteErdosStar.not_rigid
-- finite-erdos-star: separable = true
public theorem cert3786a61b986b4d55 : TopologicalSpace.SeparableSpace TopologyByExample.FiniteErdosStar.Space :=
    TopologyByExample.FiniteErdosStar.separableSpace
-- Condition nonempty of finite-erdos-star
public theorem certd241a4b7b4867662 : Nonempty TopologyByExample.FiniteErdosStar.Space :=
    ⟨TopologyByExample.FiniteErdosStar.tip⟩
-- franklin-rajagopalan-power
noncomputable example : TopologicalSpace (ℕ → TopologyByExample.FranklinRajagopalan) := inferInstance
-- franklin-rajagopalan-power: cardinality-c = true
public theorem cert9a1a3311cd43f93c : Cardinal.mk (ℕ → TopologyByExample.FranklinRajagopalan) = Cardinal.continuum :=
    TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalanPower
-- franklin-rajagopalan-power: completely-normal = false
public theorem certe20f4d7e5281f432 : ¬(CompletelyNormalSpace (ℕ → TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace
-- Case 1 of franklin-rajagopalan-power/first-countable: tower-number-aleph-one → first-countable = true
public theorem cert56c942409c4e5cb5 : (TopologyByExample.towerNumber = Cardinal.aleph 1) → (FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan)) :=
    TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq
-- Case 2 of franklin-rajagopalan-power/first-countable: ~tower-number-aleph-one → first-countable = false
public theorem certbf2ef00bbb562986 : (¬(TopologyByExample.towerNumber = Cardinal.aleph 1)) → (¬(FirstCountableTopology (ℕ → TopologyByExample.FranklinRajagopalan))) :=
    TopologyByExample.FranklinRajagopalanPower.not_firstCountableTopology_of_towerNumber_ne
-- franklin-rajagopalan-power: normal = true
public theorem cert57185a37f0162924 : NormalSpace (ℕ → TopologyByExample.FranklinRajagopalan) :=
    TopologyByExample.FranklinRajagopalanPower.instNormalSpace
-- Result franklin-rajagopalan-power/closures-in-compactification-power: Points outside the closure of a closed set in the power of the one-point compactification
noncomputable example := @TopologyByExample.FranklinRajagopalan.notMem_closure_image_of_isStationary
assert_standard_axioms TopologyByExample.FranklinRajagopalan.notMem_closure_image_of_isStationary
-- Condition nonempty of franklin-rajagopalan-power
public theorem cert556fb22c6522e6ab : Nonempty (ℕ → TopologyByExample.FranklinRajagopalan) :=
    inferInstance
-- franklin-rajagopalan-power-plus-compactification
noncomputable example : TopologicalSpace ((ℕ → TopologyByExample.FranklinRajagopalan) ⊕ OnePoint TopologyByExample.RationalSequence) := inferInstance
-- gap-grid
noncomputable example : TopologicalSpace TopologyByExample.Spaces.GapGrid.X := inferInstance
-- gap-grid: abelian-homeomorphism-group = true
public theorem certc2b07a5b3a126101 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X :=
    TopologyByExample.Spaces.GapGrid.abelian
-- gap-grid: alexandrov = true
public theorem cert0a1eb4c7322c1a00 : AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X :=
    inferInstance
-- gap-grid: anticompact = false
public theorem cert518f66734557c87c : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Spaces.GapGrid.X) :=
    TopologyByExample.MediumCluster10.gapGrid_not_anticompactSpace
-- gap-grid: coherent = true
public theorem cert0435f234f7f8afc5 : TopologyByExample.CoherentSpace TopologyByExample.Spaces.GapGrid.X :=
    TopologyByExample.MediumCluster10.gapGrid_coherentSpace
-- gap-grid: completely-normal = false
public theorem cert2c53b9d025630962 : ¬(CompletelyNormalSpace TopologyByExample.Spaces.GapGrid.X) :=
    TopologyByExample.MediumCluster10.gapGrid_not_completelyNormalSpace
-- gap-grid: countable = true
public theorem certfb4f8814bcd11129 : Countable TopologyByExample.Spaces.GapGrid.X :=
    inferInstance
-- gap-grid: hyperconnected = true
public theorem cert93ee47ea0bbaa44c : PreirreducibleSpace TopologyByExample.Spaces.GapGrid.X :=
    TopologyByExample.Spaces.GapGrid.hyperconnected
-- gap-grid: t0 = true
public theorem cert719729cb233adf80 : T0Space TopologyByExample.Spaces.GapGrid.X :=
    TopologyByExample.Spaces.GapGrid.t0Space
-- gap-grid: t1 = false
public theorem certecda0163bfdd87c3 : ¬(T1Space TopologyByExample.Spaces.GapGrid.X) :=
    TopologyByExample.Spaces.GapGrid.not_t1
-- gap-grid: ultraconnected = true
public theorem certc329196c40f7548e : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.GapGrid.X :=
    TopologyByExample.MediumCluster10.gapGrid_ultraconnectedSpace
-- gap-grid: uniquely-homogeneous = true
public theorem cert63f3a37f2a67316d : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X :=
    TopologyByExample.Spaces.GapGrid.unique
-- hewitt-bernstein-tpd
noncomputable example : TopologicalSpace TopologyByExample.HewittBernsteinTPD.Space := inferInstance
-- hewitt-bernstein-tpd: cardinality-c = true
public theorem cert99c6ef1196169f9f : Cardinal.mk TopologyByExample.HewittBernsteinTPD.Space = Cardinal.continuum :=
    TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.cardinal_eq_continuum
-- hewitt-bernstein-tpd: countable-chain-condition = false
public theorem cert0c204552e9f853fb : ¬(∀ S : Set (Set TopologyByExample.HewittBernsteinTPD.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_ccc
-- hewitt-bernstein-tpd: countably-metacompact = true
public theorem cert3595cfb2ac731c70 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittBernsteinTPD.Space :=
    TopologyByExample.HewittBernsteinTPD.countablyMetacompactSpace
-- hewitt-bernstein-tpd: countably-paracompact = false
public theorem cert8a1660743fe1ca69 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_countablyParacompactSpace
-- hewitt-bernstein-tpd: frechet-urysohn = false
public theorem certbf06ed4a7108f1dc : ¬(FrechetUrysohnSpace TopologyByExample.HewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_frechetUrysohnSpace
-- hewitt-bernstein-tpd: has-countable-dispersion-set = false
public theorem certa32914fd60d46afc : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_hasCountableDispersionSet
-- hewitt-bernstein-tpd: locally-connected = true
public theorem cert3b7dfbfc0fdfbd08 : LocallyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space :=
    TopologyByExample.HewittBernsteinTPD.locallyConnectedSpace
-- hewitt-bernstein-tpd: metacompact = false
public theorem cert68221f0159512b82 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
    TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_metacompactSpace
-- hewitt-bernstein-tpd: regular = true
public theorem certb842742d200c88c2 : RegularSpace TopologyByExample.HewittBernsteinTPD.Space :=
    TopologyByExample.HewittBernsteinTPD.regularSpace
-- hewitt-bernstein-tpd: second-category = false
public theorem cert81ae37e1bb6ab524 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittBernsteinTPD.Space)) :=
    TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_secondCategory
-- hewitt-bernstein-tpd: sequential = true
public theorem certe55197faea456538 : SequentialSpace TopologyByExample.HewittBernsteinTPD.Space :=
    TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.sequentialSpace
-- hewitt-bernstein-tpd: strongly-connected = true
public theorem certb0c682bb28f6a501 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space :=
    TopologyByExample.HewittBernsteinTPD.stronglyConnectedSpace
-- hewitt-bernstein-tpd: subsingleton = false
public theorem certca782b2348e9edfe : ¬(Subsingleton TopologyByExample.HewittBernsteinTPD.Space) :=
    TopologyByExample.HewittBernsteinTPD.not_subsingleton
-- hewitt-bernstein-tpd: totally-path-disconnected = true
public theorem cert636627c8e4d434ab : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space :=
    TopologyByExample.HewittBernsteinTPD.totallyPathDisconnectedSpace
-- Condition nonempty of hewitt-bernstein-tpd
public theorem certa6c51b4a14fe1d6f : Nonempty TopologyByExample.HewittBernsteinTPD.Space :=
    inferInstance
-- Condition nontrivial of hewitt-bernstein-tpd
public theorem cert2606f370538d4789 : Nontrivial TopologyByExample.HewittBernsteinTPD.Space :=
    inferInstance
-- hewitt-condensed-bernstein-niemytzki
noncomputable example : TopologicalSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space := inferInstance
-- hewitt-condensed-bernstein-niemytzki: cardinality-c = true
public theorem cert360967b95bd12090 : Cardinal.mk TopologyByExample.HewittCondensedBernsteinNiemytzki.Space = Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinNiemytzki_card_eq
-- hewitt-condensed-bernstein-niemytzki: countable-chain-condition = false
public theorem cert3d35b9b70e624e42 : ¬(∀ S : Set (Set TopologyByExample.HewittCondensedBernsteinNiemytzki.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinNiemytzki_not_ccc
-- hewitt-condensed-bernstein-niemytzki: countably-metacompact = true
public theorem cert3d11f7b4a8b73b66 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space :=
    TopologyByExample.HewittCondensedBernsteinNiemytzki.countablyMetacompactSpace
-- hewitt-condensed-bernstein-niemytzki: countably-paracompact = false
public theorem cert3466ce8530ba6f0d : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinNiemytzki_not_countablyParacompactSpace
-- hewitt-condensed-bernstein-niemytzki: frechet-urysohn = false
public theorem cert61fd12161f41e84f : ¬(FrechetUrysohnSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinNiemytzki_not_frechetUrysohnSpace
-- hewitt-condensed-bernstein-niemytzki: has-countable-dispersion-set = false
public theorem certe378cc8fbc2f2191 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittCondensedBernsteinNiemytzki.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinNiemytzki_not_hasCountableDispersionSet
-- hewitt-condensed-bernstein-niemytzki: locally-path-connected = true
public theorem cert91f01db1f94ff499 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space :=
    TopologyByExample.HewittCondensedBernsteinNiemytzki.locallyPathConnectedSpace
-- hewitt-condensed-bernstein-niemytzki: metacompact = false
public theorem cert84c5234391972af4 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinNiemytzki_not_metacompactSpace
-- hewitt-condensed-bernstein-niemytzki: regular = true
public theorem cert1b8a2d413ac28d1f : RegularSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space :=
    TopologyByExample.HewittCondensedBernsteinNiemytzki.regularSpace
-- hewitt-condensed-bernstein-niemytzki: second-category = false
public theorem certfb50b43717590e02 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittCondensedBernsteinNiemytzki.Space)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinNiemytzki_not_secondCategory
-- hewitt-condensed-bernstein-niemytzki: sequential = true
public theorem cert622ab4aa999f21da : SequentialSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinNiemytzki_sequentialSpace
-- hewitt-condensed-bernstein-niemytzki: strongly-connected = true
public theorem cert9be97c3d7b29621c : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinNiemytzki.Space :=
    TopologyByExample.HewittCondensedBernsteinNiemytzki.stronglyConnectedSpace
-- hewitt-condensed-bernstein-niemytzki: subsingleton = false
public theorem certcdc5f97ae44cd184 : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinNiemytzki.Space) :=
    TopologyByExample.HewittCondensedBernsteinNiemytzki.not_subsingleton
-- hewitt-condensed-bernstein-niemytzki: t2 = true
public theorem certbe5c3d046d621eb5 : T2Space TopologyByExample.HewittCondensedBernsteinNiemytzki.Space :=
    TopologyByExample.HewittCondensedBernsteinNiemytzki.t2Space
-- Condition nonempty of hewitt-condensed-bernstein-niemytzki
public theorem cert15d9c1dc71258f10 : Nonempty TopologyByExample.HewittCondensedBernsteinNiemytzki.Space :=
    inferInstance
-- Condition nontrivial of hewitt-condensed-bernstein-niemytzki
public theorem cert3531613b5258c98c : Nontrivial TopologyByExample.HewittCondensedBernsteinNiemytzki.Space :=
    inferInstance
-- hewitt-condensed-comb
noncomputable example : TopologicalSpace TopologyByExample.HewittCondensedComb := inferInstance
-- hewitt-condensed-comb: cardinality-c = true
public theorem cert6fabef6aa7beec33 : Cardinal.mk TopologyByExample.HewittCondensedComb = Cardinal.continuum :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedComb_card_eq
-- hewitt-condensed-comb: countable-chain-condition = false
public theorem cert240c73ee288d76c1 : ¬(∀ S : Set (Set TopologyByExample.HewittCondensedComb), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedComb_not_ccc
-- hewitt-condensed-comb: countably-metacompact = true
public theorem cert0582dc88733a258e : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedComb :=
    TopologyByExample.HewittCondensedComb.countablyMetacompactSpace
-- hewitt-condensed-comb: countably-paracompact = false
public theorem cert72becc2c944dcb89 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedComb) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedComb_not_countablyParacompactSpace
-- hewitt-condensed-comb: frechet-urysohn = false
public theorem cert28d4b2cf495ca504 : ¬(FrechetUrysohnSpace TopologyByExample.HewittCondensedComb) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedComb_not_frechetUrysohnSpace
-- hewitt-condensed-comb: has-countable-dispersion-set = false
public theorem certc48b0828c110b91c : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittCondensedComb) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedComb_not_hasCountableDispersionSet
-- hewitt-condensed-comb: locally-connected = false
public theorem certf68a614d516d8369 : ¬(LocallyConnectedSpace TopologyByExample.HewittCondensedComb) :=
    TopologyByExample.HewittCondensedComb.not_locallyConnectedSpace
-- hewitt-condensed-comb: metacompact = false
public theorem cert10a2fb1164b5946e : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedComb) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedComb_not_metacompactSpace
-- hewitt-condensed-comb: path-connected = true
public theorem cert7be0c547faa3a65f : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedComb :=
    TopologyByExample.HewittCondensedComb.pathPreconnectedSpace
-- hewitt-condensed-comb: regular = true
public theorem cert3676b5ec2c44b346 : RegularSpace TopologyByExample.HewittCondensedComb :=
    TopologyByExample.HewittCondensedComb.regularSpace
-- hewitt-condensed-comb: second-category = false
public theorem cert87a28a26e26025c8 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittCondensedComb)) :=
    TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedComb_not_secondCategory
-- hewitt-condensed-comb: sequential = true
public theorem cert1bde722d3f6feb68 : SequentialSpace TopologyByExample.HewittCondensedComb :=
    TopologyByExample.HewittBaseCondensation.sequential_comb
-- hewitt-condensed-comb: strongly-connected = true
public theorem certad36bfa6b8e7f698 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedComb :=
    TopologyByExample.HewittCondensedComb.stronglyConnectedSpace
-- hewitt-condensed-comb: subsingleton = false
public theorem cert1e1ca76c3d5deaa3 : ¬(Subsingleton TopologyByExample.HewittCondensedComb) :=
    TopologyByExample.HewittCondensedComb.not_subsingleton
-- hewitt-condensed-comb: t2 = true
public theorem certc752ce16f838770f : T2Space TopologyByExample.HewittCondensedComb :=
    TopologyByExample.HewittCondensedComb.t2Space
-- Condition nonempty of hewitt-condensed-comb
public theorem cert5ccc34f90e57845e : Nonempty TopologyByExample.HewittCondensedComb :=
    inferInstance
-- Condition nontrivial of hewitt-condensed-comb
public theorem cert0a7009d70df0c52b : Nontrivial TopologyByExample.HewittCondensedComb :=
    inferInstance
-- interlaced-intervals-plus-baire
noncomputable example : TopologicalSpace (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) := inferInstance
-- interlaced-intervals-plus-baire: linearly-orderable = false
public theorem cert98693dece75e4231 : ¬(∃ o : LinearOrder (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)), @OrderTopology (TopologyByExample.PolishInterlace.Space ⊕ (ℕ → ℕ)) _ o.toPreorder) :=
    TopologyByExample.PolishInterlace.not_orderable_baire
-- klein-bottle-cross-sphere-cylinder
noncomputable example : TopologicalSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval) := inferInstance
-- klein-bottle-cross-sphere-cylinder: homogeneous = false
public theorem cert19340ddd2c5bfacb : ¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval)) :=
    TopologyByExample.KleinProducts.Sphere.cylinder
-- klein-bottle-paired-cylinders
noncomputable example : TopologicalSpace TopologyByExample.CWKleinBottle.Double := inferInstance
-- klein-bottle-paired-cylinders: aspherical = true
public theorem cert59a66aa6242741e2 : TopologyByExample.AsphericalSpace TopologyByExample.CWKleinBottle.Double :=
    TopologyByExample.CWKleinBottle.Double.asph
-- klein-bottle-paired-cylinders: compact = true
public theorem certeac8a51c3cc37243 : CompactSpace TopologyByExample.CWKleinBottle.Double :=
    TopologyByExample.CWKleinBottle.Double.compact
-- klein-bottle-paired-cylinders: connected = true
public theorem cert04f1d8b29780dbce : PreconnectedSpace TopologyByExample.CWKleinBottle.Double :=
    TopologyByExample.CWKleinBottle.Double.connected
-- klein-bottle-paired-cylinders: cw-complex = true
public theorem cert677df9dd6fba804b : TopologyByExample.CWComplexSpace TopologyByExample.CWKleinBottle.Double :=
    TopologyByExample.CWKleinBottle.Double.cw
-- klein-bottle-paired-cylinders: euler-characteristic-zero = true
public theorem cert769da478491eb250 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.CWKleinBottle.Double :=
    TopologyByExample.CWKleinBottle.Double.eulerZero
-- klein-bottle-paired-cylinders: finitely-many-orbits = false
public theorem certe6edfb530d27647e : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CWKleinBottle.Double) :=
    TopologyByExample.CWKleinBottle.Double.orbits
-- klein-bottle-paired-cylinders: homeomorphism-fixed-point-property = false
public theorem cert828830bcd4ceb7fd : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CWKleinBottle.Double) :=
    TopologyByExample.CWKleinBottle.Double.hfpp
-- klein-bottle-paired-cylinders: torsion-free-homology = false
public theorem cert809629e8b32aa2ac : ¬(TopologyByExample.TorsionFreeHomologySpace TopologyByExample.CWKleinBottle.Double) :=
    TopologyByExample.CWKleinBottle.Double.homology
-- klein-bottle-paired-cylinders: trivial-first-homology = false
public theorem cert7566566a26ecf302 : ¬(TopologyByExample.TrivialFirstHomologySpace TopologyByExample.CWKleinBottle.Double) :=
    TopologyByExample.CWKleinBottle.Double.first
-- Condition nonempty of klein-bottle-paired-cylinders
public theorem cert0eafc3aaecf2a16f : Nonempty TopologyByExample.CWKleinBottle.Double :=
    inferInstance
-- kunen-ch-corson-cube
noncomputable example (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologicalSpace (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) := inferInstance
-- kunen-ch-corson-cube: cardinality-c = true
public theorem certa6ed211fc856c30f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Cardinal.mk (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) = Cardinal.continuum :=
    TopologyByExample.CardinalityOnlyMainClosures.kunenChCorsonCube_cardinalityContinuum required_pos_ch
-- kunen-ch-corson-cube: compact = true
public theorem cert505faa2f0ae320c2 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : CompactSpace (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonCube.compactSpace
-- kunen-ch-corson-cube: completely-normal = false
public theorem cert9e2c691ae5a5a1cc (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(CompletelyNormalSpace (TopologyByExample.KunenChCorsonCube.Space required_pos_ch)) :=
    TopologyByExample.KunenChCorsonCube.not_completelyNormalSpace
-- kunen-ch-corson-cube: corson-compact = true
public theorem certeececa2975ad5242 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.CorsonCompactSpace (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonCube.corsonCompactSpace
-- kunen-ch-corson-cube: countable-chain-condition = true
public theorem cert42ec31e0ab2fd2c3 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ∀ S : Set (Set (TopologyByExample.KunenChCorsonCube.Space required_pos_ch)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.KunenChCorsonCube.ccc
-- kunen-ch-corson-cube: first-countable = true
public theorem certc734dfc5b9a5971f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : FirstCountableTopology (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonCube.firstCountableTopology
-- kunen-ch-corson-cube: separable = false
public theorem cert460d515d2afa598f (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.KunenChCorsonCube.Space required_pos_ch)) :=
    TopologyByExample.KunenChCorsonCube.not_separableSpace
-- kunen-ch-corson-cube: t2 = true
public theorem cert342474016a4dd144 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : T2Space (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonCube.t2Space
-- kunen-ch-corson-cube: weight-at-most-c = true
public theorem cert3b570942219ed780 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : TopologyByExample.WeightAtMostContinuum (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonCube.weightAtMostContinuum
-- kunen-ch-corson-cube: zero-dimensional = true
public theorem cert093fb7ba471c8172 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : ZeroDimensionalSpace (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonCube.zeroDimensionalSpace
-- Condition nonempty of kunen-ch-corson-cube
public theorem cert6a42d56a0df9c3a5 (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nonempty (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonCube.nonempty
-- Condition nontrivial of kunen-ch-corson-cube
public theorem cert2edc52a22f61d4af (required_pos_ch : Cardinal.continuum.{0} = Cardinal.aleph 1) : Nontrivial (TopologyByExample.KunenChCorsonCube.Space required_pos_ch) :=
    TopologyByExample.KunenChCorsonCube.nontrivial
-- long-circle
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.OpenLongRay) := inferInstance
-- long-circle: arc-connected = true
public theorem cert0b8f13a9e9f8759e : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
    TopologyByExample.LongCircle.arcConnectedSpace
-- long-circle: countable-tightness = false
public theorem cert537230b2282851b2 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
-- long-circle: cozero-complemented = false
public theorem certe518fa2d45ed71b5 : ¬(TopologyByExample.CozeroComplementedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.CozeroMore.longCircle
-- long-circle: has-cut-point = false
public theorem certc29920ab6b942bad : ¬(TopologyByExample.HasCutPoint (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.CutMore.longCircle
-- long-circle: hereditarily-realcompact = false
public theorem cert9f9d412d40ba1f1d : ¬(TopologyByExample.HereditarilyRealcompactSpace (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.OpenLongRay.not_hereditarilyRealcompact
-- long-circle: locally-connected = true
public theorem cert75579d5c778ee52d : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
    TopologyByExample.LongCircle.locallyConnectedSpace
-- long-circle: locally-orderable = true
public theorem certfd87f42f6ef740eb : TopologyByExample.LocallyOrderableSpace (OnePoint TopologyByExample.OpenLongRay) :=
    TopologyByExample.LocalMore.circle
-- long-circle: locally-path-connected = false
public theorem cert5519082b81c4dd13 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.LongCircle.not_locallyPathConnectedSpace
-- long-circle: radial = true
public theorem cert6f494e1c21ffe1c6 : TopologyByExample.RadialSpace (OnePoint TopologyByExample.OpenLongRay) :=
    TopologyByExample.CompactHausdorff.longCircle_radial
-- long-circle: sequential = false
public theorem cert1a7cc2dc4f606b90 : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.LongCircle.not_sequentialSpace
-- long-circle: strongly-kc = false
public theorem cert124a387990b78dff : ¬(TopologyByExample.StronglyKCSpace (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.LongCircle.not_stronglyKC
-- long-circle: well-based = false
public theorem cert0c3511860ae268f3 : ¬(TopologyByExample.RadialMore.WellBased (OnePoint TopologyByExample.OpenLongRay)) :=
    TopologyByExample.RadialMore.circle
-- long-circle: weight-at-most-c = true
public theorem cert4d4e7918657eb53f : TopologyByExample.WeightAtMostContinuum (OnePoint TopologyByExample.OpenLongRay) :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_longCircle.trans Cardinal.aleph_one_le_continuum)
-- long-circle: countable-pi-character = true
public theorem certcd391ca6332a68df : TopologyByExample.CountablePiCharacter (OnePoint TopologyByExample.OpenLongRay) :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.piCharacter_longCircle)
-- Result long-circle/closed-long-ray-quotient: The closed long ray with its end points identified
noncomputable example := @TopologyByExample.LongCircle.exists_isQuotientMap_closedLongRay
assert_standard_axioms TopologyByExample.LongCircle.exists_isQuotientMap_closedLongRay
-- Condition nonempty of long-circle
public theorem certf7966a89aa1a310d : Nonempty (OnePoint TopologyByExample.OpenLongRay) :=
    inferInstance
-- Condition nontrivial of long-circle
public theorem certc2e4f70606d2aac5 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) :=
    inferInstance
-- mad-psi-space
noncomputable example : TopologicalSpace TopologyByExample.MADPsiSpace := inferInstance
-- mad-psi-space: cardinality-c = true
public theorem cert809bf80c3bcc99b4 : Cardinal.mk TopologyByExample.MADPsiSpace = Cardinal.continuum :=
    TopologyByExample.MADPsiSpace.cardinality_continuum
-- mad-psi-space: countably-compact = false
public theorem certf6c3a93051b7506e : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) :=
    TopologyByExample.MADPsiSpace.not_countablyCompactSpace
-- mad-psi-space: countably-metacompact = true
public theorem cert3325a1e899c226e3 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace :=
    inferInstance
-- mad-psi-space: countably-paracompact = false
public theorem certcd457adecc36b8d4 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) :=
    TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
-- mad-psi-space: developable = true
public theorem cert5e7619f26cd67da1 : TopologyByExample.Develop.Developable TopologyByExample.MADPsiSpace :=
    TopologyByExample.SatX2.developable_psiSpace
-- mad-psi-space: first-countable = true
public theorem certe94eb08e8bccd1ae : FirstCountableTopology TopologyByExample.MADPsiSpace :=
    inferInstance
-- mad-psi-space: pseudocompact = true
public theorem certfde2de56825ea28d : TopologyByExample.PseudocompactSpace TopologyByExample.MADPsiSpace :=
    inferInstance
-- mad-psi-space: scattered = true
public theorem certdaaf1a2da25aded9 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace :=
    inferInstance
-- mad-psi-space: separable = true
public theorem cert1096f98cf55f7b30 : TopologicalSpace.SeparableSpace TopologyByExample.MADPsiSpace :=
    inferInstance
-- mad-psi-space: t2 = true
public theorem certa683b0b2ca9c3ae5 : T2Space TopologyByExample.MADPsiSpace :=
    inferInstance
-- mad-psi-space: weakly-locally-compact = true
public theorem cert40ac68e3c510ef28 : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace :=
    inferInstance
-- mad-psi-space: zero-dimensional = true
public theorem cert5ca9a26634183c78 : ZeroDimensionalSpace TopologyByExample.MADPsiSpace :=
    inferInstance
-- Result mad-psi-space/no-frechet-urysohn-group-embedding: No embedding in a Fréchet–Urysohn group
noncomputable example := @TopologyByExample.MADPsiSpace.not_isEmbedding_frechetUrysohnGroup
assert_standard_axioms TopologyByExample.MADPsiSpace.not_isEmbedding_frechetUrysohnGroup
-- Condition nonempty of mad-psi-space
public theorem cert7de4f081ff758149 : Nonempty TopologyByExample.MADPsiSpace :=
    inferInstance
-- miller-nyikos-deleted-corkscrew-blowup
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) := inferInstance
-- miller-nyikos-deleted-corkscrew-blowup: biconnected = true
public theorem cert586fd3abbf8b8885 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.BiconnectedSpace (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.biconnectedSpace required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: completely-regular = false
public theorem cert3971593c265b4a43 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(CompletelyRegularSpace (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.not_completelyRegularSpace required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: countably-metacompact = false
public theorem cert3349e42985e3f457 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.not_countablyMetacompactSpace required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: first-countable = true
public theorem certe45d656fbe3894c4 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : FirstCountableTopology (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosDeletedCorkscrewBlowUp.firstCountableTopology required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: functionally-hausdorff = true
public theorem cert316a4dfb9d83fba5 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.functionallyHausdorffSpace required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: has-countable-dispersion-set = true
public theorem cert2d37703ad32d5ee5 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.HasCountableDispersionSet (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosDeletedCorkscrewBlowUp.hasCountableDispersionSet required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: has-dispersion-point = false
public theorem cert169d4489b6a39be7 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.not_hasDispersionPoint required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: pseudocompact = false
public theorem certa435c63a19c45c13 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond)) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosDeletedCorkscrewBlowUp.not_pseudocompactSpace required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: regular = true
public theorem cert705ca86136344233 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : RegularSpace (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.regularSpace required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: separable = true
public theorem cert2229bf42dcd9ddda (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace.SeparableSpace (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.SwingleMillerMainClosures.MillerNyikosDeletedCorkscrewBlowUp.separableSpace required_pos_diamond
-- miller-nyikos-deleted-corkscrew-blowup: t2 = true
public theorem cert16fb68f1ba6252ad (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.t2Space required_pos_diamond
-- Condition nonempty of miller-nyikos-deleted-corkscrew-blowup
public theorem cert30cca6c224eecf04 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.nonempty required_pos_diamond
-- Condition nontrivial of miller-nyikos-deleted-corkscrew-blowup
public theorem cert933f5551765aa909 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp required_pos_diamond) :=
    TopologyByExample.MillerNyikosDeletedCorkscrewBlowUp.nontrivial required_pos_diamond
-- nonseparable-rigid-cw-complex
noncomputable example : TopologicalSpace TopologyByExample.NonseparableRigidCW.Space := inferInstance
-- nonseparable-rigid-cw-complex: cardinality-at-most-2-to-c = false
public theorem certb14377d479031e5d : ¬(Cardinal.mk TopologyByExample.NonseparableRigidCW.Space ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.NonseparableRigidCW.not_mk_le
-- nonseparable-rigid-cw-complex: countable-chain-condition = false
public theorem cert238761046a7cafcd : ¬(∀ S : Set (Set TopologyByExample.NonseparableRigidCW.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.NonseparableRigidCW.cellData.not_ccc
-- nonseparable-rigid-cw-complex: cw-complex = true
public theorem cert82ddc5c8341f0798 : TopologyByExample.CWComplexSpace TopologyByExample.NonseparableRigidCW.Space :=
    inferInstance
-- nonseparable-rigid-cw-complex: first-countable = false
public theorem cert680399df06406022 : ¬(FirstCountableTopology TopologyByExample.NonseparableRigidCW.Space) :=
    TopologyByExample.NonseparableRigidCW.cellData.not_firstCountable
-- nonseparable-rigid-cw-complex: lindelof = false
public theorem cert60cee0dc2002970f : ¬(LindelofSpace TopologyByExample.NonseparableRigidCW.Space) :=
    TopologyByExample.NonseparableRigidCW.cellData.not_lindelof
-- nonseparable-rigid-cw-complex: rigid = true
public theorem cert239252ef4f1990f5 : TopologyByExample.RigidSpace TopologyByExample.NonseparableRigidCW.Space :=
    inferInstance
-- nonseparable-rigid-cw-complex: separable = false
public theorem certdb449febd8b632a3 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.NonseparableRigidCW.Space) :=
    TopologyByExample.NonseparableRigidCW.cellData.not_separable
-- Condition nonempty of nonseparable-rigid-cw-complex
public theorem cert3fd76003d892c601 : Nonempty TopologyByExample.NonseparableRigidCW.Space :=
    inferInstance
-- Condition nontrivial of nonseparable-rigid-cw-complex
public theorem cert714da954ec95730f : Nontrivial TopologyByExample.NonseparableRigidCW.Space :=
    inferInstance
-- nyikos-bernstein-space
noncomputable example (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologicalSpace (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) := inferInstance
-- nyikos-bernstein-space: cardinality-c = true
public theorem cert1d3630af323b4614 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Cardinal.mk (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) = Cardinal.continuum :=
    TopologyByExample.NyikosBernsteinSpace.cardinality_continuum required_pos_diamond
-- nyikos-bernstein-space: completely-normal = true
public theorem certdb90b69920f34deb (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : CompletelyNormalSpace (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) :=
    inferInstance
-- nyikos-bernstein-space: connected = true
public theorem cert6e2df1207206a7af (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : PreconnectedSpace (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) :=
    inferInstance
-- nyikos-bernstein-space: countable-chain-condition = false
public theorem cert50ed057b005589f0 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(∀ S : Set (Set (TopologyByExample.NyikosBernsteinSpace required_pos_diamond)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.NyikosBernsteinSpace.not_ccc required_pos_diamond
-- nyikos-bernstein-space: countably-metacompact = false
public theorem cert3afe93d75ffb474a (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.NyikosBernsteinSpace required_pos_diamond)) :=
    by exact TopologyByExample.NyikosBernsteinSpace.not_countablyMetacompactSpace required_pos_diamond
-- nyikos-bernstein-space: frechet-urysohn = false
public theorem cert6f94331873596472 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(FrechetUrysohnSpace (TopologyByExample.NyikosBernsteinSpace required_pos_diamond)) :=
    TopologyByExample.NyikosBernsteinSpace.not_frechetUrysohnSpace required_pos_diamond
-- nyikos-bernstein-space: has-countable-dispersion-set = false
public theorem certe34ecf53c424a04e (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.NyikosBernsteinSpace required_pos_diamond)) :=
    TopologyByExample.NyikosBernsteinSpace.not_hasCountableDispersionSet required_pos_diamond
-- nyikos-bernstein-space: locally-connected = true
public theorem cert2336628699a78132 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : LocallyConnectedSpace (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) :=
    inferInstance
-- nyikos-bernstein-space: second-category = false
public theorem cert885c7f4226ebad7f (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.NyikosBernsteinSpace required_pos_diamond))) :=
    fun h => h (TopologyByExample.NyikosBernsteinSpace.isMeagre_univ required_pos_diamond)
-- nyikos-bernstein-space: sequential = true
public theorem cert69c196311d90d973 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : SequentialSpace (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) :=
    TopologyByExample.NyikosBernsteinSpace.sequentialSpace required_pos_diamond
-- nyikos-bernstein-space: t2 = true
public theorem cert842d09ada495f980 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : T2Space (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) :=
    inferInstance
-- nyikos-bernstein-space: totally-path-disconnected = true
public theorem cert3f631c1011e4ea68 (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) :=
    inferInstance
-- Condition nonempty of nyikos-bernstein-space
public theorem certec5d0378377bdd0d (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nonempty (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) :=
    inferInstance
-- Condition nontrivial of nyikos-bernstein-space
public theorem certf36ab5fab4809d6f (required_pos_diamond : TopologyByExample.OrdinalCombinatorics.Diamond) : Nontrivial (TopologyByExample.NyikosBernsteinSpace required_pos_diamond) :=
    inferInstance
-- one-point-todorcevic-strong-s
noncomputable example (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : TopologicalSpace TopologyByExample.OnePointTodorcevicStrongS := inferInstance
-- one-point-todorcevic-strong-s: frechet-urysohn = true
public theorem certa71675e1842ad81b (required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : FrechetUrysohnSpace TopologyByExample.OnePointTodorcevicStrongS :=
    TopologyByExample.onePoint_todorcevicStrongS_frechetUrysohn required_pos_bounding_2d_number_2d_aleph_2d_one
-- Condition nonempty of one-point-todorcevic-strong-s
public theorem cert6904f7a8ff6c9db2 (_required_pos_bounding_2d_number_2d_aleph_2d_one : TopologyByExample.CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) : Nonempty TopologyByExample.OnePointTodorcevicStrongS :=
    inferInstance
-- opc-hewitt-condensed-bernstein-cone
noncomputable example : TopologicalSpace TopologyByExample.OpcHewittCondensedBernsteinCone := inferInstance
-- opc-hewitt-condensed-bernstein-cone: arc-connected = true
public theorem cert362ee6fdd55f3729 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
    TopologyByExample.OpcHewittCondensedBernsteinCone.arcConnectedSpace
-- opc-hewitt-condensed-bernstein-cone: locally-connected = true
public theorem cert722b3a7a6731ba9e : LocallyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
    TopologyByExample.OpcHewittCondensedBernsteinCone.locallyConnectedSpace
-- opc-hewitt-condensed-bernstein-cone: strongly-connected = true
public theorem cert1a4b3be7380fde8b : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
    TopologyByExample.OpcHewittCondensedBernsteinCone.stronglyConnectedSpace
-- Condition nonempty of opc-hewitt-condensed-bernstein-cone
public theorem certb2417ff5336137d6 : Nonempty TopologyByExample.OpcHewittCondensedBernsteinCone :=
    inferInstance
-- Condition nontrivial of opc-hewitt-condensed-bernstein-cone
public theorem certbb41fb08e4fbe364 : Nontrivial TopologyByExample.OpcHewittCondensedBernsteinCone :=
    TopologyByExample.OpcHewittCondensedBernsteinCone.nontrivial
-- opc-hewitt-star-doubled-circle
noncomputable example : TopologicalSpace TopologyByExample.OpcHewittStarDoubledCircle := inferInstance
-- opc-hewitt-star-doubled-circle: arc-connected = true
public theorem certe610fff4e600cfcf : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
    TopologyByExample.OpcHewittStarDoubledCircle.arcConnectedSpace
-- opc-hewitt-star-doubled-circle: locally-arc-connected = false
public theorem certd5b109a93d553f14 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
    TopologyByExample.OpcHewittStarDoubledCircle.not_locallyArcConnectedSpace
-- opc-hewitt-star-doubled-circle: locally-path-connected = true
public theorem cert8d3abde2c8792d62 : LocallyPathConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
    TopologyByExample.OpcHewittStarDoubledCircle.locallyPathConnectedSpace
-- opc-hewitt-star-doubled-circle: strongly-connected = true
public theorem certa7d95c7bd8ea7e52 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
    TopologyByExample.OpcHewittStarDoubledCircle.stronglyConnectedSpace
-- Condition nonempty of opc-hewitt-star-doubled-circle
public theorem certe010e44b00904345 : Nonempty TopologyByExample.OpcHewittStarDoubledCircle :=
    inferInstance
-- Condition nontrivial of opc-hewitt-star-doubled-circle
public theorem cert2467fcbbf251b2a0 : Nontrivial TopologyByExample.OpcHewittStarDoubledCircle :=
    TopologyByExample.OpcHewittStarDoubledCircle.nontrivial
-- opc-sequential-fan
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.SequentialFan) := inferInstance
-- opc-sequential-fan: kc-space = true
public theorem certe05f774ee998ae14 : TopologyByExample.KCSpace (OnePoint TopologyByExample.SequentialFan) :=
    TopologyByExample.DomainTheorySeedValues.opcSequentialFan_kcSpace
-- opc-sequential-fan: semiregular = true
public theorem certb9bf29f2e928fb34 : TopologyByExample.SemiregularSpace (OnePoint TopologyByExample.SequentialFan) :=
    TopologyByExample.OpcSequentialFan.semiregularSpace
-- opc-sequential-fan: first-countable = false
public theorem certe349b5fba83ded3d : ¬(FirstCountableTopology (OnePoint TopologyByExample.SequentialFan)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one TopologyByExample.Cardinals.Standard.aleph_one_le_dominating) TopologyByExample.Cardinals.Standard.Fan.character_opc.ge))
-- Result opc-sequential-fan/metric-fan: It is also the one-point compactification of the metric fan
noncomputable example := @TopologyByExample.OpcSequentialFan.nonempty_homeomorph_onePoint_metricFan
assert_standard_axioms TopologyByExample.OpcSequentialFan.nonempty_homeomorph_onePoint_metricFan
-- Condition nonempty of opc-sequential-fan
public theorem certd1ae3c64eab44ec6 : Nonempty (OnePoint TopologyByExample.SequentialFan) :=
    inferInstance
-- opc-wilansky-ultrafilter-space
noncomputable example : TopologicalSpace (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) := inferInstance
-- opc-wilansky-ultrafilter-space: unique-sequential-limits = false
public theorem cert876f578bfe3ced93 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space)) :=
    TopologyByExample.Spaces.WilanskyUltrafilterSpace.not_uniqueSequentialLimits_onePoint
-- opc-wilansky-ultrafilter-space: gdelta-points = false
public theorem cert11a5fc574f191e4e : ¬(∀ x : (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space), IsGδ ({x} : Set (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space))) :=
    fun h ↦ by have := TopologyByExample.t1Space_of_gdeltaPoints h; exact (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.opcWilansky_pseudocharacter)) (TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mpr h)
-- opc-wilansky-ultrafilter-space: countable-spread = false
public theorem cert9705166cc5921758 : ¬(TopologyByExample.CountableSpread (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space)) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.opcWilansky_spread))
-- opc-wilansky-ultrafilter-space: cardinality-2-to-c = true
public theorem cert5c2dd8f98c0d63fe : Cardinal.mk (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.opcWilansky_size
-- opc-wilansky-ultrafilter-space: countable-tightness = true
public theorem certf07b3bef02130e9a : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    TopologyByExample.Cardinals.tightness_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.opcWilansky_tightness (TopologyByExample.Cardinals.aleph0_le_tightness _))
-- Condition nonempty of opc-wilansky-ultrafilter-space
public theorem cert3684e91f763a52b2 : Nonempty (OnePoint TopologyByExample.Spaces.WilanskyUltrafilterSpace.Space) :=
    inferInstance
-- open-nat-tychonoff-plank
noncomputable example : TopologicalSpace TopologyByExample.OpenNatTychonoffPlank := inferInstance
-- open-nat-tychonoff-plank: biconnected = false
public theorem cert0e7f7bb841584e6b : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.OpenNatTychonoffPlank.not_biconnectedSpace
-- open-nat-tychonoff-plank: cardinality-at-most-2-to-c = true
public theorem cert5cf831d718774e4a : Cardinal.mk TopologyByExample.OpenNatTychonoffPlank ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.cardinal_le_two_pow_continuum
-- Case 1 of open-nat-tychonoff-plank/cardinality-c: ch → cardinality-c = true
public theorem cert73c444d87dee5a35 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (Cardinal.mk TopologyByExample.OpenNatTychonoffPlank = Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.openNatTychonoffPlank_cardinality
-- Case 2 of open-nat-tychonoff-plank/cardinality-c: ~ch → cardinality-c = false
public theorem certbaa83debb95125ed : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (¬(Cardinal.mk TopologyByExample.OpenNatTychonoffPlank = Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.openNatTychonoffPlank_cardinality
-- Case 1 of open-nat-tychonoff-plank/cardinality-less-than-c: ch → cardinality-less-than-c = false
public theorem cert383538354e7ffdc4 : (Cardinal.continuum.{0} = Cardinal.aleph 1) → (¬(Cardinal.mk TopologyByExample.OpenNatTychonoffPlank < Cardinal.continuum)) :=
    TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.openNatTychonoffPlank_cardinality
-- Case 2 of open-nat-tychonoff-plank/cardinality-less-than-c: ~ch → cardinality-less-than-c = true
public theorem certafd289138ff5f177 : (¬(Cardinal.continuum.{0} = Cardinal.aleph 1)) → (Cardinal.mk TopologyByExample.OpenNatTychonoffPlank < Cardinal.continuum) :=
    TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.openNatTychonoffPlank_cardinality
-- open-nat-tychonoff-plank: coherent = true
public theorem cert3aca113fccd6e9af : TopologyByExample.CoherentSpace TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.coherentSpace
-- open-nat-tychonoff-plank: completely-normal = false
public theorem cert54d45dd891b06ca5 : ¬(CompletelyNormalSpace TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.OpenNatTychonoffPlank.not_completelyNormalSpace
-- open-nat-tychonoff-plank: contractible = true
public theorem cert8941742222eaf2a6 : ContractibleSpace TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.OpenNatExtension.contractible
-- open-nat-tychonoff-plank: countable-tightness = false
public theorem certb4f8727d5b8023d0 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.not_countablyTightSpace
-- open-nat-tychonoff-plank: countable = false
public theorem cert8b219944d88cdcf5 : ¬(Countable TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.ExtensionCardinality.open_plank
-- open-nat-tychonoff-plank: countably-metacompact = false
public theorem cert22ce8f5292a63bba : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.OpenNatTychonoffPlank.not_countablyMetacompactSpace
-- open-nat-tychonoff-plank: h-space = true
public theorem certec0249c3c9bb6867 : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.OpenNatExtension.admitsHSpace
-- open-nat-tychonoff-plank: has-countable-dispersion-set = true
public theorem certa4d3e9124f00373c : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.hasCountableDispersionSet
-- open-nat-tychonoff-plank: locally-compact = true
public theorem cert541be7a0ccf58f9d : LocallyCompactSpace TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.locallyCompactSpace
-- open-nat-tychonoff-plank: locally-connected = false
public theorem cert23712130d8bb8483 : ¬(LocallyConnectedSpace TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.OpenNatTychonoffPlank.not_locallyConnectedSpace
-- open-nat-tychonoff-plank: locally-relatively-compact = false
public theorem certe23ceab911aefc70 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.not_locallyRelativelyCompactSpace
-- open-nat-tychonoff-plank: scattered = true
public theorem cert3209e4e939acf6bf : TopologyByExample.ScatteredSpace TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.OpenNatTychonoffPlank.scatteredSpace
-- open-nat-tychonoff-plank: semiregular = false
public theorem cert3d318281206e3006 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.not_semiregularSpace
-- open-nat-tychonoff-plank: separable = false
public theorem cert3f96cf0d4dbb2849 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenNatTychonoffPlank) :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.not_separableSpace
-- open-nat-tychonoff-plank: sigma-locally-compact = true
public theorem cert69e4b1eb056bcaa8 : SigmaCompactSpace TopologyByExample.OpenNatTychonoffPlank ∧ WeaklyLocallyCompactSpace TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.MediumCluster7MainClosures.OpenNatTychonoffPlank.sigmaLocallyCompactSpace
-- open-nat-tychonoff-plank: ultraconnected = true
public theorem cert28da3de924c65517 : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.OpenNatTychonoffPlank.ultraconnectedSpace
-- open-nat-tychonoff-plank: weakly-locally-compact = true
public theorem certe9867b8e2fbb72af : WeaklyLocallyCompactSpace TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.OpenNatExtension.weaklyLocallyCompact
-- open-nat-tychonoff-plank: cardinality-aleph-one = true
public theorem certda029bde6b04a5ad : Cardinal.mk TopologyByExample.OpenNatTychonoffPlank = Cardinal.aleph 1 :=
    TopologyByExample.Cardinals.Standard.mk_openNatTychonoff
-- open-nat-tychonoff-plank: weight-at-most-c = true
public theorem cert7d87e8d16227b2f6 : TopologyByExample.WeightAtMostContinuum TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.Cardinals.weight_le_continuum_iff.mp (TopologyByExample.Cardinals.Standard.weight_openNatTychonoff.trans Cardinal.aleph_one_le_continuum)
-- open-nat-tychonoff-plank: countable-pi-character = false
public theorem certa76744c9992d45cd : ¬(TopologyByExample.CountablePiCharacter TopologyByExample.OpenNatTychonoffPlank) :=
    mt TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_aleph_one) TopologyByExample.Cardinals.Standard.piCharacter_openNatTychonoff))
-- Condition nonempty of open-nat-tychonoff-plank
public theorem cert1e2767366ee0ab8a : Nonempty TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.OpenNatTychonoffPlank.nonempty
-- Condition nontrivial of open-nat-tychonoff-plank
public theorem cert39d540076bed54a9 : Nontrivial TopologyByExample.OpenNatTychonoffPlank :=
    TopologyByExample.OpenNatTychonoffPlank.nontrivial
-- oscillating-cylinder
noncomputable example : TopologicalSpace TopologyByExample.OscillatingCylinder := inferInstance
-- oscillating-cylinder: compact = true
public theorem cert4b03b59e3461ace6 : CompactSpace TopologyByExample.OscillatingCylinder :=
    TopologyByExample.OscillatingCylinder.compact
-- oscillating-cylinder: contractible = true
public theorem certd3a6df3f7d996122 : ContractibleSpace TopologyByExample.OscillatingCylinder :=
    TopologyByExample.OscillatingCylinder.contractible
-- oscillating-cylinder: cw-complex = true
public theorem certda24da1f07db3800 : TopologyByExample.CWComplexSpace TopologyByExample.OscillatingCylinder :=
    TopologyByExample.OscillatingCylinder.cw
-- oscillating-cylinder: finitely-many-orbits = false
public theorem cert0fcde5eeda365ce9 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OscillatingCylinder) :=
    TopologyByExample.OscillatingCylinder.infinite_orbits
-- Condition nonempty of oscillating-cylinder
public theorem cert2d08ad3df915cae6 : Nonempty TopologyByExample.OscillatingCylinder :=
    inferInstance
-- point-plus-indiscrete-pair
noncomputable example : TopologicalSpace (Unit ⊕ WithTopology Bool ⊤) := inferInstance
-- point-plus-indiscrete-pair: at-least-four-points = false
public theorem cert68ed8030055e5616 : ¬(4 ≤ Cardinal.mk (Unit ⊕ WithTopology Bool ⊤)) :=
    TopologyByExample.SmallCardinalities.not_four (TopologyByExample.SmallCardinalities.sum_three TopologyByExample.SmallCardinalities.pair)
-- point-plus-indiscrete-pair: at-least-three-points = true
public theorem cert929d62c41636bff7 : 3 ≤ Cardinal.mk (Unit ⊕ WithTopology Bool ⊤) :=
    (TopologyByExample.SmallCardinalities.sum_three TopologyByExample.SmallCardinalities.pair).ge
-- point-plus-indiscrete-pair: countable = true
public theorem cert561df3e03deea471 : Countable (Unit ⊕ WithTopology Bool ⊤) :=
    inferInstance
-- Result point-plus-indiscrete-pair/kolmogorov-quotient: The Kolmogorov quotient is discrete
noncomputable example := @TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pointSum
assert_standard_axioms TopologyByExample.IndiscreteSums.discreteTopology_separationQuotient_pointSum
-- pol-compactum
noncomputable example : TopologicalSpace TopologyByExample.PolCompactum := inferInstance
-- pol-compactum: compact = true
public theorem cert6b9e37522c634b93 : CompactSpace TopologyByExample.PolCompactum :=
    TopologyByExample.polCompactum_compact
-- pol-compactum: countable-dense-homogeneous = false
public theorem certbfe64319404d399c : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum) :=
    TopologyByExample.polCompactum_not_countableDenseHomogeneous
-- pol-compactum: countable-dimensional = false
public theorem certf3892f564310c788 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) :=
    TopologyByExample.polCompactum_not_countableDimensional
-- pol-compactum: has-isolated-point = true
public theorem certcd644c238a353286 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum :=
    TopologyByExample.polCompactum_hasIsolatedPoint
-- pol-compactum: locally-connected = false
public theorem cert1c0610cc8fc5e1a7 : ¬(LocallyConnectedSpace TopologyByExample.PolCompactum) :=
    TopologyByExample.polCompactum_not_locallyConnected
-- pol-compactum: metrizable = true
public theorem cert093445295fa41b65 : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum :=
    TopologyByExample.polCompactum_metrizable
-- pol-compactum: rigid = false
public theorem certe36f91bdf6c4848f : ¬(TopologyByExample.RigidSpace TopologyByExample.PolCompactum) :=
    TopologyByExample.polCompactum_not_rigid
-- pol-compactum: totally-path-disconnected = false
public theorem certf2113a0efdf51102 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PolCompactum) :=
    TopologyByExample.polCompactum_not_totallyPathDisconnected
-- pol-compactum: weakly-infinite-dimensional = true
public theorem certeeb2964ffdfabdca : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum :=
    TopologyByExample.polCompactum_weaklyInfiniteDimensional
-- Condition nonempty of pol-compactum
public theorem certf16519fae48a400a : Nonempty TopologyByExample.PolCompactum :=
    @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance)
-- Condition nontrivial of pol-compactum
public theorem cert69a39d0afedb5c29 : Nontrivial TopologyByExample.PolCompactum :=
    not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.polCompactum_not_connected inferInstance
-- rational-extension-plane
noncomputable example : TopologicalSpace TopologyByExample.RationalExtensionPlane := inferInstance
-- rational-extension-plane: cardinality-c = true
public theorem certa85b15aca963a896 : Cardinal.mk TopologyByExample.RationalExtensionPlane = Cardinal.continuum :=
    TopologyByExample.RealCardinalities.real_plane
-- rational-extension-plane: closed-discrete-continuum = true
public theorem certe234fef69ace80c0 : ∃ s : Set TopologyByExample.RationalExtensionPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.RationalExtensionPlane.exists_closed_discrete_continuum_le
-- rational-extension-plane: countably-metacompact = true
public theorem cert966db38f03431b02 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.countablyMetacompactSpace
-- rational-extension-plane: developable = true
public theorem certcab142bbed0ad97f : TopologyByExample.Develop.Developable TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.Develop.rationalPlane
-- rational-extension-plane: first-countable = true
public theorem certc09dbf7de26ccd43 : FirstCountableTopology TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.firstCountableTopology
-- rational-extension-plane: locally-countable = true
public theorem cert91c294ffb34532ce : TopologyByExample.LocallyCountableSpace TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.locallyCountable
-- rational-extension-plane: locally-metrizable = true
public theorem certa61bfdc0a27bbfaa : TopologyByExample.LocallyMetrizableSpace TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.LocalMore.rational_plane
-- rational-extension-plane: pseudocompact = false
public theorem cert8a4d259c6c421253 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RationalExtensionPlane) :=
    TopologyByExample.RationalExtensionPlane.not_pseudocompactSpace
-- rational-extension-plane: scattered = true
public theorem cert348b290c86e2786e : TopologyByExample.ScatteredSpace TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.scatteredSpace
-- rational-extension-plane: semiregular = false
public theorem cert561bae7d42a0e925 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RationalExtensionPlane) :=
    TopologyByExample.RationalExtensionPlane.not_semiregularSpace
-- rational-extension-plane: separable = true
public theorem cert0e918097f574594d : TopologicalSpace.SeparableSpace TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.separableSpace
-- rational-extension-plane: sigma-locally-finite-k-network = true
public theorem cert7cdcb7e2a8bb645f : TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.sigmaLocallyFiniteKNetwork
-- rational-extension-plane: submetrizable = true
public theorem certcc518b82380b1424 : TopologyByExample.SubmetrizableSpace TopologyByExample.RationalExtensionPlane :=
    TopologyByExample.RationalExtensionPlane.submetrizableSpace
-- rational-extension-plane: totally-separated = false
public theorem cert965704aeaf0e7963 : ¬(TotallySeparatedSpace TopologyByExample.RationalExtensionPlane) :=
    TopologyByExample.RationalExtensionPlane.not_totallySeparatedSpace
-- Result rational-extension-plane/closure-of-rational-points: The closure of the rational points of a set
noncomputable example := @TopologyByExample.RationalExtensionPlane.preimage_interior_subset_closure
assert_standard_axioms TopologyByExample.RationalExtensionPlane.preimage_interior_subset_closure
-- Condition nonempty of rational-extension-plane
public theorem cert580e4358fbfa55e9 : Nonempty TopologyByExample.RationalExtensionPlane :=
    inferInstance
-- rigid-hilbert-cube
noncomputable example : TopologicalSpace TopologyByExample.RigidHilbertCube := inferInstance
-- rigid-hilbert-cube: compact = true
public theorem cert268df538d2be35e5 : CompactSpace TopologyByExample.RigidHilbertCube :=
    TopologyByExample.RigidHilbertCube.compactSpace
-- rigid-hilbert-cube: contractible = true
public theorem cert24b9848c5378883c : ContractibleSpace TopologyByExample.RigidHilbertCube :=
    TopologyByExample.RigidHilbertCube.contractibleSpace
-- rigid-hilbert-cube: fixed-point-property = true
public theorem cert244238c6dbf2e062 : TopologyByExample.FixedPointProperty TopologyByExample.RigidHilbertCube :=
    TopologyByExample.RigidHilbertCube.fixedPointProperty
-- rigid-hilbert-cube: has-countable-dispersion-set = false
public theorem cert69b35527a382b157 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidHilbertCube) :=
    TopologyByExample.RigidHilbertCube.not_hasCountableDispersionSet
-- rigid-hilbert-cube: locally-connected = true
public theorem cert1652153fdc3f50cf : LocallyConnectedSpace TopologyByExample.RigidHilbertCube :=
    TopologyByExample.RigidHilbertCube.locallyConnectedSpace
-- rigid-hilbert-cube: metrizable = true
public theorem cert9510eb4fcff616f3 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidHilbertCube :=
    TopologyByExample.RigidHilbertCube.metrizableSpace
-- rigid-hilbert-cube: rigid = true
public theorem cert6444fdb017165179 : TopologyByExample.RigidSpace TopologyByExample.RigidHilbertCube :=
    TopologyByExample.RigidHilbertCube.rigidSpace
-- rigid-hilbert-cube: weakly-infinite-dimensional = false
public theorem cert6a2ff0c31460fb17 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidHilbertCube) :=
    TopologyByExample.RigidHilbertCube.not_weaklyInfiniteDimensionalSpace
-- Condition nonempty of rigid-hilbert-cube
public theorem cert221c0a7fe52a0f31 : Nonempty TopologyByExample.RigidHilbertCube :=
    @Nontrivial.to_nonempty _ TopologyByExample.RigidHilbertCube.nontrivial
-- Condition nontrivial of rigid-hilbert-cube
public theorem certdd892b9a5d42dbe6 : Nontrivial TopologyByExample.RigidHilbertCube :=
    TopologyByExample.RigidHilbertCube.nontrivial
-- rigid-rational-sequence-space
noncomputable example : TopologicalSpace TopologyByExample.RigidRationalSequence.Space := inferInstance
-- rigid-rational-sequence-space: cardinality-c = true
public theorem cert2cfaf01a77cf06be : Cardinal.mk TopologyByExample.RigidRationalSequence.Space = Cardinal.continuum :=
    TopologyByExample.RigidRationalSequence.cardinality
-- rigid-rational-sequence-space: countably-paracompact = false
public theorem cert9a55c419c9947bc3 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RigidRationalSequence.Space) :=
    TopologyByExample.RigidRationalSequence.not_countablyParacompact
-- rigid-rational-sequence-space: has-nontrivial-convergent-sequence = true
public theorem cert8c2f24ebb62fb5c9 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.RigidRationalSequence.Space :=
    TopologyByExample.RigidRationalSequence.hasNontrivialConvergentSequence
-- rigid-rational-sequence-space: hereditarily-separable = false
public theorem cert2b6a8f765a1f6e7d : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.RigidRationalSequence.Space) :=
    TopologyByExample.RigidRationalSequence.not_hereditarilySeparable
-- rigid-rational-sequence-space: normal = false
public theorem cert79da34e7f4724d46 : ¬(NormalSpace TopologyByExample.RigidRationalSequence.Space) :=
    TopologyByExample.RigidRationalSequence.not_normal
-- rigid-rational-sequence-space: pseudocompact = false
public theorem certb30c3401714da839 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RigidRationalSequence.Space) :=
    TopologyByExample.RigidRationalSequence.not_pseudocompact
-- rigid-rational-sequence-space: rigid = true
public theorem cert22ae1b2679538d98 : TopologyByExample.RigidSpace TopologyByExample.RigidRationalSequence.Space :=
    TopologyByExample.RigidRationalSequence.rigid
-- rigid-rational-sequence-space: second-category = false
public theorem certa2c53136f68b5c51 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.RigidRationalSequence.Space)) :=
    fun h => h TopologyByExample.RigidRationalSequence.meagre
-- rigid-rational-sequence-space: separable = true
public theorem cert378ebb1ff240d3b2 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRationalSequence.Space :=
    TopologyByExample.RigidRationalSequence.separable
-- rigid-rational-sequence-space: sequential = false
public theorem cert3b498824f1ecb040 : ¬(SequentialSpace TopologyByExample.RigidRationalSequence.Space) :=
    TopologyByExample.RigidRationalSequence.not_sequential
-- rigid-rational-sequence-space: zero-dimensional = true
public theorem cert6e9646eb67d4cc85 : ZeroDimensionalSpace TopologyByExample.RigidRationalSequence.Space :=
    TopologyByExample.RigidRationalSequence.zeroDimensional
-- Condition nonempty of rigid-rational-sequence-space
public theorem cert3f3eb73dda677f30 : Nonempty TopologyByExample.RigidRationalSequence.Space :=
    inferInstance
-- Condition nontrivial of rigid-rational-sequence-space
public theorem certfbd9d7e62935599a : Nontrivial TopologyByExample.RigidRationalSequence.Space :=
    inferInstance
-- rigid-supercontinuum-upper-set-sum
noncomputable example : TopologicalSpace TopologyByExample.RigidSupercontinuumUpperSetSum := inferInstance
-- rigid-supercontinuum-upper-set-sum: alexandrov = true
public theorem cert171143a93ecf114e : AlexandrovDiscrete TopologyByExample.RigidSupercontinuumUpperSetSum :=
    inferInstance
-- rigid-supercontinuum-upper-set-sum: cardinality-at-most-2-to-c = false
public theorem cert8c6d32dde5634008 : ¬(Cardinal.mk TopologyByExample.RigidSupercontinuumUpperSetSum ≤ 2 ^ Cardinal.continuum) :=
    TopologyByExample.RigidSupercontinuumUpperSetSum.not_cardinalityAtMostTwoToContinuum
-- rigid-supercontinuum-upper-set-sum: connected = false
public theorem cert94fe08deb3c12394 : ¬(PreconnectedSpace TopologyByExample.RigidSupercontinuumUpperSetSum) :=
    TopologyByExample.RigidSupercontinuumUpperSetSum.not_preconnectedSpace
-- rigid-supercontinuum-upper-set-sum: countable-chain-condition = false
public theorem certe1acbc3ef416f463 : ¬(∀ S : Set (Set TopologyByExample.RigidSupercontinuumUpperSetSum), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    TopologyByExample.RigidSupercontinuumUpperSetSum.not_countableChainCondition
-- rigid-supercontinuum-upper-set-sum: rigid = true
public theorem cert496f3f6c7fbe9b7b : TopologyByExample.RigidSpace TopologyByExample.RigidSupercontinuumUpperSetSum :=
    inferInstance
-- rigid-supercontinuum-upper-set-sum: t0 = true
public theorem certfb1fbe54c12a4301 : T0Space TopologyByExample.RigidSupercontinuumUpperSetSum :=
    inferInstance
-- rigid-supercontinuum-upper-set-sum: t1 = false
public theorem cert541217a376c1bf45 : ¬(T1Space TopologyByExample.RigidSupercontinuumUpperSetSum) :=
    TopologyByExample.RigidSupercontinuumUpperSetSum.not_t1Space
-- rigid-supercontinuum-upper-set-sum: weight-at-most-c = false
public theorem cert6114f19b12cfea22 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.RigidSupercontinuumUpperSetSum) :=
    TopologyByExample.RigidSupercontinuumUpperSetSum.not_weightAtMostContinuum
-- Condition nonempty of rigid-supercontinuum-upper-set-sum
public theorem certd4002c541010744a : Nonempty TopologyByExample.RigidSupercontinuumUpperSetSum :=
    TopologyByExample.RigidSupercontinuumUpperSetSum.instNonempty
-- Condition nontrivial of rigid-supercontinuum-upper-set-sum
public theorem cert05fe74708f38cda8 : Nontrivial TopologyByExample.RigidSupercontinuumUpperSetSum :=
    TopologyByExample.RigidSupercontinuumUpperSetSum.instNontrivial
-- sequential-fan-times-continuum-fan
noncomputable example : TopologicalSpace (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan) := inferInstance
-- sequential-fan-times-continuum-fan: countable-tightness = false
public theorem certb63d1630bae7229c : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan)) :=
    TopologyByExample.CoreProductTransfers.sequentialFanTimesContinuumFan_not_countablyTightSpace
-- sequential-fan-times-continuum-fan: countable-chain-condition = false
public theorem cert4a4d8f99ab51f34a : ¬(∀ S : Set (Set (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
    mt TopologyByExample.Cardinals.cellularity_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.FanProduct.cellularity_lower))
-- sequential-fan-times-continuum-fan: countable-extent = false
public theorem cert3b907ea32d6066e2 : ¬(∀ s : Set (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
    mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.FanProduct.extent_lower))
-- sequential-fan-times-continuum-fan: weight-at-most-c = false
public theorem certab26c8fe350d863f : ¬(TopologyByExample.WeightAtMostContinuum (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan)) :=
    mt TopologyByExample.Cardinals.weight_le_continuum_iff.mpr (not_le_of_gt (TopologyByExample.Cardinals.Standard.continuum_lt_dominatingReal.trans_le (TopologyByExample.Cardinals.Standard.FanProduct.character_eq.ge.trans (TopologyByExample.Cardinals.character_le_weight _))))
-- sequential-fan-times-continuum-fan: first-countable = false
public theorem cert0a3bbde3c9e09c2f : ¬(FirstCountableTopology (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan)) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans TopologyByExample.Cardinals.Standard.continuum_lt_dominatingReal) TopologyByExample.Cardinals.Standard.FanProduct.character_eq.ge))
-- sequential-fan-times-continuum-fan: countable-pi-character = true
public theorem cert41e4e46d3228bc69 : TopologyByExample.CountablePiCharacter (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan) :=
    TopologyByExample.Cardinals.piCharacter_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.FanProduct.piCharacter_bound (TopologyByExample.Cardinals.aleph0_le_piCharacter _))
-- sequential-fan-times-continuum-fan: gdelta-points = true
public theorem certa280c2d32fdb100d : ∀ x : (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan), IsGδ ({x} : Set (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan)) :=
    TopologyByExample.Cardinals.pseudocharacter_eq_aleph0_iff.mp (TopologyByExample.Cardinals.Standard.FanProduct.pseudocharacter_eq)
-- Condition nonempty of sequential-fan-times-continuum-fan
public theorem cert54a2ce41e926086f : Nonempty (TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan) :=
    inferInstance
-- sphere-cross-rp2-cylinder
noncomputable example : TopologicalSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval) := inferInstance
-- sphere-cross-rp2-cylinder: homogeneous = false
public theorem cert9c254ec79768a6b9 : ¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectivePlane) × unitInterval)) :=
    TopologyByExample.SphereManifolds.RealProjectivePlane.cylinder
-- sphere-cross-rp3-cylinder
noncomputable example : TopologicalSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval) := inferInstance
-- sphere-cross-rp3-cylinder: homogeneous = false
public theorem cert8cfcd8433b63ce38 : ¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval)) :=
    TopologyByExample.SphereManifolds.RealProjectiveThreeSpace.cylinder
-- sphere-cross-three-sphere-cylinder
noncomputable example : TopologicalSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval) := inferInstance
-- sphere-cross-three-sphere-cylinder: homogeneous = false
public theorem cert3b2cf405919d3540 : ¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.EuclSphere 2 × TopologyByExample.ThreeSphere) × unitInterval)) :=
    TopologyByExample.SphereManifolds.ThreeSphere.cylinder
-- swingle-arens-local
noncomputable example : TopologicalSpace TopologyByExample.SwingleArensLocal := inferInstance
-- swingle-arens-local: biconnected = true
public theorem cert7dbc129ac61fba00 : TopologyByExample.BiconnectedSpace TopologyByExample.SwingleArensLocal :=
    TopologyByExample.SwingleArensLocal.biconnectedSpace
-- swingle-arens-local: cardinality-at-most-2-to-c = true
public theorem cert7fb34a9eeb332309 : Cardinal.mk TopologyByExample.SwingleArensLocal ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.cardinalityAtMostTwoToContinuum
-- swingle-arens-local: cardinality-c = false
public theorem cert5802ba27615ea6ba : ¬(Cardinal.mk TopologyByExample.SwingleArensLocal = Cardinal.continuum) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.not_cardinalityContinuum
-- swingle-arens-local: countable-chain-condition = true
public theorem cert48908e4100447cc1 : ∀ S : Set (Set TopologyByExample.SwingleArensLocal), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.countableChainCondition
-- swingle-arens-local: countable-tightness = false
public theorem cert2573c164f8cd1678 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.not_countablyTightSpace
-- swingle-arens-local: countably-metacompact = false
public theorem cert7f71c86abffdaee0 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleArensLocal.not_countablyMetacompactSpace
-- swingle-arens-local: has-dispersion-point = false
public theorem certf8284ec11958b96c : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleArensLocal.not_hasDispersionPoint
-- swingle-arens-local: lindelof = false
public theorem certbd9a735ac72edcf3 : ¬(LindelofSpace TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.not_lindelofSpace
-- swingle-arens-local: pseudocompact = false
public theorem certc9ad69ba8ff05a1f : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.not_pseudocompactSpace
-- swingle-arens-local: second-category = false
public theorem certc17a9ef15d460bff : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.SwingleArensLocal)) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.not_secondCategory
-- swingle-arens-local: semiregular = false
public theorem certc7d0d2ddc6e4b6d3 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.not_semiregularSpace
-- swingle-arens-local: sequentially-discrete = false
public theorem cert3bb4c7dc08c99ce5 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleMillerMainClosures.SwingleArensLocal.not_sequentiallyDiscreteSpace
-- swingle-arens-local: strongly-connected = false
public theorem cert5e1d11d9186aff3a : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleArensLocal.not_stronglyConnectedSpace
-- swingle-arens-local: t2 = true
public theorem cert8f4273bc589d4942 : T2Space TopologyByExample.SwingleArensLocal :=
    TopologyByExample.SwingleArensLocal.t2Space
-- swingle-arens-local: urysohn = false
public theorem cert0bc88fc4eecbd9d5 : ¬(T25Space TopologyByExample.SwingleArensLocal) :=
    TopologyByExample.SwingleArensLocal.not_t25Space
-- Condition nonempty of swingle-arens-local
public theorem cert43cf61c6a669b1e8 : Nonempty TopologyByExample.SwingleArensLocal :=
    TopologyByExample.SwingleArensLocal.nonempty
-- Condition nontrivial of swingle-arens-local
public theorem certd98f7d4fddebec91 : Nontrivial TopologyByExample.SwingleArensLocal :=
    TopologyByExample.SwingleArensLocal.nontrivial
-- tight-novak
noncomputable example : TopologicalSpace TopologyByExample.TightNovak.Space := inferInstance
-- tight-novak: anticompact = true
public theorem cert0985a0c165d088d0 : TopologyByExample.AnticompactSpace TopologyByExample.TightNovak.Space :=
    TopologyByExample.TightNovak.anticompactSpace
-- tight-novak: cardinality-at-most-2-to-c = true
public theorem certe19309e637ffef80 : Cardinal.mk TopologyByExample.TightNovak.Space ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.TightNovak.cardinality.le
-- tight-novak: cardinality-at-most-c = false
public theorem cert7551cc6b9cd6e7f5 : ¬(Cardinal.mk TopologyByExample.TightNovak.Space ≤ Cardinal.continuum) :=
    TopologyByExample.TightNovak.not_cardinalityAtMostContinuum
-- tight-novak: cardinality-c = false
public theorem certc68fcae30e90c9f7 : ¬(Cardinal.mk TopologyByExample.TightNovak.Space = Cardinal.continuum) :=
    TopologyByExample.MainClosures.tightNovak_not_cardinal_eq_continuum
-- tight-novak: cardinality-less-than-c = false
public theorem certa84e7f034111cf1c : ¬(Cardinal.mk TopologyByExample.TightNovak.Space < Cardinal.continuum) :=
    TopologyByExample.MainClosures.tightNovak_not_cardinal_lt_continuum
-- tight-novak: countable-tightness = true
public theorem certb7abfc331b510434 : TopologyByExample.CountablyTightSpace TopologyByExample.TightNovak.Space :=
    TopologyByExample.TightNovak.countablyTightSpace
-- tight-novak: countably-compact = true
public theorem certfebbd605472ee832 : CountablyCompactSpace TopologyByExample.TightNovak.Space :=
    TopologyByExample.TightNovak.countablyCompactSpace
-- tight-novak: extremally-disconnected = true
public theorem cert5231f3cfe4d1b742 : ExtremallyDisconnected TopologyByExample.TightNovak.Space :=
    TopologyByExample.TightNovak.extremallyDisconnected
-- tight-novak: finite = false
public theorem cert7746ccb407e39482 : ¬(Finite TopologyByExample.TightNovak.Space) :=
    TopologyByExample.TightNovak.not_finite
-- tight-novak: has-isolated-point = true
public theorem cert69e417efc0583214 : TopologyByExample.HasIsolatedPoint TopologyByExample.TightNovak.Space :=
    TopologyByExample.TightNovak.hasIsolatedPoint
-- tight-novak: regular = false
public theorem cert8ba1f3dce070596e : ¬(RegularSpace TopologyByExample.TightNovak.Space) :=
    TopologyByExample.TightNovak.not_regularSpace
-- tight-novak: second-category = true
public theorem cert5df025f0ba695561 : ¬ IsMeagre (Set.univ : Set TopologyByExample.TightNovak.Space) :=
    TopologyByExample.MainClosures.tightNovak_not_isMeagre_univ
-- tight-novak: semiregular = false
public theorem certf72d00a833a6c0b9 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.TightNovak.Space) :=
    TopologyByExample.MainClosures.tightNovak_not_semiregularSpace
-- tight-novak: separable = true
public theorem cert3331c681b66324b7 : TopologicalSpace.SeparableSpace TopologyByExample.TightNovak.Space :=
    TopologyByExample.TightNovak.separableSpace
-- tight-novak: t2 = true
public theorem cert74bd09d989924be9 : T2Space TopologyByExample.TightNovak.Space :=
    TopologyByExample.TightNovak.t2Space
-- tight-novak: totally-separated = true
public theorem certb6050c6339342073 : TotallySeparatedSpace TopologyByExample.TightNovak.Space :=
    TopologyByExample.TightNovak.totallySeparatedSpace
-- tight-novak: cardinality-2-to-c = true
public theorem cert5e42bb4bd5a342f0 : Cardinal.mk TopologyByExample.TightNovak.Space = 2 ^ Cardinal.continuum :=
    TopologyByExample.Cardinals.Standard.tightNovak_size
-- tight-novak: countable-spread = false
public theorem certb00f390f0f9a56ab : ¬(TopologyByExample.CountableSpread TopologyByExample.TightNovak.Space) :=
    mt TopologyByExample.Cardinals.spread_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.tightNovak_spread))
-- tight-novak: weight-at-most-c = false
public theorem cert64820cd79d881640 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.TightNovak.Space) :=
    mt TopologyByExample.Cardinals.weight_le_continuum_iff.mpr (not_le_of_gt ((Cardinal.cantor _).trans_le (TopologyByExample.Cardinals.Standard.tightNovak_lindelofDegree.trans (TopologyByExample.Cardinals.lindelofDegree_le_weight _))))
-- tight-novak: lindelof = false
public theorem certe6711ee712602559 : ¬(LindelofSpace TopologyByExample.TightNovak.Space) :=
    mt TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)) TopologyByExample.Cardinals.Standard.tightNovak_lindelofDegree))
-- tight-novak: countable-pi-weight = true
public theorem cert3004da96d157010e : TopologyByExample.CountablePiWeight TopologyByExample.TightNovak.Space :=
    TopologyByExample.Cardinals.piWeight_eq_aleph0_iff.mp (le_antisymm TopologyByExample.Cardinals.Standard.tightNovak_piWeight (TopologyByExample.Cardinals.aleph0_le_piWeight _))
-- tight-novak: first-countable = false
public theorem cert7ce52aea3fcbac40 : ¬(FirstCountableTopology TopologyByExample.TightNovak.Space) :=
    mt TopologyByExample.Cardinals.character_eq_aleph0_iff.mpr (ne_of_gt (lt_of_lt_of_le (Cardinal.aleph0_lt_continuum) TopologyByExample.Cardinals.Standard.tightNovak_character))
-- torus-oscillating-wedge
noncomputable example : TopologicalSpace TopologyByExample.Wild.WTorus := inferInstance
-- torus-oscillating-wedge: aspherical = true
public theorem cert62792b832a6c0f05 : TopologyByExample.AsphericalSpace TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.asph
-- torus-oscillating-wedge: compact = true
public theorem certdbc710546878429e : CompactSpace TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.compact
-- torus-oscillating-wedge: connected = true
public theorem certb305c07def60e611 : PreconnectedSpace TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.connected
-- torus-oscillating-wedge: cw-complex = true
public theorem cert302401dfeda83407 : TopologyByExample.CWComplexSpace TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.cw
-- torus-oscillating-wedge: euler-characteristic-zero = true
public theorem cert016e0a9b997d24f4 : TopologyByExample.EulerCharacteristicZeroSpace TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.euler
-- torus-oscillating-wedge: finite-fundamental-group = false
public theorem certdd2eb07b6d0d966c : ¬(TopologyByExample.FiniteFundamentalGroupSpace TopologyByExample.Wild.WTorus) :=
    TopologyByExample.Wild.WTorus.finite
-- torus-oscillating-wedge: finitely-many-orbits = false
public theorem certee25d52268e433bb : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Wild.WTorus) :=
    TopologyByExample.Wild.WTorus.orbits
-- torus-oscillating-wedge: fixed-point-property = false
public theorem certc65b21b9a8d12593 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Wild.WTorus) :=
    TopologyByExample.Wild.WTorus.fpp
-- torus-oscillating-wedge: h-space = true
public theorem cert608cc2303d124e0e : TopologyByExample.AdmitsHSpaceStructure TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.hspace
-- torus-oscillating-wedge: homeomorphism-fixed-point-property = true
public theorem cert2ef55b2431a471c6 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.hfpp
-- torus-oscillating-wedge: torsion-free-fundamental-group = true
public theorem cert50b613b6febc706b : TopologyByExample.TorsionFreeFundamentalGroupSpace TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.torsion
-- torus-oscillating-wedge: torsion-free-homology = true
public theorem cert807b57a4a34d34e1 : TopologyByExample.TorsionFreeHomologySpace TopologyByExample.Wild.WTorus :=
    TopologyByExample.Wild.WTorus.hom
-- Condition nonempty of torus-oscillating-wedge
public theorem cert012028e81cea35f4 : Nonempty TopologyByExample.Wild.WTorus :=
    inferInstance
-- ultrafilter-rudin-dowker
noncomputable example : TopologicalSpace TopologyByExample.UltrafilterRudinDowker := inferInstance
-- ultrafilter-rudin-dowker: anticompact = true
public theorem cert4d3e3b06dbf3d799 : TopologyByExample.AnticompactSpace TopologyByExample.UltrafilterRudinDowker :=
    TopologyByExample.MediumCluster4MainClosures.UltrafilterRudinDowkerClosures.anticompactSpace
-- ultrafilter-rudin-dowker: baire = false
public theorem certaf332aceb9f8d3b9 : ¬(BaireSpace TopologyByExample.UltrafilterRudinDowker) :=
    TopologyByExample.UltrafilterRudinDowker.not_baireSpace
-- ultrafilter-rudin-dowker: biconnected = true
public theorem cert599ee0b301e00f46 : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterRudinDowker :=
    TopologyByExample.UltrafilterRudinDowker.biconnectedSpace
-- ultrafilter-rudin-dowker: cardinality-less-than-c = false
public theorem cert68e007b64c629f07 : ¬(Cardinal.mk TopologyByExample.UltrafilterRudinDowker < Cardinal.continuum) :=
    TopologyByExample.MediumCluster4MainClosures.UltrafilterRudinDowkerClosures.not_cardinality_lt_continuum
-- ultrafilter-rudin-dowker: countable-dense-homogeneous = false
public theorem cert49772c89faac1251 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.UltrafilterRudinDowker) :=
    TopologyByExample.UltrafilterRudinDowker.not_countableDenseHomogeneousSpace
-- ultrafilter-rudin-dowker: countable-tightness = false
public theorem certcdde790630206acf : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.UltrafilterRudinDowker) :=
    TopologyByExample.MediumCluster4MainClosures.UltrafilterRudinDowkerClosures.not_countablyTightSpace
-- ultrafilter-rudin-dowker: countably-metacompact = false
public theorem certfa6432b4aea2ff8a : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterRudinDowker) :=
    TopologyByExample.UltrafilterRudinDowker.not_countablyMetacompactSpace
-- ultrafilter-rudin-dowker: first-countable = false
public theorem cert316e1488c18491df : ¬(FirstCountableTopology TopologyByExample.UltrafilterRudinDowker) :=
    TopologyByExample.UltrafilterRudinDowker.not_firstCountableTopology
-- ultrafilter-rudin-dowker: has-countable-dispersion-set = true
public theorem cert3abf3ee3806bf168 : TopologyByExample.HasCountableDispersionSet TopologyByExample.UltrafilterRudinDowker :=
    TopologyByExample.MediumCluster4MainClosures.UltrafilterRudinDowkerClosures.hasCountableDispersionSet
-- ultrafilter-rudin-dowker: has-dispersion-point = false
public theorem cert6be390bf3197d533 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterRudinDowker) :=
    TopologyByExample.UltrafilterRudinDowker.not_hasDispersionPoint
-- ultrafilter-rudin-dowker: homogeneous = false
public theorem certe5a20fa8b3bd0cb8 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.UltrafilterRudinDowker) :=
    TopologyByExample.UltrafilterRudinDowker.not_homogeneousSpace
-- ultrafilter-rudin-dowker: hyperconnected = true
public theorem cert83132a588449aa4c : PreirreducibleSpace TopologyByExample.UltrafilterRudinDowker :=
    TopologyByExample.UltrafilterRudinDowker.preirreducibleSpace
-- ultrafilter-rudin-dowker: kc-square = true
public theorem certfe63f8e97104b884 : TopologyByExample.KCSquare TopologyByExample.UltrafilterRudinDowker :=
    TopologyByExample.KCSquareAttachments.rudin
-- ultrafilter-rudin-dowker: lindelof = false
public theorem cert8642c36950030b26 : ¬(LindelofSpace TopologyByExample.UltrafilterRudinDowker) :=
    TopologyByExample.MediumCluster4MainClosures.UltrafilterRudinDowkerClosures.not_lindelofSpace
-- ultrafilter-rudin-dowker: second-category = false
public theorem cert17c275750dc05fba : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.UltrafilterRudinDowker)) :=
    not_not.mpr TopologyByExample.MediumCluster4MainClosures.UltrafilterRudinDowkerClosures.isMeagre_univ
-- ultrafilter-rudin-dowker: separable = true
public theorem certec5ebe436674dd15 : TopologicalSpace.SeparableSpace TopologyByExample.UltrafilterRudinDowker :=
    TopologyByExample.MediumCluster4MainClosures.UltrafilterRudinDowkerClosures.separableSpace
-- ultrafilter-rudin-dowker: t1 = true
public theorem certb94c96cf239bb08b : T1Space TopologyByExample.UltrafilterRudinDowker :=
    TopologyByExample.UltrafilterRudinDowker.t1Space
-- Condition nonempty of ultrafilter-rudin-dowker
public theorem certf77ef04eb85fdd3e : Nonempty TopologyByExample.UltrafilterRudinDowker :=
    inferInstance
-- Condition nontrivial of ultrafilter-rudin-dowker
public theorem cert4c7b710373cb0c2c : Nontrivial TopologyByExample.UltrafilterRudinDowker :=
    inferInstance
-- van-mill-pol-stationary-product
noncomputable example : TopologicalSpace (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary × TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ) := inferInstance
-- van-mill-pol-stationary-product: second-category = false
public theorem cert200ef5ddcff5aab6 : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary × TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ))) :=
    TopologyByExample.CoreProductTransfers.vanMillPolStationaryProduct_not_secondCategory
-- Condition nonempty of van-mill-pol-stationary-product
public theorem cert0fc6cf65bab9e6a6 : Nonempty (TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationary × TopologyByExample.OpenProblems.Solutions.StationaryBaire.SupSpace TopologyByExample.CoreProductTransfers.vanMillPolStationaryᶜ) :=
    inferInstance
-- wheel-without-hub
noncomputable example : TopologicalSpace TopologyByExample.WheelWithoutHub := inferInstance
-- wheel-without-hub: arc-connected = true
public theorem certef682858fb67b3cf : TopologyByExample.ArcConnectedSpace TopologyByExample.WheelWithoutHub :=
    inferInstance
-- wheel-without-hub: cardinality-c = true
public theorem cert7e356c3508ff0d05 : Cardinal.mk TopologyByExample.WheelWithoutHub = Cardinal.continuum :=
    TopologyByExample.WheelWithoutHub.cardinality_continuum
-- wheel-without-hub: closed-discrete-continuum = true
public theorem certdc3d9d3acb327f62 : ∃ s : Set TopologyByExample.WheelWithoutHub, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s :=
    TopologyByExample.WheelWithoutHub.exists_closed_discrete_continuum_le
-- wheel-without-hub: completely-metrizable = true
public theorem certb2f726c1e9b4c2f0 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WheelWithoutHub :=
    inferInstance
-- wheel-without-hub: cut-point-space = true
public theorem certf2c49a396bca3fb5 : TopologyByExample.CutPointSpace TopologyByExample.WheelWithoutHub :=
    TopologyByExample.CutMore.noHub
-- wheel-without-hub: fixed-point-property = false
public theorem cert4f3c5892d9c8705d : ¬(TopologyByExample.FixedPointProperty TopologyByExample.WheelWithoutHub) :=
    TopologyByExample.WheelWithoutHub.not_fixedPointProperty
-- wheel-without-hub: has-countable-dispersion-set = false
public theorem certc6a32d3c7b1471e6 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.WheelWithoutHub) :=
    TopologyByExample.Theorems.DispersionSetOnlyMainClosures.wheelWithoutHub_not_hasCountableDispersionSet
-- wheel-without-hub: locally-arc-connected = true
public theorem cert09b4eed4fce4f382 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.WheelWithoutHub :=
    inferInstance
-- wheel-without-hub: nowhere-locally-compact = false
public theorem cert94fa5459156a169a : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.WheelWithoutHub) :=
    TopologyByExample.WheelWithoutHub.not_nowhere
-- wheel-without-hub: separable-compression = true
public theorem cert0f3e2b4d7c5fde57 : TopologyByExample.SeparableCompression TopologyByExample.WheelWithoutHub :=
    TopologyByExample.SeparableCompression.wheel
-- wheel-without-hub: simply-connected = false
public theorem cert16f0058ff0d4420c : ¬(SimplyConnectedSpace TopologyByExample.WheelWithoutHub) :=
    TopologyByExample.HomotopyMore.wheel
-- wheel-without-hub: weakly-locally-compact = false
public theorem cert74d540f78a4c1f35 : ¬(WeaklyLocallyCompactSpace TopologyByExample.WheelWithoutHub) :=
    TopologyByExample.WheelWithoutHub.not_weaklyLocallyCompactSpace
-- Condition nonempty of wheel-without-hub
public theorem cert387aeca8f9a9a040 : Nonempty TopologyByExample.WheelWithoutHub :=
    inferInstance

end TopologyByExample.Generated.ContentCheck.Spaces06
