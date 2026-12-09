/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.ConnectednessSeparationCovering.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.ErdosNormExtension
public import TopologyByExample.Spaces.HewittCondensedBernsteinCone
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.SierpinskiCircle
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
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.InterlockingMetacompact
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.RadialCountablyMetacompact
import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationQuotient
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SeqCompactProduct
import TopologyByExample.Theorems.SequentialInverseLimit
import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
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
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared base-space witness facts (shard 03).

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
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
theorem fact1 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
theorem fact2 : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
theorem fact3 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact4 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact3 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact5 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem fact6 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem fact7 : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic8 _ _ _ fact1 fact6 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact8 : CompletelyRegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ fact7 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact9 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact10 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact11 : CountablyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact12 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 _ _ fact11 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact13 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact14 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
theorem fact15 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact16 : T1Space TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ fact6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact17 : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h24 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact18 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic2 _ _ fact5 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact19 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact20 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact21 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic4 _ _ fact20 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact22 : NormalSpace TopologyByExample.AlexandroffSquare :=
  propLogic8 _ _ _ fact1 fact6 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact23 : ParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact24 : R0Space TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact25 : ¬(Subsingleton TopologyByExample.AlexandroffSquare) :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact26 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) :=
  propLogic16 _ _ _ fact0 fact25 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact27 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic10 _ _ _ fact8 fact19 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact28 : T0Space TopologyByExample.AlexandroffSquare :=
  propLogic6 _ _ fact16 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact29 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic11 _ _ _ fact10 fact15 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact30 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic10 _ _ _ fact9 fact25 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact31 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact32 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic12 _ _ _ fact24 fact19 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact33 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic11 _ _ _ fact10 fact19 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact34 : T2Space TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.t2Space
theorem fact35 : PreconnectedSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.preconnectedSpace
theorem fact36 : LocallyPathConnectedSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.locallyPathConnectedSpace
theorem fact37 : TopologyByExample.PathPreconnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic0 _ _ _ fact35 fact36 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact38 : TopologyByExample.ArcConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic1 _ _ _ fact34 fact37 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact39 : ¬(ParacompactSpace TopologyByExample.BingHArcSpace) := TopologyByExample.BingHArcSpace.not_paracompactSpace
theorem fact40 : ¬(CompactSpace TopologyByExample.BingHArcSpace) :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact41 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.BingHArcSpace) :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact42 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.BingHArcSpace) :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.BingHArcSpace)))
theorem fact43 : PerfectlyNormalSpace TopologyByExample.BingHArcSpace := TopologyByExample.BingHArcSpace.perfectlyNormalSpace
theorem fact44 : CompletelyNormalSpace TopologyByExample.BingHArcSpace :=
  propLogic6 _ _ fact43 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.BingHArcSpace)))
theorem fact45 : NormalSpace TopologyByExample.BingHArcSpace :=
  propLogic5 _ _ fact44 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.BingHArcSpace)))
theorem fact46 : R0Space TopologyByExample.BingHArcSpace :=
  propLogic5 _ _ fact43 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.BingHArcSpace)))
theorem fact47 : CompletelyRegularSpace TopologyByExample.BingHArcSpace :=
  propLogic7 _ _ _ fact45 fact46 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.BingHArcSpace)))
theorem fact48 : TopologyByExample.CountablyParacompactSpace TopologyByExample.BingHArcSpace :=
  propLogic6 _ _ fact43 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact49 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.BingHArcSpace :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact50 : ¬(DiscreteTopology TopologyByExample.BingHArcSpace) :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.BingHArcSpace)))
theorem fact51 : T1Space TopologyByExample.BingHArcSpace :=
  propLogic6 _ _ fact34 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.BingHArcSpace)))
theorem fact52 : T0Space TopologyByExample.BingHArcSpace :=
  propLogic6 _ _ fact51 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.BingHArcSpace)))
theorem fact53 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.BingHArcSpace :=
  propLogic8 _ _ _ fact47 fact52 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.BingHArcSpace)))
theorem fact54 : TopologyByExample.HasClosedPoint TopologyByExample.BingHArcSpace :=
  have _h89 : Nonempty TopologyByExample.BingHArcSpace := inferInstance
  propLogic6 _ _ fact51 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.BingHArcSpace)))
theorem fact55 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic1 _ _ _ fact34 fact36 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact56 : LocallyConnectedSpace TopologyByExample.BingHArcSpace :=
  propLogic6 _ _ fact36 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact57 : RegularSpace TopologyByExample.BingHArcSpace :=
  propLogic5 _ _ fact47 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.BingHArcSpace)))
theorem fact58 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.BingHArcSpace) :=
  propLogic9 _ _ _ fact55 fact50 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem fact59 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic12 _ _ _ fact54 fact40 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact60 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic16 _ _ _ fact45 fact59 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact61 : ¬(TotallyDisconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic11 _ _ _ fact35 fact50 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem fact62 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.BingHArcSpace) :=
  propLogic12 _ _ _ fact36 fact50 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.BingHArcSpace)))
theorem fact63 : ¬(TotallySeparatedSpace TopologyByExample.BingHArcSpace) :=
  propLogic2 _ _ fact61 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.BingHArcSpace)))
theorem fact64 : T25Space TopologyByExample.BingHArcSpace :=
  propLogic5 _ _ fact53 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.BingHArcSpace)))
theorem fact65 : ¬(ZeroDimensionalSpace TopologyByExample.BingHArcSpace) :=
  propLogic11 _ _ _ fact56 fact39 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.BingHArcSpace)))
theorem fact66 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact67 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact68 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact69 : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly :=
  propLogic50 _ _ _ _ fact66 fact67 fact68 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.Butterfly)))
theorem fact70 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact71 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact72 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Butterfly) :=
  propLogic21 _ _ _ fact68 fact71 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact73 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact74 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact75 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact76 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic21 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact77 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Butterfly) :=
  propLogic4 _ _ fact76 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Butterfly)))
theorem fact78 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact79 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic13 _ _ _ fact66 fact78 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact80 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact81 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact82 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic6 _ _ fact81 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact83 : NormalSpace TopologyByExample.Butterfly :=
  propLogic13 _ _ _ fact66 fact82 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact84 : R0Space TopologyByExample.Butterfly :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact85 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic7 _ _ _ fact83 fact84 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact86 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic6 _ _ fact67 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact87 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic6 _ _ fact79 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact88 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Butterfly :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Butterfly)))
theorem fact89 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact90 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic6 _ _ fact89 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact91 : T25Space TopologyByExample.Butterfly :=
  propLogic5 _ _ fact90 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact92 : T2Space TopologyByExample.Butterfly :=
  propLogic6 _ _ fact91 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact93 : T1Space TopologyByExample.Butterfly :=
  propLogic6 _ _ fact92 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Butterfly)))
theorem fact94 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h152 : Nonempty TopologyByExample.Butterfly := inferInstance
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact95 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Butterfly) :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Butterfly)))
theorem fact96 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact97 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic5 _ _ fact68 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact98 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic6 _ _ fact97 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact99 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic13 _ _ _ fact66 fact82 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact100 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Butterfly) :=
  propLogic9 _ _ _ fact68 fact71 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact101 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic12 _ _ _ fact84 fact96 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact102 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic16 _ _ _ fact83 fact101 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.Butterfly)))
theorem fact103 : T0Space TopologyByExample.Butterfly :=
  propLogic6 _ _ fact93 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact104 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic11 _ _ _ fact86 fact71 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact105 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic12 _ _ _ fact97 fact71 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact106 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic2 _ _ fact104 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact107 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic11 _ _ _ fact86 fact96 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact108 : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h181 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h181
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem fact109 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h183 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h184 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h183
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h184
  have h185 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h183
    let h_uncountable := h184
    exact (inferInstance))
  let : Infinite ℝ := h185
  (by
    let X := ℝ
    let h_continuum := h183
    let h_uncountable := h184
    let h_infinite := h185
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact110 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact111 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h190 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h191 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h190
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h191
  have h192 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h190
    let h_uncountable := h191
    exact (inferInstance))
  let : Infinite ℝ := h192
  (by
    let X := ℝ
    let h_continuum := h190
    let h_uncountable := h191
    let h_infinite := h192
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact112 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact111 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact113 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact114 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h199 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h200 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h199
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h200
  have h201 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h199
    let h_uncountable := h200
    exact (inferInstance))
  let : Infinite ℝ := h201
  (by
    let X := ℝ
    let h_continuum := h199
    let h_uncountable := h200
    let h_infinite := h201
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact115 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact114 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℝ)))
theorem fact116 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact117 : R0Space (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (CofiniteTopology ℝ)))
theorem fact118 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h210 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h211 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h210
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h211
  (by
    let X := ℝ
    let h_continuum := h210
    let h_uncountable := h211
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact119 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact120 : ¬(IndiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact121 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic12 _ _ _ fact117 fact120 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (CofiniteTopology ℝ)))
theorem fact122 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic14 _ _ _ fact115 fact121 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℝ)))
theorem fact123 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact122 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact124 : T0Space (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact125 : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact111 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact126 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogic17 _ _ _ fact124 fact125 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact127 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact128 : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h226 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h227 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h226
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h227
  have h228 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h226
    let h_uncountable := h227
    exact (inferInstance))
  let : Infinite ℝ := h228
  (by
    let X := ℝ
    let h_continuum := h226
    let h_uncountable := h227
    let h_infinite := h228
    exact (inferInstance))
theorem fact129 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact110 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact130 : TopologyByExample.CountablyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact129 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact131 : TopologyByExample.CountablyMetacompactSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (CofiniteTopology ℝ)))
theorem fact132 : ¬(DiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact133 : ¬(TopologyByExample.FunctionallyHausdorffSpace (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact134 : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have h241 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h242 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h241
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h242
  have h243 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h241
    let h_uncountable := h242
    exact (inferInstance))
  let : Infinite ℝ := h243
  have _h240 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h241
    let h_uncountable := h242
    let h_infinite := h243
    exact (inferInstance))
  propLogic6 _ _ fact116 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact135 : ¬(TopologyByExample.HasDispersionPoint (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact109 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact136 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h248 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h248
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact137 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact138 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact136 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact139 : ParacompactSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact110 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact140 : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℝ) :=
  propLogic5 _ _ fact108 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact141 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic11 _ _ _ fact129 fact118 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact142 : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact109 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact143 : ¬(TopologyByExample.ScatteredSpace (CofiniteTopology ℝ)) :=
  propLogic16 _ _ _ fact108 fact142 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact144 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic11 _ _ _ fact128 fact142 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact145 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic10 _ _ _ fact140 fact142 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact146 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact111 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact147 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic10 _ _ _ fact124 fact146 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact148 : Cardinal.mk TopologyByExample.ErdosNormExtension = Cardinal.continuum := TopologyByExample.ErdosNormExtension.cardinalityContinuum
theorem fact149 : ¬(Cardinal.mk TopologyByExample.ErdosNormExtension < Cardinal.continuum) :=
  propLogic25 _ _ fact148 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.ErdosNormExtension)) (h1 := h1))
theorem fact150 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact151 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic5 _ _ fact150 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact152 : PerfectlyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic5 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact153 : CompletelyNormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic6 _ _ fact152 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact154 : ParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic5 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact155 : T2Space TopologyByExample.ErdosNormExtension :=
  propLogic5 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact156 : NormalSpace TopologyByExample.ErdosNormExtension :=
  propLogic7 _ _ _ fact154 fact155 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact157 : TotallyDisconnectedSpace TopologyByExample.ErdosNormExtension := inferInstance
theorem fact158 : T1Space TopologyByExample.ErdosNormExtension :=
  propLogic6 _ _ fact157 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact159 : R0Space TopologyByExample.ErdosNormExtension :=
  propLogic6 _ _ fact158 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact160 : CompletelyRegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic7 _ _ _ fact156 fact159 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact161 : ¬(Countable TopologyByExample.ErdosNormExtension) :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact162 : TopologyByExample.CountablyParacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic6 _ _ fact152 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact163 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.ErdosNormExtension :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact164 : TopologyByExample.SubmetrizableSpace TopologyByExample.ErdosNormExtension :=
  propLogic5 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact165 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.ErdosNormExtension :=
  propLogic6 _ _ fact164 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact166 : RegularSpace TopologyByExample.ErdosNormExtension :=
  propLogic5 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact167 : SecondCountableTopology TopologyByExample.ErdosNormExtension := inferInstance
theorem fact168 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ErdosNormExtension) :=
  propLogic20 _ _ _ fact167 fact161 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact169 : T0Space TopologyByExample.ErdosNormExtension :=
  propLogic6 _ _ fact158 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact170 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ErdosNormExtension :=
  propLogic5 _ _ fact157 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact171 : ¬(TotallySeparatedSpace TopologyByExample.ErdosNormExtension) := TopologyByExample.ErdosNormExtension.not_totallySeparatedSpace
theorem fact172 : T25Space TopologyByExample.ErdosNormExtension :=
  propLogic19 _ _ _ fact169 fact166 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact173 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosNormExtension) :=
  propLogic10 _ _ _ fact169 fact171 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ErdosNormExtension)))
theorem fact174 : Finite Bool :=
  have h314 : Finite Bool := inferInstance
  let : Finite Bool := h314
  (by
    let X := Bool
    let h_finite := h314
    exact (inferInstance))
theorem fact175 : CompactSpace Bool :=
  propLogic6 _ _ fact174 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact176 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact177 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic6 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact178 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact179 : PerfectlyNormalSpace Bool :=
  propLogic5 _ _ fact178 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Bool)))
theorem fact180 : CompletelyNormalSpace Bool :=
  propLogic6 _ _ fact179 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Bool)))
theorem fact181 : ZeroDimensionalSpace Bool :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact182 : CompletelyRegularSpace Bool :=
  propLogic6 _ _ fact181 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact183 : ¬(Subsingleton Bool) :=
  have h331 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h331
  (by
    let X := Bool
    let h_nontrivial := h331
    exact (not_subsingleton X))
theorem fact184 : ¬(PreconnectedSpace Bool) :=
  propLogic17 _ _ _ fact176 fact183 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact185 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic6 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact186 : TopologyByExample.FullyT4Space Bool :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact187 : TopologyByExample.CountablyParacompactSpace Bool :=
  propLogic6 _ _ fact186 (fun _ ↦ «conditional_rule.fully-t4-implies-countably-paracompact» (X := (Bool)))
theorem fact188 : TopologyByExample.CountablyMetacompactSpace Bool :=
  propLogic6 _ _ fact187 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Bool)))
theorem fact189 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact190 : ExtremallyDisconnected Bool :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (Bool)))
theorem fact191 : SecondCountableTopology Bool :=
  propLogic5 _ _ fact174 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Bool)))
theorem fact192 : FirstCountableTopology Bool :=
  propLogic6 _ _ fact191 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact193 : TopologyByExample.ScatteredSpace Bool :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact194 : T0Space Bool :=
  propLogic5 _ _ fact193 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact195 : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogic8 _ _ _ fact182 fact194 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (Bool)))
theorem fact196 : ¬(TopologyByExample.StronglyConnectedSpace Bool) :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (Bool)))
theorem fact197 : ¬(PreirreducibleSpace Bool) :=
  propLogic4 _ _ fact196 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Bool)))
theorem fact198 : TopologyByExample.LocallyArcConnectedSpace Bool :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-locally-arc-connected» (X := (Bool)))
theorem fact199 : LocallyConnectedSpace Bool :=
  propLogic5 _ _ fact176 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact200 : LocallyPathConnectedSpace Bool :=
  propLogic5 _ _ fact198 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Bool)))
theorem fact201 : NormalSpace Bool :=
  propLogic5 _ _ fact186 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact202 : ParacompactSpace Bool :=
  propLogic5 _ _ fact178 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (Bool)))
theorem fact203 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic2 _ _ fact184 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact204 : RegularSpace Bool :=
  propLogic5 _ _ fact178 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact205 : T2Space Bool :=
  propLogic5 _ _ fact178 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact206 : T1Space Bool :=
  propLogic6 _ _ fact205 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact207 : TotallyDisconnectedSpace Bool :=
  propLogic51 _ _ _ _ fact175 fact189 fact185 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact208 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic5 _ _ fact207 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact209 : TotallySeparatedSpace Bool :=
  propLogic13 _ _ _ fact181 fact194 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Bool)))
theorem fact210 : ¬(TopologyByExample.UltraconnectedSpace Bool) :=
  propLogic2 _ _ fact203 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Bool)))
theorem fact211 : T25Space Bool :=
  propLogic19 _ _ _ fact194 fact204 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (Bool)))
theorem fact212 : T2Space TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.t2Space
theorem fact213 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.pathPreconnectedSpace
theorem fact214 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic1 _ _ _ fact212 fact213 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact215 : RegularSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.regularSpace
theorem fact216 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.stronglyConnectedSpace
theorem fact217 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_locallyPathConnectedSpace
theorem fact218 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact217 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact219 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic15 _ _ _ fact216 fact218 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact220 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic9 _ _ _ fact215 fact219 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact221 : ¬(CompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact222 : LocallyConnectedSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.locallyConnectedSpace
theorem fact223 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic14 _ _ _ fact222 fact217 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact224 : R0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic6 _ _ fact215 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact225 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic12 _ _ _ fact224 fact218 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact226 : ¬(NormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic14 _ _ _ fact216 fact225 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact227 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact226 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact228 : PreconnectedSpace TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic6 _ _ fact213 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact229 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedBernsteinCone := TopologyByExample.HewittCondensedBernsteinCone.countablyMetacompactSpace
theorem fact230 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic11 _ _ _ fact222 fact217 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact231 : ¬(DiscreteTopology TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact230 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact232 : ¬(Subsingleton TopologyByExample.HewittCondensedBernsteinCone) := TopologyByExample.HewittCondensedBernsteinCone.not_subsingleton
theorem fact233 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic17 _ _ _ fact216 fact232 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact234 : T1Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic6 _ _ fact212 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact235 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedBernsteinCone :=
  have _h416 : Nonempty TopologyByExample.HewittCondensedBernsteinCone := inferInstance
  propLogic6 _ _ fact234 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact236 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic14 _ _ _ fact222 fact217 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact237 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact217 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact238 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact239 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact238 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact240 : ¬(ParacompactSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic3 _ _ _ fact212 fact226 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact241 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact242 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic16 _ _ _ fact214 fact232 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact243 : T0Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic6 _ _ fact234 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact244 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic10 _ _ _ fact213 fact232 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact245 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic4 _ _ fact244 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact246 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedBernsteinCone) :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact247 : T25Space TopologyByExample.HewittCondensedBernsteinCone :=
  propLogic19 _ _ _ fact243 fact215 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedBernsteinCone)))
theorem fact248 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.totallyPathDisconnectedSpace
theorem fact249 : ¬(Subsingleton TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_subsingleton
theorem fact250 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic15 _ _ _ fact248 fact249 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact251 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic4 _ _ fact250 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact252 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) := TopologyByExample.HewittTPDRudinBernstein.not_countablyMetacompactSpace
theorem fact253 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic2 _ _ fact252 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact254 : ¬(CountablyCompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic4 _ _ fact253 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact255 : ¬(CompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact256 : LocallyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.locallyConnectedSpace
theorem fact257 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.stronglyConnectedSpace
theorem fact258 : PreconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic6 _ _ fact257 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact259 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic16 _ _ _ fact258 fact250 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact260 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic14 _ _ _ fact256 fact259 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact261 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact262 : ¬(NormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic14 _ _ _ fact257 fact261 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact263 : ¬(CompletelyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic4 _ _ fact262 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact264 : T1Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic6 _ _ fact248 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact265 : T0Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic6 _ _ fact264 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact266 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic17 _ _ _ fact257 fact249 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact267 : ¬(CompletelyRegularSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic21 _ _ _ fact265 fact266 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact268 : ¬(DiscreteTopology TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic22 _ _ _ fact258 fact249 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact269 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTPDRudinBernstein.Space :=
  have _h475 : Nonempty TopologyByExample.HewittTPDRudinBernstein.Space := inferInstance
  propLogic6 _ _ fact264 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact270 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic14 _ _ _ fact256 fact250 (fun _ _ ↦ «conditional_rule.dispersion-point-locally-connected-implies-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact271 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic4 _ _ fact259 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact272 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic2 _ _ fact253 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact273 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic4 _ _ fact272 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact274 : ¬(ParacompactSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic2 _ _ fact253 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact275 : RegularSpace TopologyByExample.HewittTPDRudinBernstein.Space := TopologyByExample.HewittTPDRudinBernstein.regularSpace
theorem fact276 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic11 _ _ _ fact258 fact249 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact277 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic14 _ _ _ fact264 fact276 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact278 : T25Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic19 _ _ _ fact265 fact275 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact279 : T2Space TopologyByExample.HewittTPDRudinBernstein.Space :=
  propLogic6 _ _ fact278 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact280 : ¬(TotallySeparatedSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic2 _ _ fact266 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact281 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTPDRudinBernstein.Space) :=
  propLogic10 _ _ _ fact265 fact280 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittTPDRudinBernstein.Space)))
theorem fact282 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact283 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h501 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h501
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h501
    exact (not_subsingleton X))
theorem fact284 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic17 _ _ _ fact282 fact283 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact285 : Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic6 _ _ fact282 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (WithTopology Bool ⊤)))
theorem fact286 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact287 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact288 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic11 _ _ _ fact287 fact283 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact289 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact288 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact290 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic14 _ _ _ fact282 fact289 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact291 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact287 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact292 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact291 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact293 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact287 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact294 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact293 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact295 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact287 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact296 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact286 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact297 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact291 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact298 : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact297 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact299 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic14 _ _ _ fact287 fact283 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact300 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact287 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact301 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact300 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact302 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic17 _ _ _ fact301 fact283 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact303 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact287 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact304 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ fact303 fact284 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact305 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact287 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact306 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact305 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact307 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact287 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact308 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact307 fact284 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact309 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic4 _ _ fact308 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact310 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic6 _ _ fact303 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact311 : ParacompactSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact286 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact312 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic5 _ _ fact294 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact313 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact314 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact288 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact315 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic11 _ _ _ fact295 fact299 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact316 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact305 fact299 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact317 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact308 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact318 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic2 _ _ fact308 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact319 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact320 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_biconnected
theorem fact321 : ¬(CountablyCompactSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_countablyCompactSpace
theorem fact322 : ¬(CompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact321 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact323 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact324 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem fact325 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact324 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact326 : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic15 _ _ _ fact323 fact325 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact327 : TopologyByExample.StronglyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic5 _ _ fact323 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact328 : ¬(IndiscreteTopology TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact324 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact329 : ¬(CompletelyRegularSpace TopologyByExample.InterlockingInterval) :=
  propLogic15 _ _ _ fact327 fact328 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.InterlockingInterval)))
theorem fact330 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic5 _ _ fact319 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact331 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic6 _ _ fact330 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact332 : TopologyByExample.MetacompactSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.metacompactSpace
theorem fact333 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.InterlockingInterval :=
  propLogic6 _ _ fact332 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact334 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic3 _ _ _ fact323 fact321 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact335 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact336 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic5 _ _ fact323 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact337 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic5 _ _ fact335 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact338 : ¬(NormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic10 _ _ _ fact333 fact334 (fun _ _ ↦ «conditional_rule.normal-countably-metacompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact339 : ¬(ParacompactSpace TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ fact334 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact340 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact341 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InterlockingInterval) :=
  propLogic4 _ _ fact340 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact342 : ¬(Subsingleton TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ fact320 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact343 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ fact340 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact344 : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ fact343 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact345 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ fact343 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact346 : ¬(ZeroDimensionalSpace TopologyByExample.InterlockingInterval) :=
  propLogic2 _ _ fact329 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact347 : ¬(AlexandrovDiscrete TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.DomainTheorySeedValues.khalimskyOmegaOne_not_alexandrovDiscrete
theorem fact348 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_biconnectedSpace
theorem fact349 : CompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.CompactParacompactProfiles.khalimskyOmegaOne_compactSpace
theorem fact350 : LocallyConnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.locallyConnectedSpace
theorem fact351 : PreconnectedSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.preconnectedSpace
theorem fact352 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_pathPreconnectedSpace
theorem fact353 : ¬(LocallyPathConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic16 _ _ _ fact351 fact352 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact354 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic14 _ _ _ fact350 fact353 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact355 : ¬(NormalSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_normalSpace
theorem fact356 : ¬(CompletelyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic4 _ _ fact355 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact357 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.scatteredSpace
theorem fact358 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic46 _ _ _ _ fact349 fact351 fact357 (fun _ _ _ ↦ «conditional_rule.compact-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact359 : ¬(IndiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogic4 _ _ fact352 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact360 : ¬(CompletelyRegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic15 _ _ _ fact358 fact359 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact361 : CountablyCompactSpace TopologyByExample.KhalimskyOmegaOne := TopologyByExample.KhalimskyOmegaOne.countablyCompactSpace
theorem fact362 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic5 _ _ fact361 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact363 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic6 _ _ fact362 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact364 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic9 _ _ _ fact350 fact347 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact365 : ¬(DiscreteTopology TopologyByExample.KhalimskyOmegaOne) :=
  propLogic4 _ _ fact364 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact366 : ¬(Subsingleton TopologyByExample.KhalimskyOmegaOne) :=
  propLogic2 _ _ fact348 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact367 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic17 _ _ _ fact358 fact366 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact368 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic4 _ _ fact353 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact369 : ¬(T2Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic11 _ _ _ fact349 fact355 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact370 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic4 _ _ fact369 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact371 : ParacompactSpace TopologyByExample.KhalimskyOmegaOne :=
  propLogic5 _ _ fact349 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact372 : ¬(PerfectlyNormalSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic2 _ _ fact356 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact373 : ¬(RegularSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic9 _ _ _ fact371 fact355 (fun _ _ ↦ «conditional_rule.paracompact-regular-implies-normal» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact374 : T0Space TopologyByExample.KhalimskyOmegaOne :=
  propLogic5 _ _ fact357 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact375 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) := TopologyByExample.KhalimskyOmegaOne.not_totallyPathDisconnectedSpace
theorem fact376 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic4 _ _ fact375 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact377 : ¬(T1Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic16 _ _ _ fact357 fact376 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact378 : ¬(TotallySeparatedSpace TopologyByExample.KhalimskyOmegaOne) :=
  propLogic2 _ _ fact369 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact379 : ¬(T25Space TopologyByExample.KhalimskyOmegaOne) :=
  propLogic2 _ _ fact369 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.KhalimskyOmegaOne)))
theorem fact380 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterKuratowskiFan := TopologyByExample.DispersionExamples.knasterKuratowski_hasDispersionPoint
theorem fact381 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact380 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact382 : ¬(LocallyConnectedSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_locallyConnectedSpace
theorem fact383 : ¬(DiscreteTopology TopologyByExample.KnasterKuratowskiFan) :=
  propLogic4 _ _ fact382 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact384 : ¬(Subsingleton TopologyByExample.KnasterKuratowskiFan) :=
  propLogic2 _ _ fact383 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact385 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic17 _ _ _ fact381 fact384 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact386 : ¬(SigmaCompactSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_sigmaCompactSpace
theorem fact387 : ¬(CompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact388 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterKuratowskiFan) := TopologyByExample.KnasterKuratowskiFan.not_isCompletelyMetrizableSpace
theorem fact389 : TopologicalSpace.MetrizableSpace TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem fact390 : PerfectlyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic5 _ _ fact389 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact391 : CompletelyNormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact390 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact392 : ParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic5 _ _ fact389 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact393 : T2Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic5 _ _ fact389 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact394 : NormalSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic7 _ _ _ fact392 fact393 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact395 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.totallyPathDisconnectedSpace
theorem fact396 : T1Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact395 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact397 : R0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact396 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact398 : CompletelyRegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic7 _ _ _ fact394 fact397 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact399 : PreconnectedSpace TopologyByExample.KnasterKuratowskiFan := TopologyByExample.KnasterKuratowskiFan.preconnectedSpace
theorem fact400 : TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact390 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact401 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact400 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact402 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.KnasterKuratowskiFan) :=
  propLogic16 _ _ _ fact399 fact382 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact403 : TopologyByExample.SubmetrizableSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic5 _ _ fact389 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact404 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact403 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact405 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterKuratowskiFan :=
  have _h691 : Nonempty TopologyByExample.KnasterKuratowskiFan := inferInstance
  propLogic6 _ _ fact396 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact406 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic2 _ _ fact382 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact407 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic4 _ _ fact406 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact408 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic12 _ _ _ fact380 fact387 (fun _ _ ↦ «conditional_rule.ultraconnected-dispersion-implies-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact409 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic42 _ _ _ _ fact380 fact406 fact408 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)) (h3 := h3))
theorem fact410 : RegularSpace TopologyByExample.KnasterKuratowskiFan :=
  propLogic5 _ _ fact389 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact411 : SecondCountableTopology TopologyByExample.KnasterKuratowskiFan := inferInstance
theorem fact412 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic17 _ _ _ fact411 fact386 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact413 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic16 _ _ _ fact394 fact408 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact414 : T0Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic6 _ _ fact396 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact415 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic11 _ _ _ fact399 fact383 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact416 : ¬(TotallySeparatedSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic2 _ _ fact415 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact417 : T25Space TopologyByExample.KnasterKuratowskiFan :=
  propLogic5 _ _ fact404 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact418 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic9 _ _ _ fact389 fact388 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact419 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterKuratowskiFan) :=
  propLogic35 _ _ _ _ fact411 fact396 fact402 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.KnasterKuratowskiFan)))
theorem fact420 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact421 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact422 : CompletelyNormalSpace TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h720 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.LongRay)
    have h719 : CompletelyNormalSpace TopologyByExample.LongRay := propLogic6 (CompletelyNormalSpace TopologyByExample.LongRay) (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) fact421 h720
    exact h719
theorem fact423 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact424 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic6 _ _ fact423 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact425 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact426 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic4 _ _ fact425 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact427 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic4 _ _ fact426 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact428 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic4 _ _ fact425 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact429 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.locallyArcConnectedSpace
theorem fact430 : LocallyPathConnectedSpace TopologyByExample.LongRay :=
  propLogic5 _ _ fact429 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.LongRay)))
theorem fact431 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.LongRay) :=
  propLogic9 _ _ _ fact429 fact427 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.LongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact432 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h736 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * - 
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h735 : T2Space TopologyByExample.LongRay := propLogic5 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact421 h736
    exact h735
theorem fact433 : T1Space TopologyByExample.LongRay :=
  propLogic6 _ _ fact432 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact434 : T0Space TopologyByExample.LongRay :=
  propLogic6 _ _ fact433 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact435 : ¬(TotallyDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic11 _ _ _ fact424 fact427 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact436 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.LongRay) :=
  propLogic12 _ _ _ fact430 fact427 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact437 : ¬(TotallySeparatedSpace TopologyByExample.LongRay) :=
  propLogic2 _ _ fact435 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.LongRay)))
theorem fact438 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact439 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic11 _ _ _ fact424 fact428 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact440 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_biconnectedSpace
theorem fact441 : ¬(CompactSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_compactSpace
theorem fact442 : CountablyCompactSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.countablyCompactSpace
theorem fact443 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic12 _ _ _ fact442 fact441 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact444 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic4 _ _ fact443 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact445 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic4 _ _ fact444 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact446 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.ultraconnectedSpace
theorem fact447 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic6 _ _ fact446 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact448 : ¬(IndiscreteTopology TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic2 _ _ fact441 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact449 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic15 _ _ _ fact447 fact448 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact450 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic6 _ _ fact446 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact451 : PreconnectedSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic6 _ _ fact450 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact452 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic5 _ _ fact442 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact453 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailOmegaOne :=
  propLogic6 _ _ fact452 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact454 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOneTailOmegaOne) := TopologyByExample.OmegaOneTailOmegaOne.not_locallyConnectedSpace
theorem fact455 : ¬(DiscreteTopology TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact456 : ¬(Subsingleton TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic2 _ _ fact440 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact457 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic17 _ _ _ fact447 fact456 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact458 : ¬(TopologyByExample.HasClosedPoint TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic20 _ _ _ fact446 fact441 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact459 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic2 _ _ fact454 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact460 : ¬(R0Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic20 _ _ _ fact446 fact448 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact461 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic4 _ _ fact460 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact462 : ¬(RegularSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic2 _ _ fact460 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact463 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.scatteredSpace
theorem fact464 : T0Space TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.t0Space
theorem fact465 : ¬(T1Space TopologyByExample.OmegaOneTailOmegaOne) :=
  have _h784 : Nonempty TopologyByExample.OmegaOneTailOmegaOne := TopologyByExample.OmegaOneTailOmegaOne.nonempty
  propLogic2 _ _ fact458 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact466 : ¬(T2Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic2 _ _ fact465 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact467 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic2 _ _ fact465 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact468 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic10 _ _ _ fact450 fact456 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact469 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic2 _ _ fact457 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact470 : ¬(T25Space TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic2 _ _ fact466 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact471 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailOmegaOne) :=
  propLogic2 _ _ fact449 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OmegaOneTailOmegaOne)))
theorem fact472 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact473 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact474 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact475 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact474 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact476 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic14 _ _ _ fact473 fact475 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact477 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact478 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact479 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact480 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact479 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact481 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact480 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact482 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact481 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact483 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact484 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact483 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact485 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic10 _ _ _ fact484 fact480 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact486 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic4 _ _ fact485 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact487 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact488 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact487 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact489 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact488 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact490 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact478 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact491 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact490 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact492 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact491 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact493 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact494 : ¬(DiscreteTopology TopologyByExample.PosetTwoZeros) :=
  propLogic22 _ _ _ fact478 fact493 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact495 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PosetTwoZeros) :=
  propLogic17 _ _ _ fact488 fact475 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact496 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact473 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact497 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h831 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  propLogic8 _ _ _ fact478 fact496 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact498 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact474 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact499 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact477 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact500 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ _ fact473 fact494 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact501 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact487 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact502 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact472 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact503 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact504 : ParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact478 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact505 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ _ fact503 fact488 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact506 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact505 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact507 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic26 _ _ _ _ fact483 fact503 fact480 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact508 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact499 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact509 : ¬(TotallyDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic9 _ _ _ fact501 fact494 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact510 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic12 _ _ _ fact502 fact494 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact511 : ¬(TotallySeparatedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact508 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact512 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic2 _ _ fact508 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact513 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic5 _ _ fact478 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact514 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic11 _ _ _ fact501 fact480 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact515 : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.ArcExampleCoverage.radialPlane_arc
theorem fact516 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic5 _ _ fact515 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact517 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_pseudocompactSpace
theorem fact518 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact517 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem fact519 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic14 _ _ _ fact516 fact518 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact520 : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
theorem fact521 : ¬(CountablyCompactSpace TopologyByExample.RadialPlane) :=
  propLogic4 _ _ fact517 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem fact522 : ¬(CompactSpace TopologyByExample.RadialPlane) :=
  propLogic4 _ _ fact521 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialPlane)))
theorem fact523 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_semiregularSpace
theorem fact524 : ¬(RegularSpace TopologyByExample.RadialPlane) :=
  propLogic4 _ _ fact523 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RadialPlane)))
theorem fact525 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RadialPlane) :=
  propLogic4 _ _ fact524 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact526 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialPlane) :=
  propLogic4 _ _ fact525 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RadialPlane)))
theorem fact527 : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.separableSpace
theorem fact528 : ¬(NormalSpace TopologyByExample.RadialPlane) :=
  propLogic29 _ _ _ fact527 fact520 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RadialPlane)) (h2 := h2))
theorem fact529 : ¬(CompletelyNormalSpace TopologyByExample.RadialPlane) :=
  propLogic4 _ _ fact528 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialPlane)))
theorem fact530 : ¬(CompletelyRegularSpace TopologyByExample.RadialPlane) :=
  propLogic4 _ _ fact524 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact531 : PreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic6 _ _ fact516 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact532 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_countablyMetacompactSpace
theorem fact533 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact532 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RadialPlane)))
theorem fact534 : ¬(DiscreteTopology TopologyByExample.RadialPlane) :=
  propLogic4 _ _ fact525 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.RadialPlane)))
theorem fact535 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.submetrizableSpace
theorem fact536 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane :=
  propLogic6 _ _ fact535 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialPlane)))
theorem fact537 : T25Space TopologyByExample.RadialPlane :=
  propLogic5 _ _ fact536 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact538 : T2Space TopologyByExample.RadialPlane :=
  propLogic6 _ _ fact537 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialPlane)))
theorem fact539 : T1Space TopologyByExample.RadialPlane :=
  propLogic6 _ _ fact538 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RadialPlane)))
theorem fact540 : TopologyByExample.HasClosedPoint TopologyByExample.RadialPlane :=
  have _h902 : Nonempty TopologyByExample.RadialPlane := inferInstance
  propLogic6 _ _ fact539 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialPlane)))
theorem fact541 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact519 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact542 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.locallyArcConnectedSpace
theorem fact543 : LocallyPathConnectedSpace TopologyByExample.RadialPlane :=
  propLogic5 _ _ fact542 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact544 : LocallyConnectedSpace TopologyByExample.RadialPlane :=
  propLogic6 _ _ fact543 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact545 : ¬(ParacompactSpace TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact533 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem fact546 : ¬(PerfectlyNormalSpace TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact533 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem fact547 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RadialPlane) :=
  propLogic16 _ _ _ fact516 fact518 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact548 : ¬(Subsingleton TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact519 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact549 : T0Space TopologyByExample.RadialPlane :=
  propLogic6 _ _ fact539 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialPlane)))
theorem fact550 : ¬(TotallyDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic11 _ _ _ fact531 fact534 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RadialPlane)))
theorem fact551 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic12 _ _ _ fact543 fact534 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RadialPlane)))
theorem fact552 : ¬(TotallySeparatedSpace TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact550 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact553 : ¬(ZeroDimensionalSpace TopologyByExample.RadialPlane) :=
  propLogic2 _ _ fact530 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact554 : T2Space TopologyByExample.RudinArcSpace := inferInstance
theorem fact555 : PreconnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact556 : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact557 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ _ fact555 fact556 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact558 : TopologyByExample.ArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic1 _ _ _ fact554 fact557 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact559 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
theorem fact560 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic2 _ _ fact559 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact561 : ¬(SigmaCompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic3 _ _ _ fact554 fact560 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact562 : ¬(CompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic4 _ _ fact561 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact563 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_completelyNormalSpace
theorem fact564 : ¬(PerfectlyNormalSpace TopologyByExample.RudinArcSpace) :=
  propLogic2 _ _ fact563 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact565 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic4 _ _ fact564 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact566 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic4 _ _ fact565 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinArcSpace)))
theorem fact567 : NormalSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact568 : T1Space TopologyByExample.RudinArcSpace :=
  propLogic6 _ _ fact554 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinArcSpace)))
theorem fact569 : R0Space TopologyByExample.RudinArcSpace :=
  propLogic6 _ _ fact568 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact570 : CompletelyRegularSpace TopologyByExample.RudinArcSpace :=
  propLogic7 _ _ _ fact567 fact569 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact571 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic2 _ _ fact559 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact572 : ¬(DiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic4 _ _ fact565 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.RudinArcSpace)))
theorem fact573 : T0Space TopologyByExample.RudinArcSpace :=
  propLogic6 _ _ fact568 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact574 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinArcSpace :=
  propLogic8 _ _ _ fact570 fact573 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinArcSpace)))
theorem fact575 : TopologyByExample.HasClosedPoint TopologyByExample.RudinArcSpace :=
  have _h959 : Nonempty TopologyByExample.RudinArcSpace := inferInstance
  propLogic6 _ _ fact568 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact576 : LocallyConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic6 _ _ fact556 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact577 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RudinArcSpace) :=
  propLogic52 _ _ _ _ _ fact573 fact567 fact576 fact563 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact578 : ¬(IndiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic4 _ _ fact564 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact579 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic1 _ _ _ fact554 fact556 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact580 : ¬(ParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic2 _ _ fact571 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact581 : RegularSpace TopologyByExample.RudinArcSpace :=
  propLogic5 _ _ fact570 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact582 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinArcSpace) :=
  propLogic9 _ _ _ fact579 fact572 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact583 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic12 _ _ _ fact569 fact578 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact584 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic16 _ _ _ fact567 fact583 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact585 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic11 _ _ _ fact555 fact572 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact586 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic12 _ _ _ fact556 fact572 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact587 : ¬(TotallySeparatedSpace TopologyByExample.RudinArcSpace) :=
  propLogic2 _ _ fact585 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact588 : T25Space TopologyByExample.RudinArcSpace :=
  propLogic5 _ _ fact574 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinArcSpace)))
theorem fact589 : ¬(ZeroDimensionalSpace TopologyByExample.RudinArcSpace) :=
  propLogic11 _ _ _ fact576 fact564 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact590 : TopologyByExample.ArcConnectedSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.arcConnectedSpace
theorem fact591 : CompactSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.compactSpace
theorem fact592 : TopologyByExample.PathPreconnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic5 _ _ fact590 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact593 : PreconnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic6 _ _ fact592 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact594 : CountablyCompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic5 _ _ fact591 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact595 : TopologyByExample.CountablyParacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic5 _ _ fact594 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact596 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic6 _ _ fact595 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact597 : TopologyByExample.HasClosedPoint TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.hasClosedPoint
theorem fact598 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_locallyArcConnectedSpace
theorem fact599 : LocallyPathConnectedSpace TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.locallyPathConnectedSpace
theorem fact600 : LocallyConnectedSpace TopologyByExample.SierpinskiCircle :=
  propLogic6 _ _ fact599 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact601 : ParacompactSpace TopologyByExample.SierpinskiCircle :=
  propLogic5 _ _ fact591 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.SierpinskiCircle)))
theorem fact602 : T0Space TopologyByExample.SierpinskiCircle := TopologyByExample.SierpinskiCircle.t0Space
theorem fact603 : ¬(T1Space TopologyByExample.SierpinskiCircle) := TopologyByExample.SierpinskiCircle.not_t1Space
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared03
