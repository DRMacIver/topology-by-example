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
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinPlane
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.ConeLexicographicSquare
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.CorkscrewDispersionTreeIrregularLatticeRudin
public import TopologyByExample.Spaces.CorkscrewDispersionTreeNonUrysohnRudin
public import TopologyByExample.Spaces.CorkscrewDispersionTreeRudin
public import TopologyByExample.Spaces.CorkscrewDispersionTreeUnit
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.HewittBernsteinTPD
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.HewittTelophase
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.KModifiedHewittCorkscrew
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.KnasterTychonoffPlankBouquet
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.MisraPart01
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.MixedRay
public import TopologyByExample.Spaces.Mysior
public import TopologyByExample.Spaces.NestedInterval
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcHewittCondensations
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.OverlappingInterval
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RoyLattice
public import TopologyByExample.Spaces.RudinPart01
public import TopologyByExample.Spaces.RudinPart02
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.ScatteredDoubleSolomon
public import TopologyByExample.Spaces.ScatteredOmegaOneInterval
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SierpinskiCircle
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.SolomonCovering
public import TopologyByExample.Spaces.SolomonFamilies
public import TopologyByExample.Spaces.SolomonScattered
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.StationaryGraphQuotients
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasCorkscrew
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.BouquetClassicalProfiles
public import TopologyByExample.Theorems.ButterflyArcs
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactParacompactProfiles
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CozeroMore
public import TopologyByExample.Theorems.CutMore
public import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.DimensionOrigins
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.DoubledCircleArcs
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EmbeddedDoubleLimits
public import TopologyByExample.Theorems.ErdosInfinityFixed
public import TopologyByExample.Theorems.EverywhereDoubledArcs
public import TopologyByExample.Theorems.EverywhereDoubledMetacompact
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
public import TopologyByExample.Theorems.FixedFree
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.FixedOrders
public import TopologyByExample.Theorems.FixedPlanes
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HalfDiscArcs
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HewittSequential
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomogeneousMore
public import TopologyByExample.Theorems.HomotopyMore
public import TopologyByExample.Theorems.HomotopyMoreLong
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteCardinality
public import TopologyByExample.Theorems.IndiscreteFactorArcs
public import TopologyByExample.Theorems.InterlockingMetacompact
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedMore
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LocalMoreMetric
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MoreCompressions
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleLimits
public import TopologyByExample.Theorems.MultipleOriginArcs
public import TopologyByExample.Theorems.MysiorMetacompact
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NoetherianValues
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.OrderMore
public import TopologyByExample.Theorems.OrderMoreUpper
public import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.OriginsMetacompact
public import TopologyByExample.Theorems.OverlappingIntervalArcs
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathlessCone
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialCountablyMetacompact
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RealRayArcs
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.RightRayArcs
public import TopologyByExample.Theorems.SeparableCompression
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
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpecializationPairs
public import TopologyByExample.Theorems.SpecializingArcEndpoints
public import TopologyByExample.Theorems.SquareConeArcs
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TailCompactness
public import TopologyByExample.Theorems.TangentDiscArcs
public import TopologyByExample.Theorems.TriageBatch2Theorems
public import TopologyByExample.Theorems.TriageBatch8Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UpperMetacompactness
public import TopologyByExample.Theorems.UpperPlaneMetacompactExamples
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 00).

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
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared00
open TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Core
theorem factGWOTX2T5WLQL : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
theorem factBALTLGXFICRT : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
theorem fact5SXSCPZXJJ5C : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogicHSOW4744KAQM _ _ factBALTLGXFICRT (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact64QJULCR4NON : ¬(Subsingleton TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ fact5SXSCPZXJJ5C (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem factYQHHRQYIGEQB : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogicYBXLQPAK6EFF _ _ _ factGWOTX2T5WLQL fact64QJULCR4NON (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)))
theorem factZZVARKLDOYBJ : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
theorem factALWHARIXWMZN : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
theorem factIVQHR6TJ2TEY : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ factALWHARIXWMZN (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem factJT6FRAQRXAXB : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogicHSOW4744KAQM _ _ factIVQHR6TJ2TEY (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.AlexandroffSquare)))
theorem factXF4ZGH2DA7LT : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem factSVU3IUWO4PRK : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem factTS4OGCZTRMTS : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare :=
  propLogicB6XQEAJICZUX _ _ _ factZZVARKLDOYBJ factSVU3IUWO4PRK (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact3WN7NYD7M5WB : CompletelyRegularSpace TopologyByExample.AlexandroffSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factTS4OGCZTRMTS (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem factWPNR6GI5GQJW : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic2ONNXVYZFURY _ _ factGWOTX2T5WLQL (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem factWNPUHJW43KAM : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factWPNR6GI5GQJW (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem factGV6X6VKTOLCP : CountablyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2ONNXVYZFURY _ _ factZZVARKLDOYBJ (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem factMRALWW2KRN5K : TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2ONNXVYZFURY _ _ factGV6X6VKTOLCP (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem factSHU2OVAEQPIC : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factMRALWW2KRN5K (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem factZQX6IDYA3CIK : T1Space TopologyByExample.AlexandroffSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factSVU3IUWO4PRK (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionUWRW5NWSTCKU : Nonempty TopologyByExample.AlexandroffSquare := by
  have h28 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  exact h28
theorem fact4FPXWG7XRR4O : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h29 : Nonempty TopologyByExample.AlexandroffSquare := conditionUWRW5NWSTCKU
  propLogicOVQ5B3QYRHE2 _ _ factZQX6IDYA3CIK (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
theorem factA2QEQBUWDNCX : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ factXF4ZGH2DA7LT (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem factWBF3KTLZDNNM : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogicHSOW4744KAQM _ _ factA2QEQBUWDNCX (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem factMPKZZIQ5GLVL : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ factBALTLGXFICRT (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem factHKPXT6V3SCSK : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogicHSOW4744KAQM _ _ factMPKZZIQ5GLVL (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem factADOUX7GZYCCX : NormalSpace TopologyByExample.AlexandroffSquare :=
  propLogicB6XQEAJICZUX _ _ _ factZZVARKLDOYBJ factSVU3IUWO4PRK (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem factTTPIUDJWKC2Z : ParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2ONNXVYZFURY _ _ factZZVARKLDOYBJ (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem factJFTGYO6ZEQFL : WeaklyLocallyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2ONNXVYZFURY _ _ factZZVARKLDOYBJ (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem factEKMWIHYTLCXF : RegularSpace TopologyByExample.AlexandroffSquare :=
  propLogicNA4FZDH3CX7X _ _ _ factSVU3IUWO4PRK factJFTGYO6ZEQFL (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem factFSHEHO4ZJESH : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) :=
  propLogicZZGHTQPGM6GV _ _ _ factGWOTX2T5WLQL fact64QJULCR4NON (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)))
theorem factFS2VL4DH7PRS : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogicCEAWPNL42FWE _ _ _ fact3WN7NYD7M5WB factWBF3KTLZDNNM (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem factG332UYQGEQXY : T0Space TopologyByExample.AlexandroffSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factZQX6IDYA3CIK (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffSquare)))
theorem factPPDSJWS7PQNU : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic35ABAMOZBBM3 _ _ _ factWNPUHJW43KAM fact5SXSCPZXJJ5C (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem factLCSGBLYH6BPN : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogicCEAWPNL42FWE _ _ _ factWPNR6GI5GQJW fact64QJULCR4NON (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)))
theorem factTMZH3H2Q7M4L : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogicBTI3WTX5LYSO _ _ factPPDSJWS7PQNU (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact36D2E5ILO3RR : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic35ABAMOZBBM3 _ _ _ factWNPUHJW43KAM factWBF3KTLZDNNM (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact5Y6K37G4K3FZ : T2Space TopologyByExample.Balogh.Arcs := inferInstance
theorem factLLSHOVNI2S3A : PreconnectedSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem factLAOGLC4EPV7F : LocallyPathConnectedSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem factEOAS4KWOFXIP : TopologyByExample.PathPreconnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogicVXPYTCAQVOBL _ _ _ factLLSHOVNI2S3A factLAOGLC4EPV7F (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem factA5D7GN4TWUR5 : TopologyByExample.ArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogicZ5QG5UVBVFQI _ _ _ fact5Y6K37G4K3FZ factEOAS4KWOFXIP (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem factFM7STKMSS7MT : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Arcs) := TopologyByExample.Balogh.not_countablyMetacompactArcs
theorem factYM3EBMFUUGTO : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogicBTI3WTX5LYSO _ _ factFM7STKMSS7MT (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact2DHHT625GRSU : ¬(SigmaCompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact5Y6K37G4K3FZ factYM3EBMFUUGTO (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem factSU4VYALBAPQL : ¬(CompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogicHSOW4744KAQM _ _ fact2DHHT625GRSU (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Balogh.Arcs)))
theorem factAOO634XKW5WY : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogicBTI3WTX5LYSO _ _ factFM7STKMSS7MT (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem factXOCFMLTXUXOJ : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Arcs) :=
  propLogicBTI3WTX5LYSO _ _ factAOO634XKW5WY (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem factBDMTNIWX6S3I : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogicHSOW4744KAQM _ _ factXOCFMLTXUXOJ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem factKNP6UG4JEE7E : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogicHSOW4744KAQM _ _ factBDMTNIWX6S3I (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Balogh.Arcs)))
theorem factOHVJUJJQJX5X : CompletelyNormalSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem factNGTKPORBXF4K : NormalSpace TopologyByExample.Balogh.Arcs :=
  propLogic2ONNXVYZFURY _ _ factOHVJUJJQJX5X (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact3GU52PH32HTX : T1Space TopologyByExample.Balogh.Arcs :=
  propLogicOVQ5B3QYRHE2 _ _ fact5Y6K37G4K3FZ (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Arcs)))
theorem factAJXERRMLOLI2 : R0Space TopologyByExample.Balogh.Arcs :=
  propLogicOVQ5B3QYRHE2 _ _ fact3GU52PH32HTX (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.Balogh.Arcs)))
theorem factEBCVYD4V4EAS : CompletelyRegularSpace TopologyByExample.Balogh.Arcs :=
  propLogicNA4FZDH3CX7X _ _ _ factNGTKPORBXF4K factAJXERRMLOLI2 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem factFAOMBUDSERQA : ¬(TopologyByExample.FullyT4Space TopologyByExample.Balogh.Arcs) :=
  propLogicBTI3WTX5LYSO _ _ factAOO634XKW5WY (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem factZ3MOTT7I3P43 : ¬(DiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogicHSOW4744KAQM _ _ factFAOMBUDSERQA (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Balogh.Arcs)))
theorem factIEJ2FAOT6JOG : T0Space TopologyByExample.Balogh.Arcs :=
  propLogicOVQ5B3QYRHE2 _ _ fact3GU52PH32HTX (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact5ZUEK2FI5Q7B : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Arcs :=
  propLogicB6XQEAJICZUX _ _ _ factEBCVYD4V4EAS factIEJ2FAOT6JOG (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Arcs)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionU2LUUVAIRORF : Nonempty TopologyByExample.Balogh.Arcs := by
  have h96 : Nonempty TopologyByExample.Balogh.Arcs := inferInstance
  exact h96
theorem factGMDGPGXPQVHP : TopologyByExample.HasClosedPoint TopologyByExample.Balogh.Arcs :=
  have _h97 : Nonempty TopologyByExample.Balogh.Arcs := conditionU2LUUVAIRORF
  propLogicOVQ5B3QYRHE2 _ _ fact3GU52PH32HTX (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact7D4CF3JELLDP : ¬(IndiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogicHSOW4744KAQM _ _ factXOCFMLTXUXOJ (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact3SYZLH6SJUN2 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogicZ5QG5UVBVFQI _ _ _ fact5Y6K37G4K3FZ factLAOGLC4EPV7F (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem factBU6CYJRSYIUM : LocallyConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogicOVQ5B3QYRHE2 _ _ factLAOGLC4EPV7F (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem factITYIOH4JIC5F : ¬(ParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogicBTI3WTX5LYSO _ _ factAOO634XKW5WY (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem factRWZXIAI4DYQG : TopologyByExample.PseudonormalSpace TopologyByExample.Balogh.Arcs :=
  propLogic2ONNXVYZFURY _ _ factNGTKPORBXF4K (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact47E767LFFYRE : RegularSpace TopologyByExample.Balogh.Arcs :=
  propLogicILAKSUV5ZV37 _ _ _ fact3GU52PH32HTX factRWZXIAI4DYQG (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem factQQS6H7LR5S6D : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Arcs) :=
  propLogicHXGCY2TARWSJ _ _ _ fact3SYZLH6SJUN2 factZ3MOTT7I3P43 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem factLJHTLVKXLSB3 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogicCEAWPNL42FWE _ _ _ factEBCVYD4V4EAS fact7D4CF3JELLDP (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact5XAIWVKPL6Y6 : ¬(TotallyDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic35ABAMOZBBM3 _ _ _ factLLSHOVNI2S3A factZ3MOTT7I3P43 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem factYBO2JLI6XCDY : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factLAOGLC4EPV7F factZ3MOTT7I3P43 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact7LTVYH3GHI53 : ¬(TotallySeparatedSpace TopologyByExample.Balogh.Arcs) :=
  propLogicBTI3WTX5LYSO _ _ fact5XAIWVKPL6Y6 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Arcs)))
theorem factMHCRX2PF3VBR : T25Space TopologyByExample.Balogh.Arcs :=
  propLogicIRMZMUXRMMDI _ _ _ factIEJ2FAOT6JOG fact47E767LFFYRE (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Balogh.Arcs)))
theorem factAFK6AVPUIPEE : ¬(ZeroDimensionalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic35ABAMOZBBM3 _ _ _ factBU6CYJRSYIUM factXOCFMLTXUXOJ (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem factBSVN3SDETFZZ : T2Space TopologyByExample.Balogh.Bernstein := inferInstance
theorem factCNYCAINMV3I6 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Bernstein) := TopologyByExample.Balogh.not_countablyMetacompactBernstein
theorem factG2RYXBKB523C : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Balogh.Bernstein) :=
  propLogicBTI3WTX5LYSO _ _ factCNYCAINMV3I6 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factXRVUM76GPMBB : ¬(SigmaCompactSpace TopologyByExample.Balogh.Bernstein) :=
  propLogic4UB2S7LKD7V7 _ _ _ factBSVN3SDETFZZ factG2RYXBKB523C (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Balogh.Bernstein)))
theorem fact5R7AO24EBL3J : ¬(CompactSpace TopologyByExample.Balogh.Bernstein) :=
  propLogicHSOW4744KAQM _ _ factXRVUM76GPMBB (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factYXDO2Z4IMLBM : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Bernstein) :=
  propLogicBTI3WTX5LYSO _ _ factCNYCAINMV3I6 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factF7RMO4LH4UCL : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Bernstein) :=
  propLogicBTI3WTX5LYSO _ _ factYXDO2Z4IMLBM (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factC4VDFTPTDDXS : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Balogh.Bernstein) :=
  propLogicHSOW4744KAQM _ _ factF7RMO4LH4UCL (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factQ6UFROJSLYWX : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Balogh.Bernstein) :=
  propLogicHSOW4744KAQM _ _ factC4VDFTPTDDXS (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factJ5YCAFZWX6BY : CompletelyNormalSpace TopologyByExample.Balogh.Bernstein := inferInstance
theorem factVVKWVKOLEVY5 : NormalSpace TopologyByExample.Balogh.Bernstein :=
  propLogic2ONNXVYZFURY _ _ factJ5YCAFZWX6BY (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factCX727ZGQF5LQ : T1Space TopologyByExample.Balogh.Bernstein :=
  propLogicOVQ5B3QYRHE2 _ _ factBSVN3SDETFZZ (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factMLLFWB22AU5T : R0Space TopologyByExample.Balogh.Bernstein :=
  propLogicOVQ5B3QYRHE2 _ _ factCX727ZGQF5LQ (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factG572RQQXEUTM : CompletelyRegularSpace TopologyByExample.Balogh.Bernstein :=
  propLogicNA4FZDH3CX7X _ _ _ factVVKWVKOLEVY5 factMLLFWB22AU5T (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factBJR3AH77GIS7 : PreconnectedSpace TopologyByExample.Balogh.Bernstein := inferInstance
theorem factIFK2SKFGQFHN : ¬(TopologyByExample.FullyT4Space TopologyByExample.Balogh.Bernstein) :=
  propLogicBTI3WTX5LYSO _ _ factYXDO2Z4IMLBM (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factN54VRBDR3B2E : ¬(DiscreteTopology TopologyByExample.Balogh.Bernstein) :=
  propLogicHSOW4744KAQM _ _ factIFK2SKFGQFHN (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factZ55TGQOCFPIA : T0Space TopologyByExample.Balogh.Bernstein :=
  propLogicOVQ5B3QYRHE2 _ _ factCX727ZGQF5LQ (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factZANYIKTBJIVC : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Bernstein :=
  propLogicB6XQEAJICZUX _ _ _ factG572RQQXEUTM factZ55TGQOCFPIA (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factUS5LJ46MDH32 : ¬(IndiscreteTopology TopologyByExample.Balogh.Bernstein) :=
  propLogicHSOW4744KAQM _ _ factF7RMO4LH4UCL (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factKAQ2HD6OLZOR : LocallyConnectedSpace TopologyByExample.Balogh.Bernstein := inferInstance
theorem factAYFNEBNS5NFI : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Bernstein := inferInstance
theorem factLQ6UJEKJYJ2G : ¬(LocallyPathConnectedSpace TopologyByExample.Balogh.Bernstein) :=
  propLogic7P4VMALEVM6E _ _ _ factAYFNEBNS5NFI factN54VRBDR3B2E (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Balogh.Bernstein)))
theorem fact45YY6M4CGCEO : ¬(ParacompactSpace TopologyByExample.Balogh.Bernstein) :=
  propLogicBTI3WTX5LYSO _ _ factYXDO2Z4IMLBM (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factK7RJGDVTIO36 : ¬(Subsingleton TopologyByExample.Balogh.Bernstein) :=
  propLogicBTI3WTX5LYSO _ _ factN54VRBDR3B2E (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factQEL2EBSU5YVQ : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Balogh.Bernstein) :=
  propLogicNDFIW4KYMVYV _ _ _ factAYFNEBNS5NFI factK7RJGDVTIO36 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factRDVZRNTCWP3W : TopologyByExample.PseudonormalSpace TopologyByExample.Balogh.Bernstein :=
  propLogic2ONNXVYZFURY _ _ factVVKWVKOLEVY5 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.Balogh.Bernstein)))
theorem fact27XURI5WJPNU : RegularSpace TopologyByExample.Balogh.Bernstein :=
  propLogicILAKSUV5ZV37 _ _ _ factCX727ZGQF5LQ factRDVZRNTCWP3W (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.Balogh.Bernstein)))
theorem fact3HIICGWYSTGL : ¬(TotallyDisconnectedSpace TopologyByExample.Balogh.Bernstein) :=
  propLogic35ABAMOZBBM3 _ _ _ factBJR3AH77GIS7 factN54VRBDR3B2E (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factD5R4NZLNTXKY : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Bernstein) :=
  propLogicPO62FX7M2V75 _ _ _ factCX727ZGQF5LQ fact3HIICGWYSTGL (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factJMUBNEKIVZNA : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Balogh.Bernstein) :=
  propLogicCEAWPNL42FWE _ _ _ factG572RQQXEUTM factUS5LJ46MDH32 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Balogh.Bernstein)))
theorem fact4CR6EYG6BUBH : ¬(TotallySeparatedSpace TopologyByExample.Balogh.Bernstein) :=
  propLogicBTI3WTX5LYSO _ _ fact3HIICGWYSTGL (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factF34W4N67RZZP : T25Space TopologyByExample.Balogh.Bernstein :=
  propLogicIRMZMUXRMMDI _ _ _ factZ55TGQOCFPIA fact27XURI5WJPNU (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factA3FQBBXESMYN : ¬(ZeroDimensionalSpace TopologyByExample.Balogh.Bernstein) :=
  propLogic35ABAMOZBBM3 _ _ _ factKAQ2HD6OLZOR factF7RMO4LH4UCL (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Bernstein)))
theorem factQ7Z44NMPYFCR : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.totally_path_disconnected
theorem fact67MSQ53X66M2 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.BernsteinPlane.carrier)) := TopologyByExample.BernsteinPlane.not_secondCategory
theorem factR5KKY3Z5TQE6 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogicHSOW4744KAQM _ _ fact67MSQ53X66M2 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.BernsteinPlane.carrier)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAXJILUZF76VQ : Nonempty TopologyByExample.BernsteinPlane.carrier := by
  have h186 : Nonempty TopologyByExample.BernsteinPlane.carrier := inferInstance
  exact h186
theorem factWLPHYQY5GXLO : ¬(Subsingleton TopologyByExample.BernsteinPlane.carrier) :=
  have _h187 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicBTI3WTX5LYSO _ _ factR5KKY3Z5TQE6 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factHKTRFRU6GXUX : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicNDFIW4KYMVYV _ _ _ factQ7Z44NMPYFCR factWLPHYQY5GXLO (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factG2PCQ4J3ANTC : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicHSOW4744KAQM _ _ factHKTRFRU6GXUX (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factBDKKH5J6GG3Y : ¬(BaireSpace TopologyByExample.BernsteinPlane.carrier) :=
  have _h192 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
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
theorem fact6GZJ2H37YIHQ : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2ONNXVYZFURY _ _ factJ7AMIY3EKXLJ (fun _ ↦ «conditional_rule.metrizable-implies-pseudometrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factPN4GVTOJICVD : TopologyByExample.EmbedsInWGroup TopologyByExample.BernsteinPlane.carrier :=
  propLogicOVQ5B3QYRHE2 _ _ fact6GZJ2H37YIHQ (fun _ ↦ «conditional_rule.pseudometrizable-implies-embeds-in-w-group» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factCHFNA3J6BU5G : CompletelyRegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogicOVQ5B3QYRHE2 _ _ factPN4GVTOJICVD (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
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
theorem factVS6UWPGTFHEM : TopologyByExample.SubmetrizableSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2ONNXVYZFURY _ _ factJ7AMIY3EKXLJ (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factZ7OZT5LLOJAR : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogicOVQ5B3QYRHE2 _ _ factVS6UWPGTFHEM (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact3WJ46HXVYGNJ : T1Space TopologyByExample.BernsteinPlane.carrier :=
  propLogicOVQ5B3QYRHE2 _ _ factQ7Z44NMPYFCR (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factWLXEYVK4DA6V : TopologyByExample.HasClosedPoint TopologyByExample.BernsteinPlane.carrier :=
  have _h223 : Nonempty TopologyByExample.BernsteinPlane.carrier := conditionAXJILUZF76VQ
  propLogicOVQ5B3QYRHE2 _ _ fact3WJ46HXVYGNJ (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factXB7Y6HKM3RPT : T0Space TopologyByExample.BernsteinPlane.carrier :=
  propLogicOVQ5B3QYRHE2 _ _ fact3WJ46HXVYGNJ (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact6AVYWI3SI6JE : ParacompactSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2ONNXVYZFURY _ _ factJ7AMIY3EKXLJ (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2KTB4E23L2H2 : T2Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2ONNXVYZFURY _ _ factJ7AMIY3EKXLJ (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factNO6NOUCW5437 : NormalSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogicNA4FZDH3CX7X _ _ _ fact6AVYWI3SI6JE fact2KTB4E23L2H2 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factQPWFS6TDLV5P : LocallyConnectedSpace TopologyByExample.BernsteinPlane.carrier := TopologyByExample.BernsteinPlane.locallyConnectedSpace
theorem factLHLMEXMXEHFS : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BernsteinPlane.carrier) :=
  propLogicSRQQGW6NDREH _ _ _ _ _ factXB7Y6HKM3RPT factNO6NOUCW5437 factQPWFS6TDLV5P factI6N23D3UZUDS (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factRM4GPHGDS4EI : ¬(IndiscreteTopology TopologyByExample.BernsteinPlane.carrier) :=
  propLogicBTI3WTX5LYSO _ _ factRWZCM33Q5576 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact6Q55BFPMECK2 : ¬(LocallyPathConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic7P4VMALEVM6E _ _ _ factQ7Z44NMPYFCR factRJELNKDVZ2P2 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factTW2773A34WSF : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicHSOW4744KAQM _ _ fact6Q55BFPMECK2 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact45S75IB3YYK7 : ¬(LocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicQ2XM2R4GORBT _ _ _ _ factVFK7HK4TNUO2 factJ7AMIY3EKXLJ factGMMZVP53KWBM (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factXBXGF4IKLTHN : RegularSpace TopologyByExample.BernsteinPlane.carrier :=
  propLogic2ONNXVYZFURY _ _ factJ7AMIY3EKXLJ (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact2JCILIZQQ5GJ : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicYBXLQPAK6EFF _ _ _ factZ7OZT5LLOJAR factWLPHYQY5GXLO (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factEFIHA2N2RJ5Y : ¬(TotallyDisconnectedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic35ABAMOZBBM3 _ _ _ factVFK7HK4TNUO2 factRJELNKDVZ2P2 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factBFBRRQB7US6O : ¬(TotallySeparatedSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicBTI3WTX5LYSO _ _ factEFIHA2N2RJ5Y (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factLG56B4ZCA63G : T25Space TopologyByExample.BernsteinPlane.carrier :=
  propLogic2ONNXVYZFURY _ _ factZ7OZT5LLOJAR (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact7ECBEVBS7LGQ : ¬(WeaklyLocallyCompactSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogicHXGCY2TARWSJ _ _ _ factXBXGF4IKLTHN fact45S75IB3YYK7 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factUSJPQE66WSGI : ¬(ZeroDimensionalSpace TopologyByExample.BernsteinPlane.carrier) :=
  propLogic35ABAMOZBBM3 _ _ _ factVFK7HK4TNUO2 factRM4GPHGDS4EI (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factNSYRNXXYU6TG : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.totallyPathDisconnectedSpace
theorem factUXVPN7IOC3LT : ¬(ParacompactSpace TopologyByExample.BingHBernsteinSpace) := TopologyByExample.BingHBernsteinSpace.not_paracompactSpace
theorem factR24SIEIID4IT : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factUXVPN7IOC3LT (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact42RNPNSC6HGS : ¬(DiscreteTopology TopologyByExample.BingHBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factR24SIEIID4IT (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factQAJI4QHOAQPU : ¬(Subsingleton TopologyByExample.BingHBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ fact42RNPNSC6HGS (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factE77HRVWZZSH3 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicNDFIW4KYMVYV _ _ _ factNSYRNXXYU6TG factQAJI4QHOAQPU (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factL5D4URFTI5Y3 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factE77HRVWZZSH3 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factG64YANNQ57TE : ¬(CompactSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factUXVPN7IOC3LT (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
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
theorem factJPUA3BQHRGK2 : T2Space TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.t2Space
theorem factF7MTRRPMDFW7 : T1Space TopologyByExample.BingHBernsteinSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factJPUA3BQHRGK2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factGAHJTRFYCDL3 : T0Space TopologyByExample.BingHBernsteinSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factF7MTRRPMDFW7 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factJLHMIDMJIWC6 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BingHBernsteinSpace :=
  propLogicB6XQEAJICZUX _ _ _ fact5CKG57WYGEQJ factGAHJTRFYCDL3 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.BingHBernsteinSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionA2KTPI6YZYOZ : Nonempty TopologyByExample.BingHBernsteinSpace := by
  have h290 : Nonempty TopologyByExample.BingHBernsteinSpace := inferInstance
  exact h290
theorem fact4H2FQ5KGCQMP : TopologyByExample.HasClosedPoint TopologyByExample.BingHBernsteinSpace :=
  have _h291 : Nonempty TopologyByExample.BingHBernsteinSpace := conditionA2KTPI6YZYOZ
  propLogicOVQ5B3QYRHE2 _ _ factF7MTRRPMDFW7 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factWIQBXNCCLGPZ : LocallyConnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.locallyConnectedSpace
theorem fact3QADXKWAHMAH : ¬(LocallyPathConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic7P4VMALEVM6E _ _ _ factNSYRNXXYU6TG fact42RNPNSC6HGS (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factHFTIV56ZGTVY : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BingHBernsteinSpace) :=
  propLogicPO62FX7M2V75 _ _ _ factWIQBXNCCLGPZ fact3QADXKWAHMAH (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factJWKPJMA3OG5W : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ fact3QADXKWAHMAH (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact5MAQRCXGNS6B : RegularSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic2ONNXVYZFURY _ _ fact5CKG57WYGEQJ (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factVOKDAMQTUGV3 : ¬(TotallyDisconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic35ABAMOZBBM3 _ _ _ fact5TN47QZXYCIP fact42RNPNSC6HGS (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact3Q56EHXBNJRK : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicPO62FX7M2V75 _ _ _ factF7MTRRPMDFW7 factVOKDAMQTUGV3 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact6V3NHZEJTAQO : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact4H2FQ5KGCQMP factG64YANNQ57TE (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factIMRY5PUXIMAX : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicZZGHTQPGM6GV _ _ _ fact6MR7Z3FUZAEK fact6V3NHZEJTAQO (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factUJ2QIVQABH5I : ¬(TotallySeparatedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factVOKDAMQTUGV3 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factROY45OA676BJ : T25Space TopologyByExample.BingHBernsteinSpace :=
  propLogic2ONNXVYZFURY _ _ factJLHMIDMJIWC6 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact52ITFWZ5EYAK : ¬(ZeroDimensionalSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic35ABAMOZBBM3 _ _ _ factWIQBXNCCLGPZ factUXVPN7IOC3LT (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem factW2PH4ZJD7WLT : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem factDGXXVQAFOUWL : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem factBZL7VK3UJISO : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem factAYBVCXRLCV5G : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly :=
  propLogicGQN2SFQFXR6C _ _ _ _ factW2PH4ZJD7WLT factDGXXVQAFOUWL factBZL7VK3UJISO (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.Butterfly)))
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
theorem factDDDWRI2MAQ7F : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogicOVQ5B3QYRHE2 _ _ factPUCIBE7LVRUF (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem factBZPNQBAYAAN6 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Butterfly :=
  propLogicOVQ5B3QYRHE2 _ _ factDDDWRI2MAQ7F (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Butterfly)))
theorem factXPPZ42CRFHZC : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogicHSOW4744KAQM _ _ factFUHVQ2RUMVNP (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem factXBPTLGDLW4D4 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_fixedPointProperty
theorem factAEIPU23366BK : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem factCKPMBN6MENFD : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogicOVQ5B3QYRHE2 _ _ factAEIPU23366BK (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem factDEKPQ2EEMMUY : IsGδ (Set.diagonal TopologyByExample.Butterfly) :=
  propLogicOVQ5B3QYRHE2 _ _ factAEIPU23366BK (fun _ ↦ «conditional_rule.submetrizable-implies-gdelta-diagonal» (X := (TopologyByExample.Butterfly)))
theorem factZDAOYANFMAGA : ∀ x : TopologyByExample.Butterfly, IsGδ ({x} : Set TopologyByExample.Butterfly) :=
  propLogic2ONNXVYZFURY _ _ factDEKPQ2EEMMUY (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (TopologyByExample.Butterfly)) (h1 := h1))
theorem factXTOIAKHZ2NY7 : T1Space TopologyByExample.Butterfly :=
  propLogic2ONNXVYZFURY _ _ factZDAOYANFMAGA (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.Butterfly)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionG3ZI6RIOFGBQ : Nonempty TopologyByExample.Butterfly := by
  have h352 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h352
theorem factZRTYWPT4ENST : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h353 : Nonempty TopologyByExample.Butterfly := conditionG3ZI6RIOFGBQ
  propLogicOVQ5B3QYRHE2 _ _ factXTOIAKHZ2NY7 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem factLZ7UCDLKWXW5 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogicHSOW4744KAQM _ _ factXBB4EBBFIOOK (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem factFTIGR7SNYY5O : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic2ONNXVYZFURY _ _ factBZL7VK3UJISO (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem factM22S6ET4EPWQ : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogicOVQ5B3QYRHE2 _ _ factFTIGR7SNYY5O (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem factP6SKXIVM6JZX : ParacompactSpace TopologyByExample.Butterfly :=
  propLogicILAKSUV5ZV37 _ _ _ factW2PH4ZJD7WLT factXKJVKFZPFPTW (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact567SOCX7V5VP : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Butterfly) :=
  propLogicHXGCY2TARWSJ _ _ _ factBZL7VK3UJISO factXPPZ42CRFHZC (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem factF7UNXCRAEPFE : ¬(Subsingleton TopologyByExample.Butterfly) :=
  have _h367 : Nonempty TopologyByExample.Butterfly := conditionG3ZI6RIOFGBQ
  propLogicBTI3WTX5LYSO _ _ factXBPTLGDLW4D4 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.Butterfly)))
theorem factLZYP33HEF4VX : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Butterfly) :=
  propLogicYBXLQPAK6EFF _ _ _ factCKPMBN6MENFD factF7UNXCRAEPFE (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.Butterfly)))
theorem factKJQBUSDGRT7B : T0Space TopologyByExample.Butterfly :=
  propLogicOVQ5B3QYRHE2 _ _ factXTOIAKHZ2NY7 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact72DV7ROEVUIY : T25Space TopologyByExample.Butterfly :=
  propLogic2ONNXVYZFURY _ _ factCKPMBN6MENFD (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem factYWWODTCI6OMP : T2Space TopologyByExample.Butterfly :=
  propLogicOVQ5B3QYRHE2 _ _ fact72DV7ROEVUIY (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact3KHFBHS57ILA : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic35ABAMOZBBM3 _ _ _ factP23G7NMDQMBW factXPPZ42CRFHZC (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem factGY4NVJ3LVX5C : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factFTIGR7SNYY5O factXPPZ42CRFHZC (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem factSH2AMB5OHISP : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogicBTI3WTX5LYSO _ _ fact3KHFBHS57ILA (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact4ZNRWS5RNQJC : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic35ABAMOZBBM3 _ _ _ factP23G7NMDQMBW factLZ7UCDLKWXW5 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact7MBE5QM3AHDX : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact6GFQAZL5XJ4F : ¬(Subsingleton Bool) :=
  have h390 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h390
  (by
    let X := Bool
    let h_nontrivial := h390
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
  have h398 : Finite Bool := inferInstance
  let : Finite Bool := h398
  (by
    let X := Bool
    let h_finite := h398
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
    have h402 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h401 : CompletelyNormalSpace (ℕ → Bool) := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact5RWTF7NYENFW h402
    exact h401
theorem factMCX7EKVT3VTI : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem factDS4YYQHAFCZ4 : CompletelyRegularSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factMCX7EKVT3VTI (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem factHCWSIMUOQCU3 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factDS4YYQHAFCZ4 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem factR65YE3TFKFCS : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogicNKU4AAMQSKQG _ _ factL2AEPAGEGLDJ («conditional_rule.countable-power-connected» (X := (Bool)))
theorem factJXEEW7UBX7C3 : CountablyCompactSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factD66FVHDWD7OV (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (ℕ → Bool)))
theorem factH2QKYGLQH4PR : SigmaCompactSpace (ℕ → Bool) :=
  propLogicLDO37SWA2XSL _ _ factDQORMFDCDOSA («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem factGV3FNNNYAAQM : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem factLKYBW25C66W2 : T2Space Bool :=
  propLogic2ONNXVYZFURY _ _ factGV3FNNNYAAQM (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem factE6LKLEVN3DST : T2Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factLKYBW25C66W2 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem factQ2W5HPZH3A7L : TopologyByExample.MetacompactSpace (ℕ → Bool) :=
  propLogicNA4FZDH3CX7X _ _ _ factH2QKYGLQH4PR factE6LKLEVN3DST (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℕ → Bool)))
theorem factJDDK76TSEECG : TopologyByExample.CountablyMetacompactSpace (ℕ → Bool) :=
  propLogicOVQ5B3QYRHE2 _ _ factQ2W5HPZH3A7L (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℕ → Bool)))
theorem factM6MNJHGZ2VKI : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ fact6GFQAZL5XJ4F («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem factUALHLJXZ5F6V : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem factXPUREMU64WBM : SecondCountableTopology Bool :=
  propLogic2ONNXVYZFURY _ _ factUALHLJXZ5F6V (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem factFTT4A2X52POO : FirstCountableTopology Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factXPUREMU64WBM (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem factRNSTAMWE3J3H : FirstCountableTopology (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factFTT4A2X52POO («conditional_rule.countable-power-first-countable» (X := (Bool)))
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
  have h444 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h444
  have h443 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h444
    exact (inferInstance))
  exact h443
theorem factZQOP36VYUMGQ : TopologyByExample.HasClosedPoint Bool :=
  have _h445 : Nonempty Bool := conditionQJK7PO5FHGKX
  propLogic2ONNXVYZFURY _ _ factMX62HSGNC5J5 (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (Bool)))
theorem factZK7LVUQ5S7B4 : TopologyByExample.HasClosedPoint (ℕ → Bool) :=
  propLogicDA662PRTXB2T _ _ factZQOP36VYUMGQ («conditional_rule.countable-power-has-closed-point» (X := (Bool)))
theorem factA7LBHETMLOHO : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic5Q76PBUOZFX5 _ _ _ fact7SIMYLZ75VH3 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem factCFNBOC3V2P7C : ¬(TopologyByExample.HereditarilyConnectedSpace (ℕ → Bool)) :=
  propLogicHSOW4744KAQM _ _ factA7LBHETMLOHO (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem fact765IYOYNNYQW : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ → Bool)) :=
  propLogicHSOW4744KAQM _ _ factA7LBHETMLOHO (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ → Bool)))
theorem factZ66TQWN3CUB6 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogicT2NUDEUJ2DD7 _ _ _ factL2AEPAGEGLDJ («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem factIFD54UPLY4ZX : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factGV3FNNNYAAQM («conditional_rule.countable-power-metrizable» (X := (Bool)))
theorem factXNM7LL7QHMSJ : NormalSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factKSLWHEGVZ7VW (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℕ → Bool)))
theorem factXSYAB4HRCRN2 : ParacompactSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factIFD54UPLY4ZX (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ → Bool)))
theorem factSEXNYPKEYQX6 : PerfectlyNormalSpace (ℕ → Bool) :=
  propLogic2ONNXVYZFURY _ _ factIFD54UPLY4ZX (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → Bool)))
theorem factIMZZWLN3YTDU : RegularSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factDS4YYQHAFCZ4 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem factXV67EOTIOSKM : RegularSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factIMZZWLN3YTDU («conditional_rule.countable-power-regular» (X := (Bool)))
theorem factNNXT7O6VL4F6 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogicQVVFWS6YJUX6 _ _ fact6GFQAZL5XJ4F («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem factBT7MKTLRPNFQ : SecondCountableTopology (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factXPUREMU64WBM («conditional_rule.countable-power-second-countable» (X := (Bool)))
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
theorem factXVIM4DI57N57 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ factHLFWBCIC7ETO («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact7FWQUQD7OHUV : ¬(TopologyByExample.UltraconnectedSpace Bool) :=
  propLogicBTI3WTX5LYSO _ _ fact7SIMYLZ75VH3 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Bool)))
theorem factCC5R2K3KTZJT : ¬(TopologyByExample.UltraconnectedSpace (ℕ → Bool)) :=
  propLogicNKU4AAMQSKQG _ _ fact7FWQUQD7OHUV («conditional_rule.countable-power-ultraconnected» (X := (Bool)))
theorem fact5GNFW7FPOP5F : T25Space Bool :=
  propLogic2ONNXVYZFURY _ _ factHLFWBCIC7ETO (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact2UJKRZMVATKI : T25Space (ℕ → Bool) :=
  propLogic4PMWLDHUWOJX _ _ fact5GNFW7FPOP5F («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem factXXVY6XWCLAQY : TopologyByExample.ArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.arcConnectedSpace_circle
theorem factG65EKWXT2P5V : ¬(TopologyByExample.ClosedRetracts TopologyByExample.CircleTwoOrigins) := TopologyByExample.WithOrigins.not_closedRetracts
theorem factFSVWVKBW24OX : CompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.compactSpace
theorem factCSTBAFYTXKMW : ¬(PrespectralSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_not_prespectralSpace
theorem factEGVO7QFPXGGY : ¬(T2Space TopologyByExample.CircleTwoOrigins) :=
  propLogicBTI3WTX5LYSO _ _ factG65EKWXT2P5V (fun _ ↦ «conditional_rule.t2-implies-closed-retracts» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factZFYJVUZMFUVR : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CircleTwoOrigins) :=
  propLogicHSOW4744KAQM _ _ factEGVO7QFPXGGY (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact4S3N2OZVR7IF : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CircleTwoOrigins) :=
  propLogicHSOW4744KAQM _ _ factZFYJVUZMFUVR (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factF6VOGMAIGIKN : T1Space TopologyByExample.CircleTwoOrigins := TopologyByExample.CircleTwoOrigins.t1Space
theorem factRBOKF65QOTMJ : ¬(TopologyByExample.SemiregularSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_semiregularSpace
theorem fact54ZH4OMWZ4BE : ¬(RegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogicHSOW4744KAQM _ _ factRBOKF65QOTMJ (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factINNEE4SP2LJD : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogicNDFIW4KYMVYV _ _ _ factF6VOGMAIGIKN fact54ZH4OMWZ4BE (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factE2QRBJRPQTPU : ¬(NormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogicHSOW4744KAQM _ _ factINNEE4SP2LJD (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factFDSBJ55WDIVK : ¬(CompletelyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogicHSOW4744KAQM _ _ factE2QRBJRPQTPU (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factG7KO5V2ANABC : ¬(CompletelyRegularSpace TopologyByExample.CircleTwoOrigins) :=
  propLogicHSOW4744KAQM _ _ fact54ZH4OMWZ4BE (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factRA5IEULF77S7 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2ONNXVYZFURY _ _ factXXVY6XWCLAQY (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factF4Z6WAV22EPU : PreconnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogicOVQ5B3QYRHE2 _ _ factRA5IEULF77S7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factEEUCUJ3YL2PQ : CountablyCompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2ONNXVYZFURY _ _ factFSVWVKBW24OX (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factNLJXEH7HK4ZK : TopologyByExample.CountablyParacompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2ONNXVYZFURY _ _ factEEUCUJ3YL2PQ (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factWJWSYL7AU7KY : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogicOVQ5B3QYRHE2 _ _ factNLJXEH7HK4ZK (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factOXWGBOLST3SC : LocallyCompactSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.DomainTheorySeedValues.circleTwoOrigins_locallyCompactSpace
theorem factPZOJI6UOYGO7 : ¬(ZeroDimensionalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factOXWGBOLST3SC factCSTBAFYTXKMW (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact73LLWXYVSBZK : ¬(DiscreteTopology TopologyByExample.CircleTwoOrigins) :=
  propLogicHSOW4744KAQM _ _ factPZOJI6UOYGO7 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factQYVG7DH2WUCV : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_fixedPointProperty
theorem factYDM6HTVO7E6S : ¬(T25Space TopologyByExample.CircleTwoOrigins) :=
  propLogicBTI3WTX5LYSO _ _ factEGVO7QFPXGGY (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factPBTLJFN6P7LN : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CircleTwoOrigins) :=
  propLogicHSOW4744KAQM _ _ factYDM6HTVO7E6S (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factKNHS6QLT2BI4 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CircleTwoOrigins) := TopologyByExample.CircleTwoOrigins.not_stronglyConnectedSpace
theorem fact43JWCZC45A5F : ¬(PreirreducibleSpace TopologyByExample.CircleTwoOrigins) :=
  propLogicHSOW4744KAQM _ _ factKNHS6QLT2BI4 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factLLYEMRMRWFS5 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogicBTI3WTX5LYSO _ _ factKNHS6QLT2BI4 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factSFCOUZB64QGY : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CircleTwoOrigins) :=
  propLogicRNB542FS6ZTL _ _ _ _ factRA5IEULF77S7 fact43JWCZC45A5F factLLYEMRMRWFS5 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CircleTwoOrigins)) (h3 := h3))
theorem factNX7GRRTQRS6W : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CircleTwoOrigins := TopologyByExample.WithOrigins.locallyArcConnectedSpace
theorem factYS34LINCOSRH : LocallyPathConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2ONNXVYZFURY _ _ factNX7GRRTQRS6W (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factBNPH2MGZY2AR : LocallyConnectedSpace TopologyByExample.CircleTwoOrigins :=
  propLogicOVQ5B3QYRHE2 _ _ factYS34LINCOSRH (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factWUZ7NDQVTGFY : ParacompactSpace TopologyByExample.CircleTwoOrigins :=
  propLogic2ONNXVYZFURY _ _ factFSVWVKBW24OX (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factZXYNXKTDOX3S : ¬(PerfectlyNormalSpace TopologyByExample.CircleTwoOrigins) :=
  propLogicBTI3WTX5LYSO _ _ factFDSBJ55WDIVK (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CircleTwoOrigins)))
theorem fact7N55YWVLZTWX : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CircleTwoOrigins) :=
  propLogicZZGHTQPGM6GV _ _ _ factRA5IEULF77S7 factKNHS6QLT2BI4 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.CircleTwoOrigins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition6G557BOJIQMU : Nonempty TopologyByExample.CircleTwoOrigins := by
  have h559 : Nonempty TopologyByExample.CircleTwoOrigins := inferInstance
  exact h559
theorem factRRAVZLEEFMRE : ¬(Subsingleton TopologyByExample.CircleTwoOrigins) :=
  have _h560 : Nonempty TopologyByExample.CircleTwoOrigins := condition6G557BOJIQMU
  propLogicBTI3WTX5LYSO _ _ factQYVG7DH2WUCV (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factB6MLD3WAODCX : T0Space TopologyByExample.CircleTwoOrigins :=
  propLogicOVQ5B3QYRHE2 _ _ factF6VOGMAIGIKN (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factNGVIRPUMDAGC : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogicCEAWPNL42FWE _ _ _ factRA5IEULF77S7 factRRAVZLEEFMRE (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factZFRGVFFI6MKV : ¬(TotallyDisconnectedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogicHSOW4744KAQM _ _ factNGVIRPUMDAGC (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factPJ7LBMZQEYRM : ¬(TotallySeparatedSpace TopologyByExample.CircleTwoOrigins) :=
  propLogicBTI3WTX5LYSO _ _ factEGVO7QFPXGGY (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CircleTwoOrigins)))
theorem factMXNLYCEOGOBY : CompactSpace (TopologyByExample.ClosedExtension (ℕ → Bool)) :=
  propLogicKYWSBY647C7G _ _ factD66FVHDWD7OV («conditional_rule.closed-extension-compact» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition2KHXQHFEUXUJ : Nonempty (ℕ → Bool) := by
  have h575 : Nonempty (ℕ → Bool) := inferInstance
  exact h575
theorem factQGWDHFRBQ35H : ¬(T2Space (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  have _h576 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (ℕ → Bool)))
theorem factMVOJW23PKOVR : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  propLogicHSOW4744KAQM _ _ factQGWDHFRBQ35H (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (ℕ → Bool))))
theorem factMTNG2EDUIWN3 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  propLogicHSOW4744KAQM _ _ factMVOJW23PKOVR (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedExtension (ℕ → Bool))))
theorem factXDZ3D4XB4GCA : PreirreducibleSpace (TopologyByExample.ClosedExtension (ℕ → Bool)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-hyperconnected» (X := (ℕ → Bool)))
theorem fact6UEHZMRRGKVW : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  propLogic65OWCPMFE6TS _ _ factCFNBOC3V2P7C («conditional_rule.closed-extension-hereditarily-connected» (X := (ℕ → Bool)))
theorem factXXOSZJWDJ2HT : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  propLogicNDFIW4KYMVYV _ _ _ factXDZ3D4XB4GCA fact6UEHZMRRGKVW (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (ℕ → Bool))))
theorem fact7EBIZLJRIXNK : ¬(RegularSpace (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  have _h588 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-regular» (X := (ℕ → Bool)))
theorem factXGFPENQSRLOX : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  propLogicHSOW4744KAQM _ _ fact7EBIZLJRIXNK (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (ℕ → Bool))))
theorem factP6R3KEIP6XOD : CountablyCompactSpace (TopologyByExample.ClosedExtension (ℕ → Bool)) :=
  propLogicKYWSBY647C7G _ _ factJXEEW7UBX7C3 («conditional_rule.closed-extension-countably-compact» (X := (ℕ → Bool)))
theorem fact5UCOGQ3EKHL6 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension (ℕ → Bool)) :=
  propLogic2ONNXVYZFURY _ _ factP6R3KEIP6XOD (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ClosedExtension (ℕ → Bool))))
theorem factR4POOUSPDZZL : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (ℕ → Bool)) :=
  propLogicOVQ5B3QYRHE2 _ _ fact5UCOGQ3EKHL6 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ClosedExtension (ℕ → Bool))))
theorem factOLHT7OSH5B36 : ¬(T25Space (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  propLogicBTI3WTX5LYSO _ _ factQGWDHFRBQ35H (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (ℕ → Bool))))
theorem factLCSC2LL7OCLR : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  propLogicHSOW4744KAQM _ _ factOLHT7OSH5B36 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ClosedExtension (ℕ → Bool))))
theorem factUPBJ2YHK2CHO : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (ℕ → Bool)) :=
  propLogicOVQ5B3QYRHE2 _ _ factZK7LVUQ5S7B4 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (ℕ → Bool)))
theorem factTS7CKDSJUXEX : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (ℕ → Bool)) :=
  propLogic2ONNXVYZFURY _ _ factXDZ3D4XB4GCA (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (ℕ → Bool))))
theorem factLLSYQI6GUZJX : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  propLogic65OWCPMFE6TS _ _ factCC5R2K3KTZJT («conditional_rule.closed-extension-ultraconnected» (X := (ℕ → Bool)))
theorem factVXZPTE4XRLWV : ¬(NormalSpace (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  propLogicPO62FX7M2V75 _ _ _ factTS7CKDSJUXEX factLLSYQI6GUZJX (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (ℕ → Bool))))
theorem factT4DQA6VQMB63 : ParacompactSpace (TopologyByExample.ClosedExtension (ℕ → Bool)) :=
  propLogic2ONNXVYZFURY _ _ factMXNLYCEOGOBY (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ClosedExtension (ℕ → Bool))))
theorem fact3XPRDF6YNIZ3 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  have _h612 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (ℕ → Bool)))
theorem factN7O7A5M7J6DB : T0Space (TopologyByExample.ClosedExtension (ℕ → Bool)) :=
  propLogicKYWSBY647C7G _ _ factXKCA2SNCBRKI («conditional_rule.closed-extension-t0» (X := (ℕ → Bool)))
theorem factHJEIZGPXYSCF : ¬(T1Space (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  have _h617 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (ℕ → Bool)))
theorem factTJYPX2DKSYWL : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  have _h620 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (ℕ → Bool)))
theorem factA62H75CPC7IH : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  propLogicBTI3WTX5LYSO _ _ factHJEIZGPXYSCF (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ClosedExtension (ℕ → Bool))))
theorem factNO7TQ36Q6YXN : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  have _h625 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-totally-separated» (X := (ℕ → Bool)))
theorem factTJ4HH7FTIPNS : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℕ → Bool))) :=
  have _h628 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionZ7ONIPTEDSQT : Nonempty TopologyByExample.LongLine := by
  have h631 : Nonempty TopologyByExample.LongLine := inferInstance
  exact h631
theorem factHJIF5LNAWAMU : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h632 : Nonempty TopologyByExample.LongLine := conditionZ7ONIPTEDSQT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-arc-connected» (X := (TopologyByExample.LongLine)))
theorem factTSFMCE7MAMAQ : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact72HZVOJRXEQQ : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic65OWCPMFE6TS _ _ factTSFMCE7MAMAQ («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongLine)))
theorem factVSPLIXOSF7EJ : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h639 : Nonempty TopologyByExample.LongLine := conditionZ7ONIPTEDSQT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongLine)))
theorem factOHPINLKKTGMH : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogicHSOW4744KAQM _ _ factVSPLIXOSF7EJ (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem factAPXEBH5LJCXU : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogicHSOW4744KAQM _ _ factOHPINLKKTGMH (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem factV62IJ5QLRC3O : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factELDIGFX2GEPX : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h647 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h646 : T2Space TopologyByExample.LongLine := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) factV62IJ5QLRC3O h647
    exact h646
theorem factQY5RKKSCY4R5 : T1Space TopologyByExample.LongLine :=
  propLogicOVQ5B3QYRHE2 _ _ factELDIGFX2GEPX (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionR3EOHH2VX4YL : Nontrivial TopologyByExample.LongLine := by
  have h649 : Nontrivial TopologyByExample.LongLine := inferInstance
  exact h649
theorem factPFWI2HUQ4AGC : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h650 : Nontrivial TopologyByExample.LongLine := conditionR3EOHH2VX4YL
  propLogicQA3ETDHLA3MO _ _ factQY5RKKSCY4R5 («conditional_rule.closed-extension-not-normal» (X := (TopologyByExample.LongLine)))
theorem fact6QZVI62A5FQH : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogicHSOW4744KAQM _ _ factPFWI2HUQ4AGC (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem factU7XFV7KEWF6E : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h655 : Nonempty TopologyByExample.LongLine := conditionZ7ONIPTEDSQT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.LongLine)))
theorem factVJP6GA23D62U : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogicHSOW4744KAQM _ _ factU7XFV7KEWF6E (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem factFUMO7YVRBDC7 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact6ELT5HN4XNJE : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogicOVQ5B3QYRHE2 _ _ factFUMO7YVRBDC7 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact47KTM52N3NQE : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem factS3AAF5D7DHF5 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogicOVQ5B3QYRHE2 _ _ fact47KTM52N3NQE (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem factUAD5CEIPAQIE : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogicKYWSBY647C7G _ _ factS3AAF5D7DHF5 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.LongLine)))
theorem factFNSL4VT35MBP : TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic2ONNXVYZFURY _ _ factUAD5CEIPAQIE (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact4TJEFFABJH3U : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogicOVQ5B3QYRHE2 _ _ factFNSL4VT35MBP (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem factJJNILVRB3QVR : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h672 : Nonempty TopologyByExample.LongLine := conditionZ7ONIPTEDSQT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongLine)))
theorem factX7QVMJNTP35K : ¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogicHSOW4744KAQM _ _ factJJNILVRB3QVR (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem factHQSK5I5HJUNX : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogicBTI3WTX5LYSO _ _ factVSPLIXOSF7EJ (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem factZV3H3XUXMW6B : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogicHSOW4744KAQM _ _ factHQSK5I5HJUNX (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem factCJOXJANQZDEZ : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h681 : Nonempty TopologyByExample.LongLine := conditionZ7ONIPTEDSQT
  propLogicOVQ5B3QYRHE2 _ _ factQY5RKKSCY4R5 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem factD67OPGABSI33 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogicOVQ5B3QYRHE2 _ _ factCJOXJANQZDEZ (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem factKXOQOOAYBSO4 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem factSAITQABEFS72 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogicOVQ5B3QYRHE2 _ _ factKXOQOOAYBSO4 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem factO4PTCHQRS2XO : ¬(ContractibleSpace TopologyByExample.LongLine) := TopologyByExample.HomotopyMore.longLine
theorem fact5I5CON27AN2M : ¬(Subsingleton TopologyByExample.LongLine) :=
  have _h689 : Nonempty TopologyByExample.LongLine := conditionZ7ONIPTEDSQT
  propLogicBTI3WTX5LYSO _ _ factO4PTCHQRS2XO (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.LongLine)))
theorem factWXABIBJCU6Y6 : ¬(TotallyDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic35ABAMOZBBM3 _ _ _ factSAITQABEFS72 fact5I5CON27AN2M (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LongLine)))
theorem factIPFHB7EGHUIJ : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogicG455BV54XJ3S _ _ factWXABIBJCU6Y6 («conditional_rule.closed-extension-dispersion-point» (X := (TopologyByExample.LongLine)))
theorem factBU4KOHZXMH76 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.LongLine)))
theorem fact23WU4HUSAOBC : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h696 : Nonempty TopologyByExample.LongLine := conditionZ7ONIPTEDSQT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (TopologyByExample.LongLine)))
theorem factRD5ZEBM6V3QF : LocallyPathConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.closed-extension-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem factTFXMEA5ZWG2Z : LocallyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogicOVQ5B3QYRHE2 _ _ factRD5ZEBM6V3QF (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem factD7LK6CZRTEQO : ¬(ParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factUAD5CEIPAQIE fact72HZVOJRXEQQ (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem factEBLISTXHHW3A : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h705 : Nonempty TopologyByExample.LongLine := conditionZ7ONIPTEDSQT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact56QXWIM4S553 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLine) :=
  propLogicPO62FX7M2V75 _ _ _ factQY5RKKSCY4R5 factWXABIBJCU6Y6 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact5ELQL7D75A7Y : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic65OWCPMFE6TS _ _ fact56QXWIM4S553 («conditional_rule.closed-extension-scattered» (X := (TopologyByExample.LongLine)))
theorem factYSW6WOWMUGD3 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic2ONNXVYZFURY _ _ factBU4KOHZXMH76 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem factLKYHPVNPPAXT : T0Space TopologyByExample.LongLine :=
  propLogicOVQ5B3QYRHE2 _ _ factQY5RKKSCY4R5 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem factJU4W5TOK7PWG : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogicKYWSBY647C7G _ _ factLKYHPVNPPAXT («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongLine)))
theorem factBEZ344X5XFYF : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h718 : Nonempty TopologyByExample.LongLine := conditionZ7ONIPTEDSQT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongLine)))
theorem fact3HDKW4X7RDES : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h721 : Nonempty TopologyByExample.LongLine := conditionZ7ONIPTEDSQT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact2I6HMN6WHKRF : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogicBTI3WTX5LYSO _ _ factBEZ344X5XFYF (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem factVC7CF5JU2RH5 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h726 : Nonempty TopologyByExample.LongLine := conditionZ7ONIPTEDSQT
  propLogicR6E4PL2BOPDS _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.LongLine)))
theorem factZBP7OMZVDFSV : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.LongRay)) := TopologyByExample.ClosedLongRay.not_pathPreconnectedSpace
theorem factZ3GSQUSZZCRI : ¬(TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicHSOW4744KAQM _ _ factZBP7OMZVDFSV (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem factVW7XIE3LPWRE : CompactSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.LongRay)))
theorem factAOC4K7QARYJW : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem factKICJK23ZT6GI : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factAOC4K7QARYJW («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem factU5FMA6S4SLWL : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicHSOW4744KAQM _ _ factKICJK23ZT6GI (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem factM3ZEPVUCUM5U : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicHSOW4744KAQM _ _ factU5FMA6S4SLWL (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint TopologyByExample.LongRay)))
theorem factDVFQL6HYMVEY : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factT3ADRE6ICM3C : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h740 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h739 : CompletelyNormalSpace TopologyByExample.LongRay := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) factDVFQL6HYMVEY h740
    exact h739
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factJ2FL5GYVFVZF : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h742 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h741 : T2Space TopologyByExample.LongRay := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) factDVFQL6HYMVEY h742
    exact h741
theorem factSNY7H6RGHRKR : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem factOD362PPKWRPU : CompletelyNormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicZ5XGN2NQFVB3 _ _ _ _ factT3ADRE6ICM3C factJ2FL5GYVFVZF factSNY7H6RGHRKR («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.LongRay)))
theorem fact2FKC4JVL4MWL : CompletelyRegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicXNMFIWURJSDA _ _ _ _ factJ2FL5GYVFVZF factSNY7H6RGHRKR («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.LongRay)))
theorem factJQVBATZEF2AA : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact6KEQ3QSRHBQB : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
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
theorem factU54EA26I3X4O : T1Space TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factJ2FL5GYVFVZF (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem factKXOCPLFND4EQ : T0Space TopologyByExample.LongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factU54EA26I3X4O (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem factSVXOU3P36B3C : T0Space (OnePoint TopologyByExample.LongRay) :=
  propLogicKYWSBY647C7G _ _ factKXOCPLFND4EQ («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.LongRay)))
theorem factOPRAW5LTLS7V : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicB6XQEAJICZUX _ _ _ fact2FKC4JVL4MWL factSVXOU3P36B3C (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionQIJZHSDOWJ73 : Nonempty TopologyByExample.LongRay := by
  have h768 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h768
theorem factFCDVZ4WMEMUL : TopologyByExample.HasClosedPoint TopologyByExample.LongRay :=
  have _h769 : Nonempty TopologyByExample.LongRay := conditionQIJZHSDOWJ73
  propLogicOVQ5B3QYRHE2 _ _ factU54EA26I3X4O (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongRay)))
theorem fact53G3NJM2MLTD : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.LongRay) :=
  propLogicQM2ZADIZB74N _ _ factFCDVZ4WMEMUL («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.LongRay)))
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
    have h777 : (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) → (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) → (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) := by
      clear * -
      let X : Type _ := OnePoint TopologyByExample.LongRay
      intro h1 h2
      let : PreconnectedSpace (OnePoint TopologyByExample.LongRay) := h2
      first
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
      | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay))
    have h776 : LocallyConnectedSpace (OnePoint TopologyByExample.LongRay) := propLogicIRMZMUXRMMDI (PreconnectedSpace (OnePoint TopologyByExample.LongRay)) (∃ o : LinearOrder (OnePoint TopologyByExample.LongRay), @OrderTopology (OnePoint TopologyByExample.LongRay) _ o.toPreorder) (LocallyConnectedSpace (OnePoint TopologyByExample.LongRay)) factF3WLFJANZYSB factZHB2DQG2G6I7 h777
    exact h776
theorem factFNCQCYFKTA2J : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicZZGHTQPGM6GV _ _ _ factZHB2DQG2G6I7 factZBP7OMZVDFSV (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem factRUIHHYM6YV5L : NormalSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicXNMFIWURJSDA _ _ _ _ factJ2FL5GYVFVZF factSNY7H6RGHRKR («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.LongRay)))
theorem factNBAGVNVIYR77 : RegularSpace (OnePoint TopologyByExample.LongRay) :=
  propLogicXNMFIWURJSDA _ _ _ _ factJ2FL5GYVFVZF factSNY7H6RGHRKR («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.LongRay)))
theorem factLH4P4WAFGTI6 : ¬(ContractibleSpace TopologyByExample.LongRay) := TopologyByExample.HomotopyMore.longRay
theorem factCURLIEGD56D2 : ¬(Subsingleton TopologyByExample.LongRay) :=
  have _h788 : Nonempty TopologyByExample.LongRay := conditionQIJZHSDOWJ73
  propLogicBTI3WTX5LYSO _ _ factLH4P4WAFGTI6 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.LongRay)))
theorem factU2UDLFSHCFBM : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic35ABAMOZBBM3 _ _ _ factCZTIVE3B7QKK factCURLIEGD56D2 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LongRay)))
theorem factY2XQEA25GK6Y : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogicPO62FX7M2V75 _ _ _ factU54EA26I3X4O factU2UDLFSHCFBM (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem factVTWUFOXCIN5Y : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogic65OWCPMFE6TS _ _ factY2XQEA25GK6Y («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.LongRay)))
theorem factZPVN6WWLLLBG : ¬(TopologyByExample.UltraconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicBTI3WTX5LYSO _ _ factZBP7OMZVDFSV (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem factCTJ4ZKVMQZLW : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicZZGHTQPGM6GV _ _ _ factRUIHHYM6YV5L factZPVN6WWLLLBG (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem factVCFCGTSEP545 : T1Space (OnePoint TopologyByExample.LongRay) :=
  propLogicKYWSBY647C7G _ _ factU54EA26I3X4O («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.LongRay)))
theorem factTHXRWYVXVDSX : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factU2UDLFSHCFBM («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem factCPSYWFOI6W2F : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogicCEAWPNL42FWE _ _ _ fact6KEQ3QSRHBQB factCURLIEGD56D2 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongRay)))
theorem factZPCIATPID625 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.LongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factCPSYWFOI6W2F («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.LongRay)))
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
theorem factEBCNR3UBJ2XC : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h819 : Countable ℕ := inferInstance
  let : Countable ℕ := h819
  have h820 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h820
  (by
    let X := ℕ
    let h_countable := h819
    let h_infinite := h820
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact5U2SFSYDX25X : ¬(TopologyByExample.ArcConnectedSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ factEBCNR3UBJ2XC (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem factOD2GQSTPLONZ : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℕ)) :=
  have h823 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h823
  (by
    let X := ℕ
    let h_infinite := h823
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
  have h831 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h831
  (by
    let X := ℕ
    let h_infinite := h831
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem factJHGOM6EQRS6V : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic2ONNXVYZFURY _ _ factQGW3O4ROZWGY (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem factDT7TNJPVTNCR : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factEBCNR3UBJ2XC (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact6LQPA3P2ZROL : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogicPO62FX7M2V75 _ _ _ factJHGOM6EQRS6V factDT7TNJPVTNCR (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact4EUFTO2XBGWJ : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ fact6LQPA3P2ZROL (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem factS75TC3KILXIM : Countable (CofiniteTopology ℕ) :=
  have h839 : Countable ℕ := inferInstance
  let : Countable ℕ := h839
  (by
    let X := ℕ
    let h_countable := h839
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact4P6RP6FBJUFD : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h842 : Countable ℕ := inferInstance
  let : Countable ℕ := h842
  (by
    let X := ℕ
    let h_countable := h842
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact3VXDTSFHJJO3 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem factHECXAZXRAQUE : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h845 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h845
  (by
    let X := ℕ
    let h_infinite := h845
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionOZY6SENHPORN : Nonempty (CofiniteTopology ℕ) := by
  have h847 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h847
  have h846 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h847
    exact (inferInstance))
  exact h846
theorem factJSWYPT4YJMWV : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h848 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  propLogic6MCVFZMEVICZ _ _ _ _ _ _ factVBONXKV6KFI6 fact4P6RP6FBJUFD fact3VXDTSFHJJO3 factHECXAZXRAQUE factJCEBDQ4ON5VU (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem factCO4ZXCV44Z3K : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogicNXLAYIACK4BU _ _ _ factS75TC3KILXIM factJSWYPT4YJMWV (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem factX5L76W6PFZST : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h852 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h852
  (by
    let X := ℕ
    let h_infinite := h852
    exact (inferInstance))
theorem fact5VVCGV6NSCGN : TopologyByExample.MetacompactSpace (CofiniteTopology ℕ) :=
  propLogicB6XQEAJICZUX _ _ _ factS75TC3KILXIM fact3VXDTSFHJJO3 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (CofiniteTopology ℕ)))
theorem factTOAPFEAIKRAP : TopologyByExample.CountablyMetacompactSpace (CofiniteTopology ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact5VVCGV6NSCGN (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (CofiniteTopology ℕ)))
theorem factX5TZ4XDJTGTY : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factJCEBDQ4ON5VU (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem factFJR63YRR3QDS : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h862 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h862
  (by
    let X := ℕ
    let h_infinite := h862
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem factWV43232UYIZD : ¬(T25Space (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factFJR63YRR3QDS (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℕ)))
theorem factB4UBTO7GXB7L : ¬(TopologyByExample.FunctionallyHausdorffSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ factWV43232UYIZD (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem factG2CPJOJZ6M7Y : TopologyByExample.HasClosedPoint (CofiniteTopology ℕ) :=
  have _h866 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  propLogicOVQ5B3QYRHE2 _ _ fact3VXDTSFHJJO3 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℕ)))
theorem factOPAZYXSZAKLH : ¬(TopologyByExample.HasDispersionPoint (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factOD2GQSTPLONZ (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (CofiniteTopology ℕ)))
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
theorem fact747NCGAEZ36W : ¬(RegularSpace (CofiniteTopology ℕ)) :=
  propLogicNXLAYIACK4BU _ _ _ factPB6WJRHL67RS factWV43232UYIZD (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℕ)))
theorem factRDLYFJWASDVR : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem factPTMRBMHEAB2K : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogicHSOW4744KAQM _ _ factRDLYFJWASDVR (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact6QO7W55DMPQX : ¬(TopologyByExample.ScatteredSpace (CofiniteTopology ℕ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factPB6WJRHL67RS factPTMRBMHEAB2K (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (CofiniteTopology ℕ)))
theorem factCT6MJBS3DEC7 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic35ABAMOZBBM3 _ _ _ factX5L76W6PFZST factX5TZ4XDJTGTY (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem factJXU4XCFLNL7F : ¬(TotallySeparatedSpace (CofiniteTopology ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factFJR63YRR3QDS (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℕ)))
theorem factZ2VALEWXESPM : TopologyByExample.ArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.arcConnectedSpace
theorem factGOKUCQJUNH3B : ¬(CompactSpace TopologyByExample.CofiniteRealChain) := TopologyByExample.CofiniteRealChain.not_compactSpace
theorem factCPKLA4D7F5FS : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CofiniteRealChain) := TopologyByExample.MultipleLimits.chain ℝ
theorem factDX2GFRBT7C4Q : ¬(TopologyByExample.KCSpace TopologyByExample.CofiniteRealChain) :=
  propLogicHSOW4744KAQM _ _ factCPKLA4D7F5FS (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CofiniteRealChain)))
theorem factEJ3R7QDTB3PX : ¬(T2Space TopologyByExample.CofiniteRealChain) :=
  propLogicBTI3WTX5LYSO _ _ factDX2GFRBT7C4Q (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CofiniteRealChain)))
theorem factNC4YOUEJOCKX : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogicHSOW4744KAQM _ _ factEJ3R7QDTB3PX (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem factYN2WMK5MWWAI : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CofiniteRealChain) :=
  propLogicHSOW4744KAQM _ _ factNC4YOUEJOCKX (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact6YGQLTWQSIJU : TopologyByExample.StronglyConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.stronglyConnectedSpace
theorem factMS46KC7PFSKV : TopologyByExample.PseudocompactSpace TopologyByExample.CofiniteRealChain :=
  propLogicOVQ5B3QYRHE2 _ _ fact6YGQLTWQSIJU (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem factTCM2TVODOZ3U : T1Space TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.t1Space
theorem fact5MJNDDECBLTR : ParacompactSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.paracompactSpace
theorem fact4M5PPE2I37AT : ¬(CountablyCompactSpace TopologyByExample.CofiniteRealChain) :=
  propLogic7P4VMALEVM6E _ _ _ fact5MJNDDECBLTR factGOKUCQJUNH3B (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem factSRC7SVXA2S4M : ¬(∀ s : Set TopologyByExample.CofiniteRealChain, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic7P4VMALEVM6E _ _ _ factTCM2TVODOZ3U fact4M5PPE2I37AT (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.CofiniteRealChain)) (h2 := h2))
theorem factPRTEAHHAO5T6 : ¬(NormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic4UB2S7LKD7V7 _ _ _ factMS46KC7PFSKV factSRC7SVXA2S4M (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem factSE4HC2TF74E2 : ¬(CompletelyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogicHSOW4744KAQM _ _ factPRTEAHHAO5T6 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem factIONF2M6ADBAU : TopologyByExample.CountablyParacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogicOVQ5B3QYRHE2 _ _ fact5MJNDDECBLTR (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem factGLJKUXUZO723 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogicYUWVSCAYAYTS _ _ _ _ factMS46KC7PFSKV factIONF2M6ADBAU fact4M5PPE2I37AT (fun _ _ _ ↦ «conditional_rule.pseudocompact-countably-paracompact-countably-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem factZACYXR34K7TK : PreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogicOVQ5B3QYRHE2 _ _ fact6YGQLTWQSIJU (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem factKZSDQW5TL5AE : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogicOVQ5B3QYRHE2 _ _ factIONF2M6ADBAU (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem factBI46JS5I2YI7 : ¬(IndiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogicBTI3WTX5LYSO _ _ factGOKUCQJUNH3B (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem factQPWYBMG4CXLK : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteRealChain) :=
  propLogic35ABAMOZBBM3 _ _ _ factZACYXR34K7TK factBI46JS5I2YI7 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CofiniteRealChain)))
theorem factHEKLJJAZ5MO5 : ¬(DiscreteTopology TopologyByExample.CofiniteRealChain) :=
  propLogicHSOW4744KAQM _ _ factQPWYBMG4CXLK (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CofiniteRealChain)))
theorem factJWNXHIHKC5UP : ¬(Finite TopologyByExample.CofiniteRealChain) :=
  propLogicBTI3WTX5LYSO _ _ factGOKUCQJUNH3B (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem factY53N4RMUYLR5 : ¬(Subsingleton TopologyByExample.CofiniteRealChain) :=
  propLogicBTI3WTX5LYSO _ _ factJWNXHIHKC5UP (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CofiniteRealChain)))
theorem factGL5QKHDSVMGG : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CofiniteRealChain) :=
  propLogicNXLAYIACK4BU _ _ _ fact6YGQLTWQSIJU factY53N4RMUYLR5 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionISSOB6XIHRIY : Nonempty TopologyByExample.CofiniteRealChain := by
  have h932 : Nonempty TopologyByExample.CofiniteRealChain := inferInstance
  exact h932
theorem factNG2YI3MMAQK4 : TopologyByExample.HasClosedPoint TopologyByExample.CofiniteRealChain :=
  have _h933 : Nonempty TopologyByExample.CofiniteRealChain := conditionISSOB6XIHRIY
  propLogicOVQ5B3QYRHE2 _ _ factTCM2TVODOZ3U (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CofiniteRealChain)))
theorem factSN2NGHZOMFHK : TopologyByExample.PathPreconnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic2ONNXVYZFURY _ _ factZ2VALEWXESPM (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem fact36P4OLL2NV36 : ¬(PreirreducibleSpace TopologyByExample.CofiniteRealChain) :=
  propLogic7P4VMALEVM6E _ _ _ fact5MJNDDECBLTR factGOKUCQJUNH3B (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem factOPXXMRPVTSWL : TopologyByExample.MetacompactSpace TopologyByExample.CofiniteRealChain :=
  propLogicOVQ5B3QYRHE2 _ _ fact5MJNDDECBLTR (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.CofiniteRealChain)))
theorem factMVKOHTVEUIPV : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factOPXXMRPVTSWL factGOKUCQJUNH3B (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.CofiniteRealChain)))
theorem factM7BJBIPWF2WF : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.CofiniteRealChain) :=
  propLogicRNB542FS6ZTL _ _ _ _ factSN2NGHZOMFHK fact36P4OLL2NV36 factMVKOHTVEUIPV (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CofiniteRealChain)) (h3 := h3))
theorem factFGH4QJZ65HXW : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CofiniteRealChain := TopologyByExample.CofiniteRealChain.locallyArcConnectedSpace
theorem factKNC4XIVE7EVG : LocallyPathConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogic2ONNXVYZFURY _ _ factFGH4QJZ65HXW (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem factTRAFIJMXXUXW : LocallyConnectedSpace TopologyByExample.CofiniteRealChain :=
  propLogicOVQ5B3QYRHE2 _ _ factKNC4XIVE7EVG (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CofiniteRealChain)))
theorem factE3OR6ESPGWZK : ¬(PerfectlyNormalSpace TopologyByExample.CofiniteRealChain) :=
  propLogicBTI3WTX5LYSO _ _ factSE4HC2TF74E2 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CofiniteRealChain)))
theorem factKJ6XEMB2NEM5 : T0Space TopologyByExample.CofiniteRealChain :=
  propLogicOVQ5B3QYRHE2 _ _ factTCM2TVODOZ3U (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteRealChain)))
theorem factDSOWRQENWU25 : ¬(T25Space TopologyByExample.CofiniteRealChain) :=
  propLogicBTI3WTX5LYSO _ _ factEJ3R7QDTB3PX (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem factSB3WIPYI7NBN : ¬(RegularSpace TopologyByExample.CofiniteRealChain) :=
  propLogicNXLAYIACK4BU _ _ _ factKJ6XEMB2NEM5 factDSOWRQENWU25 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CofiniteRealChain)))
theorem factZ7GJGNRLKVNX : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CofiniteRealChain) :=
  propLogicZZGHTQPGM6GV _ _ _ factZ2VALEWXESPM factY53N4RMUYLR5 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem factVD2JS2BLRCCN : ¬(TotallyDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogic35ABAMOZBBM3 _ _ _ factZACYXR34K7TK factY53N4RMUYLR5 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem factWMZSODQFSWL2 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CofiniteRealChain) :=
  propLogicCEAWPNL42FWE _ _ _ factSN2NGHZOMFHK factY53N4RMUYLR5 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CofiniteRealChain)))
theorem factQSRNN5NBSYYV : ¬(TotallySeparatedSpace TopologyByExample.CofiniteRealChain) :=
  propLogicBTI3WTX5LYSO _ _ factEJ3R7QDTB3PX (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofiniteRealChain)))
theorem factEVAIO7IGYT6F : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h966 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h966
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem factWE7Q6CE5H3HZ : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h968 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h969 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h968
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h969
  have h970 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h968
    let h_uncountable := h969
    exact (inferInstance))
  let : Infinite ℝ := h970
  (by
    let X := ℝ
    let h_continuum := h968
    let h_uncountable := h969
    let h_infinite := h970
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem factLMWUQUC5OOCE : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem factJH2IRJFI3NPV : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h975 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h976 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h975
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h976
  have h977 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h975
    let h_uncountable := h976
    exact (inferInstance))
  let : Infinite ℝ := h977
  (by
    let X := ℝ
    let h_continuum := h975
    let h_uncountable := h976
    let h_infinite := h977
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem factNSBOYCOQZ7G6 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ factJH2IRJFI3NPV (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem factAOLORAYOLUA7 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (CofiniteTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ factNSBOYCOQZ7G6 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem factUYDPQTSA45UC : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact46J42ZBM4SN4 : TopologyByExample.HereditarilyParacompactSpace (CofiniteTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factUYDPQTSA45UC (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact3TVD5WJJ2Y2N : TopologicalSpace.SeparableSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.separableSpace))
theorem factZAUDVCDBI37T : ∀ S : Set (Set (CofiniteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ fact3TVD5WJJ2Y2N (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (CofiniteTopology ℝ)))
theorem factEPK5UYFSTJBW : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact33URHYLCDIR5 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factLMWUQUC5OOCE (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem factEJIVU3FKXHPN : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h992 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h993 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h992
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h993
  (by
    let X := ℝ
    let h_continuum := h992
    let h_uncountable := h993
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem factN5F4LYHLHLQG : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic35ABAMOZBBM3 _ _ _ fact33URHYLCDIR5 factEJIVU3FKXHPN (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact7YUT6RI2SP4Z : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogicO7CKX74O6DUB _ _ _ _ _ fact46J42ZBM4SN4 factZAUDVCDBI37T factEPK5UYFSTJBW factN5F4LYHLHLQG (fun _ h2 _ _ ↦ «conditional_rule.hereditarily-paracompact-ccc-normal-t1-implies-perfectly-normal» (X := (CofiniteTopology ℝ)) (h2 := h2))
theorem fact4VBOGPLQ2GBE : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ fact7YUT6RI2SP4Z (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact4P3HD6SKOWSZ : T0Space (CofiniteTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factEPK5UYFSTJBW (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem factJEXXCDDYHFWU : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factJH2IRJFI3NPV (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem factZISRGFVQY3V6 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogicNXLAYIACK4BU _ _ _ fact4P3HD6SKOWSZ factJEXXCDDYHFWU (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact3OS2WXHHWFO4 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ factZISRGFVQY3V6 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact4JNVJI4WKJSN : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h1006 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1007 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1006
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1007
  have h1008 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1006
    let h_uncountable := h1007
    exact (inferInstance))
  let : Infinite ℝ := h1008
  (by
    let X := ℝ
    let h_continuum := h1006
    let h_uncountable := h1007
    let h_infinite := h1008
    exact (inferInstance))
theorem factENHOYOXVU4QR : ContractibleSpace (CofiniteTopology ℝ) :=
  have h1010 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h1010
    exact (TopologyByExample.HomotopyMore.cofinite h_continuum))
theorem factDWTGY6UFR7FI : TopologyByExample.CountablyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact33URHYLCDIR5 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (CofiniteTopology ℝ)))
theorem factAMZCPN4OIGSO : TopologyByExample.CountablyMetacompactSpace (CofiniteTopology ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factDWTGY6UFR7FI (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (CofiniteTopology ℝ)))
theorem factSXLSK2NWX34K : ¬(DiscreteTopology (CofiniteTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ factNSBOYCOQZ7G6 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem factLWZLYFWUU23Y : ¬(TopologyByExample.FunctionallyHausdorffSpace (CofiniteTopology ℝ)) :=
  propLogicHSOW4744KAQM _ _ factJEXXCDDYHFWU (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionWJIERTLJSCZK : Nonempty (CofiniteTopology ℝ) := by
  have h1021 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1022 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1021
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1022
  have h1023 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1021
    let h_uncountable := h1022
    exact (inferInstance))
  let : Infinite ℝ := h1023
  have h1020 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1021
    let h_uncountable := h1022
    let h_infinite := h1023
    exact (inferInstance))
  exact h1020
theorem factYW4XTYIUMTKP : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have _h1024 : Nonempty (CofiniteTopology ℝ) := conditionWJIERTLJSCZK
  propLogicOVQ5B3QYRHE2 _ _ factEPK5UYFSTJBW (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem factPGJLFWGBY7WQ : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h1027 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1028 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1027
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1028
  have h1029 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1027
    let h_uncountable := h1028
    exact (inferInstance))
  let : Infinite ℝ := h1029
  (by
    let X := ℝ
    let h_continuum := h1027
    let h_uncountable := h1028
    let h_infinite := h1029
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem factCC7VRDZIN7QK : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h1031 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1032 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1031
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1032
  have h1033 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1031
    let h_uncountable := h1032
    exact (inferInstance))
  let : Infinite ℝ := h1033
  (by
    let X := ℝ
    let h_continuum := h1031
    let h_uncountable := h1032
    let h_infinite := h1033
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem factIVKN4MXRPHF5 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h1035 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h1035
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
theorem fact77OPTW2FJRGV : ¬(TopologyByExample.ScatteredSpace (CofiniteTopology ℝ)) :=
  propLogic6WHBTTNKKPNE _ _ _ factPGJLFWGBY7WQ factENHOYOXVU4QR (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-contractible» (X := (CofiniteTopology ℝ)) (h2 := h2))
theorem factJC4EJNQKB7Z2 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℝ) :=
  propLogic2ONNXVYZFURY _ _ factCC7VRDZIN7QK (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℝ)))
theorem fact6PBSP6OUJGCS : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factWE7Q6CE5H3HZ (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact74JD5LCKLCRT : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic35ABAMOZBBM3 _ _ _ fact4JNVJI4WKJSN fact6PBSP6OUJGCS (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem factWDRVHSGVRQEZ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogicCEAWPNL42FWE _ _ _ fact6CLCTOKJDNWF fact6PBSP6OUJGCS (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact6P62VZF677QW : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factJH2IRJFI3NPV (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem factP2P6YZEYTMIX : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogicCEAWPNL42FWE _ _ _ fact4P3HD6SKOWSZ fact6P62VZF677QW (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem factKWOZPVO4RRX7 : TopologyByExample.HasDispersionPoint TopologyByExample.CollapsedErdosInfinity := inferInstance
theorem factGSQOKE42QP5M : TopologyByExample.BiconnectedSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogicOVQ5B3QYRHE2 _ _ factKWOZPVO4RRX7 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem factWG4LSJ5GNXJL : ¬(SigmaCompactSpace TopologyByExample.CollapsedErdosInfinity) := TopologyByExample.CollapsedErdosInfinity.not_sigmaCompactSpace
theorem factKXUMDUZJLRRB : ¬(CompactSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogicHSOW4744KAQM _ _ factWG4LSJ5GNXJL (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem factOAPVXJE6Q6XH : PerfectlyNormalSpace TopologyByExample.CollapsedErdosInfinity := inferInstance
theorem factXFBYGNPKYK7S : CompletelyNormalSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogicOVQ5B3QYRHE2 _ _ factOAPVXJE6Q6XH (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem factOIM65UJWSVEZ : TopologyByExample.FixedPointProperty TopologyByExample.CollapsedErdosInfinity := TopologyByExample.CompleteErdosInfinity.collapsed_fixedPointProperty
theorem factCLUPC4ZVHAFI : PreconnectedSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogicOVQ5B3QYRHE2 _ _ factOIM65UJWSVEZ (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem factIDC7WZAY3DLM : TopologyByExample.CountablyParacompactSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogicOVQ5B3QYRHE2 _ _ factOAPVXJE6Q6XH (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem factWRQHGEGM5LNW : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogicOVQ5B3QYRHE2 _ _ factIDC7WZAY3DLM (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem factLKP4F3KUEBK6 : ¬(FirstCountableTopology TopologyByExample.CollapsedErdosInfinity) := TopologyByExample.CollapsedErdosInfinity.not_firstCountableTopology
theorem factPJVWK4YZROPS : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogicBTI3WTX5LYSO _ _ factLKP4F3KUEBK6 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem factUAOAT5IXFOQX : ¬(DiscreteTopology TopologyByExample.CollapsedErdosInfinity) :=
  propLogicHSOW4744KAQM _ _ factPJVWK4YZROPS (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact7LFQL5L2LMZ5 : T1Space TopologyByExample.CollapsedErdosInfinity := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionYTYSWL6MIKDD : Nonempty TopologyByExample.CollapsedErdosInfinity := by
  have h1074 : Nonempty TopologyByExample.CollapsedErdosInfinity := inferInstance
  exact h1074
theorem factFO6OLZSUN7SR : TopologyByExample.HasClosedPoint TopologyByExample.CollapsedErdosInfinity :=
  have _h1075 : Nonempty TopologyByExample.CollapsedErdosInfinity := conditionYTYSWL6MIKDD
  propLogicOVQ5B3QYRHE2 _ _ fact7LFQL5L2LMZ5 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem factQ3AK3HFO55IL : ParacompactSpace TopologyByExample.CollapsedErdosInfinity := inferInstance
theorem factXZ5APSCOPEST : ¬(PreirreducibleSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic7P4VMALEVM6E _ _ _ factQ3AK3HFO55IL factKXUMDUZJLRRB (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem factEK4TJBXBNI4E : ¬(LocallyConnectedSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic5BCOJZKOQKEX _ _ _ _ fact7LFQL5L2LMZ5 factGSQOKE42QP5M factXZ5APSCOPEST (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem factE7CTC3YR6LPJ : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogicIRMZMUXRMMDI _ _ _ fact7LFQL5L2LMZ5 factKWOZPVO4RRX7 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem factHAYD7FFT6ULN : ¬(LocallyPathConnectedSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic7P4VMALEVM6E _ _ _ factE7CTC3YR6LPJ factUAOAT5IXFOQX (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem factYU36CJ4PBSHF : NormalSpace TopologyByExample.CollapsedErdosInfinity :=
  propLogic2ONNXVYZFURY _ _ factXFBYGNPKYK7S (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem factW2MHGUMZIQ63 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factKWOZPVO4RRX7 factKXUMDUZJLRRB (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem fact2EKQGGJ2ITY4 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogic5NEPUCZMB6JA _ _ _ _ factKWOZPVO4RRX7 factXZ5APSCOPEST factW2MHGUMZIQ63 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.CollapsedErdosInfinity)) (h3 := h3))
theorem fact6UVBW44IFSJ2 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogicR2KLY7MIJ4R2 _ _ _ _ factQ3AK3HFO55IL factKWOZPVO4RRX7 factKXUMDUZJLRRB (fun _ _ _ ↦ «conditional_rule.paracompact-scattered-dispersion-point-implies-compact» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem factZOCI4QTYQGSC : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.CollapsedErdosInfinity) :=
  propLogicZZGHTQPGM6GV _ _ _ factYU36CJ4PBSHF factW2MHGUMZIQ63 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem factOHCY7ACR325S : T0Space TopologyByExample.CollapsedErdosInfinity :=
  propLogicOVQ5B3QYRHE2 _ _ fact7LFQL5L2LMZ5 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CollapsedErdosInfinity)))
theorem factCV4QYQO7AOOV : TopologyByExample.ArcConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.arcConnectedSpace
theorem fact6A2IRNCT4F4Q : CompactSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instCompactSpace
theorem fact2XXSTUQYTEVW : LocallyConnectedSpace TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instLocallyConnectedSpace
theorem factJ7VEWPZC4DNL : ¬(LocallyPathConnectedSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_locallyPathConnectedSpace
theorem fact57EDJBW2VYFM : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicPO62FX7M2V75 _ _ _ fact2XXSTUQYTEVW factJ7VEWPZC4DNL (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact6ESMR4ZZB3A4 : ¬(CompletelyNormalSpace TopologyByExample.ConeLexicographicSquare) := TopologyByExample.ConeLexicographicSquare.not_completelyNormalSpace
theorem factSE2LEDIWO5IX : T2Space TopologyByExample.ConeLexicographicSquare := TopologyByExample.ConeLexicographicSquare.instT2Space
theorem factJHUDA7MNP67N : TopologyByExample.RealcompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogicB6XQEAJICZUX _ _ _ fact6A2IRNCT4F4Q factSE2LEDIWO5IX (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factTAKDJDPA7JYY : CompletelyRegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factJHUDA7MNP67N (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact4LNFZNTLRVJM : TopologyByExample.PathPreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ factCV4QYQO7AOOV (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact3B564FDCJYGZ : PreconnectedSpace TopologyByExample.ConeLexicographicSquare :=
  propLogicOVQ5B3QYRHE2 _ _ fact4LNFZNTLRVJM (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factZ6TIRKDOXGSC : CountablyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ fact6A2IRNCT4F4Q (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factTIJLMYAWH5U5 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ factZ6TIRKDOXGSC (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factVH2B2WIK5XB6 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factTIJLMYAWH5U5 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factC3HTPCC2CR5R : ¬(ZeroDimensionalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic35ABAMOZBBM3 _ _ _ fact2XXSTUQYTEVW factJ7VEWPZC4DNL (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factXAU7XM74NYY5 : ¬(DiscreteTopology TopologyByExample.ConeLexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ factC3HTPCC2CR5R (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact5NUONI32PRV2 : T1Space TopologyByExample.ConeLexicographicSquare :=
  propLogicOVQ5B3QYRHE2 _ _ factSE2LEDIWO5IX (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factOGDKYJ7KBMNM : T0Space TopologyByExample.ConeLexicographicSquare :=
  propLogicOVQ5B3QYRHE2 _ _ fact5NUONI32PRV2 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factDG67C6EQA37Z : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ConeLexicographicSquare :=
  propLogicB6XQEAJICZUX _ _ _ factTAKDJDPA7JYY factOGDKYJ7KBMNM (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ConeLexicographicSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionNZYWXCMMEWBN : Nonempty TopologyByExample.ConeLexicographicSquare := by
  have h1124 : Nonempty TopologyByExample.ConeLexicographicSquare := inferInstance
  exact h1124
theorem factCW6FRSJQZ3ZZ : TopologyByExample.HasClosedPoint TopologyByExample.ConeLexicographicSquare :=
  have _h1125 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogicOVQ5B3QYRHE2 _ _ fact5NUONI32PRV2 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factU2FARJUOSZ2G : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ConeLexicographicSquare) :=
  propLogicPO62FX7M2V75 _ _ _ fact2XXSTUQYTEVW factJ7VEWPZC4DNL (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factXK4U6JNQ2H5Y : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ factJ7VEWPZC4DNL (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factG4L2PA3CEEAO : ¬(PerfectlyNormalSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicBTI3WTX5LYSO _ _ fact6ESMR4ZZB3A4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factZVTYKAK4BPUG : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicHSOW4744KAQM _ _ factG4L2PA3CEEAO (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factTXLE4Q5374PQ : NormalSpace TopologyByExample.ConeLexicographicSquare :=
  propLogicB6XQEAJICZUX _ _ _ fact6A2IRNCT4F4Q factSE2LEDIWO5IX (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factUQT76KBWWRKO : ParacompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ fact6A2IRNCT4F4Q (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factL3RMB3QKKOOJ : WeaklyLocallyCompactSpace TopologyByExample.ConeLexicographicSquare :=
  propLogic2ONNXVYZFURY _ _ fact6A2IRNCT4F4Q (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factNWPU7RDTEJAI : RegularSpace TopologyByExample.ConeLexicographicSquare :=
  propLogicNA4FZDH3CX7X _ _ _ factSE2LEDIWO5IX factL3RMB3QKKOOJ (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factHE2H2RLJGIHO : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogic2VY7WH4Z3PC5 _ _ _ _ factUQT76KBWWRKO factSE2LEDIWO5IX factC3HTPCC2CR5R (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factAXFCYODHUREH : ¬(Subsingleton TopologyByExample.ConeLexicographicSquare) :=
  have _h1146 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogicBTI3WTX5LYSO _ _ factU2FARJUOSZ2G (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factGT72R2BRKJML : ¬(TotallyDisconnectedSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicQ2XM2R4GORBT _ _ _ _ factSE2LEDIWO5IX factL3RMB3QKKOOJ factC3HTPCC2CR5R (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factTHSDRH3T5T7S : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicCEAWPNL42FWE _ _ _ fact4LNFZNTLRVJM factAXFCYODHUREH (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factSFSDYOZXWL74 : ¬(TotallySeparatedSpace TopologyByExample.ConeLexicographicSquare) :=
  propLogicBTI3WTX5LYSO _ _ factGT72R2BRKJML (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factOWSAZ4ZUY4WS : T25Space TopologyByExample.ConeLexicographicSquare :=
  propLogicIRMZMUXRMMDI _ _ _ factOGDKYJ7KBMNM factNWPU7RDTEJAI (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact3CAIEHBB5KWS : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem factFOH5VJXEUVIA : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem factB4MSE6J7AVFC : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact2HKYZ53EGEC6 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogicBTI3WTX5LYSO _ _ factB4MSE6J7AVFC (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem factKYGK5RDDCL2C : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogicHSOW4744KAQM _ _ fact2HKYZ53EGEC6 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem factTSNJOB46NKLY : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogicHSOW4744KAQM _ _ factKYGK5RDDCL2C (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem factFAWZ44ORGYQK : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem factWLEDV5WQFWQM : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogicB6XQEAJICZUX _ _ _ factFOH5VJXEUVIA factFAWZ44ORGYQK (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem factI6PHOOUWPTZE : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogicOVQ5B3QYRHE2 _ _ factWLEDV5WQFWQM (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact6TF4HKLBOEV6 : TopologyByExample.FixedPointProperty TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.fixedPointProperty
theorem factJ4KGQ6XFB6NR : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogicOVQ5B3QYRHE2 _ _ fact6TF4HKLBOEV6 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact3A222CRRMQZT : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2ONNXVYZFURY _ _ factFOH5VJXEUVIA (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem factW74EJDCLFZGK : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2ONNXVYZFURY _ _ fact3A222CRRMQZT (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem factDP4TV5XEHWDG : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ContinuumCube :=
  propLogicOVQ5B3QYRHE2 _ _ factW74EJDCLFZGK (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ContinuumCube)))
theorem factW4YYHW3DIBXH : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact2RLT4PHHV6CK : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogicZZGHTQPGM6GV _ _ _ factFOH5VJXEUVIA factW4YYHW3DIBXH (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact6AUZOFGFO4C6 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogicHSOW4744KAQM _ _ fact2RLT4PHHV6CK (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem factQTJU6DHL4FHB : T1Space TopologyByExample.ContinuumCube :=
  propLogicOVQ5B3QYRHE2 _ _ factFAWZ44ORGYQK (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem factCR3UH3WPXEWG : T0Space TopologyByExample.ContinuumCube :=
  propLogicOVQ5B3QYRHE2 _ _ factQTJU6DHL4FHB (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem factVQWV6F3UELES : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ContinuumCube :=
  propLogicB6XQEAJICZUX _ _ _ factI6PHOOUWPTZE factCR3UH3WPXEWG (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionUNXNLW4PTKIB : Nonempty TopologyByExample.ContinuumCube := by
  have h1185 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h1185
theorem fact7OPMMYVIX5R6 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h1186 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  propLogicOVQ5B3QYRHE2 _ _ factQTJU6DHL4FHB (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem factYEM2YWUVUBRE : ¬(IndiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogicHSOW4744KAQM _ _ factW4YYHW3DIBXH (fun _ ↦ «conditional_rule.indiscrete-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact4VFOBP6HGGKM : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem factPHDCXMEAYKIL : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2ONNXVYZFURY _ _ fact4VFOBP6HGGKM (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem factCI4MLIYNMPZR : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogicOVQ5B3QYRHE2 _ _ factPHDCXMEAYKIL (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem factL4CAG4NH6NVQ : NormalSpace TopologyByExample.ContinuumCube :=
  propLogicB6XQEAJICZUX _ _ _ factFOH5VJXEUVIA factFAWZ44ORGYQK (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem factDZKZHFVC2KTV : ParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic2ONNXVYZFURY _ _ factFOH5VJXEUVIA (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact4BDFHIYJC7BN : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2ONNXVYZFURY _ _ fact3CAIEHBB5KWS (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem factPVPGEZATDZS6 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic2ONNXVYZFURY _ _ factFOH5VJXEUVIA (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem factXBZTE6HEIZB2 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogicNA4FZDH3CX7X _ _ _ factFAWZ44ORGYQK factPVPGEZATDZS6 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact7WPWRF2XPWV7 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic35ABAMOZBBM3 _ _ _ factFOH5VJXEUVIA factW4YYHW3DIBXH (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem factJDYDWC4MC2JB : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogicZZGHTQPGM6GV _ _ _ factL4CAG4NH6NVQ fact7WPWRF2XPWV7 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)))
theorem factJJ2VW6HG3RYO : ¬(Subsingleton TopologyByExample.ContinuumCube) :=
  propLogicBTI3WTX5LYSO _ _ factYEM2YWUVUBRE (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (TopologyByExample.ContinuumCube)))
theorem factF5AHELAMB6PR : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic35ABAMOZBBM3 _ _ _ factJ4KGQ6XFB6NR fact6AUZOFGFO4C6 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact5O5NQ7EGXXSC : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factPHDCXMEAYKIL fact6AUZOFGFO4C6 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem factUCDHJA574SW2 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogicBTI3WTX5LYSO _ _ factF5AHELAMB6PR (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem factK4STTPTRI64W : T25Space TopologyByExample.ContinuumCube :=
  propLogicIRMZMUXRMMDI _ _ _ factCR3UH3WPXEWG factXBZTE6HEIZB2 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem factDJKT3LRN2HKN : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic35ABAMOZBBM3 _ _ _ factJ4KGQ6XFB6NR factYEM2YWUVUBRE (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact2DV6FIXFXUVJ : TopologyByExample.HasDispersionPoint TopologyByExample.CorkscrewDispersionTreeUnit := TopologyByExample.CorkscrewDispersionTreeUnit.hasDispersionPoint
theorem factBVP5V4IX5OUY : TopologyByExample.BiconnectedSpace TopologyByExample.CorkscrewDispersionTreeUnit :=
  propLogicOVQ5B3QYRHE2 _ _ fact2DV6FIXFXUVJ (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factKMDD3H5LEIP2 : ¬(Subsingleton TopologyByExample.CorkscrewDispersionTreeUnit) := TopologyByExample.CorkscrewDispersionTreeUnit.not_subsingleton
theorem factFIVM4ZE2D4PB : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogicNXLAYIACK4BU _ _ _ factBVP5V4IX5OUY factKMDD3H5LEIP2 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factIEVGDLX2GBQX : RegularSpace TopologyByExample.CorkscrewDispersionTreeUnit := TopologyByExample.CorkscrewDispersionTreeUnit.regularSpace
theorem factNPKHCQVRUIJR : R1Space TopologyByExample.CorkscrewDispersionTreeUnit :=
  propLogicOVQ5B3QYRHE2 _ _ factIEVGDLX2GBQX (fun _ ↦ «conditional_rule.regular-implies-r1» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem fact534DVBGWARIK : T1Space TopologyByExample.CorkscrewDispersionTreeUnit := TopologyByExample.CorkscrewDispersionTreeUnit.t1Space
theorem factUYPF77252QHI : T0Space TopologyByExample.CorkscrewDispersionTreeUnit :=
  propLogicOVQ5B3QYRHE2 _ _ fact534DVBGWARIK (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem fact22KLWAIU3KPT : T2Space TopologyByExample.CorkscrewDispersionTreeUnit :=
  propLogicVXPYTCAQVOBL _ _ _ factNPKHCQVRUIJR factUYPF77252QHI (fun _ _ ↦ «conditional_rule.r1-t0-implies-t2» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factEMV3JUZRHFXA : ¬(CompactSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogicIC6WYX7FFY7B _ _ _ _ fact22KLWAIU3KPT factBVP5V4IX5OUY factKMDD3H5LEIP2 (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factESYXKWQNLHPJ : TopologyByExample.StronglyConnectedSpace TopologyByExample.CorkscrewDispersionTreeUnit := TopologyByExample.CorkscrewDispersionTreeUnit.stronglyConnectedSpace
theorem factTPTH2K7T2ASB : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogicNXLAYIACK4BU _ _ _ factESYXKWQNLHPJ factKMDD3H5LEIP2 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factR72GPAGYU7PN : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogicBTI3WTX5LYSO _ _ factTPTH2K7T2ASB (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factJRVDA6YFLJCB : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogicHSOW4744KAQM _ _ factR72GPAGYU7PN (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factOXXM2BWI3CCQ : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogicHSOW4744KAQM _ _ factJRVDA6YFLJCB (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factSCBT44OUDYVF : R0Space TopologyByExample.CorkscrewDispersionTreeUnit :=
  propLogicOVQ5B3QYRHE2 _ _ fact534DVBGWARIK (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factFTZUKX3OGMGE : ¬(CompletelyRegularSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factUYPF77252QHI factTPTH2K7T2ASB (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factXD6LYBKVPQ7U : ¬(NormalSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogic4UB2S7LKD7V7 _ _ _ factSCBT44OUDYVF factFTZUKX3OGMGE (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem fact6DFDCI5RSSFU : ¬(CompletelyNormalSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogicHSOW4744KAQM _ _ factXD6LYBKVPQ7U (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem fact7MPRO4IMCFFK : PreconnectedSpace TopologyByExample.CorkscrewDispersionTreeUnit :=
  propLogicOVQ5B3QYRHE2 _ _ factESYXKWQNLHPJ (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factJT54AEKOVRDP : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CorkscrewDispersionTreeUnit := TopologyByExample.CorkscrewDispersionTreeUnit.countablyMetacompactSpace
theorem factCO25PMU35W5D : ¬(DiscreteTopology TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogicYBXLQPAK6EFF _ _ _ fact7MPRO4IMCFFK factKMDD3H5LEIP2 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionPGPCWXPA26ZS : Nonempty TopologyByExample.CorkscrewDispersionTreeUnit := by
  have h1253 : Nonempty TopologyByExample.CorkscrewDispersionTreeUnit := inferInstance
  exact h1253
theorem factAUV7G3WWEIVL : TopologyByExample.HasClosedPoint TopologyByExample.CorkscrewDispersionTreeUnit :=
  have _h1254 : Nonempty TopologyByExample.CorkscrewDispersionTreeUnit := conditionPGPCWXPA26ZS
  propLogicOVQ5B3QYRHE2 _ _ fact534DVBGWARIK (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem fact3C2ZBT5WQ5HV : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogic35ABAMOZBBM3 _ _ _ factBVP5V4IX5OUY factCO25PMU35W5D (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factQD6VS7XHVW7C : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CorkscrewDispersionTreeUnit :=
  propLogicIRMZMUXRMMDI _ _ _ fact534DVBGWARIK fact2DV6FIXFXUVJ (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem fact6T7PV5NB4NMR : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogicNDFIW4KYMVYV _ _ _ factQD6VS7XHVW7C factKMDD3H5LEIP2 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem fact6XNR7MDK7MVS : ¬(LocallyConnectedSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogicZZGHTQPGM6GV _ _ _ fact2DV6FIXFXUVJ fact6T7PV5NB4NMR (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factV6B7NCKIHOLF : ¬(LocallyPathConnectedSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogicZZGHTQPGM6GV _ _ _ fact7MPRO4IMCFFK fact6T7PV5NB4NMR (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factCUGVQVHOKXQU : ¬(ParacompactSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact22KLWAIU3KPT factXD6LYBKVPQ7U (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factDSVTXD7B43PZ : ¬(PerfectlyNormalSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogicBTI3WTX5LYSO _ _ fact6DFDCI5RSSFU (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factNYY23IVA53LS : ¬(TotallyDisconnectedSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogic35ABAMOZBBM3 _ _ _ fact7MPRO4IMCFFK factKMDD3H5LEIP2 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem fact4NZGXDHU6MXI : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogicPO62FX7M2V75 _ _ _ fact534DVBGWARIK factNYY23IVA53LS (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factXN5OQPSWYTPR : ¬(TotallySeparatedSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogicBTI3WTX5LYSO _ _ factTPTH2K7T2ASB (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factHDEDUVRFA5KL : T25Space TopologyByExample.CorkscrewDispersionTreeUnit :=
  propLogicIRMZMUXRMMDI _ _ _ factUYPF77252QHI factIEVGDLX2GBQX (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factE7LEAVFCFUQA : ¬(ZeroDimensionalSpace TopologyByExample.CorkscrewDispersionTreeUnit) :=
  propLogicBTI3WTX5LYSO _ _ factFTZUKX3OGMGE (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CorkscrewDispersionTreeUnit)))
theorem factIQSEX7VBFCLQ : TopologyByExample.HasDispersionPoint TopologyByExample.S1ClusterCUrysohnNonRegNonCM := TopologyByExample.S1ClusterCUrysohnNonRegNonCM.hasDispersionPoint
theorem factJ3LEP6G3MO4D : TopologyByExample.BiconnectedSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
  propLogicOVQ5B3QYRHE2 _ _ factIQSEX7VBFCLQ (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem factQ2NCMZ5ZBJFH : TopologyByExample.StronglyConnectedSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM := TopologyByExample.S1ClusterCUrysohnNonRegNonCM.stronglyConnectedSpace
theorem factDQLEBFWXCJWZ : TopologyByExample.PseudocompactSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
  propLogicOVQ5B3QYRHE2 _ _ factQ2NCMZ5ZBJFH (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem fact6KYPE54PB6DK : T25Space TopologyByExample.S1ClusterCUrysohnNonRegNonCM := TopologyByExample.S1ClusterCUrysohnNonRegNonCM.t25Space
theorem factFH5SRWQ6DCY5 : T2Space TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
  propLogicOVQ5B3QYRHE2 _ _ fact6KYPE54PB6DK (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem factXJET33MDRA2Q : T1Space TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
  propLogicOVQ5B3QYRHE2 _ _ factFH5SRWQ6DCY5 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem factLVKLTE22UKEJ : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) := TopologyByExample.S1ClusterCUrysohnNonRegNonCM.not_countablyMetacompactSpace
theorem factE2LWFFFOJFH5 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
  propLogicBTI3WTX5LYSO _ _ factLVKLTE22UKEJ (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem factYXVUG7P3KLMO : ¬(CountablyCompactSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
  propLogicHSOW4744KAQM _ _ factE2LWFFFOJFH5 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem factQ4YRXJ26V4WT : ¬(∀ s : Set TopologyByExample.S1ClusterCUrysohnNonRegNonCM, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic7P4VMALEVM6E _ _ _ factXJET33MDRA2Q factYXVUG7P3KLMO (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)) (h2 := h2))
theorem factYWF6KPKK6POS : ¬(NormalSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
  propLogic4UB2S7LKD7V7 _ _ _ factDQLEBFWXCJWZ factQ4YRXJ26V4WT (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem factGCLL7IKUB5KW : ¬(CompletelyNormalSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
  propLogicHSOW4744KAQM _ _ factYWF6KPKK6POS (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem factMPY2EUWS6LM4 : ¬(RegularSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) := TopologyByExample.S1ClusterCUrysohnNonRegNonCM.not_regularSpace
theorem factH2UCWHTMD7UB : ¬(CompletelyRegularSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
  propLogicHSOW4744KAQM _ _ factMPY2EUWS6LM4 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem factUTSFFQ3S2QCU : PreconnectedSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
  propLogicOVQ5B3QYRHE2 _ _ factQ2NCMZ5ZBJFH (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem fact63FABNB3LXE7 : ¬(Subsingleton TopologyByExample.S1ClusterCUrysohnNonRegNonCM) := TopologyByExample.S1ClusterCUrysohnNonRegNonCM.not_subsingleton
theorem factFA4ZSEXOZNJP : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
  propLogicNXLAYIACK4BU _ _ _ factQ2NCMZ5ZBJFH fact63FABNB3LXE7 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionHKCTAVCSI7UJ : Nonempty TopologyByExample.S1ClusterCUrysohnNonRegNonCM := by
  have h1305 : Nonempty TopologyByExample.S1ClusterCUrysohnNonRegNonCM := inferInstance
  exact h1305
theorem factZRUWNJD2A43M : TopologyByExample.HasClosedPoint TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
  have _h1306 : Nonempty TopologyByExample.S1ClusterCUrysohnNonRegNonCM := conditionHKCTAVCSI7UJ
  propLogicOVQ5B3QYRHE2 _ _ factXJET33MDRA2Q (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem fact55E7L2N73VNJ : ¬(LocallyConnectedSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factJ3LEP6G3MO4D factFH5SRWQ6DCY5 fact63FABNB3LXE7 (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem factS7JZBHKGPTUQ : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
  propLogicHSOW4744KAQM _ _ factMPY2EUWS6LM4 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem factKH7TRAVBNKJS : ¬(ParacompactSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
  propLogicBTI3WTX5LYSO _ _ factE2LWFFFOJFH5 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem factFJZQMXNTUK22 : ¬(PerfectlyNormalSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM) :=
  propLogicBTI3WTX5LYSO _ _ factE2LWFFFOJFH5 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem factE6NEULFKTDMV : T0Space TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
  propLogicOVQ5B3QYRHE2 _ _ factXJET33MDRA2Q (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem factLNUKHL66JWBD : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.S1ClusterCUrysohnNonRegNonCM :=
  propLogicVXPYTCAQVOBL _ _ _ factJ3LEP6G3MO4D factFH5SRWQ6DCY5 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.S1ClusterCUrysohnNonRegNonCM)))
theorem fact7GIGOW7S4ZKC : TopologyByExample.HasDispersionPoint TopologyByExample.S1ClusterCT2NonUrysohnNonCM := TopologyByExample.S1ClusterCT2NonUrysohnNonCM.hasDispersionPoint
theorem factZVQ5EQ6OT4TD : TopologyByExample.BiconnectedSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
  propLogicOVQ5B3QYRHE2 _ _ fact7GIGOW7S4ZKC (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem factKNM7QHNQTOYD : T2Space TopologyByExample.S1ClusterCT2NonUrysohnNonCM := TopologyByExample.S1ClusterCT2NonUrysohnNonCM.t2Space
theorem factBSJGYAILG45A : ¬(Subsingleton TopologyByExample.S1ClusterCT2NonUrysohnNonCM) := TopologyByExample.S1ClusterCT2NonUrysohnNonCM.not_subsingleton
theorem factQZP6H2CHOTZR : ¬(CompactSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
  propLogicIC6WYX7FFY7B _ _ _ _ factKNM7QHNQTOYD factZVQ5EQ6OT4TD factBSJGYAILG45A (fun _ _ _ ↦ «conditional_rule.compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem fact62UGLPX36RNJ : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) := TopologyByExample.S1ClusterCT2NonUrysohnNonCM.not_countablyMetacompactSpace
theorem factNUPXHDBKGP72 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
  propLogicBTI3WTX5LYSO _ _ fact62UGLPX36RNJ (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem factKHFKIKURRAAK : ¬(PerfectlyNormalSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
  propLogicBTI3WTX5LYSO _ _ factNUPXHDBKGP72 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem fact72J7F37WQBCW : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
  propLogicHSOW4744KAQM _ _ factKHFKIKURRAAK (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem factS5KFJCLQ3IPE : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
  propLogicHSOW4744KAQM _ _ fact72J7F37WQBCW (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem factJC5YF7RXYNWQ : TopologyByExample.StronglyConnectedSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM := TopologyByExample.S1ClusterCT2NonUrysohnNonCM.stronglyConnectedSpace
theorem fact5Q7LNSLEPAMP : TopologyByExample.PseudocompactSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
  propLogicOVQ5B3QYRHE2 _ _ factJC5YF7RXYNWQ (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem factWY7TLZ7BD76O : T1Space TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
  propLogicOVQ5B3QYRHE2 _ _ factKNM7QHNQTOYD (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem fact7QOE65JRPMXN : ¬(CountablyCompactSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
  propLogicHSOW4744KAQM _ _ factNUPXHDBKGP72 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem fact3FCRC3TOKTWS : ¬(∀ s : Set TopologyByExample.S1ClusterCT2NonUrysohnNonCM, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic7P4VMALEVM6E _ _ _ factWY7TLZ7BD76O fact7QOE65JRPMXN (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)) (h2 := h2))
theorem factKNQGKNB575PT : ¬(NormalSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact5Q7LNSLEPAMP fact3FCRC3TOKTWS (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem factOUT2RF6HFD66 : ¬(CompletelyNormalSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
  propLogicHSOW4744KAQM _ _ factKNQGKNB575PT (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem factG2PVZDHAUUYM : T0Space TopologyByExample.S1ClusterCT2NonUrysohnNonCM :=
  propLogicOVQ5B3QYRHE2 _ _ factWY7TLZ7BD76O (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem fact2HHEKLB2HK5L : ¬(T25Space TopologyByExample.S1ClusterCT2NonUrysohnNonCM) := TopologyByExample.S1ClusterCT2NonUrysohnNonCM.not_t25Space
theorem factCNR72BSADVQZ : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
  propLogicHSOW4744KAQM _ _ fact2HHEKLB2HK5L (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem factEWBNOF6NJVZE : ¬(CompletelyRegularSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factG2PVZDHAUUYM factCNR72BSADVQZ (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem fact645YUC657CVI : ¬(PreirreducibleSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factKNM7QHNQTOYD factBSJGYAILG45A (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem factPIF4ZPESNDDI : ¬(LocallyConnectedSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
  propLogic5BCOJZKOQKEX _ _ _ _ factWY7TLZ7BD76O factZVQ5EQ6OT4TD fact645YUC657CVI (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem factKGPX5REOABVE : ¬(LocallyPathConnectedSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
  propLogicBTI3WTX5LYSO _ _ factPIF4ZPESNDDI (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem factLM46ZBSHXMVN : ¬(ParacompactSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
  propLogicBTI3WTX5LYSO _ _ factNUPXHDBKGP72 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem factK5GBJZGC5W75 : ¬(RegularSpace TopologyByExample.S1ClusterCT2NonUrysohnNonCM) :=
  propLogicNXLAYIACK4BU _ _ _ factG2PVZDHAUUYM fact2HHEKLB2HK5L (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.S1ClusterCT2NonUrysohnNonCM)))
theorem fact3TVKY6WN4KVS : TopologyByExample.HasDispersionPoint TopologyByExample.CorkscrewDispersionTreeRudin := TopologyByExample.CorkscrewDispersionTreeRudin.hasDispersionPoint
theorem factP4WZ52DHOXBS : TopologyByExample.BiconnectedSpace TopologyByExample.CorkscrewDispersionTreeRudin :=
  propLogicOVQ5B3QYRHE2 _ _ fact3TVKY6WN4KVS (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factFE6M63NM354W : ¬(Subsingleton TopologyByExample.CorkscrewDispersionTreeRudin) := TopologyByExample.CorkscrewDispersionTreeRudin.not_subsingleton
theorem factU6JHU2Y4AC7Y : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicNXLAYIACK4BU _ _ _ factP4WZ52DHOXBS factFE6M63NM354W (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factJUXPDY5HOHFZ : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.CorkscrewDispersionTreeRudin) := TopologyByExample.CorkscrewDispersionTreeRudin.not_countablyMetacompactSpace
theorem fact4UWUS6V2ZOTH : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicBTI3WTX5LYSO _ _ factJUXPDY5HOHFZ (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factCMQ53VDSRO45 : ¬(CountablyCompactSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicHSOW4744KAQM _ _ fact4UWUS6V2ZOTH (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factUUR6JIAHNJOW : ¬(CompactSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicHSOW4744KAQM _ _ factCMQ53VDSRO45 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factHXEHPZ7FZ3HX : ¬(PerfectlyNormalSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicBTI3WTX5LYSO _ _ fact4UWUS6V2ZOTH (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem fact4R4VZFKQXKRY : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicHSOW4744KAQM _ _ factHXEHPZ7FZ3HX (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factMFLQ6VHWGS6Y : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicHSOW4744KAQM _ _ fact4R4VZFKQXKRY (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factG67SURNVDCR3 : T1Space TopologyByExample.CorkscrewDispersionTreeRudin := TopologyByExample.CorkscrewDispersionTreeRudin.t1Space
theorem fact4ESVO3KZTWCG : R0Space TopologyByExample.CorkscrewDispersionTreeRudin :=
  propLogicOVQ5B3QYRHE2 _ _ factG67SURNVDCR3 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factQZLFGTOXVLGM : T0Space TopologyByExample.CorkscrewDispersionTreeRudin :=
  propLogicOVQ5B3QYRHE2 _ _ factG67SURNVDCR3 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factF5CP4AKKT7KY : TopologyByExample.StronglyConnectedSpace TopologyByExample.CorkscrewDispersionTreeRudin := TopologyByExample.CorkscrewDispersionTreeRudin.stronglyConnectedSpace
theorem fact3NB6SHMEQW5T : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicNXLAYIACK4BU _ _ _ factF5CP4AKKT7KY factFE6M63NM354W (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factYEGXGKFQNVOF : ¬(CompletelyRegularSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factQZLFGTOXVLGM fact3NB6SHMEQW5T (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factMPJ5KCJDR4CQ : ¬(NormalSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact4ESVO3KZTWCG factYEGXGKFQNVOF (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factKZEZFE43IE7C : ¬(CompletelyNormalSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicHSOW4744KAQM _ _ factMPJ5KCJDR4CQ (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factJMQS4FQJOCRE : PreconnectedSpace TopologyByExample.CorkscrewDispersionTreeRudin :=
  propLogicOVQ5B3QYRHE2 _ _ factF5CP4AKKT7KY (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factF6IA2YM4UNOJ : ¬(DiscreteTopology TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicYBXLQPAK6EFF _ _ _ factJMQS4FQJOCRE factFE6M63NM354W (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionMN5B4MW4RQQH : Nonempty TopologyByExample.CorkscrewDispersionTreeRudin := by
  have h1393 : Nonempty TopologyByExample.CorkscrewDispersionTreeRudin := inferInstance
  exact h1393
theorem factWB4MEDI5P2HW : TopologyByExample.HasClosedPoint TopologyByExample.CorkscrewDispersionTreeRudin :=
  have _h1394 : Nonempty TopologyByExample.CorkscrewDispersionTreeRudin := conditionMN5B4MW4RQQH
  propLogicOVQ5B3QYRHE2 _ _ factG67SURNVDCR3 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem fact6MILT63QTUWO : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogic35ABAMOZBBM3 _ _ _ factP4WZ52DHOXBS factF6IA2YM4UNOJ (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem fact5TD5XYOQZDKW : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CorkscrewDispersionTreeRudin :=
  propLogicIRMZMUXRMMDI _ _ _ factG67SURNVDCR3 fact3TVKY6WN4KVS (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factCFXJYJ5SBI3E : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicNDFIW4KYMVYV _ _ _ fact5TD5XYOQZDKW factFE6M63NM354W (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factBQN5ZQPJBXIH : ¬(LocallyConnectedSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicZZGHTQPGM6GV _ _ _ fact3TVKY6WN4KVS factCFXJYJ5SBI3E (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factK2PQTQBJIFDW : ¬(LocallyPathConnectedSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicZZGHTQPGM6GV _ _ _ factJMQS4FQJOCRE factCFXJYJ5SBI3E (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factCWN5NXGYZFYN : ¬(ParacompactSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicBTI3WTX5LYSO _ _ fact4UWUS6V2ZOTH (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factQFPITSP4FK5V : RegularSpace TopologyByExample.CorkscrewDispersionTreeRudin := TopologyByExample.CorkscrewDispersionTreeRudin.regularSpace
theorem factBS7YCFQ2MEBM : R1Space TopologyByExample.CorkscrewDispersionTreeRudin :=
  propLogicOVQ5B3QYRHE2 _ _ factQFPITSP4FK5V (fun _ ↦ «conditional_rule.regular-implies-r1» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factFYBHJYKMK47W : ¬(TotallyDisconnectedSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogic35ABAMOZBBM3 _ _ _ factJMQS4FQJOCRE factFE6M63NM354W (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factHLVOLYWZ3KLH : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicPO62FX7M2V75 _ _ _ factG67SURNVDCR3 factFYBHJYKMK47W (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factJ4LUUJR7ISE4 : T2Space TopologyByExample.CorkscrewDispersionTreeRudin :=
  propLogicVXPYTCAQVOBL _ _ _ factBS7YCFQ2MEBM factQZLFGTOXVLGM (fun _ _ ↦ «conditional_rule.r1-t0-implies-t2» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem fact2TE3YZW7NOHR : ¬(TotallySeparatedSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicBTI3WTX5LYSO _ _ fact3NB6SHMEQW5T (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factSC3FP4USFMM2 : T25Space TopologyByExample.CorkscrewDispersionTreeRudin :=
  propLogicIRMZMUXRMMDI _ _ _ factQZLFGTOXVLGM factQFPITSP4FK5V (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem fact3BJQE2V2NI6B : ¬(ZeroDimensionalSpace TopologyByExample.CorkscrewDispersionTreeRudin) :=
  propLogicBTI3WTX5LYSO _ _ factYEGXGKFQNVOF (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CorkscrewDispersionTreeRudin)))
theorem factNBJRXMM5O2WI : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem factL2SAAJSSR3LO : TopologyByExample.ArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic2ONNXVYZFURY _ _ factNBJRXMM5O2WI (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem factRRGLHGSCTZTX : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact6OOYN7NQNEU4 : TopologyByExample.LocallyArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic6UEUJWFMZNZJ _ _ _ factNBJRXMM5O2WI factRRGLHGSCTZTX («conditional_rule.countable-power-arc-connected-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem factQGPG7LDOOCLJ : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem factVO62Y7FGG64T : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2ONNXVYZFURY _ _ factQGPG7LDOOCLJ (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact763NVMVUFOFA : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2ONNXVYZFURY _ _ factNBJRXMM5O2WI (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem factWD5ILRWUCR5E : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogicOVQ5B3QYRHE2 _ _ fact763NVMVUFOFA (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem factQXA2FCE7ZUUL : LocallyConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogicSKMTQBF5QEOJ _ _ _ factVO62Y7FGG64T factWD5ILRWUCR5E («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem factQDCAKLDNU25I : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2ONNXVYZFURY _ _ factRRGLHGSCTZTX (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem factOWDNCJIKDRGC : LocallyPathConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic4NZA7YELCZNG _ _ _ factQDCAKLDNU25I fact763NVMVUFOFA («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact7QHJ2ZPBX6AR : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem factHRLCGXEYKBLG : ¬(T0Space (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogicNKU4AAMQSKQG _ _ fact7QHJ2ZPBX6AR («conditional_rule.countable-power-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact3US7YDIAJPQN : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogicBTI3WTX5LYSO _ _ fact7QHJ2ZPBX6AR (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact4GEHB75DHRAQ : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogicBTI3WTX5LYSO _ _ fact3US7YDIAJPQN (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem factYVUZ5O7AN36V : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogicNKU4AAMQSKQG _ _ fact4GEHB75DHRAQ («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem factHJTCJOBWNTJW : CompactSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instCompactSpace
theorem factJD3WU6I2P3NS : CompactSpace (ℕ → (TopologyByExample.TwoLimitSequence)) :=
  propLogic4PMWLDHUWOJX _ _ factHJTCJOBWNTJW («conditional_rule.countable-power-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem factID5XE6YN3MQB : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem factJXXVUN3JUF4M : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.TwoLimitSequence) :=
  propLogicHSOW4744KAQM _ _ factID5XE6YN3MQB (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact3T2ZCZRAXRFQ : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.TwoLimitSequence) :=
  propLogicHSOW4744KAQM _ _ factJXXVUN3JUF4M (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.TwoLimitSequence)))
theorem factOQZ6EDWG36TU : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicNKU4AAMQSKQG _ _ fact3T2ZCZRAXRFQ («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.TwoLimitSequence)))
theorem factDI6CL75Q2AM7 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem factLB7ZCZGV7DGN : ¬(TopologyByExample.SemiregularSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_semiregularSpace
theorem factQSI4SAOUI3B7 : ¬(RegularSpace TopologyByExample.TwoLimitSequence) :=
  propLogicHSOW4744KAQM _ _ factLB7ZCZGV7DGN (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.TwoLimitSequence)))
theorem factPCEFPY6XIALI : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.TwoLimitSequence) :=
  propLogicNDFIW4KYMVYV _ _ _ factDI6CL75Q2AM7 factQSI4SAOUI3B7 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact5TPDP6M7GTEQ : ¬(NormalSpace TopologyByExample.TwoLimitSequence) :=
  propLogicHSOW4744KAQM _ _ factPCEFPY6XIALI (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.TwoLimitSequence)))
theorem factQ5GYVL4DU3TD : ¬(CompletelyNormalSpace TopologyByExample.TwoLimitSequence) :=
  propLogicHSOW4744KAQM _ _ fact5TPDP6M7GTEQ (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.TwoLimitSequence)))
theorem factSHYOEEUM5U3E : ¬(CompletelyNormalSpace (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicAHLBXSEGHYIE _ _ factQ5GYVL4DU3TD («conditional_rule.countable-power-completely-normal» (X := (TopologyByExample.TwoLimitSequence)))
theorem factATYEMI4WHKP5 : ¬(CompletelyRegularSpace TopologyByExample.TwoLimitSequence) :=
  propLogicHSOW4744KAQM _ _ factQSI4SAOUI3B7 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact62ZOARITRIMY : ¬(CompletelyRegularSpace (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicNKU4AAMQSKQG _ _ factATYEMI4WHKP5 («conditional_rule.countable-power-completely-regular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact6ZRKVMLWUV4H : CountablyCompactSpace (ℕ → (TopologyByExample.TwoLimitSequence)) :=
  propLogic2ONNXVYZFURY _ _ factJD3WU6I2P3NS (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (ℕ → (TopologyByExample.TwoLimitSequence))))
theorem factQRDS2S3OIFY3 : TopologyByExample.CountablyParacompactSpace (ℕ → (TopologyByExample.TwoLimitSequence)) :=
  propLogic2ONNXVYZFURY _ _ fact6ZRKVMLWUV4H (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (ℕ → (TopologyByExample.TwoLimitSequence))))
theorem factTLLUR4JVGLF5 : TopologyByExample.CountablyMetacompactSpace (ℕ → (TopologyByExample.TwoLimitSequence)) :=
  propLogicOVQ5B3QYRHE2 _ _ factQRDS2S3OIFY3 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℕ → (TopologyByExample.TwoLimitSequence))))
theorem factMSJHAVOBOI5G : ¬(ExtremallyDisconnected TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
theorem factKP5WLMSYAQEF : ¬(DiscreteTopology TopologyByExample.TwoLimitSequence) :=
  propLogicHSOW4744KAQM _ _ factMSJHAVOBOI5G (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem factLT7DNC7WZHNH : ¬(Subsingleton TopologyByExample.TwoLimitSequence) :=
  propLogicBTI3WTX5LYSO _ _ factKP5WLMSYAQEF (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem factQOX35KY5ZHXA : ¬(DiscreteTopology (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicQVVFWS6YJUX6 _ _ factLT7DNC7WZHNH («conditional_rule.countable-power-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem factNU4GPMLTEC3X : ¬(T25Space TopologyByExample.TwoLimitSequence) :=
  propLogicBTI3WTX5LYSO _ _ factID5XE6YN3MQB (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem factYDJT4TOVXWJY : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TwoLimitSequence) :=
  propLogicHSOW4744KAQM _ _ factNU4GPMLTEC3X (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.TwoLimitSequence)))
theorem factK4GN2ZSYXVIW : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicNKU4AAMQSKQG _ _ factYDJT4TOVXWJY («conditional_rule.countable-power-functionally-hausdorff» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact7E62GUDEG76D : TotallyDisconnectedSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instTotallyDisconnectedSpace
theorem factIR66CD2MOISA : ¬(PreconnectedSpace TopologyByExample.TwoLimitSequence) :=
  propLogicT6Q6UI2ZKA6R _ _ _ fact7E62GUDEG76D factKP5WLMSYAQEF (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem factX6EPMTSPORAP : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.TwoLimitSequence) :=
  propLogicBTI3WTX5LYSO _ _ factIR66CD2MOISA (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.TwoLimitSequence)))
theorem factDGJHXRSGV7UG : ¬(LocallyPathConnectedSpace (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogic5Q76PBUOZFX5 _ _ _ factX6EPMTSPORAP («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.TwoLimitSequence)))
theorem factCOIRCBQH3M4V : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicHSOW4744KAQM _ _ factDGJHXRSGV7UG (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ → (TopologyByExample.TwoLimitSequence))))
theorem factVXJNELVHZPZA : ¬(LocallyConnectedSpace (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicT2NUDEUJ2DD7 _ _ _ factIR66CD2MOISA («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.TwoLimitSequence)))
theorem factN7WGSRLNSFKT : ¬(TopologicalSpace.MetrizableSpace (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicNKU4AAMQSKQG _ _ factJXXVUN3JUF4M («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.TwoLimitSequence)))
theorem factM4DF3MGIT2LA : ¬(NormalSpace (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicAHLBXSEGHYIE _ _ fact5TPDP6M7GTEQ («conditional_rule.countable-power-normal» (X := (TopologyByExample.TwoLimitSequence)))
theorem factP6DJSQQ7GPAX : ¬(PerfectlyNormalSpace TopologyByExample.TwoLimitSequence) :=
  propLogicBTI3WTX5LYSO _ _ factQ5GYVL4DU3TD (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.TwoLimitSequence)))
theorem factZHKGCSE36P2S : ¬(PerfectlyNormalSpace (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicAHLBXSEGHYIE _ _ factP6DJSQQ7GPAX («conditional_rule.countable-power-perfectly-normal» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact47Q5DNG2QC4R : ¬(RegularSpace (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicNKU4AAMQSKQG _ _ factQSI4SAOUI3B7 («conditional_rule.countable-power-regular» (X := (TopologyByExample.TwoLimitSequence)))
theorem factABBJS2C4ZZ3S : ¬(TopologyByExample.ScatteredSpace (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicQVVFWS6YJUX6 _ _ factLT7DNC7WZHNH («conditional_rule.countable-power-scattered» (X := (TopologyByExample.TwoLimitSequence)))
theorem factVSORFLIMS2MT : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.TwoLimitSequence) :=
  propLogicBTI3WTX5LYSO _ _ factIR66CD2MOISA (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.TwoLimitSequence)))
theorem factN4NUDZESZJQZ : ¬(TopologyByExample.StronglyConnectedSpace (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicNKU4AAMQSKQG _ _ factVSORFLIMS2MT («conditional_rule.countable-power-strongly-connected» (X := (TopologyByExample.TwoLimitSequence)))
theorem factBRMP42OEOMBU : T0Space TopologyByExample.TwoLimitSequence :=
  propLogicOVQ5B3QYRHE2 _ _ factDI6CL75Q2AM7 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact5QMGYMN3TUBS : T0Space (ℕ → (TopologyByExample.TwoLimitSequence)) :=
  propLogic4PMWLDHUWOJX _ _ factBRMP42OEOMBU («conditional_rule.countable-power-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem factX3WYHJRVO6MQ : T1Space (ℕ → (TopologyByExample.TwoLimitSequence)) :=
  propLogic4PMWLDHUWOJX _ _ factDI6CL75Q2AM7 («conditional_rule.countable-power-t1» (X := (TopologyByExample.TwoLimitSequence)))
theorem factAP6QSGV7ELVW : ¬(T2Space (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicNKU4AAMQSKQG _ _ factID5XE6YN3MQB («conditional_rule.countable-power-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem factYWZJ2UY5QHFE : TotallyDisconnectedSpace (ℕ → (TopologyByExample.TwoLimitSequence)) :=
  propLogic4PMWLDHUWOJX _ _ fact7E62GUDEG76D («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem factYBSJ6U7RSKOC : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TwoLimitSequence :=
  propLogic2ONNXVYZFURY _ _ fact7E62GUDEG76D (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem factSMQ363R73QBR : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (TopologyByExample.TwoLimitSequence)) :=
  propLogic4PMWLDHUWOJX _ _ factYBSJ6U7RSKOC («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem factXCWT4IACQJ35 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogicBTI3WTX5LYSO _ _ factID5XE6YN3MQB (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem factXKABY3XVD35C : ¬(TotallySeparatedSpace (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicNKU4AAMQSKQG _ _ factXCWT4IACQJ35 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.TwoLimitSequence)))
theorem factLKPHFRVLXRHX : ¬(T25Space (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicNKU4AAMQSKQG _ _ factNU4GPMLTEC3X («conditional_rule.countable-power-urysohn» (X := (TopologyByExample.TwoLimitSequence)))
theorem factRP6OANZ5CSJK : ¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence) :=
  propLogicCEAWPNL42FWE _ _ _ factBRMP42OEOMBU factXCWT4IACQJ35 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoLimitSequence)))
theorem factEAE5YNZVFDP5 : ¬(ZeroDimensionalSpace (ℕ → (TopologyByExample.TwoLimitSequence))) :=
  propLogicNKU4AAMQSKQG _ _ factRP6OANZ5CSJK («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)))
theorem factXOBO2ILNO2ST : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem factRSWT63ZE73VV : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem factJY2G4VY62ZXB : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact4Z7JRZS7IMMT : ¬(Finite ℕ) :=
  have h1542 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1542
  (by
    let X := ℕ
    let h_infinite := h1542
    exact (Infinite.not_finite))
theorem fact5LENA632WBRE : ¬(Subsingleton ℕ) :=
  propLogicBTI3WTX5LYSO _ _ fact4Z7JRZS7IMMT (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem factDQCLL237R5QM : ¬(TopologyByExample.ArcConnectedSpace ℕ) :=
  propLogicPO62FX7M2V75 _ _ _ factJY2G4VY62ZXB fact5LENA632WBRE (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℕ)))
theorem factVFGF4EY7LHEF : ¬(CompactSpace ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact4Z7JRZS7IMMT (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem factAYT723KE6FN7 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factSP3NJSIZJDEP : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h1551 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h1550 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic2ONNXVYZFURY (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) factRSWT63ZE73VV h1551
    exact h1550
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factIE2UXFCC4CJ2 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h1552 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h1549 : CompletelyNormalSpace ℕ := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) factSP3NJSIZJDEP h1552
    exact h1549
theorem factNNUUC6HDAYDH : CompletelyRegularSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factXOBO2ILNO2ST (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem factXTPYIX4NOJ7A : ¬(PreconnectedSpace ℕ) :=
  propLogicNXLAYIACK4BU _ _ _ factRSWT63ZE73VV fact5LENA632WBRE (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem factHOXYCXMPGV2K : Countable ℕ :=
  have h1558 : Countable ℕ := inferInstance
  let : Countable ℕ := h1558
  (by
    let X := ℕ
    let h_countable := h1558
    exact (inferInstance))
theorem factAXLUVNBQBBT5 : LindelofSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factHOXYCXMPGV2K (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem factYNZJ2RJSQ7MD : ¬(CountablyCompactSpace ℕ) :=
  propLogic7P4VMALEVM6E _ _ _ factAXLUVNBQBBT5 factVFGF4EY7LHEF (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem factXFDATRHTUPNV : TopologyByExample.FullyT4Space ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem factHESWJYE57OVY : TopologyByExample.CountablyParacompactSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factXFDATRHTUPNV (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (ℕ)))
theorem factVOUKXCGCTBXT : TopologyByExample.CountablyMetacompactSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factHESWJYE57OVY (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℕ)))
theorem fact7HBBQ7VOZAEG : TopologyByExample.DoorSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-door» (X := (ℕ)))
theorem fact344NQGVQIHRB : ExtremallyDisconnected ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (ℕ)))
theorem fact653MRF5ZY6ZJ : T0Space ℕ :=
  propLogic2ONNXVYZFURY _ _ factJY2G4VY62ZXB (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem factPLUVA3LUI2T6 : TopologyByExample.FunctionallyHausdorffSpace ℕ :=
  propLogicB6XQEAJICZUX _ _ _ factNNUUC6HDAYDH fact653MRF5ZY6ZJ (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionA2PR2OKYK3HD : Nonempty ℕ := by
  have h1579 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1579
  have h1578 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1579
    exact (inferInstance))
  exact h1578
theorem factGVLYW6TCTDSW : TopologyByExample.HasClosedPoint ℕ :=
  have _h1580 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogic2ONNXVYZFURY _ _ fact7HBBQ7VOZAEG (fun _ ↦ «conditional_rule.door-implies-has-closed-point» (X := (ℕ)))
theorem fact3PQJRGBLGRZY : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem factMAMG6PV54DBP : ParacompactSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ fact3PQJRGBLGRZY (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact56UIXQUCQDF3 : ¬(PreirreducibleSpace ℕ) :=
  propLogic7P4VMALEVM6E _ _ _ factMAMG6PV54DBP factVFGF4EY7LHEF (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (ℕ)))
theorem factQUSCBL7LVETD : TopologyByExample.LocallyArcConnectedSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (ℕ)))
theorem fact276S4DMEXZMQ : LocallyConnectedSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact2XHWSS6LAT5I : LocallyPathConnectedSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factQUSCBL7LVETD (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℕ)))
theorem factDHN4FM4ZTBS6 : NormalSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factXFDATRHTUPNV (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem factT4453DI6ZQRH : TopologyByExample.PSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-p-space» (X := (ℕ)))
theorem fact6HBVRYYHNB2Q : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogicBTI3WTX5LYSO _ _ factXTPYIX4NOJ7A (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact45YKFKH25IPO : PerfectlyNormalSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ fact3PQJRGBLGRZY (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ)))
theorem fact64RFBAA7DS3F : RegularSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factNNUUC6HDAYDH (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem factSKNEE3JBF5W7 : T2Space ℕ :=
  propLogic2ONNXVYZFURY _ _ fact3PQJRGBLGRZY (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem factG5PORWJIVUXF : TopologyByExample.SequentiallyDiscreteSpace ℕ :=
  propLogicB6XQEAJICZUX _ _ _ fact344NQGVQIHRB factSKNEE3JBF5W7 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ)))
theorem factHYCVWLLJRNH3 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogicBTI3WTX5LYSO _ _ factXTPYIX4NOJ7A (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
theorem factJLP57V5TYRIU : T1Space ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factSKNEE3JBF5W7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem factBDRKDOJASCVW : ZeroDimensionalSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem factELKY6ICUKC7W : TotallySeparatedSpace ℕ :=
  propLogicILAKSUV5ZV37 _ _ _ factBDRKDOJASCVW fact653MRF5ZY6ZJ (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem factUVHLNSEAZAAW : TotallyDisconnectedSpace ℕ :=
  propLogicOVQ5B3QYRHE2 _ _ factELKY6ICUKC7W (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem factYH63BDNP45YY : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factG5PORWJIVUXF (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ)))
theorem factZH2XTI7XIGLY : ¬(TopologyByExample.UltraconnectedSpace ℕ) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factQUSCBL7LVETD factDQCLL237R5QM (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (ℕ)))
theorem factST32S2EL7MQY : T25Space ℕ :=
  propLogicIRMZMUXRMMDI _ _ _ fact653MRF5ZY6ZJ fact64RFBAA7DS3F (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (ℕ)))
theorem factCB4WWIUZAGXW : WeaklyLocallyCompactSpace ℕ :=
  propLogic2ONNXVYZFURY _ _ factRSWT63ZE73VV (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem factJGBWZRKHOPI6 : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.arcConnectedSpace_real_prod_indiscrete
theorem factORBRTPO755C3 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAS4LBJNNV7EO : Nonempty ℝ := by
  have h1627 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1627
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionF637V35DXUHK : Nonempty (WithTopology Bool ⊤) := by
  have h1630 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1630
  have h1629 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1630
    exact (inferInstance))
  exact h1629
theorem factYXGLVZMC2UUX : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1628 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1631 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicLPSBYM6D73SM _ _ _ factORBRTPO755C3 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact7ZPYWRBO3O65 : Countable (WithTopology Bool ⊤) := inferInstance
theorem factPG3ZXG4WNWDW : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem factGWYDRVQFV4XW : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h1639 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1639
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1639
    exact (not_subsingleton X))
theorem factKCJH4DMAGQGF : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic35ABAMOZBBM3 _ _ _ factPG3ZXG4WNWDW factGWYDRVQFV4XW (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem factKDTYPFJZPPPR : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogicHSOW4744KAQM _ _ factKCJH4DMAGQGF (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact652PUIYQWFLQ : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogicPO62FX7M2V75 _ _ _ fact7ZPYWRBO3O65 factKDTYPFJZPPPR (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem factV5WFILIHGNTY : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1643 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1644 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ fact652PUIYQWFLQ («conditional_rule.product-completely-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factUYZNWAUJWACQ : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem factB4JGZY4LXYNG : CompletelyRegularSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factUYZNWAUJWACQ (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem factTLY4ZTSNHBWJ : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem factL32QQS7C3PMJ : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factTLY4ZTSNHBWJ (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem factZH4G6CYID6K3 : CompletelyRegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogicIRMZMUXRMMDI _ _ _ factB4JGZY4LXYNG factL32QQS7C3PMJ (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factNJHBFIV6BQT5 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem factGL3NJRTX2I7V : PreconnectedSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factNJHBFIV6BQT5 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem factJAQ4XYEH7XSL : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem factJ5IRDAD5YVEW : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogicIRMZMUXRMMDI _ _ _ factGL3NJRTX2I7V factJAQ4XYEH7XSL (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factVHAUSWYPUWPE : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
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
theorem factPSYBIFCRYUXC : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem factYKIZMQEO6HX5 : ¬(Subsingleton ℝ) :=
  have _h1672 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicBTI3WTX5LYSO _ _ factPSYBIFCRYUXC (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem factYQUULD2MIZOO : ¬(DiscreteTopology ℝ) :=
  propLogicYBXLQPAK6EFF _ _ _ factGL3NJRTX2I7V factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact6A5CCQ7NE43B : ¬(DiscreteTopology (ℝ × WithTopology Bool ⊤)) :=
  have _h1675 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicAHLBXSEGHYIE _ _ factYQUULD2MIZOO («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factBIUM44ARZFHM : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact4RDGSMGKHSNZ : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factBIUM44ARZFHM (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem factZUERDMJJGY7S : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogicNXLAYIACK4BU _ _ _ fact4RDGSMGKHSNZ factGWYDRVQFV4XW (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem factDEH5RHXXED4D : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1684 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1685 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factZUERDMJJGY7S («conditional_rule.product-functionally-hausdorff» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factEBUKQLY4W6LC : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem factU2IQXI6FNK2D : BaireSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factEBUKQLY4W6LC (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem factL2R2SRW6CPR6 : T2Space ℝ :=
  propLogic2ONNXVYZFURY _ _ factVHAUSWYPUWPE (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem factX7E4JT5B7UY7 : T1Space ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factL2R2SRW6CPR6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem factMZ2LXXFHRAEG : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factUYZNWAUJWACQ (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact2DAQQPSB2EQA : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factMZ2LXXFHRAEG (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem factFH3OWNN27C3T : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic7P4VMALEVM6E _ _ _ fact2DAQQPSB2EQA factYQUULD2MIZOO (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem factDKTPOFOVOVIS : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogicPO62FX7M2V75 _ _ _ factPG3ZXG4WNWDW factGWYDRVQFV4XW (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem factTITVBCTAMPG2 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic35ABAMOZBBM3 _ _ _ factJAQ4XYEH7XSL factDKTPOFOVOVIS (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem factNBXRTTTCDRFO : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × WithTopology Bool ⊤)) :=
  have _h1704 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1705 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicQWFQQCRFSO4E _ _ _ _ _ _ _ _ _ _ _ _ _ factU2IQXI6FNK2D factX7E4JT5B7UY7 factFH3OWNN27C3T factTITVBCTAMPG2 («conditional_rule.product-cds-polish-clauses» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factITOVDIJKCKNP : TopologyByExample.LocallyArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.locallyArcConnectedSpace_real_prod_indiscrete
theorem factHIY47BYKDU7T : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact7DCE5OJAYXNO : LocallyConnectedSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factHIY47BYKDU7T (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem factBJR7HKO5YGIG : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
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
  have _h1726 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1727 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factUJAGURTZF7AC («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factMJN5IHBHX6WV : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factTB5I4RNN73P3 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h1732 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h1731 : CompletelyNormalSpace ℝ := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) factMJN5IHBHX6WV h1732
    exact h1731
theorem factJ4K7KO3GOQDP : NormalSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factTB5I4RNN73P3 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem factJANRXGG2O446 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factL32QQS7C3PMJ (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem factUWBGGNRMGTLZ : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem factO5QLPS4HJ2JX : NormalSpace (ℝ × WithTopology Bool ⊤) :=
  propLogicPPL7OMC3NRCL _ _ _ _ _ _ _ _ _ _ _ factJ4K7KO3GOQDP factCX7CKJQ77EQD factYAKHD3O6Y4ON factJANRXGG2O446 factUWBGGNRMGTLZ («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factUDQTJVNBJUL3 : ParacompactSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factVHAUSWYPUWPE (fun _ ↦ «conditional_rule.cw-complex-implies-paracompact» (X := (ℝ)))
theorem factUKVUSQKU6AB7 : ParacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogicHJ7NRQ5DKLIA _ _ _ factUDQTJVNBJUL3 factYAKHD3O6Y4ON («conditional_rule.product-paracompact-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact6JXZUYXXKLR3 : TopologyByExample.PathPreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factJGBWZRKHOPI6 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem factD4LMTRH63KUP : RegularSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factB4JGZY4LXYNG (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem factYWKRSLDKYASY : RegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogicIRMZMUXRMMDI _ _ _ factD4LMTRH63KUP factJANRXGG2O446 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factOG5B6N4W6UW6 : ¬(TopologyByExample.ScatteredSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1749 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1750 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factKDTYPFJZPPPR («conditional_rule.product-scattered» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact7XHI76OIPEEC : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1753 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1754 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factKCJH4DMAGQGF («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factSAH5LEWGYR3K : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ factKCJH4DMAGQGF (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem factEPGQOGZGGHPF : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1759 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1760 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factSAH5LEWGYR3K («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factMDEX2DLSTAXU : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1763 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1764 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factOVDU2AATGVRE («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factEPLJ3LZKYFI2 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1767 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1768 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factTITVBCTAMPG2 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factASQC6AUVKPC3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factBJR7HKO5YGIG factDKTPOFOVOVIS (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem factI7TWJLA4QK73 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1773 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1774 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factASQC6AUVKPC3 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factTPQGQP3LBWUD : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ factOVDU2AATGVRE (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem factDBTVCLMMTQ2J : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1779 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1780 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factTPQGQP3LBWUD («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factJ5YYMDNKBJA5 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ factOVDU2AATGVRE (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem factUIHGDOAZ4VNR : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h1785 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1786 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factJ5YYMDNKBJA5 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factOBB7RUMJQ4XD : ¬(IndiscreteTopology ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factORBRTPO755C3 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem factPSEDOHEBRWAM : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic35ABAMOZBBM3 _ _ _ factGL3NJRTX2I7V factOBB7RUMJQ4XD (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem factQF6SSD6LHR3G : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h1793 : Nonempty ℝ := conditionAS4LBJNNV7EO
  have _h1794 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicLPSBYM6D73SM _ _ _ factPSEDOHEBRWAM («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem factBZG7HFYQ5O36 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_arcConnectedSpace
theorem factLYI2M6TSIPAJ : ∃ s : Set TopologyByExample.EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.EverywhereDoubledLine.exists_closed_discrete_continuum_le
theorem factFXPCTTN6QQ62 : ¬(TopologyByExample.LocallyRelativelyCompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_locallyRelativelyCompactSpace
theorem factY7BSG4WCGLOC : ¬(CompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogicHSOW4744KAQM _ _ factFXPCTTN6QQ62 (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factYECSI2SS3T7V : TopologyByExample.PathPreconnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.pathPreconnectedSpace
theorem factDD4UVHFJE5NQ : ¬(T2Space TopologyByExample.EverywhereDoubledLine) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factYECSI2SS3T7V factBZG7HFYQ5O36 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact4HXAD7EPJZFM : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogicHSOW4744KAQM _ _ factDD4UVHFJE5NQ (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factHS243Y24233M : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogicHSOW4744KAQM _ _ fact4HXAD7EPJZFM (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factV2QDZWCNY34Y : TopologicalSpace.SeparableSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.separableSpace
theorem factZPDX7AYPYLQU : ¬(NormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogicMCO6OSH4VP54 _ _ _ factV2QDZWCNY34Y factLYI2M6TSIPAJ (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.EverywhereDoubledLine)) (h2 := h2))
theorem factTFG55SIKYKAA : ¬(CompletelyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogicHSOW4744KAQM _ _ factZPDX7AYPYLQU (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factFCDXI7BS4S6W : ¬(TopologyByExample.SemiregularSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_semiregularSpace
theorem factMCTYYJ7XJCCD : ¬(RegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogicHSOW4744KAQM _ _ factFCDXI7BS4S6W (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factRG2N47OQQZR7 : ¬(CompletelyRegularSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogicHSOW4744KAQM _ _ factMCTYYJ7XJCCD (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factUSU4PM3E54OG : PreconnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogicOVQ5B3QYRHE2 _ _ factYECSI2SS3T7V (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factZ33PKOSF4IA6 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_countablyMetacompactSpace
theorem factT3IGK5CSYSYY : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogicBTI3WTX5LYSO _ _ factZ33PKOSF4IA6 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact7RA676QCISBJ : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_sigmaLocallyFiniteKNetwork
theorem factFTDRCVP7ORG4 : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.EverywhereDoubledLine) :=
  propLogicHSOW4744KAQM _ _ fact7RA676QCISBJ (fun _ ↦ «conditional_rule.sigma-locally-finite-base-implies-sigma-locally-finite-k-network» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact5IVGT44SO23Z : ¬(DiscreteTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogicHSOW4744KAQM _ _ factFTDRCVP7ORG4 (fun _ ↦ «conditional_rule.discrete-implies-sigma-locally-finite-base» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factV5FIFJI7U5L4 : ¬(T25Space TopologyByExample.EverywhereDoubledLine) :=
  propLogicBTI3WTX5LYSO _ _ factDD4UVHFJE5NQ (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact7Y26Y47QNLM3 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogicHSOW4744KAQM _ _ factV5FIFJI7U5L4 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factZF434N4AM74Q : T1Space TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionZIXKL2OFIPAW : Nonempty TopologyByExample.EverywhereDoubledLine := by
  have h1825 : Nonempty TopologyByExample.EverywhereDoubledLine := inferInstance
  exact h1825
theorem factA77PRLMO7O6X : TopologyByExample.HasClosedPoint TopologyByExample.EverywhereDoubledLine :=
  have _h1826 : Nonempty TopologyByExample.EverywhereDoubledLine := conditionZIXKL2OFIPAW
  propLogicOVQ5B3QYRHE2 _ _ factZF434N4AM74Q (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factMGC3BPLDSEUF : TopologyByExample.HomogeneousSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.homogeneous
theorem factJFE7PS44DRXX : ¬(Subsingleton TopologyByExample.EverywhereDoubledLine) :=
  propLogicBTI3WTX5LYSO _ _ factBZG7HFYQ5O36 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factLQIH6H37BAKE : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.EverywhereDoubledLine) :=
  propLogicRHSWXM3IPVYI _ _ _ _ factMGC3BPLDSEUF factZF434N4AM74Q factJFE7PS44DRXX (fun _ _ _ ↦ «conditional_rule.homogeneous-has-dispersion-point-t1-implies-subsingleton» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factZA742MEY3AAK : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.EverywhereDoubledLine := TopologyByExample.EverywhereDoubledLine.locallyArcConnectedSpace
theorem factOEJ5MHAJ24QG : ¬(IndiscreteTopology TopologyByExample.EverywhereDoubledLine) :=
  propLogic4UB2S7LKD7V7 _ _ _ factZA742MEY3AAK factBZG7HFYQ5O36 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factDOOOXJRLYVRG : LocallyPathConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogic2ONNXVYZFURY _ _ factZA742MEY3AAK (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factORW2UOTZ6TNM : LocallyConnectedSpace TopologyByExample.EverywhereDoubledLine :=
  propLogicOVQ5B3QYRHE2 _ _ factDOOOXJRLYVRG (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact4JJ5R5TKEBYT : ¬(ParacompactSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogicBTI3WTX5LYSO _ _ factT3IGK5CSYSYY (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factZB73O77QZD27 : ¬(PerfectlyNormalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogicBTI3WTX5LYSO _ _ factT3IGK5CSYSYY (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factZ6ETQRJLN3HR : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.EverywhereDoubledLine) := TopologyByExample.EverywhereDoubledLine.not_pseudocompactSpace
theorem factEITUXIB4MRYV : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogicBTI3WTX5LYSO _ _ factZ6ETQRJLN3HR (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factA5TTOH4GBNDL : ¬(TopologyByExample.ScatteredSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogicZZGHTQPGM6GV _ _ _ factYECSI2SS3T7V factEITUXIB4MRYV (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem fact2BLEQCVSIU6D : T0Space TopologyByExample.EverywhereDoubledLine :=
  propLogicOVQ5B3QYRHE2 _ _ factZF434N4AM74Q (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factJ64ZH42XLZAZ : ¬(TotallyDisconnectedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic35ABAMOZBBM3 _ _ _ factUSU4PM3E54OG factJFE7PS44DRXX (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factVQDVGJDKIJBZ : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogicCEAWPNL42FWE _ _ _ factYECSI2SS3T7V factJFE7PS44DRXX (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factLQQKZFPW3DBK : ¬(TotallySeparatedSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogicBTI3WTX5LYSO _ _ factDD4UVHFJE5NQ (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factOU2KOQUYISM5 : ¬(ZeroDimensionalSpace TopologyByExample.EverywhereDoubledLine) :=
  propLogic35ABAMOZBBM3 _ _ _ factUSU4PM3E54OG factOEJ5MHAJ24QG (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.EverywhereDoubledLine)))
theorem factPJ36HVZSNPPQ : TopologyByExample.FullyT4Space Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact2Z2N3JNLBD7K : TopologyByExample.CountablyParacompactSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ factPJ36HVZSNPPQ (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (Bool)))
theorem factE7M6LQVML67U : TopologyByExample.CountablyMetacompactSpace Bool :=
  propLogicOVQ5B3QYRHE2 _ _ fact2Z2N3JNLBD7K (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Bool)))
theorem factJIKAH2LTSILV : LocallyConnectedSpace Bool :=
  propLogic2ONNXVYZFURY _ _ fact7MBE5QM3AHDX (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem factPPPRIDBHREQY : NormalSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factPJ36HVZSNPPQ (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact3H2FOOUSLXYX : ParacompactSpace Bool :=
  propLogic2ONNXVYZFURY _ _ factGV3FNNNYAAQM (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (Bool)))
theorem factXYO3DBFPUHW3 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
theorem fact7PJ6JBGUR2DZ : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogicOVQ5B3QYRHE2 _ _ factXYO3DBFPUHW3 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
theorem factCM7OKIFML7RQ : T25Space TopologyByExample.HalfDisc :=
  propLogic2ONNXVYZFURY _ _ fact7PJ6JBGUR2DZ (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
theorem factTFW6YXUETFQI : T2Space TopologyByExample.HalfDisc :=
  propLogicOVQ5B3QYRHE2 _ _ factCM7OKIFML7RQ (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
theorem factRC3HJXWZ64DF : TopologyByExample.PathPreconnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.pathPreconnectedSpace
theorem factD67ZZXISJO3O : TopologyByExample.ArcConnectedSpace TopologyByExample.HalfDisc :=
  propLogicZ5QG5UVBVFQI _ _ _ factTFW6YXUETFQI factRC3HJXWZ64DF (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HalfDisc)))
theorem factUPF5M5HEI5W5 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
theorem factV6OU5WKQ2OW3 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.HalfDisc) :=
  propLogicBTI3WTX5LYSO _ _ factUPF5M5HEI5W5 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
theorem factKZGZMOFXGAXP : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HalfDisc) :=
  propLogicPO62FX7M2V75 _ _ _ factRC3HJXWZ64DF factV6OU5WKQ2OW3 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.HalfDisc)))
theorem factC3CQE2REGCG2 : ∃ s : Set TopologyByExample.HalfDisc, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.HalfDisc.exists_closed_discrete_continuum_le
theorem factHOQT2T2QQGM2 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogicHSOW4744KAQM _ _ factUPF5M5HEI5W5 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
theorem factEDKNEIPNEPX5 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogicHSOW4744KAQM _ _ factHOQT2T2QQGM2 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
theorem factG3EDJGNTIOMX : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
theorem fact2JE2CYR4ZRCY : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogicHSOW4744KAQM _ _ factG3EDJGNTIOMX (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
theorem factNOEMOWAABPIV : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogicHSOW4744KAQM _ _ fact2JE2CYR4ZRCY (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem factALCLE6WTQDFT : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HalfDisc) :=
  propLogicHSOW4744KAQM _ _ factNOEMOWAABPIV (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
theorem factQLBXVZNWXNTE : TopologicalSpace.SeparableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.separableSpace
theorem factLVA6CFUUHFPY : ¬(NormalSpace TopologyByExample.HalfDisc) :=
  propLogicMCO6OSH4VP54 _ _ _ factQLBXVZNWXNTE factC3CQE2REGCG2 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
theorem factROIHD4ZBTMBZ : ¬(CompletelyNormalSpace TopologyByExample.HalfDisc) :=
  propLogicHSOW4744KAQM _ _ factLVA6CFUUHFPY (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HalfDisc)))
theorem factYGQK3YACSHTY : ¬(CompletelyRegularSpace TopologyByExample.HalfDisc) :=
  propLogicHSOW4744KAQM _ _ fact2JE2CYR4ZRCY (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem factYS5POBGXAES7 : PreconnectedSpace TopologyByExample.HalfDisc :=
  propLogicOVQ5B3QYRHE2 _ _ factRC3HJXWZ64DF (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HalfDisc)))
theorem factVWEBMGCTQJNU : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.countablyMetacompactSpace
theorem factP6DRWFTVMQQM : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HalfDisc) :=
  propLogicMCO6OSH4VP54 _ _ _ factQLBXVZNWXNTE factC3CQE2REGCG2 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.HalfDisc)) (h2 := h2))
theorem factWEWYKQWEDQEV : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogicHSOW4744KAQM _ _ factNOEMOWAABPIV (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
theorem factRVJKFDLUZAG2 : TopologyByExample.LocallyMetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.LocalMore.half_disc
theorem fact43LXQHA6Z3RU : TopologyByExample.LocallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogicOVQ5B3QYRHE2 _ _ factRVJKFDLUZAG2 (fun _ ↦ «conditional_rule.locally-metrizable-implies-locally-hausdorff» (X := (TopologyByExample.HalfDisc)))
theorem factW36NWU44IXR6 : T1Space TopologyByExample.HalfDisc :=
  propLogic2ONNXVYZFURY _ _ fact43LXQHA6Z3RU (fun _ ↦ «conditional_rule.locally-hausdorff-implies-t1» (X := (TopologyByExample.HalfDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionFHCKNTUB24GG : Nonempty TopologyByExample.HalfDisc := by
  have h1907 : Nonempty TopologyByExample.HalfDisc := inferInstance
  exact h1907
theorem factRMZMNFQC4PUY : TopologyByExample.HasClosedPoint TopologyByExample.HalfDisc :=
  have _h1908 : Nonempty TopologyByExample.HalfDisc := conditionFHCKNTUB24GG
  propLogicOVQ5B3QYRHE2 _ _ factW36NWU44IXR6 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HalfDisc)))
theorem factTYNDWKXRIZQS : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HalfDisc) :=
  propLogicBTI3WTX5LYSO _ _ factKZGZMOFXGAXP (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HalfDisc)))
theorem fact3PTDFSTHCQEQ : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.locallyArcConnectedSpace
theorem fact5O35IIUAA5Z3 : LocallyPathConnectedSpace TopologyByExample.HalfDisc :=
  propLogic2ONNXVYZFURY _ _ fact3PTDFSTHCQEQ (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact5CBPGRCHN27B : LocallyConnectedSpace TopologyByExample.HalfDisc :=
  propLogicOVQ5B3QYRHE2 _ _ fact5O35IIUAA5Z3 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact4PPCF5KEVCD5 : ¬(ParacompactSpace TopologyByExample.HalfDisc) :=
  propLogicBTI3WTX5LYSO _ _ factP6DRWFTVMQQM (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HalfDisc)))
theorem fact65X4A7QTCBJK : ¬(PerfectlyNormalSpace TopologyByExample.HalfDisc) :=
  propLogicBTI3WTX5LYSO _ _ factP6DRWFTVMQQM (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HalfDisc)))
theorem factYWGQKJK27JNB : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HalfDisc) :=
  propLogicZZGHTQPGM6GV _ _ _ factRC3HJXWZ64DF factV6OU5WKQ2OW3 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.HalfDisc)))
theorem factWSXGKIIIY36V : T0Space TopologyByExample.HalfDisc :=
  propLogicOVQ5B3QYRHE2 _ _ factW36NWU44IXR6 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HalfDisc)))
theorem factA7QBE7RZDSOG : ¬(TotallyDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic35ABAMOZBBM3 _ _ _ factYS5POBGXAES7 factWEWYKQWEDQEV (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
theorem factXJOKD5DI55NF : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HalfDisc) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact5O35IIUAA5Z3 factWEWYKQWEDQEV (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HalfDisc)))
theorem factFUQO5FWQQHLS : ¬(TotallySeparatedSpace TopologyByExample.HalfDisc) :=
  propLogicBTI3WTX5LYSO _ _ factA7QBE7RZDSOG (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.HalfDisc)))
theorem factVC2VMLVMYMAS : ¬(WeaklyLocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogicHXGCY2TARWSJ _ _ _ factTFW6YXUETFQI fact2JE2CYR4ZRCY (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem factTHKJP6GTHFMD : ¬(ZeroDimensionalSpace TopologyByExample.HalfDisc) :=
  propLogicBTI3WTX5LYSO _ _ factYGQK3YACSHTY (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.HalfDisc)))
theorem factRV2QDCIYIQ2Q : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.totallyPathDisconnectedSpace
theorem factKVZAFXCEOYYP : ¬(Subsingleton TopologyByExample.HewittBernsteinTPD.Space) := TopologyByExample.HewittBernsteinTPD.not_subsingleton
theorem fact7UDRV4VV2QWY : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicNDFIW4KYMVYV _ _ _ factRV2QDCIYIQ2Q factKVZAFXCEOYYP (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factZRIKYCGDWOCP : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ fact7UDRV4VV2QWY (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact2KP2NMD2HGJM : RegularSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.regularSpace
theorem factUKEEYBRV5IFO : R1Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact2KP2NMD2HGJM (fun _ ↦ «conditional_rule.regular-implies-r1» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factYD26U7HPJTU6 : T1Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factRV2QDCIYIQ2Q (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factTXDP5UVAWTNV : T0Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factYD26U7HPJTU6 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factT4O6NMT2EJ4J : T2Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factUKEEYBRV5IFO factTXDP5UVAWTNV (fun _ _ ↦ «conditional_rule.r1-t0-implies-t2» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factQQLMTEGWZOEQ : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.stronglyConnectedSpace
theorem fact6QM57ZGNU4XL : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact7UDRV4VV2QWY (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact5ACKUZYDP7KE : ¬(NormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factQQLMTEGWZOEQ fact6QM57ZGNU4XL (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factWG2MZRXFJQOG : ¬(CompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factT4O6NMT2EJ4J fact5ACKUZYDP7KE (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact5CRLUQZ5CW6W : LocallyConnectedSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.locallyConnectedSpace
theorem factPTJSBHIOLQZW : PreconnectedSpace TopologyByExample.HewittBernsteinTPD.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factQQLMTEGWZOEQ (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factQFM7IOZ2LCPJ : ¬(LocallyPathConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factPTJSBHIOLQZW fact7UDRV4VV2QWY (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factQA4IOMGF6NB3 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicPO62FX7M2V75 _ _ _ fact5CRLUQZ5CW6W factQFM7IOZ2LCPJ (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factN5XN6CA3EMGS : ¬(CompletelyNormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ fact5ACKUZYDP7KE (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact2B3LAFT2D7W3 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factQQLMTEGWZOEQ factKVZAFXCEOYYP (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factBRGIC2ORURJF : ¬(CompletelyRegularSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factTXDP5UVAWTNV fact2B3LAFT2D7W3 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factHROQEEQAFKC4 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittBernsteinTPD.Space := TopologyByExample.HewittBernsteinTPD.countablyMetacompactSpace
theorem factEBSPZNJW3KWW : ¬(DiscreteTopology TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factPTJSBHIOLQZW factKVZAFXCEOYYP (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionPBRH4J3KFKYV : Nonempty TopologyByExample.HewittBernsteinTPD.Space := by
  have h1967 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := inferInstance
  exact h1967
theorem fact7SDTKAMIKWI7 : TopologyByExample.HasClosedPoint TopologyByExample.HewittBernsteinTPD.Space :=
  have _h1968 : Nonempty TopologyByExample.HewittBernsteinTPD.Space := conditionPBRH4J3KFKYV
  propLogicOVQ5B3QYRHE2 _ _ factYD26U7HPJTU6 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factGHBO27R5WNIB : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicPO62FX7M2V75 _ _ _ fact5CRLUQZ5CW6W fact7UDRV4VV2QWY (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factZP3ZZNR3EVNC : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ factQFM7IOZ2LCPJ (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factZMGM76DONAWT : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact2B3LAFT2D7W3 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factDOM4JYDI725M : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicHSOW4744KAQM _ _ factZMGM76DONAWT (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factDIAI5NHOJUJW : ¬(ParacompactSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factT4O6NMT2EJ4J fact5ACKUZYDP7KE (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factWEJQ2JNDC6LX : ¬(PerfectlyNormalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicBTI3WTX5LYSO _ _ factN5XN6CA3EMGS (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factT4LBXNGTPB4L : ¬(TotallyDisconnectedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factPTJSBHIOLQZW factKVZAFXCEOYYP (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factQJDYJAJ4J542 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factYD26U7HPJTU6 factT4LBXNGTPB4L (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact6HLO3L2ZPFRE : ¬(TotallySeparatedSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact2B3LAFT2D7W3 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factQ7ORSMQWK3LZ : T25Space TopologyByExample.HewittBernsteinTPD.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factTXDP5UVAWTNV fact2KP2NMD2HGJM (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem fact4XAOCNHJUG3B : ¬(ZeroDimensionalSpace TopologyByExample.HewittBernsteinTPD.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factTXDP5UVAWTNV fact6HLO3L2ZPFRE (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittBernsteinTPD.Space)))
theorem factQLGIIFKZUJZI : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem factWBE63HWBBZ4I : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem factHJKBVNUPBR2Z : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicHSOW4744KAQM _ _ factWBE63HWBBZ4I (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factN6YDB5JFF6F3 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicNDFIW4KYMVYV _ _ _ factQLGIIFKZUJZI factHJKBVNUPBR2Z (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factL6RTBA2V5EWR : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem factGBCCPTZVNZHO : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogicOVQ5B3QYRHE2 _ _ factL6RTBA2V5EWR (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionFJRABIW6JAYR : Nonempty TopologyByExample.HewittCondensedBernsteinCone := by
  have h1999 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  exact h1999
theorem fact4ZQUYVUCD5QB : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h2000 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := conditionFJRABIW6JAYR
  propLogicOVQ5B3QYRHE2 _ _ factGBCCPTZVNZHO (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factGPZQGY22OWUU : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact5RXZAFXTYMHE : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogicOVQ5B3QYRHE2 _ _ factGPZQGY22OWUU (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factOXPTL5Y64Q5F : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact5RXZAFXTYMHE factHJKBVNUPBR2Z (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factOQNHV74VZXWI : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicPO62FX7M2V75 _ _ _ factQLGIIFKZUJZI factOXPTL5Y64Q5F (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact6F76HTHYIIC6 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact3P4B4LO3AKJU : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
theorem fact7QS3OKBMCITP : T0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogicOVQ5B3QYRHE2 _ _ factGBCCPTZVNZHO (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factCCP7SKSNWEC2 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicCEAWPNL42FWE _ _ _ fact6F76HTHYIIC6 fact3P4B4LO3AKJU (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factWVZRYSZ4BIKY : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogicHXGCY2TARWSJ _ _ _ factGPZQGY22OWUU factN6YDB5JFF6F3 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factSXQ2DBEYNNI2 : T2Space TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.t2Space
theorem factL6VJ4JY2HSCM : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.pathPreconnectedSpace
theorem fact3UGXJLXW44VK : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogicZ5QG5UVBVFQI _ _ _ factSXQ2DBEYNNI2 factL6VJ4JY2HSCM (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem factRVAORQMKX3UB : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.stronglyConnectedSpace
theorem factWLGOTMQNR3QN : TopologyByExample.FSpace TopologyByExample.HewittCondensedComb :=
  propLogicOVQ5B3QYRHE2 _ _ factRVAORQMKX3UB (fun _ ↦ «conditional_rule.strongly-connected-implies-f-space» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact62EFDFZ6FEGK : T1Space TopologyByExample.HewittCondensedComb :=
  propLogicOVQ5B3QYRHE2 _ _ factSXQ2DBEYNNI2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact3B2G6BIH72CX : ¬(Subsingleton TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_subsingleton
theorem fact4YZOPDJZ47V2 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogicCEAWPNL42FWE _ _ _ factL6VJ4JY2HSCM fact3B2G6BIH72CX (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem factGTYIZ6JTPYTJ : ¬(Countable TopologyByExample.HewittCondensedComb) :=
  propLogicPO62FX7M2V75 _ _ _ fact62EFDFZ6FEGK fact4YZOPDJZ47V2 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem factI7PZA4A4YGU6 : ¬(Finite TopologyByExample.HewittCondensedComb) :=
  propLogicBTI3WTX5LYSO _ _ factGTYIZ6JTPYTJ (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.HewittCondensedComb)))
theorem factZFAMZALS7BFB : SequentialSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittBaseCondensation.sequential_comb
theorem fact3EZUI4Y5GHYN : TopologyByExample.CountablyTightSpace TopologyByExample.HewittCondensedComb :=
  propLogicOVQ5B3QYRHE2 _ _ factZFAMZALS7BFB (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.HewittCondensedComb)))
theorem factX6MDU67QOIHX : ¬(TopologyByExample.ContainsBetaNat TopologyByExample.HewittCondensedComb) :=
  propLogic2LID34P6SCUI _ _ fact3EZUI4Y5GHYN (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.HewittCondensedComb)))
theorem factBPT245XDMLKX : ¬(CompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogicWIPU5TZEM5GH _ _ _ _ _ factWLGOTMQNR3QN factSXQ2DBEYNNI2 factI7PZA4A4YGU6 factX6MDU67QOIHX (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (TopologyByExample.HewittCondensedComb)) (h4 := h4))
theorem factEYJUE3D34EXJ : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedComb) :=
  propLogicNXLAYIACK4BU _ _ _ factRVAORQMKX3UB fact3B2G6BIH72CX (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem factPZ3GZ3XB5UTG : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogicBTI3WTX5LYSO _ _ factEYJUE3D34EXJ (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem factHZN7TLWP55EA : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogicHSOW4744KAQM _ _ factPZ3GZ3XB5UTG (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedComb)))
theorem factAWQXFHC3M3XO : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogicHSOW4744KAQM _ _ factHZN7TLWP55EA (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittCondensedComb)))
theorem factGYQJOLNC77MK : RegularSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.regularSpace
theorem fact2DYXDPHK7HLI : R0Space TopologyByExample.HewittCondensedComb :=
  propLogicOVQ5B3QYRHE2 _ _ factGYQJOLNC77MK (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedComb)))
theorem factYULHUOML2MJP : ¬(LocallyConnectedSpace TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_locallyConnectedSpace
theorem factNHRDNM4BGFED : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogicBTI3WTX5LYSO _ _ factYULHUOML2MJP (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact2BFBNRI6ZZYJ : ¬(IndiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogicHSOW4744KAQM _ _ factNHRDNM4BGFED (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem factPRDKFVIWDGGB : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact2DYXDPHK7HLI fact2BFBNRI6ZZYJ (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedComb)))
theorem factJFOFG27TNI5J : ¬(NormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogicPO62FX7M2V75 _ _ _ factRVAORQMKX3UB factPRDKFVIWDGGB (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem factQJMDXGUYFTJY : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogicHSOW4744KAQM _ _ factJFOFG27TNI5J (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem factKCNAKLG4M2ZL : T0Space TopologyByExample.HewittCondensedComb :=
  propLogicOVQ5B3QYRHE2 _ _ fact62EFDFZ6FEGK (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedComb)))
theorem factGD5UQDPXPAH3 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedComb) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factKCNAKLG4M2ZL factEYJUE3D34EXJ (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem factARKLRXYCQY42 : PreconnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogicOVQ5B3QYRHE2 _ _ factL6VJ4JY2HSCM (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem factH3SXO5AQOGMQ : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.countablyMetacompactSpace
theorem factBGEW36PLRY54 : ¬(DiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogicHSOW4744KAQM _ _ factYULHUOML2MJP (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionGKDPOVKYQKIW : Nonempty TopologyByExample.HewittCondensedComb := by
  have h2061 : Nonempty TopologyByExample.HewittCondensedComb := inferInstance
  exact h2061
theorem fact4VOERTXILPUK : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedComb :=
  have _h2062 : Nonempty TopologyByExample.HewittCondensedComb := conditionGKDPOVKYQKIW
  propLogicOVQ5B3QYRHE2 _ _ fact62EFDFZ6FEGK (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedComb)))
theorem factME5BDTBXHDHS : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedComb) :=
  propLogicNXLAYIACK4BU _ _ _ fact62EFDFZ6FEGK fact4YZOPDJZ47V2 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem factSLDZ66WQWOMI : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogicHSOW4744KAQM _ _ factNHRDNM4BGFED (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact7MT76DM5LTBN : ¬(ParacompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic4UB2S7LKD7V7 _ _ _ factSXQ2DBEYNNI2 factJFOFG27TNI5J (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem factG5FI2F4XXMGZ : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogicBTI3WTX5LYSO _ _ factQJMDXGUYFTJY (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact6HO7WT7W5JMA : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedComb) :=
  propLogicZZGHTQPGM6GV _ _ _ fact3UGXJLXW44VK fact3B2G6BIH72CX (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem factRJ7GVUAHUMXE : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogicHSOW4744KAQM _ _ fact4YZOPDJZ47V2 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem factBTDEA5XOZSSW : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedComb) :=
  propLogicBTI3WTX5LYSO _ _ factEYJUE3D34EXJ (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem factRB66C6ZIBCMN : T25Space TopologyByExample.HewittCondensedComb :=
  propLogicIRMZMUXRMMDI _ _ _ factKCNAKLG4M2ZL factGYQJOLNC77MK (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedComb)))
theorem factIYLGXSPXUQJV : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogicHXGCY2TARWSJ _ _ _ factGYQJOLNC77MK factGD5UQDPXPAH3 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedComb)))
theorem factCYEM4F5DQWJD : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedComb) :=
  propLogicCEAWPNL42FWE _ _ _ factKCNAKLG4M2ZL factBTDEA5XOZSSW (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittCondensedComb)))
theorem factHGRW7FQQZNUI : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem factX7FUZUWKFKA2 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogicOVQ5B3QYRHE2 _ _ factHGRW7FQQZNUI (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factYXH7LBRDLDEP : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact3IS5D4JHLMIG : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact7VC7JX4KNIHY : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogicZ5QG5UVBVFQI _ _ _ factYXH7LBRDLDEP fact3IS5D4JHLMIG (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factBV7ZRV5HEPYB : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogicQFMCZQKWRTHQ _ _ _ _ factX7FUZUWKFKA2 fact7VC7JX4KNIHY factYXH7LBRDLDEP (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factS5IDLRO3ZR3T : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogicOVQ5B3QYRHE2 _ _ factYXH7LBRDLDEP (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factS3X6MGDKJSB5 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogicOVQ5B3QYRHE2 _ _ fact3IS5D4JHLMIG (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factSNCVOLAXIFSE : ¬(Subsingleton TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_subsingleton
theorem factEU7Q27PWOXWH : ¬(PreirreducibleSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factYXH7LBRDLDEP factSNCVOLAXIFSE (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factOKP3Q44PEWH3 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicWPS4JJWWGAEQ _ _ _ _ factS5IDLRO3ZR3T factS3X6MGDKJSB5 factEU7Q27PWOXWH (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factUUOFCCKEMPY3 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem factTZ6U5ZKRAS2V : ¬(TopologyByExample.MetacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ factUUOFCCKEMPY3 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact4S5GL3JNHNJI : ¬(SigmaCompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic4UB2S7LKD7V7 _ _ _ factYXH7LBRDLDEP factTZ6U5ZKRAS2V (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factAVVBSSSRF6KW : ¬(CompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicHSOW4744KAQM _ _ fact4S5GL3JNHNJI (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factAA2RH2XDP2WO : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ factUUOFCCKEMPY3 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factXWLHURB77GQP : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ factAA2RH2XDP2WO (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factUA5VYPOD2P5Y : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicHSOW4744KAQM _ _ factXWLHURB77GQP (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact4G2HHJZRYPKX : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicHSOW4744KAQM _ _ factUA5VYPOD2P5Y (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factC3O7P4AY7TXB : TopologyByExample.PseudocompactSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogicOVQ5B3QYRHE2 _ _ factHGRW7FQQZNUI (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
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
theorem factMERXYKK32N3C : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicNXLAYIACK4BU _ _ _ factHGRW7FQQZNUI factSNCVOLAXIFSE (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factUL2ZDKW5YPNQ : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factZ3JDPMTN65ZY factMERXYKK32N3C (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factU6CWY25AN3EH : ¬(DiscreteTopology TopologyByExample.HewittCondensedRudinArc) :=
  propLogicYBXLQPAK6EFF _ _ _ factX7FUZUWKFKA2 factSNCVOLAXIFSE (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionPF2JVF5AKL75 : Nonempty TopologyByExample.HewittCondensedRudinArc := by
  have h2131 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h2131
theorem factNR75HCS3OYNB : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h2132 : Nonempty TopologyByExample.HewittCondensedRudinArc := conditionPF2JVF5AKL75
  propLogicOVQ5B3QYRHE2 _ _ factS5IDLRO3ZR3T (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factP3NUN5DVJMHR : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ factOKP3Q44PEWH3 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact56NCIIAXZW6U : ¬(ParacompactSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ factAA2RH2XDP2WO (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factRR4H74VQZINM : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogicVXPYTCAQVOBL _ _ _ factX7FUZUWKFKA2 fact3IS5D4JHLMIG (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factHGBHR3EPUVOQ : RegularSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.regularSpace
theorem factIK7MZKMHPV6S : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic35ABAMOZBBM3 _ _ _ factX7FUZUWKFKA2 factSNCVOLAXIFSE (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factRYNJRTDXNNCA : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicPO62FX7M2V75 _ _ _ factS5IDLRO3ZR3T factIK7MZKMHPV6S (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factDGFJQ75BZOZH : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact3IS5D4JHLMIG factU6CWY25AN3EH (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factN46U4ID3IHOH : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicBTI3WTX5LYSO _ _ factMERXYKK32N3C (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factEBP3JTEYOMHM : T25Space TopologyByExample.HewittCondensedRudinArc :=
  propLogicIRMZMUXRMMDI _ _ _ factZ3JDPMTN65ZY factHGBHR3EPUVOQ (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factDEFIGSPEMZO2 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogicCEAWPNL42FWE _ _ _ factZ3JDPMTN65ZY factN46U4ID3IHOH (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem factNL4TDLB6RL2J : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.arcConnectedSpace
theorem factEVRVZNITS36X : T1Space TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.t1Space
theorem factEMNOGZAP27ES : LocallyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
theorem factFOWXLNDCGNAR : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem factJVKXU6CQPBNH : ¬(DiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogicHSOW4744KAQM _ _ factFOWXLNDCGNAR (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factALMYC5SY7CKD : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factEMNOGZAP27ES factJVKXU6CQPBNH (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factHDMNOYM5YDI3 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicNXLAYIACK4BU _ _ _ factEVRVZNITS36X factALMYC5SY7CKD (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factWYYIUD7IWF7D : ¬(ParacompactSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace
theorem factHPLOQLK2Y2C5 : ¬(CompactSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicHSOW4744KAQM _ _ factWYYIUD7IWF7D (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factARLC4XJ7HXTX : ¬(T2Space TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_t2Space
theorem factALNFRKCNGOVN : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicHSOW4744KAQM _ _ factARLC4XJ7HXTX (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factN7U4IJQIXVLW : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicHSOW4744KAQM _ _ factALNFRKCNGOVN (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact3BSP3WTHTY4O : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.stronglyConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionIXJ4MAOIULJ6 : Nonempty TopologyByExample.HewittStarDoubledCircle := by
  have h2168 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  exact h2168
theorem fact54HLO5JKBCGP : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarDoubledCircle :=
  have _h2169 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicOVQ5B3QYRHE2 _ _ factEVRVZNITS36X (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factSDUJYOVGROM6 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact54HLO5JKBCGP factHPLOQLK2Y2C5 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factFIQQT7AIPGPP : ¬(NormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicPO62FX7M2V75 _ _ _ fact3BSP3WTHTY4O factSDUJYOVGROM6 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factBRDLAIWKLV5S : ¬(CompletelyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicHSOW4744KAQM _ _ factFIQQT7AIPGPP (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factI474JUUSNXOQ : ¬(IndiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogicYBXLQPAK6EFF _ _ _ factNL4TDLB6RL2J factFOWXLNDCGNAR (fun _ _ ↦ «conditional_rule.indiscrete-arc-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact33J76Q2F5XXY : ¬(CompletelyRegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicNDFIW4KYMVYV _ _ _ fact3BSP3WTHTY4O factI474JUUSNXOQ (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factYT7LAY2LPLAX : PreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogicOVQ5B3QYRHE2 _ _ fact3BSP3WTHTY4O (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact5SZ5TXDLUCCN : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.countablyMetacompactSpace
theorem fact3HJV2REGH3CR : ¬(T25Space TopologyByExample.HewittStarDoubledCircle) :=
  propLogicBTI3WTX5LYSO _ _ factARLC4XJ7HXTX (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factNNCTAISSNP7D : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicHSOW4744KAQM _ _ fact3HJV2REGH3CR (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact4FI6PUFAZBA5 : LocallyConnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factEMNOGZAP27ES (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factVKEKRKDKHGSQ : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic2ONNXVYZFURY _ _ factNL4TDLB6RL2J (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factZZ5RD6GGVVX3 : ¬(PerfectlyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicBTI3WTX5LYSO _ _ factBRDLAIWKLV5S (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact5SFP4NOKHBJ7 : T0Space TopologyByExample.HewittStarDoubledCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factEVRVZNITS36X (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factGBGINWQGE26S : ¬(RegularSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicNXLAYIACK4BU _ _ _ fact5SFP4NOKHBJ7 fact3HJV2REGH3CR (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factDLPN63NDFYKJ : ¬(TotallyDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic35ABAMOZBBM3 _ _ _ factYT7LAY2LPLAX factJVKXU6CQPBNH (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factUL2M7RPVBJXE : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicPO62FX7M2V75 _ _ _ factEVRVZNITS36X factDLPN63NDFYKJ (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factFVM7TB2EEGGE : ¬(TotallySeparatedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicBTI3WTX5LYSO _ _ factARLC4XJ7HXTX (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factE32GC6Z66HCP : ¬(ZeroDimensionalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogicCEAWPNL42FWE _ _ _ fact5SFP4NOKHBJ7 factFVM7TB2EEGGE (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factCC545LIVETYH : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTelophase) := TopologyByExample.HewittTelophase.not_arcConnectedSpace
theorem factLMQADPU2RV72 : ¬(ParacompactSpace TopologyByExample.HewittTelophase) := TopologyByExample.CompactParacompactProfiles.hewittTelophase_not_paracompactSpace
theorem factNDXOHKQY5FO2 : ¬(CompactSpace TopologyByExample.HewittTelophase) :=
  propLogicHSOW4744KAQM _ _ factLMQADPU2RV72 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem factM2CFHBH7EVQC : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.stronglyConnectedSpace
theorem factZLYQXZ2NJBXE : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.locallyArcConnectedSpace
theorem factJKSNGKCCGIWD : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factZLYQXZ2NJBXE factCC545LIVETYH (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem factPTH5CULAEP53 : ¬(NormalSpace TopologyByExample.HewittTelophase) :=
  propLogicPO62FX7M2V75 _ _ _ factM2CFHBH7EVQC factJKSNGKCCGIWD (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTelophase)))
theorem factXZADULA53N4O : ¬(CompletelyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogicHSOW4744KAQM _ _ factPTH5CULAEP53 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTelophase)))
theorem factB67T7LEBIIZA : ¬(IndiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogic4UB2S7LKD7V7 _ _ _ factZLYQXZ2NJBXE factCC545LIVETYH (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem factDYACUJZKQS4P : ¬(CompletelyRegularSpace TopologyByExample.HewittTelophase) :=
  propLogicNDFIW4KYMVYV _ _ _ factM2CFHBH7EVQC factB67T7LEBIIZA (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem factXJF2V5VZZYOH : PreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogicOVQ5B3QYRHE2 _ _ factM2CFHBH7EVQC (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTelophase)))
theorem factCLCCXGE67F3E : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogicHSOW4744KAQM _ _ factLMQADPU2RV72 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem factLAMVM4EAYRNY : ¬(DiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogicHSOW4744KAQM _ _ factCLCCXGE67F3E (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HewittTelophase)))
theorem fact56SOLZ2YDOKR : T1Space TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition5EOLXIYGNFUU : Nonempty TopologyByExample.HewittTelophase := by
  have h2221 : Nonempty TopologyByExample.HewittTelophase := inferInstance
  exact h2221
theorem factQDAO4GVISSCO : TopologyByExample.HasClosedPoint TopologyByExample.HewittTelophase :=
  have _h2222 : Nonempty TopologyByExample.HewittTelophase := condition5EOLXIYGNFUU
  propLogicOVQ5B3QYRHE2 _ _ fact56SOLZ2YDOKR (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTelophase)))
theorem factBZLRTUYWFH6Y : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.HewittTelophase) := TopologyByExample.EmbeddedDoubleLimits.telophase
theorem factYT5Z6HE62EOR : ¬(TopologyByExample.KCSpace TopologyByExample.HewittTelophase) :=
  propLogicHSOW4744KAQM _ _ factBZLRTUYWFH6Y (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.HewittTelophase)))
theorem factNADJJJHOBIJG : LocallyPathConnectedSpace TopologyByExample.HewittTelophase :=
  propLogic2ONNXVYZFURY _ _ factZLYQXZ2NJBXE (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact6WJSCN2JE5AF : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogicVXPYTCAQVOBL _ _ _ factXJF2V5VZZYOH factNADJJJHOBIJG (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem factMDR63VVVFZIJ : ¬(PerfectlyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogicBTI3WTX5LYSO _ _ factXZADULA53N4O (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact36HXMJ5KOVWS : ¬(RegularSpace TopologyByExample.HewittTelophase) :=
  propLogicSQ4WPFJECKFD _ _ _ _ fact6WJSCN2JE5AF factZLYQXZ2NJBXE factCC545LIVETYH (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem factMLFNRNM5W3MV : ¬(Subsingleton TopologyByExample.HewittTelophase) :=
  propLogicBTI3WTX5LYSO _ _ factCC545LIVETYH (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem factMOWSCYPNJFM4 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic35ABAMOZBBM3 _ _ _ factXJF2V5VZZYOH factMLFNRNM5W3MV (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTelophase)))
theorem factR6PARTZAAPGG : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTelophase) :=
  propLogicPO62FX7M2V75 _ _ _ fact56SOLZ2YDOKR factMOWSCYPNJFM4 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTelophase)))
theorem factVO4YH4ZPAHLM : T0Space TopologyByExample.HewittTelophase :=
  propLogicOVQ5B3QYRHE2 _ _ fact56SOLZ2YDOKR (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTelophase)))
theorem factPXHUHAVVQO3K : ¬(T2Space TopologyByExample.HewittTelophase) :=
  propLogicBTI3WTX5LYSO _ _ factYT5Z6HE62EOR (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.HewittTelophase)))
theorem factO4JMXT22PTOL : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factNADJJJHOBIJG factLAMVM4EAYRNY (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittTelophase)))
theorem factVHUOYFS43G67 : ¬(TotallySeparatedSpace TopologyByExample.HewittTelophase) :=
  propLogicBTI3WTX5LYSO _ _ factPXHUHAVVQO3K (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittTelophase)))
theorem factA2KBGE4ZMVTG : ¬(ZeroDimensionalSpace TopologyByExample.HewittTelophase) :=
  propLogic35ABAMOZBBM3 _ _ _ factXJF2V5VZZYOH factB67T7LEBIIZA (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact5IA6FGMHXXST : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.totallyPathDisconnectedSpace
theorem fact44XSCJEQW2IL : ¬(Subsingleton TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_subsingleton
theorem factPHG6X24JBEOX : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicNDFIW4KYMVYV _ _ _ fact5IA6FGMHXXST fact44XSCJEQW2IL (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact5LRG3CHWSLZB : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicHSOW4744KAQM _ _ factPHG6X24JBEOX (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factLUY5AZUW4QOA : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_countablyMetacompactSpace
theorem factQBCTA4OUYI4J : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicBTI3WTX5LYSO _ _ factLUY5AZUW4QOA (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factGJGKHPWCU43V : ¬(CountablyCompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicHSOW4744KAQM _ _ factQBCTA4OUYI4J (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factXF2DKCQ7WWHA : ¬(CompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicHSOW4744KAQM _ _ factGJGKHPWCU43V (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factEPPYW6X3T5IT : LocallyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.locallyConnectedSpace
theorem factY23UCU5SSE3L : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.stronglyConnectedSpace
theorem factRYOXKVNO6QYI : PreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factY23UCU5SSE3L (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factYAHIH5P3IQQX : ¬(LocallyPathConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicZZGHTQPGM6GV _ _ _ factRYOXKVNO6QYI factPHG6X24JBEOX (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factYX4L2325RLZC : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factEPPYW6X3T5IT factYAHIH5P3IQQX (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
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
theorem factRDHO6NVA6K7R : ¬(DiscreteTopology TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicYBXLQPAK6EFF _ _ _ factRYOXKVNO6QYI fact44XSCJEQW2IL (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionSB7N5L6CWI2M : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := by
  have h2283 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := inferInstance
  exact h2283
theorem factTW72CHZKW4YZ : TopologyByExample.HasClosedPoint TopologyByExample.HewittTPDRudinBernstein.Space :=
  have _h2284 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := conditionSB7N5L6CWI2M
  propLogicOVQ5B3QYRHE2 _ _ factMCPLK2HDG5O6 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact2VKEFE3Z6KAC : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factEPPYW6X3T5IT factPHG6X24JBEOX (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factTL7JCWJH2FD4 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicHSOW4744KAQM _ _ factYAHIH5P3IQQX (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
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
  propLogic35ABAMOZBBM3 _ _ _ factRYOXKVNO6QYI fact44XSCJEQW2IL (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factNWEMP4NDGBBH : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factMCPLK2HDG5O6 factNZAUZB2RTIF7 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factY7JRYGOWP5JM : T2Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factA6R33RS7GOEX factFX5TV7N4QDKR (fun _ _ ↦ «conditional_rule.r1-t0-implies-t2» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factIDXYPZ5L2QJB : ¬(TotallySeparatedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicBTI3WTX5LYSO _ _ factFYZOTUFUHAVL (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factH44ZFNIVTMNA : T25Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factFX5TV7N4QDKR factT5WPHBO4WDDB (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factK7QXSXBBXISP : ¬(ZeroDimensionalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factFX5TV7N4QDKR factIDXYPZ5L2QJB (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem factDAXDDJ7KPEUI : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4FPXWG7XRR4O factGWOTX2T5WLQL («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact5NQJFTJKX4OR : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))) :=
  propLogicQA3ETDHLA3MO _ _ fact4FPXWG7XRR4O («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem factHPVXJC3TEW3V : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4FPXWG7XRR4O factZZVARKLDOYBJ («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem factKYJYKVQFQCY3 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))) :=
  propLogicYLCJD2M3SVOD _ _ _ fact4FPXWG7XRR4O factXF4ZGH2DA7LT («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem factH3VYRXBBPSCI : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4FPXWG7XRR4O fact3WN7NYD7M5WB («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact54ABDTFTGUTI : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4FPXWG7XRR4O factWNPUHJW43KAM («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem factESTUWTFD5HPW : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4FPXWG7XRR4O factSHU2OVAEQPIC («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem factMSNG2WUUEZZT : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))) :=
  propLogicH7TRD26YR7U4 _ _ fact4FPXWG7XRR4O («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact5MGJ646UGILM : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))) :=
  propLogicBTI3WTX5LYSO _ _ factMSNG2WUUEZZT (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))))
theorem fact2VMMOGWTKGIP : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))) :=
  propLogicBTI3WTX5LYSO _ _ fact5MGJ646UGILM (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))))
theorem factGIQQ3N2UNA7V : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))) :=
  propLogicBTI3WTX5LYSO _ _ fact2VMMOGWTKGIP (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))))
theorem factAAATASBKI7L3 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))) :=
  propLogicHSOW4744KAQM _ _ factGIQQ3N2UNA7V (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))))
theorem factGHJQOYVUTJWS : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))) :=
  propLogicH7TRD26YR7U4 _ _ fact4FPXWG7XRR4O («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem factDRALPKDG5JY2 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))) :=
  propLogicJWLSDYAZJ74T _ _ _ fact4FPXWG7XRR4O factBALTLGXFICRT («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem factMZDW3MHU6DQX : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))) :=
  propLogicJWLSDYAZJ74T _ _ _ fact4FPXWG7XRR4O factMPKZZIQ5GLVL («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem factZPBJE3IWMZFB : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4FPXWG7XRR4O factADOUX7GZYCCX («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem factDKGOWJVZOYVG : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4FPXWG7XRR4O factTTPIUDJWKC2Z («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem factD73PB6EBYKJQ : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4FPXWG7XRR4O factEKMWIHYTLCXF («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem factA5XWKR4C77QC : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))) :=
  propLogicHSOW4744KAQM _ _ factMSNG2WUUEZZT (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))))
theorem factCO4U2DQ564UV : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))) :=
  propLogicH7TRD26YR7U4 _ _ fact4FPXWG7XRR4O («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem factZXA65BBLAQLM : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))) :=
  propLogicHSOW4744KAQM _ _ factCO4U2DQ564UV (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.AlexandroffSquare))))
theorem factTPSHZO7PGDZ7 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogicYLCJD2M3SVOD _ _ _ fact53G3NJM2MLTD factZ3GSQUSZZCRI («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem factSNPZEVUTPHWR : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogicQA3ETDHLA3MO _ _ fact53G3NJM2MLTD («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (OnePoint TopologyByExample.LongRay)))
theorem fact3JMOH7D5MM4K : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact53G3NJM2MLTD factOD362PPKWRPU («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem factIDOATJH7MLV7 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact53G3NJM2MLTD fact2FKC4JVL4MWL («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem factLVJKYYIOVKGM : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact53G3NJM2MLTD factZHB2DQG2G6I7 («conditional_rule.indiscrete-loop-blowup-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem factXWGMGIMZHF37 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogicH7TRD26YR7U4 _ _ fact53G3NJM2MLTD («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (OnePoint TopologyByExample.LongRay)))
theorem factN3WB62GHJ74E : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogicBTI3WTX5LYSO _ _ factXWGMGIMZHF37 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem factXI6GSLKLHTVK : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogicBTI3WTX5LYSO _ _ factN3WB62GHJ74E (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem fact6VBF7TNLQE67 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogicBTI3WTX5LYSO _ _ factXI6GSLKLHTVK (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem factU4DG4E2MN73A : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogicHSOW4744KAQM _ _ fact6VBF7TNLQE67 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem factGIC2UFIRSMC7 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogicBTI3WTX5LYSO _ _ factSNPZEVUTPHWR (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))))
theorem factLQKAJQJ6TBX3 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogicH7TRD26YR7U4 _ _ fact53G3NJM2MLTD («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem factIUEVJ7WCCZMV : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogicJWLSDYAZJ74T _ _ _ fact53G3NJM2MLTD factFNCQCYFKTA2J («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem factXFITBAKVOSTQ : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact53G3NJM2MLTD factRUIHHYM6YV5L («conditional_rule.indiscrete-loop-blowup-normal» (X := (OnePoint TopologyByExample.LongRay)))
theorem factE7OYLG5FRTRQ : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay))) :=
  propLogicJWLSDYAZJ74T _ _ _ fact53G3NJM2MLTD factZBP7OMZVDFSV («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (OnePoint TopologyByExample.LongRay)))
theorem factPV7O56HMEABV : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.LongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact53G3NJM2MLTD factNBAGVNVIYR77 («conditional_rule.indiscrete-loop-blowup-regular» (X := (OnePoint TopologyByExample.LongRay)))
theorem factFGPAR5EFYDOU : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact7OPMMYVIX5R6 fact3CAIEHBB5KWS («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem factTH3XGOO4TPUY : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogicYLCJD2M3SVOD _ _ _ fact7OPMMYVIX5R6 factB4MSE6J7AVFC («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact2JIRWKZMX2BT : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogicH7TRD26YR7U4 _ _ fact7OPMMYVIX5R6 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact53EHKNVJMSYT : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact7OPMMYVIX5R6 factCI4MLIYNMPZR («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem factZZAKTW7UMV3H : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact7OPMMYVIX5R6 factPHDCXMEAYKIL («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem factSJCIPKSAAXJM : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogicH7TRD26YR7U4 _ _ fact7OPMMYVIX5R6 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.ContinuumCube)))
theorem factUDA7QGQCDCVA : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogicHSOW4744KAQM _ _ factSJCIPKSAAXJM (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))))
theorem factQSZ3JNBLHE4K : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogicH7TRD26YR7U4 _ _ fact7OPMMYVIX5R6 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem factXIMD3CY4377O : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.HalfDisc)) :=
  propLogicZF4HGXHHD7OD _ _ _ factRMZMNFQC4PUY factVWEBMGCTQJNU («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.HalfDisc)))
theorem factZFY5GEKXXKHR : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.HalfDisc)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ factRMZMNFQC4PUY fact5O35IIUAA5Z3 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.HalfDisc)))
theorem fact72IPZOBTKM6A : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.HalfDisc))) :=
  propLogicH7TRD26YR7U4 _ _ factRMZMNFQC4PUY («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.HalfDisc)))
theorem factPT3LRMV4QB64 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.HalfDisc))) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factZFY5GEKXXKHR fact72IPZOBTKM6A (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.HalfDisc))))
theorem factCJ7UPCXJ6YRA : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.HalfDisc))) :=
  propLogicBTI3WTX5LYSO _ _ factPT3LRMV4QB64 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.HalfDisc))))
theorem fact7EMKMDU4COYR : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.HalfDisc))) :=
  propLogicHSOW4744KAQM _ _ factCJ7UPCXJ6YRA (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.HalfDisc))))
theorem factZPTLPTRWXBFG : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.HalfDisc)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ factRMZMNFQC4PUY fact5CBPGRCHN27B («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.HalfDisc)))
theorem factCFKRE2NW7BIQ : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.HalfDisc))) :=
  propLogicH7TRD26YR7U4 _ _ factRMZMNFQC4PUY («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.HalfDisc)))
theorem factFZ2RZSOR5ZWX : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.HalfDisc))) :=
  propLogicBTI3WTX5LYSO _ _ factCFKRE2NW7BIQ (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.HalfDisc))))
theorem factC5BYSZFTHPMS : T2Space TopologyByExample.KirchSpace := inferInstance
theorem factXOWJBBV22YCP : T1Space TopologyByExample.KirchSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factC5BYSZFTHPMS (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionQ5XKH4GOKUXZ : Nonempty TopologyByExample.KirchSpace := by
  have h2422 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h2422
theorem factK3UP7RFLD4OW : TopologyByExample.HasClosedPoint TopologyByExample.KirchSpace :=
  have _h2423 : Nonempty TopologyByExample.KirchSpace := conditionQ5XKH4GOKUXZ
  propLogicOVQ5B3QYRHE2 _ _ factXOWJBBV22YCP (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem fact5BT36YIVIKD5 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
theorem factJWZQ3O5AREAO : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem factX4K637SIL5ES : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogicHSOW4744KAQM _ _ factJWZQ3O5AREAO (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem factODXHOF5PJ5HO : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogicYIQJGPURAYZR _ _ _ _ fact5BT36YIVIKD5 factC5BYSZFTHPMS factX4K637SIL5ES (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem factHA7PWVO7PWKA : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogicHSOW4744KAQM _ _ factODXHOF5PJ5HO (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem factJB5ZDE5CLKXF : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicTNWLQHQCYHKG _ _ _ factK3UP7RFLD4OW factHA7PWVO7PWKA («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact2FJSDYNQXFZ7 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem factC4N2CEYQY45S : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace)) :=
  propLogic4OFN7ABRPNTA _ _ _ factK3UP7RFLD4OW fact2FJSDYNQXFZ7 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem factRKQLQQZ6V4YS : Countable TopologyByExample.KirchSpace := inferInstance
theorem factI2CFL6YEMK4D : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogicVXPYTCAQVOBL _ _ _ factRKQLQQZ6V4YS factXOWJBBV22YCP (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem factJ6J46DHT4O5B : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem factBI5LMDIMIDYD : ¬(TopologyByExample.FixedPointProperty TopologyByExample.KirchSpace) := TopologyByExample.ArithProgSpace.not_fixedPointProperty
theorem factDTQB73JQ4J7V : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h2441 : Nonempty TopologyByExample.KirchSpace := conditionQ5XKH4GOKUXZ
  propLogicBTI3WTX5LYSO _ _ factBI5LMDIMIDYD (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.KirchSpace)))
theorem factJGBFSRLRHAWB : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogicYBXLQPAK6EFF _ _ _ factJ6J46DHT4O5B factDTQB73JQ4J7V (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem factWCHVW2ZWDZV4 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic7P4VMALEVM6E _ _ _ factI2CFL6YEMK4D factJGBFSRLRHAWB (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem factWLZXWLLY52JB : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicCBRXN5RBVDRF _ _ _ factK3UP7RFLD4OW factWCHVW2ZWDZV4 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem factXBBLEQGQ22J5 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicPO62FX7M2V75 _ _ _ factC4N2CEYQY45S factWLZXWLLY52JB (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))))
theorem factQZOJ7MYK5A5P : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.KirchSpace) :=
  propLogicNDFIW4KYMVYV _ _ _ factXOWJBBV22YCP factX4K637SIL5ES (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem factO7RYPEUFPFE7 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogicHSOW4744KAQM _ _ factQZOJ7MYK5A5P (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.KirchSpace)))
theorem factDA6KE2TDRBKS : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogicHSOW4744KAQM _ _ factO7RYPEUFPFE7 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem factGWRQVLUJRCH4 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicTNWLQHQCYHKG _ _ _ factK3UP7RFLD4OW factDA6KE2TDRBKS («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem factZKWCOUGDBXVA : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogicHSOW4744KAQM _ _ factX4K637SIL5ES (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact4ZIFOIDSTNMC : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicTNWLQHQCYHKG _ _ _ factK3UP7RFLD4OW factZKWCOUGDBXVA («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem factKJM7QEOHUPUH : TopologyByExample.MetacompactSpace TopologyByExample.KirchSpace :=
  propLogicB6XQEAJICZUX _ _ _ factRKQLQQZ6V4YS factXOWJBBV22YCP (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem factS542SWNQB7MH : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KirchSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factKJM7QEOHUPUH (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem factARVH5G5LGS5Y : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace)) :=
  propLogicO42LYDPA36XR _ _ _ factK3UP7RFLD4OW factS542SWNQB7MH («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem fact6N3NC34CQ4AG : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogicHXGCY2TARWSJ _ _ _ factC5BYSZFTHPMS factX4K637SIL5ES (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem factXC7NPZULOLZQ : ¬(WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicCBRXN5RBVDRF _ _ _ factK3UP7RFLD4OW fact6N3NC34CQ4AG («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
theorem factPFEBHKEXDS6M : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicHSOW4744KAQM _ _ factXC7NPZULOLZQ (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))))
theorem factMCBL5E6IDXDA : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicH7TRD26YR7U4 _ _ factK3UP7RFLD4OW («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.KirchSpace)))
theorem factWVBAOUJZJA5W : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factMCBL5E6IDXDA (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))))
theorem factAILHOBUDWUUQ : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factWVBAOUJZJA5W (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))))
theorem factZGIBM3B4SWOF : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factAILHOBUDWUUQ (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))))
theorem factLYYHMG4IILAY : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicHSOW4744KAQM _ _ factZGIBM3B4SWOF (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))))
theorem factNYGMCA5KCVOM : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicH7TRD26YR7U4 _ _ factK3UP7RFLD4OW («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem factSLDHHUEZJVS4 : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicCBRXN5RBVDRF _ _ _ factK3UP7RFLD4OW factX4K637SIL5ES («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.KirchSpace)))
theorem factH6ZD3BUGMQHJ : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicHSOW4744KAQM _ _ factSLDHHUEZJVS4 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))))
theorem factHCAK4VLPSK7N : ¬(NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicCBRXN5RBVDRF _ _ _ factK3UP7RFLD4OW factO7RYPEUFPFE7 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.KirchSpace)))
theorem factVABKOPBO4C4C : ¬(ParacompactSpace TopologyByExample.KirchSpace) :=
  propLogic4UB2S7LKD7V7 _ _ _ factC5BYSZFTHPMS factO7RYPEUFPFE7 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem factZRX6ZCC2JV2E : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicCBRXN5RBVDRF _ _ _ factK3UP7RFLD4OW factVABKOPBO4C4C («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem factGTI45XBTU54W : ¬(PerfectlyNormalSpace TopologyByExample.KirchSpace) :=
  propLogicBTI3WTX5LYSO _ _ factDA6KE2TDRBKS (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem factXUW3T54K2FI2 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicCBRXN5RBVDRF _ _ _ factK3UP7RFLD4OW factGTI45XBTU54W («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.KirchSpace)))
theorem factLOL5GES7HFAN : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicHSOW4744KAQM _ _ factMCBL5E6IDXDA (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))))
theorem factOOQGVMSUVGF5 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicH7TRD26YR7U4 _ _ factK3UP7RFLD4OW («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem factMJ3IUHUSLKTB : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicHSOW4744KAQM _ _ factOOQGVMSUVGF5 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))))
theorem factTSUA6CHCVAJ3 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factMJ3IUHUSLKTB (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))))
theorem fact3GN76EZOU33G : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KirchSpace))) :=
  propLogicH7TRD26YR7U4 _ _ factK3UP7RFLD4OW («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.KirchSpace)))
theorem factE7EPJUUKJUXH : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.totallyPathDisconnectedSpace
theorem fact6SARGCL5WISU : T1Space TopologyByExample.KnasterKuratowskiFan :=
  propLogicOVQ5B3QYRHE2 _ _ factE7EPJUUKJUXH (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.KnasterKuratowskiFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionF7KGLERA2L6E : Nonempty TopologyByExample.KnasterKuratowskiFan := by
  have h2511 : Nonempty TopologyByExample.KnasterKuratowskiFan := inferInstance
  exact h2511
theorem fact37P3WEL57Q7V : TopologyByExample.HasClosedPoint TopologyByExample.KnasterKuratowskiFan :=
  have _h2512 : Nonempty TopologyByExample.KnasterKuratowskiFan := conditionF7KGLERA2L6E
  propLogicOVQ5B3QYRHE2 _ _ fact6SARGCL5WISU (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factLUCPGTP3GYFG : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterKuratowskiFan := TopologyByExample.DispersionExamples.knasterKuratowski_hasDispersionPoint
theorem factNSXHDHE4DTMC : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogicOVQ5B3QYRHE2 _ _ factLUCPGTP3GYFG (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factFQ2EIG5G3BJ3 : ¬(LocallyConnectedSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_locallyConnectedSpace
theorem factX5G46JT6IIGV : ¬(DiscreteTopology TopologyByExample.KnasterKuratowskiFan) :=
  propLogicHSOW4744KAQM _ _ factFQ2EIG5G3BJ3 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factXWM6MFACX36H : ¬(Subsingleton TopologyByExample.KnasterKuratowskiFan) :=
  propLogicBTI3WTX5LYSO _ _ factX5G46JT6IIGV (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factLKMINYINCI4U : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogicNXLAYIACK4BU _ _ _ factNSXHDHE4DTMC factXWM6MFACX36H (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factTGD3NSOU5NIV : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicTNWLQHQCYHKG _ _ _ fact37P3WEL57Q7V factLKMINYINCI4U («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factRXUJM6NHCVRY : ¬(SigmaCompactSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_sigmaCompactSpace
theorem fact2XXECG5N2AMU : ¬(CompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogicHSOW4744KAQM _ _ factRXUJM6NHCVRY (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factKRZ6YWAPTOZ5 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicTNWLQHQCYHKG _ _ _ fact37P3WEL57Q7V fact2XXECG5N2AMU («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact23S5WTE4ZFUB : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicH7TRD26YR7U4 _ _ fact37P3WEL57Q7V («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factZKH72HVEGMUT : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicBTI3WTX5LYSO _ _ fact23S5WTE4ZFUB (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))))
theorem factR4AVM2N3D7OA : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicBTI3WTX5LYSO _ _ factZKH72HVEGMUT (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))))
theorem factGYS6UH23LPQF : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicHSOW4744KAQM _ _ factR4AVM2N3D7OA (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))))
theorem factGYXUXEKPTH47 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicHSOW4744KAQM _ _ factGYS6UH23LPQF (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))))
theorem factDBPQRU5EGQWK : PreconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.preconnectedSpace
theorem factN43WEOB4FS32 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan)) :=
  propLogicO42LYDPA36XR _ _ _ fact37P3WEL57Q7V factDBPQRU5EGQWK («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factGGMFEFFAISUA : TopologicalSpace.MetrizableSpace TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem factQYHNY7FHZXGI : PerfectlyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic2ONNXVYZFURY _ _ factGGMFEFFAISUA (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factDTLQKLXYCAZI : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogicOVQ5B3QYRHE2 _ _ factQYHNY7FHZXGI (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factOQZDQWFXFROR : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogicOVQ5B3QYRHE2 _ _ factDTLQKLXYCAZI (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factR6V4HEJA5V5T : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan)) :=
  propLogicO42LYDPA36XR _ _ _ fact37P3WEL57Q7V factOQZDQWFXFROR («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factKVOCJ74U6UZ7 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_isCompletelyMetrizableSpace
theorem factFCPTOQQ7TFKA : ¬(WeaklyLocallyCompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogicHXGCY2TARWSJ _ _ _ factGGMFEFFAISUA factKVOCJ74U6UZ7 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factJGDMJTFXR7OR : ¬(WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicCBRXN5RBVDRF _ _ _ fact37P3WEL57Q7V factFCPTOQQ7TFKA («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factGJ5L5LLDHGLG : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicHSOW4744KAQM _ _ factJGDMJTFXR7OR (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))))
theorem fact756Z3DY7M4NY : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicBTI3WTX5LYSO _ _ factR4AVM2N3D7OA (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))))
theorem factM3ZUMB54GI5M : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicHSOW4744KAQM _ _ fact756Z3DY7M4NY (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))))
theorem factQYHVETL7LL4A : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicH7TRD26YR7U4 _ _ fact37P3WEL57Q7V («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact7J7NV6PHD4Y5 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicCBRXN5RBVDRF _ _ _ fact37P3WEL57Q7V factFQ2EIG5G3BJ3 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factZVZZFY3FMB5F : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogicBTI3WTX5LYSO _ _ factFQ2EIG5G3BJ3 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factCOGMPEFJZSHM : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicCBRXN5RBVDRF _ _ _ fact37P3WEL57Q7V factZVZZFY3FMB5F («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factMJBYNTDW4XL7 : ParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic2ONNXVYZFURY _ _ factGGMFEFFAISUA (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact22MTIKRSDVPZ : T2Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic2ONNXVYZFURY _ _ factGGMFEFFAISUA (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact4BN27ZZCYXMZ : NormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogicNA4FZDH3CX7X _ _ _ factMJBYNTDW4XL7 fact22MTIKRSDVPZ (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factO5LFAS544GD5 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan)) :=
  propLogic4OFN7ABRPNTA _ _ _ fact37P3WEL57Q7V fact4BN27ZZCYXMZ («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factPSIF4NWHSYD4 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan)) :=
  propLogic4OFN7ABRPNTA _ _ _ fact37P3WEL57Q7V factMJBYNTDW4XL7 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact6AYZ3UI7PFHE : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factLUCPGTP3GYFG fact2XXECG5N2AMU (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factJCVGOTPIJIOA : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic5NEPUCZMB6JA _ _ _ _ factLUCPGTP3GYFG factZVZZFY3FMB5F fact6AYZ3UI7PFHE (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)) (h3 := h3))
theorem factWYPQFXJ4OH3S : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicCBRXN5RBVDRF _ _ _ fact37P3WEL57Q7V factJCVGOTPIJIOA («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact6QNNGPY23BDQ : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicHSOW4744KAQM _ _ fact23S5WTE4ZFUB (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))))
theorem factZIHGZYOPUJYF : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicH7TRD26YR7U4 _ _ fact37P3WEL57Q7V («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factMPA6QKRNLWYD : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicH7TRD26YR7U4 _ _ fact37P3WEL57Q7V («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factATIEGNDD7FVV : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicHSOW4744KAQM _ _ factMPA6QKRNLWYD (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))))
theorem fact6EB6LAHWSNG7 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicBTI3WTX5LYSO _ _ factATIEGNDD7FVV (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))))
theorem factEH36JE5QSJ3N : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.KnasterKuratowskiFan))) :=
  propLogicH7TRD26YR7U4 _ _ fact37P3WEL57Q7V («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factDIAN5KLJY6EM : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factHRVL7DIBQ5TE : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2598 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h2597 : T2Space TopologyByExample.OpenLongRay := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) factDIAN5KLJY6EM h2598
    exact h2597
theorem factUNCEYRTH5C7K : T1Space TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factHRVL7DIBQ5TE (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTMWPOO24U676 : Nonempty TopologyByExample.OpenLongRay := by
  have h2600 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h2600
theorem factCQ32UEHTP5IS : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h2601 : Nonempty TopologyByExample.OpenLongRay := conditionTMWPOO24U676
  propLogicOVQ5B3QYRHE2 _ _ factUNCEYRTH5C7K (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact4OMAANSW3OAS : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicQM2ZADIZB74N _ _ factCQ32UEHTP5IS («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact7YDBE7P2X2UL : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem factRVJSGMQQN4RC : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS fact7YDBE7P2X2UL («conditional_rule.indiscrete-loop-blowup-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factVK35K63J6UJA : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2610 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h2609 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) factDIAN5KLJY6EM h2610
    exact h2609
theorem factSSSCJYWGMKME : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem factO6TREBAM5TBR : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicZ5XGN2NQFVB3 _ _ _ _ factVK35K63J6UJA factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
theorem factFYLAQIMG7VKJ : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS factO6TREBAM5TBR («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factHC6YSM6DSQLD : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicXNMFIWURJSDA _ _ _ _ factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem factDN3EZNTAYBTQ : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS factHC6YSM6DSQLD («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factNBFTPUHCT7ZT : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2ONNXVYZFURY _ _ fact7YDBE7P2X2UL (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factGOYQBHWJRLNA : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2ONNXVYZFURY _ _ factNBFTPUHCT7ZT (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factGBZNOZHAGBHU : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicOVQ5B3QYRHE2 _ _ factGOYQBHWJRLNA (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact7QAJD3RWTPM3 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS factGBZNOZHAGBHU («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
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
theorem factUIGN5N52DQY5 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact5OH7XDHH7HDX : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4OMAANSW3OAS factUIGN5N52DQY5 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factH3NIB7BW3ZA7 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact2XXWUCVBBJFK : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicJWLSDYAZJ74T _ _ _ fact4OMAANSW3OAS factH3NIB7BW3ZA7 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factASRQAAJEBGOD : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicXNMFIWURJSDA _ _ _ _ factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem factMYPWCMRCO3HB : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4OMAANSW3OAS factASRQAAJEBGOD («conditional_rule.indiscrete-loop-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact4NBKHHHBMSJW : ParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2ONNXVYZFURY _ _ fact7YDBE7P2X2UL (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factNMA4SVVC53H4 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4OMAANSW3OAS fact4NBKHHHBMSJW («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factURYUGZEBB5WS : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem factYQVTORCW4FSN : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factURYUGZEBB5WS («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem factSYOUJFEPE4HD : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicJWLSDYAZJ74T _ _ _ fact4OMAANSW3OAS factYQVTORCW4FSN («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factSTEML7USLYJU : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicXNMFIWURJSDA _ _ _ _ factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem factJS2BGJYAWOT4 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4OMAANSW3OAS factSTEML7USLYJU («conditional_rule.indiscrete-loop-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factGDBMJ5HLKBCF : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogicTNWLQHQCYHKG _ _ _ factCJOXJANQZDEZ factTSFMCE7MAMAQ («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.LongLine)))
theorem factNRQ4RKVU27YQ : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem factD56RRHWQQLZ4 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogicCBRXN5RBVDRF _ _ _ factCJOXJANQZDEZ factNRQ4RKVU27YQ («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem factO76AELZXP7IO : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogicHSOW4744KAQM _ _ factD56RRHWQQLZ4 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem factZS2GNHV7UQHM : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogicHSOW4744KAQM _ _ factO76AELZXP7IO (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factBE33MZOEDN6G : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h2667 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h2666 : CompletelyNormalSpace TopologyByExample.LongLine := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) factV62IJ5QLRC3O h2667
    exact h2666
theorem factXAJ3GFF5LQAM : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogicO42LYDPA36XR _ _ _ factCJOXJANQZDEZ factBE33MZOEDN6G («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.LongLine)))
theorem fact3JDAXKKB54AZ : TopologyByExample.EmbedsInWGroup TopologyByExample.LongLine := TopologyByExample.PointGames.longLine.2
theorem fact5MEL6ASL6IFQ : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogicOVQ5B3QYRHE2 _ _ fact3JDAXKKB54AZ (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem factFEY5DADBVUZY : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogicO42LYDPA36XR _ _ _ factCJOXJANQZDEZ fact5MEL6ASL6IFQ («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.LongLine)))
theorem factSWUMHPVAOIFQ : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic2ONNXVYZFURY _ _ factS3AAF5D7DHF5 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem factGSDSSESWCQ2N : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogicOVQ5B3QYRHE2 _ _ factSWUMHPVAOIFQ (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem factHQAEY7MD5H6F : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogicO42LYDPA36XR _ _ _ factCJOXJANQZDEZ factGSDSSESWCQ2N («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem factWDLEJYCLUUXY : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogicH7TRD26YR7U4 _ _ factCJOXJANQZDEZ («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.LongLine)))
theorem factGZRAW47SXOJM : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogicHSOW4744KAQM _ _ factWDLEJYCLUUXY (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem factZ3PBFMMKCFKQ : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem factJ7BME5U7TT32 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic2ONNXVYZFURY _ _ factZ3PBFMMKCFKQ (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact6N3EPWTE3SVV : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic4OFN7ABRPNTA _ _ _ factCJOXJANQZDEZ factJ7BME5U7TT32 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem factMFNKFJTSOKX3 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogicH7TRD26YR7U4 _ _ factCJOXJANQZDEZ («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.LongLine)))
theorem factXLIMDDBA2MUM : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact6N3EPWTE3SVV factMFNKFJTSOKX3 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem factPOIO5NBVHECL : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogicBTI3WTX5LYSO _ _ factXLIMDDBA2MUM (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact7CQVFHY6SP45 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogicHSOW4744KAQM _ _ factPOIO5NBVHECL (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem fact33L6C7FZZ4U2 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogicOVQ5B3QYRHE2 _ _ factJ7BME5U7TT32 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem factVCGB74BKWIIG : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic4OFN7ABRPNTA _ _ _ factCJOXJANQZDEZ fact33L6C7FZZ4U2 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.LongLine)))
theorem factXKF4FCRL6SHV : NormalSpace TopologyByExample.LongLine :=
  propLogic2ONNXVYZFURY _ _ factBE33MZOEDN6G (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem factNU3G2JWK23QE : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic4OFN7ABRPNTA _ _ _ factCJOXJANQZDEZ factXKF4FCRL6SHV («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.LongLine)))
theorem factP4I57F5PGAKJ : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factS3AAF5D7DHF5 factTSFMCE7MAMAQ (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem factBMR7S2AKXPCX : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogicCBRXN5RBVDRF _ _ _ factCJOXJANQZDEZ factP4I57F5PGAKJ («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.LongLine)))
theorem factHDG4QVW25FYL : RegularSpace TopologyByExample.LongLine :=
  propLogic2ONNXVYZFURY _ _ fact5MEL6ASL6IFQ (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LongLine)))
theorem factLUSI7GGQVTXA : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine)) :=
  propLogic4OFN7ABRPNTA _ _ _ factCJOXJANQZDEZ factHDG4QVW25FYL («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.LongLine)))
theorem fact7DDFC4PJLLW4 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogicH7TRD26YR7U4 _ _ factCJOXJANQZDEZ («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.LongLine)))
theorem factWFGFQ2ADYOAF : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogicHSOW4744KAQM _ _ fact7DDFC4PJLLW4 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem factYQDR3SVMVEFV : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogicBTI3WTX5LYSO _ _ fact7DDFC4PJLLW4 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem factGK7PGZURYHIZ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogicH7TRD26YR7U4 _ _ factCJOXJANQZDEZ («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.LongLine)))
theorem factL2MQ6EAI6H5C : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogicHSOW4744KAQM _ _ factGK7PGZURYHIZ (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem factUZJS3YZ3QTPT : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))) :=
  propLogicBTI3WTX5LYSO _ _ factXLIMDDBA2MUM (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.LongLine))))
theorem factPIRXRVV6YTXK : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.submetrizableSpace
theorem factPET2TBZXFALD : IsGδ (Set.diagonal TopologyByExample.RadialPlane) :=
  propLogicOVQ5B3QYRHE2 _ _ factPIRXRVV6YTXK (fun _ ↦ «conditional_rule.submetrizable-implies-gdelta-diagonal» (X := (TopologyByExample.RadialPlane)))
theorem fact3NBSD7TW6J73 : ∀ x : TopologyByExample.RadialPlane, IsGδ ({x} : Set TopologyByExample.RadialPlane) :=
  propLogic2ONNXVYZFURY _ _ factPET2TBZXFALD (fun h1 ↦ «conditional_rule.gdelta-diagonal-implies-gdelta-points» (X := (TopologyByExample.RadialPlane)) (h1 := h1))
theorem factLS33ZQ5R5O6A : T1Space TopologyByExample.RadialPlane :=
  propLogic2ONNXVYZFURY _ _ fact3NBSD7TW6J73 (fun h1 ↦ «conditional_rule.gdelta-points-implies-t1» (X := (TopologyByExample.RadialPlane)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionCHOEOVYH3HNJ : Nonempty TopologyByExample.RadialPlane := by
  have h2731 : Nonempty TopologyByExample.RadialPlane := inferInstance
  exact h2731
theorem factSIIQF5667RSN : TopologyByExample.HasClosedPoint TopologyByExample.RadialPlane :=
  have _h2732 : Nonempty TopologyByExample.RadialPlane := conditionCHOEOVYH3HNJ
  propLogicOVQ5B3QYRHE2 _ _ factLS33ZQ5R5O6A (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialPlane)))
theorem factWMSN6KVYYYPL : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_pseudocompactSpace
theorem factR7765HBX3LM7 : ¬(CountablyCompactSpace TopologyByExample.RadialPlane) :=
  propLogicHSOW4744KAQM _ _ factWMSN6KVYYYPL (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem factZ5MLITT5ZXQB : ¬(CompactSpace TopologyByExample.RadialPlane) :=
  propLogicHSOW4744KAQM _ _ factR7765HBX3LM7 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialPlane)))
theorem factAB2TQ3YZRCDC : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicTNWLQHQCYHKG _ _ _ factSIIQF5667RSN factZ5MLITT5ZXQB («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.RadialPlane)))
theorem fact2ITJQCA3KPOB : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_semiregularSpace
theorem factMELSYZ2HL4F4 : ¬(RegularSpace TopologyByExample.RadialPlane) :=
  propLogicHSOW4744KAQM _ _ fact2ITJQCA3KPOB (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RadialPlane)))
theorem fact6LCBRRTV6QWK : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicCBRXN5RBVDRF _ _ _ factSIIQF5667RSN factMELSYZ2HL4F4 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.RadialPlane)))
theorem factWLUNNR5F24TF : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicHSOW4744KAQM _ _ fact6LCBRRTV6QWK (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))))
theorem factQEHWOQKWBCXS : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicHSOW4744KAQM _ _ factWLUNNR5F24TF (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))))
theorem fact2UFVMSK2K6SY : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.separableSpace
theorem factGVD4JYPTRH2S : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
theorem factKAVKERQCPN74 : ¬(NormalSpace TopologyByExample.RadialPlane) :=
  propLogicMCO6OSH4VP54 _ _ _ fact2UFVMSK2K6SY factGVD4JYPTRH2S (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RadialPlane)) (h2 := h2))
theorem factBXVTTLTQQBAB : ¬(CompletelyNormalSpace TopologyByExample.RadialPlane) :=
  propLogicHSOW4744KAQM _ _ factKAVKERQCPN74 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialPlane)))
theorem factPWGQQARQKCIL : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicTNWLQHQCYHKG _ _ _ factSIIQF5667RSN factBXVTTLTQQBAB («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.RadialPlane)))
theorem factWBWBTEOEB2LF : ¬(CompletelyRegularSpace TopologyByExample.RadialPlane) :=
  propLogicHSOW4744KAQM _ _ factMELSYZ2HL4F4 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem factS7ZNMGFLIKK5 : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicTNWLQHQCYHKG _ _ _ factSIIQF5667RSN factWBWBTEOEB2LF («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.RadialPlane)))
theorem factNR4MXIFKRW3V : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_countablyMetacompactSpace
theorem factA5WN34VHABTL : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicTNWLQHQCYHKG _ _ _ factSIIQF5667RSN factNR4MXIFKRW3V («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.RadialPlane)))
theorem factVHIU6OKY7ZZD : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane :=
  propLogicOVQ5B3QYRHE2 _ _ factPIRXRVV6YTXK (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialPlane)))
theorem factIAKUEFMSIRBW : T25Space TopologyByExample.RadialPlane :=
  propLogic2ONNXVYZFURY _ _ factVHIU6OKY7ZZD (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact3U4RAMTI2NDL : T2Space TopologyByExample.RadialPlane :=
  propLogicOVQ5B3QYRHE2 _ _ factIAKUEFMSIRBW (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialPlane)))
theorem factYOI4ADEGIVA5 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RadialPlane) :=
  propLogicHXGCY2TARWSJ _ _ _ fact3U4RAMTI2NDL factMELSYZ2HL4F4 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact4TH4BLZN3QXR : ¬(WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicCBRXN5RBVDRF _ _ _ factSIIQF5667RSN factYOI4ADEGIVA5 («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (TopologyByExample.RadialPlane)))
theorem factKIM2EOUGGKFX : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicHSOW4744KAQM _ _ fact4TH4BLZN3QXR (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))))
theorem factEWH4GT52DS4V : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.locallyArcConnectedSpace
theorem factULONJBMALUDR : LocallyPathConnectedSpace TopologyByExample.RadialPlane :=
  propLogic2ONNXVYZFURY _ _ factEWH4GT52DS4V (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem factA7WIXB3RESTW : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane)) :=
  propLogic4OFN7ABRPNTA _ _ _ factSIIQF5667RSN factULONJBMALUDR («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem factMRYKYKBDB2UJ : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicH7TRD26YR7U4 _ _ factSIIQF5667RSN («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.RadialPlane)))
theorem factYJSKQ6MK5J6O : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factA7WIXB3RESTW factMRYKYKBDB2UJ (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))))
theorem fact2T5PF7U23JQB : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicBTI3WTX5LYSO _ _ factYJSKQ6MK5J6O (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))))
theorem factQ6DTM5OSJWIT : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicHSOW4744KAQM _ _ fact2T5PF7U23JQB (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))))
theorem fact4OF5Q6TEWC42 : LocallyConnectedSpace TopologyByExample.RadialPlane :=
  propLogicOVQ5B3QYRHE2 _ _ factULONJBMALUDR (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialPlane)))
theorem factBWGGCKNRB5CL : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane)) :=
  propLogic4OFN7ABRPNTA _ _ _ factSIIQF5667RSN fact4OF5Q6TEWC42 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.RadialPlane)))
theorem factYWZPXGGLTRVC : ¬(NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicCBRXN5RBVDRF _ _ _ factSIIQF5667RSN factKAVKERQCPN74 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.RadialPlane)))
theorem factZIEX2VDGRO2Z : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialPlane) :=
  propLogicBTI3WTX5LYSO _ _ factNR4MXIFKRW3V (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RadialPlane)))
theorem factBCVILNV477TA : ¬(ParacompactSpace TopologyByExample.RadialPlane) :=
  propLogicBTI3WTX5LYSO _ _ factZIEX2VDGRO2Z (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem factGQNB7IKOEWHW : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicCBRXN5RBVDRF _ _ _ factSIIQF5667RSN factBCVILNV477TA («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem factOVBRTMN4KSZW : ¬(PerfectlyNormalSpace TopologyByExample.RadialPlane) :=
  propLogicBTI3WTX5LYSO _ _ factZIEX2VDGRO2Z (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem factUQ2E4I755LXY : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicCBRXN5RBVDRF _ _ _ factSIIQF5667RSN factOVBRTMN4KSZW («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.RadialPlane)))
theorem factHAIWL2NS7DK2 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicH7TRD26YR7U4 _ _ factSIIQF5667RSN («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.RadialPlane)))
theorem factOE2JF5OVFYSA : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicHSOW4744KAQM _ _ factHAIWL2NS7DK2 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))))
theorem factKU52WVAMQ5TR : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicBTI3WTX5LYSO _ _ factHAIWL2NS7DK2 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))))
theorem factBZBCUEHJ33GJ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicH7TRD26YR7U4 _ _ factSIIQF5667RSN («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.RadialPlane)))
theorem factYEVDGBMNYIYS : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicHSOW4744KAQM _ _ factBZBCUEHJ33GJ (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))))
theorem factMTRT2YEWM4MW : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicBTI3WTX5LYSO _ _ factYJSKQ6MK5J6O (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))))
theorem factX2HJZWZZ6DGP : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RadialPlane))) :=
  propLogicH7TRD26YR7U4 _ _ factSIIQF5667RSN («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.RadialPlane)))
theorem fact6AS2VYRZ6GJ4 : CompactSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  have h2816 : ∃ x : (Icc (0 : ℝ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := Icc (0 : ℝ) 1
    let h_has_bot := h2816
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem factMP53UAEPDZEG : T0Space (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  (by
    let X := Icc (0 : ℝ) 1
    exact (inferInstance))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionQRR5KILSGJZJ : Nonempty (Topology.WithUpper (Icc (0 : ℝ) 1)) := by
  have h2819 : ∃ x : (Icc (0 : ℝ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h2820 : Nonempty (Icc (0 : ℝ) 1) := (by
    let X := Icc (0 : ℝ) 1
    let h_has_bot := h2819
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℝ) 1) := h2820
  have h2818 : Nonempty (Topology.WithUpper (Icc (0 : ℝ) 1)) := (by
    let X := Icc (0 : ℝ) 1
    let h_has_bot := h2819
    let h_nonempty := h2820
    exact (inferInstance))
  exact h2818
theorem factXTYFQJCOIHCG : TopologyByExample.HasClosedPoint (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  have _h2821 : Nonempty (Topology.WithUpper (Icc (0 : ℝ) 1)) := conditionQRR5KILSGJZJ
  propLogicB6XQEAJICZUX _ _ _ fact6AS2VYRZ6GJ4 factMP53UAEPDZEG (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factWMPSIKQZMUX2 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := TopologyByExample.RealRayArcs.arcConnectedSpace (X := Set.Icc (0 : ℝ) 1)
theorem fact3X2AHUC5KX6F : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicZF4HGXHHD7OD _ _ _ factXTYFQJCOIHCG factWMPSIKQZMUX2 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factBDGDU7M3XD7M : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicQA3ETDHLA3MO _ _ factXTYFQJCOIHCG («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factRUKSUA5QK772 : TopologyByExample.HasGenericPoint (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  have h2832 : ∃ x : (Icc (0 : ℝ) 1), IsTop x := ⟨⊤, isTop_top⟩
  (by
    let X := Icc (0 : ℝ) 1
    let h_has_top := h2832
    exact (TopologyByExample.RightOrderTopologies.hasGenericPoint h_has_top))
theorem factLRMVMORHRH4X : PreirreducibleSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  propLogic2ONNXVYZFURY _ _ factRUKSUA5QK772 (fun _ ↦ «conditional_rule.has-generic-point-implies-hyperconnected» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factSJYRX24MH6EA : ¬(TopologyByExample.HasIsolatedPoint (Topology.WithUpper (Icc (0 : ℝ) 1))) := TopologyByExample.IsolatedMore.unit
theorem factLOO3UUPL2OZD : ¬(Subsingleton (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  have _h2836 : Nonempty (Topology.WithUpper (Icc (0 : ℝ) 1)) := conditionQRR5KILSGJZJ
  propLogicBTI3WTX5LYSO _ _ factSJYRX24MH6EA (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factRIINNVODJYHZ : ¬(IndiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factMP53UAEPDZEG factLOO3UUPL2OZD (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factR2HGELL42OJZ : ¬(RegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogic35ABAMOZBBM3 _ _ _ factLRMVMORHRH4X factRIINNVODJYHZ (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factAGZZF3R6GLAN : ¬(RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicJWLSDYAZJ74T _ _ _ factXTYFQJCOIHCG factR2HGELL42OJZ («conditional_rule.indiscrete-loop-blowup-regular» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem fact2KAUVNUMV426 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicHSOW4744KAQM _ _ factAGZZF3R6GLAN (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))
theorem factSGBQMD25GJ4S : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicHSOW4744KAQM _ _ fact2KAUVNUMV426 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))
theorem factBLGK672AOOWR : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  (by
    let X := Icc (0 : ℝ) 1
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem factYINVH2P37HAT : CompletelyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  propLogicOVQ5B3QYRHE2 _ _ factBLGK672AOOWR (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factPOLMSFVY4VUS : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicZF4HGXHHD7OD _ _ _ factXTYFQJCOIHCG factYINVH2P37HAT («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem fact57ADDTQ2OR67 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  propLogic2ONNXVYZFURY _ _ factLRMVMORHRH4X (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem fact7N5SBIQE4VGR : ¬(CompletelyRegularSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicNDFIW4KYMVYV _ _ _ fact57ADDTQ2OR67 factRIINNVODJYHZ (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factNW6BTKQPBKZM : ¬(CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicYLCJD2M3SVOD _ _ _ factXTYFQJCOIHCG fact7N5SBIQE4VGR («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factKOKHRFGEPCKZ : TopologyByExample.FixedPointProperty (Topology.WithUpper (Icc (0 : ℝ) 1)) := TopologyByExample.FixedOrders.unit
theorem fact3X36VZQNBIWF : PreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  propLogicOVQ5B3QYRHE2 _ _ factKOKHRFGEPCKZ (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factSEN5X4M6HNBS : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicZF4HGXHHD7OD _ _ _ factXTYFQJCOIHCG fact3X36VZQNBIWF («conditional_rule.indiscrete-loop-blowup-connected» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factJZRPJPKKLLGF : CountablyCompactSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  propLogic2ONNXVYZFURY _ _ fact6AS2VYRZ6GJ4 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factSJAC3P4NZR5H : TopologyByExample.CountablyParacompactSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  propLogic2ONNXVYZFURY _ _ factJZRPJPKKLLGF (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factGETKV55AGI6M : TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  propLogicOVQ5B3QYRHE2 _ _ factSJAC3P4NZR5H (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factDLXFZJLAXC2N : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicZF4HGXHHD7OD _ _ _ factXTYFQJCOIHCG factGETKV55AGI6M («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factLOTHTNLGIEEL : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicH7TRD26YR7U4 _ _ factXTYFQJCOIHCG («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factU5JVEFUUNI5C : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicHSOW4744KAQM _ _ factLOTHTNLGIEEL (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))
theorem fact2T3LI4AHDLUS : WeaklyLocallyCompactSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  (by
    let X := Icc (0 : ℝ) 1
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem factO7KIAFPNICVO : WeaklyLocallyCompactSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicX7EGJFB2ERZ6 _ _ _ factXTYFQJCOIHCG fact2T3LI4AHDLUS («conditional_rule.indiscrete-loop-blowup-weakly-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factDFT7IVCEMBOZ : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogic4UB2S7LKD7V7 _ _ _ factO7KIAFPNICVO factAGZZF3R6GLAN (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))
theorem fact6BSAXE3KYWAV : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicBTI3WTX5LYSO _ _ factDFT7IVCEMBOZ (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))
theorem factDR6ZRBYZAHW2 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicHSOW4744KAQM _ _ fact6BSAXE3KYWAV (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))
theorem fact7F7Y7Z2YYFUK : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicBTI3WTX5LYSO _ _ factBDGDU7M3XD7M (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))
theorem factZLW2QNHOZGPH : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicH7TRD26YR7U4 _ _ factXTYFQJCOIHCG («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factOKQXRFXKGNDK : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := TopologyByExample.RealRayArcs.locallyArcConnectedSpace (X := Set.Icc (0 : ℝ) 1)
theorem fact5TK7IFF75XEX : LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  propLogic2ONNXVYZFURY _ _ factOKQXRFXKGNDK (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factKH3UKFYBSQRB : LocallyConnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  propLogicOVQ5B3QYRHE2 _ _ fact5TK7IFF75XEX (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factHDRNRTFAMTMR : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicX7EGJFB2ERZ6 _ _ _ factXTYFQJCOIHCG factKH3UKFYBSQRB («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factQL6PB22RQG65 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicX7EGJFB2ERZ6 _ _ _ factXTYFQJCOIHCG fact5TK7IFF75XEX («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem fact6ICNCTXFZYHS : NormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  propLogic2ONNXVYZFURY _ _ factYINVH2P37HAT (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factOE3BJOYWH6DX : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicX7EGJFB2ERZ6 _ _ _ factXTYFQJCOIHCG fact6ICNCTXFZYHS («conditional_rule.indiscrete-loop-blowup-normal» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factRS53DURZMU2R : ParacompactSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  propLogic2ONNXVYZFURY _ _ fact6AS2VYRZ6GJ4 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factROSWB6XVKS3I : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicX7EGJFB2ERZ6 _ _ _ factXTYFQJCOIHCG factRS53DURZMU2R («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factKMBEUTBPCMSM : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) :=
  propLogic2ONNXVYZFURY _ _ factWMPSIKQZMUX2 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factFTDKMPNJMLKO : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicX7EGJFB2ERZ6 _ _ _ factXTYFQJCOIHCG factKMBEUTBPCMSM («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem fact4ALL6KZ6XRBG : TopologyByExample.SoberSpace (Topology.WithUpper (Icc (0 : ℝ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.interval_sober
theorem factTAAYSE3EHZMQ : ¬(T1Space (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicHCJW77YT22FH _ _ _ _ factLRMVMORHRH4X fact4ALL6KZ6XRBG factLOO3UUPL2OZD (fun _ _ _ ↦ «conditional_rule.hyperconnected-t1-sober-implies-subsingleton» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factRY3ZG3W6OXFF : ¬(R0Space (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicPO62FX7M2V75 _ _ _ factMP53UAEPDZEG factTAAYSE3EHZMQ (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem fact2OJIKR53GLJ4 : ¬(PerfectlyNormalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicHSOW4744KAQM _ _ factRY3ZG3W6OXFF (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factEYR3WQINZXTV : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicJWLSDYAZJ74T _ _ _ factXTYFQJCOIHCG fact2OJIKR53GLJ4 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factQ5U4T3GDVBPQ : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicH7TRD26YR7U4 _ _ factXTYFQJCOIHCG («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem fact77GXNDIDCREJ : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicHSOW4744KAQM _ _ factQ5U4T3GDVBPQ (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))
theorem factV4QXG2TJFC34 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicH7TRD26YR7U4 _ _ factXTYFQJCOIHCG («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factRCJXRSLQS24W : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicBTI3WTX5LYSO _ _ factQ5U4T3GDVBPQ (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))
theorem factHUW6NM2R2UEQ : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicH7TRD26YR7U4 _ _ factXTYFQJCOIHCG («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem fact5YM7O62RLO22 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicHSOW4744KAQM _ _ factHUW6NM2R2UEQ (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))
theorem factKJ7XHCMQKWQC : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))) :=
  propLogicBTI3WTX5LYSO _ _ factDFT7IVCEMBOZ (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (Topology.WithUpper (Icc (0 : ℝ) 1)))))
theorem factLAW6WG6JYWFW : T2Space TopologyByExample.RudinArcSpace := inferInstance
theorem factKITEAXUXHKEN : T1Space TopologyByExample.RudinArcSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factLAW6WG6JYWFW (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionJYXJD3U6FFNC : Nonempty TopologyByExample.RudinArcSpace := by
  have h2929 : Nonempty TopologyByExample.RudinArcSpace := inferInstance
  exact h2929
theorem factXQ6JBQOR5CR4 : TopologyByExample.HasClosedPoint TopologyByExample.RudinArcSpace :=
  have _h2930 : Nonempty TopologyByExample.RudinArcSpace := conditionJYXJD3U6FFNC
  propLogicOVQ5B3QYRHE2 _ _ factKITEAXUXHKEN (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem factZX6TSYBTGHKV : PreconnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem factW5FRWLDQOAOG : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem factTEB3ISXT64EP : TopologyByExample.PathPreconnectedSpace TopologyByExample.RudinArcSpace :=
  propLogicVXPYTCAQVOBL _ _ _ factZX6TSYBTGHKV factW5FRWLDQOAOG (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact6PHTJOF3IGEC : TopologyByExample.ArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogicZ5QG5UVBVFQI _ _ _ factLAW6WG6JYWFW factTEB3ISXT64EP (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem factFZ3LST3HXAGJ : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogicO42LYDPA36XR _ _ _ factXQ6JBQOR5CR4 fact6PHTJOF3IGEC («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem factQVCPYUW7GXWC : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicQA3ETDHLA3MO _ _ factXQ6JBQOR5CR4 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem factZJGEEIBDLHLE : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
theorem fact72TRG2HKHK62 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogicBTI3WTX5LYSO _ _ factZJGEEIBDLHLE (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem factZQ2V73ASNDHQ : ¬(SigmaCompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic4UB2S7LKD7V7 _ _ _ factLAW6WG6JYWFW fact72TRG2HKHK62 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem factSESPD7JPH2BM : ¬(CompactSpace TopologyByExample.RudinArcSpace) :=
  propLogicHSOW4744KAQM _ _ factZQ2V73ASNDHQ (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem factKOQPYQAYS4L5 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicTNWLQHQCYHKG _ _ _ factXQ6JBQOR5CR4 factSESPD7JPH2BM («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact5GJOTWADIBQ6 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_completelyNormalSpace
theorem fact6L44VQAQK5VZ : ¬(PerfectlyNormalSpace TopologyByExample.RudinArcSpace) :=
  propLogicBTI3WTX5LYSO _ _ fact5GJOTWADIBQ6 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem factS5GDI5GXORKW : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicCBRXN5RBVDRF _ _ _ factXQ6JBQOR5CR4 fact6L44VQAQK5VZ («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem factRCVBNIZXNBU2 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicHSOW4744KAQM _ _ factS5GDI5GXORKW (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem factDKDRZSVDTGRE : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicHSOW4744KAQM _ _ factRCVBNIZXNBU2 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem factJZJD4QSMK5MI : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicTNWLQHQCYHKG _ _ _ factXQ6JBQOR5CR4 fact5GJOTWADIBQ6 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem factMBHE6YJ3QYBD : NormalSpace TopologyByExample.RudinArcSpace := inferInstance
theorem factJHXYR23FUTLV : R0Space TopologyByExample.RudinArcSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factKITEAXUXHKEN (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinArcSpace)))
theorem factFSGVDEFO4QWU : CompletelyRegularSpace TopologyByExample.RudinArcSpace :=
  propLogicNA4FZDH3CX7X _ _ _ factMBHE6YJ3QYBD factJHXYR23FUTLV (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem factSTGIWGWMPQAV : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogicO42LYDPA36XR _ _ _ factXQ6JBQOR5CR4 factFSGVDEFO4QWU («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem factICPWE3O5BUEC : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogicO42LYDPA36XR _ _ _ factXQ6JBQOR5CR4 factZX6TSYBTGHKV («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem factUA2JEFRYOKEI : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicTNWLQHQCYHKG _ _ _ factXQ6JBQOR5CR4 factZJGEEIBDLHLE («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem factZNLT7FAZDV3T : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicH7TRD26YR7U4 _ _ factXQ6JBQOR5CR4 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.RudinArcSpace)))
theorem fact3KSPUU3C6P74 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicHSOW4744KAQM _ _ factZNLT7FAZDV3T (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem factHFFZQWJBFEFS : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic4OFN7ABRPNTA _ _ _ factXQ6JBQOR5CR4 factW5FRWLDQOAOG («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem factIPZTW3QT2KUA : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicH7TRD26YR7U4 _ _ factXQ6JBQOR5CR4 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact4E7NJOA7OZFB : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factHFFZQWJBFEFS factIPZTW3QT2KUA (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem factUFG6UG62DTCQ : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicBTI3WTX5LYSO _ _ fact4E7NJOA7OZFB (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem factUN7J5ZRG4MML : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicHSOW4744KAQM _ _ factUFG6UG62DTCQ (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem factRQUOVYHL7HFS : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem factWVEXJVXCTAFK : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factQVCPYUW7GXWC (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact2WQ7VJKYLWCE : LocallyConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factW5FRWLDQOAOG (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem factB32OD2WMU5W3 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic4OFN7ABRPNTA _ _ _ factXQ6JBQOR5CR4 fact2WQ7VJKYLWCE («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem factAF6WU2NH5OGY : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic4OFN7ABRPNTA _ _ _ factXQ6JBQOR5CR4 factMBHE6YJ3QYBD («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem factMDCQS5RKOBM7 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogicBTI3WTX5LYSO _ _ factZJGEEIBDLHLE (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem factRZEPNF6ZCTSU : ¬(ParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogicBTI3WTX5LYSO _ _ factMDCQS5RKOBM7 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem factBZOZRABLB25R : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicCBRXN5RBVDRF _ _ _ factXQ6JBQOR5CR4 factRZEPNF6ZCTSU («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem factD7TI76EFSGUC : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic4OFN7ABRPNTA _ _ _ factXQ6JBQOR5CR4 factTEB3ISXT64EP («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact3BX2IHFNGZOV : TopologyByExample.PseudonormalSpace TopologyByExample.RudinArcSpace :=
  propLogic2ONNXVYZFURY _ _ factMBHE6YJ3QYBD (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.RudinArcSpace)))
theorem factHWCGKKYYR3HR : RegularSpace TopologyByExample.RudinArcSpace :=
  propLogicILAKSUV5ZV37 _ _ _ factKITEAXUXHKEN fact3BX2IHFNGZOV (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem factQEILTPAHBRRV : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic4OFN7ABRPNTA _ _ _ factXQ6JBQOR5CR4 factHWCGKKYYR3HR («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem factRBKDY423ONMJ : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicH7TRD26YR7U4 _ _ factXQ6JBQOR5CR4 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem factKCJREXHMSSBA : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicHSOW4744KAQM _ _ factRBKDY423ONMJ (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem factS6SJ4AZTIG4J : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicH7TRD26YR7U4 _ _ factXQ6JBQOR5CR4 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem factYMPVXZJJ7WQR : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factRBKDY423ONMJ (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem factGGX3M4NIHXKL : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicH7TRD26YR7U4 _ _ factXQ6JBQOR5CR4 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem factQ6CQ2PWEQQGG : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicHSOW4744KAQM _ _ factGGX3M4NIHXKL (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem factKWYM3G6CDCFY : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicBTI3WTX5LYSO _ _ fact4E7NJOA7OZFB (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem factJG4VN3E2GR26 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factS6SJ4AZTIG4J (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem factNSUN6RKUZR5L : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem factKAGAYRYOVDX6 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factNSUN6RKUZR5L (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem factZFN26NLOFML2 : T2Space TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factKAGAYRYOVDX6 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem factKQ2TPVND6JR5 : T1Space TopologyByExample.WarsawCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factZFN26NLOFML2 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionEZYW4T4Q7QP5 : Nonempty TopologyByExample.WarsawCircle := by
  have h3029 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h3029
theorem factRBWCHZMJBNWN : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h3030 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicOVQ5B3QYRHE2 _ _ factKQ2TPVND6JR5 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact7ASI74TRS5RE : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogicQA3ETDHLA3MO _ _ factRBWCHZMJBNWN («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact7E4CECTIEM7S : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem factAGFYK66DOGUZ : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogicO42LYDPA36XR _ _ _ factRBWCHZMJBNWN fact7E4CECTIEM7S («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact2NVIQ2QZQ4XT : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factKAGAYRYOVDX6 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem factWDXD73FBDZGD : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogicOVQ5B3QYRHE2 _ _ fact2NVIQ2QZQ4XT (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem factJL4IWDFRNFYP : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogicO42LYDPA36XR _ _ _ factRBWCHZMJBNWN factWDXD73FBDZGD («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem factV7D2I3YZLPIJ : TopologyByExample.DieudonneCompleteSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factNSUN6RKUZR5L (fun _ ↦ «conditional_rule.completely-metrizable-implies-dieudonne-complete» (X := (TopologyByExample.WarsawCircle)))
theorem factFHHHRMQ3MDYR : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factV7D2I3YZLPIJ (fun _ ↦ «conditional_rule.dieudonne-complete-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem factAQUOF7JUDJS2 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogicO42LYDPA36XR _ _ _ factRBWCHZMJBNWN factFHHHRMQ3MDYR («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem factVFBOURKP4OE7 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem factSWHPNOLJUO7E : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factVFBOURKP4OE7 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factLUQL3GE3RHSU : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogicO42LYDPA36XR _ _ _ factRBWCHZMJBNWN factSWHPNOLJUO7E («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factGDBLUTVH22DQ : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ fact7E4CECTIEM7S (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem factXZKKEMNMRVRB : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factGDBLUTVH22DQ (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact4ERJ4BBKWJJL : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factXZKKEMNMRVRB (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem factHLBZAKONNFAD : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogicO42LYDPA36XR _ _ _ factRBWCHZMJBNWN fact4ERJ4BBKWJJL («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem factNWRKUV3SGRSX : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogicH7TRD26YR7U4 _ _ factRBWCHZMJBNWN («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.WarsawCircle)))
theorem factHX5G4WR7I7ZX : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogicBTI3WTX5LYSO _ _ factNWRKUV3SGRSX (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem factBHLLEQJ3QSGR : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogicBTI3WTX5LYSO _ _ factHX5G4WR7I7ZX (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem factAC6LVYS776HY : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogicBTI3WTX5LYSO _ _ factBHLLEQJ3QSGR (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem factGXEE2MRFXPAF : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogicHSOW4744KAQM _ _ factAC6LVYS776HY (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem factMLOKVJ4JYUPG : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogicBTI3WTX5LYSO _ _ fact7ASI74TRS5RE (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem factWTWTFZBQYAJ5 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact6MJWJGG7L6JR : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogicCBRXN5RBVDRF _ _ _ factRBWCHZMJBNWN factWTWTFZBQYAJ5 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factXGBO6E7ONQZW : NormalSpace TopologyByExample.WarsawCircle :=
  propLogicB6XQEAJICZUX _ _ _ fact7E4CECTIEM7S factZFN26NLOFML2 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact2TRN4AIGO3FW : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic4OFN7ABRPNTA _ _ _ factRBWCHZMJBNWN factXGBO6E7ONQZW («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem factZGEOAYCL6LLO : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ fact7E4CECTIEM7S (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact7O75KXKY5X5L : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic4OFN7ABRPNTA _ _ _ factRBWCHZMJBNWN factZGEOAYCL6LLO («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem factQTXJMAV4XM6S : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factKAGAYRYOVDX6 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem factRU22VJXUOA5P : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic4OFN7ABRPNTA _ _ _ factRBWCHZMJBNWN factQTXJMAV4XM6S («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem factXSBADUVUOGH4 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic2ONNXVYZFURY _ _ factPG3ZXG4WNWDW (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact5LSOVOTZAMJQ : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogicOVQ5B3QYRHE2 _ _ factXSBADUVUOGH4 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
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
theorem fact2R2BPVWAQSWS : Cardinal.mk (WithTopology (ℝ) ⊤) = Cardinal.continuum := TopologyByExample.IndiscreteCardinality.real_continuum
theorem factI2J62B7TFREI : ¬(Cardinal.mk (WithTopology (ℝ) ⊤) < Cardinal.continuum) :=
  propLogic5WFBFOOQH3TN _ _ fact2R2BPVWAQSWS (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (WithTopology (ℝ) ⊤)) (h1 := h1))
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
theorem factKQEZXEH7LJI4 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h3114 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h3114
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h3114
    exact (not_subsingleton X))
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
  propLogic35ABAMOZBBM3 _ _ _ factDQ2FBWD2R4MS factHKDN5IW53XJX (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem factXLUUTJE2MKJX : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factPRAF63QVYHSW factHKDN5IW53XJX (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact4F6TRLX3KFJQ : ¬(TotallySeparatedSpace (WithTopology (ℝ) ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ factN2E2MZ2VQAHU (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem factHFOU7NCXBHIV : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ factN2E2MZ2VQAHU (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem factIWASZU4M4RDP : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicQA3ETDHLA3MO _ _ fact4OMAANSW3OAS («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factBOGUWAXTAPHH : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS factO6TREBAM5TBR («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factBV5Y4RSAJQKX : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS factHC6YSM6DSQLD («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factI4UP2RVT34DS : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem factDN735ZKS3CKJ : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogicHSOW4744KAQM _ _ factI4UP2RVT34DS (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem factRUQ65EJIT5I4 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem factXDMCQXA3HQ2V : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogicOVQ5B3QYRHE2 _ _ factRUQ65EJIT5I4 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact2IA6JFPZ7FDZ : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicCKJA4JJI635J _ _ _ factDN735ZKS3CKJ factXDMCQXA3HQ2V («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem factSJWGFKDRUD4F : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicZF4HGXHHD7OD _ _ _ fact4OMAANSW3OAS fact2IA6JFPZ7FDZ («conditional_rule.indiscrete-tail-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factWGKSDANLMGOW : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem factJJAHMHBDU2H3 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2ONNXVYZFURY _ _ factWGKSDANLMGOW (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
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
theorem factBOEPL67MS2IR : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4OMAANSW3OAS factUIGN5N52DQY5 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factIXKXQE7OOVNO : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicJWLSDYAZJ74T _ _ _ fact4OMAANSW3OAS factH3NIB7BW3ZA7 («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factZF7FLKNBDQSO : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4OMAANSW3OAS factASRQAAJEBGOD («conditional_rule.indiscrete-tail-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factGCTB2DP6VI6L : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicX7EGJFB2ERZ6 _ _ _ fact4OMAANSW3OAS factSTEML7USLYJU («conditional_rule.indiscrete-tail-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factRKG3WAAOP3ZH : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicH7TRD26YR7U4 _ _ fact4OMAANSW3OAS («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factNIMIJYGOD2YU : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicH7TRD26YR7U4 _ _ fact4OMAANSW3OAS («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factHPRYVJNNLZPC : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicBTI3WTX5LYSO _ _ factNIMIJYGOD2YU (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact3FDLG6IRS4F7 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicQA3ETDHLA3MO _ _ factXQ6JBQOR5CR4 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem factAPQJVW6VDOM7 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicQA3ETDHLA3MO _ _ factXQ6JBQOR5CR4 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem factXMRWP7UEQGNT : ¬(CompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicTNWLQHQCYHKG _ _ _ factXQ6JBQOR5CR4 factSESPD7JPH2BM («conditional_rule.indiscrete-tail-blowup-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem factUTDSS6SX5YGZ : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicCBRXN5RBVDRF _ _ _ factXQ6JBQOR5CR4 fact6L44VQAQK5VZ («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem factJMEAECWI57WF : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicHSOW4744KAQM _ _ factUTDSS6SX5YGZ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem factL5DXGIV3ROUE : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicHSOW4744KAQM _ _ factJMEAECWI57WF (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem factM3ZTLU5M3AEV : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicTNWLQHQCYHKG _ _ _ factXQ6JBQOR5CR4 fact5GJOTWADIBQ6 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem factCDL4WJCGTPBM : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogicO42LYDPA36XR _ _ _ factXQ6JBQOR5CR4 factFSGVDEFO4QWU («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact7DJLX5MW327H : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogicO42LYDPA36XR _ _ _ factXQ6JBQOR5CR4 factZX6TSYBTGHKV («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact6CXUVKF6AQBS : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicTNWLQHQCYHKG _ _ _ factXQ6JBQOR5CR4 factZJGEEIBDLHLE («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem factZ6UVMI3KTP5V : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicH7TRD26YR7U4 _ _ factXQ6JBQOR5CR4 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (TopologyByExample.RudinArcSpace)))
theorem factAYVXUUBWOWP3 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicHSOW4744KAQM _ _ factZ6UVMI3KTP5V (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem factMB4P6NQVGKD2 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic4OFN7ABRPNTA _ _ _ factXQ6JBQOR5CR4 factTEB3ISXT64EP («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem factAJBZYEHOOGWM : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factMB4P6NQVGKD2 fact3FDLG6IRS4F7 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem factPUG2QKNCZ4B3 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factAJBZYEHOOGWM (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem factBVGKPWBGK2I5 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicHSOW4744KAQM _ _ factPUG2QKNCZ4B3 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem factU7QKZ5IV2H5D : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factAPQJVW6VDOM7 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem factNL7Q63BLIRGK : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicH7TRD26YR7U4 _ _ factXQ6JBQOR5CR4 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem factWQB4CQIHGLGP : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic4OFN7ABRPNTA _ _ _ factXQ6JBQOR5CR4 fact2WQ7VJKYLWCE («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem factPBJ6KJ47DD6X : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic4OFN7ABRPNTA _ _ _ factXQ6JBQOR5CR4 factMBHE6YJ3QYBD («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem factCFCSJHOPC4B5 : ¬(ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicCBRXN5RBVDRF _ _ _ factXQ6JBQOR5CR4 factRZEPNF6ZCTSU («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem factD4BIIKUEIBJU : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic4OFN7ABRPNTA _ _ _ factXQ6JBQOR5CR4 factHWCGKKYYR3HR («conditional_rule.indiscrete-tail-blowup-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem factFC26NBYAZYNB : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicH7TRD26YR7U4 _ _ factXQ6JBQOR5CR4 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact3I5DKVDRU2JC : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicHSOW4744KAQM _ _ factFC26NBYAZYNB (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact6EFPMSI643N2 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicH7TRD26YR7U4 _ _ factXQ6JBQOR5CR4 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem factAWPR624REAFI : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factFC26NBYAZYNB (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact3EFKOY4GO364 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicH7TRD26YR7U4 _ _ factXQ6JBQOR5CR4 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact523IFED7DDWD : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicHSOW4744KAQM _ _ fact3EFKOY4GO364 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem factTYPPDAW2BM46 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factAJBZYEHOOGWM (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem factFLTHYJCNGPKT : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem factNZIFPQ2GJAVX : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_biconnected
theorem factY2WMHQ3KGTL6 : ¬(Subsingleton TopologyByExample.IntegerBroom) :=
  propLogicBTI3WTX5LYSO _ _ factNZIFPQ2GJAVX (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact7RE6M35MQMGJ : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.IntegerBroom) :=
  propLogicNXLAYIACK4BU _ _ _ factFLTHYJCNGPKT factY2WMHQ3KGTL6 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem factGCVK2QPXPYG4 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.IntegerBroom)) := TopologyByExample.IntegerBroom.not_not_isMeagre_univ
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionH56IVW4W6B67 : Nonempty TopologyByExample.IntegerBroom := by
  have h3275 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h3275
theorem factBA7HKZ3BPEZY : ¬(BaireSpace TopologyByExample.IntegerBroom) :=
  have _h3276 : Nonempty TopologyByExample.IntegerBroom := conditionH56IVW4W6B67
  propLogicHSOW4744KAQM _ _ factGCVK2QPXPYG4 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.IntegerBroom)))
theorem fact5KFGZVVQM423 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact35VR2RCD7QQH : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.IntegerBroom) :=
  propLogicBTI3WTX5LYSO _ _ factBA7HKZ3BPEZY (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.IntegerBroom)))
theorem factXEDCRI6VOWNG : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem factKZC5DI2ZV2IT : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_semiregularSpace
theorem factCJGDP2YYROGD : ¬(RegularSpace TopologyByExample.IntegerBroom) :=
  propLogicHSOW4744KAQM _ _ factKZC5DI2ZV2IT (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IntegerBroom)))
theorem factZJFIW5O3KRGC : ¬(CompletelyRegularSpace TopologyByExample.IntegerBroom) :=
  propLogicHSOW4744KAQM _ _ factCJGDP2YYROGD (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.IntegerBroom)))
theorem factG2UVARFT73VQ : TopologyByExample.HasCutPoint TopologyByExample.IntegerBroom := TopologyByExample.CutMore.integerBroom
theorem factBD7ZGYDDKLHC : PreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogicOVQ5B3QYRHE2 _ _ factG2UVARFT73VQ (fun _ ↦ «conditional_rule.has-cut-point-implies-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact4NT5DXDKBFKU : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2ONNXVYZFURY _ _ fact5KFGZVVQM423 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact2VYYHJHL4JQX : TopologyByExample.CountablyParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2ONNXVYZFURY _ _ fact4NT5DXDKBFKU (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact2TWQXNRAUH4M : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom :=
  propLogicOVQ5B3QYRHE2 _ _ fact2VYYHJHL4JQX (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem factYSAYGMENHZW4 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem factCUMRXTB3CYZQ : ¬(DiscreteTopology TopologyByExample.IntegerBroom) :=
  propLogicHSOW4744KAQM _ _ factYSAYGMENHZW4 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.IntegerBroom)))
theorem factF3M57J7SJDM2 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact4FETCJ4I3LV3 : TopologyByExample.StronglyConnectedSpace TopologyByExample.IntegerBroom :=
  propLogicOVQ5B3QYRHE2 _ _ factF3M57J7SJDM2 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.IntegerBroom)))
theorem factFVZSFHKNGDXL : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.IntegerBroom) :=
  propLogicNXLAYIACK4BU _ _ _ fact4FETCJ4I3LV3 factY2WMHQ3KGTL6 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.IntegerBroom)))
theorem factQKN6HWIG6LPZ : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
theorem factRJKTXSON5M4K : TopologyByExample.HasClosedPoint TopologyByExample.IntegerBroom :=
  have _h3299 : Nonempty TopologyByExample.IntegerBroom := conditionH56IVW4W6B67
  propLogicB6XQEAJICZUX _ _ _ fact5KFGZVVQM423 factQKN6HWIG6LPZ (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.IntegerBroom)))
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
theorem factBFX6KELDUTGD : NormalSpace TopologyByExample.IntegerBroom :=
  propLogicOVQ5B3QYRHE2 _ _ factF3M57J7SJDM2 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem factXRQU7JAOWIVG : ParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2ONNXVYZFURY _ _ fact5KFGZVVQM423 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem factH3LPSGI6LELT : TopologyByExample.PathPreconnectedSpace TopologyByExample.IntegerBroom :=
  propLogicOVQ5B3QYRHE2 _ _ factF3M57J7SJDM2 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem factVX7W4KG7BEOX : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogicBTI3WTX5LYSO _ _ factXEDCRI6VOWNG (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem factIVRNCANIRO7Q : ¬(TopologyByExample.ScatteredSpace TopologyByExample.IntegerBroom) :=
  propLogicBTI3WTX5LYSO _ _ factBA7HKZ3BPEZY (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.IntegerBroom)))
theorem factD422A2IB23GE : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogicHCJW77YT22FH _ _ _ _ factFLTHYJCNGPKT factBFX6KELDUTGD factVX7W4KG7BEOX (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem factZ2KDQSZ3C6UG : WeaklyLocallyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2ONNXVYZFURY _ _ fact5KFGZVVQM423 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.IntegerBroom)))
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
theorem factWQZCOD6UZ7WS : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_biconnected
theorem factZPCLWQD6P7VX : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem factL6IY2UWANGQQ : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogicHSOW4744KAQM _ _ factZPCLWQD6P7VX (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem factCLYB6XDAPXZX : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogicNDFIW4KYMVYV _ _ _ factQGPG7LDOOCLJ factL6IY2UWANGQQ (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact2XOX2RP2DGZP : ¬(CountablyCompactSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_countablyCompactSpace
theorem factVOCST46V6DL6 : TopologyByExample.MetacompactSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.metacompactSpace
theorem factR6JZVNOTBEOQ : TopologyByExample.CountablyMetacompactSpace TopologyByExample.InterlockingInterval :=
  propLogicOVQ5B3QYRHE2 _ _ factVOCST46V6DL6 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.InterlockingInterval)))
theorem factAHFMP5ZMIUB2 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic4UB2S7LKD7V7 _ _ _ factQGPG7LDOOCLJ fact2XOX2RP2DGZP (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem factW34EOUPFF7NZ : ¬(NormalSpace TopologyByExample.InterlockingInterval) :=
  propLogicCEAWPNL42FWE _ _ _ factR6JZVNOTBEOQ factAHFMP5ZMIUB2 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem factUP7V43TDK6BW : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InterlockingInterval) :=
  propLogicHSOW4744KAQM _ _ fact7QHJ2ZPBX6AR (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem factNDU37HR4DT4Z : TopologyByExample.StronglyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2ONNXVYZFURY _ _ factQGPG7LDOOCLJ (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem factSNFOURMAA2BB : ¬(Subsingleton TopologyByExample.InterlockingInterval) :=
  propLogicBTI3WTX5LYSO _ _ factWQZCOD6UZ7WS (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem factOE6XYCTXE6IK : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogicBTI3WTX5LYSO _ _ fact3US7YDIAJPQN (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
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
theorem fact7NNZ3ZHNKNK2 : ¬(RegularSpace TopologyByExample.KModifiedHewittCorkscrew.Space) := TopologyByExample.KModifiedHewittCorkscrew.not_regularSpace
theorem factMMDII5JB7WNM : ¬(WeaklyLocallyCompactSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
  propLogicHXGCY2TARWSJ _ _ _ factFOIAKLTJREAQ fact7NNZ3ZHNKNK2 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factXCZFH2FNX5SH : ¬(CompactSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
  propLogicHSOW4744KAQM _ _ factMMDII5JB7WNM (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factB37NIIADGZ5D : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
  propLogicHSOW4744KAQM _ _ fact7NNZ3ZHNKNK2 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factRGVU4YLJCS5X : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
  propLogicHSOW4744KAQM _ _ factB37NIIADGZ5D (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factK56X2AGDUB3K : T1Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factFOIAKLTJREAQ (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factQK7V6MCPID3D : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
  propLogicNDFIW4KYMVYV _ _ _ factK56X2AGDUB3K fact7NNZ3ZHNKNK2 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factDZMA64A6RVMN : ¬(NormalSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
  propLogicHSOW4744KAQM _ _ factQK7V6MCPID3D (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factRTQSBXHF3L4H : ¬(CompletelyNormalSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
  propLogicHSOW4744KAQM _ _ factDZMA64A6RVMN (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factXINX26LHO2N3 : ¬(CompletelyRegularSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
  propLogicHSOW4744KAQM _ _ fact7NNZ3ZHNKNK2 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factALMO5QHGHMDQ : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KModifiedHewittCorkscrew.Space := TopologyByExample.KModifiedHewittCorkscrew.countablyMetacompactSpace
theorem factDN6EHZBG3ADH : ¬(DiscreteTopology TopologyByExample.KModifiedHewittCorkscrew.Space) :=
  propLogicHSOW4744KAQM _ _ factB37NIIADGZ5D (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factPBCFF7T7JOXA : ¬(Subsingleton TopologyByExample.KModifiedHewittCorkscrew.Space) :=
  propLogicBTI3WTX5LYSO _ _ factDN6EHZBG3ADH (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factR4PH5ONSJEQN : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factXWHRBODNJAHF factPBCFF7T7JOXA (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionSFHAZUMCO4HV : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := by
  have h3388 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := inferInstance
  exact h3388
theorem factTX6T22OZAO3W : TopologyByExample.HasClosedPoint TopologyByExample.KModifiedHewittCorkscrew.Space :=
  have _h3389 : Nonempty TopologyByExample.KModifiedHewittCorkscrew.Space := conditionSFHAZUMCO4HV
  propLogicOVQ5B3QYRHE2 _ _ factK56X2AGDUB3K (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factXD3RM5JG5HBK : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogicZ5QG5UVBVFQI _ _ _ factFOIAKLTJREAQ factIKBCYMT7BAAF (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factCM6YHOMQXEZV : LocallyConnectedSpace TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factIKBCYMT7BAAF (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factMOEX4425ZK4J : ¬(ParacompactSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factFOIAKLTJREAQ factDZMA64A6RVMN (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factH3WVTB6LLZLL : ¬(PerfectlyNormalSpace TopologyByExample.KModifiedHewittCorkscrew.Space) :=
  propLogicBTI3WTX5LYSO _ _ factRTQSBXHF3L4H (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factBSYCQNN6ZYZR : T0Space TopologyByExample.KModifiedHewittCorkscrew.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factK56X2AGDUB3K (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KModifiedHewittCorkscrew.Space)))
theorem factYOUG4BEAMUAZ : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem factPLI74UMPQZXX : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact3T35MZBLGDNW : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact577FKEMCP746 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogicBTI3WTX5LYSO _ _ fact3T35MZBLGDNW (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem factDDWYQXXA4KAD : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogicPO62FX7M2V75 _ _ _ factPLI74UMPQZXX fact577FKEMCP746 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem factBRRYKELSMD5S : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem factUBCFL7WOURWH : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogicHSOW4744KAQM _ _ factBRRYKELSMD5S (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem factBEOHN7S5F7KV : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogicHSOW4744KAQM _ _ factUBCFL7WOURWH (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem factKJOOR2BY73NI : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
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
theorem fact3FJVSTYB3YLC : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem factD57HUANJLV3P : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogicVXPYTCAQVOBL _ _ _ factKJOOR2BY73NI fact3FJVSTYB3YLC (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem factMSFV23R5Z3B6 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogicBTI3WTX5LYSO _ _ factBRRYKELSMD5S (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact2F7EKWPWIIH7 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogicPO62FX7M2V75 _ _ _ factD57HUANJLV3P factMSFV23R5Z3B6 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem factQLVTVSLWAVLF : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyLine) :=
  propLogicHSOW4744KAQM _ _ fact2F7EKWPWIIH7 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem factCPYSY2CZQETY : T0Space TopologyByExample.KhalimskyLine :=
  propLogic2ONNXVYZFURY _ _ factPLI74UMPQZXX (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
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
theorem fact6E6ZUJ46FB2K : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic35ABAMOZBBM3 _ _ _ factKJOOR2BY73NI fact577FKEMCP746 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem factFEYEG2MMLN6S : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogicCEAWPNL42FWE _ _ _ factZAAZ5MNT2GX2 fact577FKEMCP746 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact72VFAEQVKOF7 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyLine) :=
  propLogicBTI3WTX5LYSO _ _ fact6E6ZUJ46FB2K (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact7B3HDEXQZSHI : ¬(T25Space TopologyByExample.KhalimskyLine) :=
  propLogicBTI3WTX5LYSO _ _ factWFYRSP6BWWFV (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyLine)))
theorem factCYGY45JXZS2R : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic35ABAMOZBBM3 _ _ _ factKJOOR2BY73NI fact4YPHZ3TDK4UJ (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem factCVZECKOKV3VX : ¬(AlexandrovDiscrete TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_alexandrovDiscrete
theorem factBU4M5ZNKOS3Z : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_biconnectedSpace
theorem factT2OL4V42NTVK : CompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.CompactParacompactProfiles.khalimskyOmegaOne_compactSpace
theorem factAM24B2GFMI5I : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.locallyConnectedSpace
theorem factHF6A6JQC3PXN : PreconnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.preconnectedSpace
theorem factS5Q6HI7O64CI : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_pathPreconnectedSpace
theorem factQ4HCYWKZJCR5 : ¬(LocallyPathConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogicZZGHTQPGM6GV _ _ _ factHF6A6JQC3PXN factS5Q6HI7O64CI (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factODP6VBRBDU3M : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogicPO62FX7M2V75 _ _ _ factAM24B2GFMI5I factQ4HCYWKZJCR5 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factI7T6C73NBYSN : ¬(NormalSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_normalSpace
theorem fact474OIK6FEDFT : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogicHSOW4744KAQM _ _ factI7T6C73NBYSN (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factAVJXY74G7WFK : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.scatteredSpace
theorem factYNCXRB7U32WV : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogicQKUOGBVUO4YN _ _ _ _ factT2OL4V42NTVK factHF6A6JQC3PXN factAVJXY74G7WFK (fun _ _ _ ↦ «conditional_rule.compact-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factAWS46RHU5J6T : ¬(IndiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogicHSOW4744KAQM _ _ factS5Q6HI7O64CI (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factKPMNBLAPLEN4 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogicNDFIW4KYMVYV _ _ _ factYNCXRB7U32WV factAWS46RHU5J6T (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factL7XQP7FJIMYM : CountablyCompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.countablyCompactSpace
theorem factUPJLYLIB6FJ3 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic2ONNXVYZFURY _ _ factL7XQP7FJIMYM (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factGAOBBY2Y7YRQ : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factUPJLYLIB6FJ3 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factYOSVCAL2YG47 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogicHXGCY2TARWSJ _ _ _ factAM24B2GFMI5I factCVZECKOKV3VX (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factKUBLHPYWGTOM : ¬(DiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogicHSOW4744KAQM _ _ factYOSVCAL2YG47 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact3O7WDESXLWJF : ¬(Subsingleton TopologyByExample.KhalimskyOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ factBU4M5ZNKOS3Z (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factCI5WWL4QSERM : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogicNXLAYIACK4BU _ _ _ factYNCXRB7U32WV fact3O7WDESXLWJF (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factS65DFRZGLGXF : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogicHSOW4744KAQM _ _ factQ4HCYWKZJCR5 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact7JGO3CYQDEKN : ¬(T2Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic35ABAMOZBBM3 _ _ _ factT2OL4V42NTVK factI7T6C73NBYSN (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact32GKUA2YAIFJ : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogicHSOW4744KAQM _ _ fact7JGO3CYQDEKN (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factNR7ZRPEYBVRR : ParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic2ONNXVYZFURY _ _ factT2OL4V42NTVK (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact2IXYTZ456AWN : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ fact474OIK6FEDFT (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factV22WBAV2JO2Y : ¬(RegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogicHXGCY2TARWSJ _ _ _ factNR7ZRPEYBVRR factI7T6C73NBYSN (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factOUBS2BB7QT3T : T0Space TopologyByExample.KhalimskyOmegaOne :=
  propLogic2ONNXVYZFURY _ _ factAVJXY74G7WFK (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factUZ66RW4W3363 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_totallyPathDisconnectedSpace
theorem factBDSDDYLN7TYW : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogicHSOW4744KAQM _ _ factUZ66RW4W3363 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factU3OZEKIHEB4B : ¬(T1Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogicZZGHTQPGM6GV _ _ _ factAVJXY74G7WFK factBDSDDYLN7TYW (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factU3KKQOOLSCLE : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ fact7JGO3CYQDEKN (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factYXACSUR5SRTZ : ¬(T25Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ fact7JGO3CYQDEKN (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factBWV25DVEX32W : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogicNXLAYIACK4BU _ _ _ factRKQLQQZ6V4YS factDTQB73JQ4J7V (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact4452J3U3Q2L2 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KirchSpace) :=
  propLogicDJLSPIFNL3YJ _ _ _ _ factC5BYSZFTHPMS fact2FJSDYNQXFZ7 factDTQB73JQ4J7V (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem factQTFW664W6DCR : Cardinal.mk TopologyByExample.KirchSpace < Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factRKQLQQZ6V4YS (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KirchSpace)))
theorem factLKYX3KJF5IUG : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KirchSpace) :=
  propLogicHSOW4744KAQM _ _ factX4K637SIL5ES (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem factMCJRCRP7S6LT : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KirchSpace) :=
  propLogicHSOW4744KAQM _ _ factLKYX3KJF5IUG (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem factH73R4JWQVMXD : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space
theorem factIWB77ZDJHPGU : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KirchSpace) :=
  propLogicHSOW4744KAQM _ _ factH73R4JWQVMXD (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem factWY5JBBXTZOXH : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.KirchSpace) :=
  propLogicBTI3WTX5LYSO _ _ fact4452J3U3Q2L2 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem factW4G5WRNM4GZH : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
theorem factKXIFCWRQ5AZD : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogicCEAWPNL42FWE _ _ _ factQTFW664W6DCR factJGBFSRLRHAWB (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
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
theorem factWZHBPYTCTBF2 : ¬(TotallySeparatedSpace TopologyByExample.KirchSpace) :=
  propLogicHSOW4744KAQM _ _ factH73R4JWQVMXD (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact6CHPAC6L5IXC : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogicBTI3WTX5LYSO _ _ factZKWCOUGDBXVA (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem factPF3VZ27QUCOI : CompletelyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogicOVQ5B3QYRHE2 _ _ factQYHNY7FHZXGI (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factVF644LCR4IQB : TopologicalSpace.PseudoMetrizableSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic2ONNXVYZFURY _ _ factGGMFEFFAISUA (fun _ ↦ «conditional_rule.metrizable-implies-pseudometrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factUGP7XGWBUNEA : TopologyByExample.EmbedsInWGroup TopologyByExample.KnasterKuratowskiFan :=
  propLogicOVQ5B3QYRHE2 _ _ factVF644LCR4IQB (fun _ ↦ «conditional_rule.pseudometrizable-implies-embeds-in-w-group» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factGLETQR66DQUY : CompletelyRegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogicOVQ5B3QYRHE2 _ _ factUGP7XGWBUNEA (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factZLC34QEQMRXP : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.KnasterKuratowskiFan) :=
  propLogicZZGHTQPGM6GV _ _ _ factDBPQRU5EGQWK factFQ2EIG5G3BJ3 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factAMUMQTJJVRKM : TopologyByExample.SubmetrizableSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic2ONNXVYZFURY _ _ factGGMFEFFAISUA (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factZ46LY6UHAW24 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogicOVQ5B3QYRHE2 _ _ factAMUMQTJJVRKM (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factWCM7UQQHCGQ7 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogicHSOW4744KAQM _ _ factZVZZFY3FMB5F (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factUDFHEJC3DLV2 : RegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic2ONNXVYZFURY _ _ factGGMFEFFAISUA (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factTP4GL2RZRZIB : SecondCountableTopology TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem factIAO6P7UOM6TA : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogicNXLAYIACK4BU _ _ _ factTP4GL2RZRZIB factRXUJM6NHCVRY (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factKBNWQ5DE66RT : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogicZZGHTQPGM6GV _ _ _ fact4BN27ZZCYXMZ fact6AYZ3UI7PFHE (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factUFH5CX733HMW : T0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogicOVQ5B3QYRHE2 _ _ fact6SARGCL5WISU (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact7RQUAXEJ5L3R : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic35ABAMOZBBM3 _ _ _ factDBPQRU5EGQWK factX5G46JT6IIGV (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factWSC7LKCQDTO7 : ¬(TotallySeparatedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogicBTI3WTX5LYSO _ _ fact7RQUAXEJ5L3R (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factSL4ZSTFM2SST : T25Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic2ONNXVYZFURY _ _ factZ46LY6UHAW24 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact3F3JBGLOEJOB : ¬(ZeroDimensionalSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogicUUQU4HMOJRAE _ _ _ _ factTP4GL2RZRZIB fact6SARGCL5WISU factZLC34QEQMRXP (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem factWY3KBZOITXCA : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterOmegaOnePlusOneBouquet := TopologyByExample.KnasterOmegaOnePlusOneBouquet.hasDispersionPoint
theorem fact5ZLX2MRCOVXK : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factWY3KBZOITXCA (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factE2O7LBTPKHFP : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.KnasterOmegaOnePlusOneBouquet := TopologyByExample.KnasterDowkerBouquet.sequence
theorem fact7YUPCDSFUNCG : ¬(Finite TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogic2LID34P6SCUI _ _ factE2O7LBTPKHFP (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factEHOAASUW2RLQ : ¬(Subsingleton TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogicBTI3WTX5LYSO _ _ fact7YUPCDSFUNCG (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factJJKZR2SWOZCB : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogicNXLAYIACK4BU _ _ _ fact5ZLX2MRCOVXK factEHOAASUW2RLQ (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factH7SBGBWA3G7N : ¬(∀ s : Set TopologyByExample.KnasterOmegaOnePlusOneBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by have := TopologyByExample.BouquetClassical.closed_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent
theorem factKDGDZ6CIWDB5 : ¬(LindelofSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factH7SBGBWA3G7N (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factAAS4WZDMO36G : ¬(SigmaCompactSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factKDGDZ6CIWDB5 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem fact7NYEFWH3TYIG : ¬(CompactSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogicHSOW4744KAQM _ _ factAAS4WZDMO36G (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factDSAYV33E6EPM : ¬(PerfectlyNormalSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) := TopologyByExample.KnasterOmegaOnePlusOneBouquet.not_perfectlyNormalSpace
theorem fact2PRO2WTWDADW : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogicHSOW4744KAQM _ _ factDSAYV33E6EPM (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factTZRSA7EJ5KUX : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogicHSOW4744KAQM _ _ fact2PRO2WTWDADW (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factNA5C4AG6VKHT : CompletelyNormalSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet := TopologyByExample.KnasterOmegaOnePlusOneBouquet.completelyNormalSpace
theorem factWRUFVVBVRJHD : NormalSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
  propLogic2ONNXVYZFURY _ _ factNA5C4AG6VKHT (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factRPGVIKYE2QQY : T2Space TopologyByExample.KnasterOmegaOnePlusOneBouquet := TopologyByExample.KnasterOmegaOnePlusOneBouquet.t2Space
theorem factGPRDXDHFY6NW : T1Space TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factRPGVIKYE2QQY (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factK5RC55I3GHKH : R0Space TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factGPRDXDHFY6NW (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factT2L5MYM2PW47 : CompletelyRegularSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
  propLogicNA4FZDH3CX7X _ _ _ factWRUFVVBVRJHD factK5RC55I3GHKH (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factOEQKBYQIQLEH : PreconnectedSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
  propLogic2ONNXVYZFURY _ _ fact5ZLX2MRCOVXK (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factGESHIT24ZDSU : ¬(∀ S : Set (Set TopologyByExample.KnasterOmegaOnePlusOneBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by have := TopologyByExample.BouquetClassical.closed_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
theorem fact2FCEML3OTN2O : ParacompactSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet := TopologyByExample.KnasterOmegaOnePlusOneBouquet.paracompactSpace
theorem factOALCO6RKPLMJ : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ fact2FCEML3OTN2O (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factORAWBD7ESVGN : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factOALCO6RKPLMJ (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factGCQ63LBLPN4F : ¬(DiscreteTopology TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogicHSOW4744KAQM _ _ fact2PRO2WTWDADW (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factGJTPLLVAPDIE : T0Space TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factGPRDXDHFY6NW (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factEBWF2UJ45QEG : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
  propLogicB6XQEAJICZUX _ _ _ factT2L5MYM2PW47 factGJTPLLVAPDIE (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAZZILMGIYLO3 : Nonempty TopologyByExample.KnasterOmegaOnePlusOneBouquet := by
  have h3612 : Nonempty TopologyByExample.KnasterOmegaOnePlusOneBouquet := TopologyByExample.KnasterOmegaOnePlusOneBouquet.nonempty
  exact h3612
theorem fact3FFF6R3EK4TD : TopologyByExample.HasClosedPoint TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
  have _h3613 : Nonempty TopologyByExample.KnasterOmegaOnePlusOneBouquet := conditionAZZILMGIYLO3
  propLogicOVQ5B3QYRHE2 _ _ factGPRDXDHFY6NW (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem fact77IZOOV7SSC4 : ¬(PreirreducibleSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factGESHIT24ZDSU (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factOL7GKLU7NCEV : ¬(IndiscreteTopology TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogicHSOW4744KAQM _ _ factDSAYV33E6EPM (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factIVAC362TVVAF : ¬(∀ s : Set TopologyByExample.KnasterOmegaOnePlusOneBouquet, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogicBTI3WTX5LYSO _ _ factH7SBGBWA3G7N (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)) (h1 := h1))
theorem factM3K5JVYX5HVY : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ fact5ZLX2MRCOVXK factGCQ63LBLPN4F (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factTHTYSLMBFHVX : ¬(LocallyConnectedSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogic5BCOJZKOQKEX _ _ _ _ factGPRDXDHFY6NW fact5ZLX2MRCOVXK fact77IZOOV7SSC4 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factIZH4TJXM66B3 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factTHTYSLMBFHVX (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factJOWZJILY7CDV : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factIVAC362TVVAF (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factZY3TJXIH3FM6 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogic5NEPUCZMB6JA _ _ _ _ factWY3KBZOITXCA fact77IZOOV7SSC4 factJOWZJILY7CDV (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-hyperconnected-implies-ultraconnected» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)) (h3 := h3))
theorem factOTCHC27WAFN3 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogicHXGCY2TARWSJ _ _ _ factWRUFVVBVRJHD factIVAC362TVVAF (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factCDSPC7Q2QKER : TopologyByExample.PseudonormalSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
  propLogic2ONNXVYZFURY _ _ factWRUFVVBVRJHD (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factGURJ5HOTANIG : RegularSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
  propLogicILAKSUV5ZV37 _ _ _ factGPRDXDHFY6NW factCDSPC7Q2QKER (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factPCNKK3NT6TNF : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ factOEQKBYQIQLEH factGCQ63LBLPN4F (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factCDNCZSQAJ6WI : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogicPO62FX7M2V75 _ _ _ factGPRDXDHFY6NW factPCNKK3NT6TNF (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factC2P5I5QO5DZZ : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factOTCHC27WAFN3 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factEKVFM55VC4PD : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
  propLogicIRMZMUXRMMDI _ _ _ factGPRDXDHFY6NW fact5ZLX2MRCOVXK (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factRHCAQQDN2PUU : ¬(TotallySeparatedSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factPCNKK3NT6TNF (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem fact4TILLP3IDE7X : T25Space TopologyByExample.KnasterOmegaOnePlusOneBouquet :=
  propLogicIRMZMUXRMMDI _ _ _ factGJTPLLVAPDIE factGURJ5HOTANIG (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factWHD3ZKZMDXFQ : ¬(ZeroDimensionalSpace TopologyByExample.KnasterOmegaOnePlusOneBouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ factOEQKBYQIQLEH factOL7GKLU7NCEV (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterOmegaOnePlusOneBouquet)))
theorem factF7UGNW5QR4KV : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterTychonoffPlankBouquet := TopologyByExample.KnasterTychonoffPlankBouquet.hasDispersionPoint
theorem factSDMCJ7YYYMOS : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factF7UGNW5QR4KV (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factBR7MGPYYV7DV : ¬(∀ s : Set TopologyByExample.KnasterTychonoffPlankBouquet, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by have := TopologyByExample.BouquetClassical.plank_un; exact TopologyByExample.KnasterDowkerBouquet.not_extent
theorem factWL3IMTZ4CPG6 : ¬(LindelofSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factBR7MGPYYV7DV (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factKOEUCCIN4LK6 : ¬(SigmaCompactSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factWL3IMTZ4CPG6 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factLJHCUDYWVC5P : ¬(CompactSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
  propLogicHSOW4744KAQM _ _ factKOEUCCIN4LK6 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factTPOVYHNKL5AQ : ¬(CompletelyNormalSpace TopologyByExample.KnasterTychonoffPlankBouquet) := TopologyByExample.KnasterTychonoffPlankBouquet.not_completelyNormalSpace
theorem factNBNCGPBASD4X : ¬(PerfectlyNormalSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factTPOVYHNKL5AQ (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factNART76NI2Y6P : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
  propLogicHSOW4744KAQM _ _ factNBNCGPBASD4X (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factDBQ3V5VKNEA6 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
  propLogicHSOW4744KAQM _ _ factNART76NI2Y6P (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factP5YC36Y5MLBG : NormalSpace TopologyByExample.KnasterTychonoffPlankBouquet := TopologyByExample.KnasterTychonoffPlankBouquet.normalSpace
theorem factF6Y7Z4LORCK7 : T2Space TopologyByExample.KnasterTychonoffPlankBouquet := TopologyByExample.KnasterTychonoffPlankBouquet.t2Space
theorem factW22W2ORLLCLV : T1Space TopologyByExample.KnasterTychonoffPlankBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factF6Y7Z4LORCK7 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factAK6A2BMZ3TXT : R0Space TopologyByExample.KnasterTychonoffPlankBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factW22W2ORLLCLV (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factGYGXSYY2J4FW : CompletelyRegularSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
  propLogicNA4FZDH3CX7X _ _ _ factP5YC36Y5MLBG factAK6A2BMZ3TXT (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factKNMZXZLBOROM : PreconnectedSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
  propLogic2ONNXVYZFURY _ _ factSDMCJ7YYYMOS (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factEITTWY4TI4IZ : ¬(∀ S : Set (Set TopologyByExample.KnasterTychonoffPlankBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by have := TopologyByExample.BouquetClassical.plank_un; exact TopologyByExample.KnasterDowkerBouquet.not_ccc
theorem fact2PAGRUBFVMMX : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterTychonoffPlankBouquet := TopologyByExample.KnasterTychonoffPlankBouquet.countablyMetacompactSpace
theorem fact53VJ4KHE7EKN : ParacompactSpace TopologyByExample.KnasterTychonoffPlankBouquet := TopologyByExample.CompactParacompactProfiles.knasterTychonoffPlankBouquet_paracompactSpace
theorem factZDGZZ75LSGM4 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ fact53VJ4KHE7EKN (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact7UGUSXHQNHWD : ¬(∃ o : LinearOrder TopologyByExample.KnasterTychonoffPlankBouquet, @OrderTopology TopologyByExample.KnasterTychonoffPlankBouquet _ o.toPreorder) := by
  have h3677 : (∃ o : LinearOrder TopologyByExample.KnasterTychonoffPlankBouquet, @OrderTopology TopologyByExample.KnasterTychonoffPlankBouquet _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.KnasterTychonoffPlankBouquet) := by
    clear * -
    let X : Type _ := TopologyByExample.KnasterTychonoffPlankBouquet
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.KnasterTychonoffPlankBouquet)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.KnasterTychonoffPlankBouquet)
  have h3676 : ¬(∃ o : LinearOrder TopologyByExample.KnasterTychonoffPlankBouquet, @OrderTopology TopologyByExample.KnasterTychonoffPlankBouquet _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.KnasterTychonoffPlankBouquet) (∃ o : LinearOrder TopologyByExample.KnasterTychonoffPlankBouquet, @OrderTopology TopologyByExample.KnasterTychonoffPlankBouquet _ o.toPreorder) factTPOVYHNKL5AQ h3677
  exact h3676
theorem factH2LZN6UVYHUH : ¬(DiscreteTopology TopologyByExample.KnasterTychonoffPlankBouquet) :=
  propLogicHSOW4744KAQM _ _ fact7UGUSXHQNHWD (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factVNMKFV2NYTF3 : T0Space TopologyByExample.KnasterTychonoffPlankBouquet :=
  propLogicOVQ5B3QYRHE2 _ _ factW22W2ORLLCLV (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factAQKNERE4S6FP : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
  propLogicB6XQEAJICZUX _ _ _ factGYGXSYY2J4FW factVNMKFV2NYTF3 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factJWA5APXNVCRN : ¬(PreirreducibleSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factEITTWY4TI4IZ (fun _ ↦ «conditional_rule.hyperconnected-implies-countable-chain-condition» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem fact4KALETURL23E : ¬(IndiscreteTopology TopologyByExample.KnasterTychonoffPlankBouquet) :=
  propLogicHSOW4744KAQM _ _ factNBNCGPBASD4X (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factE2B562YE5CE6 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ factSDMCJ7YYYMOS factH2LZN6UVYHUH (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factHETSSI5AHRSR : ¬(LocallyConnectedSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
  propLogic5BCOJZKOQKEX _ _ _ _ factW22W2ORLLCLV factSDMCJ7YYYMOS factJWA5APXNVCRN (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factGHRGUVILFE22 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factHETSSI5AHRSR (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factCNPYOZKXL4MK : TopologyByExample.PseudonormalSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
  propLogic2ONNXVYZFURY _ _ factP5YC36Y5MLBG (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factK4NDFXEW7RJC : RegularSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
  propLogicILAKSUV5ZV37 _ _ _ factW22W2ORLLCLV factCNPYOZKXL4MK (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factN4Q755YWFYJU : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ factKNMZXZLBOROM factH2LZN6UVYHUH (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factOSHAHVXF2GN6 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
  propLogicPO62FX7M2V75 _ _ _ factW22W2ORLLCLV factN4Q755YWFYJU (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factVQTXFTBT6PX6 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterTychonoffPlankBouquet :=
  propLogicIRMZMUXRMMDI _ _ _ factW22W2ORLLCLV factSDMCJ7YYYMOS (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factWWDZUYK7WPEB : ¬(TotallySeparatedSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
  propLogicBTI3WTX5LYSO _ _ factN4Q755YWFYJU (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factNHCZYTZ2ARMW : T25Space TopologyByExample.KnasterTychonoffPlankBouquet :=
  propLogicIRMZMUXRMMDI _ _ _ factVNMKFV2NYTF3 factK4NDFXEW7RJC (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factKYLNX7JLX4SB : ¬(ZeroDimensionalSpace TopologyByExample.KnasterTychonoffPlankBouquet) :=
  propLogic35ABAMOZBBM3 _ _ _ factKNMZXZLBOROM fact4KALETURL23E (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem fact64MQWRSFSWGQ : ¬(LindelofSpace TopologyByExample.LeftRay) := TopologyByExample.LeftRay.not_lindelofSpace
theorem factLATOW7ZTF24L : ¬(SigmaCompactSpace TopologyByExample.LeftRay) :=
  propLogicBTI3WTX5LYSO _ _ fact64MQWRSFSWGQ (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem factLZ7VQIUHRS3Y : ¬(CompactSpace TopologyByExample.LeftRay) :=
  propLogicHSOW4744KAQM _ _ factLATOW7ZTF24L (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.LeftRay)))
theorem factOWYSFIRM4LL2 : SeqCompactSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeqCompactSpace
theorem factH6ZNC4VBGGY5 : CountablyCompactSpace TopologyByExample.LeftRay :=
  propLogicOVQ5B3QYRHE2 _ _ factOWYSFIRM4LL2 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LeftRay)))
theorem factMGTZZVCJKYBD : TopologyByExample.CountablyParacompactSpace TopologyByExample.LeftRay :=
  propLogic2ONNXVYZFURY _ _ factH6ZNC4VBGGY5 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LeftRay)))
theorem factHG7NA22B4KOY : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LeftRay :=
  propLogicOVQ5B3QYRHE2 _ _ factMGTZZVCJKYBD (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LeftRay)))
theorem factWWBVMWGYB5DX : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.LeftRay) := TopologyByExample.leftRay_not_hasCountableDispersionSet
theorem factQNBZNKGLQM2Y : LocallyPathConnectedSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instLocallyPathConnectedSpace
theorem factQU7JZBM73ZDA : LocallyConnectedSpace TopologyByExample.LeftRay :=
  propLogicOVQ5B3QYRHE2 _ _ factQNBZNKGLQM2Y (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LeftRay)))
theorem factDJ7GQGYRZ4IP : TopologicalSpace.SeparableSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.instSeparableSpace
theorem fact2MX3N34342EK : ¬(TopologyByExample.MetacompactSpace TopologyByExample.LeftRay) :=
  propLogic7P4VMALEVM6E _ _ _ factDJ7GQGYRZ4IP fact64MQWRSFSWGQ (fun _ _ ↦ «conditional_rule.separable-metacompact-implies-lindelof» (X := (TopologyByExample.LeftRay)))
theorem factKMGNE2NRDX4X : ¬(ParacompactSpace TopologyByExample.LeftRay) :=
  propLogicBTI3WTX5LYSO _ _ fact2MX3N34342EK (fun _ ↦ «conditional_rule.paracompact-implies-metacompact» (X := (TopologyByExample.LeftRay)))
theorem factAVITT4YJNQKS : TopologyByExample.ScatteredSpace TopologyByExample.LeftRay := TopologyByExample.LeftRay.scatteredSpace
theorem factLATTEHZXAAU5 : T0Space TopologyByExample.LeftRay := TopologyByExample.LeftRay.instT0Space
theorem factZH4WS52HISC6 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  have h3726 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3726
  have h3727 : Nontrivial ℕ := (by
    let I := ℕ
    let h_infinite := h3726
    exact (inferInstance))
  let : Nontrivial ℕ := h3727
  (by
    let I := ℕ
    let h_infinite := h3726
    let h_nontrivial := h3727
    exact (TopologyByExample.not_arcConnectedSpace_lineWithOrigins))
theorem fact5YF5S5EE7BCP : ¬(TopologyByExample.LocallyRelativelyCompactSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  have h3730 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3730
  (by
    let I := ℕ
    let h_infinite := h3730
    exact (TopologyByExample.LineWithOrigins.not_locallyRelativelyCompactSpace))
theorem fact4FFQOVYBWZ4L : ¬(CompactSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicHSOW4744KAQM _ _ fact5YF5S5EE7BCP (fun _ ↦ «conditional_rule.compact-implies-locally-relatively-compact» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factPTHT4XKOZXLL : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins ℕ) :=
  (by
    let I := ℕ
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem fact434WHKLHMAOB : ¬(T2Space (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factPTHT4XKOZXLL factZH4WS52HISC6 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factH7PDQFIGTRT3 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicHSOW4744KAQM _ _ fact434WHKLHMAOB (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factZZEVSGUJLPO6 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicHSOW4744KAQM _ _ factH7PDQFIGTRT3 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factEDH2NWQAHYZJ : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.LineWithOrigins ℕ) :=
  (by
    let I := ℕ
    exact (TopologyByExample.LineWithOrigins.countablyMetacompactSpace))
theorem factHQKJNIZALPJN : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  have h3743 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3743
  (by
    let I := ℕ
    let h_infinite := h3743
    exact (TopologyByExample.LineWithOrigins.not_countablyParacompactSpace))
theorem fact5WBWO273QUS6 : ¬(NormalSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicCEAWPNL42FWE _ _ _ factEDH2NWQAHYZJ factHQKJNIZALPJN (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factTB7ACFN63ULW : ¬(CompletelyNormalSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicHSOW4744KAQM _ _ fact5WBWO273QUS6 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factUM762EMNF65W : ¬(TopologyByExample.SemiregularSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  have h3749 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3749
  have h3750 : Nontrivial ℕ := (by
    let I := ℕ
    let h_infinite := h3749
    exact (inferInstance))
  let : Nontrivial ℕ := h3750
  (by
    let I := ℕ
    let h_infinite := h3749
    let h_nontrivial := h3750
    exact (TopologyByExample.LineWithOrigins.not_semiregularSpace))
theorem factVXROHRAQHZOQ : ¬(RegularSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicHSOW4744KAQM _ _ factUM762EMNF65W (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factCPSUS22B4RPH : ¬(CompletelyRegularSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicHSOW4744KAQM _ _ factVXROHRAQHZOQ (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem fact6AZ3X5CT46LA : PreconnectedSpace (TopologyByExample.LineWithOrigins ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factPTHT4XKOZXLL (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem fact6KDYVJS2P6TY : ¬(TopologyByExample.FiniteDimensionalSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  have h3757 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3757
  (by
    let I := ℕ
    let h_infinite := h3757
    exact (TopologyByExample.LineWithOrigins.not_finiteDimensional))
theorem factGAI5NEMTGX2P : ¬(TopologyByExample.DimAtMostOneSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicHSOW4744KAQM _ _ fact6KDYVJS2P6TY (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factC7DNTDCVIHH6 : ¬(TopologyByExample.FullyT4Space (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factHQKJNIZALPJN (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factATT7IYIR4J4U : ¬(DiscreteTopology (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicHSOW4744KAQM _ _ factC7DNTDCVIHH6 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factLEIKHWIMV72V : ¬(T25Space (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ fact434WHKLHMAOB (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factWTCVGUY7VF5W : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicHSOW4744KAQM _ _ factLEIKHWIMV72V (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factQCKWNS3VC6DP : SecondCountableTopology (TopologyByExample.LineWithOrigins ℕ) :=
  have h3769 : Countable ℕ := inferInstance
  let : Countable ℕ := h3769
  (by
    let I := ℕ
    let h_countable := h3769
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
theorem factI3GRPDWYTYHM : LindelofSpace (TopologyByExample.LineWithOrigins ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factQCKWNS3VC6DP (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factEVKCXOCDIPRT : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.LineWithOrigins ℕ) :=
  (by
    let I := ℕ
    exact (TopologyByExample.locallyArcConnectedSpace_lineWithOrigins))
theorem fact3PGPS57SWPFO : LocallyPathConnectedSpace (TopologyByExample.LineWithOrigins ℕ) :=
  propLogic2ONNXVYZFURY _ _ factEVKCXOCDIPRT (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factRMOLGOJSZPMB : LocallyConnectedSpace (TopologyByExample.LineWithOrigins ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact3PGPS57SWPFO (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem fact7374NJJ74MXJ : ¬(ParacompactSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factHQKJNIZALPJN (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factQT2XNCAWQYJY : ¬(PerfectlyNormalSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factHQKJNIZALPJN (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factU3DKN23A7YD2 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  have h3781 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3781
  have h3782 : Nontrivial ℕ := (by
    let I := ℕ
    let h_infinite := h3781
    exact (inferInstance))
  let : Nontrivial ℕ := h3782
  have h3783 : Nonempty ℕ := (by
    let I := ℕ
    let h_infinite := h3781
    let h_nontrivial := h3782
    exact (inferInstance))
  let : Nonempty ℕ := h3783
  (by
    let I := ℕ
    let h_infinite := h3781
    let h_nontrivial := h3782
    let h_nonempty := h3783
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem factEEGDZPO5N73Y : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factU3DKN23A7YD2 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem fact33IWS7I2UMWC : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicZZGHTQPGM6GV _ _ _ factPTHT4XKOZXLL factEEGDZPO5N73Y (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factQHZYJIDTK3UU : ¬(Subsingleton (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ factZH4WS52HISC6 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factZWTRRKP6Y7J5 : T1Space (TopologyByExample.LineWithOrigins ℕ) :=
  (by
    let I := ℕ
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem factTHJZBDC2JY7F : T0Space (TopologyByExample.LineWithOrigins ℕ) :=
  propLogicOVQ5B3QYRHE2 _ _ factZWTRRKP6Y7J5 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factIFB3MLOTUC4X : ¬(TotallyDisconnectedSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogic35ABAMOZBBM3 _ _ _ fact6AZ3X5CT46LA factQHZYJIDTK3UU (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factCQWJYOMPYAGL : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicCEAWPNL42FWE _ _ _ factPTHT4XKOZXLL factQHZYJIDTK3UU (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factXVA67TIPJHEZ : ¬(TotallySeparatedSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicBTI3WTX5LYSO _ _ fact434WHKLHMAOB (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factAUT6J537HJIO : ¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins ℕ)) :=
  propLogicHXGCY2TARWSJ _ _ _ factI3GRPDWYTYHM factGAI5NEMTGX2P (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.LineWithOrigins ℕ)))
theorem factPPMJLB73NOHK : ¬(TopologyByExample.CozeroComplementedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CozeroMore.longCircle
theorem factE3YIWUXTROY4 : ¬(TopologyByExample.BasicallyDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicHSOW4744KAQM _ _ factPPMJLB73NOHK (fun _ ↦ «conditional_rule.basically-disconnected-implies-cozero-complemented» (X := (OnePoint TopologyByExample.OpenLongRay)))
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
theorem factI3JQJXRCRKNV : ¬(TopologyByExample.HasDispersionPoint (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicPO62FX7M2V75 _ _ _ factUIGN5N52DQY5 factH3NIB7BW3ZA7 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact4WDZPW6UD7BQ : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicHSOW4744KAQM _ _ factH3NIB7BW3ZA7 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factPDWYEUSX6EWY : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicHSOW4744KAQM _ _ factYQVTORCW4FSN (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact4A7QBJ32HIBO : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem factYJTS7GXPZ5QV : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem factZ7TANQX5OKYJ : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogicHSOW4744KAQM _ _ factYJTS7GXPZ5QV (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact5E43MLIYQYXN : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogicHXGCY2TARWSJ _ _ _ fact4A7QBJ32HIBO factZ7TANQX5OKYJ (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact3R4ABHCNG7DK : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic65OWCPMFE6TS _ _ fact5E43MLIYQYXN («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
theorem fact3HCPKX45WYJV : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicBTI3WTX5LYSO _ _ factE3YIWUXTROY4 (fun _ ↦ «conditional_rule.strongly-connected-implies-basically-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factZB7SZUCA6JYV : ¬(Subsingleton (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicBTI3WTX5LYSO _ _ factQ6OUKQNVO2C2 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factD64NVSAAUUNU : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicKYWSBY647C7G _ _ factUNCEYRTH5C7K («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem factCPTUS6S7DHNH : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogicEKXBWKHCEO2D _ _ _ factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
theorem factGTFHUQJPGITP : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic35ABAMOZBBM3 _ _ _ factXDMCQXA3HQ2V factZ7TANQX5OKYJ (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem factDLTPJY53AVGO : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factGTFHUQJPGITP («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem factTEW3QIPVD6BB : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic2ONNXVYZFURY _ _ fact4A7QBJ32HIBO (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact75TM4G2OGXFC : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factTEW3QIPVD6BB factZ7TANQX5OKYJ (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem factZ2KESDUWGBIH : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicFMFBO3QBI4TO _ _ fact75TM4G2OGXFC («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem factJGMRTY5VPD3P : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenProblemSpaceProperties.openLongRay_not_bihomogeneous
theorem factKMF6BCIPYUIU : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.OpenLongRay) :=
  propLogicBTI3WTX5LYSO _ _ factJGMRTY5VPD3P (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.OpenLongRay)))
theorem factZRG74A3ZHJQU : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogicCEAWPNL42FWE _ _ _ fact7WGR2H6BU5LN factKMF6BCIPYUIU (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (TopologyByExample.OpenLongRay)))
theorem factXATKMZWIIUR3 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factZRG74A3ZHJQU («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.OpenLongRay)))
theorem factXZQBBNXLQ55J : T25Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4NZA7YELCZNG _ _ _ factHRVL7DIBQ5TE factSSSCJYWGMKME («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem factRV3EOCV4CRS7 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogicHSOW4744KAQM _ _ factURYUGZEBB5WS (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem factUZWS5SXWW4B2 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic35ABAMOZBBM3 _ _ _ factXDMCQXA3HQ2V factRV3EOCV4CRS7 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem factAVLZFL4I7HBP : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicFMFBO3QBI4TO _ _ factUZWS5SXWW4B2 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
theorem factVIADF3LNLHQ7 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine :=
  propLogicZ5QG5UVBVFQI _ _ _ factELDIGFX2GEPX factKXOQOOAYBSO4 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LongLine)))
theorem factRXINCSPLYOLW : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem factLBP4S7QO2LCW : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.LongLine) :=
  propLogicWPS4JJWWGAEQ _ _ _ _ factRXINCSPLYOLW factELDIGFX2GEPX fact5I5CON27AN2M (fun _ _ _ ↦ «conditional_rule.weakly-locally-compact-t2-biconnected-implies-subsingleton» (X := (TopologyByExample.LongLine)))
theorem factWDMEUXJEYALK : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogicHSOW4744KAQM _ _ factNRQ4RKVU27YQ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem factYRFY77FP5QVV : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.LongLine) :=
  propLogicHSOW4744KAQM _ _ factWDMEUXJEYALK (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem factMZCSIE7DMKJG : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogicHSOW4744KAQM _ _ factWDMEUXJEYALK (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem factIXRS37Z7UBRJ : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.LongLine :=
  propLogicB6XQEAJICZUX _ _ _ fact5MEL6ASL6IFQ factLKYHPVNPPAXT (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.LongLine)))
theorem fact6HQPIEGYGK2T : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogicHSOW4744KAQM _ _ factNRQ4RKVU27YQ (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem factMSG22LHSLLO2 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LongLine) :=
  propLogicCEAWPNL42FWE _ _ _ fact5MEL6ASL6IFQ fact6HQPIEGYGK2T (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem factYXF3GA3LMFRP : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLine) :=
  propLogicCEAWPNL42FWE _ _ _ factKXOQOOAYBSO4 fact5I5CON27AN2M (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.LongLine)))
theorem factSQYZ5K7TRH24 : ¬(TotallySeparatedSpace TopologyByExample.LongLine) :=
  propLogicBTI3WTX5LYSO _ _ factWXABIBJCU6Y6 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact5TSBIRBVPSB5 : T25Space TopologyByExample.LongLine :=
  propLogicIRMZMUXRMMDI _ _ _ factLKYHPVNPPAXT factHDG4QVW25FYL (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.LongLine)))
theorem fact46VBEFMJTQIW : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic35ABAMOZBBM3 _ _ _ factSAITQABEFS72 fact6HQPIEGYGK2T (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem factC5LV4BAUPE3V : ¬(CountablyCompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyCompactSpace
theorem factGLLOMHWP65I7 : ¬(CompactSpace TopologyByExample.MADPsiSpace) :=
  propLogicHSOW4744KAQM _ _ factC5LV4BAUPE3V (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem factBIKBFRTOPS3S : ZeroDimensionalSpace TopologyByExample.MADPsiSpace := inferInstance
theorem fact4PYVAKG4UOSS : CompletelyRegularSpace TopologyByExample.MADPsiSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factBIKBFRTOPS3S (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem factKO4UROCVM63G : TopologicalSpace.SeparableSpace TopologyByExample.MADPsiSpace := inferInstance
theorem factGVIZCCVMRF57 : ∀ S : Set (Set TopologyByExample.MADPsiSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicOVQ5B3QYRHE2 _ _ factKO4UROCVM63G (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.MADPsiSpace)))
theorem factW7PY56D3BKAD : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem factJORVD7266KIY : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MADPsiSpace) := TopologyByExample.MADPsiSpace.not_countablyParacompactSpace
theorem fact6N5P7I2NPL24 : ¬(TopologyByExample.FullyT4Space TopologyByExample.MADPsiSpace) :=
  propLogicBTI3WTX5LYSO _ _ factJORVD7266KIY (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem factUNMZV6FROZ5U : ¬(DiscreteTopology TopologyByExample.MADPsiSpace) :=
  propLogicHSOW4744KAQM _ _ fact6N5P7I2NPL24 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MADPsiSpace)))
theorem factSGNP5HQ7HSOB : T2Space TopologyByExample.MADPsiSpace := inferInstance
theorem factUCDNEQRGNPQV : FirstCountableTopology TopologyByExample.MADPsiSpace := inferInstance
theorem factMCTKBOIRU3GR : FrechetUrysohnSpace TopologyByExample.MADPsiSpace :=
  propLogic2ONNXVYZFURY _ _ factUCDNEQRGNPQV (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem factIKM2U6IUU74D : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.MADPsiSpace) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factMCTKBOIRU3GR factUNMZV6FROZ5U (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem factE5IDC22BFOY6 : ¬(ExtremallyDisconnected TopologyByExample.MADPsiSpace) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factSGNP5HQ7HSOB factIKM2U6IUU74D (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem factPUSCMQLUCQA6 : TopologyByExample.ScatteredSpace TopologyByExample.MADPsiSpace := inferInstance
theorem factAWPEVI57EA5E : T0Space TopologyByExample.MADPsiSpace :=
  propLogic2ONNXVYZFURY _ _ factPUSCMQLUCQA6 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem factYT6FW6DTT2CD : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MADPsiSpace :=
  propLogicB6XQEAJICZUX _ _ _ fact4PYVAKG4UOSS factAWPEVI57EA5E (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.MADPsiSpace)))
theorem factPO3T3NO5PXHH : ¬(PerfectlyNormalSpace TopologyByExample.MADPsiSpace) :=
  propLogicBTI3WTX5LYSO _ _ factJORVD7266KIY (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem factS3PR2Z7336BR : ¬(LocallyConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factBIKBFRTOPS3S factPO3T3NO5PXHH (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem factG5UDXFTWGST7 : ¬(LocallyPathConnectedSpace TopologyByExample.MADPsiSpace) :=
  propLogicBTI3WTX5LYSO _ _ factS3PR2Z7336BR (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem factVDFCHUZBG6U2 : ¬(NormalSpace TopologyByExample.MADPsiSpace) :=
  propLogicCEAWPNL42FWE _ _ _ factW7PY56D3BKAD factJORVD7266KIY (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MADPsiSpace)))
theorem factQGRBLUS7L3XX : WeaklyLocallyCompactSpace TopologyByExample.MADPsiSpace := inferInstance
theorem factOGT5JGG4IQXD : RegularSpace TopologyByExample.MADPsiSpace :=
  propLogicNA4FZDH3CX7X _ _ _ factSGNP5HQ7HSOB factQGRBLUS7L3XX (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.MADPsiSpace)))
theorem factRW267KMB6R2P : T1Space TopologyByExample.MADPsiSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factSGNP5HQ7HSOB (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem fact6UCCO6NYB5HT : TotallyDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogicVXPYTCAQVOBL _ _ _ factPUSCMQLUCQA6 factRW267KMB6R2P (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem factEBGK25UL3G6S : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MADPsiSpace :=
  propLogic2ONNXVYZFURY _ _ fact6UCCO6NYB5HT (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem fact72SLQVBJG76P : T25Space TopologyByExample.MADPsiSpace :=
  propLogicIRMZMUXRMMDI _ _ _ factAWPEVI57EA5E factOGT5JGG4IQXD (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem factFGLCU23ZVHX6 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_countablyParacompactSpace
theorem factOWQSMVHRJSY4 : ¬(CountablyCompactSpace TopologyByExample.MisraE0) :=
  propLogicHSOW4744KAQM _ _ factFGLCU23ZVHX6 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem factB3NRUSPI5VWI : ¬(CompactSpace TopologyByExample.MisraE0) :=
  propLogicHSOW4744KAQM _ _ factOWQSMVHRJSY4 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MisraE0)))
theorem factC7WUJPC3AKBA : ¬(PerfectlyNormalSpace TopologyByExample.MisraE0) :=
  propLogicBTI3WTX5LYSO _ _ factFGLCU23ZVHX6 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem factSV45N2TGMZ6R : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MisraE0) :=
  propLogicHSOW4744KAQM _ _ factC7WUJPC3AKBA (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MisraE0)))
theorem factIEHDXFHPKD2F : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MisraE0) :=
  propLogicHSOW4744KAQM _ _ factSV45N2TGMZ6R (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MisraE0)))
theorem factFP6HPHYUQVME : TopologyByExample.MetacompactSpace TopologyByExample.MisraE0 := inferInstance
theorem factAW23TVWOHCCE : TopologyByExample.CountablyMetacompactSpace TopologyByExample.MisraE0 :=
  propLogicOVQ5B3QYRHE2 _ _ factFP6HPHYUQVME (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.MisraE0)))
theorem factVSCA3QMMZB66 : ¬(NormalSpace TopologyByExample.MisraE0) :=
  propLogicCEAWPNL42FWE _ _ _ factAW23TVWOHCCE factFGLCU23ZVHX6 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem factZM7O3MJAUUSH : ¬(CompletelyNormalSpace TopologyByExample.MisraE0) :=
  propLogicHSOW4744KAQM _ _ factVSCA3QMMZB66 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MisraE0)))
theorem factRKOEWL2CUFCR : TopologyByExample.ScatteredSpace TopologyByExample.MisraE0 := inferInstance
theorem factI2UPJAW7WTKR : T0Space TopologyByExample.MisraE0 :=
  propLogic2ONNXVYZFURY _ _ factRKOEWL2CUFCR (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MisraE0)))
theorem fact3RSHP3GTWZVP : ¬(T25Space TopologyByExample.MisraE0) := TopologyByExample.MisraE0.not_t25Space
theorem fact7DXJ6PUJWLVN : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MisraE0) :=
  propLogicHSOW4744KAQM _ _ fact3RSHP3GTWZVP (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.MisraE0)))
theorem fact5L2QFYRNUR2C : ¬(CompletelyRegularSpace TopologyByExample.MisraE0) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factI2UPJAW7WTKR fact7DXJ6PUJWLVN (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.MisraE0)))
theorem factMJHKB4BESRJQ : ¬(TopologyByExample.FullyT4Space TopologyByExample.MisraE0) :=
  propLogicBTI3WTX5LYSO _ _ factFGLCU23ZVHX6 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem factCR55KR2CPQPJ : ¬(DiscreteTopology TopologyByExample.MisraE0) :=
  propLogicHSOW4744KAQM _ _ factMJHKB4BESRJQ (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.MisraE0)))
theorem factKJWFXNCMFPJH : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MisraE0) :=
  propLogic4UB2S7LKD7V7 _ _ _ factRKOEWL2CUFCR factCR55KR2CPQPJ (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MisraE0)))
theorem factK2ZAVYZX2ZNH : T2Space TopologyByExample.MisraE0 := inferInstance
theorem factKCYQ4WTUEYT4 : T1Space TopologyByExample.MisraE0 :=
  propLogicOVQ5B3QYRHE2 _ _ factK2ZAVYZX2ZNH (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MisraE0)))
theorem factSH2EEUJHA4UZ : TotallyDisconnectedSpace TopologyByExample.MisraE0 :=
  propLogicVXPYTCAQVOBL _ _ _ factRKOEWL2CUFCR factKCYQ4WTUEYT4 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MisraE0)))
theorem factG3EHGPQ7JKHO : ¬(LocallyConnectedSpace TopologyByExample.MisraE0) :=
  propLogic4UB2S7LKD7V7 _ _ _ factSH2EEUJHA4UZ factCR55KR2CPQPJ (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.MisraE0)))
theorem fact5WCWHGRXID3E : ¬(LocallyPathConnectedSpace TopologyByExample.MisraE0) :=
  propLogicBTI3WTX5LYSO _ _ factG3EHGPQ7JKHO (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MisraE0)))
theorem fact6RRMS3GPKCRY : ¬(ParacompactSpace TopologyByExample.MisraE0) :=
  propLogicBTI3WTX5LYSO _ _ factFGLCU23ZVHX6 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MisraE0)))
theorem factKH7XJNAEATAC : ¬(RegularSpace TopologyByExample.MisraE0) :=
  propLogicNXLAYIACK4BU _ _ _ factI2UPJAW7WTKR fact3RSHP3GTWZVP (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.MisraE0)))
theorem factCOOUTX3ZGFXD : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MisraE0 :=
  propLogic2ONNXVYZFURY _ _ factSH2EEUJHA4UZ (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.MisraE0)))
theorem factH3UKXDJHZMES : ¬(TotallySeparatedSpace TopologyByExample.MisraE0) :=
  propLogicHSOW4744KAQM _ _ fact3RSHP3GTWZVP (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.MisraE0)))
theorem factD3FXFMB7PDHH : ¬(ZeroDimensionalSpace TopologyByExample.MisraE0) :=
  propLogicCEAWPNL42FWE _ _ _ factI2UPJAW7WTKR factH3UKXDJHZMES (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MisraE0)))
theorem factJKGOBJ6W5TNW : TopologyByExample.ArcConnectedSpace TopologyByExample.MixedRay := inferInstance
theorem factET73EO4UK5HK : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.MixedRay) := TopologyByExample.MixedRay.not_countablyMetacompactSpace
theorem factZBUXCDE55PZA : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factET73EO4UK5HK (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.MixedRay)))
theorem fact2S2U5Y45WAEV : ¬(CountablyCompactSpace TopologyByExample.MixedRay) :=
  propLogicHSOW4744KAQM _ _ factZBUXCDE55PZA (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem factWWHNUG5G5K5U : ¬(CompactSpace TopologyByExample.MixedRay) :=
  propLogicHSOW4744KAQM _ _ fact2S2U5Y45WAEV (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.MixedRay)))
theorem factALBV62F2QDEK : ¬(T1Space TopologyByExample.MixedRay) := TopologyByExample.MixedRay.not_t1Space
theorem factBJZGJB5ER2NU : ¬(T2Space TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factALBV62F2QDEK (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact6ATTWK62D54P : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.MixedRay) :=
  propLogicHSOW4744KAQM _ _ factBJZGJB5ER2NU (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem factIQMDVPDIRWVA : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MixedRay) :=
  propLogicHSOW4744KAQM _ _ fact6ATTWK62D54P (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.MixedRay)))
theorem factEZBTACBNZDQO : CompletelyNormalSpace TopologyByExample.MixedRay := inferInstance
theorem factXRINKLE4XHO4 : T0Space TopologyByExample.MixedRay := inferInstance
theorem factTPHJBZTC33SG : ¬(R0Space TopologyByExample.MixedRay) :=
  propLogicPO62FX7M2V75 _ _ _ factXRINKLE4XHO4 factALBV62F2QDEK (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact66JXNRX7JVAY : ¬(RegularSpace TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factTPHJBZTC33SG (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.MixedRay)))
theorem factSQVU3GODNS5A : ¬(CompletelyRegularSpace TopologyByExample.MixedRay) :=
  propLogicHSOW4744KAQM _ _ fact66JXNRX7JVAY (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.MixedRay)))
theorem factPFJ25PGPNIRY : TopologyByExample.PathPreconnectedSpace TopologyByExample.MixedRay :=
  propLogic2ONNXVYZFURY _ _ factJKGOBJ6W5TNW (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.MixedRay)))
theorem factVNW76HHA4QQR : PreconnectedSpace TopologyByExample.MixedRay :=
  propLogicOVQ5B3QYRHE2 _ _ factPFJ25PGPNIRY (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.MixedRay)))
theorem fact3E2E5HKGDKB5 : ¬(DiscreteTopology TopologyByExample.MixedRay) :=
  propLogicHSOW4744KAQM _ _ fact6ATTWK62D54P (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.MixedRay)))
theorem factIHGEZRSS5JJO : ¬(T25Space TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factBJZGJB5ER2NU (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact7ZVKW5AO6RAI : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.MixedRay) :=
  propLogicHSOW4744KAQM _ _ factIHGEZRSS5JJO (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.MixedRay)))
theorem factTYYWAP7GBT63 : TopologyByExample.HasClosedPoint TopologyByExample.MixedRay := inferInstance
theorem factJ6RISNCY2UWE : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.MixedRay := inferInstance
theorem factCJAMIYYTRXHY : LocallyPathConnectedSpace TopologyByExample.MixedRay :=
  propLogic2ONNXVYZFURY _ _ factJ6RISNCY2UWE (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.MixedRay)))
theorem factUYVM3ELLROJM : LocallyConnectedSpace TopologyByExample.MixedRay :=
  propLogicOVQ5B3QYRHE2 _ _ factCJAMIYYTRXHY (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.MixedRay)))
theorem fact5KNBEIHKIIJ4 : NormalSpace TopologyByExample.MixedRay :=
  propLogic2ONNXVYZFURY _ _ factEZBTACBNZDQO (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MixedRay)))
theorem factRGTWNGJJJ6HF : ¬(ParacompactSpace TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factZBUXCDE55PZA (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem fact3HKSHI75W2GN : ¬(PerfectlyNormalSpace TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factZBUXCDE55PZA (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MixedRay)))
theorem factIXLFZPHQ2OAB : ¬(TopologyByExample.ScatteredSpace TopologyByExample.MixedRay) :=
  propLogicHXGCY2TARWSJ _ _ _ factJ6RISNCY2UWE fact3E2E5HKGDKB5 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.MixedRay)))
theorem factERXZCEDJ4EJC : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.MixedRay) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factTYYWAP7GBT63 factWWHNUG5G5K5U (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.MixedRay)))
theorem factMYMGITHLTONF : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.MixedRay) :=
  propLogicZZGHTQPGM6GV _ _ _ fact5KNBEIHKIIJ4 factERXZCEDJ4EJC (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.MixedRay)))
theorem factS3SK3FKGVBPO : ¬(TotallyDisconnectedSpace TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factALBV62F2QDEK (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem factNJC7VUVJX42B : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factALBV62F2QDEK (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.MixedRay)))
theorem fact4VHP5MAKRVNS : ¬(TotallySeparatedSpace TopologyByExample.MixedRay) :=
  propLogicBTI3WTX5LYSO _ _ factBJZGJB5ER2NU (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.MixedRay)))
theorem fact2LUOJBUPWWHO : ¬(ZeroDimensionalSpace TopologyByExample.MixedRay) :=
  propLogicCEAWPNL42FWE _ _ _ factXRINKLE4XHO4 fact4VHP5MAKRVNS (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.MixedRay)))
theorem factB5I2EPV2OWNL : TopologyByExample.ScatteredSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instScatteredSpace
theorem factILF7GCG4V25D : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Mysior) := TopologyByExample.Mysior.not_pseudocompactSpace
theorem factSRCHD6KXIZJY : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Mysior) :=
  propLogicBTI3WTX5LYSO _ _ factILF7GCG4V25D (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.Mysior)))
theorem factA2GQ3SEPUK77 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.Mysior) :=
  propLogicPO62FX7M2V75 _ _ _ factB5I2EPV2OWNL factSRCHD6KXIZJY (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Mysior)))
theorem factM6VOGNMOOMJA : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Mysior) :=
  propLogicHSOW4744KAQM _ _ factA2GQ3SEPUK77 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.Mysior)))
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
theorem factIIVFP5A2TUPE : T1Space TopologyByExample.Mysior := TopologyByExample.Mysior.instT1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionFGWIESDMJAN4 : Nonempty TopologyByExample.Mysior := by
  have h4044 : Nonempty TopologyByExample.Mysior := ⟨TopologyByExample.Mysior.infty⟩
  exact h4044
theorem factFD6HRRQQWHEN : TopologyByExample.HasClosedPoint TopologyByExample.Mysior :=
  have _h4045 : Nonempty TopologyByExample.Mysior := conditionFGWIESDMJAN4
  propLogicOVQ5B3QYRHE2 _ _ factIIVFP5A2TUPE (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Mysior)))
theorem factS7CN46IUBNQF : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Mysior) :=
  propLogic4UB2S7LKD7V7 _ _ _ factB5I2EPV2OWNL factOAHG4QHAIFMS (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem factXZZO443MEV6F : ¬(LocallyConnectedSpace TopologyByExample.Mysior) :=
  propLogic4UB2S7LKD7V7 _ _ _ factDDPR7BYECXNJ factOAHG4QHAIFMS (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Mysior)))
theorem factD3LLEN7PLSNS : ¬(LocallyPathConnectedSpace TopologyByExample.Mysior) :=
  propLogicBTI3WTX5LYSO _ _ factXZZO443MEV6F (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Mysior)))
theorem fact2YXG2LT7NRXC : ¬(ParacompactSpace TopologyByExample.Mysior) :=
  propLogicBTI3WTX5LYSO _ _ factC2G627NDBJ5T (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem factEXH5KAVRJFTI : ¬(PerfectlyNormalSpace TopologyByExample.Mysior) :=
  propLogicBTI3WTX5LYSO _ _ factC2G627NDBJ5T (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Mysior)))
theorem fact3XBJJOFNDUDE : RegularSpace TopologyByExample.Mysior := TopologyByExample.Mysior.instRegularSpace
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
theorem factWT2OZMKJBZKM : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h4070 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h4070
  have h4071 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4070
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h4071
  have h4072 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h4072
  have h4073 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h4073
  have h4074 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4070
    let h_nonempty := h4071
    let h_no_bot := h4072
    let h_countable := h4073
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4070
    let h_nonempty := h4071
    let h_no_bot := h4072
    let h_countable := h4073
    let h_countable_coinitial := h4074
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem factMISWSTGFK7EC : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicHSOW4744KAQM _ _ factWT2OZMKJBZKM (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionFTV3N3XBCUG3 : Nonempty (Topology.WithUpper ℕᵒᵈ) := by
  have h4077 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h4077
  have h4078 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4077
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h4078
  have h4076 : Nonempty (Topology.WithUpper ℕᵒᵈ) := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4077
    let h_nonempty := h4078
    exact (inferInstance))
  exact h4076
theorem fact5ZIZK7PVQXB7 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4079 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4080 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic5AHXCUDKUIYD _ _ _ factMISWSTGFK7EC («conditional_rule.product-compact» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factOJZ3PWPEZP3C : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4083 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4084 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ fact652PUIYQWFLQ («conditional_rule.product-completely-metrizable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factMJX55JWXDJBQ : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem factB5W3UAYOGLFK : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogicOVQ5B3QYRHE2 _ _ factMJX55JWXDJBQ (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factNSYQJL6V3FLZ : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h4090 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicZF4HGXHHD7OD _ _ _ factPG3ZXG4WNWDW factB5W3UAYOGLFK («conditional_rule.product-indiscrete-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factMEXRXC632U6B : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2ONNXVYZFURY _ _ factMJX55JWXDJBQ (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factNPFRKIT7BXAY : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem factGFNW72QL6ICK : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h4100 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h4100
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4100
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact6EVM7ONQOA26 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factNPFRKIT7BXAY factGFNW72QL6ICK (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factDBYCGP4IJIAT : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic35ABAMOZBBM3 _ _ _ factMEXRXC632U6B fact6EVM7ONQOA26 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factOGP6Y5VVG2ZS : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicHSOW4744KAQM _ _ factDBYCGP4IJIAT (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factTSLWD24NL37R : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4104 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4105 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic5AHXCUDKUIYD _ _ _ factOGP6Y5VVG2ZS («conditional_rule.product-completely-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factJI4FHSPOPNPL : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2ONNXVYZFURY _ _ factMJX55JWXDJBQ (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factEUA3Y4AV7RI2 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogicOVQ5B3QYRHE2 _ _ factJI4FHSPOPNPL (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact4KIHYOWLI5N2 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogicOVQ5B3QYRHE2 _ _ factEUA3Y4AV7RI2 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factVG5IPTL2B7ML : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogicB6XQEAJICZUX _ _ _ fact4KIHYOWLI5N2 factJAQ4XYEH7XSL (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factCJRAS5NL4KMI : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h4117 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h4117
  have h4118 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4117
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h4118
  have h4119 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h4119
  have h4120 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h4120
  have h4121 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4117
    let h_nonempty := h4118
    let h_no_bot := h4119
    let h_countable := h4120
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h4117
    let h_nonempty := h4118
    let h_no_bot := h4119
    let h_countable := h4120
    let h_countable_coinitial := h4121
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem factYBR6STZTADZO : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4122 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicAHLBXSEGHYIE _ _ factCJRAS5NL4KMI («conditional_rule.product-countably-metacompact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem fact3MNPQNFI7NOB : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
theorem factK6NUSRYCPAFY : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogicZAO4KPUPURWI _ _ _ fact3MNPQNFI7NOB factGFNW72QL6ICK (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
theorem factMUJN2T3JJINK : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicPO62FX7M2V75 _ _ _ factK6NUSRYCPAFY factGFNW72QL6ICK (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact3T3EV23WPVP7 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4129 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicAHLBXSEGHYIE _ _ factMUJN2T3JJINK («conditional_rule.product-discrete-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factHWGNYGV7Q7VX : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4132 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4133 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ factZUERDMJJGY7S («conditional_rule.product-functionally-hausdorff» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factAT5HCOETGHJG : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2ONNXVYZFURY _ _ factMJX55JWXDJBQ (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factJDUR5BUFAVUV : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogicOVQ5B3QYRHE2 _ _ factAT5HCOETGHJG (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factQF4FETML6RI4 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogicB6XQEAJICZUX _ _ _ factJDUR5BUFAVUV factWWYOF46D2PC2 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factAXQY7ZY5JQIB : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogicB6XQEAJICZUX _ _ _ factAT5HCOETGHJG factBJR7HKO5YGIG (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factW3U53R42YXH6 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4144 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4145 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ factUJAGURTZF7AC («conditional_rule.product-metrizable» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factZD6EBZPEAA22 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2ONNXVYZFURY _ _ factB5W3UAYOGLFK (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factBEDZAUWUOUQT : NormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  have _h4150 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicX7EGJFB2ERZ6 _ _ _ factPG3ZXG4WNWDW factZD6EBZPEAA22 («conditional_rule.product-indiscrete-normal» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factLESNOOZKNMJA : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicBTI3WTX5LYSO _ _ factCJRAS5NL4KMI (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factL6WDEHC3TPEM : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicBTI3WTX5LYSO _ _ factLESNOOZKNMJA (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factV6KBDGZR4GAR : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4157 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicAHLBXSEGHYIE _ _ factL6WDEHC3TPEM («conditional_rule.product-paracompact-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factUW2CG25O3TBS : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogicB6XQEAJICZUX _ _ _ factEUA3Y4AV7RI2 factU7F6GJE6BOPP (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factDO24UR22EYKZ : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogicBTI3WTX5LYSO _ _ factLESNOOZKNMJA (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factXGIXIL7YV4V7 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4164 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicAHLBXSEGHYIE _ _ factDO24UR22EYKZ («conditional_rule.product-perfectly-normal-first-factor» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factG5QNUGJZCAQP : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4167 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4168 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic5AHXCUDKUIYD _ _ _ factDBYCGP4IJIAT («conditional_rule.product-regular» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factPVMV7AEYFXJA : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4171 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4172 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ factKDTYPFJZPPPR («conditional_rule.product-scattered» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factZCTTJUYZNFKS : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2ONNXVYZFURY _ _ factMEXRXC632U6B (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact7V3KJOQVLT54 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogicB6XQEAJICZUX _ _ _ factZCTTJUYZNFKS fact4RDGSMGKHSNZ (fun _ _ ↦ «conditional_rule.product-strongly-connected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factJ3JP2TVP7XKR : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  propLogicBTI3WTX5LYSO _ _ fact3T3EV23WPVP7 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)))
theorem factDOET5J67UKGF : ¬(T0Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4181 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4182 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ factKCJH4DMAGQGF («conditional_rule.product-t0» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factH7MPWPWGEXNF : ¬(T1Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4185 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4186 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ factSAH5LEWGYR3K («conditional_rule.product-t1» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factMHE2EH4BAKNC : ¬(T2Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4189 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4190 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ factOVDU2AATGVRE («conditional_rule.product-t2» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factOGWDWG332SON : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4193 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4194 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ factTITVBCTAMPG2 («conditional_rule.product-totally-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factCDKPFR35APD2 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4197 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4198 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ factASQC6AUVKPC3 («conditional_rule.product-totally-path-disconnected» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factJNNQUI3CAOHQ : ¬(TotallySeparatedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4201 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4202 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ factTPQGQP3LBWUD («conditional_rule.product-totally-separated» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factADJCORC5QX5J : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤) :=
  propLogicB6XQEAJICZUX _ _ _ factJI4FHSPOPNPL fact5R33JYIVSB3F (fun _ _ ↦ «conditional_rule.product-ultraconnected.forward» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factE47CKVTJZV44 : ¬(T25Space (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4207 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4208 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicOANGXDX5MQHV _ _ _ factJ5YYMDNKBJA5 («conditional_rule.product-urysohn» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factLQQLDF36NAC7 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic35ABAMOZBBM3 _ _ _ factJDUR5BUFAVUV factDO24UR22EYKZ (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem factKO7UYBV2NJXE : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ × WithTopology Bool ⊤)) :=
  have _h4213 : Nonempty (Topology.WithUpper ℕᵒᵈ) := conditionFTV3N3XBCUG3
  have _h4214 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic5AHXCUDKUIYD _ _ _ factLQQLDF36NAC7 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpper ℕᵒᵈ)) (Y := (WithTopology Bool ⊤)))
theorem factIT7OKJAGUAJJ : ∃ s : Set TopologyByExample.Niemytzki, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.Niemytzki.exists_closed_discrete_continuum_le
theorem factMCXG3JKCGFNB : ¬(WeaklyLocallyCompactSpace TopologyByExample.Niemytzki) := TopologyByExample.Niemytzki.not_weaklyLocallyCompactSpace
theorem factAJC3FHOOTWCS : ¬(CompactSpace TopologyByExample.Niemytzki) :=
  propLogicHSOW4744KAQM _ _ factMCXG3JKCGFNB (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Niemytzki)))
theorem factCOGX7RQKFS3N : ¬(TopologyByExample.SigmaLocallyFiniteKNetwork TopologyByExample.Niemytzki) := TopologyByExample.Niemytzki.not_sigmaLocallyFiniteKNetwork
theorem factCV5VLS6XF7GL : ¬(TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.Niemytzki) :=
  propLogicHSOW4744KAQM _ _ factCOGX7RQKFS3N (fun _ ↦ «conditional_rule.sigma-locally-finite-base-implies-sigma-locally-finite-k-network» (X := (TopologyByExample.Niemytzki)))
theorem factK23HUTFEEW5O : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Niemytzki) :=
  propLogicHSOW4744KAQM _ _ factCV5VLS6XF7GL (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.Niemytzki)))
theorem factG3LSJWUQRVOE : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Niemytzki) :=
  propLogicHSOW4744KAQM _ _ factK23HUTFEEW5O (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Niemytzki)))
theorem factXBTB4IK6M576 : ¬(TopologyByExample.PseudonormalSpace TopologyByExample.Niemytzki) := TopologyByExample.Niemytzki.not_pseudonormal
theorem factGPJPLYUJYC3N : ¬(NormalSpace TopologyByExample.Niemytzki) :=
  propLogicHSOW4744KAQM _ _ factXBTB4IK6M576 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.Niemytzki)))
theorem factYYDQRULPQK7U : ¬(CompletelyNormalSpace TopologyByExample.Niemytzki) :=
  propLogicHSOW4744KAQM _ _ factGPJPLYUJYC3N (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Niemytzki)))
theorem factD4AMKEGACQD2 : CompletelyRegularSpace TopologyByExample.Niemytzki := TopologyByExample.Niemytzki.completelyRegularSpace
theorem factEEZHHGUPRAYX : TopologyByExample.PathPreconnectedSpace TopologyByExample.Niemytzki := TopologyByExample.Niemytzki.pathPreconnectedSpace
theorem factBETCBPPBQAOZ : PreconnectedSpace TopologyByExample.Niemytzki :=
  propLogicOVQ5B3QYRHE2 _ _ factEEZHHGUPRAYX (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Niemytzki)))
theorem factJJD72E7YF7OP : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Niemytzki := TopologyByExample.Niemytzki.countablyMetacompactSpace
theorem factBWTMN7YWMQVN : TopologicalSpace.SeparableSpace TopologyByExample.Niemytzki := TopologyByExample.Niemytzki.separableSpace
theorem factZ4JEUFSEY7VB : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Niemytzki) :=
  propLogicMCO6OSH4VP54 _ _ _ factBWTMN7YWMQVN factIT7OKJAGUAJJ (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-countably-paracompact» (X := (TopologyByExample.Niemytzki)) (h2 := h2))
theorem fact2EUKRNZGYXCJ : ¬(DiscreteTopology TopologyByExample.Niemytzki) :=
  propLogicHSOW4744KAQM _ _ factMCXG3JKCGFNB (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Niemytzki)))
theorem fact5GKHNJTZKNY3 : TopologyByExample.SeparableCompression TopologyByExample.Niemytzki := TopologyByExample.SeparableCompression.niemytzki
theorem factIYTJOCUNPZK3 : TopologyByExample.SubmetrizableSpace TopologyByExample.Niemytzki :=
  propLogic2ONNXVYZFURY _ _ fact5GKHNJTZKNY3 (fun _ ↦ «conditional_rule.separable-compression-implies-submetrizable» (X := (TopologyByExample.Niemytzki)))
theorem factCIZ2PXDQU5H3 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Niemytzki :=
  propLogicOVQ5B3QYRHE2 _ _ factIYTJOCUNPZK3 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Niemytzki)))
theorem factE4XMPKB4AZES : T2Space TopologyByExample.Niemytzki := TopologyByExample.Niemytzki.t2Space
theorem factB4OPBUC4GLCO : T1Space TopologyByExample.Niemytzki :=
  propLogicOVQ5B3QYRHE2 _ _ factE4XMPKB4AZES (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Niemytzki)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionIQME3TPWT5XA : Nonempty TopologyByExample.Niemytzki := by
  have h4241 : Nonempty TopologyByExample.Niemytzki := inferInstance
  exact h4241
theorem factJZNFFCBTVAG7 : TopologyByExample.HasClosedPoint TopologyByExample.Niemytzki :=
  have _h4242 : Nonempty TopologyByExample.Niemytzki := conditionIQME3TPWT5XA
  propLogicOVQ5B3QYRHE2 _ _ factB4OPBUC4GLCO (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Niemytzki)))
theorem factLB247HPLD57G : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Niemytzki := TopologyByExample.Niemytzki.locallyArcConnectedSpace
theorem factWEEP3QAYIMAW : LocallyPathConnectedSpace TopologyByExample.Niemytzki :=
  propLogic2ONNXVYZFURY _ _ factLB247HPLD57G (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Niemytzki)))
theorem factMDJ7JX7TTT3W : LocallyConnectedSpace TopologyByExample.Niemytzki :=
  propLogicOVQ5B3QYRHE2 _ _ factWEEP3QAYIMAW (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Niemytzki)))
theorem factXDQYMAFZYUEM : ¬(ParacompactSpace TopologyByExample.Niemytzki) :=
  propLogicBTI3WTX5LYSO _ _ factZ4JEUFSEY7VB (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Niemytzki)))
theorem factZMJYS4BBJVFW : ¬(PerfectlyNormalSpace TopologyByExample.Niemytzki) :=
  propLogicBTI3WTX5LYSO _ _ factZ4JEUFSEY7VB (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Niemytzki)))
theorem factDNEPBFJ5PPDC : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Niemytzki) := TopologyByExample.Niemytzki.not_pseudocompactSpace
theorem fact2HSP5E3XHZHQ : RegularSpace TopologyByExample.Niemytzki :=
  propLogic2ONNXVYZFURY _ _ factD4AMKEGACQD2 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Niemytzki)))
theorem factH56NH72VFWM2 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Niemytzki) :=
  propLogicBTI3WTX5LYSO _ _ factDNEPBFJ5PPDC (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.Niemytzki)))
theorem factRLCMPUENBKY7 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Niemytzki) :=
  propLogicZZGHTQPGM6GV _ _ _ factEEZHHGUPRAYX factH56NH72VFWM2 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.Niemytzki)))
theorem factQOWTZKSCNHKA : T0Space TopologyByExample.Niemytzki :=
  propLogicOVQ5B3QYRHE2 _ _ factB4OPBUC4GLCO (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Niemytzki)))
theorem factF3Q76JTNJYV5 : ¬(TotallyDisconnectedSpace TopologyByExample.Niemytzki) :=
  propLogic35ABAMOZBBM3 _ _ _ factBETCBPPBQAOZ fact2EUKRNZGYXCJ (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Niemytzki)))
theorem factZ44V2WDONUYJ : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Niemytzki) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factWEEP3QAYIMAW fact2EUKRNZGYXCJ (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Niemytzki)))
theorem fact2ZRFQ6OLB3JO : ¬(TotallySeparatedSpace TopologyByExample.Niemytzki) :=
  propLogicBTI3WTX5LYSO _ _ factF3Q76JTNJYV5 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Niemytzki)))
theorem fact4PZNUGUQZABW : T25Space TopologyByExample.Niemytzki :=
  propLogic2ONNXVYZFURY _ _ factCIZ2PXDQU5H3 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Niemytzki)))
theorem factPHHKCUVGL7M2 : ¬(ZeroDimensionalSpace TopologyByExample.Niemytzki) :=
  propLogic35ABAMOZBBM3 _ _ _ factMDJ7JX7TTT3W factZMJYS4BBJVFW (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Niemytzki)))
theorem fact2PO27C7UJHG3 : Countable (ℕ × WithTopology Bool ⊤) := inferInstance
theorem factDF5DQBXIPV67 : Cardinal.mk (ℕ × WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ fact2PO27C7UJHG3 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℕ × WithTopology Bool ⊤)))
theorem factUMWJP3BC2PW6 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h4273 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4274 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicLPSBYM6D73SM _ _ _ factVFGF4EY7LHEF («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factOFN2LEXNMQYL : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h4277 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4278 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ fact652PUIYQWFLQ («conditional_rule.product-completely-metrizable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factRTFL6WSCJ4SF : CompletelyNormalSpace (ℕ × WithTopology Bool ⊤) :=
  have _h4281 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicZF4HGXHHD7OD _ _ _ factRSWT63ZE73VV fact5LSOVOTZAMJQ («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factOMAKJ34FW7ZS : CompletelyRegularSpace (ℕ × WithTopology Bool ⊤) :=
  propLogicIRMZMUXRMMDI _ _ _ factNNUUC6HDAYDH factL32QQS7C3PMJ (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factQVQK3SB6A7NY : ¬(PreconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h4286 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4287 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicLPSBYM6D73SM _ _ _ factXTPYIX4NOJ7A («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact2EUIPY5267SD : TopologyByExample.CountablyMetacompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic3IB6Y4VOEJAJ _ _ _ _ _ factVOUKXCGCTBXT factYAKHD3O6Y4ON («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factY5BTWNGAF53W : ¬(DiscreteTopology (ℕ × WithTopology Bool ⊤)) :=
  have _h4292 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicAHLBXSEGHYIE _ _ factDKTPOFOVOVIS («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact5RFXSJLH3T7A : ¬(Finite (ℕ × WithTopology Bool ⊤)) :=
  have _h4295 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4296 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicLPSBYM6D73SM _ _ _ fact4Z7JRZS7IMMT («conditional_rule.product-finite» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factLRLPA37TV4JI : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h4299 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4300 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factZUERDMJJGY7S («conditional_rule.product-functionally-hausdorff» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factV2AZZQOUA76D : ¬(PreirreducibleSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h4304 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4305 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicLPSBYM6D73SM _ _ _ fact56UIXQUCQDF3 («conditional_rule.product-hyperconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact6I6PN3XWTNZA : ¬(TopologyByExample.HereditarilyConnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogicHSOW4744KAQM _ _ factV2AZZQOUA76D (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (ℕ × WithTopology Bool ⊤)))
theorem factOHIVUKJF6YXV : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogicCEAWPNL42FWE _ _ _ factDF5DQBXIPV67 factY5BTWNGAF53W (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℕ × WithTopology Bool ⊤)) (h2 := h2))
theorem factLLUJPRWJU2MC : LocallyConnectedSpace (ℕ × WithTopology Bool ⊤) :=
  propLogicIRMZMUXRMMDI _ _ _ fact276S4DMEXZMQ factWWYOF46D2PC2 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factYMXCV2KGOQZV : LocallyPathConnectedSpace (ℕ × WithTopology Bool ⊤) :=
  propLogicIRMZMUXRMMDI _ _ _ fact2XHWSS6LAT5I factBJR7HKO5YGIG (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factRT3TYEE5KCMZ : ¬(TopologicalSpace.MetrizableSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h4315 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4316 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factUJAGURTZF7AC («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factYEC52DBCEPEC : NormalSpace (ℕ × WithTopology Bool ⊤) :=
  have _h4319 : Nonempty ℕ := conditionA2PR2OKYK3HD
  propLogicX7EGJFB2ERZ6 _ _ _ factRSWT63ZE73VV factVLL3ZULPXGKU («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factKTXSW5KS6W4D : ParacompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogicHJ7NRQ5DKLIA _ _ _ factMAMG6PV54DBP factYAKHD3O6Y4ON («conditional_rule.product-paracompact-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factYOQB2LJQOSZL : ¬(TopologyByExample.PathPreconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h4324 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4325 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicLPSBYM6D73SM _ _ _ fact6HBVRYYHNB2Q («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factQXCHWMBDQLPS : RegularSpace (ℕ × WithTopology Bool ⊤) :=
  propLogicIRMZMUXRMMDI _ _ _ fact64RFBAA7DS3F factJANRXGG2O446 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factB57OTQAAB3RX : ¬(TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h4330 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4331 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factKDTYPFJZPPPR («conditional_rule.product-scattered» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factG2RIEWIVGN7N : ¬(TopologyByExample.StronglyConnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h4334 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4335 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicLPSBYM6D73SM _ _ _ factHYCVWLLJRNH3 («conditional_rule.product-strongly-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factFTFFTC33PFLB : ¬(T0Space (ℕ × WithTopology Bool ⊤)) :=
  have _h4338 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4339 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factKCJH4DMAGQGF («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factGZMDAKJ2SFR7 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) :=
  have _h4342 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4343 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factSAH5LEWGYR3K («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factLIX4SJUFHPHB : ¬(T2Space (ℕ × WithTopology Bool ⊤)) :=
  have _h4346 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4347 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factOVDU2AATGVRE («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factUC7CEFIXIR7T : ¬(TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h4350 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4351 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factTITVBCTAMPG2 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factH4ZCT2WFQTW7 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h4354 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4355 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factASQC6AUVKPC3 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factTYH5LXYK5HTI : ¬(TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h4358 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4359 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factTPQGQP3LBWUD («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact4YUUQ4B4LWQN : ¬(T25Space (ℕ × WithTopology Bool ⊤)) :=
  have _h4362 : Nonempty ℕ := conditionA2PR2OKYK3HD
  have _h4363 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogic7WTFSRG6QWBW _ _ _ factJ5YYMDNKBJA5 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact56Z5GFB73XYU : ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤) :=
  propLogicIRMZMUXRMMDI _ _ _ factBDRKDOJASCVW factTLY4ZTSNHBWJ (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem factXBTHZGKA47CI : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem factTWHSVIFK2V4L : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) := TopologyByExample.omegaOne_not_finitelyManyOrbits
theorem factWM2TH2JFGUAA : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogicBTI3WTX5LYSO _ _ factTWHSVIFK2V4L (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.OmegaOne)))
theorem factGIXNIMNQ4CDZ : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogicPO62FX7M2V75 _ _ _ factXBTHZGKA47CI factWM2TH2JFGUAA (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem factFFB4FLLUSQ2K : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem factMC2V5BRH4ELF : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem factL7GSJH2RLZX3 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogicHSOW4744KAQM _ _ factMC2V5BRH4ELF (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact54ENTDYCML4O : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) :=
  propLogicHSOW4744KAQM _ _ factL7GSJH2RLZX3 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem factGSBMQ3UJGMFN : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factLZ62H76HFQFD : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h4376 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h4375 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogicOVQ5B3QYRHE2 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) factGSBMQ3UJGMFN h4376
    exact h4375
theorem fact2SYIIM7GHO6C : TopologyByExample.EmbedsInWGroup TopologyByExample.OmegaOne := TopologyByExample.PointGames.omegaOne.2
theorem factRCR7TN7KAGII : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ fact2SYIIM7GHO6C (fun _ ↦ «conditional_rule.embeds-in-w-group-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem factNO77NSTZ6KHM : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem factAVAMQJU6MMT3 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factNO77NSTZ6KHM (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem factGUM7VI6DRHQ5 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic2ONNXVYZFURY _ _ factAVAMQJU6MMT3 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem factUPXYL6PH3WPI : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factGUM7VI6DRHQ5 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem factNC2T23T56SVA : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_finiteRank
theorem factL26MC52ZZ6NR : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogicHSOW4744KAQM _ _ factNC2T23T56SVA (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.OmegaOne)))
theorem factTY6IFWITBTK2 : T0Space TopologyByExample.OmegaOne :=
  propLogic2ONNXVYZFURY _ _ factXBTHZGKA47CI (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact7LOC5KBDPREF : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogicB6XQEAJICZUX _ _ _ factRCR7TN7KAGII factTY6IFWITBTK2 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem factAX5AFTMFVSKR : ¬(IndiscreteTopology TopologyByExample.OmegaOne) :=
  propLogicHSOW4744KAQM _ _ factMC2V5BRH4ELF (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem factSOOYGAUEPXJW : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic4UB2S7LKD7V7 _ _ _ factXBTHZGKA47CI factL26MC52ZZ6NR (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factGH3LC7OEYI4T : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h4399 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h4398 : T2Space TopologyByExample.OmegaOne := propLogic2ONNXVYZFURY (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) factGSBMQ3UJGMFN h4399
    exact h4398
theorem factTRFS4PSNK5OC : T1Space TopologyByExample.OmegaOne :=
  propLogicOVQ5B3QYRHE2 _ _ factGH3LC7OEYI4T (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem factSQLQJPWMT6Z2 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogicVXPYTCAQVOBL _ _ _ factXBTHZGKA47CI factTRFS4PSNK5OC (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem factSZOHCMJ2T4J3 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic4UB2S7LKD7V7 _ _ _ factSQLQJPWMT6Z2 factL26MC52ZZ6NR (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem factXTAWRWP4CC6L : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic7P4VMALEVM6E _ _ _ factGH3LC7OEYI4T factSOOYGAUEPXJW (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem factMIUK2VDMMJGL : NormalSpace TopologyByExample.OmegaOne :=
  propLogic2ONNXVYZFURY _ _ factLZ62H76HFQFD (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem factDX3HXASZPRLB : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factAVAMQJU6MMT3 factFFB4FLLUSQ2K (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem factDXX23YSKMT4V : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic7P4VMALEVM6E _ _ _ factGH3LC7OEYI4T factGIXNIMNQ4CDZ (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact6ISFOM6UJPYQ : RegularSpace TopologyByExample.OmegaOne :=
  propLogic2ONNXVYZFURY _ _ factRCR7TN7KAGII (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem factHQSIENODJGO4 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogicCEAWPNL42FWE _ _ _ factRCR7TN7KAGII factAX5AFTMFVSKR (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOne)))
theorem fact2ZMKFDUMOWPH : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic2ONNXVYZFURY _ _ factSQLQJPWMT6Z2 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem factBTKGR7VPDLO2 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem factZORQET23CO7T : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogicQKUOGBVUO4YN _ _ _ _ factGH3LC7OEYI4T factSQLQJPWMT6Z2 factBTKGR7VPDLO2 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem factZ4H7MEEELWRI : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogicILAKSUV5ZV37 _ _ _ factZORQET23CO7T factTY6IFWITBTK2 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem factMSPKU3NDAVHN : T25Space TopologyByExample.OmegaOne :=
  propLogic2ONNXVYZFURY _ _ fact7LOC5KBDPREF (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem factNXCL375QOMYT : CompletelyNormalSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete := TopologyByExample.OmegaOneTailBernsteinIndiscrete.completelyNormalSpace
theorem fact3UZQNKZT3MCJ : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) := TopologyByExample.OmegaOneTailBernsteinIndiscrete.not_locallyPathConnectedSpace
theorem factBAFYI2TXKU4O : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
  propLogicHSOW4744KAQM _ _ fact3UZQNKZT3MCJ (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailBernsteinIndiscrete)))
theorem factDUGMSRJNNXSU : LocallyConnectedSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete := TopologyByExample.OmegaOneTailBernsteinIndiscrete.locallyConnectedSpace
theorem factOUPKJ537EPAJ : ¬(T0Space TopologyByExample.OmegaOneTailBernsteinIndiscrete) := TopologyByExample.OmegaOneTailBernsteinIndiscrete.not_t0Space
theorem fact7MJSA7M6NMR4 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
  propLogicHSOW4744KAQM _ _ factOUPKJ537EPAJ (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOneTailBernsteinIndiscrete)))
theorem factIAEMOIERI3LS : ¬(T1Space TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factOUPKJ537EPAJ (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OmegaOneTailBernsteinIndiscrete)))
theorem factRRS3OAC6VPLK : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailBernsteinIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factIAEMOIERI3LS (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailBernsteinIndiscrete)))
theorem factB53IN6KOOERS : TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailComb := TopologyByExample.OmegaOneTailComb.arcConnectedSpace
theorem factCGP37XLW7RNJ : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailComb) := TopologyByExample.OmegaOneTailComb.not_biconnectedSpace
theorem factRE6VNV4HF7KH : ¬(CompactSpace TopologyByExample.OmegaOneTailComb) := TopologyByExample.OmegaOneTailComb.not_compactSpace
theorem factDWKPWCYV4X6C : SeqCompactSpace TopologyByExample.OmegaOneTailComb := TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
theorem fact3L4UF33FYIUS : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailComb) :=
  propLogic4UB2S7LKD7V7 _ _ _ factDWKPWCYV4X6C factRE6VNV4HF7KH (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factCMUJCJSPHQB5 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailComb) :=
  propLogicHSOW4744KAQM _ _ fact3L4UF33FYIUS (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factZ6GQCKRBVSV3 : CompletelyNormalSpace TopologyByExample.OmegaOneTailComb := TopologyByExample.OmegaOneTailComb.completelyNormalSpace
theorem factOPPE5VXOR7XN : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailComb := TopologyByExample.OmegaOneTailComb.ultraconnectedSpace
theorem factBL3GI65ALAQ4 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailComb :=
  propLogicOVQ5B3QYRHE2 _ _ factOPPE5VXOR7XN (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factTXOOGJ23FUE7 : ¬(IndiscreteTopology TopologyByExample.OmegaOneTailComb) :=
  propLogicBTI3WTX5LYSO _ _ factRE6VNV4HF7KH (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OmegaOneTailComb)))
theorem fact5BTIEYY7DHCY : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailComb) :=
  propLogicNDFIW4KYMVYV _ _ _ factBL3GI65ALAQ4 factTXOOGJ23FUE7 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailComb)))
theorem fact6POU76JE727I : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailComb :=
  propLogicOVQ5B3QYRHE2 _ _ factOPPE5VXOR7XN (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factQ7S7LHTM34UC : PreconnectedSpace TopologyByExample.OmegaOneTailComb :=
  propLogicOVQ5B3QYRHE2 _ _ fact6POU76JE727I (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factZUJXUVKZCHJJ : CountablyCompactSpace TopologyByExample.OmegaOneTailComb := TopologyByExample.OmegaOneTailComb.countablyCompactSpace
theorem factFO7AMGFKJFKW : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailComb :=
  propLogic2ONNXVYZFURY _ _ factZUJXUVKZCHJJ (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factGEDS2H7WXZDI : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailComb :=
  propLogicOVQ5B3QYRHE2 _ _ factFO7AMGFKJFKW (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factOLENYDULD7FA : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailComb) := TopologyByExample.OmegaOneTailComb.not_locallyConnectedSpace
theorem factKINHRNUVLUWL : ¬(DiscreteTopology TopologyByExample.OmegaOneTailComb) :=
  propLogicHSOW4744KAQM _ _ factOLENYDULD7FA (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factKS4USTHV5SZM : ¬(Subsingleton TopologyByExample.OmegaOneTailComb) :=
  propLogicBTI3WTX5LYSO _ _ factCGP37XLW7RNJ (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailComb)))
theorem fact7FJVV3QMC4WP : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailComb) :=
  propLogicNXLAYIACK4BU _ _ _ factBL3GI65ALAQ4 factKS4USTHV5SZM (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailComb)))
theorem fact25KGDPZEM2XR : ¬(TopologyByExample.HasClosedPoint TopologyByExample.OmegaOneTailComb) :=
  propLogic7P4VMALEVM6E _ _ _ factOPPE5VXOR7XN factRE6VNV4HF7KH (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.OmegaOneTailComb)))
theorem fact2TKY4SRBIYBI : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailComb) :=
  propLogicBTI3WTX5LYSO _ _ factOLENYDULD7FA (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factI3FTLI5W6AGU : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOneTailComb) :=
  propLogicHSOW4744KAQM _ _ fact2TKY4SRBIYBI (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailComb)))
theorem fact2DK2BC55CYRO : NormalSpace TopologyByExample.OmegaOneTailComb :=
  propLogic2ONNXVYZFURY _ _ factZ6GQCKRBVSV3 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factDUHMLAZX4DDW : ¬(ParacompactSpace TopologyByExample.OmegaOneTailComb) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factZUJXUVKZCHJJ factRE6VNV4HF7KH (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factO5JGFIWYG7TD : ¬(R0Space TopologyByExample.OmegaOneTailComb) :=
  propLogic7P4VMALEVM6E _ _ _ factOPPE5VXOR7XN factTXOOGJ23FUE7 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factADJJDN7CIPES : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailComb) :=
  propLogicHSOW4744KAQM _ _ factO5JGFIWYG7TD (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factNNCE3GPIAMNR : ¬(RegularSpace TopologyByExample.OmegaOneTailComb) :=
  propLogicBTI3WTX5LYSO _ _ factO5JGFIWYG7TD (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factRHWTCNIAUH7L : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailComb) :=
  propLogicZZGHTQPGM6GV _ _ _ factB53IN6KOOERS factKS4USTHV5SZM (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factITWCIWIYDWPI : T0Space TopologyByExample.OmegaOneTailComb := TopologyByExample.OmegaOneTailComb.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionQVRG6KD4M3JI : Nonempty TopologyByExample.OmegaOneTailComb := by
  have h4474 : Nonempty TopologyByExample.OmegaOneTailComb := TopologyByExample.OmegaOneTailComb.nonempty
  exact h4474
theorem fact5MXXBZK7V4RZ : ¬(T1Space TopologyByExample.OmegaOneTailComb) :=
  have _h4475 : Nonempty TopologyByExample.OmegaOneTailComb := conditionQVRG6KD4M3JI
  propLogicBTI3WTX5LYSO _ _ fact25KGDPZEM2XR (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factKCNOXDBYSMSC : ¬(T2Space TopologyByExample.OmegaOneTailComb) :=
  propLogicBTI3WTX5LYSO _ _ fact5MXXBZK7V4RZ (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factCWMHGETE5DBS : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailComb) :=
  propLogicBTI3WTX5LYSO _ _ fact5MXXBZK7V4RZ (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factSF22GUK5ZS4T : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailComb) :=
  propLogicCEAWPNL42FWE _ _ _ fact6POU76JE727I factKS4USTHV5SZM (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factFK5A75SPJ7QZ : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailComb) :=
  propLogicBTI3WTX5LYSO _ _ fact7FJVV3QMC4WP (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factDRBKECXTNGBT : ¬(T25Space TopologyByExample.OmegaOneTailComb) :=
  propLogicBTI3WTX5LYSO _ _ factKCNOXDBYSMSC (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailComb)))
theorem factQRWW7RVTLMDC : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailComb) :=
  propLogicBTI3WTX5LYSO _ _ fact5BTIEYY7DHCY (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OmegaOneTailComb)))
theorem fact7ZMWVCDBKMQ5 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailKirch) := TopologyByExample.OmegaOneTailKirch.not_arcConnectedSpace
theorem factRHJXMVBR66G2 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKirch) := TopologyByExample.OmegaOneTailKirch.not_biconnectedSpace
theorem factAN6IG4IJVDQO : ¬(CompactSpace TopologyByExample.OmegaOneTailKirch) := TopologyByExample.OmegaOneTailKirch.not_compactSpace
theorem factQG3NS56L3EQ6 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKirch := TopologyByExample.OmegaOneTailKirch.locallyConnectedSpace
theorem factBBQ7MMKY3UTH : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKirch) := TopologyByExample.OmegaOneTailKirch.not_locallyPathConnectedSpace
theorem factRI7YMYEIHFN4 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailKirch) :=
  propLogicPO62FX7M2V75 _ _ _ factQG3NS56L3EQ6 factBBQ7MMKY3UTH (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factOUFUOCZAOR7F : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKirch) := TopologyByExample.OmegaOneTailKirch.not_completelyNormalSpace
theorem factHIOI42DFTJUX : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKirch := TopologyByExample.OmegaOneTailKirch.ultraconnectedSpace
theorem factG6WALVFOXAMV : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailKirch :=
  propLogicOVQ5B3QYRHE2 _ _ factHIOI42DFTJUX (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factUGR6RWPLGIAG : ¬(IndiscreteTopology TopologyByExample.OmegaOneTailKirch) :=
  propLogicBTI3WTX5LYSO _ _ factAN6IG4IJVDQO (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factXWH77WBIUAJX : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKirch) :=
  propLogicNDFIW4KYMVYV _ _ _ factG6WALVFOXAMV factUGR6RWPLGIAG (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factN7C6D7FFNKHG : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailKirch :=
  propLogicOVQ5B3QYRHE2 _ _ factHIOI42DFTJUX (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factELQKGV5LMZE6 : PreconnectedSpace TopologyByExample.OmegaOneTailKirch :=
  propLogicOVQ5B3QYRHE2 _ _ factN7C6D7FFNKHG (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factC5LXA55BD2UH : CountablyCompactSpace TopologyByExample.OmegaOneTailKirch := TopologyByExample.OmegaOneTailKirch.countablyCompactSpace
theorem factXY4CJJZEYJCJ : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKirch :=
  propLogic2ONNXVYZFURY _ _ factC5LXA55BD2UH (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factNL6S4ZJT5WO4 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKirch :=
  propLogicOVQ5B3QYRHE2 _ _ factXY4CJJZEYJCJ (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem fact7STMRB6P736E : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKirch) := TopologyByExample.OmegaOneTailKirch.not_scatteredSpace
theorem fact6OJVBQPQ52CB : ¬(DiscreteTopology TopologyByExample.OmegaOneTailKirch) :=
  propLogicHSOW4744KAQM _ _ fact7STMRB6P736E (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factZ6PPTPOMJBJH : ¬(Subsingleton TopologyByExample.OmegaOneTailKirch) :=
  propLogicBTI3WTX5LYSO _ _ factRHJXMVBR66G2 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factY5LADSTDQ56X : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailKirch) :=
  propLogicNXLAYIACK4BU _ _ _ factG6WALVFOXAMV factZ6PPTPOMJBJH (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem fact7U32HB6ZLNJL : ¬(TopologyByExample.HasClosedPoint TopologyByExample.OmegaOneTailKirch) :=
  propLogic7P4VMALEVM6E _ _ _ factHIOI42DFTJUX factAN6IG4IJVDQO (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factENBUKMZE5PSX : SeqCompactSpace TopologyByExample.OmegaOneTailKirch := TopologyByExample.OpenProblems.Solutions.TailSweep.seqCompact
theorem factLSCCQQFN2ROY : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailKirch) :=
  propLogic4UB2S7LKD7V7 _ _ _ factENBUKMZE5PSX factAN6IG4IJVDQO (fun _ _ ↦ «conditional_rule.metrizable-sequentially-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem fact2BX563YVYLO7 : NormalSpace TopologyByExample.OmegaOneTailKirch :=
  propLogicOVQ5B3QYRHE2 _ _ factHIOI42DFTJUX (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factZH3FNUJQD262 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKirch) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factC5LXA55BD2UH factAN6IG4IJVDQO (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factSYJQPALFSP2P : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKirch) :=
  propLogicBTI3WTX5LYSO _ _ factOUFUOCZAOR7F (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factTGPBRDHB4IGV : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailKirch := TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
theorem factK4AXVQE35AWR : ¬(RegularSpace TopologyByExample.OmegaOneTailKirch) :=
  propLogic4UB2S7LKD7V7 _ _ _ factTGPBRDHB4IGV factXWH77WBIUAJX (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factL7Q7ODNMHY5Q : T0Space TopologyByExample.OmegaOneTailKirch := TopologyByExample.OmegaOneTailKirch.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionNPH6DNMFKBU4 : Nonempty TopologyByExample.OmegaOneTailKirch := by
  have h4524 : Nonempty TopologyByExample.OmegaOneTailKirch := TopologyByExample.OmegaOneTailKirch.nonempty
  exact h4524
theorem fact24ZHWEUQV3RH : ¬(T1Space TopologyByExample.OmegaOneTailKirch) :=
  have _h4525 : Nonempty TopologyByExample.OmegaOneTailKirch := conditionNPH6DNMFKBU4
  propLogicBTI3WTX5LYSO _ _ fact7U32HB6ZLNJL (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factYXBDSJW4SD2A : ¬(T2Space TopologyByExample.OmegaOneTailKirch) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factN7C6D7FFNKHG fact7ZMWVCDBKMQ5 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factODBI5UVEB6CL : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailKirch) :=
  propLogicHXGCY2TARWSJ _ _ _ factQG3NS56L3EQ6 fact6OJVBQPQ52CB (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factY6UWMAQXJDAZ : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailKirch) :=
  propLogicCEAWPNL42FWE _ _ _ factN7C6D7FFNKHG factZ6PPTPOMJBJH (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem fact54LG3TSDLY5E : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailKirch) :=
  propLogicBTI3WTX5LYSO _ _ factYXBDSJW4SD2A (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factBZY6LVC62QZT : ¬(T25Space TopologyByExample.OmegaOneTailKirch) :=
  propLogicBTI3WTX5LYSO _ _ factYXBDSJW4SD2A (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem fact6VD47PHCWM3M : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailKirch) :=
  propLogic35ABAMOZBBM3 _ _ _ factQG3NS56L3EQ6 factBBQ7MMKY3UTH (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKirch)))
theorem factMVTJ76GVVELT : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailNovak) := TopologyByExample.OmegaOneTailNovak.not_biconnectedSpace
theorem factVCFED5V7AM4X : ¬(CompactSpace TopologyByExample.OmegaOneTailNovak) := TopologyByExample.OmegaOneTailNovak.not_compactSpace
theorem factNAMRCDXSXBLM : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailNovak) := TopologyByExample.OmegaOneTailNovak.not_completelyNormalSpace
theorem factQNY2PQ7YXRAT : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailNovak := TopologyByExample.OmegaOneTailNovak.ultraconnectedSpace
theorem factHQU7CODCXXVT : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailNovak :=
  propLogicOVQ5B3QYRHE2 _ _ factQNY2PQ7YXRAT (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailNovak)))
theorem factB5F5AMUDD3BN : ¬(IndiscreteTopology TopologyByExample.OmegaOneTailNovak) :=
  propLogicBTI3WTX5LYSO _ _ factVCFED5V7AM4X (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OmegaOneTailNovak)))
theorem factCF5I7PDQWXYC : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailNovak) :=
  propLogicNDFIW4KYMVYV _ _ _ factHQU7CODCXXVT factB5F5AMUDD3BN (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailNovak)))
theorem factSFVNLHG44DHW : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailNovak :=
  propLogicOVQ5B3QYRHE2 _ _ factQNY2PQ7YXRAT (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailNovak)))
theorem fact5TUWGLHZYWBV : PreconnectedSpace TopologyByExample.OmegaOneTailNovak :=
  propLogicOVQ5B3QYRHE2 _ _ factSFVNLHG44DHW (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailNovak)))
theorem factDSP7FKVMZ24B : CountablyCompactSpace TopologyByExample.OmegaOneTailNovak := TopologyByExample.OmegaOneTailNovak.countablyCompactSpace
theorem factRKANYXAKWL7G : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailNovak :=
  propLogic2ONNXVYZFURY _ _ factDSP7FKVMZ24B (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailNovak)))
theorem factPGSHXRTLSXY3 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailNovak :=
  propLogicOVQ5B3QYRHE2 _ _ factRKANYXAKWL7G (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailNovak)))
theorem factRNCZQKVPRF53 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailNovak) := TopologyByExample.OmegaOneTailNovak.not_locallyConnectedSpace
theorem factBDVE262DA3B5 : ¬(DiscreteTopology TopologyByExample.OmegaOneTailNovak) :=
  propLogicHSOW4744KAQM _ _ factRNCZQKVPRF53 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailNovak)))
theorem factZ5EPLPZAEH5N : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailNovak) :=
  propLogicBTI3WTX5LYSO _ _ factRNCZQKVPRF53 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailNovak)))
theorem factZBTWO3TDUP25 : NormalSpace TopologyByExample.OmegaOneTailNovak :=
  propLogicOVQ5B3QYRHE2 _ _ factQNY2PQ7YXRAT (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OmegaOneTailNovak)))
theorem factGAZ5AM6JTDXU : ¬(ParacompactSpace TopologyByExample.OmegaOneTailNovak) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factDSP7FKVMZ24B factVCFED5V7AM4X (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailNovak)))
theorem factLYEH7POGAB66 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailNovak) :=
  propLogicBTI3WTX5LYSO _ _ factNAMRCDXSXBLM (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailNovak)))
theorem factXIJFJXA7KWRV : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailNovak := TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
theorem factLZBA7GKEHAXD : ¬(RegularSpace TopologyByExample.OmegaOneTailNovak) :=
  propLogic4UB2S7LKD7V7 _ _ _ factXIJFJXA7KWRV factCF5I7PDQWXYC (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOneTailNovak)))
theorem factQ6ICVZ4GRI4L : ¬(Subsingleton TopologyByExample.OmegaOneTailNovak) :=
  propLogicBTI3WTX5LYSO _ _ factMVTJ76GVVELT (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailNovak)))
theorem factEG5N7S3MGQG4 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailNovak) :=
  propLogicBTI3WTX5LYSO _ _ factCF5I7PDQWXYC (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OmegaOneTailNovak)))
theorem factQBVEDH2S36IC : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete) := TopologyByExample.OmegaOneTailNovakIndiscrete.not_arcConnectedSpace
theorem factXMZOGQMIMRAG : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete) := TopologyByExample.OmegaOneTailNovakIndiscrete.not_biconnectedSpace
theorem fact7KIHLA42Q3TT : ¬(CompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete) := TopologyByExample.OmegaOneTailNovakIndiscrete.not_compactSpace
theorem fact7SOFWAAEJLZG : ¬(RegularSpace TopologyByExample.OmegaOneTailNovakIndiscrete) := TopologyByExample.OmegaOneTailNovakIndiscrete.not_regularSpace
theorem factLZLLOVGZOB7O : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogicHSOW4744KAQM _ _ fact7SOFWAAEJLZG (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem fact5I7FH4GNC5EH : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogicHSOW4744KAQM _ _ factLZLLOVGZOB7O (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factGYQEEXEJPDSR : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailNovakIndiscrete) := TopologyByExample.OmegaOneTailNovakIndiscrete.not_completelyNormalSpace
theorem factDPORCIVNLGKK : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogicHSOW4744KAQM _ _ fact7SOFWAAEJLZG (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem fact647Q5Q47SAVM : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete := TopologyByExample.OmegaOneTailNovakIndiscrete.ultraconnectedSpace
theorem factJ55HPBXA47HZ : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ fact647Q5Q47SAVM (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factRUPYTQ3ACVVS : PreconnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ factJ55HPBXA47HZ (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factWMVASWXYOB5Y : CountablyCompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete := TopologyByExample.OmegaOneTailNovakIndiscrete.countablyCompactSpace
theorem factMPUGQEFYBSNE : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
  propLogic2ONNXVYZFURY _ _ factWMVASWXYOB5Y (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factUA5GIJ4XO4XX : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ factMPUGQEFYBSNE (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factWBRZWGEHNUQO : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete) := TopologyByExample.OmegaOneTailNovakIndiscrete.not_locallyConnectedSpace
theorem fact3KTVVFRPULAD : ¬(DiscreteTopology TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogicHSOW4744KAQM _ _ factWBRZWGEHNUQO (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factVY2VHIUB4DXE : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ fact647Q5Q47SAVM (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factD3IPF37YSQOX : ¬(Subsingleton TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factXMZOGQMIMRAG (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factBWBLTWFCVT25 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogicNXLAYIACK4BU _ _ _ factVY2VHIUB4DXE factD3IPF37YSQOX (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem fact7VG55KWM3JBQ : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogic7P4VMALEVM6E _ _ _ fact647Q5Q47SAVM factQBVEDH2S36IC (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem fact6MP6M5IWHUWP : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factWBRZWGEHNUQO (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factZXPAJ5TLC24O : NormalSpace TopologyByExample.OmegaOneTailNovakIndiscrete :=
  propLogicOVQ5B3QYRHE2 _ _ fact647Q5Q47SAVM (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factC23IR5HJMETE : ¬(ParacompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factWMVASWXYOB5Y fact7KIHLA42Q3TT (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factJCZVOCW7ZM2B : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factGYQEEXEJPDSR (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factYPN7UXVW27DC : ¬(T0Space TopologyByExample.OmegaOneTailNovakIndiscrete) := TopologyByExample.OmegaOneTailNovakIndiscrete.not_t0Space
theorem factAVRWU7OPYQCX : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogicHSOW4744KAQM _ _ factYPN7UXVW27DC (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factZO3UEABOYODY : ¬(T1Space TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factYPN7UXVW27DC (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factD4SVKY3PK4B7 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOneTailNovakIndiscrete := TopologyByExample.OpenProblems.Solutions.TailSweep.weaklyLocallyCompact
theorem factNQVGUW2U7BFF : ¬(T2Space TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogic4UB2S7LKD7V7 _ _ _ factD4SVKY3PK4B7 fact7SOFWAAEJLZG (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem fact7GWSDTY77DGL : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factZO3UEABOYODY (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factX77RSCOMEX6N : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factZO3UEABOYODY (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factEJXG362G2D33 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factNQVGUW2U7BFF (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factXFQEG46SN2NL : ¬(T25Space TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factNQVGUW2U7BFF (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factDIALIW22NOCN : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailNovakIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factDPORCIVNLGKK (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OmegaOneTailNovakIndiscrete)))
theorem factMD2EWHF44V44 : CompletelyNormalSpace TopologyByExample.OmegaOneTailRationalsIndiscrete := TopologyByExample.OmegaOneTailRationalsIndiscrete.completelyNormalSpace
theorem factB42J5SJFLTUH : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) := TopologyByExample.OmegaOneTailRationalsIndiscrete.not_locallyConnectedSpace
theorem factAUI2AGHBW6RP : ¬(T0Space TopologyByExample.OmegaOneTailRationalsIndiscrete) := TopologyByExample.OmegaOneTailRationalsIndiscrete.not_t0Space
theorem factU6OSCY6FE5LO : ¬(T1Space TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factAUI2AGHBW6RP (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OmegaOneTailRationalsIndiscrete)))
theorem factSQN4QMHZIBFJ : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailRationalsIndiscrete) :=
  propLogicBTI3WTX5LYSO _ _ factU6OSCY6FE5LO (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailRationalsIndiscrete)))
theorem factTLLITFECCQSB : CompactSpace (OnePoint (ℕ)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem factIGRGQUIEWV2Y : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic5NROYUJ75XQI _ _ _ _ _ _ _ _ factRSWT63ZE73VV factHOXYCXMPGV2K («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem factRQ3K6JIYG5H3 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ factIGRGQUIEWV2Y (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (OnePoint (ℕ))))
theorem factBIHVIRCKHOXR : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ factTLLITFECCQSB (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem factLN4MM4DWQVO4 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogicNA4FZDH3CX7X _ _ _ factRQ3K6JIYG5H3 factBIHVIRCKHOXR (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact2V2JIREWTM3M : CompletelyNormalSpace (OnePoint (ℕ)) :=
  propLogicZ5XGN2NQFVB3 _ _ _ _ factIE2UXFCC4CJ2 factSKNEE3JBF5W7 factCB4WWIUZAGXW («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (ℕ)))
theorem factUHG4XKVDHSKG : CompletelyRegularSpace (OnePoint (ℕ)) :=
  propLogicXNMFIWURJSDA _ _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℕ)))
theorem factNVYIPQICL32K : Countable (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ factHOXYCXMPGV2K («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem factP72PPWU4RBKB : T1Space (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ factJLP57V5TYRIU («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem factHKEMHZFDHT2W : TopologyByExample.MetacompactSpace (OnePoint (ℕ)) :=
  propLogicB6XQEAJICZUX _ _ _ factNVYIPQICL32K factP72PPWU4RBKB (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (OnePoint (ℕ))))
theorem factBN4LMIKFPM54 : TopologyByExample.CountablyMetacompactSpace (OnePoint (ℕ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factHKEMHZFDHT2W (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (OnePoint (ℕ))))
theorem factPN2FTHQXD7NN : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogicAHLBXSEGHYIE _ _ factVFGF4EY7LHEF («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem factKRYLONAQNAJ5 : T0Space (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ fact653MRF5ZY6ZJ («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact7QJLKADYNAKZ : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (ℕ)) :=
  propLogicB6XQEAJICZUX _ _ _ factUHG4XKVDHSKG factKRYLONAQNAJ5 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (ℕ))))
theorem factMFLQE2HNUPBX : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogicKYWSBY647C7G _ _ factJY2G4VY62ZXB («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem factNLN3FY3GYNVW : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (ℕ))) :=
  propLogic4UB2S7LKD7V7 _ _ _ factMFLQE2HNUPBX factPN2FTHQXD7NN (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (OnePoint (ℕ))))
theorem factARFJEBTB6GZC : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogicVXPYTCAQVOBL _ _ _ factMFLQE2HNUPBX factP72PPWU4RBKB (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem factIEUOMISJKKDM : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic4UB2S7LKD7V7 _ _ _ factARFJEBTB6GZC factPN2FTHQXD7NN (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem factGFJEFCLCHGM3 : T2Space (OnePoint (ℕ)) :=
  propLogicEKXBWKHCEO2D _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem factH3W3ASCRXCF4 : ¬(LocallyPathConnectedSpace (OnePoint (ℕ))) :=
  propLogic7P4VMALEVM6E _ _ _ factGFJEFCLCHGM3 factNLN3FY3GYNVW (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (OnePoint (ℕ))))
theorem factGXUHF4DRHWDN : NormalSpace (OnePoint (ℕ)) :=
  propLogicXNMFIWURJSDA _ _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
theorem factDO6HJWHH2TP7 : ParacompactSpace (OnePoint (ℕ)) :=
  propLogic2ONNXVYZFURY _ _ factTLLITFECCQSB (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint (ℕ))))
theorem factDVMJHMEWSELT : PerfectlyNormalSpace (OnePoint (ℕ)) :=
  propLogicXGS5HABBK3YX _ _ _ _ factNVYIPQICL32K factP72PPWU4RBKB factGXUHF4DRHWDN (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (OnePoint (ℕ))))
theorem factC5AN6NB5YW23 : RegularSpace (OnePoint (ℕ)) :=
  propLogicXNMFIWURJSDA _ _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem factTLHBEMTC7YVR : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogicVXPYTCAQVOBL _ _ _ factNVYIPQICL32K factP72PPWU4RBKB (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem factMKPW5XQMTYOX : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogicVSDGXN4GWEPC _ _ _ factBDRKDOJASCVW factCB4WWIUZAGXW («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem factYXF56QD6F3VE : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogicILAKSUV5ZV37 _ _ _ factMKPW5XQMTYOX factKRYLONAQNAJ5 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem factCD6ZWATWAZAV : T25Space (OnePoint (ℕ)) :=
  propLogic4NZA7YELCZNG _ _ _ factSKNEE3JBF5W7 factCB4WWIUZAGXW («conditional_rule.one-point-compactification-urysohn» (X := (ℕ)))
theorem fact62OQPVNN6CYT : CompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem factXWGGOAAVXITJ : ¬(PerfectlyNormalSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogicFMFBO3QBI4TO _ _ factPO3T3NO5PXHH («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem factTMEHNCZSVXGK : ¬(TopologicalSpace.MetrizableSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogicHSOW4744KAQM _ _ factXWGGOAAVXITJ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact5LPXPMSTEALQ : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogicHSOW4744KAQM _ _ factTMEHNCZSVXGK (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact6745OAEECTFQ : ¬(CompletelyNormalSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogicFMFBO3QBI4TO _ _ factVDFCHUZBG6U2 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem factO6FNN7EWRSEH : CompletelyRegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogicXNMFIWURJSDA _ _ _ _ factSGNP5HQ7HSOB factQGRBLUS7L3XX («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem factDHIPCB34XYXY : ∀ S : Set (Set (OnePoint (TopologyByExample.MADPsiSpace))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogicKYWSBY647C7G _ _ factGVIZCCVMRF57 («conditional_rule.one-point-compactification-countable-chain-condition» (X := (TopologyByExample.MADPsiSpace)))
theorem factLR63IVQB7GWB : CountablyCompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic2ONNXVYZFURY _ _ fact62OQPVNN6CYT (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem factJQE5WJOEGU6R : TopologyByExample.CountablyParacompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic2ONNXVYZFURY _ _ factLR63IVQB7GWB (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem factSIPXUSVKN4IL : TopologyByExample.CountablyMetacompactSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogicOVQ5B3QYRHE2 _ _ factJQE5WJOEGU6R (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem factOAQ63DKVUHOJ : ¬(DiscreteTopology (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogicAHLBXSEGHYIE _ _ factGLLOMHWP65I7 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.MADPsiSpace)))
theorem factQ4HE5T7LQ4HI : ¬(ExtremallyDisconnected (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogicFMFBO3QBI4TO _ _ factE5IDC22BFOY6 («conditional_rule.one-point-compactification-extremally-disconnected» (X := (TopologyByExample.MADPsiSpace)))
theorem factP6RMPOWAHGMG : ¬(TopologyByExample.FSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogicHCJW77YT22FH _ _ _ _ factO6FNN7EWRSEH factDHIPCB34XYXY factQ4HE5T7LQ4HI (fun _ _ h3 ↦ «conditional_rule.completely-regular-f-space-ccc-implies-extremally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))) (h3 := h3))
theorem fact34ZVGHV3GE55 : T0Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogicKYWSBY647C7G _ _ factAWPEVI57EA5E («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.MADPsiSpace)))
theorem fact7DBVBIP2FHNN : TopologyByExample.FunctionallyHausdorffSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogicB6XQEAJICZUX _ _ _ factO6FNN7EWRSEH fact34ZVGHV3GE55 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem factXBRMKVOB7MRW : ¬(LocallyPathConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogicFMFBO3QBI4TO _ _ factG5UDXFTWGST7 («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem factW7BPUBX2IZYC : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogicHSOW4744KAQM _ _ factXBRMKVOB7MRW (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem factFT52LBZO3TUN : ¬(LocallyConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogicFMFBO3QBI4TO _ _ factS3PR2Z7336BR («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.MADPsiSpace)))
theorem factBVAZWQRYQ7NI : NormalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogicXNMFIWURJSDA _ _ _ _ factSGNP5HQ7HSOB factQGRBLUS7L3XX («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.MADPsiSpace)))
theorem factSY5HZD26BPHZ : RegularSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogicXNMFIWURJSDA _ _ _ _ factSGNP5HQ7HSOB factQGRBLUS7L3XX («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.MADPsiSpace)))
theorem factW6RMKZFPSE6Z : TopologyByExample.ScatteredSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogicKYWSBY647C7G _ _ factPUSCMQLUCQA6 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.MADPsiSpace)))
theorem factR2BYY4BECTOI : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint (TopologyByExample.MADPsiSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factP6RMPOWAHGMG (fun _ ↦ «conditional_rule.strongly-connected-implies-f-space» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem fact63LWVASLQBGP : T1Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogicKYWSBY647C7G _ _ factRW267KMB6R2P («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.MADPsiSpace)))
theorem factO35US673KSEL : T2Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogicEKXBWKHCEO2D _ _ _ factSGNP5HQ7HSOB factQGRBLUS7L3XX («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.MADPsiSpace)))
theorem factXE4ZQQBDSFEE : TotallyDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogicVXPYTCAQVOBL _ _ _ factW6RMKZFPSE6Z fact63LWVASLQBGP (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem factCT5FDVTGKDIV : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic2ONNXVYZFURY _ _ factXE4ZQQBDSFEE (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem factZTMC4S6AU5B3 : ZeroDimensionalSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogicVSDGXN4GWEPC _ _ _ factBIKBFRTOPS3S factQGRBLUS7L3XX («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (TopologyByExample.MADPsiSpace)))
theorem factPSVUDHXHW45M : TotallySeparatedSpace (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogicILAKSUV5ZV37 _ _ _ factZTMC4S6AU5B3 fact34ZVGHV3GE55 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (TopologyByExample.MADPsiSpace))))
theorem factCZRSGHU2L2IJ : T25Space (OnePoint (TopologyByExample.MADPsiSpace)) :=
  propLogic4NZA7YELCZNG _ _ _ factSGNP5HQ7HSOB factQGRBLUS7L3XX («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.MADPsiSpace)))
theorem factDQGBABI4Q4J5 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.arcConnectedSpace
theorem factXR5TPG7PLQK3 : CompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact6PC2AAVTLMJT : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogicFMFBO3QBI4TO _ _ factOQNHV74VZXWI («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact44OTY7Y7ERAZ : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.stronglyConnectedSpace
theorem factKFTV7PIFLRWS : PreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogicOVQ5B3QYRHE2 _ _ fact44OTY7Y7ERAZ (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factS3W4ASIJRONL : CountablyCompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2ONNXVYZFURY _ _ factXR5TPG7PLQK3 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factYQHDH3FTOKIV : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2ONNXVYZFURY _ _ factS3W4ASIJRONL (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factM3VR7KGS74TJ : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogicOVQ5B3QYRHE2 _ _ factYQHDH3FTOKIV (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factFUSY42GPMHE6 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogicDA662PRTXB2T _ _ fact4ZQUYVUCD5QB («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factADM22RLTXGTV : T1Space TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic4PMWLDHUWOJX _ _ factGBCCPTZVNZHO («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factKEVJ3IYGYODU : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogicAHLBXSEGHYIE _ _ factCCP7SKSNWEC2 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factSQEOOL5EJQ35 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogicNXLAYIACK4BU _ _ _ factADM22RLTXGTV factKEVJ3IYGYODU (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factQVL22QFGBQMP : ¬(LocallyPathConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogicAHLBXSEGHYIE _ _ factWBE63HWBBZ4I («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factMZWSERMULTY7 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogicHSOW4744KAQM _ _ factQVL22QFGBQMP (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factFV6JP5PN3QEH : LocallyConnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone := TopologyByExample.OpcHewittCondensedBernsteinCone.locallyConnectedSpace
theorem factS7MJ7MRXJ4V7 : ¬(NormalSpace TopologyByExample.OpcHewittCondensedBernsteinCone) :=
  propLogicE2H5SYUSYDSF _ _ _ _ factGBCCPTZVNZHO factWVZRYSZ4BIKY («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem factPBEGIIZBXRGX : ParacompactSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2ONNXVYZFURY _ _ factXR5TPG7PLQK3 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factGLQOUNN2DU3U : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic2ONNXVYZFURY _ _ factDQGBABI4Q4J5 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factEH3W5WUBAYTW : T0Space TopologyByExample.OpcHewittCondensedBernsteinCone :=
  propLogic4PMWLDHUWOJX _ _ fact7QS3OKBMCITP («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact3IXVBAFLWUC4 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittCondensedComb := TopologyByExample.OpcHewittCondensedComb.arcConnectedSpace
theorem factNYD4CJCYWZ2S : CompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittCondensedComb)))
theorem factQRFGNFB2VYDO : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogicFMFBO3QBI4TO _ _ factJFOFG27TNI5J («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact2WEKR3B3JTW2 : ¬(CompletelyRegularSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogicAHLBXSEGHYIE _ _ factGD5UQDPXPAH3 («conditional_rule.one-point-compactification-completely-regular» (X := (TopologyByExample.HewittCondensedComb)))
theorem factATP3RVXAHP63 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittCondensedComb := TopologyByExample.OpcHewittCondensedComb.stronglyConnectedSpace
theorem factR5KOSGMGTXWM : PreconnectedSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogicOVQ5B3QYRHE2 _ _ factATP3RVXAHP63 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem factBISNQOPODMMO : CountablyCompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic2ONNXVYZFURY _ _ factNYD4CJCYWZ2S (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem factGFWBMUZUAHUT : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic2ONNXVYZFURY _ _ factBISNQOPODMMO (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem factMX4UQPL36MHP : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogicOVQ5B3QYRHE2 _ _ factGFWBMUZUAHUT (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem fact4P6WM4SYFKDN : ¬(DiscreteTopology TopologyByExample.OpcHewittCondensedComb) :=
  propLogicAHLBXSEGHYIE _ _ factBPT245XDMLKX («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.HewittCondensedComb)))
theorem factAA2FLWZRJZTP : ¬(LocallyConnectedSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogicAHLBXSEGHYIE _ _ factYULHUOML2MJP («conditional_rule.one-point-compactification-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem factST73UKKNP3TQ : ¬(LocallyPathConnectedSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogicAHLBXSEGHYIE _ _ factNHRDNM4BGFED («conditional_rule.one-point-compactification-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem factVME46TZWVYQL : ¬(NormalSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogicE2H5SYUSYDSF _ _ _ _ fact62EFDFZ6FEGK factIYLGXSPXUQJV («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem factNUS6E2FPZ6WV : ParacompactSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic2ONNXVYZFURY _ _ factNYD4CJCYWZ2S (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem factAJW6G5NWG72R : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittCondensedComb :=
  propLogic2ONNXVYZFURY _ _ fact3IXVBAFLWUC4 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittCondensedComb)))
theorem factV4VHCL6RWUF5 : ¬(PerfectlyNormalSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogicAHLBXSEGHYIE _ _ factG5FI2F4XXMGZ («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem factVBQJDLLDUJVU : ¬(RegularSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogicE2H5SYUSYDSF _ _ _ _ fact62EFDFZ6FEGK factIYLGXSPXUQJV («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.HewittCondensedComb)))
theorem factTHPMJMI5XKVN : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogicAHLBXSEGHYIE _ _ fact4YZOPDJZ47V2 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem factYNVUL54RY4DB : ¬(ZeroDimensionalSpace TopologyByExample.OpcHewittCondensedComb) :=
  propLogicAHLBXSEGHYIE _ _ factCYEM4F5DQWJD («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact56HGCSGZMQD3 : TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.arcConnectedSpace
theorem factXBIXE2IY5SMZ : CompactSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factSJGCWXLWUZFY : ¬(T2Space TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicIBBLHP4BUOTA _ _ _ factARLC4XJ7HXTX («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factY5LSY7UEYVA7 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicHSOW4744KAQM _ _ factSJGCWXLWUZFY (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact7QC6GCAPTNXG : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicHSOW4744KAQM _ _ factY5LSY7UEYVA7 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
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
theorem factHC6DP46DN2CU : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle) := TopologyByExample.OpcHewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem factPKCC67MQD6F3 : LocallyPathConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle := TopologyByExample.OpcHewittStarDoubledCircle.locallyPathConnectedSpace
theorem factPNSAAS4SJ4IN : LocallyConnectedSpace TopologyByExample.OpcHewittStarDoubledCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factPKCC67MQD6F3 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpcHewittStarDoubledCircle)))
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
  propLogicAHLBXSEGHYIE _ _ factALMYC5SY7CKD («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factS2MELB6XEP2J : ¬(TotallySeparatedSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicAHLBXSEGHYIE _ _ factFVM7TB2EEGGE («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factEZEYO4DDBFHR : ¬(ZeroDimensionalSpace TopologyByExample.OpcHewittStarDoubledCircle) :=
  propLogicAHLBXSEGHYIE _ _ factE32GC6Z66HCP («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factZNDY2NPHFTEG : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.OpcHewittTelophase) := TopologyByExample.OpcHewittTelophase.not_arcConnectedSpace
theorem factHBZX4XDCXRUY : CompactSpace TopologyByExample.OpcHewittTelophase :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.HewittTelophase)))
theorem factWLMESVIRDUXD : ¬(T2Space TopologyByExample.OpcHewittTelophase) :=
  propLogicIBBLHP4BUOTA _ _ _ factPXHUHAVVQO3K («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.HewittTelophase)))
theorem factA5E7Z5KZHYJ5 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OpcHewittTelophase) :=
  propLogicHSOW4744KAQM _ _ factWLMESVIRDUXD (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.OpcHewittTelophase)))
theorem factWPF7NZTWW72S : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpcHewittTelophase) :=
  propLogicHSOW4744KAQM _ _ factA5E7Z5KZHYJ5 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpcHewittTelophase)))
theorem factOVYZHSS4V6HF : ¬(CompletelyNormalSpace TopologyByExample.OpcHewittTelophase) :=
  propLogicFMFBO3QBI4TO _ _ factPTH5CULAEP53 («conditional_rule.one-point-compactification-not-completely-normal» (X := (TopologyByExample.HewittTelophase)))
theorem factAPVM3WMAIFDC : ¬(CompletelyRegularSpace TopologyByExample.OpcHewittTelophase) :=
  propLogicAHLBXSEGHYIE _ _ factDYACUJZKQS4P («conditional_rule.one-point-compactification-completely-regular» (X := (TopologyByExample.HewittTelophase)))
theorem factAM3AEGGGWIM2 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OpcHewittTelophase := TopologyByExample.OpcHewittTelophase.stronglyConnectedSpace
theorem factR2TEWFT4KCMQ : PreconnectedSpace TopologyByExample.OpcHewittTelophase :=
  propLogicOVQ5B3QYRHE2 _ _ factAM3AEGGGWIM2 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OpcHewittTelophase)))
theorem factA4V6O7SFHIAA : CountablyCompactSpace TopologyByExample.OpcHewittTelophase :=
  propLogic2ONNXVYZFURY _ _ factHBZX4XDCXRUY (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpcHewittTelophase)))
theorem factICQBTLWBZ376 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpcHewittTelophase :=
  propLogic2ONNXVYZFURY _ _ factA4V6O7SFHIAA (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OpcHewittTelophase)))
theorem factULZ4OBKSGBKK : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OpcHewittTelophase :=
  propLogicOVQ5B3QYRHE2 _ _ factICQBTLWBZ376 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpcHewittTelophase)))
theorem factWTCBACXRQDJD : ¬(DiscreteTopology TopologyByExample.OpcHewittTelophase) :=
  propLogicAHLBXSEGHYIE _ _ factNDXOHKQY5FO2 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.HewittTelophase)))
theorem factYUR3JCYZKEIX : ¬(T25Space TopologyByExample.OpcHewittTelophase) :=
  propLogicIBBLHP4BUOTA _ _ _ factPXHUHAVVQO3K («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.HewittTelophase)))
theorem factHIPM7KVI5THR : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OpcHewittTelophase) :=
  propLogicHSOW4744KAQM _ _ factYUR3JCYZKEIX (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.OpcHewittTelophase)))
theorem factYIPQVO3AROI5 : TopologyByExample.HasClosedPoint TopologyByExample.OpcHewittTelophase :=
  propLogicDA662PRTXB2T _ _ factQDAO4GVISSCO («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.HewittTelophase)))
theorem factZBBJ4GQLIEVU : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpcHewittTelophase := TopologyByExample.OpcHewittTelophase.locallyArcConnectedSpace
theorem fact3HAGEU7BXRBT : LocallyPathConnectedSpace TopologyByExample.OpcHewittTelophase :=
  propLogic2ONNXVYZFURY _ _ factZBBJ4GQLIEVU (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpcHewittTelophase)))
theorem fact2SBVQCE2E37A : LocallyConnectedSpace TopologyByExample.OpcHewittTelophase :=
  propLogicOVQ5B3QYRHE2 _ _ fact3HAGEU7BXRBT (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OpcHewittTelophase)))
theorem factEUQCH2YDV625 : ¬(NormalSpace TopologyByExample.OpcHewittTelophase) :=
  propLogic7JJN2B25DNN5 _ _ _ _ fact56SOLZ2YDOKR factPXHUHAVVQO3K («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.HewittTelophase)))
theorem factAEJ2EJHOJ43K : ParacompactSpace TopologyByExample.OpcHewittTelophase :=
  propLogic2ONNXVYZFURY _ _ factHBZX4XDCXRUY (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.OpcHewittTelophase)))
theorem factULORARFPOEC7 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpcHewittTelophase :=
  propLogicVXPYTCAQVOBL _ _ _ factR2TEWFT4KCMQ fact3HAGEU7BXRBT (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.OpcHewittTelophase)))
theorem factT5IKUVUYG2ZS : ¬(PerfectlyNormalSpace TopologyByExample.OpcHewittTelophase) :=
  propLogicAHLBXSEGHYIE _ _ factMDR63VVVFZIJ («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact7FSRVTNSLPUW : ¬(RegularSpace TopologyByExample.OpcHewittTelophase) :=
  propLogicAHLBXSEGHYIE _ _ fact36HXMJ5KOVWS («conditional_rule.one-point-compactification-regular» (X := (TopologyByExample.HewittTelophase)))
theorem factPLENAK2PMUWY : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpcHewittTelophase) :=
  propLogicNKU4AAMQSKQG _ _ factR6PARTZAAPGG («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.HewittTelophase)))
theorem factPGSHXGFNHWMD : T0Space TopologyByExample.OpcHewittTelophase :=
  propLogic4PMWLDHUWOJX _ _ factVO4YH4ZPAHLM («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.HewittTelophase)))
theorem factI6AOYAHOGP6H : T1Space TopologyByExample.OpcHewittTelophase :=
  propLogic4PMWLDHUWOJX _ _ fact56SOLZ2YDOKR («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.HewittTelophase)))
theorem fact42YAVRLJYXG3 : ¬(TotallyDisconnectedSpace TopologyByExample.OpcHewittTelophase) :=
  propLogicAHLBXSEGHYIE _ _ factMOWSCYPNJFM4 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.HewittTelophase)))
theorem factYU3UG7FSESR6 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpcHewittTelophase) :=
  propLogicAHLBXSEGHYIE _ _ factO4JMXT22PTOL («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.HewittTelophase)))
theorem factCNMDB2MBQVKP : ¬(TotallySeparatedSpace TopologyByExample.OpcHewittTelophase) :=
  propLogicAHLBXSEGHYIE _ _ factVHUOYFS43G67 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.HewittTelophase)))
theorem factQJVOPJXZM2EO : ¬(ZeroDimensionalSpace TopologyByExample.OpcHewittTelophase) :=
  propLogicAHLBXSEGHYIE _ _ factA2KBGE4ZMVTG («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.HewittTelophase)))
theorem factZSGIJLDOI3WY : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
theorem factQ5P72ETTEVJO : ¬(TopologyByExample.HasIsolatedPoint (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionWEWKWKWNBVGI : Nonempty (OnePoint ℚ) := by
  have h4913 : Nonempty (OnePoint ℚ) := inferInstance
  exact h4913
theorem factAK4LW7V37WVM : ¬(Subsingleton (OnePoint ℚ)) :=
  have _h4914 : Nonempty (OnePoint ℚ) := conditionWEWKWKWNBVGI
  propLogicBTI3WTX5LYSO _ _ factQ5P72ETTEVJO (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (OnePoint ℚ)))
theorem factD5BGKVVWLS7N : ¬(TopologyByExample.ArcConnectedSpace (OnePoint ℚ)) :=
  propLogicNXLAYIACK4BU _ _ _ factZSGIJLDOI3WY factAK4LW7V37WVM (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (OnePoint ℚ)))
theorem factWMPNRVXQ2UIL : CompactSpace (OnePoint ℚ) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
theorem factQ2IVBOZXM2NC : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
theorem factV3VUNYLN47LE : ¬(TopologicalSpace.MetrizableSpace (OnePoint ℚ)) :=
  propLogicBTI3WTX5LYSO _ _ factQ2IVBOZXM2NC (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (OnePoint ℚ)))
theorem factZW54QZMHJGIG : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint ℚ)) :=
  propLogicHSOW4744KAQM _ _ factV3VUNYLN47LE (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (OnePoint ℚ)))
theorem fact4H27NW7CKQTJ : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem factSBGRYH22XIHE : T2Space ℚ :=
  propLogic2ONNXVYZFURY _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact4SCEPGJRVRKA : T1Space ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ factSBGRYH22XIHE (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem factRVAMTTVJRMPG : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem factXMZLZ2ZZFXI5 : ¬(NormalSpace (OnePoint ℚ)) :=
  propLogicE2H5SYUSYDSF _ _ _ _ fact4SCEPGJRVRKA factRVAMTTVJRMPG («conditional_rule.one-point-compactification-normal» (X := (ℚ)))
theorem factVMKVB2EH3LUA : ¬(CompletelyNormalSpace (OnePoint ℚ)) :=
  propLogicHSOW4744KAQM _ _ factXMZLZ2ZZFXI5 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (OnePoint ℚ)))
theorem factUCDDBYFFBYJL : ¬(CompletelyRegularSpace (OnePoint ℚ)) :=
  propLogicE2H5SYUSYDSF _ _ _ _ fact4SCEPGJRVRKA factRVAMTTVJRMPG («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℚ)))
theorem factSBKHFRU2EWEM : TopologyByExample.StronglyConnectedSpace (OnePoint ℚ) := TopologyByExample.OpcRationals.stronglyConnectedSpace
theorem factL4KHUVUIYYSE : PreconnectedSpace (OnePoint ℚ) :=
  propLogicOVQ5B3QYRHE2 _ _ factSBKHFRU2EWEM (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (OnePoint ℚ)))
theorem factNXIRME2H4Y75 : T1Space (OnePoint ℚ) :=
  propLogicKYWSBY647C7G _ _ fact4SCEPGJRVRKA («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
theorem fact5GTMAQFRJJXD : TopologyByExample.MetacompactSpace (OnePoint ℚ) :=
  propLogicB6XQEAJICZUX _ _ _ factZSGIJLDOI3WY factNXIRME2H4Y75 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (OnePoint ℚ)))
theorem fact7W3H77RFIPED : TopologyByExample.CountablyMetacompactSpace (OnePoint ℚ) :=
  propLogicOVQ5B3QYRHE2 _ _ fact5GTMAQFRJJXD (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (OnePoint ℚ)))
theorem factTHHTKWQCMWS4 : ¬(CompactSpace ℚ) :=
  propLogicHSOW4744KAQM _ _ factRVAMTTVJRMPG (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem factPKIYVO6ML3D5 : ¬(DiscreteTopology (OnePoint ℚ)) :=
  propLogicAHLBXSEGHYIE _ _ factTHHTKWQCMWS4 («conditional_rule.one-point-compactification-not-discrete» (X := (ℚ)))
theorem factMHBUC2ESNGYW : ¬(T25Space (OnePoint ℚ)) :=
  propLogic5Q76PBUOZFX5 _ _ _ factRVAMTTVJRMPG («conditional_rule.one-point-compactification-urysohn» (X := (ℚ)))
theorem factLWGLHA77NVY5 : ¬(TopologyByExample.FunctionallyHausdorffSpace (OnePoint ℚ)) :=
  propLogicHSOW4744KAQM _ _ factMHBUC2ESNGYW (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (OnePoint ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAP6WOTVCTF3J : Nonempty ℚ := by
  have h4951 : Nonempty ℚ := inferInstance
  exact h4951
theorem factYB4NEOV3YXGC : TopologyByExample.HasClosedPoint ℚ :=
  have _h4952 : Nonempty ℚ := conditionAP6WOTVCTF3J
  propLogicOVQ5B3QYRHE2 _ _ fact4SCEPGJRVRKA (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℚ)))
theorem factTCWSNJLJGEI4 : TopologyByExample.HasClosedPoint (OnePoint ℚ) :=
  propLogicQM2ZADIZB74N _ _ factYB4NEOV3YXGC («conditional_rule.one-point-compactification-has-closed-point» (X := (ℚ)))
theorem factPTULVT4EMLJ2 : Countable ℚ := inferInstance
theorem factT575B5UAXTUT : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact6IHJRHSCIEXM : CompletelyRegularSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ factT575B5UAXTUT (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
theorem factW3XJIAIIZI3E : ZeroDimensionalSpace ℚ :=
  propLogicIRMZMUXRMMDI _ _ _ factPTULVT4EMLJ2 fact6IHJRHSCIEXM (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem factHV5EBVTKVIGZ : FirstCountableTopology ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem factCZGV3FIIUJKG : SecondCountableTopology ℚ :=
  propLogicVXPYTCAQVOBL _ _ _ factPTULVT4EMLJ2 factHV5EBVTKVIGZ (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem factYAU5NRCHBRT6 : TopologyByExample.EmbeddableInRealLine ℚ :=
  propLogic2LR5MIIPGYPF _ _ _ _ factW3XJIAIIZI3E factCZGV3FIIUJKG fact4SCEPGJRVRKA (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (ℚ)))
theorem factLABVRFW3XL5J : TopologyByExample.TotallyPathDisconnectedSpace ℚ :=
  propLogicVXPYTCAQVOBL _ _ _ factPTULVT4EMLJ2 fact4SCEPGJRVRKA (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℚ)))
theorem factG4CLUETZA2GG : TotallyDisconnectedSpace ℚ :=
  propLogicB6XQEAJICZUX _ _ _ factYAU5NRCHBRT6 factLABVRFW3XL5J (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (ℚ)))
theorem factFWOF2MWY32EA : TopologyByExample.HasDispersionPoint (OnePoint ℚ) :=
  propLogic6ZNVR5L35SKU _ _ _ factL4KHUVUIYYSE factG4CLUETZA2GG («conditional_rule.one-point-compactification-dispersion-point» (X := (ℚ)))
theorem factQTCE2NQXE2NR : Cardinal.mk ℚ < Cardinal.continuum :=
  propLogicOVQ5B3QYRHE2 _ _ factPTULVT4EMLJ2 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℚ)))
theorem fact2YZ2OCMPAORA : ¬(DiscreteTopology ℚ) :=
  propLogicHSOW4744KAQM _ _ factRVAMTTVJRMPG (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem factRUKUKYP6XURA : ¬(TopologyByExample.LocallyArcConnectedSpace ℚ) :=
  propLogicCEAWPNL42FWE _ _ _ factQTCE2NQXE2NR fact2YZ2OCMPAORA (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℚ)) (h2 := h2))
theorem factIIU5UKPCAPFT : ¬(LocallyPathConnectedSpace ℚ) :=
  propLogic7P4VMALEVM6E _ _ _ factSBGRYH22XIHE factRUKUKYP6XURA (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (ℚ)))
theorem factVY6JXFRQBYKV : ¬(LocallyPathConnectedSpace (OnePoint ℚ)) :=
  propLogicFMFBO3QBI4TO _ _ factIIU5UKPCAPFT («conditional_rule.one-point-compactification-locally-path-connected» (X := (ℚ)))
theorem factIAADNJPP45S6 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint ℚ)) :=
  propLogicHSOW4744KAQM _ _ factVY6JXFRQBYKV (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint ℚ)))
theorem factLHNDMJ4TZGKV : ¬(LocallyCompactSpace ℚ) :=
  propLogicHSOW4744KAQM _ _ factRVAMTTVJRMPG (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem factWFSVJVDHXO6M : ¬(AlexandrovDiscrete ℚ) :=
  propLogicHSOW4744KAQM _ _ factLHNDMJ4TZGKV (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem factVIZ4LUZ36OJC : ¬(LocallyConnectedSpace ℚ) :=
  propLogic4UB2S7LKD7V7 _ _ _ factW3XJIAIIZI3E factWFSVJVDHXO6M (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℚ)))
theorem factW56LY75WYGAO : ¬(LocallyConnectedSpace (OnePoint ℚ)) :=
  propLogicFMFBO3QBI4TO _ _ factVIZ4LUZ36OJC («conditional_rule.one-point-compactification-locally-connected» (X := (ℚ)))
theorem factWG44WTTP7XQ7 : ParacompactSpace (OnePoint ℚ) :=
  propLogic2ONNXVYZFURY _ _ factWMPNRVXQ2UIL (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint ℚ)))
theorem factHKM7YLVAN65S : ¬(TopologyByExample.UltraconnectedSpace (OnePoint ℚ)) :=
  propLogicBTI3WTX5LYSO _ _ factXMZLZ2ZZFXI5 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (OnePoint ℚ)))
theorem factKNLCOA3ZUBGU : ¬(TopologyByExample.PathPreconnectedSpace (OnePoint ℚ)) :=
  propLogic5NEPUCZMB6JA _ _ _ _ factFWOF2MWY32EA factVY6JXFRQBYKV factHKM7YLVAN65S (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (OnePoint ℚ)) (h3 := h3))
theorem factZ5O3LU6WC3UR : ¬(PerfectlyNormalSpace (OnePoint ℚ)) :=
  propLogicBTI3WTX5LYSO _ _ factVMKVB2EH3LUA (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (OnePoint ℚ)))
theorem factOSSS7MYD3AH6 : ¬(TopologyByExample.SemiregularSpace (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_semiregularSpace
theorem factWDEALURJP4GS : ¬(RegularSpace (OnePoint ℚ)) :=
  propLogicHSOW4744KAQM _ _ factOSSS7MYD3AH6 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (OnePoint ℚ)))
theorem factFBRNOJCSJBAO : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
theorem factWFXX2MMMQ72U : ¬(TopologyByExample.ScatteredSpace ℚ) :=
  propLogic6WHBTTNKKPNE _ _ _ factFBRNOJCSJBAO factT575B5UAXTUT (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℚ)) (h2 := h2))
theorem factF3HXGRKDERSG : ¬(TopologyByExample.ScatteredSpace (OnePoint ℚ)) :=
  propLogic65OWCPMFE6TS _ _ factWFXX2MMMQ72U («conditional_rule.one-point-compactification-scattered» (X := (ℚ)))
theorem factIOM4M4HLG6WU : T0Space ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ fact4SCEPGJRVRKA (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem factD4M6I247HR47 : T0Space (OnePoint ℚ) :=
  propLogicKYWSBY647C7G _ _ factIOM4M4HLG6WU («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
theorem factKFYERT5SGVZQ : ¬(T2Space (OnePoint ℚ)) :=
  propLogicBG5G355GBDRN _ _ _ factRVAMTTVJRMPG («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
theorem fact5VGFXSOW6OJR : ¬(TotallyDisconnectedSpace (OnePoint ℚ)) :=
  propLogic35ABAMOZBBM3 _ _ _ factL4KHUVUIYYSE factPKIYVO6ML3D5 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (OnePoint ℚ)))
theorem fact2THOIRKBVNFV : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint ℚ) :=
  propLogicVXPYTCAQVOBL _ _ _ factZSGIJLDOI3WY factNXIRME2H4Y75 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint ℚ)))
theorem factWO5ZEIV7FR66 : ¬(TotallySeparatedSpace (OnePoint ℚ)) :=
  propLogicBTI3WTX5LYSO _ _ factKFYERT5SGVZQ (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (OnePoint ℚ)))
theorem factDH4J5Y4I45TH : ¬(ZeroDimensionalSpace (OnePoint ℚ)) :=
  propLogicBTI3WTX5LYSO _ _ factUCDDBYFFBYJL (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint ℚ)))
theorem factUPNBAUJPE5GX : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic7BYTRWUDA7SZ _ _ _ factCV4QYQO7AOOV factTHSDRH3T5T7S («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factO7JJZ3XPQL7E : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h5022 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact52NS2U4UKFYO : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factDJJVGK5RSOEG : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factNPVAA3ROHG5L : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogic4PMWLDHUWOJX _ _ fact2XXSTUQYTEVW («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem fact7CR4VNNBIJZ4 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factYFBDFWXDATYM : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factQ6HATCS53JSU : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ConeLexicographicSquare))) :=
  have _h5035 : Nonempty TopologyByExample.ConeLexicographicSquare := conditionNZYWXCMMEWBN
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.ConeLexicographicSquare)))
theorem factL4PQQEQLT2KQ : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogicIQ732YAP4WTM _ _ _ factL2SAAJSSR3LO factYVUZ5O7AN36V («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem factYRUFEJ2OUWEH : PreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem factQ7LAKAKWPFQF : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-has-closed-point» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem factU4POIOTEMAGH : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogicWL2SIPML2LQS _ _ _ fact6OOYN7NQNEU4 factL4PQQEQLT2KQ («conditional_rule.open-extension-locally-arc-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem factZY4TRWMK3ZFM : LocallyConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogicKYWSBY647C7G _ _ factQXA2FCE7ZUUL («conditional_rule.open-extension-locally-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem factO6C3KJJTWU34 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogicKYWSBY647C7G _ _ factOWDNCJIKDRGC («conditional_rule.open-extension-locally-path-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem factUVX3DROI3RXB : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem factKZGNNN7KTK64 : ¬(T0Space (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))) :=
  propLogic65OWCPMFE6TS _ _ factHRLCGXEYKBLG («conditional_rule.open-extension-t0» (X := (ℕ → (TopologyByExample.InterlockingInterval))))
theorem fact75SGTL6QJ7S4 : ¬(T1Space (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))) :=
  propLogicBTI3WTX5LYSO _ _ factKZGNNN7KTK64 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenExtension (ℕ → (TopologyByExample.InterlockingInterval)))))
theorem factK74EUVHLGSTQ : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicIQ732YAP4WTM _ _ _ factJGBWZRKHOPI6 factI7TWJLA4QK73 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact6TAWUS3WPOPZ : CompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (ℝ × WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionJCYLIS7KRQ3U : Nonempty (ℝ × WithTopology Bool ⊤) := by
  have h5061 : Nonempty ℝ := conditionAS4LBJNNV7EO
  let : Nonempty ℝ := h5061
  have h5062 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  let : Nonempty (WithTopology Bool ⊤) := h5062
  have h5060 : Nonempty (ℝ × WithTopology Bool ⊤) := inferInstance
  exact h5060
theorem factF6OV4MVVOYAR : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h5063 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-metrizable» (X := (ℝ × WithTopology Bool ⊤)))
theorem factIBKUL4KPL6BY : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h5066 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem factBT4J7OVYRDHB : PreconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem factTC6WVOOSOOWI : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-paracompact» (X := (ℝ × WithTopology Bool ⊤)))
theorem factGITGRD7VZZDP : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicOVQ5B3QYRHE2 _ _ factTC6WVOOSOOWI (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))))
theorem fact7M2SEZWENDZL : ¬(DiscreteTopology (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h5075 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (ℝ × WithTopology Bool ⊤)))
theorem factACLWDRZBPRRR : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h5078 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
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
  have _h5093 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (ℝ × WithTopology Bool ⊤)))
theorem factMTSACYRWGUVM : NormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem factOGJHI5LUFZQ4 : ParacompactSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-paracompact» (X := (ℝ × WithTopology Bool ⊤)))
theorem factNYAUEMBO3SV3 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem factREQVBPGS3ZMU : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h5102 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-perfectly-normal» (X := (ℝ × WithTopology Bool ⊤)))
theorem factHIXDU2TYFL3J : ¬(RegularSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h5105 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact4XJ6JRN3MWA5 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic65OWCPMFE6TS _ _ factOG5B6N4W6UW6 («conditional_rule.open-extension-scattered» (X := (ℝ × WithTopology Bool ⊤)))
theorem factWAEEW33MZSQC : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-strongly-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem factYYVBYW7UFPNA : ¬(T0Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  propLogic65OWCPMFE6TS _ _ fact7XHI76OIPEEC («conditional_rule.open-extension-t0» (X := (ℝ × WithTopology Bool ⊤)))
theorem factXIQ23CZPM36Z : ¬(T1Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h5114 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (ℝ × WithTopology Bool ⊤)))
theorem factFJ375E6YJ5OC : ¬(T2Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h5117 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (ℝ × WithTopology Bool ⊤)))
theorem factUQAXQ6GMYLVD : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h5120 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem factWAFNGCRYJY43 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h5123 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem factK557QXL2DU2U : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h5126 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-separated» (X := (ℝ × WithTopology Bool ⊤)))
theorem factKTY577JUTP7T : ¬(T25Space (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h5129 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-urysohn» (X := (ℝ × WithTopology Bool ⊤)))
theorem factMWKYQ7U7YIOB : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (ℝ × WithTopology Bool ⊤))) :=
  have _h5132 : Nonempty (ℝ × WithTopology Bool ⊤) := conditionJCYLIS7KRQ3U
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (ℝ × WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionG2PSH342MNIW : Nontrivial TopologyByExample.HewittStarDoubledCircle := by
  have h5135 : Nontrivial TopologyByExample.HewittStarDoubledCircle := inferInstance
  exact h5135
theorem factO2RMWZN7A2WC : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  have _h5136 : Nontrivial TopologyByExample.HewittStarDoubledCircle := conditionG2PSH342MNIW
  propLogicDA662PRTXB2T _ _ factNL4TDLB6RL2J («conditional_rule.open-extension-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factL4WW66ANEAM7 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h5139 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factUCWBURZHJ7VC : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogicNKU4AAMQSKQG _ _ factBRDLAIWKLV5S («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factOSH254PYVYZK : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h5144 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factP5FLCBQWF2XF : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factNWTV7CS5GUHP : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factTFDFDCUURJ2T : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogicOVQ5B3QYRHE2 _ _ factNWTV7CS5GUHP (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))))
theorem fact3CSI6LDXWYY6 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h5153 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact27QQJHG5OTOL : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h5156 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factJNPUMG4UREGC : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factPWXXYFSLAQZI : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogicG455BV54XJ3S _ _ factDLPN63NDFYKJ («conditional_rule.open-extension-dispersion-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factM7WXYKHTWCXZ : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogicI3DQJTH56BIC _ _ _ factFOWXLNDCGNAR («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factOMEEGDTJXIXU : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic4PMWLDHUWOJX _ _ fact4FI6PUFAZBA5 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factVIHHJP3EOZM6 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic4PMWLDHUWOJX _ _ factEMNOGZAP27ES («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factMVYPA4OGHRGA : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h5169 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact2RNBJF4HG43I : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factMYGNAFO7LPQE : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact5GVSKWDX6LAE : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h5176 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact2AXFK3CADKIF : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h5179 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact5GWE2RIE5UXL : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogicNKU4AAMQSKQG _ _ factUL2M7RPVBJXE («conditional_rule.open-extension-scattered» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factDYRTH5RBTPAD : T0Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic4PMWLDHUWOJX _ _ fact5SFP4NOKHBJ7 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factACUO7XOL7DO5 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h5186 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact3C6CJCQOGPBT : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h5189 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factKF6EPJC6GLZ3 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h5192 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factU7AYDTT5KS4Y : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h5195 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factXHKX6CTKGQND : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h5198 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem factF6SYJSEK6YXI : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h5201 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact6I4NP4SFJLUE : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h5204 : Nonempty TopologyByExample.HewittStarDoubledCircle := conditionIXJ4MAOIULJ6
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact2JLSYHUCS57F : Countable (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogicKYWSBY647C7G _ _ fact7ZPYWRBO3O65 («conditional_rule.open-extension-countable» (X := (WithTopology Bool ⊤)))
theorem factBHH6ZQKYOQGN : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h5211 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (WithTopology Bool ⊤)))
theorem fact3YCQRHOGEEN6 : ¬(Subsingleton (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogicBTI3WTX5LYSO _ _ factBHH6ZQKYOQGN (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem factYSG6GWBFW22N : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogicNXLAYIACK4BU _ _ _ fact2JLSYHUCS57F fact3YCQRHOGEEN6 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem factFB65TI3IKIGU : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h5216 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-metrizable» (X := (WithTopology Bool ⊤)))
theorem factC4YI5LHAO5EN : CompletelyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogicKYWSBY647C7G _ _ fact5LSOVOTZAMJQ («conditional_rule.open-extension-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact4ZKFRTJS4CWW : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h5221 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact5CXR5IT3EW5G : PreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (WithTopology Bool ⊤)))
theorem fact5CNQYB3QPKXF : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem factQFZB2PSK4F5W : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogicOVQ5B3QYRHE2 _ _ fact5CNQYB3QPKXF (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (WithTopology Bool ⊤))))
theorem factUXMFZ2QWLGRW : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h5230 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (WithTopology Bool ⊤)))
theorem factSSODG4VQY72M : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-has-closed-point» (X := (WithTopology Bool ⊤)))
theorem factG3PSNJ4XG6GV : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogicDTGWMEEG6FMV _ _ _ factMGJ3BVRIXOGX («conditional_rule.open-extension-locally-arc-connected» (X := (WithTopology Bool ⊤)))
theorem factT52CMKTQCSGQ : LocallyConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogicKYWSBY647C7G _ _ factWWYOF46D2PC2 («conditional_rule.open-extension-locally-connected» (X := (WithTopology Bool ⊤)))
theorem factPN63K6AL3ZYC : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogicKYWSBY647C7G _ _ factBJR7HKO5YGIG («conditional_rule.open-extension-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem factPVA6YI2CM4TK : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h5241 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (WithTopology Bool ⊤)))
theorem factKDEIOTGYF4IK : NormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-normal» (X := (WithTopology Bool ⊤)))
theorem factBMLNUWXW7EBX : ParacompactSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-paracompact» (X := (WithTopology Bool ⊤)))
theorem factDKVMT5722BII : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (WithTopology Bool ⊤)))
theorem factJJ7C7ZTJANCP : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h5250 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem factJIC3TSKBGOB3 : ¬(RegularSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h5253 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-regular» (X := (WithTopology Bool ⊤)))
theorem factFMURDGAYNBJW : ¬(T0Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  propLogic65OWCPMFE6TS _ _ factKCJH4DMAGQGF («conditional_rule.open-extension-t0» (X := (WithTopology Bool ⊤)))
theorem factFPYWYTGXR3KA : ¬(T1Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h5258 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (WithTopology Bool ⊤)))
theorem factRVOR6CUAWOX5 : ¬(T2Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h5261 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (WithTopology Bool ⊤)))
theorem factAHTCTL5KVQ5X : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h5264 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-disconnected» (X := (WithTopology Bool ⊤)))
theorem factHRBCXXW5VJBI : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h5267 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (WithTopology Bool ⊤)))
theorem factYJ5CWFFGS2LH : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h5270 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-separated» (X := (WithTopology Bool ⊤)))
theorem fact54T57IS3HKPF : ¬(T25Space (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h5273 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-urysohn» (X := (WithTopology Bool ⊤)))
theorem fact52NEIKW6FGTS : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithTopology Bool ⊤))) :=
  have _h5276 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact53IPV5IICVHR : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic7BYTRWUDA7SZ _ _ _ factNBJRXMM5O2WI fact4GEHB75DHRAQ («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition2W7MWVJC2SCL : Nonempty TopologyByExample.InterlockingInterval := by
  have h5281 : Nonempty TopologyByExample.InterlockingInterval := inferInstance
  exact h5281
theorem factZKMKZOWAHQPT : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h5282 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.InterlockingInterval)))
theorem factI4AYAZ4RRGM5 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogicNKU4AAMQSKQG _ _ factCLYB6XDAPXZX («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem factNZUJ5DQGAFUJ : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h5287 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem factYWJCW67HQSBC : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact4JL5NJHFRCXQ : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem factBIKDMHBENYQB : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogicOVQ5B3QYRHE2 _ _ fact4JL5NJHFRCXQ (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))))
theorem factO4JY4DFHY557 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h5296 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.InterlockingInterval)))
theorem factCUBIUT4PTXE5 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h5299 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.InterlockingInterval)))
theorem factSKONOZA25UGS : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.InterlockingInterval)))
theorem factXYL773UJ646D : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogicMO4DHKRNHVHX _ _ _ factRRGLHGSCTZTX fact53IPV5IICVHR («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem factJ5NSPZOA6YZR : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic4PMWLDHUWOJX _ _ factVO62Y7FGG64T («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact4OXLBHW7XQPK : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic4PMWLDHUWOJX _ _ factQDCAKLDNU25I («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem factZ762VHIXG272 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h5310 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.InterlockingInterval)))
theorem factBJ5TKYQ6GDQ7 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact5GVCT422VKBU : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem factYJBU7B55SZWZ : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem factA2KAWILWVYST : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h5319 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem factJJPESZLM3WBO : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h5322 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem factIMSSN72JQGCT : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogicNKU4AAMQSKQG _ _ factUP7V43TDK6BW («conditional_rule.open-extension-scattered» (X := (TopologyByExample.InterlockingInterval)))
theorem fact5EHVIUJNBYQM : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogicNKU4AAMQSKQG _ _ fact7QHJ2ZPBX6AR («conditional_rule.open-extension-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem factMXKM52Q4E2Q2 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h5329 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem factVNGOQEMTL2Z4 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h5332 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem factCTJMNK7WPNPL : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h5335 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem factJWRCQCVVKV3W : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h5338 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact2L5RBCFCZBYU : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h5341 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.InterlockingInterval)))
theorem factSENUNH5OF66O : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h5344 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.InterlockingInterval)))
theorem factYCYNYPQJ3TUD : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h5347 : Nonempty TopologyByExample.InterlockingInterval := condition2W7MWVJC2SCL
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.InterlockingInterval)))
theorem factR4CAEMWKMPMM : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic4PMWLDHUWOJX _ _ factAVJXY74G7WFK («conditional_rule.open-extension-scattered» (X := (TopologyByExample.KhalimskyOmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition4QCFRIPDGE7G : Nonempty TopologyByExample.KhalimskyOmegaOne := by
  have h5354 : Nonempty TopologyByExample.KhalimskyOmegaOne := inferInstance
  exact h5354
theorem factV6H4QUZSZM55 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h5355 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition4QCFRIPDGE7G
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factFT56CGSOHD5O : ¬(Subsingleton (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogicBTI3WTX5LYSO _ _ factV6H4QUZSZM55 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))))
theorem factWIDUQQI7CNA6 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogicPO62FX7M2V75 _ _ _ factR4CAEMWKMPMM factFT56CGSOHD5O (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))))
theorem fact4HW3DJKWBGGT : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factDBBWFJMZYXWJ : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h5362 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition4QCFRIPDGE7G
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factPSMHPONN3ZTO : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogicNKU4AAMQSKQG _ _ fact474OIK6FEDFT («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factT5LM4SJHEO4A : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h5367 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition4QCFRIPDGE7G
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factDRDNHUNS2THK : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factON5LH4RH6Y2T : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factXXGTHTBTL3XT : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogicOVQ5B3QYRHE2 _ _ factON5LH4RH6Y2T (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))))
theorem factOKSB6VGIS2SB : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h5376 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition4QCFRIPDGE7G
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factTA2KD6WGD6I3 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factJV3HIYFW2BQD : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogicI3DQJTH56BIC _ _ _ factS65DFRZGLGXF («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factB2CPYGGMLISQ : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic4PMWLDHUWOJX _ _ factAM24B2GFMI5I («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factCBBGFVZZDXIW : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  propLogicNKU4AAMQSKQG _ _ factQ4HCYWKZJCR5 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factHLIU7663AAMM : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h5387 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition4QCFRIPDGE7G
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factZUM3BLGGWXUJ : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factLUKBGVVHNW65 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factMJKBNTUZBCHQ : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h5394 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition4QCFRIPDGE7G
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factDA5AOXZHIL27 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h5397 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition4QCFRIPDGE7G
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factTNPFJQUSQWDO : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factJRGUGGN36M2E : T0Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) :=
  propLogic4PMWLDHUWOJX _ _ factOUBS2BB7QT3T («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factB37HP5GKYOYB : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h5404 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition4QCFRIPDGE7G
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact5A3NP5RZWUXN : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h5407 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition4QCFRIPDGE7G
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factXXZO334PJUXB : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h5410 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition4QCFRIPDGE7G
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factX6KFGQECKOUT : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h5413 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition4QCFRIPDGE7G
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factOZRJG2TINJ6Z : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h5416 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition4QCFRIPDGE7G
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factW6TAUNMX7OB2 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h5419 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition4QCFRIPDGE7G
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factY2UKYWS5SEHQ : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) :=
  have _h5422 : Nonempty TopologyByExample.KhalimskyOmegaOne := condition4QCFRIPDGE7G
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem factU2K2PWHDQ3JH : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h5425 : Nonempty TopologyByExample.KirchSpace := conditionQ5XKH4GOKUXZ
  propLogicQA3ETDHLA3MO _ _ factI2CFL6YEMK4D («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem factR2X5VUSKP6LY : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KirchSpace)))
theorem factZ4QGTCIESPNK : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem factL35ELPAUWTDD : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogicOVQ5B3QYRHE2 _ _ factZ4QGTCIESPNK (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))))
theorem factOOZTRDWB5EV2 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h5434 : Nonempty TopologyByExample.KirchSpace := conditionQ5XKH4GOKUXZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.KirchSpace)))
theorem factHODILLNKFJZV : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem fact73GLVTAP37KL : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogicI3DQJTH56BIC _ _ _ factKXIFCWRQ5AZD («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem factKKITEVHPD35B : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic4PMWLDHUWOJX _ _ fact2FJSDYNQXFZ7 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem factWWE5FP3JGCL3 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogicNKU4AAMQSKQG _ _ factWCHVW2ZWDZV4 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem factUOD7DTQDRJMM : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem factYELKKUNHYAYV : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem factBN5RGNOJL56T : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogicNKU4AAMQSKQG _ _ factAP24SYHAXXWJ («conditional_rule.open-extension-scattered» (X := (TopologyByExample.KirchSpace)))
theorem factAW5OWWL6NLOH : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem factBGPSQYQLK2CP : T0Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic4PMWLDHUWOJX _ _ factDTFJOFB66WGZ («conditional_rule.open-extension-t0» (X := (TopologyByExample.KirchSpace)))
theorem factNKRUUWSOLH45 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h5455 : Nonempty TopologyByExample.KirchSpace := conditionQ5XKH4GOKUXZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KirchSpace)))
theorem factCKKRJ4LOKXDB : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h5458 : Nonempty TopologyByExample.KirchSpace := conditionQ5XKH4GOKUXZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KirchSpace)))
theorem factXLFAEG7KBM6S : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h5461 : Nonempty TopologyByExample.KirchSpace := conditionQ5XKH4GOKUXZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.KirchSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionWTKNG4VEYC5D : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := by
  have h5464 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h5464
theorem factZW64GZMMDINI : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  have _h5465 : Nontrivial (OnePoint TopologyByExample.OpenLongRay) := conditionWTKNG4VEYC5D
  propLogicDA662PRTXB2T _ _ factWGKSDANLMGOW («conditional_rule.open-extension-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factCHTFM4ZHNBGV : PreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factZ6LK6DNLXGPQ : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factXUB2JZ47RTF3 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicOVQ5B3QYRHE2 _ _ factZ6LK6DNLXGPQ (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))))
theorem fact3BOUZXRNMLFM : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factKRPP35BGL57B : LocallyConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic4PMWLDHUWOJX _ _ factUIGN5N52DQY5 («conditional_rule.open-extension-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factYY3UHI6D3UWS : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogicNKU4AAMQSKQG _ _ factH3NIB7BW3ZA7 («conditional_rule.open-extension-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factDNLPQBDALMTO : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem factXDADY2HL4DNO : TopologyByExample.ArcConnectedSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition622PZUT4HSUW : Nontrivial TopologyByExample.SierpinskiCircle := by
  have h5482 : Nontrivial TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.nontrivial
  exact h5482
theorem factPQAN2BRM3N2D : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.SierpinskiCircle)) :=
  have _h5483 : Nontrivial TopologyByExample.SierpinskiCircle := condition622PZUT4HSUW
  propLogicQM2ZADIZB74N _ _ factXDADY2HL4DNO («conditional_rule.open-extension-arc-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem factP7PSOTEHBPYR : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SierpinskiCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.SierpinskiCircle)))
theorem factN3ZQ3KXU6HAH : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.SierpinskiCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem factGC4O7UVMK7PL : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SierpinskiCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem factQBC67IEE2EKY : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SierpinskiCircle)) :=
  propLogicOVQ5B3QYRHE2 _ _ factGC4O7UVMK7PL (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SierpinskiCircle))))
theorem factZIKOLFQ6X3GH : ¬(T1Space TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_t1Space
theorem factALWZPM4NUORO : ¬(TotallyDisconnectedSpace TopologyByExample.SierpinskiCircle) :=
  propLogicBTI3WTX5LYSO _ _ factZIKOLFQ6X3GH (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.SierpinskiCircle)))
theorem factX32FXLHVGRDQ : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.SierpinskiCircle))) :=
  propLogicG455BV54XJ3S _ _ factALWZPM4NUORO («conditional_rule.open-extension-dispersion-point» (X := (TopologyByExample.SierpinskiCircle)))
theorem factWUW4QINZJF77 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_locallyArcConnectedSpace
theorem fact5FRA7P5BNLWI : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.SierpinskiCircle))) :=
  propLogicDTGWMEEG6FMV _ _ _ factWUW4QINZJF77 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem factWMLXGQXCFWUN : LocallyPathConnectedSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.locallyPathConnectedSpace
theorem fact7WF3VRN6RKD6 : LocallyConnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factWMLXGQXCFWUN (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem factGA4LAJST77TF : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.SierpinskiCircle)) :=
  propLogicKYWSBY647C7G _ _ fact7WF3VRN6RKD6 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem factFNPKLY6JNSKI : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.SierpinskiCircle)) :=
  propLogicKYWSBY647C7G _ _ factWMLXGQXCFWUN («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem factIR5YPMRMSNGO : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SierpinskiCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem factOG4GX6C3Z475 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.SierpinskiCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem factZCT6ZL25US4Z : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.SierpinskiCircle)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact53JZT4DC4S3A : T0Space TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.t0Space
theorem factIMSUVTRIZK6H : T0Space (TopologyByExample.OpenExtension (TopologyByExample.SierpinskiCircle)) :=
  propLogicKYWSBY647C7G _ _ fact53JZT4DC4S3A («conditional_rule.open-extension-t0» (X := (TopologyByExample.SierpinskiCircle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionH7XKXQHRFEEM : Nonempty TopologyByExample.SierpinskiCircle := by
  have h5514 : Nonempty TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.nonempty
  exact h5514
theorem factW5P662DQPL2Z : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.SierpinskiCircle))) :=
  have _h5515 : Nonempty TopologyByExample.SierpinskiCircle := conditionH7XKXQHRFEEM
  propLogicR6E4PL2BOPDS _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.SierpinskiCircle)))
theorem factEPDFEDXAMQD5 : TopologyByExample.ArcConnectedSpace TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.arcConnectedSpace
theorem fact2SR633RG6XPW : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OverlappingInterval) := TopologyByExample.IsolatedMore.overlapping
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionTGCBV3WHYDH2 : Nonempty TopologyByExample.OverlappingInterval := by
  have h5519 : Nonempty TopologyByExample.OverlappingInterval := inferInstance
  exact h5519
theorem factG66U6VTFQAAR : ¬(Subsingleton TopologyByExample.OverlappingInterval) :=
  have _h5520 : Nonempty TopologyByExample.OverlappingInterval := conditionTGCBV3WHYDH2
  propLogicBTI3WTX5LYSO _ _ fact2SR633RG6XPW (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.OverlappingInterval)))
theorem factMJCFGJLYDYYA : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogicYBXLQPAK6EFF _ _ _ factEPDFEDXAMQD5 factG66U6VTFQAAR (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.OverlappingInterval)))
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
theorem factZVYRZZHGTENL : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OverlappingInterval) :=
  propLogicNXLAYIACK4BU _ _ _ factL6XXZ5HFAIJS factG66U6VTFQAAR (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OverlappingInterval)))
theorem fact3HY44FXNJB6P : T0Space TopologyByExample.OverlappingInterval := TopologyByExample.OverlappingInterval.instT0Space
theorem fact66KA75VVHT43 : TopologyByExample.HasClosedPoint TopologyByExample.OverlappingInterval :=
  have _h5552 : Nonempty TopologyByExample.OverlappingInterval := conditionTGCBV3WHYDH2
  propLogicB6XQEAJICZUX _ _ _ factEX3EFMTXWPP7 fact3HY44FXNJB6P (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.OverlappingInterval)))
theorem factVEGKBZ5PW4UD : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.OverlappingInterval) :=
  propLogicBTI3WTX5LYSO _ _ factMJCFGJLYDYYA (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.OverlappingInterval)))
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
  propLogicBTI3WTX5LYSO _ _ fact4XFE7RUSBQJI (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem factOUVGECC3U7Z3 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OverlappingInterval) :=
  propLogicBTI3WTX5LYSO _ _ fact4XFE7RUSBQJI (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.OverlappingInterval)))
theorem fact3PLVA32TIAMD : ¬(TotallySeparatedSpace TopologyByExample.OverlappingInterval) :=
  propLogicBTI3WTX5LYSO _ _ factLPHU57U47H6R (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem factXCCACYYDJ33G : ¬(T25Space TopologyByExample.OverlappingInterval) :=
  propLogicBTI3WTX5LYSO _ _ factLPHU57U47H6R (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OverlappingInterval)))
theorem fact3RE54QRINQKO : ¬(ZeroDimensionalSpace TopologyByExample.OverlappingInterval) :=
  propLogic35ABAMOZBBM3 _ _ _ factKYKLNCDS4FLK fact44UXEG43HLH7 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.OverlappingInterval)))
theorem factSKDMZY64L2KZ : PreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.pathless-cone-connected» (X := (TopologyByExample.Mysior)))
theorem factIFF35UCIBTLA : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogicDA662PRTXB2T _ _ factKQCUJ4D4HVU6 («conditional_rule.pathless-cone-countably-metacompact» (X := (TopologyByExample.Mysior)))
theorem factNWSVLQQEMKER : ¬(WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogicAHLBXSEGHYIE _ _ fact6M2DXYAQ6KUZ («conditional_rule.pathless-cone-weakly-locally-compact-reflection» (X := (TopologyByExample.Mysior)))
theorem factDAYJAW2PS45B : ¬(DiscreteTopology (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogicHSOW4744KAQM _ _ factNWSVLQQEMKER (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem fact26GRSPGGREH4 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogicSJJIIGOIWS2F _ _ factTXY6JW5BT75Y («conditional_rule.pathless-cone-functionally-hausdorff» (X := (TopologyByExample.Mysior)))
theorem factQBDD2EMJVTCP : RegularSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogicSJJIIGOIWS2F _ _ fact3XBJJOFNDUDE («conditional_rule.pathless-cone-regular» (X := (TopologyByExample.Mysior)))
theorem fact2UONCGDZJ6IW : T1Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogicSJJIIGOIWS2F _ _ factIIVFP5A2TUPE («conditional_rule.pathless-cone-t1» (X := (TopologyByExample.Mysior)))
theorem factDRBKRQDAPMLT : ¬(TotallyDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogic35ABAMOZBBM3 _ _ _ factSKDMZY64L2KZ factDAYJAW2PS45B (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem factFE64OU76UIUK : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogicPO62FX7M2V75 _ _ _ fact2UONCGDZJ6IW factDRBKRQDAPMLT (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem factXKHFGDUY64AY : T0Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogicSJJIIGOIWS2F _ _ factSR63NBUCWAKP («conditional_rule.pathless-cone-t0» (X := (TopologyByExample.Mysior)))
theorem factRE7BFOD3LP62 : T2Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic2ONNXVYZFURY _ _ factLBSNYHVDR73W (fun _ ↦ «conditional_rule.pathless-cone-t2» (X := (TopologyByExample.Mysior)))
theorem factRUSGCEYGAY22 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogic2ONNXVYZFURY _ _ factKSXS5OAJ6P4O (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (TopologyByExample.Mysior)))
theorem factO2ZCBBZP5KI2 : ¬(TotallySeparatedSpace (TopologyByExample.PathlessCone (TopologyByExample.Mysior))) :=
  propLogicBTI3WTX5LYSO _ _ factDRBKRQDAPMLT (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.Mysior))))
theorem factV6K3QYVYEUXV : T25Space (TopologyByExample.PathlessCone (TopologyByExample.Mysior)) :=
  propLogicSJJIIGOIWS2F _ _ factAAUFZ3CWDBPR («conditional_rule.pathless-cone-urysohn» (X := (TopologyByExample.Mysior)))
theorem factHOO726ERJQGV : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence)) :=
  propLogicOVQ5B3QYRHE2 _ _ factYBSJ6U7RSKOC (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact4RQD2PYBKWIY : ¬(LocallyConnectedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact7E62GUDEG76D factKP5WLMSYAQEF (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact54HH2PQEFFLE : ¬(LocallyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicFMFBO3QBI4TO _ _ fact4RQD2PYBKWIY («conditional_rule.pathless-cone-locally-connected-reflection» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact6OM6OI7D465Q : ¬(DiscreteTopology (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicHSOW4744KAQM _ _ fact54HH2PQEFFLE (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence))))
theorem fact7TEDLX3XKLZK : ¬(Subsingleton (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicBTI3WTX5LYSO _ _ fact6OM6OI7D465Q (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence))))
theorem factZYQ3EIWMXAXZ : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicNDFIW4KYMVYV _ _ _ factHOO726ERJQGV fact7TEDLX3XKLZK (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence))))
theorem factRLW2KYZQADG2 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicHSOW4744KAQM _ _ factZYQ3EIWMXAXZ (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence))))
theorem factYFO55MQHAQCZ : PreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.pathless-cone-connected» (X := (TopologyByExample.TwoLimitSequence)))
theorem factOULSS74K3GW3 : CountablyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic2ONNXVYZFURY _ _ factHJTCJOBWNTJW (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem factC7DCZUGPWGG4 : TopologyByExample.CountablyParacompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic2ONNXVYZFURY _ _ factOULSS74K3GW3 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact6MPMAGT5BTDO : TopologyByExample.CountablyMetacompactSpace TopologyByExample.TwoLimitSequence :=
  propLogicOVQ5B3QYRHE2 _ _ factC7DCZUGPWGG4 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.TwoLimitSequence)))
theorem factAMAWLTHCJNUC : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence)) :=
  propLogicQM2ZADIZB74N _ _ fact6MPMAGT5BTDO («conditional_rule.pathless-cone-countably-metacompact» (X := (TopologyByExample.TwoLimitSequence)))
theorem factIS67BMP735IF : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicG455BV54XJ3S _ _ factYDJT4TOVXWJY («conditional_rule.pathless-cone-functionally-hausdorff» (X := (TopologyByExample.TwoLimitSequence)))
theorem factP35VDNK73Z37 : TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.pathless-cone-has-closed-point» (X := (TopologyByExample.TwoLimitSequence)))
theorem factB4VUCKK3QG6Z : ¬(LocallyPathConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicBTI3WTX5LYSO _ _ fact54HH2PQEFFLE (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence))))
theorem factXZSDLNGPZWQR : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicHSOW4744KAQM _ _ factB4VUCKK3QG6Z (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence))))
theorem factWR7SFTANV5UD : T0Space (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence)) :=
  propLogicSEI325XUY5XD _ _ factBRMP42OEOMBU («conditional_rule.pathless-cone-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem factQISANQXGUH2U : T1Space (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence)) :=
  propLogicSEI325XUY5XD _ _ factDI6CL75Q2AM7 («conditional_rule.pathless-cone-t1» (X := (TopologyByExample.TwoLimitSequence)))
theorem factZQLWQ4OBEFEI : ¬(T2Space (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicFMFBO3QBI4TO _ _ factID5XE6YN3MQB («conditional_rule.pathless-cone-t2-reflection» (X := (TopologyByExample.TwoLimitSequence)))
theorem factL6TDOTZYHV2B : ¬(T25Space (TopologyByExample.PathlessCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicG455BV54XJ3S _ _ factNU4GPMLTEC3X («conditional_rule.pathless-cone-urysohn» (X := (TopologyByExample.TwoLimitSequence)))
theorem factQDIPPLT22LOQ : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem factV7NAUE7B7SHJ : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem factENO5UV6IIRBU : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem factE3Z4ELQL5FW5 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem factORNNO4K6LVBB : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem factGJW7VR4NOFKP : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factORNNO4K6LVBB (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem factGP662TU3ON75 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factE3Z4ELQL5FW5 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem factMUVOSMEU7LUS : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogicCEAWPNL42FWE _ _ _ factGJW7VR4NOFKP factGP662TU3ON75 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem factZPTFUVJVNRFD : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogicHSOW4744KAQM _ _ factMUVOSMEU7LUS (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem factLZ4QVRZFXXHZ : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factENO5UV6IIRBU (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factTTZY753KARGN : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factLZ4QVRZFXXHZ (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factKRXHR7IADK7H : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogicOVQ5B3QYRHE2 _ _ factTTZY753KARGN (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact4YI5YFGDNS54 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem factAWIPXWULXEHI : ¬(DiscreteTopology TopologyByExample.PosetTwoZeros) :=
  propLogicYBXLQPAK6EFF _ _ _ factENO5UV6IIRBU fact4YI5YFGDNS54 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem factQCQTVTTKAD55 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem factJ6EHVTCYPADI : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact3IFEFHHNSYV6 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4UB2S7LKD7V7 _ _ _ factJ6EHVTCYPADI factAWIPXWULXEHI (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem factSJEO5F7PJRSF : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factQCQTVTTKAD55 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem factUCUZUOIRHXTO : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factQDIPPLT22LOQ (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem factZVTGEH56H66T : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem factC7BALMAAUO6E : ParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factENO5UV6IIRBU (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem factAP7HL6AXAUUC : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factQCQTVTTKAD55 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem factSEO2Y4AYMM6L : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogicBTI3WTX5LYSO _ _ factV7NAUE7B7SHJ (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem factTNFIAOS2JDZE : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2ONNXVYZFURY _ _ factJ6EHVTCYPADI (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionCXVJ5ZM27YQC : Nonempty TopologyByExample.OmegaOne := by
  have h5682 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h5682
theorem factQUVWVLQ74SSG : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h5681 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h5683 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  propLogicEORSNBC7IGRK _ _ _ fact54ENTDYCML4O («conditional_rule.product-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem factWCESJ2D6UHOZ : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  propLogicQVZ43UGTFQBG _ _ _ _ _ _ _ _ _ factMC2V5BRH4ELF fact5GLI347YJ3VN factRNSTAMWE3J3H factM6MNJHGZ2VKI («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem factPHOTRPTDG42T : CompletelyRegularSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factHCWSIMUOQCU3 factRCR7TN7KAGII (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem factYOVPBOTKLZGV : TopologyByExample.CountablyMetacompactSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogicSPIDRE3GIRWV _ _ _ _ _ factD66FVHDWD7OV factUPXYL6PH3WPI («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem factYJV2UR6NJBU2 : TopologyByExample.FunctionallyHausdorffSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factMZNJFDTAKARL fact7LOC5KBDPREF (fun _ _ ↦ «conditional_rule.product-functionally-hausdorff.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem factGJENG5JDSVLB : ¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h5694 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  have _h5695 : Nonempty TopologyByExample.OmegaOne := conditionCXVJ5ZM27YQC
  propLogicEORSNBC7IGRK _ _ _ factL7GSJH2RLZX3 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem factB7BMXXUFU3JA : NormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogicPMY47UV3FY42 _ _ _ _ _ _ _ _ _ _ _ factD66FVHDWD7OV factXV67EOTIOSKM factBT7MKTLRPNFQ factMIUK2VDMMJGL factGUM7VI6DRHQ5 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem factGNWPPC46QZTL : ¬(ParacompactSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h5700 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factDX3HXASZPRLB («conditional_rule.product-paracompact-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem factOLWWHVR55ZTP : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h5703 : Nonempty (ℕ → Bool) := condition2KHXQHFEUXUJ
  propLogicFMFBO3QBI4TO _ _ factMC2V5BRH4ELF («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem factX4CKSMUP3YIE : RegularSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factXV67EOTIOSKM fact6ISFOM6UJPYQ (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem factXL6HQQ5LUIGC : T0Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factXKCA2SNCBRKI factTY6IFWITBTK2 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem factHFSOAHZD5WHC : T1Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact5GLI347YJ3VN factTRFS4PSNK5OC (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem factGSWFITDTUD3J : T2Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factE6LKLEVN3DST factGH3LC7OEYI4T (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem factY7COZGWJSJYX : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factY4JKAKQJQ4AV factSQLQJPWMT6Z2 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem factJXESYHJ6NNUX : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factJENTAEOU43NR fact2ZMKFDUMOWPH (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem factO2W5GCN4KTE7 : TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogicZ5QG5UVBVFQI _ _ _ factXVIM4DI57N57 factZ4H7MEEELWRI (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact5XSYF6TVVVIM : T25Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogicZ5QG5UVBVFQI _ _ _ fact2UJKRZMVATKI factMSPKU3NDAVHN (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact7QEDNW2BGWYS : CompactSpace ((TopologyByExample.ContinuumCube) × (WithTopology Bool ⊤)) :=
  propLogicNA4FZDH3CX7X _ _ _ factFOH5VJXEUVIA factYAKHD3O6Y4ON (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (WithTopology Bool ⊤)))
theorem factGWOIMEVM46DL : CompletelyRegularSpace ((TopologyByExample.ContinuumCube) × (WithTopology Bool ⊤)) :=
  propLogicNA4FZDH3CX7X _ _ _ factI6PHOOUWPTZE factL32QQS7C3PMJ (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (WithTopology Bool ⊤)))
theorem factKZYE7SWRDBYJ : TopologyByExample.CountablyMetacompactSpace ((TopologyByExample.ContinuumCube) × (WithTopology Bool ⊤)) :=
  propLogicGVEEFQOYCGS7 _ _ _ _ _ factFOH5VJXEUVIA factYQVTBJWZBCXC («conditional_rule.product-countably-metacompact-compact-factor» (X := (TopologyByExample.ContinuumCube)) (Y := (WithTopology Bool ⊤)))
theorem factLRVHD337Z2H7 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((TopologyByExample.ContinuumCube) × (WithTopology Bool ⊤))) :=
  have _h5728 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h5729 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicFV2LFWBCLOWO _ _ _ factZUERDMJJGY7S («conditional_rule.product-functionally-hausdorff» (X := (TopologyByExample.ContinuumCube)) (Y := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition22XJCERDTXB2 : Nontrivial TopologyByExample.ContinuumCube := by
  have h5732 : Nontrivial TopologyByExample.ContinuumCube := inferInstance
  exact h5732
theorem factQM36THSVM56T : TopologyByExample.LocallyArcConnectedSpace ((TopologyByExample.ContinuumCube) × (WithTopology Bool ⊤)) :=
  have _h5733 : Nontrivial TopologyByExample.ContinuumCube := condition22XJCERDTXB2
  propLogicQ3ZIMCIK35JW _ _ _ _ fact3CAIEHBB5KWS fact4VFOBP6HGGKM factPG3ZXG4WNWDW («conditional_rule.product-locally-arc-connected-indiscrete» (X := (TopologyByExample.ContinuumCube)) (Y := (WithTopology Bool ⊤)))
theorem factAPN2QYENNQC5 : LocallyConnectedSpace ((TopologyByExample.ContinuumCube) × (WithTopology Bool ⊤)) :=
  propLogicNA4FZDH3CX7X _ _ _ factCI4MLIYNMPZR factWWYOF46D2PC2 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (WithTopology Bool ⊤)))
theorem factC22P3G6CEO4D : LocallyPathConnectedSpace ((TopologyByExample.ContinuumCube) × (WithTopology Bool ⊤)) :=
  propLogicNA4FZDH3CX7X _ _ _ factPHDCXMEAYKIL factBJR7HKO5YGIG (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (WithTopology Bool ⊤)))
theorem factOP24AORU5V6U : NormalSpace ((TopologyByExample.ContinuumCube) × (WithTopology Bool ⊤)) :=
  propLogicL4UAGYJQ6GWY _ _ _ _ _ _ _ _ _ _ _ factL4CAG4NH6NVQ factW74EJDCLFZGK factYAKHD3O6Y4ON factJANRXGG2O446 factUWBGGNRMGTLZ («conditional_rule.product-normal-compact-regular-second-countable» (X := (TopologyByExample.ContinuumCube)) (Y := (WithTopology Bool ⊤)))
theorem factAAP4435FSFRM : ParacompactSpace ((TopologyByExample.ContinuumCube) × (WithTopology Bool ⊤)) :=
  propLogic6ZNVR5L35SKU _ _ _ factFOH5VJXEUVIA factQDYFDNU37QUA («conditional_rule.product-compact-paracompact» (X := (TopologyByExample.ContinuumCube)) (Y := (WithTopology Bool ⊤)))
theorem fact6MSSCKYZMA2D : RegularSpace ((TopologyByExample.ContinuumCube) × (WithTopology Bool ⊤)) :=
  propLogicNA4FZDH3CX7X _ _ _ factXBZTE6HEIZB2 factJANRXGG2O446 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (TopologyByExample.ContinuumCube)) (Y := (WithTopology Bool ⊤)))
theorem fact23CHQHZFOAJH : ¬(T0Space ((TopologyByExample.ContinuumCube) × (WithTopology Bool ⊤))) :=
  have _h5746 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h5747 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicFV2LFWBCLOWO _ _ _ factKCJH4DMAGQGF («conditional_rule.product-t0» (X := (TopologyByExample.ContinuumCube)) (Y := (WithTopology Bool ⊤)))
theorem factLRFYGVEDPJGD : ¬(T1Space ((TopologyByExample.ContinuumCube) × (WithTopology Bool ⊤))) :=
  have _h5750 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h5751 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicFV2LFWBCLOWO _ _ _ factSAH5LEWGYR3K («conditional_rule.product-t1» (X := (TopologyByExample.ContinuumCube)) (Y := (WithTopology Bool ⊤)))
theorem factVS376D2KZ5OJ : ¬(T2Space ((TopologyByExample.ContinuumCube) × (WithTopology Bool ⊤))) :=
  have _h5754 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h5755 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicFV2LFWBCLOWO _ _ _ factOVDU2AATGVRE («conditional_rule.product-t2» (X := (TopologyByExample.ContinuumCube)) (Y := (WithTopology Bool ⊤)))
theorem factJ2GBUV4VREVH : ¬(T25Space ((TopologyByExample.ContinuumCube) × (WithTopology Bool ⊤))) :=
  have _h5758 : Nonempty TopologyByExample.ContinuumCube := conditionUNXNLW4PTKIB
  have _h5759 : Nonempty (WithTopology Bool ⊤) := conditionF637V35DXUHK
  propLogicFV2LFWBCLOWO _ _ _ factJ5YYMDNKBJA5 («conditional_rule.product-urysohn» (X := (TopologyByExample.ContinuumCube)) (Y := (WithTopology Bool ⊤)))
theorem factKWYQUQQ62YJT : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
theorem factPI2Q42V52REO : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem factTVNPMGDMDN6V : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem factTFTEAY4XJBH7 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factPI2Q42V52REO (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact5GTO63DFULGW : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factTVNPMGDMDN6V factTFTEAY4XJBH7 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factFVNQNUN6GVBQ : PerfectlyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factTVNPMGDMDN6V (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factBCYJDB7IQYYB : CompletelyNormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factFVNQNUN6GVBQ (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factW4DFJAFFH6QC : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factTVNPMGDMDN6V (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factWSCISCICFGWN : CompletelyRegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicNA4FZDH3CX7X _ _ _ factW4DFJAFFH6QC factTFTEAY4XJBH7 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factVRBLL2DX3FKH : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem factEWUJSVIPJAHF : TopologyByExample.CountablyParacompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factFVNQNUN6GVBQ (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factIQMKRU6MUCUF : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factEWUJSVIPJAHF (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factB5MH4FFS4CP4 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem factJYLW2YF76HQW : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ factB5MH4FFS4CP4 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factRXAQ6BJROY4Q : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_embeddableInRealLine
theorem factXLOLT4FAUMN2 : TopologyByExample.SubmetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factTVNPMGDMDN6V (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factSFYOYNDJWTPD : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factXLOLT4FAUMN2 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factQTAAXH45RBMA : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem factPADHTZG5TW3M : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factQTAAXH45RBMA (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAGQAHKRT3GXR : Nonempty TopologyByExample.PseudoArcConstruction.Space := by
  have h5786 : Nonempty TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h5786
theorem factEW6MAVJUN3SM : TopologyByExample.HasClosedPoint TopologyByExample.PseudoArcConstruction.Space :=
  have _h5787 : Nonempty TopologyByExample.PseudoArcConstruction.Space := conditionAGQAHKRT3GXR
  propLogicOVQ5B3QYRHE2 _ _ factPADHTZG5TW3M (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factWYU3IXPJXOVW : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem factYS4JPSYQYGMC : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factKWYQUQQ62YJT (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact2JE3Y3ECDLNU : ¬(LocallyPathConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factB5MH4FFS4CP4 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact5RPEQF6MKWII : ¬(IndiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ fact2JE3Y3ECDLNU (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factCUKDUCJUZ7D2 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicHSOW4744KAQM _ _ fact2JE3Y3ECDLNU (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factSV5XQVAVPYCR : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factTVNPMGDMDN6V (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factAJXA76RRHURO : NormalSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogicB6XQEAJICZUX _ _ _ factPI2Q42V52REO factSV5XQVAVPYCR (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factRKXIVRCINBDS : ParacompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factTVNPMGDMDN6V (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factK6AOXD76NVIU : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factKWYQUQQ62YJT (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact6BABSPGCRHWY : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicNDFIW4KYMVYV _ _ _ factQTAAXH45RBMA factK6AOXD76NVIU (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factF43IHOCOTB66 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factWYU3IXPJXOVW (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factXYW7ENE3UKXA : ¬(TopologyByExample.ScatteredSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicPO62FX7M2V75 _ _ _ factPADHTZG5TW3M factF43IHOCOTB66 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact2MRZEV6WOUVR : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem factP5USXCF4JH2K : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factWSCISCICFGWN fact5RPEQF6MKWII (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factRSRWZJONZ46K : T0Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factPADHTZG5TW3M (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factIIBV5QUCXVLR : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicBTI3WTX5LYSO _ _ factF43IHOCOTB66 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem factPBN44PQZLRCS : T25Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic2ONNXVYZFURY _ _ factSFYOYNDJWTPD (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact3LYQESNYS4GC : ¬(ZeroDimensionalSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogicUUQU4HMOJRAE _ _ _ _ fact2MRZEV6WOUVR factPADHTZG5TW3M factRXAQ6BJROY4Q (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact7BGIUMWKOD75 : AlexandrovDiscrete TopologyByExample.Pseudocircle := inferInstance
theorem factAMTIYRPTY3SR : Finite TopologyByExample.Pseudocircle := inferInstance
theorem fact6ZH7T7DNAPMG : CompactSpace TopologyByExample.Pseudocircle :=
  propLogicOVQ5B3QYRHE2 _ _ factAMTIYRPTY3SR (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.Pseudocircle)))
theorem factH5OVDKGYSPVJ : PreconnectedSpace TopologyByExample.Pseudocircle := TopologyByExample.Pseudocircle.preconnectedSpace
theorem fact4XKKTA4HI2NT : Countable TopologyByExample.Pseudocircle :=
  propLogicOVQ5B3QYRHE2 _ _ factAMTIYRPTY3SR (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.Pseudocircle)))
theorem factV5GT5Z5MUQ4I : CountablyCompactSpace TopologyByExample.Pseudocircle :=
  propLogic2ONNXVYZFURY _ _ fact6ZH7T7DNAPMG (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Pseudocircle)))
theorem factR4D67AFKXS2F : TopologyByExample.CountablyParacompactSpace TopologyByExample.Pseudocircle :=
  propLogic2ONNXVYZFURY _ _ factV5GT5Z5MUQ4I (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Pseudocircle)))
theorem factYA46TO6DXDHB : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Pseudocircle :=
  propLogicOVQ5B3QYRHE2 _ _ factR4D67AFKXS2F (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Pseudocircle)))
theorem fact3RUXSYMTJDRL : T0Space TopologyByExample.Pseudocircle := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionMXLZ5IKIYXHZ : Nonempty TopologyByExample.Pseudocircle := by
  have h5832 : Nonempty TopologyByExample.Pseudocircle := inferInstance
  exact h5832
theorem factMPU4FQ3AEPBY : TopologyByExample.HasClosedPoint TopologyByExample.Pseudocircle :=
  have _h5833 : Nonempty TopologyByExample.Pseudocircle := conditionMXLZ5IKIYXHZ
  propLogicB6XQEAJICZUX _ _ _ fact6ZH7T7DNAPMG fact3RUXSYMTJDRL (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.Pseudocircle)))
theorem factSJNRXBGK4A4O : LocallyPathConnectedSpace TopologyByExample.Pseudocircle :=
  propLogic2ONNXVYZFURY _ _ fact7BGIUMWKOD75 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Pseudocircle)))
theorem factLGJHL2SNGUFK : ¬(NormalSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_normalSpace
theorem factHBZ6X6GTKJRA : ParacompactSpace TopologyByExample.Pseudocircle :=
  propLogic2ONNXVYZFURY _ _ fact6ZH7T7DNAPMG (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.Pseudocircle)))
theorem factABAUQPZFGLBX : TopologyByExample.PathPreconnectedSpace TopologyByExample.Pseudocircle :=
  propLogicVXPYTCAQVOBL _ _ _ factH5OVDKGYSPVJ factSJNRXBGK4A4O (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.Pseudocircle)))
theorem factFQQWFDXWNAK7 : TopologyByExample.ScatteredSpace TopologyByExample.Pseudocircle :=
  propLogicB6XQEAJICZUX _ _ _ factAMTIYRPTY3SR fact3RUXSYMTJDRL (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Pseudocircle)))
theorem factIBJQRZKUHS4N : TopologyByExample.StronglyConnectedSpace TopologyByExample.Pseudocircle :=
  propLogicVXPYTCAQVOBL _ _ _ factH5OVDKGYSPVJ fact4XKKTA4HI2NT (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Pseudocircle)))
theorem fact3ACYGKN2KE7T : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.ArcExampleCoverage.radialPlane_arc
theorem factVLLPB7M26MVU : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic2ONNXVYZFURY _ _ fact3ACYGKN2KE7T (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem factNYPOOYSHTN4K : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RadialPlane) :=
  propLogicBTI3WTX5LYSO _ _ factWMSN6KVYYYPL (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem factSACVAZY3JBYP : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RadialPlane) :=
  propLogicPO62FX7M2V75 _ _ _ factVLLPB7M26MVU factNYPOOYSHTN4K (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
theorem factTCKWGUARPRHI : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RadialPlane) :=
  propLogicHSOW4744KAQM _ _ factMELSYZ2HL4F4 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem factI34NVXUM3QL4 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialPlane) :=
  propLogicHSOW4744KAQM _ _ factTCKWGUARPRHI (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RadialPlane)))
theorem factWTC35DGND37J : PreconnectedSpace TopologyByExample.RadialPlane :=
  propLogicOVQ5B3QYRHE2 _ _ factVLLPB7M26MVU (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialPlane)))
theorem factKSQUIXYM2XEG : ¬(DiscreteTopology TopologyByExample.RadialPlane) :=
  propLogicHSOW4744KAQM _ _ factTCKWGUARPRHI (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.RadialPlane)))
theorem factY7OPDJRAQLAA : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_fixedPointProperty
theorem factVAPM7M2RLQGX : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RadialPlane) :=
  propLogicBTI3WTX5LYSO _ _ factSACVAZY3JBYP (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RadialPlane)))
theorem factXML3KXPSNRUL : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RadialPlane) :=
  propLogicZZGHTQPGM6GV _ _ _ factVLLPB7M26MVU factNYPOOYSHTN4K (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
theorem factYBES42JAPWO2 : ¬(Subsingleton TopologyByExample.RadialPlane) :=
  have _h5864 : Nonempty TopologyByExample.RadialPlane := conditionCHOEOVYH3HNJ
  propLogicBTI3WTX5LYSO _ _ factY7OPDJRAQLAA (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RadialPlane)))
theorem fact6HCML47FUMJT : T0Space TopologyByExample.RadialPlane :=
  propLogicOVQ5B3QYRHE2 _ _ factLS33ZQ5R5O6A (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialPlane)))
theorem factDOWGA7GXED3R : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogicCEAWPNL42FWE _ _ _ factVLLPB7M26MVU factYBES42JAPWO2 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RadialPlane)))
theorem factFOBEAVJBU5LN : ¬(TotallyDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogicHSOW4744KAQM _ _ factDOWGA7GXED3R (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact2OUSLNVC6YWO : ¬(TotallySeparatedSpace TopologyByExample.RadialPlane) :=
  propLogicBTI3WTX5LYSO _ _ factFOBEAVJBU5LN (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact35XFSDJFDUE6 : ¬(ZeroDimensionalSpace TopologyByExample.RadialPlane) :=
  propLogicBTI3WTX5LYSO _ _ factWBWBTEOEB2LF (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact3I54NSIWBU2Z : PerfectlyNormalSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℚ)))
theorem factIH7V7YIMDCX3 : TopologyByExample.CountablyParacompactSpace ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ fact3I54NSIWBU2Z (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℚ)))
theorem factKYBYVWNOWZ3P : TopologyByExample.CountablyMetacompactSpace ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ factIH7V7YIMDCX3 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℚ)))
theorem factGQES5S2BW4FC : TopologyByExample.SubmetrizableSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℚ)))
theorem factC44WSO57Q6AI : TopologyByExample.FunctionallyHausdorffSpace ℚ :=
  propLogicOVQ5B3QYRHE2 _ _ factGQES5S2BW4FC (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℚ)))
theorem factL5YPDPMSHJPM : ParacompactSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem factB2BO43WZI5VL : NormalSpace ℚ :=
  propLogicNA4FZDH3CX7X _ _ _ factL5YPDPMSHJPM factSBGRYH22XIHE (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem factT6D7IK4PPD22 : RegularSpace ℚ :=
  propLogic2ONNXVYZFURY _ _ fact4H27NW7CKQTJ (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem factYMMVV5KU2SEK : TotallySeparatedSpace ℚ :=
  propLogicILAKSUV5ZV37 _ _ _ factW3XJIAIIZI3E factIOM4M4HLG6WU (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℚ)))
theorem factAR7KC2QYKRMB : T25Space ℚ :=
  propLogic2ONNXVYZFURY _ _ factC44WSO57Q6AI (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℚ)))
theorem factTM3LCZSLVVYA : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact6YMX73T23BJ4 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem factSJEYPGKNOHFR : ¬(TopologyByExample.BiconnectedSpace ℝ) :=
  propLogicNDFIW4KYMVYV _ _ _ factL2R2SRW6CPR6 fact6YMX73T23BJ4 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-punctiform» (X := (ℝ)))
theorem factJBDAY6ADIMF2 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factEBUKQLY4W6LC (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem factNF6TCWVIMACX : TopologyByExample.SubmetrizableSpace ℝ :=
  propLogic2ONNXVYZFURY _ _ factJBDAY6ADIMF2 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (ℝ)))
theorem fact5E7VR47ZJHFS : TopologyByExample.FunctionallyHausdorffSpace ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factNF6TCWVIMACX (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (ℝ)))
theorem factWJYU2C6Y6WDK : TopologyByExample.HasClosedPoint ℝ :=
  have _h5905 : Nonempty ℝ := conditionAS4LBJNNV7EO
  propLogicOVQ5B3QYRHE2 _ _ factX7E4JT5B7UY7 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem factRIEBPXCT4ANL : ¬(TopologyByExample.HasDispersionPoint ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factSJEYPGKNOHFR (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (ℝ)))
theorem fact5MKGE6OSU7QF : TopologyByExample.LocallyArcConnectedSpace ℝ := TopologyByExample.locallyArcConnectedSpace_of_normedSpace
theorem factAPS3T2DX26NJ : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem factDGXUNJMN4EFA : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic7P4VMALEVM6E _ _ _ factAPS3T2DX26NJ factORBRTPO755C3 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact42CRUXESDCYZ : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogicZZGHTQPGM6GV _ _ _ factTM3LCZSLVVYA factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem factKKKKKA32WIGX : ¬(TopologyByExample.StronglyConnectedSpace ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factDGXUNJMN4EFA (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (ℝ)))
theorem factN6XS3NTYFNIT : T0Space ℝ :=
  propLogicOVQ5B3QYRHE2 _ _ factX7E4JT5B7UY7 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem factNL6WZINCSBOQ : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogicBTI3WTX5LYSO _ _ fact6YMX73T23BJ4 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem factDQMQPY6ZDENH : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogicCEAWPNL42FWE _ _ _ factNJHBFIV6BQT5 factYKIZMQEO6HX5 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact5NAPMU2TGSHO : ¬(TotallySeparatedSpace ℝ) :=
  propLogicBTI3WTX5LYSO _ _ factNL6WZINCSBOQ (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact7B26CML3TOZJ : T25Space ℝ :=
  propLogic2ONNXVYZFURY _ _ fact5E7VR47ZJHFS (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (ℝ)))
theorem factR42KVWQ66O6Q : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.arc
theorem factXDWRLFKVNSMK : ¬(CountablyCompactSpace (Topology.WithUpper ℝ)) :=
  have h5927 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h5927
  have h5928 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h5927
    exact (inferInstance))
  let : Nonempty ℝ := h5928
  have h5929 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h5929
  have h5930 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h5931 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h5927
    let h_nonempty := h5928
    let h_no_bot := h5929
    let h_embeds_in_reals := h5930
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h5927
    let h_nonempty := h5928
    let h_no_bot := h5929
    let h_embeds_in_reals := h5930
    let h_countable_coinitial := h5931
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem factK7XUF7MAJSRG : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogicHSOW4744KAQM _ _ factXDWRLFKVNSMK (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
theorem factV3E7NIRLOOMK : ¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_compactOpenHomeoGroup
theorem factWPCRQSQVQBHS : TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ) := TopologyByExample.HomeoGroups.rightOrderReal_slh
theorem factIWY5P3HZGW6S : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_cdh
theorem factC7N2VXVCDR3M : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factWPCRQSQVQBHS factIWY5P3HZGW6S (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (Topology.WithUpper ℝ)))
theorem factOQ7H2VDNE2WE : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact7PRA7FTYFXR5 : CompletelyNormalSpace (Topology.WithUpper ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factOQ7H2VDNE2WE (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℝ)))
theorem factABS5BHNXWIHW : SecondCountableTopology (Topology.WithUpper ℝ) :=
  have h5942 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  (by
    let X := ℝ
    let h_embeds_in_reals := h5942
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact3VUWXHM63GB6 : TopologyByExample.SigmaLocallyFiniteBase (Topology.WithUpper ℝ) :=
  propLogic2ONNXVYZFURY _ _ factABS5BHNXWIHW (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (Topology.WithUpper ℝ)))
theorem factLS2MJUCHOAE2 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℝ)) :=
  have h5946 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h5946
  have h5947 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h5946
    exact (inferInstance))
  let : Nonempty ℝ := h5947
  have h5948 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h5948
  have h5949 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h5950 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h5946
    let h_nonempty := h5947
    let h_no_bot := h5948
    let h_embeds_in_reals := h5949
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h5946
    let h_nonempty := h5947
    let h_no_bot := h5948
    let h_embeds_in_reals := h5949
    let h_countable_coinitial := h5950
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem factIGPO6CKJSUWX : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factLS2MJUCHOAE2 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℝ)))
theorem factTTGFUPOYUYHE : ¬(RegularSpace (Topology.WithUpper ℝ)) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact3VUWXHM63GB6 factIGPO6CKJSUWX (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
theorem factEVIIXEJVXUS7 : ¬(CompletelyRegularSpace (Topology.WithUpper ℝ)) :=
  propLogicHSOW4744KAQM _ _ factTTGFUPOYUYHE (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℝ)))
theorem factGSLUVIOY5NUZ : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic2ONNXVYZFURY _ _ factR42KVWQ66O6Q (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper ℝ)))
theorem factFV5SE2EGMXCQ : PreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factGSLUVIOY5NUZ (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℝ)))
theorem factED24NTOQSV4F : ¬(Countable (Topology.WithUpper ℝ)) := TopologyByExample.CardinalitySpaceCoverage.rightOrderReals_not_countable
theorem factSLEYVMJ2QO3M : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem factVK72ZLACSV6M : ¬(TopologyByExample.CountableDimensionalSpace (Topology.WithUpper ℝ)) :=
  propLogicQIXLOE244LTL _ _ _ _ factSLEYVMJ2QO3M factOQ7H2VDNE2WE factED24NTOQSV4F (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-hereditarily-connected-implies-countable» (X := (Topology.WithUpper ℝ)))
theorem factAN5B66UYSJOE : ¬(DiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factV3E7NIRLOOMK (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
theorem factOK64ZSEB37V4 : PreirreducibleSpace (Topology.WithUpper ℝ) :=
  propLogic2ONNXVYZFURY _ _ factOQ7H2VDNE2WE (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℝ)))
theorem factIZFHAFLR254Y : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic2ONNXVYZFURY _ _ factOK64ZSEB37V4 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℝ)))
theorem factIBKIGVYICBBC : ¬(Subsingleton (Topology.WithUpper ℝ)) :=
  have h5969 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h5969
  (by
    let X := ℝ
    let h_nontrivial := h5969
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem factOS7MAJQ5UIUZ : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℝ)) :=
  propLogicNXLAYIACK4BU _ _ _ factIZFHAFLR254Y factIBKIGVYICBBC (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (Topology.WithUpper ℝ)))
theorem factFFHSUO5ICORB : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic2ONNXVYZFURY _ _ factOQ7H2VDNE2WE (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℝ)))
theorem factXS3OFTHMQSXE : ∀ s : Set (Topology.WithUpper ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogicOVQ5B3QYRHE2 _ _ factFFHSUO5ICORB (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (Topology.WithUpper ℝ)))
theorem factF3EMZ2NMHBE2 : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.local_arc
theorem factBNFBXZVYWOIA : LocallyPathConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic2ONNXVYZFURY _ _ factF3EMZ2NMHBE2 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℝ)))
theorem factT6KJ2YA7HFGH : LocallyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogicOVQ5B3QYRHE2 _ _ factBNFBXZVYWOIA (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℝ)))
theorem factMRHM3M67LAFR : WeaklyLocallyCompactSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem factOGFL34PCBGGL : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogic4UB2S7LKD7V7 _ _ _ factMRHM3M67LAFR factC7N2VXVCDR3M (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Topology.WithUpper ℝ)))
theorem factBZODMJ4KRJ6X : NormalSpace (Topology.WithUpper ℝ) :=
  propLogic2ONNXVYZFURY _ _ fact7PRA7FTYFXR5 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℝ)))
theorem factV7C74D75SEAZ : ¬(ParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factIGPO6CKJSUWX (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
theorem factKRFNNRUD7ODV : ¬(PerfectlyNormalSpace (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factIGPO6CKJSUWX (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
theorem fact6RG7QQPOHM5P : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℝ)) :=
  propLogic7P4VMALEVM6E _ _ _ factABS5BHNXWIHW factED24NTOQSV4F (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (Topology.WithUpper ℝ)))
theorem factCLEP74RWPPUK : ¬(T1Space (Topology.WithUpper ℝ)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factXS3OFTHMQSXE factXDWRLFKVNSMK (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)) (h2 := h2))
theorem factGIUPSOBXGW37 : ¬(T2Space (Topology.WithUpper ℝ)) :=
  propLogic35ABAMOZBBM3 _ _ _ factOK64ZSEB37V4 factIBKIGVYICBBC (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℝ)))
theorem factBC3SPDLERRHF : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factBNFBXZVYWOIA factAN5B66UYSJOE (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℝ)))
theorem factWVVGFL5PXPVO : ¬(TotallyDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogicHSOW4744KAQM _ _ factBC3SPDLERRHF (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Topology.WithUpper ℝ)))
theorem factM2R5ZYTE6PKQ : ¬(TotallySeparatedSpace (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factGIUPSOBXGW37 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpper ℝ)))
theorem factGFW56XLQ2CPM : ¬(T25Space (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factGIUPSOBXGW37 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpper ℝ)))
theorem factYOAEZHCUA6D7 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℝ)) :=
  propLogicBTI3WTX5LYSO _ _ factVK72ZLACSV6M (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (Topology.WithUpper ℝ)))
theorem fact3EOETPE645ZY : ¬(T2Space (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogic35ABAMOZBBM3 _ _ _ factLRMVMORHRH4X factLOO3UUPL2OZD (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factMTDSLE7YDLDX : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicHSOW4744KAQM _ _ fact3EOETPE645ZY (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factYLROEWXOGBBL : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicHSOW4744KAQM _ _ factMTDSLE7YDLDX (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factUQ2EPOEPTITO : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  have h6012 : ¬WellFoundedGT (Icc (0 : ℝ) 1) := TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℝ
  (by
    let X := Icc (0 : ℝ) 1
    let h_not_reverse_well_ordered := h6012
    exact (TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem factSOIIP5BAHSMJ : ¬(DiscreteTopology (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicHSOW4744KAQM _ _ factUQ2EPOEPTITO (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem fact55IYTDR4WOE6 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicNXLAYIACK4BU _ _ _ fact57ADDTQ2OR67 factLOO3UUPL2OZD (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factCBCYOXJSAVBE : ¬(TotallyDisconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogic35ABAMOZBBM3 _ _ _ fact3X36VZQNBIWF factSOIIP5BAHSMJ (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factZYR7FA7524QK : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ fact5TK7IFF75XEX factSOIIP5BAHSMJ (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem fact43Y4HG7AEXCE : ¬(TotallySeparatedSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicBTI3WTX5LYSO _ _ fact3EOETPE645ZY (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factMQSV4M63ZJBT : ¬(T25Space (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogicBTI3WTX5LYSO _ _ fact3EOETPE645ZY (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem factHC6L7PZRIJ6Y : ¬(ZeroDimensionalSpace (Topology.WithUpper (Icc (0 : ℝ) 1))) :=
  propLogic35ABAMOZBBM3 _ _ _ fact3X36VZQNBIWF factRIINNVODJYHZ (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (Topology.WithUpper (Icc (0 : ℝ) 1))))
theorem fact5B47TSYOXU4F : Countable TopologyByExample.RoyLattice.Space := inferInstance
theorem fact3BLO4C5J4GXC : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RoyLattice.Space) := TopologyByExample.RoyLattice.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionAEKANWBO2ANV : Nonempty TopologyByExample.RoyLattice.Space := by
  have h6028 : Nonempty TopologyByExample.RoyLattice.Space := inferInstance
  exact h6028
theorem fact66VUV7WNHXPX : ¬(Subsingleton TopologyByExample.RoyLattice.Space) :=
  have _h6029 : Nonempty TopologyByExample.RoyLattice.Space := conditionAEKANWBO2ANV
  propLogicBTI3WTX5LYSO _ _ fact3BLO4C5J4GXC (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.RoyLattice.Space)))
theorem factQ56OZLRR7HPC : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.RoyLattice.Space) :=
  propLogicNXLAYIACK4BU _ _ _ fact5B47TSYOXU4F fact66VUV7WNHXPX (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact4UCO5XEFCK4L : TopologyByExample.HasDispersionPoint TopologyByExample.RoyLattice.Space := TopologyByExample.RoyLattice.hasDispersionPoint
theorem factND7DQUFOI452 : TopologyByExample.BiconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact4UCO5XEFCK4L (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem factUTITBVMJELMV : T25Space TopologyByExample.RoyLattice.Space := inferInstance
theorem factPDXEFIBDV6C4 : T2Space TopologyByExample.RoyLattice.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factUTITBVMJELMV (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RoyLattice.Space)))
theorem factIPAQCOLW26OK : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RoyLattice.Space) :=
  propLogic6WHBTTNKKPNE _ _ _ fact3BLO4C5J4GXC fact4UCO5XEFCK4L (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-dispersion-point» (X := (TopologyByExample.RoyLattice.Space)) (h2 := h2))
theorem fact4225SUQY6MID : ¬(CompactSpace TopologyByExample.RoyLattice.Space) :=
  propLogicDJLSPIFNL3YJ _ _ _ _ factPDXEFIBDV6C4 fact5B47TSYOXU4F factIPAQCOLW26OK (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.RoyLattice.Space)))
theorem factPMG2TUS6UQPR : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RoyLattice.Space) :=
  propLogicPO62FX7M2V75 _ _ _ fact5B47TSYOXU4F factIPAQCOLW26OK (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact5TJ7O4SWYQ7U : SigmaCompactSpace TopologyByExample.RoyLattice.Space :=
  propLogic2ONNXVYZFURY _ _ fact5B47TSYOXU4F (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact5QGOWUZFFD7Y : ¬(NormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogicBAUC7QLEFU2T _ _ _ _ _ fact5TJ7O4SWYQ7U factPDXEFIBDV6C4 factND7DQUFOI452 fact66VUV7WNHXPX (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-normal-biconnected-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem factQGGWOK4FNGBX : ¬(CompletelyNormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogicHSOW4744KAQM _ _ fact5QGOWUZFFD7Y (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact4YFYWCWBRUBP : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RoyLattice.Space) := TopologyByExample.RoyLattice.not_semiregular
theorem factCN6DA6425OJP : ¬(RegularSpace TopologyByExample.RoyLattice.Space) :=
  propLogicHSOW4744KAQM _ _ fact4YFYWCWBRUBP (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact52HEQZ5FWMNU : ¬(CompletelyRegularSpace TopologyByExample.RoyLattice.Space) :=
  propLogicHSOW4744KAQM _ _ factCN6DA6425OJP (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem factPJUKELJGR6VW : PreconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogic2ONNXVYZFURY _ _ factND7DQUFOI452 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem factG5GHVJSIOIUZ : TopologyByExample.MetacompactSpace TopologyByExample.RoyLattice.Space :=
  propLogicNA4FZDH3CX7X _ _ _ fact5TJ7O4SWYQ7U factPDXEFIBDV6C4 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact23CXK5LZOTE2 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.RoyLattice.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factG5GHVJSIOIUZ (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RoyLattice.Space)))
theorem factTDTT3AKDNUJM : ¬(DiscreteTopology TopologyByExample.RoyLattice.Space) :=
  propLogicHSOW4744KAQM _ _ factIPAQCOLW26OK (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.RoyLattice.Space)))
theorem factAC26FXZO2RKZ : TopologyByExample.StronglyConnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factPJUKELJGR6VW fact5B47TSYOXU4F (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem factMANTS2DQVVQR : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RoyLattice.Space) :=
  propLogicNXLAYIACK4BU _ _ _ factAC26FXZO2RKZ fact66VUV7WNHXPX (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem factC52MUMSIYKXA : T1Space TopologyByExample.RoyLattice.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factPDXEFIBDV6C4 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RoyLattice.Space)))
theorem factCLF56ODX6EXP : TopologyByExample.HasClosedPoint TopologyByExample.RoyLattice.Space :=
  have _h6067 : Nonempty TopologyByExample.RoyLattice.Space := conditionAEKANWBO2ANV
  propLogicOVQ5B3QYRHE2 _ _ factC52MUMSIYKXA (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RoyLattice.Space)))
theorem factTNVBAEDNMQQE : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factND7DQUFOI452 factTDTT3AKDNUJM (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.RoyLattice.Space)))
theorem factHTSZAAFX7ZQF : ¬(LocallyConnectedSpace TopologyByExample.RoyLattice.Space) :=
  propLogicFWRLLQ4LAOT4 _ _ _ _ factND7DQUFOI452 factPDXEFIBDV6C4 fact66VUV7WNHXPX (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.RoyLattice.Space)))
theorem factFQWAD4SQAQYB : ¬(LocallyPathConnectedSpace TopologyByExample.RoyLattice.Space) :=
  propLogicBTI3WTX5LYSO _ _ factHTSZAAFX7ZQF (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem factAHRM4OJPOYWH : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RoyLattice.Space) :=
  propLogicHSOW4744KAQM _ _ factCN6DA6425OJP (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem factJNNPA6I64FSE : ¬(ParacompactSpace TopologyByExample.RoyLattice.Space) :=
  propLogic4UB2S7LKD7V7 _ _ _ factPDXEFIBDV6C4 fact5QGOWUZFFD7Y (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem factQ6DBVYEXNQI4 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic7P4VMALEVM6E _ _ _ factPDXEFIBDV6C4 factQ56OZLRR7HPC (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact77O7UZT2J5YX : ¬(PerfectlyNormalSpace TopologyByExample.RoyLattice.Space) :=
  propLogicBTI3WTX5LYSO _ _ factQGGWOK4FNGBX (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RoyLattice.Space)))
theorem factPEOH5NM43H7Z : T0Space TopologyByExample.RoyLattice.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factC52MUMSIYKXA (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RoyLattice.Space)))
theorem factW2OROVMY2IYU : ¬(TotallyDisconnectedSpace TopologyByExample.RoyLattice.Space) :=
  propLogic35ABAMOZBBM3 _ _ _ factPJUKELJGR6VW factTDTT3AKDNUJM (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RoyLattice.Space)))
theorem factU74YB4BBHLNV : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RoyLattice.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factND7DQUFOI452 factPDXEFIBDV6C4 (fun _ _ ↦ «conditional_rule.biconnected-t2-implies-totally-path-disconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem factOECLKOOCJKUV : ¬(TotallySeparatedSpace TopologyByExample.RoyLattice.Space) :=
  propLogicBTI3WTX5LYSO _ _ factW2OROVMY2IYU (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RoyLattice.Space)))
theorem fact35RL65PW2SLO : ¬(ZeroDimensionalSpace TopologyByExample.RoyLattice.Space) :=
  propLogicBTI3WTX5LYSO _ _ fact52HEQZ5FWMNU (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.RoyLattice.Space)))
theorem factOECA4KO4NQDH : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogicHSOW4744KAQM _ _ fact6L44VQAQK5VZ (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem factGRKI57ISZNDI : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogicHSOW4744KAQM _ _ factOECA4KO4NQDH (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem factEZJHUIRFLV7T : ¬(∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) := by
  have h6099 : (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.RudinArcSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.RudinArcSpace)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.RudinArcSpace)
  have h6098 : ¬(∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) := propLogicBTI3WTX5LYSO (CompletelyNormalSpace TopologyByExample.RudinArcSpace) (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) fact5GJOTWADIBQ6 h6099
  exact h6098
theorem factQHVKY5ZWQXBI : ¬(DiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogicHSOW4744KAQM _ _ factEZJHUIRFLV7T (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RudinArcSpace)))
theorem factNE33CPTPW5RH : T0Space TopologyByExample.RudinArcSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factKITEAXUXHKEN (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem factFKABL2G7KGLW : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinArcSpace :=
  propLogicB6XQEAJICZUX _ _ _ factFSGVDEFO4QWU factNE33CPTPW5RH (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinArcSpace)))
theorem fact47MIONXVJGSZ : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RudinArcSpace) :=
  propLogicBFOLFK26BPED _ _ _ _ _ factNE33CPTPW5RH factMBHE6YJ3QYBD fact2WQ7VJKYLWCE fact5GJOTWADIBQ6 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem factNKY3LFAOSF4Z : ¬(IndiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogicHSOW4744KAQM _ _ fact6L44VQAQK5VZ (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem factL2SEDI56KN5T : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogicZ5QG5UVBVFQI _ _ _ factLAW6WG6JYWFW factW5FRWLDQOAOG (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact4SKZOAY5QN3X : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinArcSpace) :=
  propLogicHXGCY2TARWSJ _ _ _ factL2SEDI56KN5T factQHVKY5ZWQXBI (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem factOUWH4K4WGQR7 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factJHXYR23FUTLV factNKY3LFAOSF4Z (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.RudinArcSpace)))
theorem factKOI57J32VRTJ : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogicZZGHTQPGM6GV _ _ _ factMBHE6YJ3QYBD factOUWH4K4WGQR7 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem factTF6BUJBRQG73 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic35ABAMOZBBM3 _ _ _ factZX6TSYBTGHKV factQHVKY5ZWQXBI (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem factD43H6GTCGRSV : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factW5FRWLDQOAOG factQHVKY5ZWQXBI (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem factOCAJGF552MPF : ¬(TotallySeparatedSpace TopologyByExample.RudinArcSpace) :=
  propLogicBTI3WTX5LYSO _ _ factTF6BUJBRQG73 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem factOKHYHF4F352C : T25Space TopologyByExample.RudinArcSpace :=
  propLogicIRMZMUXRMMDI _ _ _ factNE33CPTPW5RH factHWCGKKYYR3HR (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RudinArcSpace)))
theorem factTQMIIZCAXNNQ : ¬(ZeroDimensionalSpace TopologyByExample.RudinArcSpace) :=
  propLogic35ABAMOZBBM3 _ _ _ fact2WQ7VJKYLWCE fact6L44VQAQK5VZ (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem factYW4MVEOXA7SG : T2Space TopologyByExample.RudinBernsteinSpace := inferInstance
theorem factHZKIOOMRI5IH : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_countablyMetacompactSpace
theorem factPZ4LGK7JVS55 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factHZKIOOMRI5IH (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factVOUXTGVXBJDK : ¬(SigmaCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic4UB2S7LKD7V7 _ _ _ factYW4MVEOXA7SG factPZ4LGK7JVS55 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factRH4RO4I7DLXT : ¬(CompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factVOUXTGVXBJDK (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factML3ISSHKDDBX : ¬(CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_completelyNormalSpace
theorem factJKNNWEKGDCNL : NormalSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem factPGDFDS2ZSCS4 : T1Space TopologyByExample.RudinBernsteinSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factYW4MVEOXA7SG (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factAU6SLRJD3DJ7 : R0Space TopologyByExample.RudinBernsteinSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factPGDFDS2ZSCS4 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factYQZQCCLR3XWX : CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogicNA4FZDH3CX7X _ _ _ factJKNNWEKGDCNL factAU6SLRJD3DJ7 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factXZXDVRTYYFQF : PreconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem factSKXJXMRU2V6K : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factHZKIOOMRI5IH (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact5JWUDWEIZXGL : T0Space TopologyByExample.RudinBernsteinSpace :=
  propLogicOVQ5B3QYRHE2 _ _ factPGDFDS2ZSCS4 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factSKPQCNTQ73DW : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinBernsteinSpace :=
  propLogicB6XQEAJICZUX _ _ _ factYQZQCCLR3XWX fact5JWUDWEIZXGL (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionBBWOYPZNBV2M : Nonempty TopologyByExample.RudinBernsteinSpace := by
  have h6146 : Nonempty TopologyByExample.RudinBernsteinSpace := inferInstance
  exact h6146
theorem fact7IKPWHBBGUAG : TopologyByExample.HasClosedPoint TopologyByExample.RudinBernsteinSpace :=
  have _h6147 : Nonempty TopologyByExample.RudinBernsteinSpace := conditionBBWOYPZNBV2M
  propLogicOVQ5B3QYRHE2 _ _ factPGDFDS2ZSCS4 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factAERRPRSETPAD : ¬(PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factML3ISSHKDDBX (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factCNTY7T63BFKJ : ¬(IndiscreteTopology TopologyByExample.RudinBernsteinSpace) :=
  propLogicHSOW4744KAQM _ _ factAERRPRSETPAD (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factBBDH2276HRUJ : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem factX5PECQPP7UKX : ¬(ParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicBTI3WTX5LYSO _ _ factSKXJXMRU2V6K (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factZGJJ4TIS7EMZ : TopologyByExample.PseudonormalSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic2ONNXVYZFURY _ _ factJKNNWEKGDCNL (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factZJZV5GJEBBNX : RegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogicILAKSUV5ZV37 _ _ _ factPGDFDS2ZSCS4 factZGJJ4TIS7EMZ (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factQTSA4RYJRJHG : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic4Y7JZ2XRXGXJ _ _ _ factAU6SLRJD3DJ7 factCNTY7T63BFKJ (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factCOUQQF2HCRTR : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogicZZGHTQPGM6GV _ _ _ factJKNNWEKGDCNL factQTSA4RYJRJHG (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factOKADEIJXRYAT : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact4WFVMHCVYMRA : T25Space TopologyByExample.RudinBernsteinSpace :=
  propLogicIRMZMUXRMMDI _ _ _ fact5JWUDWEIZXGL factZJZV5GJEBBNX (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem factFJ66GZLB54OJ : T2Space TopologyByExample.RudinDowker.Space := inferInstance
theorem factNKPAZR6MP2PR : ¬(TopologyByExample.RealcompactSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinRealcompactification.not_realcompactSpace_original
theorem factRLH75OAN3P5D : ¬(CompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factFJ66GZLB54OJ factNKPAZR6MP2PR (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem factJL7SYLSCEKAJ : ¬(CompletelyNormalSpace TopologyByExample.RudinDowker.Space) := TopologyByExample.RudinDowker.not_completelyNormalSpace
theorem factHQFWA7SRLTND : ¬(PerfectlyNormalSpace TopologyByExample.RudinDowker.Space) :=
  propLogicBTI3WTX5LYSO _ _ factJL7SYLSCEKAJ (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact2X7K5V425QD4 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinDowker.Space) :=
  propLogicHSOW4744KAQM _ _ factHQFWA7SRLTND (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem factZL2SZOKA77ZY : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinDowker.Space) :=
  propLogicHSOW4744KAQM _ _ fact2X7K5V425QD4 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact22QLNYN5N3O5 : NormalSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem factN3VIUFMMGJ2C : T1Space TopologyByExample.RudinDowker.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factFJ66GZLB54OJ (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact3DTDBBQHH2DE : R0Space TopologyByExample.RudinDowker.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factN3VIUFMMGJ2C (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinDowker.Space)))
theorem factDCONKR2CUKQN : CompletelyRegularSpace TopologyByExample.RudinDowker.Space :=
  propLogicNA4FZDH3CX7X _ _ _ fact22QLNYN5N3O5 fact3DTDBBQHH2DE (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinDowker.Space)))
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
theorem factOYH7FG7CFXFB : TopologyByExample.PSpace TopologyByExample.RudinDowker.Space := inferInstance
theorem fact3EGZTJ4AHWX3 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.RudinDowker.Space :=
  propLogicB6XQEAJICZUX _ _ _ factOYH7FG7CFXFB factN3VIUFMMGJ2C (fun _ _ ↦ «conditional_rule.p-space-sequentially-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact43MHPANRI4HL : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogic2ONNXVYZFURY _ _ fact3EGZTJ4AHWX3 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem factKWSVUAJMO7V6 : ¬(LocallyPathConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogic7P4VMALEVM6E _ _ _ fact43MHPANRI4HL fact4OE6FOW6U4AL (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinDowker.Space)))
theorem factJXY2DMJ4U74Q : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogicHSOW4744KAQM _ _ factKWSVUAJMO7V6 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact75FZECZXR553 : TopologyByExample.PseudonormalSpace TopologyByExample.RudinDowker.Space :=
  propLogic2ONNXVYZFURY _ _ fact22QLNYN5N3O5 (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.RudinDowker.Space)))
theorem factAEY3XN2F2SZU : RegularSpace TopologyByExample.RudinDowker.Space :=
  propLogicILAKSUV5ZV37 _ _ _ factN3VIUFMMGJ2C fact75FZECZXR553 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.RudinDowker.Space)))
theorem factTKFJ7WCAAFGJ : ZeroDimensionalSpace TopologyByExample.RudinDowker.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factOYH7FG7CFXFB factAEY3XN2F2SZU (fun _ _ ↦ «conditional_rule.p-space-regular-zero-dimensional» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact6IYXZ3GQ3VF3 : ¬(LocallyConnectedSpace TopologyByExample.RudinDowker.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factTKFJ7WCAAFGJ factHQFWA7SRLTND (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinDowker.Space)))
theorem fact5SFW2ZB62BLK : ¬(ParacompactSpace TopologyByExample.RudinDowker.Space) :=
  propLogicBTI3WTX5LYSO _ _ factUR77AOQ5K5V4 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinDowker.Space)))
theorem factPIKTRPWHRSCP : TotallySeparatedSpace TopologyByExample.RudinDowker.Space :=
  propLogicILAKSUV5ZV37 _ _ _ factTKFJ7WCAAFGJ factCIXP5TYGSKCH (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RudinDowker.Space)))
theorem factEMFOK53HTOOZ : TotallyDisconnectedSpace TopologyByExample.RudinDowker.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factPIKTRPWHRSCP (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinDowker.Space)))
theorem factDRNIDFBQ5JVS : T25Space TopologyByExample.RudinDowker.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factCIXP5TYGSKCH factAEY3XN2F2SZU (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.RudinDowker.Space)))
theorem factQJRF3AYFAWBA : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.ScatteredOmegaOneInterval) := TopologyByExample.ScatteredOmegaOneInterval.not_biconnectedSpace
theorem factWWC42J5TQ3QG : ¬(CompactSpace TopologyByExample.ScatteredOmegaOneInterval) := TopologyByExample.CompactParacompactProfiles.scatteredOmegaOneInterval_not_compactSpace
theorem fact6DS6L7Y6XJ27 : ¬(CompletelyNormalSpace TopologyByExample.ScatteredOmegaOneInterval) := TopologyByExample.ScatteredOmegaOneInterval.not_completelyNormalSpace
theorem factWMCHSHG3WOAC : PreconnectedSpace TopologyByExample.ScatteredOmegaOneInterval := TopologyByExample.ScatteredOmegaOneInterval.preconnectedSpace
theorem factZA5MGD47LXD5 : CountablyCompactSpace TopologyByExample.ScatteredOmegaOneInterval := TopologyByExample.ScatteredOmegaOneInterval.countablyCompactSpace
theorem fact5BMNGDA7P6G2 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.ScatteredOmegaOneInterval) := TopologyByExample.ScatteredOmegaOneInterval.not_finiteRank
theorem fact36EPAHMNKQXK : ¬(DiscreteTopology TopologyByExample.ScatteredOmegaOneInterval) :=
  propLogicHSOW4744KAQM _ _ fact5BMNGDA7P6G2 (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.ScatteredOmegaOneInterval)))
theorem factIDT4BBQTUAD2 : TopologyByExample.ScatteredSpace TopologyByExample.ScatteredOmegaOneInterval := TopologyByExample.ScatteredOmegaOneInterval.scatteredSpace
theorem factHJV5PNIEOVJC : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ScatteredOmegaOneInterval) := TopologyByExample.ScatteredOmegaOneInterval.not_stronglyConnectedSpace
theorem factOCGDZSVRAKSB : T0Space TopologyByExample.ScatteredOmegaOneInterval :=
  propLogic2ONNXVYZFURY _ _ factIDT4BBQTUAD2 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ScatteredOmegaOneInterval)))
theorem factOOMEE52OQVSC : ¬(TotallyDisconnectedSpace TopologyByExample.ScatteredOmegaOneInterval) :=
  propLogic35ABAMOZBBM3 _ _ _ factWMCHSHG3WOAC fact36EPAHMNKQXK (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ScatteredOmegaOneInterval)))
theorem fact4PVQIOYZL6SK : CompactSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.compactSpace
theorem factQCDGKTU24EUB : CompletelyNormalSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.completelyNormalSpace
theorem factEWMUH452WCHG : TopologyByExample.PathPreconnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic2ONNXVYZFURY _ _ factXDADY2HL4DNO (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact22Y5W4RLA6UK : PreconnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factEWMUH452WCHG (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact7HSII5AGWJRE : CountablyCompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic2ONNXVYZFURY _ _ fact4PVQIOYZL6SK (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SierpinskiCircle)))
theorem factMFSK4HPDV3TL : TopologyByExample.CountablyParacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic2ONNXVYZFURY _ _ fact7HSII5AGWJRE (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem factJOSBQCRLGNFA : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factMFSK4HPDV3TL (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem factJAKTIH62FXUY : TopologyByExample.HasClosedPoint TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.hasClosedPoint
theorem factHD3H4PUW6X6S : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_stronglyConnectedSpace
theorem factV5MSYBAVNGTL : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.SierpinskiCircle) :=
  propLogicPO62FX7M2V75 _ _ _ fact7WF3VRN6RKD6 factHD3H4PUW6X6S (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-strongly-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem factBCV7755PWVR7 : NormalSpace TopologyByExample.SierpinskiCircle :=
  propLogic2ONNXVYZFURY _ _ factQCDGKTU24EUB (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SierpinskiCircle)))
theorem factQAHAMH56SM26 : ParacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic2ONNXVYZFURY _ _ fact4PVQIOYZL6SK (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem factFTGRCUCDQOWD : TopologyByExample.AlmostDiscreteSpace Prop := TopologyByExample.sierpinski_almost
theorem factVPTWNRAD73TK : TopologyByExample.ScatteredSpace Prop :=
  propLogic2ONNXVYZFURY _ _ factFTGRCUCDQOWD (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (Prop)))
theorem factPMOIWSQCAUFM : ¬(DiscreteTopology Prop) :=
  propLogic5WFBFOOQH3TN _ _ factFTGRCUCDQOWD (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (Prop)))
theorem factWVZ4GR6L5JMD : ¬(Subsingleton Prop) :=
  propLogicBTI3WTX5LYSO _ _ factPMOIWSQCAUFM (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Prop)))
theorem factDYSNGVCPZHTV : ¬(TopologyByExample.ArcConnectedSpace Prop) :=
  propLogicPO62FX7M2V75 _ _ _ factVPTWNRAD73TK factWVZ4GR6L5JMD (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Prop)))
theorem factSTSGGNFX7QDY : Finite Prop := inferInstance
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
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionFDZYILKKAJAM : Nonempty Prop := by
  have h6268 : Nonempty Prop := inferInstance
  exact h6268
theorem factOLMNEGZDUT3Q : TopologyByExample.HasClosedPoint Prop :=
  have _h6269 : Nonempty Prop := conditionFDZYILKKAJAM
  propLogicB6XQEAJICZUX _ _ _ factUZIQASVHBG4V factZ2JRGUGOX6HL (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Prop)))
theorem factEW5B27WWMUDV : PreirreducibleSpace Prop := TopologyByExample.Sierpinski.preirreducibleSpace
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
theorem factFGGWYASU55VB : TotallySeparatedSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.totallySeparatedSpace
theorem factTAG235C42F5D : T2Space TopologyByExample.SolomonScattered :=
  propLogicOVQ5B3QYRHE2 _ _ factFGGWYASU55VB (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SolomonScattered)))
theorem factFFOR7I24ONXF : ¬(NormalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_normalSpace
theorem fact2X2HCPJPCB6N : ¬(CompactSpace TopologyByExample.SolomonScattered) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factTAG235C42F5D factFFOR7I24ONXF (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem factPCF22HWNEESN : TopologyByExample.ScatteredSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.scatteredSpace
theorem factXWW2BUX6HY4E : ¬(ZeroDimensionalSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_zeroDimensionalSpace
theorem factWRHEEJHAABUG : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogicNXLAYIACK4BU _ _ _ factPCF22HWNEESN factXWW2BUX6HY4E (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem factNXF6NZHF2XG2 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SolomonScattered) :=
  propLogicHSOW4744KAQM _ _ factWRHEEJHAABUG (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.SolomonScattered)))
theorem fact2YGRKEVQFCFQ : ¬(CompletelyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogicHSOW4744KAQM _ _ factFFOR7I24ONXF (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.SolomonScattered)))
theorem factIY4P6B7XQYOC : CompletelyRegularSpace TopologyByExample.SolomonScattered := TopologyByExample.SolomonScattered.completelyRegularSpace
theorem factERJSTHB4MAUW : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.SolomonScattered) := TopologyByExample.SolomonScattered.not_countablyMetacompactSpace
theorem factYARL2GBHLS5X : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogicBTI3WTX5LYSO _ _ factERJSTHB4MAUW (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SolomonScattered)))
theorem factBBNXO4YZLJFH : ¬(DiscreteTopology TopologyByExample.SolomonScattered) :=
  propLogicHSOW4744KAQM _ _ factXWW2BUX6HY4E (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.SolomonScattered)))
theorem factTUPRQDCEKNCH : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.SolomonScattered :=
  propLogicOVQ5B3QYRHE2 _ _ factFGGWYASU55VB (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.SolomonScattered)))
theorem factEIHW6AQT5KIA : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic4UB2S7LKD7V7 _ _ _ factPCF22HWNEESN factBBNXO4YZLJFH (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem factLIVEWRBV2FQM : TotallyDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogicOVQ5B3QYRHE2 _ _ factFGGWYASU55VB (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem factWTGTFQPOIRPB : ¬(LocallyConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogic4UB2S7LKD7V7 _ _ _ factLIVEWRBV2FQM factBBNXO4YZLJFH (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SolomonScattered)))
theorem factU7WEDWTC54YR : ¬(LocallyPathConnectedSpace TopologyByExample.SolomonScattered) :=
  propLogicBTI3WTX5LYSO _ _ factWTGTFQPOIRPB (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SolomonScattered)))
theorem factLQMX7XWHNW2K : ¬(ParacompactSpace TopologyByExample.SolomonScattered) :=
  propLogicBTI3WTX5LYSO _ _ factYARL2GBHLS5X (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.SolomonScattered)))
theorem factMBVUF7YK3KZF : ¬(PerfectlyNormalSpace TopologyByExample.SolomonScattered) :=
  propLogicBTI3WTX5LYSO _ _ fact2YGRKEVQFCFQ (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SolomonScattered)))
theorem factWI44P6RKQ3JR : RegularSpace TopologyByExample.SolomonScattered :=
  propLogic2ONNXVYZFURY _ _ factIY4P6B7XQYOC (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SolomonScattered)))
theorem factP2QTL6OPRDHK : T0Space TopologyByExample.SolomonScattered :=
  propLogic2ONNXVYZFURY _ _ factPCF22HWNEESN (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.SolomonScattered)))
theorem factJOM3GR6LJRBY : T1Space TopologyByExample.SolomonScattered :=
  propLogicOVQ5B3QYRHE2 _ _ factTAG235C42F5D (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SolomonScattered)))
theorem factD5QOOHGALF2X : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SolomonScattered :=
  propLogic2ONNXVYZFURY _ _ factLIVEWRBV2FQM (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.SolomonScattered)))
theorem factVJV4G63HX2PD : T25Space TopologyByExample.SolomonScattered :=
  propLogic2ONNXVYZFURY _ _ factFGGWYASU55VB (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.SolomonScattered)))
theorem fact4FCTI3SEVSAG : T2Space TopologyByExample.StationaryGraph.SpaceTS := inferInstance
theorem factFN3VUBDPXSSA : TopologyByExample.ScatteredSpace TopologyByExample.StationaryGraph.SpaceTS := inferInstance
theorem factZ5F2GAEM2JU6 : ¬(ZeroDimensionalSpace TopologyByExample.StationaryGraph.SpaceTS) := TopologyByExample.StationaryGraph.SpaceTS.not_zeroDimensionalSpace
theorem factFCAQMNGQPCZG : ¬(ParacompactSpace TopologyByExample.StationaryGraph.SpaceTS) :=
  propLogic2SQ2YRDKP7F7 _ _ _ _ fact4FCTI3SEVSAG factFN3VUBDPXSSA factZ5F2GAEM2JU6 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.StationaryGraph.SpaceTS)))
theorem factWKCWJXSFPAOI : ¬(CompactSpace TopologyByExample.StationaryGraph.SpaceTS) :=
  propLogicHSOW4744KAQM _ _ factFCAQMNGQPCZG (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.StationaryGraph.SpaceTS)))
theorem factIPTIUKJDZ5YA : NormalSpace TopologyByExample.StationaryGraph.SpaceTS := inferInstance
theorem fact4PYHHPW7SPKW : T1Space TopologyByExample.StationaryGraph.SpaceTS :=
  propLogicOVQ5B3QYRHE2 _ _ fact4FCTI3SEVSAG (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.StationaryGraph.SpaceTS)))
theorem factHYI56GCEJIUZ : R0Space TopologyByExample.StationaryGraph.SpaceTS :=
  propLogicOVQ5B3QYRHE2 _ _ fact4PYHHPW7SPKW (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.StationaryGraph.SpaceTS)))
theorem factYAF26L2GI3EZ : CompletelyRegularSpace TopologyByExample.StationaryGraph.SpaceTS :=
  propLogicNA4FZDH3CX7X _ _ _ factIPTIUKJDZ5YA factHYI56GCEJIUZ (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.StationaryGraph.SpaceTS)))
theorem factKOBCWMRDXA3G : TotallySeparatedSpace TopologyByExample.StationaryGraph.SpaceTS := inferInstance
theorem factPMYBMTXFB6Y4 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.StationaryGraph.SpaceTS :=
  propLogicOVQ5B3QYRHE2 _ _ factKOBCWMRDXA3G (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.StationaryGraph.SpaceTS)))
theorem factWSJUYKMBGOW2 : TopologyByExample.PseudonormalSpace TopologyByExample.StationaryGraph.SpaceTS :=
  propLogic2ONNXVYZFURY _ _ factIPTIUKJDZ5YA (fun _ ↦ «conditional_rule.normal-implies-pseudonormal» (X := (TopologyByExample.StationaryGraph.SpaceTS)))
theorem fact5J57AT7USCYQ : RegularSpace TopologyByExample.StationaryGraph.SpaceTS :=
  propLogicILAKSUV5ZV37 _ _ _ fact4PYHHPW7SPKW factWSJUYKMBGOW2 (fun _ _ ↦ «conditional_rule.t1-pseudonormal-implies-regular» (X := (TopologyByExample.StationaryGraph.SpaceTS)))
theorem factOGCYEBXVSRHP : T0Space TopologyByExample.StationaryGraph.SpaceTS :=
  propLogic2ONNXVYZFURY _ _ factFN3VUBDPXSSA (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.StationaryGraph.SpaceTS)))
theorem factB6YUP6CHI3PU : TotallyDisconnectedSpace TopologyByExample.StationaryGraph.SpaceTS :=
  propLogicOVQ5B3QYRHE2 _ _ factKOBCWMRDXA3G (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.StationaryGraph.SpaceTS)))
theorem factALVBZPT35XEU : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.StationaryGraph.SpaceTS :=
  propLogic2ONNXVYZFURY _ _ factB6YUP6CHI3PU (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.StationaryGraph.SpaceTS)))
theorem factXLJU2XKWSDN5 : T25Space TopologyByExample.StationaryGraph.SpaceTS :=
  propLogic2ONNXVYZFURY _ _ factKOBCWMRDXA3G (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.StationaryGraph.SpaceTS)))
theorem fact7DIWDRK3OCSP : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem factAWDY676TP3JI : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem factZYVBSHVABCEX : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem factEEF7DFNB5WUF : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Telophase) :=
  propLogicPO62FX7M2V75 _ _ _ factAWDY676TP3JI factZYVBSHVABCEX (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem factUF4TNMEGZRYT : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem factSNO65WJM3YOZ : PreconnectedSpace TopologyByExample.Telophase :=
  propLogicOVQ5B3QYRHE2 _ _ factAWDY676TP3JI (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem factWDB7CVTS5JNY : CountablyCompactSpace TopologyByExample.Telophase :=
  propLogic2ONNXVYZFURY _ _ factUF4TNMEGZRYT (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Telophase)))
theorem factFSVCIL53NTIC : TopologyByExample.CountablyParacompactSpace TopologyByExample.Telophase :=
  propLogic2ONNXVYZFURY _ _ factWDB7CVTS5JNY (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.Telophase)))
theorem factJQ22LRS2INU3 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Telophase :=
  propLogicOVQ5B3QYRHE2 _ _ factFSVCIL53NTIC (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Telophase)))
theorem fact7Q57PEG23H5F : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionPWVNCKLMD3EJ : Nonempty TopologyByExample.Telophase := by
  have h6362 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h6362
theorem factPFDWXWZOSCLK : TopologyByExample.HasClosedPoint TopologyByExample.Telophase :=
  have _h6363 : Nonempty TopologyByExample.Telophase := conditionPWVNCKLMD3EJ
  propLogicOVQ5B3QYRHE2 _ _ fact7Q57PEG23H5F (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Telophase)))
theorem factKMFDFZ5QUUIK : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Telophase) :=
  propLogicBTI3WTX5LYSO _ _ factEEF7DFNB5WUF (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Telophase)))
theorem factKB46EFCC5WIX : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.locallyArcConnectedSpace
theorem factKKJE6V7SEH4J : LocallyPathConnectedSpace TopologyByExample.Telophase :=
  propLogic2ONNXVYZFURY _ _ factKB46EFCC5WIX (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Telophase)))
theorem factEI4HG3BXJUM2 : LocallyConnectedSpace TopologyByExample.Telophase :=
  propLogicOVQ5B3QYRHE2 _ _ factKKJE6V7SEH4J (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Telophase)))
theorem fact7WFT5BRNTGY3 : ParacompactSpace TopologyByExample.Telophase :=
  propLogic2ONNXVYZFURY _ _ factUF4TNMEGZRYT (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.Telophase)))
theorem factEMXRLOSQQDSA : T0Space TopologyByExample.Telophase :=
  propLogicOVQ5B3QYRHE2 _ _ fact7Q57PEG23H5F (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact6VTBONMN332A : TopologyByExample.MetacompactSpace TopologyByExample.ThomasCorkscrew.Space := TopologyByExample.ThomasCorkscrew.metacompactSpace
theorem factAWRRDMLEG3QS : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ThomasCorkscrew.Space :=
  propLogicOVQ5B3QYRHE2 _ _ fact6VTBONMN332A (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem factBWWRSSMMKWYS : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.ThomasCorkscrew.Space) := TopologyByExample.ThomasCorkscrew.not_countablyParacompactSpace
theorem factOM3WXUMBCPGS : ¬(NormalSpace TopologyByExample.ThomasCorkscrew.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factAWRRDMLEG3QS factBWWRSSMMKWYS (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem factOKQOEDUVFUHZ : ¬(CompletelyNormalSpace TopologyByExample.ThomasCorkscrew.Space) :=
  propLogicHSOW4744KAQM _ _ factOM3WXUMBCPGS (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem factWMXEDRR4OJ3D : TopologyByExample.ScatteredSpace TopologyByExample.ThomasCorkscrew.Space := TopologyByExample.ThomasCorkscrew.scatteredSpace
theorem factUWFP7MIR3JMD : T0Space TopologyByExample.ThomasCorkscrew.Space :=
  propLogic2ONNXVYZFURY _ _ factWMXEDRR4OJ3D (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem factQYKQERBXIFCU : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ThomasCorkscrew.Space) := TopologyByExample.ThomasCorkscrew.not_functionallyHausdorffSpace
theorem factK5DCCYBE6S5I : ¬(CompletelyRegularSpace TopologyByExample.ThomasCorkscrew.Space) :=
  propLogicT6Q6UI2ZKA6R _ _ _ factUWFP7MIR3JMD factQYKQERBXIFCU (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem factMEIHWU6I7F4W : ¬(FirstCountableTopology TopologyByExample.ThomasCorkscrew.Space) := TopologyByExample.ThomasCorkscrew.not_firstCountableTopology
theorem fact2YP25LMEKO3B : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ThomasCorkscrew.Space) :=
  propLogicBTI3WTX5LYSO _ _ factMEIHWU6I7F4W (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem factP2Y56K626ZIZ : ¬(ParacompactSpace TopologyByExample.ThomasCorkscrew.Space) :=
  propLogicBTI3WTX5LYSO _ _ factBWWRSSMMKWYS (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem factKCVK7MMGXHAX : ¬(PerfectlyNormalSpace TopologyByExample.ThomasCorkscrew.Space) :=
  propLogicBTI3WTX5LYSO _ _ factBWWRSSMMKWYS (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem factLUSUWR4YSKFM : RegularSpace TopologyByExample.ThomasCorkscrew.Space := inferInstance
theorem fact5NHOXZJGUAOG : R0Space TopologyByExample.ThomasCorkscrew.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factLUSUWR4YSKFM (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem factHFDWEDYQ7YDY : R1Space TopologyByExample.ThomasCorkscrew.Space :=
  propLogicOVQ5B3QYRHE2 _ _ factLUSUWR4YSKFM (fun _ ↦ «conditional_rule.regular-implies-r1» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem factY7KENJOK5QZG : T1Space TopologyByExample.ThomasCorkscrew.Space :=
  propLogicVXPYTCAQVOBL _ _ _ fact5NHOXZJGUAOG factUWFP7MIR3JMD (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem fact67CM4DPQMKXA : T2Space TopologyByExample.ThomasCorkscrew.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factHFDWEDYQ7YDY factUWFP7MIR3JMD (fun _ _ ↦ «conditional_rule.r1-t0-implies-t2» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem factUP2MTBHQHKOR : TotallyDisconnectedSpace TopologyByExample.ThomasCorkscrew.Space :=
  propLogicVXPYTCAQVOBL _ _ _ factWMXEDRR4OJ3D factY7KENJOK5QZG (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem factRL7AZJWBQFM6 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ThomasCorkscrew.Space :=
  propLogic2ONNXVYZFURY _ _ factUP2MTBHQHKOR (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem factSLUMWNXTAOHU : ¬(TotallySeparatedSpace TopologyByExample.ThomasCorkscrew.Space) :=
  propLogicBTI3WTX5LYSO _ _ factQYKQERBXIFCU (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem factZYFL5AON2XKO : T25Space TopologyByExample.ThomasCorkscrew.Space :=
  propLogicIRMZMUXRMMDI _ _ _ factUWFP7MIR3JMD factLUSUWR4YSKFM (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem factVSFTGLOIXFUQ : ¬(ZeroDimensionalSpace TopologyByExample.ThomasCorkscrew.Space) :=
  propLogicCEAWPNL42FWE _ _ _ factUWFP7MIR3JMD factSLUMWNXTAOHU (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ThomasCorkscrew.Space)))
theorem fact2S6KWFQYHXLP : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem factCFKPIBRE5HEI : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.TwoLimitSequence) :=
  propLogicPO62FX7M2V75 _ _ _ fact2S6KWFQYHXLP factLT7DNC7WZHNH (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.TwoLimitSequence)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem conditionGE4B7VNLQCK7 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h6412 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h6412
theorem factY6DPJYHAOALL : TopologyByExample.HasClosedPoint TopologyByExample.TwoLimitSequence :=
  have _h6413 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  propLogicOVQ5B3QYRHE2 _ _ factDI6CL75Q2AM7 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.TwoLimitSequence)))
theorem factELW42UGKQ7VK : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic4UB2S7LKD7V7 _ _ _ fact2S6KWFQYHXLP factKP5WLMSYAQEF (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem factWCAG2N2K3IX7 : ¬(LocallyPathConnectedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic7P4VMALEVM6E _ _ _ factYBSJ6U7RSKOC factKP5WLMSYAQEF (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem factOQZ7JPJKJVMK : ParacompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic2ONNXVYZFURY _ _ factHJTCJOBWNTJW (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.TwoLimitSequence)))
theorem factMIUB5F4VYLMK : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogicAHLBXSEGHYIE _ _ factRWZCM33Q5576 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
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
theorem factJB7SMD5TF3Z4 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factBUO3QXKKVK6S : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic2ONNXVYZFURY _ _ factQPWFS6TDLV5P (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factT35NGZVWZZ2M : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogicAHLBXSEGHYIE _ _ fact6Q55BFPMECK2 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factIR6YKFUAG4RE : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogicHJ7NRQ5DKLIA _ _ _ factNO6NOUCW5437 factC56MV2ZHP7Y7 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factXKURGQKA4QRT : ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic4PMWLDHUWOJX _ _ fact6AVYWI3SI6JE («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem fact72YJWX2R3RM5 : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier)) :=
  propLogic2ONNXVYZFURY _ _ factXBXGF4IKLTHN (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factSWBN3CX6MHZ2 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.BernsteinPlane.carrier))) :=
  propLogicSJZDL4U7BEWE _ _ factRWZCM33Q5576 («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.BernsteinPlane.carrier)))
theorem factPEL6SQYOUMRL : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  have _h6450 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-biconnected» (X := (CofiniteTopology ℕ)))
theorem factL4AHPV3R3B2A : CompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  have _h6453 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  propLogic2ONNXVYZFURY _ _ factVBONXKV6KFI6 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (CofiniteTopology ℕ)))
theorem factOTINCO5YCYFY : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (CofiniteTopology ℕ)))
theorem factHNDY57KP2L52 : PreconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogicOVQ5B3QYRHE2 _ _ factOTINCO5YCYFY (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (CofiniteTopology ℕ))))
theorem factFEZI363XIOXI : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogicSJJIIGOIWS2F _ _ factTOAPFEAIKRAP («conditional_rule.uniform-cone-countably-metacompact» (X := (CofiniteTopology ℕ)))
theorem factATNP6WWTTQVV : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ factPEL6SQYOUMRL (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.UniformCone (CofiniteTopology ℕ))))
theorem factY3LNZQTEOF2V : LocallyConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic2ONNXVYZFURY _ _ factHINWTWZAKKGF (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (CofiniteTopology ℕ)))
theorem factWSFI35IXMOBQ : ParacompactSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogic4PMWLDHUWOJX _ _ factIQOUPIB7CMF3 («conditional_rule.uniform-cone-paracompact» (X := (CofiniteTopology ℕ)))
theorem factZ5OXQYORB67M : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  have _h6468 : Nonempty (CofiniteTopology ℕ) := conditionOZY6SENHPORN
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem factJ7D4ND65PGIB : ¬(Subsingleton (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogicBTI3WTX5LYSO _ _ factPEL6SQYOUMRL (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniformCone (CofiniteTopology ℕ))))
theorem factOSDHQ6PS2ZKV : T0Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogicSJJIIGOIWS2F _ _ factPB6WJRHL67RS («conditional_rule.uniform-cone-t0» (X := (CofiniteTopology ℕ)))
theorem factNSFJUVUNJJZV : T1Space (TopologyByExample.UniformCone (CofiniteTopology ℕ)) :=
  propLogicSJJIIGOIWS2F _ _ fact3VXDTSFHJJO3 («conditional_rule.uniform-cone-t1» (X := (CofiniteTopology ℕ)))
theorem factTJGU5ZO3PE3Y : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (CofiniteTopology ℕ))) :=
  propLogicCEAWPNL42FWE _ _ _ factOTINCO5YCYFY factJ7D4ND65PGIB (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.UniformCone (CofiniteTopology ℕ))))
theorem factEIWS37XJHQQV : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-arc-connected-unconditional» (X := (TopologyByExample.KirchSpace)))
theorem factIEFM3VH4JPUG : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h6481 : Nonempty TopologyByExample.KirchSpace := conditionQ5XKH4GOKUXZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem factXLWQWSEJJ32M : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogicAHLBXSEGHYIE _ _ factHA7PWVO7PWKA («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact23MHYYWY4KDE : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogicAHLBXSEGHYIE _ _ factDA6KE2TDRBKS («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem fact5E6WQALUEEJ5 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogicSJZDL4U7BEWE _ _ factZKWCOUGDBXVA («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem factW7V3WSTK5FCV : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem factSCN7DQMBXBW4 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogicOVQ5B3QYRHE2 _ _ factW7V3WSTK5FCV (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem factPIWRJYECCNWS : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogicSJJIIGOIWS2F _ _ factS542SWNQB7MH («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem factSSL7RQNW47Q2 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem factG2PSSGBYAK3Q : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic2ONNXVYZFURY _ _ fact2FJSDYNQXFZ7 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem factQYMFYFF5RUS7 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogicAHLBXSEGHYIE _ _ factWCHVW2ZWDZV4 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.KirchSpace)))
theorem factL2XJRYU62LZE : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogicAHLBXSEGHYIE _ _ factO7RYPEUFPFE7 («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.KirchSpace)))
theorem factZENXEBXMLDKE : ¬(ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogicNKU4AAMQSKQG _ _ factVABKOPBO4C4C («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem factMQI23BA2UITZ : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogicNKU4AAMQSKQG _ _ factGTI45XBTU54W («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact6POQUZ47I4HO : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogicAHLBXSEGHYIE _ _ factX4K637SIL5ES («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.KirchSpace)))
theorem factEO2VUVAFVTHW : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  have _h6510 : Nonempty TopologyByExample.KirchSpace := conditionQ5XKH4GOKUXZ
  propLogicR6E4PL2BOPDS _ («conditional_rule.uniform-cone-not-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact6JK23JWZL466 : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogicBTI3WTX5LYSO _ _ factIEFM3VH4JPUG (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem fact4RZ5332JGRQ2 : T0Space (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogicSJJIIGOIWS2F _ _ factDTFJOFB66WGZ («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.KirchSpace)))
theorem factZGKCBJWMKU5B : T1Space (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogicSJJIIGOIWS2F _ _ factXOWJBBV22YCP («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.KirchSpace)))
theorem factLWZBROS3IR5O : T2Space (TopologyByExample.UniformCone (TopologyByExample.KirchSpace)) :=
  propLogic2ONNXVYZFURY _ _ factC5BYSZFTHPMS (fun _ ↦ «conditional_rule.uniform-cone-t2» (X := (TopologyByExample.KirchSpace)))
theorem factE6Y2UF4PJMUD : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogicCEAWPNL42FWE _ _ _ factW7V3WSTK5FCV fact6JK23JWZL466 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))))
theorem factSHIJ5FQIRUA2 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UniformCone (TopologyByExample.KirchSpace))) :=
  propLogicSJZDL4U7BEWE _ _ factHA7PWVO7PWKA («conditional_rule.uniform-cone-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
theorem factDZ7UYE74I6DT : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KnasterTychonoffPlankBouquet)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-arc-connected-unconditional» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factEFAYB33OVEGV : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.KnasterTychonoffPlankBouquet))) :=
  propLogicAHLBXSEGHYIE _ _ factLJHCUDYWVC5P («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factENQXU6Z4K57Z : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.KnasterTychonoffPlankBouquet))) :=
  propLogicAHLBXSEGHYIE _ _ factTPOVYHNKL5AQ («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factCZSDA6ZE7J2F : CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.KnasterTychonoffPlankBouquet)) :=
  propLogicSJJIIGOIWS2F _ _ factGYGXSYY2J4FW («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factO4IZWBRYTLHI : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KnasterTychonoffPlankBouquet)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factIOQWGHAAMYFQ : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KnasterTychonoffPlankBouquet)) :=
  propLogicOVQ5B3QYRHE2 _ _ factO4IZWBRYTLHI (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.KnasterTychonoffPlankBouquet))))
theorem fact452V77TEJ4TH : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.KnasterTychonoffPlankBouquet)) :=
  propLogicSJJIIGOIWS2F _ _ fact2PAGRUBFVMMX («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factBG4RJZIQE5YE : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KnasterTychonoffPlankBouquet))) :=
  propLogicAHLBXSEGHYIE _ _ factHETSSI5AHRSR («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem fact23JUMNKTHNZU : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.KnasterTychonoffPlankBouquet))) :=
  propLogicAHLBXSEGHYIE _ _ factGHRGUVILFE22 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factMYRSRQVQBIYR : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.KnasterTychonoffPlankBouquet)) :=
  propLogicHJ7NRQ5DKLIA _ _ _ factP5YC36Y5MLBG factZDGZZ75LSGM4 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factDDYUION264IF : ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.KnasterTychonoffPlankBouquet)) :=
  propLogic4PMWLDHUWOJX _ _ fact53VJ4KHE7EKN («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem fact6UFLODKVIXAV : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.KnasterTychonoffPlankBouquet))) :=
  propLogicNKU4AAMQSKQG _ _ factNBNCGPBASD4X («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factDU3VN2LJ2B3U : RegularSpace (TopologyByExample.UniformCone (TopologyByExample.KnasterTychonoffPlankBouquet)) :=
  propLogic2ONNXVYZFURY _ _ factK4NDFXEW7RJC (fun _ ↦ «conditional_rule.uniform-cone-regular» (X := (TopologyByExample.KnasterTychonoffPlankBouquet)))
theorem factFIVIK3NTRYF5 : TopologyByExample.ArcConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TwoLimitSequence)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-arc-connected-unconditional» (X := (TopologyByExample.TwoLimitSequence)))
theorem factWSQDGONOWKGP : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.TwoLimitSequence)) :=
  have _h6553 : Nonempty TopologyByExample.TwoLimitSequence := conditionGE4B7VNLQCK7
  propLogic2ONNXVYZFURY _ _ factHJTCJOBWNTJW (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact5EHP5LBYEUUD : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicAHLBXSEGHYIE _ _ factQ5GYVL4DU3TD («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.TwoLimitSequence)))
theorem factV7TRGHBXI7E3 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicSJZDL4U7BEWE _ _ factATYEMI4WHKP5 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.TwoLimitSequence)))
theorem factCO7XOOGNVP5S : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TwoLimitSequence)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.TwoLimitSequence)))
theorem factRFIESTBUSBKS : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TwoLimitSequence)) :=
  propLogicOVQ5B3QYRHE2 _ _ factCO7XOOGNVP5S (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.TwoLimitSequence))))
theorem factYQNZUWVKSQVH : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.TwoLimitSequence)) :=
  propLogicSJJIIGOIWS2F _ _ fact6MPMAGT5BTDO («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.TwoLimitSequence)))
theorem factAWI4UDD36ABQ : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicAHLBXSEGHYIE _ _ fact4RQD2PYBKWIY («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.TwoLimitSequence)))
theorem factWSQEQHHQ4DHV : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicAHLBXSEGHYIE _ _ factWCAG2N2K3IX7 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact73WK2OYXXO57 : ¬(NormalSpace (TopologyByExample.UniformCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicAHLBXSEGHYIE _ _ fact5TPDP6M7GTEQ («conditional_rule.uniform-cone-normal-reflection» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact77BOLENLPU6E : ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.TwoLimitSequence)) :=
  propLogic4PMWLDHUWOJX _ _ factOQZ7JPJKJVMK («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.TwoLimitSequence)))
theorem factODT3A2L4C4Q4 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicNKU4AAMQSKQG _ _ factP6DJSQQ7GPAX («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.TwoLimitSequence)))
theorem factVQHQP6HUI75O : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.TwoLimitSequence))) :=
  propLogicAHLBXSEGHYIE _ _ factQSI4SAOUI3B7 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.TwoLimitSequence)))
theorem factJO6OOQ5KKPNR : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem factZSLIHLRR7CCA : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
theorem factQYHUECZVDCI4 : TopologyByExample.SubmetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factKAGAYRYOVDX6 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact6UNJYDXNIZGC : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.WarsawCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factQYHUECZVDCI4 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.WarsawCircle)))
theorem factURPVAAIPVYSX : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ factJO6OOQ5KKPNR (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factICOANTJ75FHF : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogicBTI3WTX5LYSO _ _ factWTWTFZBQYAJ5 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factV6NHPSEIXCTT : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.WarsawCircle) :=
  have _h6587 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogic35ABAMOZBBM3 _ _ _ fact7E4CECTIEM7S factZSLIHLRR7CCA (fun _ _ ↦ «conditional_rule.compact-ultraconnected-nonempty-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem factILIRS7GRMIZZ : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.WarsawCircle) :=
  propLogicRNB542FS6ZTL _ _ _ _ factURPVAAIPVYSX factICOANTJ75FHF factV6NHPSEIXCTT (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.WarsawCircle)) (h3 := h3))
theorem factLZ4HLW4ZDCPJ : ¬(IndiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogicHSOW4744KAQM _ _ factICOANTJ75FHF (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem factSBR3RJSXBGRU : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogicHSOW4744KAQM _ _ factICOANTJ75FHF (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact66LLZK3TRYVF : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h6596 : Nonempty TopologyByExample.WarsawCircle := conditionEZYW4T4Q7QP5
  propLogicBTI3WTX5LYSO _ _ factZSLIHLRR7CCA (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem factL6XWXCO32MEV : ¬(TopologyByExample.ScatteredSpace TopologyByExample.WarsawCircle) :=
  propLogicZZGHTQPGM6GV _ _ _ factJO6OOQ5KKPNR fact66LLZK3TRYVF (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem factYC6EWSMTBCVS : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogicCEAWPNL42FWE _ _ _ factFHHHRMQ3MDYR factLZ4HLW4ZDCPJ (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.WarsawCircle)))
theorem factLJUOH6VMLBJH : T0Space TopologyByExample.WarsawCircle :=
  propLogicOVQ5B3QYRHE2 _ _ factKQ2TPVND6JR5 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.WarsawCircle)))
theorem factOCNGKZLOGZR2 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogicCEAWPNL42FWE _ _ _ factURPVAAIPVYSX fact66LLZK3TRYVF (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem factNZOA734VALSW : T25Space TopologyByExample.WarsawCircle :=
  propLogic2ONNXVYZFURY _ _ fact6UNJYDXNIZGC (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.WarsawCircle)))
theorem factV2OHEKDXZGQN : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Balogh.Arcs) (OnePoint TopologyByExample.LongRay))) :=
  propLogic2CDXCYX5YMVP _ _ _ _ _ factGMDGPGXPQVHP fact53G3NJM2MLTD factSU4VYALBAPQL («conditional_rule.wedge-compact» (X := (TopologyByExample.Balogh.Arcs)) (Y := (OnePoint TopologyByExample.LongRay)))
theorem factVCEMT4UGOSCS : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Balogh.Arcs) (OnePoint TopologyByExample.LongRay)) :=
  propLogicIA4P6ESHTOJ2 _ _ _ _ _ factGMDGPGXPQVHP fact53G3NJM2MLTD factOHVJUJJQJX5X factOD362PPKWRPU («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.Balogh.Arcs)) (Y := (OnePoint TopologyByExample.LongRay)))
theorem factAIXFABJKE5XT : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Balogh.Arcs) (OnePoint TopologyByExample.LongRay)) :=
  propLogicIA4P6ESHTOJ2 _ _ _ _ _ factGMDGPGXPQVHP fact53G3NJM2MLTD factEBCVYD4V4EAS fact2FKC4JVL4MWL («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.Balogh.Arcs)) (Y := (OnePoint TopologyByExample.LongRay)))
theorem factCOOTY5UGBFFC : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Balogh.Arcs) (OnePoint TopologyByExample.LongRay)) :=
  propLogicIA4P6ESHTOJ2 _ _ _ _ _ factGMDGPGXPQVHP fact53G3NJM2MLTD factLLSHOVNI2S3A factZHB2DQG2G6I7 («conditional_rule.wedge-connected» (X := (TopologyByExample.Balogh.Arcs)) (Y := (OnePoint TopologyByExample.LongRay)))
theorem factJEVP2LXJJXYP : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Balogh.Arcs) (OnePoint TopologyByExample.LongRay))) :=
  propLogic2CDXCYX5YMVP _ _ _ _ _ factGMDGPGXPQVHP fact53G3NJM2MLTD factFM7STKMSS7MT («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)) (Y := (OnePoint TopologyByExample.LongRay)))
theorem factB2M7BT3G4HW3 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Balogh.Arcs) (OnePoint TopologyByExample.LongRay)) :=
  propLogicXQTCX32V6PWO _ _ _ _ _ factGMDGPGXPQVHP fact53G3NJM2MLTD factBU6CYJRSYIUM fact5RFP64QRX7LV («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.Balogh.Arcs)) (Y := (OnePoint TopologyByExample.LongRay)))
theorem factU3Z74DN64OO5 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Balogh.Arcs) (OnePoint TopologyByExample.LongRay))) :=
  propLogic5PBIA5MK556Y _ _ _ _ _ factGMDGPGXPQVHP fact53G3NJM2MLTD factFNCQCYFKTA2J («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.Balogh.Arcs)) (Y := (OnePoint TopologyByExample.LongRay)))
theorem factCCLCRHLLE44G : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Balogh.Arcs) (OnePoint TopologyByExample.LongRay)) :=
  propLogicXQTCX32V6PWO _ _ _ _ _ factGMDGPGXPQVHP fact53G3NJM2MLTD factNGTKPORBXF4K factRUIHHYM6YV5L («conditional_rule.wedge-normal» (X := (TopologyByExample.Balogh.Arcs)) (Y := (OnePoint TopologyByExample.LongRay)))
theorem factZMVTHORWEBZH : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Balogh.Arcs) (OnePoint TopologyByExample.LongRay))) :=
  propLogicKSGARZLMLK3P _ _ _ _ _ factGMDGPGXPQVHP fact53G3NJM2MLTD factITYIOH4JIC5F («conditional_rule.wedge-paracompact» (X := (TopologyByExample.Balogh.Arcs)) (Y := (OnePoint TopologyByExample.LongRay)))
theorem factR7Y5XXIUSO7O : ¬(TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Balogh.Arcs) (OnePoint TopologyByExample.LongRay))) :=
  propLogic5PBIA5MK556Y _ _ _ _ _ factGMDGPGXPQVHP fact53G3NJM2MLTD factZBP7OMZVDFSV («conditional_rule.wedge-path-connected» (X := (TopologyByExample.Balogh.Arcs)) (Y := (OnePoint TopologyByExample.LongRay)))
theorem factE3U3TU2W3FZF : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Balogh.Arcs) (OnePoint TopologyByExample.LongRay))) :=
  propLogicKSGARZLMLK3P _ _ _ _ _ factGMDGPGXPQVHP fact53G3NJM2MLTD factXOCFMLTXUXOJ («conditional_rule.wedge-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)) (Y := (OnePoint TopologyByExample.LongRay)))
theorem factCSSDTGIAQMUE : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.Balogh.Arcs) (OnePoint TopologyByExample.LongRay)) :=
  propLogicXQTCX32V6PWO _ _ _ _ _ factGMDGPGXPQVHP fact53G3NJM2MLTD fact47E767LFFYRE factNBAGVNVIYR77 («conditional_rule.wedge-regular» (X := (TopologyByExample.Balogh.Arcs)) (Y := (OnePoint TopologyByExample.LongRay)))
theorem factFRFSM36QUE3T : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittCondensedBernsteinCone)) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factNG2YI3MMAQK4 factFUSY42GPMHE6 factZ2VALEWXESPM factDQGBABI4Q4J5 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact6RI3TOG7VZ5Z : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittCondensedBernsteinCone))) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factNG2YI3MMAQK4 factFUSY42GPMHE6 factGOKUCQJUNH3B («conditional_rule.wedge-compact» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factNPM6UOBC6VFJ : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittCondensedBernsteinCone))) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factNG2YI3MMAQK4 factFUSY42GPMHE6 factSE4HC2TF74E2 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factNWZEOJFL2FKC : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittCondensedBernsteinCone)) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factNG2YI3MMAQK4 factFUSY42GPMHE6 factZACYXR34K7TK factKFTV7PIFLRWS («conditional_rule.wedge-connected» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factHEHZ3FABFUBL : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittCondensedBernsteinCone)) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factNG2YI3MMAQK4 factFUSY42GPMHE6 factKZSDQW5TL5AE factM3VR7KGS74TJ («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factLTUKSQERRJ5S : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittCondensedBernsteinCone)) :=
  propLogicQ2XXCAEDUIB6 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact7CBPQU5TJ33C : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittCondensedBernsteinCone))) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ factNG2YI3MMAQK4 factFUSY42GPMHE6 factMZWSERMULTY7 («conditional_rule.wedge-locally-arc-connected» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factVNRWEAUVALJ5 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittCondensedBernsteinCone)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factNG2YI3MMAQK4 factFUSY42GPMHE6 factTRAFIJMXXUXW factFV6JP5PN3QEH («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact3LBE2KJWIXI7 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittCondensedBernsteinCone))) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ factNG2YI3MMAQK4 factFUSY42GPMHE6 factQVL22QFGBQMP («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factRYOEQ4E7M7LD : ¬(NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittCondensedBernsteinCone))) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factNG2YI3MMAQK4 factFUSY42GPMHE6 factPRTEAHHAO5T6 («conditional_rule.wedge-normal» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factJHPAW56CRA6E : ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittCondensedBernsteinCone)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factNG2YI3MMAQK4 factFUSY42GPMHE6 fact5MJNDDECBLTR factPBEGIIZBXRGX («conditional_rule.wedge-paracompact» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factG5QNBETMZ466 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittCondensedBernsteinCone)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factNG2YI3MMAQK4 factFUSY42GPMHE6 factSN2NGHZOMFHK factGLQOUNN2DU3U («conditional_rule.wedge-path-connected» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem factPEG3SL2PKZZ5 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittCondensedBernsteinCone)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factNG2YI3MMAQK4 factFUSY42GPMHE6 fact6YGQLTWQSIJU fact44OTY7Y7ERAZ («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittCondensedBernsteinCone)))
theorem fact3SWGG5T62BCD : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittStarDoubledCircle)) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factNG2YI3MMAQK4 factOALKZK6VLSLX factZ2VALEWXESPM fact56HGCSGZMQD3 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factGTT2NDN764DM : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittStarDoubledCircle))) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factNG2YI3MMAQK4 factOALKZK6VLSLX factGOKUCQJUNH3B («conditional_rule.wedge-compact» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factJZBRPFFKBK2E : ¬(CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittStarDoubledCircle))) :=
  propLogicWUR73UHCHVX7 _ _ _ _ _ factNG2YI3MMAQK4 factOALKZK6VLSLX factSE4HC2TF74E2 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factKPCQWV7XUVMO : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittStarDoubledCircle)) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factNG2YI3MMAQK4 factOALKZK6VLSLX factZACYXR34K7TK factGLATJ5DW4QXI («conditional_rule.wedge-connected» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact55FHDS5ZC6W3 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittStarDoubledCircle)) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factNG2YI3MMAQK4 factOALKZK6VLSLX factKZSDQW5TL5AE factUEK6KTVF5PUJ («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factTBM3EITEBDAK : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittStarDoubledCircle))) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ factNG2YI3MMAQK4 factOALKZK6VLSLX factHC6DP46DN2CU («conditional_rule.wedge-locally-arc-connected» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factKAMOX5ZFJJQA : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittStarDoubledCircle)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factNG2YI3MMAQK4 factOALKZK6VLSLX factTRAFIJMXXUXW factPNSAAS4SJ4IN («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factEC5Q4T4HQJTE : LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittStarDoubledCircle)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factNG2YI3MMAQK4 factOALKZK6VLSLX factKNC4XIVE7EVG factPKCC67MQD6F3 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact3SKMJQ6HRCNC : ¬(NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittStarDoubledCircle))) :=
  propLogicEVT3ASG3S7OF _ _ _ _ _ factNG2YI3MMAQK4 factOALKZK6VLSLX factPRTEAHHAO5T6 («conditional_rule.wedge-normal» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factYPQN2GOWXZYX : ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittStarDoubledCircle)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factNG2YI3MMAQK4 factOALKZK6VLSLX fact5MJNDDECBLTR factV6VGDB36RYQ3 («conditional_rule.wedge-paracompact» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factTXQKYEHBXM6S : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittStarDoubledCircle)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factNG2YI3MMAQK4 factOALKZK6VLSLX factSN2NGHZOMFHK factTVUOILABOY2W («conditional_rule.wedge-path-connected» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factL42NCUKYWEAK : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittStarDoubledCircle)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factNG2YI3MMAQK4 factOALKZK6VLSLX fact6YGQLTWQSIJU fact22N5US7XSY7B («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem factGKTSPASVG5OS : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.CofiniteRealChain) (TopologyByExample.OpcHewittStarDoubledCircle)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factNG2YI3MMAQK4 factOALKZK6VLSLX factKJ6XEMB2NEM5 factIJEMKKFUH2BC («conditional_rule.wedge-t0» (X := (TopologyByExample.CofiniteRealChain)) (Y := (TopologyByExample.OpcHewittStarDoubledCircle)))
theorem fact4QENVN6FNRWX : CompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) (TopologyByExample.Pseudocircle)) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factTA2KD6WGD6I3 factMPU4FQ3AEPBY fact4HW3DJKWBGGT fact6ZH7T7DNAPMG («conditional_rule.wedge-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) (Y := (TopologyByExample.Pseudocircle)))
theorem factDBZCQFWM5T4E : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) (TopologyByExample.Pseudocircle)) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factTA2KD6WGD6I3 factMPU4FQ3AEPBY factDRDNHUNS2THK factH5OVDKGYSPVJ («conditional_rule.wedge-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) (Y := (TopologyByExample.Pseudocircle)))
theorem fact2X4F6C3APW3E : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) (TopologyByExample.Pseudocircle)) :=
  propLogicE6IMU72RJ7XM _ _ _ _ _ factTA2KD6WGD6I3 factMPU4FQ3AEPBY factXXGTHTBTL3XT factYA46TO6DXDHB («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) (Y := (TopologyByExample.Pseudocircle)))
theorem factPYR4YTUUNFYL : ¬(NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) (TopologyByExample.Pseudocircle))) :=
  propLogicMCLWPFQYMM7N _ _ _ _ _ factTA2KD6WGD6I3 factMPU4FQ3AEPBY factLGJHL2SNGUFK («conditional_rule.wedge-normal» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) (Y := (TopologyByExample.Pseudocircle)))
theorem factDCEZKZFO3XSO : ParacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) (TopologyByExample.Pseudocircle)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factTA2KD6WGD6I3 factMPU4FQ3AEPBY factZUM3BLGGWXUJ factHBZ6X6GTKJRA («conditional_rule.wedge-paracompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) (Y := (TopologyByExample.Pseudocircle)))
theorem factDPLAGLZM5X5K : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) (TopologyByExample.Pseudocircle)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factTA2KD6WGD6I3 factMPU4FQ3AEPBY factLUKBGVVHNW65 factABAUQPZFGLBX («conditional_rule.wedge-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) (Y := (TopologyByExample.Pseudocircle)))
theorem factWFF652SDX6B6 : TopologyByExample.ScatteredSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) (TopologyByExample.Pseudocircle)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factTA2KD6WGD6I3 factMPU4FQ3AEPBY factR4CAEMWKMPMM factFQQWFDXWNAK7 («conditional_rule.wedge-scattered» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) (Y := (TopologyByExample.Pseudocircle)))
theorem fact6Y35OH7HBRUY : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) (TopologyByExample.Pseudocircle)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factTA2KD6WGD6I3 factMPU4FQ3AEPBY factTNPFJQUSQWDO factIBJQRZKUHS4N («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) (Y := (TopologyByExample.Pseudocircle)))
theorem factGKTJVE5N6CA6 : T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne)) (TopologyByExample.Pseudocircle)) :=
  propLogicO7CHVQ2DCDCU _ _ _ _ _ factTA2KD6WGD6I3 factMPU4FQ3AEPBY factJRGUGGN36M2E fact3RUXSYMTJDRL («conditional_rule.wedge-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyOmegaOne))) (Y := (TopologyByExample.Pseudocircle)))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared00
