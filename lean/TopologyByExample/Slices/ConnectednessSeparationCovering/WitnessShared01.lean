/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.ConnectednessSeparationCovering.WitnessCore
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointBlowUp
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CWThetaProductsCircle
public import TopologyByExample.Spaces.CWWild
public import TopologyByExample.Spaces.CWWildCylinder
public import TopologyByExample.Spaces.CWWildOrbits
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CofiniteWithDiscreteTail
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.CompleteErdos
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DispersionCardinality
public import TopologyByExample.Spaces.DispersionTailSolomonScattered
public import TopologyByExample.Spaces.ErdosBoundary
public import TopologyByExample.Spaces.ErdosClosure
public import TopologyByExample.Spaces.ErdosNonSigmaCompact
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.ErdosNormExtensionHomeomorphisms
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.HewittBernsteinTPD
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.HewittStarIndiscreteTail
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.HewittTelophase
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KModifiedHewittBernsteinTPD
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KnasterOmegaOneDispersionSpaces
public import TopologyByExample.Spaces.KnasterRudinBouquet
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLexicographicOrder
public import TopologyByExample.Spaces.LongLexicographicProduct
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.MixedRay
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.NaturalsContinuumPower
public import TopologyByExample.Spaces.NestedInterval
public import TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatCantorIndiscrete
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RationalSequence
public import TopologyByExample.Spaces.RationalSequenceCompactification
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RayExtensionRudinArc
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Spaces.ReverseNatExtensionOmegaOne
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidContinuumCube
public import TopologyByExample.Spaces.RudinBoxHomeomorphisms
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.ScatteredOmegaOneNatTail
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.SplitOriginHewittCorkscrew
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.UltrafilterAttachment
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BaloghCantorBouquetMainClosures
public import TopologyByExample.Theorems.BingSupport
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.BouquetClassicalProfiles
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.ButterflySemimetrizable
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactAbelian.ProductChars
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactParacompactProfiles
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.CompletelyNormalCoherent
import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.Develop
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionFedorchukMainClosures
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedDoubleLimits
public import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.ExtremallyDisconnectedOrder
public import TopologyByExample.Theorems.FamilyMainClosures
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FixedFree
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FixedPlanes
public import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomotopyMore
public import TopologyByExample.Theorems.HomotopyMoreLong
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
public import TopologyByExample.Theorems.IndiscreteFactorArcs
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedMore
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.MediumCluster10MainClosures
public import TopologyByExample.Theorems.MediumCluster2MainClosures
public import TopologyByExample.Theorems.MediumCluster3MainClosures
public import TopologyByExample.Theorems.MediumCluster4MainClosures
public import TopologyByExample.Theorems.MediumCluster5MainClosures
public import TopologyByExample.Theorems.MediumCluster6MainClosures
public import TopologyByExample.Theorems.MediumCluster7MainClosures
public import TopologyByExample.Theorems.MediumCluster8MainClosures
public import TopologyByExample.Theorems.MediumCluster9MainClosures
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleLimits
import TopologyByExample.Theorems.MultipleOriginArcs
public import TopologyByExample.Theorems.MysiorMetacompact
public import TopologyByExample.Theorems.NaturalsPowerMetacompact
public import TopologyByExample.Theorems.NoetherianValues
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.OrderMore
import TopologyByExample.Theorems.OriginsMetacompact
public import TopologyByExample.Theorems.OverlappingIntervalArcs
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathlessCone
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerGroups
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialCountablyMetacompact
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RearrangementNumber.Riemann
import TopologyByExample.Theorems.RegularOpenAlgebra
public import TopologyByExample.Theorems.RightOrderOmegaOneTailClosures
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.RightRayArcs
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SineCurveArcs
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallCardinalityLargeWeight
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.SpecializingArcEndpoints
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.T1BiconnectedBingMainClosures
public import TopologyByExample.Theorems.TailCleanupMainClosures
public import TopologyByExample.Theorems.TailCompactness
public import TopologyByExample.Theorems.TriageBatch9Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrafilterAttachmentTransfers
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UpperMetacompactness
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 01).

The generator was written by Codex (OpenAI's AI model), Gemini (Google's AI model) and
Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it
and is responsible for it.
-/
-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
open Set Filter Topology Cardinal
set_option maxRecDepth 20000
-- The shared proof engine clears local hypotheses also in cases where none remain.
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
-- Per-command style linters for hand-written source are a large share of these modules' cost.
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
@[expose] public section
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared01
open TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Core
theorem factXA27GF7RIRA6 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem factG2RMWR4NNPVS : T2Space TopologyByExample.Appert :=
  propLogicOVQ5B3QYRHE2 _ _ factXA27GF7RIRA6 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact3XCEXMARS2QN : T1Space TopologyByExample.Appert :=
  propLogicOVQ5B3QYRHE2 _ _ factG2RMWR4NNPVS (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem factSSTB563VXZZJ : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact4PF3LVBWGSR7 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogicHSOW4744KAQM _ _ factSSTB563VXZZJ (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem factSZM7IJ3Y4YDU : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact3XCEXMARS2QN fact4PF3LVBWGSR7 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem factME7FICEA3D6F : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem factMVDSMBMKGH2F : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem factZXTWZKQ442DB : Countable TopologyByExample.Appert := inferInstance
theorem factYRPWPB5E2BLQ : Cardinal.mk TopologyByExample.Appert < Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factZXTWZKQ442DB (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Appert)))
theorem factNQE6VLWCWES5 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogicTEYAXXKZ7HJ4 _ _ _ _ factMVDSMBMKGH2F fact3XCEXMARS2QN fact4PF3LVBWGSR7 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem factVQXT77SLGWHF : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogicHSOW4744KAQM _ _ factNQE6VLWCWES5 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem factQSTU6ASIP5XO : ¬(TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Appert) :=
  propLogic5WFBFOOQH3TN _ _ factMVDSMBMKGH2F (fun _ ↦ «conditional_rule.anticompact-implies-no-injective-convergent-sequence» (X := (TopologyByExample.Appert)))
theorem factDPHU4IORFAVP : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogicMOXRQAPASZVF _ _ _ factQSTU6ASIP5XO factSZM7IJ3Y4YDU (fun _ h2 ↦ «conditional_rule.first-countable-not-has-nontrivial-convergent-sequence-implies-alexandrov» (X := (TopologyByExample.Appert)) (h2 := h2))
theorem factCTDW5GPJAD3V : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogicBTI3WTX5LYSO _ _ factDPHU4IORFAVP (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem factNF3IA6PR3WMC : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Appert) :=
  propLogicHSOW4744KAQM _ _ factCTDW5GPJAD3V (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Appert)))
theorem factUMR7T3QUC5QZ : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factME7FICEA3D6F (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem factK473GE5ZTGBN : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factME7FICEA3D6F (fun _ ↦ «conditional_rule.almost-discrete-implies-hereditarily-paracompact» (X := (TopologyByExample.Appert)))
theorem fact3R6BYFTTXDCU : ParacompactSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factK473GE5ZTGBN (fun _ ↦ «conditional_rule.hereditarily-paracompact-implies-paracompact» (X := (TopologyByExample.Appert)))
theorem factY73BQNC3R56T : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factME7FICEA3D6F (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem factEQKL47TTEFSL : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogicDPJCKFJ5PK3S _ _ _ _ fact3R6BYFTTXDCU factG2RMWR4NNPVS factY73BQNC3R56T (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact5ILJYTPPUHEW : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogicOVQ5B3QYRHE2 _ _ factEQKL47TTEFSL (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem factLHVJKFA2SPL5 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogicOVQ5B3QYRHE2 _ _ factXA27GF7RIRA6 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem factAFIY25CAOXW7 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factLHVJKFA2SPL5 fact4PF3LVBWGSR7 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem factDR63WPV4IIYO : NormalSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factUMR7T3QUC5QZ (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem factSX44SE7N6NV2 : PerfectlyNormalSpace TopologyByExample.Appert :=
  propLogicXGS5HABBK3YX _ _ _ _ factZXTWZKQ442DB fact3XCEXMARS2QN factDR63WPV4IIYO (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem factO4AMU7YUZVWS : ¬(CountablyCompactSpace TopologyByExample.Appert) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factSX44SE7N6NV2 factDPHU4IORFAVP (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem factRNB5J6QT7QAD : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factZXTWZKQ442DB (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem factDEN5XGQ63L24 : TopologyByExample.MetacompactSpace TopologyByExample.Appert :=
  propLogicNA4FZDH3CX7X _ _ _ factRNB5J6QT7QAD factG2RMWR4NNPVS (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Appert)))
theorem factJZVWUR52ZNEI : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Appert :=
  propLogicOVQ5B3QYRHE2 _ _ factDEN5XGQ63L24 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Appert)))
theorem factQLWJ5ORZN7NL : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Appert :=
  propLogicOVQ5B3QYRHE2 _ _ factXA27GF7RIRA6 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Appert)))
theorem factEXE3OTBEF6WO : ¬(PreirreducibleSpace TopologyByExample.Appert) :=
  propLogicBTI3WTX5LYSO _ _ factSSTB563VXZZJ (fun _ ↦ «conditional_rule.hyperconnected-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem factWLU5WORZFD55 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Appert) :=
  propLogicHSOW4744KAQM _ _ factEXE3OTBEF6WO (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (TopologyByExample.Appert)))
theorem factYVNGJEZXTMI6 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Appert) :=
  propLogic4UB2S7LKD7V7 _ _ _ factY73BQNC3R56T fact4PF3LVBWGSR7 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Appert)))
theorem factXXGNNQIW5EI3 : ¬(LocallyConnectedSpace TopologyByExample.Appert) :=
  propLogic4UB2S7LKD7V7 _ _ _ factLHVJKFA2SPL5 fact4PF3LVBWGSR7 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact6J3XAA42QCAQ : ¬(LocallyPathConnectedSpace TopologyByExample.Appert) :=
  propLogicBTI3WTX5LYSO _ _ factXXGNNQIW5EI3 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Appert)))
theorem fact25KSDWQYCNP3 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Appert) :=
  propLogicBTI3WTX5LYSO _ _ factAFIY25CAOXW7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Appert)))
theorem fact7HLJP3ZBY7LS : TopologyByExample.PseudonormalSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factDR63WPV4IIYO (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.Appert)))
theorem factQTV6UCI5HPI2 : RegularSpace TopologyByExample.Appert :=
  propLogicILAKSUV5ZV37 _ _ _ fact3XCEXMARS2QN fact7HLJP3ZBY7LS (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.Appert)))
theorem factEUMLUFUFTHXR : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Appert) :=
  propLogicBTI3WTX5LYSO _ _ factAFIY25CAOXW7 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.Appert)))
theorem factQ4JIYQXSO2LS : T0Space TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factY73BQNC3R56T (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem factK3U7RL4QXXSB : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factLHVJKFA2SPL5 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Appert)))
theorem factMSIRDZDQTX7L : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Appert) :=
  propLogicBTI3WTX5LYSO _ _ fact25KSDWQYCNP3 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.Appert)))
theorem factUGYYZYOE5N3J : T25Space TopologyByExample.Appert :=
  propLogic2ONNXVYZFURY _ _ factXA27GF7RIRA6 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Appert)))
theorem fact7KA5K5LAAZDF : T2Space TopologyByExample.Balogh.Space := inferInstance
theorem factO7WVIFHBUISA : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Space) := TopologyByExample.Balogh.not_countablyMetacompactSpace
theorem factXM5GQ2A2SYEP : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Balogh.Space) :=
  propLogicBTI3WTX5LYSO _ _ factO7WVIFHBUISA (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Space)))
theorem factXS7LUEVV4WCQ : ¬(SigmaCompactSpace TopologyByExample.Balogh.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact7KA5K5LAAZDF factXM5GQ2A2SYEP (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact7EFANRAYXBHK : ¬(CompactSpace TopologyByExample.Balogh.Space) :=
  propLogicHSOW4744KAQM _ _ factXS7LUEVV4WCQ (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Balogh.Space)))
theorem factJJ2VSGX6JFJ7 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Space) :=
  propLogicBTI3WTX5LYSO _ _ factO7WVIFHBUISA (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Space)))
theorem factNDOV2FA4A43R : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Space) :=
  propLogicBTI3WTX5LYSO _ _ factJJ2VSGX6JFJ7 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Space)))
theorem factHNWZLGE73HM6 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Balogh.Space) :=
  propLogicHSOW4744KAQM _ _ factNDOV2FA4A43R (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Space)))
theorem factK43UCH3KJGAH : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Balogh.Space) :=
  propLogicHSOW4744KAQM _ _ factHNWZLGE73HM6 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Balogh.Space)))
theorem factDA2RJ4LKJFSB : CompletelyNormalSpace TopologyByExample.Balogh.Space := inferInstance
theorem factJ73EJ66CVQYK : ZeroDimensionalSpace TopologyByExample.Balogh.Space := inferInstance
theorem factXFBTVDUZYCDI : CompletelyRegularSpace TopologyByExample.Balogh.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factJ73EJ66CVQYK (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Balogh.Space)))
theorem factNYNVULIJMHY6 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Balogh.Space) :=
  propLogicBTI3WTX5LYSO _ _ factJJ2VSGX6JFJ7 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Space)))
theorem fact2QS3MD7JH7DU : ¬(DiscreteTopology TopologyByExample.Balogh.Space) :=
  propLogicHSOW4744KAQM _ _ factNYNVULIJMHY6 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Balogh.Space)))
theorem factLM5YGKNKYUIT : TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Space := inferInstance
theorem factNTHOBUNMX2WQ : T0Space TopologyByExample.Balogh.Space :=
  propLogic2ONNXVYZFURY _ _ factLM5YGKNKYUIT (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Balogh.Space)))
theorem fact3PV2L3ZECU2G : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Space :=
  propLogicB6XQEAJICZUX _ _ _ factXFBTVDUZYCDI factNTHOBUNMX2WQ (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Space)))
theorem factTCLVPJ7C2PC6 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Balogh.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factLM5YGKNKYUIT fact2QS3MD7JH7DU (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Balogh.Space)))
theorem factKCMJPNK6JPWW : ¬(LocallyConnectedSpace TopologyByExample.Balogh.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factJ73EJ66CVQYK factNDOV2FA4A43R (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Space)))
theorem factC4YZMJ3K7GC2 : ¬(LocallyPathConnectedSpace TopologyByExample.Balogh.Space) :=
  propLogicBTI3WTX5LYSO _ _ factKCMJPNK6JPWW (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Balogh.Space)))
theorem factATMT2OYOSWT5 : NormalSpace TopologyByExample.Balogh.Space :=
  propLogic2ONNXVYZFURY _ _ factDA2RJ4LKJFSB (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Space)))
theorem factDEKXVKRWRHNE : ¬(ParacompactSpace TopologyByExample.Balogh.Space) :=
  propLogicBTI3WTX5LYSO _ _ factJJ2VSGX6JFJ7 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Space)))
theorem factVKQGNGEHIF37 : RegularSpace TopologyByExample.Balogh.Space :=
  propLogic2ONNXVYZFURY _ _ factXFBTVDUZYCDI (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Space)))
theorem factQZCQSWZBYLVW : T1Space TopologyByExample.Balogh.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact7KA5K5LAAZDF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Space)))
theorem factKRIE7YRZIWHJ : TotallyDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factLM5YGKNKYUIT factQZCQSWZBYLVW (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact76ZHOHNSTWMI : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Space :=
  propLogic2ONNXVYZFURY _ _ factKRIE7YRZIWHJ (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Balogh.Space)))
theorem fact7LFTMMH6FROZ : TotallySeparatedSpace TopologyByExample.Balogh.Space :=
  propLogicILAKSUV5ZV37 _ _ _ factJ73EJ66CVQYK factNTHOBUNMX2WQ (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.Balogh.Space)))
theorem factIXSGUWCIL2KV : T25Space TopologyByExample.Balogh.Space :=
  propLogic2ONNXVYZFURY _ _ fact7LFTMMH6FROZ (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Balogh.Space)))
theorem factQ7Z44NMPYFCR : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem factKO3QPHC6ZAV4 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.bernsteinConnectedSet_not_hasCountableDispersionSet
theorem factLHLMEXMXEHFS : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogicBTI3WTX5LYSO _ _ factKO3QPHC6ZAV4 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAXJILUZF76VQ : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h130 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h130
theorem factWLPHYQY5GXLO : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h131 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicBTI3WTX5LYSO _ _ factLHLMEXMXEHFS (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factHKTRFRU6GXUX : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicNDFIW4KYMVYV _ _ _ factQ7Z44NMPYFCR factWLPHYQY5GXLO (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factG2PCQ4J3ANTC : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicHSOW4744KAQM _ _ factHKTRFRU6GXUX (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact67MSQ53X66M2 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem factBDKKH5J6GG3Y : ¬(BaireSpace TopologyByExample.BernsteinPlane.carrier) :=
  have _h136 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicHSOW4744KAQM _ _ fact67MSQ53X66M2 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factGMMZVP53KWBM : ¬(SigmaCompactSpace TopologyByExample.BernsteinPlane.carrier) := TopologyByExample.BernsteinPlane.not_sigmaCompactSpace
theorem factRWZCM33Q5576 : ¬(CompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicHSOW4744KAQM _ _ factGMMZVP53KWBM (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factI5VRKK6UF3W6 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicBTI3WTX5LYSO _ _ factBDKKH5J6GG3Y (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factJ7AMIY3EKXLJ : TopologicalSpace.MetrizableSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem factS7LQAZWJPSJU : PerfectlyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2ONNXVYZFURY _ _ factJ7AMIY3EKXLJ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factGZFKLNOE3DFF : CompletelyNormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogicOVQ5B3QYRHE2 _ _ factS7LQAZWJPSJU (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact6AVYWI3SI6JE : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2ONNXVYZFURY _ _ factJ7AMIY3EKXLJ (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2KTB4E23L2H2 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2ONNXVYZFURY _ _ factJ7AMIY3EKXLJ (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factTXWBXV4PYL5W : TopologyByExample.DieudonneCompleteSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogicNA4FZDH3CX7X _ _ _ fact6AVYWI3SI6JE fact2KTB4E23L2H2 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-dieudonne-complete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factCHFNA3J6BU5G : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogicOVQ5B3QYRHE2 _ _ factTXWBXV4PYL5W (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factVFK7HK4TNUO2 : PreconnectedSpace TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem factC56MV2ZHP7Y7 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogicOVQ5B3QYRHE2 _ _ factS7LQAZWJPSJU (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact7VJWRKBREGY6 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogicOVQ5B3QYRHE2 _ _ factC56MV2ZHP7Y7 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact647XDLUUYDOC : SecondCountableTopology TopologyByExample.BernsteinPlane.carrier := inferInstance
theorem factI6N23D3UZUDS : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicNXLAYIACK4BU _ _ _ fact647XDLUUYDOC factGMMZVP53KWBM (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factRJELNKDVZ2P2 : ¬(DiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogicHSOW4744KAQM _ _ factI6N23D3UZUDS (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factKYRKL3BI4XN3 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.BernsteinPlane.carrier) :=
  propLogicHSOW4744KAQM _ _ factKO3QPHC6ZAV4 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factVS6UWPGTFHEM : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2ONNXVYZFURY _ _ factJ7AMIY3EKXLJ (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factZ7OZT5LLOJAR : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogicOVQ5B3QYRHE2 _ _ factVS6UWPGTFHEM (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact3WJ46HXVYGNJ : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogicOVQ5B3QYRHE2 _ _ factQ7Z44NMPYFCR (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factWLXEYVK4DA6V : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h171 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicOVQ5B3QYRHE2 _ _ fact3WJ46HXVYGNJ (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factYOFGXK3TUTKT : ¬(PreirreducibleSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic7P4VMALEVM6E _ _ _ fact6AVYWI3SI6JE factRWZCM33Q5576 (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact6Q55BFPMECK2 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic7P4VMALEVM6E _ _ _ factQ7Z44NMPYFCR factRJELNKDVZ2P2 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factTW2773A34WSF : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicHSOW4744KAQM _ _ fact6Q55BFPMECK2 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact45S75IB3YYK7 : ¬(LocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicQ2XM2R4GORBT _ _ _ _ factVFK7HK4TNUO2 factJ7AMIY3EKXLJ factGMMZVP53KWBM (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factQPWFS6TDLV5P : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem factNO6NOUCW5437 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogicNA4FZDH3CX7X _ _ _ fact6AVYWI3SI6JE fact2KTB4E23L2H2 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factXBXGF4IKLTHN : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2ONNXVYZFURY _ _ factJ7AMIY3EKXLJ (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2JCILIZQQ5GJ : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicYBXLQPAK6EFF _ _ _ factZ7OZT5LLOJAR factWLPHYQY5GXLO (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factXB7Y6HKM3RPT : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogicOVQ5B3QYRHE2 _ _ fact3WJ46HXVYGNJ (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factEFIHA2N2RJ5Y : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicBTI3WTX5LYSO _ _ factKO3QPHC6ZAV4 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factBFBRRQB7US6O : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicBTI3WTX5LYSO _ _ factEFIHA2N2RJ5Y (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factLG56B4ZCA63G : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2ONNXVYZFURY _ _ factZ7OZT5LLOJAR (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact7ECBEVBS7LGQ : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicHXGCY2TARWSJ _ _ _ factXBXGF4IKLTHN fact45S75IB3YYK7 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factUSJPQE66WSGI : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicUUQU4HMOJRAE _ _ _ _ fact647XDLUUYDOC fact3WJ46HXVYGNJ factKYRKL3BI4XN3 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact66II6YPE6CDQ : TopologyByExample.ScatteredSpace TopologyByExample.BingExampleH.Space := inferInstance
theorem factRUZELT6VLX5T : ¬(ExtremallyDisconnected TopologyByExample.BingExampleH.Space) := TopologyByExample.BingExampleH.not_extremallyDisconnected
theorem factMGK4FBLMBKQB : ¬(DiscreteTopology TopologyByExample.BingExampleH.Space) :=
  propLogicHSOW4744KAQM _ _ factRUZELT6VLX5T (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.BingExampleH.Space)))
theorem factANE7ZQFIMCPF : ¬(Subsingleton TopologyByExample.BingExampleH.Space) :=
  propLogicBTI3WTX5LYSO _ _ factMGK4FBLMBKQB (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.BingExampleH.Space)))
theorem factQBETSSPXHRSW : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BingExampleH.Space) :=
  propLogicPO62FX7M2V75 _ _ _ fact66II6YPE6CDQ factANE7ZQFIMCPF (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.BingExampleH.Space)))
theorem factXQWU3S4U536K : PerfectlyNormalSpace TopologyByExample.BingExampleH.Space := inferInstance
theorem factCOLVF6IXTRZQ : ¬(FirstCountableTopology TopologyByExample.BingExampleH.Space) := TopologyByExample.BingExampleH.not_firstCountableTopology
theorem factGLCKLO7G5ZHN : ¬(CountablyCompactSpace TopologyByExample.BingExampleH.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factXQWU3S4U536K factCOLVF6IXTRZQ (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.BingExampleH.Space)))
theorem factMFGT5HR2SVPT : ¬(CompactSpace TopologyByExample.BingExampleH.Space) :=
  propLogicHSOW4744KAQM _ _ factGLCKLO7G5ZHN (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.BingExampleH.Space)))
theorem factCMEK3EF2THZQ : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingExampleH.Space) :=
  propLogicBTI3WTX5LYSO _ _ factCOLVF6IXTRZQ (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.BingExampleH.Space)))
theorem factZQQCEP5NFT3N : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BingExampleH.Space) :=
  propLogicHSOW4744KAQM _ _ factCMEK3EF2THZQ (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.BingExampleH.Space)))
theorem factGJEXN4KSGSBN : CompletelyNormalSpace TopologyByExample.BingExampleH.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factXQWU3S4U536K (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BingExampleH.Space)))
theorem factIWEGJ555WOFA : ZeroDimensionalSpace TopologyByExample.BingExampleH.Space := inferInstance
theorem factXIMKD3NL4TS2 : CompletelyRegularSpace TopologyByExample.BingExampleH.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factIWEGJ555WOFA (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact25R6TICDMKZL : ¬(SecondCountableTopology TopologyByExample.BingExampleH.Space) :=
  propLogicBTI3WTX5LYSO _ _ factCOLVF6IXTRZQ (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact6VDVAPQMMLR2 : ¬(IndiscreteTopology TopologyByExample.BingExampleH.Space) :=
  propLogicHSOW4744KAQM _ _ fact25R6TICDMKZL (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.BingExampleH.Space)))
theorem factMCINFGLZLMPM : ¬(PreconnectedSpace TopologyByExample.BingExampleH.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factIWEGJ555WOFA fact6VDVAPQMMLR2 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BingExampleH.Space)))
theorem factL7QIF6KHDG5S : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingExampleH.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factXQWU3S4U536K (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BingExampleH.Space)))
theorem factA3CI4IPV3RVE : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BingExampleH.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factL7QIF6KHDG5S (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BingExampleH.Space)))
theorem factKEIOSUU356XR : T0Space TopologyByExample.BingExampleH.Space :=
  propLogic2ONNXVYZFURY _ _ fact66II6YPE6CDQ (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.BingExampleH.Space)))
theorem factBLFVPKC3XBUF : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BingExampleH.Space :=
  propLogicB6XQEAJICZUX _ _ _ factXIMKD3NL4TS2 factKEIOSUU356XR (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.BingExampleH.Space)))
theorem factVZQVNTSLSAZ6 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BingExampleH.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact66II6YPE6CDQ factMGK4FBLMBKQB (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact2ZICAWD6S5II : ¬(TopologyByExample.MetacompactSpace TopologyByExample.BingExampleH.Space) := TopologyByExample.BingExampleH.not_metacompactSpace
theorem factCDZUIF4KOXGS : ¬(ParacompactSpace TopologyByExample.BingExampleH.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact2ZICAWD6S5II (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact76OVFZLRYKRY : ¬(LocallyConnectedSpace TopologyByExample.BingExampleH.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factIWEGJ555WOFA factCDZUIF4KOXGS (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.BingExampleH.Space)))
theorem factDNZVX6RX35BP : ¬(LocallyPathConnectedSpace TopologyByExample.BingExampleH.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact76OVFZLRYKRY (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.BingExampleH.Space)))
theorem factBNGPPFMXKUNX : NormalSpace TopologyByExample.BingExampleH.Space :=
  propLogic2ONNXVYZFURY _ _ factGJEXN4KSGSBN (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingExampleH.Space)))
theorem factLS5CLDXOKUC2 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BingExampleH.Space) :=
  propLogicBTI3WTX5LYSO _ _ factMCINFGLZLMPM (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.BingExampleH.Space)))
theorem factO4YHTDL5BEEU : R0Space TopologyByExample.BingExampleH.Space :=
  propLogic2ONNXVYZFURY _ _ factXQWU3S4U536K (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact4WJ4K5CVA3QU : RegularSpace TopologyByExample.BingExampleH.Space :=
  propLogic2ONNXVYZFURY _ _ factXIMKD3NL4TS2 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingExampleH.Space)))
theorem factIPUVHCW2T6M3 : T1Space TopologyByExample.BingExampleH.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factO4YHTDL5BEEU factKEIOSUU356XR (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.BingExampleH.Space)))
theorem fact34J2EBFT5NTQ : TotallySeparatedSpace TopologyByExample.BingExampleH.Space :=
  propLogicILAKSUV5ZV37 _ _ _ factIWEGJ555WOFA factKEIOSUU356XR (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.BingExampleH.Space)))
theorem factEUUJHSRY2OEM : T2Space TopologyByExample.BingExampleH.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact34J2EBFT5NTQ (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.BingExampleH.Space)))
theorem factPZJVW5ES57MN : TotallyDisconnectedSpace TopologyByExample.BingExampleH.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact34J2EBFT5NTQ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingExampleH.Space)))
theorem factAP4M6Y6YP4JG : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingExampleH.Space :=
  propLogic2ONNXVYZFURY _ _ factPZJVW5ES57MN (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.BingExampleH.Space)))
theorem factCPVALREPTZYW : T25Space TopologyByExample.BingExampleH.Space :=
  propLogic2ONNXVYZFURY _ _ fact34J2EBFT5NTQ (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.BingExampleH.Space)))
theorem factLSZC6NTDMCSM : T2Space TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.t2Space
theorem fact656BOOZDKEZL : PreconnectedSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.preconnectedSpace
theorem fact5MMIATKLQSC2 : LocallyPathConnectedSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.locallyPathConnectedSpace
theorem factPNNM2Z6WR52O : TopologyByExample.PathPreconnectedSpace TopologyByExample.BingHArcSpace :=
  propLogicVXPYTCAQVOBL _ _ _ fact656BOOZDKEZL fact5MMIATKLQSC2 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact37V2PP6EC7VR : TopologyByExample.ArcConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogicZ5QG5UVBVFQI _ _ _ factLSZC6NTDMCSM factPNNM2Z6WR52O (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem factGZFEPLISM7MT : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogicZ5QG5UVBVFQI _ _ _ factLSZC6NTDMCSM fact5MMIATKLQSC2 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem factOQNHJW5Q3I6Q : ¬(TopologyByExample.FullyT4Space TopologyByExample.BingHArcSpace) := TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHArcSpace.not_fullyT4Space
theorem factQUH32LCJLLY4 : ¬(DiscreteTopology TopologyByExample.BingHArcSpace) :=
  propLogicHSOW4744KAQM _ _ factOQNHJW5Q3I6Q (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.BingHArcSpace)))
theorem fact5CXEL3LRJFXT : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factGZFEPLISM7MT factQUH32LCJLLY4 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem factMPSZJRZNWCK7 : ¬(ParacompactSpace TopologyByExample.BingHArcSpace) := TopologyByExample.BingHArcSpace.not_paracompactSpace
theorem factCCV4SFRWAXCY : ¬(CompactSpace TopologyByExample.BingHArcSpace) :=
  propLogicHSOW4744KAQM _ _ factMPSZJRZNWCK7 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact7KVPXZA7FSVX : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingHArcSpace) :=
  propLogicHSOW4744KAQM _ _ factMPSZJRZNWCK7 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem factIDC7THIUR2N2 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BingHArcSpace) :=
  propLogicHSOW4744KAQM _ _ fact7KVPXZA7FSVX (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.BingHArcSpace)))
theorem factZFBASRNS2T6T : PerfectlyNormalSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.perfectlyNormalSpace
theorem factLGDW6BXTR3Q3 : CompletelyNormalSpace TopologyByExample.BingHArcSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factZFBASRNS2T6T (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BingHArcSpace)))
theorem factZPVPAB2NABXF : NormalSpace TopologyByExample.BingHArcSpace :=
  propLogic2ONNXVYZFURY _ _ factLGDW6BXTR3Q3 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingHArcSpace)))
theorem factN4Q4JEK6BFYA : R0Space TopologyByExample.BingHArcSpace :=
  propLogic2ONNXVYZFURY _ _ factZFBASRNS2T6T (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.BingHArcSpace)))
theorem factNXALPSC5KO6U : CompletelyRegularSpace TopologyByExample.BingHArcSpace :=
  propLogicNA4FZDH3CX7X _ _ _ factZPVPAB2NABXF factN4Q4JEK6BFYA (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BingHArcSpace)))
theorem factCQ4HJL42EPH2 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingHArcSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factZFBASRNS2T6T (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact6GRWHOMOBKNL : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BingHArcSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factCQ4HJL42EPH2 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BingHArcSpace)))
theorem factM3LCTALOGCIY : T1Space TopologyByExample.BingHArcSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factLSZC6NTDMCSM (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingHArcSpace)))
theorem fact4FK3SLNF5DNP : T0Space TopologyByExample.BingHArcSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factM3LCTALOGCIY (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BingHArcSpace)))
theorem factQY5D6U2QJHR5 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BingHArcSpace :=
  propLogicB6XQEAJICZUX _ _ _ factNXALPSC5KO6U fact4FK3SLNF5DNP (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.BingHArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionRPNTBJ3W7I2I : Nonempty TopologyByExample.BingHArcSpace := by
  have h294 : Nonempty TopologyByExample.BingHArcSpace := inferInstance
  exact h294
theorem factR2GK4ETDMT6Z : TopologyByExample.HasClosedPoint TopologyByExample.BingHArcSpace :=
  have _h295 : Nonempty TopologyByExample.BingHArcSpace := conditionRPNTBJ3W7I2I
  propLogicOVQ5B3QYRHE2 _ _ factM3LCTALOGCIY (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BingHArcSpace)))
theorem fact7X6UYV36IG2M : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BingHArcSpace) := TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHArcSpace.not_hasCountableDispersionSet
theorem factYW3VTIDASWRC : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BingHArcSpace) :=
  propLogicBTI3WTX5LYSO _ _ fact7X6UYV36IG2M (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.BingHArcSpace)))
theorem factD4YVOYE2KZRV : LocallyConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogicOVQ5B3QYRHE2 _ _ fact5MMIATKLQSC2 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact3OORNLK2O5JW : RegularSpace TopologyByExample.BingHArcSpace :=
  propLogic2ONNXVYZFURY _ _ factNXALPSC5KO6U (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingHArcSpace)))
theorem factBAWWVTVZG27L : ¬(TotallyDisconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogicBTI3WTX5LYSO _ _ fact7X6UYV36IG2M (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.BingHArcSpace)))
theorem factECQLLGS235SV : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BingHArcSpace) :=
  propLogicPO62FX7M2V75 _ _ _ factM3LCTALOGCIY factBAWWVTVZG27L (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.BingHArcSpace)))
theorem factIUCI4FEABATX : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factR2GK4ETDMT6Z factCCV4SFRWAXCY (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.BingHArcSpace)))
theorem factBBSR4Y3OHJPA : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogicZZGHTQPGM6GV _ _ _ factZPVPAB2NABXF factIUCI4FEABATX (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.BingHArcSpace)))
theorem factKGH2LHSN2BE3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact5MMIATKLQSC2 factQUH32LCJLLY4 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem factDVZZDPWJSVXQ : ¬(TotallySeparatedSpace TopologyByExample.BingHArcSpace) :=
  propLogicBTI3WTX5LYSO _ _ factBAWWVTVZG27L (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingHArcSpace)))
theorem factM3TDGPTKHLGP : T25Space TopologyByExample.BingHArcSpace :=
  propLogic2ONNXVYZFURY _ _ factQY5D6U2QJHR5 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BingHArcSpace)))
theorem factXBKTGF7IZNDZ : ¬(ZeroDimensionalSpace TopologyByExample.BingHArcSpace) :=
  propLogic35ABAMOZBBM3 _ _ _ factD4YVOYE2KZRV factMPSZJRZNWCK7 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem factNSYRNXXYU6TG : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.totallyPathDisconnectedSpace
theorem factLM2TZ6BREJVB : ¬(TopologyByExample.FullyT4Space TopologyByExample.BingHBernsteinSpace) := TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_fullyT4Space
theorem fact42RNPNSC6HGS : ¬(DiscreteTopology TopologyByExample.BingHBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factLM2TZ6BREJVB (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact7C4EA5TBHG3U : ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (TopologyByExample.BingHBernsteinSpace)) :=
  propLogic7P4VMALEVM6E _ _ _ factNSYRNXXYU6TG fact42RNPNSC6HGS (fun _ h2 ↦ «conditional_rule.totally-path-disconnected-open-path-components-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)) (h2 := h2))
theorem factE77HRVWZZSH3 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ fact7C4EA5TBHG3U (fun _ ↦ «conditional_rule.path-connected-implies-open-path-components» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factL5D4URFTI5Y3 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factE77HRVWZZSH3 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factUXVPN7IOC3LT : ¬(ParacompactSpace TopologyByExample.BingHBernsteinSpace) := TopologyByExample.BingHBernsteinSpace.not_paracompactSpace
theorem factG64YANNQ57TE : ¬(CompactSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factUXVPN7IOC3LT (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factR24SIEIID4IT : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factUXVPN7IOC3LT (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factRH2EPZSFQN6N : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factR24SIEIID4IT (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact2UP6NCJ7EEUH : PerfectlyNormalSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.perfectlyNormalSpace
theorem factQCXEQVO5U7D2 : CompletelyNormalSpace TopologyByExample.BingHBernsteinSpace :=
  propLogicOVQ5B3QYRHE2 _ _ fact2UP6NCJ7EEUH (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact6MR7Z3FUZAEK : NormalSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic2ONNXVYZFURY _ _ factQCXEQVO5U7D2 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factPJQDM3H63SBZ : R0Space TopologyByExample.BingHBernsteinSpace :=
  propLogic2ONNXVYZFURY _ _ fact2UP6NCJ7EEUH (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact5CKG57WYGEQJ : CompletelyRegularSpace TopologyByExample.BingHBernsteinSpace :=
  propLogicNA4FZDH3CX7X _ _ _ fact6MR7Z3FUZAEK factPJQDM3H63SBZ (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact5TN47QZXYCIP : PreconnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.preconnectedSpace
theorem fact5Y3U6KUOMLID : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingHBernsteinSpace :=
  propLogicOVQ5B3QYRHE2 _ _ fact2UP6NCJ7EEUH (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact67C6BYTL3GAA : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BingHBernsteinSpace :=
  propLogicOVQ5B3QYRHE2 _ _ fact5Y3U6KUOMLID (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factNA7BXT2OTZS5 : ¬(TopologyByExample.RadialSpace TopologyByExample.BingHBernsteinSpace) := TopologyByExample.BingSupport.bernstein_not_radial
theorem factQASO4XMKHN5B : ¬(FrechetUrysohnSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factNA7BXT2OTZS5 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-radial» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factXRWXE6UKYGDV : ¬(FirstCountableTopology TopologyByExample.BingHBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factQASO4XMKHN5B (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factJPUA3BQHRGK2 : T2Space TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.t2Space
theorem factF7MTRRPMDFW7 : T1Space TopologyByExample.BingHBernsteinSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factJPUA3BQHRGK2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingHBernsteinSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionA2KTPI6YZYOZ : Nonempty TopologyByExample.BingHBernsteinSpace := by
  have h352 : Nonempty TopologyByExample.BingHBernsteinSpace := inferInstance
  exact h352
theorem fact4H2FQ5KGCQMP : TopologyByExample.HasClosedPoint TopologyByExample.BingHBernsteinSpace :=
  have _h353 : Nonempty TopologyByExample.BingHBernsteinSpace := conditionA2KTPI6YZYOZ
  propLogicOVQ5B3QYRHE2 _ _ factF7MTRRPMDFW7 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factEMEPER74QGXK : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.BingHBernsteinSpace) := TopologyByExample.Theorems.T1BiconnectedBingMainClosures.BingHBernsteinSpace.not_hasCountableDispersionSet
theorem fact3QADXKWAHMAH : ¬(LocallyPathConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic7P4VMALEVM6E _ _ _ factNSYRNXXYU6TG fact42RNPNSC6HGS (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factJWKPJMA3OG5W : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ fact3QADXKWAHMAH (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factWIQBXNCCLGPZ : LocallyConnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.locallyConnectedSpace
theorem fact5MAQRCXGNS6B : RegularSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic2ONNXVYZFURY _ _ fact5CKG57WYGEQJ (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factVOKDAMQTUGV3 : ¬(TotallyDisconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factEMEPER74QGXK (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact3Q56EHXBNJRK : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicPO62FX7M2V75 _ _ _ factF7MTRRPMDFW7 factVOKDAMQTUGV3 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact6V3NHZEJTAQO : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact4H2FQ5KGCQMP factG64YANNQ57TE (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factIMRY5PUXIMAX : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicZZGHTQPGM6GV _ _ _ fact6MR7Z3FUZAEK fact6V3NHZEJTAQO (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factGAHJTRFYCDL3 : T0Space TopologyByExample.BingHBernsteinSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factF7MTRRPMDFW7 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factUJ2QIVQABH5I : ¬(TotallySeparatedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factVOKDAMQTUGV3 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact4E3QUMK3DCVK : ¬(WeaklyLocallyCompactSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact2UP6NCJ7EEUH factXRWXE6UKYGDV (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact52ITFWZ5EYAK : ¬(ZeroDimensionalSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic35ABAMOZBBM3 _ _ _ factWIQBXNCCLGPZ factUXVPN7IOC3LT (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factW2PH4ZJD7WLT : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem factDGXXVQAFOUWL : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem factBZL7VK3UJISO : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem factAYBVCXRLCV5G : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly :=
  propLogicGQN2SFQFXR6C _ _ _ _ factW2PH4ZJD7WLT factDGXXVQAFOUWL factBZL7VK3UJISO (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.Butterfly)))
theorem factCGRZZYGLRVRQ : BaireSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.baireSpace
theorem factNWVG3SSOTW53 : TopologyByExample.CoherentSpace TopologyByExample.Butterfly :=
  propLogicOVQ5B3QYRHE2 _ _ factW2PH4ZJD7WLT (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (TopologyByExample.Butterfly)))
theorem factFUHVQ2RUMVNP : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact5ZM6W6WWITJ7 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogicHSOW4744KAQM _ _ factFUHVQ2RUMVNP (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem factXWKVYQD2BKF5 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem factXBB4EBBFIOOK : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem factNSBKIDU6EKWF : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factXWKVYQD2BKF5 factXBB4EBBFIOOK (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem factSGU74KC4IZNF : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Butterfly) :=
  propLogicHSOW4744KAQM _ _ factNSBKIDU6EKWF (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Butterfly)))
theorem factNJGV36ADYWTX : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem factPUCIBE7LVRUF : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogicILAKSUV5ZV37 _ _ _ factW2PH4ZJD7WLT factNJGV36ADYWTX (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact2HUP4YGAHBGV : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogicOVQ5B3QYRHE2 _ _ factPUCIBE7LVRUF (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem factQ2UGBEI7BH2B : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem factXKJVKFZPFPTW : LindelofSpace TopologyByExample.Butterfly :=
  propLogicOVQ5B3QYRHE2 _ _ factQ2UGBEI7BH2B (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem factKMVOTBF26O2J : NormalSpace TopologyByExample.Butterfly :=
  propLogicILAKSUV5ZV37 _ _ _ factW2PH4ZJD7WLT factXKJVKFZPFPTW (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem factZBZLGSFYC7ED : R0Space TopologyByExample.Butterfly :=
  propLogicOVQ5B3QYRHE2 _ _ factW2PH4ZJD7WLT (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem factWAFKZJXELKBC : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogicNA4FZDH3CX7X _ _ _ factKMVOTBF26O2J factZBZLGSFYC7ED (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem factP23G7NMDQMBW : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogicOVQ5B3QYRHE2 _ _ factDGXXVQAFOUWL (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem factAYF56N2DUTE5 : TopologyByExample.Develop.Semi TopologyByExample.Butterfly := TopologyByExample.SatV2.semi_butterfly
theorem factHQ3J25V2QTIQ : TopologyByExample.GDeltaSpace TopologyByExample.Butterfly :=
  propLogicOVQ5B3QYRHE2 _ _ factAYF56N2DUTE5 (fun _ ↦ «conditional_rule.semimetrizable-implies-gdelta-space» (X := (TopologyByExample.Butterfly)))
theorem factBZPNQBAYAAN6 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Butterfly :=
  propLogicOVQ5B3QYRHE2 _ _ factHQ3J25V2QTIQ (fun _ ↦ «conditional_rule.gdelta-space-implies-countably-metacompact» (X := (TopologyByExample.Butterfly)))
theorem factXPPZ42CRFHZC : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogicHSOW4744KAQM _ _ factFUHVQ2RUMVNP (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem factCKWBEARZ25T3 : FirstCountableTopology TopologyByExample.Butterfly := TopologyByExample.Butterfly.firstCountableTopology
theorem factXBPTLGDLW4D4 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_fixedPointProperty
theorem factAEIPU23366BK : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem factCKPMBN6MENFD : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogicOVQ5B3QYRHE2 _ _ factAEIPU23366BK (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem factSHS557P4RYJI : TopologyByExample.MonotonicallyNormalSpace TopologyByExample.Butterfly := TopologyByExample.SatV2.monotonicallyNormal_butterfly
theorem factXTOIAKHZ2NY7 : T1Space TopologyByExample.Butterfly :=
  propLogic2ONNXVYZFURY _ _ factSHS557P4RYJI (fun _ ↦ «conditional_rule.monotonically-normal-implies-t1» (X := (TopologyByExample.Butterfly)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionG3ZI6RIOFGBQ : Nonempty TopologyByExample.Butterfly := by
  have h412 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h412
theorem factZRTYWPT4ENST : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h413 : Nonempty TopologyByExample.Butterfly := conditionG3ZI6RIOFGBQ
  propLogicOVQ5B3QYRHE2 _ _ factXTOIAKHZ2NY7 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem factIASJUQNAZMRU : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.Butterfly) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.butterfly_not_hasCountableDispersionSet
theorem factLZ7UCDLKWXW5 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogicHSOW4744KAQM _ _ factXBB4EBBFIOOK (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem factFTIGR7SNYY5O : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic2ONNXVYZFURY _ _ factBZL7VK3UJISO (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem factM22S6ET4EPWQ : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogicOVQ5B3QYRHE2 _ _ factFTIGR7SNYY5O (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem factP6SKXIVM6JZX : ParacompactSpace TopologyByExample.Butterfly :=
  propLogicILAKSUV5ZV37 _ _ _ factW2PH4ZJD7WLT factXKJVKFZPFPTW (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact3KHFBHS57ILA : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogicBTI3WTX5LYSO _ _ factIASJUQNAZMRU (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.Butterfly)))
theorem fact567SOCX7V5VP : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Butterfly) :=
  propLogicPO62FX7M2V75 _ _ _ factXTOIAKHZ2NY7 fact3KHFBHS57ILA (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem factF7UNXCRAEPFE : ¬(Subsingleton TopologyByExample.Butterfly) :=
  have _h429 : Nonempty TopologyByExample.Butterfly := conditionG3ZI6RIOFGBQ
  propLogicBTI3WTX5LYSO _ _ factXBPTLGDLW4D4 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Butterfly)))
theorem factLZYP33HEF4VX : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Butterfly) :=
  propLogicYBXLQPAK6EFF _ _ _ factCKPMBN6MENFD factF7UNXCRAEPFE (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.Butterfly)))
theorem factKJQBUSDGRT7B : T0Space TopologyByExample.Butterfly :=
  propLogicOVQ5B3QYRHE2 _ _ factXTOIAKHZ2NY7 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem factYWWODTCI6OMP : T2Space TopologyByExample.Butterfly :=
  propLogicHPAYE4L2TDH5 _ _ _ _ _ factXTOIAKHZ2NY7 factCKWBEARZ25T3 factNWVG3SSOTW53 factCGRZZYGLRVRQ (fun _ _ _ _ ↦ «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem factGY4NVJ3LVX5C : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factFTIGR7SNYY5O factXPPZ42CRFHZC (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem factSH2AMB5OHISP : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogicBTI3WTX5LYSO _ _ fact3KHFBHS57ILA (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact72DV7ROEVUIY : T25Space TopologyByExample.Butterfly :=
  propLogic2ONNXVYZFURY _ _ factCKPMBN6MENFD (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact4ZNRWS5RNQJC : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic35ABAMOZBBM3 _ _ _ factP23G7NMDQMBW factLZ7UCDLKWXW5 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact7MBE5QM3AHDX : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact6GFQAZL5XJ4F : ¬(Subsingleton Bool) :=
  have h450 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h450
  (by
    let X := Bool
    let h_nontrivial := h450
    exact (not_subsingleton X))
theorem factL2AEPAGEGLDJ : ¬(PreconnectedSpace Bool) :=
  propLogicNXLAYIACK4BU _ _ _ fact7MBE5QM3AHDX fact6GFQAZL5XJ4F (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact7SIMYLZ75VH3 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogicBTI3WTX5LYSO _ _ factL2AEPAGEGLDJ (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem factU43GAX5HT2PZ : ¬(TopologyByExample.PathPreconnectedSpace (ℕ → Bool)) :=
  propLogicNKU4AAMQSKQG _ _ fact7SIMYLZ75VH3 («conditional_rule.countable-power-path-connected» (X := (Bool)))
theorem factYW45Q77ENCND : ¬(TopologyByExample.ArcConnectedSpace (ℕ → Bool)) :=
  propLogicHSOW4744KAQM _ _ factU43GAX5HT2PZ (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℕ → Bool)))
theorem fact5IWEQYX7BZJ7 : Finite Bool :=
  have h458 : Finite Bool := inferInstance
  let : Finite Bool := h458
  (by
    let X := Bool
    let h_finite := h458
    exact (inferInstance))
theorem factDQORMFDCDOSA : CompactSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IWEQYX7BZJ7 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem factD66FVHDWD7OV : CompactSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factDQORMFDCDOSA («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact5RWTF7NYENFW : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factKSLWHEGVZ7VW : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h462 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h461 : CompletelyNormalSpace (ℕ → Bool) := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact5RWTF7NYENFW h462
    exact h461
theorem factMCX7EKVT3VTI : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem factDS4YYQHAFCZ4 : CompletelyRegularSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factMCX7EKVT3VTI (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem factHCWSIMUOQCU3 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factDS4YYQHAFCZ4 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem factR65YE3TFKFCS : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogicNKU4AAMQSKQG _ _ factL2AEPAGEGLDJ («conditional_rule.countable-power-connected» (X := (Bool)))
theorem factIMZZWLN3YTDU : RegularSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factDS4YYQHAFCZ4 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem factXV67EOTIOSKM : RegularSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factIMZZWLN3YTDU («conditional_rule.countable-power-regular» (X := (Bool)))
theorem factBSVKUZRSGM4N : TopologyByExample.SigmaLocallyFiniteBase Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (Bool)))
theorem fact275VL7ZYL3PW : TopologyByExample.SigmaLocallyFiniteBase (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factBSVKUZRSGM4N («conditional_rule.countable-power-sigma-locally-finite-base» (X := (Bool)))
theorem factO7755DN3NEV7 : TopologyByExample.CountablyParacompactSpace (ℕ → Bool) :=
  propLogicNA4FZDH3CX7X _ _ _ factXV67EOTIOSKM fact275VL7ZYL3PW (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (ℕ → Bool)))
theorem factJDDK76TSEECG : TopologyByExample.CountablyMetacompactSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factO7755DN3NEV7 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℕ → Bool)))
theorem factM6MNJHGZ2VKI : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ fact6GFQAZL5XJ4F («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem factDWDE2TH7222K : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem factHLFWBCIC7ETO : TotallySeparatedSpace Bool :=
  propLogic5YCGARLOECJA _ _ _ factDWDE2TH7222K factL2AEPAGEGLDJ (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem factIAFE2CAOFEYF : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factHLFWBCIC7ETO (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Bool)))
theorem factMZNJFDTAKARL : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factIAFE2CAOFEYF («conditional_rule.countable-power-functionally-hausdorff» (X := (Bool)))
theorem factMX62HSGNC5J5 : TopologyByExample.DoorSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionQJK7PO5FHGKX : Nonempty Bool := by
  have h496 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h496
  have h495 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h496
    exact (inferInstance))
  exact h495
theorem factZQOP36VYUMGQ : TopologyByExample.HasClosedPoint Bool :=
  have _h497 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic2ONNXVYZFURY _ _ factMX62HSGNC5J5 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (Bool)))
theorem factZK7LVUQ5S7B4 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factZQOP36VYUMGQ («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem factA7LBHETMLOHO : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic5Q76PBUOZFX5 _ _ _ fact7SIMYLZ75VH3 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact765IYOYNNYQW : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) :=
  propLogicHSOW4744KAQM _ _ factA7LBHETMLOHO (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem factZ66TQWN3CUB6 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogicT2NUDEUJ2DD7 _ _ _ factL2AEPAGEGLDJ («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem factGV3FNNNYAAQM : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem factIFD54UPLY4ZX : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factGV3FNNNYAAQM («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem factXNM7LL7QHMSJ : NormalSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factKSLWHEGVZ7VW (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem factXSYAB4HRCRN2 : ParacompactSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factIFD54UPLY4ZX (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem factSEXNYPKEYQX6 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factIFD54UPLY4ZX (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem factNNXT7O6VL4F6 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ fact6GFQAZL5XJ4F («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem factLM2BJ5YAEWDI : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogicBTI3WTX5LYSO _ _ factL2AEPAGEGLDJ (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem factPQTUILGKOGPQ : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → Bool)) :=
  propLogicNKU4AAMQSKQG _ _ factLM2BJ5YAEWDI («conditional_rule.countable-power-strongly-connected» (X := (Bool)))
theorem factDXS7A3AEBYTZ : TopologyByExample.ScatteredSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem factKP2X2MM4NWXY : T0Space Bool :=
  propLogic2ONNXVYZFURY _ _ factDXS7A3AEBYTZ (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem factXKCA2SNCBRKI : T0Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factKP2X2MM4NWXY («conditional_rule.countable-power-t0» (X := (Bool)))
theorem factOUEST6CZUD25 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogicVXPYTCAQVOBL _ _ _ fact7MBE5QM3AHDX fact5IWEQYX7BZJ7 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem factIVLTXHFEXM4G : T1Space Bool :=
  propLogic2ONNXVYZFURY _ _ factOUEST6CZUD25 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact5GLI347YJ3VN : T1Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factIVLTXHFEXM4G («conditional_rule.countable-power-t1» (X := (Bool)))
theorem factLKYBW25C66W2 : T2Space Bool :=
  propLogic2ONNXVYZFURY _ _ factGV3FNNNYAAQM (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem factE6LKLEVN3DST : T2Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factLKYBW25C66W2 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem factUALHLJXZ5F6V : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact5HGB5JK5XPOU : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem factZ3ROQCLJ63DT : TotallyDisconnectedSpace Bool :=
  propLogicDPJCKFJ5PK3S _ _ _ _ factDQORMFDCDOSA factUALHLJXZ5F6V fact5HGB5JK5XPOU (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem factY4JKAKQJQ4AV : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factZ3ROQCLJ63DT («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem factV6SRVIS74AII : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factZ3ROQCLJ63DT (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem factJENTAEOU43NR : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factV6SRVIS74AII («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact5GNFW7FPOP5F : T25Space Bool :=
  propLogic2ONNXVYZFURY _ _ factHLFWBCIC7ETO (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact2UJKRZMVATKI : T25Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ fact5GNFW7FPOP5F («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem factI6M7N4X37LMJ : ZeroDimensionalSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem factGEQMZFXENIYF : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factI6M7N4X37LMJ («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem factG2SI3QJFFRX5 : Cardinal.mk (TopologyByExample.ClosedExtension (TopologyByExample.Appert)) < Cardinal.continuum :=
  propLogic4PMWLDHUWOJX _ _ factYRPWPB5E2BLQ («conditional_rule.closed-extension-cardinality-less-than-c» (X := (TopologyByExample.Appert)))
theorem fact5Q277UOEJX4D : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.Appert)))
theorem factTHRDSEWWN4QU : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  propLogicNKU4AAMQSKQG _ _ factWLU5WORZFD55 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.Appert)))
theorem factORQKDG7XW7UQ : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  propLogicNDFIW4KYMVYV _ _ _ fact5Q277UOEJX4D factTHRDSEWWN4QU (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Appert))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition25XC75I46JMY : Nonempty TopologyByExample.Appert := by
  have h566 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h566
theorem factUW2LK4SFF2AV : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  have _h567 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.Appert)))
theorem fact3AK2ME66ZOQY : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  propLogicHSOW4744KAQM _ _ factUW2LK4SFF2AV (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Appert))))
theorem factW22BZEHUJSYA : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  propLogic5ZRIUPBRTMDM _ _ factO4AMU7YUZVWS («conditional_rule.closed-extension-countably-metacompact» (X := (TopologyByExample.Appert)))
theorem factPMIE57DKLFXJ : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  have _h574 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.Appert)))
theorem factBHVEQ7AGTXYA : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  propLogicYBXLQPAK6EFF _ _ _ factG2SI3QJFFRX5 factPMIE57DKLFXJ (fun _ h2 ↦ «conditional_rule.functionally-hausdorff-cardinality-less-than-c-implies-totally-separated» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) (h2 := h2))
theorem factX6QIBLZLPAJ7 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert)) :=
  propLogic2ONNXVYZFURY _ _ fact5Q277UOEJX4D (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Appert))))
theorem factEMVJZR6AYXKP : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  propLogicNKU4AAMQSKQG _ _ factMSIRDZDQTX7L («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.Appert)))
theorem fact5CJUTAGZE7LO : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  propLogicPO62FX7M2V75 _ _ _ factX6QIBLZLPAJ7 factEMVJZR6AYXKP (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Appert))))
theorem factCKBGAF3IOGJE : ¬(ParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  propLogic5ZRIUPBRTMDM _ _ factVQXT77SLGWHF («conditional_rule.closed-extension-paracompact» (X := (TopologyByExample.Appert)))
theorem factZHX2QIBAJJJ6 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  have _h586 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem factY3HTJ67M5RXM : TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert)) :=
  propLogic4PMWLDHUWOJX _ _ factY73BQNC3R56T («conditional_rule.closed-extension-scattered» (X := (TopologyByExample.Appert)))
theorem fact32NBV4NJ4YUJ : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.Appert)) :=
  propLogic4PMWLDHUWOJX _ _ factQ4JIYQXSO2LS («conditional_rule.closed-extension-t0» (X := (TopologyByExample.Appert)))
theorem factDMI2TKVTWURH : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  have _h593 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.Appert)))
theorem factULVAL43GZAEU : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  have _h596 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.Appert)))
theorem fact3C5FLBYK5BC2 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  have _h599 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem factYQYODIBZ3C5M : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  propLogicBTI3WTX5LYSO _ _ factDMI2TKVTWURH (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Appert))))
theorem factB7QJBV6DLQXZ : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  propLogicBTI3WTX5LYSO _ _ factULVAL43GZAEU (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.Appert))))
theorem fact4E5QXXYUVHWV : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.Appert))) :=
  have _h606 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.Appert)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionXA5GKXVACOOT : Nonempty TopologyByExample.KhalimskyLine := by
  have h609 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h609
theorem factEENNNO3D6SWO : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  have _h610 : Nonempty TopologyByExample.KhalimskyLine := conditionXA5GKXVACOOT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-arc-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact3FJVSTYB3YLC : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem factK2LFJ36HGFM7 : Cardinal.mk TopologyByExample.KhalimskyLine < Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ fact3FJVSTYB3YLC (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KhalimskyLine)))
theorem fact37YADGTVGIY4 : Cardinal.mk (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine)) < Cardinal.continuum :=
  propLogicKYWSBY647C7G _ _ factK2LFJ36HGFM7 («conditional_rule.closed-extension-cardinality-less-than-c» (X := (TopologyByExample.KhalimskyLine)))
theorem factBRRYKELSMD5S : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem factUBCFL7WOURWH : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogicHSOW4744KAQM _ _ factBRRYKELSMD5S (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem factBEOHN7S5F7KV : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogicHSOW4744KAQM _ _ factUBCFL7WOURWH (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem factWHSUT4A2IU7J : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  propLogic65OWCPMFE6TS _ _ factBEOHN7S5F7KV («conditional_rule.closed-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact33S32GTMYFTQ : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  have _h625 : Nonempty TopologyByExample.KhalimskyLine := conditionXA5GKXVACOOT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact4LYDXUMU33H4 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  propLogicHSOW4744KAQM _ _ fact33S32GTMYFTQ (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))))
theorem factFEHESUY2ZOMA : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  propLogicHSOW4744KAQM _ _ fact4LYDXUMU33H4 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))))
theorem factKTWS2ADD5YVU : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem factMSFV23R5Z3B6 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogicBTI3WTX5LYSO _ _ factBRRYKELSMD5S (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem factGKR3PYYZVV62 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogicHSOW4744KAQM _ _ factMSFV23R5Z3B6 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem factOZH4IN2Z4TWK : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  propLogic65OWCPMFE6TS _ _ factGKR3PYYZVV62 («conditional_rule.closed-extension-hereditarily-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem factLG7SFBJ4TX6L : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  propLogicNDFIW4KYMVYV _ _ _ factKTWS2ADD5YVU factOZH4IN2Z4TWK (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))))
theorem factWMOUNA76DTIQ : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  have _h641 : Nonempty TopologyByExample.KhalimskyLine := conditionXA5GKXVACOOT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.KhalimskyLine)))
theorem fact3BKMPWGQTRJY : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  propLogicHSOW4744KAQM _ _ factWMOUNA76DTIQ (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))))
theorem fact7S2MSFX2WOQI : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact3UU5ZHAOCNKL : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine)) :=
  propLogicOVQ5B3QYRHE2 _ _ fact7S2MSFX2WOQI (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))))
theorem factS3R5AIUYG4WQ : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  propLogic5ZRIUPBRTMDM _ _ factUBCFL7WOURWH («conditional_rule.closed-extension-countably-metacompact» (X := (TopologyByExample.KhalimskyLine)))
theorem factOYRCL7TP3ECO : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  have _h652 : Nonempty TopologyByExample.KhalimskyLine := conditionXA5GKXVACOOT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact5CCI5XEVMEME : ¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  propLogicHSOW4744KAQM _ _ factOYRCL7TP3ECO (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))))
theorem factW2GCQWAUAAP6 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  have _h657 : Nonempty TopologyByExample.KhalimskyLine := conditionXA5GKXVACOOT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.KhalimskyLine)))
theorem factJH2J5YMP3NNN : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  propLogicYBXLQPAK6EFF _ _ _ fact37YADGTVGIY4 factW2GCQWAUAAP6 (fun _ h2 ↦ «conditional_rule.functionally-hausdorff-cardinality-less-than-c-implies-totally-separated» (X := (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) (h2 := h2))
theorem factKJOOR2BY73NI : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact3T35MZBLGDNW : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact577FKEMCP746 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogicBTI3WTX5LYSO _ _ fact3T35MZBLGDNW (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact6E6ZUJ46FB2K : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic35ABAMOZBBM3 _ _ _ factKJOOR2BY73NI fact577FKEMCP746 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem factCZP6D3ERVR5G : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  propLogicG455BV54XJ3S _ _ fact6E6ZUJ46FB2K («conditional_rule.closed-extension-dispersion-point» (X := (TopologyByExample.KhalimskyLine)))
theorem factKITJ4JCSVIFE : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  have _h667 : Nonempty TopologyByExample.KhalimskyLine := conditionXA5GKXVACOOT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem factZS5HDS537JLW : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem factAITJFDJHK52C : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine)) :=
  propLogicOVQ5B3QYRHE2 _ _ factZS5HDS537JLW (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))))
theorem factSRIUUZFB2I4G : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine)) :=
  propLogic2ONNXVYZFURY _ _ factKTWS2ADD5YVU (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))))
theorem factB6ZLACZQDFFZ : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  propLogic65OWCPMFE6TS _ _ factMSFV23R5Z3B6 («conditional_rule.closed-extension-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem factFLWBRVAJUFCZ : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  propLogicPO62FX7M2V75 _ _ _ factSRIUUZFB2I4G factB6ZLACZQDFFZ (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))))
theorem factQ5DV2HYTAPM5 : ¬(ParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  propLogic5ZRIUPBRTMDM _ _ factBEOHN7S5F7KV («conditional_rule.closed-extension-paracompact» (X := (TopologyByExample.KhalimskyLine)))
theorem factDWEE2X7ITXCD : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  have _h682 : Nonempty TopologyByExample.KhalimskyLine := conditionXA5GKXVACOOT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem factPLI74UMPQZXX : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem factTMTQMTDSXWXM : TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine)) :=
  propLogicKYWSBY647C7G _ _ factPLI74UMPQZXX («conditional_rule.closed-extension-scattered» (X := (TopologyByExample.KhalimskyLine)))
theorem factCPYSY2CZQETY : T0Space TopologyByExample.KhalimskyLine :=
  propLogic2ONNXVYZFURY _ _ factPLI74UMPQZXX (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact5J46ZY5NJTWO : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine)) :=
  propLogicKYWSBY647C7G _ _ factCPYSY2CZQETY («conditional_rule.closed-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem factD5TXBEAIVEK7 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  have _h691 : Nonempty TopologyByExample.KhalimskyLine := conditionXA5GKXVACOOT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
theorem factCVXUHXLFG6CM : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  have _h694 : Nonempty TopologyByExample.KhalimskyLine := conditionXA5GKXVACOOT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem factHP6RJTBFL25U : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  propLogicBTI3WTX5LYSO _ _ factD5TXBEAIVEK7 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))))
theorem factABGEXLRA76ZR : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))) :=
  propLogicBTI3WTX5LYSO _ _ fact33S32GTMYFTQ (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.KhalimskyLine))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h701 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h701
theorem factDF65QTZG3P22 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h702 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-arc-connected» (X := (ℝ)))
theorem factORBRTPO755C3 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem factC4IZG63TYEOU : ¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic65OWCPMFE6TS _ _ factORBRTPO755C3 («conditional_rule.closed-extension-compact» (X := (ℝ)))
theorem factKTFYUKEYZZXB : ¬(T2Space (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h709 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
theorem factCFQJPNXLFK6X : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogicHSOW4744KAQM _ _ factKTFYUKEYZZXB (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem factSJAZGPWHD4ZG : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogicHSOW4744KAQM _ _ factCFQJPNXLFK6X (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact2F7TOMDT3MEG : PreirreducibleSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-hyperconnected» (X := (ℝ)))
theorem factVHAUSWYPUWPE : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem factUDQTJVNBJUL3 : ParacompactSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factVHAUSWYPUWPE (fun _ ↦ «conditional_rule.cw-complex-implies-paracompact» (X := (ℝ)))
theorem factB53ZLEV7AX6S : ¬(PreirreducibleSpace ℝ) :=
  propLogic7P4VMALEVM6E _ _ _ factUDQTJVNBJUL3 factORBRTPO755C3 (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (ℝ)))
theorem factQJ34BG7VW776 : ¬(TopologyByExample.HereditarilyConnectedSpace ℝ) :=
  propLogicHSOW4744KAQM _ _ factB53ZLEV7AX6S (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (ℝ)))
theorem factA6FIPOUANMRU : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic65OWCPMFE6TS _ _ factQJ34BG7VW776 («conditional_rule.closed-extension-hereditarily-connected» (X := (ℝ)))
theorem fact2ZZ2NAP26JX3 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogicNDFIW4KYMVYV _ _ _ fact2F7TOMDT3MEG factA6FIPOUANMRU (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem factZCJUP2YGLJKG : ¬(RegularSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h727 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-regular» (X := (ℝ)))
theorem factZ2VJU2W5QOZU : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogicHSOW4744KAQM _ _ factZCJUP2YGLJKG (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem factES5SFN5DCHCU : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
theorem factKIDIWWXYUCN4 : PreconnectedSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factES5SFN5DCHCU (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem factAPS3T2DX26NJ : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem factDGXUNJMN4EFA : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic7P4VMALEVM6E _ _ _ factAPS3T2DX26NJ factORBRTPO755C3 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem factTIV5CEZL3I3A : ¬(CountablyCompactSpace ℝ) :=
  propLogicHSOW4744KAQM _ _ factDGXUNJMN4EFA (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem factH5ZGSTBRQAYC : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic5ZRIUPBRTMDM _ _ factTIV5CEZL3I3A («conditional_rule.closed-extension-countably-metacompact» (X := (ℝ)))
theorem factWVXDZPO2WXJU : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h742 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
theorem factNEV5IVLJX47J : ¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogicHSOW4744KAQM _ _ factWVXDZPO2WXJU (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem factYMWPSHH4HJCQ : ¬(T25Space (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factKTFYUKEYZZXB (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem factMUVH5UPW2CG4 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogicHSOW4744KAQM _ _ factYMWPSHH4HJCQ (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem factL2R2SRW6CPR6 : T2Space ℝ :=
  propLogic2ONNXVYZFURY _ _ factVHAUSWYPUWPE (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem factX7E4JT5B7UY7 : T1Space ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factL2R2SRW6CPR6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem factWJYU2C6Y6WDK : TopologyByExample.HasClosedPoint ℝ :=
  have _h755 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicOVQ5B3QYRHE2 _ _ factX7E4JT5B7UY7 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem factSPBZ26IJR2C7 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factWJYU2C6Y6WDK (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (ℝ)))
theorem factXLCZQ46X22I5 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h759 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (ℝ)))
theorem factQEQ2BXDFNE2P : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic2ONNXVYZFURY _ _ fact2F7TOMDT3MEG (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem factKKKKKA32WIGX : ¬(TopologyByExample.StronglyConnectedSpace ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factDGXUNJMN4EFA (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (ℝ)))
theorem factSM4LPRKDHOQW : ¬(TopologyByExample.UltraconnectedSpace ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factKKKKKA32WIGX (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (ℝ)))
theorem factBKRVPNX6IFEL : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic65OWCPMFE6TS _ _ factSM4LPRKDHOQW («conditional_rule.closed-extension-ultraconnected» (X := (ℝ)))
theorem factBAIWC7UD6FGW : ¬(NormalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogicPO62FX7M2V75 _ _ _ factQEQ2BXDFNE2P factBKRVPNX6IFEL (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact6VEE4UAIBXW7 : ¬(ParacompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic5ZRIUPBRTMDM _ _ factORBRTPO755C3 («conditional_rule.closed-extension-paracompact» (X := (ℝ)))
theorem factVIKSEOU27OUP : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h774 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (ℝ)))
theorem factTM3LCZSLVVYA : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem factPSYBIFCRYUXC : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem factYKIZMQEO6HX5 : ¬(Subsingleton ℝ) :=
  have _h779 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicBTI3WTX5LYSO _ _ factPSYBIFCRYUXC (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact42CRUXESDCYZ : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogicZZGHTQPGM6GV _ _ _ factTM3LCZSLVVYA factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem factRZZDKBGA2FVG : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic65OWCPMFE6TS _ _ fact42CRUXESDCYZ («conditional_rule.closed-extension-scattered» (X := (ℝ)))
theorem factN6XS3NTYFNIT : T0Space ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factX7E4JT5B7UY7 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem factWVACZWT7JJYD : T0Space (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogicKYWSBY647C7G _ _ factN6XS3NTYFNIT («conditional_rule.closed-extension-t0» (X := (ℝ)))
theorem factTT2QCP6P6K4W : ¬(T1Space (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h788 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
theorem factFNS4WXDT3XNF : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h791 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (ℝ)))
theorem factDBYJLEHFHZN5 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factTT2QCP6P6K4W (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem factD7SB6KXOQX53 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h796 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-totally-separated» (X := (ℝ)))
theorem factZBP7OMZVDFSV : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem factZ3GSQUSZZCRI : ¬(TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicHSOW4744KAQM _ _ factZBP7OMZVDFSV (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem factDVFQL6HYMVEY : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factJ2FL5GYVFVZF : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h804 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h803 : T2Space TopologyByExample.LongRay := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) factDVFQL6HYMVEY h804
    exact h803
theorem factU54EA26I3X4O : T1Space TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factJ2FL5GYVFVZF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem factVCFCGTSEP545 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogicKYWSBY647C7G _ _ factU54EA26I3X4O («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem fact6KEQ3QSRHBQB : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem factLH4P4WAFGTI6 : ¬(ContractibleSpace TopologyByExample.LongRay) := TopologyByExample.HomotopyMore.longRay
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionQIJZHSDOWJ73 : Nonempty TopologyByExample.LongRay := by
  have h810 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h810
theorem factCURLIEGD56D2 : ¬(Subsingleton TopologyByExample.LongRay) :=
  have _h811 : Nonempty TopologyByExample.LongRay := conditionQIJZHSDOWJ73
  propLogicBTI3WTX5LYSO _ _ factLH4P4WAFGTI6 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.LongRay)))
theorem factCPSYWFOI6W2F : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogicCEAWPNL42FWE _ _ _ fact6KEQ3QSRHBQB factCURLIEGD56D2 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongRay)))
theorem factZPCIATPID625 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic65OWCPMFE6TS _ _ factCPSYWFOI6W2F («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.LongRay)))
theorem factTOKXJV4EGCQX : ¬(TopologyByExample.BiconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicNXLAYIACK4BU _ _ _ factVCFCGTSEP545 factZPCIATPID625 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem factVW7XIE3LPWRE : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
theorem factAOC4K7QARYJW : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem factKICJK23ZT6GI : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factAOC4K7QARYJW («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem factU5FMA6S4SLWL : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicHSOW4744KAQM _ _ factKICJK23ZT6GI (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem factM3ZEPVUCUM5U : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicHSOW4744KAQM _ _ factU5FMA6S4SLWL (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factT3ADRE6ICM3C : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h826 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h825 : CompletelyNormalSpace TopologyByExample.LongRay := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) factDVFQL6HYMVEY h826
    exact h825
theorem factSNY7H6RGHRKR : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem factOD362PPKWRPU : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicZ5XGN2NQFVB3 _ _ _ _ factT3ADRE6ICM3C factJ2FL5GYVFVZF factSNY7H6RGHRKR («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact2FKC4JVL4MWL : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicXNMFIWURJSDA _ _ _ _ factJ2FL5GYVFVZF factSNY7H6RGHRKR («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem factJQVBATZEF2AA : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem factCZTIVE3B7QKK : PreconnectedSpace TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ fact6KEQ3QSRHBQB (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem factZHB2DQG2G6I7 : PreconnectedSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicCKJA4JJI635J _ _ _ factJQVBATZEF2AA factCZTIVE3B7QKK («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.LongRay)))
theorem fact44QTDM37LO4E : CountablyCompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2ONNXVYZFURY _ _ factVW7XIE3LPWRE (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.LongRay)))
theorem factQ2W2MVINHAWV : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2ONNXVYZFURY _ _ fact44QTDM37LO4E (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem factPSURLJC24XLV : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicOVQ5B3QYRHE2 _ _ factQ2W2MVINHAWV (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact64QFIWQKN7XA : ¬(DiscreteTopology (OnePoint TopologyByExample.LongRay)) :=
  propLogicAHLBXSEGHYIE _ _ factJQVBATZEF2AA («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.LongRay)))
theorem factKXOCPLFND4EQ : T0Space TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factU54EA26I3X4O (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem factSVXOU3P36B3C : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogicKYWSBY647C7G _ _ factKXOCPLFND4EQ («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem factOPRAW5LTLS7V : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicB6XQEAJICZUX _ _ _ fact2FKC4JVL4MWL factSVXOU3P36B3C (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint TopologyByExample.LongRay)))
theorem factFCDVZ4WMEMUL : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h850 : Nonempty TopologyByExample.LongRay := conditionQIJZHSDOWJ73
  propLogicOVQ5B3QYRHE2 _ _ factU54EA26I3X4O (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact53G3NJM2MLTD : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  propLogicQM2ZADIZB74N _ _ factFCDVZ4WMEMUL («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact3BBQYQCNK5UU : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LongRay) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.longRay_not_hasCountableDispersionSet
theorem factM5HUBFEVZ6PY : ¬(TopologyByExample.HasCountableDispersionSet (OnePoint TopologyByExample.LongRay)) :=
  propLogicFMFBO3QBI4TO _ _ fact3BBQYQCNK5UU («conditional_rule.one-point-compactification-has-countable-dispersion-set» (X := (TopologyByExample.LongRay)))
theorem factNGOJCKAVM2WU : ¬(TopologyByExample.HasDispersionPoint (OnePoint TopologyByExample.LongRay)) :=
  propLogicBTI3WTX5LYSO _ _ factM5HUBFEVZ6PY (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (OnePoint TopologyByExample.LongRay)))
theorem factF3WLFJANZYSB : ∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder := TopologyByExample.ClosedLongRay.linearlyOrderable
theorem factTIF52HH2IJH4 : T2Space (OnePoint TopologyByExample.LongRay) :=
  propLogicEKXBWKHCEO2D _ _ _ factJ2FL5GYVFVZF factSNY7H6RGHRKR («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.LongRay)))
theorem factJZKHTOGECH3T : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicDDLLHAHM7F4X _ _ _ _ factZHB2DQG2G6I7 factTIF52HH2IJH4 factZ3GSQUSZZCRI (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact5RFP64QRX7LV : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := by
  first
  | infer_instance
  |
    have h862 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h861 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogicIRMZMUXRMMDI (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) factF3WLFJANZYSB factZHB2DQG2G6I7 h862
    exact h861
theorem factFNCQCYFKTA2J : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicZZGHTQPGM6GV _ _ _ factZHB2DQG2G6I7 factZBP7OMZVDFSV (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem factRUIHHYM6YV5L : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicXNMFIWURJSDA _ _ _ _ factJ2FL5GYVFVZF factSNY7H6RGHRKR («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem factCTGSEJHDUJGF : ParacompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogic2ONNXVYZFURY _ _ factVW7XIE3LPWRE (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.LongRay)))
theorem factNBAGVNVIYR77 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicXNMFIWURJSDA _ _ _ _ factJ2FL5GYVFVZF factSNY7H6RGHRKR («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem factU2UDLFSHCFBM : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogicBTI3WTX5LYSO _ _ fact3BBQYQCNK5UU (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.LongRay)))
theorem factY2XQEA25GK6Y : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogicPO62FX7M2V75 _ _ _ factU54EA26I3X4O factU2UDLFSHCFBM (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem factVTWUFOXCIN5Y : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic65OWCPMFE6TS _ _ factY2XQEA25GK6Y («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.LongRay)))
theorem factZPVN6WWLLLBG : ¬(TopologyByExample.UltraconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicBTI3WTX5LYSO _ _ factZBP7OMZVDFSV (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem factCTJ4ZKVMQZLW : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicZZGHTQPGM6GV _ _ _ factRUIHHYM6YV5L factZPVN6WWLLLBG (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem factTHXRWYVXVDSX : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factU2UDLFSHCFBM («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem factFL6TKZF3OKJL : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogicBTI3WTX5LYSO _ _ factU2UDLFSHCFBM (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem factBLJNHASZAE7R : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factFL6TKZF3OKJL («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.LongRay)))
theorem factEXZ65QJWKVWM : T25Space (OnePoint TopologyByExample.LongRay) :=
  propLogic4NZA7YELCZNG _ _ _ factJ2FL5GYVFVZF factSNY7H6RGHRKR («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact3WLJF7OBW6XS : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogicHSOW4744KAQM _ _ factAOC4K7QARYJW (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem factICXPHLPBA4PF : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic35ABAMOZBBM3 _ _ _ factCZTIVE3B7QKK fact3WLJF7OBW6XS (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem factTJ7QUCND6UEA : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factICXPHLPBA4PF («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem factJCNSV7CKPHEH : Countable TopologyByExample.CofiniteNatChain := TopologyByExample.CofiniteNatChain.countable
theorem factOTA5REZ3IXJO : ¬(CompactSpace TopologyByExample.CofiniteNatChain) := TopologyByExample.CofiniteNatChain.not_compactSpace
theorem factBEOZETYNV5RM : ¬(Finite TopologyByExample.CofiniteNatChain) :=
  propLogicBTI3WTX5LYSO _ _ factOTA5REZ3IXJO (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CofiniteNatChain)))
theorem factGQXLDWZVONAT : ¬(Subsingleton TopologyByExample.CofiniteNatChain) :=
  propLogicBTI3WTX5LYSO _ _ factBEOZETYNV5RM (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CofiniteNatChain)))
theorem factRRNPWAN7Y7XO : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteNatChain) :=
  propLogicNXLAYIACK4BU _ _ _ factJCNSV7CKPHEH factGQXLDWZVONAT (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteNatChain)))
theorem factMSXODJK3YH3R : Cardinal.mk TopologyByExample.CofiniteNatChain < Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factJCNSV7CKPHEH (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.CofiniteNatChain)))
theorem factJETSJ7M5RLQU : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CofiniteNatChain) := TopologyByExample.MainClosures.cofiniteChain_not_semiregularSpace
theorem factDMC6TXLCKKW3 : ¬(RegularSpace TopologyByExample.CofiniteNatChain) :=
  propLogicHSOW4744KAQM _ _ factJETSJ7M5RLQU (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CofiniteNatChain)))
theorem factABVEC6V25GQM : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteNatChain) :=
  propLogicHSOW4744KAQM _ _ factDMC6TXLCKKW3 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CofiniteNatChain)))
theorem factAUHF2GGZBAG4 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteNatChain) :=
  propLogicHSOW4744KAQM _ _ factABVEC6V25GQM (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteNatChain)))
theorem factML3BJAPFEOXQ : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteNatChain := TopologyByExample.CofiniteNatChain.stronglyConnectedSpace
theorem factESY75WVV77K3 : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.CofiniteNatChain := TopologyByExample.MainClosures.cofiniteChain_locallyRelativelyCompactSpace
theorem factRYDHZK5HK3VU : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteNatChain) :=
  propLogicHXGCY2TARWSJ _ _ _ factESY75WVV77K3 factOTA5REZ3IXJO (fun _ _ ↦ «conditional_rule.locally-relatively-compact-ultraconnected-implies-compact» (X := (TopologyByExample.CofiniteNatChain)))
theorem factYXA6N5YIQETG : ¬(NormalSpace TopologyByExample.CofiniteNatChain) :=
  propLogicPO62FX7M2V75 _ _ _ factML3BJAPFEOXQ factRYDHZK5HK3VU (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CofiniteNatChain)))
theorem factFRKHRCZOUEKG : ¬(CompletelyNormalSpace TopologyByExample.CofiniteNatChain) :=
  propLogicHSOW4744KAQM _ _ factYXA6N5YIQETG (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteNatChain)))
theorem factZHBDDWW2JQAY : ¬(CompletelyRegularSpace TopologyByExample.CofiniteNatChain) :=
  propLogicHSOW4744KAQM _ _ factDMC6TXLCKKW3 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CofiniteNatChain)))
theorem factOTJ2BW4SQXWP : PreconnectedSpace TopologyByExample.CofiniteNatChain :=
  propLogicOVQ5B3QYRHE2 _ _ factML3BJAPFEOXQ (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteNatChain)))
theorem factNWL7ODLW3UMU : ParacompactSpace TopologyByExample.CofiniteNatChain := TopologyByExample.CofiniteNatChain.paracompactSpace
theorem factI4BIPKS2ZT6A : TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteNatChain :=
  propLogicOVQ5B3QYRHE2 _ _ factNWL7ODLW3UMU (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteNatChain)))
theorem factT62WYP53NYEG : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteNatChain :=
  propLogicOVQ5B3QYRHE2 _ _ factI4BIPKS2ZT6A (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteNatChain)))
theorem factE4JMHWTTAT4X : ¬(DiscreteTopology TopologyByExample.CofiniteNatChain) :=
  propLogicHSOW4744KAQM _ _ factABVEC6V25GQM (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CofiniteNatChain)))
theorem fact3KBHB6NF6ZI2 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteNatChain) :=
  propLogicNXLAYIACK4BU _ _ _ factML3BJAPFEOXQ factGQXLDWZVONAT (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteNatChain)))
theorem fact773WTSBWTPRZ : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteNatChain := TopologyByExample.CofiniteNatChain.totallyPathDisconnectedSpace
theorem factZWXB7EIVDS4I : T1Space TopologyByExample.CofiniteNatChain :=
  propLogicOVQ5B3QYRHE2 _ _ fact773WTSBWTPRZ (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.CofiniteNatChain)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionXAWJID2YUUTC : Nonempty TopologyByExample.CofiniteNatChain := by
  have h930 : Nonempty TopologyByExample.CofiniteNatChain := inferInstance
  exact h930
theorem factMJAJAPPEK46S : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteNatChain :=
  have _h931 : Nonempty TopologyByExample.CofiniteNatChain := conditionXAWJID2YUUTC
  propLogicOVQ5B3QYRHE2 _ _ factZWXB7EIVDS4I (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteNatChain)))
theorem fact3ZJ2C5T24L6J : ¬(IndiscreteTopology TopologyByExample.CofiniteNatChain) :=
  propLogicBTI3WTX5LYSO _ _ factOTA5REZ3IXJO (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CofiniteNatChain)))
theorem fact274KBYVWQM3I : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CofiniteNatChain) := TopologyByExample.MultipleLimits.chain ℕ
theorem factIGG3467A676V : ¬(TopologyByExample.KCSpace TopologyByExample.CofiniteNatChain) :=
  propLogicHSOW4744KAQM _ _ fact274KBYVWQM3I (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CofiniteNatChain)))
theorem factQOLFTSTW6I3M : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteNatChain) :=
  propLogicCEAWPNL42FWE _ _ _ factMSXODJK3YH3R factE4JMHWTTAT4X (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.CofiniteNatChain)) (h2 := h2))
theorem fact6I7APVJIGYBH : LocallyConnectedSpace TopologyByExample.CofiniteNatChain := TopologyByExample.CofiniteNatChain.locallyConnectedSpace
theorem factCGJYEKBO5M7X : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteNatChain) :=
  propLogicNDFIW4KYMVYV _ _ _ fact773WTSBWTPRZ factGQXLDWZVONAT (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteNatChain)))
theorem factNBAZ3JR64BSK : ¬(LocallyPathConnectedSpace TopologyByExample.CofiniteNatChain) :=
  propLogicZZGHTQPGM6GV _ _ _ factOTJ2BW4SQXWP factCGJYEKBO5M7X (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CofiniteNatChain)))
theorem factXDE4P5YWDKBZ : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteNatChain) :=
  propLogicBTI3WTX5LYSO _ _ factFRKHRCZOUEKG (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteNatChain)))
theorem factSEQCPHEAFI45 : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteNatChain) :=
  propLogic35ABAMOZBBM3 _ _ _ factOTJ2BW4SQXWP factGQXLDWZVONAT (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.CofiniteNatChain)))
theorem fact4OYY7UFTHIIS : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteNatChain) :=
  propLogicPO62FX7M2V75 _ _ _ factZWXB7EIVDS4I factSEQCPHEAFI45 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteNatChain)))
theorem factWBRIQGGPHFED : T0Space TopologyByExample.CofiniteNatChain :=
  propLogicOVQ5B3QYRHE2 _ _ factZWXB7EIVDS4I (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteNatChain)))
theorem factUNXGTXDI567P : ¬(T2Space TopologyByExample.CofiniteNatChain) :=
  propLogicBTI3WTX5LYSO _ _ factIGG3467A676V (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CofiniteNatChain)))
theorem factNGXJF4JQWASV : ¬(TotallySeparatedSpace TopologyByExample.CofiniteNatChain) :=
  propLogicBTI3WTX5LYSO _ _ factUNXGTXDI567P (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteNatChain)))
theorem factGSWCJLC7CH3D : ¬(T25Space TopologyByExample.CofiniteNatChain) :=
  propLogicBTI3WTX5LYSO _ _ factUNXGTXDI567P (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteNatChain)))
theorem factTESEUSEMXW3O : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteNatChain) :=
  propLogic35ABAMOZBBM3 _ _ _ factOTJ2BW4SQXWP fact3ZJ2C5T24L6J (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteNatChain)))
theorem factEBCNR3UBJ2XC : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h961 : Countable ℕ := inferInstance
  let : Countable ℕ := h961
  have h962 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h962
  (by
    let X := ℕ
    let h_countable := h961
    let h_infinite := h962
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact5U2SFSYDX25X : ¬(TopologyByExample.ArcConnectedSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ factEBCNR3UBJ2XC (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem factOD2GQSTPLONZ : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℕ)) :=
  have h965 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h965
  (by
    let X := ℕ
    let h_infinite := h965
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem factVBONXKV6KFI6 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem factBW5AC2VPIGY2 : TopologyByExample.StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ) := TopologyByExample.HomeoGroups.cofiniteNat_slh
theorem factJCEBDQ4ON5VU : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem factOBPICJIBJ64F : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (CofiniteTopology ℕ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factBW5AC2VPIGY2 factJCEBDQ4ON5VU (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (CofiniteTopology ℕ)))
theorem factQGW3O4ROZWGY : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h973 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h973
  (by
    let X := ℕ
    let h_infinite := h973
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem factJHGOM6EQRS6V : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic2ONNXVYZFURY _ _ factQGW3O4ROZWGY (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem factDT7TNJPVTNCR : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factEBCNR3UBJ2XC (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact6LQPA3P2ZROL : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogicPO62FX7M2V75 _ _ _ factJHGOM6EQRS6V factDT7TNJPVTNCR (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact4EUFTO2XBGWJ : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ fact6LQPA3P2ZROL (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem factRDLYFJWASDVR : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact747NCGAEZ36W : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ factRDLYFJWASDVR (fun _ ↦ «conditional_rule.regular-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem factCO4ZXCV44Z3K : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ fact747NCGAEZ36W (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℕ)))
theorem factX5L76W6PFZST : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h984 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h984
  (by
    let X := ℕ
    let h_infinite := h984
    exact (inferInstance))
theorem factS75TC3KILXIM : Countable (CofiniteTopology ℕ) :=
  have h986 : Countable ℕ := inferInstance
  let : Countable ℕ := h986
  (by
    let X := ℕ
    let h_countable := h986
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact3VXDTSFHJJO3 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact5VVCGV6NSCGN : TopologyByExample.MetacompactSpace (CofiniteTopology ℕ) :=
  propLogicB6XQEAJICZUX _ _ _ factS75TC3KILXIM fact3VXDTSFHJJO3 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (CofiniteTopology ℕ)))
theorem factTOAPFEAIKRAP : TopologyByExample.CountablyMetacompactSpace (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact5VVCGV6NSCGN (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (CofiniteTopology ℕ)))
theorem factX5TZ4XDJTGTY : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factJCEBDQ4ON5VU (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem factFJR63YRR3QDS : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h997 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h997
  (by
    let X := ℕ
    let h_infinite := h997
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem factWV43232UYIZD : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factFJR63YRR3QDS (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem factB4UBTO7GXB7L : ¬(TopologyByExample.FunctionallyHausdorffSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ factWV43232UYIZD (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionOZY6SENHPORN : Nonempty (CofiniteTopology ℕ) := by
  have h1002 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1002
  have h1001 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1002
    exact (inferInstance))
  exact h1001
theorem factG2CPJOJZ6M7Y : TopologyByExample.HasClosedPoint (CofiniteTopology ℕ) :=
  have _h1003 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  propLogicOVQ5B3QYRHE2 _ _ fact3VXDTSFHJJO3 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem factOPAZYXSZAKLH : ¬(TopologyByExample.HasDispersionPoint (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factOD2GQSTPLONZ (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (CofiniteTopology ℕ)))
theorem factHECXAZXRAQUE : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h1008 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1008
  (by
    let X := ℕ
    let h_infinite := h1008
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact543LCO752NJC : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogicZZGHTQPGM6GV _ _ _ factX5L76W6PFZST factEBCNR3UBJ2XC (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem factMUPJSOUXU2OT : ¬(TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ fact543LCO752NJC (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem factHINWTWZAKKGF : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem factDDHX47JOJ4UB : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ factFJR63YRR3QDS (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℕ)))
theorem factIQOUPIB7CMF3 : ParacompactSpace (CofiniteTopology ℕ) :=
  propLogic2ONNXVYZFURY _ _ factVBONXKV6KFI6 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (CofiniteTopology ℕ)))
theorem factDZMPYZ5K57OT : ¬(PerfectlyNormalSpace (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ fact4EUFTO2XBGWJ (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (CofiniteTopology ℕ)))
theorem factPB6WJRHL67RS : T0Space (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact3VXDTSFHJJO3 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem factPTMRBMHEAB2K : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ factRDLYFJWASDVR (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact6QO7W55DMPQX : ¬(TopologyByExample.ScatteredSpace (CofiniteTopology ℕ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factPB6WJRHL67RS factPTMRBMHEAB2K (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact4P6RP6FBJUFD : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h1027 : Countable ℕ := inferInstance
  let : Countable ℕ := h1027
  (by
    let X := ℕ
    let h_countable := h1027
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem factCT6MJBS3DEC7 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic35ABAMOZBBM3 _ _ _ factX5L76W6PFZST factX5TZ4XDJTGTY (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem factMZGGLJDGJZYE : TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℕ) :=
  propLogicVXPYTCAQVOBL _ _ _ factS75TC3KILXIM fact3VXDTSFHJJO3 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (CofiniteTopology ℕ)))
theorem factJXU4XCFLNL7F : ¬(TotallySeparatedSpace (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factFJR63YRR3QDS (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℕ)))
theorem factJSWYPT4YJMWV : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h1035 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  propLogic6MCVFZMEVICZ _ _ _ _ _ _ factVBONXKV6KFI6 fact4P6RP6FBJUFD fact3VXDTSFHJJO3 factHECXAZXRAQUE factJCEBDQ4ON5VU (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem factEVAIO7IGYT6F : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h1038 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h1038
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem factWE7Q6CE5H3HZ : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h1040 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1041 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1040
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1041
  have h1042 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1040
    let h_uncountable := h1041
    exact (inferInstance))
  let : Infinite ℝ := h1042
  (by
    let X := ℝ
    let h_continuum := h1040
    let h_uncountable := h1041
    let h_infinite := h1042
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem factLMWUQUC5OOCE : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem factJH2IRJFI3NPV : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h1047 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1048 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1047
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1048
  have h1049 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1047
    let h_uncountable := h1048
    exact (inferInstance))
  let : Infinite ℝ := h1049
  (by
    let X := ℝ
    let h_continuum := h1047
    let h_uncountable := h1048
    let h_infinite := h1049
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem factNSBOYCOQZ7G6 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ factJH2IRJFI3NPV (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem factAOLORAYOLUA7 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (CofiniteTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ factNSBOYCOQZ7G6 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem factEPK5UYFSTJBW : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem factT5DVO3OVF7M4 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem factZISRGFVQY3V6 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ factT5DVO3OVF7M4 (fun _ ↦ «conditional_rule.regular-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem factYITZZDPXL4ZN : ¬(TopologyByExample.PseudonormalSpace (CofiniteTopology ℝ)) :=
  propLogicNDFIW4KYMVYV _ _ _ factEPK5UYFSTJBW factZISRGFVQY3V6 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact7YUT6RI2SP4Z : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ factYITZZDPXL4ZN (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (CofiniteTopology ℝ)))
theorem fact4VBOGPLQ2GBE : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ fact7YUT6RI2SP4Z (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact3OS2WXHHWFO4 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ factZISRGFVQY3V6 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact4JNVJI4WKJSN : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h1064 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1065 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1064
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1065
  have h1066 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1064
    let h_uncountable := h1065
    exact (inferInstance))
  let : Infinite ℝ := h1066
  (by
    let X := ℝ
    let h_continuum := h1064
    let h_uncountable := h1065
    let h_infinite := h1066
    exact (inferInstance))
theorem factENHOYOXVU4QR : ContractibleSpace (CofiniteTopology ℝ) :=
  have h1068 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h1068
    exact (TopologyByExample.HomotopyMore.cofinite h_continuum))
theorem fact33URHYLCDIR5 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factLMWUQUC5OOCE (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem factDWTGY6UFR7FI : TopologyByExample.CountablyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact33URHYLCDIR5 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (CofiniteTopology ℝ)))
theorem factAMZCPN4OIGSO : TopologyByExample.CountablyMetacompactSpace (CofiniteTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factDWTGY6UFR7FI (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (CofiniteTopology ℝ)))
theorem factSXLSK2NWX34K : ¬(DiscreteTopology (CofiniteTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ factNSBOYCOQZ7G6 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem factEJIVU3FKXHPN : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h1078 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1079 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1078
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1079
  (by
    let X := ℝ
    let h_continuum := h1078
    let h_uncountable := h1079
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem factJEXXCDDYHFWU : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factJH2IRJFI3NPV (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem factLWZLYFWUU23Y : ¬(TopologyByExample.FunctionallyHausdorffSpace (CofiniteTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ factJEXXCDDYHFWU (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionWJIERTLJSCZK : Nonempty (CofiniteTopology ℝ) := by
  have h1086 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1087 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1086
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1087
  have h1088 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1086
    let h_uncountable := h1087
    exact (inferInstance))
  let : Infinite ℝ := h1088
  have h1085 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1086
    let h_uncountable := h1087
    let h_infinite := h1088
    exact (inferInstance))
  exact h1085
theorem factYW4XTYIUMTKP : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have _h1089 : Nonempty (CofiniteTopology ℝ) := conditionWJIERTLJSCZK
  propLogicOVQ5B3QYRHE2 _ _ factEPK5UYFSTJBW (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem factXNBTLMZ7HRZV : ¬(TopologyByExample.HasCountableDispersionSet (CofiniteTopology ℝ)) :=
  have h1092 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1093 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1092
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1093
  (by
    let X := ℝ
    let h_continuum := h1092
    let h_uncountable := h1093
    exact (TopologyByExample.FamilyMainClosures.cofinite_not_hasCountableDispersionSet))
theorem factWPBYSKGWG3C4 : ¬(TopologyByExample.HasDispersionPoint (CofiniteTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factWE7Q6CE5H3HZ (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem factPGJLFWGBY7WQ : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h1097 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1098 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1097
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1098
  have h1099 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1097
    let h_uncountable := h1098
    exact (inferInstance))
  let : Infinite ℝ := h1099
  (by
    let X := ℝ
    let h_continuum := h1097
    let h_uncountable := h1098
    let h_infinite := h1099
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem factCC7VRDZIN7QK : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h1101 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1102 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1101
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1102
  have h1103 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1101
    let h_uncountable := h1102
    exact (inferInstance))
  let : Infinite ℝ := h1103
  (by
    let X := ℝ
    let h_continuum := h1101
    let h_uncountable := h1102
    let h_infinite := h1103
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem factIVKN4MXRPHF5 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h1105 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h1105
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem factOHTKOW7ZFHD5 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem factPSW2FJ5RVKFD : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factIVKN4MXRPHF5 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem factGKDJR5BW3OCK : ParacompactSpace (CofiniteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factLMWUQUC5OOCE (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact6CLCTOKJDNWF : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factEVAIO7IGYT6F (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℝ)))
theorem factN5F4LYHLHLQG : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic35ABAMOZBBM3 _ _ _ fact33URHYLCDIR5 factEJIVU3FKXHPN (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact77OPTW2FJRGV : ¬(TopologyByExample.ScatteredSpace (CofiniteTopology ℝ)) :=
  propLogic6WHBTTNKKPNE _ _ _ factPGJLFWGBY7WQ factENHOYOXVU4QR (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-contractible» (X := (CofiniteTopology ℝ)) (h2 := h2))
theorem factJC4EJNQKB7Z2 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factCC7VRDZIN7QK (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℝ)))
theorem fact6PBSP6OUJGCS : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factWE7Q6CE5H3HZ (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact4P3HD6SKOWSZ : T0Space (CofiniteTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factEPK5UYFSTJBW (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact74JD5LCKLCRT : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factXNBTLMZ7HRZV (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (CofiniteTopology ℝ)))
theorem factWDRVHSGVRQEZ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogicCEAWPNL42FWE _ _ _ fact6CLCTOKJDNWF fact6PBSP6OUJGCS (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact6P62VZF677QW : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factJH2IRJFI3NPV (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem factP2P6YZEYTMIX : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogicCEAWPNL42FWE _ _ _ fact4P3HD6SKOWSZ fact6P62VZF677QW (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem factQO4Q3ZAONHJV : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.arcConnectedSpace
theorem factIUNW7NSE2FTX : PreirreducibleSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.preirreducibleSpace
theorem fact5WZ2R2OPVJSZ : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic2ONNXVYZFURY _ _ factIUNW7NSE2FTX (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factNPU4WLH4KMOV : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogicOVQ5B3QYRHE2 _ _ fact5WZ2R2OPVJSZ (fun _ ↦ «conditional_rule.strongly-connected-implies-basically-disconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factW6Z7FHCEIQRF : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteWithDiscreteTail) := TopologyByExample.CofiniteWithDiscreteTail.not_countablyMetacompactSpace
theorem factR77PHK66HMXT : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factW6Z7FHCEIQRF (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact3SXVAMM3XZJ5 : ¬(CountablyCompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicHSOW4744KAQM _ _ factR77PHK66HMXT (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factZ35L5IUFLAWB : ¬(CompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicHSOW4744KAQM _ _ fact3SXVAMM3XZJ5 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factX4VH36L4RLP7 : ¬(FirstCountableTopology TopologyByExample.CofiniteWithDiscreteTail) := TopologyByExample.MediumCluster6MainClosures.cofiniteTail_not_firstCountableTopology
theorem factDLPBUJVUAUA2 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factX4VH36L4RLP7 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact4R7UAGYZ6CQY : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicHSOW4744KAQM _ _ factDLPBUJVUAUA2 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact76DQLSKYCGT4 : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogicOVQ5B3QYRHE2 _ _ fact5WZ2R2OPVJSZ (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factF6QLAVG4S53D : T1Space TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.t1Space
theorem factS5U2RHZWC6PF : ¬(∀ s : Set TopologyByExample.CofiniteWithDiscreteTail, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic7P4VMALEVM6E _ _ _ factF6QLAVG4S53D fact3SXVAMM3XZJ5 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)) (h2 := h2))
theorem factKKNZGD7L7T4J : ¬(NormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact76DQLSKYCGT4 factS5U2RHZWC6PF (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factGVSCIQOJYV66 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicHSOW4744KAQM _ _ factKKNZGD7L7T4J (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factD5KDHKX6US7M : LocallyConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic2ONNXVYZFURY _ _ factIUNW7NSE2FTX (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factEISLEUABTKYY : TopologicalSpace.SeparableSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.MediumCluster6MainClosures.cofiniteTail_separableSpace
theorem factG44RGOTGRU4Y : ¬(SecondCountableTopology TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factX4VH36L4RLP7 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factSEVQSJ62XHTL : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic5KWLIOTEXS7A _ _ _ _ factD5KDHKX6US7M factEISLEUABTKYY factG44RGOTGRU4Y (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factV4QDUMUGV4DW : ¬(CompletelyRegularSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicZZGHTQPGM6GV _ _ _ factNPU4WLH4KMOV factSEVQSJ62XHTL (fun _ _ ↦ «conditional_rule.basically-disconnected-completely-regular-implies-zero-dimensional» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact3B4TGW6Y7UG5 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic2ONNXVYZFURY _ _ factQO4Q3ZAONHJV (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factR3X47KFT5MXC : PreconnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogicOVQ5B3QYRHE2 _ _ fact3B4TGW6Y7UG5 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factZXHKHTCL4HPN : ¬(DiscreteTopology TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicHSOW4744KAQM _ _ factDLPBUJVUAUA2 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factDWAQUUA7GOOE : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CofiniteWithDiscreteTail) := TopologyByExample.MediumCluster6MainClosures.cofiniteTail_not_hasCountableDispersionSet
theorem fact5JPV7GRLDXTU : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factDWAQUUA7GOOE (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionDENUWEOW4WCF : Nonempty TopologyByExample.CofiniteWithDiscreteTail := by
  have h1171 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := inferInstance
  exact h1171
theorem factJMKM6WUPJPFM : ¬(Subsingleton TopologyByExample.CofiniteWithDiscreteTail) :=
  have _h1172 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := conditionDENUWEOW4WCF
  propLogicBTI3WTX5LYSO _ _ fact5JPV7GRLDXTU (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factETXXNQZPXJNE : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicNXLAYIACK4BU _ _ _ fact5WZ2R2OPVJSZ factJMKM6WUPJPFM (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factDDGNIR3UPILR : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteWithDiscreteTail :=
  have _h1176 : Nonempty TopologyByExample.CofiniteWithDiscreteTail := conditionDENUWEOW4WCF
  propLogicOVQ5B3QYRHE2 _ _ factF6QLAVG4S53D (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factSL6COIOKZHJK : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CofiniteWithDiscreteTail) := TopologyByExample.MultipleLimits.tail
theorem factLYYMWYLBH76R : ¬(TopologyByExample.KCSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicHSOW4744KAQM _ _ factSL6COIOKZHJK (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factOTWY2XNVPO34 : SigmaCompactSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.MediumCluster6MainClosures.cofiniteTail_sigmaCompactSpace
theorem factR6HKVQRVJIYE : LindelofSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogicOVQ5B3QYRHE2 _ _ factOTWY2XNVPO34 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factDT7JAHZZVQ57 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteWithDiscreteTail := TopologyByExample.CofiniteWithDiscreteTail.locallyArcConnectedSpace
theorem factOASLGZ5MHC53 : LocallyPathConnectedSpace TopologyByExample.CofiniteWithDiscreteTail :=
  propLogic2ONNXVYZFURY _ _ factDT7JAHZZVQ57 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factPYUNWUGVALDC : ¬(ParacompactSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factR77PHK66HMXT (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factAP2LS3NGNYLH : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factR77PHK66HMXT (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact3TWZMBI2ZS6J : ¬(RegularSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicCEAWPNL42FWE _ _ _ factR6HKVQRVJIYE factPYUNWUGVALDC (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factRLMDKYEGIUWT : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factDWAQUUA7GOOE (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factSOVXYLRFP5HM : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicPO62FX7M2V75 _ _ _ factF6QLAVG4S53D factRLMDKYEGIUWT (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factVPXWHP4JBRCJ : T0Space TopologyByExample.CofiniteWithDiscreteTail :=
  propLogicOVQ5B3QYRHE2 _ _ factF6QLAVG4S53D (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factMVXY56LAOBMY : ¬(T2Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factLYYMWYLBH76R (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem fact33UYOBBXSJ4V : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factOASLGZ5MHC53 factZXHKHTCL4HPN (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factO5TGXURONCYL : ¬(TotallySeparatedSpace TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factRLMDKYEGIUWT (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factN6YDR6YABFJY : ¬(T25Space TopologyByExample.CofiniteWithDiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factMVXY56LAOBMY (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factKEF2QZ6V3CES : TopologyByExample.ArcConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.arcConnectedSpace
theorem factVGW2BT3SVZPI : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.locallyArcConnectedSpace
theorem factBYQNVQCHXNCG : ¬(PerfectlyNormalSpace TopologyByExample.CompactUncountableStar) := TopologyByExample.CompactUncountableStar.not_perfectlyNormalSpace
theorem factKWRMVFIHS4TL : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactUncountableStar) :=
  propLogicHSOW4744KAQM _ _ factBYQNVQCHXNCG (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)))
theorem factAUUHMFBHX2RI : ¬(DiscreteTopology TopologyByExample.CompactUncountableStar) :=
  propLogicHSOW4744KAQM _ _ factKWRMVFIHS4TL (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CompactUncountableStar)))
theorem factGW6GMHWWD7JA : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompactUncountableStar) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factVGW2BT3SVZPI factAUUHMFBHX2RI (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.CompactUncountableStar)))
theorem factEWQRZQBN7PUB : CompactSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.compactSpace
theorem factJTOD32N2ZTII : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactUncountableStar) :=
  propLogicHSOW4744KAQM _ _ factKWRMVFIHS4TL (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompactUncountableStar)))
theorem factRTBRELEV4TKA : CompletelyNormalSpace TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.completelyNormalSpace
theorem factJ7GO4QUMDJW6 : T2Space TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.t2Space
theorem factJTORYTYUI23X : TopologyByExample.RealcompactSpace TopologyByExample.CompactUncountableStar :=
  propLogicB6XQEAJICZUX _ _ _ factEWQRZQBN7PUB factJ7GO4QUMDJW6 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.CompactUncountableStar)))
theorem factLHDCEHZLYXEE : CompletelyRegularSpace TopologyByExample.CompactUncountableStar :=
  propLogicOVQ5B3QYRHE2 _ _ factJTORYTYUI23X (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.CompactUncountableStar)))
theorem factELKJGZSSA2HW : TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic2ONNXVYZFURY _ _ factKEF2QZ6V3CES (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CompactUncountableStar)))
theorem factQFPAA4GTPKVC : PreconnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogicOVQ5B3QYRHE2 _ _ factELKJGZSSA2HW (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactUncountableStar)))
theorem factKMEVDBHDENQU : CountablyCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic2ONNXVYZFURY _ _ factEWQRZQBN7PUB (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CompactUncountableStar)))
theorem factRA73V3QG6Z7M : TopologyByExample.CountablyParacompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic2ONNXVYZFURY _ _ factKMEVDBHDENQU (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact3CRI5VHAKRGE : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CompactUncountableStar :=
  propLogicOVQ5B3QYRHE2 _ _ factRA73V3QG6Z7M (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CompactUncountableStar)))
theorem factOWH5NEQNTGSW : T1Space TopologyByExample.CompactUncountableStar :=
  propLogicOVQ5B3QYRHE2 _ _ factJ7GO4QUMDJW6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactUncountableStar)))
theorem factSFMUETIICNX2 : T0Space TopologyByExample.CompactUncountableStar :=
  propLogicOVQ5B3QYRHE2 _ _ factOWH5NEQNTGSW (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompactUncountableStar)))
theorem factWZG4STRXNM32 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CompactUncountableStar :=
  propLogicB6XQEAJICZUX _ _ _ factLHDCEHZLYXEE factSFMUETIICNX2 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CompactUncountableStar)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionSXLEK2SZJZBE : Nonempty TopologyByExample.CompactUncountableStar := by
  have h1233 : Nonempty TopologyByExample.CompactUncountableStar := TopologyByExample.CompactUncountableStar.nonempty
  exact h1233
theorem factQMVBRGX3G7DZ : TopologyByExample.HasClosedPoint TopologyByExample.CompactUncountableStar :=
  have _h1234 : Nonempty TopologyByExample.CompactUncountableStar := conditionSXLEK2SZJZBE
  propLogicOVQ5B3QYRHE2 _ _ factOWH5NEQNTGSW (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CompactUncountableStar)))
theorem factZ6XMMDYQARVO : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactUncountableStar) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.compactUncountableStar_not_hasCountableDispersionSet
theorem factIAUJFH7GTSD4 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompactUncountableStar) :=
  propLogicBTI3WTX5LYSO _ _ factZ6XMMDYQARVO (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact4O7QIJT23GUD : ¬(IndiscreteTopology TopologyByExample.CompactUncountableStar) :=
  propLogicHSOW4744KAQM _ _ factBYQNVQCHXNCG (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact3GR2DUYXE3EX : LocallyPathConnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogic2ONNXVYZFURY _ _ factVGW2BT3SVZPI (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompactUncountableStar)))
theorem factJFZCZMPDBQZA : LocallyConnectedSpace TopologyByExample.CompactUncountableStar :=
  propLogicOVQ5B3QYRHE2 _ _ fact3GR2DUYXE3EX (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact3NEE4XPFMEOY : NormalSpace TopologyByExample.CompactUncountableStar :=
  propLogic2ONNXVYZFURY _ _ factRTBRELEV4TKA (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CompactUncountableStar)))
theorem factGO6HEZ6ULHUS : ParacompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic2ONNXVYZFURY _ _ factEWQRZQBN7PUB (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.CompactUncountableStar)))
theorem factWXJEDBFIFXOR : WeaklyLocallyCompactSpace TopologyByExample.CompactUncountableStar :=
  propLogic2ONNXVYZFURY _ _ factEWQRZQBN7PUB (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompactUncountableStar)))
theorem factIBYA2PWUVJB5 : RegularSpace TopologyByExample.CompactUncountableStar :=
  propLogicNA4FZDH3CX7X _ _ _ factJ7GO4QUMDJW6 factWXJEDBFIFXOR (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.CompactUncountableStar)))
theorem factZXFTHPD74X5B : ¬(TotallyDisconnectedSpace TopologyByExample.CompactUncountableStar) :=
  propLogicBTI3WTX5LYSO _ _ factZ6XMMDYQARVO (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.CompactUncountableStar)))
theorem factJX34WYCF53ZC : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactUncountableStar) :=
  propLogicPO62FX7M2V75 _ _ _ factOWH5NEQNTGSW factZXFTHPD74X5B (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact2TVEUXHX7DVV : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CompactUncountableStar) :=
  propLogicCEAWPNL42FWE _ _ _ factLHDCEHZLYXEE fact4O7QIJT23GUD (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.CompactUncountableStar)))
theorem factY3LRRMQPZ5EJ : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactUncountableStar) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact3GR2DUYXE3EX factAUUHMFBHX2RI (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CompactUncountableStar)))
theorem factGBGUTNRFRY4Y : ¬(TotallySeparatedSpace TopologyByExample.CompactUncountableStar) :=
  propLogicBTI3WTX5LYSO _ _ factZXFTHPD74X5B (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactUncountableStar)))
theorem factYXKSBK4K55U2 : T25Space TopologyByExample.CompactUncountableStar :=
  propLogicIRMZMUXRMMDI _ _ _ factSFMUETIICNX2 factIBYA2PWUVJB5 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CompactUncountableStar)))
theorem factUAL6KRQK2ZJW : ¬(ZeroDimensionalSpace TopologyByExample.CompactUncountableStar) :=
  propLogicCEAWPNL42FWE _ _ _ factSFMUETIICNX2 factGBGUTNRFRY4Y (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CompactUncountableStar)))
theorem factLRSZ74KRNLN5 : TotallySeparatedSpace TopologyByExample.CompleteErdos := inferInstance
theorem factDTQI6CRHZTXY : TotallyDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogicOVQ5B3QYRHE2 _ _ factLRSZ74KRNLN5 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem factIW2V5CS7FLJT : ¬(ZeroDimensionalSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_zeroDimensionalSpace
theorem factYVU7MH73ZR4V : ¬(DiscreteTopology TopologyByExample.CompleteErdos) :=
  propLogicHSOW4744KAQM _ _ factIW2V5CS7FLJT (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
theorem factXZW7INN2VF6H : ¬(PreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factDTQI6CRHZTXY factYVU7MH73ZR4V (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem factJJJ2R5YD4JXV : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogicHSOW4744KAQM _ _ factXZW7INN2VF6H (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CompleteErdos)))
theorem factI5CFL6PW7EGS : ¬(SigmaCompactSpace TopologyByExample.CompleteErdos) := TopologyByExample.CompleteErdos.not_sigmaCompactSpace
theorem factZ34QH5KXSQCR : ¬(CompactSpace TopologyByExample.CompleteErdos) :=
  propLogicHSOW4744KAQM _ _ factI5CFL6PW7EGS (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompleteErdos)))
theorem factYF7BEMTEIO6M : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompleteErdos := inferInstance
theorem factXEY2VGCOCJNM : TopologicalSpace.MetrizableSpace TopologyByExample.CompleteErdos :=
  propLogic2ONNXVYZFURY _ _ factYF7BEMTEIO6M (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompleteErdos)))
theorem factR25TGMQ5ZCHQ : PerfectlyNormalSpace TopologyByExample.CompleteErdos :=
  propLogic2ONNXVYZFURY _ _ factXEY2VGCOCJNM (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompleteErdos)))
theorem factBDNR6UWW2QYI : CompletelyNormalSpace TopologyByExample.CompleteErdos :=
  propLogicOVQ5B3QYRHE2 _ _ factR25TGMQ5ZCHQ (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompleteErdos)))
theorem factZFNOOEZWFIUI : TopologyByExample.DieudonneCompleteSpace TopologyByExample.CompleteErdos :=
  propLogic2ONNXVYZFURY _ _ factYF7BEMTEIO6M (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.CompleteErdos)))
theorem fact3F3P43W6O6YK : CompletelyRegularSpace TopologyByExample.CompleteErdos :=
  propLogicOVQ5B3QYRHE2 _ _ factZFNOOEZWFIUI (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.CompleteErdos)))
theorem factVIV5YEMBLNLF : TopologyByExample.CountablyParacompactSpace TopologyByExample.CompleteErdos :=
  propLogicOVQ5B3QYRHE2 _ _ factR25TGMQ5ZCHQ (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem factJK6MYYTNUNFI : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CompleteErdos :=
  propLogicOVQ5B3QYRHE2 _ _ factVIV5YEMBLNLF (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CompleteErdos)))
theorem factW4O34QEUNOIL : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CompleteErdos :=
  propLogicOVQ5B3QYRHE2 _ _ factLRSZ74KRNLN5 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.CompleteErdos)))
theorem fact4PRDQI66EFMJ : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CompleteErdos) :=
  propLogicBTI3WTX5LYSO _ _ factJJJ2R5YD4JXV (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CompleteErdos)))
theorem factOR6A2HT42NHG : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompleteErdos) := TopologyByExample.PolishSpaces.completeErdos_not_hasIsolatedPoint
theorem factZ4FIF4Q5DCI3 : ¬(LocallyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogic4UB2S7LKD7V7 _ _ _ factDTQI6CRHZTXY factYVU7MH73ZR4V (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CompleteErdos)))
theorem factXOYCOK73TKFZ : ¬(LocallyPathConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogicBTI3WTX5LYSO _ _ factZ4FIF4Q5DCI3 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CompleteErdos)))
theorem factMPLYWIMRUCHP : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogicHSOW4744KAQM _ _ factXOYCOK73TKFZ (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CompleteErdos)))
theorem factD2UWJNEUFTLS : ParacompactSpace TopologyByExample.CompleteErdos :=
  propLogic2ONNXVYZFURY _ _ factXEY2VGCOCJNM (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.CompleteErdos)))
theorem fact4IBEL3FCQMRG : T2Space TopologyByExample.CompleteErdos :=
  propLogicOVQ5B3QYRHE2 _ _ factLRSZ74KRNLN5 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CompleteErdos)))
theorem factABH2OPS4FEN3 : NormalSpace TopologyByExample.CompleteErdos :=
  propLogicNA4FZDH3CX7X _ _ _ factD2UWJNEUFTLS fact4IBEL3FCQMRG (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CompleteErdos)))
theorem fact2IPXG67YP2DG : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompleteErdos) :=
  propLogicBTI3WTX5LYSO _ _ factXZW7INN2VF6H (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompleteErdos)))
theorem factHNBRQCHBTQJX : RegularSpace TopologyByExample.CompleteErdos :=
  propLogic2ONNXVYZFURY _ _ factXEY2VGCOCJNM (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompleteErdos)))
theorem fact2VLLYFB4N466 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompleteErdos) :=
  propLogicYBXLQPAK6EFF _ _ _ factXEY2VGCOCJNM factIW2V5CS7FLJT (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.CompleteErdos)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionIH4VXX5LKQPN : Nonempty TopologyByExample.CompleteErdos := by
  have h1314 : Nonempty TopologyByExample.CompleteErdos := inferInstance
  exact h1314
theorem fact4WEJ5PYFDBG6 : ¬(Subsingleton TopologyByExample.CompleteErdos) :=
  have _h1315 : Nonempty TopologyByExample.CompleteErdos := conditionIH4VXX5LKQPN
  propLogicBTI3WTX5LYSO _ _ factOR6A2HT42NHG (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompleteErdos)))
theorem factBNS4EHVBW4SZ : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CompleteErdos) :=
  propLogicYBXLQPAK6EFF _ _ _ factW4O34QEUNOIL fact4WEJ5PYFDBG6 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CompleteErdos)))
theorem factY54MXYEA6DH4 : T1Space TopologyByExample.CompleteErdos :=
  propLogicOVQ5B3QYRHE2 _ _ fact4IBEL3FCQMRG (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompleteErdos)))
theorem fact5XQ5YORWXFJD : T0Space TopologyByExample.CompleteErdos :=
  propLogicOVQ5B3QYRHE2 _ _ factY54MXYEA6DH4 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CompleteErdos)))
theorem factSNRIEUCJEJWH : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompleteErdos :=
  propLogic2ONNXVYZFURY _ _ factDTQI6CRHZTXY (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompleteErdos)))
theorem factBDHHEULNV7T5 : T25Space TopologyByExample.CompleteErdos :=
  propLogic2ONNXVYZFURY _ _ factLRSZ74KRNLN5 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.CompleteErdos)))
theorem factJGBWZRKHOPI6 : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.arcConnectedSpace_real_prod_indiscrete
theorem factKDCAJIOWDATZ : TopologyByExample.ArcConnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogicOVQ5B3QYRHE2 _ _ factJGBWZRKHOPI6 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem factUYZNWAUJWACQ : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem factB4JGZY4LXYNG : CompletelyRegularSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factUYZNWAUJWACQ (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem factD4LMTRH63KUP : RegularSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factB4JGZY4LXYNG (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem factPG3ZXG4WNWDW : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem factTLY4ZTSNHBWJ : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem factL32QQS7C3PMJ : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factTLY4ZTSNHBWJ (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem factJANRXGG2O446 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factL32QQS7C3PMJ (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem factYWKRSLDKYASY : RegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogicIRMZMUXRMMDI _ _ _ factD4LMTRH63KUP factJANRXGG2O446 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact2MFCHU5JXORS : RegularSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogicKYWSBY647C7G _ _ factYWKRSLDKYASY («conditional_rule.countable-power-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact3HSLZOPX4KLE : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem factLYEEXVTCGFNW : SecondCountableTopology ℝ :=
  propLogic2ONNXVYZFURY _ _ fact3HSLZOPX4KLE (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem factCISL6P62IORS : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic2ONNXVYZFURY _ _ factLYEEXVTCGFNW (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem factUWBGGNRMGTLZ : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem factDBKQR5J3PYRJ : TopologyByExample.SigmaLocallyFiniteBase (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factUWBGGNRMGTLZ (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (WithTopology Bool ⊤)))
theorem fact37TVE3FNKASF : TopologyByExample.SigmaLocallyFiniteBase (ℝ × WithTopology Bool ⊤) :=
  propLogicIRMZMUXRMMDI _ _ _ factCISL6P62IORS factDBKQR5J3PYRJ (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factP5XKI2NEDUPX : TopologyByExample.SigmaLocallyFiniteBase (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogicKYWSBY647C7G _ _ fact37TVE3FNKASF («conditional_rule.countable-power-sigma-locally-finite-base» (X := (ℝ × WithTopology Bool ⊤)))
theorem factFT2CAPJ4A5BQ : NormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogicNA4FZDH3CX7X _ _ _ fact2MFCHU5JXORS factP5XKI2NEDUPX (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem factZTCXZSNJKAJA : PerfectlyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogicKNLGKLLYKSOO _ _ _ _ fact2MFCHU5JXORS factFT2CAPJ4A5BQ factP5XKI2NEDUPX (fun _ _ _ ↦ «conditional_rule.regular-normal-sigma-locally-finite-base-implies-perfectly-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem factMDRABZPCAJ5X : CompletelyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogicOVQ5B3QYRHE2 _ _ factZTCXZSNJKAJA (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem factGWYDRVQFV4XW : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1364 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1364
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1364
    exact (not_subsingleton X))
theorem factKCJH4DMAGQGF : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic35ABAMOZBBM3 _ _ _ factPG3ZXG4WNWDW factGWYDRVQFV4XW (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionF637V35DXUHK : Nonempty (WithTopology Bool ⊤) := by
  have h1368 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1368
  have h1367 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1368
    exact (inferInstance))
  exact h1367
theorem fact7XHI76OIPEEC : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1366 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1369 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factKCJH4DMAGQGF («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factRNVQQJ62ATCC : ¬(T0Space (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic65OWCPMFE6TS _ _ fact7XHI76OIPEEC («conditional_rule.countable-power-t0» (X := (ℝ × WithTopology Bool ⊤)))
theorem factBJR7HKO5YGIG : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem factDKTPOFOVOVIS : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogicPO62FX7M2V75 _ _ _ factPG3ZXG4WNWDW factGWYDRVQFV4XW (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem factASQC6AUVKPC3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factBJR7HKO5YGIG factDKTPOFOVOVIS (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem factI7TWJLA4QK73 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1380 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1381 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factASQC6AUVKPC3 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factTRI3TK7NLGCO : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic65OWCPMFE6TS _ _ factI7TWJLA4QK73 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact4SVS72G5DZGC : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.hasDispersionPoint
theorem fact6WLDGP244MZB : ParacompactSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.paracompactSpace
theorem factN2DYSQFDJCZJ : ¬(CompactSpace TopologyByExample.DispersionCantorChain) := TopologyByExample.DispersionCantorChain.not_compactSpace
theorem factBB7UEJ5F6MRO : ¬(PreirreducibleSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7P4VMALEVM6E _ _ _ fact6WLDGP244MZB factN2DYSQFDJCZJ (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem factRGUG54TZKE4Z : TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.DispersionCantorChain := TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.locallyRelativelyCompactSpace
theorem factCMQV36MPERXR : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogicHXGCY2TARWSJ _ _ _ factRGUG54TZKE4Z factN2DYSQFDJCZJ (fun _ _ ↦ «conditional_rule.locally-relatively-compact-ultraconnected-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem factTWL7SW7JT4OU : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic5NEPUCZMB6JA _ _ _ _ fact4SVS72G5DZGC factBB7UEJ5F6MRO factCMQV36MPERXR (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)) (h3 := h3))
theorem fact766BWR4YCFOB : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogicHSOW4744KAQM _ _ factTWL7SW7JT4OU (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.DispersionCantorChain)))
theorem factGP43WNBJ25C6 : TopologyByExample.BiconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogicOVQ5B3QYRHE2 _ _ fact4SVS72G5DZGC (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem factLHN3267D26EH : ¬(FirstCountableTopology TopologyByExample.DispersionCantorChain) := TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.not_firstCountableTopology
theorem factJM5BTI7H5PGC : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogicBTI3WTX5LYSO _ _ factLHN3267D26EH (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.DispersionCantorChain)))
theorem factP2XIYNAQ3LR5 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DispersionCantorChain) :=
  propLogicHSOW4744KAQM _ _ factJM5BTI7H5PGC (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DispersionCantorChain)))
theorem factLCWYZPHUS73E : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.stronglyConnectedSpace
theorem fact54JFZT2LQIE5 : ¬(NormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogicPO62FX7M2V75 _ _ _ factLCWYZPHUS73E factCMQV36MPERXR (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem factMDUNXL7RJNH2 : ¬(CompletelyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogicHSOW4744KAQM _ _ fact54JFZT2LQIE5 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact7OBNBRFSMXYR : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DispersionCantorChain) := TopologyByExample.Theorems.T1BiconnectedBingMainClosures.DispersionCantorChain.not_semiregularSpace
theorem factXRQH7JTNCJ5P : ¬(RegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogicHSOW4744KAQM _ _ fact7OBNBRFSMXYR (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact5K2BMWGAF7ZH : ¬(CompletelyRegularSpace TopologyByExample.DispersionCantorChain) :=
  propLogicHSOW4744KAQM _ _ factXRQH7JTNCJ5P (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DispersionCantorChain)))
theorem factNQXXGT4UY4FX : PreconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogicOVQ5B3QYRHE2 _ _ factLCWYZPHUS73E (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.DispersionCantorChain)))
theorem factJFQBQPJFLOA4 : TopologyByExample.CountablyParacompactSpace TopologyByExample.DispersionCantorChain :=
  propLogicOVQ5B3QYRHE2 _ _ fact6WLDGP244MZB (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem factV33FVHW54YMR : TopologyByExample.CountablyMetacompactSpace TopologyByExample.DispersionCantorChain :=
  propLogicOVQ5B3QYRHE2 _ _ factJFQBQPJFLOA4 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact7SD6IHEHLYWZ : ¬(DiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogicHSOW4744KAQM _ _ factJM5BTI7H5PGC (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DispersionCantorChain)))
theorem factQNPGQFNK7SL6 : ¬(Finite TopologyByExample.DispersionCantorChain) :=
  propLogicBTI3WTX5LYSO _ _ factN2DYSQFDJCZJ (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem factL5RJMTTDPKT6 : ¬(Subsingleton TopologyByExample.DispersionCantorChain) :=
  propLogicBTI3WTX5LYSO _ _ factQNPGQFNK7SL6 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact75IQG2YKQ4SJ : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DispersionCantorChain) :=
  propLogicNXLAYIACK4BU _ _ _ factLCWYZPHUS73E factL5RJMTTDPKT6 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.DispersionCantorChain)))
theorem factYUXI3TON6BFT : T1Space TopologyByExample.DispersionCantorChain := TopologyByExample.DispersionCantorChain.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition4EFBYJAHBNGH : Nonempty TopologyByExample.DispersionCantorChain := by
  have h1421 : Nonempty TopologyByExample.DispersionCantorChain := inferInstance
  exact h1421
theorem factNKQRLHWUBGDO : TopologyByExample.HasClosedPoint TopologyByExample.DispersionCantorChain :=
  have _h1422 : Nonempty TopologyByExample.DispersionCantorChain := condition4EFBYJAHBNGH
  propLogicOVQ5B3QYRHE2 _ _ factYUXI3TON6BFT (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.DispersionCantorChain)))
theorem factPMTYSMRPTL3P : ¬(IndiscreteTopology TopologyByExample.DispersionCantorChain) :=
  propLogicBTI3WTX5LYSO _ _ factN2DYSQFDJCZJ (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem factCG6OS4UVVONF : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DispersionCantorChain) := TopologyByExample.MultipleLimits.dispersion
theorem factTVZUBVA3DWRR : ¬(TopologyByExample.KCSpace TopologyByExample.DispersionCantorChain) :=
  propLogicHSOW4744KAQM _ _ factCG6OS4UVVONF (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.DispersionCantorChain)))
theorem factR6I5KHYW3CLL : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic35ABAMOZBBM3 _ _ _ factGP43WNBJ25C6 fact7SD6IHEHLYWZ (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem factFAMON7YKQFRY : ¬(LocallyConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic5BCOJZKOQKEX _ _ _ _ factYUXI3TON6BFT factGP43WNBJ25C6 factBB7UEJ5F6MRO (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem factHDBNRWZBTXZ5 : ¬(LocallyPathConnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogicBTI3WTX5LYSO _ _ factFAMON7YKQFRY (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DispersionCantorChain)))
theorem factWS6LISEN43CF : WeaklyLocallyCompactSpace TopologyByExample.DispersionCantorChain :=
  propLogic2ONNXVYZFURY _ _ factRGUG54TZKE4Z (fun _ ↦ «conditional_rule.locally-relatively-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem factX5ZEXGIIVUII : ¬(PerfectlyNormalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic7P4VMALEVM6E _ _ _ factWS6LISEN43CF factLHN3267D26EH (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact3YM4NMIZ4R62 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DispersionCantorChain) :=
  propLogicR2KLY7MIJ4R2 _ _ _ _ fact6WLDGP244MZB fact4SVS72G5DZGC factN2DYSQFDJCZJ (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact32ZJUXJOFH25 : T0Space TopologyByExample.DispersionCantorChain :=
  propLogicOVQ5B3QYRHE2 _ _ factYUXI3TON6BFT (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DispersionCantorChain)))
theorem factNKBHU64FQLPU : ¬(T2Space TopologyByExample.DispersionCantorChain) :=
  propLogicBTI3WTX5LYSO _ _ factTVZUBVA3DWRR (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DispersionCantorChain)))
theorem factGVKNRJSEHGML : ¬(TotallyDisconnectedSpace TopologyByExample.DispersionCantorChain) :=
  propLogic35ABAMOZBBM3 _ _ _ factNQXXGT4UY4FX fact7SD6IHEHLYWZ (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem factGTJFZGM6CLBQ : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DispersionCantorChain :=
  propLogicIRMZMUXRMMDI _ _ _ factYUXI3TON6BFT fact4SVS72G5DZGC (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact26RGXMO526H4 : ¬(TotallySeparatedSpace TopologyByExample.DispersionCantorChain) :=
  propLogicBTI3WTX5LYSO _ _ factNKBHU64FQLPU (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact2XKB6RPS7ZDA : ¬(T25Space TopologyByExample.DispersionCantorChain) :=
  propLogicBTI3WTX5LYSO _ _ factNKBHU64FQLPU (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DispersionCantorChain)))
theorem factGA5PFLEESEL7 : ¬(ZeroDimensionalSpace TopologyByExample.DispersionCantorChain) :=
  propLogic35ABAMOZBBM3 _ _ _ factNQXXGT4UY4FX factPMTYSMRPTL3P (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DispersionCantorChain)))
theorem factV3PWQUXNJVSF : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionTailNat) := TopologyByExample.DispersionTailNat.not_pathPreconnectedSpace
theorem fact7HBDIWAZRUK4 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.DispersionTailNat) :=
  propLogicHSOW4744KAQM _ _ factV3PWQUXNJVSF (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.DispersionTailNat)))
theorem factSMZ3DHMQLK6C : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionTailNat := TopologyByExample.DispersionTailNat.hasDispersionPoint
theorem factRHF2D7B6GLWS : TopologyByExample.BiconnectedSpace TopologyByExample.DispersionTailNat :=
  propLogicOVQ5B3QYRHE2 _ _ factSMZ3DHMQLK6C (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.DispersionTailNat)))
theorem factDBFNEFL4AHG3 : ¬(TopologyByExample.CoherentSpace TopologyByExample.DispersionTailNat) := TopologyByExample.DispersionFedorchukMainClosures.DispersionTailNatClosures.not_coherentSpace
theorem factXH3CD2PNMNDC : ¬(ParacompactSpace TopologyByExample.DispersionTailNat) := TopologyByExample.DispersionTailNat.not_paracompactSpace
theorem factMG3GEHZ3XED2 : ¬(CompactSpace TopologyByExample.DispersionTailNat) :=
  propLogicHSOW4744KAQM _ _ factXH3CD2PNMNDC (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.DispersionTailNat)))
theorem factIZB5UBQQEVME : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DispersionTailNat) :=
  propLogicHSOW4744KAQM _ _ factXH3CD2PNMNDC (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.DispersionTailNat)))
theorem factRYHMMPD6D6M3 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DispersionTailNat) :=
  propLogicHSOW4744KAQM _ _ factIZB5UBQQEVME (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DispersionTailNat)))
theorem fact5INU2GNA7WTZ : TopologyByExample.CountablyMetacompactSpace TopologyByExample.DispersionTailNat := TopologyByExample.DispersionTailNat.countablyMetacompactSpace
theorem factBXFEEPQINSNR : Countable TopologyByExample.DispersionTailNat := TopologyByExample.DispersionCardinality.tailNat_countable
theorem factDWSJCOKIDGZT : LindelofSpace TopologyByExample.DispersionTailNat :=
  propLogic2ONNXVYZFURY _ _ factBXFEEPQINSNR (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.DispersionTailNat)))
theorem fact322VKEAOJ74F : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DispersionTailNat) :=
  propLogicNXLAYIACK4BU _ _ _ factDWSJCOKIDGZT factXH3CD2PNMNDC (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.DispersionTailNat)))
theorem factJOOTXTYKPJGF : ¬(NormalSpace TopologyByExample.DispersionTailNat) :=
  propLogicCEAWPNL42FWE _ _ _ fact5INU2GNA7WTZ fact322VKEAOJ74F (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.DispersionTailNat)))
theorem factQTNEXATGW2V3 : ¬(CompletelyNormalSpace TopologyByExample.DispersionTailNat) :=
  propLogicHSOW4744KAQM _ _ factJOOTXTYKPJGF (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DispersionTailNat)))
theorem factVSSMSTMGKABH : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DispersionTailNat) := TopologyByExample.DispersionFedorchukMainClosures.DispersionTailNatClosures.not_semiregularSpace
theorem factPTCY5QNV3JFH : ¬(RegularSpace TopologyByExample.DispersionTailNat) :=
  propLogicHSOW4744KAQM _ _ factVSSMSTMGKABH (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DispersionTailNat)))
theorem factDVSDSZ7QKE53 : ¬(CompletelyRegularSpace TopologyByExample.DispersionTailNat) :=
  propLogicHSOW4744KAQM _ _ factPTCY5QNV3JFH (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DispersionTailNat)))
theorem fact2ERX3E74CTTI : PreconnectedSpace TopologyByExample.DispersionTailNat :=
  propLogic2ONNXVYZFURY _ _ factRHF2D7B6GLWS (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.DispersionTailNat)))
theorem fact6MLMLVBUNE6V : ¬(DiscreteTopology TopologyByExample.DispersionTailNat) :=
  propLogicHSOW4744KAQM _ _ factIZB5UBQQEVME (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.DispersionTailNat)))
theorem factVZDBFEZOC7T2 : TopologyByExample.ScatteredSpace TopologyByExample.DispersionTailNat := TopologyByExample.DispersionTailNat.scatteredSpace
theorem fact5JQLWG4AOXJC : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionTailNat :=
  propLogicVXPYTCAQVOBL _ _ _ factRHF2D7B6GLWS factVZDBFEZOC7T2 (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := (TopologyByExample.DispersionTailNat)))
theorem factJWSUMW6RG4MJ : ¬(Subsingleton TopologyByExample.DispersionTailNat) :=
  propLogicBTI3WTX5LYSO _ _ fact7HBDIWAZRUK4 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.DispersionTailNat)))
theorem factS3C3F6CR2PLW : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DispersionTailNat) :=
  propLogicNXLAYIACK4BU _ _ _ fact5JQLWG4AOXJC factJWSUMW6RG4MJ (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.DispersionTailNat)))
theorem factOPY4I46OVZYZ : TopologyByExample.HasIsolatedPoint TopologyByExample.DispersionTailNat :=
  propLogicOVDERZ3OLIMO _ _ _ factVZDBFEZOC7T2 factSMZ3DHMQLK6C (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (TopologyByExample.DispersionTailNat)) (h2 := h2))
theorem factXDDPWWM47ZZ3 : ¬(TopologyByExample.KCSpace TopologyByExample.DispersionTailNat) :=
  propLogicBTI3WTX5LYSO _ _ factDBFNEFL4AHG3 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DispersionTailNat)))
theorem factPDKIMU25RRYW : ¬(LocallyConnectedSpace TopologyByExample.DispersionTailNat) :=
  propLogicZZGHTQPGM6GV _ _ _ factSMZ3DHMQLK6C factV3PWQUXNJVSF (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.DispersionTailNat)))
theorem factK2SIBXIBPN5R : ¬(LocallyPathConnectedSpace TopologyByExample.DispersionTailNat) :=
  propLogicBTI3WTX5LYSO _ _ factPDKIMU25RRYW (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DispersionTailNat)))
theorem factGVZ7RAKHMRB7 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DispersionTailNat) :=
  propLogicHSOW4744KAQM _ _ factK2SIBXIBPN5R (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.DispersionTailNat)))
theorem factR4DPY6JIRT7K : ¬(PerfectlyNormalSpace TopologyByExample.DispersionTailNat) :=
  propLogicBTI3WTX5LYSO _ _ fact322VKEAOJ74F (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.DispersionTailNat)))
theorem factRFFNI63NRNDC : T0Space TopologyByExample.DispersionTailNat :=
  propLogic2ONNXVYZFURY _ _ factVZDBFEZOC7T2 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DispersionTailNat)))
theorem fact5XG6OEQRTZVX : ¬(T1Space TopologyByExample.DispersionTailNat) :=
  propLogicHCJW77YT22FH _ _ _ _ fact2ERX3E74CTTI factOPY4I46OVZYZ factJWSUMW6RG4MJ (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.DispersionTailNat)))
theorem fact7MKWNLNG4ITS : ¬(T2Space TopologyByExample.DispersionTailNat) :=
  propLogicBTI3WTX5LYSO _ _ factXDDPWWM47ZZ3 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DispersionTailNat)))
theorem factLF3KTP5446BE : ¬(TotallyDisconnectedSpace TopologyByExample.DispersionTailNat) :=
  propLogic35ABAMOZBBM3 _ _ _ fact2ERX3E74CTTI fact6MLMLVBUNE6V (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DispersionTailNat)))
theorem factGXWTPPE5VLSP : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DispersionTailNat) :=
  propLogicBTI3WTX5LYSO _ _ fact5XG6OEQRTZVX (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.DispersionTailNat)))
theorem factQGEKXZODLVRN : ¬(TotallySeparatedSpace TopologyByExample.DispersionTailNat) :=
  propLogicBTI3WTX5LYSO _ _ fact7MKWNLNG4ITS (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DispersionTailNat)))
theorem fact64JCJZSOZF6X : ¬(T25Space TopologyByExample.DispersionTailNat) :=
  propLogicBTI3WTX5LYSO _ _ fact7MKWNLNG4ITS (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DispersionTailNat)))
theorem factK7DPYUEAKDD6 : ¬(ZeroDimensionalSpace TopologyByExample.DispersionTailNat) :=
  propLogicBTI3WTX5LYSO _ _ factDVSDSZ7QKE53 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.DispersionTailNat)))
theorem fact3LAZMPLOGR36 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DispersionTailSolomonScattered) := TopologyByExample.DispersionTailSolomonScattered.not_pathPreconnectedSpace
theorem factGK5CZADKEIJ4 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicHSOW4744KAQM _ _ fact3LAZMPLOGR36 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factZQI7O4W2CE2J : ¬(TopologyByExample.CoherentSpace TopologyByExample.DispersionTailSolomonScattered) := TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_coherentSpace
theorem factDC7TOW7BAOHI : ¬(WeaklyLocallyCompactSpace TopologyByExample.DispersionTailSolomonScattered) := TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_weaklyLocallyCompactSpace
theorem factSONWT5WOMM2Y : ¬(CompactSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicHSOW4744KAQM _ _ factDC7TOW7BAOHI (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem fact5QIZ6HYJIKAD : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.DispersionTailSolomonScattered) := TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_sigmaLocallyFiniteBase
theorem factEBCVZE2IZY45 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicHSOW4744KAQM _ _ fact5QIZ6HYJIKAD (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factLWUZHKFYFQLU : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicHSOW4744KAQM _ _ factEBCVZE2IZY45 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem fact7M4C3N6HX5SI : TopologyByExample.StronglyConnectedSpace TopologyByExample.DispersionTailSolomonScattered := TopologyByExample.DispersionTailSolomonScattered.stronglyConnectedSpace
theorem factU6HSBMM6PHB6 : TopologyByExample.PseudocompactSpace TopologyByExample.DispersionTailSolomonScattered :=
  propLogicOVQ5B3QYRHE2 _ _ fact7M4C3N6HX5SI (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factCORMFKYE622D : ¬(∀ s : Set TopologyByExample.DispersionTailSolomonScattered, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_limitPointCompact
theorem factMYROB5M65TAO : ¬(NormalSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogic4UB2S7LKD7V7 _ _ _ factU6HSBMM6PHB6 factCORMFKYE622D (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem fact37X2JZASNNG7 : ¬(CompletelyNormalSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicHSOW4744KAQM _ _ factMYROB5M65TAO (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem fact3NJVOB7PH2KC : ¬(TopologyByExample.SemiregularSpace TopologyByExample.DispersionTailSolomonScattered) := TopologyByExample.MediumCluster8MainClosures.DispersionTailSolomonScattered.not_semiregularSpace
theorem factEDVXX4ARAFWV : ¬(RegularSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicHSOW4744KAQM _ _ fact3NJVOB7PH2KC (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factVXHG5I7NGY7K : ¬(CompletelyRegularSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicHSOW4744KAQM _ _ factEDVXX4ARAFWV (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factGRJ2BITBEXIP : PreconnectedSpace TopologyByExample.DispersionTailSolomonScattered :=
  propLogicOVQ5B3QYRHE2 _ _ fact7M4C3N6HX5SI (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factKOICLF4HDOIT : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.DispersionTailSolomonScattered) := TopologyByExample.DispersionTailSolomonScattered.not_countablyMetacompactSpace
theorem factLSOM4ZPEJEPW : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicBTI3WTX5LYSO _ _ factKOICLF4HDOIT (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factVFPHKJ3DM3AH : ¬(DiscreteTopology TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicHSOW4744KAQM _ _ factDC7TOW7BAOHI (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factROI6SLE25N5Z : ¬(Subsingleton TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicBTI3WTX5LYSO _ _ factVFPHKJ3DM3AH (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factPP5ATPORIANB : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicNXLAYIACK4BU _ _ _ fact7M4C3N6HX5SI factROI6SLE25N5Z (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factJ3E34DNNXUAJ : TopologyByExample.HasDispersionPoint TopologyByExample.DispersionTailSolomonScattered := TopologyByExample.DispersionTailSolomonScattered.hasDispersionPoint
theorem factAWBX4RJ3ZNUK : ¬(IndiscreteTopology TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicHSOW4744KAQM _ _ fact3LAZMPLOGR36 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factLWWUF5ETA6MJ : ¬(TopologyByExample.KCSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicBTI3WTX5LYSO _ _ factZQI7O4W2CE2J (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factIFUBBXCWTG7Q : TopologyByExample.ScatteredSpace TopologyByExample.DispersionTailSolomonScattered := TopologyByExample.DispersionTailSolomonScattered.scatteredSpace
theorem factH7SPLR2ITI6H : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogic4UB2S7LKD7V7 _ _ _ factIFUBBXCWTG7Q factVFPHKJ3DM3AH (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem fact4CFIJYJY56DO : ¬(LocallyConnectedSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicZZGHTQPGM6GV _ _ _ factJ3E34DNNXUAJ fact3LAZMPLOGR36 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factDYPCSB3I7A3K : ¬(LocallyPathConnectedSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicBTI3WTX5LYSO _ _ fact4CFIJYJY56DO (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem fact3C4OFY5RN7LL : ¬(ParacompactSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicBTI3WTX5LYSO _ _ factLSOM4ZPEJEPW (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factYTOLRNBVWMPV : ¬(PerfectlyNormalSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicBTI3WTX5LYSO _ _ factLSOM4ZPEJEPW (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factR73DZVG2Q3P4 : T0Space TopologyByExample.DispersionTailSolomonScattered :=
  propLogic2ONNXVYZFURY _ _ factIFUBBXCWTG7Q (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem fact6QPWNOXR6RLB : ¬(TotallyDisconnectedSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogic35ABAMOZBBM3 _ _ _ factGRJ2BITBEXIP factVFPHKJ3DM3AH (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem fact7EMAWJRMJQSK : ¬(T1Space TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicZZGHTQPGM6GV _ _ _ factIFUBBXCWTG7Q fact6QPWNOXR6RLB (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factLT2WE23R4MWA : ¬(T2Space TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicBTI3WTX5LYSO _ _ factLWWUF5ETA6MJ (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factEBBB4PC7LGIQ : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicBTI3WTX5LYSO _ _ fact7EMAWJRMJQSK (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factRSDSI662XY7E : ¬(TotallySeparatedSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicBTI3WTX5LYSO _ _ factLT2WE23R4MWA (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factPLTGXIES2KWL : ¬(T25Space TopologyByExample.DispersionTailSolomonScattered) :=
  propLogicBTI3WTX5LYSO _ _ factLT2WE23R4MWA (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factPOQ2RLJHRUMA : ¬(ZeroDimensionalSpace TopologyByExample.DispersionTailSolomonScattered) :=
  propLogic35ABAMOZBBM3 _ _ _ factGRJ2BITBEXIP factAWBX4RJ3ZNUK (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.DispersionTailSolomonScattered)))
theorem factYXGLVZMC2UUX : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1573 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1574 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicLPSBYM6D73SM _ _ _ factORBRTPO755C3 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact7ZPYWRBO3O65 : Countable (WithTopology Bool ⊤) := inferInstance
theorem factKDTYPFJZPPPR : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogicHSOW4744KAQM _ _ factKCJH4DMAGQGF (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact652PUIYQWFLQ : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogicPO62FX7M2V75 _ _ _ fact7ZPYWRBO3O65 factKDTYPFJZPPPR (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem factV5WFILIHGNTY : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1581 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1582 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ fact652PUIYQWFLQ («conditional_rule.product-completely-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factMJN5IHBHX6WV : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factTB5I4RNN73P3 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h1586 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h1585 : CompletelyNormalSpace ℝ := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) factMJN5IHBHX6WV h1586
    exact h1585
theorem factDMMEK47XHNXD : CompletelyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h1587 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicZF4HGXHHD7OD _ _ _ factPG3ZXG4WNWDW factTB5I4RNN73P3 («conditional_rule.product-indiscrete-completely-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factZH4G6CYID6K3 : CompletelyRegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogicIRMZMUXRMMDI _ _ _ factB4JGZY4LXYNG factL32QQS7C3PMJ (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factNJHBFIV6BQT5 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem factGL3NJRTX2I7V : PreconnectedSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factNJHBFIV6BQT5 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem factJAQ4XYEH7XSL : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem factJ5IRDAD5YVEW : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogicIRMZMUXRMMDI _ _ _ factGL3NJRTX2I7V factJAQ4XYEH7XSL (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factRTG2MWK5WMK7 : PerfectlyNormalSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factVHAUSWYPUWPE (fun _ ↦ «conditional_rule.cw-complex-implies-perfectly-normal» (X := (ℝ)))
theorem factCX7CKJQ77EQD : TopologyByExample.CountablyParacompactSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factRTG2MWK5WMK7 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℝ)))
theorem fact4GSW5TJA2UOB : TopologyByExample.CountablyMetacompactSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factCX7CKJQ77EQD (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℝ)))
theorem factYAKHD3O6Y4ON : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem factG3NGZIDP7USV : TopologyByExample.CountablyMetacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic3IB6Y4VOEJAJ _ _ _ _ _ fact4GSW5TJA2UOB factYAKHD3O6Y4ON («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factYQUULD2MIZOO : ¬(DiscreteTopology ℝ) :=
  propLogicYBXLQPAK6EFF _ _ _ factGL3NJRTX2I7V factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact6A5CCQ7NE43B : ¬(DiscreteTopology (ℝ × WithTopology Bool ⊤)) :=
  have _h1609 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicAHLBXSEGHYIE _ _ factYQUULD2MIZOO («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factBIUM44ARZFHM : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact4RDGSMGKHSNZ : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factBIUM44ARZFHM (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem factZUERDMJJGY7S : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogicNXLAYIACK4BU _ _ _ fact4RDGSMGKHSNZ factGWYDRVQFV4XW (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem factDEH5RHXXED4D : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1618 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1619 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factZUERDMJJGY7S («conditional_rule.product-functionally-hausdorff» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factI23W3EFZM5RH : ¬(Countable ℝ) :=
  propLogicYBXLQPAK6EFF _ _ _ factTM3LCZSLVVYA factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem factTITVBCTAMPG2 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic35ABAMOZBBM3 _ _ _ factJAQ4XYEH7XSL factDKTPOFOVOVIS (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem factNBXRTTTCDRFO : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × WithTopology Bool ⊤)) :=
  propLogicHFT7VIK6DIKV _ _ _ factI23W3EFZM5RH factTITVBCTAMPG2 («conditional_rule.product-not-has-countable-dispersion-set-left» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factITOVDIJKCKNP : TopologyByExample.LocallyArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.locallyArcConnectedSpace_real_prod_indiscrete
theorem factHIY47BYKDU7T : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact7DCE5OJAYXNO : LocallyConnectedSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factHIY47BYKDU7T (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem factWWYOF46D2PC2 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factBJR7HKO5YGIG (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem factQX7GDC2GMKLV : LocallyConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogicIRMZMUXRMMDI _ _ _ fact7DCE5OJAYXNO factWWYOF46D2PC2 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factUFA75266HTY6 : LocallyPathConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factITOVDIJKCKNP (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem factU7F6GJE6BOPP : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem factZ2Z4UDIYFF3A : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogicNXLAYIACK4BU _ _ _ fact7ZPYWRBO3O65 factGWYDRVQFV4XW (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem factOVDU2AATGVRE : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factU7F6GJE6BOPP factZ2Z4UDIYFF3A (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem factUJAGURTZF7AC : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogicHSOW4744KAQM _ _ factOVDU2AATGVRE (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem factNT6AHGB64IYT : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1644 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1645 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factUJAGURTZF7AC («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factJ4K7KO3GOQDP : NormalSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factTB5I4RNN73P3 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem factO5QLPS4HJ2JX : NormalSpace (ℝ × WithTopology Bool ⊤) :=
  propLogicPPL7OMC3NRCL _ _ _ _ _ _ _ _ _ _ _ factJ4K7KO3GOQDP factCX7CKJQ77EQD factYAKHD3O6Y4ON factJANRXGG2O446 factUWBGGNRMGTLZ («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factUKVUSQKU6AB7 : ParacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogicHJ7NRQ5DKLIA _ _ _ factUDQTJVNBJUL3 factYAKHD3O6Y4ON («conditional_rule.product-paracompact-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact6JXZUYXXKLR3 : TopologyByExample.PathPreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factJGBWZRKHOPI6 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem factOG5B6N4W6UW6 : ¬(TopologyByExample.ScatteredSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1656 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1657 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factKDTYPFJZPPPR («conditional_rule.product-scattered» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factYUVVLL3G6SKH : ¬(TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1660 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1661 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicLPSBYM6D73SM _ _ _ factKKKKKA32WIGX («conditional_rule.product-strongly-connected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factSAH5LEWGYR3K : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ factKCJH4DMAGQGF (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem factEPGQOGZGGHPF : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1666 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1667 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factSAH5LEWGYR3K («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factMDEX2DLSTAXU : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1670 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1671 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factOVDU2AATGVRE («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factEPLJ3LZKYFI2 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1674 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1675 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factTITVBCTAMPG2 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factTPQGQP3LBWUD : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ factOVDU2AATGVRE (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem factDBTVCLMMTQ2J : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1680 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1681 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factTPQGQP3LBWUD («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factJ5YYMDNKBJA5 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ factOVDU2AATGVRE (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem factUIHGDOAZ4VNR : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1686 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1687 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factJ5YYMDNKBJA5 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factOBB7RUMJQ4XD : ¬(IndiscreteTopology ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factORBRTPO755C3 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem factPSEDOHEBRWAM : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic35ABAMOZBBM3 _ _ _ factGL3NJRTX2I7V factOBB7RUMJQ4XD (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem factQF6SSD6LHR3G : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1694 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1695 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicLPSBYM6D73SM _ _ _ factPSEDOHEBRWAM («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact5K4XIQ2ZV5Y6 : Cardinal.mk TopologyByExample.ErdosNormExtension = Cardinal.continuum := TopologyByExample.ErdosNormExtension.cardinalityContinuum
theorem factYNDBE5TGEZDE : ¬(Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum) :=
  propLogic5WFBFOOQH3TN _ _ fact5K4XIQ2ZV5Y6 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.ErdosNormExtension)) (h1 := h1))
theorem factOSIVCHTWCIA4 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem factMXHFSG4YEJBN : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic2ONNXVYZFURY _ _ factOSIVCHTWCIA4 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem factM4YNL2ZLVNX3 : T2Space TopologyByExample.ErdosNormExtension :=
  propLogic2ONNXVYZFURY _ _ factMXHFSG4YEJBN (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosNormExtension)))
theorem factK3ZWXP4VT6D6 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ErdosNormExtension) := TopologyByExample.ErdosNormExtension.not_compactOpenHomeoGroup
theorem factRYLFLMYRB2NS : ¬(CompactSpace TopologyByExample.ErdosNormExtension) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factM4YNL2ZLVNX3 factK3ZWXP4VT6D6 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.ErdosNormExtension)))
theorem factO7A7267CBQTN : PerfectlyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic2ONNXVYZFURY _ _ factMXHFSG4YEJBN (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem factEMOPZZ4Y43NB : CompletelyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factO7A7267CBQTN (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem factHPEYVEPITRDZ : TopologyByExample.DieudonneCompleteSpace TopologyByExample.ErdosNormExtension :=
  propLogic2ONNXVYZFURY _ _ factOSIVCHTWCIA4 (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.ErdosNormExtension)))
theorem factXMWDXSGLTEWO : CompletelyRegularSpace TopologyByExample.ErdosNormExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factHPEYVEPITRDZ (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem factU23YTZLFKV7W : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem factXQM7FKK2GBCN : ¬(TotallySeparatedSpace TopologyByExample.ErdosNormExtension) := TopologyByExample.ErdosNormExtension.not_totallySeparatedSpace
theorem factIVB6CN7BN2WN : ¬(TopologyByExample.ConnectedQuasicomponents TopologyByExample.ErdosNormExtension) :=
  propLogicNXLAYIACK4BU _ _ _ factU23YTZLFKV7W factXQM7FKK2GBCN (fun _ _ ↦ «conditional_rule.totally-disconnected-connected-quasicomponents-implies-totally-separated» (X := (TopologyByExample.ErdosNormExtension)))
theorem factCWGN6C4YR5QW : ¬(Countable TopologyByExample.ErdosNormExtension) :=
  propLogicBTI3WTX5LYSO _ _ factYNDBE5TGEZDE (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.ErdosNormExtension)))
theorem factA3PNE7UBBT63 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factO7A7267CBQTN (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem factZJBKZP46QUHW : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factA3PNE7UBBT63 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem factPTAAAFXOSYQX : ¬(DiscreteTopology TopologyByExample.ErdosNormExtension) :=
  propLogicBTI3WTX5LYSO _ _ factK3ZWXP4VT6D6 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.ErdosNormExtension)))
theorem factUBHEAIUQFVXR : T1Space TopologyByExample.ErdosNormExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factU23YTZLFKV7W (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact37P5QKAOYS4M : T0Space TopologyByExample.ErdosNormExtension :=
  propLogicOVQ5B3QYRHE2 _ _ factUBHEAIUQFVXR (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact7DDHVBK6T7QD : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension :=
  propLogicB6XQEAJICZUX _ _ _ factXMWDXSGLTEWO fact37P5QKAOYS4M (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ErdosNormExtension)))
theorem factMIH77WOKSB5G : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension :=
  propLogic2ONNXVYZFURY _ _ factU23YTZLFKV7W (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ErdosNormExtension)))
theorem factIEYGVSPDYWD7 : ¬(LocallyPathConnectedSpace TopologyByExample.ErdosNormExtension) :=
  propLogic7P4VMALEVM6E _ _ _ factMIH77WOKSB5G factPTAAAFXOSYQX (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ErdosNormExtension)))
theorem factPCUFFHBK36KA : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ErdosNormExtension) :=
  propLogicHSOW4744KAQM _ _ factIEYGVSPDYWD7 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact5ZJX3XS4NEND : ¬(LocallyConnectedSpace TopologyByExample.ErdosNormExtension) :=
  propLogic4UB2S7LKD7V7 _ _ _ factU23YTZLFKV7W factPTAAAFXOSYQX (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ErdosNormExtension)))
theorem factOQA3MU5O53HX : ParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic2ONNXVYZFURY _ _ factMXHFSG4YEJBN (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem factXDZ5WUSQGDS5 : NormalSpace TopologyByExample.ErdosNormExtension :=
  propLogicNA4FZDH3CX7X _ _ _ factOQA3MU5O53HX factM4YNL2ZLVNX3 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem factYRPA5GK5XGGB : RegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic2ONNXVYZFURY _ _ factMXHFSG4YEJBN (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem factAJGNAU3H7HQB : SecondCountableTopology TopologyByExample.ErdosNormExtension := inferInstance
theorem factUCKQUWGOF5PC : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ErdosNormExtension) :=
  propLogic7P4VMALEVM6E _ _ _ factAJGNAU3H7HQB factCWGN6C4YR5QW (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.ErdosNormExtension)))
theorem factV4SVW2XPXRUO : T25Space TopologyByExample.ErdosNormExtension :=
  propLogicIRMZMUXRMMDI _ _ _ fact37P5QKAOYS4M factYRPA5GK5XGGB (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ErdosNormExtension)))
theorem factBFMRUP7CPQRD : ¬(ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) :=
  propLogicBTI3WTX5LYSO _ _ factIVB6CN7BN2WN (fun _ ↦ «conditional_rule.zero-dimensional-implies-connected-quasicomponents» (X := (TopologyByExample.ErdosNormExtension)))
theorem factJDTATBZHCWO6 : ¬(TopologyByExample.ArcConnectedSpace Bool) :=
  propLogicPO62FX7M2V75 _ _ _ factDXS7A3AEBYTZ fact6GFQAZL5XJ4F (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Bool)))
theorem fact7UXGMLMFPG3S : ¬(TopologyByExample.BiconnectedSpace Bool) :=
  propLogicHSOW4744KAQM _ _ factL2AEPAGEGLDJ (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Bool)))
theorem fact4NCCQX6AJKOT : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factGYGYREBIPDVU : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1757 : (DiscreteTopology Bool) → (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      let : DiscreteTopology Bool := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder)
    have h1756 : ∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder := propLogic2ONNXVYZFURY (DiscreteTopology Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) fact7MBE5QM3AHDX h1757
    exact h1756
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factPOOJSXPSE5TX : CompletelyNormalSpace Bool := by
  first
  | infer_instance
  |
    have h1758 : (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) → (CompletelyNormalSpace Bool) := by
      clear * -
      let X : Type _ := Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace Bool)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace Bool)
    have h1755 : CompletelyNormalSpace Bool := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace Bool) (∃ o : LinearOrder Bool, @OrderTopology Bool _ o.toPreorder) factGYGYREBIPDVU h1758
    exact h1755
theorem factPJ36HVZSNPPQ : TopologyByExample.FullyT4Space Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact2Z2N3JNLBD7K : TopologyByExample.CountablyParacompactSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factPJ36HVZSNPPQ (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (Bool)))
theorem factE7M6LQVML67U : TopologyByExample.CountablyMetacompactSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact2Z2N3JNLBD7K (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Bool)))
theorem factSMTO6IO4J5KQ : ExtremallyDisconnected Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Bool)))
theorem factLEUEWRP47GMS : ¬(TopologyByExample.HasDispersionPoint Bool) :=
  propLogicBTI3WTX5LYSO _ _ fact7UXGMLMFPG3S (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (Bool)))
theorem factBGKIYVHWXL4T : ¬(PreirreducibleSpace Bool) :=
  propLogicHSOW4744KAQM _ _ factLM2BJ5YAEWDI (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Bool)))
theorem factATHKQOAXPYBW : ¬(TopologyByExample.HereditarilyConnectedSpace Bool) :=
  propLogicHSOW4744KAQM _ _ factBGKIYVHWXL4T (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Bool)))
theorem factOGGLTFS5CXOF : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem factJIKAH2LTSILV : LocallyConnectedSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem factCFY4F4H7TGMC : LocallyPathConnectedSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factOGGLTFS5CXOF (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem factPPPRIDBHREQY : NormalSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factPJ36HVZSNPPQ (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact3H2FOOUSLXYX : ParacompactSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factGV3FNNNYAAQM (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (Bool)))
theorem factKUJG5GSW42FU : PerfectlyNormalSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factGV3FNNNYAAQM (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
theorem fact7FWQUQD7OHUV : ¬(TopologyByExample.UltraconnectedSpace Bool) :=
  propLogicBTI3WTX5LYSO _ _ fact7SIMYLZ75VH3 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Bool)))
theorem fact6GULTMIQBX7R : TopologyByExample.AlmostDiscreteSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  have h1788 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1788
  have h1789 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1788
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1789
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1788
    let h_infinite := h1789
    exact (TopologyByExample.FortSpaces.almostDiscreteSpace))
theorem factYTBY4PP6J4AK : TopologyByExample.ScatteredSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ fact6GULTMIQBX7R (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factXGGWA6T72CA5 : ¬(Finite (OnePoint (WithDiscreteTopology ℝ))) :=
  have h1795 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1795
  have h1796 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1795
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1796
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1795
    let h_infinite := h1796
    exact (TopologyByExample.FortSpaces.not_finite))
theorem factMVADU5URSIM7 : ¬(Subsingleton (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factXGGWA6T72CA5 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factI5CZYXSNEBDI : ¬(TopologyByExample.ArcConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicPO62FX7M2V75 _ _ _ factYTBY4PP6J4AK factMVADU5URSIM7 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact7CSN7YTYLMOM : ¬(TopologyByExample.CozeroComplementedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  have h1801 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1801
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1801
    exact (TopologyByExample.CozeroMore.fort))
theorem fact52J5IBAHEICW : ¬(TopologyByExample.BasicallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicHSOW4744KAQM _ _ fact7CSN7YTYLMOM (fun _ ↦ «conditional_rule.basically-disconnected-implies-cozero-complemented» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factETN4BRUTGKJX : CompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem factRZJS3TLA354M : ¬(FirstCountableTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  have h1807 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1807
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1807
    exact (TopologyByExample.FortSpaces.not_firstCountableTopology))
theorem factNFOBKWHH7JOP : ¬(TopologicalSpace.MetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factRZJS3TLA354M (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factXEOIADLM4SZT : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicHSOW4744KAQM _ _ factNFOBKWHH7JOP (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact4UFAYPPJQZJG : CompletelyNormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ fact6GULTMIQBX7R (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact6KNDTE6ONL4G : ZeroDimensionalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.zeroDimensionalSpace))
theorem factE4GBCWWB6TQ6 : CompletelyRegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogicOVQ5B3QYRHE2 _ _ fact6KNDTE6ONL4G (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factQFEUWTQOGMLB : T2Space (OnePoint (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (TopologyByExample.FortSpaces.t2Space))
theorem factH73YK43WRY66 : T1Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factQFEUWTQOGMLB (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact3ZPXED2IMRMB : TotallyDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogicVXPYTCAQVOBL _ _ _ factYTBY4PP6J4AK factH73YK43WRY66 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factJEBHSMYSZ74X : ¬(DiscreteTopology (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic5WFBFOOQH3TN _ _ fact6GULTMIQBX7R (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factCWWLT3VMLTAS : ¬(PreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact3ZPXED2IMRMB factJEBHSMYSZ74X (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factIHLTJGIC6XLA : CountablyCompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factETN4BRUTGKJX (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factE6BTNO2DO3QP : TopologyByExample.CountablyParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factIHLTJGIC6XLA (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factC5JYULOK7XGR : TopologyByExample.CountablyMetacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factE6BTNO2DO3QP (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factD4HFBKOSXU3G : T0Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factH73YK43WRY66 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact57BISKGGLSIN : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogicB6XQEAJICZUX _ _ _ factE4GBCWWB6TQ6 factD4HFBKOSXU3G (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factHB7N4OZQILVC : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic4UB2S7LKD7V7 _ _ _ factYTBY4PP6J4AK factJEBHSMYSZ74X (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem fact2JEIYKMIGJ3N : ¬(PerfectlyNormalSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ fact7CSN7YTYLMOM (fun _ ↦ «conditional_rule.perfectly-normal-implies-cozero-complemented» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factEPM7VKPRJNNN : ¬(LocallyConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact6KNDTE6ONL4G fact2JEIYKMIGJ3N (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factWSUESXDC2SRD : ¬(LocallyPathConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ factEPM7VKPRJNNN (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factH6HUJX6RW32G : NormalSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogicB6XQEAJICZUX _ _ _ factETN4BRUTGKJX factQFEUWTQOGMLB (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factQ6DTR5IXZN6R : ParacompactSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factETN4BRUTGKJX (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factG4LVUYCNCICL : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogic7P4VMALEVM6E _ _ _ factQFEUWTQOGMLB factI5CZYXSNEBDI (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factMGLKFVZOHPII : RegularSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ factE4GBCWWB6TQ6 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factMRRKRULAAKTP : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (WithDiscreteTopology ℝ))) :=
  propLogicBTI3WTX5LYSO _ _ fact52J5IBAHEICW (fun _ ↦ «conditional_rule.strongly-connected-implies-basically-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factDZDLLLB2ROMO : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogic2ONNXVYZFURY _ _ fact3ZPXED2IMRMB (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factGBALDEAF4NWV : TotallySeparatedSpace (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogicILAKSUV5ZV37 _ _ _ fact6KNDTE6ONL4G factD4HFBKOSXU3G (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factWGYCESG4DJFM : T25Space (OnePoint (WithDiscreteTopology ℝ)) :=
  propLogicIRMZMUXRMMDI _ _ _ factD4HFBKOSXU3G factMGLKFVZOHPII (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (OnePoint (WithDiscreteTopology ℝ))))
theorem factEFZTWBQYRSR5 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Gao.Space)) := fun h ↦ h TopologyByExample.Gao.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionW74P5V4YDUXC : Nonempty TopologyByExample.Gao.Space := by
  have h1859 : Nonempty TopologyByExample.Gao.Space := inferInstance
  exact h1859
theorem factTQXYHELEHD5T : ¬(BaireSpace TopologyByExample.Gao.Space) :=
  have _h1860 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicHSOW4744KAQM _ _ factEFZTWBQYRSR5 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Gao.Space)))
theorem fact4HD7QJKFX2LJ : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_biconnected
theorem factZY3XQMYV2HN2 : TopologyByExample.UltraconnectedSpace TopologyByExample.Gao.Space := inferInstance
theorem fact4YGMPN5ATPPN : ¬(ContractibleSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_contractibleSpace
theorem fact4HYUYKRYOMIH : ¬(CompactSpace TopologyByExample.Gao.Space) :=
  have _h1863 : Nonempty TopologyByExample.Gao.Space := conditionW74P5V4YDUXC
  propLogicT6Q6UI2ZKA6R _ _ _ factZY3XQMYV2HN2 fact4YGMPN5ATPPN (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.Gao.Space)))
theorem factDHRYCBHDMAUO : PreirreducibleSpace TopologyByExample.Gao.Space := inferInstance
theorem factJEAT3WLFTY2K : LocallyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic2ONNXVYZFURY _ _ factDHRYCBHDMAUO (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.Gao.Space)))
theorem factMQQJQGSXM7SZ : ¬(LocallyPathConnectedSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_locallyPathConnectedSpace
theorem factOSZ2VOWPIXC3 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Gao.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factJEAT3WLFTY2K factMQQJQGSXM7SZ (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem factGSIEFTPY2AQ4 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.Gao.Space) :=
  propLogicHSOW4744KAQM _ _ factMQQJQGSXM7SZ (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem factOZWK5KGEG2QO : ¬(CompletelyNormalSpace TopologyByExample.Gao.Space) :=
  propLogicNDFIW4KYMVYV _ _ _ factDHRYCBHDMAUO factGSIEFTPY2AQ4 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.Gao.Space)))
theorem factIIKGKTNMR6P5 : TopologyByExample.StronglyConnectedSpace TopologyByExample.Gao.Space :=
  propLogic2ONNXVYZFURY _ _ factDHRYCBHDMAUO (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact7DKO5GZLA7QO : ¬(IndiscreteTopology TopologyByExample.Gao.Space) :=
  propLogicHSOW4744KAQM _ _ factMQQJQGSXM7SZ (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem factQFBZTE2PVSOL : ¬(CompletelyRegularSpace TopologyByExample.Gao.Space) :=
  propLogicNDFIW4KYMVYV _ _ _ factIIKGKTNMR6P5 fact7DKO5GZLA7QO (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Gao.Space)))
theorem factSR3PJFHQ7NPQ : SimplyConnectedSpace TopologyByExample.Gao.Space := TopologyByExample.HomotopyMore.gaoSimple
theorem factFZPRODKYRFEW : PreconnectedSpace TopologyByExample.Gao.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factSR3PJFHQ7NPQ (fun _ ↦ «conditional_rule.simply-connected-implies-connected» (X := (TopologyByExample.Gao.Space)))
theorem factIIQVS2ASX5UO : Countable TopologyByExample.Gao.Space := inferInstance
theorem factRT2BXGCYW6A6 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_countablyMetacompactSpace
theorem factFGEBW27IYTTQ : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Gao.Space) :=
  propLogicBTI3WTX5LYSO _ _ factRT2BXGCYW6A6 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem factWOD3XGXPGZTF : ¬(TopologyByExample.FullyT4Space TopologyByExample.Gao.Space) := TopologyByExample.Gao.not_fullyT4Space
theorem factZFMI4BKDYIQR : ¬(DiscreteTopology TopologyByExample.Gao.Space) :=
  propLogicHSOW4744KAQM _ _ factWOD3XGXPGZTF (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Gao.Space)))
theorem factSLFLAELCXUEJ : ¬(Subsingleton TopologyByExample.Gao.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact4HD7QJKFX2LJ (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Gao.Space)))
theorem factLC55HXJIMHUB : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Gao.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factIIKGKTNMR6P5 factSLFLAELCXUEJ (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.Gao.Space)))
theorem factB3SYIWIPSTMC : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Gao.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact4HD7QJKFX2LJ (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Gao.Space)))
theorem factMSLUFVBWTSJN : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Gao.Space) :=
  propLogicHSOW4744KAQM _ _ factMQQJQGSXM7SZ (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem fact3QW4SJ2UHSK3 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Gao.Space) :=
  propLogicBTI3WTX5LYSO _ _ factRT2BXGCYW6A6 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact3CWCTJYQRRU5 : SigmaCompactSpace TopologyByExample.Gao.Space :=
  propLogic2ONNXVYZFURY _ _ factIIQVS2ASX5UO (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Gao.Space)))
theorem factELY3OQRIKHU4 : ¬(T2Space TopologyByExample.Gao.Space) :=
  propLogicHXGCY2TARWSJ _ _ _ fact3CWCTJYQRRU5 fact3QW4SJ2UHSK3 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem fact7KE73Z5JY3DM : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Gao.Space) :=
  propLogicHSOW4744KAQM _ _ factELY3OQRIKHU4 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem factTYX56C4FTG3H : NormalSpace TopologyByExample.Gao.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factZY3XQMYV2HN2 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.Gao.Space)))
theorem factCBMZBEW7ELVV : ¬(ParacompactSpace TopologyByExample.Gao.Space) :=
  propLogicBTI3WTX5LYSO _ _ factFGEBW27IYTTQ (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem fact4SXLPMCVUALI : TopologyByExample.PathPreconnectedSpace TopologyByExample.Gao.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factZY3XQMYV2HN2 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem factRUZDO7FGSSZY : ¬(PerfectlyNormalSpace TopologyByExample.Gao.Space) :=
  propLogicBTI3WTX5LYSO _ _ factFGEBW27IYTTQ (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem factUJWTWLAM7LID : SecondCountableTopology TopologyByExample.Gao.Space := inferInstance
theorem factHTSVJ3SEGT3G : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Gao.Space :=
  propLogic2ONNXVYZFURY _ _ factUJWTWLAM7LID (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (TopologyByExample.Gao.Space)))
theorem factOY5KX2L7GF4Z : ¬(RegularSpace TopologyByExample.Gao.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factHTSVJ3SEGT3G factFGEBW27IYTTQ (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (TopologyByExample.Gao.Space)))
theorem factSBCODKMK6RAG : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Gao.Space) :=
  propLogicBTI3WTX5LYSO _ _ factTQXYHELEHD5T (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.Gao.Space)))
theorem factL5VXL43DMRXK : T0Space TopologyByExample.Gao.Space := inferInstance
theorem factFQYMBKPDAFEZ : ¬(T1Space TopologyByExample.Gao.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factIIQVS2ASX5UO fact3QW4SJ2UHSK3 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.Gao.Space)))
theorem factW5EPZJOOVJK3 : ¬(TotallyDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factFZPRODKYRFEW factZFMI4BKDYIQR (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Gao.Space)))
theorem factTE5547YE6V5V : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Gao.Space) :=
  propLogicCEAWPNL42FWE _ _ _ fact4SXLPMCVUALI factSLFLAELCXUEJ (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Gao.Space)))
theorem fact6RHAJTV5FD6F : ¬(TotallySeparatedSpace TopologyByExample.Gao.Space) :=
  propLogicBTI3WTX5LYSO _ _ factELY3OQRIKHU4 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem factYSOPR7ZIAW5K : ¬(T25Space TopologyByExample.Gao.Space) :=
  propLogicBTI3WTX5LYSO _ _ factELY3OQRIKHU4 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Gao.Space)))
theorem fact7DWFCX5NRH5J : ¬(ZeroDimensionalSpace TopologyByExample.Gao.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factJEAT3WLFTY2K factMQQJQGSXM7SZ (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.Gao.Space)))
theorem factRV2QDCIYIQ2Q : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.totallyPathDisconnectedSpace
theorem factKVZAFXCEOYYP : ¬(Subsingleton TopologyByExample.HewittBernsteinTPD.Space) := TopologyByExample.HewittBernsteinTPD.not_subsingleton
theorem fact7UDRV4VV2QWY : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicNDFIW4KYMVYV _ _ _ factRV2QDCIYIQ2Q factKVZAFXCEOYYP (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factZRIKYCGDWOCP : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ fact7UDRV4VV2QWY (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factV3F4N6ONJHRE : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittBernsteinTPD.Space)) := TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionPBRH4J3KFKYV : Nonempty TopologyByExample.HewittBernsteinTPD.Space := by
  have h1932 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := inferInstance
  exact h1932
theorem factBMMHY2Q6N72L : ¬(BaireSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  have _h1933 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := conditionPBRH4J3KFKYV
  propLogicHSOW4744KAQM _ _ factV3F4N6ONJHRE (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factE3QJ7N73BOLR : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittBernsteinTPD.Space) := TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_countablyParacompactSpace
theorem factFWFJOYV7DIDY : ¬(CountablyCompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ factE3QJ7N73BOLR (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factWG2MZRXFJQOG : ¬(CompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ factFWFJOYV7DIDY (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factQA4IOMGF6NB3 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicBTI3WTX5LYSO _ _ factBMMHY2Q6N72L (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factHROQEEQAFKC4 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.countablyMetacompactSpace
theorem fact5ACKUZYDP7KE : ¬(NormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factHROQEEQAFKC4 factE3QJ7N73BOLR (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factN5XN6CA3EMGS : ¬(CompletelyNormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ fact5ACKUZYDP7KE (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factYD26U7HPJTU6 : T1Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factRV2QDCIYIQ2Q (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factTXDP5UVAWTNV : T0Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factYD26U7HPJTU6 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factQQLMTEGWZOEQ : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.stronglyConnectedSpace
theorem fact2B3LAFT2D7W3 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factQQLMTEGWZOEQ factKVZAFXCEOYYP (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factBRGIC2ORURJF : ¬(CompletelyRegularSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factTXDP5UVAWTNV fact2B3LAFT2D7W3 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factPTJSBHIOLQZW : PreconnectedSpace TopologyByExample.HewittBernsteinTPD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factQQLMTEGWZOEQ (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact7UAJVLR4JCM2 : ¬(TopologyByExample.FullyT4Space TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicBTI3WTX5LYSO _ _ factE3QJ7N73BOLR (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factEBSPZNJW3KWW : ¬(DiscreteTopology TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ fact7UAJVLR4JCM2 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact7SDTKAMIKWI7 : TopologyByExample.HasClosedPoint TopologyByExample.HewittBernsteinTPD.Space :=
  have _h1960 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := conditionPBRH4J3KFKYV
  propLogicOVQ5B3QYRHE2 _ _ factYD26U7HPJTU6 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factXLDAQLV47AHD : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittBernsteinTPD.Space) := TopologyByExample.MediumCluster7MainClosures.HewittBernsteinTPD.not_hasCountableDispersionSet
theorem factQFM7IOZ2LCPJ : ¬(LocallyPathConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factPTJSBHIOLQZW fact7UDRV4VV2QWY (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factZP3ZZNR3EVNC : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ factQFM7IOZ2LCPJ (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact5CRLUQZ5CW6W : LocallyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.locallyConnectedSpace
theorem factWEJQ2JNDC6LX : ¬(PerfectlyNormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicBTI3WTX5LYSO _ _ factE3QJ7N73BOLR (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factDOM4JYDI725M : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ factWEJQ2JNDC6LX (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factDIAI5NHOJUJW : ¬(ParacompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicBTI3WTX5LYSO _ _ factE3QJ7N73BOLR (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact2KP2NMD2HGJM : RegularSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.regularSpace
theorem factUKEEYBRV5IFO : R1Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact2KP2NMD2HGJM (fun _ ↦ «conditional_rule.regular-implies-r1» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factT4LBXNGTPB4L : ¬(TotallyDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicBTI3WTX5LYSO _ _ factXLDAQLV47AHD (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factQJDYJAJ4J542 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factYD26U7HPJTU6 factT4LBXNGTPB4L (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factT4O6NMT2EJ4J : T2Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factUKEEYBRV5IFO factTXDP5UVAWTNV (fun _ _ ↦ «conditional_rule.r1-t0-implies-t2» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact6HLO3L2ZPFRE : ¬(TotallySeparatedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicBTI3WTX5LYSO _ _ factT4LBXNGTPB4L (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factQ7ORSMQWK3LZ : T25Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factTXDP5UVAWTNV fact2KP2NMD2HGJM (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact4XAOCNHJUG3B : ¬(ZeroDimensionalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ fact5CRLUQZ5CW6W factWEJQ2JNDC6LX (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factL6RTBA2V5EWR : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact6F76HTHYIIC6 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact4HQXGMARMTY2 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogicZ5QG5UVBVFQI _ _ _ factL6RTBA2V5EWR fact6F76HTHYIIC6 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factDMLUPBM6UGQS : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittCondensedBernsteinCone)) := TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionFJRABIW6JAYR : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h1989 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h1989
theorem factJHPDM6HILB5N : ¬(BaireSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  have _h1990 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := conditionFJRABIW6JAYR
  propLogicHSOW4744KAQM _ _ factDMLUPBM6UGQS (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factQLGIIFKZUJZI : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem factBG42YNBJ75VA : TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogicOVQ5B3QYRHE2 _ _ factQLGIIFKZUJZI (fun _ ↦ «conditional_rule.strongly-connected-implies-basically-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factPWPVAJGVUD6U : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_not_metacompactSpace
theorem factM2QDQABDFVYL : ¬(SigmaCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4UB2S7LKD7V7 _ _ _ factL6RTBA2V5EWR factPWPVAJGVUD6U (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factOOF4PLJ2UV5B : ¬(CompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicHSOW4744KAQM _ _ factM2QDQABDFVYL (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factNTHYIGWKNN2R : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem factWBE63HWBBZ4I : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem factAD6SHBXFZHDK : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicPO62FX7M2V75 _ _ _ factNTHYIGWKNN2R factWBE63HWBBZ4I (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factXQBRXSUAGLXX : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.countablyMetacompactSpace
theorem factUAWP2SDI5BRB : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_not_countablyParacompactSpace
theorem factOQNHV74VZXWI : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicCEAWPNL42FWE _ _ _ factXQBRXSUAGLXX factUAWP2SDI5BRB (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factORRHHQAIFRM7 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicHSOW4744KAQM _ _ factOQNHV74VZXWI (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact75XF6QYUF6HS : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic35ABAMOZBBM3 _ _ _ factNTHYIGWKNN2R factWBE63HWBBZ4I (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factN6YDB5JFF6F3 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicZZGHTQPGM6GV _ _ _ factBG42YNBJ75VA fact75XF6QYUF6HS (fun _ _ ↦ «conditional_rule.basically-disconnected-completely-regular-implies-zero-dimensional» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factAI2ALXUSCC2Y : PreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogicOVQ5B3QYRHE2 _ _ fact6F76HTHYIIC6 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factVMITBZQEYPKI : ¬(DiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicHSOW4744KAQM _ _ fact75XF6QYUF6HS (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact3P4B4LO3AKJU : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
theorem factXT42GAOTKVWF : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicNXLAYIACK4BU _ _ _ factQLGIIFKZUJZI fact3P4B4LO3AKJU (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factGBCCPTZVNZHO : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogicOVQ5B3QYRHE2 _ _ factL6RTBA2V5EWR (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact4ZQUYVUCD5QB : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h2017 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := conditionFJRABIW6JAYR
  propLogicOVQ5B3QYRHE2 _ _ factGBCCPTZVNZHO (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factU4OSLXZMCPZL : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.Theorems.MediumCluster9MainClosures.hewittCondensedBernsteinCone_not_hasCountableDispersionSet
theorem factJN4X4MWFEOY2 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicBTI3WTX5LYSO _ _ factU4OSLXZMCPZL (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factAS4NSXH3Z5XQ : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicHSOW4744KAQM _ _ factWBE63HWBBZ4I (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact3WW37HATO43M : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicBTI3WTX5LYSO _ _ factUAWP2SDI5BRB (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factS5WQCUE3BIOF : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicHSOW4744KAQM _ _ fact3WW37HATO43M (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact3PS5L4EKRDUN : ¬(ParacompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicBTI3WTX5LYSO _ _ factUAWP2SDI5BRB (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factGPZQGY22OWUU : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem factABELG54E7CT3 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicBTI3WTX5LYSO _ _ factU4OSLXZMCPZL (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factHDZ4WZYY3JV3 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicPO62FX7M2V75 _ _ _ factGBCCPTZVNZHO factABELG54E7CT3 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact7QS3OKBMCITP : T0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogicOVQ5B3QYRHE2 _ _ factGBCCPTZVNZHO (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factCCP7SKSNWEC2 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicCEAWPNL42FWE _ _ _ fact6F76HTHYIIC6 fact3P4B4LO3AKJU (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factNHZGA5WVRDZJ : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicBTI3WTX5LYSO _ _ factABELG54E7CT3 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factQRPZJD4MZ4AB : T25Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogicIRMZMUXRMMDI _ _ _ fact7QS3OKBMCITP factGPZQGY22OWUU (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factWVZRYSZ4BIKY : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicHXGCY2TARWSJ _ _ _ factGPZQGY22OWUU factJHPDM6HILB5N (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factHGRW7FQQZNUI : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem factX7FUZUWKFKA2 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogicOVQ5B3QYRHE2 _ _ factHGRW7FQQZNUI (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factYXH7LBRDLDEP : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact3IS5D4JHLMIG : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact7VC7JX4KNIHY : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogicZ5QG5UVBVFQI _ _ _ factYXH7LBRDLDEP fact3IS5D4JHLMIG (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factBV7ZRV5HEPYB : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogicQFMCZQKWRTHQ _ _ _ _ factX7FUZUWKFKA2 fact7VC7JX4KNIHY factYXH7LBRDLDEP (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factQRIHHQB4W7ZD : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittCondensedRudinArc)) := TopologyByExample.MediumCluster10.hewittCondensedRudinArc_not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionPF2JVF5AKL75 : Nonempty TopologyByExample.HewittCondensedRudinArc := by
  have h2050 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h2050
theorem factUFAOLD4YORV2 : ¬(BaireSpace TopologyByExample.HewittCondensedRudinArc) :=
  have _h2051 : Nonempty TopologyByExample.HewittCondensedRudinArc := conditionPF2JVF5AKL75
  propLogicHSOW4744KAQM _ _ factQRIHHQB4W7ZD (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factUUOFCCKEMPY3 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem factTZ6U5ZKRAS2V : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ factUUOFCCKEMPY3 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact4S5GL3JNHNJI : ¬(SigmaCompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic4UB2S7LKD7V7 _ _ _ factYXH7LBRDLDEP factTZ6U5ZKRAS2V (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factAVVBSSSRF6KW : ¬(CompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicHSOW4744KAQM _ _ fact4S5GL3JNHNJI (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact4G2HHJZRYPKX : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ factUFAOLD4YORV2 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factC3O7P4AY7TXB : TopologyByExample.PseudocompactSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogicOVQ5B3QYRHE2 _ _ factHGRW7FQQZNUI (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factS5IDLRO3ZR3T : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogicOVQ5B3QYRHE2 _ _ factYXH7LBRDLDEP (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factAA2RH2XDP2WO : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ factUUOFCCKEMPY3 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact3WXPITH27FGC : ¬(CountablyCompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicHSOW4744KAQM _ _ factAA2RH2XDP2WO (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factAKZUTZDTTT5U : ¬(∀ s : Set TopologyByExample.HewittCondensedRudinArc, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic7P4VMALEVM6E _ _ _ factS5IDLRO3ZR3T fact3WXPITH27FGC (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.HewittCondensedRudinArc)) (h2 := h2))
theorem factMPT4MNO6LEVB : ¬(NormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic4UB2S7LKD7V7 _ _ _ factC3O7P4AY7TXB factAKZUTZDTTT5U (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factHKRMVCXQIHPR : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicHSOW4744KAQM _ _ factMPT4MNO6LEVB (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factZ3JDPMTN65ZY : T0Space TopologyByExample.HewittCondensedRudinArc :=
  propLogicOVQ5B3QYRHE2 _ _ factS5IDLRO3ZR3T (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factSNCVOLAXIFSE : ¬(Subsingleton TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_subsingleton
theorem factMERXYKK32N3C : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicNXLAYIACK4BU _ _ _ factHGRW7FQQZNUI factSNCVOLAXIFSE (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factUL2ZDKW5YPNQ : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factZ3JDPMTN65ZY factMERXYKK32N3C (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factU6CWY25AN3EH : ¬(DiscreteTopology TopologyByExample.HewittCondensedRudinArc) :=
  propLogicYBXLQPAK6EFF _ _ _ factX7FUZUWKFKA2 factSNCVOLAXIFSE (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factNR75HCS3OYNB : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h2084 : Nonempty TopologyByExample.HewittCondensedRudinArc := conditionPF2JVF5AKL75
  propLogicOVQ5B3QYRHE2 _ _ factS5IDLRO3ZR3T (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factUHTFWC5HFW5G : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.MediumCluster10.hewittCondensedRudinArc_not_hasCountableDispersionSet
theorem factP3NUN5DVJMHR : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ factUHTFWC5HFW5G (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factS3X6MGDKJSB5 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogicOVQ5B3QYRHE2 _ _ fact3IS5D4JHLMIG (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factXWLHURB77GQP : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ factAA2RH2XDP2WO (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factUA5VYPOD2P5Y : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicHSOW4744KAQM _ _ factXWLHURB77GQP (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact56NCIIAXZW6U : ¬(ParacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ factAA2RH2XDP2WO (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factRR4H74VQZINM : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogicVXPYTCAQVOBL _ _ _ factX7FUZUWKFKA2 fact3IS5D4JHLMIG (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factHGBHR3EPUVOQ : RegularSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.regularSpace
theorem factIK7MZKMHPV6S : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ factUHTFWC5HFW5G (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factRYNJRTDXNNCA : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicPO62FX7M2V75 _ _ _ factS5IDLRO3ZR3T factIK7MZKMHPV6S (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factDGFJQ75BZOZH : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact3IS5D4JHLMIG factU6CWY25AN3EH (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factN46U4ID3IHOH : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ factIK7MZKMHPV6S (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factEBP3JTEYOMHM : T25Space TopologyByExample.HewittCondensedRudinArc :=
  propLogicIRMZMUXRMMDI _ _ _ factZ3JDPMTN65ZY factHGBHR3EPUVOQ (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factDEFIGSPEMZO2 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicCEAWPNL42FWE _ _ _ factZ3JDPMTN65ZY factN46U4ID3IHOH (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factY5PU6L65Y5NF : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittStarDoubledCircle)) := fun h => h TopologyByExample.HewittStarDoubledCircle.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionIXJ4MAOIULJ6 : Nonempty TopologyByExample.HewittStarDoubledCircle := by
  have h2111 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  exact h2111
theorem fact5IGX5QMFJ4KE : ¬(BaireSpace TopologyByExample.HewittStarDoubledCircle) :=
  have _h2112 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicHSOW4744KAQM _ _ factY5PU6L65Y5NF (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factZLDOEXSAMTIL : ¬(TopologyByExample.CoherentSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_coherentSpace
theorem factFZJ45OUU4XAC : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_weaklyLocallyCompactSpace
theorem factHPLOQLK2Y2C5 : ¬(CompactSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicHSOW4744KAQM _ _ factFZJ45OUU4XAC (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factGBGINWQGE26S : ¬(RegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicBTI3WTX5LYSO _ _ factZLDOEXSAMTIL (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact33J76Q2F5XXY : ¬(CompletelyRegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicHSOW4744KAQM _ _ factGBGINWQGE26S (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact5SZ5TXDLUCCN : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.countablyMetacompactSpace
theorem factDO3GN3RZLM5E : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_countablyParacompactSpace
theorem factJVKXU6CQPBNH : ¬(DiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogicHSOW4744KAQM _ _ factFZJ45OUU4XAC (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factEVRVZNITS36X : T1Space TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.t1Space
theorem fact54HLO5JKBCGP : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarDoubledCircle :=
  have _h2123 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicOVQ5B3QYRHE2 _ _ factEVRVZNITS36X (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factRW5U3CLLCTAZ : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_hasCountableDispersionSet
theorem factEMNOGZAP27ES : LocallyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
theorem factFIQQT7AIPGPP : ¬(NormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicCEAWPNL42FWE _ _ _ fact5SZ5TXDLUCCN factDO3GN3RZLM5E (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factZZ5RD6GGVVX3 : ¬(PerfectlyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicBTI3WTX5LYSO _ _ factDO3GN3RZLM5E (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factDLPN63NDFYKJ : ¬(TotallyDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicBTI3WTX5LYSO _ _ factRW5U3CLLCTAZ (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factUL2M7RPVBJXE : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicPO62FX7M2V75 _ _ _ factEVRVZNITS36X factDLPN63NDFYKJ (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact5SFP4NOKHBJ7 : T0Space TopologyByExample.HewittStarDoubledCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factEVRVZNITS36X (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factARLC4XJ7HXTX : ¬(T2Space TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_t2Space
theorem factALMYC5SY7CKD : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factEMNOGZAP27ES factJVKXU6CQPBNH (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factFVM7TB2EEGGE : ¬(TotallySeparatedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicBTI3WTX5LYSO _ _ factARLC4XJ7HXTX (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factE32GC6Z66HCP : ¬(ZeroDimensionalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicCEAWPNL42FWE _ _ _ fact5SFP4NOKHBJ7 factFVM7TB2EEGGE (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact6UGUSCU33BCH : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarIndiscreteTail) := TopologyByExample.HewittStarIndiscreteTail.not_arcConnectedSpace
theorem factQIUGBG7PV2VP : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittStarIndiscreteTail)) := TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition63JB2GJ2IEAN : Nonempty TopologyByExample.HewittStarIndiscreteTail := by
  have h2142 : Nonempty TopologyByExample.HewittStarIndiscreteTail := inferInstance
  exact h2142
theorem factGWAW5CS3RQ3M : ¬(BaireSpace TopologyByExample.HewittStarIndiscreteTail) :=
  have _h2143 : Nonempty TopologyByExample.HewittStarIndiscreteTail := condition63JB2GJ2IEAN
  propLogicHSOW4744KAQM _ _ factQIUGBG7PV2VP (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem fact3SAZO4IOYZCR : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittStarIndiscreteTail) := TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_countablyParacompactSpace
theorem factZS5U7O6F6YMP : ¬(CountablyCompactSpace TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicHSOW4744KAQM _ _ fact3SAZO4IOYZCR (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factHWLKK2UJCK4M : ¬(CompactSpace TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicHSOW4744KAQM _ _ factZS5U7O6F6YMP (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem fact3U76CG62N2C3 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factGWAW5CS3RQ3M (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factBOYIGXR65WB7 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittStarIndiscreteTail := TopologyByExample.HewittStarIndiscreteTail.countablyMetacompactSpace
theorem fact2EB3JFD7ZVMM : ¬(NormalSpace TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicCEAWPNL42FWE _ _ _ factBOYIGXR65WB7 fact3SAZO4IOYZCR (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factNNYMHJOTRILU : ¬(CompletelyNormalSpace TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicHSOW4744KAQM _ _ fact2EB3JFD7ZVMM (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factYLHEYHQBOQC7 : ¬(CompletelyRegularSpace TopologyByExample.HewittStarIndiscreteTail) := TopologyByExample.HewittStarIndiscreteTail.not_completelyRegularSpace
theorem factW6PKTF7ZI6JK : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarIndiscreteTail := TopologyByExample.HewittStarIndiscreteTail.stronglyConnectedSpace
theorem factIGCYJUV6INFE : PreconnectedSpace TopologyByExample.HewittStarIndiscreteTail :=
  propLogicOVQ5B3QYRHE2 _ _ factW6PKTF7ZI6JK (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem fact7QINBRLA7KHB : RegularSpace TopologyByExample.HewittStarIndiscreteTail := TopologyByExample.HewittStarIndiscreteTail.regularSpace
theorem factBSKEKZYZUFCC : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicHXGCY2TARWSJ _ _ _ fact7QINBRLA7KHB factYLHEYHQBOQC7 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factWZDBNK4M54FB : ¬(DiscreteTopology TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicHSOW4744KAQM _ _ factBSKEKZYZUFCC (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem fact3ZU5YARMKZEW : ¬(Subsingleton TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ fact6UGUSCU33BCH (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factBXD2PRVQB5AS : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicNXLAYIACK4BU _ _ _ factW6PKTF7ZI6JK fact3ZU5YARMKZEW (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factFBU65LW4L2OB : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarIndiscreteTail := TopologyByExample.HewittStarIndiscreteTail.hasClosedPoint
theorem factSGDGLTTSD5BF : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittStarIndiscreteTail) := TopologyByExample.MediumCluster7MainClosures.HewittStarIndiscreteTail.not_hasCountableDispersionSet
theorem factF4SMV2LIJ3IP : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factSGDGLTTSD5BF (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factH3GIT5IOMFRH : LocallyPathConnectedSpace TopologyByExample.HewittStarIndiscreteTail := TopologyByExample.HewittStarIndiscreteTail.locallyPathConnectedSpace
theorem factAW3YB5RUTY5B : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittStarIndiscreteTail :=
  propLogicVXPYTCAQVOBL _ _ _ factIGCYJUV6INFE factH3GIT5IOMFRH (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factMOTSVLX3MX6O : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicPTM5U7XTV3IE _ _ _ _ fact7QINBRLA7KHB factAW3YB5RUTY5B fact6UGUSCU33BCH (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factV6QGWJUFUQRR : LocallyConnectedSpace TopologyByExample.HewittStarIndiscreteTail :=
  propLogicOVQ5B3QYRHE2 _ _ factH3GIT5IOMFRH (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factWKVTLSEA3ICR : ¬(PerfectlyNormalSpace TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ fact3SAZO4IOYZCR (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factURHCE7KDPASV : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicHSOW4744KAQM _ _ factWKVTLSEA3ICR (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factY7QLAPVMHYVU : ¬(ParacompactSpace TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ fact3SAZO4IOYZCR (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem fact37W5HVDGQILY : R1Space TopologyByExample.HewittStarIndiscreteTail :=
  propLogicOVQ5B3QYRHE2 _ _ fact7QINBRLA7KHB (fun _ ↦ «conditional_rule.regular-implies-r1» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factVB6WB4WXUTXG : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factGWAW5CS3RQ3M (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factYKXXY7O3ETSP : ¬(T2Space TopologyByExample.HewittStarIndiscreteTail) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factAW3YB5RUTY5B fact6UGUSCU33BCH (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factL43TS4W7A5TQ : ¬(T0Space TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicZZGHTQPGM6GV _ _ _ fact37W5HVDGQILY factYKXXY7O3ETSP (fun _ _ ↦ «conditional_rule.r1-t0-implies-t2» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem fact4UVP46X3UKQ6 : ¬(T1Space TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factL43TS4W7A5TQ (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factWNTYOF3L5RL3 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factSGDGLTTSD5BF (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factSO5RE2SYSLKI : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittStarIndiscreteTail) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factH3GIT5IOMFRH factWZDBNK4M54FB (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factY6MPUPZYCGPQ : ¬(TotallySeparatedSpace TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factWNTYOF3L5RL3 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factC2XK7LPM2XB2 : ¬(T25Space TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factYKXXY7O3ETSP (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factZX4HQAUSRI6I : ¬(ZeroDimensionalSpace TopologyByExample.HewittStarIndiscreteTail) :=
  propLogicBTI3WTX5LYSO _ _ factYLHEYHQBOQC7 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HewittStarIndiscreteTail)))
theorem factCC545LIVETYH : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTelophase) := TopologyByExample.HewittTelophase.not_arcConnectedSpace
theorem factFNAGYI555DTT : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittTelophase) := TopologyByExample.HewittTelophase.not_weaklyLocallyCompactSpace
theorem factNDXOHKQY5FO2 : ¬(CompactSpace TopologyByExample.HewittTelophase) :=
  propLogicHSOW4744KAQM _ _ factFNAGYI555DTT (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittTelophase)))
theorem factLMQADPU2RV72 : ¬(ParacompactSpace TopologyByExample.HewittTelophase) := TopologyByExample.CompactParacompactProfiles.hewittTelophase_not_paracompactSpace
theorem factCLCCXGE67F3E : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogicHSOW4744KAQM _ _ factLMQADPU2RV72 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem factFOVW74AZPHHS : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogicHSOW4744KAQM _ _ factCLCCXGE67F3E (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittTelophase)))
theorem factNMMP2SHZLHID : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.countablyMetacompactSpace
theorem factM62KGYNAV232 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittTelophase) := TopologyByExample.HewittTelophase.not_countablyParacompactSpace
theorem factPTH5CULAEP53 : ¬(NormalSpace TopologyByExample.HewittTelophase) :=
  propLogicCEAWPNL42FWE _ _ _ factNMMP2SHZLHID factM62KGYNAV232 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem factXZADULA53N4O : ¬(CompletelyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogicHSOW4744KAQM _ _ factPTH5CULAEP53 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact3FP2U6523XWK : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HewittTelophase) := TopologyByExample.HewittTelophase.not_semiregularSpace
theorem fact36HXMJ5KOVWS : ¬(RegularSpace TopologyByExample.HewittTelophase) :=
  propLogicHSOW4744KAQM _ _ fact3FP2U6523XWK (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HewittTelophase)))
theorem factDYACUJZKQS4P : ¬(CompletelyRegularSpace TopologyByExample.HewittTelophase) :=
  propLogicHSOW4744KAQM _ _ fact36HXMJ5KOVWS (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HewittTelophase)))
theorem factM2CFHBH7EVQC : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.stronglyConnectedSpace
theorem factXJF2V5VZZYOH : PreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogicOVQ5B3QYRHE2 _ _ factM2CFHBH7EVQC (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTelophase)))
theorem factLAMVM4EAYRNY : ¬(DiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogicHSOW4744KAQM _ _ factFNAGYI555DTT (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.HewittTelophase)))
theorem factMLFNRNM5W3MV : ¬(Subsingleton TopologyByExample.HewittTelophase) :=
  propLogicBTI3WTX5LYSO _ _ factCC545LIVETYH (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem factYYHBOXC5XSTS : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTelophase) :=
  propLogicNXLAYIACK4BU _ _ _ factM2CFHBH7EVQC factMLFNRNM5W3MV (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTelophase)))
theorem fact56SOLZ2YDOKR : T1Space TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition5EOLXIYGNFUU : Nonempty TopologyByExample.HewittTelophase := by
  have h2222 : Nonempty TopologyByExample.HewittTelophase := inferInstance
  exact h2222
theorem factQDAO4GVISSCO : TopologyByExample.HasClosedPoint TopologyByExample.HewittTelophase :=
  have _h2223 : Nonempty TopologyByExample.HewittTelophase := condition5EOLXIYGNFUU
  propLogicOVQ5B3QYRHE2 _ _ fact56SOLZ2YDOKR (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTelophase)))
theorem factG6AHZGQK5TGA : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittTelophase) := TopologyByExample.HewittTelophase.not_hasCountableDispersionSet
theorem factZLYQXZ2NJBXE : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.locallyArcConnectedSpace
theorem factB67T7LEBIIZA : ¬(IndiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogic4UB2S7LKD7V7 _ _ _ factZLYQXZ2NJBXE factCC545LIVETYH (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem factBZLRTUYWFH6Y : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.HewittTelophase) := TopologyByExample.EmbeddedDoubleLimits.telophase
theorem factYT5Z6HE62EOR : ¬(TopologyByExample.KCSpace TopologyByExample.HewittTelophase) :=
  propLogicHSOW4744KAQM _ _ factBZLRTUYWFH6Y (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.HewittTelophase)))
theorem factNADJJJHOBIJG : LocallyPathConnectedSpace TopologyByExample.HewittTelophase :=
  propLogic2ONNXVYZFURY _ _ factZLYQXZ2NJBXE (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem factG76FZ2O53YFO : LocallyConnectedSpace TopologyByExample.HewittTelophase :=
  propLogicOVQ5B3QYRHE2 _ _ factNADJJJHOBIJG (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact6WJSCN2JE5AF : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogicVXPYTCAQVOBL _ _ _ factXJF2V5VZZYOH factNADJJJHOBIJG (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem factMDR63VVVFZIJ : ¬(PerfectlyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogicBTI3WTX5LYSO _ _ factM62KGYNAV232 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem factMOWSCYPNJFM4 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogicBTI3WTX5LYSO _ _ factG6AHZGQK5TGA (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HewittTelophase)))
theorem factR6PARTZAAPGG : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTelophase) :=
  propLogicPO62FX7M2V75 _ _ _ fact56SOLZ2YDOKR factMOWSCYPNJFM4 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTelophase)))
theorem factVO4YH4ZPAHLM : T0Space TopologyByExample.HewittTelophase :=
  propLogicOVQ5B3QYRHE2 _ _ fact56SOLZ2YDOKR (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTelophase)))
theorem factPXHUHAVVQO3K : ¬(T2Space TopologyByExample.HewittTelophase) :=
  propLogicBTI3WTX5LYSO _ _ factYT5Z6HE62EOR (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.HewittTelophase)))
theorem factO4JMXT22PTOL : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factNADJJJHOBIJG factLAMVM4EAYRNY (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittTelophase)))
theorem factVHUOYFS43G67 : ¬(TotallySeparatedSpace TopologyByExample.HewittTelophase) :=
  propLogicBTI3WTX5LYSO _ _ factMOWSCYPNJFM4 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HewittTelophase)))
theorem factNICHGOE6JZVW : ¬(T25Space TopologyByExample.HewittTelophase) :=
  propLogicBTI3WTX5LYSO _ _ factPXHUHAVVQO3K (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTelophase)))
theorem factA2KBGE4ZMVTG : ¬(ZeroDimensionalSpace TopologyByExample.HewittTelophase) :=
  propLogic35ABAMOZBBM3 _ _ _ factXJF2V5VZZYOH factB67T7LEBIIZA (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact5IA6FGMHXXST : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.totallyPathDisconnectedSpace
theorem fact44XSCJEQW2IL : ¬(Subsingleton TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_subsingleton
theorem factPHG6X24JBEOX : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicNDFIW4KYMVYV _ _ _ fact5IA6FGMHXXST fact44XSCJEQW2IL (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact5LRG3CHWSLZB : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicHSOW4744KAQM _ _ factPHG6X24JBEOX (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factUOGNJKUEW3PB : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.HewittTPDRudinBernstein.Space)) := TopologyByExample.Theorems.MediumCluster9MainClosures.hewittTPDRudinBernstein_not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionSB7N5L6CWI2M : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := by
  have h2258 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := inferInstance
  exact h2258
theorem factH5N4LIW2SH4V : ¬(BaireSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  have _h2259 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := conditionSB7N5L6CWI2M
  propLogicHSOW4744KAQM _ _ factUOGNJKUEW3PB (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factLUY5AZUW4QOA : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_countablyMetacompactSpace
theorem factQBCTA4OUYI4J : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicBTI3WTX5LYSO _ _ factLUY5AZUW4QOA (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factGJGKHPWCU43V : ¬(CountablyCompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicHSOW4744KAQM _ _ factQBCTA4OUYI4J (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factXF2DKCQ7WWHA : ¬(CompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicHSOW4744KAQM _ _ factGJGKHPWCU43V (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factYX4L2325RLZC : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicBTI3WTX5LYSO _ _ factH5N4LIW2SH4V (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factY23UCU5SSE3L : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.stronglyConnectedSpace
theorem factSPFCOC624U47 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicBTI3WTX5LYSO _ _ factPHG6X24JBEOX (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factWJJP3WO4X5XS : ¬(NormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factY23UCU5SSE3L factSPFCOC624U47 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factYTVAWFCVJM2G : ¬(CompletelyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicHSOW4744KAQM _ _ factWJJP3WO4X5XS (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factMCPLK2HDG5O6 : T1Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact5IA6FGMHXXST (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factFX5TV7N4QDKR : T0Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factMCPLK2HDG5O6 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factFYZOTUFUHAVL : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factY23UCU5SSE3L fact44XSCJEQW2IL (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factPM7S3AETF5RR : ¬(CompletelyRegularSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factFX5TV7N4QDKR factFYZOTUFUHAVL (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factRYOXKVNO6QYI : PreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factY23UCU5SSE3L (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factRDHO6NVA6K7R : ¬(DiscreteTopology TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factRYOXKVNO6QYI fact44XSCJEQW2IL (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factTW72CHZKW4YZ : TopologyByExample.HasClosedPoint TopologyByExample.HewittTPDRudinBernstein.Space :=
  have _h2288 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := conditionSB7N5L6CWI2M
  propLogicOVQ5B3QYRHE2 _ _ factMCPLK2HDG5O6 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact3VAJZAL4X6XU : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.Theorems.MediumCluster9MainClosures.hewittTPDRudinBernstein_not_hasCountableDispersionSet
theorem fact2VKEFE3Z6KAC : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3VAJZAL4X6XU (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factYAHIH5P3IQQX : ¬(LocallyPathConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factRYOXKVNO6QYI factPHG6X24JBEOX (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factTL7JCWJH2FD4 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicHSOW4744KAQM _ _ factYAHIH5P3IQQX (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factEPPYW6X3T5IT : LocallyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.locallyConnectedSpace
theorem factOTV2CSRQTGCG : ¬(PerfectlyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicBTI3WTX5LYSO _ _ factQBCTA4OUYI4J (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factNPLGFTNLTTUN : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicHSOW4744KAQM _ _ factOTV2CSRQTGCG (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact32L4X6SCWMZA : ¬(ParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicBTI3WTX5LYSO _ _ factQBCTA4OUYI4J (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factT5WPHBO4WDDB : RegularSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.regularSpace
theorem factA6R33RS7GOEX : R1Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factT5WPHBO4WDDB (fun _ ↦ «conditional_rule.regular-implies-r1» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factNZAUZB2RTIF7 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact3VAJZAL4X6XU (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factNWEMP4NDGBBH : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factMCPLK2HDG5O6 factNZAUZB2RTIF7 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factY7JRYGOWP5JM : T2Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factA6R33RS7GOEX factFX5TV7N4QDKR (fun _ _ ↦ «conditional_rule.r1-t0-implies-t2» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factIDXYPZ5L2QJB : ¬(TotallySeparatedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicBTI3WTX5LYSO _ _ factNZAUZB2RTIF7 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factH44ZFNIVTMNA : T25Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factFX5TV7N4QDKR factT5WPHBO4WDDB (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factK7QXSXBBXISP : ¬(ZeroDimensionalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factFX5TV7N4QDKR factIDXYPZ5L2QJB (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact3ZTNR4JV77B5 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicZF4HGXHHD7OD _ _ _ factWLXEYVK4DA6V factGZFKLNOE3DFF («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factAXFPGOML5F5C : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicZF4HGXHHD7OD _ _ _ factWLXEYVK4DA6V fact7VJWRKBREGY6 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factL47UGKSEXYWV : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogicH7TRD26YR7U4 _ _ factWLXEYVK4DA6V («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factIUZ2TDZJ3CAD : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogicBTI3WTX5LYSO _ _ factL47UGKSEXYWV (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact7BZG6FTWFTRI : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogicBTI3WTX5LYSO _ _ factIUZ2TDZJ3CAD (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem fact542WD5L4FLRC : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogicBTI3WTX5LYSO _ _ fact7BZG6FTWFTRI (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem factJSAII7HP5SUH : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogicHSOW4744KAQM _ _ fact542WD5L4FLRC (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem factVMTPXNYXGBQZ : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ factWLXEYVK4DA6V factQPWFS6TDLV5P («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factSDIKFMDGZ525 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogicHSOW4744KAQM _ _ fact7BZG6FTWFTRI (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))))
theorem factJ57VVVPASWUS : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ factWLXEYVK4DA6V factNO6NOUCW5437 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factVGQJ7UST62UH : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ factWLXEYVK4DA6V fact6AVYWI3SI6JE («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factZXE2WTEJLDP4 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogicH7TRD26YR7U4 _ _ factWLXEYVK4DA6V («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factWFPPXT7J7CRK : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicYLCJD2M3SVOD _ _ _ fact4H2FQ5KGCQMP factL5D4URFTI5Y3 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact4U63PMKVL32X : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicQA3ETDHLA3MO _ _ fact4H2FQ5KGCQMP («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factOAMSHO4GYTKV : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicYLCJD2M3SVOD _ _ _ fact4H2FQ5KGCQMP factG64YANNQ57TE («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factOAFWJNHCQ3TP : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4H2FQ5KGCQMP factWIQBXNCCLGPZ («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factWHRHWSNG7YRO : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicJWLSDYAZJ74T _ _ _ fact4H2FQ5KGCQMP fact3QADXKWAHMAH («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factT3WJKGDJ4AOS : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicPO62FX7M2V75 _ _ _ factOAFWJNHCQ3TP factWHRHWSNG7YRO (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))))
theorem fact2ZXPNS2T6PDO : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4H2FQ5KGCQMP factQCXEQVO5U7D2 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact3IPPBQ2G3SXO : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4H2FQ5KGCQMP fact5TN47QZXYCIP («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factWRC4BB46XWFA : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4H2FQ5KGCQMP fact67C6BYTL3GAA («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factKVTHKCCZTLBL : ¬(WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicJWLSDYAZJ74T _ _ _ fact4H2FQ5KGCQMP fact4E3QUMK3DCVK («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact443ZSK6WR5A2 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicHSOW4744KAQM _ _ factKVTHKCCZTLBL (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))))
theorem factSC7QA46RAPQI : ¬(FirstCountableTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicYLCJD2M3SVOD _ _ _ fact4H2FQ5KGCQMP factXRWXE6UKYGDV («conditional_rule.indiscrete-loop-blowup-first-countable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factKIHC36GAX2YU : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicH7TRD26YR7U4 _ _ fact4H2FQ5KGCQMP («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factRSYKXQK2OAME : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factKIHC36GAX2YU (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))))
theorem fact3IPWDZ33Y2JO : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factRSYKXQK2OAME (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))))
theorem factXBRFAHAY3AIU : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicBTI3WTX5LYSO _ _ fact3IPWDZ33Y2JO (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))))
theorem factTQAXOGXKCNZD : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicHSOW4744KAQM _ _ factXBRFAHAY3AIU (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))))
theorem factSNEOS7WTOGVD : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicBTI3WTX5LYSO _ _ fact4U63PMKVL32X (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))))
theorem factSFAFNSHKGNFM : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicH7TRD26YR7U4 _ _ fact4H2FQ5KGCQMP («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factAK5RJSBBLVAV : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factSC7QA46RAPQI (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))))
theorem factK4ZZYYQCZQXB : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4H2FQ5KGCQMP fact6MR7Z3FUZAEK («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factKBXS3VQDPZ5Q : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicJWLSDYAZJ74T _ _ _ fact4H2FQ5KGCQMP factUXVPN7IOC3LT («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factIDDMVXTPBLJ7 : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicJWLSDYAZJ74T _ _ _ fact4H2FQ5KGCQMP factE77HRVWZZSH3 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factFMMIFW5JOSIS : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicHSOW4744KAQM _ _ factKIHC36GAX2YU (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))))
theorem factVHUY2Q3IIV47 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicH7TRD26YR7U4 _ _ fact4H2FQ5KGCQMP («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factAS56CFUXH7O6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicH7TRD26YR7U4 _ _ fact4H2FQ5KGCQMP («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factH4D44ABH736K : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicHSOW4744KAQM _ _ factAS56CFUXH7O6 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))))
theorem factK7VMZTVGH54C : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factH4D44ABH736K (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))))
theorem fact3U363PAYJDSE : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicH7TRD26YR7U4 _ _ fact4H2FQ5KGCQMP («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factKMAPDREUD2A7 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))) :=
  propLogicJWLSDYAZJ74T _ _ _ factQMVBRGX3G7DZ factBYQNVQCHXNCG («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact7LK6RLBKE7F2 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))) :=
  propLogicHSOW4744KAQM _ _ factKMAPDREUD2A7 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))))
theorem fact5DHF7T7VQAYM : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))) :=
  propLogicHSOW4744KAQM _ _ fact7LK6RLBKE7F2 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))))
theorem fact2B6QNKPRGAVT : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar)) :=
  propLogicZF4HGXHHD7OD _ _ _ factQMVBRGX3G7DZ factRTBRELEV4TKA («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.CompactUncountableStar)))
theorem factAKNPZGL5OS53 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar)) :=
  propLogicZF4HGXHHD7OD _ _ _ factQMVBRGX3G7DZ factLHDCEHZLYXEE («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.CompactUncountableStar)))
theorem factCFY72A5LIRCU : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar)) :=
  propLogicZF4HGXHHD7OD _ _ _ factQMVBRGX3G7DZ fact3CRI5VHAKRGE («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact4CX6BW2QOVBO : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))) :=
  propLogicH7TRD26YR7U4 _ _ factQMVBRGX3G7DZ («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.CompactUncountableStar)))
theorem factKUPLCUPFO42Q : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))) :=
  propLogicHSOW4744KAQM _ _ fact4CX6BW2QOVBO (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))))
theorem factVTAPH7MHJBFJ : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ factQMVBRGX3G7DZ fact3GR2DUYXE3EX («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.CompactUncountableStar)))
theorem factA4G3SWRVU5D5 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))) :=
  propLogicH7TRD26YR7U4 _ _ factQMVBRGX3G7DZ («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.CompactUncountableStar)))
theorem factHZRRYM62MTAD : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factVTAPH7MHJBFJ factA4G3SWRVU5D5 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))))
theorem factFY6UFQAE4K6Y : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))) :=
  propLogicBTI3WTX5LYSO _ _ factHZRRYM62MTAD (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))))
theorem fact5AV2FPEINEBK : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))) :=
  propLogicHSOW4744KAQM _ _ factFY6UFQAE4K6Y (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))))
theorem fact7TN6ZAJPD3OJ : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ factQMVBRGX3G7DZ factJFZCZMPDBQZA («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.CompactUncountableStar)))
theorem factAWJO7EJFNEMA : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ factQMVBRGX3G7DZ fact3NEE4XPFMEOY («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.CompactUncountableStar)))
theorem factQML7GGFA6SXL : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ factQMVBRGX3G7DZ factGO6HEZ6ULHUS («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.CompactUncountableStar)))
theorem fact4FLUCBJK3SDF : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ factQMVBRGX3G7DZ factIBYA2PWUVJB5 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.CompactUncountableStar)))
theorem factCUSHNH7I6CJL : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))) :=
  propLogicH7TRD26YR7U4 _ _ factQMVBRGX3G7DZ («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.CompactUncountableStar)))
theorem factVL7NWOXGNZHQ : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))) :=
  propLogicHSOW4744KAQM _ _ factCUSHNH7I6CJL (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))))
theorem factHOBVOBC5WYNT : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))) :=
  propLogicBTI3WTX5LYSO _ _ factCUSHNH7I6CJL (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))))
theorem factHJQG6SQNO5FC : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))) :=
  propLogicH7TRD26YR7U4 _ _ factQMVBRGX3G7DZ («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.CompactUncountableStar)))
theorem factHVPASLPPWYUL : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))) :=
  propLogicHSOW4744KAQM _ _ factHJQG6SQNO5FC (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))))
theorem factH36QUYUBTKVI : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))) :=
  propLogicBTI3WTX5LYSO _ _ factHZRRYM62MTAD (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.CompactUncountableStar))))
theorem fact5KFGZVVQM423 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem factQKN6HWIG6LPZ : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionH56IVW4W6B67 : Nonempty TopologyByExample.IntegerBroom := by
  have h2446 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h2446
theorem factRJKTXSON5M4K : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h2447 : Nonempty TopologyByExample.IntegerBroom := conditionH56IVW4W6B67
  propLogicB6XQEAJICZUX _ _ _ fact5KFGZVVQM423 factQKN6HWIG6LPZ (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem factNBBRTPIQ6KJO : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogicQA3ETDHLA3MO _ _ factRJKTXSON5M4K («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem factH6Y5O4SYWFZH : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogicO42LYDPA36XR _ _ _ factRJKTXSON5M4K fact5KFGZVVQM423 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.IntegerBroom)))
theorem factXEDCRI6VOWNG : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem factKJKAKSOFRLCE : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogicTNWLQHQCYHKG _ _ _ factRJKTXSON5M4K factXEDCRI6VOWNG («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem factKZC5DI2ZV2IT : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem factCJGDP2YYROGD : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogicHSOW4744KAQM _ _ factKZC5DI2ZV2IT (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem factZJFIW5O3KRGC : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogicHSOW4744KAQM _ _ factCJGDP2YYROGD (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem factLFEFUOY26JEJ : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogicTNWLQHQCYHKG _ _ _ factRJKTXSON5M4K factZJFIW5O3KRGC («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.IntegerBroom)))
theorem factG2UVARFT73VQ : TopologyByExample.HasCutPoint TopologyByExample.IntegerBroom := TopologyByExample.CutMore.integerBroom
theorem factBD7ZGYDDKLHC : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogicOVQ5B3QYRHE2 _ _ factG2UVARFT73VQ (fun _ ↦ «conditional_rule.has-cut-point-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem factIKXSMXFIOKV7 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogicO42LYDPA36XR _ _ _ factRJKTXSON5M4K factBD7ZGYDDKLHC («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact4NT5DXDKBFKU : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2ONNXVYZFURY _ _ fact5KFGZVVQM423 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact2VYYHJHL4JQX : TopologyByExample.CountablyParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2ONNXVYZFURY _ _ fact4NT5DXDKBFKU (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact2TWQXNRAUH4M : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom :=
  propLogicOVQ5B3QYRHE2 _ _ fact2VYYHJHL4JQX (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem factHF4VBI4HQ2FP : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogicO42LYDPA36XR _ _ _ factRJKTXSON5M4K fact2TWQXNRAUH4M («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem factZ2KDQSZ3C6UG : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2ONNXVYZFURY _ _ fact5KFGZVVQM423 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact7EDUFTWAQAKB : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic4OFN7ABRPNTA _ _ _ factRJKTXSON5M4K factZ2KDQSZ3C6UG («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
theorem factCOYTHOX6246D : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogicCBRXN5RBVDRF _ _ _ factRJKTXSON5M4K factCJGDP2YYROGD («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.IntegerBroom)))
theorem factT4ZVXKCDAP34 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact7EDUFTWAQAKB factCOYTHOX6246D (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem factXIG4DRZCZYTX : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogicBTI3WTX5LYSO _ _ factT4ZVXKCDAP34 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem factXXH7UIBVOOIB : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogicHSOW4744KAQM _ _ factXIG4DRZCZYTX (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem fact7YRFZX24CYDQ : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
theorem factOK7OF4ILOSNP : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogicBTI3WTX5LYSO _ _ factNBBRTPIQ6KJO (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem factYSAYGMENHZW4 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact5C7YTFDEYDAA : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogicCBRXN5RBVDRF _ _ _ factRJKTXSON5M4K factYSAYGMENHZW4 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem factF3M57J7SJDM2 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem factBFX6KELDUTGD : NormalSpace TopologyByExample.IntegerBroom :=
  propLogicOVQ5B3QYRHE2 _ _ factF3M57J7SJDM2 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem factBHZ4ARXTOJTF : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic4OFN7ABRPNTA _ _ _ factRJKTXSON5M4K factBFX6KELDUTGD («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.IntegerBroom)))
theorem factXRQU7JAOWIVG : ParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2ONNXVYZFURY _ _ fact5KFGZVVQM423 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact6EWA3LFOVEWE : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom)) :=
  propLogic4OFN7ABRPNTA _ _ _ factRJKTXSON5M4K factXRQU7JAOWIVG («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem factFP3O4QRA7HMY : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogicH7TRD26YR7U4 _ _ factRJKTXSON5M4K («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.IntegerBroom)))
theorem fact2SPOXSNIP6MI : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))) :=
  propLogicBTI3WTX5LYSO _ _ factFP3O4QRA7HMY (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.IntegerBroom))))
theorem factDIAN5KLJY6EM : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factHRVL7DIBQ5TE : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2507 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h2506 : T2Space TopologyByExample.OpenLongRay := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) factDIAN5KLJY6EM h2507
    exact h2506
theorem factUNCEYRTH5C7K : T1Space TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factHRVL7DIBQ5TE (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTMWPOO24U676 : Nonempty TopologyByExample.OpenLongRay := by
  have h2509 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h2509
theorem factCQ32UEHTP5IS : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h2510 : Nonempty TopologyByExample.OpenLongRay := conditionTMWPOO24U676
  propLogicOVQ5B3QYRHE2 _ _ factUNCEYRTH5C7K (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact4OMAANSW3OAS : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicQM2ZADIZB74N _ _ factCQ32UEHTP5IS («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem factWGKSDANLMGOW : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem factWRRRQY2I3KF5 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS factWGKSDANLMGOW («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factCEHHNJLR3KCO : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicQA3ETDHLA3MO _ _ fact4OMAANSW3OAS («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact7YDBE7P2X2UL : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem factRVJSGMQQN4RC : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS fact7YDBE7P2X2UL («conditional_rule.indiscrete-loop-blowup-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factUIGN5N52DQY5 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact5OH7XDHH7HDX : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4OMAANSW3OAS factUIGN5N52DQY5 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factH3NIB7BW3ZA7 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact2XXWUCVBBJFK : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicJWLSDYAZJ74T _ _ _ fact4OMAANSW3OAS factH3NIB7BW3ZA7 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factEJPTCCPYXRDT : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicPO62FX7M2V75 _ _ _ fact5OH7XDHH7HDX fact2XXWUCVBBJFK (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factVK35K63J6UJA : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2529 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h2528 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) factDIAN5KLJY6EM h2529
    exact h2528
theorem factSSSCJYWGMKME : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem factO6TREBAM5TBR : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicZ5XGN2NQFVB3 _ _ _ _ factVK35K63J6UJA factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
theorem factFYLAQIMG7VKJ : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS factO6TREBAM5TBR («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factHC6YSM6DSQLD : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicXNMFIWURJSDA _ _ _ _ factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem factDN3EZNTAYBTQ : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS factHC6YSM6DSQLD («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factI4UP2RVT34DS : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem factDN735ZKS3CKJ : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogicHSOW4744KAQM _ _ factI4UP2RVT34DS (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem factRUQ65EJIT5I4 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem factXDMCQXA3HQ2V : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factRUQ65EJIT5I4 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact2IA6JFPZ7FDZ : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicCKJA4JJI635J _ _ _ factDN735ZKS3CKJ factXDMCQXA3HQ2V («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem factUSCZ2U74VLUZ : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS fact2IA6JFPZ7FDZ («conditional_rule.indiscrete-loop-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factNBFTPUHCT7ZT : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2ONNXVYZFURY _ _ fact7YDBE7P2X2UL (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factGOYQBHWJRLNA : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2ONNXVYZFURY _ _ factNBFTPUHCT7ZT (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factGBZNOZHAGBHU : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicOVQ5B3QYRHE2 _ _ factGOYQBHWJRLNA (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact7QAJD3RWTPM3 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS factGBZNOZHAGBHU («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factJ4PFBUJ4IHQO : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicH7TRD26YR7U4 _ _ fact4OMAANSW3OAS («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact7SSHTSDNAXWS : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicHSOW4744KAQM _ _ factJ4PFBUJ4IHQO (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem factUXEV74UJBRGG : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicH7TRD26YR7U4 _ _ fact4OMAANSW3OAS («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact3IHHHRDMXPWF : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicBTI3WTX5LYSO _ _ factUXEV74UJBRGG (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem factXO7PHQHKLLHD : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicBTI3WTX5LYSO _ _ fact3IHHHRDMXPWF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem factZEWADAJWNMSV : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicBTI3WTX5LYSO _ _ factXO7PHQHKLLHD (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem factLZ4C4YD377QW : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicHSOW4744KAQM _ _ factZEWADAJWNMSV (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem factD3L5GTS2OTLL : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicH7TRD26YR7U4 _ _ fact4OMAANSW3OAS («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factURYUGZEBB5WS : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem factYQVTORCW4FSN : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factURYUGZEBB5WS («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem factSYOUJFEPE4HD : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicJWLSDYAZJ74T _ _ _ fact4OMAANSW3OAS factYQVTORCW4FSN («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factLNAZCTJUKHKN : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicHSOW4744KAQM _ _ factSYOUJFEPE4HD (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem factASRQAAJEBGOD : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicXNMFIWURJSDA _ _ _ _ factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem factMYPWCMRCO3HB : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4OMAANSW3OAS factASRQAAJEBGOD («conditional_rule.indiscrete-loop-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact4NBKHHHBMSJW : ParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2ONNXVYZFURY _ _ fact7YDBE7P2X2UL (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factNMA4SVVC53H4 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4OMAANSW3OAS fact4NBKHHHBMSJW («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factJJAHMHBDU2H3 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2ONNXVYZFURY _ _ factWGKSDANLMGOW (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factA37ZN5PNX5YZ : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4OMAANSW3OAS factJJAHMHBDU2H3 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factSTEML7USLYJU : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicXNMFIWURJSDA _ _ _ _ factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem factJS2BGJYAWOT4 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4OMAANSW3OAS factSTEML7USLYJU («conditional_rule.indiscrete-loop-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factBWZDUTTGCTZO : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicHSOW4744KAQM _ _ factUXEV74UJBRGG (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem factQTDNZG66PAX4 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicH7TRD26YR7U4 _ _ fact4OMAANSW3OAS («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factFI4XQS6APR7Z : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicH7TRD26YR7U4 _ _ fact4OMAANSW3OAS («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factY5Z5RIEC2QNQ : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicHSOW4744KAQM _ _ factFI4XQS6APR7Z (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact6M7623FA67CJ : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicBTI3WTX5LYSO _ _ factY5Z5RIEC2QNQ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem factPP3I6AQXUL7Q : TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.pathless-cone-has-closed-point» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factYW4MVEOXA7SG : T2Space TopologyByExample.RudinBernsteinSpace := inferInstance
theorem factHZKIOOMRI5IH : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_countablyMetacompactSpace
theorem factPZ4LGK7JVS55 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factHZKIOOMRI5IH (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factVOUXTGVXBJDK : ¬(SigmaCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic4UB2S7LKD7V7 _ _ _ factYW4MVEOXA7SG factPZ4LGK7JVS55 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factRH4RO4I7DLXT : ¬(CompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factVOUXTGVXBJDK (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factQI6WKDDEE5QJ : ¬(CompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic65OWCPMFE6TS _ _ factRH4RO4I7DLXT («conditional_rule.pathless-cone-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factCQTKD5CZA7TX : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicTNWLQHQCYHKG _ _ _ factPP3I6AQXUL7Q factQI6WKDDEE5QJ («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factBBDH2276HRUJ : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem factPGOOSACF7LWU : LocallyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogicQM2ZADIZB74N _ _ factBBDH2276HRUJ («conditional_rule.pathless-cone-locally-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factCCKQJELCGLXE : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic4OFN7ABRPNTA _ _ _ factPP3I6AQXUL7Q factPGOOSACF7LWU («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factOKADEIJXRYAT : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem factPBETOZ2XGDHF : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogicOVQ5B3QYRHE2 _ _ factOKADEIJXRYAT (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factHOJYLD4XNYUB : ¬(WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogicAHLBXSEGHYIE _ _ factRH4RO4I7DLXT («conditional_rule.pathless-cone-weakly-locally-compact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factYPKHMU33D537 : ¬(DiscreteTopology (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogicHSOW4744KAQM _ _ factHOJYLD4XNYUB (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factCY5TKCCXE5HE : ¬(LocallyPathConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic7P4VMALEVM6E _ _ _ factPBETOZ2XGDHF factYPKHMU33D537 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factN4E6ZLGI5A4V : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicCBRXN5RBVDRF _ _ _ factPP3I6AQXUL7Q factCY5TKCCXE5HE («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factVAARXPYFET6J : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicPO62FX7M2V75 _ _ _ factCCKQJELCGLXE factN4E6ZLGI5A4V (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))))
theorem factML3ISSHKDDBX : ¬(CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_completelyNormalSpace
theorem factVUINTDTKDOB2 : ¬(CompletelyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogicFMFBO3QBI4TO _ _ factML3ISSHKDDBX («conditional_rule.pathless-cone-completely-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factT67PGNE3YL3X : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicTNWLQHQCYHKG _ _ _ factPP3I6AQXUL7Q factVUINTDTKDOB2 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factJKNNWEKGDCNL : NormalSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem factPGDFDS2ZSCS4 : T1Space TopologyByExample.RudinBernsteinSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factYW4MVEOXA7SG (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factAU6SLRJD3DJ7 : R0Space TopologyByExample.RudinBernsteinSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factPGDFDS2ZSCS4 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factYQZQCCLR3XWX : CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogicNA4FZDH3CX7X _ _ _ factJKNNWEKGDCNL factAU6SLRJD3DJ7 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factEFFZACCMXG7R : CompletelyRegularSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogicOVQ5B3QYRHE2 _ _ factYQZQCCLR3XWX (fun _ ↦ «conditional_rule.pathless-cone-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factMPLDVNG4DTDO : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogicO42LYDPA36XR _ _ _ factPP3I6AQXUL7Q factEFFZACCMXG7R («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factAAZNWRF36SAY : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogicFMFBO3QBI4TO _ _ factHZKIOOMRI5IH («conditional_rule.pathless-cone-countably-metacompact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factO6RYC6JXE2UC : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicTNWLQHQCYHKG _ _ _ factPP3I6AQXUL7Q factAAZNWRF36SAY («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factYUJRGA5OFP2M : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicH7TRD26YR7U4 _ _ factPP3I6AQXUL7Q («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factWIHAJJXCEGDM : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicBTI3WTX5LYSO _ _ factYUJRGA5OFP2M (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))))
theorem factNKXSE2RJJ5C2 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicBTI3WTX5LYSO _ _ factWIHAJJXCEGDM (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))))
theorem factH6X4PDT6TNN6 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicBTI3WTX5LYSO _ _ factNKXSE2RJJ5C2 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))))
theorem factUPYETM2GA6GN : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicHSOW4744KAQM _ _ factH6X4PDT6TNN6 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))))
theorem factAERRPRSETPAD : ¬(PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factML3ISSHKDDBX (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factFKLASC46LOCU : ¬(PerfectlyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogicFMFBO3QBI4TO _ _ factAERRPRSETPAD («conditional_rule.pathless-cone-perfectly-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factGOINWW5YM5XY : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicCBRXN5RBVDRF _ _ _ factPP3I6AQXUL7Q factFKLASC46LOCU («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factI774MNMWVN4I : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicHSOW4744KAQM _ _ factGOINWW5YM5XY (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))))
theorem factSKXJXMRU2V6K : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factHZKIOOMRI5IH (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factTEC4FZGPU5CD : ¬(NormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogicAHLBXSEGHYIE _ _ factSKXJXMRU2V6K («conditional_rule.pathless-cone-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factK5EWSG3Y5L4T : ¬(NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicCBRXN5RBVDRF _ _ _ factPP3I6AQXUL7Q factTEC4FZGPU5CD («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factX5PECQPP7UKX : ¬(ParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factSKXJXMRU2V6K (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factBYB6QWPO34FH : ¬(ParacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic65OWCPMFE6TS _ _ factX5PECQPP7UKX («conditional_rule.pathless-cone-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factHIYPC6SQ3WQK : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicCBRXN5RBVDRF _ _ _ factPP3I6AQXUL7Q factBYB6QWPO34FH («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factZGJJ4TIS7EMZ : TopologyByExample.PseudonormalSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic2ONNXVYZFURY _ _ factJKNNWEKGDCNL (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factZJZV5GJEBBNX : RegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogicILAKSUV5ZV37 _ _ _ factPGDFDS2ZSCS4 factZGJJ4TIS7EMZ (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factXTZYJZSLDW65 : RegularSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogicSEI325XUY5XD _ _ factZJZV5GJEBBNX («conditional_rule.pathless-cone-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factWHG2LONY4442 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic4OFN7ABRPNTA _ _ _ factPP3I6AQXUL7Q factXTZYJZSLDW65 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factENO5UV6IIRBU : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem factJ6EHVTCYPADI : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem factTNFIAOS2JDZE : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factJ6EHVTCYPADI (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionDW2T4QC2A2FD : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2688 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2688
theorem factU3FGAAM2EVRV : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h2689 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  propLogicB6XQEAJICZUX _ _ _ factENO5UV6IIRBU factTNFIAOS2JDZE (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem factNGRR3CIVCYTU : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros)) :=
  propLogicO42LYDPA36XR _ _ _ factU3FGAAM2EVRV factENO5UV6IIRBU («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factPE7SUTDVBPIZ : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem factMUVOSMEU7LUS : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factPE7SUTDVBPIZ (fun _ ↦ «conditional_rule.regular-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem factM5YDRWDQNYPZ : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicCBRXN5RBVDRF _ _ _ factU3FGAAM2EVRV factMUVOSMEU7LUS («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem factIUGBJFJTK3Y6 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicHSOW4744KAQM _ _ factM5YDRWDQNYPZ (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))))
theorem factNFVM66657YFR : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicHSOW4744KAQM _ _ factIUGBJFJTK3Y6 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))))
theorem factE3Z4ELQL5FW5 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact6XLW2JSP6X77 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicTNWLQHQCYHKG _ _ _ factU3FGAAM2EVRV factE3Z4ELQL5FW5 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem factZPTFUVJVNRFD : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogicHSOW4744KAQM _ _ factMUVOSMEU7LUS (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem factZ3RQGKC6HYWN : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicTNWLQHQCYHKG _ _ _ factU3FGAAM2EVRV factZPTFUVJVNRFD («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem factLZ4QVRZFXXHZ : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factENO5UV6IIRBU (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factTTZY753KARGN : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factLZ4QVRZFXXHZ (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factKRXHR7IADK7H : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogicOVQ5B3QYRHE2 _ _ factTTZY753KARGN (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factZT7ZJXSBHV75 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros)) :=
  propLogicO42LYDPA36XR _ _ _ factU3FGAAM2EVRV factKRXHR7IADK7H («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factZMSXUVMNTVKD : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicH7TRD26YR7U4 _ _ factU3FGAAM2EVRV («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact65XLNLCCUNQ2 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicHSOW4744KAQM _ _ factZMSXUVMNTVKD (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))))
theorem factMZ4TB5I7M6OL : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factENO5UV6IIRBU (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factT2LRGWJ7PJ5G : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros)) :=
  propLogic4OFN7ABRPNTA _ _ _ factU3FGAAM2EVRV factMZ4TB5I7M6OL («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factERSD5A765VZI : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogic4UB2S7LKD7V7 _ _ _ factT2LRGWJ7PJ5G factM5YDRWDQNYPZ (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))))
theorem factLJLM7NEB4V7Q : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicBTI3WTX5LYSO _ _ factERSD5A765VZI (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))))
theorem factKPYMPWVQOT2V : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicHSOW4744KAQM _ _ factLJLM7NEB4V7Q (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))))
theorem factN5ZXUN4IY76Q : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicH7TRD26YR7U4 _ _ factU3FGAAM2EVRV («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem factQCQTVTTKAD55 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem factSJEO5F7PJRSF : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factQCQTVTTKAD55 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem factO2PADLIPXPRH : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros)) :=
  propLogic4OFN7ABRPNTA _ _ _ factU3FGAAM2EVRV factSJEO5F7PJRSF («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem factQDIPPLT22LOQ : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem factUCUZUOIRHXTO : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factQDIPPLT22LOQ (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem factNI3PTSM67C77 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros)) :=
  propLogic4OFN7ABRPNTA _ _ _ factU3FGAAM2EVRV factUCUZUOIRHXTO («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem factZVTGEH56H66T : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem factNBQLDTR5TT54 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros)) :=
  propLogic4OFN7ABRPNTA _ _ _ factU3FGAAM2EVRV factZVTGEH56H66T («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem factC7BALMAAUO6E : ParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factENO5UV6IIRBU (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factGWISJEXEJ4VU : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros)) :=
  propLogic4OFN7ABRPNTA _ _ _ factU3FGAAM2EVRV factC7BALMAAUO6E («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factGP662TU3ON75 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factE3Z4ELQL5FW5 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem factZCQZEIS7NJUA : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicCBRXN5RBVDRF _ _ _ factU3FGAAM2EVRV factGP662TU3ON75 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem factFTGPO77QU227 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicH7TRD26YR7U4 _ _ factU3FGAAM2EVRV («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem factJ5WSIB7SW2AS : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicHSOW4744KAQM _ _ factFTGPO77QU227 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))))
theorem factYCTDDOWH644V : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicBTI3WTX5LYSO _ _ factFTGPO77QU227 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))))
theorem factQLFEWIWQB3QS : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicH7TRD26YR7U4 _ _ factU3FGAAM2EVRV («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact5KEXABGCEOZG : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicHSOW4744KAQM _ _ factQLFEWIWQB3QS (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))))
theorem factS2PDSHEJVRW7 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))) :=
  propLogicBTI3WTX5LYSO _ _ factERSD5A765VZI (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.PosetTwoZeros))))
theorem factLPV5FVNZIKZE : T2Space TopologyByExample.RealsContinuumPower := inferInstance
theorem factR5SGEBY5DN74 : T1Space TopologyByExample.RealsContinuumPower :=
  propLogicOVQ5B3QYRHE2 _ _ factLPV5FVNZIKZE (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionASACCEXOSNGS : Nonempty TopologyByExample.RealsContinuumPower := by
  have h2764 : Nonempty TopologyByExample.RealsContinuumPower := inferInstance
  exact h2764
theorem factWCLW334RI4F5 : TopologyByExample.HasClosedPoint TopologyByExample.RealsContinuumPower :=
  have _h2765 : Nonempty TopologyByExample.RealsContinuumPower := conditionASACCEXOSNGS
  propLogicOVQ5B3QYRHE2 _ _ factR5SGEBY5DN74 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RealsContinuumPower)))
theorem factLJWRZ65QAXRN : ¬(WeaklyLocallyCompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_weaklyLocallyCompactSpace
theorem factFXDD4PGIF7W4 : ¬(CompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogicHSOW4744KAQM _ _ factLJWRZ65QAXRN (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem factJQYBQ3JYTVXO : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicTNWLQHQCYHKG _ _ _ factWCLW334RI4F5 factFXDD4PGIF7W4 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem factYYKLIHV5T7OR : ¬(NormalSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_normalSpace
theorem fact3JJXEMZJQWVO : ¬(CompletelyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogicHSOW4744KAQM _ _ factYYKLIHV5T7OR (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact477IYTFZJPQ5 : ¬(PerfectlyNormalSpace TopologyByExample.RealsContinuumPower) :=
  propLogicBTI3WTX5LYSO _ _ fact3JJXEMZJQWVO (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem factLTH4ZQH2WN74 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicCBRXN5RBVDRF _ _ _ factWCLW334RI4F5 fact477IYTFZJPQ5 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem factUZSFPMUFHMHC : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicHSOW4744KAQM _ _ factLTH4ZQH2WN74 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))))
theorem factEX4HVD7JSW7T : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicHSOW4744KAQM _ _ factUZSFPMUFHMHC (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))))
theorem factT5PPJWYBXXSG : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicTNWLQHQCYHKG _ _ _ factWCLW334RI4F5 fact3JJXEMZJQWVO («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem factUIRQZ4PE5JKV : CompletelyRegularSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem factEW5ZSXGIP6MO : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower)) :=
  propLogicO42LYDPA36XR _ _ _ factWCLW334RI4F5 factUIRQZ4PE5JKV («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem factQYT62Q4UNRY4 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_countablyMetacompactSpace
theorem factRB64Y2VZO5FA : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicTNWLQHQCYHKG _ _ _ factWCLW334RI4F5 factQYT62Q4UNRY4 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem factWOKDNNP4OLYS : ¬(WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicCBRXN5RBVDRF _ _ _ factWCLW334RI4F5 factLJWRZ65QAXRN («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem factXVB7H7BLCTD5 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicHSOW4744KAQM _ _ factWOKDNNP4OLYS (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))))
theorem factBIS6YPX2VV6W : LocallyPathConnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem factPNGJWAPWS7SC : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower)) :=
  propLogic4OFN7ABRPNTA _ _ _ factWCLW334RI4F5 factBIS6YPX2VV6W («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact5Z4MWVH2PB44 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicH7TRD26YR7U4 _ _ factWCLW334RI4F5 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem factRFEWCTKV2TK2 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factPNGJWAPWS7SC fact5Z4MWVH2PB44 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))))
theorem factCQGA2CYBIQ7O : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicBTI3WTX5LYSO _ _ factRFEWCTKV2TK2 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))))
theorem fact6YMX3WIEOKXO : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicHSOW4744KAQM _ _ factCQGA2CYBIQ7O (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))))
theorem fact2WHLPXEJRH35 : LocallyConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogicOVQ5B3QYRHE2 _ _ factBIS6YPX2VV6W (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem factOG2JENXUQQZL : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower)) :=
  propLogic4OFN7ABRPNTA _ _ _ factWCLW334RI4F5 fact2WHLPXEJRH35 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem factGTOXXTQB5MGG : ¬(NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicCBRXN5RBVDRF _ _ _ factWCLW334RI4F5 factYYKLIHV5T7OR («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact7G72GSY3MEKY : ¬(ParacompactSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4UB2S7LKD7V7 _ _ _ factLPV5FVNZIKZE factYYKLIHV5T7OR (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RealsContinuumPower)))
theorem factFHWI2D3ANO6K : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicCBRXN5RBVDRF _ _ _ factWCLW334RI4F5 fact7G72GSY3MEKY («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem factFKABEAFB3GBI : RegularSpace TopologyByExample.RealsContinuumPower :=
  propLogic2ONNXVYZFURY _ _ factUIRQZ4PE5JKV (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem factNN7OV6543PLC : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower)) :=
  propLogic4OFN7ABRPNTA _ _ _ factWCLW334RI4F5 factFKABEAFB3GBI («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.RealsContinuumPower)))
theorem factNNF4T365BGRY : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicH7TRD26YR7U4 _ _ factWCLW334RI4F5 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.RealsContinuumPower)))
theorem factZY6AH2N3WI7C : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicHSOW4744KAQM _ _ factNNF4T365BGRY (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))))
theorem factSC4BOGV7H6ZI : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicBTI3WTX5LYSO _ _ factNNF4T365BGRY (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))))
theorem factIF3TUMBPZSVF : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicH7TRD26YR7U4 _ _ factWCLW334RI4F5 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.RealsContinuumPower)))
theorem factWG7T7DYANZGL : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicHSOW4744KAQM _ _ factIF3TUMBPZSVF (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))))
theorem factLFMDCBLXIG34 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicBTI3WTX5LYSO _ _ factRFEWCTKV2TK2 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))))
theorem factRSCDY5SBV2PJ : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RealsContinuumPower))) :=
  propLogicH7TRD26YR7U4 _ _ factWCLW334RI4F5 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.RealsContinuumPower)))
theorem factXSBADUVUOGH4 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact5LSOVOTZAMJQ : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factXSBADUVUOGH4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem factY5URSJBSYOPQ : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factYAKHD3O6Y4ON (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem factETB3AGJRCEGH : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factXSBADUVUOGH4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem factYQVTBJWZBCXC : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factETB3AGJRCEGH (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact5R33JYIVSB3F : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem factMGJ3BVRIXOGX : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic7P4VMALEVM6E _ _ _ fact5R33JYIVSB3F factZ2Z4UDIYFF3A (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem factVLL3ZULPXGKU : NormalSpace (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ fact5R33JYIVSB3F (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem factQDYFDNU37QUA : ParacompactSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factYAKHD3O6Y4ON (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact7DCB53B3TWJP : TopologyByExample.ArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_arc
theorem factKQEZXEH7LJI4 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h2848 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h2848
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h2848
    exact (not_subsingleton X))
theorem factE6N73OUHFS5E : ¬(TopologyByExample.BiconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogicYBXLQPAK6EFF _ _ _ fact7DCB53B3TWJP factKQEZXEH7LJI4 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem factTFOZ7YS34VBD : CompactSpace (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact7ZPB6NGDHRVA : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem factBNTYXUX6IFUG : TopologyByExample.StronglyLocallyHomogeneousSpace (WithTopology (ℝ) ⊤) :=
  propLogic2ONNXVYZFURY _ _ fact7ZPB6NGDHRVA (fun _ ↦ «conditional_rule.indiscrete-implies-strongly-locally-homogeneous» (X := (WithTopology (ℝ) ⊤)))
theorem factTO33OXFQTZE3 : SecondCountableTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem factJKZPHNVZWVEX : TopologicalSpace.SeparableSpace (WithTopology (ℝ) ⊤) :=
  propLogic2ONNXVYZFURY _ _ factTO33OXFQTZE3 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (WithTopology (ℝ) ⊤)))
theorem factW6ICQLBBMYBF : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic35ABAMOZBBM3 _ _ _ fact7ZPB6NGDHRVA factKQEZXEH7LJI4 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem factGGSIFH7JQSBO : ¬(TopologyByExample.CountableDenseHomogeneousSpace (WithTopology (ℝ) ⊤)) :=
  propLogicNXLAYIACK4BU _ _ _ factJKZPHNVZWVEX factW6ICQLBBMYBF (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact5V6RJAA5QUBE : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factBNTYXUX6IFUG factGGSIFH7JQSBO (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (WithTopology (ℝ) ⊤)))
theorem fact3E3Z6NPU5ZLJ : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2ONNXVYZFURY _ _ fact7ZPB6NGDHRVA (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem factQ3G2DPLIEQ4C : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ fact3E3Z6NPU5ZLJ (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact556YVAEIMC6C : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic2ONNXVYZFURY _ _ fact7ZPB6NGDHRVA (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem factB3VZHN5HQSPA : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ fact556YVAEIMC6C (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem factDQ2FBWD2R4MS : PreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ fact7ZPB6NGDHRVA (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology (ℝ) ⊤)))
theorem factUE25LHB5ZNX4 : ¬(Countable (WithTopology (ℝ) ⊤)) := TopologyByExample.IndiscreteCardinality.real_not_countable
theorem factULBVZ2PHFOKE : TopologyByExample.CountablyParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ fact3E3Z6NPU5ZLJ (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem factSQJ6INEGR7DN : TopologyByExample.CountablyMetacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factULBVZ2PHFOKE (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology (ℝ) ⊤)))
theorem factHKDN5IW53XJX : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogicPO62FX7M2V75 _ _ _ fact7ZPB6NGDHRVA factKQEZXEH7LJI4 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem factOFQOH6Q2FO2Y : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ fact7ZPB6NGDHRVA (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact4CLH5L2HNF7X : TopologyByExample.StronglyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2ONNXVYZFURY _ _ factOFQOH6Q2FO2Y (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact7GFNOCC3KFYA : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology (ℝ) ⊤)) :=
  propLogicNXLAYIACK4BU _ _ _ fact4CLH5L2HNF7X factKQEZXEH7LJI4 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact4ZPMDJOWDAF5 : ¬(TopologyByExample.HasCountableDispersionSet (WithTopology (ℝ) ⊤)) := TopologyByExample.FamilyMainClosures.indiscreteReals_not_hasCountableDispersionSet
theorem factCHF522QJVYUJ : ¬(TopologyByExample.HasDispersionPoint (WithTopology (ℝ) ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ fact4ZPMDJOWDAF5 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (WithTopology (ℝ) ⊤)))
theorem fact3PRRWZRZPTFI : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem factPRAF63QVYHSW : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2ONNXVYZFURY _ _ fact3PRRWZRZPTFI (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem factXZ45LQF25G7Q : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factPRAF63QVYHSW (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem factN2E2MZ2VQAHU : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic35ABAMOZBBM3 _ _ _ factOFQOH6Q2FO2Y factKQEZXEH7LJI4 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem factEABRDBMW3ISN : ¬(TopologicalSpace.MetrizableSpace (WithTopology (ℝ) ⊤)) :=
  propLogicHSOW4744KAQM _ _ factN2E2MZ2VQAHU (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem factYC5HOKERACL4 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2ONNXVYZFURY _ _ fact7ZPB6NGDHRVA (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem factUOJH6LV2AN44 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factYC5HOKERACL4 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem factCOHCAXA3QRKV : ParacompactSpace (WithTopology (ℝ) ⊤) :=
  propLogic2ONNXVYZFURY _ _ factTFOZ7YS34VBD (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology (ℝ) ⊤)))
theorem factEU65F7P3QPV2 : TopologyByExample.PathPreconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic2ONNXVYZFURY _ _ fact7DCB53B3TWJP (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem factVWTNGFGJ6J6M : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic2ONNXVYZFURY _ _ factB3VZHN5HQSPA (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem factMHCZGEUMQ2CI : ¬(TopologyByExample.ScatteredSpace (WithTopology (ℝ) ⊤)) :=
  propLogic7P4VMALEVM6E _ _ _ factTO33OXFQTZE3 factUE25LHB5ZNX4 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithTopology (ℝ) ⊤)))
theorem factRDZ2C2IHDCEA : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ factW6ICQLBBMYBF (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem factWRMFQEN26HU6 : ¬(TotallyDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ fact4ZPMDJOWDAF5 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (WithTopology (ℝ) ⊤)))
theorem factXLUUTJE2MKJX : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factPRAF63QVYHSW factHKDN5IW53XJX (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact4F6TRLX3KFJQ : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ factWRMFQEN26HU6 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithTopology (ℝ) ⊤)))
theorem factHFOU7NCXBHIV : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ factN2E2MZ2VQAHU (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem factIWASZU4M4RDP : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicQA3ETDHLA3MO _ _ fact4OMAANSW3OAS («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factBOGUWAXTAPHH : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS factO6TREBAM5TBR («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factBV5Y4RSAJQKX : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS factHC6YSM6DSQLD («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factSJWGFKDRUD4F : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS fact2IA6JFPZ7FDZ («conditional_rule.indiscrete-tail-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factBW3757ONI3XC : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS factGBZNOZHAGBHU («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factNNLZ372LCLH3 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4OMAANSW3OAS factJJAHMHBDU2H3 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factRY7KCAGUWX22 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factNNLZ372LCLH3 factIWASZU4M4RDP (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem factOG2AI7YDBQXA : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicBTI3WTX5LYSO _ _ factRY7KCAGUWX22 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem factD3NRLJKCN6AQ : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicHSOW4744KAQM _ _ factOG2AI7YDBQXA (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem factXPIR7BKJ35PU : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factBAHKYDWMY2YN : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicH7TRD26YR7U4 _ _ fact4OMAANSW3OAS («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factIXKXQE7OOVNO : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicJWLSDYAZJ74T _ _ _ fact4OMAANSW3OAS factH3NIB7BW3ZA7 («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factZF7FLKNBDQSO : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4OMAANSW3OAS factASRQAAJEBGOD («conditional_rule.indiscrete-tail-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factBJJKFKHW4QE4 : ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4OMAANSW3OAS fact4NBKHHHBMSJW («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factSZBBY4PFYEQ5 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicJWLSDYAZJ74T _ _ _ fact4OMAANSW3OAS factYQVTORCW4FSN («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factGCTB2DP6VI6L : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4OMAANSW3OAS factSTEML7USLYJU («conditional_rule.indiscrete-tail-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factNIMIJYGOD2YU : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicH7TRD26YR7U4 _ _ fact4OMAANSW3OAS («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factHPRYVJNNLZPC : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicBTI3WTX5LYSO _ _ factNIMIJYGOD2YU (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact7E4CECTIEM7S : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem factVFBOURKP4OE7 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem factLJUOH6VMLBJH : T0Space TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factVFBOURKP4OE7 (fun _ ↦ «conditional_rule.fixed-point-property-implies-t0» (X := (TopologyByExample.WarsawCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionEZYW4T4Q7QP5 : Nonempty TopologyByExample.WarsawCircle := by
  have h2957 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h2957
theorem factRBWCHZMJBNWN : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h2958 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicB6XQEAJICZUX _ _ _ fact7E4CECTIEM7S factLJUOH6VMLBJH (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem factNSUN6RKUZR5L : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem factKAGAYRYOVDX6 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factNSUN6RKUZR5L (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact2NVIQ2QZQ4XT : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factKAGAYRYOVDX6 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem factWDXD73FBDZGD : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogicOVQ5B3QYRHE2 _ _ fact2NVIQ2QZQ4XT (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem factFP3YLKRHNZD7 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogicO42LYDPA36XR _ _ _ factRBWCHZMJBNWN factWDXD73FBDZGD («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem factV7D2I3YZLPIJ : TopologyByExample.DieudonneCompleteSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factNSUN6RKUZR5L (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.WarsawCircle)))
theorem factFHHHRMQ3MDYR : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factV7D2I3YZLPIJ (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem factKFWVVVOPOCRP : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogicO42LYDPA36XR _ _ _ factRBWCHZMJBNWN factFHHHRMQ3MDYR («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem factSWHPNOLJUO7E : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factVFBOURKP4OE7 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact6BJE5EXF3PLT : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogicO42LYDPA36XR _ _ _ factRBWCHZMJBNWN factSWHPNOLJUO7E («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factGDBLUTVH22DQ : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ fact7E4CECTIEM7S (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem factXZKKEMNMRVRB : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factGDBLUTVH22DQ (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact4ERJ4BBKWJJL : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factXZKKEMNMRVRB (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact6M5PZP7OIVRB : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogicO42LYDPA36XR _ _ _ factRBWCHZMJBNWN fact4ERJ4BBKWJJL («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem factWTWTFZBQYAJ5 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem factDZKCCHTTOHZ6 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogicCBRXN5RBVDRF _ _ _ factRBWCHZMJBNWN factWTWTFZBQYAJ5 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factZFN26NLOFML2 : T2Space TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factKAGAYRYOVDX6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem factXGBO6E7ONQZW : NormalSpace TopologyByExample.WarsawCircle :=
  propLogicB6XQEAJICZUX _ _ _ fact7E4CECTIEM7S factZFN26NLOFML2 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem factIIXCDLUUME4Y : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic4OFN7ABRPNTA _ _ _ factRBWCHZMJBNWN factXGBO6E7ONQZW («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem factZGEOAYCL6LLO : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ fact7E4CECTIEM7S (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem factRFVERKGET63L : ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic4OFN7ABRPNTA _ _ _ factRBWCHZMJBNWN factZGEOAYCL6LLO («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem factJO6OOQ5KKPNR : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem factURPVAAIPVYSX : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factJO6OOQ5KKPNR (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factKTEJS47H5HQE : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic4OFN7ABRPNTA _ _ _ factRBWCHZMJBNWN factURPVAAIPVYSX («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factQTXJMAV4XM6S : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factKAGAYRYOVDX6 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact4EUF7GGGMES7 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic4OFN7ABRPNTA _ _ _ factRBWCHZMJBNWN factQTXJMAV4XM6S («conditional_rule.indiscrete-tail-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem factFLTHYJCNGPKT : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem factNZIFPQ2GJAVX : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_biconnected
theorem factY2WMHQ3KGTL6 : ¬(Subsingleton TopologyByExample.IntegerBroom) :=
  propLogicBTI3WTX5LYSO _ _ factNZIFPQ2GJAVX (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact7RE6M35MQMGJ : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogicNXLAYIACK4BU _ _ _ factFLTHYJCNGPKT factY2WMHQ3KGTL6 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem factGCVK2QPXPYG4 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.IntegerBroom)) := TopologyByExample.IntegerBroom.not_not_isMeagre_univ
theorem factBA7HKZ3BPEZY : ¬(BaireSpace TopologyByExample.IntegerBroom) :=
  have _h3010 : Nonempty TopologyByExample.IntegerBroom := conditionH56IVW4W6B67
  propLogicHSOW4744KAQM _ _ factGCVK2QPXPYG4 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.IntegerBroom)))
theorem fact35VR2RCD7QQH : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogicBTI3WTX5LYSO _ _ factBA7HKZ3BPEZY (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.IntegerBroom)))
theorem factCUMRXTB3CYZQ : ¬(DiscreteTopology TopologyByExample.IntegerBroom) :=
  propLogicHSOW4744KAQM _ _ factYSAYGMENHZW4 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact4FETCJ4I3LV3 : TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom :=
  propLogicOVQ5B3QYRHE2 _ _ factF3M57J7SJDM2 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.IntegerBroom)))
theorem factFVZSFHKNGDXL : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom) :=
  propLogicNXLAYIACK4BU _ _ _ fact4FETCJ4I3LV3 factY2WMHQ3KGTL6 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem factXI3BCKDR4XNQ : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IntegerBroom) :=
  propLogicBTI3WTX5LYSO _ _ factNZIFPQ2GJAVX (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem factJDYGTAXEP7SX : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.IntegerBroom) := TopologyByExample.NoetherianValues.broom
theorem factYDL3WRJQJIU7 : ¬(IndiscreteTopology TopologyByExample.IntegerBroom) :=
  propLogicHSOW4744KAQM _ _ factJDYGTAXEP7SX (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.IntegerBroom)))
theorem factMUOMV64HMPQE : ¬(LocallyPathConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogicBTI3WTX5LYSO _ _ factYSAYGMENHZW4 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem factUQ5ZYB64X2N6 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogicHSOW4744KAQM _ _ factMUOMV64HMPQE (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem factXMPWP5IL4JGH : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogicHSOW4744KAQM _ _ factCJGDP2YYROGD (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem factH3LPSGI6LELT : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogicOVQ5B3QYRHE2 _ _ factF3M57J7SJDM2 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem factVX7W4KG7BEOX : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogicBTI3WTX5LYSO _ _ factXEDCRI6VOWNG (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem factIVRNCANIRO7Q : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IntegerBroom) :=
  propLogicBTI3WTX5LYSO _ _ factBA7HKZ3BPEZY (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IntegerBroom)))
theorem factD422A2IB23GE : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogicHCJW77YT22FH _ _ _ _ factFLTHYJCNGPKT factBFX6KELDUTGD factVX7W4KG7BEOX (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact26UFTI525GFT : ¬(T2Space TopologyByExample.IntegerBroom) :=
  propLogic4UB2S7LKD7V7 _ _ _ factZ2KDQSZ3C6UG factCJGDP2YYROGD (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem factGJQQTRSYH7VS : ¬(TotallyDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogic35ABAMOZBBM3 _ _ _ factBD7ZGYDDKLHC factCUMRXTB3CYZQ (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IntegerBroom)))
theorem factHVQNYIQFKY3V : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IntegerBroom) :=
  propLogicCEAWPNL42FWE _ _ _ factH3LPSGI6LELT factY2WMHQ3KGTL6 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem factKQR6WJK7FSQB : ¬(TotallySeparatedSpace TopologyByExample.IntegerBroom) :=
  propLogicBTI3WTX5LYSO _ _ fact26UFTI525GFT (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem factYLLUCTO7CVEK : ¬(T25Space TopologyByExample.IntegerBroom) :=
  propLogicBTI3WTX5LYSO _ _ fact26UFTI525GFT (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IntegerBroom)))
theorem factGJTF75BV2DQT : ¬(ZeroDimensionalSpace TopologyByExample.IntegerBroom) :=
  propLogic35ABAMOZBBM3 _ _ _ factBD7ZGYDDKLHC factYDL3WRJQJIU7 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.IntegerBroom)))
theorem factNBJRXMM5O2WI : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem factQGPG7LDOOCLJ : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem factZPCLWQD6P7VX : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem factL6IY2UWANGQQ : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogicHSOW4744KAQM _ _ factZPCLWQD6P7VX (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem factCLYB6XDAPXZX : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogicNDFIW4KYMVYV _ _ _ factQGPG7LDOOCLJ factL6IY2UWANGQQ (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem factXT4DQZ646CJO : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.InterlockingInterval) := TopologyByExample.TailCleanupMainClosures.interlockingInterval_not_hasCountableDispersionSet
theorem factRRGLHGSCTZTX : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem factVO62Y7FGG64T : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2ONNXVYZFURY _ _ factQGPG7LDOOCLJ (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem factQDCAKLDNU25I : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2ONNXVYZFURY _ _ factRRGLHGSCTZTX (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact7QHJ2ZPBX6AR : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem factUP7V43TDK6BW : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InterlockingInterval) :=
  propLogicHSOW4744KAQM _ _ fact7QHJ2ZPBX6AR (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact3US7YDIAJPQN : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogicBTI3WTX5LYSO _ _ fact7QHJ2ZPBX6AR (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact4GEHB75DHRAQ : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogicBTI3WTX5LYSO _ _ fact3US7YDIAJPQN (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem factQCULSYUZ7VM2 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.IrregularLatticeBernsteinSpace := inferInstance
theorem factGEV47QJE33NZ : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.IrregularLatticeBernsteinSpace) := TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_not_hasCountableDispersionSet
theorem factBX6ITQZFPIC6 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factGEV47QJE33NZ (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTXNORXDSC4FY : Nonempty TopologyByExample.IrregularLatticeBernsteinSpace := by
  have h3069 : Nonempty TopologyByExample.IrregularLatticeBernsteinSpace := TopologyByExample.IrregularLatticeBernsteinSpace.nonempty
  exact h3069
theorem factZFIXW6J73CYJ : ¬(Subsingleton TopologyByExample.IrregularLatticeBernsteinSpace) :=
  have _h3070 : Nonempty TopologyByExample.IrregularLatticeBernsteinSpace := conditionTXNORXDSC4FY
  propLogicBTI3WTX5LYSO _ _ factBX6ITQZFPIC6 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem fact56VTSNVUERL6 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicNDFIW4KYMVYV _ _ _ factQCULSYUZ7VM2 factZFIXW6J73CYJ (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factPEERRJ4TRLAA : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ fact56VTSNVUERL6 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factJTTCRKEBC3U3 : ¬(SigmaCompactSpace TopologyByExample.IrregularLatticeBernsteinSpace) := TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_not_sigmaCompactSpace
theorem factSW75QN6F6V2U : ¬(CompactSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factJTTCRKEBC3U3 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factHOWMTJ4NYTCV : ¬(RegularSpace TopologyByExample.IrregularLatticeBernsteinSpace) := TopologyByExample.IrregularLatticeBernsteinSpace.not_regularSpace
theorem factSDF6S5AFBRTL : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factHOWMTJ4NYTCV (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factOOKIOTWKQOOJ : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factSDF6S5AFBRTL (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factPXNJPDHJSC36 : T1Space TopologyByExample.IrregularLatticeBernsteinSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factQCULSYUZ7VM2 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem fact42CFXHL55JVZ : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicNDFIW4KYMVYV _ _ _ factPXNJPDHJSC36 factHOWMTJ4NYTCV (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factCTJEMTANS3EM : ¬(NormalSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ fact42CFXHL55JVZ (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factKVAJQJ4FIJZU : ¬(CompletelyNormalSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factCTJEMTANS3EM (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factZUGTK3SJJUUD : ¬(CompletelyRegularSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factHOWMTJ4NYTCV (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factW3FESU2UHRYM : PreconnectedSpace TopologyByExample.IrregularLatticeBernsteinSpace := inferInstance
theorem factFPKZOFOAQZZO : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IrregularLatticeBernsteinSpace := TopologyByExample.IrregularLatticeBernsteinSpace.countablyMetacompactSpace
theorem factJ2M63Y23XXIW : ¬(TopologyByExample.DieudonneCompleteSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factZUGTK3SJJUUD (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factCBBJFR7JKVLD : ¬(DiscreteTopology TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factSDF6S5AFBRTL (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factUIX4TBBYVLBD : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IrregularLatticeBernsteinSpace := inferInstance
theorem factJVXA2AJL5FT2 : ¬(LocallyPathConnectedSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogic7P4VMALEVM6E _ _ _ factQCULSYUZ7VM2 factCBBJFR7JKVLD (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factDKQC6NHXP6HD : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factJVXA2AJL5FT2 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factA334ZZGAZEYM : LocallyConnectedSpace TopologyByExample.IrregularLatticeBernsteinSpace := inferInstance
theorem factUADBH3U2TARI : T25Space TopologyByExample.IrregularLatticeBernsteinSpace :=
  propLogic2ONNXVYZFURY _ _ factUIX4TBBYVLBD (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factZTDUPUTTAPGD : T2Space TopologyByExample.IrregularLatticeBernsteinSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factUADBH3U2TARI (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factX6CIYDEKBB6A : ¬(ParacompactSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogic4UB2S7LKD7V7 _ _ _ factZTDUPUTTAPGD factJ2M63Y23XXIW (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-dieudonne-complete» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem fact7UG3LQGNY3T4 : ¬(PerfectlyNormalSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factKVAJQJ4FIJZU (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factOTH5AJTWU6OL : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.IrregularLatticeBernsteinSpace) := TopologyByExample.MediumCluster3MainClosures.irregularLatticeBernstein_not_pseudocompactSpace
theorem factPISAVHV4MU4K : ¬(TotallyDisconnectedSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factGEV47QJE33NZ (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factRHADM5P34I3M : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicPO62FX7M2V75 _ _ _ factPXNJPDHJSC36 factPISAVHV4MU4K (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factUFZBBRYX5BBA : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factOTH5AJTWU6OL (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factIO5O3325QSWY : T0Space TopologyByExample.IrregularLatticeBernsteinSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factPXNJPDHJSC36 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factGT5IYTT2NJCT : ¬(TotallySeparatedSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factPISAVHV4MU4K (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factJXA53FMEK5T7 : ¬(ZeroDimensionalSpace TopologyByExample.IrregularLatticeBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factZUGTK3SJJUUD (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.IrregularLatticeBernsteinSpace)))
theorem factQJ2SER7OIV35 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space := TopologyByExample.KModifiedHewittBernsteinTPD.totallyPathDisconnectedSpace
theorem factPKJDASFIUM55 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.KModifiedHewittBernsteinTPD.Space) := TopologyByExample.MediumCluster6MainClosures.kModTPD_not_hasCountableDispersionSet
theorem factEQORFE7G2OUL : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicBTI3WTX5LYSO _ _ factPKJDASFIUM55 (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionFAGXCGEZZYIT : Nonempty TopologyByExample.KModifiedHewittBernsteinTPD.Space := by
  have h3123 : Nonempty TopologyByExample.KModifiedHewittBernsteinTPD.Space := inferInstance
  exact h3123
theorem factIMCL7KIPRQLJ : ¬(Subsingleton TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  have _h3124 : Nonempty TopologyByExample.KModifiedHewittBernsteinTPD.Space := conditionFAGXCGEZZYIT
  propLogicBTI3WTX5LYSO _ _ factEQORFE7G2OUL (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factWGF4ERIU3IJL : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicNDFIW4KYMVYV _ _ _ factQJ2SER7OIV35 factIMCL7KIPRQLJ (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factOSFBTT7QGSWC : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ factWGF4ERIU3IJL (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factRHJ2SPNM3AQQ : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) := TopologyByExample.MediumCluster6MainClosures.kModTPD_not_countablyParacompactSpace
theorem factRWXSRR5BK46Q : ¬(CountablyCompactSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ factRHJ2SPNM3AQQ (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factQBROBI5ZL2C7 : ¬(CompactSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ factRWXSRR5BK46Q (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factVCIJGAHFHQBH : ¬(RegularSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) := TopologyByExample.KModifiedHewittBernsteinTPD.not_regularSpace
theorem fact5CRFGULISVDS : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ factVCIJGAHFHQBH (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factV7KJYME5MIT4 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ fact5CRFGULISVDS (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factETCB3DIXMZDN : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space := TopologyByExample.KModifiedHewittBernsteinTPD.countablyMetacompactSpace
theorem factWCBJF63D2BGS : ¬(NormalSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factETCB3DIXMZDN factRHJ2SPNM3AQQ (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factH2WDGXWXHUCS : ¬(CompletelyNormalSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ factWCBJF63D2BGS (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factO244STRKDPRF : ¬(CompletelyRegularSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ factVCIJGAHFHQBH (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem fact3GYPWK2OEEU3 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space := TopologyByExample.KModifiedHewittBernsteinTPD.stronglyConnectedSpace
theorem fact4D42F4AY4FCY : PreconnectedSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact3GYPWK2OEEU3 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factORCOHYGXDXBD : ¬(DiscreteTopology TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ fact5CRFGULISVDS (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem fact7EQNVL6T5JHR : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicNXLAYIACK4BU _ _ _ fact3GYPWK2OEEU3 factIMCL7KIPRQLJ (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factVS5CZPX2M4AU : T1Space TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factQJ2SER7OIV35 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factB4RQYAR3P4LC : TopologyByExample.HasClosedPoint TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
  have _h3151 : Nonempty TopologyByExample.KModifiedHewittBernsteinTPD.Space := conditionFAGXCGEZZYIT
  propLogicOVQ5B3QYRHE2 _ _ factVS5CZPX2M4AU (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factVII5YHXDZZRI : ¬(LocallyPathConnectedSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factQJ2SER7OIV35 factORCOHYGXDXBD (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factAELBMBLYX4EB : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ factVII5YHXDZZRI (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factMRWR7SBS6P2N : LocallyConnectedSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space := TopologyByExample.KModifiedHewittBernsteinTPD.locallyConnectedSpace
theorem factMRE3CLSELRTC : ¬(ParacompactSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicBTI3WTX5LYSO _ _ factRHJ2SPNM3AQQ (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factIX54LW3QK2ZC : ¬(PerfectlyNormalSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicBTI3WTX5LYSO _ _ factRHJ2SPNM3AQQ (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem fact6NPB4ESTIHNT : ¬(TotallyDisconnectedSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicBTI3WTX5LYSO _ _ factPKJDASFIUM55 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factNIX3DOZSHIU5 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factVS5CZPX2M4AU fact6NPB4ESTIHNT (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factGP4GO7QRWOYO : T0Space TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factVS5CZPX2M4AU (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factWXCDXPOIUPFP : T25Space TopologyByExample.KModifiedHewittBernsteinTPD.Space := TopologyByExample.KModifiedHewittBernsteinTPD.t25Space
theorem fact6WF3QYVGZ4G2 : T2Space TopologyByExample.KModifiedHewittBernsteinTPD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factWXCDXPOIUPFP (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factJNRCMEW4GJLR : ¬(TotallySeparatedSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact6NPB4ESTIHNT (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factESQY3T4M3UUJ : ¬(ZeroDimensionalSpace TopologyByExample.KModifiedHewittBernsteinTPD.Space) :=
  propLogicBTI3WTX5LYSO _ _ factO244STRKDPRF (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KModifiedHewittBernsteinTPD.Space)))
theorem factSUWJTHPBCROJ : T25Space TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.t25Space
theorem factFOIAKLTJREAQ : T2Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factSUWJTHPBCROJ (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factXWHRBODNJAHF : TopologyByExample.StronglyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.stronglyConnectedSpace
theorem factSTTZRKP3CCPB : PreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factXWHRBODNJAHF (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factIKBCYMT7BAAF : LocallyPathConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.locallyPathConnectedSpace
theorem factVQCLUT276Q3L : TopologyByExample.PathPreconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factSTTZRKP3CCPB factIKBCYMT7BAAF (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem fact7YRW6SUYLNND : TopologyByExample.ArcConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogicZ5QG5UVBVFQI _ _ _ factFOIAKLTJREAQ factVQCLUT276Q3L (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factALMO5QHGHMDQ : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.countablyMetacompactSpace
theorem fact7NNZ3ZHNKNK2 : ¬(RegularSpace TopologyByExample.KModifiedHewittCorkscrew.Space) := TopologyByExample.KModifiedHewittCorkscrew.not_regularSpace
theorem factB37NIIADGZ5D : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
  propLogicHSOW4744KAQM _ _ fact7NNZ3ZHNKNK2 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factDN6EHZBG3ADH : ¬(DiscreteTopology TopologyByExample.KModifiedHewittCorkscrew.Space) :=
  propLogicHSOW4744KAQM _ _ factB37NIIADGZ5D (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factK56X2AGDUB3K : T1Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factFOIAKLTJREAQ (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionSFHAZUMCO4HV : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := by
  have h3188 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
  exact h3188
theorem factTX6T22OZAO3W : TopologyByExample.HasClosedPoint TopologyByExample.KModifiedHewittCorkscrew.Space :=
  have _h3189 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := conditionSFHAZUMCO4HV
  propLogicOVQ5B3QYRHE2 _ _ factK56X2AGDUB3K (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factCM6YHOMQXEZV : LocallyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factIKBCYMT7BAAF (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factBSYCQNN6ZYZR : T0Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factK56X2AGDUB3K (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factTYAP25FQCNXX : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factIKBCYMT7BAAF factDN6EHZBG3ADH (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factYOUG4BEAMUAZ : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem factDDWYQXXA4KAD : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogicPO62FX7M2V75 _ _ _ factPLI74UMPQZXX fact577FKEMCP746 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem factPP5BR66ZPYSM : ContractibleSpace TopologyByExample.KhalimskyLine := TopologyByExample.HomotopyMore.khalimsky
theorem factSFIBTMHDCKLN : TopologyByExample.HasIsolatedPoint TopologyByExample.KhalimskyLine :=
  propLogicOVDERZ3OLIMO _ _ _ factPLI74UMPQZXX factPP5BR66ZPYSM (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-contractible» (X := (TopologyByExample.KhalimskyLine)) (h2 := h2))
theorem factF2GRJDDJPSBT : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogicHCJW77YT22FH _ _ _ _ factKJOOR2BY73NI factSFIBTMHDCKLN fact577FKEMCP746 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem factWFYRSP6BWWFV : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogicBTI3WTX5LYSO _ _ factF2GRJDDJPSBT (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KhalimskyLine)))
theorem factA4BBQGKZHZIP : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogicHSOW4744KAQM _ _ factWFYRSP6BWWFV (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem fact3LEGHKW3F6II : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KhalimskyLine) :=
  propLogicHSOW4744KAQM _ _ factA4BBQGKZHZIP (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KhalimskyLine)))
theorem factD57HUANJLV3P : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogicVXPYTCAQVOBL _ _ _ factKJOOR2BY73NI fact3FJVSTYB3YLC (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact2F7EKWPWIIH7 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogicPO62FX7M2V75 _ _ _ factD57HUANJLV3P factMSFV23R5Z3B6 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem factQLVTVSLWAVLF : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogicHSOW4744KAQM _ _ fact2F7EKWPWIIH7 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem factZZXGJTVDWFQ7 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyLine) :=
  propLogicNXLAYIACK4BU _ _ _ factD57HUANJLV3P fact577FKEMCP746 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem factMUQ4GBSIXMF4 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyLine) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factCPYSY2CZQETY factZZXGJTVDWFQ7 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KhalimskyLine)))
theorem factKYQBVC2CUHWD : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem factZDA75PBJ7RV7 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KhalimskyLine :=
  propLogicOVQ5B3QYRHE2 _ _ factKYQBVC2CUHWD (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KhalimskyLine)))
theorem factFIB5UJFAYBPO : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KhalimskyLine :=
  propLogicOVQ5B3QYRHE2 _ _ factZDA75PBJ7RV7 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KhalimskyLine)))
theorem factXWEALH2WD2NO : ¬(DiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogicYBXLQPAK6EFF _ _ _ factKJOOR2BY73NI fact577FKEMCP746 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem factTS2UVIO4CMQX : TopologyByExample.HasClosedPoint TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.hasClosedPoint
theorem fact44SKB7YW4PXQ : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.KhalimskyLine) :=
  propLogicBTI3WTX5LYSO _ _ fact3T35MZBLGDNW (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact4YPHZ3TDK4UJ : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogicHSOW4744KAQM _ _ factMSFV23R5Z3B6 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem factIIBIHKXAM6UF : LindelofSpace TopologyByExample.KhalimskyLine :=
  propLogic2ONNXVYZFURY _ _ fact3FJVSTYB3YLC (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.KhalimskyLine)))
theorem factJDATFVYVNTZZ : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic4UB2S7LKD7V7 _ _ _ factPLI74UMPQZXX factXWEALH2WD2NO (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.KhalimskyLine)))
theorem factYGM75KWDGZM2 : LocallyPathConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic2ONNXVYZFURY _ _ factYOUG4BEAMUAZ (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem factUQ5BNSF3GOGC : LocallyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogicOVQ5B3QYRHE2 _ _ factYGM75KWDGZM2 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem factZAAZ5MNT2GX2 : TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic2ONNXVYZFURY _ _ factPP5BR66ZPYSM (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem factJDNCFC5DBVNG : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogicBTI3WTX5LYSO _ _ factQLVTVSLWAVLF (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem factH3M6ZFU6ISOS : ¬(RegularSpace TopologyByExample.KhalimskyLine) :=
  propLogicCEAWPNL42FWE _ _ _ factIIBIHKXAM6UF fact2F7EKWPWIIH7 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem factFEYEG2MMLN6S : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogicCEAWPNL42FWE _ _ _ factZAAZ5MNT2GX2 fact577FKEMCP746 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact72VFAEQVKOF7 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyLine) :=
  propLogicBTI3WTX5LYSO _ _ fact6E6ZUJ46FB2K (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact7B3HDEXQZSHI : ¬(T25Space TopologyByExample.KhalimskyLine) :=
  propLogicBTI3WTX5LYSO _ _ factWFYRSP6BWWFV (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem factCYGY45JXZS2R : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic35ABAMOZBBM3 _ _ _ factKJOOR2BY73NI fact4YPHZ3TDK4UJ (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem factRKQLQQZ6V4YS : Countable TopologyByExample.KirchSpace := inferInstance
theorem factBI5LMDIMIDYD : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KirchSpace) := TopologyByExample.ArithProgSpace.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionQ5XKH4GOKUXZ : Nonempty TopologyByExample.KirchSpace := by
  have h3253 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h3253
theorem factDTQB73JQ4J7V : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h3254 : Nonempty TopologyByExample.KirchSpace := conditionQ5XKH4GOKUXZ
  propLogicBTI3WTX5LYSO _ _ factBI5LMDIMIDYD (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.KirchSpace)))
theorem factBWV25DVEX32W : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogicNXLAYIACK4BU _ _ _ factRKQLQQZ6V4YS factDTQB73JQ4J7V (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem factC5BYSZFTHPMS : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact2FJSDYNQXFZ7 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact4452J3U3Q2L2 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KirchSpace) :=
  propLogicDJLSPIFNL3YJ _ _ _ _ factC5BYSZFTHPMS fact2FJSDYNQXFZ7 factDTQB73JQ4J7V (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem factQTFW664W6DCR : Cardinal.mk TopologyByExample.KirchSpace < Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factRKQLQQZ6V4YS (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KirchSpace)))
theorem factXOWJBBV22YCP : T1Space TopologyByExample.KirchSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factC5BYSZFTHPMS (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem factJWZQ3O5AREAO : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem factX4K637SIL5ES : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogicHSOW4744KAQM _ _ factJWZQ3O5AREAO (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem factQZOJ7MYK5A5P : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.KirchSpace) :=
  propLogicNDFIW4KYMVYV _ _ _ factXOWJBBV22YCP factX4K637SIL5ES (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem factO7RYPEUFPFE7 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogicHSOW4744KAQM _ _ factQZOJ7MYK5A5P (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.KirchSpace)))
theorem factDA6KE2TDRBKS : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogicHSOW4744KAQM _ _ factO7RYPEUFPFE7 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem factJ6J46DHT4O5B : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem factKJM7QEOHUPUH : TopologyByExample.MetacompactSpace TopologyByExample.KirchSpace :=
  propLogicB6XQEAJICZUX _ _ _ factRKQLQQZ6V4YS factXOWJBBV22YCP (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem factS542SWNQB7MH : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KirchSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factKJM7QEOHUPUH (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem factJGBFSRLRHAWB : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogicYBXLQPAK6EFF _ _ _ factJ6J46DHT4O5B factDTQB73JQ4J7V (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem factK3UP7RFLD4OW : TopologyByExample.HasClosedPoint TopologyByExample.KirchSpace :=
  have _h3278 : Nonempty TopologyByExample.KirchSpace := conditionQ5XKH4GOKUXZ
  propLogicOVQ5B3QYRHE2 _ _ factXOWJBBV22YCP (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem factWY5JBBXTZOXH : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.KirchSpace) :=
  propLogicBTI3WTX5LYSO _ _ fact4452J3U3Q2L2 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem factW4G5WRNM4GZH : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
theorem factKXIFCWRQ5AZD : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogicCEAWPNL42FWE _ _ _ factQTFW664W6DCR factJGBFSRLRHAWB (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem factI2CFL6YEMK4D : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogicVXPYTCAQVOBL _ _ _ factRKQLQQZ6V4YS factXOWJBBV22YCP (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem factWCHVW2ZWDZV4 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic7P4VMALEVM6E _ _ _ factI2CFL6YEMK4D factJGBFSRLRHAWB (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem factVABKOPBO4C4C : ¬(ParacompactSpace TopologyByExample.KirchSpace) :=
  propLogic4UB2S7LKD7V7 _ _ _ factC5BYSZFTHPMS factO7RYPEUFPFE7 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact6TUUIFPMDZ5J : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic7P4VMALEVM6E _ _ _ factC5BYSZFTHPMS factBWV25DVEX32W (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem factAP24SYHAXXWJ : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogicYFONIEFLNX4A _ _ _ factW4G5WRNM4GZH factDTQB73JQ4J7V (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem factKXXI662TKXI4 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KirchSpace :=
  propLogicVXPYTCAQVOBL _ _ _ factJ6J46DHT4O5B factRKQLQQZ6V4YS (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem factDTFJOFB66WGZ : T0Space TopologyByExample.KirchSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factXOWJBBV22YCP (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem factIZNMSHIT5B5L : ¬(TotallyDisconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic35ABAMOZBBM3 _ _ _ factJ6J46DHT4O5B factDTQB73JQ4J7V (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem factH73R4JWQVMXD : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space
theorem factE2TVL4BTYUIO : TopologyByExample.HasDispersionPoint TopologyByExample.Balogh.Bouquet := inferInstance
theorem factJRY6ANG23T3V : TopologyByExample.BiconnectedSpace TopologyByExample.Balogh.Bouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factE2TVL4BTYUIO (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factZS3K7OTF2OF6 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.Balogh.Bouquet := TopologyByExample.KnasterDowkerBouquet.sequence
theorem fact43A3VWNXSK4G : ¬(Finite TopologyByExample.Balogh.Bouquet) :=
  propLogic2LID34P6SCUI _ _ factZS3K7OTF2OF6 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factPS6FLMR4HJWU : ¬(Subsingleton TopologyByExample.Balogh.Bouquet) :=
  propLogicBTI3WTX5LYSO _ _ fact43A3VWNXSK4G (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.Balogh.Bouquet)))
theorem fact5RI4CYZPH57B : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Balogh.Bouquet) :=
  propLogicNXLAYIACK4BU _ _ _ factJRY6ANG23T3V factPS6FLMR4HJWU (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factH3I7N3N3ENUZ : ∃ s : Set TopologyByExample.Balogh.Bouquet, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.KnasterDowkerBouquet.closed_discrete TopologyByExample.BouquetClassical.balogh_large
theorem fact2W7XMIZJXBLW : T2Space TopologyByExample.Balogh.Bouquet := inferInstance
theorem factFLAKY3VU773Y : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Bouquet) := TopologyByExample.Balogh.not_countablyMetacompactBouquet
theorem factTDAQKDI6KYNE : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Balogh.Bouquet) :=
  propLogicBTI3WTX5LYSO _ _ factFLAKY3VU773Y (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factLOGIEIR5H3KL : ¬(SigmaCompactSpace TopologyByExample.Balogh.Bouquet) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact2W7XMIZJXBLW factTDAQKDI6KYNE (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factZBIQ4LU6JUC6 : ¬(CompactSpace TopologyByExample.Balogh.Bouquet) :=
  propLogicHSOW4744KAQM _ _ factLOGIEIR5H3KL (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factZQUFODZNB3VL : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Bouquet) :=
  propLogicBTI3WTX5LYSO _ _ factFLAKY3VU773Y (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factCDMFKY3JSCRZ : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Bouquet) :=
  propLogicBTI3WTX5LYSO _ _ factZQUFODZNB3VL (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factKV4IDJ6RU76X : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Balogh.Bouquet) :=
  propLogicHSOW4744KAQM _ _ factCDMFKY3JSCRZ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Bouquet)))
theorem fact6EH7ASEMHA7Y : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Balogh.Bouquet) :=
  propLogicHSOW4744KAQM _ _ factKV4IDJ6RU76X (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factMEMHYEGKB7SE : CompletelyNormalSpace TopologyByExample.Balogh.Bouquet := inferInstance
theorem fact4K7LXDHXBGNV : PreconnectedSpace TopologyByExample.Balogh.Bouquet :=
  propLogic2ONNXVYZFURY _ _ factJRY6ANG23T3V (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factV4T4NGALZBZ4 : ¬(∀ S : Set (Set TopologyByExample.Balogh.Bouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by have := TopologyByExample.BouquetClassical.balogh_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
theorem factGVCWZ6DRSL33 : ¬(∀ s : Set TopologyByExample.Balogh.Bouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic5WFBFOOQH3TN _ _ factH3I7N3N3ENUZ (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.Balogh.Bouquet)) (h1 := h1))
theorem factNHFLE7VBHYVT : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Balogh.Bouquet) := TopologyByExample.MainClosures.baloghBouquet_not_sequentiallyDiscreteSpace
theorem factPCZXAY7IIQIV : ¬(ExtremallyDisconnected TopologyByExample.Balogh.Bouquet) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact2W7XMIZJXBLW factNHFLE7VBHYVT (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factMO6FVZNC3EES : ¬(DiscreteTopology TopologyByExample.Balogh.Bouquet) :=
  propLogicHSOW4744KAQM _ _ factPCZXAY7IIQIV (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factEYGGQNCWOQV7 : ¬(PreirreducibleSpace TopologyByExample.Balogh.Bouquet) :=
  propLogicBTI3WTX5LYSO _ _ factV4T4NGALZBZ4 (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factWKDUPSSXNTLX : ¬(IndiscreteTopology TopologyByExample.Balogh.Bouquet) :=
  propLogicBTI3WTX5LYSO _ _ factEYGGQNCWOQV7 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factOATUNAKH35MM : ¬(∀ s : Set TopologyByExample.Balogh.Bouquet, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogicBTI3WTX5LYSO _ _ factGVCWZ6DRSL33 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.Balogh.Bouquet)) (h1 := h1))
theorem fact52HJYTO7WHWU : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Balogh.Bouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ factJRY6ANG23T3V factMO6FVZNC3EES (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.Balogh.Bouquet)))
theorem fact75E54R7Y6YWB : T1Space TopologyByExample.Balogh.Bouquet :=
  propLogicOVQ5B3QYRHE2 _ _ fact2W7XMIZJXBLW (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factZFF3LFMVFN7I : ¬(LocallyConnectedSpace TopologyByExample.Balogh.Bouquet) :=
  propLogic5BCOJZKOQKEX _ _ _ _ fact75E54R7Y6YWB factJRY6ANG23T3V factEYGGQNCWOQV7 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factAH7DIQSY4CUN : ¬(LocallyPathConnectedSpace TopologyByExample.Balogh.Bouquet) :=
  propLogicBTI3WTX5LYSO _ _ factZFF3LFMVFN7I (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factGVNGZ6AMCKDB : NormalSpace TopologyByExample.Balogh.Bouquet :=
  propLogic2ONNXVYZFURY _ _ factMEMHYEGKB7SE (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factZ5J6EX5LK2FC : ¬(ParacompactSpace TopologyByExample.Balogh.Bouquet) :=
  propLogicBTI3WTX5LYSO _ _ factZQUFODZNB3VL (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factMMVUKVHHZLYP : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Bouquet :=
  propLogicIRMZMUXRMMDI _ _ _ fact75E54R7Y6YWB factJRY6ANG23T3V (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factNXVUNAF4H6AV : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Balogh.Bouquet) :=
  propLogicNDFIW4KYMVYV _ _ _ factMMVUKVHHZLYP factPS6FLMR4HJWU (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factI3TQW4JWVOPL : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Balogh.Bouquet) :=
  propLogicHXGCY2TARWSJ _ _ _ factGVNGZ6AMCKDB factOATUNAKH35MM (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factJX6QD6OV6U3V : ¬(TotallyDisconnectedSpace TopologyByExample.Balogh.Bouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ fact4K7LXDHXBGNV factMO6FVZNC3EES (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factNML5DPJOWMDI : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Bouquet) :=
  propLogicPO62FX7M2V75 _ _ _ fact75E54R7Y6YWB factJX6QD6OV6U3V (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Bouquet)))
theorem fact6CHTSGS23LY6 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Balogh.Bouquet) :=
  propLogicBTI3WTX5LYSO _ _ factI3TQW4JWVOPL (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factAVBLQOEPCRZF : T0Space TopologyByExample.Balogh.Bouquet :=
  propLogicOVQ5B3QYRHE2 _ _ fact75E54R7Y6YWB (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factMOQG2JU5UFTT : ¬(TotallySeparatedSpace TopologyByExample.Balogh.Bouquet) :=
  propLogicBTI3WTX5LYSO _ _ factJX6QD6OV6U3V (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factL66VQWBETP5V : ¬(ZeroDimensionalSpace TopologyByExample.Balogh.Bouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ fact4K7LXDHXBGNV factWKDUPSSXNTLX (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Balogh.Bouquet)))
theorem factR3HBG4QU4DJH : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.hasDispersionPoint
theorem factBDJ2LZLDUOJ6 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factR3HBG4QU4DJH (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factWFHFD5LQFGAY : ¬(TopologyByExample.FullyT4Space TopologyByExample.KnasterBingHBouquet) := TopologyByExample.Theorems.T1BiconnectedBingMainClosures.KnasterBingHBouquet.not_fullyT4Space
theorem factIYCFTGBB4SKN : ¬(DiscreteTopology TopologyByExample.KnasterBingHBouquet) :=
  propLogicHSOW4744KAQM _ _ factWFHFD5LQFGAY (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factFRC5TIMKATGI : ¬(Subsingleton TopologyByExample.KnasterBingHBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factIYCFTGBB4SKN (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factN2RU2WZDKFZF : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogicNXLAYIACK4BU _ _ _ factBDJ2LZLDUOJ6 factFRC5TIMKATGI (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factKN2S5XCVUR65 : ¬(ParacompactSpace TopologyByExample.KnasterBingHBouquet) := TopologyByExample.KnasterBingHBouquet.not_paracompactSpace
theorem factCOTCW6WF7B6T : ¬(CompactSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogicHSOW4744KAQM _ _ factKN2S5XCVUR65 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact6IHMQNOMACC6 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogicHSOW4744KAQM _ _ factKN2S5XCVUR65 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factPGHJGSHEHJA4 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogicHSOW4744KAQM _ _ fact6IHMQNOMACC6 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factTP65HV6363YT : PerfectlyNormalSpace TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.perfectlyNormalSpace
theorem factR7YYYYUFVIJP : CompletelyNormalSpace TopologyByExample.KnasterBingHBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factTP65HV6363YT (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact5B45JZYKU3LI : NormalSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic2ONNXVYZFURY _ _ factR7YYYYUFVIJP (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factZY7DEQOVYU5C : R0Space TopologyByExample.KnasterBingHBouquet :=
  propLogic2ONNXVYZFURY _ _ factTP65HV6363YT (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factHORTK7GBTRZI : CompletelyRegularSpace TopologyByExample.KnasterBingHBouquet :=
  propLogicNA4FZDH3CX7X _ _ _ fact5B45JZYKU3LI factZY7DEQOVYU5C (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factF5D6AIS2O5LC : PreconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic2ONNXVYZFURY _ _ factBDJ2LZLDUOJ6 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factXNF4CICLFR5U : ¬(∀ S : Set (Set TopologyByExample.KnasterBingHBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.Theorems.T1BiconnectedBingMainClosures.KnasterBingHBouquet.not_countableChainCondition
theorem factLUCYETVEKE2U : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterBingHBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factTP65HV6363YT (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factB7P4GTSE5G4W : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterBingHBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factLUCYETVEKE2U (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factDEYO6EP2RF3U : T2Space TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.t2Space
theorem factX6B5I7UX3ZFH : T1Space TopologyByExample.KnasterBingHBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factDEYO6EP2RF3U (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact7SWO6FNNQH37 : T0Space TopologyByExample.KnasterBingHBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factX6B5I7UX3ZFH (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact66FXEUZ5VHHE : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterBingHBouquet :=
  propLogicB6XQEAJICZUX _ _ _ factHORTK7GBTRZI fact7SWO6FNNQH37 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterBingHBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition4UWNG5EPQRT5 : Nonempty TopologyByExample.KnasterBingHBouquet := by
  have h3401 : Nonempty TopologyByExample.KnasterBingHBouquet := inferInstance
  exact h3401
theorem factWOU4F3IHMDXU : TopologyByExample.HasClosedPoint TopologyByExample.KnasterBingHBouquet :=
  have _h3402 : Nonempty TopologyByExample.KnasterBingHBouquet := condition4UWNG5EPQRT5
  propLogicOVQ5B3QYRHE2 _ _ factX6B5I7UX3ZFH (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factTNLW7SSLDP22 : ¬(PreirreducibleSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factXNF4CICLFR5U (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact545FK4BMWP5K : ¬(IndiscreteTopology TopologyByExample.KnasterBingHBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factCOTCW6WF7B6T (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factTX42Z2LEQQMR : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ factBDJ2LZLDUOJ6 factIYCFTGBB4SKN (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factZY3WHZDPJYW5 : ¬(LocallyConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic5BCOJZKOQKEX _ _ _ _ factX6B5I7UX3ZFH factBDJ2LZLDUOJ6 factTNLW7SSLDP22 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factVXPUFJIC5ULO : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factZY3WHZDPJYW5 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factIY5HVB6DTCBZ : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factR3HBG4QU4DJH factCOTCW6WF7B6T (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factPXNKVSQF4IVV : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic5NEPUCZMB6JA _ _ _ _ factR3HBG4QU4DJH factTNLW7SSLDP22 factIY5HVB6DTCBZ (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.KnasterBingHBouquet)) (h3 := h3))
theorem factEIVYQ5QDO3TZ : RegularSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic2ONNXVYZFURY _ _ factHORTK7GBTRZI (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factGEQFA2GQOMPV : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ factF5D6AIS2O5LC factIYCFTGBB4SKN (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factIY3WNPG62C4Y : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogicPO62FX7M2V75 _ _ _ factX6B5I7UX3ZFH factGEQFA2GQOMPV (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factE3AWA4YCLL3Y : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogicZZGHTQPGM6GV _ _ _ fact5B45JZYKU3LI factIY5HVB6DTCBZ (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factRCJJDS6TFZTC : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogicIRMZMUXRMMDI _ _ _ factX6B5I7UX3ZFH factBDJ2LZLDUOJ6 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factPZCL36B44IID : ¬(TotallySeparatedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factGEQFA2GQOMPV (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factYFRQBTMJHZX3 : T25Space TopologyByExample.KnasterBingHBouquet :=
  propLogic2ONNXVYZFURY _ _ fact66FXEUZ5VHHE (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factLTTIGUG6FPAD : ¬(ZeroDimensionalSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ factF5D6AIS2O5LC fact545FK4BMWP5K (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem factP7VGK4J53L77 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterOmegaOneTychonoffBouquet := TopologyByExample.KnasterOmegaOneTychonoffBouquet.hasDispersionPoint
theorem factXRXAPAFCF3GB : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factP7VGK4J53L77 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factSYLEQWUEXHZ2 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) := TopologyByExample.KnasterOmegaOneTychonoffBouquet.not_stronglyConnectedSpace
theorem factGQYMLQYSZK5T : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
  propLogicZZGHTQPGM6GV _ _ _ factXRXAPAFCF3GB factSYLEQWUEXHZ2 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factE5RJXPDFS2RP : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
  propLogicHSOW4744KAQM _ _ factGQYMLQYSZK5T (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factEVVXS2CMSBKS : ¬(ParacompactSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) := TopologyByExample.KnasterOmegaOneTychonoffBouquet.not_paracompactSpace
theorem factECWHBT76O3AN : ¬(CompactSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
  propLogicHSOW4744KAQM _ _ factEVVXS2CMSBKS (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factVHONBYOXGBVT : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
  propLogicHSOW4744KAQM _ _ factEVVXS2CMSBKS (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factKYQYOOOEQK5S : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
  propLogicHSOW4744KAQM _ _ factVHONBYOXGBVT (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factQNDTNKWGZ2DI : ¬(CompletelyNormalSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) := TopologyByExample.KnasterOmegaOneTychonoffBouquet.not_completelyNormalSpace
theorem factIFGOE7DQOOMJ : NormalSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet := TopologyByExample.KnasterOmegaOneTychonoffBouquet.normalSpace
theorem fact7KAQZ7IAG6PQ : T2Space TopologyByExample.KnasterOmegaOneTychonoffBouquet := TopologyByExample.KnasterOmegaOneTychonoffBouquet.t2Space
theorem factJFK5T6UL36GL : T1Space TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ fact7KAQZ7IAG6PQ (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factCZAHTS7RNH2T : R0Space TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factJFK5T6UL36GL (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factMGXKBRD6C3ZS : CompletelyRegularSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
  propLogicNA4FZDH3CX7X _ _ _ factIFGOE7DQOOMJ factCZAHTS7RNH2T (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem fact3UHCBY5D5TTE : PreconnectedSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
  propLogic2ONNXVYZFURY _ _ factXRXAPAFCF3GB (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem fact6D3NYINXXCS5 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet := TopologyByExample.KnasterOmegaOneTychonoffBouquet.countablyMetacompactSpace
theorem factGRU3ONBIAGI3 : ¬(LocallyConnectedSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) := TopologyByExample.KnasterOmegaOneTychonoffBouquet.not_locallyConnectedSpace
theorem factRH24GYWA63WU : ¬(DiscreteTopology TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
  propLogicHSOW4744KAQM _ _ factGRU3ONBIAGI3 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factQHA7PHYVNFUP : T0Space TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factJFK5T6UL36GL (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factZXJAAGDQVJGW : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
  propLogicB6XQEAJICZUX _ _ _ factMGXKBRD6C3ZS factQHA7PHYVNFUP (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionHB2PMFJ3U745 : Nonempty TopologyByExample.KnasterOmegaOneTychonoffBouquet := by
  have h3461 : Nonempty TopologyByExample.KnasterOmegaOneTychonoffBouquet := TopologyByExample.KnasterOmegaOneTychonoffBouquet.nonempty
  exact h3461
theorem factJNFMCWVTVOHF : TopologyByExample.HasClosedPoint TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
  have _h3462 : Nonempty TopologyByExample.KnasterOmegaOneTychonoffBouquet := conditionHB2PMFJ3U745
  propLogicOVQ5B3QYRHE2 _ _ factJFK5T6UL36GL (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem fact572DXUW4XZLC : ¬(PerfectlyNormalSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factQNDTNKWGZ2DI (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factPAP5YNTEHK27 : ¬(IndiscreteTopology TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
  propLogicHSOW4744KAQM _ _ fact572DXUW4XZLC (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factXRBCDDA6GTIT : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factGRU3ONBIAGI3 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factSWGACN3JKAR6 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
  propLogicHSOW4744KAQM _ _ factXRBCDDA6GTIT (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factYEBJPHPJ54V7 : TopologyByExample.PseudonormalSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
  propLogic2ONNXVYZFURY _ _ factIFGOE7DQOOMJ (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factMCCMFKV7CD3O : RegularSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
  propLogicILAKSUV5ZV37 _ _ _ factJFK5T6UL36GL factYEBJPHPJ54V7 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factJB2TSX4WVUCR : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
  propLogicZZGHTQPGM6GV _ _ _ factXRXAPAFCF3GB factSYLEQWUEXHZ2 (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factE56TXJT5GJKG : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ fact3UHCBY5D5TTE factRH24GYWA63WU (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factAJOE3HGP5HIX : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
  propLogicIRMZMUXRMMDI _ _ _ factJFK5T6UL36GL factXRXAPAFCF3GB (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factMCXCEYC6BCCT : ¬(TotallySeparatedSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factE56TXJT5GJKG (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factU5LIC6JSGEYV : T25Space TopologyByExample.KnasterOmegaOneTychonoffBouquet :=
  propLogicIRMZMUXRMMDI _ _ _ factQHA7PHYVNFUP factMCCMFKV7CD3O (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factS7VJLWM2JHWG : ¬(ZeroDimensionalSpace TopologyByExample.KnasterOmegaOneTychonoffBouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ fact3UHCBY5D5TTE factPAP5YNTEHK27 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterOmegaOneTychonoffBouquet)))
theorem factHVVWVNX5DTIS : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.hasDispersionPoint
theorem factELIWIWRL6J3P : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factHVVWVNX5DTIS (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factVRO6HV7OBTA6 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterDowkerBouquet.sequence
theorem factXGW6QZOJFYFZ : ¬(Finite TopologyByExample.KnasterRudinBouquet) :=
  propLogic2LID34P6SCUI _ _ factVRO6HV7OBTA6 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact4SZ2TKTZPXVB : ¬(Subsingleton TopologyByExample.KnasterRudinBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factXGW6QZOJFYFZ (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact6LD7QG2PTDBM : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogicNXLAYIACK4BU _ _ _ factELIWIWRL6J3P fact4SZ2TKTZPXVB (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factJXLFJT7PKECA : ∃ s : Set TopologyByExample.KnasterRudinBouquet, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.KnasterDowkerBouquet.closed_discrete TopologyByExample.RudinDowker.continuum_le_cardinal
theorem fact3L66ZE5TEGFL : T2Space TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.t2Space
theorem factLJR6EFWJZXNC : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterRudinBouquet) := TopologyByExample.KnasterRudinBouquet.not_countablyMetacompactSpace
theorem factWBEP4ONFTRJM : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factLJR6EFWJZXNC (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factZS6CKKVCXVDN : ¬(SigmaCompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact3L66ZE5TEGFL factWBEP4ONFTRJM (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factE7JC6QLAZM6I : ¬(CompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogicHSOW4744KAQM _ _ factZS6CKKVCXVDN (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factI35U22RSG4J6 : ¬(CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) := TopologyByExample.KnasterRudinBouquet.not_completelyNormalSpace
theorem fact2AIVIE3MSRJ3 : ¬(PerfectlyNormalSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factI35U22RSG4J6 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact7TOBRP4EP6LU : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogicHSOW4744KAQM _ _ fact2AIVIE3MSRJ3 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factPHZEGYQ2J4WL : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogicHSOW4744KAQM _ _ fact7TOBRP4EP6LU (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factFWBIO3PLOQZ5 : NormalSpace TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.normalSpace
theorem factGBRUWV4ZYCR7 : T1Space TopologyByExample.KnasterRudinBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ fact3L66ZE5TEGFL (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factSA26H6KKRTCA : R0Space TopologyByExample.KnasterRudinBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factGBRUWV4ZYCR7 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact7QIRGQHGBF7Z : CompletelyRegularSpace TopologyByExample.KnasterRudinBouquet :=
  propLogicNA4FZDH3CX7X _ _ _ factFWBIO3PLOQZ5 factSA26H6KKRTCA (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factSLLVD3NJGBPC : PreconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic2ONNXVYZFURY _ _ factELIWIWRL6J3P (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact3RSYA42ZLIEO : ¬(∀ S : Set (Set TopologyByExample.KnasterRudinBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by have := TopologyByExample.BouquetClassical.rudin_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
theorem fact5TL5TTLTTYBE : ¬(∀ s : Set TopologyByExample.KnasterRudinBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic5WFBFOOQH3TN _ _ factJXLFJT7PKECA (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.KnasterRudinBouquet)) (h1 := h1))
theorem factLAOUKDTGKU6T : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factLJR6EFWJZXNC (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factQUMESKNCFJ6F : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.KnasterRudinBouquet) := TopologyByExample.MediumCluster10.knasterRudinBouquet_not_sequentiallyDiscreteSpace
theorem factPFM6H53UTP5F : ¬(ExtremallyDisconnected TopologyByExample.KnasterRudinBouquet) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact3L66ZE5TEGFL factQUMESKNCFJ6F (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factFULCIMAJ3G2N : ¬(DiscreteTopology TopologyByExample.KnasterRudinBouquet) :=
  propLogicHSOW4744KAQM _ _ factPFM6H53UTP5F (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factTHJBYYCWUDD2 : T0Space TopologyByExample.KnasterRudinBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factGBRUWV4ZYCR7 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factMWW62K53UYP6 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterRudinBouquet :=
  propLogicB6XQEAJICZUX _ _ _ fact7QIRGQHGBF7Z factTHJBYYCWUDD2 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factN7YRSNQFABXJ : TopologyByExample.HasClosedPoint TopologyByExample.KnasterRudinBouquet :=
  propLogic2ONNXVYZFURY _ _ factJXLFJT7PKECA (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-has-closed-point» (X := (TopologyByExample.KnasterRudinBouquet)) (h1 := h1))
theorem factLVBVRGBYKZDG : ¬(PreirreducibleSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogicBTI3WTX5LYSO _ _ fact3RSYA42ZLIEO (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factUOPEXAM2HT4Z : ¬(IndiscreteTopology TopologyByExample.KnasterRudinBouquet) :=
  propLogicHSOW4744KAQM _ _ fact2AIVIE3MSRJ3 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact5DDRU5GS7NLK : ¬(∀ s : Set TopologyByExample.KnasterRudinBouquet, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogicBTI3WTX5LYSO _ _ fact5TL5TTLTTYBE (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.KnasterRudinBouquet)) (h1 := h1))
theorem fact6ETWREVETWLI : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ factELIWIWRL6J3P factFULCIMAJ3G2N (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factTUUHFUI2MTWG : ¬(LocallyConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic5BCOJZKOQKEX _ _ _ _ factGBRUWV4ZYCR7 factELIWIWRL6J3P factLVBVRGBYKZDG (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factQLSIRHJR7Z2J : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factTUUHFUI2MTWG (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact66VJTZ6LDEB6 : ¬(ParacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factLAOUKDTGKU6T (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact3DHFMVD2XKTO : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogicIRMZMUXRMMDI _ _ _ factGBRUWV4ZYCR7 factELIWIWRL6J3P (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact7E4DY4XU7ZBO : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogicNDFIW4KYMVYV _ _ _ fact3DHFMVD2XKTO fact4SZ2TKTZPXVB (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact5H3LC6ZDMJ44 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogicHXGCY2TARWSJ _ _ _ factFWBIO3PLOQZ5 fact5DDRU5GS7NLK (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factOF4QG65ODEUX : TopologyByExample.PseudonormalSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic2ONNXVYZFURY _ _ factFWBIO3PLOQZ5 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factAKJGIIWDGFGH : RegularSpace TopologyByExample.KnasterRudinBouquet :=
  propLogicILAKSUV5ZV37 _ _ _ factGBRUWV4ZYCR7 factOF4QG65ODEUX (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factYKE4ST6Z7WTW : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ factSLLVD3NJGBPC factFULCIMAJ3G2N (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factLKHWH54METXU : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogicPO62FX7M2V75 _ _ _ factGBRUWV4ZYCR7 factYKE4ST6Z7WTW (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact6DEA6N5EQBIS : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogicBTI3WTX5LYSO _ _ fact5H3LC6ZDMJ44 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factRW7MVG4AXEXM : ¬(TotallySeparatedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factYKE4ST6Z7WTW (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factUMLMMGTJRHJK : T25Space TopologyByExample.KnasterRudinBouquet :=
  propLogicIRMZMUXRMMDI _ _ _ factTHJBYYCWUDD2 factAKJGIIWDGFGH (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factJ5IPV6MOGYET : ¬(ZeroDimensionalSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ factSLLVD3NJGBPC factUOPEXAM2HT4Z (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem factVVCDCWKWPVPX : ¬(TopologyByExample.CozeroComplementedSpace TopologyByExample.LexicographicHilbertCube) := TopologyByExample.CozeroMore.not_lex_cube
theorem factI3P436TP3RSY : ¬(TopologyByExample.BasicallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicHSOW4744KAQM _ _ factVVCDCWKWPVPX (fun _ ↦ «conditional_rule.basically-disconnected-implies-cozero-complemented» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factYT6LUBC27YBI : ∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.completeLinearOrder
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factXYRPNDY5WFOY : CompactSpace TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h3569 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (CompactSpace TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := h1) : CompactSpace TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.complete-linearly-orderable-implies-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompactSpace TopologyByExample.LexicographicHilbertCube)
    have h3568 : CompactSpace TopologyByExample.LexicographicHilbertCube := propLogicOVQ5B3QYRHE2 (CompactSpace TopologyByExample.LexicographicHilbertCube) (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) factYT6LUBC27YBI h3569
    exact h3568
theorem factC6IZFTUHX2NI : ¬(PerfectlyNormalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicBTI3WTX5LYSO _ _ factVVCDCWKWPVPX (fun _ ↦ «conditional_rule.perfectly-normal-implies-cozero-complemented» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factNQQZSMEKOVAH : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicHSOW4744KAQM _ _ factC6IZFTUHX2NI (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factEGK6BY3E4GR3 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicHSOW4744KAQM _ _ factNQQZSMEKOVAH (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact2EPBS5JDQWRY : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h3580 : (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) → (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := h1) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
      | exact («conditional_rule.complete-linearly-orderable-implies-linearly-orderable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder)
    have h3579 : ∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder := propLogic2ONNXVYZFURY (∃ o : CompleteLinearOrder TopologyByExample.LexicographicHilbertCube, letI := o; OrderTopology TopologyByExample.LexicographicHilbertCube) (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) factYT6LUBC27YBI h3580
    exact h3579
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factFBN332JJNC6N : T2Space TopologyByExample.LexicographicHilbertCube := by
  first
  | infer_instance
  |
    have h3581 : (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) → (T2Space TopologyByExample.LexicographicHilbertCube) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicHilbertCube
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicHilbertCube)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicHilbertCube)
    have h3578 : T2Space TopologyByExample.LexicographicHilbertCube := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LexicographicHilbertCube, @OrderTopology TopologyByExample.LexicographicHilbertCube _ o.toPreorder) (T2Space TopologyByExample.LexicographicHilbertCube) fact2EPBS5JDQWRY h3581
    exact h3578
theorem fact7O6JBI4VV46R : WeaklyLocallyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2ONNXVYZFURY _ _ factXYRPNDY5WFOY (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factPLVO4MBDCXEQ : RegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogicNA4FZDH3CX7X _ _ _ factFBN332JJNC6N fact7O6JBI4VV46R (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factDYFSBOY7MQ64 : CompletelyRegularSpace TopologyByExample.LexicographicHilbertCube :=
  propLogicNA4FZDH3CX7X _ _ _ factPLVO4MBDCXEQ fact7O6JBI4VV46R (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factAL6R5ZR6OWUT : PreconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instConnectedSpace.toPreconnectedSpace
theorem fact5ISJUYTT6UXI : CountablyCompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2ONNXVYZFURY _ _ factXYRPNDY5WFOY (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factV4E253U5YYFD : TopologyByExample.CountablyParacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2ONNXVYZFURY _ _ fact5ISJUYTT6UXI (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factP3DGYRW4RDBY : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogicOVQ5B3QYRHE2 _ _ factV4E253U5YYFD (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact7J5FP7IUWO6D : ¬(DiscreteTopology TopologyByExample.LexicographicHilbertCube) :=
  propLogicHSOW4744KAQM _ _ factNQQZSMEKOVAH (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factF72FQV3O7OOI : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instTotallyPathDisconnectedSpace
theorem factODJW6YFYQPV5 : T1Space TopologyByExample.LexicographicHilbertCube :=
  propLogicOVQ5B3QYRHE2 _ _ factF72FQV3O7OOI (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factWLOLVS3MBNTU : T0Space TopologyByExample.LexicographicHilbertCube :=
  propLogicOVQ5B3QYRHE2 _ _ factODJW6YFYQPV5 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factBIHZTOFW2V2J : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LexicographicHilbertCube :=
  propLogicB6XQEAJICZUX _ _ _ factDYFSBOY7MQ64 factWLOLVS3MBNTU (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LexicographicHilbertCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition6GFRFZSDTNOW : Nonempty TopologyByExample.LexicographicHilbertCube := by
  have h3601 : Nonempty TopologyByExample.LexicographicHilbertCube := inferInstance
  exact h3601
theorem factPNGX2YXEMNX2 : TopologyByExample.HasClosedPoint TopologyByExample.LexicographicHilbertCube :=
  have _h3602 : Nonempty TopologyByExample.LexicographicHilbertCube := condition6GFRFZSDTNOW
  propLogicOVQ5B3QYRHE2 _ _ factODJW6YFYQPV5 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factO343VN4ILWYF : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LexicographicHilbertCube) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.lexicographicHilbertCube_not_hasCountableDispersionSet
theorem factYZBUH4O4SJPU : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LexicographicHilbertCube) :=
  propLogicBTI3WTX5LYSO _ _ factO343VN4ILWYF (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factABKHDIRAYGKV : LocallyConnectedSpace TopologyByExample.LexicographicHilbertCube := TopologyByExample.LexicographicHilbertCube.instLocallyConnectedSpace
theorem factOQSIH7U27KPZ : ¬(Subsingleton TopologyByExample.LexicographicHilbertCube) :=
  have _h3609 : Nonempty TopologyByExample.LexicographicHilbertCube := condition6GFRFZSDTNOW
  propLogicBTI3WTX5LYSO _ _ factYZBUH4O4SJPU (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factFUEOUGPJ75VS : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicNDFIW4KYMVYV _ _ _ factF72FQV3O7OOI factOQSIH7U27KPZ (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factPMECAEFUGT77 : ¬(LocallyPathConnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicZZGHTQPGM6GV _ _ _ factAL6R5ZR6OWUT factFUEOUGPJ75VS (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factE4ALJHUXET6B : ParacompactSpace TopologyByExample.LexicographicHilbertCube :=
  propLogic2ONNXVYZFURY _ _ factXYRPNDY5WFOY (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem fact2MLQMOXOZLP3 : ¬(TotallyDisconnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicBTI3WTX5LYSO _ _ factO343VN4ILWYF (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factXRJ2MVWWP5PX : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicPO62FX7M2V75 _ _ _ factODJW6YFYQPV5 fact2MLQMOXOZLP3 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factC2L7DQZUSVR6 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicBTI3WTX5LYSO _ _ factI3P436TP3RSY (fun _ ↦ «conditional_rule.strongly-connected-implies-basically-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factKIQ5UT6DYG5O : ¬(TotallySeparatedSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogicBTI3WTX5LYSO _ _ fact2MLQMOXOZLP3 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factEZ3ZUKBB3KCG : T25Space TopologyByExample.LexicographicHilbertCube :=
  propLogicIRMZMUXRMMDI _ _ _ factWLOLVS3MBNTU factPLVO4MBDCXEQ (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factUOWC3RBCKPQ4 : ¬(ZeroDimensionalSpace TopologyByExample.LexicographicHilbertCube) :=
  propLogic35ABAMOZBBM3 _ _ _ factABKHDIRAYGKV factC6IZFTUHX2NI (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.LexicographicHilbertCube)))
theorem factOHP47VQPNPJK : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h3628 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3628
  (by
    let I := Bool
    let h_nontrivial := h3628
    exact (TopologyByExample.not_arcConnectedSpace_lineWithOrigins))
theorem factNBO5YZ3F662U : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h3632 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3632
  have h3633 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3632
    exact (inferInstance))
  let : Nonempty Bool := h3633
  (by
    let I := Bool
    let h_nontrivial := h3632
    let h_nonempty := h3633
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem factPDIS6EVC2TD4 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicHSOW4744KAQM _ _ factNBO5YZ3F662U (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factUT47LE5YPJP6 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicHSOW4744KAQM _ _ factPDIS6EVC2TD4 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factTGG27UL6R2RN : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
theorem fact2FOQNSPIYQ7F : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem factZQZ54IRGLDTG : ¬(T2Space (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact2FOQNSPIYQ7F factOHP47VQPNPJK (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact74NQNPGMRUU2 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicHSOW4744KAQM _ _ factZQZ54IRGLDTG (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factT2EFUONUGTV4 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicHSOW4744KAQM _ _ fact74NQNPGMRUU2 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factUYB6KO4VLVTP : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ fact2FOQNSPIYQ7F (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factFR6D2PNWDC6X : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.locallyArcConnectedSpace_lineWithOrigins))
theorem factLQXMUSIBX2JY : ¬(NormalSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicUUQU4HMOJRAE _ _ _ _ factUYB6KO4VLVTP factFR6D2PNWDC6X factOHP47VQPNPJK (fun _ _ _ ↦ «conditional_rule.normal-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factK3H64VZ6INKK : ¬(CompletelyNormalSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicHSOW4744KAQM _ _ factLQXMUSIBX2JY (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factAMOX566ICW6G : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h3653 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3653
  (by
    let I := Bool
    let h_nontrivial := h3653
    exact (TopologyByExample.LineWithOrigins.not_semiregularSpace))
theorem factMU4PGKVFGVUD : ¬(RegularSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicHSOW4744KAQM _ _ factAMOX566ICW6G (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factVM65GFKILHU6 : ¬(CompletelyRegularSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicHSOW4744KAQM _ _ factMU4PGKVFGVUD (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factE5QALAZQ3KEN : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.countablyMetacompactSpace))
theorem factLLXOBXNNHAVC : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem factYWGIGRWMC2NG : ¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factLLXOBXNNHAVC factTGG27UL6R2RN (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factPJWVTRJ7A46N : ¬(DiscreteTopology (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicHSOW4744KAQM _ _ factYWGIGRWMC2NG (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factVH3U4LL45GUZ : ¬(T25Space (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicBTI3WTX5LYSO _ _ factZQZ54IRGLDTG (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factKCUCYGXCLYE3 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicHSOW4744KAQM _ _ factVH3U4LL45GUZ (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factYQP7SNJRA4WB : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionXUX2EEQ6XAF2 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h3669 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3669
  have h3670 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3669
    exact (inferInstance))
  let : Nonempty Bool := h3670
  have h3668 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h3669
    let h_nonempty := h3670
    exact (inferInstance))
  exact h3668
theorem factBFQRAAUQE7EC : TopologyByExample.HasClosedPoint (TopologyByExample.LineWithOrigins Bool) :=
  have _h3671 : Nonempty (TopologyByExample.LineWithOrigins Bool) := conditionXUX2EEQ6XAF2
  propLogicOVQ5B3QYRHE2 _ _ factYQP7SNJRA4WB (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factH6R4EFPBWHCJ : TopologyByExample.LocalModels.Charts (TopologyByExample.LineWithOrigins Bool) ℝ :=
  (by
    let I := Bool
    exact (TopologyByExample.LocalModels.line_origins))
theorem factKEQ4QGGHA2RA : LocallyConnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factH6R4EFPBWHCJ (fun h1 ↦ «conditional_rule.locally-one-euclidean-implies-locally-connected» (X := (TopologyByExample.LineWithOrigins Bool)) (h1 := h1))
theorem factCHBBGP7MZDOF : LocallyPathConnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic2ONNXVYZFURY _ _ factFR6D2PNWDC6X (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factO3KM2L3R63YO : ParacompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  have h3679 : Finite Bool := inferInstance
  let : Finite Bool := h3679
  (by
    let I := Bool
    let h_finite := h3679
    exact (TopologyByExample.LineWithOrigins.paracompactSpace))
theorem factXB5AKL675FKS : ¬(PerfectlyNormalSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicBTI3WTX5LYSO _ _ factK3H64VZ6INKK (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factVZ2NJZOGRKME : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicBTI3WTX5LYSO _ _ factNBO5YZ3F662U (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factOBJ35AX6DLNG : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicZZGHTQPGM6GV _ _ _ fact2FOQNSPIYQ7F factVZ2NJZOGRKME (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact43WKLNTJWH6C : ¬(Subsingleton (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicBTI3WTX5LYSO _ _ factOHP47VQPNPJK (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact25GYVFXAIRU4 : T0Space (TopologyByExample.LineWithOrigins Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factYQP7SNJRA4WB (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factHAJCVFYQ6WAH : ¬(TotallyDisconnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic35ABAMOZBBM3 _ _ _ factUYB6KO4VLVTP fact43WKLNTJWH6C (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factVJ7ZMM3SO64F : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicCEAWPNL42FWE _ _ _ fact2FOQNSPIYQ7F fact43WKLNTJWH6C (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factXCQANDQ3HXGL : ¬(TotallySeparatedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogicBTI3WTX5LYSO _ _ factZQZ54IRGLDTG (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem factPPMJLB73NOHK : ¬(TopologyByExample.CozeroComplementedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CozeroMore.longCircle
theorem factE3YIWUXTROY4 : ¬(TopologyByExample.BasicallyDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicHSOW4744KAQM _ _ factPPMJLB73NOHK (fun _ ↦ «conditional_rule.basically-disconnected-implies-cozero-complemented» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factD64NVSAAUUNU : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicKYWSBY647C7G _ _ factUNCEYRTH5C7K («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact4A7QBJ32HIBO : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem factTEW3QIPVD6BB : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic2ONNXVYZFURY _ _ fact4A7QBJ32HIBO (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem factYJTS7GXPZ5QV : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem factZ7TANQX5OKYJ : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogicHSOW4744KAQM _ _ factYJTS7GXPZ5QV (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact75TM4G2OGXFC : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factTEW3QIPVD6BB factZ7TANQX5OKYJ (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem factZ2KESDUWGBIH : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic65OWCPMFE6TS _ _ fact75TM4G2OGXFC («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem factRDUJVNGKVRRF : ¬(TopologyByExample.BiconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicNXLAYIACK4BU _ _ _ factD64NVSAAUUNU factZ2KESDUWGBIH (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factLJARAVWQVDOT : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicPO62FX7M2V75 _ _ _ factUIGN5N52DQY5 factH3NIB7BW3ZA7 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factQ6OUKQNVO2C2 : ¬(DiscreteTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicAHLBXSEGHYIE _ _ factDN735ZKS3CKJ («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact7WGR2H6BU5LN : TopologyByExample.HomogeneousSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenProblemSpaceProperties.openLongRay_homogeneous
theorem factQDJDXYG5IKNO : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenLongRay := TopologyByExample.OpenProblemSpaceProperties.openLongRay_hfpp
theorem fact7FLP5CRX3TMX : T0Space TopologyByExample.OpenLongRay :=
  propLogicIRMZMUXRMMDI _ _ _ fact7WGR2H6BU5LN factQDJDXYG5IKNO (fun _ _ ↦ «conditional_rule.homogeneous-hfpp-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem factQBZWOP7ICTZ4 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicKYWSBY647C7G _ _ fact7FLP5CRX3TMX («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem factL6H7HK7GPMW2 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicB6XQEAJICZUX _ _ _ factHC6YSM6DSQLD factQBZWOP7ICTZ4 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factIOXPBW44UDLG : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenLongRay) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.openLongRay_not_hasCountableDispersionSet
theorem factPZSXXGO5OLBN : ¬(TopologyByExample.HasCountableDispersionSet (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factIOXPBW44UDLG («conditional_rule.one-point-compactification-has-countable-dispersion-set» (X := (TopologyByExample.OpenLongRay)))
theorem factI3JQJXRCRKNV : ¬(TopologyByExample.HasDispersionPoint (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicPO62FX7M2V75 _ _ _ factUIGN5N52DQY5 factH3NIB7BW3ZA7 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact4WDZPW6UD7BQ : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicHSOW4744KAQM _ _ factH3NIB7BW3ZA7 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factPDWYEUSX6EWY : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicHSOW4744KAQM _ _ factYQVTORCW4FSN (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact5E43MLIYQYXN : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogicHXGCY2TARWSJ _ _ _ fact4A7QBJ32HIBO factZ7TANQX5OKYJ (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact3R4ABHCNG7DK : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic65OWCPMFE6TS _ _ fact5E43MLIYQYXN («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
theorem fact3HCPKX45WYJV : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicBTI3WTX5LYSO _ _ factE3YIWUXTROY4 (fun _ ↦ «conditional_rule.strongly-connected-implies-basically-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factCPTUS6S7DHNH : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicEKXBWKHCEO2D _ _ _ factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
theorem factGTFHUQJPGITP : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogicBTI3WTX5LYSO _ _ factIOXPBW44UDLG (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.OpenLongRay)))
theorem factDLTPJY53AVGO : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factGTFHUQJPGITP («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem factZRG74A3ZHJQU : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogicBTI3WTX5LYSO _ _ factGTFHUQJPGITP (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem factXATKMZWIIUR3 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factZRG74A3ZHJQU («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.OpenLongRay)))
theorem factXZQBBNXLQ55J : T25Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4NZA7YELCZNG _ _ _ factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem factRVRQDH2K3QAJ : TopologyByExample.LocalModels.Charts TopologyByExample.OpenLongRay ℝ := TopologyByExample.LocalModels.open_long_ray
theorem factIJN7UX2PLAVK : LocallyConnectedSpace TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factRVRQDH2K3QAJ (fun h1 ↦ «conditional_rule.locally-one-euclidean-implies-locally-connected» (X := (TopologyByExample.OpenLongRay)) (h1 := h1))
theorem factUZWS5SXWW4B2 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic35ABAMOZBBM3 _ _ _ factIJN7UX2PLAVK factURYUGZEBB5WS (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem factAVLZFL4I7HBP : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factUZWS5SXWW4B2 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
theorem fact76PAYAAVMHQ4 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem factH4ISCVJYQA52 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_biconnectedSpace
theorem fact2IPRGJ2PRD64 : ¬(Subsingleton TopologyByExample.LongLexicographicProduct) :=
  propLogicBTI3WTX5LYSO _ _ factH4ISCVJYQA52 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact7HQGKCZBQDOV : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogicNDFIW4KYMVYV _ _ _ fact76PAYAAVMHQ4 fact2IPRGJ2PRD64 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factW6QVPHTU3CB2 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogicHSOW4744KAQM _ _ fact7HQGKCZBQDOV (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factRN6BPOBJCGSN : CompletelyRegularSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem fact3HQLUT45JS67 : RegularSpace TopologyByExample.LongLexicographicProduct :=
  propLogic2ONNXVYZFURY _ _ factRN6BPOBJCGSN (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factEJ3WSNFKXHAJ : ¬(NormalSpace TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_normalSpace
theorem factETUIUPKXSEDO : ¬(ParacompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact3HQLUT45JS67 factEJ3WSNFKXHAJ (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factKU5ANTJE3EVJ : ¬(CompactSpace TopologyByExample.LongLexicographicProduct) :=
  propLogicHSOW4744KAQM _ _ factETUIUPKXSEDO (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factS6ONPYR3FJDR : ¬(FirstCountableTopology TopologyByExample.LongLexicographicProduct) := TopologyByExample.LongLexicographicProduct.not_firstCountableTopology
theorem factZWZH2MCOXIJT : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLexicographicProduct) :=
  propLogicBTI3WTX5LYSO _ _ factS6ONPYR3FJDR (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factCWNICJKTVBMB : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LongLexicographicProduct) :=
  propLogicHSOW4744KAQM _ _ factZWZH2MCOXIJT (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factZXUTFFZNM4HF : ¬(CompletelyNormalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogicHSOW4744KAQM _ _ factEJ3WSNFKXHAJ (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factEQ4CZQGXGPXH : PreconnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem factJHJJHY2SOUMZ : SeqCompactSpace TopologyByExample.LongLexicographicProduct := TopologyByExample.LongLexicographicProduct.instSeqCompactSpace
theorem factKMVLKZNZFZCK : CountablyCompactSpace TopologyByExample.LongLexicographicProduct :=
  propLogicOVQ5B3QYRHE2 _ _ factJHJJHY2SOUMZ (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factLP63KHHK764R : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLexicographicProduct :=
  propLogic2ONNXVYZFURY _ _ factKMVLKZNZFZCK (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factPSQDTZ2LWAPP : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLexicographicProduct :=
  propLogicOVQ5B3QYRHE2 _ _ factLP63KHHK764R (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact7Q7PI53MB5D3 : ¬(DiscreteTopology TopologyByExample.LongLexicographicProduct) :=
  propLogicHSOW4744KAQM _ _ factZWZH2MCOXIJT (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factDQA6G6ZWZF7H : T1Space TopologyByExample.LongLexicographicProduct :=
  propLogicOVQ5B3QYRHE2 _ _ fact76PAYAAVMHQ4 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact7CCBVX2JORSC : T0Space TopologyByExample.LongLexicographicProduct :=
  propLogicOVQ5B3QYRHE2 _ _ factDQA6G6ZWZF7H (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factE4ZBS7QQO4WP : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLexicographicProduct :=
  propLogicB6XQEAJICZUX _ _ _ factRN6BPOBJCGSN fact7CCBVX2JORSC (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact2KNKYTOZ626O : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LongLexicographicProduct) := TopologyByExample.TailCleanupMainClosures.longLexicographicProduct_not_hasCountableDispersionSet
theorem factDI5YMC6EKQFF : ¬(LocallyPathConnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogicZZGHTQPGM6GV _ _ _ factEQ4CZQGXGPXH fact7HQGKCZBQDOV (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factB3Y5YKNXPF47 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogicHSOW4744KAQM _ _ factDI5YMC6EKQFF (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factHCB4P3XO45HQ : LocallyConnectedSpace TopologyByExample.LongLexicographicProduct := inferInstance
theorem factH5NB624QYIUM : WeaklyLocallyCompactSpace TopologyByExample.LongLexicographicProduct := TopologyByExample.LongLexicographicProduct.instWeaklyLocallyCompactSpace
theorem factPLMU2JGQOJRX : ¬(PerfectlyNormalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic7P4VMALEVM6E _ _ _ factH5NB624QYIUM factS6ONPYR3FJDR (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factUUE47QI4BIP3 : R1Space TopologyByExample.LongLexicographicProduct :=
  propLogicOVQ5B3QYRHE2 _ _ fact3HQLUT45JS67 (fun _ ↦ «conditional_rule.regular-implies-r1» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factK7KCOLHZBJWW : ¬(TotallyDisconnectedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogicBTI3WTX5LYSO _ _ fact2KNKYTOZ626O (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factEBKJRUP5C2OQ : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLexicographicProduct) :=
  propLogicPO62FX7M2V75 _ _ _ factDQA6G6ZWZF7H factK7KCOLHZBJWW (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factKRBQ2ZQ22B3N : T2Space TopologyByExample.LongLexicographicProduct :=
  propLogicVXPYTCAQVOBL _ _ _ factUUE47QI4BIP3 fact7CCBVX2JORSC (fun _ _ ↦ «conditional_rule.r1-t0-implies-t2» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factJPFO25SDYGFD : ¬(TotallySeparatedSpace TopologyByExample.LongLexicographicProduct) :=
  propLogicBTI3WTX5LYSO _ _ factK7KCOLHZBJWW (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factNBQNVOAGBKTN : T25Space TopologyByExample.LongLexicographicProduct :=
  propLogicIRMZMUXRMMDI _ _ _ fact7CCBVX2JORSC fact3HQLUT45JS67 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factSJCDPUD7U4T6 : ¬(ZeroDimensionalSpace TopologyByExample.LongLexicographicProduct) :=
  propLogic35ABAMOZBBM3 _ _ _ factHCB4P3XO45HQ factPLMU2JGQOJRX (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact773DGFYACVLT : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLexicographicRay := TopologyByExample.LongLexicographicRayProfile.totallyPathDisconnectedSpace
theorem factCBCZ5SHPSMLU : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LongLexicographicRay) := TopologyByExample.MainClosures.longLexicographicRay_not_hasCountableDispersionSet
theorem fact2VDBLNBOZGGB : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.LongLexicographicRay) :=
  propLogicBTI3WTX5LYSO _ _ factCBCZ5SHPSMLU (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.LongLexicographicRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionRHZMAHPAW5TH : Nonempty TopologyByExample.LongLexicographicRay := by
  have h3809 : Nonempty TopologyByExample.LongLexicographicRay := TopologyByExample.LongLexicographicRayProfile.nonempty
  exact h3809
theorem factB2UFT6HZNMEO : ¬(Subsingleton TopologyByExample.LongLexicographicRay) :=
  have _h3810 : Nonempty TopologyByExample.LongLexicographicRay := conditionRHZMAHPAW5TH
  propLogicBTI3WTX5LYSO _ _ fact2VDBLNBOZGGB (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.LongLexicographicRay)))
theorem factO6N6TKW75PW6 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLexicographicRay) :=
  propLogicNDFIW4KYMVYV _ _ _ fact773DGFYACVLT factB2UFT6HZNMEO (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongLexicographicRay)))
theorem factJZSFUCGPO7MT : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.LongLexicographicRay) :=
  propLogicHSOW4744KAQM _ _ factO6N6TKW75PW6 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.LongLexicographicRay)))
theorem factT4REHBCTQOLI : ¬(CompactSpace TopologyByExample.LongLexicographicRay) := TopologyByExample.LongLexicographicRayProfile.not_compactSpace
theorem fact7HOO2ZBTE7GY : ¬(PerfectlyNormalSpace TopologyByExample.LongLexicographicRay) := TopologyByExample.LongLexicographicRayProfile.not_perfectlyNormalSpace
theorem factJRTSI577B64O : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLexicographicRay) :=
  propLogicHSOW4744KAQM _ _ fact7HOO2ZBTE7GY (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLexicographicRay)))
theorem fact4IMWMHOQXF6M : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LongLexicographicRay) :=
  propLogicHSOW4744KAQM _ _ factJRTSI577B64O (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.LongLexicographicRay)))
theorem factFCWSJQJ6YJXA : ∃ o : LinearOrder TopologyByExample.LongLexicographicRay, @OrderTopology TopologyByExample.LongLexicographicRay _ o.toPreorder := TopologyByExample.LongLexicographicRayProfile.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factA3HVB3JM6NBI : CompletelyNormalSpace TopologyByExample.LongLexicographicRay := by
  first
  | infer_instance
  |
    have h3819 : (∃ o : LinearOrder TopologyByExample.LongLexicographicRay, @OrderTopology TopologyByExample.LongLexicographicRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLexicographicRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLexicographicRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLexicographicRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLexicographicRay)
    have h3818 : CompletelyNormalSpace TopologyByExample.LongLexicographicRay := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.LongLexicographicRay) (∃ o : LinearOrder TopologyByExample.LongLexicographicRay, @OrderTopology TopologyByExample.LongLexicographicRay _ o.toPreorder) factFCWSJQJ6YJXA h3819
    exact h3818
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factXHKKPYUWB3N3 : T2Space TopologyByExample.LongLexicographicRay := by
  first
  | infer_instance
  |
    have h3823 : (∃ o : LinearOrder TopologyByExample.LongLexicographicRay, @OrderTopology TopologyByExample.LongLexicographicRay _ o.toPreorder) → (T2Space TopologyByExample.LongLexicographicRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLexicographicRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLexicographicRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLexicographicRay)
    have h3822 : T2Space TopologyByExample.LongLexicographicRay := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LongLexicographicRay, @OrderTopology TopologyByExample.LongLexicographicRay _ o.toPreorder) (T2Space TopologyByExample.LongLexicographicRay) factFCWSJQJ6YJXA h3823
    exact h3822
theorem factBQDY5KAWZ3E2 : WeaklyLocallyCompactSpace TopologyByExample.LongLexicographicRay := TopologyByExample.LongLexicographicRayProfile.weaklyLocallyCompactSpace
theorem factO3WHBOPHWMNY : RegularSpace TopologyByExample.LongLexicographicRay :=
  propLogicNA4FZDH3CX7X _ _ _ factXHKKPYUWB3N3 factBQDY5KAWZ3E2 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLexicographicRay)))
theorem factZDPYGMBVVRXB : CompletelyRegularSpace TopologyByExample.LongLexicographicRay :=
  propLogicNA4FZDH3CX7X _ _ _ factO3WHBOPHWMNY factBQDY5KAWZ3E2 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLexicographicRay)))
theorem factLYQMVKK5SFD2 : PreconnectedSpace TopologyByExample.LongLexicographicRay := TopologyByExample.LongLexicographicRayProfile.preconnectedSpace
theorem factZKDHHQMWGAGN : ∀ s : Set TopologyByExample.LongLexicographicRay, s.Countable → IsCompact (closure s) := TopologyByExample.LongLexicographicRayProfile.omegaBounded
theorem factB7F7YTZTN4ZY : CountablyCompactSpace TopologyByExample.LongLexicographicRay :=
  propLogicOVQ5B3QYRHE2 _ _ factZKDHHQMWGAGN (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.LongLexicographicRay)) (h1 := h1))
theorem factV5AJDE5FKRTY : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLexicographicRay :=
  propLogic2ONNXVYZFURY _ _ factB7F7YTZTN4ZY (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLexicographicRay)))
theorem factF53SZWV76WI3 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLexicographicRay :=
  propLogicOVQ5B3QYRHE2 _ _ factV5AJDE5FKRTY (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLexicographicRay)))
theorem fact2LFZHAV7OY2C : ¬(DiscreteTopology TopologyByExample.LongLexicographicRay) :=
  propLogicHSOW4744KAQM _ _ factJRTSI577B64O (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLexicographicRay)))
theorem factGGTETWJ2EW6V : T1Space TopologyByExample.LongLexicographicRay :=
  propLogicOVQ5B3QYRHE2 _ _ fact773DGFYACVLT (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.LongLexicographicRay)))
theorem factQ457EOTIFJYS : T0Space TopologyByExample.LongLexicographicRay :=
  propLogicOVQ5B3QYRHE2 _ _ factGGTETWJ2EW6V (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLexicographicRay)))
theorem factLWAKQYHZ7BFB : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLexicographicRay :=
  propLogicB6XQEAJICZUX _ _ _ factZDPYGMBVVRXB factQ457EOTIFJYS (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LongLexicographicRay)))
theorem factAYXHS3THSNNH : TopologyByExample.HasClosedPoint TopologyByExample.LongLexicographicRay :=
  have _h3841 : Nonempty TopologyByExample.LongLexicographicRay := conditionRHZMAHPAW5TH
  propLogicOVQ5B3QYRHE2 _ _ factGGTETWJ2EW6V (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLexicographicRay)))
theorem factYBFAB57TXONP : ¬(LocallyPathConnectedSpace TopologyByExample.LongLexicographicRay) :=
  propLogic7P4VMALEVM6E _ _ _ fact773DGFYACVLT fact2LFZHAV7OY2C (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongLexicographicRay)))
theorem factNBQASWGKAOBW : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLexicographicRay) :=
  propLogicHSOW4744KAQM _ _ factYBFAB57TXONP (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLexicographicRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact7YPKYNEVPVO6 : LocallyConnectedSpace TopologyByExample.LongLexicographicRay := by
  first
  | infer_instance
  |
    have h3848 : (∃ o : LinearOrder TopologyByExample.LongLexicographicRay, @OrderTopology TopologyByExample.LongLexicographicRay _ o.toPreorder) → (PreconnectedSpace TopologyByExample.LongLexicographicRay) → (LocallyConnectedSpace TopologyByExample.LongLexicographicRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLexicographicRay
      intro h1 h2
      let : PreconnectedSpace TopologyByExample.LongLexicographicRay := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.LongLexicographicRay)
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.LongLexicographicRay)
    have h3847 : LocallyConnectedSpace TopologyByExample.LongLexicographicRay := propLogicIRMZMUXRMMDI (PreconnectedSpace TopologyByExample.LongLexicographicRay) (∃ o : LinearOrder TopologyByExample.LongLexicographicRay, @OrderTopology TopologyByExample.LongLexicographicRay _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.LongLexicographicRay) factFCWSJQJ6YJXA factLYQMVKK5SFD2 h3848
    exact h3847
theorem factNONY67I2CXWO : NormalSpace TopologyByExample.LongLexicographicRay :=
  propLogic2ONNXVYZFURY _ _ factA3HVB3JM6NBI (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLexicographicRay)))
theorem fact2HTOX26CJE5R : ¬(ParacompactSpace TopologyByExample.LongLexicographicRay) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factB7F7YTZTN4ZY factT4REHBCTQOLI (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLexicographicRay)))
theorem factJG3TEVRFR3O3 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLexicographicRay) :=
  propLogicBTI3WTX5LYSO _ _ factCBCZ5SHPSMLU (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.LongLexicographicRay)))
theorem factWFGMSKUA6YDO : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLexicographicRay) :=
  propLogicPO62FX7M2V75 _ _ _ factGGTETWJ2EW6V factJG3TEVRFR3O3 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.LongLexicographicRay)))
theorem factHJYKBH52HE6C : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.LongLexicographicRay) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factAYXHS3THSNNH factT4REHBCTQOLI (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.LongLexicographicRay)))
theorem factSKJJSXEB2BBR : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LongLexicographicRay) :=
  propLogicZZGHTQPGM6GV _ _ _ factNONY67I2CXWO factHJYKBH52HE6C (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.LongLexicographicRay)))
theorem factM45XZXUHMWPR : ¬(TotallySeparatedSpace TopologyByExample.LongLexicographicRay) :=
  propLogicBTI3WTX5LYSO _ _ factJG3TEVRFR3O3 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLexicographicRay)))
theorem factQH6BKVAKL7WA : T25Space TopologyByExample.LongLexicographicRay :=
  propLogicIRMZMUXRMMDI _ _ _ factQ457EOTIFJYS factO3WHBOPHWMNY (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLexicographicRay)))
theorem factLKC2H7RKB5DY : ¬(ZeroDimensionalSpace TopologyByExample.LongLexicographicRay) :=
  propLogic35ABAMOZBBM3 _ _ _ fact7YPKYNEVPVO6 fact7HOO2ZBTE7GY (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.LongLexicographicRay)))
theorem factV62IJ5QLRC3O : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factELDIGFX2GEPX : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h3869 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h3868 : T2Space TopologyByExample.LongLine := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) factV62IJ5QLRC3O h3869
    exact h3868
theorem factKXOQOOAYBSO4 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem factVIADF3LNLHQ7 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine :=
  propLogicZ5QG5UVBVFQI _ _ _ factELDIGFX2GEPX factKXOQOOAYBSO4 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LongLine)))
theorem factTSFMCE7MAMAQ : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem factNRQ4RKVU27YQ : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem factWDMEUXJEYALK : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogicHSOW4744KAQM _ _ factNRQ4RKVU27YQ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem factYRFY77FP5QVV : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LongLine) :=
  propLogicHSOW4744KAQM _ _ factWDMEUXJEYALK (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factBE33MZOEDN6G : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h3876 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h3875 : CompletelyNormalSpace TopologyByExample.LongLine := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) factV62IJ5QLRC3O h3876
    exact h3875
theorem fact3JDAXKKB54AZ : TopologyByExample.EmbedsInWGroup TopologyByExample.LongLine := TopologyByExample.PointGames.longLine.2
theorem fact5MEL6ASL6IFQ : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogicOVQ5B3QYRHE2 _ _ fact3JDAXKKB54AZ (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem factSAITQABEFS72 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogicOVQ5B3QYRHE2 _ _ factKXOQOOAYBSO4 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem factO4PTCHQRS2XO : ¬(ContractibleSpace TopologyByExample.LongLine) := TopologyByExample.HomotopyMore.longLine
theorem fact47KTM52N3NQE : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem factS3AAF5D7DHF5 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogicOVQ5B3QYRHE2 _ _ fact47KTM52N3NQE (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem factSWUMHPVAOIFQ : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2ONNXVYZFURY _ _ factS3AAF5D7DHF5 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem factGSDSSESWCQ2N : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogicOVQ5B3QYRHE2 _ _ factSWUMHPVAOIFQ (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem factMZCSIE7DMKJG : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogicHSOW4744KAQM _ _ factWDMEUXJEYALK (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem factQY5RKKSCY4R5 : T1Space TopologyByExample.LongLine :=
  propLogicOVQ5B3QYRHE2 _ _ factELDIGFX2GEPX (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem factLKYHPVNPPAXT : T0Space TopologyByExample.LongLine :=
  propLogicOVQ5B3QYRHE2 _ _ factQY5RKKSCY4R5 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem factIXRS37Z7UBRJ : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLine :=
  propLogicB6XQEAJICZUX _ _ _ fact5MEL6ASL6IFQ factLKYHPVNPPAXT (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionZ7ONIPTEDSQT : Nonempty TopologyByExample.LongLine := by
  have h3896 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h3896
theorem factCJOXJANQZDEZ : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h3897 : Nonempty TopologyByExample.LongLine := conditionZ7ONIPTEDSQT
  propLogicOVQ5B3QYRHE2 _ _ factQY5RKKSCY4R5 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem factOCEXYJQL4CKL : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LongLine) := TopologyByExample.Theorems.DispersionSetOnlyMainClosures.longLine_not_hasCountableDispersionSet
theorem factNIZAY2QG766H : TopologyByExample.LocalModels.Charts TopologyByExample.LongLine ℝ := TopologyByExample.LocalModels.long_line
theorem fact7MFH2XWHVVW2 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.LongLine) :=
  propLogic27A7SAUGIGCQ _ _ factNIZAY2QG766H (fun h1 ↦ «conditional_rule.locally-one-euclidean-implies-not-has-isolated-point» (X := (TopologyByExample.LongLine)) (h1 := h1))
theorem fact6HQPIEGYGK2T : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogicHSOW4744KAQM _ _ factNRQ4RKVU27YQ (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem factZ3PBFMMKCFKQ : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact33L6C7FZZ4U2 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogicOVQ5B3QYRHE2 _ _ factNIZAY2QG766H (fun h1 ↦ «conditional_rule.locally-one-euclidean-implies-locally-connected» (X := (TopologyByExample.LongLine)) (h1 := h1))
theorem factJ7BME5U7TT32 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2ONNXVYZFURY _ _ factZ3PBFMMKCFKQ (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem factXKF4FCRL6SHV : NormalSpace TopologyByExample.LongLine :=
  propLogic2ONNXVYZFURY _ _ factBE33MZOEDN6G (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem factRXINCSPLYOLW : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact6BPHMBPWADDN : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.LongLine) :=
  have _h3910 : Nonempty TopologyByExample.LongLine := conditionZ7ONIPTEDSQT
  propLogic27A7SAUGIGCQ _ _ factRXINCSPLYOLW (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.LongLine)))
theorem factP4I57F5PGAKJ : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factS3AAF5D7DHF5 factTSFMCE7MAMAQ (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem factHDG4QVW25FYL : RegularSpace TopologyByExample.LongLine :=
  propLogic2ONNXVYZFURY _ _ fact5MEL6ASL6IFQ (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact56QXWIM4S553 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLine) :=
  propLogicLWJE4IVQAAPA _ _ _ fact7MFH2XWHVVW2 fact6BPHMBPWADDN (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (TopologyByExample.LongLine)) (h2 := h2))
theorem factMSG22LHSLLO2 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LongLine) :=
  propLogicCEAWPNL42FWE _ _ _ fact5MEL6ASL6IFQ fact6HQPIEGYGK2T (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact5I5CON27AN2M : ¬(Subsingleton TopologyByExample.LongLine) :=
  have _h3921 : Nonempty TopologyByExample.LongLine := conditionZ7ONIPTEDSQT
  propLogicBTI3WTX5LYSO _ _ factO4PTCHQRS2XO (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.LongLine)))
theorem factWXABIBJCU6Y6 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLine) :=
  propLogicBTI3WTX5LYSO _ _ factOCEXYJQL4CKL (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.LongLine)))
theorem factYXF3GA3LMFRP : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLine) :=
  propLogicCEAWPNL42FWE _ _ _ factKXOQOOAYBSO4 fact5I5CON27AN2M (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongLine)))
theorem factSQYZ5K7TRH24 : ¬(TotallySeparatedSpace TopologyByExample.LongLine) :=
  propLogicBTI3WTX5LYSO _ _ factWXABIBJCU6Y6 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact5TSBIRBVPSB5 : T25Space TopologyByExample.LongLine :=
  propLogicIRMZMUXRMMDI _ _ _ factLKYHPVNPPAXT factHDG4QVW25FYL (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact46VBEFMJTQIW : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic35ABAMOZBBM3 _ _ _ fact33L6C7FZZ4U2 factNRQ4RKVU27YQ (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem factC5LV4BAUPE3V : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyCompactSpace
theorem factGLLOMHWP65I7 : ¬(CompactSpace TopologyByExample.MADPsiSpace) :=
  propLogicHSOW4744KAQM _ _ factC5LV4BAUPE3V (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem factJORVD7266KIY : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem factPO3T3NO5PXHH : ¬(PerfectlyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogicBTI3WTX5LYSO _ _ factJORVD7266KIY (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem factTZKZBI3I3L5L : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogicHSOW4744KAQM _ _ factPO3T3NO5PXHH (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem fact7P2UM3QHRCCI : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MADPsiSpace) :=
  propLogicHSOW4744KAQM _ _ factTZKZBI3I3L5L (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MADPsiSpace)))
theorem factW7PY56D3BKAD : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem factVDFCHUZBG6U2 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogicCEAWPNL42FWE _ _ _ factW7PY56D3BKAD factJORVD7266KIY (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem factBSXLGESN7UKC : ¬(CompletelyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogicHSOW4744KAQM _ _ factVDFCHUZBG6U2 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem factBIKBFRTOPS3S : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact4PYVAKG4UOSS : CompletelyRegularSpace TopologyByExample.MADPsiSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factBIKBFRTOPS3S (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem fact6N5P7I2NPL24 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MADPsiSpace) :=
  propLogicBTI3WTX5LYSO _ _ factJORVD7266KIY (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem factUNMZV6FROZ5U : ¬(DiscreteTopology TopologyByExample.MADPsiSpace) :=
  propLogicHSOW4744KAQM _ _ fact6N5P7I2NPL24 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MADPsiSpace)))
theorem factPUSCMQLUCQA6 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem factAWPEVI57EA5E : T0Space TopologyByExample.MADPsiSpace :=
  propLogic2ONNXVYZFURY _ _ factPUSCMQLUCQA6 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem factYT6FW6DTT2CD : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MADPsiSpace :=
  propLogicB6XQEAJICZUX _ _ _ fact4PYVAKG4UOSS factAWPEVI57EA5E (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.MADPsiSpace)))
theorem factVTCQD4O6TED2 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogic4UB2S7LKD7V7 _ _ _ factPUSCMQLUCQA6 factUNMZV6FROZ5U (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem factS3PR2Z7336BR : ¬(LocallyConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factBIKBFRTOPS3S factPO3T3NO5PXHH (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem factG5UDXFTWGST7 : ¬(LocallyPathConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogicBTI3WTX5LYSO _ _ factS3PR2Z7336BR (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact4PNZAJ2STVHS : ¬(ParacompactSpace TopologyByExample.MADPsiSpace) :=
  propLogicBTI3WTX5LYSO _ _ factJORVD7266KIY (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem factSGNP5HQ7HSOB : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem factQGRBLUS7L3XX : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem factOGT5JGG4IQXD : RegularSpace TopologyByExample.MADPsiSpace :=
  propLogicNA4FZDH3CX7X _ _ _ factSGNP5HQ7HSOB factQGRBLUS7L3XX (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem factRW267KMB6R2P : T1Space TopologyByExample.MADPsiSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factSGNP5HQ7HSOB (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact6UCCO6NYB5HT : TotallyDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogicVXPYTCAQVOBL _ _ _ factPUSCMQLUCQA6 factRW267KMB6R2P (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem factEBGK25UL3G6S : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic2ONNXVYZFURY _ _ fact6UCCO6NYB5HT (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact77XXWX4EOQYW : TotallySeparatedSpace TopologyByExample.MADPsiSpace :=
  propLogicILAKSUV5ZV37 _ _ _ factBIKBFRTOPS3S factAWPEVI57EA5E (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MADPsiSpace)))
theorem fact72SLQVBJG76P : T25Space TopologyByExample.MADPsiSpace :=
  propLogicIRMZMUXRMMDI _ _ _ factAWPEVI57EA5E factOGT5JGG4IQXD (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem factJKGOBJ6W5TNW : TopologyByExample.ArcConnectedSpace TopologyByExample.MixedRay := inferInstance
theorem factFWBRDHSU5PM6 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.MixedRay) := TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.not_locallyRelativelyCompactSpace
theorem factWWHNUG5G5K5U : ¬(CompactSpace TopologyByExample.MixedRay) :=
  propLogicHSOW4744KAQM _ _ factFWBRDHSU5PM6 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.MixedRay)))
theorem factALBV62F2QDEK : ¬(T1Space TopologyByExample.MixedRay) := TopologyByExample.MixedRay.not_t1Space
theorem factBJZGJB5ER2NU : ¬(T2Space TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factALBV62F2QDEK (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact6ATTWK62D54P : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MixedRay) :=
  propLogicHSOW4744KAQM _ _ factBJZGJB5ER2NU (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem factIQMDVPDIRWVA : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MixedRay) :=
  propLogicHSOW4744KAQM _ _ fact6ATTWK62D54P (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MixedRay)))
theorem factEZBTACBNZDQO : CompletelyNormalSpace TopologyByExample.MixedRay := inferInstance
theorem factRNJGAOPDSNKL : ¬(TopologyByExample.SemiregularSpace TopologyByExample.MixedRay) := TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.not_semiregularSpace
theorem fact66JXNRX7JVAY : ¬(RegularSpace TopologyByExample.MixedRay) :=
  propLogicHSOW4744KAQM _ _ factRNJGAOPDSNKL (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.MixedRay)))
theorem factSQVU3GODNS5A : ¬(CompletelyRegularSpace TopologyByExample.MixedRay) :=
  propLogicHSOW4744KAQM _ _ fact66JXNRX7JVAY (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.MixedRay)))
theorem factPFJ25PGPNIRY : TopologyByExample.PathPreconnectedSpace TopologyByExample.MixedRay :=
  propLogic2ONNXVYZFURY _ _ factJKGOBJ6W5TNW (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.MixedRay)))
theorem factVNW76HHA4QQR : PreconnectedSpace TopologyByExample.MixedRay :=
  propLogicOVQ5B3QYRHE2 _ _ factPFJ25PGPNIRY (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MixedRay)))
theorem factRSPFWZDI4XB7 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.MixedRay) := TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.not_hasCountableDispersionSet
theorem factPLVCAVA3ZDJE : ¬(Countable TopologyByExample.MixedRay) :=
  propLogicHSOW4744KAQM _ _ factRSPFWZDI4XB7 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.MixedRay)))
theorem factET73EO4UK5HK : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.MixedRay) := TopologyByExample.MixedRay.not_countablyMetacompactSpace
theorem factZBUXCDE55PZA : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factET73EO4UK5HK (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.MixedRay)))
theorem fact3E2E5HKGDKB5 : ¬(DiscreteTopology TopologyByExample.MixedRay) :=
  propLogicHSOW4744KAQM _ _ fact6ATTWK62D54P (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.MixedRay)))
theorem factIHGEZRSS5JJO : ¬(T25Space TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factBJZGJB5ER2NU (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact7ZVKW5AO6RAI : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MixedRay) :=
  propLogicHSOW4744KAQM _ _ factIHGEZRSS5JJO (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.MixedRay)))
theorem factTYYWAP7GBT63 : TopologyByExample.HasClosedPoint TopologyByExample.MixedRay := inferInstance
theorem factFLVESVFFOOKB : ¬(∀ s : Set TopologyByExample.MixedRay, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.not_limitPointCompact
theorem fact5KNBEIHKIIJ4 : NormalSpace TopologyByExample.MixedRay :=
  propLogic2ONNXVYZFURY _ _ factEZBTACBNZDQO (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MixedRay)))
theorem factRGTWNGJJJ6HF : ¬(ParacompactSpace TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factZBUXCDE55PZA (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact3HKSHI75W2GN : ¬(PerfectlyNormalSpace TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factZBUXCDE55PZA (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem factT7XAMBFJEKFY : SecondCountableTopology TopologyByExample.MixedRay := TopologyByExample.MediumCluster4MainClosures.MixedRayClosures.secondCountableTopology
theorem factIXLFZPHQ2OAB : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MixedRay) :=
  propLogic7P4VMALEVM6E _ _ _ factT7XAMBFJEKFY factPLVCAVA3ZDJE (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.MixedRay)))
theorem factERXZCEDJ4EJC : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factFLVESVFFOOKB (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.MixedRay)))
theorem factMYMGITHLTONF : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.MixedRay) :=
  propLogicZZGHTQPGM6GV _ _ _ fact5KNBEIHKIIJ4 factERXZCEDJ4EJC (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.MixedRay)))
theorem factXRINKLE4XHO4 : T0Space TopologyByExample.MixedRay := inferInstance
theorem factS3SK3FKGVBPO : ¬(TotallyDisconnectedSpace TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factALBV62F2QDEK (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem factNJC7VUVJX42B : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factALBV62F2QDEK (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact4VHP5MAKRVNS : ¬(TotallySeparatedSpace TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factBJZGJB5ER2NU (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact2LUOJBUPWWHO : ¬(ZeroDimensionalSpace TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factSQVU3GODNS5A (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.MixedRay)))
theorem factB5I2EPV2OWNL : TopologyByExample.ScatteredSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instScatteredSpace
theorem factILF7GCG4V25D : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_pseudocompactSpace
theorem factSRCHD6KXIZJY : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Mysior) :=
  propLogicBTI3WTX5LYSO _ _ factILF7GCG4V25D (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.Mysior)))
theorem factRQWX27IKQHBV : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Mysior) :=
  propLogicPO62FX7M2V75 _ _ _ factB5I2EPV2OWNL factSRCHD6KXIZJY (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := (TopologyByExample.Mysior)))
theorem factXNVMFUK3VM3A : ¬(WeaklyLocallyCompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_weaklyLocallyCompactSpace
theorem fact6M2DXYAQ6KUZ : ¬(CompactSpace TopologyByExample.Mysior) :=
  propLogicHSOW4744KAQM _ _ factXNVMFUK3VM3A (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem factNXGVYCYDYROK : ¬(FirstCountableTopology TopologyByExample.Mysior) := TopologyByExample.Mysior.not_firstCountableTopology
theorem factS375BFBVHG5S : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Mysior) :=
  propLogicBTI3WTX5LYSO _ _ factNXGVYCYDYROK (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Mysior)))
theorem factS2BDTJGFCNRW : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Mysior) :=
  propLogicHSOW4744KAQM _ _ factS375BFBVHG5S (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Mysior)))
theorem factBHUL237RYO25 : TopologyByExample.MetacompactSpace TopologyByExample.Mysior := TopologyByExample.Mysior.metacompactSpace
theorem factKQCUJ4D4HVU6 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Mysior :=
  propLogicOVQ5B3QYRHE2 _ _ factBHUL237RYO25 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Mysior)))
theorem factC2G627NDBJ5T : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_countablyParacompactSpace
theorem factSYHUSR2PUFYG : ¬(NormalSpace TopologyByExample.Mysior) :=
  propLogicCEAWPNL42FWE _ _ _ factKQCUJ4D4HVU6 factC2G627NDBJ5T (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem factCDJ5SJWSIKIA : ¬(CompletelyNormalSpace TopologyByExample.Mysior) :=
  propLogicHSOW4744KAQM _ _ factSYHUSR2PUFYG (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Mysior)))
theorem factDYQJ4PIOW2N2 : ¬(CompletelyRegularSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_completelyRegularSpace
theorem factWAB5F5S7TJGZ : TotallySeparatedSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instTotallySeparatedSpace
theorem factDDPR7BYECXNJ : TotallyDisconnectedSpace TopologyByExample.Mysior :=
  propLogicOVQ5B3QYRHE2 _ _ factWAB5F5S7TJGZ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Mysior)))
theorem factOAHG4QHAIFMS : ¬(DiscreteTopology TopologyByExample.Mysior) :=
  propLogicHSOW4744KAQM _ _ factXNVMFUK3VM3A (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Mysior)))
theorem factICQXLHA6NVO6 : ¬(PreconnectedSpace TopologyByExample.Mysior) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factDDPR7BYECXNJ factOAHG4QHAIFMS (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem factTXY6JW5BT75Y : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Mysior :=
  propLogicOVQ5B3QYRHE2 _ _ factWAB5F5S7TJGZ (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem fact6SWVQNK6LO2S : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Mysior) :=
  propLogicBTI3WTX5LYSO _ _ factRQWX27IKQHBV (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Mysior)))
theorem factS7CN46IUBNQF : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Mysior) :=
  propLogic4UB2S7LKD7V7 _ _ _ factB5I2EPV2OWNL factOAHG4QHAIFMS (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem factXZZO443MEV6F : ¬(LocallyConnectedSpace TopologyByExample.Mysior) :=
  propLogic4UB2S7LKD7V7 _ _ _ factDDPR7BYECXNJ factOAHG4QHAIFMS (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem factD3LLEN7PLSNS : ¬(LocallyPathConnectedSpace TopologyByExample.Mysior) :=
  propLogicBTI3WTX5LYSO _ _ factXZZO443MEV6F (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Mysior)))
theorem fact2YXG2LT7NRXC : ¬(ParacompactSpace TopologyByExample.Mysior) :=
  propLogicBTI3WTX5LYSO _ _ factC2G627NDBJ5T (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem factA2GQ3SEPUK77 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Mysior) :=
  propLogicPO62FX7M2V75 _ _ _ factB5I2EPV2OWNL factSRCHD6KXIZJY (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Mysior)))
theorem factEXH5KAVRJFTI : ¬(PerfectlyNormalSpace TopologyByExample.Mysior) :=
  propLogicBTI3WTX5LYSO _ _ factC2G627NDBJ5T (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact3XBJJOFNDUDE : RegularSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instRegularSpace
theorem factIIVFP5A2TUPE : T1Space TopologyByExample.Mysior := TopologyByExample.Mysior.instT1Space
theorem factSR63NBUCWAKP : T0Space TopologyByExample.Mysior :=
  propLogicOVQ5B3QYRHE2 _ _ factIIVFP5A2TUPE (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Mysior)))
theorem factLBSNYHVDR73W : T2Space TopologyByExample.Mysior :=
  propLogicOVQ5B3QYRHE2 _ _ factWAB5F5S7TJGZ (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Mysior)))
theorem factKSXS5OAJ6P4O : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Mysior :=
  propLogic2ONNXVYZFURY _ _ factDDPR7BYECXNJ (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.Mysior)))
theorem factAAUFZ3CWDBPR : T25Space TopologyByExample.Mysior :=
  propLogic2ONNXVYZFURY _ _ factWAB5F5S7TJGZ (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.Mysior)))
theorem factH7HBNQ5Z7RRM : ¬(ZeroDimensionalSpace TopologyByExample.Mysior) :=
  propLogicBTI3WTX5LYSO _ _ factDYQJ4PIOW2N2 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Mysior)))
theorem factI4SP5SYBVH3L : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.NaturalsContinuumPower := TopologyByExample.natPower_admitsTopologicalGroupStructure
theorem fact2JBOETT5ABG3 : ZeroDimensionalSpace TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.zeroDimensionalSpace
theorem factMZJR5OARETRD : ¬(FirstCountableTopology TopologyByExample.NaturalsContinuumPower) := TopologyByExample.NaturalsContinuumPower.not_firstCountableTopology
theorem factDRFLKGIP72PU : ¬(SecondCountableTopology TopologyByExample.NaturalsContinuumPower) :=
  propLogicBTI3WTX5LYSO _ _ factMZJR5OARETRD (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factHFWTBAB7UJ3H : ¬(IndiscreteTopology TopologyByExample.NaturalsContinuumPower) :=
  propLogicHSOW4744KAQM _ _ factDRFLKGIP72PU (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factL5X2DIJOMKDZ : ¬(PreconnectedSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact2JBOETT5ABG3 factHFWTBAB7UJ3H (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact752MONFXF5BU : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogicBTI3WTX5LYSO _ _ factL5X2DIJOMKDZ (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact3WNQU4VLRQHQ : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogicHSOW4744KAQM _ _ fact752MONFXF5BU (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factVT7VKSKJTUXZ : ∃ s : Set TopologyByExample.NaturalsContinuumPower, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.NaturalsContinuumPower.closedDiscreteContinuum
theorem factOQMRCUKGBUFQ : ¬(WeaklyLocallyCompactSpace TopologyByExample.NaturalsContinuumPower) := TopologyByExample.NaturalsContinuumPower.not_weaklyLocallyCompactSpace
theorem fact7ZYJKFAJT33X : ¬(CompactSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogicHSOW4744KAQM _ _ factOQMRCUKGBUFQ (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factPR3BHFKJTDPL : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogicBTI3WTX5LYSO _ _ factMZJR5OARETRD (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factAML6UWYUQDWI : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogicHSOW4744KAQM _ _ factPR3BHFKJTDPL (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact4BVSNC4ANKMU : TopologicalSpace.SeparableSpace TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.separableSpace
theorem factG5KJINLGEMJQ : ¬(NormalSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogicMCO6OSH4VP54 _ _ _ fact4BVSNC4ANKMU factVT7VKSKJTUXZ (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.NaturalsContinuumPower)) (h2 := h2))
theorem factALV64ZTBJQTK : ¬(CompletelyNormalSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogicHSOW4744KAQM _ _ factG5KJINLGEMJQ (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factEVIDNIC24RNM : CompletelyRegularSpace TopologyByExample.NaturalsContinuumPower :=
  propLogicOVQ5B3QYRHE2 _ _ fact2JBOETT5ABG3 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact3KAVKMCM6MRX : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.NaturalsContinuumPower) := TopologyByExample.NaturalsPowerMetacompact.not_countablyMetacompactContinuum
theorem factCQOA6V22JQMY : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogicBTI3WTX5LYSO _ _ fact3KAVKMCM6MRX (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factQBS27BKXRGT2 : ¬(DiscreteTopology TopologyByExample.NaturalsContinuumPower) :=
  propLogicHSOW4744KAQM _ _ factOQMRCUKGBUFQ (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factMA6VQVV2UUVM : T2Space TopologyByExample.NaturalsContinuumPower := TopologyByExample.NaturalsContinuumPower.t2Space
theorem factDNWNSPXF4OSD : T1Space TopologyByExample.NaturalsContinuumPower :=
  propLogicOVQ5B3QYRHE2 _ _ factMA6VQVV2UUVM (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact3WJMIDIHW4HB : T0Space TopologyByExample.NaturalsContinuumPower :=
  propLogicOVQ5B3QYRHE2 _ _ factDNWNSPXF4OSD (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact43XP2FBNPZA5 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.NaturalsContinuumPower :=
  propLogicB6XQEAJICZUX _ _ _ factEVIDNIC24RNM fact3WJMIDIHW4HB (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact6KS6KW7ZKX5S : TopologyByExample.HasClosedPoint TopologyByExample.NaturalsContinuumPower :=
  propLogic2ONNXVYZFURY _ _ factVT7VKSKJTUXZ (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-has-closed-point» (X := (TopologyByExample.NaturalsContinuumPower)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factOU2XSHHLJNNT : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.NaturalsContinuumPower) := by
  intro h
  exact TopologyByExample.NaturalsContinuumPower.no_isolated_point h.exists_isOpen_singleton
theorem fact2KBMLAJUPYPL : ¬(LocallyConnectedSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogicYUWVSCAYAYTS _ _ _ _ fact2JBOETT5ABG3 fact4BVSNC4ANKMU factDRFLKGIP72PU (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factSRPBDU5R7YKF : ¬(LocallyPathConnectedSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogicBTI3WTX5LYSO _ _ fact2KBMLAJUPYPL (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factMHL7YKWVALBC : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogicHSOW4744KAQM _ _ factSRPBDU5R7YKF (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact7CXM5DPXBETH : ¬(ParacompactSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogicBTI3WTX5LYSO _ _ factCQOA6V22JQMY (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factXZVETBFNZC7L : ¬(PerfectlyNormalSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogicBTI3WTX5LYSO _ _ factCQOA6V22JQMY (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factBICKHY2RPQPU : RegularSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic2ONNXVYZFURY _ _ factEVIDNIC24RNM (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factGRKM4QWSP7RD : ¬(TopologyByExample.ScatteredSpace TopologyByExample.NaturalsContinuumPower) :=
  propLogic6WHBTTNKKPNE _ _ _ factOU2XSHHLJNNT factI4SP5SYBVH3L (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (TopologyByExample.NaturalsContinuumPower)) (h2 := h2))
theorem factK4BKMAFHY34Z : TotallySeparatedSpace TopologyByExample.NaturalsContinuumPower :=
  propLogicILAKSUV5ZV37 _ _ _ fact2JBOETT5ABG3 fact3WJMIDIHW4HB (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factCWHFD7T72C3K : TotallyDisconnectedSpace TopologyByExample.NaturalsContinuumPower :=
  propLogicOVQ5B3QYRHE2 _ _ factK4BKMAFHY34Z (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factGVQRJHVNDGQG : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.NaturalsContinuumPower :=
  propLogic2ONNXVYZFURY _ _ factCWHFD7T72C3K (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factS3FE3IRS3DPU : T25Space TopologyByExample.NaturalsContinuumPower :=
  propLogicIRMZMUXRMMDI _ _ _ fact3WJMIDIHW4HB factBICKHY2RPQPU (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factSKQ7VIQMWF3E : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h4129 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h4129
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h4129
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
theorem fact3MNPQNFI7NOB : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
theorem factGFNW72QL6ICK : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h4131 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h4131
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4131
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem factEOFFNJWO4Z26 : ¬(T1Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicLZFW2EXM5DJO _ _ _ _ factSKQ7VIQMWF3E fact3MNPQNFI7NOB factGFNW72QL6ICK (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factMJX55JWXDJBQ : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem factJI4FHSPOPNPL : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2ONNXVYZFURY _ _ factMJX55JWXDJBQ (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factWT2OZMKJBZKM : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h4139 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h4139
  have h4140 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4139
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h4140
  have h4141 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h4141
  have h4142 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h4142
  have h4143 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4139
    let h_nonempty := h4140
    let h_no_bot := h4141
    let h_countable := h4142
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4139
    let h_nonempty := h4140
    let h_no_bot := h4141
    let h_countable := h4142
    let h_countable_coinitial := h4143
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem factMISWSTGFK7EC : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicHSOW4744KAQM _ _ factWT2OZMKJBZKM (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact5CJYQCS3EQLN : ¬(TopologyByExample.HasDispersionPoint (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic7P4VMALEVM6E _ _ _ factJI4FHSPOPNPL factMISWSTGFK7EC (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact6LAXIQWWGOJY : ¬(Finite (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicBTI3WTX5LYSO _ _ factMISWSTGFK7EC (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factM635JA6RIZEU : ¬(TopologyByExample.BiconnectedSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicF6NSBJ5JMA4U _ _ _ _ factEOFFNJWO4Z26 fact5CJYQCS3EQLN fact6LAXIQWWGOJY (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-finite» (X := (Topology.WithUpper ℕᵒᵈ)) (h1 := h1) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionFTV3N3XBCUG3 : Nonempty (Topology.WithUpper ℕᵒᵈ) := by
  have h4150 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h4150
  have h4151 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4150
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h4151
  have h4149 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4150
    let h_nonempty := h4151
    exact (inferInstance))
  exact h4149
theorem factYUDOLAHVKNPA : ¬(TopologyByExample.BiconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4152 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4153 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicGLM7WZDV2DA5 _ _ _ factM635JA6RIZEU («conditional_rule.product-biconnected-factors» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factRFL2NN5EQTUV : Countable (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) := by let : Countable (Topology.WithUpper ℕᵒᵈ) := Function.Injective.countable Topology.WithUpper.ofUpper.injective; infer_instance
theorem factD5DQUCIMBUUZ : Cardinal.mk (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factRFL2NN5EQTUV (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem fact5ZIZK7PVQXB7 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4158 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4159 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic5AHXCUDKUIYD _ _ _ factMISWSTGFK7EC («conditional_rule.product-compact» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factB5W3UAYOGLFK : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogicOVQ5B3QYRHE2 _ _ factMJX55JWXDJBQ (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factNSYQJL6V3FLZ : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h4164 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicZF4HGXHHD7OD _ _ _ factPG3ZXG4WNWDW factB5W3UAYOGLFK («conditional_rule.product-indiscrete-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factEUA3Y4AV7RI2 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogicOVQ5B3QYRHE2 _ _ factJI4FHSPOPNPL (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact4KIHYOWLI5N2 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogicOVQ5B3QYRHE2 _ _ factEUA3Y4AV7RI2 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factVG5IPTL2B7ML : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogicB6XQEAJICZUX _ _ _ fact4KIHYOWLI5N2 factJAQ4XYEH7XSL (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factCJRAS5NL4KMI : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h4174 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h4174
  have h4175 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4174
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h4175
  have h4176 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h4176
  have h4177 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h4177
  have h4178 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4174
    let h_nonempty := h4175
    let h_no_bot := h4176
    let h_countable := h4177
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4174
    let h_nonempty := h4175
    let h_no_bot := h4176
    let h_countable := h4177
    let h_countable_coinitial := h4178
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem factYBR6STZTADZO : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4179 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicAHLBXSEGHYIE _ _ factCJRAS5NL4KMI («conditional_rule.product-countably-metacompact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factK6NUSRYCPAFY : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogicZAO4KPUPURWI _ _ _ fact3MNPQNFI7NOB factGFNW72QL6ICK (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
theorem factMUJN2T3JJINK : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicPO62FX7M2V75 _ _ _ factK6NUSRYCPAFY factGFNW72QL6ICK (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact3T3EV23WPVP7 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4186 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicAHLBXSEGHYIE _ _ factMUJN2T3JJINK («conditional_rule.product-discrete-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factKXJ27E6V3I6Y : ¬(TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  propLogicCEAWPNL42FWE _ _ _ factD5DQUCIMBUUZ fact3T3EV23WPVP7 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) (h2 := h2))
theorem factAT5HCOETGHJG : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2ONNXVYZFURY _ _ factMJX55JWXDJBQ (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factJDUR5BUFAVUV : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogicOVQ5B3QYRHE2 _ _ factAT5HCOETGHJG (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factQF4FETML6RI4 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogicB6XQEAJICZUX _ _ _ factJDUR5BUFAVUV factWWYOF46D2PC2 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factAXQY7ZY5JQIB : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogicB6XQEAJICZUX _ _ _ factAT5HCOETGHJG factBJR7HKO5YGIG (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factZD6EBZPEAA22 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2ONNXVYZFURY _ _ factB5W3UAYOGLFK (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factBEDZAUWUOUQT : NormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h4201 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicX7EGJFB2ERZ6 _ _ _ factPG3ZXG4WNWDW factZD6EBZPEAA22 («conditional_rule.product-indiscrete-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factLESNOOZKNMJA : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicBTI3WTX5LYSO _ _ factCJRAS5NL4KMI (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factL6WDEHC3TPEM : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicBTI3WTX5LYSO _ _ factLESNOOZKNMJA (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factV6KBDGZR4GAR : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4208 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicAHLBXSEGHYIE _ _ factL6WDEHC3TPEM («conditional_rule.product-paracompact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factUW2CG25O3TBS : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogicB6XQEAJICZUX _ _ _ factEUA3Y4AV7RI2 factU7F6GJE6BOPP (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factMEXRXC632U6B : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2ONNXVYZFURY _ _ factMJX55JWXDJBQ (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factNPFRKIT7BXAY : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact6EVM7ONQOA26 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factNPFRKIT7BXAY factGFNW72QL6ICK (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factDBYCGP4IJIAT : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic35ABAMOZBBM3 _ _ _ factMEXRXC632U6B fact6EVM7ONQOA26 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factG5QNUGJZCAQP : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4220 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4221 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic5AHXCUDKUIYD _ _ _ factDBYCGP4IJIAT («conditional_rule.product-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factPVMV7AEYFXJA : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4224 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4225 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ factKDTYPFJZPPPR («conditional_rule.product-scattered» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factZCTTJUYZNFKS : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2ONNXVYZFURY _ _ factMEXRXC632U6B (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact7V3KJOQVLT54 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogicB6XQEAJICZUX _ _ _ factZCTTJUYZNFKS fact4RDGSMGKHSNZ (fun _ _ ↦ «conditional_rule.product-strongly-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factDOET5J67UKGF : ¬(T0Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4232 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4233 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ factKCJH4DMAGQGF («conditional_rule.product-t0» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factH7MPWPWGEXNF : ¬(T1Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4236 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4237 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ factSAH5LEWGYR3K («conditional_rule.product-t1» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factMHE2EH4BAKNC : ¬(T2Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4240 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4241 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ factOVDU2AATGVRE («conditional_rule.product-t2» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factOGWDWG332SON : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4244 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4245 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ factTITVBCTAMPG2 («conditional_rule.product-totally-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factADJCORC5QX5J : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogicB6XQEAJICZUX _ _ _ factJI4FHSPOPNPL fact5R33JYIVSB3F (fun _ _ ↦ «conditional_rule.product-ultraconnected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factE47CKVTJZV44 : ¬(T25Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4250 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4251 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ factJ5YYMDNKBJA5 («conditional_rule.product-urysohn» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factCM6AXPSMC2PB : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailCircle) := TopologyByExample.OmegaOneTailCircle.not_biconnectedSpace
theorem fact3QLKZL5OEZ75 : ¬(CompactSpace TopologyByExample.OmegaOneTailCircle) := TopologyByExample.OmegaOneTailCircle.not_compactSpace
theorem factRKXYW7CP2W22 : SeqCompactSpace TopologyByExample.OmegaOneTailCircle := TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
theorem factMGIAJSH64CNJ : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailCircle) :=
  propLogic4UB2S7LKD7V7 _ _ _ factRKXYW7CP2W22 fact3QLKZL5OEZ75 (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem fact74VBJTJTK6KW : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailCircle) :=
  propLogicHSOW4744KAQM _ _ factMGIAJSH64CNJ (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factZRSU4TGV4DYE : CompletelyNormalSpace TopologyByExample.OmegaOneTailCircle := TopologyByExample.OmegaOneTailCircle.completelyNormalSpace
theorem fact2MYCFXIWP4IC : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailCircle) := TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
theorem factI2WPYB3UNH3S : ¬(RegularSpace TopologyByExample.OmegaOneTailCircle) :=
  propLogicHSOW4744KAQM _ _ fact2MYCFXIWP4IC (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factLVMB4SIKRC7O : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailCircle) :=
  propLogicHSOW4744KAQM _ _ factI2WPYB3UNH3S (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factMIYXZSECXMAB : CountablyCompactSpace TopologyByExample.OmegaOneTailCircle := TopologyByExample.OmegaOneTailCircle.countablyCompactSpace
theorem factVWDTKHXRIQIT : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailCircle :=
  propLogic2ONNXVYZFURY _ _ factMIYXZSECXMAB (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factOWEJRCJ2GTRQ : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factVWDTKHXRIQIT (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factR4HKQNS4ZPRM : ¬(ExtremallyDisconnected TopologyByExample.OmegaOneTailCircle) := TopologyByExample.RightOrderOmegaOneTailClosures.TailCircle.not_extremallyDisconnected
theorem factTZEFYPP3MIRO : ¬(DiscreteTopology TopologyByExample.OmegaOneTailCircle) :=
  propLogicHSOW4744KAQM _ _ factR4HKQNS4ZPRM (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem fact23DMI24JBFZB : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailCircle := TopologyByExample.OmegaOneTailCircle.ultraconnectedSpace
theorem fact4Q7W7JEPYL2Y : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailCircle :=
  propLogicOVQ5B3QYRHE2 _ _ fact23DMI24JBFZB (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem fact4C7RHILD6NQX : ¬(Subsingleton TopologyByExample.OmegaOneTailCircle) :=
  propLogicBTI3WTX5LYSO _ _ factCM6AXPSMC2PB (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factI6Y6XIPBPNFL : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailCircle) :=
  propLogicNXLAYIACK4BU _ _ _ fact4Q7W7JEPYL2Y fact4C7RHILD6NQX (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factDJI47VCLICYT : ¬(TopologyByExample.HasClosedPoint TopologyByExample.OmegaOneTailCircle) :=
  propLogic7P4VMALEVM6E _ _ _ fact23DMI24JBFZB fact3QLKZL5OEZ75 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factIS3ATKVWFVSZ : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailCircle) := TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
theorem factQKT6DQLXCUSU : ¬(IndiscreteTopology TopologyByExample.OmegaOneTailCircle) :=
  propLogicBTI3WTX5LYSO _ _ fact3QLKZL5OEZ75 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factSWALMSTYO4WK : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailCircle := TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
theorem factIZXEHYDU54U3 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailCircle) := TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
theorem factUGMTNTVZN5QA : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTailCircle) :=
  propLogicNDFIW4KYMVYV _ _ _ factSWALMSTYO4WK factIZXEHYDU54U3 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-kc-implies-locally-relatively-compact» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factRJT2B3PFA6VQ : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOneTailCircle := TopologyByExample.OmegaOneTailCircle.locallyArcConnectedSpace
theorem factY7DV263OPBQT : LocallyPathConnectedSpace TopologyByExample.OmegaOneTailCircle :=
  propLogic2ONNXVYZFURY _ _ factRJT2B3PFA6VQ (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factIRL2F5AJQRV6 : LocallyConnectedSpace TopologyByExample.OmegaOneTailCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factY7DV263OPBQT (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem fact6JNO5Z4PMJXP : NormalSpace TopologyByExample.OmegaOneTailCircle :=
  propLogic2ONNXVYZFURY _ _ factZRSU4TGV4DYE (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem fact5FH7FXUWYT2V : ¬(ParacompactSpace TopologyByExample.OmegaOneTailCircle) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factMIYXZSECXMAB fact3QLKZL5OEZ75 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factAQAUTAAGRO72 : ¬(R0Space TopologyByExample.OmegaOneTailCircle) :=
  propLogic7P4VMALEVM6E _ _ _ fact23DMI24JBFZB factQKT6DQLXCUSU (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factI6H2CXDQUCLJ : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailCircle) :=
  propLogicHSOW4744KAQM _ _ factAQAUTAAGRO72 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factJRBIWFWREBZV : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailCircle) :=
  propLogicHXGCY2TARWSJ _ _ _ factRJT2B3PFA6VQ factTZEFYPP3MIRO (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factWG3YHJJFRDRR : T0Space TopologyByExample.OmegaOneTailCircle := TopologyByExample.OmegaOneTailCircle.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition4EUZSSTKEJKC : Nonempty TopologyByExample.OmegaOneTailCircle := by
  have h4294 : Nonempty TopologyByExample.OmegaOneTailCircle := TopologyByExample.OmegaOneTailCircle.nonempty
  exact h4294
theorem factKLS6YACGR4A4 : ¬(T1Space TopologyByExample.OmegaOneTailCircle) :=
  have _h4295 : Nonempty TopologyByExample.OmegaOneTailCircle := condition4EUZSSTKEJKC
  propLogicBTI3WTX5LYSO _ _ factDJI47VCLICYT (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem fact2UO6C7QVYQLU : ¬(T2Space TopologyByExample.OmegaOneTailCircle) :=
  propLogicBTI3WTX5LYSO _ _ factUGMTNTVZN5QA (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factQ53LGBJBSDB6 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailCircle) :=
  propLogicBTI3WTX5LYSO _ _ factIS3ATKVWFVSZ (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factAX5MMSGSQ35U : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailCircle) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factY7DV263OPBQT factTZEFYPP3MIRO (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factMA3NCQGLKAOU : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailCircle) :=
  propLogicBTI3WTX5LYSO _ _ factQ53LGBJBSDB6 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem fact2T6G3IIRCMTR : ¬(T25Space TopologyByExample.OmegaOneTailCircle) :=
  propLogicBTI3WTX5LYSO _ _ fact2UO6C7QVYQLU (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factDDWFEM45G3OY : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailCircle) :=
  propLogicBTI3WTX5LYSO _ _ factLVMB4SIKRC7O (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OmegaOneTailCircle)))
theorem factBZ6J3557VXNH : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_biconnectedSpace
theorem factYPSDYPYASL6M : ¬(CompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_compactSpace
theorem fact2YD2KBU6DZBL : LocallyConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.locallyConnectedSpace
theorem factZOQODNOJ3NQF : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_locallyPathConnectedSpace
theorem factJQN53U34C2TL : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogicPO62FX7M2V75 _ _ _ fact2YD2KBU6DZBL factZOQODNOJ3NQF (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factEXNTQZ3MK3YX : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_completelyNormalSpace
theorem factL3NIMMMSDF2P : ¬(TopologyByExample.SemiregularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.RightOrderOmegaOneTail.not_semiregularSpace
theorem fact3SOOSEG4IJGX : ¬(RegularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogicHSOW4744KAQM _ _ factL3NIMMMSDF2P (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factEFFB5A2L37RV : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogicHSOW4744KAQM _ _ fact3SOOSEG4IJGX (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factNFVKAEUBWESZ : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.ultraconnectedSpace
theorem factHGSVF2D7GDNC : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factNFVKAEUBWESZ (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact5576VKL2ULGS : PreconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factHGSVF2D7GDNC (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factOATJGS5QIOZJ : CountablyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.countablyCompactSpace
theorem factATALJTVLMPGP : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic2ONNXVYZFURY _ _ factOATJGS5QIOZJ (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factOXEQUQOTGTEZ : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factATALJTVLMPGP (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factJV4MFQTROQ2Q : SeqCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
theorem factOOCDT4UABWZO : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic4UB2S7LKD7V7 _ _ _ factJV4MFQTROQ2Q factYPSDYPYASL6M (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factM2XUXI3SMLXQ : ¬(DiscreteTopology TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogicHSOW4744KAQM _ _ factOOCDT4UABWZO (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factQEAKQIRKWNJP : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factNFVKAEUBWESZ (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact6MCUJPZAGNMU : ¬(Subsingleton TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ factBZ6J3557VXNH (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factRYV7CGBNJNCJ : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogicNXLAYIACK4BU _ _ _ factQEAKQIRKWNJP fact6MCUJPZAGNMU (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact42DVZLKGKU2T : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
theorem fact37XGTT5JVXRI : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ factBZ6J3557VXNH (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact73SGGMQXTRRQ : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
theorem factICJXEKFTP4FC : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.RightOrderOmegaOneTail.not_locallyRelativelyCompactSpace
theorem factX52HPBQNJV7W : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogicNDFIW4KYMVYV _ _ _ fact73SGGMQXTRRQ factICJXEKFTP4FC (fun _ _ ↦ «conditional_rule.weakly-locally-compact-kc-implies-locally-relatively-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factZTQ3TTEN2CMN : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogicHSOW4744KAQM _ _ factZOQODNOJ3NQF (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factXI3R25BFSJMQ : NormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factNFVKAEUBWESZ (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factIR3RIZ5BOM2E : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factOATJGS5QIOZJ factYPSDYPYASL6M (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factWURQCZOPVKDV : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ factEXNTQZ3MK3YX (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factPDZIVXGSC3RO : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.scatteredSpace
theorem factC7K4GSX6TWV3 : T0Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.t0Space
theorem factAGNZF5D7KIJO : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ fact42DVZLKGKU2T (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factGZX2TANEEU7Q : ¬(T1Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogicZZGHTQPGM6GV _ _ _ factPDZIVXGSC3RO factAGNZF5D7KIJO (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact25LJEDGMBYCQ : ¬(T2Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ factX52HPBQNJV7W (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factRDE66PHRDUYY : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogicCEAWPNL42FWE _ _ _ factHGSVF2D7GDNC fact6MCUJPZAGNMU (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factSSVMYVGFXCKB : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ factAGNZF5D7KIJO (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factJXLRPZQ4WDBO : ¬(T25Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ fact25LJEDGMBYCQ (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factD2S6T5YMN7HN : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic35ABAMOZBBM3 _ _ _ fact2YD2KBU6DZBL factZOQODNOJ3NQF (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem factFWH6225TWSS6 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_biconnectedSpace
theorem factSC5ET3RWUPO6 : ¬(CompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_compactSpace
theorem factGFVMURC3CWKS : LocallyConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.locallyConnectedSpace
theorem factR7SZS6RIJCML : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_locallyPathConnectedSpace
theorem factJFQPSGIREL5E : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogicPO62FX7M2V75 _ _ _ factGFVMURC3CWKS factR7SZS6RIJCML (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact5UBBQTMTOJVS : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_completelyNormalSpace
theorem factHKXNETU5FD72 : ¬(RegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_regularSpace
theorem factTQRABPRZTIDK : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogicHSOW4744KAQM _ _ factHKXNETU5FD72 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact4RPLYBRTWRWL : CountablyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.countablyCompactSpace
theorem factWY5JZ5F4R777 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic2ONNXVYZFURY _ _ fact4RPLYBRTWRWL (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factYFLAWM3MYDD2 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ factWY5JZ5F4R777 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factQNR54R63G5EN : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.ultraconnectedSpace
theorem fact7PWZKAW676FO : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ factQNR54R63G5EN (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factBAJNCUH5GWS3 : ¬(Subsingleton TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factFWH6225TWSS6 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factZYQPPFZQOA6G : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogicNXLAYIACK4BU _ _ _ fact7PWZKAW676FO factBAJNCUH5GWS3 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact5WDZ5IDLLDU3 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.RightOrderOmegaOneTail.not_hasCountableDispersionSet
theorem factV5TGBGRZ7ZPD : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogicHSOW4744KAQM _ _ factHKXNETU5FD72 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factYTF6W6EZDPIU : NormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ factQNR54R63G5EN (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factURKLEVOVGH2R : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact4RPLYBRTWRWL factSC5ET3RWUPO6 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factRNCAW6PSQ3XS : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ fact5UBBQTMTOJVS (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factVYKZQOTLSO6T : ¬(T0Space TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_t0Space
theorem factGGE6K7EVKIUM : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogicHSOW4744KAQM _ _ factVYKZQOTLSO6T (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factFVPJRQUFTDCD : ¬(T1Space TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factVYKZQOTLSO6T (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factXIDMM5CSIQJP : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
theorem factFGYFYVMYDUPF : ¬(T2Space TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic4UB2S7LKD7V7 _ _ _ factXIDMM5CSIQJP factHKXNETU5FD72 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factLN7STMZ64O4X : ¬(T25Space TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factFGYFYVMYDUPF (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact56HGCSGZMQD3 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.arcConnectedSpace
theorem factHJRZJDNLFKWK : ¬(BaireSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicZDNIU7MDAB6R _ _ _ _ _ _ _ _ _ _ fact5IGX5QMFJ4KE («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factXBIXE2IY5SMZ : CompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact7QC6GCAPTNXG : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicBTI3WTX5LYSO _ _ factHJRZJDNLFKWK (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact3WKVNGYSUXQS : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicFMFBO3QBI4TO _ _ factFIQQT7AIPGPP («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factOK7SNMDGKUGD : ¬(CompletelyRegularSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicAHLBXSEGHYIE _ _ fact33J76Q2F5XXY («conditional_rule.one-point-compactification-completely-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact22N5US7XSY7B : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.stronglyConnectedSpace
theorem factGLATJ5DW4QXI : PreconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogicOVQ5B3QYRHE2 _ _ fact22N5US7XSY7B (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factKG7GDJULTOHH : CountablyCompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic2ONNXVYZFURY _ _ factXBIXE2IY5SMZ (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factFWRIJV2BKKU3 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic2ONNXVYZFURY _ _ factKG7GDJULTOHH (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factUEK6KTVF5PUJ : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factFWRIJV2BKKU3 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factS5SZL2642JLP : ¬(DiscreteTopology TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicAHLBXSEGHYIE _ _ factHPLOQLK2Y2C5 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factBWTFZ5HMYTGT : ¬(T25Space TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicIBBLHP4BUOTA _ _ _ factARLC4XJ7HXTX («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factVOIHGVJXMLNQ : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicHSOW4744KAQM _ _ factBWTFZ5HMYTGT (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factOALKZK6VLSLX : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogicDA662PRTXB2T _ _ fact54HLO5JKBCGP («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factBDFT5LDVM67Z : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicAHLBXSEGHYIE _ _ factRW5U3CLLCTAZ («conditional_rule.one-point-compactification-has-countable-dispersion-set» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factVY6WARCV3FT6 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicBTI3WTX5LYSO _ _ factBDFT5LDVM67Z (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factHC6DP46DN2CU : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) := TopologyByExample.OpcHewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem factPKCC67MQD6F3 : LocallyPathConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.locallyPathConnectedSpace
theorem factPNSAAS4SJ4IN : LocallyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factPKCC67MQD6F3 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factSJGCWXLWUZFY : ¬(T2Space TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicIBBLHP4BUOTA _ _ _ factARLC4XJ7HXTX («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factY5LSY7UEYVA7 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicHSOW4744KAQM _ _ factSJGCWXLWUZFY (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factB5RVVMU2M6N6 : ¬(NormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogic7JJN2B25DNN5 _ _ _ _ factEVRVZNITS36X factARLC4XJ7HXTX («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factV6VGDB36RYQ3 : ParacompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic2ONNXVYZFURY _ _ factXBIXE2IY5SMZ (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factTVUOILABOY2W : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic2ONNXVYZFURY _ _ fact56HGCSGZMQD3 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact6CCSIZFBAJZU : ¬(PerfectlyNormalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicAHLBXSEGHYIE _ _ factZZ5RD6GGVVX3 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factCT25F2QJXYV4 : ¬(RegularSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicAHLBXSEGHYIE _ _ factGBGINWQGE26S («conditional_rule.one-point-compactification-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factCZIWE7BRKX4G : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicNKU4AAMQSKQG _ _ factUL2M7RPVBJXE («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factIJEMKKFUH2BC : T0Space TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic4PMWLDHUWOJX _ _ fact5SFP4NOKHBJ7 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact4QVY5F2SXLKR : T1Space TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogic4PMWLDHUWOJX _ _ factEVRVZNITS36X («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factXR2LGXJ5JHBL : ¬(TotallyDisconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicAHLBXSEGHYIE _ _ factDLPN63NDFYKJ («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factCV6UVEQQR4TC : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicNKU4AAMQSKQG _ _ factALMYC5SY7CKD («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factS2MELB6XEP2J : ¬(TotallySeparatedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicAHLBXSEGHYIE _ _ factFVM7TB2EEGGE («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factEZEYO4DDBFHR : ¬(ZeroDimensionalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicAHLBXSEGHYIE _ _ factE32GC6Z66HCP («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factUB7B7FCGANBO : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h4450 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicQA3ETDHLA3MO _ _ factK3U7RL4QXXSB («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (TopologyByExample.Appert)))
theorem factZ5G6QXWQEVRO : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.Appert)))
theorem factRAWPMYS74HUX : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic4PMWLDHUWOJX _ _ factUMR7T3QUC5QZ («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact25YABHHF7GND : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h4457 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.Appert)))
theorem factBCEBL5HDSV5E : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.Appert)))
theorem factOIZPPZ3MIVN6 : Countable (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic4PMWLDHUWOJX _ _ factZXTWZKQ442DB («conditional_rule.open-extension-countable» (X := (TopologyByExample.Appert)))
theorem factE5OUUEKJ54FP : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.Appert)))
theorem factX4BVDF6ZUB5F : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogicOVQ5B3QYRHE2 _ _ factE5OUUEKJ54FP (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.Appert))))
theorem fact3BMPV5KBN4BY : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h4468 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.Appert)))
theorem factEEE5DUADUVPT : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.Appert)))
theorem fact2ZVGIWGPVGLB : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogicI3DQJTH56BIC _ _ _ factYVNGJEZXTMI6 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.Appert)))
theorem factDNX26CFKD5CE : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogicNKU4AAMQSKQG _ _ factXXGNNQIW5EI3 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.Appert)))
theorem factZ62ABXSHEHAT : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  propLogicNKU4AAMQSKQG _ _ fact6J3XAA42QCAQ («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.Appert)))
theorem factJTDRJITZYT7M : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.Appert)))
theorem factQBMUY7XTSBON : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.Appert)))
theorem factE6YCCATDQRBD : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.Appert)))
theorem factMLCMXRY7XASP : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h4485 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.Appert)))
theorem factYK4UYQKYKJWZ : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h4488 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.Appert)))
theorem factWNJ75FFIELJS : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic4PMWLDHUWOJX _ _ factY73BQNC3R56T («conditional_rule.open-extension-scattered» (X := (TopologyByExample.Appert)))
theorem factVN4LXY3D5B5U : T0Space (TopologyByExample.OpenExtension (TopologyByExample.Appert)) :=
  propLogic4PMWLDHUWOJX _ _ factQ4JIYQXSO2LS («conditional_rule.open-extension-t0» (X := (TopologyByExample.Appert)))
theorem fact6CBQH3O2US35 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h4495 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Appert)))
theorem factKBEASLIJV62R : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h4498 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Appert)))
theorem factMF7AW3KGWSXC : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h4501 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem factHJ2MTGDEGUK6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h4504 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.Appert)))
theorem factAW2WQF6ZKR2Q : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h4507 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.Appert)))
theorem factGGVDSARTOYNT : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h4510 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.Appert)))
theorem factBDB5MYQTBQ2Q : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.Appert))) :=
  have _h4513 : Nonempty TopologyByExample.Appert := condition25XC75I46JMY
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem factD7WDXMGEXLK7 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h4516 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicQA3ETDHLA3MO _ _ factQ7Z44NMPYFCR («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factWEFHFMOPVOC3 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h4519 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact7UPH6J6XTIB4 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4PMWLDHUWOJX _ _ factGZFKLNOE3DFF («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factKMIF2EJVMA5L : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h4524 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factPGLXHQ247MVJ : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factIEEBSLL7YJLC : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factGXNEJGZ2C4M4 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicOVQ5B3QYRHE2 _ _ factIEEBSLL7YJLC (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))))
theorem factNWS7HAFIPI5H : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h4533 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factOUPYGQR4FYXV : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h4536 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factVZIW65BMD4FB : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factNUKMIIZTIRK7 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogicG455BV54XJ3S _ _ factEFIHA2N2RJ5Y («conditional_rule.open-extension-dispersion-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factFA34ENZBZRFC : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogicI3DQJTH56BIC _ _ _ factTW2773A34WSF («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact4H4DD2EJWRDO : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4PMWLDHUWOJX _ _ factQPWFS6TDLV5P («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factEDUHSTIJVF6R : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogicNKU4AAMQSKQG _ _ fact6Q55BFPMECK2 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factFIVDXRBYREOF : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h4549 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factP3MMCFMHBUHW : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factFW3QLRQ77F6N : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factQPJ2Q4IKRMSV : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factZWBRNJJTXSP3 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h4558 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact6FPGFPPDS77Y : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h4561 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factDFUCWJEI4FLQ : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogicNKU4AAMQSKQG _ _ factI6N23D3UZUDS («conditional_rule.open-extension-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factFRVHKQFFCZOF : T0Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4PMWLDHUWOJX _ _ factXB7Y6HKM3RPT («conditional_rule.open-extension-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factF2NFA44UH5OJ : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h4568 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact3DHS6KY4LWUP : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h4571 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factPUCNZBTJD3YK : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h4574 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact4UPQABXRZXCS : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h4577 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factCJZCYULFCCCN : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h4580 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factX2QSP7OFD5G7 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h4583 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factJCDW3TKRNOTI : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h4586 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factQOLOCY6JIXG6 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) :=
  propLogic7BYTRWUDA7SZ _ _ _ factAYBVCXRLCV5G factGY4NVJ3LVX5C («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (TopologyByExample.Butterfly)))
theorem factQCYJ37FMBH5Q : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) :=
  propLogic4PMWLDHUWOJX _ _ fact2HUP4YGAHBGV («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem factVX3DYZ7PQ3U5 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) :=
  have _h4593 : Nonempty TopologyByExample.Butterfly := conditionG3ZI6RIOFGBQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem factWA65XDKTUAT3 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.Butterfly)))
theorem fact4SQLVQMKEC3T : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem factYANDP3CTIFKZ : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) :=
  propLogicOVQ5B3QYRHE2 _ _ fact4SQLVQMKEC3T (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))))
theorem factEKJEIKCQ4IT4 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) :=
  have _h4602 : Nonempty TopologyByExample.Butterfly := conditionG3ZI6RIOFGBQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem factX5UBEW72L7JC : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem factLTKST54SM3BG : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) :=
  propLogicMO4DHKRNHVHX _ _ _ factBZL7VK3UJISO factQOLOCY6JIXG6 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.Butterfly)))
theorem factIZUSMTB5ZXCN : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) :=
  propLogic4PMWLDHUWOJX _ _ factM22S6ET4EPWQ («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem factYTZJE3K32IV4 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) :=
  propLogic4PMWLDHUWOJX _ _ factFTIGR7SNYY5O («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem factZNEWYNP7TKQM : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.Butterfly)))
theorem factC5ZEAI6JPUIQ : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.Butterfly)))
theorem factPMX6H3WSCMJW : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) :=
  have _h4617 : Nonempty TopologyByExample.Butterfly := conditionG3ZI6RIOFGBQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.Butterfly)))
theorem factDWU3TNOLUEKC : T0Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly)) :=
  propLogic4PMWLDHUWOJX _ _ factKJQBUSDGRT7B («conditional_rule.open-extension-t0» (X := (TopologyByExample.Butterfly)))
theorem fact3PP7U3LN2T24 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) :=
  have _h4622 : Nonempty TopologyByExample.Butterfly := conditionG3ZI6RIOFGBQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.Butterfly)))
theorem factFYPLJBY3R4E6 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) :=
  have _h4625 : Nonempty TopologyByExample.Butterfly := conditionG3ZI6RIOFGBQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.Butterfly)))
theorem factG2RJGBRFVNSB : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.Butterfly))) :=
  have _h4628 : Nonempty TopologyByExample.Butterfly := conditionG3ZI6RIOFGBQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.Butterfly)))
theorem factZT4ON4EY5T3Y : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogicIQ732YAP4WTM _ _ _ factKDCAJIOWDATZ factTRI3TK7NLGCO («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem factEWGVFVDANIZ7 : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogicKYWSBY647C7G _ _ factMDRABZPCAJ5X («conditional_rule.open-extension-completely-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem factQOI7KYYBEYW2 : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem factMKWGRFBAH63B : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem factP3R64AZ7KJPC : NormalSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem factZNSIP4V4XE6Q : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem factY4RXJ26SZK5X : ¬(T0Space (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) :=
  propLogic65OWCPMFE6TS _ _ factRNVQQJ62ATCC («conditional_rule.open-extension-t0» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem factK74EUVHLGSTQ : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicIQ732YAP4WTM _ _ _ factJGBWZRKHOPI6 factI7TWJLA4QK73 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionJCYLIS7KRQ3U : Nonempty (ℝ × WithTopology Bool ⊤) := by
  have h4648 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h4648
  have h4649 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  let : Nonempty (WithTopology Bool ⊤) := h4649
  have h4647 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  exact h4647
theorem factF6OV4MVVOYAR : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h4650 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-metrizable» (X := (ℝ × WithTopology Bool ⊤)))
theorem factZYO3APMSETHD : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicKYWSBY647C7G _ _ factDMMEK47XHNXD («conditional_rule.open-extension-completely-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem factIBKUL4KPL6BY : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h4655 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem factBT4J7OVYRDHB : PreconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem factTC6WVOOSOOWI : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-paracompact» (X := (ℝ × WithTopology Bool ⊤)))
theorem factGITGRD7VZZDP : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicOVQ5B3QYRHE2 _ _ factTC6WVOOSOOWI (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))))
theorem fact7M2SEZWENDZL : ¬(DiscreteTopology (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h4664 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (ℝ × WithTopology Bool ⊤)))
theorem factACLWDRZBPRRR : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h4667 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (ℝ × WithTopology Bool ⊤)))
theorem factSYV4KDZII2HR : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-has-closed-point» (X := (ℝ × WithTopology Bool ⊤)))
theorem factXJBLWKP22AQB : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic65OWCPMFE6TS _ _ factNBXRTTTCDRFO («conditional_rule.open-extension-has-countable-dispersion-set» (X := (ℝ × WithTopology Bool ⊤)))
theorem factZI5P6LLNC2ZN : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogicG455BV54XJ3S _ _ factEPLJ3LZKYFI2 («conditional_rule.open-extension-dispersion-point» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact2FLDEAQ22CZD : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicWL2SIPML2LQS _ _ _ factITOVDIJKCKNP factK74EUVHLGSTQ («conditional_rule.open-extension-locally-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem factBQ7FKWZXSA2G : LocallyConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicKYWSBY647C7G _ _ factQX7GDC2GMKLV («conditional_rule.open-extension-locally-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem factXDL2QRHPIGLT : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicKYWSBY647C7G _ _ factUFA75266HTY6 («conditional_rule.open-extension-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem factF7FRIHXAECLL : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h4682 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ × WithTopology Bool ⊤)))
theorem factMTSACYRWGUVM : NormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem factOGJHI5LUFZQ4 : ParacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-paracompact» (X := (ℝ × WithTopology Bool ⊤)))
theorem factNYAUEMBO3SV3 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem factREQVBPGS3ZMU : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h4691 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-perfectly-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem factHIXDU2TYFL3J : ¬(RegularSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h4694 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact4XJ6JRN3MWA5 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic65OWCPMFE6TS _ _ factOG5B6N4W6UW6 («conditional_rule.open-extension-scattered» (X := (ℝ × WithTopology Bool ⊤)))
theorem factYYVBYW7UFPNA : ¬(T0Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic65OWCPMFE6TS _ _ fact7XHI76OIPEEC («conditional_rule.open-extension-t0» (X := (ℝ × WithTopology Bool ⊤)))
theorem factXIQ23CZPM36Z : ¬(T1Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h4701 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (ℝ × WithTopology Bool ⊤)))
theorem factFJ375E6YJ5OC : ¬(T2Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h4704 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (ℝ × WithTopology Bool ⊤)))
theorem factUQAXQ6GMYLVD : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h4707 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem factWAFNGCRYJY43 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h4710 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem factK557QXL2DU2U : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h4713 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-separated» (X := (ℝ × WithTopology Bool ⊤)))
theorem factKTY577JUTP7T : ¬(T25Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h4716 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-urysohn» (X := (ℝ × WithTopology Bool ⊤)))
theorem factMWKYQ7U7YIOB : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h4719 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact53IPV5IICVHR : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic7BYTRWUDA7SZ _ _ _ factNBJRXMM5O2WI fact4GEHB75DHRAQ («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition2W7MWVJC2SCL : Nonempty TopologyByExample.InterlockingInterval := by
  have h4724 : Nonempty TopologyByExample.InterlockingInterval := inferInstance
  exact h4724
theorem factZKMKZOWAHQPT : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h4725 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.InterlockingInterval)))
theorem factI4AYAZ4RRGM5 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogicNKU4AAMQSKQG _ _ factCLYB6XDAPXZX («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem factNZUJ5DQGAFUJ : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h4730 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact4JL5NJHFRCXQ : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem factBIKDMHBENYQB : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogicOVQ5B3QYRHE2 _ _ fact4JL5NJHFRCXQ (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))))
theorem factO4JY4DFHY557 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h4737 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.InterlockingInterval)))
theorem factCUBIUT4PTXE5 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h4740 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.InterlockingInterval)))
theorem factG4FUKCVGERZV : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogicNKU4AAMQSKQG _ _ factXT4DQZ646CJO («conditional_rule.open-extension-has-countable-dispersion-set» (X := (TopologyByExample.InterlockingInterval)))
theorem factXYL773UJ646D : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogicMO4DHKRNHVHX _ _ _ factRRGLHGSCTZTX fact53IPV5IICVHR («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem factJ5NSPZOA6YZR : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic4PMWLDHUWOJX _ _ factVO62Y7FGG64T («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact4OXLBHW7XQPK : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic4PMWLDHUWOJX _ _ factQDCAKLDNU25I («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem factZ762VHIXG272 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h4751 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.InterlockingInterval)))
theorem factBJ5TKYQ6GDQ7 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact5GVCT422VKBU : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem factA2KAWILWVYST : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h4758 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem factJJPESZLM3WBO : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h4761 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem factIMSSN72JQGCT : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogicNKU4AAMQSKQG _ _ factUP7V43TDK6BW («conditional_rule.open-extension-scattered» (X := (TopologyByExample.InterlockingInterval)))
theorem factFLJONBKTJZQQ : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact5EHVIUJNBYQM : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogicNKU4AAMQSKQG _ _ fact7QHJ2ZPBX6AR («conditional_rule.open-extension-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem factMXKM52Q4E2Q2 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h4770 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem factVNGOQEMTL2Z4 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h4773 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem factCTJMNK7WPNPL : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h4776 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem factJWRCQCVVKV3W : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h4779 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact2L5RBCFCZBYU : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h4782 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.InterlockingInterval)))
theorem factSENUNH5OF66O : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h4785 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.InterlockingInterval)))
theorem factYCYNYPQJ3TUD : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h4788 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.InterlockingInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionWTKNG4VEYC5D : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := by
  have h4791 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h4791
theorem factZW64GZMMDINI : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  have _h4792 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := conditionWTKNG4VEYC5D
  propLogicDA662PRTXB2T _ _ factWGKSDANLMGOW («conditional_rule.open-extension-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factD7FABN2LUXD3 : CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition2N6CL2QKITK5 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := by
  have h4797 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h4797
theorem factO7RD7YKHK6JQ : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h4798 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-metrizable» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factDL7PVGJKKWEZ : CompletelyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic4PMWLDHUWOJX _ _ factO6TREBAM5TBR («conditional_rule.open-extension-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factGL6CGKFZ2FCL : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h4803 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factCHTFM4ZHNBGV : PreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factZ6LK6DNLXGPQ : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factXUB2JZ47RTF3 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicOVQ5B3QYRHE2 _ _ factZ6LK6DNLXGPQ (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))))
theorem fact3HN6EPV46R45 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h4812 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact5TV3XZ57OQZM : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h4815 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact3BOUZXRNMLFM : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factQ2BNBSIJTEIA : ¬(TopologyByExample.HasCountableDispersionSet (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicNKU4AAMQSKQG _ _ factPZSXXGO5OLBN («conditional_rule.open-extension-has-countable-dispersion-set» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factNWBEM243QACJ : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicG455BV54XJ3S _ _ factDLTPJY53AVGO («conditional_rule.open-extension-dispersion-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factVPI4C5TI3VND : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicI3DQJTH56BIC _ _ _ fact4WDZPW6UD7BQ («conditional_rule.open-extension-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factKRPP35BGL57B : LocallyConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic4PMWLDHUWOJX _ _ factUIGN5N52DQY5 («conditional_rule.open-extension-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factYY3UHI6D3UWS : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicNKU4AAMQSKQG _ _ factH3NIB7BW3ZA7 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factT6GPUUQDNMO3 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h4830 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factTHIXCBRV4EDN : NormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact5O6OCEOOXUXB : ParacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factDNLPQBDALMTO : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factTIOALXYSDJPH : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h4839 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factK34QHBHLMOQQ : ¬(RegularSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h4842 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factLA5B2XXT5CIE : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicNKU4AAMQSKQG _ _ fact3R4ABHCNG7DK («conditional_rule.open-extension-scattered» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact7HSXUUVSENCU : T0Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic4PMWLDHUWOJX _ _ factQBZWOP7ICTZ4 («conditional_rule.open-extension-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact7KRRO746KRJG : ¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h4849 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factG24HV2HFIBZ5 : ¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h4852 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factPKKYNQ5SUYRZ : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h4855 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact5DKFGK4WPQUG : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h4858 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factOUQXWVR4PBEO : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h4861 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-separated» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factGSQJMBHKTA43 : ¬(T25Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h4864 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factIU3APUWSAL23 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  have _h4867 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact4H27NW7CKQTJ : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem factSBGRYH22XIHE : T2Space ℚ :=
  propLogic2ONNXVYZFURY _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem factPTULVT4EMLJ2 : Countable ℚ := inferInstance
theorem factQTCE2NQXE2NR : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factPTULVT4EMLJ2 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem factLABVRFW3XL5J : TopologyByExample.TotallyPathDisconnectedSpace ℚ :=
  propLogicIRMZMUXRMMDI _ _ _ factSBGRYH22XIHE factQTCE2NQXE2NR (fun _ h2 ↦ «conditional_rule.t2-cardinality-less-than-c-implies-totally-path-disconnected» (X := (ℚ)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAP6WOTVCTF3J : Nonempty ℚ := by
  have h4876 : Nonempty ℚ := inferInstance
  exact h4876
theorem factVY4GFHXHJQZ7 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h4877 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicQA3ETDHLA3MO _ _ factLABVRFW3XL5J («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (ℚ)))
theorem factPUHZJXIFXFKD : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h4880 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-metrizable» (X := (ℚ)))
theorem fact3I54NSIWBU2Z : PerfectlyNormalSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℚ)))
theorem factRJCWDHO32PWV : CompletelyNormalSpace ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ fact3I54NSIWBU2Z (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℚ)))
theorem factCH6AS4UVUQFV : CompletelyNormalSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogicKYWSBY647C7G _ _ factRJCWDHO32PWV («conditional_rule.open-extension-completely-normal» (X := (ℚ)))
theorem factK6OKNUZCIB23 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h4889 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (ℚ)))
theorem factER7EOTT6OXM2 : PreconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (ℚ)))
theorem fact4T7WVLIF2DJW : ¬(DiscreteTopology (TopologyByExample.OpenExtension (ℚ))) :=
  have _h4894 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (ℚ)))
theorem factVMZS35WBZX3M : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h4897 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (ℚ)))
theorem factPKI5JY7WH3C3 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℚ)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-has-closed-point» (X := (ℚ)))
theorem factGQES5S2BW4FC : TopologyByExample.SubmetrizableSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℚ)))
theorem factC44WSO57Q6AI : TopologyByExample.FunctionallyHausdorffSpace ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ factGQES5S2BW4FC (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℚ)))
theorem factYMMVV5KU2SEK : TotallySeparatedSpace ℚ :=
  propLogicIRMZMUXRMMDI _ _ _ factC44WSO57Q6AI factQTCE2NQXE2NR (fun _ h2 ↦ «conditional_rule.functionally-hausdorff-cardinality-less-than-c-implies-totally-separated» (X := (ℚ)) (h2 := h2))
theorem factG4CLUETZA2GG : TotallyDisconnectedSpace ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ factYMMVV5KU2SEK (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℚ)))
theorem fact64VELAJZSCDN : TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (ℚ)) :=
  propLogicSEI325XUY5XD _ _ factG4CLUETZA2GG («conditional_rule.open-extension-dispersion-point» (X := (ℚ)))
theorem factRVAMTTVJRMPG : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact2YZ2OCMPAORA : ¬(DiscreteTopology ℚ) :=
  propLogicHSOW4744KAQM _ _ factRVAMTTVJRMPG (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem factRUKUKYP6XURA : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogicCEAWPNL42FWE _ _ _ factQTCE2NQXE2NR fact2YZ2OCMPAORA (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem factXV5G7Q7JH4F2 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogicDTGWMEEG6FMV _ _ _ factRUKUKYP6XURA («conditional_rule.open-extension-locally-arc-connected» (X := (ℚ)))
theorem factT575B5UAXTUT : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact6IHJRHSCIEXM : CompletelyRegularSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ factT575B5UAXTUT (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
theorem factW3XJIAIIZI3E : ZeroDimensionalSpace ℚ :=
  propLogicIRMZMUXRMMDI _ _ _ factPTULVT4EMLJ2 fact6IHJRHSCIEXM (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem factLHNDMJ4TZGKV : ¬(LocallyCompactSpace ℚ) :=
  propLogicHSOW4744KAQM _ _ factRVAMTTVJRMPG (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem factWFSVJVDHXO6M : ¬(AlexandrovDiscrete ℚ) :=
  propLogicHSOW4744KAQM _ _ factLHNDMJ4TZGKV (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem factVIZ4LUZ36OJC : ¬(LocallyConnectedSpace ℚ) :=
  propLogic4UB2S7LKD7V7 _ _ _ factW3XJIAIIZI3E factWFSVJVDHXO6M (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℚ)))
theorem factL2IRTTD2NNDY : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic65OWCPMFE6TS _ _ factVIZ4LUZ36OJC («conditional_rule.open-extension-locally-connected» (X := (ℚ)))
theorem factIIU5UKPCAPFT : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic7P4VMALEVM6E _ _ _ factSBGRYH22XIHE factRUKUKYP6XURA (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem factRRBRFTL2CEQJ : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic65OWCPMFE6TS _ _ factIIU5UKPCAPFT («conditional_rule.open-extension-locally-path-connected» (X := (ℚ)))
theorem factZAQDN22EHYRS : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h4934 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (ℚ)))
theorem factJM55ZL7YCG24 : NormalSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-normal» (X := (ℚ)))
theorem factISJFB4MU74HN : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℚ)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (ℚ)))
theorem fact2SG5J6DWORGM : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h4941 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-perfectly-normal» (X := (ℚ)))
theorem factEECH6NWKGWLA : ¬(RegularSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h4944 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-regular» (X := (ℚ)))
theorem factFBRNOJCSJBAO : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem factWFXX2MMMQ72U : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic6WHBTTNKKPNE _ _ _ factFBRNOJCSJBAO factT575B5UAXTUT (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℚ)) (h2 := h2))
theorem factWIECNVHJULD2 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (ℚ))) :=
  propLogic65OWCPMFE6TS _ _ factWFXX2MMMQ72U («conditional_rule.open-extension-scattered» (X := (ℚ)))
theorem fact4SCEPGJRVRKA : T1Space ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ factSBGRYH22XIHE (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem factIOM4M4HLG6WU : T0Space ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ fact4SCEPGJRVRKA (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem factF6KBXHCEWE47 : T0Space (TopologyByExample.OpenExtension (ℚ)) :=
  propLogicKYWSBY647C7G _ _ factIOM4M4HLG6WU («conditional_rule.open-extension-t0» (X := (ℚ)))
theorem factNINBSFT7W3BC : ¬(T1Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h4957 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (ℚ)))
theorem fact27Q4QUGDDFQM : ¬(T2Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h4960 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (ℚ)))
theorem factNBMRGWIOTYHX : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h4963 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-disconnected» (X := (ℚ)))
theorem factLDTWUG2MTJV2 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h4966 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (ℚ)))
theorem factIIB3G32WJGAS : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h4969 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-separated» (X := (ℚ)))
theorem factYY4A7HKR4KTL : ¬(T25Space (TopologyByExample.OpenExtension (ℚ))) :=
  have _h4972 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-urysohn» (X := (ℚ)))
theorem factRVGN4PIZRUWX : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℚ))) :=
  have _h4975 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℚ)))
theorem factZSLIHLRR7CCA : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
theorem fact66LLZK3TRYVF : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h4980 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicBTI3WTX5LYSO _ _ factZSLIHLRR7CCA (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem factOCNGKZLOGZR2 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogicCEAWPNL42FWE _ _ _ factURPVAAIPVYSX fact66LLZK3TRYVF (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem factUBJ4KZZ54KTA : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogicIQ732YAP4WTM _ _ _ factJO6OOQ5KKPNR factOCNGKZLOGZR2 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factIB5W3X2PYRAN : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact55LGNKIWEHA5 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  have _h4987 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem factMHPT672KFKOK : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogicKYWSBY647C7G _ _ factWDXD73FBDZGD («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem factOJTKSJ2TBREC : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  have _h4992 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem factCMDIBGUJGTEU : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factJZCVQRBN6LHU : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem factUOLSOZHE3AIY : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogicOVQ5B3QYRHE2 _ _ factJZCVQRBN6LHU (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))))
theorem factFHUBYSTJHWBA : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  have _h5001 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.WarsawCircle)))
theorem factUDGPXBXNOAA6 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  have _h5004 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.WarsawCircle)))
theorem factIOT2STJ5EQ6Z : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem factJDTZL6VSOXHD : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogicHSOW4744KAQM _ _ factWTWTFZBQYAJ5 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factUXHQLNDBAYCS : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic35ABAMOZBBM3 _ _ _ factSWHPNOLJUO7E factJDTZL6VSOXHD (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
theorem factDT4MIDXV7HXR : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  propLogicG455BV54XJ3S _ _ factUXHQLNDBAYCS («conditional_rule.open-extension-dispersion-point» (X := (TopologyByExample.WarsawCircle)))
theorem factICOANTJ75FHF : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogicBTI3WTX5LYSO _ _ factWTWTFZBQYAJ5 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factSBR3RJSXBGRU : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogicHSOW4744KAQM _ _ factICOANTJ75FHF (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact5GTN6SVM6A2T : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  propLogicDTGWMEEG6FMV _ _ _ factSBR3RJSXBGRU («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factHFPCR2FRFKKL : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  propLogic65OWCPMFE6TS _ _ factWTWTFZBQYAJ5 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factZH2CQOQGDSDB : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  propLogic65OWCPMFE6TS _ _ factICOANTJ75FHF («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factYWYRAXME2RN5 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  have _h5025 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem factIJWSL5VTYU45 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.WarsawCircle)))
theorem factCIMXVOXUZZ5Q : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact7CYL6225OF4E : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact2574AZN5LECO : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  have _h5034 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem factHGTMM7LTG2XL : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  have _h5037 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.WarsawCircle)))
theorem factL6XWXCO32MEV : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogicZZGHTQPGM6GV _ _ _ factJO6OOQ5KKPNR fact66LLZK3TRYVF (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem factG2LSKJ5XA5XE : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  propLogic65OWCPMFE6TS _ _ factL6XWXCO32MEV («conditional_rule.open-extension-scattered» (X := (TopologyByExample.WarsawCircle)))
theorem factST5Y5EYIOSMR : T0Space (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogicKYWSBY647C7G _ _ factLJUOH6VMLBJH («conditional_rule.open-extension-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact7Q5Q6D2F4CEM : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  have _h5046 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.WarsawCircle)))
theorem factPLZXGLDC7T76 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  have _h5049 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.WarsawCircle)))
theorem factIWGV3HW5R5MH : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  have _h5052 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.WarsawCircle)))
theorem factELARO2OH7HP3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  have _h5055 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact7KMSVDHJLF5Z : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  have _h5058 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.WarsawCircle)))
theorem fact4XERFCACBZJG : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  have _h5061 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.WarsawCircle)))
theorem factQ5RZ2PEDZSR6 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  have _h5064 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.WarsawCircle)))
theorem factZJ2BUJYRVXF5 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OpenNatCantorIndiscrete) := TopologyByExample.OpenNatCantorIndiscrete.not_biconnectedSpace
theorem factGZXB5T7I7CNN : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.OpenNatCantorIndiscrete) := TopologyByExample.MediumCluster8MainClosures.OpenNatCantorIndiscrete.not_locallyRelativelyCompactSpace
theorem factEFD7HBDGCOAY : ¬(CompactSpace TopologyByExample.OpenNatCantorIndiscrete) :=
  propLogicHSOW4744KAQM _ _ factGZXB5T7I7CNN (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.OpenNatCantorIndiscrete)))
theorem factVSCX3W2KLI7D : TopologyByExample.UltraconnectedSpace TopologyByExample.OpenNatCantorIndiscrete := TopologyByExample.OpenNatCantorIndiscrete.ultraconnectedSpace
theorem factWLOX5EQPYVR3 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenNatCantorIndiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ factVSCX3W2KLI7D (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OpenNatCantorIndiscrete)))
theorem factQTHONWPHIAUJ : PreconnectedSpace TopologyByExample.OpenNatCantorIndiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ factWLOX5EQPYVR3 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenNatCantorIndiscrete)))
theorem factVUNV6IGHZ2MU : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpenNatCantorIndiscrete) := TopologyByExample.OpenNatCantorIndiscrete.not_countablyMetacompactSpace
theorem factFAAIVYXRCWHE : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenNatCantorIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factVUNV6IGHZ2MU (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenNatCantorIndiscrete)))
theorem factWROFN4V7ODW2 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenNatCantorIndiscrete) := TopologyByExample.MediumCluster8MainClosures.OpenNatCantorIndiscrete.not_hasCountableDispersionSet
theorem factK22XBSQMUKUV : ¬(LocallyConnectedSpace TopologyByExample.OpenNatCantorIndiscrete) := TopologyByExample.OpenNatCantorIndiscrete.not_locallyConnectedSpace
theorem factCNT4D4Y6ONQA : ¬(LocallyPathConnectedSpace TopologyByExample.OpenNatCantorIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factK22XBSQMUKUV (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpenNatCantorIndiscrete)))
theorem factPVAJHZK4RCCL : ¬(T0Space TopologyByExample.OpenNatCantorIndiscrete) := TopologyByExample.OpenNatCantorIndiscrete.not_t0Space
theorem factQC5XGUMBQ2AF : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenNatCantorIndiscrete) :=
  propLogicHSOW4744KAQM _ _ factPVAJHZK4RCCL (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OpenNatCantorIndiscrete)))
theorem factHFG6LW5WUIXA : ¬(TotallyDisconnectedSpace TopologyByExample.OpenNatCantorIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factWROFN4V7ODW2 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.OpenNatCantorIndiscrete)))
theorem factEPDFEDXAMQD5 : TopologyByExample.ArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.arcConnectedSpace
theorem factEX3EFMTXWPP7 : CompactSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instCompactSpace
theorem factDJH7BOL5RKUP : ¬(R0Space TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_r0Space
theorem fact7YR2T2X5YG5I : ¬(RegularSpace TopologyByExample.OverlappingInterval) :=
  propLogicBTI3WTX5LYSO _ _ factDJH7BOL5RKUP (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact2XFZ23XUXHTE : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OverlappingInterval) :=
  propLogicHSOW4744KAQM _ _ fact7YR2T2X5YG5I (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OverlappingInterval)))
theorem factXKONRGFYN7S6 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OverlappingInterval) :=
  propLogicHSOW4744KAQM _ _ fact2XFZ23XUXHTE (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OverlappingInterval)))
theorem factMQ2DTQKDWDNL : PreirreducibleSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instPreirreducibleSpace
theorem fact7LZZ3NGUVOVW : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_ultraconnectedSpace
theorem factKELLECLC6PUE : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogicHSOW4744KAQM _ _ fact7LZZ3NGUVOVW (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem factQCSFLMX73HIB : ¬(CompletelyNormalSpace TopologyByExample.OverlappingInterval) :=
  propLogicNDFIW4KYMVYV _ _ _ factMQ2DTQKDWDNL factKELLECLC6PUE (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem factI2R6YU5MPRAQ : ¬(CompletelyRegularSpace TopologyByExample.OverlappingInterval) :=
  propLogicHSOW4744KAQM _ _ fact7YR2T2X5YG5I (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OverlappingInterval)))
theorem factHSDBQ6O7WSYN : TopologyByExample.FixedPointProperty TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.fixedPointProperty
theorem fact5JLREKYEYDVQ : PreconnectedSpace TopologyByExample.OverlappingInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factHSDBQ6O7WSYN (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact2LU4MM5RI7EO : ¬(Countable TopologyByExample.OverlappingInterval) := TopologyByExample.OverlappingInterval.not_countable
theorem fact2ELX3QCC5S2K : CountablyCompactSpace TopologyByExample.OverlappingInterval :=
  propLogic2ONNXVYZFURY _ _ factEX3EFMTXWPP7 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OverlappingInterval)))
theorem factFST2ZN7OLJDO : TopologyByExample.CountablyParacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic2ONNXVYZFURY _ _ fact2ELX3QCC5S2K (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OverlappingInterval)))
theorem factBWJHI7H25YSA : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OverlappingInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factFST2ZN7OLJDO (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OverlappingInterval)))
theorem factBRJOVV7BG6KT : SecondCountableTopology TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instSecondCountableTopology
theorem factC6LXK77QR5Y3 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OverlappingInterval) :=
  propLogic7P4VMALEVM6E _ _ _ factBRJOVV7BG6KT fact2LU4MM5RI7EO (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OverlappingInterval)))
theorem fact3HS5E3ZH4QGT : ¬(DiscreteTopology TopologyByExample.OverlappingInterval) :=
  propLogicHSOW4744KAQM _ _ factC6LXK77QR5Y3 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.OverlappingInterval)))
theorem factL6XXZ5HFAIJS : TopologyByExample.StronglyConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic2ONNXVYZFURY _ _ factMQ2DTQKDWDNL (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact2SR633RG6XPW : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OverlappingInterval) := TopologyByExample.IsolatedMore.overlapping
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTGCBV3WHYDH2 : Nonempty TopologyByExample.OverlappingInterval := by
  have h5108 : Nonempty TopologyByExample.OverlappingInterval := inferInstance
  exact h5108
theorem factG66U6VTFQAAR : ¬(Subsingleton TopologyByExample.OverlappingInterval) :=
  have _h5109 : Nonempty TopologyByExample.OverlappingInterval := conditionTGCBV3WHYDH2
  propLogicBTI3WTX5LYSO _ _ fact2SR633RG6XPW (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.OverlappingInterval)))
theorem factZVYRZZHGTENL : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OverlappingInterval) :=
  propLogicNXLAYIACK4BU _ _ _ factL6XXZ5HFAIJS factG66U6VTFQAAR (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OverlappingInterval)))
theorem fact3HY44FXNJB6P : T0Space TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instT0Space
theorem fact66KA75VVHT43 : TopologyByExample.HasClosedPoint TopologyByExample.OverlappingInterval :=
  have _h5113 : Nonempty TopologyByExample.OverlappingInterval := conditionTGCBV3WHYDH2
  propLogicB6XQEAJICZUX _ _ _ factEX3EFMTXWPP7 fact3HY44FXNJB6P (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OverlappingInterval)))
theorem factDZPSS2MWXWJB : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.OverlappingInterval) := TopologyByExample.TailCleanupMainClosures.overlappingInterval_not_hasCountableDispersionSet
theorem factVEGKBZ5PW4UD : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OverlappingInterval) :=
  propLogicBTI3WTX5LYSO _ _ factDZPSS2MWXWJB (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.OverlappingInterval)))
theorem factVY4JO6CEDWYB : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.locallyArcConnectedSpace
theorem factKYKLNCDS4FLK : LocallyConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic2ONNXVYZFURY _ _ factMQ2DTQKDWDNL (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem factYCT4J2PUD5SV : LocallyPathConnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic2ONNXVYZFURY _ _ factVY4JO6CEDWYB (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem factFHMO7SRCCAPI : ¬(NormalSpace TopologyByExample.OverlappingInterval) :=
  propLogicPO62FX7M2V75 _ _ _ factL6XXZ5HFAIJS fact7LZZ3NGUVOVW (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem factNV33BKQ4IPOC : ParacompactSpace TopologyByExample.OverlappingInterval :=
  propLogic2ONNXVYZFURY _ _ factEX3EFMTXWPP7 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OverlappingInterval)))
theorem factUZSOSH366VSP : TopologyByExample.PathPreconnectedSpace TopologyByExample.OverlappingInterval :=
  propLogic2ONNXVYZFURY _ _ factEPDFEDXAMQD5 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OverlappingInterval)))
theorem fact44UXEG43HLH7 : ¬(PerfectlyNormalSpace TopologyByExample.OverlappingInterval) :=
  propLogicHSOW4744KAQM _ _ factDJH7BOL5RKUP (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem fact4XFE7RUSBQJI : ¬(T1Space TopologyByExample.OverlappingInterval) :=
  propLogicBTI3WTX5LYSO _ _ factDJH7BOL5RKUP (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.OverlappingInterval)))
theorem factLPHU57U47H6R : ¬(T2Space TopologyByExample.OverlappingInterval) :=
  propLogicBTI3WTX5LYSO _ _ fact4XFE7RUSBQJI (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact2LDXQWQ25OQD : ¬(TotallyDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogicBTI3WTX5LYSO _ _ factDZPSS2MWXWJB (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.OverlappingInterval)))
theorem factOUVGECC3U7Z3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogicBTI3WTX5LYSO _ _ fact4XFE7RUSBQJI (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact3PLVA32TIAMD : ¬(TotallySeparatedSpace TopologyByExample.OverlappingInterval) :=
  propLogicBTI3WTX5LYSO _ _ fact2LDXQWQ25OQD (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OverlappingInterval)))
theorem factXCCACYYDJ33G : ¬(T25Space TopologyByExample.OverlappingInterval) :=
  propLogicBTI3WTX5LYSO _ _ factLPHU57U47H6R (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem fact3RE54QRINQKO : ¬(ZeroDimensionalSpace TopologyByExample.OverlappingInterval) :=
  propLogic35ABAMOZBBM3 _ _ _ factKYKLNCDS4FLK fact44UXEG43HLH7 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.OverlappingInterval)))
theorem factTRVQNX5CTBGJ : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower)) :=
  propLogic2ONNXVYZFURY _ _ factGVQRJHVNDGQG (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (TopologyByExample.NaturalsContinuumPower)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition52672HF3QCWG : Nonempty TopologyByExample.NaturalsContinuumPower := by
  have h5149 : Nonempty TopologyByExample.NaturalsContinuumPower := inferInstance
  exact h5149
theorem fact24ULHPTYOMHE : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))) :=
  have _h5150 : Nonempty TopologyByExample.NaturalsContinuumPower := condition52672HF3QCWG
  propLogicQA3ETDHLA3MO _ _ factMA6VQVV2UUVM («conditional_rule.pathless-cone-not-biconnected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factU4XTCTXQZP5W : ¬(Subsingleton (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicBTI3WTX5LYSO _ _ fact24ULHPTYOMHE (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))))
theorem fact535E5Z4ASCOB : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicNDFIW4KYMVYV _ _ _ factTRVQNX5CTBGJ factU4XTCTXQZP5W (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))))
theorem factP2BJU5ROO3S4 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicHSOW4744KAQM _ _ fact535E5Z4ASCOB (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))))
theorem fact4STR72DY6GMS : ¬(CompactSpace (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicNKU4AAMQSKQG _ _ fact7ZYJKFAJT33X («conditional_rule.pathless-cone-compact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factJ2UPEDR3UPXE : ¬(CompletelyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicAHLBXSEGHYIE _ _ factALV64ZTBJQTK («conditional_rule.pathless-cone-completely-normal-reflection» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factMWHOAUXHAUBP : CompletelyRegularSpace (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower)) :=
  propLogic2ONNXVYZFURY _ _ factEVIDNIC24RNM (fun _ ↦ «conditional_rule.pathless-cone-completely-regular» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factJLSPGTWA7E3K : PreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.pathless-cone-connected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factQ2F3PBQ4HMCB : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicAHLBXSEGHYIE _ _ fact3KAVKMCM6MRX («conditional_rule.pathless-cone-countably-metacompact-reflection» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factHBFAQELF772Z : TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.pathless-cone-has-closed-point» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factW4VX6HSQ2I6B : ¬(LocallyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicAHLBXSEGHYIE _ _ fact2KBMLAJUPYPL («conditional_rule.pathless-cone-locally-connected-reflection» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact2P347BSXFQG7 : ¬(LocallyPathConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicBTI3WTX5LYSO _ _ factW4VX6HSQ2I6B (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))))
theorem factCJS7AACXBAOT : ¬(NormalSpace (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicAHLBXSEGHYIE _ _ factCQOA6V22JQMY («conditional_rule.pathless-cone-normal-reflection» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factL4OQRPGBTJEJ : ¬(ParacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicNKU4AAMQSKQG _ _ fact7CXM5DPXBETH («conditional_rule.pathless-cone-paracompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factTQZRDE2TYHRQ : ¬(PerfectlyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicAHLBXSEGHYIE _ _ factXZVETBFNZC7L («conditional_rule.pathless-cone-perfectly-normal-reflection» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factKRYEKMBTCMMB : RegularSpace (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower)) :=
  propLogicSJJIIGOIWS2F _ _ factBICKHY2RPQPU («conditional_rule.pathless-cone-regular» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factF3XFM7VKAFHQ : ¬(WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicAHLBXSEGHYIE _ _ fact7ZYJKFAJT33X («conditional_rule.pathless-cone-weakly-locally-compact-reflection» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factJX6WL6GL3M26 : TotallySeparatedSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instTotallySeparatedSpace
theorem factQHJTCVCPLELB : TotallyDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogicOVQ5B3QYRHE2 _ _ factJX6WL6GL3M26 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem factCCDK5MPOCM4P : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalSequence :=
  propLogic2ONNXVYZFURY _ _ factQHJTCVCPLELB (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem factGXBTO4TPJVZ5 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicKYWSBY647C7G _ _ factCCDK5MPOCM4P («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.RationalSequence)))
theorem factJCIRTBVMMSXJ : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic2ONNXVYZFURY _ _ factGXBTO4TPJVZ5 (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factK4I5IZFJDXWA : T2Space TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instT2Space
theorem factJP3CNSI7QPDH : WeaklyLocallyCompactSpace TopologyByExample.RationalSequence := inferInstance
theorem factJFY2NLAP5A33 : T2Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogicEKXBWKHCEO2D _ _ _ factK4I5IZFJDXWA factJP3CNSI7QPDH («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.RationalSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionMHQDCFJ3W3J4 : Nonempty (OnePoint TopologyByExample.RationalSequence) := by
  have h5195 : Nonempty (OnePoint TopologyByExample.RationalSequence) := inferInstance
  exact h5195
theorem fact7S4WZ42INPZQ : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence))) :=
  have _h5196 : Nonempty (OnePoint TopologyByExample.RationalSequence) := conditionMHQDCFJ3W3J4
  propLogicQA3ETDHLA3MO _ _ factJFY2NLAP5A33 («conditional_rule.pathless-cone-not-biconnected» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact27WE3TLHRPYV : ¬(Subsingleton (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence))) :=
  propLogicBTI3WTX5LYSO _ _ fact7S4WZ42INPZQ (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence))))
theorem factYX7L467SVKGP : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence))) :=
  propLogicNDFIW4KYMVYV _ _ _ factJCIRTBVMMSXJ fact27WE3TLHRPYV (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence))))
theorem factVLDRU7UE3LAB : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence))) :=
  propLogicHSOW4744KAQM _ _ factYX7L467SVKGP (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence))))
theorem factSSERX6OJ3MDK : CompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.RationalSequence)))
theorem factMQJKYDDRQGPN : CompactSpace (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic4PMWLDHUWOJX _ _ factSSERX6OJ3MDK («conditional_rule.pathless-cone-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factX24HUS7AQ3EM : TopologicalSpace.SeparableSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.instSeparableSpace
theorem factVLDLTORKW6FX : ∃ s : Set TopologyByExample.RationalSequence, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RationalSequence.exists_closed_discrete_continuum_le
theorem factUODPFGXCVTAR : ¬(NormalSpace TopologyByExample.RationalSequence) :=
  propLogicMCO6OSH4VP54 _ _ _ factX24HUS7AQ3EM factVLDLTORKW6FX (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem factREVVUPPF2BUM : ¬(CompletelyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicFMFBO3QBI4TO _ _ factUODPFGXCVTAR («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.RationalSequence)))
theorem factPAMQFEK6WTFA : ¬(CompletelyNormalSpace (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence))) :=
  propLogicAHLBXSEGHYIE _ _ factREVVUPPF2BUM («conditional_rule.pathless-cone-completely-normal-reflection» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factXROLTHJU5AE2 : CompletelyRegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicXNMFIWURJSDA _ _ _ _ factK4I5IZFJDXWA factJP3CNSI7QPDH («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem fact747U43WRPGVW : CompletelyRegularSpace (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic2ONNXVYZFURY _ _ factXROLTHJU5AE2 (fun _ ↦ «conditional_rule.pathless-cone-completely-regular» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factOFMKH2X2MNSE : PreconnectedSpace (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.pathless-cone-connected» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factGSQCQCQ2XSOH : SeqCompactSpace (OnePoint TopologyByExample.RationalSequence) := TopologyByExample.RationalSequence.instSeqCompactSpaceOnePoint
theorem factTIZL4P4LZTHM : CountablyCompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicOVQ5B3QYRHE2 _ _ factGSQCQCQ2XSOH (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact62C5JX6F7TDZ : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2ONNXVYZFURY _ _ factTIZL4P4LZTHM (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factDZAR6JDHMCBP : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicOVQ5B3QYRHE2 _ _ fact62C5JX6F7TDZ (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact6RZERSLQSYFB : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicDA662PRTXB2T _ _ factDZAR6JDHMCBP («conditional_rule.pathless-cone-countably-metacompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factJJDSSCSNEVS7 : TopologyByExample.ScatteredSpace TopologyByExample.RationalSequence := TopologyByExample.RationalSequence.scatteredSpace
theorem fact5BOJW4UBV7PS : T0Space TopologyByExample.RationalSequence :=
  propLogic2ONNXVYZFURY _ _ factJJDSSCSNEVS7 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.RationalSequence)))
theorem factMMEQW66VU4XG : T0Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogicKYWSBY647C7G _ _ fact5BOJW4UBV7PS («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.RationalSequence)))
theorem factZ23UK5VD6PC2 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicB6XQEAJICZUX _ _ _ factXROLTHJU5AE2 factMMEQW66VU4XG (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact3B73JNOUNG26 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicSJJIIGOIWS2F _ _ factZ23UK5VD6PC2 («conditional_rule.pathless-cone-functionally-hausdorff» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factGL6HKPKN5BHA : TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.pathless-cone-has-closed-point» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factESEJOVPUKAFP : ZeroDimensionalSpace TopologyByExample.RationalSequence :=
  propLogicQKUOGBVUO4YN _ _ _ _ factK4I5IZFJDXWA factQHJTCVCPLELB factJP3CNSI7QPDH (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RationalSequence)))
theorem factE7RGF7NR27WT : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RationalSequence) :=
  propLogicMCO6OSH4VP54 _ _ _ factX24HUS7AQ3EM factVLDLTORKW6FX (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.RationalSequence)) (h2 := h2))
theorem factVCMH3QCLFNMM : ¬(PerfectlyNormalSpace TopologyByExample.RationalSequence) :=
  propLogicBTI3WTX5LYSO _ _ factE7RGF7NR27WT (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RationalSequence)))
theorem fact44ZMVQWXZCR3 : ¬(LocallyConnectedSpace TopologyByExample.RationalSequence) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factESEJOVPUKAFP factVCMH3QCLFNMM (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
theorem factUW5QE6TBHAA6 : ¬(LocallyConnectedSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicFMFBO3QBI4TO _ _ fact44ZMVQWXZCR3 («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.RationalSequence)))
theorem factY6E6QYG4BXRW : ¬(LocallyConnectedSpace (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence))) :=
  propLogicAHLBXSEGHYIE _ _ factUW5QE6TBHAA6 («conditional_rule.pathless-cone-locally-connected-reflection» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factCK74I6BXIUEK : ¬(LocallyPathConnectedSpace (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence))) :=
  propLogicBTI3WTX5LYSO _ _ factY6E6QYG4BXRW (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence))))
theorem factGBMBP3OREHJH : T2Space (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence)) :=
  propLogic2ONNXVYZFURY _ _ factJFY2NLAP5A33 (fun _ ↦ «conditional_rule.pathless-cone-t2» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factIZE6YRFUS6OT : NormalSpace (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicB6XQEAJICZUX _ _ _ factMQJKYDDRQGPN factGBMBP3OREHJH (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence))))
theorem factILTEOH6672UQ : RegularSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicXNMFIWURJSDA _ _ _ _ factK4I5IZFJDXWA factJP3CNSI7QPDH («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.RationalSequence)))
theorem factSTBSQSCKEYCU : RegularSpace (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicSJJIIGOIWS2F _ _ factILTEOH6672UQ («conditional_rule.pathless-cone-regular» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact6UC3CZUWE27V : T0Space (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicSJJIIGOIWS2F _ _ factMMEQW66VU4XG («conditional_rule.pathless-cone-t0» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factBXEGVK2JJDIV : T1Space TopologyByExample.RationalSequence :=
  propLogicOVQ5B3QYRHE2 _ _ factK4I5IZFJDXWA (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalSequence)))
theorem factC7KR77TKUIPC : T1Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogicKYWSBY647C7G _ _ factBXEGVK2JJDIV («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.RationalSequence)))
theorem factXKFNRSRW5LU3 : T1Space (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicSJJIIGOIWS2F _ _ factC7KR77TKUIPC («conditional_rule.pathless-cone-t1» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factRJ6YIGQGU3HO : T25Space (OnePoint TopologyByExample.RationalSequence) :=
  propLogic4NZA7YELCZNG _ _ _ factK4I5IZFJDXWA factJP3CNSI7QPDH («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.RationalSequence)))
theorem factXHRG5WYXL7UR : T25Space (TopologyByExample.PathlessCone (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicSJJIIGOIWS2F _ _ factRJ6YIGQGU3HO («conditional_rule.pathless-cone-urysohn» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factHVYXRHFRISVO : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogicHSOW4744KAQM _ _ factFKLASC46LOCU (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factUZYTNNM4PBH5 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogicHSOW4744KAQM _ _ factHVYXRHFRISVO (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact5JWUDWEIZXGL : T0Space TopologyByExample.RudinBernsteinSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factPGDFDS2ZSCS4 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factSKPQCNTQ73DW : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinBernsteinSpace :=
  propLogicB6XQEAJICZUX _ _ _ factYQZQCCLR3XWX fact5JWUDWEIZXGL (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact4TDZ4B5UAFH2 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogicSEI325XUY5XD _ _ factSKPQCNTQ73DW («conditional_rule.pathless-cone-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factGTBASEE7B4P5 : T0Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogicSEI325XUY5XD _ _ fact5JWUDWEIZXGL («conditional_rule.pathless-cone-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factXKL3LG4YJJHM : T1Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogicSEI325XUY5XD _ _ factPGDFDS2ZSCS4 («conditional_rule.pathless-cone-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factXPMHBQT2SL5O : T2Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogicOVQ5B3QYRHE2 _ _ factYW4MVEOXA7SG (fun _ ↦ «conditional_rule.pathless-cone-t2» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact4WFVMHCVYMRA : T25Space TopologyByExample.RudinBernsteinSpace :=
  propLogicIRMZMUXRMMDI _ _ _ fact5JWUDWEIZXGL factZJZV5GJEBBNX (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factLCHXW5HZ6T43 : T25Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogicSEI325XUY5XD _ _ fact4WFVMHCVYMRA («conditional_rule.pathless-cone-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factV7NAUE7B7SHJ : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem factSEO2Y4AYMM6L : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factV7NAUE7B7SHJ (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem factK6U7DMXHYVMV : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogicPO62FX7M2V75 _ _ _ factJ6EHVTCYPADI factSEO2Y4AYMM6L (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem factSTKBW3L34PXW : TopologyByExample.ArtinianSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.artinian
theorem factETVSDIM3SBPY : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogicHSOW4744KAQM _ _ factMUVOSMEU7LUS (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem factFCOUIH77DQB5 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogicHSOW4744KAQM _ _ factETVSDIM3SBPY (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PosetTwoZeros)))
theorem factAP7HL6AXAUUC : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factQCQTVTTKAD55 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem factGXGZSYLLWZTO : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogicOVQ5B3QYRHE2 _ _ factAP7HL6AXAUUC (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact4YI5YFGDNS54 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem factAWIPXWULXEHI : ¬(DiscreteTopology TopologyByExample.PosetTwoZeros) :=
  propLogicYBXLQPAK6EFF _ _ _ factENO5UV6IIRBU fact4YI5YFGDNS54 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem factASANI6HGQE5A : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PosetTwoZeros) :=
  propLogicNXLAYIACK4BU _ _ _ factAP7HL6AXAUUC factSEO2Y4AYMM6L (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem factK2RKVDMLPRSM : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factV7NAUE7B7SHJ (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact3IFEFHHNSYV6 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4UB2S7LKD7V7 _ _ _ factJ6EHVTCYPADI factAWIPXWULXEHI (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem factVDZQNLGQOD75 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogicVXPYTCAQVOBL _ _ _ factZVTGEH56H66T factAP7HL6AXAUUC (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact6TGX5KOXMZRO : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogicOVQ5B3QYRHE2 _ _ factVDZQNLGQOD75 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem factMB3WB5KQLTY5 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic35ABAMOZBBM3 _ _ _ factSTKBW3L34PXW fact4YI5YFGDNS54 (fun _ _ ↦ «conditional_rule.artinian-t1-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem factVW6BVQPANVWH : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factMB3WB5KQLTY5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem factKDTXZI62ALUH : ¬(TotallyDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factMB3WB5KQLTY5 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem factAOYV5MWXFQ72 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factMB3WB5KQLTY5 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem factYBM4VE5HY4FE : ¬(TotallySeparatedSpace TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factVW6BVQPANVWH (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem factTKTFLFAGS557 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factVW6BVQPANVWH (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact7WL4Y7ERKLNI : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic35ABAMOZBBM3 _ _ _ factSJEO5F7PJRSF factGP662TU3ON75 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem factCMVS7AXKRMFE : ¬(TopologyByExample.BiconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.KirchSpace))) :=
  have _h5328 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  have _h5329 : Nonempty TopologyByExample.KirchSpace := conditionQ5XKH4GOKUXZ
  propLogicYVBQRYXDBRBZ _ _ _ fact4452J3U3Q2L2 («conditional_rule.product-biconnected-factors» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.KirchSpace)))
theorem fact2R2K5SZND7CQ : ¬(CompletelyNormalSpace ((WithTopology Bool ⊤) × (TopologyByExample.KirchSpace))) :=
  have _h5332 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicFMFBO3QBI4TO _ _ factDA6KE2TDRBKS («conditional_rule.product-completely-normal-second-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.KirchSpace)))
theorem factDVO2KXGZNLPV : PreconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.KirchSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factJAQ4XYEH7XSL factJ6J46DHT4O5B (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.KirchSpace)))
theorem factDHWIV3Z24OL3 : ¬(LocallyPathConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.KirchSpace))) :=
  have _h5338 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  have _h5339 : Nonempty TopologyByExample.KirchSpace := conditionQ5XKH4GOKUXZ
  propLogicEORSNBC7IGRK _ _ _ factWCHVW2ZWDZV4 («conditional_rule.product-locally-path-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.KirchSpace)))
theorem factGCNR3DLHP66D : ¬(TopologyByExample.LocallyArcConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.KirchSpace))) :=
  propLogicHSOW4744KAQM _ _ factDHWIV3Z24OL3 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := ((WithTopology Bool ⊤) × (TopologyByExample.KirchSpace))))
theorem factZMBRFS2N4OKN : LocallyConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.KirchSpace)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factWWYOF46D2PC2 fact2FJSDYNQXFZ7 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.KirchSpace)))
theorem factGTSN3YTVARPX : ¬(TopologyByExample.ScatteredSpace ((WithTopology Bool ⊤) × (TopologyByExample.KirchSpace))) :=
  have _h5345 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  have _h5346 : Nonempty TopologyByExample.KirchSpace := conditionQ5XKH4GOKUXZ
  propLogic6LDRQV7FJAA5 _ _ _ factKDTYPFJZPPPR («conditional_rule.product-scattered» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.KirchSpace)))
theorem fact3GVAZIDLOAJ3 : ¬(T0Space ((WithTopology Bool ⊤) × (TopologyByExample.KirchSpace))) :=
  have _h5349 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  have _h5350 : Nonempty TopologyByExample.KirchSpace := conditionQ5XKH4GOKUXZ
  propLogic6LDRQV7FJAA5 _ _ _ factKCJH4DMAGQGF («conditional_rule.product-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.KirchSpace)))
theorem factD4W7LYPJLLSN : ¬(TotallyDisconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.KirchSpace))) :=
  have _h5353 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  have _h5354 : Nonempty TopologyByExample.KirchSpace := conditionQ5XKH4GOKUXZ
  propLogic6LDRQV7FJAA5 _ _ _ factTITVBCTAMPG2 («conditional_rule.product-totally-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.KirchSpace)))
theorem factZLONEZPIP4GK : TopologyByExample.ArcConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ factWGKSDANLMGOW factTM3LCZSLVVYA (fun _ _ ↦ «conditional_rule.product-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem factLAH3EHWJGVAB : ¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ))) :=
  have _h5359 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  have _h5360 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicFV2LFWBCLOWO _ _ _ factORBRTPO755C3 («conditional_rule.product-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem factBXMMXHS7ZHAG : FirstCountableTopology ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factLYEEXVTCGFNW (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem factLLXTUINZEYM7 : ¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ))) :=
  propLogicILIYUMPCGUUS _ _ _ _ _ _ _ _ _ factYQVTORCW4FSN factX7E4JT5B7UY7 factBXMMXHS7ZHAG factYQUULD2MIZOO («conditional_rule.product-first-countable-not-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem factCCYA2KCOYDER : CompletelyRegularSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ factHC6YSM6DSQLD factB4JGZY4LXYNG (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem factJIM6ZGOGRITL : PreconnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ fact2IA6JFPZ7FDZ factGL3NJRTX2I7V (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact6XDOZXUJ7TBE : TopologyByExample.CountablyMetacompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogicGVEEFQOYCGS7 _ _ _ _ _ fact7YDBE7P2X2UL fact4GSW5TJA2UOB («conditional_rule.product-countably-metacompact-compact-factor» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem factFQRGTDNDNPBN : LocallyConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ factUIGN5N52DQY5 fact7DCE5OJAYXNO (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem factPXPZJANPNGH5 : ¬(LocallyPathConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ))) :=
  have _h5375 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition2N6CL2QKITK5
  have _h5376 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogic6X4LPGK4BAIJ _ _ _ factH3NIB7BW3ZA7 («conditional_rule.product-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem factNHCAAMZMW4Z2 : ParacompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic6ZNVR5L35SKU _ _ _ fact7YDBE7P2X2UL factUDQTJVNBJUL3 («conditional_rule.product-compact-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact7MZ4P7CYAMP2 : T2Space ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ factCPTUS6S7DHNH factL2R2SRW6CPR6 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact6DU7YHMPJLER : NormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ factNHCAAMZMW4Z2 fact7MZ4P7CYAMP2 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := ((OnePoint TopologyByExample.OpenLongRay) × (ℝ))))
theorem factE5Z4T7KN7XOT : TopologyByExample.PathPreconnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ factJJAHMHBDU2H3 factNJHBFIV6BQT5 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem factCPNP6TTJETEJ : ¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ))) :=
  have _h5387 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicFMFBO3QBI4TO _ _ factYQVTORCW4FSN («conditional_rule.product-perfectly-normal-first-factor» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem factKV4DI3TDY436 : RegularSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogicNA4FZDH3CX7X _ _ _ factSTEML7USLYJU factD4LMTRH63KUP (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact3ACYGKN2KE7T : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.ArcExampleCoverage.radialPlane_arc
theorem factGVD4JYPTRH2S : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
theorem factVLLPB7M26MVU : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic2ONNXVYZFURY _ _ fact3ACYGKN2KE7T (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem factWTC35DGND37J : PreconnectedSpace TopologyByExample.RadialPlane :=
  propLogicOVQ5B3QYRHE2 _ _ factVLLPB7M26MVU (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialPlane)))
theorem factNR4MXIFKRW3V : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_countablyMetacompactSpace
theorem factZIEX2VDGRO2Z : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialPlane) :=
  propLogicBTI3WTX5LYSO _ _ factNR4MXIFKRW3V (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RadialPlane)))
theorem factY7OPDJRAQLAA : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_fixedPointProperty
theorem factPIRXRVV6YTXK : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.submetrizableSpace
theorem factVHIU6OKY7ZZD : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane :=
  propLogicOVQ5B3QYRHE2 _ _ factPIRXRVV6YTXK (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialPlane)))
theorem factPET2TBZXFALD : IsGδ (Set.diagonal TopologyByExample.RadialPlane) :=
  propLogicOVQ5B3QYRHE2 _ _ factPIRXRVV6YTXK (fun _ ↦ «conditional_rule.submetrizable-implies-gdelta-diagonal» (X := (TopologyByExample.RadialPlane)))
theorem fact3NBSD7TW6J73 : ∀ x : TopologyByExample.RadialPlane, IsGδ ({x} : Set TopologyByExample.RadialPlane) :=
  propLogic2ONNXVYZFURY _ _ factPET2TBZXFALD (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (TopologyByExample.RadialPlane)) (h1 := h1))
theorem factSIIQF5667RSN : TopologyByExample.HasClosedPoint TopologyByExample.RadialPlane :=
  propLogic2ONNXVYZFURY _ _ factGVD4JYPTRH2S (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-has-closed-point» (X := (TopologyByExample.RadialPlane)) (h1 := h1))
theorem factT6KLDNOGE65C : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RadialPlane) := TopologyByExample.TailCleanupMainClosures.radialPlane_not_hasCountableDispersionSet
theorem factVAPM7M2RLQGX : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RadialPlane) :=
  propLogicBTI3WTX5LYSO _ _ factT6KLDNOGE65C (fun _ ↦ «conditional_rule.dispersion-point-implies-countable-dispersion-set» (X := (TopologyByExample.RadialPlane)))
theorem factEWH4GT52DS4V : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.locallyArcConnectedSpace
theorem factULONJBMALUDR : LocallyPathConnectedSpace TopologyByExample.RadialPlane :=
  propLogic2ONNXVYZFURY _ _ factEWH4GT52DS4V (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact4OF5Q6TEWC42 : LocallyConnectedSpace TopologyByExample.RadialPlane :=
  propLogicOVQ5B3QYRHE2 _ _ factULONJBMALUDR (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact2UFVMSK2K6SY : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.separableSpace
theorem factKAVKERQCPN74 : ¬(NormalSpace TopologyByExample.RadialPlane) :=
  propLogicMCO6OSH4VP54 _ _ _ fact2UFVMSK2K6SY factGVD4JYPTRH2S (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RadialPlane)) (h2 := h2))
theorem factBCVILNV477TA : ¬(ParacompactSpace TopologyByExample.RadialPlane) :=
  propLogicBTI3WTX5LYSO _ _ factZIEX2VDGRO2Z (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem factWMSN6KVYYYPL : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_pseudocompactSpace
theorem fact2ITJQCA3KPOB : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_semiregularSpace
theorem factMELSYZ2HL4F4 : ¬(RegularSpace TopologyByExample.RadialPlane) :=
  propLogicHSOW4744KAQM _ _ fact2ITJQCA3KPOB (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RadialPlane)))
theorem factNYPOOYSHTN4K : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RadialPlane) :=
  propLogicBTI3WTX5LYSO _ _ factWMSN6KVYYYPL (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem factXML3KXPSNRUL : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RadialPlane) :=
  propLogicZZGHTQPGM6GV _ _ _ factVLLPB7M26MVU factNYPOOYSHTN4K (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionCHOEOVYH3HNJ : Nonempty TopologyByExample.RadialPlane := by
  have h5422 : Nonempty TopologyByExample.RadialPlane := inferInstance
  exact h5422
theorem factYBES42JAPWO2 : ¬(Subsingleton TopologyByExample.RadialPlane) :=
  have _h5423 : Nonempty TopologyByExample.RadialPlane := conditionCHOEOVYH3HNJ
  propLogicBTI3WTX5LYSO _ _ factY7OPDJRAQLAA (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RadialPlane)))
theorem factLS33ZQ5R5O6A : T1Space TopologyByExample.RadialPlane :=
  propLogic2ONNXVYZFURY _ _ fact3NBSD7TW6J73 (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.RadialPlane)) (h1 := h1))
theorem fact6HCML47FUMJT : T0Space TopologyByExample.RadialPlane :=
  propLogicOVQ5B3QYRHE2 _ _ factLS33ZQ5R5O6A (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialPlane)))
theorem factIAKUEFMSIRBW : T25Space TopologyByExample.RadialPlane :=
  propLogic2ONNXVYZFURY _ _ factVHIU6OKY7ZZD (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact3U4RAMTI2NDL : T2Space TopologyByExample.RadialPlane :=
  propLogicOVQ5B3QYRHE2 _ _ factIAKUEFMSIRBW (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialPlane)))
theorem factDOWGA7GXED3R : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogicCEAWPNL42FWE _ _ _ factVLLPB7M26MVU factYBES42JAPWO2 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RadialPlane)))
theorem factKG26HQOTRXCE : NormalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicXNMFIWURJSDA _ _ _ _ factK4I5IZFJDXWA factJP3CNSI7QPDH («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.RationalSequence)))
theorem factBX6P3H3HXHZE : ParacompactSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogic2ONNXVYZFURY _ _ factSSERX6OJ3MDK (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factMAHYXANRX2RM : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.RationalSequence)) :=
  propLogicFMFBO3QBI4TO _ _ factVCMH3QCLFNMM («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.RationalSequence)))
theorem factFL7ND5NHGCOP : TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicKYWSBY647C7G _ _ factJJDSSCSNEVS7 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.RationalSequence)))
theorem factZMTOQAJMJDZP : TotallyDisconnectedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicVXPYTCAQVOBL _ _ _ factFL7ND5NHGCOP factC7KR77TKUIPC (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem fact24P3CFB27KDY : ZeroDimensionalSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicVSDGXN4GWEPC _ _ _ factESEJOVPUKAFP factJP3CNSI7QPDH («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.RationalSequence)))
theorem factF7I6B4F2A6JE : TotallySeparatedSpace (OnePoint TopologyByExample.RationalSequence) :=
  propLogicILAKSUV5ZV37 _ _ _ fact24P3CFB27KDY factMMEQW66VU4XG (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint TopologyByExample.RationalSequence)))
theorem factTHHTKWQCMWS4 : ¬(CompactSpace ℚ) :=
  propLogicHSOW4744KAQM _ _ factRVAMTTVJRMPG (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem factSIXZ5KE3EDAV : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ℚ) :=
  propLogicPO62FX7M2V75 _ _ _ factPTULVT4EMLJ2 factWFXX2MMMQ72U (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (ℚ)))
theorem factIH7V7YIMDCX3 : TopologyByExample.CountablyParacompactSpace ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ fact3I54NSIWBU2Z (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℚ)))
theorem factKYBYVWNOWZ3P : TopologyByExample.CountablyMetacompactSpace ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ factIH7V7YIMDCX3 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℚ)))
theorem factDJOAVSDTWKG5 : ¬(IndiscreteTopology ℚ) :=
  propLogicBTI3WTX5LYSO _ _ factTHHTKWQCMWS4 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℚ)))
theorem factL5YPDPMSHJPM : ParacompactSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem factB2BO43WZI5VL : NormalSpace ℚ :=
  propLogicNA4FZDH3CX7X _ _ _ factL5YPDPMSHJPM factSBGRYH22XIHE (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem factT6D7IK4PPD22 : RegularSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem factAR7KC2QYKRMB : T25Space ℚ :=
  propLogic2ONNXVYZFURY _ _ factC44WSO57Q6AI (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℚ)))
theorem fact7PERCPXWVFMV : ¬(CompletelyNormalSpace TopologyByExample.RayExtensionRudinArc) := TopologyByExample.RayExtensionRudinArc.not_completelyNormalSpace
theorem factEAJWVOUUHR2G : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RayExtensionRudinArc) := TopologyByExample.MediumCluster4MainClosures.RayExtensionRudinArcClosures.not_semiregularSpace
theorem factGEAYECQZ23NX : ¬(RegularSpace TopologyByExample.RayExtensionRudinArc) :=
  propLogicHSOW4744KAQM _ _ factEAJWVOUUHR2G (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RayExtensionRudinArc)))
theorem factI3DUJ2ISZH6J : ¬(CompletelyRegularSpace TopologyByExample.RayExtensionRudinArc) :=
  propLogicHSOW4744KAQM _ _ factGEAYECQZ23NX (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RayExtensionRudinArc)))
theorem factDC6QSCM3FKX3 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RayExtensionRudinArc) := TopologyByExample.RayExtensionRudinArc.not_countablyMetacompactSpace
theorem factREYQWI4TIINQ : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RayExtensionRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ factDC6QSCM3FKX3 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RayExtensionRudinArc)))
theorem factTEVVSSQUUYZ5 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RayExtensionRudinArc := TopologyByExample.RayExtensionRudinArc.locallyArcConnectedSpace
theorem fact3WVXQYETRXSA : LocallyPathConnectedSpace TopologyByExample.RayExtensionRudinArc :=
  propLogic2ONNXVYZFURY _ _ factTEVVSSQUUYZ5 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RayExtensionRudinArc)))
theorem factTKTMCOPKAOAT : LocallyConnectedSpace TopologyByExample.RayExtensionRudinArc :=
  propLogicOVQ5B3QYRHE2 _ _ fact3WVXQYETRXSA (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RayExtensionRudinArc)))
theorem factMAXHC6X4PVGK : TopologyByExample.UltraconnectedSpace TopologyByExample.RayExtensionRudinArc := TopologyByExample.RayExtensionRudinArc.ultraconnectedSpace
theorem factIK42HWBOB5NW : NormalSpace TopologyByExample.RayExtensionRudinArc :=
  propLogicOVQ5B3QYRHE2 _ _ factMAXHC6X4PVGK (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.RayExtensionRudinArc)))
theorem factZ5V7VKEOCD2Q : ¬(ParacompactSpace TopologyByExample.RayExtensionRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ factREYQWI4TIINQ (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RayExtensionRudinArc)))
theorem factRXZG5OVAJTBO : ¬(PerfectlyNormalSpace TopologyByExample.RayExtensionRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ fact7PERCPXWVFMV (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RayExtensionRudinArc)))
theorem fact6YMX73T23BJ4 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem factSJEYPGKNOHFR : ¬(TopologyByExample.BiconnectedSpace ℝ) :=
  propLogicNDFIW4KYMVYV _ _ _ factL2R2SRW6CPR6 fact6YMX73T23BJ4 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (ℝ)))
theorem factEBUKQLY4W6LC : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem factJBDAY6ADIMF2 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factEBUKQLY4W6LC (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem factNF6TCWVIMACX : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factJBDAY6ADIMF2 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact5E7VR47ZJHFS : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factNF6TCWVIMACX (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem factRIEBPXCT4ANL : ¬(TopologyByExample.HasDispersionPoint ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factSJEYPGKNOHFR (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℝ)))
theorem fact5MKGE6OSU7QF : TopologyByExample.LocallyArcConnectedSpace ℝ := TopologyByExample.locallyArcConnectedSpace_of_normedSpace
theorem factNL6WZINCSBOQ : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogicBTI3WTX5LYSO _ _ fact6YMX73T23BJ4 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem factDQMQPY6ZDENH : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogicCEAWPNL42FWE _ _ _ factNJHBFIV6BQT5 factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact5NAPMU2TGSHO : ¬(TotallySeparatedSpace ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factNL6WZINCSBOQ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact7B26CML3TOZJ : T25Space ℝ :=
  propLogic2ONNXVYZFURY _ _ fact5E7VR47ZJHFS (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem factDTJRBPBYHUS7 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.RealsContinuumPower := TopologyByExample.realsContinuumPower_admitsTopologicalGroupStructure
theorem factIIXFHYCLHKYD : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealsContinuumPower := inferInstance
theorem factHTCLC5GP7QXL : TopologyByExample.ArcConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogicZ5QG5UVBVFQI _ _ _ factLPV5FVNZIKZE factIIXFHYCLHKYD (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem factNR77WYM6WMU6 : BaireSpace TopologyByExample.RealsContinuumPower := TopologyByExample.RealsContinuumPower.baireSpace
theorem factAWGW2UOZCUF4 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealsContinuumPower :=
  propLogic2ONNXVYZFURY _ _ factDTJRBPBYHUS7 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.RealsContinuumPower)))
theorem factAX3F7TSOGNM5 : ¬(FirstCountableTopology TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_firstCountableTopology
theorem factAVVDDCUZ5VJB : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RealsContinuumPower) :=
  propLogicBTI3WTX5LYSO _ _ factAX3F7TSOGNM5 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.RealsContinuumPower)))
theorem factR4GX4RAO5OBN : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RealsContinuumPower) :=
  propLogicHSOW4744KAQM _ _ factAVVDDCUZ5VJB (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact6G3X6RIDM6LK : PreconnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogicOVQ5B3QYRHE2 _ _ factIIXFHYCLHKYD (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem factHAFWZC3C5V4M : ¬(DiscreteTopology TopologyByExample.RealsContinuumPower) :=
  propLogicHSOW4744KAQM _ _ factLJWRZ65QAXRN (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RealsContinuumPower)))
theorem factAB5YKOYMWA5G : T0Space TopologyByExample.RealsContinuumPower :=
  propLogicOVQ5B3QYRHE2 _ _ factR5SGEBY5DN74 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RealsContinuumPower)))
theorem factJU3RYAB7DM3J : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RealsContinuumPower :=
  propLogicB6XQEAJICZUX _ _ _ factUIRQZ4PE5JKV factAB5YKOYMWA5G (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RealsContinuumPower)))
theorem factXLL76K4CXZ43 : TopologyByExample.HomogeneousSpace TopologyByExample.RealsContinuumPower :=
  propLogic2ONNXVYZFURY _ _ factAWGW2UOZCUF4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealsContinuumPower)))
theorem factKNZXR46L3TBL : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealsContinuumPower :=
  propLogicM2RSJAKNBKPA _ _ _ factXLL76K4CXZ43 factLJWRZ65QAXRN (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (TopologyByExample.RealsContinuumPower)) (h2 := h2))
theorem factCCO4TAEEZVNC : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factBIS6YPX2VV6W factHAFWZC3C5V4M (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RealsContinuumPower)))
theorem factH3SAPPEMQ3AB : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RealsContinuumPower) :=
  propLogicHSOW4744KAQM _ _ factCCO4TAEEZVNC (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RealsContinuumPower)))
theorem factLADROTKKKCI6 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealsContinuumPower) :=
  propLogicF5OFIOSP2OK7 _ _ _ _ _ _ factDTJRBPBYHUS7 factLPV5FVNZIKZE factNR77WYM6WMU6 factKNZXR46L3TBL factH3SAPPEMQ3AB (fun _ _ _ _ _ ↦ «conditional_rule.group-baire-nowhere-locally-compact-cds-implies-punctiform» (X := (TopologyByExample.RealsContinuumPower)))
theorem fact72EEFC3LRCEN : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealsContinuumPower :=
  propLogicZ5QG5UVBVFQI _ _ _ factLPV5FVNZIKZE factBIS6YPX2VV6W (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem factYKPS5NAH2TBA : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RealsContinuumPower) := TopologyByExample.RealsContinuumPower.not_pseudocompactSpace
theorem factNW2JUCVQM4UK : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RealsContinuumPower) :=
  propLogicBTI3WTX5LYSO _ _ factYKPS5NAH2TBA (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem factSVZ7NRSMQPAL : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RealsContinuumPower) :=
  propLogicZZGHTQPGM6GV _ _ _ factIIXFHYCLHKYD factNW2JUCVQM4UK (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.RealsContinuumPower)))
theorem factZILAB3DHPZJV : ¬(TotallyDisconnectedSpace TopologyByExample.RealsContinuumPower) :=
  propLogic35ABAMOZBBM3 _ _ _ fact6G3X6RIDM6LK factHAFWZC3C5V4M (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RealsContinuumPower)))
theorem factP3SJKTCZZRZH : ¬(TotallySeparatedSpace TopologyByExample.RealsContinuumPower) :=
  propLogicBTI3WTX5LYSO _ _ factZILAB3DHPZJV (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealsContinuumPower)))
theorem factNSWPZKGFIXCN : T25Space TopologyByExample.RealsContinuumPower :=
  propLogicIRMZMUXRMMDI _ _ _ factAB5YKOYMWA5G factFKABEAFB3GBI (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RealsContinuumPower)))
theorem factCU6GFE5IIB42 : ¬(ZeroDimensionalSpace TopologyByExample.RealsContinuumPower) :=
  propLogic35ABAMOZBBM3 _ _ _ fact2WHLPXEJRH35 fact7G72GSY3MEKY (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.RealsContinuumPower)))
theorem factGADETM7AEZOQ : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ReverseNatExtensionOmegaOne) := TopologyByExample.ReverseNatExtensionOmegaOne.not_biconnectedSpace
theorem fact7KFNYPRCJ2KI : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.ReverseNatExtensionOmegaOne) := TopologyByExample.MediumCluster6MainClosures.reverseNatExtensionOmegaOne_not_locallyRelativelyCompactSpace
theorem factKCICQ5PT6VYM : ¬(CompactSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
  propLogicHSOW4744KAQM _ _ fact7KFNYPRCJ2KI (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.ReverseNatExtensionOmegaOne)))
theorem factYF3WOGMD3NRN : TopologyByExample.UltraconnectedSpace TopologyByExample.ReverseNatExtensionOmegaOne := TopologyByExample.ReverseNatExtensionOmegaOne.ultraconnectedSpace
theorem factD2JHVOAEG2AX : TopologyByExample.PathPreconnectedSpace TopologyByExample.ReverseNatExtensionOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factYF3WOGMD3NRN (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.ReverseNatExtensionOmegaOne)))
theorem factAPLYYZU3FBGE : PreconnectedSpace TopologyByExample.ReverseNatExtensionOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factD2JHVOAEG2AX (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ReverseNatExtensionOmegaOne)))
theorem factGY7IQ7D6VTKZ : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.ReverseNatExtensionOmegaOne) := TopologyByExample.ReverseNatExtensionOmegaOne.not_countablyMetacompactSpace
theorem factJWKDF3H4M5IY : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ factGY7IQ7D6VTKZ (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ReverseNatExtensionOmegaOne)))
theorem factV7W6XOXWQ6O2 : ¬(CountablyCompactSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
  propLogicHSOW4744KAQM _ _ factJWKDF3H4M5IY (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ReverseNatExtensionOmegaOne)))
theorem factB5FTDJM6WC6J : ¬(LocallyConnectedSpace TopologyByExample.ReverseNatExtensionOmegaOne) := TopologyByExample.ReverseNatExtensionOmegaOne.not_locallyConnectedSpace
theorem factWMZDXXAIJ63S : ¬(LocallyPathConnectedSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ factB5FTDJM6WC6J (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ReverseNatExtensionOmegaOne)))
theorem factRGRP7R37EJVF : ¬(ParacompactSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ factJWKDF3H4M5IY (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.ReverseNatExtensionOmegaOne)))
theorem factLWFDX4PEQ4VZ : TopologyByExample.ScatteredSpace TopologyByExample.ReverseNatExtensionOmegaOne := TopologyByExample.ReverseNatExtensionOmegaOne.scatteredSpace
theorem fact43CYSSFSLUDA : TopologyByExample.StronglyConnectedSpace TopologyByExample.ReverseNatExtensionOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factYF3WOGMD3NRN (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.ReverseNatExtensionOmegaOne)))
theorem factHSVF3AOVCGMO : ¬(Subsingleton TopologyByExample.ReverseNatExtensionOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ factGADETM7AEZOQ (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.ReverseNatExtensionOmegaOne)))
theorem factBRGPPHEO6K5D : T0Space TopologyByExample.ReverseNatExtensionOmegaOne :=
  propLogic2ONNXVYZFURY _ _ factLWFDX4PEQ4VZ (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ReverseNatExtensionOmegaOne)))
theorem fact7QOLBHWUNNGY : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
  propLogicCEAWPNL42FWE _ _ _ factD2JHVOAEG2AX factHSVF3AOVCGMO (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ReverseNatExtensionOmegaOne)))
theorem fact5NL5NQDLJLI5 : ¬(TotallyDisconnectedSpace TopologyByExample.ReverseNatExtensionOmegaOne) :=
  propLogicHSOW4744KAQM _ _ fact7QOLBHWUNNGY (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ReverseNatExtensionOmegaOne)))
theorem factOQ7H2VDNE2WE : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact7PRA7FTYFXR5 : CompletelyNormalSpace (Topology.WithUpper ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factOQ7H2VDNE2WE (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℝ)))
theorem factABS5BHNXWIHW : SecondCountableTopology (Topology.WithUpper ℝ) :=
  have h5572 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  (by
    let X := ℝ
    let h_embeds_in_reals := h5572
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact3VUWXHM63GB6 : TopologyByExample.SigmaLocallyFiniteBase (Topology.WithUpper ℝ) :=
  propLogic2ONNXVYZFURY _ _ factABS5BHNXWIHW (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (Topology.WithUpper ℝ)))
theorem factLS2MJUCHOAE2 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℝ)) :=
  have h5576 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h5576
  have h5577 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h5576
    exact (inferInstance))
  let : Nonempty ℝ := h5577
  have h5578 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h5578
  have h5579 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h5580 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h5576
    let h_nonempty := h5577
    let h_no_bot := h5578
    let h_embeds_in_reals := h5579
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h5576
    let h_nonempty := h5577
    let h_no_bot := h5578
    let h_embeds_in_reals := h5579
    let h_countable_coinitial := h5580
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem factIGPO6CKJSUWX : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factLS2MJUCHOAE2 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℝ)))
theorem factTTGFUPOYUYHE : ¬(RegularSpace (Topology.WithUpper ℝ)) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact3VUWXHM63GB6 factIGPO6CKJSUWX (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
theorem factEVIIXEJVXUS7 : ¬(CompletelyRegularSpace (Topology.WithUpper ℝ)) :=
  propLogicHSOW4744KAQM _ _ factTTGFUPOYUYHE (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℝ)))
theorem factF3EMZ2NMHBE2 : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.local_arc
theorem factBNFBXZVYWOIA : LocallyPathConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic2ONNXVYZFURY _ _ factF3EMZ2NMHBE2 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℝ)))
theorem factT6KJ2YA7HFGH : LocallyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factBNFBXZVYWOIA (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℝ)))
theorem factBZODMJ4KRJ6X : NormalSpace (Topology.WithUpper ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact7PRA7FTYFXR5 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℝ)))
theorem factV7C74D75SEAZ : ¬(ParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factIGPO6CKJSUWX (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
theorem factKRFNNRUD7ODV : ¬(PerfectlyNormalSpace (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factIGPO6CKJSUWX (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
theorem factRDA56LMXXR3H : ¬(TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicPO62FX7M2V75 _ _ _ factSKQ7VIQMWF3E factGFNW72QL6ICK (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factOGP6Y5VVG2ZS : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicHSOW4744KAQM _ _ factDBYCGP4IJIAT (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factOMHRWM4RCOTX : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicNXLAYIACK4BU _ _ _ factZCTTJUYZNFKS factGFNW72QL6ICK (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factBPADTTUV27GD : ¬(TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic7P4VMALEVM6E _ _ _ factJI4FHSPOPNPL factRDA56LMXXR3H (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factDO24UR22EYKZ : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicBTI3WTX5LYSO _ _ factLESNOOZKNMJA (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factLUSDERJUFNVA : ¬(T2Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicBTI3WTX5LYSO _ _ factEOFFNJWO4Z26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factUB74SJGVUP7H : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicBTI3WTX5LYSO _ _ factEOFFNJWO4Z26 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factDOHZDIBI72V3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicBTI3WTX5LYSO _ _ factEOFFNJWO4Z26 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factYWHXSN5QH76M : ¬(TotallySeparatedSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicBTI3WTX5LYSO _ _ factLUSDERJUFNVA (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factZSDPTDLHB6YG : ¬(T25Space (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicBTI3WTX5LYSO _ _ factLUSDERJUFNVA (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factLQQLDF36NAC7 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic35ABAMOZBBM3 _ _ _ factJDUR5BUFAVUV factDO24UR22EYKZ (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factSKSYSR5IU5PJ : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_locallyRelativelyCompactSpace
theorem factSESPD7JPH2BM : ¬(CompactSpace TopologyByExample.RudinArcSpace) :=
  propLogicHSOW4744KAQM _ _ factSKSYSR5IU5PJ (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact5GJOTWADIBQ6 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_completelyNormalSpace
theorem factMBHE6YJ3QYBD : NormalSpace TopologyByExample.RudinArcSpace := inferInstance
theorem factLAW6WG6JYWFW : T2Space TopologyByExample.RudinArcSpace := inferInstance
theorem factKITEAXUXHKEN : T1Space TopologyByExample.RudinArcSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factLAW6WG6JYWFW (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinArcSpace)))
theorem factJHXYR23FUTLV : R0Space TopologyByExample.RudinArcSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factKITEAXUXHKEN (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinArcSpace)))
theorem factFSGVDEFO4QWU : CompletelyRegularSpace TopologyByExample.RudinArcSpace :=
  propLogicNA4FZDH3CX7X _ _ _ factMBHE6YJ3QYBD factJHXYR23FUTLV (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem factZX6TSYBTGHKV : PreconnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem factZJGEEIBDLHLE : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
theorem factMDCQS5RKOBM7 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogicBTI3WTX5LYSO _ _ factZJGEEIBDLHLE (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem factNE33CPTPW5RH : T0Space TopologyByExample.RudinArcSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factKITEAXUXHKEN (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem factFKABL2G7KGLW : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinArcSpace :=
  propLogicB6XQEAJICZUX _ _ _ factFSGVDEFO4QWU factNE33CPTPW5RH (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionJYXJD3U6FFNC : Nonempty TopologyByExample.RudinArcSpace := by
  have h5631 : Nonempty TopologyByExample.RudinArcSpace := inferInstance
  exact h5631
theorem factXQ6JBQOR5CR4 : TopologyByExample.HasClosedPoint TopologyByExample.RudinArcSpace :=
  have _h5632 : Nonempty TopologyByExample.RudinArcSpace := conditionJYXJD3U6FFNC
  propLogicOVQ5B3QYRHE2 _ _ factKITEAXUXHKEN (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem factWE6VTLFTX3KS : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_hasCountableDispersionSet
theorem factW5FRWLDQOAOG : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem factL2SEDI56KN5T : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogicZ5QG5UVBVFQI _ _ _ factLAW6WG6JYWFW factW5FRWLDQOAOG (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact2WQ7VJKYLWCE : LocallyConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factW5FRWLDQOAOG (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem factRZEPNF6ZCTSU : ¬(ParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogicBTI3WTX5LYSO _ _ factMDCQS5RKOBM7 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem factTEB3ISXT64EP : TopologyByExample.PathPreconnectedSpace TopologyByExample.RudinArcSpace :=
  propLogicVXPYTCAQVOBL _ _ _ factZX6TSYBTGHKV factW5FRWLDQOAOG (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact6L44VQAQK5VZ : ¬(PerfectlyNormalSpace TopologyByExample.RudinArcSpace) :=
  propLogicBTI3WTX5LYSO _ _ fact5GJOTWADIBQ6 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact3BX2IHFNGZOV : TopologyByExample.PseudonormalSpace TopologyByExample.RudinArcSpace :=
  propLogic2ONNXVYZFURY _ _ factMBHE6YJ3QYBD (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.RudinArcSpace)))
theorem factHWCGKKYYR3HR : RegularSpace TopologyByExample.RudinArcSpace :=
  propLogicILAKSUV5ZV37 _ _ _ factKITEAXUXHKEN fact3BX2IHFNGZOV (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem factTF6BUJBRQG73 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogicBTI3WTX5LYSO _ _ factWE6VTLFTX3KS (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RudinArcSpace)))
theorem fact4SKZOAY5QN3X : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinArcSpace) :=
  propLogicPO62FX7M2V75 _ _ _ factKITEAXUXHKEN factTF6BUJBRQG73 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem factOKHYHF4F352C : T25Space TopologyByExample.RudinArcSpace :=
  propLogicIRMZMUXRMMDI _ _ _ factNE33CPTPW5RH factHWCGKKYYR3HR (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RudinArcSpace)))
theorem factSYCEAJFFNPIQ : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.RudinBernsteinSpace)) := fun h => h TopologyByExample.RudinBernsteinSpace.isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionBBWOYPZNBV2M : Nonempty TopologyByExample.RudinBernsteinSpace := by
  have h5655 : Nonempty TopologyByExample.RudinBernsteinSpace := inferInstance
  exact h5655
theorem factYBZ3TXHLNCRD : ¬(BaireSpace TopologyByExample.RudinBernsteinSpace) :=
  have _h5656 : Nonempty TopologyByExample.RudinBernsteinSpace := conditionBBWOYPZNBV2M
  propLogicHSOW4744KAQM _ _ factSYCEAJFFNPIQ (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factKE6SVUJLRXTL : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factYBZ3TXHLNCRD (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factXZXDVRTYYFQF : PreconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem factF3FGLQG6LUZB : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_sequentiallyDiscreteSpace
theorem factUZSUFSEECZTP : ¬(ExtremallyDisconnected TopologyByExample.RudinBernsteinSpace) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factYW4MVEOXA7SG factF3FGLQG6LUZB (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factSDUCKUNDPT7Z : ¬(DiscreteTopology TopologyByExample.RudinBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factUZSUFSEECZTP (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact7IKPWHBBGUAG : TopologyByExample.HasClosedPoint TopologyByExample.RudinBernsteinSpace :=
  have _h5665 : Nonempty TopologyByExample.RudinBernsteinSpace := conditionBBWOYPZNBV2M
  propLogicOVQ5B3QYRHE2 _ _ factPGDFDS2ZSCS4 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factGFPMTLI4HBWS : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_hasCountableDispersionSet
theorem factCNTY7T63BFKJ : ¬(IndiscreteTopology TopologyByExample.RudinBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factAERRPRSETPAD (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factEC32ADUIVBS7 : ¬(LocallyPathConnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic7P4VMALEVM6E _ _ _ factOKADEIJXRYAT factSDUCKUNDPT7Z (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factZM3IGXHEXBV7 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factEC32ADUIVBS7 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factHAKMYTIGJQNQ : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factAERRPRSETPAD (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factTTQVM5DMHHVO : ¬(TotallyDisconnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factGFPMTLI4HBWS (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factGCLIL66SCDGF : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicPO62FX7M2V75 _ _ _ factPGDFDS2ZSCS4 factTTQVM5DMHHVO (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factQTSA4RYJRJHG : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factAU6SLRJD3DJ7 factCNTY7T63BFKJ (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factCOUQQF2HCRTR : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicZZGHTQPGM6GV _ _ _ factJKNNWEKGDCNL factQTSA4RYJRJHG (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact6WKHEEEMYKID : ¬(TotallySeparatedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factTTQVM5DMHHVO (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factU4CEUHPS3VPZ : ¬(ZeroDimensionalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic35ABAMOZBBM3 _ _ _ factBBDH2276HRUJ factAERRPRSETPAD (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factOYH7FG7CFXFB : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem factFJ66GZLB54OJ : T2Space TopologyByExample.RudinDowker.Space := inferInstance
theorem factN3VIUFMMGJ2C : T1Space TopologyByExample.RudinDowker.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factFJ66GZLB54OJ (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinDowker.Space)))
theorem factAPQCNBELGAOZ : TopologyByExample.AnticompactSpace TopologyByExample.RudinDowker.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factOYH7FG7CFXFB factN3VIUFMMGJ2C (fun _ _ ↦ «conditional_rule.p-space-t1-implies-anticompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem factNKPAZR6MP2PR : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
theorem factRLH75OAN3P5D : ¬(CompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factFJ66GZLB54OJ factNKPAZR6MP2PR (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem factE2QMCKOVMFUT : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_compactOpenHomeoGroup
theorem factJL7SYLSCEKAJ : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_completelyNormalSpace
theorem factHQFWA7SRLTND : ¬(PerfectlyNormalSpace TopologyByExample.RudinDowker.Space) :=
  propLogicBTI3WTX5LYSO _ _ factJL7SYLSCEKAJ (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact2X7K5V425QD4 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinDowker.Space) :=
  propLogicHSOW4744KAQM _ _ factHQFWA7SRLTND (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem factZL2SZOKA77ZY : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinDowker.Space) :=
  propLogicHSOW4744KAQM _ _ fact2X7K5V425QD4 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact22QLNYN5N3O5 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact3DTDBBQHH2DE : R0Space TopologyByExample.RudinDowker.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factN3VIUFMMGJ2C (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinDowker.Space)))
theorem factDCONKR2CUKQN : CompletelyRegularSpace TopologyByExample.RudinDowker.Space :=
  propLogicNA4FZDH3CX7X _ _ _ fact22QLNYN5N3O5 fact3DTDBBQHH2DE (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact3AUSNLWRYLTU : TopologyByExample.HasIsolatedPoint TopologyByExample.RudinDowker.Space := inferInstance
theorem factQZ745A3ZSLUZ : ¬(Subsingleton TopologyByExample.RudinDowker.Space) :=
  propLogicBTI3WTX5LYSO _ _ factE2QMCKOVMFUT (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (TopologyByExample.RudinDowker.Space)))
theorem factGM274MX37Q53 : ¬(PreconnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogicDJLSPIFNL3YJ _ _ _ _ factN3VIUFMMGJ2C fact3AUSNLWRYLTU factQZ745A3ZSLUZ (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RudinDowker.Space)))
theorem factUR77AOQ5K5V4 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_countablyParacompactSpace
theorem factBN67SRYXID7Q : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogicNDFIW4KYMVYV _ _ _ fact22QLNYN5N3O5 factUR77AOQ5K5V4 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem factMFYZOCEW36MY : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_scatteredSpace
theorem fact4OE6FOW6U4AL : ¬(DiscreteTopology TopologyByExample.RudinDowker.Space) :=
  propLogicHSOW4744KAQM _ _ factMFYZOCEW36MY (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RudinDowker.Space)))
theorem factCIXP5TYGSKCH : T0Space TopologyByExample.RudinDowker.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factN3VIUFMMGJ2C (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinDowker.Space)))
theorem factGLLJSHTWDZHU : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinDowker.Space :=
  propLogicB6XQEAJICZUX _ _ _ factDCONKR2CUKQN factCIXP5TYGSKCH (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinDowker.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionC2I3L7XAD2ZF : Nonempty TopologyByExample.RudinDowker.Space := by
  have h5716 : Nonempty TopologyByExample.RudinDowker.Space := inferInstance
  exact h5716
theorem factV6M4SHXSXIFJ : TopologyByExample.HasClosedPoint TopologyByExample.RudinDowker.Space :=
  have _h5717 : Nonempty TopologyByExample.RudinDowker.Space := conditionC2I3L7XAD2ZF
  propLogicOVQ5B3QYRHE2 _ _ factN3VIUFMMGJ2C (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinDowker.Space)))
theorem factJXY2DMJ4U74Q : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factAPQCNBELGAOZ fact4OE6FOW6U4AL (fun _ _ ↦ «conditional_rule.anticompact-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact75FZECZXR553 : TopologyByExample.PseudonormalSpace TopologyByExample.RudinDowker.Space :=
  propLogic2ONNXVYZFURY _ _ fact22QLNYN5N3O5 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.RudinDowker.Space)))
theorem factAEY3XN2F2SZU : RegularSpace TopologyByExample.RudinDowker.Space :=
  propLogicILAKSUV5ZV37 _ _ _ factN3VIUFMMGJ2C fact75FZECZXR553 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem factTKFJ7WCAAFGJ : ZeroDimensionalSpace TopologyByExample.RudinDowker.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factOYH7FG7CFXFB factAEY3XN2F2SZU (fun _ _ ↦ «conditional_rule.p-space-regular-zero-dimensional» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact6IYXZ3GQ3VF3 : ¬(LocallyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factTKFJ7WCAAFGJ factHQFWA7SRLTND (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem factKWSVUAJMO7V6 : ¬(LocallyPathConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factFJ66GZLB54OJ factJXY2DMJ4U74Q (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact5SFW2ZB62BLK : ¬(ParacompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogicBTI3WTX5LYSO _ _ factUR77AOQ5K5V4 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact3EGZTJ4AHWX3 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space :=
  propLogicB6XQEAJICZUX _ _ _ factOYH7FG7CFXFB factN3VIUFMMGJ2C (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem factPIKTRPWHRSCP : TotallySeparatedSpace TopologyByExample.RudinDowker.Space :=
  propLogicILAKSUV5ZV37 _ _ _ factTKFJ7WCAAFGJ factCIXP5TYGSKCH (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RudinDowker.Space)))
theorem factEMFOK53HTOOZ : TotallyDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factPIKTRPWHRSCP (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact43MHPANRI4HL : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic2ONNXVYZFURY _ _ fact3EGZTJ4AHWX3 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem factDRNIDFBQ5JVS : T25Space TopologyByExample.RudinDowker.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factCIXP5TYGSKCH factAEY3XN2F2SZU (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RudinDowker.Space)))
theorem factRNYRNAUSQYYH : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ScatteredOmegaOneNatTail) := TopologyByExample.ScatteredOmegaOneNatTail.not_biconnectedSpace
theorem factLAFRSNHYTAND : ¬(WeaklyLocallyCompactSpace TopologyByExample.ScatteredOmegaOneNatTail) := TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.not_weaklyLocallyCompactSpace
theorem factROXCNGE3RATA : ¬(CompactSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicHSOW4744KAQM _ _ factLAFRSNHYTAND (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factTPTEV23M2A2Q : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ScatteredOmegaOneNatTail) := TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.not_sigmaLocallyFiniteBase
theorem fact5JYLALOTTX3F : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicHSOW4744KAQM _ _ factTPTEV23M2A2Q (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factDA75DPSV3RQB : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicHSOW4744KAQM _ _ fact5JYLALOTTX3F (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factAO25AVLNP3DF : ¬(CompletelyNormalSpace TopologyByExample.ScatteredOmegaOneNatTail) := TopologyByExample.ScatteredOmegaOneNatTail.not_completelyNormalSpace
theorem factSVORGRUQKUPP : ¬(TopologyByExample.SemiregularSpace TopologyByExample.ScatteredOmegaOneNatTail) := TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.not_semiregularSpace
theorem factX4E7WO4PQ6OU : ¬(RegularSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicHSOW4744KAQM _ _ factSVORGRUQKUPP (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factYALFQOCFNYJW : ¬(CompletelyRegularSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicHSOW4744KAQM _ _ factX4E7WO4PQ6OU (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factAP6B7ES5WZZM : PreconnectedSpace TopologyByExample.ScatteredOmegaOneNatTail := TopologyByExample.ScatteredOmegaOneNatTail.preconnectedSpace
theorem fact4DEIBJNJI54Y : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.ScatteredOmegaOneNatTail) := TopologyByExample.ScatteredOmegaOneNatTail.not_countablyMetacompactSpace
theorem factEUJMWQ4E4DKC : ¬(DiscreteTopology TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicHSOW4744KAQM _ _ factLAFRSNHYTAND (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factKIXY5ZVLG52N : TopologyByExample.ScatteredSpace TopologyByExample.ScatteredOmegaOneNatTail := TopologyByExample.ScatteredOmegaOneNatTail.scatteredSpace
theorem factDFTS3OYSHVCQ : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.ScatteredOmegaOneNatTail) := TopologyByExample.MediumCluster5MainClosures.ScatteredOmegaOneNatTailClosures.not_hasCountableDispersionSet
theorem factAUMWPRGS5KXZ : ¬(TotallyDisconnectedSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicBTI3WTX5LYSO _ _ factDFTS3OYSHVCQ (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factRZ3I6LHPQPCJ : ¬(T1Space TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicZZGHTQPGM6GV _ _ _ factKIXY5ZVLG52N factAUMWPRGS5KXZ (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factBE4JYUZEM2WC : ¬(T2Space TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicBTI3WTX5LYSO _ _ factRZ3I6LHPQPCJ (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factRO6DC5AS7MK3 : ¬(T25Space TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicBTI3WTX5LYSO _ _ factBE4JYUZEM2WC (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factRJIHWRPFA3LK : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicHSOW4744KAQM _ _ factRO6DC5AS7MK3 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factWZDXR4JP2WTJ : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicBTI3WTX5LYSO _ _ factRNYRNAUSQYYH (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factZ6I6NJWAEYER : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogic4UB2S7LKD7V7 _ _ _ factKIXY5ZVLG52N factEUJMWQ4E4DKC (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factFDE46WV2RYW3 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ScatteredOmegaOneNatTail) := TopologyByExample.ScatteredOmegaOneNatTail.not_stronglyConnectedSpace
theorem factPZHODYOXQDQ2 : ¬(LocallyConnectedSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicQ2XM2R4GORBT _ _ _ _ factAP6B7ES5WZZM factKIXY5ZVLG52N factFDE46WV2RYW3 (fun _ _ _ ↦ «conditional_rule.connected-locally-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factN7LMXCDR747R : ¬(LocallyPathConnectedSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicBTI3WTX5LYSO _ _ factPZHODYOXQDQ2 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factZTXNLOGSTAX3 : NormalSpace TopologyByExample.ScatteredOmegaOneNatTail := TopologyByExample.ScatteredOmegaOneNatTail.normalSpace
theorem factP6UBJCFKLBT3 : ¬(ParacompactSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicCCGIWDUHJV5E _ _ _ _ _ factZTXNLOGSTAX3 factAP6B7ES5WZZM factKIXY5ZVLG52N factFDE46WV2RYW3 (fun _ _ _ _ ↦ «conditional_rule.normal-paracompact-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factAVM5OCDAU2V3 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicPO62FX7M2V75 _ _ _ factKIXY5ZVLG52N factFDE46WV2RYW3 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem fact6OCRNSYQKONS : ¬(PerfectlyNormalSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicBTI3WTX5LYSO _ _ factAO25AVLNP3DF (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factLWHLLLKR5IAE : T0Space TopologyByExample.ScatteredOmegaOneNatTail :=
  propLogic2ONNXVYZFURY _ _ factKIXY5ZVLG52N (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factK44MDNOAKROE : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicBTI3WTX5LYSO _ _ factRZ3I6LHPQPCJ (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factP2Q6NJW2J2XZ : ¬(TotallySeparatedSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicBTI3WTX5LYSO _ _ factAUMWPRGS5KXZ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factDYMIDEHOQTIX : ¬(ZeroDimensionalSpace TopologyByExample.ScatteredOmegaOneNatTail) :=
  propLogicBTI3WTX5LYSO _ _ factYALFQOCFNYJW (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.ScatteredOmegaOneNatTail)))
theorem factFTGRCUCDQOWD : TopologyByExample.AlmostDiscreteSpace Prop := TopologyByExample.sierpinski_almost
theorem factSTSGGNFX7QDY : Finite Prop := inferInstance
theorem factS5L5HLQW4F3H : TopologyByExample.AnticompactSpace Prop :=
  propLogicOVQ5B3QYRHE2 _ _ factSTSGGNFX7QDY (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (Prop)))
theorem factPMOIWSQCAUFM : ¬(DiscreteTopology Prop) :=
  propLogic5WFBFOOQH3TN _ _ factFTGRCUCDQOWD (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (Prop)))
theorem factDYSNGVCPZHTV : ¬(TopologyByExample.ArcConnectedSpace Prop) :=
  propLogicZZGHTQPGM6GV _ _ _ factS5L5HLQW4F3H factPMOIWSQCAUFM (fun _ _ ↦ «conditional_rule.anticompact-arc-connected-implies-discrete» (X := (Prop)))
theorem factUZIQASVHBG4V : CompactSpace Prop :=
  propLogicOVQ5B3QYRHE2 _ _ factSTSGGNFX7QDY (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem factFZUQTQTVCIBE : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem factHTMDBATKG7RS : ¬(T2Space Prop) :=
  propLogicBTI3WTX5LYSO _ _ factFZUQTQTVCIBE (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact6YMMFVBHY2VP : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogicHSOW4744KAQM _ _ factHTMDBATKG7RS (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem factSEJU5VTYKFSA : ¬(TopologicalSpace.IsCompletelyMetrizableSpace Prop) :=
  propLogicHSOW4744KAQM _ _ fact6YMMFVBHY2VP (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (Prop)))
theorem fact5WXGCCBWOZJM : CompletelyNormalSpace Prop := inferInstance
theorem factZ2JRGUGOX6HL : T0Space Prop := inferInstance
theorem factJ4FGQELFPHQT : ¬(R0Space Prop) :=
  propLogicPO62FX7M2V75 _ _ _ factZ2JRGUGOX6HL factFZUQTQTVCIBE (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem factJCFVU2YN62Y3 : ¬(RegularSpace Prop) :=
  propLogicBTI3WTX5LYSO _ _ factJ4FGQELFPHQT (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem factKEIV222I7HGC : ¬(CompletelyRegularSpace Prop) :=
  propLogicHSOW4744KAQM _ _ factJCFVU2YN62Y3 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem factHHZSQ24LGOSU : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem factV2SEGZ6QNXF5 : PreconnectedSpace Prop :=
  propLogicOVQ5B3QYRHE2 _ _ factHHZSQ24LGOSU (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem factZ5BCKPN657Z2 : NormalSpace Prop :=
  propLogic2ONNXVYZFURY _ _ fact5WXGCCBWOZJM (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem factQ7DTZTQ5TD5Q : TopologyByExample.HasDispersionPoint Prop := TopologyByExample.DispersionExamples.sierpinski_dispersion
theorem factI3UFFKVAVLJU : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem factYER3PTL2AQTT : LocallyConnectedSpace Prop :=
  propLogicOVQ5B3QYRHE2 _ _ factI3UFFKVAVLJU (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem factLW7LSVZ5BJLD : TopologyByExample.CountablyMetacompactSpace Prop :=
  propLogic3SHI4GNPKCVA _ _ _ _ _ factZ2JRGUGOX6HL factZ5BCKPN657Z2 factQ7DTZTQ5TD5Q factYER3PTL2AQTT (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-countably-metacompact» (X := (Prop)))
theorem fact7UOUEXVALWCM : ¬(T25Space Prop) :=
  propLogicBTI3WTX5LYSO _ _ factHTMDBATKG7RS (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact5XNTNBEME4W3 : ¬(TopologyByExample.FunctionallyHausdorffSpace Prop) :=
  propLogicHSOW4744KAQM _ _ fact7UOUEXVALWCM (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Prop)))
theorem factOLMNEGZDUT3Q : TopologyByExample.HasClosedPoint Prop :=
  propLogicZ5QG5UVBVFQI _ _ _ factZ2JRGUGOX6HL factQ7DTZTQ5TD5Q (fun _ _ ↦ «conditional_rule.t0-has-dispersion-point-implies-has-closed-point» (X := (Prop)))
theorem factEW5B27WWMUDV : PreirreducibleSpace Prop := TopologyByExample.Sierpinski.preirreducibleSpace
theorem factVPTWNRAD73TK : TopologyByExample.ScatteredSpace Prop :=
  propLogic2ONNXVYZFURY _ _ factFTGRCUCDQOWD (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (Prop)))
theorem factFMJOG7VW3FSF : ¬(TopologyByExample.LocallyArcConnectedSpace Prop) :=
  propLogic4UB2S7LKD7V7 _ _ _ factVPTWNRAD73TK factPMOIWSQCAUFM (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Prop)))
theorem factJ222J6OKAEXZ : ParacompactSpace Prop :=
  propLogic2ONNXVYZFURY _ _ factUZIQASVHBG4V (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Prop)))
theorem factVXBPLAMXWNMK : ¬(PerfectlyNormalSpace Prop) :=
  propLogicHSOW4744KAQM _ _ factJ4FGQELFPHQT (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem factWBYBRS2X3MFT : TopologyByExample.StronglyConnectedSpace Prop :=
  propLogic2ONNXVYZFURY _ _ factEW5B27WWMUDV (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Prop)))
theorem factIRQO2B3YDAX5 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogicBTI3WTX5LYSO _ _ factFZUQTQTVCIBE (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem factRO2WRMXKYK55 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Prop) :=
  propLogicBTI3WTX5LYSO _ _ factFZUQTQTVCIBE (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (Prop)))
theorem factMXTRGRNNP2QK : ¬(TotallySeparatedSpace Prop) :=
  propLogicBTI3WTX5LYSO _ _ factHTMDBATKG7RS (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem factM3I6IY2VFFIA : TopologyByExample.UltraconnectedSpace Prop :=
  propLogicVXPYTCAQVOBL _ _ _ factZ5BCKPN657Z2 factWBYBRS2X3MFT (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (Prop)))
theorem fact5XPAOHUKV2PG : ¬(ZeroDimensionalSpace Prop) :=
  propLogicCEAWPNL42FWE _ _ _ factZ2JRGUGOX6HL factMXTRGRNNP2QK (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact5UIDHCJ54NOT : TopologyByExample.StronglyConnectedSpace TopologyByExample.SplitOriginHewittCorkscrew.Space := TopologyByExample.SplitOriginHewittCorkscrew.stronglyConnectedSpace
theorem factYIKQ2J6QSTNR : PreconnectedSpace TopologyByExample.SplitOriginHewittCorkscrew.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact5UIDHCJ54NOT (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factND5OMJBYXNEM : T2Space TopologyByExample.SplitOriginHewittCorkscrew.Space := TopologyByExample.SplitOriginHewittCorkscrew.t2Space
theorem factXUR7ESMFRKLU : LocallyPathConnectedSpace TopologyByExample.SplitOriginHewittCorkscrew.Space := TopologyByExample.SplitOriginHewittCorkscrew.locallyPathConnectedSpace
theorem fact5SR4GULCNI6K : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SplitOriginHewittCorkscrew.Space :=
  propLogicZ5QG5UVBVFQI _ _ _ factND5OMJBYXNEM factXUR7ESMFRKLU (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factSUXG36BI2B2G : TopologyByExample.ArcConnectedSpace TopologyByExample.SplitOriginHewittCorkscrew.Space :=
  propLogicQFMCZQKWRTHQ _ _ _ _ factYIKQ2J6QSTNR fact5SR4GULCNI6K factND5OMJBYXNEM (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factGBD62YRPGWHW : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.SplitOriginHewittCorkscrew.Space)) := TopologyByExample.MediumCluster6MainClosures.splitCork_not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionKJNDWT2PBLC7 : Nonempty TopologyByExample.SplitOriginHewittCorkscrew.Space := by
  have h5848 : Nonempty TopologyByExample.SplitOriginHewittCorkscrew.Space := inferInstance
  exact h5848
theorem factGAM4AAUB2Q4O : ¬(BaireSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
  have _h5849 : Nonempty TopologyByExample.SplitOriginHewittCorkscrew.Space := conditionKJNDWT2PBLC7
  propLogicHSOW4744KAQM _ _ factGBD62YRPGWHW (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem fact53WVE6CXAOLZ : ¬(TopologyByExample.MetacompactSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) := TopologyByExample.MediumCluster6MainClosures.splitCork_not_metacompactSpace
theorem factABWSUPIQFUQQ : ¬(SigmaCompactSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factND5OMJBYXNEM fact53WVE6CXAOLZ (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factAKX5HRTDYRQ3 : ¬(CompactSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
  propLogicHSOW4744KAQM _ _ factABWSUPIQFUQQ (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factCEYIXJBFTZEK : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
  propLogicBTI3WTX5LYSO _ _ factGAM4AAUB2Q4O (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factQ42IIJ6WCUZG : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SplitOriginHewittCorkscrew.Space := TopologyByExample.SplitOriginHewittCorkscrew.countablyMetacompactSpace
theorem factFDIOZRE3IMGF : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) := TopologyByExample.MediumCluster6MainClosures.splitCork_not_countablyParacompactSpace
theorem factMDHNETCANKGN : ¬(NormalSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factQ42IIJ6WCUZG factFDIOZRE3IMGF (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factA7UB7BX2H5X3 : ¬(CompletelyNormalSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
  propLogicHSOW4744KAQM _ _ factMDHNETCANKGN (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factMVUVCFKSHLTH : T1Space TopologyByExample.SplitOriginHewittCorkscrew.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factND5OMJBYXNEM (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factVTR3Q5OFDT6A : T0Space TopologyByExample.SplitOriginHewittCorkscrew.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factMVUVCFKSHLTH (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem fact5KLU4NLGMCUN : ¬(T25Space TopologyByExample.SplitOriginHewittCorkscrew.Space) := TopologyByExample.SplitOriginHewittCorkscrew.not_urysohnSpace
theorem factYAG5OBVSSQW2 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
  propLogicHSOW4744KAQM _ _ fact5KLU4NLGMCUN (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factF5UFPQQVJHGR : ¬(CompletelyRegularSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factVTR3Q5OFDT6A factYAG5OBVSSQW2 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factVUNNDUQXJ3XD : TopologyByExample.HasClosedPoint TopologyByExample.SplitOriginHewittCorkscrew.Space :=
  have _h5870 : Nonempty TopologyByExample.SplitOriginHewittCorkscrew.Space := conditionKJNDWT2PBLC7
  propLogicOVQ5B3QYRHE2 _ _ factMVUVCFKSHLTH (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factZZLDNYLGPR6H : LocallyConnectedSpace TopologyByExample.SplitOriginHewittCorkscrew.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factXUR7ESMFRKLU (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem fact6II6EBBUXIZV : ¬(PerfectlyNormalSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
  propLogicBTI3WTX5LYSO _ _ factFDIOZRE3IMGF (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factMJANMYU7HQES : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
  propLogicHSOW4744KAQM _ _ fact6II6EBBUXIZV (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factYSL77BS7252O : ¬(ParacompactSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
  propLogicBTI3WTX5LYSO _ _ factFDIOZRE3IMGF (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factDP7PMY7Q2CN2 : TopologyByExample.PathPreconnectedSpace TopologyByExample.SplitOriginHewittCorkscrew.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factYIKQ2J6QSTNR factXUR7ESMFRKLU (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factDOFNFDP6ADOJ : ¬(RegularSpace TopologyByExample.SplitOriginHewittCorkscrew.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factVTR3Q5OFDT6A fact5KLU4NLGMCUN (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.SplitOriginHewittCorkscrew.Space)))
theorem factSU4OKNIV2ZO5 : TopologyByExample.BiconnectedSpace TopologyByExample.UltrafilterCap.fanPoint := inferInstance
theorem fact2RAB7HSMXVF2 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.UltrafilterCap.fanPoint) := TopologyByExample.UltrafilterCap.not_stronglyConnected_fan
theorem factO3KRIG2VEJW7 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicZZGHTQPGM6GV _ _ _ factSU4OKNIV2ZO5 fact2RAB7HSMXVF2 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factDMQ2VS2VMMDB : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicHSOW4744KAQM _ _ factO3KRIG2VEJW7 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factJNUHUUTTDIR3 : ¬(SigmaCompactSpace TopologyByExample.UltrafilterCap.fanPoint) := TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.not_sigmaCompactSpace
theorem factFSZJOCXSJB6Y : ¬(CompactSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicHSOW4744KAQM _ _ factJNUHUUTTDIR3 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factVG5GPLZXS426 : ¬(T2Space TopologyByExample.UltrafilterCap.fanPoint) := TopologyByExample.UltrafilterCap.not_t2
theorem factVNXSVHCNQ6HU : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicHSOW4744KAQM _ _ factVG5GPLZXS426 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factJHENQDKRWEQE : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicHSOW4744KAQM _ _ factVNXSVHCNQ6HU (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factA36V4EOE4SYO : TopologyByExample.CountablyMetacompactSpace TopologyByExample.UltrafilterCap.fanPoint := TopologyByExample.UltrafilterCap.countablyMetacompact_fan
theorem factW5JL6TMRQIST : LindelofSpace TopologyByExample.UltrafilterCap.fanPoint := TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.lindelofSpace
theorem fact645LINZNFMCY : ¬(ParacompactSpace TopologyByExample.UltrafilterCap.fanPoint) := TopologyByExample.CompactParacompactProfiles.ultrafilterAttachmentPuncturedFanPoint_not_paracompactSpace
theorem factPK7ZSWLVHEB2 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicNXLAYIACK4BU _ _ _ factW5JL6TMRQIST fact645LINZNFMCY (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factQDZPS5IGW37O : ¬(NormalSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicCEAWPNL42FWE _ _ _ factA36V4EOE4SYO factPK7ZSWLVHEB2 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factKYJ5CYOO2SK3 : ¬(CompletelyNormalSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicHSOW4744KAQM _ _ factQDZPS5IGW37O (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factWKBWBFKWVYU7 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.UltrafilterCap.fanPoint) := TopologyByExample.DispersionFedorchukMainClosures.UltrafilterFanPointClosures.not_semiregularSpace
theorem factFLLKWCRDR66U : ¬(RegularSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicHSOW4744KAQM _ _ factWKBWBFKWVYU7 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem fact45XHO3IWBI6K : ¬(CompletelyRegularSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicHSOW4744KAQM _ _ factFLLKWCRDR66U (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factV3VFG2W2WXZP : PreconnectedSpace TopologyByExample.UltrafilterCap.fanPoint :=
  propLogic2ONNXVYZFURY _ _ factSU4OKNIV2ZO5 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem fact3ETVW4RFLK4C : ¬(DiscreteTopology TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicHSOW4744KAQM _ _ factVNXSVHCNQ6HU (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factAPKFNT522PMF : ¬(T25Space TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicBTI3WTX5LYSO _ _ factVG5GPLZXS426 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factYDMGNFZVFO3V : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicHSOW4744KAQM _ _ factAPKFNT522PMF (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factAYL6FPHVPEQ7 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.UltrafilterCap.fanPoint) := TopologyByExample.UltrafilterCap.not_hasDispersionPoint
theorem fact2FQ5BWIK2SPN : ¬(LocallyConnectedSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicZZGHTQPGM6GV _ _ _ factSU4OKNIV2ZO5 fact2RAB7HSMXVF2 (fun _ _ ↦ «conditional_rule.biconnected-locally-connected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factY4UL3ZINRCUL : ¬(LocallyPathConnectedSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicBTI3WTX5LYSO _ _ fact2FQ5BWIK2SPN (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factFNBABAMZZEFV : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicHSOW4744KAQM _ _ factY4UL3ZINRCUL (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factWVBYF2DZTKXQ : ¬(PerfectlyNormalSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicBTI3WTX5LYSO _ _ factPK7ZSWLVHEB2 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem fact7PUF5CIBPBY3 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicZZGHTQPGM6GV _ _ _ factSU4OKNIV2ZO5 fact2RAB7HSMXVF2 (fun _ _ ↦ «conditional_rule.biconnected-scattered-implies-strongly-connected» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionB2LBZLOVWNPR : Nonempty TopologyByExample.UltrafilterCap.fanPoint := by
  have h5923 : Nonempty TopologyByExample.UltrafilterCap.fanPoint := inferInstance
  exact h5923
theorem factRD4BFQWMC4TW : ¬(Subsingleton TopologyByExample.UltrafilterCap.fanPoint) :=
  have _h5924 : Nonempty TopologyByExample.UltrafilterCap.fanPoint := conditionB2LBZLOVWNPR
  propLogicBTI3WTX5LYSO _ _ factAYL6FPHVPEQ7 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factWUXP5T6URGUW : T1Space TopologyByExample.UltrafilterCap.fanPoint := inferInstance
theorem factJI6A62ZORJDS : T0Space TopologyByExample.UltrafilterCap.fanPoint :=
  propLogicOVQ5B3QYRHE2 _ _ factWUXP5T6URGUW (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem fact6G6P7C3WT5T4 : ¬(TotallyDisconnectedSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogic35ABAMOZBBM3 _ _ _ factV3VFG2W2WXZP factRD4BFQWMC4TW (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem fact7QNAFVUSM5ME : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.UltrafilterCap.fanPoint :=
  propLogicIRMZMUXRMMDI _ _ _ factWUXP5T6URGUW factSU4OKNIV2ZO5 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factMNPIX3M2TSRV : ¬(TotallySeparatedSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicBTI3WTX5LYSO _ _ factVG5GPLZXS426 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factUJ2JB3XWDUWJ : ¬(ZeroDimensionalSpace TopologyByExample.UltrafilterCap.fanPoint) :=
  propLogicCEAWPNL42FWE _ _ _ factJI6A62ZORJDS factMNPIX3M2TSRV (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.UltrafilterCap.fanPoint)))
theorem factEXQIV666WSVA : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  have _h5937 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-biconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factHLKT3PL7XA7N : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4PMWLDHUWOJX _ _ factS7LQAZWJPSJU («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact4OR6JJH47UKB : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicOVQ5B3QYRHE2 _ _ factHLKT3PL7XA7N (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem factFFJGCAZIZZNJ : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicSJJIIGOIWS2F _ _ factCHFNA3J6BU5G («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact6OBPXAYJCQU4 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact4CGSBH5NBLYV : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicOVQ5B3QYRHE2 _ _ fact6OBPXAYJCQU4 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem factHSJYPI33E74S : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicSJJIIGOIWS2F _ _ fact7VJWRKBREGY6 («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factIHB2GACTLHDQ : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicSJJIIGOIWS2F _ _ factZ7OZT5LLOJAR («conditional_rule.uniform-cone-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factBUO3QXKKVK6S : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic2ONNXVYZFURY _ _ factQPWFS6TDLV5P (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact72YJWX2R3RM5 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic2ONNXVYZFURY _ _ factXBXGF4IKLTHN (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factALEBZIWQPOM7 : T2Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic2ONNXVYZFURY _ _ fact2KTB4E23L2H2 (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factRZXCQZBESLGI : SecondCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic2ONNXVYZFURY _ _ fact647XDLUUYDOC (fun _ ↦ «conditional_rule.uniform-cone-second-countable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factRP2RLCGMY6BL : TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicCZQ7DWUSXZQ7 _ _ _ _ fact72YJWX2R3RM5 factALEBZIWQPOM7 factRZXCQZBESLGI (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem factIR6YKFUAG4RE : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicHJ7NRQ5DKLIA _ _ _ factNO6NOUCW5437 factC56MV2ZHP7Y7 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factXKURGQKA4QRT : ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4PMWLDHUWOJX _ _ fact6AVYWI3SI6JE («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact3MHYPI55JYZR : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogicBTI3WTX5LYSO _ _ factEXQIV666WSVA (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem factIECPWZ4IO5LB : T0Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicSJJIIGOIWS2F _ _ factXB7Y6HKM3RPT («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factSG3KLFNB4RK7 : T1Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicSJJIIGOIWS2F _ _ fact3WJ46HXVYGNJ («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factDOAQ7ZVBARWM : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogicCEAWPNL42FWE _ _ _ fact6OBPXAYJCQU4 fact3MHYPI55JYZR (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))))
theorem factAGMFEW7P4UHR : T25Space (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicSJJIIGOIWS2F _ _ factLG56B4ZCA63G («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factA4P4A7NFSERS : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicAHLBXSEGHYIE _ _ factG64YANNQ57TE («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factQCOOMDLCU3ZX : PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace)) :=
  propLogic4PMWLDHUWOJX _ _ fact2UP6NCJ7EEUH («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factJXSHSWC6STEV : CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace)) :=
  propLogicOVQ5B3QYRHE2 _ _ factQCOOMDLCU3ZX (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace))))
theorem factX6K7LTQ7MCKV : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace)) :=
  propLogicSJJIIGOIWS2F _ _ fact5CKG57WYGEQJ («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factQ5IKQ27MGNAC : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factKCEMJG25FDCK : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace)) :=
  propLogicOVQ5B3QYRHE2 _ _ factQ5IKQ27MGNAC (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace))))
theorem factI46MBVD53UZT : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace)) :=
  propLogicSJJIIGOIWS2F _ _ fact67C6BYTL3GAA («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factSPJDJZVU3IXT : ¬(FirstCountableTopology (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicNKU4AAMQSKQG _ _ factXRWXE6UKYGDV («conditional_rule.uniform-cone-first-countable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact4DHUBS5I24SW : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factUNIVNHDX6F65 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace)) :=
  propLogic2ONNXVYZFURY _ _ factWIQBXNCCLGPZ (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact233KYEMIPNFM : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicAHLBXSEGHYIE _ _ fact3QADXKWAHMAH («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factK6MIDS5LQDU4 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace)) :=
  propLogicHJ7NRQ5DKLIA _ _ _ fact6MR7Z3FUZAEK fact5Y3U6KUOMLID («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factIX2S2GZ6M3PB : ¬(ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicNKU4AAMQSKQG _ _ factUXVPN7IOC3LT («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factKO46JNTVJGIY : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace)) :=
  propLogic2ONNXVYZFURY _ _ fact5MAQRCXGNS6B (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factJSO4TKKOWWML : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BingHBernsteinSpace))) :=
  propLogicSJZDL4U7BEWE _ _ factG64YANNQ57TE («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factL4AHPV3R3B2A : CompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  have _h6008 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  propLogic2ONNXVYZFURY _ _ factVBONXKV6KFI6 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (CofiniteTopology ℕ)))
theorem factPU7FUODCHNST : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogicAHLBXSEGHYIE _ _ fact4EUFTO2XBGWJ («conditional_rule.uniform-cone-completely-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem factTG4Y4A5XFAKP : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogicSJZDL4U7BEWE _ _ factCO4ZXCV44Z3K («conditional_rule.uniform-cone-completely-regular» (X := (CofiniteTopology ℕ)))
theorem factOTINCO5YCYFY : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (CofiniteTopology ℕ)))
theorem factHNDY57KP2L52 : PreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factOTINCO5YCYFY (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (CofiniteTopology ℕ))))
theorem factFEZI363XIOXI : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogicSJJIIGOIWS2F _ _ factTOAPFEAIKRAP («conditional_rule.uniform-cone-countably-metacompact» (X := (CofiniteTopology ℕ)))
theorem factTON4FKYRNRNN : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem factY3LNZQTEOF2V : LocallyConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic2ONNXVYZFURY _ _ factHINWTWZAKKGF (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (CofiniteTopology ℕ)))
theorem factWH2LU47UZKRE : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogicAHLBXSEGHYIE _ _ fact543LCO752NJC («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (CofiniteTopology ℕ)))
theorem factNCUFRJSEOU6S : ¬(NormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogicAHLBXSEGHYIE _ _ fact6LQPA3P2ZROL («conditional_rule.uniform-cone-normal-reflection» (X := (CofiniteTopology ℕ)))
theorem factWSFI35IXMOBQ : ParacompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic4PMWLDHUWOJX _ _ factIQOUPIB7CMF3 («conditional_rule.uniform-cone-paracompact» (X := (CofiniteTopology ℕ)))
theorem factDKGCORQR3VQ5 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogicNKU4AAMQSKQG _ _ factDZMPYZ5K57OT («conditional_rule.uniform-cone-perfectly-normal» (X := (CofiniteTopology ℕ)))
theorem factR736FBCSX6QU : ¬(RegularSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogicAHLBXSEGHYIE _ _ fact747NCGAEZ36W («conditional_rule.uniform-cone-regular-reflection» (X := (CofiniteTopology ℕ)))
theorem factXYD2PHU3CESD : WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogicSJJIIGOIWS2F _ _ factVBONXKV6KFI6 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (CofiniteTopology ℕ)))
theorem factL5AYCO7YEIXD : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DispersionCantorChain)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-arc-connected-unconditional» (X := (TopologyByExample.DispersionCantorChain)))
theorem factUC2DA7PZAXDD : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.DispersionCantorChain))) :=
  propLogicAHLBXSEGHYIE _ _ factN2DYSQFDJCZJ («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.DispersionCantorChain)))
theorem factPRHZD3AAZZBF : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DispersionCantorChain))) :=
  propLogicAHLBXSEGHYIE _ _ factMDUNXL7RJNH2 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.DispersionCantorChain)))
theorem fact3V5WIMF5MIGL : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.DispersionCantorChain))) :=
  propLogicSJZDL4U7BEWE _ _ fact5K2BMWGAF7ZH («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.DispersionCantorChain)))
theorem factFCXGZC7BFNVE : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DispersionCantorChain)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.DispersionCantorChain)))
theorem factEFQLQJ4M6G54 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DispersionCantorChain)) :=
  propLogicOVQ5B3QYRHE2 _ _ factFCXGZC7BFNVE (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.DispersionCantorChain))))
theorem factXLW33LR6XTKF : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.DispersionCantorChain)) :=
  propLogicSJJIIGOIWS2F _ _ factV33FVHW54YMR («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem factKGG2556XYUAV : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DispersionCantorChain))) :=
  propLogicAHLBXSEGHYIE _ _ factFAMON7YKQFRY («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.DispersionCantorChain)))
theorem factPRAXHPTWNPQM : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.DispersionCantorChain))) :=
  propLogicAHLBXSEGHYIE _ _ factHDBNRWZBTXZ5 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.DispersionCantorChain)))
theorem factMUTOU6LHRXF3 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.DispersionCantorChain))) :=
  propLogicAHLBXSEGHYIE _ _ fact54JFZT2LQIE5 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.DispersionCantorChain)))
theorem factBGRT6BWKYGWP : ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.DispersionCantorChain)) :=
  propLogic4PMWLDHUWOJX _ _ fact6WLDGP244MZB («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.DispersionCantorChain)))
theorem factJFGULWQWYNYY : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.DispersionCantorChain))) :=
  propLogicNKU4AAMQSKQG _ _ factX5ZEXGIIVUII («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.DispersionCantorChain)))
theorem factEUEHDLLR7CM3 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.DispersionCantorChain))) :=
  propLogicAHLBXSEGHYIE _ _ factXRQH7JTNCJ5P («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.DispersionCantorChain)))
theorem factZBH5TY375DQ7 : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-arc-connected-unconditional» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact5WEVQIWIPWMW : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogicAHLBXSEGHYIE _ _ factKU5ANTJE3EVJ («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factNHTVQC3LMFI7 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogicAHLBXSEGHYIE _ _ factZXUTFFZNM4HF («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factHL2LEL6PM5YK : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogicSJJIIGOIWS2F _ _ factRN6BPOBJCGSN («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factE77JF55BSQ2A : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factJETFJBLHM4HU : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogicOVQ5B3QYRHE2 _ _ factE77JF55BSQ2A (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))))
theorem factI7WIK3M2BFK5 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogicSJJIIGOIWS2F _ _ factPSQDTZ2LWAPP («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factJVRET5T27XKM : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic2ONNXVYZFURY _ _ factHCB4P3XO45HQ (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factJSSH5KNZ4NSL : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogicAHLBXSEGHYIE _ _ factDI5YMC6EKQFF («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factVA55KOCSJ434 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogicAHLBXSEGHYIE _ _ factEJ3WSNFKXHAJ («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact4KE54KYBMIZ7 : ¬(ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogicNKU4AAMQSKQG _ _ factETUIUPKXSEDO («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factF35E7NJGGSGK : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct))) :=
  propLogicNKU4AAMQSKQG _ _ factPLMU2JGQOJRX («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.LongLexicographicProduct)))
theorem factTFMBU4U2HMKF : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.LongLexicographicProduct)) :=
  propLogic2ONNXVYZFURY _ _ fact3HQLUT45JS67 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.LongLexicographicProduct)))
theorem fact5O5WUQUI73YL : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-arc-connected-unconditional» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factG7V5GOC44VNR : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))) :=
  have _h6091 : Nonempty TopologyByExample.NaturalsContinuumPower := condition52672HF3QCWG
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-biconnected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factFDOB6VCTKUXR : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicAHLBXSEGHYIE _ _ fact7ZYJKFAJT33X («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factJFK3AS4BOFRA : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicAHLBXSEGHYIE _ _ factALV64ZTBJQTK («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact53TJ65OTBXJD : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower)) :=
  propLogicSJJIIGOIWS2F _ _ factEVIDNIC24RNM («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factYSGKNK3KX2FQ : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factXQ6ZOSYJCZKD : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower)) :=
  propLogicOVQ5B3QYRHE2 _ _ factYSGKNK3KX2FQ (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))))
theorem factM5GWJU5P3VJU : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicSJZDL4U7BEWE _ _ fact3KAVKMCM6MRX («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact3CVCTBAX5SMR : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicAHLBXSEGHYIE _ _ factPR3BHFKJTDPL («conditional_rule.uniform-cone-metrizable-reflection» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factIUXWPOOMX5AA : ¬(DiscreteTopology (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicHSOW4744KAQM _ _ fact3CVCTBAX5SMR (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))))
theorem factZEUE6ZGKJE7K : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower)) :=
  propLogicSJJIIGOIWS2F _ _ fact43XP2FBNPZA5 («conditional_rule.uniform-cone-functionally-hausdorff» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factC5PF2SZPHH5Q : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicAHLBXSEGHYIE _ _ fact2KBMLAJUPYPL («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factEKVBKXU3DPJI : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicAHLBXSEGHYIE _ _ factSRPBDU5R7YKF («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factXHN7GPJETWIL : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicAHLBXSEGHYIE _ _ factG5KJINLGEMJQ («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factTU6KB3RGJAZR : ¬(ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicNKU4AAMQSKQG _ _ fact7CXM5DPXBETH («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factNXUUGSGWXU3E : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicNKU4AAMQSKQG _ _ factXZVETBFNZC7L («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factJAOBMNOLDHWH : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower)) :=
  propLogic2ONNXVYZFURY _ _ factBICKHY2RPQPU (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factKLSQNOI3VISL : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicBTI3WTX5LYSO _ _ factG7V5GOC44VNR (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))))
theorem factLPO5ZYV5NNWN : T0Space (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower)) :=
  propLogicSJJIIGOIWS2F _ _ fact3WJMIDIHW4HB («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem fact3RQBIW5M627O : T1Space (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower)) :=
  propLogicSJJIIGOIWS2F _ _ factDNWNSPXF4OSD («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factW256OOFSJJUP : T2Space (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower)) :=
  propLogic2ONNXVYZFURY _ _ factMA6VQVV2UUVM (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factPBYSQ22RJFS5 : ¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogic35ABAMOZBBM3 _ _ _ factXQ6ZOSYJCZKD factIUXWPOOMX5AA (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))))
theorem factIXXXVUHT42KU : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicCEAWPNL42FWE _ _ _ factYSGKNK3KX2FQ factKLSQNOI3VISL (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))))
theorem factGEKSTWNYZW4F : ¬(TotallySeparatedSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))) :=
  propLogicBTI3WTX5LYSO _ _ factPBYSQ22RJFS5 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))))
theorem factXK2USR4UEG5O : T25Space (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower)) :=
  propLogicSJJIIGOIWS2F _ _ factS3FE3IRS3DPU («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factC4ZL4Q532KSH : ¬(ZeroDimensionalSpace (TopologyByExample.UniformCone (TopologyByExample.NaturalsContinuumPower))) :=
  have _h6140 : Nonempty TopologyByExample.NaturalsContinuumPower := condition52672HF3QCWG
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-zero-dimensional» (X := (TopologyByExample.NaturalsContinuumPower)))
theorem factTXSVFNV7FAXG : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-arc-connected-unconditional» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionKACWBEJIU4LF : Nonempty TopologyByExample.OmegaOneTailKirchIndiscrete := by
  have h6145 : Nonempty TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.nonempty
  exact h6145
theorem factNIPTUBL7VTNH : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  have _h6146 : Nonempty TopologyByExample.OmegaOneTailKirchIndiscrete := conditionKACWBEJIU4LF
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-biconnected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factL5W5QA4KSIUO : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogicAHLBXSEGHYIE _ _ factSC5ET3RWUPO6 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factEZQ67ZI4MVES : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogicAHLBXSEGHYIE _ _ fact5UBBQTMTOJVS («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factT2NNTGZAZFSR : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogicSJZDL4U7BEWE _ _ factTQRABPRZTIDK («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact5EMDRQXS2IB3 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factR7ORSLQO52J5 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogicOVQ5B3QYRHE2 _ _ fact5EMDRQXS2IB3 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))))
theorem factHF5UGIXCZGBB : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogicSJJIIGOIWS2F _ _ factYFLAWM3MYDD2 («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factTSRCUA7BWWNE : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogicSJZDL4U7BEWE _ _ factZYQPPFZQOA6G («conditional_rule.uniform-cone-functionally-hausdorff» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factYFLTEFQFF3GX : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogicBTI3WTX5LYSO _ _ factNIPTUBL7VTNH (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))))
theorem fact6A47PITIKHKK : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogicAHLBXSEGHYIE _ _ factR7SZS6RIJCML («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factNLGFEIO76FXK : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogicHSOW4744KAQM _ _ fact6A47PITIKHKK (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))))
theorem factXK2MJOC6TAJN : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic2ONNXVYZFURY _ _ factGFVMURC3CWKS (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact5CJ4G7IEXBAA : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogicHJ7NRQ5DKLIA _ _ _ factYTF6W6EZDPIU factWY5JZ5F4R777 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact3JXYC2SE4MHR : ¬(ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogicNKU4AAMQSKQG _ _ factURKLEVOVGH2R («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factD74ZTZIGXFHF : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogicNKU4AAMQSKQG _ _ factRNCAW6PSQ3XS («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factWT2BMFYDGRFA : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogicAHLBXSEGHYIE _ _ factHKXNETU5FD72 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factUIQHOIMHR7JZ : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  have _h6179 : Nonempty TopologyByExample.OmegaOneTailKirchIndiscrete := conditionKACWBEJIU4LF
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factAMI2TCP2UMHK : ¬(T0Space (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogicSJZDL4U7BEWE _ _ factVYKZQOTLSO6T («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factWKYP2RYWDHHM : ¬(T1Space (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogicSJZDL4U7BEWE _ _ factFVPJRQUFTDCD («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factAOENJH6ACAN5 : ¬(T2Space (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogicAHLBXSEGHYIE _ _ factFGYFYVMYDUPF («conditional_rule.uniform-cone-t2-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factLJKCAYXFQ3NM : ¬(TotallyDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogicBTI3WTX5LYSO _ _ factWKYP2RYWDHHM (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))))
theorem fact4USDTKN5RLOD : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogicBTI3WTX5LYSO _ _ factWKYP2RYWDHHM (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))))
theorem factT6DYGPXLGRCL : ¬(T25Space (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogicSJZDL4U7BEWE _ _ factLN7STMZ64O4X («conditional_rule.uniform-cone-urysohn» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem factF3T6TQIFGMBN : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicAHLBXSEGHYIE _ _ factQI6WKDDEE5QJ («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factGRVQJ2JMXOTC : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicAHLBXSEGHYIE _ _ factVUINTDTKDOB2 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact5MVCZLMA72YL : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogicSJJIIGOIWS2F _ _ factEFFZACCMXG7R («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factF3UDTCSCYZZR : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factGFZE5SBFT5I5 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogicOVQ5B3QYRHE2 _ _ factF3UDTCSCYZZR (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))))
theorem factREUNDCKW62JC : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicSJZDL4U7BEWE _ _ factAAZNWRF36SAY («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factAQVK4FGZF3WT : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic2ONNXVYZFURY _ _ factPGOOSACF7LWU (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factSPYQDMM2NQON : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicAHLBXSEGHYIE _ _ factCY5TKCCXE5HE («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factZIHUNSVANKES : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicAHLBXSEGHYIE _ _ factTEC4FZGPU5CD («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factGHMFDPXVPFH2 : ¬(ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicNKU4AAMQSKQG _ _ factBYB6QWPO34FH («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factV6NQXGBL3X62 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)))) :=
  propLogicNKU4AAMQSKQG _ _ factFKLASC46LOCU («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factKZRZL35AYIEO : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic2ONNXVYZFURY _ _ factXTZYJZSLDW65 (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem factQ3RKLL2L54ET : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.PosetTwoZeros)) :=
  have _h6218 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  propLogic2ONNXVYZFURY _ _ factENO5UV6IIRBU (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factAFHVCN4D7GVX : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.PosetTwoZeros)) :=
  propLogicSJJIIGOIWS2F _ _ factKRXHR7IADK7H («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factA564KTOZRSAL : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.PosetTwoZeros)) :=
  propLogic2ONNXVYZFURY _ _ factSJEO5F7PJRSF (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem factIEDM5GXIXI7F : LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.PosetTwoZeros)) :=
  propLogicDA662PRTXB2T _ _ factUCUZUOIRHXTO («conditional_rule.uniform-cone-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem factVJC2TVZSKRKW : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.PosetTwoZeros)) :=
  propLogicHJ7NRQ5DKLIA _ _ _ factZVTGEH56H66T factTTZY753KARGN («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factCL4OJS6O2IZJ : ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.PosetTwoZeros)) :=
  propLogic4PMWLDHUWOJX _ _ factC7BALMAAUO6E («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factQELKLUXKVPLC : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UniformCone (TopologyByExample.PosetTwoZeros))) :=
  have _h6231 : Nonempty TopologyByExample.PosetTwoZeros := conditionDW2T4QC2A2FD
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-scattered» (X := (TopologyByExample.PosetTwoZeros)))
theorem factZPZ4NOHLMNH4 : T0Space (TopologyByExample.UniformCone (TopologyByExample.PosetTwoZeros)) :=
  propLogicSJJIIGOIWS2F _ _ factTNFIAOS2JDZE («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem factLVJBCTU7ZSYT : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem factNUJAZKMKE3X3 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem factDNN4XBDOGLKJ : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem factUN2MJVDYFL6M : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact2ITWKRYHGREN : ¬(DiscreteTopology unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factUN2MJVDYFL6M (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem factW66JCCXZ4NXA : ¬(TopologyByExample.BiconnectedSpace unitInterval) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factDNN4XBDOGLKJ fact2ITWKRYHGREN (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (unitInterval)))
theorem fact4WUNBJAIIFDP : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem factPWAVRZOKONXE : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem factZIWMFJ6BCU2E : WeaklyLocallyCompactSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ fact4WUNBJAIIFDP (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem factDRIPGJVWVZKG : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogicNA4FZDH3CX7X _ _ _ factPWAVRZOKONXE factZIWMFJ6BCU2E (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact3J46DJHMDNEY : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factEIH4TVAHEGEJ : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h6244 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h6243 : CompletelyNormalSpace unitInterval := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact3J46DJHMDNEY h6244
    exact h6243
theorem factPCGTQ5B7U2IJ : RegularSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (unitInterval)))
theorem factBNPGHMNFRXOD : CompletelyRegularSpace unitInterval :=
  propLogicNA4FZDH3CX7X _ _ _ factPCGTQ5B7U2IJ factZIWMFJ6BCU2E (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (unitInterval)))
theorem factIVXFGWZB3ELY : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem factS4LGU2DRFLIA : PreconnectedSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factIVXFGWZB3ELY (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem factLTUBBMGVPAQP : PerfectlyNormalSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (unitInterval)))
theorem factWWJJQTT2PXRZ : TopologyByExample.CountablyParacompactSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factLTUBBMGVPAQP (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (unitInterval)))
theorem factXCG73STI7326 : TopologyByExample.CountablyMetacompactSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factWWJJQTT2PXRZ (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (unitInterval)))
theorem fact6JIIX4VPO64F : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem factCXLT2KSOIZ5H : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem factDHOOFM3Q66K7 : FirstCountableTopology unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
theorem factYU462C65I5O5 : TopologyByExample.SubmetrizableSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (unitInterval)))
theorem factIIAVJ3IW74HW : TopologyByExample.FunctionallyHausdorffSpace unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factYU462C65I5O5 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (unitInterval)))
theorem factRUTNTL5GGJM3 : T0Space unitInterval :=
  propLogic2ONNXVYZFURY _ _ factIVXFGWZB3ELY (fun _ ↦ «conditional_rule.fixed-point-property-implies-t0» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionVFLEODVY2N7W : Nonempty unitInterval := by
  have h6266 : Nonempty unitInterval := inferInstance
  exact h6266
theorem factF7W3CP5ON3JU : TopologyByExample.HasClosedPoint unitInterval :=
  have _h6267 : Nonempty unitInterval := conditionVFLEODVY2N7W
  propLogicB6XQEAJICZUX _ _ _ fact4WUNBJAIIFDP factRUTNTL5GGJM3 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (unitInterval)))
theorem factD4TXN4YTBWLV : ¬(TopologyByExample.HasDispersionPoint unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factW66JCCXZ4NXA (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (unitInterval)))
theorem factNU54JUMEUMW7 : ¬(Subsingleton unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factLVJBCTU7ZSYT (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem factNM7YKH6FO65K : ¬(IndiscreteTopology unitInterval) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factRUTNTL5GGJM3 factNU54JUMEUMW7 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (unitInterval)))
theorem factMXZWGAOPM7Z6 : LocallyConnectedSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ fact6JIIX4VPO64F (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem factJ5UVTUZT4RFM : LocallyPathConnectedSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factDNN4XBDOGLKJ (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem factN3AZUNRILF2F : NormalSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factEIH4TVAHEGEJ (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (unitInterval)))
theorem fact2ZAFJENO2SA4 : ParacompactSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (unitInterval)))
theorem factAFQNB75WNNXD : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic2ONNXVYZFURY _ _ factNUJAZKMKE3X3 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact525DNL55A5AQ : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem factLZJEORGIEESC : ¬(TopologyByExample.ScatteredSpace unitInterval) :=
  propLogicHXGCY2TARWSJ _ _ _ factDNN4XBDOGLKJ fact2ITWKRYHGREN (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (unitInterval)))
theorem factMKMWRJW6O4OG : SecondCountableTopology unitInterval :=
  propLogic2ONNXVYZFURY _ _ factCXLT2KSOIZ5H (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem factHCVJELRO4PHT : ¬(TopologyByExample.StronglyConnectedSpace unitInterval) :=
  propLogicCEAWPNL42FWE _ _ _ factBNPGHMNFRXOD factNM7YKH6FO65K (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (unitInterval)))
theorem factSS6P6ERTSIAR : T2Space unitInterval :=
  propLogic2ONNXVYZFURY _ _ factPWAVRZOKONXE (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem factG5PJV4MCKXPT : T1Space unitInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factSS6P6ERTSIAR (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem factV37E7SMVNWYK : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ fact525DNL55A5AQ (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact7IVDMND56V3Z : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factJ5UVTUZT4RFM fact2ITWKRYHGREN (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem factE2CNKZ7YCZ4Q : ¬(TotallySeparatedSpace unitInterval) :=
  propLogicBTI3WTX5LYSO _ _ factV37E7SMVNWYK (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact2FOZRPJM3TVD : T25Space unitInterval :=
  propLogicIRMZMUXRMMDI _ _ _ factRUTNTL5GGJM3 factPCGTQ5B7U2IJ (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (unitInterval)))
theorem fact62JPNCBVRHQM : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogicCEAWPNL42FWE _ _ _ factRUTNTL5GGJM3 factE2CNKZ7YCZ4Q (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact6UNJYDXNIZGC : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WarsawCircle :=
  propLogicB6XQEAJICZUX _ _ _ factFHHHRMQ3MDYR factLJUOH6VMLBJH (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.WarsawCircle)))
theorem factV6NHPSEIXCTT : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.WarsawCircle) :=
  have _h6309 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogic35ABAMOZBBM3 _ _ _ fact7E4CECTIEM7S factZSLIHLRR7CCA (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem factILIRS7GRMIZZ : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogicRNB542FS6ZTL _ _ _ _ factURPVAAIPVYSX factICOANTJ75FHF factV6NHPSEIXCTT (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.WarsawCircle)) (h3 := h3))
theorem factLZ4HLW4ZDCPJ : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogicHSOW4744KAQM _ _ factICOANTJ75FHF (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factYC6EWSMTBCVS : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogicCEAWPNL42FWE _ _ _ factFHHHRMQ3MDYR factLZ4HLW4ZDCPJ (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem factKQ2TPVND6JR5 : T1Space TopologyByExample.WarsawCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factZFN26NLOFML2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
theorem factNZOA734VALSW : T25Space TopologyByExample.WarsawCircle :=
  propLogicIRMZMUXRMMDI _ _ _ factLJUOH6VMLBJH factQTXJMAV4XM6S (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.WarsawCircle)))
theorem factMB3H4IA32EHV : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.LongRay) (TopologyByExample.PosetTwoZeros))) :=
  propLogic756L63QYE452 _ _ _ _ _ fact53G3NJM2MLTD factU3FGAAM2EVRV factZ3GSQUSZZCRI («conditional_rule.wedge-arc-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factMP2JJN7ZCUTM : CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.LongRay) (TopologyByExample.PosetTwoZeros)) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact53G3NJM2MLTD factU3FGAAM2EVRV factVW7XIE3LPWRE factENO5UV6IIRBU («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factLN342C6PDNFP : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.LongRay) (TopologyByExample.PosetTwoZeros))) :=
  propLogicP5P7ALPFNFJU _ _ _ _ _ fact53G3NJM2MLTD factU3FGAAM2EVRV factE3Z4ELQL5FW5 («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factCZRONEHDX2WZ : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.LongRay) (TopologyByExample.PosetTwoZeros))) :=
  propLogicP5P7ALPFNFJU _ _ _ _ _ fact53G3NJM2MLTD factU3FGAAM2EVRV factZPTFUVJVNRFD («conditional_rule.wedge-completely-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factSCP7MDEQPZ3P : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.LongRay) (TopologyByExample.PosetTwoZeros)) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact53G3NJM2MLTD factU3FGAAM2EVRV factZHB2DQG2G6I7 factGXGZSYLLWZTO («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factBATXDSM33VM5 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.LongRay) (TopologyByExample.PosetTwoZeros)) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact53G3NJM2MLTD factU3FGAAM2EVRV factPSURLJC24XLV factKRXHR7IADK7H («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factHTKKKL6DNK6N : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.LongRay) (TopologyByExample.PosetTwoZeros)) :=
  propLogic6VE3T535C3BS _ _ _ _ _ fact53G3NJM2MLTD factU3FGAAM2EVRV fact5RFP64QRX7LV factSJEO5F7PJRSF («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact2KNII7WMSEKQ : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.LongRay) (TopologyByExample.PosetTwoZeros))) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ fact53G3NJM2MLTD factU3FGAAM2EVRV factFNCQCYFKTA2J («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factR3D3EPDBDWYA : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.LongRay) (TopologyByExample.PosetTwoZeros)) :=
  propLogic6VE3T535C3BS _ _ _ _ _ fact53G3NJM2MLTD factU3FGAAM2EVRV factRUIHHYM6YV5L factZVTGEH56H66T («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factPIJ362NWTCCY : ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.LongRay) (TopologyByExample.PosetTwoZeros)) :=
  propLogic6VE3T535C3BS _ _ _ _ _ fact53G3NJM2MLTD factU3FGAAM2EVRV factCTGSEJHDUJGF factC7BALMAAUO6E («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factBFGZYTVHMYRB : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.LongRay) (TopologyByExample.PosetTwoZeros))) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ fact53G3NJM2MLTD factU3FGAAM2EVRV factZBP7OMZVDFSV («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factJCJGQQJVZPKT : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.LongRay) (TopologyByExample.PosetTwoZeros))) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ fact53G3NJM2MLTD factU3FGAAM2EVRV factKICJK23ZT6GI («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact6DAS67WPLO5S : ¬(RegularSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.LongRay) (TopologyByExample.PosetTwoZeros))) :=
  propLogicSKHQXGJ5MYBB _ _ _ _ _ fact53G3NJM2MLTD factU3FGAAM2EVRV factMUVOSMEU7LUS («conditional_rule.wedge-regular» (X := (OnePoint TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem factRVBXVHN2QGL6 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (ℝ)) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factQMVBRGX3G7DZ factWJYU2C6Y6WDK factKEF2QZ6V3CES factTM3LCZSLVVYA («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.CompactUncountableStar)) (Y := (ℝ)))
theorem fact4DKALJEP2QUA : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (ℝ))) :=
  propLogicNQLZIYIIQOQL _ _ _ _ _ factQMVBRGX3G7DZ factWJYU2C6Y6WDK factORBRTPO755C3 («conditional_rule.wedge-compact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (ℝ)))
theorem factCU7VETM3VO4L : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (ℝ)) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factQMVBRGX3G7DZ factWJYU2C6Y6WDK factRTBRELEV4TKA factTB5I4RNN73P3 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CompactUncountableStar)) (Y := (ℝ)))
theorem factCGUIWYY63NPL : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (ℝ)) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factQMVBRGX3G7DZ factWJYU2C6Y6WDK factLHDCEHZLYXEE factB4JGZY4LXYNG («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.CompactUncountableStar)) (Y := (ℝ)))
theorem factQLXBSWBZGGWD : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (ℝ)) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factQMVBRGX3G7DZ factWJYU2C6Y6WDK factQFPAA4GTPKVC factGL3NJRTX2I7V («conditional_rule.wedge-connected» (X := (TopologyByExample.CompactUncountableStar)) (Y := (ℝ)))
theorem fact7FGT6TMLJ6ZR : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (ℝ)) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factQMVBRGX3G7DZ factWJYU2C6Y6WDK fact3CRI5VHAKRGE fact4GSW5TJA2UOB («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (ℝ)))
theorem factFZM444RAVIIA : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (ℝ)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factQMVBRGX3G7DZ factWJYU2C6Y6WDK factJFZCZMPDBQZA fact7DCE5OJAYXNO («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.CompactUncountableStar)) (Y := (ℝ)))
theorem factP5V6NCODHDIQ : LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (ℝ)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factQMVBRGX3G7DZ factWJYU2C6Y6WDK fact3GR2DUYXE3EX factHIY47BYKDU7T («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.CompactUncountableStar)) (Y := (ℝ)))
theorem factUKSSNUJGKPB3 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (ℝ)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factQMVBRGX3G7DZ factWJYU2C6Y6WDK fact3NEE4XPFMEOY factJ4K7KO3GOQDP («conditional_rule.wedge-normal» (X := (TopologyByExample.CompactUncountableStar)) (Y := (ℝ)))
theorem fact2YPD2YNZAQNF : ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (ℝ)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factQMVBRGX3G7DZ factWJYU2C6Y6WDK factGO6HEZ6ULHUS factUDQTJVNBJUL3 («conditional_rule.wedge-paracompact» (X := (TopologyByExample.CompactUncountableStar)) (Y := (ℝ)))
theorem factBK75RQTBF4LH : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (ℝ)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factQMVBRGX3G7DZ factWJYU2C6Y6WDK factELKJGZSSA2HW factNJHBFIV6BQT5 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.CompactUncountableStar)) (Y := (ℝ)))
theorem fact2OFK6ZENHSCM : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (ℝ))) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factQMVBRGX3G7DZ factWJYU2C6Y6WDK factBYQNVQCHXNCG («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.CompactUncountableStar)) (Y := (ℝ)))
theorem fact3LCAQ6GXG2IY : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CompactUncountableStar) (ℝ)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factQMVBRGX3G7DZ factWJYU2C6Y6WDK factIBYA2PWUVJB5 factD4LMTRH63KUP («conditional_rule.wedge-regular» (X := (TopologyByExample.CompactUncountableStar)) (Y := (ℝ)))
theorem factKSUD7GU2NUFV : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB fact4HQXGMARMTY2 factBV7ZRV5HEPYB («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition7NO3ZSTMNGAK : Nontrivial TopologyByExample.HewittCondensedRudinArc := by
  have h6375 : Nontrivial TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h6375
theorem fact7PZBQOWXVOUM : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  have _h6376 : Nontrivial TopologyByExample.HewittCondensedRudinArc := condition7NO3ZSTMNGAK
  propLogicGMJ4HBCBUKAO _ _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB factAI2ALXUSCC2Y factX7FUZUWKFKA2 factJN4X4MWFEOY2 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem factTTGAR3ORAWQ4 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB factOOF4PLJ2UV5B («conditional_rule.wedge-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem factH3HHOD635SZS : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB factORRHHQAIFRM7 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem factHEBSZDUR4ICQ : ¬(CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB factN6YDB5JFF6F3 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem factRHUXG2BRQ2M4 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB factAI2ALXUSCC2Y factX7FUZUWKFKA2 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem factQMXWJ67ZS7YG : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogicNQLZIYIIQOQL _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB factUUOFCCKEMPY3 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem factINEEZXL7V3FE : ¬(DiscreteTopology (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB factVMITBZQEYPKI («conditional_rule.wedge-discrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem factTAOLQHANIHFJ : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogicBTI3WTX5LYSO _ _ fact7PZBQOWXVOUM (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))))
theorem factIEYWAPT5GMEZ : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB factNTHYIGWKNN2R factS3X6MGDKJSB5 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem factYKRFBFXYN4LP : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB factWBE63HWBBZ4I («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem factF6FM3A7VCFZA : ¬(NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB factOQNHV74VZXWI («conditional_rule.wedge-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem factAAYQBDFN7XYM : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB fact3PS5L4EKRDUN («conditional_rule.wedge-paracompact» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact2JOZUKXABOQ3 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB fact6F76HTHYIIC6 factRR4H74VQZINM («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem factKVNHDF4JQRFX : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB fact3WW37HATO43M («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact5JZIZTFQOALC : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB factGPZQGY22OWUU factHGBHR3EPUVOQ («conditional_rule.wedge-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem factMBX45J32IPEL : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB factQLGIIFKZUJZI factHGRW7FQQZNUI («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem factTGFEIUH2KSIC : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB factCCP7SKSNWEC2 («conditional_rule.wedge-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem factBN5HIEJPMYJU : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedBernsteinCone) (TopologyByExample.HewittCondensedRudinArc))) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ fact4ZQUYVUCD5QB factNR75HCS3OYNB fact75XF6QYUF6HS («conditional_rule.wedge-zero-dimensional» (X := (TopologyByExample.HewittCondensedBernsteinCone)) (Y := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact5JYAJV5J2UUS : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittTelophase) (TopologyByExample.CofiniteWithDiscreteTail))) :=
  propLogic6GPTSBCZLQNZ _ _ _ _ _ factQDAO4GVISSCO factDDGNIR3UPILR factCC545LIVETYH («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.HewittTelophase)) (Y := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factNZC7IUBGT6RM : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittTelophase) (TopologyByExample.CofiniteWithDiscreteTail))) :=
  propLogicND7UIFLPMVEB _ _ _ _ _ factQDAO4GVISSCO factDDGNIR3UPILR factZ35L5IUFLAWB («conditional_rule.wedge-compact» (X := (TopologyByExample.HewittTelophase)) (Y := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factCXIEDZ6E4LNJ : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittTelophase) (TopologyByExample.CofiniteWithDiscreteTail)) :=
  propLogicRYRCZ6S7WQIX _ _ _ _ _ factQDAO4GVISSCO factDDGNIR3UPILR factXJF2V5VZZYOH factR3X47KFT5MXC («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittTelophase)) (Y := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factJG5FXQFYMQMA : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittTelophase) (TopologyByExample.CofiniteWithDiscreteTail))) :=
  propLogicND7UIFLPMVEB _ _ _ _ _ factQDAO4GVISSCO factDDGNIR3UPILR factW6Z7FHCEIQRF («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittTelophase)) (Y := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factTJMSRTE272PF : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittTelophase) (TopologyByExample.CofiniteWithDiscreteTail)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.HewittTelophase)) (Y := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factJLKFWWFPTGRG : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittTelophase) (TopologyByExample.CofiniteWithDiscreteTail)) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ factQDAO4GVISSCO factDDGNIR3UPILR factZLYQXZ2NJBXE factDT7JAHZZVQ57 («conditional_rule.wedge-locally-arc-connected» (X := (TopologyByExample.HewittTelophase)) (Y := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factTUVTCZUPBEUP : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittTelophase) (TopologyByExample.CofiniteWithDiscreteTail)) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ factQDAO4GVISSCO factDDGNIR3UPILR factG76FZ2O53YFO factD5KDHKX6US7M («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittTelophase)) (Y := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factZB6PGBW7GIQJ : LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittTelophase) (TopologyByExample.CofiniteWithDiscreteTail)) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ factQDAO4GVISSCO factDDGNIR3UPILR factNADJJJHOBIJG factOASLGZ5MHC53 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.HewittTelophase)) (Y := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factGDFKG3IZLXKA : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittTelophase) (TopologyByExample.CofiniteWithDiscreteTail))) :=
  propLogicWLSQJ2RNPE6Z _ _ _ _ _ factQDAO4GVISSCO factDDGNIR3UPILR factPYUNWUGVALDC («conditional_rule.wedge-paracompact» (X := (TopologyByExample.HewittTelophase)) (Y := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factCLUUENDIM6CS : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittTelophase) (TopologyByExample.CofiniteWithDiscreteTail)) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ factQDAO4GVISSCO factDDGNIR3UPILR fact6WJSCN2JE5AF fact3B4TGW6Y7UG5 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittTelophase)) (Y := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factDFYU4PGCPHKA : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittTelophase) (TopologyByExample.CofiniteWithDiscreteTail)) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ factQDAO4GVISSCO factDDGNIR3UPILR factM2CFHBH7EVQC fact5WZ2R2OPVJSZ («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittTelophase)) (Y := (TopologyByExample.CofiniteWithDiscreteTail)))
theorem factUE26ZHWRTREV : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact4OMAANSW3OAS factCJOXJANQZDEZ factWGKSDANLMGOW factVIADF3LNLHQ7 («conditional_rule.wedge-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact3KZ7YYQTK5EA : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogicP5P7ALPFNFJU _ _ _ _ _ fact4OMAANSW3OAS factCJOXJANQZDEZ factTSFMCE7MAMAQ («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact2QSKYARV35BR : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact4OMAANSW3OAS factCJOXJANQZDEZ factO6TREBAM5TBR factBE33MZOEDN6G («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem factNFU5JNJDZ6ET : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact4OMAANSW3OAS factCJOXJANQZDEZ factHC6YSM6DSQLD fact5MEL6ASL6IFQ («conditional_rule.wedge-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem factR2JG6T3TCJH3 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact4OMAANSW3OAS factCJOXJANQZDEZ fact2IA6JFPZ7FDZ factSAITQABEFS72 («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem factQJ4CDQBI6IOF : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact4OMAANSW3OAS factCJOXJANQZDEZ factGBZNOZHAGBHU factGSDSSESWCQ2N («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem factZOBVFLWFZATN : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.wedge-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem factMKN6L3ANRLIS : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic6VE3T535C3BS _ _ _ _ _ fact4OMAANSW3OAS factCJOXJANQZDEZ factUIGN5N52DQY5 fact33L6C7FZZ4U2 («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem factHG2HKEZ4GH6T : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ fact4OMAANSW3OAS factCJOXJANQZDEZ factH3NIB7BW3ZA7 («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact2AI2O254OEDH : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic6VE3T535C3BS _ _ _ _ _ fact4OMAANSW3OAS factCJOXJANQZDEZ factASRQAAJEBGOD factXKF4FCRL6SHV («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem factRW72QHN2KZOI : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogicSKHQXGJ5MYBB _ _ _ _ _ fact4OMAANSW3OAS factCJOXJANQZDEZ factP4I57F5PGAKJ («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem factOYBGWZ5UUBRH : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic6VE3T535C3BS _ _ _ _ _ fact4OMAANSW3OAS factCJOXJANQZDEZ factJJAHMHBDU2H3 factKXOQOOAYBSO4 («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact3IIFDTF34JOL : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ fact4OMAANSW3OAS factCJOXJANQZDEZ factYQVTORCW4FSN («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem factOEHWCE6ZKPF6 : RegularSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic6VE3T535C3BS _ _ _ _ _ fact4OMAANSW3OAS factCJOXJANQZDEZ factSTEML7USLYJU factHDG4QVW25FYL («conditional_rule.wedge-regular» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact576FDTEPZ4WE : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.WarsawCircle)) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact4OMAANSW3OAS factRBWCHZMJBNWN factWGKSDANLMGOW factJO6OOQ5KKPNR («conditional_rule.wedge-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.WarsawCircle)))
theorem factH2JUDXCPM5K2 : CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.WarsawCircle)) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact4OMAANSW3OAS factRBWCHZMJBNWN fact7YDBE7P2X2UL fact7E4CECTIEM7S («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.WarsawCircle)))
theorem fact64TQONF4JE6S : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.WarsawCircle)) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact4OMAANSW3OAS factRBWCHZMJBNWN factO6TREBAM5TBR factWDXD73FBDZGD («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.WarsawCircle)))
theorem factFEC4FDR3YDDJ : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.WarsawCircle)) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact4OMAANSW3OAS factRBWCHZMJBNWN factHC6YSM6DSQLD factFHHHRMQ3MDYR («conditional_rule.wedge-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.WarsawCircle)))
theorem factDIHUHGXXYBWT : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.WarsawCircle)) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact4OMAANSW3OAS factRBWCHZMJBNWN fact2IA6JFPZ7FDZ factSWHPNOLJUO7E («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.WarsawCircle)))
theorem factG6XW5SFRPQVZ : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.WarsawCircle)) :=
  propLogic6QYYBAVIYYYO _ _ _ _ _ fact4OMAANSW3OAS factRBWCHZMJBNWN factGBZNOZHAGBHU fact4ERJ4BBKWJJL («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.WarsawCircle)))
theorem factAV5OF44KHLRU : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.WarsawCircle))) :=
  propLogicSKHQXGJ5MYBB _ _ _ _ _ fact4OMAANSW3OAS factRBWCHZMJBNWN factWTWTFZBQYAJ5 («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.WarsawCircle)))
theorem factIRJ3QXQALJWQ : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.WarsawCircle))) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ fact4OMAANSW3OAS factRBWCHZMJBNWN factH3NIB7BW3ZA7 («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.WarsawCircle)))
theorem factKOGKZGQ5R74T : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.WarsawCircle)) :=
  propLogic6VE3T535C3BS _ _ _ _ _ fact4OMAANSW3OAS factRBWCHZMJBNWN factASRQAAJEBGOD factXGBO6E7ONQZW («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.WarsawCircle)))
theorem factP4JUCOGVOUXC : ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.WarsawCircle)) :=
  propLogic6VE3T535C3BS _ _ _ _ _ fact4OMAANSW3OAS factRBWCHZMJBNWN fact4NBKHHHBMSJW factZGEOAYCL6LLO («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.WarsawCircle)))
theorem factTWTAGWL3SPLI : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.WarsawCircle)) :=
  propLogic6VE3T535C3BS _ _ _ _ _ fact4OMAANSW3OAS factRBWCHZMJBNWN factJJAHMHBDU2H3 factURPVAAIPVYSX («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.WarsawCircle)))
theorem factHTX7GY4GNN5C : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.WarsawCircle))) :=
  propLogicCOMKXTUXAOLK _ _ _ _ _ fact4OMAANSW3OAS factRBWCHZMJBNWN factYQVTORCW4FSN («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.WarsawCircle)))
theorem factBIL3TGSCDSW6 : RegularSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.WarsawCircle)) :=
  propLogic6VE3T535C3BS _ _ _ _ _ fact4OMAANSW3OAS factRBWCHZMJBNWN factSTEML7USLYJU factQTXJMAV4XM6S («conditional_rule.wedge-regular» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.WarsawCircle)))
theorem factB6DVBWWFFKKC : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogicRYRCZ6S7WQIX _ _ _ _ _ factMKWGRFBAH63B factCJOXJANQZDEZ factZT4ON4EY5T3Y factVIADF3LNLHQ7 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem factVQCRGW7CBCTP : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogicRYRCZ6S7WQIX _ _ _ _ _ factMKWGRFBAH63B factCJOXJANQZDEZ factEWGVFVDANIZ7 factBE33MZOEDN6G («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem factJGNY3ZJGBI4Q : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogicRYRCZ6S7WQIX _ _ _ _ _ factMKWGRFBAH63B factCJOXJANQZDEZ factQOI7KYYBEYW2 factSAITQABEFS72 («conditional_rule.wedge-connected» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem factLS5GWM2FBSAU : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem factABVX7TD6FMKY : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ factMKWGRFBAH63B factCJOXJANQZDEZ factP3R64AZ7KJPC factXKF4FCRL6SHV («conditional_rule.wedge-normal» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem factMJTMNF33KTAA : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine)) :=
  propLogicMARAV6SXHC4R _ _ _ _ _ factMKWGRFBAH63B factCJOXJANQZDEZ factZNSIP4V4XE6Q factKXOQOOAYBSO4 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
theorem factJWT3ICS64SZ3 : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤))) (TopologyByExample.LongLine))) :=
  propLogic2ZOTYS5NKFXK _ _ _ _ _ factMKWGRFBAH63B factCJOXJANQZDEZ factY4RXJ26SZK5X («conditional_rule.wedge-t0» (X := (TopologyByExample.OpenExtension (ℕ → (ℝ × WithTopology Bool ⊤)))) (Y := (TopologyByExample.LongLine)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared01
