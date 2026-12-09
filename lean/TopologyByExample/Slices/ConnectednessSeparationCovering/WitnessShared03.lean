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
public import TopologyByExample.Spaces.AlexandroffSquare
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HewittCondensedComb
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittTelophase
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.KirchSpace
public import TopologyByExample.Spaces.KnasterRudinBouquet
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SineCurves
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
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
public import TopologyByExample.Theorems.CountableDispersionSet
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
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IndiscreteFactorArcs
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
public import TopologyByExample.Theorems.PathlessCone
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
public import TopologyByExample.Theorems.TriageBatch8Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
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
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.arcConnectedSpace
theorem fact1 : CompactSpace TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.compactSpace
theorem fact2 : ¬(FirstCountableTopology TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_firstCountableTopology
theorem fact3 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact4 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.AlexandroffSquare) :=
  propLogic6 _ _ fact3 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact5 : ¬(CompletelyNormalSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_completelyNormalSpace
theorem fact6 : T2Space TopologyByExample.AlexandroffSquare := TopologyByExample.AlexandroffSquare.t2Space
theorem fact7 : TopologyByExample.RealcompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ _ fact1 fact6 (fun _ _ ↦ «conditional_rule.compact-hausdorff-implies-realcompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact8 : CompletelyRegularSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact9 : TopologyByExample.PathPreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact10 : PreconnectedSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact11 : CountablyCompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact12 : TopologyByExample.CountablyParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact13 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact14 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffSquare) := TopologyByExample.AlexandroffSquare.not_locallyConnectedSpace
theorem fact15 : ¬(DiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact16 : T1Space TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.AlexandroffSquare)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition17 : Nonempty TopologyByExample.AlexandroffSquare := by
  have h24 : Nonempty TopologyByExample.AlexandroffSquare := inferInstance
  exact h24
theorem fact18 : TopologyByExample.HasClosedPoint TopologyByExample.AlexandroffSquare :=
  have _h25 : Nonempty TopologyByExample.AlexandroffSquare := condition17
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact19 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact20 : ¬(IndiscreteTopology TopologyByExample.AlexandroffSquare) :=
  propLogic6 _ _ fact19 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact21 : ¬(LocallyPathConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact22 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic6 _ _ fact21 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact23 : NormalSpace TopologyByExample.AlexandroffSquare :=
  propLogic3 _ _ _ fact1 fact6 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact24 : ParacompactSpace TopologyByExample.AlexandroffSquare :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact25 : R0Space TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact26 : ¬(Subsingleton TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact15 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact27 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlexandroffSquare) :=
  propLogic13 _ _ _ fact0 fact26 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact28 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic52 _ _ _ fact8 fact20 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact29 : T0Space TopologyByExample.AlexandroffSquare :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact30 : ¬(TotallyDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic11 _ _ _ fact10 fact15 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact31 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic52 _ _ _ fact9 fact26 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact32 : ¬(TotallySeparatedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic1 _ _ fact30 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact33 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.AlexandroffSquare) :=
  propLogic12 _ _ _ fact25 fact20 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact34 : ¬(ZeroDimensionalSpace TopologyByExample.AlexandroffSquare) :=
  propLogic11 _ _ _ fact10 fact20 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.AlexandroffSquare)))
theorem fact35 : RegularSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.regularSpace
theorem fact36 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.pathPreconnectedSpace
theorem fact37 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.locallyArcConnectedSpace
theorem fact38 : TopologyByExample.ArcConnectedSpace TopologyByExample.Butterfly :=
  propLogic131 _ _ _ _ fact35 fact36 fact37 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.Butterfly)))
theorem fact39 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_weaklyLocallyCompactSpace
theorem fact40 : ¬(DiscreteTopology TopologyByExample.Butterfly) :=
  propLogic6 _ _ fact39 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact41 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Butterfly) :=
  propLogic40 _ _ _ fact37 fact40 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact42 : ¬(CompactSpace TopologyByExample.Butterfly) :=
  propLogic6 _ _ fact39 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Butterfly)))
theorem fact43 : TopologicalSpace.SeparableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.separableSpace
theorem fact44 : ¬(SecondCountableTopology TopologyByExample.Butterfly) := TopologyByExample.Butterfly.not_secondCountableTopology
theorem fact45 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Butterfly) :=
  propLogic40 _ _ _ fact43 fact44 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact46 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.Butterfly) :=
  propLogic6 _ _ fact45 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.Butterfly)))
theorem fact47 : HereditarilyLindelofSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.hereditarilyLindelofSpace
theorem fact48 : PerfectlyNormalSpace TopologyByExample.Butterfly :=
  propLogic5 _ _ _ fact35 fact47 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.Butterfly)))
theorem fact49 : CompletelyNormalSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Butterfly)))
theorem fact50 : SigmaCompactSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.sigmaCompactSpace
theorem fact51 : LindelofSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.Butterfly)))
theorem fact52 : NormalSpace TopologyByExample.Butterfly :=
  propLogic5 _ _ _ fact35 fact51 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-normal» (X := (TopologyByExample.Butterfly)))
theorem fact53 : R0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Butterfly)))
theorem fact54 : CompletelyRegularSpace TopologyByExample.Butterfly :=
  propLogic8 _ _ _ fact52 fact53 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.Butterfly)))
theorem fact55 : PreconnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact36 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Butterfly)))
theorem fact56 : TopologyByExample.CountablyParacompactSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact48 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact57 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.Butterfly)))
theorem fact58 : TopologyByExample.SubmetrizableSpace TopologyByExample.Butterfly := TopologyByExample.Butterfly.submetrizableSpace
theorem fact59 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Butterfly)))
theorem fact60 : T25Space TopologyByExample.Butterfly :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Butterfly)))
theorem fact61 : T2Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Butterfly)))
theorem fact62 : T1Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Butterfly)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition63 : Nonempty TopologyByExample.Butterfly := by
  have h98 : Nonempty TopologyByExample.Butterfly := inferInstance
  exact h98
theorem fact64 : TopologyByExample.HasClosedPoint TopologyByExample.Butterfly :=
  have _h99 : Nonempty TopologyByExample.Butterfly := condition63
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.Butterfly)))
theorem fact65 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact41 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.Butterfly)))
theorem fact66 : ¬(IndiscreteTopology TopologyByExample.Butterfly) :=
  propLogic6 _ _ fact44 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.Butterfly)))
theorem fact67 : LocallyPathConnectedSpace TopologyByExample.Butterfly :=
  propLogic2 _ _ fact37 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Butterfly)))
theorem fact68 : LocallyConnectedSpace TopologyByExample.Butterfly :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Butterfly)))
theorem fact69 : ParacompactSpace TopologyByExample.Butterfly :=
  propLogic5 _ _ _ fact35 fact51 (fun _ _ ↦ «conditional_rule.regular-lindelof-implies-paracompact» (X := (TopologyByExample.Butterfly)))
theorem fact70 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.Butterfly) :=
  propLogic29 _ _ _ fact37 fact40 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact71 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.Butterfly) :=
  propLogic12 _ _ _ fact53 fact66 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
theorem fact72 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Butterfly) :=
  propLogic13 _ _ _ fact52 fact71 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.Butterfly)))
theorem fact73 : T0Space TopologyByExample.Butterfly :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Butterfly)))
theorem fact74 : ¬(TotallyDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic11 _ _ _ fact55 fact40 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact75 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Butterfly) :=
  propLogic12 _ _ _ fact67 fact40 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.Butterfly)))
theorem fact76 : ¬(TotallySeparatedSpace TopologyByExample.Butterfly) :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Butterfly)))
theorem fact77 : ¬(ZeroDimensionalSpace TopologyByExample.Butterfly) :=
  propLogic11 _ _ _ fact55 fact66 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.Butterfly)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition78 : Nonempty ℝ := by
  have h128 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h128
theorem fact79 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h129 : Nonempty ℝ := condition78
  propLogic24 _ («conditional_rule.closed-extension-not-arc-connected» (X := (ℝ)))
theorem fact80 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact81 : ¬(CompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic25 _ _ fact80 («conditional_rule.closed-extension-compact» (X := (ℝ)))
theorem fact82 : ¬(T2Space (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h136 : Nonempty ℝ := condition78
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (ℝ)))
theorem fact83 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic6 _ _ fact82 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact84 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic6 _ _ fact83 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact85 : PreirreducibleSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic27 _ («conditional_rule.closed-extension-hyperconnected» (X := (ℝ)))
theorem fact86 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact87 : T2Space ℝ := by
  first
  | infer_instance
  |
    have h147 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (T2Space ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space ℝ)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space ℝ)
    have h146 : T2Space ℝ := propLogic2 (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (T2Space ℝ) fact86 h147
    exact h146
theorem fact88 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact89 : ¬(Subsingleton ℝ) :=
  have _h149 : Nonempty ℝ := condition78
  propLogic1 _ _ fact88 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact90 : ¬(PreirreducibleSpace ℝ) :=
  propLogic40 _ _ _ fact87 fact89 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (ℝ)))
theorem fact91 : ¬(TopologyByExample.HereditarilyConnectedSpace ℝ) :=
  propLogic6 _ _ fact90 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (ℝ)))
theorem fact92 : ¬(TopologyByExample.HereditarilyConnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic25 _ _ fact91 («conditional_rule.closed-extension-hereditarily-connected» (X := (ℝ)))
theorem fact93 : ¬(CompletelyNormalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic7 _ _ _ fact85 fact92 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact94 : ¬(RegularSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h157 : Nonempty ℝ := condition78
  propLogic24 _ («conditional_rule.closed-extension-not-regular» (X := (ℝ)))
theorem fact95 : ¬(CompletelyRegularSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic6 _ _ fact94 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact96 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic27 _ («conditional_rule.closed-extension-path-connected» (X := (ℝ)))
theorem fact97 : PreconnectedSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic0 _ _ fact96 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact98 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact99 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic9 _ _ _ fact98 fact80 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact100 : ¬(CountablyCompactSpace ℝ) :=
  propLogic6 _ _ fact99 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact101 : ¬(CountablyCompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic25 _ _ fact100 («conditional_rule.closed-extension-countably-compact» (X := (ℝ)))
theorem fact102 : TopologyByExample.HasIsolatedPoint (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic27 _ («conditional_rule.closed-extension-isolated-point» (X := (ℝ)))
theorem fact103 : ¬ IsMeagre (Set.univ : Set (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic2 _ _ fact102 (fun _ ↦ «conditional_rule.isolated-point-implies-second-category» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact104 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic132 _ _ _ _ fact103 fact85 fact101 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.ClosedExtension (ℝ))) (h1 := h1))
theorem fact105 : ¬(TopologyByExample.CountablyParacompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic41 _ _ _ fact85 fact101 (fun _ _ ↦ «conditional_rule.countably-paracompact-hyperconnected-implies-countably-compact» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact106 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h180 : Nonempty ℝ := condition78
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (ℝ)))
theorem fact107 : ¬(DiscreteTopology (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic6 _ _ fact106 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact108 : ¬(T25Space (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact109 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic6 _ _ fact108 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact110 : T1Space ℝ :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact111 : TopologyByExample.HasClosedPoint ℝ :=
  have _h191 : Nonempty ℝ := condition78
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (ℝ)))
theorem fact112 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic0 _ _ fact111 (fun _ ↦ «conditional_rule.closed-extension-has-closed-point» (X := (ℝ)))
theorem fact113 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h195 : Nonempty ℝ := condition78
  propLogic24 _ («conditional_rule.closed-extension-not-locally-arc-connected» (X := (ℝ)))
theorem fact114 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact115 : ¬(TopologyByExample.StronglyConnectedSpace ℝ) :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (ℝ)))
theorem fact116 : ¬(TopologyByExample.UltraconnectedSpace ℝ) :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (ℝ)))
theorem fact117 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic25 _ _ fact116 («conditional_rule.closed-extension-ultraconnected» (X := (ℝ)))
theorem fact118 : ¬(NormalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic10 _ _ _ fact114 fact117 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact119 : ¬(ParacompactSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic1 _ _ fact105 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact120 : ¬(PerfectlyNormalSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h210 : Nonempty ℝ := condition78
  propLogic24 _ («conditional_rule.closed-extension-not-perfectly-normal» (X := (ℝ)))
theorem fact121 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact122 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic13 _ _ _ fact121 fact89 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact123 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic25 _ _ fact122 («conditional_rule.closed-extension-scattered» (X := (ℝ)))
theorem fact124 : T0Space ℝ :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact125 : T0Space (TopologyByExample.ClosedExtension (ℝ)) :=
  propLogic28 _ _ fact124 («conditional_rule.closed-extension-t0» (X := (ℝ)))
theorem fact126 : ¬(T1Space (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h221 : Nonempty ℝ := condition78
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (ℝ)))
theorem fact127 : ¬(TotallyDisconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h224 : Nonempty ℝ := condition78
  propLogic24 _ («conditional_rule.closed-extension-not-totally-disconnected» (X := (ℝ)))
theorem fact128 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  propLogic1 _ _ fact126 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.ClosedExtension (ℝ))))
theorem fact129 : ¬(TotallySeparatedSpace (TopologyByExample.ClosedExtension (ℝ))) :=
  have _h229 : Nonempty ℝ := condition78
  propLogic24 _ («conditional_rule.closed-extension-not-totally-separated» (X := (ℝ)))
theorem fact130 : TopologyByExample.ArcConnectedSpace (CofiniteTopology ℝ) :=
  have h232 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h232
    exact (TopologyByExample.ArcExampleCoverage.cofinite_arc h_continuum))
theorem fact131 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℝ)) :=
  have h234 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h235 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h234
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h235
  have h236 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h234
    let h_uncountable := h235
    exact (inferInstance))
  let : Infinite ℝ := h236
  (by
    let X := ℝ
    let h_continuum := h234
    let h_uncountable := h235
    let h_infinite := h236
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact132 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact133 : ¬(T2Space (CofiniteTopology ℝ)) :=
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
  (by
    let X := ℝ
    let h_continuum := h241
    let h_uncountable := h242
    let h_infinite := h243
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact134 : ¬(TopologicalSpace.MetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact133 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact135 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact134 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact136 : PreirreducibleSpace (CofiniteTopology ℝ) :=
  have h250 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h251 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h250
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h251
  have h252 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h250
    let h_uncountable := h251
    exact (inferInstance))
  let : Infinite ℝ := h252
  (by
    let X := ℝ
    let h_continuum := h250
    let h_uncountable := h251
    let h_infinite := h252
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact137 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact136 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℝ)))
theorem fact138 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact139 : R0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (CofiniteTopology ℝ)))
theorem fact140 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h261 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h262 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h261
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h262
  (by
    let X := ℝ
    let h_continuum := h261
    let h_uncountable := h262
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact141 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact142 : ¬(IndiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact141 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact143 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic12 _ _ _ fact139 fact142 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (CofiniteTopology ℝ)))
theorem fact144 : ¬(NormalSpace (CofiniteTopology ℝ)) :=
  propLogic10 _ _ _ fact137 fact143 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℝ)))
theorem fact145 : ¬(CompletelyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact144 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℝ)))
theorem fact146 : T0Space (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact147 : ¬(T25Space (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact148 : ¬(RegularSpace (CofiniteTopology ℝ)) :=
  propLogic14 _ _ _ fact146 fact147 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (CofiniteTopology ℝ)))
theorem fact149 : ¬(CompletelyRegularSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact148 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (CofiniteTopology ℝ)))
theorem fact150 : PreconnectedSpace (CofiniteTopology ℝ) :=
  have h277 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h278 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h277
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h278
  have h279 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h277
    let h_uncountable := h278
    exact (inferInstance))
  let : Infinite ℝ := h279
  (by
    let X := ℝ
    let h_continuum := h277
    let h_uncountable := h278
    let h_infinite := h279
    exact (inferInstance))
theorem fact151 : CountablyCompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℝ)))
theorem fact152 : TopologyByExample.CountablyParacompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact153 : TopologyByExample.CountablyMetacompactSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact152 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (CofiniteTopology ℝ)))
theorem fact154 : ¬(DiscreteTopology (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact134 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (CofiniteTopology ℝ)))
theorem fact155 : ¬(TopologyByExample.FunctionallyHausdorffSpace (CofiniteTopology ℝ)) :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition156 : Nonempty (CofiniteTopology ℝ) := by
  have h292 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h293 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h292
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h293
  have h294 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h292
    let h_uncountable := h293
    exact (inferInstance))
  let : Infinite ℝ := h294
  have h291 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h292
    let h_uncountable := h293
    let h_infinite := h294
    exact (inferInstance))
  exact h291
theorem fact157 : TopologyByExample.HasClosedPoint (CofiniteTopology ℝ) :=
  have _h295 : Nonempty (CofiniteTopology ℝ) := condition156
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (CofiniteTopology ℝ)))
theorem fact158 : ¬(TopologyByExample.HasDispersionPoint (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact159 : TopologyByExample.LocallyArcConnectedSpace (CofiniteTopology ℝ) :=
  have h300 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  (by
    let X := ℝ
    let h_continuum := h300
    exact (TopologyByExample.ArcExampleCoverage.cofinite_local h_continuum))
theorem fact160 : LocallyConnectedSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CofiniteTopology.locallyConnectedSpace))
theorem fact161 : LocallyPathConnectedSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact159 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact162 : ParacompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (CofiniteTopology ℝ)))
theorem fact163 : TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact130 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (CofiniteTopology ℝ)))
theorem fact164 : ¬(PerfectlyNormalSpace (CofiniteTopology ℝ)) :=
  propLogic11 _ _ _ fact151 fact140 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact165 : ¬(Subsingleton (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact131 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℝ)))
theorem fact166 : ¬(TopologyByExample.ScatteredSpace (CofiniteTopology ℝ)) :=
  propLogic13 _ _ _ fact130 fact165 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact167 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic11 _ _ _ fact150 fact165 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact168 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (CofiniteTopology ℝ)) :=
  propLogic52 _ _ _ fact163 fact165 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (CofiniteTopology ℝ)))
theorem fact169 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact170 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic52 _ _ _ fact146 fact169 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact171 : TopologyByExample.ArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.arcConnectedSpace_real_prod_indiscrete
theorem fact172 : TopologyByExample.ArcConnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact171 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact173 : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact174 : RegularSpace ℝ :=
  propLogic2 _ _ fact173 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact175 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact176 : ZeroDimensionalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.indiscrete-implies-zero-dimensional» (X := (WithTopology Bool ⊤)))
theorem fact177 : CompletelyRegularSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact176 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (WithTopology Bool ⊤)))
theorem fact178 : RegularSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithTopology Bool ⊤)))
theorem fact179 : RegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic38 _ _ _ fact174 fact178 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact180 : RegularSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic28 _ _ fact179 («conditional_rule.countable-power-regular» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact181 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact182 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact181 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact183 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact184 : SecondCountableTopology (ℝ × WithTopology Bool ⊤) :=
  propLogic38 _ _ _ fact182 fact183 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact185 : SecondCountableTopology (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic28 _ _ fact184 («conditional_rule.countable-power-second-countable» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact186 : HereditarilyLindelofSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-lindelof» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact187 : PerfectlyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic5 _ _ _ fact180 fact186 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact188 : CompletelyNormalSpace (ℕ → (ℝ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact187 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → (ℝ × WithTopology Bool ⊤))))
theorem fact189 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h356 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h356
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h356
    exact (not_subsingleton X))
theorem fact190 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic11 _ _ _ fact175 fact189 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition191 : Nonempty (WithTopology Bool ⊤) := by
  have h360 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h360
  have h359 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h360
    exact (inferInstance))
  exact h359
theorem fact192 : ¬(T0Space (ℝ × WithTopology Bool ⊤)) :=
  have _h358 : Nonempty ℝ := condition78
  have _h361 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic58 _ _ _ fact190 («conditional_rule.product-t0» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact193 : ¬(T0Space (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic25 _ _ fact192 («conditional_rule.countable-power-t0» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact194 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact195 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact175 fact189 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact196 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact194 fact195 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact197 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h372 : Nonempty ℝ := condition78
  have _h373 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic58 _ _ _ fact196 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact198 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (ℝ × WithTopology Bool ⊤))) :=
  propLogic25 _ _ fact197 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact199 : TopologyByExample.ArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.arcConnectedSpace
theorem fact200 : TopologyByExample.ArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.countable-power-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact201 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.locallyArcConnectedSpace
theorem fact202 : TopologyByExample.LocallyArcConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic124 _ _ _ fact199 fact201 («conditional_rule.countable-power-arc-connected-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact203 : PreirreducibleSpace TopologyByExample.InterlockingInterval := TopologyByExample.InterlockingInterval.instPreirreducibleSpace
theorem fact204 : LocallyConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact203 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact205 : TopologyByExample.PathPreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact199 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact206 : PreconnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic0 _ _ fact205 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact207 : LocallyConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic125 _ _ _ fact204 fact206 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact208 : LocallyPathConnectedSpace TopologyByExample.InterlockingInterval :=
  propLogic2 _ _ fact201 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact209 : LocallyPathConnectedSpace (ℕ → (TopologyByExample.InterlockingInterval)) :=
  propLogic39 _ _ _ fact208 fact205 («conditional_rule.countable-power-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact210 : ¬(T0Space TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_t0Space
theorem fact211 : ¬(T0Space (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic15 _ _ fact210 («conditional_rule.countable-power-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact212 : ¬(T1Space TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact210 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact213 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact212 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact214 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → (TopologyByExample.InterlockingInterval))) :=
  propLogic15 _ _ fact213 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact215 : ¬(CompactSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h401 : Nonempty ℝ := condition78
  have _h402 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic119 _ _ _ fact80 («conditional_rule.product-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact216 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact217 : ¬(TopologyByExample.ScatteredSpace (WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact190 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact218 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact216 fact217 (fun _ _ ↦ «conditional_rule.completely-metrizable-countable-implies-scattered» (X := (WithTopology Bool ⊤)))
theorem fact219 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h409 : Nonempty ℝ := condition78
  have _h410 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic58 _ _ _ fact218 («conditional_rule.product-completely-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact220 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h414 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h413 : CompletelyNormalSpace ℝ := propLogic0 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact86 h414
    exact h413
theorem fact221 : CompletelyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h415 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic44 _ _ _ fact175 fact220 («conditional_rule.product-indiscrete-completely-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact222 : CompletelyRegularSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic38 _ _ _ fact173 fact177 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact223 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact224 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact225 : PreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact175 (fun _ ↦ «conditional_rule.indiscrete-connected» (X := (WithTopology Bool ⊤)))
theorem fact226 : PreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic38 _ _ _ fact224 fact225 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact227 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact228 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact227 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact229 : TopologyByExample.MetacompactSpace ℝ :=
  propLogic8 _ _ _ fact228 fact87 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (ℝ)))
theorem fact230 : TopologyByExample.CountablyMetacompactSpace ℝ :=
  propLogic0 _ _ fact229 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (ℝ)))
theorem fact231 : CompactSpace (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact232 : TopologyByExample.CountablyMetacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic120 _ _ _ _ _ fact230 fact231 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact233 : ¬(DiscreteTopology ℝ) :=
  propLogic73 _ _ _ fact224 fact89 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact234 : ¬(DiscreteTopology (ℝ × WithTopology Bool ⊤)) :=
  have _h437 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic34 _ _ fact233 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact235 : PreirreducibleSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact175 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (WithTopology Bool ⊤)))
theorem fact236 : TopologyByExample.StronglyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact235 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (WithTopology Bool ⊤)))
theorem fact237 : ¬(TopologyByExample.FunctionallyHausdorffSpace (WithTopology Bool ⊤)) :=
  propLogic14 _ _ _ fact236 fact189 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact238 : ¬(TopologyByExample.FunctionallyHausdorffSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h446 : Nonempty ℝ := condition78
  have _h447 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic58 _ _ _ fact237 («conditional_rule.product-functionally-hausdorff» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact239 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact240 : BaireSpace ℝ :=
  propLogic0 _ _ fact239 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact241 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact242 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2 _ _ fact241 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact243 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2 _ _ fact242 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact244 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic9 _ _ _ fact243 fact233 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact245 : ¬(TotallyDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic11 _ _ _ fact225 fact195 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact246 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × WithTopology Bool ⊤)) :=
  have _h460 : Nonempty ℝ := condition78
  have _h461 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic133 _ _ _ _ _ _ _ _ _ _ _ _ _ fact240 fact110 fact244 fact245 («conditional_rule.product-cds-polish-clauses» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact247 : TopologyByExample.LocallyArcConnectedSpace (ℝ × WithTopology Bool ⊤) := TopologyByExample.locallyArcConnectedSpace_real_prod_indiscrete
theorem fact248 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact249 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact248 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact250 : LocallyConnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (WithTopology Bool ⊤)))
theorem fact251 : LocallyConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic38 _ _ _ fact249 fact250 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact252 : LocallyPathConnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact247 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact253 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact254 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic14 _ _ _ fact216 fact189 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact255 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic12 _ _ _ fact253 fact254 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact256 : ¬(TopologicalSpace.MetrizableSpace (WithTopology Bool ⊤)) :=
  propLogic6 _ _ fact255 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact257 : ¬(TopologicalSpace.MetrizableSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h480 : Nonempty ℝ := condition78
  have _h481 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic58 _ _ _ fact256 («conditional_rule.product-metrizable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact258 : NormalSpace ℝ :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (ℝ)))
theorem fact259 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact239 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact260 : PerfectlyNormalSpace ℝ :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ)))
theorem fact261 : TopologyByExample.CountablyParacompactSpace ℝ :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (ℝ)))
theorem fact262 : NormalSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic134 _ _ _ _ _ _ _ _ _ _ _ fact258 fact261 fact231 fact178 fact183 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact263 : ParacompactSpace ℝ :=
  propLogic2 _ _ fact259 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℝ)))
theorem fact264 : ParacompactSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic121 _ _ _ fact263 fact231 («conditional_rule.product-paracompact-compact» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact265 : TopologyByExample.PathPreconnectedSpace (ℝ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact171 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact266 : PerfectlyNormalSpace (ℝ × WithTopology Bool ⊤) :=
  have _h500 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic47 _ _ _ fact175 fact260 («conditional_rule.product-indiscrete-perfectly-normal» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact267 : ¬(TopologyByExample.ScatteredSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h503 : Nonempty ℝ := condition78
  have _h504 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic58 _ _ _ fact217 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact268 : ¬(TopologyByExample.StronglyConnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h507 : Nonempty ℝ := condition78
  have _h508 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic119 _ _ _ fact115 («conditional_rule.product-strongly-connected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact269 : ¬(Subsingleton (ℝ × WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact234 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℝ × WithTopology Bool ⊤)))
theorem fact270 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact271 : ¬(T1Space (ℝ × WithTopology Bool ⊤)) :=
  have _h515 : Nonempty ℝ := condition78
  have _h516 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic58 _ _ _ fact270 («conditional_rule.product-t1» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact272 : ¬(T2Space (ℝ × WithTopology Bool ⊤)) :=
  have _h519 : Nonempty ℝ := condition78
  have _h520 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic58 _ _ _ fact255 («conditional_rule.product-t2» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact273 : ¬(TotallyDisconnectedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h523 : Nonempty ℝ := condition78
  have _h524 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic58 _ _ _ fact245 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact274 : ¬(TotallySeparatedSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact255 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact275 : ¬(TotallySeparatedSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h529 : Nonempty ℝ := condition78
  have _h530 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic58 _ _ _ fact274 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact276 : ¬(T25Space (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact255 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (WithTopology Bool ⊤)))
theorem fact277 : ¬(T25Space (ℝ × WithTopology Bool ⊤)) :=
  have _h535 : Nonempty ℝ := condition78
  have _h536 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic58 _ _ _ fact276 («conditional_rule.product-urysohn» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact278 : ¬(IndiscreteTopology ℝ) :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact279 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic11 _ _ _ fact224 fact278 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact280 : ¬(ZeroDimensionalSpace (ℝ × WithTopology Bool ⊤)) :=
  have _h543 : Nonempty ℝ := condition78
  have _h544 : Nonempty (WithTopology Bool ⊤) := condition191
  propLogic119 _ _ _ fact279 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (WithTopology Bool ⊤)))
theorem fact281 : T2Space TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.t2Space
theorem fact282 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.pathPreconnectedSpace
theorem fact283 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic57 _ _ _ fact281 fact282 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact284 : RegularSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.regularSpace
theorem fact285 : T1Space TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact281 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact286 : T0Space TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact287 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.stronglyConnectedSpace
theorem fact288 : ¬(Subsingleton TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_subsingleton
theorem fact289 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittCondensedComb) :=
  propLogic14 _ _ _ fact287 fact288 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact290 : ¬(CompletelyRegularSpace TopologyByExample.HewittCondensedComb) :=
  propLogic40 _ _ _ fact286 fact289 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact291 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic29 _ _ _ fact284 fact290 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact292 : ¬(CompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic6 _ _ fact291 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact293 : ¬(TopologyByExample.SubmetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact289 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact294 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic6 _ _ fact293 (fun _ ↦ «conditional_rule.metrizable-implies-submetrizable» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact295 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittCondensedComb) :=
  propLogic6 _ _ fact294 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact296 : R0Space TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact284 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact297 : ¬(LocallyConnectedSpace TopologyByExample.HewittCondensedComb) := TopologyByExample.HewittCondensedComb.not_locallyConnectedSpace
theorem fact298 : ¬(LocallyPathConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact297 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact299 : ¬(IndiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogic6 _ _ fact298 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact300 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic12 _ _ _ fact296 fact299 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact301 : ¬(NormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic10 _ _ _ fact287 fact300 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact302 : ¬(CompletelyNormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic6 _ _ fact301 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact303 : PreconnectedSpace TopologyByExample.HewittCondensedComb :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact304 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedComb := TopologyByExample.HewittCondensedComb.countablyMetacompactSpace
theorem fact305 : ¬(DiscreteTopology TopologyByExample.HewittCondensedComb) :=
  propLogic6 _ _ fact297 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.HewittCondensedComb)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition306 : Nonempty TopologyByExample.HewittCondensedComb := by
  have h583 : Nonempty TopologyByExample.HewittCondensedComb := inferInstance
  exact h583
theorem fact307 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedComb :=
  have _h584 : Nonempty TopologyByExample.HewittCondensedComb := condition306
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact308 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic52 _ _ _ fact282 fact288 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact309 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedComb) :=
  propLogic14 _ _ _ fact285 fact308 (fun _ _ ↦ «conditional_rule.t1-dispersion-point-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact310 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic6 _ _ fact298 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact311 : ¬(ParacompactSpace TopologyByExample.HewittCondensedComb) :=
  propLogic41 _ _ _ fact281 fact301 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact312 : ¬(PerfectlyNormalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact302 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact313 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittCondensedComb) :=
  propLogic13 _ _ _ fact283 fact288 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact314 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic6 _ _ fact308 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact315 : ¬(TotallySeparatedSpace TopologyByExample.HewittCondensedComb) :=
  propLogic1 _ _ fact289 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact316 : T25Space TopologyByExample.HewittCondensedComb :=
  propLogic38 _ _ _ fact286 fact284 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact317 : ¬(ZeroDimensionalSpace TopologyByExample.HewittCondensedComb) :=
  propLogic52 _ _ _ fact286 fact315 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HewittCondensedComb)))
theorem fact318 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.HewittTelophase) := TopologyByExample.HewittTelophase.not_arcConnectedSpace
theorem fact319 : ¬(ParacompactSpace TopologyByExample.HewittTelophase) := TopologyByExample.CompactParacompactProfiles.hewittTelophase_not_paracompactSpace
theorem fact320 : ¬(CompactSpace TopologyByExample.HewittTelophase) :=
  propLogic6 _ _ fact319 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem fact321 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogic6 _ _ fact319 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.HewittTelophase)))
theorem fact322 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.HewittTelophase) :=
  propLogic6 _ _ fact321 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.HewittTelophase)))
theorem fact323 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.stronglyConnectedSpace
theorem fact324 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.locallyArcConnectedSpace
theorem fact325 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic12 _ _ _ fact324 fact318 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact326 : ¬(NormalSpace TopologyByExample.HewittTelophase) :=
  propLogic10 _ _ _ fact323 fact325 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.HewittTelophase)))
theorem fact327 : ¬(CompletelyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogic6 _ _ fact326 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact328 : ¬(IndiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogic41 _ _ _ fact324 fact318 (fun _ _ ↦ «conditional_rule.indiscrete-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact329 : ¬(CompletelyRegularSpace TopologyByExample.HewittTelophase) :=
  propLogic7 _ _ _ fact323 fact328 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact330 : PreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact323 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact331 : ¬(DiscreteTopology TopologyByExample.HewittTelophase) :=
  propLogic6 _ _ fact321 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HewittTelophase)))
theorem fact332 : ¬(Subsingleton TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact318 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact333 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HewittTelophase) :=
  propLogic14 _ _ _ fact323 fact332 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.HewittTelophase)))
theorem fact334 : T1Space TopologyByExample.HewittTelophase := TopologyByExample.HewittTelophase.t1Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition335 : Nonempty TopologyByExample.HewittTelophase := by
  have h631 : Nonempty TopologyByExample.HewittTelophase := inferInstance
  exact h631
theorem fact336 : TopologyByExample.HasClosedPoint TopologyByExample.HewittTelophase :=
  have _h632 : Nonempty TopologyByExample.HewittTelophase := condition335
  propLogic0 _ _ fact334 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittTelophase)))
theorem fact337 : LocallyPathConnectedSpace TopologyByExample.HewittTelophase :=
  propLogic2 _ _ fact324 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact338 : LocallyConnectedSpace TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact337 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact339 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittTelophase :=
  propLogic4 _ _ _ fact330 fact337 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact340 : ¬(PerfectlyNormalSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact327 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.HewittTelophase)))
theorem fact341 : ¬(RegularSpace TopologyByExample.HewittTelophase) :=
  propLogic135 _ _ _ _ fact339 fact324 fact318 (fun _ _ _ ↦ «conditional_rule.regular-path-connected-locally-arc-connected-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact342 : ¬(TotallyDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic11 _ _ _ fact330 fact332 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.HewittTelophase)))
theorem fact343 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.HewittTelophase) :=
  propLogic10 _ _ _ fact334 fact342 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.HewittTelophase)))
theorem fact344 : T0Space TopologyByExample.HewittTelophase :=
  propLogic0 _ _ fact334 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.HewittTelophase)))
theorem fact345 : ¬(T2Space TopologyByExample.HewittTelophase) :=
  propLogic136 _ _ _ _ fact330 fact324 fact318 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittTelophase)))
theorem fact346 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.HewittTelophase) :=
  propLogic12 _ _ _ fact337 fact331 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact347 : ¬(TotallySeparatedSpace TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact345 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HewittTelophase)))
theorem fact348 : ¬(T25Space TopologyByExample.HewittTelophase) :=
  propLogic1 _ _ fact345 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HewittTelophase)))
theorem fact349 : ¬(ZeroDimensionalSpace TopologyByExample.HewittTelophase) :=
  propLogic11 _ _ _ fact330 fact328 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.HewittTelophase)))
theorem fact350 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact351 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h665 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h664 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact350 h665
    exact h664
theorem fact352 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact351 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition353 : Nonempty TopologyByExample.OpenLongRay := by
  have h667 : Nonempty TopologyByExample.OpenLongRay := inferInstance
  exact h667
theorem fact354 : TopologyByExample.HasClosedPoint TopologyByExample.OpenLongRay :=
  have _h668 : Nonempty TopologyByExample.OpenLongRay := condition353
  propLogic0 _ _ fact352 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact355 : TopologyByExample.HasClosedPoint (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic35 _ _ fact354 («conditional_rule.one-point-compactification-has-closed-point» (X := (TopologyByExample.OpenLongRay)))
theorem fact356 : TopologyByExample.ArcConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.arcConnectedSpace
theorem fact357 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact355 fact356 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact358 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic26 _ _ fact355 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact359 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic27 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact360 : CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact355 fact359 («conditional_rule.indiscrete-loop-blowup-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact361 : LocallyConnectedSpace (OnePoint TopologyByExample.OpenLongRay) := TopologyByExample.LongCircle.locallyConnectedSpace
theorem fact362 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 _ _ _ fact355 fact361 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact363 : ¬(LocallyPathConnectedSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
theorem fact364 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic85 _ _ _ fact355 fact363 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact365 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic10 _ _ _ fact362 fact364 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact366 : CompletelyNormalSpace TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h687 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OpenLongRay)
    have h686 : CompletelyNormalSpace TopologyByExample.OpenLongRay := propLogic0 (CompletelyNormalSpace TopologyByExample.OpenLongRay) (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) fact350 h687
    exact h686
theorem fact367 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact368 : CompletelyNormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic31 _ _ _ _ fact366 fact351 fact367 («conditional_rule.one-point-compactification-completely-normal-of-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact369 : CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact355 fact368 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact370 : CompletelyRegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic32 _ _ _ _ fact351 fact367 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact371 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact355 fact370 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact372 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
theorem fact373 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ fact372 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact374 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
theorem fact375 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact374 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact376 : PreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic33 _ _ _ fact373 fact375 («conditional_rule.one-point-compactification-connected» (X := (TopologyByExample.OpenLongRay)))
theorem fact377 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact355 fact376 («conditional_rule.indiscrete-loop-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact378 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact359 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact379 : TopologyByExample.CountablyParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact378 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact380 : TopologyByExample.CountablyMetacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact379 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact381 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact355 fact380 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact382 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic46 _ _ fact355 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact383 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact382 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact384 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic46 _ _ fact355 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact385 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact384 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact386 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact385 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact387 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact386 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact388 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact387 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact389 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact390 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic46 _ _ fact355 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact391 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
theorem fact392 : ¬(PerfectlyNormalSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic30 _ _ fact391 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact393 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic85 _ _ _ fact355 fact392 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact394 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact393 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact395 : NormalSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic32 _ _ _ _ fact351 fact367 («conditional_rule.one-point-compactification-normal» (X := (TopologyByExample.OpenLongRay)))
theorem fact396 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 _ _ _ fact355 fact395 («conditional_rule.indiscrete-loop-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact397 : ParacompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact359 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact398 : ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 _ _ _ fact355 fact397 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact399 : TopologyByExample.PathPreconnectedSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact356 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact400 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 _ _ _ fact355 fact399 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact401 : RegularSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic32 _ _ _ _ fact351 fact367 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
theorem fact402 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 _ _ _ fact355 fact401 («conditional_rule.indiscrete-loop-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact403 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact384 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact404 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic46 _ _ fact355 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact405 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic46 _ _ fact355 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact406 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact405 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact407 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact406 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact408 : T2Space TopologyByExample.RudinArcSpace := inferInstance
theorem fact409 : T1Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact408 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition410 : Nonempty TopologyByExample.RudinArcSpace := by
  have h764 : Nonempty TopologyByExample.RudinArcSpace := inferInstance
  exact h764
theorem fact411 : TopologyByExample.HasClosedPoint TopologyByExample.RudinArcSpace :=
  have _h765 : Nonempty TopologyByExample.RudinArcSpace := condition410
  propLogic0 _ _ fact409 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact412 : PreconnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact413 : LocallyPathConnectedSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact414 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic4 _ _ _ fact412 fact413 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact415 : TopologyByExample.ArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic57 _ _ _ fact408 fact414 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact416 : TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic50 _ _ _ fact411 fact415 («conditional_rule.indiscrete-loop-blowup-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact417 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic26 _ _ fact411 («conditional_rule.indiscrete-loop-blowup-not-biconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact418 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_countablyMetacompactSpace
theorem fact419 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact418 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact420 : ¬(SigmaCompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic41 _ _ _ fact408 fact419 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact421 : ¬(CompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic6 _ _ fact420 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact422 : ¬(CompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic48 _ _ _ fact411 fact421 («conditional_rule.indiscrete-loop-blowup-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact423 : ¬(CompletelyNormalSpace TopologyByExample.RudinArcSpace) := TopologyByExample.RudinArcSpace.not_completelyNormalSpace
theorem fact424 : ¬(PerfectlyNormalSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact423 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact425 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic49 _ _ _ fact411 fact424 («conditional_rule.indiscrete-loop-blowup-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact426 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact425 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact427 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact426 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact428 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic48 _ _ _ fact411 fact423 («conditional_rule.indiscrete-loop-blowup-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact429 : NormalSpace TopologyByExample.RudinArcSpace := inferInstance
theorem fact430 : R0Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact409 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact431 : CompletelyRegularSpace TopologyByExample.RudinArcSpace :=
  propLogic8 _ _ _ fact429 fact430 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact432 : CompletelyRegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic50 _ _ _ fact411 fact431 («conditional_rule.indiscrete-loop-blowup-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact433 : PreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic50 _ _ _ fact411 fact412 («conditional_rule.indiscrete-loop-blowup-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact434 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic48 _ _ _ fact411 fact418 («conditional_rule.indiscrete-loop-blowup-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact435 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic46 _ _ fact411 («conditional_rule.indiscrete-loop-blowup-not-zero-dimensional» (X := (TopologyByExample.RudinArcSpace)))
theorem fact436 : ¬(DiscreteTopology (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact435 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact437 : LocallyPathConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic51 _ _ _ fact411 fact413 («conditional_rule.indiscrete-loop-blowup-locally-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact438 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic46 _ _ fact411 («conditional_rule.indiscrete-loop-blowup-not-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact439 : ¬(T2Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic12 _ _ _ fact437 fact438 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact440 : ¬(T25Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact439 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact441 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact440 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact442 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic27 _ («conditional_rule.indiscrete-loop-blowup-has-closed-point» (X := (TopologyByExample.RudinArcSpace)))
theorem fact443 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact417 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact444 : LocallyConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact413 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact445 : LocallyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic51 _ _ _ fact411 fact444 («conditional_rule.indiscrete-loop-blowup-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact446 : NormalSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic51 _ _ _ fact411 fact429 («conditional_rule.indiscrete-loop-blowup-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact447 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact418 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact448 : ¬(ParacompactSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact447 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact449 : ¬(ParacompactSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic49 _ _ _ fact411 fact448 («conditional_rule.indiscrete-loop-blowup-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact450 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic51 _ _ _ fact411 fact414 («conditional_rule.indiscrete-loop-blowup-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact451 : RegularSpace TopologyByExample.RudinArcSpace :=
  propLogic2 _ _ fact431 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact452 : RegularSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic51 _ _ _ fact411 fact451 («conditional_rule.indiscrete-loop-blowup-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact453 : ¬(T0Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic46 _ _ fact411 («conditional_rule.indiscrete-loop-blowup-not-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact454 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact453 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact455 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic46 _ _ fact411 («conditional_rule.indiscrete-loop-blowup-not-strongly-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact456 : ¬(T1Space (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact453 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact457 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic46 _ _ fact411 («conditional_rule.indiscrete-loop-blowup-not-totally-path-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact458 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact457 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact459 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact439 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact460 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact455 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.IndiscreteLoopBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact461 : Cardinal.mk (WithTopology Bool ⊤) < Cardinal.continuum :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (WithTopology Bool ⊤)))
theorem fact462 : PerfectlyNormalSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (WithTopology Bool ⊤)))
theorem fact463 : CompletelyNormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact462 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (WithTopology Bool ⊤)))
theorem fact464 : CountablyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (WithTopology Bool ⊤)))
theorem fact465 : TopologyByExample.CountablyParacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact462 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact466 : TopologyByExample.CountablyMetacompactSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact465 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (WithTopology Bool ⊤)))
theorem fact467 : TopologyByExample.UltraconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact175 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (WithTopology Bool ⊤)))
theorem fact468 : ¬(TopologyByExample.LocallyArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic9 _ _ _ fact467 fact254 (fun _ _ ↦ «conditional_rule.ultraconnected-locally-arc-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact469 : NormalSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact467 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (WithTopology Bool ⊤)))
theorem fact470 : ParacompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact231 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (WithTopology Bool ⊤)))
theorem fact471 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic26 _ _ fact411 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact472 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic26 _ _ fact411 («conditional_rule.indiscrete-tail-blowup-not-biconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact473 : ¬(CompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic48 _ _ _ fact411 fact421 («conditional_rule.indiscrete-tail-blowup-compact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact474 : ¬(PerfectlyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic49 _ _ _ fact411 fact424 («conditional_rule.indiscrete-tail-blowup-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact475 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact474 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact476 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact475 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact477 : ¬(CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic48 _ _ _ fact411 fact423 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact478 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic50 _ _ _ fact411 fact431 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact479 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic50 _ _ _ fact411 fact412 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact480 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic48 _ _ _ fact411 fact418 («conditional_rule.indiscrete-tail-blowup-countably-metacompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact481 : ¬(ZeroDimensionalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic46 _ _ fact411 («conditional_rule.indiscrete-tail-blowup-not-zero-dimensional» (X := (TopologyByExample.RudinArcSpace)))
theorem fact482 : ¬(DiscreteTopology (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact481 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact483 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic51 _ _ _ fact411 fact414 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact484 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic12 _ _ _ fact483 fact471 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact485 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact484 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact486 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact485 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact487 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact472 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact488 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic46 _ _ fact411 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact489 : LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic51 _ _ _ fact411 fact444 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact490 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic51 _ _ _ fact411 fact429 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact491 : ¬(ParacompactSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic49 _ _ _ fact411 fact448 («conditional_rule.indiscrete-tail-blowup-paracompact» (X := (TopologyByExample.RudinArcSpace)))
theorem fact492 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace)) :=
  propLogic51 _ _ _ fact411 fact451 («conditional_rule.indiscrete-tail-blowup-regular» (X := (TopologyByExample.RudinArcSpace)))
theorem fact493 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic46 _ _ fact411 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact494 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact493 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact495 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic46 _ _ fact411 («conditional_rule.indiscrete-tail-blowup-not-strongly-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact496 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact493 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact497 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic46 _ _ fact411 («conditional_rule.indiscrete-tail-blowup-not-totally-path-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact498 : ¬(TotallyDisconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic6 _ _ fact497 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact499 : ¬(TotallySeparatedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))) :=
  propLogic1 _ _ fact484 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.RudinArcSpace))))
theorem fact500 : Countable TopologyByExample.KirchSpace := inferInstance
theorem fact501 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition502 : Nonempty TopologyByExample.KirchSpace := by
  have h934 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h934
theorem fact503 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h935 : Nonempty TopologyByExample.KirchSpace := condition502
  propLogic1 _ _ fact501 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
theorem fact504 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic14 _ _ _ fact500 fact503 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact505 : T2Space TopologyByExample.KirchSpace := inferInstance
theorem fact506 : LocallyConnectedSpace TopologyByExample.KirchSpace := TopologyByExample.KirchSpace.instLocallyConnectedSpace
theorem fact507 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic101 _ _ _ _ fact505 fact506 fact503 (fun _ _ _ ↦ «conditional_rule.biconnected-t2-locally-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact508 : Cardinal.mk TopologyByExample.KirchSpace < Cardinal.continuum :=
  propLogic0 _ _ fact500 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.KirchSpace)))
theorem fact509 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
theorem fact510 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
theorem fact511 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ fact510 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
theorem fact512 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic137 _ _ _ _ fact509 fact505 fact511 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact513 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ fact512 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
theorem fact514 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ fact511 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact515 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ fact514 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KirchSpace)))
theorem fact516 : T1Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
theorem fact517 : R0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact516 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KirchSpace)))
theorem fact518 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ fact511 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact519 : ¬(NormalSpace TopologyByExample.KirchSpace) :=
  propLogic41 _ _ _ fact517 fact518 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact520 : ¬(CompletelyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ fact519 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact521 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
theorem fact522 : TopologyByExample.MetacompactSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ _ fact500 fact516 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem fact523 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact522 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KirchSpace)))
theorem fact524 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic73 _ _ _ fact521 fact503 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact525 : ¬(T25Space TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_t25Space
theorem fact526 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ fact525 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact527 : TopologyByExample.HasClosedPoint TopologyByExample.KirchSpace :=
  have _h971 : Nonempty TopologyByExample.KirchSpace := condition502
  propLogic0 _ _ fact516 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KirchSpace)))
theorem fact528 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact507 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact529 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic52 _ _ _ fact508 fact524 (fun _ h2 ↦ «conditional_rule.locally-arc-connected-less-than-continuum-implies-discrete» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact530 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ _ fact500 fact516 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KirchSpace)))
theorem fact531 : ¬(LocallyPathConnectedSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ _ fact530 fact524 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KirchSpace)))
theorem fact532 : ¬(ParacompactSpace TopologyByExample.KirchSpace) :=
  propLogic41 _ _ _ fact505 fact519 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact533 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ _ fact505 fact504 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact534 : ¬(PerfectlyNormalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact520 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KirchSpace)))
theorem fact535 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic84 _ _ _ fact501 fact503 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
theorem fact536 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ _ fact521 fact500 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KirchSpace)))
theorem fact537 : T0Space TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact516 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
theorem fact538 : ¬(TotallyDisconnectedSpace TopologyByExample.KirchSpace) :=
  propLogic11 _ _ _ fact521 fact503 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
theorem fact539 : ¬(TotallySeparatedSpace TopologyByExample.KirchSpace) :=
  propLogic6 _ _ fact525 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (TopologyByExample.KirchSpace)))
theorem fact540 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact518 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
theorem fact541 : TopologyByExample.HasDispersionPoint TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.hasDispersionPoint
theorem fact542 : TopologyByExample.BiconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic0 _ _ fact541 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact543 : ¬(CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) := TopologyByExample.KnasterRudinBouquet.not_completelyNormalSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact544 : ¬(∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) := by
  have h1005 : (∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) := by
    clear * -
    let X : Type _ := TopologyByExample.KnasterRudinBouquet
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet)
  have h1004 : ¬(∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) := propLogic1 (CompletelyNormalSpace TopologyByExample.KnasterRudinBouquet) (∃ o : LinearOrder TopologyByExample.KnasterRudinBouquet, @OrderTopology TopologyByExample.KnasterRudinBouquet _ o.toPreorder) fact543 h1005
  exact h1004
theorem fact545 : ¬(DiscreteTopology TopologyByExample.KnasterRudinBouquet) :=
  propLogic6 _ _ fact544 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact546 : ¬(Subsingleton TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact545 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact547 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic14 _ _ _ fact542 fact546 (fun _ _ ↦ «conditional_rule.biconnected-arc-connected-implies-subsingleton» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact548 : T2Space TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.t2Space
theorem fact549 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.KnasterRudinBouquet) := TopologyByExample.KnasterRudinBouquet.not_countablyMetacompactSpace
theorem fact550 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact549 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact551 : ¬(SigmaCompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic41 _ _ _ fact548 fact550 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact552 : ¬(CompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic6 _ _ fact551 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact553 : ¬(PerfectlyNormalSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact554 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic6 _ _ fact553 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact555 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic6 _ _ fact554 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact556 : NormalSpace TopologyByExample.KnasterRudinBouquet := TopologyByExample.KnasterRudinBouquet.normalSpace
theorem fact557 : T1Space TopologyByExample.KnasterRudinBouquet :=
  propLogic0 _ _ fact548 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact558 : R0Space TopologyByExample.KnasterRudinBouquet :=
  propLogic0 _ _ fact557 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact559 : CompletelyRegularSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic8 _ _ _ fact556 fact558 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact560 : PreconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic2 _ _ fact542 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact561 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact549 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact562 : T0Space TopologyByExample.KnasterRudinBouquet :=
  propLogic0 _ _ fact557 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact563 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic3 _ _ _ fact559 fact562 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.KnasterRudinBouquet)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition564 : Nonempty TopologyByExample.KnasterRudinBouquet := by
  have h1036 : Nonempty TopologyByExample.KnasterRudinBouquet := inferInstance
  exact h1036
theorem fact565 : TopologyByExample.HasClosedPoint TopologyByExample.KnasterRudinBouquet :=
  have _h1037 : Nonempty TopologyByExample.KnasterRudinBouquet := condition564
  propLogic0 _ _ fact557 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact566 : ¬(IndiscreteTopology TopologyByExample.KnasterRudinBouquet) :=
  propLogic6 _ _ fact553 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact567 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic11 _ _ _ fact542 fact545 (fun _ _ ↦ «conditional_rule.biconnected-locally-arc-connected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact568 : ¬(LocallyConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic138 _ _ _ _ _ fact562 fact556 fact541 fact543 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact569 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KnasterRudinBouquet :=
  propLogic38 _ _ _ fact557 fact542 (fun _ _ ↦ «conditional_rule.t1-biconnected-implies-totally-path-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact570 : ¬(LocallyPathConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic9 _ _ _ fact569 fact545 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact571 : ¬(ParacompactSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact561 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact572 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic12 _ _ _ fact558 fact566 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact573 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic54 _ _ _ _ fact541 fact570 fact572 (fun _ _ h3 ↦ «conditional_rule.path-dispersion-not-locally-path-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterRudinBouquet)) (h3 := h3))
theorem fact574 : ¬(TotallyDisconnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic11 _ _ _ fact560 fact545 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact575 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic10 _ _ _ fact557 fact574 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact576 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic13 _ _ _ fact556 fact572 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact577 : ¬(TotallySeparatedSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic1 _ _ fact574 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact578 : T25Space TopologyByExample.KnasterRudinBouquet :=
  propLogic2 _ _ fact563 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact579 : ¬(ZeroDimensionalSpace TopologyByExample.KnasterRudinBouquet) :=
  propLogic11 _ _ _ fact560 fact566 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KnasterRudinBouquet)))
theorem fact580 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact581 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact582 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact581 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact583 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact582 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact584 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact585 : CompletelyNormalSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1072 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.OmegaOne)
    have h1071 : CompletelyNormalSpace TopologyByExample.OmegaOne := propLogic0 (CompletelyNormalSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) fact584 h1072
    exact h1071
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact586 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h1076 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h1075 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact584 h1076
    exact h1075
theorem fact587 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact588 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic8 _ _ _ fact586 fact587 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact589 : CompletelyRegularSpace TopologyByExample.OmegaOne :=
  propLogic8 _ _ _ fact588 fact587 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact590 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact586 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact591 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.scatteredSpace
theorem fact592 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OmegaOne) := TopologyByExample.omegaOne_not_finitelyManyOrbits
theorem fact593 : ¬(Subsingleton TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact592 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (TopologyByExample.OmegaOne)))
theorem fact594 : TopologyByExample.HasIsolatedPoint TopologyByExample.OmegaOne :=
  propLogic118 _ _ _ fact591 fact593 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact595 : ¬(PreconnectedSpace TopologyByExample.OmegaOne) :=
  propLogic101 _ _ _ _ fact590 fact594 fact593 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OmegaOne)))
theorem fact596 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact597 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact596 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact598 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact597 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOne)))
theorem fact599 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact598 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOne)))
theorem fact600 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact582 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact601 : T0Space TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact591 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOne)))
theorem fact602 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ _ fact589 fact601 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOne)))
theorem fact603 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic41 _ _ _ fact591 fact600 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact604 : TotallyDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic4 _ _ _ fact591 fact590 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact605 : ¬(LocallyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic41 _ _ _ fact604 fact600 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact606 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic9 _ _ _ fact586 fact603 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact607 : NormalSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact585 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact608 : ¬(ParacompactSpace TopologyByExample.OmegaOne) :=
  propLogic12 _ _ _ fact597 fact580 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact609 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact595 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.OmegaOne)))
theorem fact610 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact604 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OmegaOne)))
theorem fact611 : ZeroDimensionalSpace TopologyByExample.OmegaOne :=
  propLogic53 _ _ _ _ fact586 fact604 fact587 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.OmegaOne)))
theorem fact612 : TotallySeparatedSpace TopologyByExample.OmegaOne :=
  propLogic5 _ _ _ fact611 fact601 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOne)))
theorem fact613 : T25Space TopologyByExample.OmegaOne :=
  propLogic38 _ _ _ fact601 fact588 (fun _ _ ↦ «conditional_rule.t0-regular-implies-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact614 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_biconnectedSpace
theorem fact615 : ¬(CompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_compactSpace
theorem fact616 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.locallyConnectedSpace
theorem fact617 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_locallyPathConnectedSpace
theorem fact618 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic10 _ _ _ fact616 fact617 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact619 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.not_completelyNormalSpace
theorem fact620 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.ultraconnectedSpace
theorem fact621 : TopologyByExample.StronglyConnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic0 _ _ fact620 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact622 : ¬(IndiscreteTopology TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact615 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact623 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic7 _ _ _ fact621 fact622 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact624 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic0 _ _ fact620 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact625 : PreconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic0 _ _ fact624 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact626 : CountablyCompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.countablyCompactSpace
theorem fact627 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic2 _ _ fact626 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact628 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne :=
  propLogic0 _ _ fact627 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact629 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic11 _ _ _ fact616 fact617 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-locally-path-connected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact630 : ¬(DiscreteTopology TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic6 _ _ fact629 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact631 : ¬(Subsingleton TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact614 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact632 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic14 _ _ _ fact621 fact631 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact633 : ¬(TopologyByExample.HasClosedPoint TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic9 _ _ _ fact620 fact615 (fun _ _ ↦ «conditional_rule.ultraconnected-has-closed-point-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact634 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact619 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact635 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic6 _ _ fact634 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact636 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic12 _ _ _ fact626 fact615 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact637 : ¬(R0Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic9 _ _ _ fact620 fact622 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact638 : ¬(RegularSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact637 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact639 : TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.scatteredSpace
theorem fact640 : T0Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.t0Space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition641 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne := by
  have h1158 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne := TopologyByExample.OmegaOneTailKhalimskyOmegaOne.nonempty
  exact h1158
theorem fact642 : ¬(T1Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  have _h1159 : Nonempty TopologyByExample.OmegaOneTailKhalimskyOmegaOne := condition641
  propLogic1 _ _ fact633 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact643 : ¬(T2Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact642 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact644 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact642 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact645 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic52 _ _ _ fact624 fact631 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact646 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact632 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact647 : ¬(T25Space TopologyByExample.OmegaOneTailKhalimskyOmegaOne) :=
  propLogic1 _ _ fact643 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.OmegaOneTailKhalimskyOmegaOne)))
theorem fact648 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_biconnectedSpace
theorem fact649 : ¬(CompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_compactSpace
theorem fact650 : ¬(CompletelyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_completelyNormalSpace
theorem fact651 : ¬(RegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_regularSpace
theorem fact652 : ¬(CompletelyRegularSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic6 _ _ fact651 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact653 : TopologyByExample.UltraconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.ultraconnectedSpace
theorem fact654 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact653 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact655 : PreconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact654 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact656 : CountablyCompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.countablyCompactSpace
theorem fact657 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic2 _ _ fact656 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact658 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact657 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact659 : LocallyConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete := TopologyByExample.OmegaOneTailKirchIndiscrete.locallyConnectedSpace
theorem fact660 : ¬(LocallyPathConnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_locallyPathConnectedSpace
theorem fact661 : NormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete :=
  propLogic0 _ _ fact653 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact662 : ¬(ParacompactSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic12 _ _ _ fact656 fact649 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact663 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact650 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact664 : ¬(T0Space TopologyByExample.OmegaOneTailKirchIndiscrete) := TopologyByExample.OmegaOneTailKirchIndiscrete.not_t0Space
theorem fact665 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic6 _ _ fact664 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact666 : ¬(T1Space TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact664 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact667 : ¬(TotallyDisconnectedSpace TopologyByExample.OmegaOneTailKirchIndiscrete) :=
  propLogic1 _ _ fact666 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact668 : TopologyByExample.ArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.arcConnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition669 : Nontrivial TopologyByExample.ContinuumCube := by
  have h1194 : Nontrivial TopologyByExample.ContinuumCube := inferInstance
  exact h1194
theorem fact670 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  have _h1195 : Nontrivial TopologyByExample.ContinuumCube := condition669
  propLogic20 _ _ fact668 («conditional_rule.open-extension-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact671 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic27 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.ContinuumCube)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition672 : Nonempty TopologyByExample.ContinuumCube := by
  have h1200 : Nonempty TopologyByExample.ContinuumCube := inferInstance
  exact h1200
theorem fact673 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1201 : Nonempty TopologyByExample.ContinuumCube := condition672
  propLogic24 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact674 : ¬(CompletelyNormalSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_completelyNormalSpace
theorem fact675 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  propLogic15 _ _ fact674 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact676 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1206 : Nonempty TopologyByExample.ContinuumCube := condition672
  propLogic24 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact677 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact678 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic0 _ _ fact677 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))))
theorem fact679 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1213 : Nonempty TopologyByExample.ContinuumCube := condition672
  propLogic24 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.ContinuumCube)))
theorem fact680 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1216 : Nonempty TopologyByExample.ContinuumCube := condition672
  propLogic24 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.ContinuumCube)))
theorem fact681 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.ContinuumCube)))
theorem fact682 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.locallyArcConnectedSpace
theorem fact683 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic139 _ _ _ fact682 fact670 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact684 : LocallyPathConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic2 _ _ fact682 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact685 : LocallyConnectedSpace TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact684 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact686 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic16 _ _ fact685 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact687 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic16 _ _ fact684 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.ContinuumCube)))
theorem fact688 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1231 : Nonempty TopologyByExample.ContinuumCube := condition672
  propLogic24 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.ContinuumCube)))
theorem fact689 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact690 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic27 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.ContinuumCube)))
theorem fact691 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1238 : Nonempty TopologyByExample.ContinuumCube := condition672
  propLogic24 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.ContinuumCube)))
theorem fact692 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1241 : Nonempty TopologyByExample.ContinuumCube := condition672
  propLogic24 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.ContinuumCube)))
theorem fact693 : CompactSpace TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.compactSpace
theorem fact694 : T2Space TopologyByExample.ContinuumCube := TopologyByExample.ContinuumCube.t2Space
theorem fact695 : ¬(SeqCompactSpace TopologyByExample.ContinuumCube) := TopologyByExample.ContinuumCube.not_seqCompactSpace
theorem fact696 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ContinuumCube) :=
  propLogic42 _ _ _ _ fact693 fact694 fact695 (fun _ _ _ ↦ «conditional_rule.compact-t2-scattered-implies-sequentially-compact» (X := (TopologyByExample.ContinuumCube)))
theorem fact697 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  propLogic15 _ _ fact696 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.ContinuumCube)))
theorem fact698 : T1Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact694 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact699 : T0Space TopologyByExample.ContinuumCube :=
  propLogic0 _ _ fact698 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact700 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube)) :=
  propLogic16 _ _ fact699 («conditional_rule.open-extension-t0» (X := (TopologyByExample.ContinuumCube)))
theorem fact701 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1254 : Nonempty TopologyByExample.ContinuumCube := condition672
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.ContinuumCube)))
theorem fact702 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1257 : Nonempty TopologyByExample.ContinuumCube := condition672
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.ContinuumCube)))
theorem fact703 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1260 : Nonempty TopologyByExample.ContinuumCube := condition672
  propLogic24 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact704 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1263 : Nonempty TopologyByExample.ContinuumCube := condition672
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.ContinuumCube)))
theorem fact705 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1266 : Nonempty TopologyByExample.ContinuumCube := condition672
  propLogic24 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.ContinuumCube)))
theorem fact706 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1269 : Nonempty TopologyByExample.ContinuumCube := condition672
  propLogic24 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.ContinuumCube)))
theorem fact707 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.ContinuumCube))) :=
  have _h1272 : Nonempty TopologyByExample.ContinuumCube := condition672
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.ContinuumCube)))
theorem fact708 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic64 _ _ _ fact199 fact213 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition709 : Nonempty TopologyByExample.InterlockingInterval := by
  have h1277 : Nonempty TopologyByExample.InterlockingInterval := inferInstance
  exact h1277
theorem fact710 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1278 : Nonempty TopologyByExample.InterlockingInterval := condition709
  propLogic24 _ («conditional_rule.open-extension-not-completely-metrizable» (X := (TopologyByExample.InterlockingInterval)))
theorem fact711 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.InterlockingInterval) := TopologyByExample.InterlockingInterval.not_ultraconnectedSpace
theorem fact712 : ¬(TopologyByExample.HereditarilyConnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic6 _ _ fact711 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact713 : ¬(CompletelyNormalSpace TopologyByExample.InterlockingInterval) :=
  propLogic7 _ _ _ fact203 fact712 (fun _ _ ↦ «conditional_rule.hyperconnected-completely-normal-implies-hereditarily-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact714 : ¬(CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic15 _ _ fact713 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact715 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1287 : Nonempty TopologyByExample.InterlockingInterval := condition709
  propLogic24 _ («conditional_rule.open-extension-not-completely-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact716 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact717 : TopologyByExample.CountablyParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-countably-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact718 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic0 _ _ fact717 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))))
theorem fact719 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1296 : Nonempty TopologyByExample.InterlockingInterval := condition709
  propLogic24 _ («conditional_rule.open-extension-not-discrete» (X := (TopologyByExample.InterlockingInterval)))
theorem fact720 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1299 : Nonempty TopologyByExample.InterlockingInterval := condition709
  propLogic24 _ («conditional_rule.open-extension-not-functionally-hausdorff» (X := (TopologyByExample.InterlockingInterval)))
theorem fact721 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.InterlockingInterval)))
theorem fact722 : ¬(TotallyDisconnectedSpace TopologyByExample.InterlockingInterval) :=
  propLogic1 _ _ fact212 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact723 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic60 _ _ fact722 («conditional_rule.open-extension-dispersion-point» (X := (TopologyByExample.InterlockingInterval)))
theorem fact724 : TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic139 _ _ _ fact201 fact708 («conditional_rule.open-extension-locally-arc-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact725 : LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic16 _ _ fact204 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact726 : LocallyPathConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic16 _ _ fact208 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact727 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1314 : Nonempty TopologyByExample.InterlockingInterval := condition709
  propLogic24 _ («conditional_rule.open-extension-not-metrizable» (X := (TopologyByExample.InterlockingInterval)))
theorem fact728 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact729 : ParacompactSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-paracompact» (X := (TopologyByExample.InterlockingInterval)))
theorem fact730 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact731 : ¬(PerfectlyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1323 : Nonempty TopologyByExample.InterlockingInterval := condition709
  propLogic24 _ («conditional_rule.open-extension-not-perfectly-normal» (X := (TopologyByExample.InterlockingInterval)))
theorem fact732 : ¬(RegularSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1326 : Nonempty TopologyByExample.InterlockingInterval := condition709
  propLogic24 _ («conditional_rule.open-extension-not-regular» (X := (TopologyByExample.InterlockingInterval)))
theorem fact733 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.InterlockingInterval) :=
  propLogic6 _ _ fact210 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact734 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic15 _ _ fact733 («conditional_rule.open-extension-scattered» (X := (TopologyByExample.InterlockingInterval)))
theorem fact735 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval)) :=
  propLogic27 _ («conditional_rule.open-extension-strongly-connected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact736 : ¬(T0Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  propLogic15 _ _ fact210 («conditional_rule.open-extension-t0» (X := (TopologyByExample.InterlockingInterval)))
theorem fact737 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1337 : Nonempty TopologyByExample.InterlockingInterval := condition709
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.InterlockingInterval)))
theorem fact738 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1340 : Nonempty TopologyByExample.InterlockingInterval := condition709
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.InterlockingInterval)))
theorem fact739 : ¬(TotallyDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1343 : Nonempty TopologyByExample.InterlockingInterval := condition709
  propLogic24 _ («conditional_rule.open-extension-not-totally-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact740 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1346 : Nonempty TopologyByExample.InterlockingInterval := condition709
  propLogic24 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.InterlockingInterval)))
theorem fact741 : ¬(TotallySeparatedSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1349 : Nonempty TopologyByExample.InterlockingInterval := condition709
  propLogic24 _ («conditional_rule.open-extension-not-totally-separated» (X := (TopologyByExample.InterlockingInterval)))
theorem fact742 : ¬(T25Space (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1352 : Nonempty TopologyByExample.InterlockingInterval := condition709
  propLogic24 _ («conditional_rule.open-extension-not-urysohn» (X := (TopologyByExample.InterlockingInterval)))
theorem fact743 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.InterlockingInterval))) :=
  have _h1355 : Nonempty TopologyByExample.InterlockingInterval := condition709
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.InterlockingInterval)))
theorem fact744 : TopologyByExample.ArcConnectedSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.arcConnectedSpace
theorem fact745 : TopologyByExample.PathPreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact744 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact746 : ¬(ContractibleSpace TopologyByExample.WarsawCircle) := TopologyByExample.PolishSpaces.warsawCircle_not_contractible
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition747 : Nonempty TopologyByExample.WarsawCircle := by
  have h1362 : Nonempty TopologyByExample.WarsawCircle := inferInstance
  exact h1362
theorem fact748 : ¬(Subsingleton TopologyByExample.WarsawCircle) :=
  have _h1363 : Nonempty TopologyByExample.WarsawCircle := condition747
  propLogic1 _ _ fact746 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.WarsawCircle)))
theorem fact749 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic52 _ _ _ fact745 fact748 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.WarsawCircle)))
theorem fact750 : TopologyByExample.ArcConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic59 _ _ _ fact744 fact749 («conditional_rule.open-extension-nonconstant-path-arc-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact751 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.isCompletelyMetrizableSpace
theorem fact752 : TopologicalSpace.MetrizableSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact751 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.WarsawCircle)))
theorem fact753 : PerfectlyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact752 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact754 : CompletelyNormalSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact753 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact755 : CompletelyNormalSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic28 _ _ fact754 («conditional_rule.open-extension-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact756 : PreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact757 : TopologyByExample.HasClosedPoint (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact758 : TopologyByExample.FixedPointProperty TopologyByExample.WarsawCircle := TopologyByExample.PolishSpaces.warsawCircle_fixedPointProperty
theorem fact759 : PreconnectedSpace TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact758 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact760 : ¬(LocallyConnectedSpace TopologyByExample.WarsawCircle) := TopologyByExample.WarsawCircle.not_locallyConnectedSpace
theorem fact761 : ¬(DiscreteTopology TopologyByExample.WarsawCircle) :=
  propLogic6 _ _ fact760 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact762 : ¬(TotallyDisconnectedSpace TopologyByExample.WarsawCircle) :=
  propLogic11 _ _ _ fact759 fact761 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.WarsawCircle)))
theorem fact763 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  propLogic60 _ _ fact762 («conditional_rule.open-extension-dispersion-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact764 : ¬(LocallyConnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle))) :=
  propLogic25 _ _ fact760 («conditional_rule.open-extension-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact765 : NormalSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact766 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic27 _ («conditional_rule.open-extension-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact767 : T2Space TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact752 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.WarsawCircle)))
theorem fact768 : T1Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact767 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.WarsawCircle)))
theorem fact769 : T0Space TopologyByExample.WarsawCircle :=
  propLogic0 _ _ fact768 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact770 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.WarsawCircle)) :=
  propLogic28 _ _ fact769 («conditional_rule.open-extension-t0» (X := (TopologyByExample.WarsawCircle)))
theorem fact771 : T2Space TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact772 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_countablyMetacompactSpace
theorem fact773 : ¬(TopologyByExample.MetacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact772 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact774 : ¬(SigmaCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic41 _ _ _ fact771 fact773 (fun _ _ ↦ «conditional_rule.sigma-compact-t2-implies-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact775 : ¬(CompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic6 _ _ fact774 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact776 : ¬(CompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic25 _ _ fact775 («conditional_rule.pathless-cone-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact777 : ¬(CompletelyNormalSpace TopologyByExample.RudinBernsteinSpace) := TopologyByExample.RudinBernsteinSpace.not_completelyNormalSpace
theorem fact778 : ¬(PerfectlyNormalSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact777 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact779 : ¬(PerfectlyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic30 _ _ fact778 («conditional_rule.pathless-cone-perfectly-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact780 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic6 _ _ fact779 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact781 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic6 _ _ fact780 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact782 : ¬(CompletelyNormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic30 _ _ fact777 («conditional_rule.pathless-cone-completely-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact783 : NormalSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact784 : T1Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact771 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact785 : R0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact784 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact786 : CompletelyRegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic8 _ _ _ fact783 fact785 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact787 : CompletelyRegularSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic0 _ _ fact786 (fun _ ↦ «conditional_rule.pathless-cone-completely-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact788 : PreconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic27 _ («conditional_rule.pathless-cone-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact789 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic30 _ _ fact772 («conditional_rule.pathless-cone-countably-metacompact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact790 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic34 _ _ fact775 («conditional_rule.pathless-cone-weakly-locally-compact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact791 : ¬(DiscreteTopology (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic6 _ _ fact790 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact792 : T0Space TopologyByExample.RudinBernsteinSpace :=
  propLogic0 _ _ fact784 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact793 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic3 _ _ _ fact786 fact792 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact794 : TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic66 _ _ fact793 («conditional_rule.pathless-cone-functionally-hausdorff» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact795 : TopologyByExample.HasClosedPoint (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic27 _ («conditional_rule.pathless-cone-has-closed-point» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact796 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact797 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic0 _ _ fact796 (fun _ ↦ «conditional_rule.pathless-cone-paths» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact798 : ¬(LocallyPathConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic9 _ _ _ fact797 fact791 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact799 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic6 _ _ fact798 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact800 : LocallyConnectedSpace TopologyByExample.RudinBernsteinSpace := inferInstance
theorem fact801 : LocallyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic35 _ _ fact800 («conditional_rule.pathless-cone-locally-connected» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact802 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact772 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact803 : ¬(NormalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic34 _ _ fact802 («conditional_rule.pathless-cone-normal-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact804 : ¬(ParacompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic1 _ _ fact802 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact805 : ¬(ParacompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic25 _ _ fact804 («conditional_rule.pathless-cone-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact806 : ¬(CountablyCompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic6 _ _ fact802 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact807 : ¬(∀ s : Set TopologyByExample.RudinBernsteinSpace, s.Infinite → ∃ x, AccPt x (𝓟 s)) :=
  propLogic9 _ _ _ fact784 fact806 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (TopologyByExample.RudinBernsteinSpace)) (h2 := h2))
theorem fact808 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RudinBernsteinSpace) :=
  propLogic29 _ _ _ fact783 fact807 (fun _ _ ↦ «conditional_rule.normal-pseudocompact-implies-limit-point-compact» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact809 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic30 _ _ fact808 («conditional_rule.pathless-cone-pseudocompact-reflection» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact810 : RegularSpace TopologyByExample.RudinBernsteinSpace :=
  propLogic2 _ _ fact786 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact811 : RegularSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic66 _ _ fact810 («conditional_rule.pathless-cone-regular» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact812 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact809 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact813 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic140 _ _ _ _ fact788 fact801 fact812 (fun _ _ _ ↦ «conditional_rule.connected-locally-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact814 : T0Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic66 _ _ fact792 («conditional_rule.pathless-cone-t0» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact815 : T1Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic66 _ _ fact784 («conditional_rule.pathless-cone-t1» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact816 : T2Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic0 _ _ fact771 (fun _ ↦ «conditional_rule.pathless-cone-t2» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact817 : ¬(TotallyDisconnectedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic11 _ _ _ fact788 fact791 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact818 : ¬(TotallySeparatedSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic1 _ _ fact817 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact819 : T25Space TopologyByExample.RudinBernsteinSpace :=
  propLogic2 _ _ fact793 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact820 : T25Space (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace)) :=
  propLogic66 _ _ fact819 («conditional_rule.pathless-cone-urysohn» (X := (TopologyByExample.RudinBernsteinSpace)))
theorem fact821 : ¬(ZeroDimensionalSpace (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))) :=
  propLogic11 _ _ _ fact801 fact779 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PathlessCone (TopologyByExample.RudinBernsteinSpace))))
theorem fact822 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact823 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact824 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_biconnected
theorem fact825 : ¬(Subsingleton TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact824 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact826 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic10 _ _ _ fact823 fact825 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact827 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact828 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact829 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact830 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact829 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact831 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ fact830 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact832 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ fact831 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact833 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact834 : HereditarilyLindelofSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact833 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact835 : ¬(RegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic52 _ _ _ fact834 fact830 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact836 : ¬(CompletelyRegularSpace TopologyByExample.PosetTwoZeros) :=
  propLogic6 _ _ fact835 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact837 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact838 : TopologyByExample.StronglyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact837 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact839 : PreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact838 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact840 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact828 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact841 : TopologyByExample.CountablyParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact840 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact842 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact841 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact843 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact844 : ¬(DiscreteTopology TopologyByExample.PosetTwoZeros) :=
  propLogic73 _ _ _ fact828 fact843 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact845 : ¬(TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.PosetTwoZeros) :=
  propLogic14 _ _ _ fact838 fact825 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact846 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact823 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition847 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1524 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1524
theorem fact848 : TopologyByExample.HasClosedPoint TopologyByExample.PosetTwoZeros :=
  have _h1525 : Nonempty TopologyByExample.PosetTwoZeros := condition847
  propLogic3 _ _ _ fact828 fact846 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact849 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact824 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact850 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact827 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact851 : ¬(TopologyByExample.LocallyArcConnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic41 _ _ _ fact823 fact844 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact852 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact837 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact853 : LocallyPathConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact822 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact854 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact855 : ParacompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact828 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact856 : TopologyByExample.UltraconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ _ fact854 fact838 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact857 : TopologyByExample.PathPreconnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact856 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact858 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic91 _ _ _ _ fact833 fact854 fact830 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact859 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact850 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact860 : ¬(TotallyDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic29 _ _ _ fact852 fact844 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact861 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic12 _ _ _ fact853 fact844 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact862 : ¬(TotallySeparatedSpace TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact859 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact863 : ¬(T25Space TopologyByExample.PosetTwoZeros) :=
  propLogic1 _ _ fact859 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact864 : WeaklyLocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact828 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact865 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic11 _ _ _ fact852 fact830 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition866 : Nonempty (ℕ → Bool) := by
  have h1560 : Nonempty (ℕ → Bool) := inferInstance
  exact h1560
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition867 : Nonempty TopologyByExample.OmegaOne := by
  have h1562 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h1562
theorem fact868 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1561 : Nonempty (ℕ → Bool) := condition866
  have _h1563 : Nonempty TopologyByExample.OmegaOne := condition867
  propLogic75 _ _ _ fact583 («conditional_rule.product-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact869 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact870 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact869 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact871 : T2Space Bool :=
  propLogic2 _ _ fact870 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact872 : T1Space Bool :=
  propLogic0 _ _ fact871 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact873 : T1Space (ℕ → Bool) :=
  propLogic16 _ _ fact872 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact874 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact875 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact874 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact876 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact875 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact877 : FirstCountableTopology (ℕ → Bool) :=
  propLogic16 _ _ fact876 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact878 : ¬(Subsingleton Bool) :=
  have h1583 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1583
  (by
    let X := Bool
    let h_nontrivial := h1583
    exact (not_subsingleton X))
theorem fact879 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic18 _ _ fact878 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact880 : ¬(CompletelyNormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  propLogic141 _ _ _ _ _ _ _ _ _ fact581 fact873 fact877 fact879 («conditional_rule.product-first-countable-not-completely-normal» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact881 : ZeroDimensionalSpace Bool :=
  propLogic2 _ _ fact869 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact882 : CompletelyRegularSpace Bool :=
  propLogic0 _ _ fact881 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Bool)))
theorem fact883 : CompletelyRegularSpace (ℕ → Bool) :=
  propLogic16 _ _ fact882 («conditional_rule.countable-power-completely-regular» (X := (Bool)))
theorem fact884 : CompletelyRegularSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic57 _ _ _ fact883 fact589 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact885 : Finite Bool :=
  have h1598 : Finite Bool := inferInstance
  let : Finite Bool := h1598
  (by
    let X := Bool
    let h_finite := h1598
    exact (inferInstance))
theorem fact886 : CompactSpace Bool :=
  propLogic0 _ _ fact885 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact887 : CompactSpace (ℕ → Bool) :=
  propLogic16 _ _ fact886 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact888 : TopologyByExample.CountablyMetacompactSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic98 _ _ _ _ _ fact887 fact599 («conditional_rule.product-countably-metacompact-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact889 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic2 _ _ fact869 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact890 : ¬(PreconnectedSpace Bool) :=
  propLogic14 _ _ _ fact869 fact878 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact891 : TotallySeparatedSpace Bool :=
  propLogic19 _ _ _ fact889 fact890 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
theorem fact892 : TopologyByExample.FunctionallyHausdorffSpace Bool :=
  propLogic0 _ _ fact891 (fun _ ↦ «conditional_rule.totally-separated-implies-functionally-hausdorff» (X := (Bool)))
theorem fact893 : TopologyByExample.FunctionallyHausdorffSpace (ℕ → Bool) :=
  propLogic16 _ _ fact892 («conditional_rule.countable-power-functionally-hausdorff» (X := (Bool)))
theorem fact894 : TopologyByExample.FunctionallyHausdorffSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic57 _ _ _ fact893 fact602 (fun _ _ ↦ «conditional_rule.product-functionally-hausdorff.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact895 : ¬(TopologicalSpace.MetrizableSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1615 : Nonempty (ℕ → Bool) := condition866
  have _h1616 : Nonempty TopologyByExample.OmegaOne := condition867
  propLogic75 _ _ _ fact582 («conditional_rule.product-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact896 : RegularSpace Bool :=
  propLogic2 _ _ fact870 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact897 : RegularSpace (ℕ → Bool) :=
  propLogic16 _ _ fact896 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact898 : SecondCountableTopology (ℕ → Bool) :=
  propLogic16 _ _ fact875 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact899 : NormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic100 _ _ _ _ _ _ _ _ _ _ _ fact887 fact897 fact898 fact607 fact598 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact900 : ¬(ParacompactSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1627 : Nonempty (ℕ → Bool) := condition866
  propLogic30 _ _ fact608 («conditional_rule.product-paracompact-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact901 : ¬(PerfectlyNormalSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne))) :=
  have _h1630 : Nonempty (ℕ → Bool) := condition866
  propLogic30 _ _ fact581 («conditional_rule.product-perfectly-normal-second-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact902 : RegularSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic57 _ _ _ fact897 fact588 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact903 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact869 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact904 : T0Space Bool :=
  propLogic2 _ _ fact903 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact905 : T0Space (ℕ → Bool) :=
  propLogic16 _ _ fact904 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact906 : T0Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic57 _ _ _ fact905 fact601 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact907 : T1Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic57 _ _ _ fact873 fact590 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact908 : T2Space (ℕ → Bool) :=
  propLogic16 _ _ fact871 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact909 : T2Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic57 _ _ _ fact908 fact586 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact910 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic0 _ _ fact869 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact911 : TotallyDisconnectedSpace Bool :=
  propLogic23 _ _ _ _ fact886 fact874 fact910 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact912 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic16 _ _ fact911 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact913 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic57 _ _ _ fact912 fact604 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact914 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic2 _ _ fact911 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact915 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic16 _ _ fact914 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact916 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic57 _ _ _ fact915 fact610 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact917 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic16 _ _ fact891 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
theorem fact918 : TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic57 _ _ _ fact917 fact612 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact919 : T25Space Bool :=
  propLogic2 _ _ fact891 (fun _ ↦ «conditional_rule.totally-separated-implies-urysohn» (X := (Bool)))
theorem fact920 : T25Space (ℕ → Bool) :=
  propLogic16 _ _ fact919 («conditional_rule.countable-power-urysohn» (X := (Bool)))
theorem fact921 : T25Space ((ℕ → Bool) × (TopologyByExample.OmegaOne)) :=
  propLogic57 _ _ _ fact920 fact613 (fun _ _ ↦ «conditional_rule.product-urysohn.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.OmegaOne)))
theorem fact922 : TopologyByExample.ArcConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact356 fact121 (fun _ _ ↦ «conditional_rule.product-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition923 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := by
  have h1675 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := inferInstance
  exact h1675
theorem fact924 : ¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ))) :=
  have _h1676 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition923
  have _h1677 : Nonempty ℝ := condition78
  propLogic63 _ _ _ fact80 («conditional_rule.product-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact925 : FirstCountableTopology ℝ :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact926 : ¬(CompletelyNormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ))) :=
  propLogic142 _ _ _ _ _ _ _ _ _ fact392 fact110 fact925 fact233 («conditional_rule.product-first-countable-not-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact927 : CompletelyRegularSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact370 fact173 (fun _ _ ↦ «conditional_rule.product-completely-regular.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact928 : PreconnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact376 fact224 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact929 : TopologyByExample.CountablyMetacompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic143 _ _ _ _ _ fact359 fact230 («conditional_rule.product-countably-metacompact-compact-factor» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact930 : TopologyByExample.HasClosedPoint ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact355 fact111 (fun _ _ ↦ «conditional_rule.product-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact931 : LocallyConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact361 fact249 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact932 : ¬(LocallyPathConnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ))) :=
  have _h1694 : Nonempty (OnePoint TopologyByExample.OpenLongRay) := condition923
  have _h1695 : Nonempty ℝ := condition78
  propLogic65 _ _ _ fact363 («conditional_rule.product-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact933 : ParacompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic122 _ _ _ fact359 fact263 («conditional_rule.product-compact-paracompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact934 : T2Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic36 _ _ _ fact351 fact367 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
theorem fact935 : T2Space ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact934 fact87 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact936 : NormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact933 fact935 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := ((OnePoint TopologyByExample.OpenLongRay) × (ℝ))))
theorem fact937 : TopologyByExample.PathPreconnectedSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact399 fact223 (fun _ _ ↦ «conditional_rule.product-path-connected.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact938 : ¬(PerfectlyNormalSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ))) :=
  have _h1708 : Nonempty ℝ := condition78
  propLogic30 _ _ fact392 («conditional_rule.product-perfectly-normal-first-factor» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact939 : RegularSpace ((OnePoint TopologyByExample.OpenLongRay) × (ℝ)) :=
  propLogic8 _ _ _ fact401 fact174 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (ℝ)))
theorem fact940 : TopologyByExample.ArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.ArcExampleCoverage.radialPlane_arc
theorem fact941 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic2 _ _ fact940 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact942 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_pseudocompactSpace
theorem fact943 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact942 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem fact944 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic10 _ _ _ fact941 fact943 (fun _ _ ↦ «conditional_rule.biconnected-path-connected-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact945 : ∃ s : Set TopologyByExample.RadialPlane, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.RadialPlane.exists_closed_discrete_continuum_le
theorem fact946 : ¬(CountablyCompactSpace TopologyByExample.RadialPlane) :=
  propLogic6 _ _ fact942 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.RadialPlane)))
theorem fact947 : ¬(CompactSpace TopologyByExample.RadialPlane) :=
  propLogic6 _ _ fact946 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RadialPlane)))
theorem fact948 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_semiregularSpace
theorem fact949 : ¬(RegularSpace TopologyByExample.RadialPlane) :=
  propLogic6 _ _ fact948 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.RadialPlane)))
theorem fact950 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RadialPlane) :=
  propLogic6 _ _ fact949 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact951 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RadialPlane) :=
  propLogic6 _ _ fact950 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RadialPlane)))
theorem fact952 : TopologicalSpace.SeparableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.separableSpace
theorem fact953 : ¬(NormalSpace TopologyByExample.RadialPlane) :=
  propLogic92 _ _ _ fact952 fact945 (fun _ h2 ↦ «conditional_rule.jones-lemma-implies-not-normal» (X := (TopologyByExample.RadialPlane)) (h2 := h2))
theorem fact954 : ¬(CompletelyNormalSpace TopologyByExample.RadialPlane) :=
  propLogic6 _ _ fact953 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.RadialPlane)))
theorem fact955 : ¬(CompletelyRegularSpace TopologyByExample.RadialPlane) :=
  propLogic6 _ _ fact949 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact956 : PreconnectedSpace TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact941 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact957 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.RadialPlane) := TopologyByExample.RadialPlane.not_countablyMetacompactSpace
theorem fact958 : ¬(TopologyByExample.CountablyParacompactSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact957 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.RadialPlane)))
theorem fact959 : ¬(DiscreteTopology TopologyByExample.RadialPlane) :=
  propLogic6 _ _ fact950 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.RadialPlane)))
theorem fact960 : TopologyByExample.SubmetrizableSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.submetrizableSpace
theorem fact961 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact960 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.RadialPlane)))
theorem fact962 : T25Space TopologyByExample.RadialPlane :=
  propLogic2 _ _ fact961 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RadialPlane)))
theorem fact963 : T2Space TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact962 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.RadialPlane)))
theorem fact964 : T1Space TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact963 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RadialPlane)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition965 : Nonempty TopologyByExample.RadialPlane := by
  have h1749 : Nonempty TopologyByExample.RadialPlane := inferInstance
  exact h1749
theorem fact966 : TopologyByExample.HasClosedPoint TopologyByExample.RadialPlane :=
  have _h1750 : Nonempty TopologyByExample.RadialPlane := condition965
  propLogic0 _ _ fact964 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.RadialPlane)))
theorem fact967 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact944 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact968 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RadialPlane := TopologyByExample.RadialPlane.locallyArcConnectedSpace
theorem fact969 : LocallyPathConnectedSpace TopologyByExample.RadialPlane :=
  propLogic2 _ _ fact968 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact970 : LocallyConnectedSpace TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact969 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact971 : ¬(ParacompactSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact958 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem fact972 : ¬(PerfectlyNormalSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact958 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.RadialPlane)))
theorem fact973 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RadialPlane) :=
  propLogic13 _ _ _ fact941 fact943 (fun _ _ ↦ «conditional_rule.path-connected-scattered-implies-strongly-connected» (X := (TopologyByExample.RadialPlane)))
theorem fact974 : ¬(Subsingleton TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact944 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact975 : T0Space TopologyByExample.RadialPlane :=
  propLogic0 _ _ fact964 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RadialPlane)))
theorem fact976 : ¬(TotallyDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic11 _ _ _ fact956 fact959 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RadialPlane)))
theorem fact977 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RadialPlane) :=
  propLogic12 _ _ _ fact969 fact959 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RadialPlane)))
theorem fact978 : ¬(TotallySeparatedSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact976 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RadialPlane)))
theorem fact979 : ¬(ZeroDimensionalSpace TopologyByExample.RadialPlane) :=
  propLogic1 _ _ fact955 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.RadialPlane)))
theorem fact980 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.arc
theorem fact981 : ¬(CountablyCompactSpace (Topology.WithUpper ℝ)) :=
  have h1778 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h1778
  have h1779 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h1778
    exact (inferInstance))
  let : Nonempty ℝ := h1779
  have h1780 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h1780
  have h1781 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h1782 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h1778
    let h_nonempty := h1779
    let h_no_bot := h1780
    let h_embeds_in_reals := h1781
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h1778
    let h_nonempty := h1779
    let h_no_bot := h1780
    let h_embeds_in_reals := h1781
    let h_countable_coinitial := h1782
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact982 : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogic6 _ _ fact981 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
theorem fact983 : ¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_compactOpenHomeoGroup
theorem fact984 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact985 : CompletelyNormalSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact984 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℝ)))
theorem fact986 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic2 _ _ fact980 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact987 : PreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact986 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℝ)))
theorem fact988 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℝ)) :=
  have h1792 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h1792
  have h1793 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h1792
    exact (inferInstance))
  let : Nonempty ℝ := h1793
  have h1794 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h1794
  have h1795 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h1796 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h1792
    let h_nonempty := h1793
    let h_no_bot := h1794
    let h_embeds_in_reals := h1795
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h1792
    let h_nonempty := h1793
    let h_no_bot := h1794
    let h_embeds_in_reals := h1795
    let h_countable_coinitial := h1796
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact989 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic1 _ _ fact988 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℝ)))
theorem fact990 : ¬(DiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogic1 _ _ fact983 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
theorem fact991 : PreirreducibleSpace (Topology.WithUpper ℝ) :=
  propLogic2 _ _ fact984 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℝ)))
theorem fact992 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic2 _ _ fact984 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℝ)))
theorem fact993 : ∀ s : Set (Topology.WithUpper ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic0 _ _ fact992 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (Topology.WithUpper ℝ)))
theorem fact994 : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.local_arc
theorem fact995 : LocallyPathConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic2 _ _ fact994 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact996 : LocallyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact995 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℝ)))
theorem fact997 : NormalSpace (Topology.WithUpper ℝ) :=
  propLogic2 _ _ fact985 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℝ)))
theorem fact998 : ¬(ParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic1 _ _ fact989 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
theorem fact999 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic2 _ _ fact991 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℝ)))
theorem fact1000 : ¬(Subsingleton (Topology.WithUpper ℝ)) :=
  have h1818 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h1818
  (by
    let X := ℝ
    let h_nontrivial := h1818
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1001 : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1002 : ¬(T1Space (Topology.WithUpper ℝ)) :=
  propLogic12 _ _ _ fact993 fact981 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)) (h2 := h2))
theorem fact1003 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper ℝ)) :=
  propLogic12 _ _ _ fact995 fact990 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper ℝ)))
theorem fact1004 : ¬(CountablyCompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1826 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1826
  have h1827 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1826
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1827
  have h1828 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1828
  have h1829 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1829
  have h1830 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1826
    let h_nonempty := h1827
    let h_no_bot := h1828
    let h_countable := h1829
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1826
    let h_nonempty := h1827
    let h_no_bot := h1828
    let h_countable := h1829
    let h_countable_coinitial := h1830
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact1005 : ¬(CompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ fact1004 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1006 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1007 : CompletelyNormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact1006 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-completely-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1008 : PreirreducibleSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1006 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1009 : T0Space (Topology.WithUpper ℕᵒᵈ) :=
  (by
    let X := ℕᵒᵈ
    exact (inferInstance))
theorem fact1010 : ¬(Subsingleton (Topology.WithUpper ℕᵒᵈ)) :=
  have h1842 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1842
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1842
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact1011 : ¬(IndiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic40 _ _ _ fact1009 fact1010 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1012 : ¬(RegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic11 _ _ _ fact1008 fact1011 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1013 : ¬(CompletelyRegularSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic6 _ _ fact1012 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1014 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1006 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1015 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact1014 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1016 : PreconnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact1015 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1017 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  have h1853 : Nontrivial ℕᵒᵈ := inferInstanceAs (Nontrivial ℕ)
  let : Nontrivial ℕᵒᵈ := h1853
  have h1854 : Nonempty ℕᵒᵈ := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1853
    exact (inferInstance))
  let : Nonempty ℕᵒᵈ := h1854
  have h1855 : NoMinOrder ℕᵒᵈ := inferInstance
  let : NoMinOrder ℕᵒᵈ := h1855
  have h1856 : Countable ℕᵒᵈ := inferInstanceAs (Countable ℕ)
  let : Countable ℕᵒᵈ := h1856
  have h1857 : ∃ s : Set ℕᵒᵈ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1853
    let h_nonempty := h1854
    let h_no_bot := h1855
    let h_countable := h1856
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_countable, TopologyByExample.RightOrderTopologies.countableCoinitial_of_countable, TopologyByExample.RightOrderTopologies.countableCofinalBelow_of_countable]))
  (by
    let X := ℕᵒᵈ
    let h_nontrivial := h1853
    let h_nonempty := h1854
    let h_no_bot := h1855
    let h_countable := h1856
    let h_countable_coinitial := h1857
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact1018 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact1017 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1019 : TopologyByExample.RigidSpace (Topology.WithUpper ℕᵒᵈ) := TopologyByExample.HomeoGroups.rightOrderRevNat_rigid
theorem fact1020 : TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℕᵒᵈ) :=
  propLogic118 _ _ _ fact1019 fact1010 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)) (h2 := h2))
theorem fact1021 : ¬(DiscreteTopology (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic10 _ _ _ fact1020 fact1010 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1022 : LocallyPathConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1006 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1023 : LocallyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic0 _ _ fact1022 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1024 : NormalSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1007 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1025 : ¬(ParacompactSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact1018 (fun _ ↦ «conditional_rule.paracompact-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1026 : ¬(PerfectlyNormalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic1 _ _ fact1018 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1027 : TopologyByExample.ScatteredSpace (Topology.WithUpper ℕᵒᵈ) :=
  have h1875 : WellFoundedGT ℕᵒᵈ := inferInstance
  let : WellFoundedGT ℕᵒᵈ := h1875
  (by
    let X := ℕᵒᵈ
    let h_reverse_well_ordered := h1875
    exact (TopologyByExample.RightOrderTopologies.scatteredSpace))
theorem fact1028 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpper ℕᵒᵈ) :=
  propLogic2 _ _ fact1008 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1029 : ¬(ZeroDimensionalSpace (Topology.WithUpper ℕᵒᵈ)) :=
  propLogic11 _ _ _ fact1023 fact1026 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (Topology.WithUpper ℕᵒᵈ)))
theorem fact1030 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic6 _ _ fact424 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1031 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RudinArcSpace) :=
  propLogic6 _ _ fact1030 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RudinArcSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1032 : ¬(∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) := by
  have h1886 : (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) → (CompletelyNormalSpace TopologyByExample.RudinArcSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.RudinArcSpace
    intro h1
    first
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace TopologyByExample.RudinArcSpace)
    | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace TopologyByExample.RudinArcSpace)
  have h1885 : ¬(∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) := propLogic1 (CompletelyNormalSpace TopologyByExample.RudinArcSpace) (∃ o : LinearOrder TopologyByExample.RudinArcSpace, @OrderTopology TopologyByExample.RudinArcSpace _ o.toPreorder) fact423 h1886
  exact h1885
theorem fact1033 : ¬(DiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic6 _ _ fact1032 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1034 : T0Space TopologyByExample.RudinArcSpace :=
  propLogic0 _ _ fact409 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1035 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.RudinArcSpace :=
  propLogic3 _ _ _ fact431 fact1034 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1036 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.RudinArcSpace) :=
  propLogic144 _ _ _ _ _ fact1034 fact429 fact444 fact423 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-completely-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1037 : ¬(IndiscreteTopology TopologyByExample.RudinArcSpace) :=
  propLogic6 _ _ fact424 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1038 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RudinArcSpace :=
  propLogic57 _ _ _ fact408 fact413 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1039 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RudinArcSpace) :=
  propLogic29 _ _ _ fact1038 fact1033 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1040 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic12 _ _ _ fact430 fact1037 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1041 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic13 _ _ _ fact429 fact1040 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1042 : ¬(TotallyDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic11 _ _ _ fact412 fact1033 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1043 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RudinArcSpace) :=
  propLogic12 _ _ _ fact413 fact1033 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1044 : ¬(TotallySeparatedSpace TopologyByExample.RudinArcSpace) :=
  propLogic1 _ _ fact1042 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1045 : T25Space TopologyByExample.RudinArcSpace :=
  propLogic2 _ _ fact1035 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1046 : ¬(ZeroDimensionalSpace TopologyByExample.RudinArcSpace) :=
  propLogic11 _ _ _ fact444 fact424 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.RudinArcSpace)))
theorem fact1047 : T0Space Prop := inferInstance
theorem fact1048 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact1049 : ¬(T2Space Prop) :=
  propLogic1 _ _ fact1048 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact1050 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Prop) :=
  propLogic14 _ _ _ fact1047 fact1049 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (Prop)))
theorem fact1051 : Finite Prop := inferInstance
theorem fact1052 : TopologyByExample.ScatteredSpace Prop :=
  propLogic3 _ _ _ fact1051 fact1047 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1053 : Nonempty Prop := by
  have h1922 : Nonempty Prop := inferInstance
  exact h1922
theorem fact1054 : ¬(Subsingleton Prop) :=
  have _h1923 : Nonempty Prop := condition1053
  propLogic1 _ _ fact1050 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-admits-topological-group-structure» (X := (Prop)))
theorem fact1055 : ¬(TopologyByExample.ArcConnectedSpace Prop) :=
  propLogic10 _ _ _ fact1052 fact1054 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (Prop)))
theorem fact1056 : CompactSpace Prop :=
  propLogic0 _ _ fact1051 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact1057 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic6 _ _ fact1049 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact1058 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace Prop) :=
  propLogic6 _ _ fact1057 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (Prop)))
theorem fact1059 : CompletelyNormalSpace Prop := inferInstance
theorem fact1060 : ¬(R0Space Prop) :=
  propLogic10 _ _ _ fact1047 fact1048 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact1061 : ¬(RegularSpace Prop) :=
  propLogic1 _ _ fact1060 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact1062 : ¬(CompletelyRegularSpace Prop) :=
  propLogic6 _ _ fact1061 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact1063 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact1064 : PreconnectedSpace Prop :=
  propLogic0 _ _ fact1063 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact1065 : NormalSpace Prop :=
  propLogic2 _ _ fact1059 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (Prop)))
theorem fact1066 : TopologyByExample.HasDispersionPoint Prop := TopologyByExample.DispersionExamples.sierpinski_dispersion
theorem fact1067 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
theorem fact1068 : LocallyConnectedSpace Prop :=
  propLogic0 _ _ fact1067 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
theorem fact1069 : TopologyByExample.CountablyMetacompactSpace Prop :=
  propLogic145 _ _ _ _ _ fact1047 fact1065 fact1066 fact1068 (fun _ _ _ _ ↦ «conditional_rule.t0-normal-dispersion-point-locally-connected-implies-countably-metacompact» (X := (Prop)))
theorem fact1070 : ¬(DiscreteTopology Prop) :=
  propLogic6 _ _ fact1057 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Prop)))
theorem fact1071 : ¬(T25Space Prop) :=
  propLogic1 _ _ fact1049 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (Prop)))
theorem fact1072 : ¬(TopologyByExample.FunctionallyHausdorffSpace Prop) :=
  propLogic6 _ _ fact1071 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (Prop)))
theorem fact1073 : TopologyByExample.HasClosedPoint Prop :=
  have _h1953 : Nonempty Prop := condition1053
  propLogic3 _ _ _ fact1056 fact1047 (fun _ _ ↦ «conditional_rule.compact-t0-nonempty-implies-has-closed-point» (X := (Prop)))
theorem fact1074 : PreirreducibleSpace Prop := TopologyByExample.Sierpinski.preirreducibleSpace
theorem fact1075 : ¬(TopologyByExample.LocallyArcConnectedSpace Prop) :=
  propLogic41 _ _ _ fact1052 fact1070 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Prop)))
theorem fact1076 : ParacompactSpace Prop :=
  propLogic2 _ _ fact1056 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (Prop)))
theorem fact1077 : ¬(PerfectlyNormalSpace Prop) :=
  propLogic6 _ _ fact1060 (fun _ ↦ «conditional_rule.perfectly-normal-implies-r0» (X := (Prop)))
theorem fact1078 : TopologyByExample.StronglyConnectedSpace Prop :=
  propLogic2 _ _ fact1074 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Prop)))
theorem fact1079 : ¬(TotallyDisconnectedSpace Prop) :=
  propLogic1 _ _ fact1048 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Prop)))
theorem fact1080 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Prop) :=
  propLogic1 _ _ fact1048 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (Prop)))
theorem fact1081 : ¬(TotallySeparatedSpace Prop) :=
  propLogic1 _ _ fact1049 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact1082 : TopologyByExample.UltraconnectedSpace Prop :=
  propLogic4 _ _ _ fact1065 fact1078 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (Prop)))
theorem fact1083 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic52 _ _ _ fact1047 fact1081 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1084 : Nonempty TopologyByExample.IntegerBroom := by
  have h1974 : Nonempty TopologyByExample.IntegerBroom := inferInstance
  exact h1974
theorem fact1085 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  have _h1975 : Nonempty TopologyByExample.IntegerBroom := condition1084
  propLogic24 _ («conditional_rule.uniform-cone-not-biconnected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1086 : CompactSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.compactSpace
theorem fact1087 : CompactSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  have _h1978 : Nonempty TopologyByExample.IntegerBroom := condition1084
  propLogic2 _ _ fact1086 (fun _ ↦ «conditional_rule.uniform-cone-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1088 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1089 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic0 _ _ fact1088 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))))
theorem fact1090 : CountablyCompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact1086 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1091 : TopologyByExample.CountablyParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact1090 (fun _ ↦ «conditional_rule.countably-compact-implies-countably-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1092 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact1091 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1093 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic126 _ _ fact1092 («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1094 : ¬(LocallyConnectedSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_locallyConnectedSpace
theorem fact1095 : ¬(LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  propLogic34 _ _ fact1094 («conditional_rule.uniform-cone-locally-connected-reflection» (X := (TopologyByExample.IntegerBroom)))
theorem fact1096 : ParacompactSpace TopologyByExample.IntegerBroom :=
  propLogic2 _ _ fact1086 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1097 : ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic16 _ _ fact1096 («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.IntegerBroom)))
theorem fact1098 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  have _h1999 : Nonempty TopologyByExample.IntegerBroom := condition1084
  propLogic24 _ («conditional_rule.uniform-cone-not-strongly-connected» (X := (TopologyByExample.IntegerBroom)))
theorem fact1099 : ¬(Subsingleton (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact1085 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))))
theorem fact1100 : T0Space TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.t0Space
theorem fact1101 : T0Space (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom)) :=
  propLogic126 _ _ fact1100 («conditional_rule.uniform-cone-t0» (X := (TopologyByExample.IntegerBroom)))
theorem fact1102 : Countable TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.countable
theorem fact1103 : TopologyByExample.UltraconnectedSpace TopologyByExample.IntegerBroom := TopologyByExample.IntegerBroom.ultraconnectedSpace
theorem fact1104 : NormalSpace TopologyByExample.IntegerBroom :=
  propLogic0 _ _ fact1103 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1105 : ¬(CompletelyNormalSpace TopologyByExample.IntegerBroom) := TopologyByExample.IntegerBroom.not_completelyNormalSpace
theorem fact1106 : ¬(PerfectlyNormalSpace TopologyByExample.IntegerBroom) :=
  propLogic1 _ _ fact1105 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1107 : ¬(T1Space TopologyByExample.IntegerBroom) :=
  propLogic91 _ _ _ _ fact1102 fact1104 fact1106 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.IntegerBroom)))
theorem fact1108 : ¬(T1Space (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  propLogic146 _ _ fact1107 («conditional_rule.uniform-cone-t1» (X := (TopologyByExample.IntegerBroom)))
theorem fact1109 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))) :=
  propLogic1 _ _ fact1108 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.UniformCone (TopologyByExample.IntegerBroom))))
theorem fact1110 : ¬(CompactSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic34 _ _ fact649 («conditional_rule.uniform-cone-compact-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1111 : ¬(CompletelyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic34 _ _ fact650 («conditional_rule.uniform-cone-completely-normal-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1112 : ¬(CompletelyRegularSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic146 _ _ fact652 («conditional_rule.uniform-cone-completely-regular» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1113 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic27 _ («conditional_rule.uniform-cone-path-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1114 : PreconnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic0 _ _ fact1113 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))))
theorem fact1115 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic126 _ _ fact658 («conditional_rule.uniform-cone-countably-metacompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1116 : TopologyByExample.HasClosedPoint (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic27 _ («conditional_rule.uniform-cone-has-closed-point» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1117 : LocallyConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic2 _ _ fact659 (fun _ ↦ «conditional_rule.uniform-cone-locally-connected» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1118 : ¬(LocallyPathConnectedSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic34 _ _ fact660 («conditional_rule.uniform-cone-locally-path-connected-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1119 : NormalSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete)) :=
  propLogic121 _ _ _ fact661 fact657 («conditional_rule.uniform-cone-normal-countably-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1120 : ¬(ParacompactSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic15 _ _ fact662 («conditional_rule.uniform-cone-paracompact» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1121 : ¬(PerfectlyNormalSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic15 _ _ fact663 («conditional_rule.uniform-cone-perfectly-normal» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1122 : ¬(RegularSpace (TopologyByExample.UniformCone (TopologyByExample.OmegaOneTailKirchIndiscrete))) :=
  propLogic34 _ _ fact651 («conditional_rule.uniform-cone-regular-reflection» (X := (TopologyByExample.OmegaOneTailKirchIndiscrete)))
theorem fact1123 : T2Space TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.t2Space
theorem fact1124 : T1Space TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1123 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1125 : Nonempty TopologyByExample.HewittCondensedRudinArc := by
  have h2045 : Nonempty TopologyByExample.HewittCondensedRudinArc := inferInstance
  exact h2045
theorem fact1126 : TopologyByExample.HasClosedPoint TopologyByExample.HewittCondensedRudinArc :=
  have _h2046 : Nonempty TopologyByExample.HewittCondensedRudinArc := condition1125
  propLogic0 _ _ fact1124 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1127 : TopologyByExample.StronglyConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.stronglyConnectedSpace
theorem fact1128 : PreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1127 (fun _ ↦ «conditional_rule.strongly-connected-implies-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1129 : LocallyPathConnectedSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.locallyPathConnectedSpace
theorem fact1130 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic57 _ _ _ fact1123 fact1129 (fun _ _ ↦ «conditional_rule.hausdorff-locally-path-connected-implies-locally-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1131 : TopologyByExample.ArcConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic102 _ _ _ _ fact1128 fact1130 fact1123 (fun _ _ _ ↦ «conditional_rule.connected-locally-arc-connected-hausdorff-implies-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1132 : TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic106 _ _ _ _ _ fact1126 fact307 fact1131 fact283 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1133 : LocallyConnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic0 _ _ fact1129 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1134 : ¬(Subsingleton TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_subsingleton
theorem fact1135 : ¬(PreirreducibleSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic40 _ _ _ fact1123 fact1134 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1136 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.HewittCondensedRudinArc) :=
  propLogic56 _ _ _ _ fact1124 fact1133 fact1135 (fun _ _ _ ↦ «conditional_rule.t1-locally-connected-biconnected-implies-hyperconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1137 : ¬(TopologyByExample.HasDispersionPoint TopologyByExample.HewittCondensedRudinArc) :=
  propLogic1 _ _ fact1136 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.HewittCondensedRudinArc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1138 : Nontrivial TopologyByExample.HewittCondensedComb := by
  have h2064 : Nontrivial TopologyByExample.HewittCondensedComb := inferInstance
  exact h2064
theorem fact1139 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))) :=
  have _h2065 : Nontrivial TopologyByExample.HewittCondensedComb := condition1138
  propLogic147 _ _ _ _ _ _ fact1126 fact307 fact1128 fact303 fact1137 («conditional_rule.wedge-not-biconnected-left» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1140 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic106 _ _ _ _ _ fact1126 fact307 fact1128 fact303 («conditional_rule.wedge-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1141 : ¬(TopologyByExample.CountablyMetacompactSpace TopologyByExample.HewittCondensedRudinArc) := TopologyByExample.HewittCondensedRudinArc.not_countablyMetacompactSpace
theorem fact1142 : ¬(TopologyByExample.CountablyMetacompactSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))) :=
  propLogic148 _ _ _ _ _ fact1126 fact307 fact1141 («conditional_rule.wedge-countably-metacompact» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1143 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic27 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1144 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))) :=
  propLogic1 _ _ fact1139 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))))
theorem fact1145 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))) :=
  propLogic149 _ _ _ _ _ fact1126 fact307 fact297 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1146 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb))) :=
  propLogic149 _ _ _ _ _ fact1126 fact307 fact298 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1147 : TopologyByExample.PathPreconnectedSpace TopologyByExample.HewittCondensedRudinArc :=
  propLogic4 _ _ _ fact1128 fact1129 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)))
theorem fact1148 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic107 _ _ _ _ _ fact1126 fact307 fact1147 fact282 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1149 : RegularSpace TopologyByExample.HewittCondensedRudinArc := TopologyByExample.HewittCondensedRudinArc.regularSpace
theorem fact1150 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic107 _ _ _ _ _ fact1126 fact307 fact1149 fact284 («conditional_rule.wedge-regular» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1151 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.HewittCondensedRudinArc) (TopologyByExample.HewittCondensedComb)) :=
  propLogic107 _ _ _ _ _ fact1126 fact307 fact1127 fact287 («conditional_rule.wedge-strongly-connected» (X := (TopologyByExample.HewittCondensedRudinArc)) (Y := (TopologyByExample.HewittCondensedComb)))
theorem fact1152 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic27 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1153 : TopologyByExample.HasClosedPoint (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic27 _ («conditional_rule.indiscrete-tail-blowup-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact1154 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic26 _ _ fact355 («conditional_rule.indiscrete-tail-blowup-not-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1155 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic104 _ _ _ _ _ fact1152 fact1153 fact1154 («conditional_rule.wedge-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1156 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact355 fact368 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1157 : TopologyByExample.HasClosedPoint TopologyByExample.WarsawCircle :=
  have _h2100 : Nonempty TopologyByExample.WarsawCircle := condition747
  propLogic0 _ _ fact768 (fun _ ↦ «conditional_rule.t1-nonempty-implies-has-closed-point» (X := (TopologyByExample.WarsawCircle)))
theorem fact1158 : CompletelyNormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact1157 fact754 («conditional_rule.indiscrete-tail-blowup-completely-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1159 : CompletelyNormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic103 _ _ _ _ _ fact1152 fact1153 fact1156 fact1158 («conditional_rule.wedge-completely-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1160 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact355 fact370 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1161 : RegularSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact752 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1162 : CompactSpace TopologyByExample.WarsawCircle := TopologyByExample.WarsawCircle.instCompactSpace
theorem fact1163 : WeaklyLocallyCompactSpace TopologyByExample.WarsawCircle :=
  propLogic2 _ _ fact1162 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.WarsawCircle)))
theorem fact1164 : CompletelyRegularSpace TopologyByExample.WarsawCircle :=
  propLogic8 _ _ _ fact1161 fact1163 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1165 : CompletelyRegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact1157 fact1164 («conditional_rule.indiscrete-tail-blowup-completely-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1166 : CompletelyRegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic103 _ _ _ _ _ fact1152 fact1153 fact1160 fact1165 («conditional_rule.wedge-completely-regular» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1167 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic44 _ _ _ fact355 fact376 («conditional_rule.indiscrete-tail-blowup-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1168 : PreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic50 _ _ _ fact1157 fact759 («conditional_rule.indiscrete-tail-blowup-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1169 : PreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic103 _ _ _ _ _ fact1152 fact1153 fact1167 fact1168 («conditional_rule.wedge-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1170 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 _ _ _ fact355 fact399 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1171 : ¬(T2Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic12 _ _ _ fact1170 fact1154 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact1172 : ¬(T25Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact1171 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact1173 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic6 _ _ fact1172 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact1174 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic104 _ _ _ _ _ fact1152 fact1153 fact1173 («conditional_rule.wedge-functionally-hausdorff» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1175 : TopologyByExample.HasClosedPoint (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic27 _ («conditional_rule.wedge-has-closed-point» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1176 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic46 _ _ fact355 («conditional_rule.indiscrete-tail-blowup-not-locally-arc-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1177 : ¬(TopologyByExample.LocallyArcConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic129 _ _ _ _ _ fact1152 fact1153 fact1176 («conditional_rule.wedge-locally-arc-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1178 : ¬(LocallyConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic49 _ _ _ fact1157 fact760 («conditional_rule.indiscrete-tail-blowup-locally-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1179 : ¬(LocallyConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic130 _ _ _ _ _ fact1152 fact1153 fact1178 («conditional_rule.wedge-locally-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1180 : ¬(LocallyPathConnectedSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic85 _ _ _ fact355 fact363 («conditional_rule.indiscrete-tail-blowup-locally-path-connected» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1181 : ¬(LocallyPathConnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic129 _ _ _ _ _ fact1152 fact1153 fact1180 («conditional_rule.wedge-locally-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1182 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 _ _ _ fact355 fact395 («conditional_rule.indiscrete-tail-blowup-normal» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1183 : NormalSpace TopologyByExample.WarsawCircle :=
  propLogic3 _ _ _ fact1162 fact767 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1184 : NormalSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic51 _ _ _ fact1157 fact1183 («conditional_rule.indiscrete-tail-blowup-normal» (X := (TopologyByExample.WarsawCircle)))
theorem fact1185 : NormalSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic105 _ _ _ _ _ fact1152 fact1153 fact1182 fact1184 («conditional_rule.wedge-normal» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1186 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic51 _ _ _ fact1157 fact745 («conditional_rule.indiscrete-tail-blowup-path-connected» (X := (TopologyByExample.WarsawCircle)))
theorem fact1187 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic105 _ _ _ _ _ fact1152 fact1153 fact1170 fact1186 («conditional_rule.wedge-path-connected» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1188 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic47 _ _ _ fact355 fact401 («conditional_rule.indiscrete-tail-blowup-regular» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1189 : RegularSpace (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)) :=
  propLogic51 _ _ _ fact1157 fact1161 («conditional_rule.indiscrete-tail-blowup-regular» (X := (TopologyByExample.WarsawCircle)))
theorem fact1190 : RegularSpace (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))) :=
  propLogic105 _ _ _ _ _ fact1152 fact1153 fact1188 fact1189 («conditional_rule.wedge-regular» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1191 : ¬(T0Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic46 _ _ fact355 («conditional_rule.indiscrete-tail-blowup-not-t0» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1192 : ¬(T0Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic129 _ _ _ _ _ fact1152 fact1153 fact1191 («conditional_rule.wedge-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1193 : ¬(T1Space (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) :=
  propLogic1 _ _ fact1191 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))))
theorem fact1194 : ¬(T1Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic129 _ _ _ _ _ fact1152 fact1153 fact1193 («conditional_rule.wedge-t1» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1195 : ¬(T2Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic129 _ _ _ _ _ fact1152 fact1153 fact1171 («conditional_rule.wedge-t2» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
theorem fact1196 : ¬(T25Space (TopologyByExample.ClosedPointWedge (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay)) (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle)))) :=
  propLogic129 _ _ _ _ _ fact1152 fact1153 fact1172 («conditional_rule.wedge-urysohn» (X := (TopologyByExample.IndiscreteTailBlowUp (OnePoint TopologyByExample.OpenLongRay))) (Y := (TopologyByExample.IndiscreteTailBlowUp (TopologyByExample.WarsawCircle))))
end TopologyByExample.Slices.ConnectednessSeparationCovering.Witnesses.Shared03
