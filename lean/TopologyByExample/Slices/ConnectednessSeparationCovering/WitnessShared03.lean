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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.BaloghSpaces
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.SineCurves
public import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.ButterflyArcs
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactParacompactProfiles
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ComplementTopologyDispersion
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionExamples
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DomainTheorySeedValues
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FinalTopologyArcs
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LongOrderArcs
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialCountablyMetacompact
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.RightRayArcs
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SineCurveArcs
import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SpecializationPairs
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UpperMetacompactness
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 03).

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
namespace TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared03
open TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Core
theorem fact0 : T2Space TopologyByExample.Balogh.Arcs := inferInstance
theorem fact1 : PreconnectedSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact2 : LocallyPathConnectedSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact3 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic13 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact4 : TopologyByExample.ArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic18 _ _ _ fact0 fact3 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact5 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.Balogh.Arcs) := TopologyByExample.Balogh.not_countablyMetacompactArcs
theorem fact6 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact7 : ¬(SigmaCompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic20 _ _ _ fact0 fact6 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact8 : ¬(CompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact9 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact10 : ¬(PerfectlyNormalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact11 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact12 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact11 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact13 : CompletelyNormalSpace TopologyByExample.Balogh.Arcs := inferInstance
theorem fact14 : NormalSpace TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ fact13 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact15 : T1Space TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact16 : R0Space TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact17 : CompletelyRegularSpace TopologyByExample.Balogh.Arcs :=
  propLogic44 _ _ _ fact14 fact16 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact18 : ¬(TopologyByExample.FullyT4Space TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact19 : ¬(DiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact18 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact20 : T0Space TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact21 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Balogh.Arcs :=
  propLogic2 _ _ _ fact17 fact20 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact22 : TopologyByExample.HasClosedPoint TopologyByExample.Balogh.Arcs :=
  have _h36 : Nonempty TopologyByExample.Balogh.Arcs := inferInstance
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact23 : ¬(IndiscreteTopology TopologyByExample.Balogh.Arcs) :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact24 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic18 _ _ _ fact0 fact2 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact25 : LocallyConnectedSpace TopologyByExample.Balogh.Arcs :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact26 : ¬(ParacompactSpace TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact27 : RegularSpace TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact28 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Balogh.Arcs) :=
  propLogic16 _ _ _ fact24 fact19 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact29 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic6 _ _ _ fact17 fact23 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact30 : ¬(TotallyDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic7 _ _ _ fact1 fact19 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact31 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic8 _ _ _ fact2 fact19 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact32 : ¬(TotallySeparatedSpace TopologyByExample.Balogh.Arcs) :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact33 : T25Space TopologyByExample.Balogh.Arcs :=
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact34 : ¬(ZeroDimensionalSpace TopologyByExample.Balogh.Arcs) :=
  propLogic7 _ _ _ fact25 fact10 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Balogh.Arcs)))
theorem fact35 : T2Space TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.t2Space
theorem fact36 : PreconnectedSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.preconnectedSpace
theorem fact37 : LocallyPathConnectedSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.locallyPathConnectedSpace
theorem fact38 : TopologyByExample.PathPreconnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic13 _ _ _ fact36 fact37 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact39 : TopologyByExample.ArcConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic18 _ _ _ fact35 fact38 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact40 : ¬(ParacompactSpace TopologyByExample.BingHArcSpace) := TopologyByExample.BingHArcSpace.not_paracompactSpace
theorem fact41 : ¬(CompactSpace TopologyByExample.BingHArcSpace) :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact42 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingHArcSpace) :=
  propLogic1 _ _ fact40 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact43 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BingHArcSpace) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.BingHArcSpace)))
theorem fact44 : PerfectlyNormalSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.perfectlyNormalSpace
theorem fact45 : CompletelyNormalSpace TopologyByExample.BingHArcSpace :=
  propLogic3 _ _ fact44 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BingHArcSpace)))
theorem fact46 : NormalSpace TopologyByExample.BingHArcSpace :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingHArcSpace)))
theorem fact47 : R0Space TopologyByExample.BingHArcSpace :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.BingHArcSpace)))
theorem fact48 : CompletelyRegularSpace TopologyByExample.BingHArcSpace :=
  propLogic44 _ _ _ fact46 fact47 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BingHArcSpace)))
theorem fact49 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingHArcSpace :=
  propLogic3 _ _ fact44 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact50 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BingHArcSpace :=
  propLogic3 _ _ fact49 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact51 : ¬(DiscreteTopology TopologyByExample.BingHArcSpace) :=
  propLogic1 _ _ fact42 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BingHArcSpace)))
theorem fact52 : T1Space TopologyByExample.BingHArcSpace :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingHArcSpace)))
theorem fact53 : T0Space TopologyByExample.BingHArcSpace :=
  propLogic3 _ _ fact52 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BingHArcSpace)))
theorem fact54 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BingHArcSpace :=
  propLogic2 _ _ _ fact48 fact53 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.BingHArcSpace)))
theorem fact55 : TopologyByExample.HasClosedPoint TopologyByExample.BingHArcSpace :=
  have _h93 : Nonempty TopologyByExample.BingHArcSpace := inferInstance
  propLogic3 _ _ fact52 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BingHArcSpace)))
theorem fact56 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic18 _ _ _ fact35 fact37 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact57 : LocallyConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact58 : RegularSpace TopologyByExample.BingHArcSpace :=
  propLogic4 _ _ fact48 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingHArcSpace)))
theorem fact59 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BingHArcSpace) :=
  propLogic16 _ _ _ fact56 fact51 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem fact60 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic8 _ _ _ fact55 fact41 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact61 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic5 _ _ _ fact46 fact60 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact62 : ¬(TotallyDisconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic7 _ _ _ fact36 fact51 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem fact63 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic8 _ _ _ fact37 fact51 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem fact64 : ¬(TotallySeparatedSpace TopologyByExample.BingHArcSpace) :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact65 : T25Space TopologyByExample.BingHArcSpace :=
  propLogic4 _ _ fact54 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BingHArcSpace)))
theorem fact66 : ¬(ZeroDimensionalSpace TopologyByExample.BingHArcSpace) :=
  propLogic7 _ _ _ fact57 fact40 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact67 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.totallyPathDisconnectedSpace
theorem fact68 : ¬(ParacompactSpace TopologyByExample.BingHBernsteinSpace) := TopologyByExample.BingHBernsteinSpace.not_paracompactSpace
theorem fact69 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact70 : ¬(DiscreteTopology TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact71 : ¬(Subsingleton TopologyByExample.BingHBernsteinSpace) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact72 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic10 _ _ _ fact67 fact71 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact73 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact74 : ¬(CompactSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact75 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact76 : PerfectlyNormalSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.perfectlyNormalSpace
theorem fact77 : CompletelyNormalSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact76 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact78 : NormalSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact79 : R0Space TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact80 : CompletelyRegularSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic44 _ _ _ fact78 fact79 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact81 : PreconnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.preconnectedSpace
theorem fact82 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact76 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact83 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact82 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact84 : T2Space TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.t2Space
theorem fact85 : T1Space TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact84 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact86 : T0Space TopologyByExample.BingHBernsteinSpace :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact87 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic2 _ _ _ fact80 fact86 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact88 : TopologyByExample.HasClosedPoint TopologyByExample.BingHBernsteinSpace :=
  have _h150 : Nonempty TopologyByExample.BingHBernsteinSpace := inferInstance
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact89 : LocallyConnectedSpace TopologyByExample.BingHBernsteinSpace := TopologyByExample.BingHBernsteinSpace.locallyConnectedSpace
theorem fact90 : ¬(LocallyPathConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic15 _ _ _ fact67 fact70 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact91 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.BingHBernsteinSpace) :=
  propLogic9 _ _ _ fact89 fact90 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact92 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact93 : RegularSpace TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact94 : ¬(TotallyDisconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic7 _ _ _ fact81 fact70 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact95 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic9 _ _ _ fact85 fact94 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact96 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic8 _ _ _ fact88 fact74 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact97 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic5 _ _ _ fact78 fact96 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact98 : ¬(TotallySeparatedSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic0 _ _ fact94 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact99 : T25Space TopologyByExample.BingHBernsteinSpace :=
  propLogic4 _ _ fact87 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact100 : ¬(ZeroDimensionalSpace TopologyByExample.BingHBernsteinSpace) :=
  propLogic7 _ _ _ fact89 fact68 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.BingHBernsteinSpace)))
theorem fact101 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact102 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact103 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact104 : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly :=
  propLogic141 _ _ _ _ fact101 fact102 fact103 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.Butterfly)))
theorem fact105 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact106 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact107 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Butterfly) :=
  propLogic19 _ _ _ fact103 fact106 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact108 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact109 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact110 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact111 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic19 _ _ _ fact109 fact110 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact112 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact111 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Butterfly)))
theorem fact113 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact114 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic17 _ _ _ fact101 fact113 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact115 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact114 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact116 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact117 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact116 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact118 : NormalSpace TopologyByExample.Butterfly :=
  propLogic17 _ _ _ fact101 fact117 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact119 : R0Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact101 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact120 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic44 _ _ _ fact118 fact119 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact121 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact122 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact114 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact123 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact122 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Butterfly)))
theorem fact124 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact125 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact124 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact126 : T25Space TopologyByExample.Butterfly :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact127 : T2Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact128 : T1Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Butterfly)))
theorem fact129 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h213 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic3 _ _ fact128 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact130 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Butterfly) :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Butterfly)))
theorem fact131 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact110 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact132 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic4 _ _ fact103 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact133 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic3 _ _ fact132 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact134 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic17 _ _ _ fact101 fact117 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact135 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Butterfly) :=
  propLogic16 _ _ _ fact103 fact106 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact136 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic8 _ _ _ fact119 fact131 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact137 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic5 _ _ _ fact118 fact136 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.Butterfly)))
theorem fact138 : T0Space TopologyByExample.Butterfly :=
  propLogic3 _ _ fact128 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact139 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic7 _ _ _ fact121 fact106 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact140 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic8 _ _ _ fact132 fact106 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact141 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic0 _ _ fact139 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact142 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic7 _ _ _ fact121 fact131 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact143 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h242 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic58 _ («conditional_rule.closed-extension-not-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact144 : ¬(CompactSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_compactSpace
theorem fact145 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic55 _ _ fact144 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongLine)))
theorem fact146 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h249 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic58 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongLine)))
theorem fact147 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact146 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact148 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact149 : ∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder := TopologyByExample.LongLine.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact150 : T2Space TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h257 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (T2Space TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongLine)
    have h256 : T2Space TopologyByExample.LongLine := propLogic4 (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) (T2Space TopologyByExample.LongLine) fact149 h257
    exact h256
theorem fact151 : T1Space TopologyByExample.LongLine :=
  propLogic3 _ _ fact150 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongLine)))
theorem fact152 : ¬(NormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h259 : Nontrivial TopologyByExample.LongLine := inferInstance
  propLogic26 _ _ fact151 («conditional_rule.closed-extension-not-normal» (X := (TopologyByExample.LongLine)))
theorem fact153 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact154 : ¬(RegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h264 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic58 _ («conditional_rule.closed-extension-not-regular» (X := (TopologyByExample.LongLine)))
theorem fact155 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact154 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact156 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic27 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact157 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact158 : SeqCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instSeqCompactSpace
theorem fact159 : CountablyCompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact158 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact160 : CountablyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic24 _ _ fact159 («conditional_rule.closed-extension-countably-compact» (X := (TopologyByExample.LongLine)))
theorem fact161 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic4 _ _ fact160 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact162 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact163 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h281 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic58 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongLine)))
theorem fact164 : ¬(DiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact163 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact165 : ¬(T25Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact166 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact167 : TopologyByExample.HasClosedPoint TopologyByExample.LongLine :=
  have _h290 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic3 _ _ fact151 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact168 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic3 _ _ fact167 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (TopologyByExample.LongLine)))
theorem fact169 : PreirreducibleSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic27 _ («conditional_rule.closed-extension-hyperconnected» (X := (TopologyByExample.LongLine)))
theorem fact170 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h296 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic58 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact171 : ¬(ParacompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic8 _ _ _ fact160 fact145 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact172 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h301 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic58 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact173 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.locallyArcConnectedSpace
theorem fact174 : ¬(PerfectlyNormalSpace TopologyByExample.LongLine) := TopologyByExample.LongLine.not_perfectlyNormalSpace
theorem fact175 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongLine) :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact176 : ¬(DiscreteTopology TopologyByExample.LongLine) :=
  propLogic1 _ _ fact175 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongLine)))
theorem fact177 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongLine) :=
  propLogic16 _ _ _ fact173 fact176 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact178 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic55 _ _ fact177 («conditional_rule.closed-extension-scattered» (X := (TopologyByExample.LongLine)))
theorem fact179 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic4 _ _ fact169 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact180 : T0Space TopologyByExample.LongLine :=
  propLogic3 _ _ fact151 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongLine)))
theorem fact181 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine)) :=
  propLogic24 _ _ fact180 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongLine)))
theorem fact182 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h318 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic58 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongLine)))
theorem fact183 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h321 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic58 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (TopologyByExample.LongLine)))
theorem fact184 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))))
theorem fact185 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongLine))) :=
  have _h326 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic58 _ («conditional_rule.closed-extension-not-totally-separated» (X := (TopologyByExample.LongLine)))
theorem fact186 : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h329 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h329
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem fact187 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h331 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h332 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h331
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h332
  have h333 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h331
    let h_uncountable := h332
    exact (inferInstance))
  let : Infinite ℝ := h333
  (by
    let X := ℝ
    let h_continuum := h331
    let h_uncountable := h332
    let h_infinite := h333
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact188 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact189 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h338 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h339 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h338
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h339
  have h340 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h338
    let h_uncountable := h339
    exact (inferInstance))
  let : Infinite ℝ := h340
  (by
    let X := ℝ
    let h_continuum := h338
    let h_uncountable := h339
    let h_infinite := h340
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact190 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact189 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact191 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact192 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h347 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h348 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h347
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h348
  have h349 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h347
    let h_uncountable := h348
    exact (inferInstance))
  let : Infinite ℝ := h349
  (by
    let X := ℝ
    let h_continuum := h347
    let h_uncountable := h348
    let h_infinite := h349
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact193 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact192 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℝ)))
theorem fact194 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact195 : R0Space (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact194 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (CofiniteTopology ℝ)))
theorem fact196 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h358 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h359 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h358
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h359
  (by
    let X := ℝ
    let h_continuum := h358
    let h_uncountable := h359
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact197 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact198 : ¬(IndiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact197 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact199 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic8 _ _ _ fact195 fact198 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (CofiniteTopology ℝ)))
theorem fact200 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic9 _ _ _ fact193 fact199 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℝ)))
theorem fact201 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact200 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact202 : T0Space (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact194 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact203 : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact204 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogic11 _ _ _ fact202 fact203 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact205 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact206 : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h374 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h375 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h374
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h375
  have h376 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h374
    let h_uncountable := h375
    exact (inferInstance))
  let : Infinite ℝ := h376
  (by
    let X := ℝ
    let h_continuum := h374
    let h_uncountable := h375
    let h_infinite := h376
    exact (inferInstance))
theorem fact207 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact208 : TopologyByExample.CountablyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact209 : TopologyByExample.CountablyMetacompactSpace (CofiniteTopology ℝ) :=
  propLogic3 _ _ fact208 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (CofiniteTopology ℝ)))
theorem fact210 : ¬(DiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact211 : ¬(TopologyByExample.FunctionallyHausdorffSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact203 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact212 : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have h389 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h390 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h389
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h390
  have h391 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h389
    let h_uncountable := h390
    exact (inferInstance))
  let : Infinite ℝ := h391
  have _h388 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h389
    let h_uncountable := h390
    let h_infinite := h391
    exact (inferInstance))
  propLogic3 _ _ fact194 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact213 : ¬(TopologyByExample.HasDispersionPoint (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact187 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact214 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h396 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h396
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact215 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact216 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact217 : ParacompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact218 : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact219 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic7 _ _ _ fact207 fact196 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact220 : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact187 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact221 : ¬(TopologyByExample.ScatteredSpace (CofiniteTopology ℝ)) :=
  propLogic5 _ _ _ fact186 fact220 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact222 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic7 _ _ _ fact206 fact220 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact223 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ _ fact218 fact220 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact224 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact189 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact225 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ _ fact202 fact224 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact226 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
theorem fact227 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact228 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact229 : ¬(PerfectlyNormalSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact228 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact230 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact229 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact231 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact230 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact232 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact233 : TopologyByExample.RealcompactSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ _ fact227 fact232 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact234 : CompletelyRegularSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact233 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact235 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact226 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact236 : PreconnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact235 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact237 : CountablyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact238 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact237 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact239 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact238 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact240 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact241 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic94 _ _ _ _ fact227 fact232 fact240 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact242 : ¬(DiscreteTopology TopologyByExample.ContinuumCube) :=
  propLogic1 _ _ fact241 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact243 : T1Space TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact232 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact244 : T0Space TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact243 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact245 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ _ fact234 fact244 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.ContinuumCube)))
theorem fact246 : TopologyByExample.HasClosedPoint TopologyByExample.ContinuumCube :=
  have _h449 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  propLogic3 _ _ fact243 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact247 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact248 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact249 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic3 _ _ fact248 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact250 : NormalSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ _ fact227 fact232 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact251 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact227 fact240 (fun _ _ ↦ «conditional_rule.compact-ultraconnected-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact252 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic5 _ _ _ fact250 fact251 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact253 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.ContinuumCube) :=
  propLogic9 _ _ _ fact249 fact252 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-strongly-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact254 : ParacompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact255 : WeaklyLocallyCompactSpace TopologyByExample.ContinuumCube :=
  propLogic4 _ _ fact227 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact256 : RegularSpace TopologyByExample.ContinuumCube :=
  propLogic44 _ _ _ fact232 fact255 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact257 : ¬(TotallyDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact236 fact242 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact258 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ContinuumCube) :=
  propLogic8 _ _ _ fact248 fact242 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact259 : ¬(TotallySeparatedSpace TopologyByExample.ContinuumCube) :=
  propLogic0 _ _ fact257 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact260 : T25Space TopologyByExample.ContinuumCube :=
  propLogic14 _ _ _ fact244 fact256 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact261 : ¬(ZeroDimensionalSpace TopologyByExample.ContinuumCube) :=
  propLogic7 _ _ _ fact249 fact229 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact262 : Finite Bool :=
  have h481 : Finite Bool := inferInstance
  let : Finite Bool := h481
  (by
    let X := Bool
    let h_finite := h481
    exact (inferInstance))
theorem fact263 : CompactSpace Bool :=
  propLogic3 _ _ fact262 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact264 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact265 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic3 _ _ fact264 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact266 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic4 _ _ fact264 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact267 : PerfectlyNormalSpace Bool :=
  propLogic4 _ _ fact266 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
theorem fact268 : CompletelyNormalSpace Bool :=
  propLogic3 _ _ fact267 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Bool)))
theorem fact269 : ZeroDimensionalSpace Bool :=
  propLogic4 _ _ fact264 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact270 : CompletelyRegularSpace Bool :=
  propLogic3 _ _ fact269 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact271 : ¬(Subsingleton Bool) :=
  have h498 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h498
  (by
    let X := Bool
    let h_nontrivial := h498
    exact (not_subsingleton X))
theorem fact272 : ¬(PreconnectedSpace Bool) :=
  propLogic11 _ _ _ fact264 fact271 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact273 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic3 _ _ fact264 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact274 : TopologyByExample.FullyT4Space Bool :=
  propLogic4 _ _ fact264 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact275 : TopologyByExample.CountablyParacompactSpace Bool :=
  propLogic3 _ _ fact274 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (Bool)))
theorem fact276 : TopologyByExample.CountablyMetacompactSpace Bool :=
  propLogic3 _ _ fact275 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Bool)))
theorem fact277 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact278 : ExtremallyDisconnected Bool :=
  propLogic4 _ _ fact264 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Bool)))
theorem fact279 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact262 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact280 : FirstCountableTopology Bool :=
  propLogic3 _ _ fact279 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact281 : TopologyByExample.ScatteredSpace Bool :=
  propLogic4 _ _ fact264 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact282 : T0Space Bool :=
  propLogic4 _ _ fact281 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact283 : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogic2 _ _ _ fact270 fact282 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (Bool)))
theorem fact284 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem fact285 : ¬(PreirreducibleSpace Bool) :=
  propLogic1 _ _ fact284 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Bool)))
theorem fact286 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic4 _ _ fact264 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact287 : LocallyConnectedSpace Bool :=
  propLogic4 _ _ fact264 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact288 : LocallyPathConnectedSpace Bool :=
  propLogic4 _ _ fact286 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact289 : NormalSpace Bool :=
  propLogic4 _ _ fact274 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact290 : ParacompactSpace Bool :=
  propLogic4 _ _ fact266 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (Bool)))
theorem fact291 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic0 _ _ fact272 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact292 : RegularSpace Bool :=
  propLogic4 _ _ fact266 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact293 : T2Space Bool :=
  propLogic4 _ _ fact266 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact294 : T1Space Bool :=
  propLogic3 _ _ fact293 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact295 : TotallyDisconnectedSpace Bool :=
  propLogic83 _ _ _ _ fact263 fact277 fact273 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact296 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact297 : TotallySeparatedSpace Bool :=
  propLogic17 _ _ _ fact269 fact282 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Bool)))
theorem fact298 : ¬(TopologyByExample.UltraconnectedSpace Bool) :=
  propLogic0 _ _ fact291 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Bool)))
theorem fact299 : T25Space Bool :=
  propLogic14 _ _ _ fact282 fact292 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (Bool)))
theorem fact300 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic25 _ _ _ fact246 fact226 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact301 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic37 _ _ _ fact246 fact228 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact302 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic33 _ _ fact246 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact303 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic28 _ _ _ fact246 fact249 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact304 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube)) :=
  propLogic28 _ _ _ fact246 fact248 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact305 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic33 _ _ fact246 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact306 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic1 _ _ fact305 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))))
theorem fact307 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.ContinuumCube))) :=
  propLogic33 _ _ fact246 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact308 : T2Space TopologyByExample.RudinArcSpace := inferInstance
theorem fact309 : T1Space TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ fact308 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinArcSpace)))
theorem fact310 : TopologyByExample.HasClosedPoint TopologyByExample.RudinArcSpace :=
  have _h572 : Nonempty TopologyByExample.RudinArcSpace := inferInstance
  propLogic3 _ _ fact309 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact311 : PreconnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact312 : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact313 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic13 _ _ _ fact311 fact312 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact314 : TopologyByExample.ArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic18 _ _ _ fact308 fact313 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact315 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic45 _ _ _ fact310 fact314 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact316 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic26 _ _ fact310 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact317 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
theorem fact318 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic0 _ _ fact317 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact319 : ¬(SigmaCompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic20 _ _ _ fact308 fact318 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact320 : ¬(CompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact319 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact321 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic42 _ _ _ fact310 fact320 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact322 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_completelyNormalSpace
theorem fact323 : ¬(PerfectlyNormalSpace TopologyByExample.RudinArcSpace) :=
  propLogic0 _ _ fact322 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact324 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic43 _ _ _ fact310 fact323 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact325 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact324 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact326 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact325 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact327 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic42 _ _ _ fact310 fact322 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact328 : NormalSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact329 : R0Space TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ fact309 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact330 : CompletelyRegularSpace TopologyByExample.RudinArcSpace :=
  propLogic44 _ _ _ fact328 fact329 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact331 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic45 _ _ _ fact310 fact330 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact332 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic45 _ _ _ fact310 fact311 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact333 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic42 _ _ _ fact310 fact317 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact334 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic33 _ _ fact310 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.RudinArcSpace)))
theorem fact335 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact334 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact336 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic46 _ _ _ fact310 fact312 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact337 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic33 _ _ fact310 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact338 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic8 _ _ _ fact336 fact337 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact339 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic0 _ _ fact338 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact340 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact339 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact341 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic27 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact342 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic0 _ _ fact316 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact343 : LocallyConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ fact312 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact344 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic46 _ _ _ fact310 fact343 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact345 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic46 _ _ _ fact310 fact328 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact346 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic0 _ _ fact317 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact347 : ¬(ParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic0 _ _ fact346 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact348 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic43 _ _ _ fact310 fact347 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact349 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic46 _ _ _ fact310 fact313 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact350 : RegularSpace TopologyByExample.RudinArcSpace :=
  propLogic4 _ _ fact330 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact351 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic46 _ _ _ fact310 fact350 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact352 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic33 _ _ fact310 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact353 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact352 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact354 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic33 _ _ fact310 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact355 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic0 _ _ fact352 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact356 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic33 _ _ fact310 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact357 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact356 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact358 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic0 _ _ fact338 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact359 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic0 _ _ fact354 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact360 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact361 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact360 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact362 : T2Space TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact363 : T1Space TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact362 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
theorem fact364 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h669 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  propLogic3 _ _ fact363 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact365 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic26 _ _ fact364 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.WarsawCircle)))
theorem fact366 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact367 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic45 _ _ _ fact364 fact366 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact368 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact369 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact368 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact370 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic45 _ _ _ fact364 fact369 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact371 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact372 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact366 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact373 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic44 _ _ _ fact371 fact372 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact374 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic45 _ _ _ fact364 fact373 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact375 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact376 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact375 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact377 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic45 _ _ _ fact364 fact376 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact378 : CountablyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact366 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact379 : TopologyByExample.CountablyParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact378 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact380 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ fact379 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact381 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic45 _ _ _ fact364 fact380 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact382 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic33 _ _ fact364 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact383 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic0 _ _ fact382 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact384 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic0 _ _ fact383 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact385 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic0 _ _ fact384 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact386 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic1 _ _ fact385 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact387 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic0 _ _ fact365 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))))
theorem fact388 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact389 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic43 _ _ _ fact364 fact388 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact390 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ _ fact366 fact362 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact391 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic46 _ _ _ fact364 fact390 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact392 : ParacompactSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact366 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact393 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic46 _ _ _ fact364 fact392 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.WarsawCircle)))
theorem fact394 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic46 _ _ _ fact364 fact371 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact395 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact396 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h726 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h726
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h726
    exact (not_subsingleton X))
theorem fact397 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic11 _ _ _ fact395 fact396 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact398 : Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic3 _ _ fact395 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (WithTopology Bool ⊤)))
theorem fact399 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact400 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact401 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic7 _ _ _ fact400 fact396 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact402 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact401 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact403 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic9 _ _ _ fact395 fact402 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact404 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact400 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact405 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact404 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact406 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact400 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact407 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact406 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact408 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact400 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact409 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact399 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact410 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact404 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact411 : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact410 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact412 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic9 _ _ _ fact400 fact396 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact413 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact400 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact414 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact413 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact415 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic11 _ _ _ fact414 fact396 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact416 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact400 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact417 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic15 _ _ _ fact416 fact397 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact418 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact400 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact419 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact418 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact420 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact400 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact421 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact420 fact397 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact422 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact421 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact423 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact416 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact424 : ParacompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact399 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact425 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact407 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact426 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact427 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact401 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact428 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ _ fact408 fact412 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact429 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact418 fact412 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact430 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact421 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact431 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact421 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact432 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact433 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h798 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h797 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact432 h798
    exact h797
theorem fact434 : T1Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact433 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact435 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic24 _ _ fact434 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact436 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  have _h801 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  propLogic3 _ _ fact435 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact437 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic26 _ _ fact436 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact438 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic26 _ _ fact436 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact439 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact440 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic28 _ _ _ fact436 fact439 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact441 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact442 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ fact436 fact441 («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact443 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic9 _ _ _ fact440 fact442 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact444 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h815 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h814 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic3 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact432 h815
    exact h814
theorem fact445 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact446 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic30 _ _ _ _ fact444 fact433 fact445 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact447 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic25 _ _ _ fact436 fact446 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact448 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic31 _ _ _ _ fact433 fact445 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact449 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic25 _ _ _ fact436 fact448 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact450 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact451 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact450 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact452 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact453 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact452 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact454 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic32 _ _ _ fact451 fact453 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact455 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic25 _ _ _ fact436 fact454 («conditional_rule.indiscrete-tail-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact456 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic27 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact457 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact456 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact458 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact457 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact459 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact458 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact460 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic25 _ _ _ fact436 fact459 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact461 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic33 _ _ fact436 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact462 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact461 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact463 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact464 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact463 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact465 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic28 _ _ _ fact436 fact464 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact466 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic8 _ _ _ fact465 fact437 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact467 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic0 _ _ fact466 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact468 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact467 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact469 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact470 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic0 _ _ fact438 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact471 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic33 _ _ fact436 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact472 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact473 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic34 _ _ fact472 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact474 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic29 _ _ _ fact436 fact473 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact475 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact474 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact476 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic31 _ _ _ _ fact433 fact445 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact477 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic28 _ _ _ fact436 fact476 («conditional_rule.indiscrete-tail-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact478 : ParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact456 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact479 : ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic28 _ _ _ fact436 fact478 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact480 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic31 _ _ _ _ fact433 fact445 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact481 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic28 _ _ _ fact436 fact480 («conditional_rule.indiscrete-tail-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact482 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic33 _ _ fact436 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact483 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact482 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact484 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic33 _ _ fact436 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact485 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic0 _ _ fact482 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact486 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic33 _ _ fact436 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact487 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact486 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact488 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic0 _ _ fact466 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact489 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic27 _ («conditional_rule.wedge-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact490 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic26 _ _ fact489 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact491 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic26 _ _ fact489 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact492 : ¬(CompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic36 _ _ _ _ _ fact436 fact167 fact144 («conditional_rule.wedge-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact493 : ¬(CompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic37 _ _ _ fact489 fact492 («conditional_rule.indiscrete-tail-blowup-compact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact494 : LocallyPathConnectedSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact173 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongLine)))
theorem fact495 : LocallyConnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact494 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.LongLine)))
theorem fact496 : LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic38 _ _ _ _ _ fact436 fact167 fact439 fact495 («conditional_rule.wedge-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact497 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic28 _ _ _ fact489 fact496 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact498 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic39 _ _ _ _ _ fact436 fact167 fact441 («conditional_rule.wedge-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact499 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic29 _ _ _ fact489 fact498 («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact500 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic9 _ _ _ fact497 fact499 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact501 : CompletelyNormalSpace TopologyByExample.LongLine := by
  first
  | infer_instance
  |
    have h919 : (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongLine) := by
      clear * -
      let X : Type _ := TopologyByExample.LongLine
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongLine)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongLine)
    have h918 : CompletelyNormalSpace TopologyByExample.LongLine := propLogic3 (CompletelyNormalSpace TopologyByExample.LongLine) (∃ o : LinearOrder TopologyByExample.LongLine, @OrderTopology TopologyByExample.LongLine _ o.toPreorder) fact149 h919
    exact h918
theorem fact502 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic35 _ _ _ _ _ fact436 fact167 fact446 fact501 («conditional_rule.wedge-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact503 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic25 _ _ _ fact489 fact502 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact504 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instPathPreconnectedSpace
theorem fact505 : PreconnectedSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact504 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongLine)))
theorem fact506 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic35 _ _ _ _ _ fact436 fact167 fact454 fact505 («conditional_rule.wedge-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact507 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic25 _ _ _ fact489 fact506 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact508 : TopologyByExample.CountablyParacompactSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact159 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.LongLine)))
theorem fact509 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.LongLine :=
  propLogic3 _ _ fact508 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.LongLine)))
theorem fact510 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic35 _ _ _ _ _ fact436 fact167 fact459 fact509 («conditional_rule.wedge-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact511 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic25 _ _ _ fact489 fact510 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact512 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic33 _ _ fact489 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact513 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact512 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact514 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic38 _ _ _ _ _ fact436 fact167 fact464 fact504 («conditional_rule.wedge-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact515 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic28 _ _ _ fact489 fact514 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact516 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic8 _ _ _ fact515 fact490 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact517 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic0 _ _ fact516 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact518 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact517 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact519 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic0 _ _ fact491 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact520 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic33 _ _ fact489 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact521 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic39 _ _ _ _ _ fact436 fact167 fact473 («conditional_rule.wedge-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact522 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic29 _ _ _ fact489 fact521 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact523 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact522 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact524 : NormalSpace TopologyByExample.LongLine :=
  propLogic4 _ _ fact501 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.LongLine)))
theorem fact525 : NormalSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)) :=
  propLogic38 _ _ _ _ _ fact436 fact167 fact476 fact524 («conditional_rule.wedge-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact526 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic28 _ _ _ fact489 fact525 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact527 : ¬(ParacompactSpace TopologyByExample.LongLine) :=
  propLogic8 _ _ _ fact159 fact144 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LongLine)))
theorem fact528 : ¬(ParacompactSpace (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))) :=
  propLogic40 _ _ _ _ _ fact436 fact167 fact527 («conditional_rule.wedge-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (TopologyByExample.LongLine)))
theorem fact529 : ¬(ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic29 _ _ _ fact489 fact528 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact530 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic33 _ _ fact489 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact531 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact530 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact532 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic33 _ _ fact489 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact533 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic0 _ _ fact530 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact534 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic33 _ _ fact489 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine))))
theorem fact535 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic1 _ _ fact534 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact536 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))) :=
  propLogic0 _ _ fact516 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.ClosedPointWedge (OnePoint TopologyByExample.OpenLongRay) (TopologyByExample.LongLine)))))
theorem fact537 : ¬(AlexandrovDiscrete TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_alexandrovDiscrete
theorem fact538 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_biconnectedSpace
theorem fact539 : CompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.CompactParacompactProfiles.khalimskyOmegaOne_compactSpace
theorem fact540 : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.locallyConnectedSpace
theorem fact541 : PreconnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.preconnectedSpace
theorem fact542 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_pathPreconnectedSpace
theorem fact543 : ¬(LocallyPathConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic5 _ _ _ fact541 fact542 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact544 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic9 _ _ _ fact540 fact543 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact545 : ¬(NormalSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_normalSpace
theorem fact546 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact545 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact547 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.scatteredSpace
theorem fact548 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic68 _ _ _ _ fact539 fact541 fact547 (fun _ _ _ ↦ «conditional_rule.compact-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact549 : ¬(IndiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact542 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact550 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic10 _ _ _ fact548 fact549 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact551 : CountablyCompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.countablyCompactSpace
theorem fact552 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic4 _ _ fact551 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact553 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic3 _ _ fact552 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact554 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic16 _ _ _ fact540 fact537 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact555 : ¬(DiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact554 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact556 : ¬(Subsingleton TopologyByExample.KhalimskyOmegaOne) :=
  propLogic0 _ _ fact538 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact557 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic11 _ _ _ fact548 fact556 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact558 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact559 : ¬(T2Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic7 _ _ _ fact539 fact545 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact560 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact559 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact561 : ParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic4 _ _ fact539 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact562 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic0 _ _ fact546 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact563 : ¬(RegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic16 _ _ _ fact561 fact545 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact564 : T0Space TopologyByExample.KhalimskyOmegaOne :=
  propLogic4 _ _ fact547 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact565 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_totallyPathDisconnectedSpace
theorem fact566 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic1 _ _ fact565 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact567 : ¬(T1Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic5 _ _ _ fact547 fact566 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact568 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic0 _ _ fact559 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact569 : ¬(T25Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic0 _ _ fact559 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact570 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.hasDispersionPoint
theorem fact571 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic3 _ _ fact570 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact572 : ¬(ParacompactSpace TopologyByExample.KnasterBingHBouquet) := TopologyByExample.KnasterBingHBouquet.not_paracompactSpace
theorem fact573 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic1 _ _ fact572 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact574 : ¬(DiscreteTopology TopologyByExample.KnasterBingHBouquet) :=
  propLogic1 _ _ fact573 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact575 : ¬(Subsingleton TopologyByExample.KnasterBingHBouquet) :=
  propLogic0 _ _ fact574 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact576 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic11 _ _ _ fact571 fact575 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact577 : ¬(CompactSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic1 _ _ fact572 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact578 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic1 _ _ fact573 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact579 : PerfectlyNormalSpace TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.perfectlyNormalSpace
theorem fact580 : CompletelyNormalSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic3 _ _ fact579 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact581 : NormalSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic4 _ _ fact580 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact582 : R0Space TopologyByExample.KnasterBingHBouquet :=
  propLogic4 _ _ fact579 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact583 : CompletelyRegularSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic44 _ _ _ fact581 fact582 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact584 : PreconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic4 _ _ fact571 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact585 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic3 _ _ fact579 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact586 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic3 _ _ fact585 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact587 : T2Space TopologyByExample.KnasterBingHBouquet := TopologyByExample.KnasterBingHBouquet.t2Space
theorem fact588 : T1Space TopologyByExample.KnasterBingHBouquet :=
  propLogic3 _ _ fact587 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact589 : T0Space TopologyByExample.KnasterBingHBouquet :=
  propLogic3 _ _ fact588 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact590 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic2 _ _ _ fact583 fact589 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact591 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterBingHBouquet :=
  have _h1067 : Nonempty TopologyByExample.KnasterBingHBouquet := inferInstance
  propLogic3 _ _ fact588 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact592 : ¬(IndiscreteTopology TopologyByExample.KnasterBingHBouquet) :=
  propLogic0 _ _ fact577 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact593 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic7 _ _ _ fact571 fact574 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact594 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic14 _ _ _ fact588 fact571 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact595 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic15 _ _ _ fact594 fact574 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact596 : ¬(LocallyConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic5 _ _ _ fact570 fact595 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact597 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic8 _ _ _ fact570 fact577 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact598 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic5 _ _ _ fact581 fact597 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact599 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic5 _ _ _ fact571 fact598 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact600 : RegularSpace TopologyByExample.KnasterBingHBouquet :=
  propLogic4 _ _ fact583 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact601 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic7 _ _ _ fact584 fact574 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact602 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic9 _ _ _ fact588 fact601 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact603 : ¬(TotallySeparatedSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic0 _ _ fact601 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact604 : T25Space TopologyByExample.KnasterBingHBouquet :=
  propLogic4 _ _ fact590 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact605 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterBingHBouquet) :=
  propLogic7 _ _ _ fact584 fact592 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterBingHBouquet)))
theorem fact606 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterKuratowskiFan := TopologyByExample.DispersionExamples.knasterKuratowski_hasDispersionPoint
theorem fact607 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic3 _ _ fact606 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact608 : ¬(LocallyConnectedSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_locallyConnectedSpace
theorem fact609 : ¬(DiscreteTopology TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact608 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact610 : ¬(Subsingleton TopologyByExample.KnasterKuratowskiFan) :=
  propLogic0 _ _ fact609 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact611 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic11 _ _ _ fact607 fact610 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact612 : ¬(SigmaCompactSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_sigmaCompactSpace
theorem fact613 : ¬(CompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact612 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact614 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_isCompletelyMetrizableSpace
theorem fact615 : TopologicalSpace.MetrizableSpace TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem fact616 : PerfectlyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact615 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact617 : CompletelyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic3 _ _ fact616 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact618 : ParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact615 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact619 : T2Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact615 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact620 : NormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic44 _ _ _ fact618 fact619 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact621 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.totallyPathDisconnectedSpace
theorem fact622 : T1Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic3 _ _ fact621 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact623 : R0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic3 _ _ fact622 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact624 : CompletelyRegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic44 _ _ _ fact620 fact623 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact625 : PreconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.preconnectedSpace
theorem fact626 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic3 _ _ fact616 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact627 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic3 _ _ fact626 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact628 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.KnasterKuratowskiFan) :=
  propLogic5 _ _ _ fact625 fact608 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact629 : TopologyByExample.SubmetrizableSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact615 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact630 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic3 _ _ fact629 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact631 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterKuratowskiFan :=
  have _h1134 : Nonempty TopologyByExample.KnasterKuratowskiFan := inferInstance
  propLogic3 _ _ fact622 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact632 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic0 _ _ fact608 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact633 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic1 _ _ fact632 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact634 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic8 _ _ _ fact606 fact613 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact635 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic125 _ _ _ _ fact606 fact632 fact634 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)) (h3 := h3))
theorem fact636 : RegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact615 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact637 : SecondCountableTopology TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem fact638 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic11 _ _ _ fact637 fact612 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact639 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic5 _ _ _ fact620 fact634 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact640 : T0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic3 _ _ fact622 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact641 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic7 _ _ _ fact625 fact609 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact642 : ¬(TotallySeparatedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic0 _ _ fact641 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact643 : T25Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic4 _ _ fact630 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact644 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic16 _ _ _ fact615 fact614 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact645 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic115 _ _ _ _ fact637 fact622 fact628 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact646 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic9 _ _ _ fact439 fact441 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact647 : ¬(DiscreteTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic52 _ _ fact451 («conditional_rule.one-point-compactification-not-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact648 : T0Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact434 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact649 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic24 _ _ fact648 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact650 : TopologyByExample.FunctionallyHausdorffSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ _ fact448 fact649 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact651 : ¬(TopologyByExample.HasDispersionPoint (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic9 _ _ _ fact439 fact441 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact652 : ¬(IndiscreteTopology (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 _ _ fact441 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact653 : ¬(TopologyByExample.LocallyArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 _ _ fact441 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact654 : ¬(TopologicalSpace.MetrizableSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 _ _ fact473 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact655 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.locallyArcConnectedSpace
theorem fact656 : ¬(TopologyByExample.FullyT4Space TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_fullyT4Space
theorem fact657 : ¬(DiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact656 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (TopologyByExample.OpenLongRay)))
theorem fact658 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenLongRay) :=
  propLogic16 _ _ _ fact655 fact657 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact659 : ¬(TopologyByExample.ScatteredSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic55 _ _ fact658 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.OpenLongRay)))
theorem fact660 : ¬(TopologyByExample.StronglyConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic6 _ _ _ fact448 fact652 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact661 : ¬(Subsingleton (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic0 _ _ fact647 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact662 : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic85 _ _ _ fact433 fact445 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact663 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ _ fact453 fact657 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact664 : ¬(TotallyDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic34 _ _ fact663 («conditional_rule.one-point-compactification-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact665 : LocallyPathConnectedSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact655 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact666 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenLongRay) :=
  propLogic8 _ _ _ fact665 fact657 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact667 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic34 _ _ fact666 («conditional_rule.one-point-compactification-totally-path-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact668 : ¬(TotallySeparatedSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact663 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenLongRay)))
theorem fact669 : ¬(TotallySeparatedSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic34 _ _ fact668 («conditional_rule.one-point-compactification-totally-separated» (X := (TopologyByExample.OpenLongRay)))
theorem fact670 : T25Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic87 _ _ _ fact433 fact445 («conditional_rule.one-point-compactification-urysohn» (X := (TopologyByExample.OpenLongRay)))
theorem fact671 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact472 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact672 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic7 _ _ _ fact453 fact671 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
theorem fact673 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic34 _ _ fact672 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
theorem fact674 : Countable (ℕ × WithTopology Bool ⊤) := inferInstance
theorem fact675 : Cardinal.mk (ℕ × WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic3 _ _ fact674 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact676 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact677 : ¬(Finite ℕ) :=
  have h1220 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1220
  (by
    let X := ℕ
    let h_infinite := h1220
    exact (Infinite.not_finite))
theorem fact678 : ¬(CompactSpace ℕ) :=
  propLogic11 _ _ _ fact676 fact677 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact679 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1223 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1223
  have _h1222 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1223
    exact (inferInstance))
  have h1225 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1225
  have _h1224 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1225
    exact (inferInstance))
  propLogic88 _ _ _ fact678 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact680 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1229 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1229
  have _h1228 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1229
    exact (inferInstance))
  have h1231 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1231
  have _h1230 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1231
    exact (inferInstance))
  propLogic54 _ _ _ fact403 («conditional_rule.product-completely-metrizable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact681 : CompletelyNormalSpace (ℕ × WithTopology Bool ⊤) :=
  have h1235 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1235
  have _h1234 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1235
    exact (inferInstance))
  propLogic25 _ _ _ fact676 fact405 («conditional_rule.product-with-discrete-first-factor-completely-normal» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact682 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact676 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact683 : CompletelyRegularSpace ℕ :=
  propLogic3 _ _ fact682 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (ℕ)))
theorem fact684 : CompletelyRegularSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic14 _ _ _ fact683 fact407 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact685 : ¬(Subsingleton ℕ) :=
  propLogic0 _ _ fact677 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact686 : ¬(PreconnectedSpace ℕ) :=
  propLogic11 _ _ _ fact676 fact685 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact687 : ¬(PreconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1249 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1249
  have _h1248 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1249
    exact (inferInstance))
  have h1251 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1251
  have _h1250 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1251
    exact (inferInstance))
  propLogic88 _ _ _ fact686 («conditional_rule.product-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact688 : TopologyByExample.FullyT4Space ℕ :=
  propLogic4 _ _ fact676 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact689 : TopologyByExample.CountablyParacompactSpace ℕ :=
  propLogic3 _ _ fact688 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (ℕ)))
theorem fact690 : TopologyByExample.CountablyMetacompactSpace ℕ :=
  propLogic3 _ _ fact689 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (ℕ)))
theorem fact691 : TopologyByExample.CountablyMetacompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic89 _ _ _ _ _ fact690 fact399 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact692 : ¬(DiscreteTopology (ℕ × WithTopology Bool ⊤)) :=
  have h1263 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1263
  have _h1262 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1263
    exact (inferInstance))
  propLogic52 _ _ fact412 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact693 : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1267 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1267
  have _h1266 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1267
    exact (inferInstance))
  have h1269 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1269
  have _h1268 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1269
    exact (inferInstance))
  propLogic54 _ _ _ fact415 («conditional_rule.product-functionally-hausdorff» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact694 : ¬(TopologyByExample.LocallyArcConnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ fact675 fact692 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (ℕ × WithTopology Bool ⊤)) (h2 := h2))
theorem fact695 : ¬(TopologicalSpace.MetrizableSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1275 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1275
  have _h1274 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1275
    exact (inferInstance))
  have h1277 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1277
  have _h1276 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1277
    exact (inferInstance))
  propLogic54 _ _ _ fact422 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact696 : NormalSpace (ℕ × WithTopology Bool ⊤) :=
  have h1281 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1281
  have _h1280 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1281
    exact (inferInstance))
  propLogic28 _ _ _ fact676 fact423 («conditional_rule.product-with-discrete-first-factor-normal» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact697 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact676 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact698 : ParacompactSpace ℕ :=
  propLogic4 _ _ fact697 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℕ)))
theorem fact699 : ParacompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic92 _ _ _ fact698 fact399 («conditional_rule.product-paracompact-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact700 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic0 _ _ fact686 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact701 : ¬(TopologyByExample.PathPreconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1293 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1293
  have _h1292 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1293
    exact (inferInstance))
  have h1295 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1295
  have _h1294 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1295
    exact (inferInstance))
  propLogic88 _ _ _ fact700 («conditional_rule.product-path-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact702 : RegularSpace ℕ :=
  propLogic4 _ _ fact697 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact703 : RegularSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic14 _ _ _ fact702 fact425 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact704 : ¬(TopologyByExample.ScatteredSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1303 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1303
  have _h1302 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1303
    exact (inferInstance))
  have h1305 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1305
  have _h1304 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1305
    exact (inferInstance))
  propLogic54 _ _ _ fact402 («conditional_rule.product-scattered» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact705 : ¬(TopologyByExample.StronglyConnectedSpace ℕ) :=
  propLogic0 _ _ fact686 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (ℕ)))
theorem fact706 : ¬(TopologyByExample.StronglyConnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1311 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1311
  have _h1310 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1311
    exact (inferInstance))
  have h1313 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1313
  have _h1312 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1313
    exact (inferInstance))
  propLogic88 _ _ _ fact705 («conditional_rule.product-strongly-connected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact707 : ¬(Subsingleton (ℕ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact692 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact708 : ¬(T0Space (ℕ × WithTopology Bool ⊤)) :=
  have h1319 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1319
  have _h1318 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1319
    exact (inferInstance))
  have h1321 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1321
  have _h1320 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1321
    exact (inferInstance))
  propLogic54 _ _ _ fact401 («conditional_rule.product-t0» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact709 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) :=
  have h1325 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1325
  have _h1324 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1325
    exact (inferInstance))
  have h1327 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1327
  have _h1326 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1327
    exact (inferInstance))
  propLogic54 _ _ _ fact427 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact710 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) :=
  have h1331 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1331
  have _h1330 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1331
    exact (inferInstance))
  have h1333 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1333
  have _h1332 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1333
    exact (inferInstance))
  propLogic54 _ _ _ fact421 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact711 : ¬(TotallyDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1337 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1337
  have _h1336 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1337
    exact (inferInstance))
  have h1339 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1339
  have _h1338 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1339
    exact (inferInstance))
  propLogic54 _ _ _ fact428 («conditional_rule.product-totally-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact712 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1343 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1343
  have _h1342 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1343
    exact (inferInstance))
  have h1345 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1345
  have _h1344 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1345
    exact (inferInstance))
  propLogic54 _ _ _ fact429 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact713 : ¬(TotallySeparatedSpace (ℕ × WithTopology Bool ⊤)) :=
  have h1349 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1349
  have _h1348 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1349
    exact (inferInstance))
  have h1351 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1351
  have _h1350 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1351
    exact (inferInstance))
  propLogic54 _ _ _ fact430 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact714 : ¬(T25Space (ℕ × WithTopology Bool ⊤)) :=
  have h1355 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1355
  have _h1354 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1355
    exact (inferInstance))
  have h1357 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1357
  have _h1356 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1357
    exact (inferInstance))
  propLogic54 _ _ _ fact431 («conditional_rule.product-urysohn» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact715 : ZeroDimensionalSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic14 _ _ _ fact682 fact406 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact716 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_biconnectedSpace
theorem fact717 : ¬(CompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_compactSpace
theorem fact718 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_completelyNormalSpace
theorem fact719 : ¬(RegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_regularSpace
theorem fact720 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact719 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact721 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.ultraconnectedSpace
theorem fact722 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic3 _ _ fact721 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact723 : PreconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic3 _ _ fact722 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact724 : CountablyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.countablyCompactSpace
theorem fact725 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic4 _ _ fact724 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact726 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic3 _ _ fact725 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact727 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.locallyConnectedSpace
theorem fact728 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_locallyPathConnectedSpace
theorem fact729 : NormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic3 _ _ fact721 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact730 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic8 _ _ _ fact724 fact717 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact731 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic0 _ _ fact718 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact732 : ¬(T0Space TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_t0Space
theorem fact733 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact732 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact734 : ¬(T1Space TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic0 _ _ fact732 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact735 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic0 _ _ fact734 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact736 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.arcConnectedSpace
theorem fact737 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  have _h1384 : Nontrivial TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic103 _ _ fact736 («conditional_rule.open-extension-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact738 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact739 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1389 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact740 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.stronglyConnectedSpace
theorem fact741 : T1Space TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.t1Space
theorem fact742 : TopologyByExample.HasClosedPoint TopologyByExample.HewittStarDoubledCircle :=
  have _h1396 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic3 _ _ fact741 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact743 : ¬(ParacompactSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace
theorem fact744 : ¬(CompactSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact743 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact745 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic8 _ _ _ fact742 fact744 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact746 : ¬(NormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic9 _ _ _ fact740 fact745 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact747 : ¬(CompletelyNormalSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact746 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact748 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogic59 _ _ fact747 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact749 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1405 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact750 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact751 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact752 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic3 _ _ fact751 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))))
theorem fact753 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1414 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact754 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1417 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact755 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact756 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittStarDoubledCircle) := TopologyByExample.HewittStarDoubledCircle.not_locallyArcConnectedSpace
theorem fact757 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogic104 _ _ _ fact756 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact758 : LocallyPathConnectedSpace TopologyByExample.HewittStarDoubledCircle := TopologyByExample.HewittStarDoubledCircle.locallyPathConnectedSpace
theorem fact759 : LocallyConnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic3 _ _ fact758 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact760 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic51 _ _ fact759 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact761 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic51 _ _ fact758 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact762 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1430 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact763 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact764 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact765 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact766 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1439 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact767 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1442 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact768 : PreconnectedSpace TopologyByExample.HewittStarDoubledCircle :=
  propLogic3 _ _ fact740 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact769 : ¬(DiscreteTopology TopologyByExample.HewittStarDoubledCircle) :=
  propLogic1 _ _ fact756 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact770 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic7 _ _ _ fact768 fact769 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact771 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittStarDoubledCircle) :=
  propLogic9 _ _ _ fact741 fact770 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact772 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  propLogic59 _ _ fact771 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact773 : T0Space TopologyByExample.HewittStarDoubledCircle :=
  propLogic3 _ _ fact741 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact774 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle)) :=
  propLogic51 _ _ fact773 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact775 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1459 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact776 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1462 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact777 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1465 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact778 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1468 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact779 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1471 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact780 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1474 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact781 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.HewittStarDoubledCircle))) :=
  have _h1477 : Nonempty TopologyByExample.HewittStarDoubledCircle := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.HewittStarDoubledCircle)))
theorem fact782 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact783 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact784 : T1Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact783 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact785 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic13 _ _ _ fact782 fact784 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact786 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1484 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic26 _ _ fact785 («conditional_rule.open-extension-not-arc-connected-of-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact787 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact788 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1489 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact789 : R0Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact784 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact790 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact791 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact790 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact792 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact791 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact793 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic20 _ _ _ fact789 fact792 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact794 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact793 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact795 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic59 _ _ fact794 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact796 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1504 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact797 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact798 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem fact799 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic3 _ _ fact798 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))))
theorem fact800 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1513 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact801 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1516 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.KirchSpace)))
theorem fact802 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem fact803 : Cardinal.mk TopologyByExample.KirchSpace < Cardinal.continuum :=
  propLogic3 _ _ fact782 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KirchSpace)))
theorem fact804 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact805 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
theorem fact806 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1526 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic0 _ _ fact805 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact807 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic21 _ _ _ fact804 fact806 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact808 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ _ fact803 fact807 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact809 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic104 _ _ _ fact808 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact810 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact811 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic51 _ _ fact810 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact812 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic15 _ _ _ fact785 fact807 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact813 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic59 _ _ fact812 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact814 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1538 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact815 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact816 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic27 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.KirchSpace)))
theorem fact817 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact818 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1547 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact819 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1550 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact820 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic12 _ _ _ fact805 fact806 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact821 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  propLogic59 _ _ fact820 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.KirchSpace)))
theorem fact822 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic27 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact823 : T0Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact784 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact824 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace)) :=
  propLogic51 _ _ fact823 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact825 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1563 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact826 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1566 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KirchSpace)))
theorem fact827 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1569 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact828 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1572 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact829 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1575 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.KirchSpace)))
theorem fact830 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1578 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact831 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KirchSpace))) :=
  have _h1581 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KirchSpace)))
theorem fact832 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact833 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact834 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact835 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic3 _ _ fact834 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)))))
theorem fact836 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact837 : TotallySeparatedSpace TopologyByExample.IrregularLattice := inferInstance
theorem fact838 : TotallyDisconnectedSpace TopologyByExample.IrregularLattice :=
  propLogic3 _ _ fact837 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IrregularLattice)))
theorem fact839 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.IrregularLattice) := TopologyByExample.IrregularLattice.not_semiregularSpace
theorem fact840 : ¬(RegularSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact839 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.IrregularLattice)))
theorem fact841 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact840 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.IrregularLattice)))
theorem fact842 : ¬(DiscreteTopology TopologyByExample.IrregularLattice) :=
  propLogic1 _ _ fact841 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.IrregularLattice)))
theorem fact843 : ¬(LocallyConnectedSpace TopologyByExample.IrregularLattice) :=
  propLogic20 _ _ _ fact838 fact842 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.IrregularLattice)))
theorem fact844 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic59 _ _ fact843 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.IrregularLattice)))
theorem fact845 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)))) :=
  propLogic59 _ _ fact844 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact846 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic27 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact847 : TopologyByExample.ScatteredSpace TopologyByExample.IrregularLattice := TopologyByExample.IrregularLattice.instScatteredSpace
theorem fact848 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic51 _ _ fact847 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.IrregularLattice)))
theorem fact849 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic51 _ _ fact848 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact850 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic27 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact851 : T0Space TopologyByExample.IrregularLattice :=
  propLogic4 _ _ fact847 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact852 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice)) :=
  propLogic51 _ _ fact851 («conditional_rule.open-extension-t0» (X := (TopologyByExample.IrregularLattice)))
theorem fact853 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))) :=
  propLogic51 _ _ fact852 («conditional_rule.open-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.IrregularLattice))))
theorem fact854 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact855 : TopologyByExample.ArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_arc
theorem fact856 : TopologyByExample.ArcConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) :=
  propLogic44 _ _ _ fact854 fact855 (fun _ _ ↦ «conditional_rule.product-arc-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact857 : TopologyByExample.LocallyArcConnectedSpace (WithTopology (ℝ) ⊤) := TopologyByExample.ArcExampleCoverage.indiscrete_local
theorem fact858 : LocallyPathConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact857 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact859 : IndiscreteTopology (WithTopology (ℝ) ⊤) :=
  (by
    let X := WithTopology (ℝ) ⊤
    exact (inferInstance))
theorem fact860 : ¬(Subsingleton (WithTopology (ℝ) ⊤)) :=
  have h1631 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1631
  (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1631
    exact (not_subsingleton X))
theorem fact861 : ¬(DiscreteTopology (WithTopology (ℝ) ⊤)) :=
  propLogic9 _ _ _ fact859 fact860 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact862 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology (ℝ) ⊤)) :=
  propLogic8 _ _ _ fact858 fact861 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology (ℝ) ⊤)))
theorem fact863 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1634 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  have h1636 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1636
  have _h1635 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1636
    exact (inferInstance))
  propLogic110 _ _ _ fact862 («conditional_rule.product-totally-path-disconnected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact864 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic57 _ _ _ fact856 fact863 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact865 : CompletelyNormalSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) :=
  have h1642 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1642
  have _h1641 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1642
    exact (inferInstance))
  propLogic45 _ _ _ fact859 fact369 («conditional_rule.product-indiscrete-completely-normal» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact866 : CompletelyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic51 _ _ fact865 («conditional_rule.open-extension-completely-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact867 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have h1647 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  let : Nonempty TopologyByExample.WarsawCircle := h1647
  have h1649 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1649
  have h1648 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1649
    exact (inferInstance))
  let : Nonempty (WithTopology (ℝ) ⊤) := h1648
  have _h1646 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-completely-regular» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact868 : PreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact869 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact870 : ¬(LocallyConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1657 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  have h1659 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1659
  have _h1658 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1659
    exact (inferInstance))
  propLogic113 _ _ _ fact388 («conditional_rule.product-locally-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact871 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  propLogic59 _ _ fact870 («conditional_rule.open-extension-locally-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact872 : ¬(LocallyPathConnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic0 _ _ fact388 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact873 : ¬(LocallyPathConnectedSpace ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  have _h1666 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  have h1668 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1668
  have _h1667 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1668
    exact (inferInstance))
  propLogic113 _ _ _ fact872 («conditional_rule.product-locally-path-connected» (X := (TopologyByExample.WarsawCircle)) (Y := (WithTopology (ℝ) ⊤)))
theorem fact874 : ¬(LocallyPathConnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  propLogic59 _ _ fact873 («conditional_rule.open-extension-locally-path-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact875 : NormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact876 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact877 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have h1677 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  let : Nonempty TopologyByExample.WarsawCircle := h1677
  have h1679 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1679
  have h1678 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1679
    exact (inferInstance))
  let : Nonempty (WithTopology (ℝ) ⊤) := h1678
  have _h1676 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-perfectly-normal» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact878 : ¬(RegularSpace (TopologyByExample.OpenExtension ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)))) :=
  have h1683 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  let : Nonempty TopologyByExample.WarsawCircle := h1683
  have h1685 : Nontrivial (WithTopology (ℝ) ⊤) := inferInstance
  let : Nontrivial (WithTopology (ℝ) ⊤) := h1685
  have h1684 : Nonempty (WithTopology (ℝ) ⊤) := (by
    let X := WithTopology (ℝ) ⊤
    let h_nontrivial := h1685
    exact (inferInstance))
  let : Nonempty (WithTopology (ℝ) ⊤) := h1684
  have _h1682 : Nonempty ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤)) := inferInstance
  propLogic58 _ («conditional_rule.open-extension-not-regular» (X := ((TopologyByExample.WarsawCircle) × (WithTopology (ℝ) ⊤))))
theorem fact879 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact880 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact881 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact882 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact881 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact883 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ _ fact880 fact882 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact884 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact885 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact886 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact887 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact886 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact888 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact887 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact889 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact888 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact890 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact891 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact890 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact892 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ _ fact891 fact887 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact893 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact892 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact894 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact895 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact894 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact896 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact895 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact897 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact885 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact898 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact897 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact899 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact898 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact900 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact901 : ¬(DiscreteTopology TopologyByExample.PosetTwoZeros) :=
  propLogic21 _ _ _ fact885 fact900 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact902 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PosetTwoZeros) :=
  propLogic11 _ _ _ fact895 fact882 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact903 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact880 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact904 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h1720 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic2 _ _ _ fact885 fact903 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact905 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact881 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact906 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact884 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact907 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic20 _ _ _ fact880 fact901 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact908 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact894 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact909 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact879 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact910 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact911 : ParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact885 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact912 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic13 _ _ _ fact910 fact895 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact913 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact912 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact914 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic47 _ _ _ _ fact890 fact910 fact887 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact915 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact906 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact916 : ¬(TotallyDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic16 _ _ _ fact908 fact901 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact917 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic8 _ _ _ fact909 fact901 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact918 : ¬(TotallySeparatedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact915 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact919 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact915 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact920 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact885 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact921 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic7 _ _ _ fact908 fact887 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact922 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact923 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact922 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact924 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact923 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact925 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1759 : Nonempty (ℕ → Bool) := inferInstance
  have _h1760 : Nonempty TopologyByExample.OmegaOne := inferInstance
  propLogic65 _ _ _ fact924 («conditional_rule.product-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact926 : T1Space (ℕ → Bool) :=
  propLogic51 _ _ fact294 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact927 : FirstCountableTopology (ℕ → Bool) :=
  propLogic51 _ _ fact280 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact928 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic80 _ _ fact271 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact929 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  propLogic142 _ _ _ _ _ _ _ _ _ fact922 fact926 fact927 fact928 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact930 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic51 _ _ fact270 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact931 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact932 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1776 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1775 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact931 h1776
    exact h1775
theorem fact933 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact934 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic44 _ _ _ fact932 fact933 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact935 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic44 _ _ _ fact934 fact933 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact936 : CompletelyRegularSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ _ fact930 fact935 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact937 : CompactSpace (ℕ → Bool) :=
  propLogic51 _ _ fact263 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact938 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact939 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact938 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact940 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact939 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact941 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact940 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact942 : TopologyByExample.CountablyMetacompactSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic143 _ _ _ _ _ fact937 fact941 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact943 : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) :=
  propLogic51 _ _ fact283 («conditional_rule.countable-power-functionally-hausdorff» (X := (Bool)))
theorem fact944 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact945 : T0Space TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact944 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact946 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ _ fact935 fact945 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem fact947 : TopologyByExample.FunctionallyHausdorffSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ _ fact943 fact946 (fun _ _ ↦ «conditional_rule.product-functionally-hausdorff.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact948 : ¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1799 : Nonempty (ℕ → Bool) := inferInstance
  have _h1800 : Nonempty TopologyByExample.OmegaOne := inferInstance
  propLogic65 _ _ _ fact923 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact949 : RegularSpace (ℕ → Bool) :=
  propLogic51 _ _ fact292 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact950 : SecondCountableTopology (ℕ → Bool) :=
  propLogic51 _ _ fact279 («conditional_rule.countable-power-second-countable» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact951 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1809 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1808 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic3 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact931 h1809
    exact h1808
theorem fact952 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact951 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact953 : NormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic144 _ _ _ _ _ _ _ _ _ _ _ fact937 fact949 fact950 fact952 fact940 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact954 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact955 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic8 _ _ _ fact939 fact954 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact956 : ¬(ParacompactSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1815 : Nonempty (ℕ → Bool) := inferInstance
  propLogic34 _ _ fact955 («conditional_rule.product-paracompact-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact957 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1818 : Nonempty (ℕ → Bool) := inferInstance
  propLogic34 _ _ fact922 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact958 : RegularSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ _ fact949 fact934 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact959 : T0Space (ℕ → Bool) :=
  propLogic51 _ _ fact282 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact960 : T0Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ _ fact959 fact945 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact961 : T1Space TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact932 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact962 : T1Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ _ fact926 fact961 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact963 : T2Space (ℕ → Bool) :=
  propLogic51 _ _ fact293 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact964 : T2Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ _ fact963 fact932 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact965 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic51 _ _ fact295 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact966 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic13 _ _ _ fact944 fact961 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact967 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ _ fact965 fact966 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact968 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic51 _ _ fact296 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact969 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ fact966 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact970 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ _ fact968 fact969 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact971 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic51 _ _ fact297 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact972 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic68 _ _ _ _ fact932 fact966 fact933 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact973 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic17 _ _ _ fact972 fact945 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact974 : TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ _ fact971 fact973 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact975 : T25Space (ℕ → Bool) :=
  propLogic51 _ _ fact299 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact976 : T25Space TopologyByExample.OmegaOne :=
  propLogic14 _ _ _ fact945 fact934 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact977 : T25Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ _ fact975 fact976 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact978 : TopologyByExample.ArcConnectedSpace TopologyByExample.LongLine :=
  propLogic18 _ _ _ fact150 fact504 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LongLine)))
theorem fact979 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongLine) :=
  propLogic8 _ _ _ fact494 fact176 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongLine)))
theorem fact980 : TopologyByExample.ArcConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic145 _ _ _ _ fact416 fact978 fact979 («conditional_rule.product-ultraconnected-arc-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact981 : ¬(CompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have h1868 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1868
  have _h1867 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1868
    exact (inferInstance))
  have _h1869 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic65 _ _ _ fact144 («conditional_rule.product-compact» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact982 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have h1873 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1873
  have _h1872 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1873
    exact (inferInstance))
  have _h1874 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic66 _ _ _ fact403 («conditional_rule.product-completely-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact983 : WeaklyLocallyCompactSpace TopologyByExample.LongLine := TopologyByExample.LongLine.instWeaklyLocallyCompactSpace
theorem fact984 : RegularSpace TopologyByExample.LongLine :=
  propLogic44 _ _ _ fact150 fact983 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongLine)))
theorem fact985 : CompletelyRegularSpace TopologyByExample.LongLine :=
  propLogic44 _ _ _ fact984 fact983 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.LongLine)))
theorem fact986 : CompletelyRegularSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic18 _ _ _ fact407 fact985 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact987 : PreconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic18 _ _ _ fact408 fact505 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact988 : TopologyByExample.CountablyMetacompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic143 _ _ _ _ _ fact399 fact509 («conditional_rule.product-countably-metacompact-compact-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact989 : ¬(DiscreteTopology ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have _h1887 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic34 _ _ fact412 («conditional_rule.product-discrete-first-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact990 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have h1891 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1891
  have _h1890 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1891
    exact (inferInstance))
  have _h1892 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic66 _ _ _ fact415 («conditional_rule.product-functionally-hausdorff» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact991 : TopologyByExample.LocallyArcConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  have _h1895 : Nontrivial TopologyByExample.LongLine := inferInstance
  propLogic146 _ _ _ _ fact978 fact173 fact400 («conditional_rule.product-indiscrete-locally-arc-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact992 : LocallyConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic18 _ _ _ fact419 fact495 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact993 : LocallyPathConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic18 _ _ _ fact418 fact494 (fun _ _ ↦ «conditional_rule.product-locally-path-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact994 : ¬(TopologicalSpace.MetrizableSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have h1903 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1903
  have _h1902 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1903
    exact (inferInstance))
  have _h1904 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic66 _ _ _ fact422 («conditional_rule.product-metrizable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact995 : NormalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic144 _ _ _ _ _ _ _ _ _ _ _ fact399 fact425 fact426 fact524 fact508 («conditional_rule.product-normal-compact-regular-second-countable» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact996 : ¬(ParacompactSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have h1910 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1910
  have _h1909 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1910
    exact (inferInstance))
  propLogic34 _ _ fact527 («conditional_rule.product-paracompact-second-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact997 : TopologyByExample.PathPreconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic18 _ _ _ fact420 fact504 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact998 : ¬(PerfectlyNormalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have h1916 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1916
  have _h1915 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1916
    exact (inferInstance))
  propLogic34 _ _ fact174 («conditional_rule.product-perfectly-normal-second-factor» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact999 : RegularSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine)) :=
  propLogic18 _ _ _ fact425 fact984 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1000 : ¬(TopologyByExample.ScatteredSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have h1922 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1922
  have _h1921 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1922
    exact (inferInstance))
  have _h1923 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic66 _ _ _ fact402 («conditional_rule.product-scattered» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1001 : ¬(IndiscreteTopology TopologyByExample.LongLine) :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongLine)))
theorem fact1002 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.LongLine) :=
  propLogic6 _ _ _ fact985 fact1001 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact1003 : ¬(TopologyByExample.StronglyConnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have h1931 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1931
  have _h1930 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1931
    exact (inferInstance))
  have _h1932 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic65 _ _ _ fact1002 («conditional_rule.product-strongly-connected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1004 : ¬(T0Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have h1936 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1936
  have _h1935 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1936
    exact (inferInstance))
  have _h1937 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic66 _ _ _ fact401 («conditional_rule.product-t0» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1005 : ¬(T1Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have h1941 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1941
  have _h1940 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1941
    exact (inferInstance))
  have _h1942 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic66 _ _ _ fact427 («conditional_rule.product-t1» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1006 : ¬(T2Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have h1946 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1946
  have _h1945 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1946
    exact (inferInstance))
  have _h1947 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic66 _ _ _ fact421 («conditional_rule.product-t2» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1007 : ¬(TotallyDisconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have h1951 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1951
  have _h1950 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1951
    exact (inferInstance))
  have _h1952 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic66 _ _ _ fact428 («conditional_rule.product-totally-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1008 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have h1956 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1956
  have _h1955 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1956
    exact (inferInstance))
  have _h1957 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic66 _ _ _ fact429 («conditional_rule.product-totally-path-disconnected» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1009 : ¬(TotallySeparatedSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have h1961 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1961
  have _h1960 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1961
    exact (inferInstance))
  have _h1962 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic66 _ _ _ fact430 («conditional_rule.product-totally-separated» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1010 : ¬(T25Space ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have h1966 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1966
  have _h1965 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1966
    exact (inferInstance))
  have _h1967 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic66 _ _ _ fact431 («conditional_rule.product-urysohn» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1011 : ¬(ZeroDimensionalSpace TopologyByExample.LongLine) :=
  propLogic7 _ _ _ fact505 fact1001 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongLine)))
theorem fact1012 : ¬(ZeroDimensionalSpace ((WithTopology Bool ⊤) × (TopologyByExample.LongLine))) :=
  have h1973 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h1973
  have _h1972 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h1973
    exact (inferInstance))
  have _h1974 : Nonempty TopologyByExample.LongLine := inferInstance
  propLogic65 _ _ _ fact1011 («conditional_rule.product-zero-dimensional» (X := (WithTopology Bool ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1013 : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.ArcExampleCoverage.radialPlane_arc
theorem fact1014 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1013 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1015 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_pseudocompactSpace
theorem fact1016 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1015 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem fact1017 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic9 _ _ _ fact1014 fact1016 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1018 : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
theorem fact1019 : ¬(CountablyCompactSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1015 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem fact1020 : ¬(CompactSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1019 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialPlane)))
theorem fact1021 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_semiregularSpace
theorem fact1022 : ¬(RegularSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1021 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RadialPlane)))
theorem fact1023 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1022 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact1024 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1023 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RadialPlane)))
theorem fact1025 : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.separableSpace
theorem fact1026 : ¬(NormalSpace TopologyByExample.RadialPlane) :=
  propLogic50 _ _ _ fact1025 fact1018 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RadialPlane)) (h2 := h2))
theorem fact1027 : ¬(CompletelyNormalSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1026 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialPlane)))
theorem fact1028 : ¬(CompletelyRegularSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1022 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact1029 : PreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1014 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1030 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_countablyMetacompactSpace
theorem fact1031 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1030 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RadialPlane)))
theorem fact1032 : ¬(DiscreteTopology TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact1023 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.RadialPlane)))
theorem fact1033 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.submetrizableSpace
theorem fact1034 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1033 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialPlane)))
theorem fact1035 : T25Space TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1034 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact1036 : T2Space TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1035 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialPlane)))
theorem fact1037 : T1Space TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1036 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RadialPlane)))
theorem fact1038 : TopologyByExample.HasClosedPoint TopologyByExample.RadialPlane :=
  have _h2013 : Nonempty TopologyByExample.RadialPlane := inferInstance
  propLogic3 _ _ fact1037 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialPlane)))
theorem fact1039 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1017 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact1040 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.locallyArcConnectedSpace
theorem fact1041 : LocallyPathConnectedSpace TopologyByExample.RadialPlane :=
  propLogic4 _ _ fact1040 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1042 : LocallyConnectedSpace TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1041 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1043 : ¬(ParacompactSpace TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1031 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem fact1044 : ¬(PerfectlyNormalSpace TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1031 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem fact1045 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RadialPlane) :=
  propLogic5 _ _ _ fact1014 fact1016 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact1046 : ¬(Subsingleton TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1017 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact1047 : T0Space TopologyByExample.RadialPlane :=
  propLogic3 _ _ fact1037 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialPlane)))
theorem fact1048 : ¬(TotallyDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic7 _ _ _ fact1029 fact1032 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RadialPlane)))
theorem fact1049 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic8 _ _ _ fact1041 fact1032 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RadialPlane)))
theorem fact1050 : ¬(TotallySeparatedSpace TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1048 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact1051 : ¬(ZeroDimensionalSpace TopologyByExample.RadialPlane) :=
  propLogic0 _ _ fact1028 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact1052 : ¬(¬ IsMeagre (Set.univ : Set (Topology.WithUpper ℕ))) :=
  have h2041 : NoMaxOrder ℕ := inferInstance
  let : NoMaxOrder ℕ := h2041
  have h2042 : Countable ℕ := inferInstance
  let : Countable ℕ := h2042
  have h2043 : ∃ s : Set ℕ, s.Countable ∧ ∀ x, ∃ y ∈ s, x ≤ y := (by
    let X := ℕ
    let h_no_top := h2041
    let h_countable := h2042
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕ
    let h_no_top := h2041
    let h_countable := h2042
    let h_countable_cofinal := h2043
    exact (TopologyByExample.RightOrderTopologies.not_not_isMeagre_univ h_countable_cofinal))
theorem fact1053 : ¬(BaireSpace (Topology.WithUpper ℕ)) :=
  have h2045 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h2046 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h2045
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h2046
  have _h2044 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h2045
    let h_nonempty := h2046
    exact (inferInstance))
  propLogic1 _ _ fact1052 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (Topology.WithUpper ℕ)))
theorem fact1054 : CompactSpace (Topology.WithUpper ℕ) :=
  have h2049 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := ℕ
    let h_has_bot := h2049
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact1055 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1056 : CompletelyNormalSpace (Topology.WithUpper ℕ) :=
  propLogic3 _ _ fact1055 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕ)))
theorem fact1057 : CountablyCompactSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact1054 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕ)))
theorem fact1058 : ¬(RegularSpace (Topology.WithUpper ℕ)) :=
  propLogic16 _ _ _ fact1057 fact1053 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact1059 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1058 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕ)))
theorem fact1060 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact1055 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1061 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic3 _ _ fact1060 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1062 : PreconnectedSpace (Topology.WithUpper ℕ) :=
  propLogic3 _ _ fact1061 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1063 : TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact1057 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact1064 : TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕ) :=
  propLogic3 _ _ fact1063 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕ)))
theorem fact1065 : PreirreducibleSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact1055 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕ)))
theorem fact1066 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact1065 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1067 : ¬(Subsingleton (Topology.WithUpper ℕ)) :=
  have h2075 : Nontrivial ℕ := inferInstance
  let : Nontrivial ℕ := h2075
  (by
    let X := ℕ
    let h_nontrivial := h2075
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1068 : ¬(TopologyByExample.FunctionallyHausdorffSpace (Topology.WithUpper ℕ)) :=
  propLogic11 _ _ _ fact1066 fact1067 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1069 : T0Space (Topology.WithUpper ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1070 : TopologyByExample.HasClosedPoint (Topology.WithUpper ℕ) :=
  have h2080 : ∃ x : ℕ, IsBot x := ⟨⊥, isBot_bot⟩
  have h2081 : Nonempty ℕ := (by
    let X := ℕ
    let h_has_bot := h2080
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty ℕ := h2081
  have _h2079 : Nonempty (Topology.WithUpper ℕ) := (by
    let X := ℕ
    let h_has_bot := h2080
    let h_nonempty := h2081
    exact (inferInstance))
  propLogic2 _ _ _ fact1054 fact1069 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Topology.WithUpper ℕ)))
theorem fact1071 : NormalSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact1056 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕ)))
theorem fact1072 : LocallyPathConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact1055 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1073 : LocallyConnectedSpace (Topology.WithUpper ℕ) :=
  propLogic3 _ _ fact1072 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕ)))
theorem fact1074 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper ℕ)) :=
  propLogic0 _ _ fact1053 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (Topology.WithUpper ℕ)))
theorem fact1075 : ¬(TopologyByExample.HasDispersionPoint (Topology.WithUpper ℕ)) :=
  propLogic120 _ _ _ _ _ fact1069 fact1071 fact1073 fact1074 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-scattered» (X := (Topology.WithUpper ℕ)))
theorem fact1076 : ¬(IndiscreteTopology (Topology.WithUpper ℕ)) :=
  propLogic19 _ _ _ fact1069 fact1067 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1077 : ParacompactSpace (Topology.WithUpper ℕ) :=
  propLogic4 _ _ fact1054 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Topology.WithUpper ℕ)))
theorem fact1078 : ¬(R0Space (Topology.WithUpper ℕ)) :=
  propLogic15 _ _ _ fact1060 fact1076 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (Topology.WithUpper ℕ)))
theorem fact1079 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕ)) :=
  propLogic1 _ _ fact1078 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Topology.WithUpper ℕ)))
theorem fact1080 : ¬(T1Space (Topology.WithUpper ℕ)) :=
  propLogic0 _ _ fact1078 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (Topology.WithUpper ℕ)))
theorem fact1081 : ¬(T2Space (Topology.WithUpper ℕ)) :=
  propLogic7 _ _ _ fact1065 fact1067 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1082 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℕ)) :=
  propLogic6 _ _ _ fact1061 fact1067 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Topology.WithUpper ℕ)))
theorem fact1083 : ¬(T25Space (Topology.WithUpper ℕ)) :=
  propLogic0 _ _ fact1081 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Topology.WithUpper ℕ)))
theorem fact1084 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.arc
theorem fact1085 : ¬(CountablyCompactSpace (Topology.WithUpper ℝ)) :=
  have h2111 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h2111
  have h2112 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h2111
    exact (inferInstance))
  let : Nonempty ℝ := h2112
  have h2113 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h2113
  have h2114 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h2115 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h2111
    let h_nonempty := h2112
    let h_no_bot := h2113
    let h_embeds_in_reals := h2114
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h2111
    let h_nonempty := h2112
    let h_no_bot := h2113
    let h_embeds_in_reals := h2114
    let h_countable_coinitial := h2115
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact1086 : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogic1 _ _ fact1085 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
theorem fact1087 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1088 : CompletelyNormalSpace (Topology.WithUpper ℝ) :=
  propLogic3 _ _ fact1087 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℝ)))
theorem fact1089 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1084 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact1090 : PreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic3 _ _ fact1089 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℝ)))
theorem fact1091 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℝ)) :=
  have h2125 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h2125
  have h2126 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h2125
    exact (inferInstance))
  let : Nonempty ℝ := h2126
  have h2127 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h2127
  have h2128 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h2129 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h2125
    let h_nonempty := h2126
    let h_no_bot := h2127
    let h_embeds_in_reals := h2128
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h2125
    let h_nonempty := h2126
    let h_no_bot := h2127
    let h_embeds_in_reals := h2128
    let h_countable_coinitial := h2129
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact1092 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic0 _ _ fact1091 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℝ)))
theorem fact1093 : PreirreducibleSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1087 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℝ)))
theorem fact1094 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1087 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℝ)))
theorem fact1095 : ∀ s : Set (Topology.WithUpper ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic3 _ _ fact1094 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (Topology.WithUpper ℝ)))
theorem fact1096 : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.local_arc
theorem fact1097 : LocallyPathConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1096 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact1098 : LocallyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic3 _ _ fact1097 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℝ)))
theorem fact1099 : NormalSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1088 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℝ)))
theorem fact1100 : ¬(ParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic0 _ _ fact1092 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
theorem fact1101 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic4 _ _ fact1093 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℝ)))
theorem fact1102 : ¬(Subsingleton (Topology.WithUpper ℝ)) :=
  have h2149 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h2149
  (by
    let X := ℝ
    let h_nontrivial := h2149
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1103 : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1104 : ¬(T1Space (Topology.WithUpper ℝ)) :=
  propLogic8 _ _ _ fact1095 fact1085 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)) (h2 := h2))
theorem fact1105 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogic6 _ _ _ fact1089 fact1102 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (Topology.WithUpper ℝ)))
theorem fact1106 : PerfectlyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact859 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact1107 : CompletelyNormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact1106 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact1108 : CompletelyNormalSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact1107 fact501 («conditional_rule.sum-completely-normal» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1109 : ZeroDimensionalSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact859 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology (ℝ) ⊤)))
theorem fact1110 : CompletelyRegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact1109 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact1111 : CompletelyRegularSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact1110 fact985 («conditional_rule.sum-completely-regular» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1112 : PreirreducibleSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact859 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1113 : TopologyByExample.StronglyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact1112 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1114 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology (ℝ) ⊤)) :=
  propLogic11 _ _ _ fact1113 fact860 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact1115 : ¬(TopologyByExample.FunctionallyHausdorffSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact1114 («conditional_rule.sum-functionally-hausdorff» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1116 : TopologyByExample.LocallyArcConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact857 fact173 («conditional_rule.sum-locally-arc-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1117 : LocallyConnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact858 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1118 : LocallyConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact1117 fact495 («conditional_rule.sum-locally-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1119 : LocallyPathConnectedSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact858 fact494 («conditional_rule.sum-locally-path-connected» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1120 : TopologyByExample.UltraconnectedSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact859 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology (ℝ) ⊤)))
theorem fact1121 : NormalSpace (WithTopology (ℝ) ⊤) :=
  propLogic3 _ _ fact1120 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology (ℝ) ⊤)))
theorem fact1122 : NormalSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact1121 fact524 («conditional_rule.sum-normal» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1123 : RegularSpace (WithTopology (ℝ) ⊤) :=
  propLogic4 _ _ fact1110 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology (ℝ) ⊤)))
theorem fact1124 : RegularSpace ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine)) :=
  propLogic67 _ _ _ fact1123 fact984 («conditional_rule.sum-regular» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1125 : ¬(T0Space (WithTopology (ℝ) ⊤)) :=
  propLogic7 _ _ _ fact859 fact860 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact1126 : ¬(T0Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact1125 («conditional_rule.sum-t0» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1127 : ¬(T1Space (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact1125 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology (ℝ) ⊤)))
theorem fact1128 : ¬(T1Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact1127 («conditional_rule.sum-t1» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1129 : ¬(T2Space (WithTopology (ℝ) ⊤)) :=
  propLogic7 _ _ _ fact1112 fact860 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (WithTopology (ℝ) ⊤)))
theorem fact1130 : ¬(T2Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact1129 («conditional_rule.sum-t2» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1131 : ¬(T25Space (WithTopology (ℝ) ⊤)) :=
  propLogic0 _ _ fact1129 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology (ℝ) ⊤)))
theorem fact1132 : ¬(T25Space ((WithTopology (ℝ) ⊤) ⊕ (TopologyByExample.LongLine))) :=
  propLogic66 _ _ _ fact1131 («conditional_rule.sum-urysohn» (X := (WithTopology (ℝ) ⊤)) (Y := (TopologyByExample.LongLine)))
theorem fact1133 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_semiregularSpace
theorem fact1134 : ¬(RegularSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1133 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1135 : ¬(CompletelyRegularSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1134 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1136 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact1137 : ¬(T25Space TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact1136 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1138 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1137 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1139 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact1140 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact1141 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact1140 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1142 : TotallyDisconnectedSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instTotallyDisconnectedSpace
theorem fact1143 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact1142 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1144 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact1136 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1145 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic27 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact1146 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic71 _ _ _ _ _ fact469 fact1145 fact437 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1147 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic45 _ _ _ fact364 fact369 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1148 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic70 _ _ _ _ _ fact469 fact1145 fact447 fact1147 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1149 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic45 _ _ _ fact364 fact373 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1150 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic70 _ _ _ _ _ fact469 fact1145 fact449 fact1149 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1151 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic45 _ _ _ fact364 fact376 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1152 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic70 _ _ _ _ _ fact469 fact1145 fact455 fact1151 («conditional_rule.wedge-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1153 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic71 _ _ _ _ _ fact469 fact1145 fact468 («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1154 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic27 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1155 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic118 _ _ _ _ _ fact469 fact1145 fact471 («conditional_rule.wedge-locally-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1156 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic43 _ _ _ fact364 fact388 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1157 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic119 _ _ _ _ _ fact469 fact1145 fact1156 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1158 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic118 _ _ _ _ _ fact469 fact1145 fact442 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1159 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic46 _ _ _ fact364 fact390 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1160 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic72 _ _ _ _ _ fact469 fact1145 fact477 fact1159 («conditional_rule.wedge-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1161 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic4 _ _ fact854 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1162 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic46 _ _ _ fact364 fact1161 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1163 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic72 _ _ _ _ _ fact469 fact1145 fact465 fact1162 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1164 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic46 _ _ _ fact364 fact371 («conditional_rule.indiscrete-tail-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1165 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic72 _ _ _ _ _ fact469 fact1145 fact481 fact1164 («conditional_rule.wedge-regular» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1166 : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic118 _ _ _ _ _ fact469 fact1145 fact482 («conditional_rule.wedge-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1167 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic118 _ _ _ _ _ fact469 fact1145 fact485 («conditional_rule.wedge-t1» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1168 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic118 _ _ _ _ _ fact469 fact1145 fact466 («conditional_rule.wedge-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1169 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic118 _ _ _ _ _ fact469 fact1145 fact467 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared03
